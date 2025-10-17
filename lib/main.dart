import 'package:flutter/material.dart';
import 'home_wrapper.dart';
import 'splash_screen.dart';


void main() {
  runApp(const Lab2App());
}

class Lab2App extends StatelessWidget {
  const Lab2App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Laboratorul2_PAM',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF0A7C7B),
        fontFamily: 'Roboto',
      ),
      routes: {
        '/': (_) => const SplashScreen(), // 👈 теперь оболочка
        CourseScreen.route: (_) => const CourseScreen(),
      },
    );
  }
}

/* ----------------------------- HELPERS ----------------------------- */

Widget appImage(
    String asset, {
      double? w,
      double? h,
      BoxFit fit = BoxFit.cover,
      BorderRadius? radius,
    }) {
  final img = Image.asset(
    asset,
    width: w,
    height: h,
    fit: fit,
    errorBuilder: (c, e, s) =>
        _imgSkeleton(w: w, h: h, icon: Icons.broken_image),
  );
  return radius == null ? img : ClipRRect(borderRadius: radius, child: img);
}

Widget _imgSkeleton({double? w, double? h, IconData icon = Icons.image}) {
  return Container(
    width: w,
    height: h,
    alignment: Alignment.center,
    color: Colors.black12,
    child: Icon(icon),
  );
}

/* ----------------------------- DATA ----------------------------- */

enum Category { graphic, ui, ux }
String categoryName(Category c) => switch (c) {
  Category.graphic => 'Graphic Design',
  Category.ui => 'User Interface',
  Category.ux => 'User Experience',
};

class Course {
  final String title;
  final String school;
  final double rating;
  final String image; // asset path
  final double price;
  final String details;
  final Set<Category> categories;

  Course({
    required this.title,
    required this.school,
    required this.rating,
    required this.image,
    required this.price,
    required this.details,
    required this.categories,
  });
}

// imeg1–imeg8 mapping:
final courseTypography = Course(
  title: 'Typography and Layout Design',
  school: 'Visual Communication College',
  rating: 4.7,
  image: 'assets/images/imeg3.jpg',
  price: 35,
  details:
  "Visual Communication College’s Typography and Layout Design course explores the art and science of typography and layout composition. Learn how to effectively use typefaces, hierarchy, alignment, and grid systems to create visually compelling designs. Gain hands-on experience in editorial design, branding, and digital layouts.",
  categories: {Category.graphic, Category.ui},
);

final continueCourses = [
  Course(
    title: 'UI/UX Design Essentials',
    school: 'Technovations University',
    rating: 4.8,
    image: 'assets/images/imeg1.jpg',
    price: 0,
    details: 'Foundations of UI/UX.',
    categories: {Category.ui, Category.ux},
  ),
  Course(
    title: 'Graphic Design Fundamentals',
    school: 'Creative Arts Institute',
    rating: 4.7,
    image: 'assets/images/imeg2.jpg',
    price: 0,
    details: 'Core graphic design theory.',
    categories: {Category.graphic},
  ),
];

/// „Suggestions for You” (fix 3 carduri ca în mock)
final suggestions = <Course>[
  courseTypography,
  Course(
    title: 'Branding and Identity Design',
    school: 'Innovation and Design School',
    rating: 4.4,
    image: 'assets/images/imeg4.jpg',
    price: 29,
    details: 'Identity systems & brand kits.',
    categories: {Category.graphic},
  ),
  Course(
    title: 'Web Design Fundamentals',
    school: 'Web Development Lab',
    rating: 4.9,
    image: 'assets/images/imeg5.jpg',
    price: 19,
    details: 'Responsive web design basics.',
    categories: {Category.ui},
  ),
];

