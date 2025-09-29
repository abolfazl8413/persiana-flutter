import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

// آدرس‌ها
const String appLogoUrl =
    'https://media.rtlcdn.com/2025/03/8d372fd1078b1d1a732d3f24fe76e33e4374d83190863.png';
const String productImageUrl1 =
    'https://ircdn.zhaket.com/resources/678cdab0edd0830f340a7ad4/68d1a0174b2a36a6ee0c2455.jpg';
const String productImageUrl2 =
    'https://ircdn.zhaket.com/resources/678cdab0edd0830f340a7ad4/68d1a0174b2a36a6ee0c2455.jpg';
const String articleImageUrl =
    'https://media.rtlcdn.com/2025/09/ee9445e1d87203655eb88de15711755527b32a6227b605-560x300.png';
const String articleLink = 'https://gemini.google.com/u/7/app/84968bdc0e285787';

// تابع سراسری برای باز کردن URL
Future<void> _launchURL(BuildContext context, String url) async {
  final Uri uri = Uri.parse(url);
  if (!await launchUrl(uri)) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('خطا: نتوانست لینک را باز کند.')),
    );
  }
}

void main() {
  runApp(const ZhaketApp());
}

class ZhaketApp extends StatefulWidget {
  const ZhaketApp({super.key});

  @override
  State<ZhaketApp> createState() => _ZhaketAppState();

  static _ZhaketAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_ZhaketAppState>()!;
}

class _ZhaketAppState extends State<ZhaketApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: MaterialApp(
        title: 'Zhaket RTL Demo',
        debugShowCheckedModeBanner: false,
        themeMode: _themeMode,

        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('fa', 'IR'), // فارسی (جهت RTL)
          Locale('en', 'US'),
        ],
        locale: const Locale('fa', 'IR'), // شروع برنامه با زبان فارسی

        // تنظیمات تم با اعمال فونت YekanBakh
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue,
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          fontFamily: 'YekanBakh',
          textTheme: const TextTheme(
            titleMedium: TextStyle(fontSize: 15.0),
            headlineMedium:
                TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
            titleLarge: TextStyle(fontSize: 16.0),
          ),
        ),
        darkTheme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue,
            brightness: Brightness.dark,
          ),
          useMaterial3: true,
          fontFamily: 'YekanBakh',
          textTheme: const TextTheme(
            titleMedium: TextStyle(fontSize: 15.0),
            headlineMedium:
                TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
            titleLarge: TextStyle(fontSize: 16.0),
          ),
        ),
        home: const ZhaketHomePage(),
      ),
    );
  }
}

class ZhaketHomePage extends StatefulWidget {
  const ZhaketHomePage({super.key});

  @override
  State<ZhaketHomePage> createState() => _ZhaketHomePageState();
}

