# Aoun Medical | عَوْن الطبي

تطبيق جوال مكتوب بـ Flutter يربط الأشخاص المحتاجين إلى مساعدة صحية بسيطة (غير طارئة) بمتطوعين مستعدين للمساعدة.

A Flutter mobile app that connects people who need simple, non-emergency health support with volunteers who are willing to help.

---


## 1. عن المشروع

«عَوْن الطبي» مشروع جماعي لمقرر **تطوير تطبيقات الويب والمتنقلة **، وهو مبني على فكرة خدمة المجتمع التي طلبها المقرر. اخترنا مجال **الرعاية الصحية**، لأن كثيرًا من الناس، خصوصًا كبار السن وذوي الإعاقة، يحتاجون مساعدة صغيرة في أمور مثل إحضار دواء أو الذهاب لموعد في المستشفى، ولا يجدون دائمًا من يقوم بها.

التطبيق **لا يُستخدم في الحالات الطارئة**. إذا كانت الحالة طارئة، يجب الاتصال بالإسعاف (997) مباشرة.

## 2. المشكلة التي يحلها

- شخص كبير في السن لا يستطيع الذهاب للصيدلية، ولا يعرف من يطلب منه المساعدة.
- شخص من ذوي الإعاقة يحتاج مرافقًا للوصول إلى مركز صحي.
- أشخاص عندهم أجهزة طبية أو مستلزمات غير مستخدمة ويريدون التبرع بها، ولا توجد قناة واضحة.
- متطوعون يريدون المساعدة لكن لا يعرفون من يحتاجهم.

فكرة التطبيق أن يكون مكانًا واحدًا يعرض فيه صاحب الحاجة طلبه، ويراه المتطوع ويقبله.

## 3. الخدمات المتاحة في التطبيق

| الخدمة | الوصف |
|---|---|
| توصيل الأدوية من الصيدلية | توصيل الأدوية للمحتاجين |
| توصيل المستلزمات الطبية | مثل أجهزة قياس الضغط والسكر |
| مرافقة كبار السن | مرافقة كبار السن إلى المواعيد الطبية |
| مساعدة الأشخاص ذوي الإعاقة | المساعدة في الوصول إلى المرافق الصحية |
| التبرع بالمستلزمات الطبية | التبرع بالمستلزمات المسموح بها وفق الأنظمة |
| المساعدة في حجز المواعيد الطبية | تنظيم وحجز المواعيد الصحية بسهولة |

## 4. المستخدمون والأدوار

عند إنشاء الحساب يختار المستخدم أحد نوعين:

- **طالب مساعدة:** يتصفح الخدمات، ويرسل الطلبات، ويتابع حالتها، ويحذفها.
- **متطوع:** له كل ما سبق، وله شاشة إضافية اسمها «طلبات المتطوع» يرى فيها الطلبات المرسلة ويقبل منها ما يستطيع تنفيذه.

شاشة «طلبات المتطوع» لا تظهر لحساب طالب المساعدة.

## 5. الميزات

- **إنشاء حساب وتسجيل دخول** برقم الجوال وكلمة مرور. رقم الجوال يجب أن يبدأ بـ `05` ويتكون من 10 أرقام، وكلمة المرور 6 أحرف على الأقل. لا يمكن تسجيل رقم جوال مرتين.
- **بقاء الجلسة:** إذا سجّل المستخدم دخوله ثم أغلق التطبيق، يرجع له مفتوحًا في المرة القادمة.
- **شاشة الخدمات** فيها الخدمات الست، وعند الضغط على أي خدمة يفتح نموذج الطلب.
- **نموذج الطلب:** الاسم الكامل، رقم الجوال للتواصل، الحي أو الموقع التقريبي، وتفاصيل المساعدة المطلوبة.
- **شاشة طلباتي:** تعرض طلبات المستخدم الحالي مع حالة كل طلب، وفيها فلاتر (الكل، قيد الانتظار، تم القبول)، ويمكن إلغاء الطلب.
- **شاشة طلبات المتطوع** (للمتطوع فقط): تعرض الطلبات، وزر قبول يغيّر حالة الطلب إلى «تم القبول» ويسجّل اسم المتطوع.
- **شاشة حسابي:** تعرض الاسم ورقم الجوال ونوع الحساب، وفيها تسجيل الخروج.
- **حفظ البيانات** على الجهاز، فلا تضيع الحسابات ولا الطلبات عند إغلاق التطبيق.
- **واجهة عربية بالكامل** باتجاه من اليمين لليسار (RTL) وتصميم Material 3.