/// „Top Courses” — EXACT ca în mock (titluri, subtitluri, ratinguri, imagini)
final topCourses = <Course>[
  Course(
    title: 'Animation and Motion Graphics',
    school: 'Animation Institute of Digital Arts',
    rating: 4.7,
    image: 'assets/images/imeg6.jpg',
    price: 25,
    details: 'Motion principles & animation pipelines.',
    categories: {Category.graphic},
  ),
  Course(
    title: 'Game Design and Development',
    school: 'Game Development Academy',
    rating: 4.4,
    image: 'assets/images/imeg7.jpg',
    price: 32,
    details: 'Core gameplay, systems & prototyping.',
    categories: {Category.ui},
  ),
  Course(
    title: 'Product Design and Innovation',
    school: 'Product Design Institute',
    rating: 4.9,
    image: 'assets/images/imeg8.jpg',
    price: 39,
    details: 'End-to-end product design process.',
    categories: {Category.ui, Category.ux},
  ),
];

/* ----------------------------- HOME SCREEN ----------------------------- */

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Category? selected;

  List<Course> get _filteredSuggestions =>
      selected == null ? suggestions : suggestions.where((c) => c.categories.contains(selected)).toList();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(toolbarHeight: 0, backgroundColor: cs.surface, elevation: 0),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          physics: const BouncingScrollPhysics(),
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Welcome back Artur!',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: cs.onSurface,
                    ),
                  ),
                ),
                Icon(Icons.notifications_none, color: cs.primary),
              ],
            ),
            const SizedBox(height: 12),

            TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                prefixIcon: const Icon(Icons.search),
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                border:
                OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
            const SizedBox(height: 20),

            _sectionHeader(context, 'Continue Watching'),
            const SizedBox(height: 8),
            ...continueCourses.map((c) => _ContinueCard(course: c)),
            const SizedBox(height: 16),

            _sectionHeader(context, 'Categories', trailing: 'See All', onTrailingTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('See All Categories (demo)')),
              );
            }),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: -6,
              children: [
                _CategoryPill(
                  label: categoryName(Category.graphic),
                  selected: selected == Category.graphic,
                  onTap: () => setState(() =>
                  selected = selected == Category.graphic ? null : Category.graphic),
                ),
                _CategoryPill(
                  label: categoryName(Category.ui),
                  selected: selected == Category.ui,
                  onTap: () => setState(() =>
                  selected = selected == Category.ui ? null : Category.ui),
                ),
                _CategoryPill(
                  label: categoryName(Category.ux),
                  selected: selected == Category.ux,
                  onTap: () => setState(() =>
                  selected = selected == Category.ux ? null : Category.ux),
                ),
              ],
            ),
            const SizedBox(height: 16),

            _sectionHeader(context, 'Suggestions for You', trailing: 'See All', onTrailingTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('See All Suggestions (demo)')),
              );
            }),
            const SizedBox(height: 8),
            SizedBox(
              height: 170,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: _filteredSuggestions.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final c = _filteredSuggestions[index];
                  return _SuggestionTile(course: c);
                },
              ),
            ),
            const SizedBox(height: 16),

            _sectionHeader(context, 'Top Courses', trailing: 'See All', onTrailingTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('See All Top Courses (demo)')),
              );
            }),
            const SizedBox(height: 8),
            GridView.builder(
              shrinkWrap: true,
              itemCount: topCourses.length,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisExtent: 168, // puțin mai înalt ca să încapă titlul + rating
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemBuilder: (_, i) => _TopCourseCard(course: topCourses[i]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(BuildContext context, String title,
      {String? trailing, VoidCallback? onTrailingTap}) {
    final cs = Theme.of(context).colorScheme;
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: cs.onSurface,
            ),
          ),
        ),
        if (trailing != null)
          InkWell(
            onTap: onTrailingTap,
            child: Text(trailing,
                style: TextStyle(
                    fontSize: 13, fontWeight: FontWeight.w600, color: cs.primary)),
          ),
      ],
    );
  }
}

class _CategoryPill extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _CategoryPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(40),
      child: Chip(
        label: Text(label),
        backgroundColor: selected
            ? cs.primary.withOpacity(.12)
            : cs.surfaceContainerHighest.withOpacity(.55),
        shape: StadiumBorder(
          side: BorderSide(
              color: selected ? cs.primary : cs.outlineVariant, width: 1),
        ),
        labelStyle: TextStyle(
          fontSize: 12,
          color: selected ? cs.primary : cs.onSurface,
          fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10),
      ),
    );
  }
}

