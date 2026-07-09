import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../widgets/kemet_nav_bar.dart';
import '../widgets/hero_section.dart';
import '../widgets/philosophy_section.dart';
import '../widgets/signature_journeys_section.dart';
import '../widgets/expedition_section.dart';
import '../widgets/footer_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.backgroundBlack,
      extendBodyBehindAppBar: true,
      appBar: KemetNavBar(
        onMenuTap: () => _scaffoldKey.currentState?.openEndDrawer(),
      ),
      endDrawer: const KemetDrawer(),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            HeroSection(
              onDiscoverTap: () {
                // TODO: navigate to Expeditions screen with GoRouter
                // context.push('/expeditions');
              },
            ),
            const PhilosophySection(),
            const SignatureJourneysSection(),
            const ExpeditionsTeaserSection(),
            const FooterSection(),
          ],
        ),
      ),
    );
  }
}