## 6. كيف يعمل التطبيق (مسار الطلب)

1. صاحب الحاجة يسجّل دخوله ويختار خدمة من «الخدمات».
2. يعبّي النموذج ويرسل الطلب، فيُنشأ بحالة **قيد الانتظار** ويُحفظ باسمه.
3. يظهر الطلب في «طلباتي» عند صاحبه، وفي «طلبات المتطوع» عند المتطوعين.
4. المتطوع يضغط **قبول**، فتتغير الحالة إلى **تم القبول** ويُسجّل اسمه.
5. صاحب الطلب يرى الحالة الجديدة في «طلباتي».

المخططات الانسيابية الخاصة بتسجيل الدخول والتنقل ودورة حياة الطلب موجودة في تقرير المشروع.

## 7. التقنيات المستخدمة

| الأداة | الاستخدام |
|---|---|
| Flutter (3.41) | بناء واجهة التطبيق |
| Dart (SDK ^3.11) | لغة البرمجة |
| `shared_preferences` | حفظ الحسابات والطلبات على الجهاز |
| Material 3 | تصميم العناصر والألوان (اللون الأساسي: teal) |
| FlutLab | بيئة التطوير التي عملنا عليها |
| GitHub | حفظ الكود |

## 8. هيكل المشروع

```
lib/
├── main.dart                         نقطة البداية، التنقل السفلي، وتحميل وحفظ الطلبات
├── models/
│   ├── app_user.dart                 نموذج المستخدم (الاسم، الجوال، نوع الحساب)
│   └── help_request.dart             نموذج الطلب (الخدمة، الموقع، الحالة، صاحب الطلب)
├── screens/
│   ├── login_screen.dart             تسجيل الدخول وإنشاء الحساب
│   ├── home_screen.dart              شاشة الخدمات
│   ├── my_requests_screen.dart       شاشة طلباتي
│   ├── volunteer_requests_screen.dart  شاشة طلبات المتطوع
│   └── profile_screen.dart           شاشة حسابي
└── services/
    ├── auth_service.dart             إنشاء الحسابات وتسجيل الدخول والخروج
    └── requests_storage.dart         حفظ وقراءة الطلبات
```

## 9. طريقة التشغيل

**المتطلبات:** Flutter SDK (الإصدار 3.41 أو أحدث) وجهاز أو محاكي أو متصفح.

```bash
git clone https://github.com/SHMOKH-JALAWI-13/aoun_medical27.git
cd aoun_medical27
flutter pub get
flutter run
```

لتشغيله على المتصفح: `flutter run -d chrome`

ويمكن أيضًا فتح المشروع مباشرة على FlutLab وتشغيله من هناك.


## 10. طريقة تجربة التطبيق

لا توجد حسابات جاهزة، فالتجربة تبدأ من إنشاء حساب:

1. من شاشة الدخول اضغط «سجّل الآن» وأنشئ حسابًا من نوع **طالب مساعدة**.
2. افتح «الخدمات»، واختر خدمة، واملأ النموذج، وأرسل الطلب.
3. افتح «طلباتي» وتأكد من ظهور الطلب بحالة «قيد الانتظار».
4. من «حسابي» سجّل الخروج، وأنشئ حسابًا ثانيًا من نوع **متطوع**.
5. افتح «طلبات المتطوع» واضغط «قبول».
6. ارجع لحساب صاحب الطلب وتأكد أن الحالة صارت «تم القبول».
7. أغلق التطبيق وافتحه من جديد، وتأكد أن الحسابات والطلبات ما زالت موجودة.

