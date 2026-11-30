
import 'package:flutter/material.dart';

class BlogDetailPage extends StatelessWidget {
  final String title;
  final String category;
  final String imageUrl;
  final String? date;

  const BlogDetailPage({
    super.key,
    required this.title,
    required this.category,
    required this.imageUrl,
    this.date,
  });

  static const Color navy = Color(0xFF101C36);
  static const Color orange = Color(0xFFD97745);
  static const Color lightBg = Color(0xFFF7F8FC);
  static const Color textColor = Color(0xFF596276);

  static const Map<String, List<_ArticleSection>> articles = {
    'Why “Smart” AI Isn’t Always Useful, But Practical AI Always Wins': [
      _ArticleSection(
        'Introduction',
        'Artificial Intelligence is changing the way businesses operate, communicate and solve problems. From automated workflows to intelligent assistants, AI offers opportunities to improve productivity. However, adopting the most advanced technology does not automatically guarantee better results.',
      ),
      _ArticleSection(
        'The Problem with AI That Is Smart but Not Useful',
        'Many organizations become attracted to complex AI systems because of their advanced features. Yet a solution can be technically impressive while failing to address the actual needs of its users. Unnecessary complexity can increase costs, create confusion and make everyday workflows harder.',
      ),
      _ArticleSection(
        'Why Practical AI Makes a Difference',
        'Practical AI starts with a real problem. It focuses on helping people complete tasks faster, make better decisions and reduce repetitive work. A useful AI solution should fit naturally into existing processes and deliver measurable value.',
      ),
      _ArticleSection(
        'Building AI Around Real Business Needs',
        'Successful AI implementation begins by identifying challenges, understanding users and selecting the right technology. Businesses should evaluate accuracy, usability, security and long-term maintenance before introducing an AI-powered solution.',
      ),
      _ArticleSection(
        'Final Thoughts',
        'The future of AI is not simply about building smarter systems. It is about creating technology that makes a meaningful difference. At Bitstorm, we believe practical innovation should always begin with purpose.',
      ),
    ],

    'Beyond the Build: How Bitstorm Creates with Purpose': [
      _ArticleSection(
        'Introduction',
        'Building a digital product is about more than writing code or delivering a collection of features. Every successful solution begins with a clear purpose, an understanding of its users and a vision of the problem it is designed to solve.',
      ),
      _ArticleSection(
        'Understanding the Purpose',
        'Before development begins, it is important to understand the business objectives and user expectations. A clear direction helps teams make better decisions and ensures that every feature contributes to the bigger picture.',
      ),
      _ArticleSection(
        'Collaboration Makes Better Products',
        'Great digital experiences are created through collaboration. Designers, developers, strategists and clients bring different perspectives to the process. Open communication helps transform ideas into practical solutions.',
      ),
      _ArticleSection(
        'From Ideas to Meaningful Experiences',
        'The development process involves research, planning, design, implementation and continuous improvement. Each stage plays an important role in creating a product that is reliable, accessible and easy to use.',
      ),
      _ArticleSection(
        'Final Thoughts',
        'At Bitstorm, purpose guides the process. We believe that the best digital products are not simply built to exist; they are built to solve problems and create meaningful experiences.',
      ),
    ],

    'Behind Every Smooth Experience Is Brutal Simplicity': [
      _ArticleSection(
        'Introduction',
        'The best digital experiences often feel effortless. Users can find what they need, understand what to do and complete their tasks without unnecessary friction. Behind this simplicity is usually careful planning and thoughtful design.',
      ),
      _ArticleSection(
        'Why Simplicity Matters',
        'A complicated interface can overwhelm users and make even simple tasks difficult. Clear navigation, readable content and consistent visual patterns help people understand a product without needing extensive instructions.',
      ),
      _ArticleSection(
        'Removing Unnecessary Complexity',
        'Good design is not about adding more elements. It is about identifying what matters and removing distractions. Every button, image, interaction and section should have a clear purpose.',
      ),
      _ArticleSection(
        'Simplicity Requires Thoughtful Decisions',
        'Creating a simple experience takes research, testing and iteration. Designers need to understand user behavior, identify common difficulties and continuously refine the interface.',
      ),
      _ArticleSection(
        'Final Thoughts',
        'Simplicity is not the absence of design. It is the result of intentional design decisions. When complexity is handled behind the scenes, users experience clarity and confidence.',
      ),
    ],

    'Who Is a Creative Director? A Complete Guide to the Vision Behind Creativity': [
      _ArticleSection(
        'Introduction',
        'A creative director is responsible for shaping the creative vision of a project, brand or organization. This role connects ideas, storytelling and visual direction to create a consistent experience across different platforms.',
      ),
      _ArticleSection(
        'What Does a Creative Director Do?',
        'Creative directors guide teams, establish creative strategies, review concepts and ensure that the final output supports the project goals. They often work with designers, writers, marketers and other creative professionals.',
      ),
      _ArticleSection(
        'Essential Skills',
        'Strong communication, leadership, strategic thinking and creative problem-solving are important skills for this role. A creative director must also understand design principles, branding and the audience they are trying to reach.',
      ),
      _ArticleSection(
        'How to Become a Creative Director',
        'A common path involves developing practical creative skills, building a portfolio, gaining professional experience and gradually taking on leadership responsibilities. Learning to communicate a clear creative vision is just as important as technical ability.',
      ),
      _ArticleSection(
        'Final Thoughts',
        'Creative direction combines imagination with strategy. It is about helping a team move toward a shared vision and ensuring that creative work communicates the right message.',
      ),
    ],

    'How to Become a QA Engineer: A Comprehensive Guide for Aspiring Professionals': [
      _ArticleSection(
        'Introduction',
        'Quality Assurance engineers help ensure that software products work as expected. They identify defects, evaluate functionality and help development teams deliver reliable experiences to users.',
      ),
      _ArticleSection(
        'Understanding the QA Engineer Role',
        'QA engineers review requirements, prepare test cases, execute tests and document issues. Their work helps detect problems before software reaches its users.',
      ),
      _ArticleSection(
        'Important Skills to Learn',
        'A strong foundation in software testing concepts, analytical thinking, attention to detail and communication is valuable. Knowledge of programming, databases, APIs and version control can also help aspiring QA engineers.',
      ),
      _ArticleSection(
        'Manual and Automation Testing',
        'Manual testing involves checking software through direct interaction. Automation testing uses scripts and tools to repeat tests efficiently. Both approaches are useful, and the right choice depends on the project requirements.',
      ),
      _ArticleSection(
        'Starting Your QA Career',
        'Begin by learning testing fundamentals, practicing on sample applications and documenting test cases. Build a portfolio that demonstrates your testing approach and gradually explore automation tools.',
      ),
      _ArticleSection(
        'Final Thoughts',
        'QA engineering is an important part of software development. A curious mindset and a commitment to quality can help aspiring professionals build a strong foundation in this field.',
      ),
    ],

    'Software Engineer vs Software Developer: Understanding the Difference': [
      _ArticleSection(
        'Introduction',
        'Software engineer and software developer are two commonly used professional titles in the technology industry. Their responsibilities often overlap, but the terms can emphasize different aspects of building software.',
      ),
      _ArticleSection(
        'What Does a Software Developer Do?',
        'Software developers typically focus on designing, writing, testing and maintaining software features. They work with programming languages, frameworks and development tools to turn requirements into working applications.',
      ),
      _ArticleSection(
        'What Does a Software Engineer Do?',
        'Software engineers often approach software development from a broader systems perspective. They may consider architecture, scalability, reliability, performance and long-term maintainability alongside implementation.',
      ),
      _ArticleSection(
        'Key Differences',
        'The distinction is not universal. Many organizations use the titles interchangeably. In practice, responsibilities depend on the company, team structure, product and level of experience.',
      ),
      _ArticleSection(
        'Which Career Should You Choose?',
        'Rather than focusing only on job titles, aspiring professionals should build strong programming fundamentals, problem-solving skills and an understanding of software design. These skills are useful in both career paths.',
      ),
      _ArticleSection(
        'Final Thoughts',
        'Both roles contribute to creating useful software. Understanding the responsibilities behind a job description is more valuable than relying on its title alone.',
      ),
    ],

    'Avoid These 5 Design Software Errors': [
      _ArticleSection(
        'Introduction',
        'Design software gives creative professionals powerful tools to communicate ideas. However, using the right tool does not automatically produce great results. Small mistakes in the workflow can affect quality, consistency and productivity.',
      ),
      _ArticleSection(
        '1. Ignoring Document Organization',
        'Poorly named layers, missing groups and disorganized files make projects difficult to edit. A clear structure saves time and makes collaboration easier.',
      ),
      _ArticleSection(
        '2. Using Inconsistent Typography',
        'Too many font styles, inconsistent sizes and weak hierarchy can make a design difficult to read. Establishing a typography system helps maintain clarity.',
      ),
      _ArticleSection(
        '3. Forgetting Alignment and Spacing',
        'Uneven spacing and inconsistent alignment can make an interface or graphic feel unbalanced. Using grids and spacing guidelines improves visual consistency.',
      ),
      _ArticleSection(
        '4. Ignoring Export Settings',
        'Incorrect dimensions, file formats or compression settings can reduce image quality or cause compatibility issues. Always choose export settings according to the final platform.',
      ),
      _ArticleSection(
        '5. Skipping Review and Testing',
        'A design should be checked at different sizes and on relevant devices. Reviewing the final output helps identify visual issues before delivery.',
      ),
      _ArticleSection(
        'Final Thoughts',
        'Good design workflows combine creativity with discipline. Avoiding these common mistakes can make creative work more consistent and professional.',
      ),
    ],

    'The Evolution of 3D Gaming Spaces': [
      _ArticleSection(
        'Introduction',
        'Video game environments have evolved from simple two-dimensional backgrounds into detailed interactive worlds. Advances in graphics, computing power and game design have changed how players explore digital spaces.',
      ),
      _ArticleSection(
        'The Early Era of 3D Worlds',
        'Early 3D games introduced players to environments with depth and perspective. Although their graphics were limited, these experiences established new possibilities for exploration and interaction.',
      ),
      _ArticleSection(
        'More Detailed and Immersive Environments',
        'Modern game engines support advanced lighting, textures, physics and environmental effects. These features help developers create worlds that feel more believable and responsive.',
      ),
      _ArticleSection(
        'The Role of Game Engines',
        'Game engines provide tools for rendering, animation, physics and interaction. They help development teams build complex environments while managing performance and production workflows.',
      ),
      _ArticleSection(
        'What Comes Next?',
        'Real-time rendering, virtual reality, procedural generation and more powerful hardware continue to influence game environments. The goal is to create spaces that feel increasingly interactive and engaging.',
      ),
      _ArticleSection(
        'Final Thoughts',
        'The evolution of 3D gaming is a story of continuous experimentation. As technology advances, developers gain new ways to build worlds that invite players to explore.',
      ),
    ],

    'Accelerate Your WordPress Site Instantly!': [
      _ArticleSection(
        'Introduction',
        'Website speed affects how visitors experience a site. Slow loading pages can interrupt browsing, reduce engagement and make it harder for users to find information. Improving performance is therefore an important part of maintaining a WordPress website.',
      ),
      _ArticleSection(
        'Optimize Your Images',
        'Large image files can increase page loading time. Resize images to appropriate dimensions, use modern formats where supported and compress files without sacrificing too much visual quality.',
      ),
      _ArticleSection(
        'Use Caching',
        'Caching stores reusable versions of website content so that pages do not need to be generated from scratch for every visit. A suitable caching setup can improve response times.',
      ),
      _ArticleSection(
        'Review Plugins and Themes',
        'Too many plugins or poorly optimized themes can introduce unnecessary scripts and processing. Review installed plugins regularly and remove those that are not needed.',
      ),
      _ArticleSection(
        'Keep WordPress Updated',
        'Updates can include performance improvements, compatibility fixes and security enhancements. Keep WordPress, themes and plugins updated, and create backups before major changes.',
      ),
      _ArticleSection(
        'Measure and Monitor Performance',
        'Use website performance testing tools to identify slow pages, large resources and other bottlenecks. Test changes instead of assuming that every optimization will improve the result.',
      ),
      _ArticleSection(
        'Final Thoughts',
        'Website speed is an ongoing process rather than a one-time fix. Regular monitoring and thoughtful optimization help create a faster and more reliable WordPress experience.',
      ),
    ],
  };