class _ZhaketHomePageState extends State<ZhaketHomePage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        textDirection: TextDirection.rtl,
        children: [
          // عنوان (Bold و بزرگ)
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.headlineMedium,
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.right,
            ),
          ),
          // دکمه مشاهده همه (آیکون رو به چپ برای RTL)
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
            label: const Text('مشاهده همه',
                style: TextStyle(fontWeight: FontWeight.bold)),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4)),
            ),
          ),
        ],
      ),
    );
  }

  // ویجت جدید: اسلایدر مقالات
  Widget _buildArticleSlider(BuildContext context) {
    // داده‌های ساختگی برای اسلایدر (۵ مقاله)
    final articles = List.generate(5, (index) => {
      'title': index == 0
          ? 'چگونه یک سایت بسازیم؟ [مرحله به مرحله]'
          : 'آموزش طراحی وبسایت در سال ۲۰۲۵',
      'readTime': '۵ دقیقه زمان مطالعه',
      'link': articleLink,
    });

    const double cardWidth = 350;

    return SizedBox(
      height: 330,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        reverse: false, // تغییر: برای نمایش درست در RTL
        itemCount: articles.length,
        itemBuilder: (context, index) {
          final article = articles[index];
          return Padding(
            padding: EdgeInsets.only(
                left: index == articles.length - 1 ? 0 : 16.0), // تغییر: padding از سمت چپ
            child: _buildArticleCard(
              context,
              cardWidth,
              articleImageUrl,
              article['title']!,
              article['readTime']!,
              article['link']!,
              'در این مقاله به صورت گام به گام فرایند طراحی و پیاده‌سازی یک وبسایت موفق را بررسی می‌کنیم.',
            ),
          );
        },
      ),
    );
  }

  // ویجت جدید: کارت مقاله (با منوی محتوایی پویا)
  Widget _buildArticleCard(BuildContext context, double width, String imageUrl,
      String title, String readTime, String link, String description) {
    // تابع نمایش منو
    void showContextMenu(BuildContext context, TapDownDetails details) {
      showMenu(
        context: context,
        position: RelativeRect.fromRect(
          Rect.fromLTWH(
            details.globalPosition.dx,
            details.globalPosition.dy,
            1,
            1,
          ),
          Offset.zero & MediaQuery.of(context).size,
        ),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
        items: <PopupMenuEntry>[
          PopupMenuItem(
            value: 'view',
            child: ListTile(
              leading: const Icon(Icons.open_in_new),
              title: const Text('ورود به صفحه'),
              onTap: () {
                Navigator.pop(context); // بستن منو
                _launchURL(context, link); // باز کردن لینک
              },
            ),
          ),
        ],
      );
    }

    const double cardRadius = 12.0;

    return SizedBox(
      width: width,
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardRadius),
        ),
        clipBehavior: Clip.antiAlias,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(cardRadius),
          child: InkWell(
            onTapDown: (details) => showContextMenu(context, details),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Theme.of(context).colorScheme.surface,
                    Theme.of(context)
                        .colorScheme
                        .primaryContainer
                        .withOpacity(0.05),
                  ],
                  stops: const [0.8, 1.0],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  // ۱. بخش تصویر مقاله
                  Expanded(
                    flex: 3,
                    child: Container(
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: NetworkImage(imageUrl),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),

                  // ۲. بخش محتوا
                  Container(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // عنوان مقاله
                        Text(
                          title,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                          textDirection: TextDirection.rtl,
                          textAlign: TextAlign.right, // راست‌چین کردن عنوان مقاله
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),
                        // توضیحات مختصر
                        Text(
                          description,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Theme.of(context).colorScheme.onSurfaceVariant,
                              ),
                          textDirection: TextDirection.rtl,
                          textAlign: TextAlign.right, // راست‌چین کردن توضیحات
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 12),
                        // زمان مطالعه (پایین) - راست‌چین
                        Align(
                          alignment: Alignment.centerRight,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.end,
                            textDirection: TextDirection.rtl,
                            children: [
                              const Icon(Icons.access_time,
                                  size: 16, color: Colors.grey),
                              const SizedBox(width: 4),
                              Text(
                                readTime,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurfaceVariant,
                                    ),
                                textDirection: TextDirection.rtl,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ویجت نویگیشن بار حرفه‌ای
  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.surface,
            Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).colorScheme.shadow.withOpacity(0.1),
            offset: const Offset(0, -2),
            blurRadius: 8,
            spreadRadius: 0,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          selectedItemColor: Colors.green.shade600,
          unselectedItemColor:
              Theme.of(context).colorScheme.onSurfaceVariant.withOpacity(0.6),
          selectedFontSize: 12,
          unselectedFontSize: 11,
          iconSize: 24,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home_rounded),
              label: 'صفحه اصلی',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.store_outlined),
              activeIcon: Icon(Icons.store_rounded),
              label: 'فروشگاه',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search_outlined),
              activeIcon: Icon(Icons.search_rounded),
              label: 'جست‌وجو',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline_rounded),
              activeIcon: Icon(Icons.person_rounded),
              label: 'پنل کاربری',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.notifications_outlined),
              activeIcon: Icon(Icons.notifications_rounded),
              label: 'اعلانات',
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final patternColor = Theme.of(context).brightness == Brightness.dark
        ? Theme.of(context).colorScheme.surfaceContainerHighest
        : Theme.of(context).colorScheme.primaryContainer;

    return Scaffold(
      // تغییر endDrawer به drawer برای نمایش در سمت راست در RTL
      drawer: const CustomRtlDrawer(),

      // اضافه شدن BottomNavigationBar در اینجا
      bottomNavigationBar: _buildBottomNavBar(),

      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 1,
        automaticallyImplyLeading: false,

        // آیکون‌های سمت راست (در RTL می‌شوند سمت چپ)
        actions: <Widget>[
          IconButton(
              icon: const Icon(Icons.person_outline),
              tooltip: 'پنل کاربری',
              onPressed: () {}),
          IconButton(
              icon: const Icon(Icons.shopping_bag_outlined),
              tooltip: 'سبد خرید',
              onPressed: () {}),
        ],

        title: Center(
          child: SizedBox(
            height: 30,
            child: Image.network(appLogoUrl,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.image_not_supported_outlined,
                    size: 30)),
          ),
        ),

        // آیکون منو در سمت چپ (که در RTL می‌شود سمت راست)
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu_outlined),
              color: Theme.of(context).colorScheme.onSurface,
              onPressed: () => Scaffold.of(context).openDrawer(), // تغییر به openDrawer
            );
          },
        ),
      ),

      body: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: patternColor.withOpacity(0.2),
              offset: const Offset(0, 0),
              blurRadius: 100,
              spreadRadius: 20,
            ),
          ],
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // ۱. بخش محصولات
              _buildSectionHeader(context, 'قالب‌های آموزشی وردپرس'),
              const SizedBox(height: 8),

              LayoutBuilder(
                builder: (context, constraints) {
                  final screenWidth = constraints.maxWidth;
                  final isMobile = screenWidth <= 650;
                  final crossAxisCount = isMobile ? 1 : 2;

                  final itemWidth = isMobile
                      ? screenWidth * 0.95
                      : (screenWidth / crossAxisCount) -
                          (16 * (crossAxisCount - 1) / crossAxisCount) -
                          16;

                  return Center(
                    child: Wrap(
                      spacing: 16.0,
                      runSpacing: 16.0,
                      alignment: WrapAlignment.center,
                      children: [
                        _buildProductCard(
                          context,
                          itemWidth,
                          productImageUrl1,
                          "قالب هورتاش | پوسته آموزشی و فروش دوره Hortash",
                          "۹۹۰,۰۰۰",
                          'افزودن به سبد خرید',
                          Colors.green.shade700,
                        ),
                        _buildProductCard(
                          context,
                          itemWidth,
                          productImageUrl2,
                          "قالب آموزشی آسترا | پوسته آموزش زبان",
                          "۷۵۰,۰۰۰",
                          'خرید این قالب',
                          Colors.green.shade700,
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 30),

              // ۲. بخش مقالات (Slider) - عنوان جدید
              _buildSectionHeader(context, 'مقالات'),
              const SizedBox(height: 8),
              _buildArticleSlider(context), // افزودن اسلایدر مقالات

              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}

// ----------------------------------------------------
// ویجت ساخت کارت محصول (Hortash Style)
// ----------------------------------------------------
Widget _buildProductCard(BuildContext context, double width, String imageUrl,
    String title, String price, String ctaText, Color ctaColor) {
  final cardWidth = width > 300 ? width : 300;
  final textTheme = Theme.of(context).textTheme;

  return SizedBox(
    width: cardWidth.toDouble(),
    child: Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [
              Theme.of(context).colorScheme.surface,
              Theme.of(context).colorScheme.primaryContainer.withOpacity(0.05),
              Theme.of(context).colorScheme.tertiaryContainer.withOpacity(0.05),
            ],
            stops: const [0.0, 0.7, 1.0],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // ۱. بخش تصویر
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Center(
                    child: Icon(Icons.broken_image,
                        size: 50, color: Theme.of(context).colorScheme.error)),
              ),
            ),

            // ۲. بخش توضیحات و قیمت
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end, // راست‌چین کردن محتوا
                children: <Widget>[
                  // عنوان قالب - کاملاً راست‌چین
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      title,
                      style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold, fontSize: 16),
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.right, // راست‌چین کردن عنوان محصول
                    ),
                  ),
                  const SizedBox(height: 12),

                  // قیمت و آیکون سبد خرید - راست‌چین
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    textDirection: TextDirection.rtl,
                    children: [
                      // قیمت
                      Text(
                        '$price تومان',
                        style: textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w900,
                            color: textTheme.titleLarge?.color,
                            fontSize: 18),
                        textDirection: TextDirection.rtl,
                      ),
                      const SizedBox(width: 16),
                      // آیکون سبد خرید و تعداد
                      Row(
                        textDirection: TextDirection.rtl,
                        children: [
                          Icon(Icons.shopping_cart_outlined,
                              size: 20, color: textTheme.bodyLarge?.color),
                          const SizedBox(width: 4),
                          Text('۰', style: textTheme.bodyLarge),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ۳. بخش دکمه‌های CTA با ریپل زیبا - راست‌چین
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                textDirection: TextDirection.rtl, // راست‌چین کردن دکمه‌ها
                children: [
                  // دکمه اصلی (سبز) با ریپل زیبا
                  Expanded(
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        splashColor: Colors.white.withOpacity(0.3),
                        highlightColor: Colors.white.withOpacity(0.1),
                        onTap: () {},
                        child: Container(
                          height: 48,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.green.shade600,
                                Colors.green.shade700,
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.green.withOpacity(0.3),
                                offset: const Offset(0, 2),
                                blurRadius: 4,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              ctaText,
                              style: textTheme.labelLarge?.copyWith(
                                fontSize: 13,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                              textDirection: TextDirection.rtl,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // دکمه ثانویه (پیش‌نمایش) با ریپل زیبا
                  Expanded(
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        splashColor: Colors.green.withOpacity(0.2),
                        highlightColor: Colors.green.withOpacity(0.1),
                        onTap: () {},
                        child: Container(
                          height: 48,
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: Colors.green.shade600, width: 1.5),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text(
                              'پیش‌نمایش',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.green.shade700,
                                fontWeight: FontWeight.bold,
                              ),
                              textDirection: TextDirection.rtl,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

// ----------------------------------------------------
// ویجت Drawer سفارشی RTL
// ----------------------------------------------------
class CustomRtlDrawer extends StatelessWidget {
  const CustomRtlDrawer({super.key});

  Widget _buildSubMenu(
      BuildContext context, IconData icon, String title, List<String> items) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
        title: Text(title,
            style: Theme.of(context).textTheme.titleMedium,
            textDirection: TextDirection.rtl),
        trailing: Icon(Icons.keyboard_arrow_left_rounded,
            color: Theme.of(context).colorScheme.onSurfaceVariant),
        children: items.map((item) {
          return Padding(
            padding: const EdgeInsets.only(right: 30.0),
            child: ListTile(
              title: Text(item, textDirection: TextDirection.rtl),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text('به صفحه $item هدایت شدید',
                          textDirection: TextDirection.rtl)),
                );
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildMainItem(
      BuildContext context, IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title,
          style: Theme.of(context).textTheme.titleMedium,
          textDirection: TextDirection.rtl),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.surfaceContainerLow,
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          // هدر Drawer (لوگوی مرکزی و ریپل)
          SizedBox(
            height: 140,
            child: DrawerHeader(
              decoration:
                  BoxDecoration(color: Theme.of(context).colorScheme.surface),
              child: InkWell(
                onTap: () => Navigator.pop(context),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 45,
                      child: Image.network(appLogoUrl,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.image_not_supported_outlined,
                                  size: 45)),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'ناوبری اصلی',
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(
                              color: Theme.of(context).colorScheme.onSurface),
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // آیتم اصلی: لیست علاقه‌مندی‌ها با ریپل زیبا
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(8),
                splashColor: Colors.white.withOpacity(0.3),
                highlightColor: Colors.white.withOpacity(0.1),
                onTap: () => Navigator.pop(context),
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.green,
                        Colors.green.withOpacity(0.8),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.withOpacity(0.3),
                        offset: const Offset(0, 2),
                        blurRadius: 4,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.favorite_border, color: Colors.white),
                      SizedBox(width: 8),
                      Text(
                        'لیست علاقه‌مندی‌ها',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const Divider(),

          _buildMainItem(
              context, Icons.home_outlined, 'صفحه اصلی', () => Navigator.pop(context)),

          _buildSubMenu(context, Icons.category_outlined, 'دسته‌بندی بازی‌ها',
              ['بازی‌های جدید', 'بازی‌های پرطرفدار', 'بازی‌های رایگان']),
          _buildSubMenu(context, Icons.apps_outlined, 'دسته‌بندی برنامه‌ها',
              ['برنامه‌های کاربردی', 'برنامه‌های آموزشی']),
          _buildSubMenu(context, Icons.download_outlined, 'بازی‌های پردانلود',
              ['بازی‌های برتر هفته', 'بازی‌های پردانلود سال']),
          _buildSubMenu(context, Icons.file_download_outlined,
              'برنامه‌های پردانلود',
              ['برنامه‌های برتر هفته', 'برنامه‌های پردانلود سال']),

          _buildMainItem(context, Icons.star_border_outlined,
              'آپ برتر، پرلایک و پربازدید', () => Navigator.pop(context)),

          const Divider(),

          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text('صفحه‌های مهم دیگر:',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(color: Theme.of(context).colorScheme.primary)),
          ),

          _buildMainItem(context, Icons.flag_outlined,
              'آخرین بازی‌های رونمایی شده', () => Navigator.pop(context)),
          _buildMainItem(context, Icons.flag_outlined,
              'آخرین برنامه‌های رونمایی شده', () => Navigator.pop(context)),
          _buildMainItem(context, Icons.calendar_today_outlined,
              'بازی‌های منتشر شده امروز', () => Navigator.pop(context)),
          _buildMainItem(context, Icons.calendar_today_outlined,
              'برنامه‌های منتشر شده امروز', () => Navigator.pop(context)),

          const Divider(),

          // حالت شب (Dark Mode Toggle)
          ListTile(
            leading: Icon(
              isDarkMode ? Icons.wb_sunny_outlined : Icons.dark_mode_outlined,
              color: Theme.of(context).colorScheme.primary,
            ),
            title: Text(
              isDarkMode ? 'حالت روشن' : 'حالت شب',
              style: Theme.of(context).textTheme.titleMedium,
              textDirection: TextDirection.rtl,
            ),
            onTap: () {
              ZhaketApp.of(context).toggleTheme();
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}