## 11. حدود النسخة الحالية

نذكرها بصراحة لأنها جزء من فهمنا للمشروع:

- **البيانات محفوظة على الجهاز نفسه** (`shared_preferences`) وليست على خادم. يعني الطلب الذي ينشئه مستخدم على جوال لا يظهر لمتطوع على جوال آخر. التطبيق يعمل كاملًا على جهاز واحد، والتطبيق الفعلي يحتاج قاعدة بيانات سحابية مثل Firebase.
- **كلمات المرور محفوظة كنص عادي** على الجهاز. هذا مقبول لمشروع تعليمي، لكن النسخة الحقيقية تحتاج تشفيرًا أو خدمة تسجيل دخول جاهزة.
- **الموقع نص يكتبه المستخدم** (الحي أو الموقع التقريبي)، ولا يوجد تحديد جغرافي ولا ترتيب للمتطوعين حسب القرب، مع أنه جزء من الفكرة الأصلية.
- خدمة **التوعية الصحية** المذكورة في الفكرة الأصلية لم تُضف في هذه النسخة.
- لا توجد إشعارات ولا محادثة بين صاحب الطلب والمتطوع.
- لا يوجد حاليًا تحقق من صفة المتطوع (مثل التأكد من مؤهله الصحي).

## 12. تطويرات مستقبلية

- ربط التطبيق بقاعدة بيانات سحابية (Firebase) ليرى المتطوعون الطلبات من أجهزتهم.
- تحديد الموقع على الخريطة وعرض الطلبات القريبة من المتطوع.
- إشعارات عند قبول الطلب.
- تشفير كلمات المرور وتوثيق حسابات المتطوعين.
- إضافة خدمة التوعية الصحية.
- شاشة تفاصيل للطلب وتقييم بعد انتهاء المساعدة.

## 13. فريق العمل

| الاسم |
| ريما العنزي |
| شموخ الدوسري |
| شروق العرجاني |
| عهد |


---


## 1. About the project

Aoun Medical is a group project for the course , built around the community-service theme the course asked for. We picked **healthcare**, because many people, especially elderly people and people with disabilities, need small bits of help such as getting medicine or getting to a hospital appointment, and they don't always have someone to ask.

The app is **not for emergencies**. In an emergency, call the ambulance service (997) directly.

## 2. The problem

- An elderly person can't go to the pharmacy and doesn't know who to ask.
- A person with a disability needs someone to accompany them to a health center.
- People have unused medical devices or supplies they would like to donate, but no clear way to do it.
- Volunteers want to help, but don't know who needs them.

The app tries to be one place where a person posts a request and a volunteer sees it and accepts it.

## 3. Services in the app

| Service | Description |
|---|---|
| Medicine delivery from the pharmacy | Delivering medicines to people who need them |
| Medical supplies delivery | Such as blood pressure and glucose monitors |
| Escorting the elderly | Going with elderly people to medical appointments |
| Helping people with disabilities | Help reaching health facilities |
| Donating medical supplies | Donating items that are allowed under the regulations |
| Help booking medical appointments | Arranging and booking health appointments |

## 4. Users and roles

When creating an account the user picks one of two types:

- **Requester:** browses the services, sends requests, follows their status, and can delete them.
- **Volunteer:** can do all of the above, and also gets an extra tab called "Volunteer Requests" where the submitted requests are listed and can be accepted.

The "Volunteer Requests" tab is not shown to requester accounts.

## 5. Features

- **Registration and login** with a phone number and a password. The phone number must start with `05` and have 10 digits, and the password needs at least 6 characters. The same phone number can't be registered twice.
- **Stay signed in:** if a user logs in and closes the app, it opens already signed in next time.
- **Services screen** with the six services. Tapping one opens the request form.
- **Request form:** full name, contact phone, neighborhood or approximate location, and details of the help needed.
- **My Requests screen:** shows the current user's requests with each request's status, filters (All, Pending, Accepted), and a way to cancel a request.
- **Volunteer Requests screen** (volunteers only): lists requests, and an accept button changes the status to "Accepted" and records the volunteer's name.
- **Profile screen:** shows name, phone number and account type, and has logout.
- **Local data saving**, so accounts and requests are not lost when the app is closed.
- **Fully Arabic interface**, right-to-left (RTL), with Material 3 design.

