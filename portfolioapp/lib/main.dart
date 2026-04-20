import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const PortfolioShowcaseApp());
}

class PortfolioShowcaseApp extends StatelessWidget {
  const PortfolioShowcaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portfolio Showcase',
      theme: AppTheme.lightTheme,
      home: const PortfolioHomePage(),
    );
  }
}

class AppTheme {
  static const Color primary = Color(0xFF6C63FF);
  static const Color secondary = Color(0xFF00C2A8);
  static const Color accent = Color(0xFFFFB84D);
  static const Color background = Color(0xFFF6F8FC);
  static const Color dark = Color(0xFF182033);
  static const Color muted = Color(0xFF6E768A);
  static const Color white = Colors.white;

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        primary: primary,
        secondary: secondary,
        brightness: Brightness.light,
      ),
      textTheme: TextTheme(
        headlineLarge: GoogleFonts.poppins(
          fontSize: 30,
          fontWeight: FontWeight.w700,
          color: dark,
        ),
        headlineSmall: GoogleFonts.poppins(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: dark,
        ),
        titleLarge: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: dark,
        ),
        titleMedium: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: dark,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 15,
          height: 1.6,
          color: dark,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 13.5,
          height: 1.5,
          color: muted,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          textStyle: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
    );
  }
}

class PortfolioHomePage extends StatefulWidget {
  const PortfolioHomePage({super.key});

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  final PageController _pageController = PageController(viewportFraction: 0.9);
  int currentPage = 0;

  final List<SkillData> skills = const [
    SkillData('Flutter', Icons.flutter_dash_rounded, 'Cross-platform app development with smooth UI.'),
    SkillData('Dart', Icons.code_rounded, 'Fast and clean language used to build Flutter apps.'),
    SkillData('C++', Icons.memory_rounded, 'Strong problem solving and DSA foundation.'),
    SkillData('Python', Icons.auto_awesome_rounded, 'Useful for scripting, automation, and backend utilities.'),
    SkillData('UI/UX', Icons.palette_outlined, 'Focus on attractive, usable, and modern interfaces.'),
    SkillData('GitHub', Icons.integration_instructions_rounded, 'Version control and project collaboration.'),
  ];

  final List<ProjectData> projects = const [
    ProjectData(
      title: 'Portfolio Showcase App',
      subtitle: 'Personal branding mobile experience',
      description: 'A premium portfolio app to showcase profile, projects, skills, and professional contact information with modern cards and smooth navigation.',
      tech: 'Flutter • Dart • Material 3',
      image: 'assets/portfolio.png',
      colors: [Color(0xFF6C63FF), Color(0xFF8B7CFF)],
    ),
    ProjectData(
      title: 'Task Manager Pro',
      subtitle: 'Productivity and planning app',
      description: 'A clean task manager concept focused on priorities, daily planning, progress tracking, and modern dashboard design.',
      tech: 'Flutter • UI Design • Local State',
      image: 'assets/task.png',
      colors: [Color(0xFF00C2A8), Color(0xFF47E1CC)],
    ),
    ProjectData(
      title: 'Weather Insight',
      subtitle: 'Elegant weather information app',
      description: 'A beautiful weather interface with strong typography, fast readability, and intuitive card-based content structure.',
      tech: 'Flutter • API Ready • Responsive UI',
      image: 'assets/weather.png',
      colors: [Color(0xFFFFB84D), Color(0xFFFFD27D)],
    ),
  ];