  List<_ArticleSection> get sections =>
      articles[title] ?? const [
        _ArticleSection(
          'About This Article',
          'Explore this Bitstorm insight and discover ideas, practical perspectives and useful information from the world of technology and creativity.',
        ),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: navy,
            foregroundColor: Colors.white,
            elevation: 0,
            title: const Text(
              'BITSTORM / INSIGHTS',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
              ),
            ),
            leading: IconButton(
              tooltip: 'Back',
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () => Navigator.maybePop(context),
            ),
          ),

          SliverToBoxAdapter(
            child: _hero(),
          ),

          SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 850),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 55,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...sections.map(
                        (section) => Padding(
                          padding: const EdgeInsets.only(bottom: 32),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                section.heading,
                                style: const TextStyle(
                                  color: navy,
                                  fontSize: 24,
                                  height: 1.3,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              const SizedBox(height: 13),
                              Text(
                                section.body,
                                style: const TextStyle(
                                  color: textColor,
                                  fontSize: 16,
                                  height: 1.9,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                          color: lightBg,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: orange.withOpacity(0.25),
                          ),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'BITSTORM INSIGHT',
                              style: TextStyle(
                                color: orange,
                                fontSize: 11,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.5,
                              ),
                            ),
                            SizedBox(height: 12),
                            Text(
                              'Great ideas become meaningful when they '
                              'are transformed into practical solutions.',
                              style: TextStyle(
                                color: navy,
                                fontSize: 20,
                                height: 1.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 35),

                      Center(
                        child: OutlinedButton.icon(
                          onPressed: () => Navigator.maybePop(context),
                          icon: const Icon(Icons.arrow_back_rounded),
                          label: const Text('BACK TO ALL ARTICLES'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: orange,
                            side: const BorderSide(color: orange),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 17,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 50),
          ),
        ],
      ),
    );
  }

  Widget _hero() {
    return SizedBox(
      height: 420,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(color: navy);
            },
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  navy.withOpacity(0.35),
                  navy.withOpacity(0.94),
                ],
              ),
            ),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1050),
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: orange,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text(
                        category,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 34,
                        height: 1.2,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    if (date != null) ...[
                      const SizedBox(height: 15),
                      Text(
                        date!,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                    const SizedBox(height: 28),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ArticleSection {
  final String heading;
  final String body;

  const _ArticleSection(this.heading, this.body);
}