## 6. How it works (request flow)

1. A person signs in and picks a service from "Services".
2. They fill in the form and send the request. It is created with the status **Pending** and saved under their account.
3. The request appears in "My Requests" for its owner and in "Volunteer Requests" for volunteers.
4. A volunteer taps **Accept**. The status becomes **Accepted** and the volunteer's name is recorded.
5. The requester sees the new status in "My Requests".

The flowcharts for login, navigation and the request lifecycle are included in the project report.

## 7. Technologies

| Tool | Used for |
|---|---|
| Flutter (3.41) | Building the app UI |
| Dart (SDK ^3.11) | Programming language |
| `shared_preferences` | Saving accounts and requests on the device |
| Material 3 | Components and colors (seed color: teal) |
| FlutLab | The online IDE we worked in |
| GitHub | Source code hosting |

## 8. Project structure

```
lib/
├── main.dart                         Entry point, bottom navigation, loading/saving requests
├── models/
│   ├── app_user.dart                 User model (name, phone, account type)
│   └── help_request.dart             Request model (service, location, status, owner)
├── screens/
│   ├── login_screen.dart             Login and registration
│   ├── home_screen.dart              Services screen
│   ├── my_requests_screen.dart       My Requests screen
│   ├── volunteer_requests_screen.dart  Volunteer Requests screen
│   └── profile_screen.dart           Profile screen
└── services/
    ├── auth_service.dart             Registering, logging in and out
    └── requests_storage.dart         Saving and loading requests
```

## 9. How to run

**Requirements:** Flutter SDK (3.41 or newer) and a device, emulator, or browser.

```bash
git clone https://github.com/SHMOKH-JALAWI-13/aoun_medical27.git
cd aoun_medical27
flutter pub get
flutter run
```

To run in the browser: `flutter run -d chrome`

You can also open the project directly in FlutLab and run it from there.


## 10. Trying the app

There are no ready-made accounts, so start by creating one:

1. On the login screen tap "Register now" and create a **Requester** account.
2. Open "Services", pick a service, fill in the form, and send the request.
3. Open "My Requests" and check that the request is there with the status "Pending".
4. From "Profile" log out, then create a second account of type **Volunteer**.
5. Open "Volunteer Requests" and tap "Accept".
6. Log back into the requester account and check that the status is now "Accepted".
7. Close the app and reopen it, and check that the accounts and requests are still there.

## 11. Limitations of this version

We want to be upfront about these:

- **Data is stored on the device itself** (`shared_preferences`), not on a server. A request created on one phone will not appear for a volunteer on another phone. The app works fully on a single device; a real deployment needs a cloud database such as Firebase.
- **Passwords are stored as plain text** on the device. This is acceptable for a learning project, but a real app needs hashing or a ready-made authentication service.
- **Location is free text** (neighborhood or approximate location). There is no GPS and no sorting of volunteers by distance, although this was part of the original idea.
- The **health awareness** service from the original idea was not added in this version.
- There are no notifications and no chat between the requester and the volunteer.
- Volunteers are not verified in any way (for example, checking a health qualification).

## 12. Future work

- Connect the app to a cloud database (Firebase) so volunteers see requests from their own devices.
- Pick locations on a map and show requests near the volunteer.
- Notifications when a request is accepted.
- Hash passwords and verify volunteer accounts.
- Add the health awareness service.
- A request details screen and a rating after the help is done.

## 13. Team

| Name |
|---|
| Reema Alenezi (ريما العنزي) |
| Shmokh Aldosari (شموخ الدوسري) |
| Shorouq Alarjani (شروق العرجاني) |
| Ahad (عهد) |

Course: (IS4904).