  Future<void> openLink(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open link')),
      );
    }
  }

  void showSkillDetail(SkillData skill) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.fromLTRB(24, 18, 24, 28),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 52,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: AppTheme.primary.withOpacity(0.12),
                    child: Icon(skill.icon, color: AppTheme.primary),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(skill.name,
                        style: Theme.of(context).textTheme.titleLarge),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(skill.description,
                  style: Theme.of(context).textTheme.bodyLarge),
            ],
          ),
        );
      },
    );
  }

  void openProject(ProjectData project) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProjectDetailPage(project: project),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Portfolio', style: textTheme.bodyMedium),
                      const SizedBox(height: 2),
                      Text('Priyanshu Tewatiya', style: textTheme.titleLarge),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 18,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.workspace_premium_rounded,
                        color: AppTheme.primary),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              _buildHeroCard(context),
              const SizedBox(height: 20),
              _buildQuickLinks(),
              const SizedBox(height: 24),
              _sectionTitle('Skills & Expertise'),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: skills
                    .map(
                      (skill) => ActionChip(
                        avatar: Icon(skill.icon, size: 18, color: AppTheme.primary),
                        backgroundColor: Colors.white,
                        side: BorderSide(color: AppTheme.primary.withOpacity(0.08)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        label: Text(
                          skill.name,
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.w600,
                            color: AppTheme.dark,
                          ),
                        ),
                        onPressed: () => showSkillDetail(skill),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _sectionTitle('Featured Projects'),
                  Text(
                    '${currentPage + 1}/${projects.length}',
                    style: textTheme.bodyMedium,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 275,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: projects.length,
                  onPageChanged: (value) {
                    setState(() {
                      currentPage = value;
                    });
                  },
                  itemBuilder: (context, index) {
                    final project = projects[index];
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 350),
                      curve: Curves.easeOut,
                      margin: EdgeInsets.only(
                        right: 12,
                        top: currentPage == index ? 0 : 16,
                        bottom: currentPage == index ? 0 : 16,
                      ),
                      child: GestureDetector(
                        onTap: () => openProject(project),
                        child: ProjectCard(project: project),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  projects.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: currentPage == index ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: currentPage == index
                          ? AppTheme.primary
                          : AppTheme.primary.withOpacity(0.22),
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 26),
              _sectionTitle('Contact Information'),
              const SizedBox(height: 12),
              _buildContactCard(context),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeroCard(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          colors: [Color(0xFF6C63FF), Color(0xFF00C2A8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primary.withOpacity(0.22),
            blurRadius: 28,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withOpacity(0.35), width: 2),
            ),
            child: const CircleAvatar(
              radius: 52,
              backgroundColor: Colors.white,
              backgroundImage: AssetImage('assets/Image_.png'),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Priyanshu Tewatiya',
            textAlign: TextAlign.center,
            style: textTheme.headlineSmall?.copyWith(
              color: Colors.white,
              fontSize: 26,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Flutter Developer • CS Student • Problem Solver',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: Colors.white.withOpacity(0.94),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'I build beautiful, functional, and user-friendly mobile applications that combine strong UI design with practical real-world features. I enjoy creating clean digital experiences that showcase skills, projects, and professional identity in a modern way.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: Colors.white.withOpacity(0.93),
              fontSize: 14,
              height: 1.65,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickLinks() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primary,
              foregroundColor: Colors.white,
            ),
            onPressed: () => openLink(
              'https://www.linkedin.com/in/priyanshu-tewatiya-29107b31a/',
            ),
            icon: const Icon(Icons.work_outline_rounded),
            label: const Text('LinkedIn'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.dark,
              foregroundColor: Colors.white,
            ),
            onPressed: () => openLink(
              'https://github.com/priyanshutewatiya',
            ),
            icon: const Icon(Icons.code_rounded),
            label: const Text('GitHub'),
          ),
        ),
      ],
    );
  }

  Widget _buildContactCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          ContactTile(
            icon: Icons.call_rounded,
            title: 'Phone',
            value: '7247818237',
            color: AppTheme.secondary,
          ),
          const SizedBox(height: 12),
          ContactTile(
            icon: Icons.mail_outline_rounded,
            title: 'Email',
            value: 'teotiapriyanshu1@gmail.com',
            color: AppTheme.primary,
          ),
          const SizedBox(height: 12),
          ContactTile(
            icon: Icons.person_outline_rounded,
            title: 'Name',
            value: 'Priyanshu Tewatiya',
            color: AppTheme.accent,
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Builder(
      builder: (context) => Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontSize: 19,
            ),
      ),
    );
  }
}

class ProjectCard extends StatelessWidget {
  final ProjectData project;

  const ProjectCard({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: project.colors.first.withOpacity(0.22),
            blurRadius: 24,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(project.image, fit: BoxFit.cover),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.12),
                    Colors.black.withOpacity(0.72),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    project.colors.first.withOpacity(0.25),
                    project.colors.last.withOpacity(0.12),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.16),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Text(
                      'Tap for details',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    project.title,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    project.subtitle,
                    style: GoogleFonts.inter(
                      color: Colors.white.withOpacity(0.94),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    project.tech,
                    style: GoogleFonts.inter(
                      color: Colors.white.withOpacity(0.92),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProjectDetailPage extends StatelessWidget {
  final ProjectData project;

  const ProjectDetailPage({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Project Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 240,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: project.colors.first.withOpacity(0.22),
                    blurRadius: 24,
                    offset: const Offset(0, 14),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(project.image, fit: BoxFit.cover),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.black.withOpacity(0.15),
                            Colors.black.withOpacity(0.65),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            Text(project.title,
                style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(
              project.subtitle,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppTheme.primary,
                  ),
            ),
            const SizedBox(height: 16),
            Text(project.description,
                style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 18),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.layers_outlined, color: AppTheme.secondary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Tech Stack: ${project.tech}',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back_rounded),
                label: const Text('Back to Portfolio'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ContactTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;

  const ContactTile({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.background,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: color.withOpacity(0.12),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: AppTheme.muted,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.dark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SkillData {
  final String name;
  final IconData icon;
  final String description;

  const SkillData(this.name, this.icon, this.description);
}

class ProjectData {
  final String title;
  final String subtitle;
  final String description;
  final String tech;
  final String image;
  final List<Color> colors;

  const ProjectData({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.tech,
    required this.image,
    required this.colors,
  });
}
