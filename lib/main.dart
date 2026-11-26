import 'package:flutter/material.dart';
import 'models/app_user.dart';
import 'models/help_request.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/my_requests_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/volunteer_requests_screen.dart';
import 'services/auth_service.dart';
import 'services/requests_storage.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AounApp());
}

class AounApp extends StatefulWidget {
  const AounApp({super.key});

  @override
  State<AounApp> createState() => _AounAppState();
}

class _AounAppState extends State<AounApp> {
  AppUser? _user;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    AuthService.currentUser().then((u) {
      if (!mounted) return;
      setState(() {
        _user = u;
        _loading = false;
      });
    });
  }

  Future<void> _logout() async {
    await AuthService.logout();
    if (!mounted) return;
    setState(() => _user = null);
  }

  @override
  Widget build(BuildContext context) {
    Widget home;
    if (_loading) {
      home = const Scaffold(body: Center(child: CircularProgressIndicator()));
    } else if (_user == null) {
      home = LoginScreen(onAuthenticated: (u) => setState(() => _user = u));
    } else {
      home = MainNavigationScreen(
        key: ValueKey(_user!.id),
        user: _user!,
        onLogout: _logout,
      );
    }

    return MaterialApp(
      title: 'Aoun Medical',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child!,
      ),
      home: home,
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  final AppUser user;
  final VoidCallback onLogout;

  const MainNavigationScreen({
    super.key,
    required this.user,
    required this.onLogout,
  });

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;
  final List<HelpRequest> _requests = [];

  @override
  void initState() {
    super.initState();
    _loadRequests();
  }

  Future<void> _loadRequests() async {
    final saved = await RequestsStorage.load();
    if (!mounted) return;
    setState(() {
      _requests.clear();
      _requests.addAll(saved);
    });
  }

  void _persist() {
    RequestsStorage.save(_requests);
  }

  void _addRequest(HelpRequest request) {
    request.ownerId = widget.user.id; // تسجيل الطلب باسم صاحبه
    setState(() {
      _requests.insert(0, request);
    });
    _persist();
  }

  void _acceptRequestById(String id) {
    final index = _requests.indexWhere((r) => r.id == id);
    if (index != -1) {
      setState(() {
        _requests[index].status = 'تم القبول';
        _requests[index].acceptedBy = widget.user.name; // اسم المتطوعة
      });
      _persist();
    }
  }

  void _deleteRequestById(String id) {
    setState(() {
      _requests.removeWhere((r) => r.id == id);
    });
    _persist();
  }

  @override
  Widget build(BuildContext context) {
    final isVolunteer = widget.user.isVolunteer;

    // «طلباتي» تعرض طلبات المستخدمة الحالية فقط
    final myRequests =
        _requests.where((r) => r.ownerId == widget.user.id).toList();

    final pages = <Widget>[
      HomeScreen(onRequestCreated: _addRequest),
      MyRequestsScreen(
        requests: myRequests,
        onDeleteRequest: _deleteRequestById,
      ),
      if (isVolunteer)
        VolunteerRequestsScreen(
          requests: _requests,
          onAcceptRequest: _acceptRequestById,
        ),
      ProfileScreen(user: widget.user, onLogout: widget.onLogout),
    ];

    final destinations = <NavigationDestination>[
      const NavigationDestination(
        icon: Icon(Icons.medical_services_outlined),
        selectedIcon: Icon(Icons.medical_services),
        label: 'الخدمات',
      ),
      const NavigationDestination(
        icon: Icon(Icons.assignment_outlined),
        selectedIcon: Icon(Icons.assignment),
        label: 'طلباتي',
      ),
      if (isVolunteer)
        const NavigationDestination(
          icon: Icon(Icons.volunteer_activism_outlined),
          selectedIcon: Icon(Icons.volunteer_activism),
          label: 'طلبات المتطوع',
        ),
      const NavigationDestination(
        icon: Icon(Icons.person_outline),
        selectedIcon: Icon(Icons.person),
        label: 'حسابي',
      ),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: destinations,
      ),
    );
  }
}