class _ContinueCard extends StatelessWidget {
  final Course course;
  const _ContinueCard({required this.course});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            appImage(course.image, w: 90, h: 60, radius: BorderRadius.circular(12)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(course.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style:
                      const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                  const SizedBox(height: 2),
                  Text(course.school,
                      style:
                      TextStyle(fontSize: 11, color: Theme.of(context).colorScheme.onSurfaceVariant)),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: const LinearProgressIndicator(value: 0.72, minHeight: 6),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: Icon(Icons.play_circle_fill, color: cs.primary),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Resume: ${course.title}')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SuggestionTile extends StatelessWidget {
  final Course course;
  const _SuggestionTile({required this.course});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      onTap: () => Navigator.pushNamed(context, CourseScreen.route, arguments: course),
      child: SizedBox(
        width: 230,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    appImage(course.image),
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Icon(Icons.bookmark_border,
                          color: Colors.white.withOpacity(.95)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(course.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style:
                const TextStyle(fontWeight: FontWeight.w800, fontSize: 13.5)),
            Text(course.school,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant)),
            Row(
              children: [
                const Icon(Icons.star, size: 14),
                const SizedBox(width: 4),
                Text(course.rating.toStringAsFixed(1),
                    style: const TextStyle(fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TopCourseCard extends StatelessWidget {
  final Course course;
  const _TopCourseCard({required this.course});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InkWell(
      onTap: () => Navigator.pushNamed(context, CourseScreen.route, arguments: course),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  appImage(course.image),
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Icon(Icons.bookmark_border,
                        color: Colors.white.withOpacity(.95)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            course.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800),
          ),
          Text(
            course.school,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 10.5, color: cs.onSurfaceVariant),
          ),
          const SizedBox(height: 2),
          Row(
            children: [
              const Icon(Icons.star, size: 13),
              const SizedBox(width: 3),
              Text(course.rating.toStringAsFixed(1),
                  style: const TextStyle(fontSize: 11.5)),
            ],
          ),
        ],
      ),
    );
  }
}

/* --------------------------- COURSE DETAIL SCREEN --------------------------- */

class CourseScreen extends StatefulWidget {
  static const route = '/course';
  const CourseScreen({super.key});

  @override
  State<CourseScreen> createState() => _CourseScreenState();
}

class _CourseScreenState extends State<CourseScreen> {
  bool readMore = false;

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: const Duration(seconds: 2)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Course c =
        ModalRoute.of(context)!.settings.arguments as Course? ?? courseTypography;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(),
          children: [
            Stack(
              children: [
                AspectRatio(aspectRatio: 16 / 9, child: appImage(c.image)),
                Positioned(
                  left: 12,
                  top: 12,
                  child: IconButton.filled(
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.black.withOpacity(.35),
                    ),
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                Positioned(
                  right: 12,
                  top: 12,
                  child: IconButton.filled(
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.black.withOpacity(.35),
                    ),
                    icon: const Icon(Icons.share, color: Colors.white),
                    onPressed: () => _snack('Link copied (demo)'),
                  ),
                ),
                Positioned.fill(
                  child: Center(
                    child: InkWell(
                      onTap: () => _snack('Playing preview (demo)'),
                      borderRadius: BorderRadius.circular(60),
                      child: CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.black.withOpacity(.45),
                        child: const Icon(Icons.play_arrow,
                            size: 36, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(c.title,
                            style: const TextStyle(
                                fontSize: 22, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 6),
                        Text(c.school,
                            style: TextStyle(
                                fontSize: 13, color: cs.onSurfaceVariant)),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Icon(Icons.people_alt_outlined, size: 16),
                            const SizedBox(width: 6),
                            Text('3.4k students already enrolled',
                                style: TextStyle(
                                    fontSize: 12,
                                    color: cs.onSurfaceVariant)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Text('${c.price.toStringAsFixed(0)}\$',
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.w800)),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text('Course Details',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: cs.onSurface)),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: RichText(
                text: TextSpan(
                  style: TextStyle(color: cs.onSurface),
                  children: [
                    TextSpan(
                      text: readMore
                          ? '${c.details} '
                          : '${c.details.substring(0, (c.details.length / 2).round())}… ',
                    ),
                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: InkWell(
                        onTap: () => setState(() => readMore = !readMore),
                        child: Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            readMore ? 'Read less' : 'Read More...',
                            style: TextStyle(
                                color: cs.primary, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: const [
                  _BulletRow(
                      icon: Icons.menu_book_outlined,
                      title: 'Lectures',
                      value: '50+ Lectures'),
                  _BulletRow(
                      icon: Icons.access_time,
                      title: 'Learning Time',
                      value: '4 Weeks'),
                  _BulletRow(
                      icon: Icons.verified_outlined,
                      title: 'Certification',
                      value: 'Online Certificate'),
                ],
              ),
            ),

            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text('Skills',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: cs.onSurface)),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 8,
                runSpacing: -6,
                children: [
                  ChipPill(text: 'Typography'),
                  ChipPill(text: 'Layout composition'),
                  ChipPill(text: 'Branding'),
                  ChipPill(text: 'Visual communication'),
                  ChipPill(text: 'Editorial design'),
                ],
              ),
            ),
            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: () async {
                    final didEnroll = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('Confirm enrollment'),
                        content: Text(
                            'Enroll to "${c.title}" for ${c.price.toStringAsFixed(0)}\$ ?'),
                        actions: [
                          TextButton(
                              onPressed: () => Navigator.pop(ctx, false),
                              child: const Text('Cancel')),
                          FilledButton(
                              onPressed: () => Navigator.pop(ctx, true),
                              child: const Text('Enroll')),
                        ],
                      ),
                    );
                    if (didEnroll == true) {
                      _snack('Enrolled successfully (demo)');
                    }
                  },
                  child: const Text('ENROLL NOW',
                      style:
                      TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: TextButton(
                onPressed: () => _snack('Free trial started (demo)'),
                child: const Text('Start your 7–day free Trial'),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _BulletRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  const _BulletRow(
      {required this.icon, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 20, color: cs.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Text(title,
                style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant)),
          ),
          Flexible(
            child: Text(
              value,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class ChipPill extends StatelessWidget {
  final String text;
  final VoidCallback? onTap; // ✅ Добавлено

  const ChipPill({
    super.key,
    required this.text,
    this.onTap, // ✅ Добавлено
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final pill = Chip(
      label: Text(text),
      backgroundColor: cs.surfaceContainerHighest.withValues(alpha: 0.55),
      shape: StadiumBorder(side: BorderSide(color: cs.outlineVariant)),
      labelStyle: TextStyle(fontSize: 12, color: cs.onSurface),
      padding: const EdgeInsets.symmetric(horizontal: 10),
    );

    return onTap == null
        ? pill
        : InkWell(
      borderRadius: BorderRadius.circular(40),
      onTap: onTap,
      child: pill,
    );
  }
}
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        backgroundColor: cs.surfaceContainerHighest,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 45,
              backgroundImage: AssetImage('assets/images/imeg1.jpg'),
            ),
            const SizedBox(height: 12),
            Text('Artur Designer',
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: cs.onSurface)),
            Text('UI/UX Enthusiast',
                style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13)),
            const SizedBox(height: 20),
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
              child: ListTile(
                leading: Icon(Icons.star, color: cs.primary),
                title: const Text('Achievements'),
                subtitle: const Text('Completed 12 courses'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Achievements opened (demo)'))),
              ),
            ),
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
              child: ListTile(
                leading: Icon(Icons.settings, color: cs.primary),
                title: const Text('Settings'),
                subtitle: const Text('App preferences and theme'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Settings opened (demo)'))),
              ),
            ),
            const Spacer(),
            ElevatedButton.icon(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Logged out (demo)'))),
              icon: const Icon(Icons.logout),
              label: const Text('LOG OUT'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                backgroundColor: cs.errorContainer,
                foregroundColor: cs.onErrorContainer,
              ),
            )
          ],
        ),
      ),
    );
  }
}
