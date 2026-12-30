import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() => runApp(const JatakaTalesApp());

const sage = Color(0xFF557C68);
const deepGreen = Color(0xFF294C3B);
const cream = Color(0xFFF7F5EC);
const gold = Color(0xFFE4B95B);

class JatakaTalesApp extends StatelessWidget {
  const JatakaTalesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jataka Tales',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: cream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: sage,
          primary: deepGreen,
          secondary: gold,
          surface: cream,
        ),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: cream,
          foregroundColor: deepGreen,
          elevation: 0,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
            side: BorderSide(color: deepGreen.withValues(alpha: .07)),
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class JatakaStory {
  final int id;
  final String title;
  final String subtitle;
  final String category;
  final String emoji;
  final String moral;
  final List<String> paragraphs;
  final List<String> questions;
  final String titleNe;
  final String subtitleNe;
  final String categoryNe;
  final String moralNe;
  final List<String> paragraphsNe;
  final List<String> questionsNe;

  const JatakaStory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.emoji,
    required this.moral,
    required this.paragraphs,
    required this.questions,
    required this.titleNe,
    required this.subtitleNe,
    required this.categoryNe,
    required this.moralNe,
    required this.paragraphsNe,
    required this.questionsNe,
  });
}

const stories = <JatakaStory>[
  JatakaStory(
    id: 1,
    title: 'The Golden Deer',
    subtitle: 'A heart full of compassion',
    category: 'Compassion',
    emoji: '🦌',
    moral: 'True greatness is shown through kindness and compassion.',
    paragraphs: [
      'Long ago, a beautiful golden deer lived beside a quiet river. The deer was gentle and cared deeply for every creature in the forest.',
      'One day, a person fell into the rushing river. The golden deer heard the cries for help and hurried to the riverbank.',
      'Although the water was dangerous, the deer carefully helped the person reach the shore. The tired traveller was safe at last.',
      'The deer asked the traveller to remember that every living being deserves kindness. The traveller promised never to harm the deer or other animals.',
      'The forest became peaceful again, and the golden deer continued to help those in need.'
    ],
    questions: [
      'What did the golden deer do?',
      'What lesson did the traveller learn?',
      'Which quality does this story teach?'
    ],
    titleNe: 'सुनौलो मृग',
    subtitleNe: 'करुणाले भरिएको मन',
    categoryNe: 'करुणा',
    moralNe: 'साँचो महानता दया र करुणाबाट देखिन्छ।',
    paragraphsNe: [
      'धेरै पहिले एउटा शान्त नदीको किनारमा सुन्दर सुनौलो मृग बस्थ्यो। त्यो मृग कोमल स्वभावको थियो र वनका सबै प्राणीको ख्याल राख्थ्यो।',
      'एक दिन एक जना मानिस तीव्र गतिमा बगिरहेको नदीमा खसे। उसको सहयोगको पुकार सुनेर सुनौलो मृग तुरुन्तै नदी किनारमा पुग्यो।',
      'पानी खतरनाक भए पनि मृगले सावधानीपूर्वक ती मानिसलाई किनारसम्म पुग्न मद्दत गर्‍यो। थाकेको यात्रु सुरक्षित भयो।',
      'मृगले यात्रुलाई हरेक जीवप्रति दयालु हुन सम्झायो। यात्रुले मृग वा अरू जनावरलाई कहिल्यै हानि नगर्ने वाचा गर्‍यो।',
      'वन फेरि शान्त भयो र सुनौलो मृगले आवश्यक परेकालाई सहयोग गरिरह्यो।'
    ],
    questionsNe: [
      'सुनौलो मृगले के गर्‍यो?',
      'यात्रुले के पाठ सिक्यो?',
      'यस कथाले कुन गुण सिकाउँछ?'
    ],
  ),
  JatakaStory(
    id: 2,
    title: 'The Monkey King',
    subtitle: 'A brave and caring leader',
    category: 'Leadership',
    emoji: '🐒',
    moral: 'A good leader puts the well-being of others first.',
    paragraphs: [
      'In a green forest, a large troop of monkeys lived near a river. Their king was wise and always looked after the troop.',
      'A wide river separated the monkeys from a fruit tree filled with sweet fruit. The king found a safe way for everyone to cross.',
      'When danger appeared, the Monkey King used his own strength to help the others reach safety.',
      'The monkeys remembered his courage and care. They learned that leadership is not about being powerful; it is about helping others.'
    ],
    questions: [
      'What kind of king was the monkey?',
      'How did he help his troop?',
      'What makes someone a good leader?'
    ],
    titleNe: 'बाँदर राजा',
    subtitleNe: 'बहादुर र ख्याल राख्ने नेता',
    categoryNe: 'नेतृत्व',
    moralNe: 'असल नेताले सबैभन्दा पहिले अरूको हितको ख्याल राख्छ।',
    paragraphsNe: [
      'हरियाली वनमा बाँदरहरूको ठूलो समूह बस्थ्यो। उनीहरूका राजा बुद्धिमान थिए र सधैँ आफ्नो समूहको हेरचाह गर्थे।',
      'नदीपारि मीठा फलले भरिएको रूख थियो। सबै बाँदरलाई सुरक्षित रूपमा त्यहाँ पुर्‍याउने उपाय राजाले खोजे।',
      'खतरा देखा पर्दा बाँदर राजाले आफ्नो बल प्रयोग गरेर अरूलाई सुरक्षित ठाउँमा पुग्न सहयोग गरे।',
      'बाँदरहरूले उनको साहस र माया सम्झिरहे। उनीहरूले नेतृत्व भनेको शक्तिशाली हुनु मात्र होइन, अरूलाई सहयोग गर्नु पनि हो भन्ने बुझे।'
    ],
    questionsNe: [
      'बाँदर राजा कस्तो स्वभावका थिए?',
      'उनले आफ्नो समूहलाई कसरी सहयोग गरे?',
      'असल नेता बन्न के आवश्यक हुन्छ?'
    ],
  ),
  JatakaStory(
    id: 3,
    title: 'The Banyan Deer',
    subtitle: 'Mercy changes hearts',
    category: 'Kindness',
    emoji: '🌳',
    moral: 'Mercy and understanding can inspire others to do good.',
    paragraphs: [
      'Two groups of deer lived in a forest. One group followed the Banyan Deer, who was thoughtful and gentle.',
      'A ruler often sent hunters into the forest. The deer lived in fear, and the Banyan Deer wished to end their suffering.',
      'The Banyan Deer approached the ruler and spoke calmly about the fear experienced by the animals.',
      'The ruler was moved by the deer’s courage and compassion. He decided that the deer should live without being hunted.',
      'The forest became a safer place for all.'
    ],
    questions: [
      'Why were the deer afraid?',
      'How did the Banyan Deer respond?',
      'What can we learn about solving problems peacefully?'
    ],
    titleNe: 'न्यग्रोध मृग',
    subtitleNe: 'दयाले मन परिवर्तन गर्छ',
    categoryNe: 'दयालु व्यवहार',
    moralNe: 'दया र समझदारीले अरूलाई पनि असल काम गर्न प्रेरित गर्न सक्छ।',
    paragraphsNe: [
      'एउटा वनमा मृगका दुई समूह बस्थे। एउटा समूहको नेतृत्व न्यग्रोध मृगले गर्थ्यो, जो विचारशील र दयालु थियो।',
      'एक शासकले प्रायः शिकारीहरूलाई वनमा पठाउँथे। मृगहरू डरमा बाँच्थे र न्यग्रोध मृग उनीहरूको दुःख अन्त्य गर्न चाहन्थ्यो।',
      'न्यग्रोध मृग शासककहाँ गयो र जनावरहरूले भोगिरहेको डरबारे शान्तिपूर्वक कुरा गर्‍यो।',
      'मृगको साहस र करुणाले शासकको मन छोयो। उनले मृगहरूलाई नमार्ने निर्णय गरे।',
      'त्यसपछि वन सबैका लागि अझ सुरक्षित बन्यो।'
    ],
    questionsNe: [
      'मृगहरू किन डराएका थिए?',
      'न्यग्रोध मृगले के गर्‍यो?',
      'समस्या शान्तिपूर्वक समाधान गर्दा के फाइदा हुन्छ?'
    ],
  ),
  JatakaStory(
    id: 4,
    title: 'The Wise Rabbit',
    subtitle: 'Generosity from the heart',
    category: 'Generosity',
    emoji: '🐇',
    moral: 'Generosity is giving with a sincere and caring heart.',
    paragraphs: [
      'A rabbit lived with friends in a forest. They believed that helping a guest was a good and noble thing.',
      'One day, a visitor came to meet the animals. Each friend offered what they could find.',
      'The rabbit had very little to give, but wanted to show the visitor a generous heart.',
      'The visitor revealed that the meeting was a test of kindness. The rabbit’s sincere intention was praised.',
      'The friends learned that generosity is not measured only by the size of a gift.'
    ],
    questions: [
      'What did the friends want to do?',
      'Why was the rabbit’s intention important?',
      'Can a small act be generous?'
    ],
    titleNe: 'बुद्धिमान खरायो',
    subtitleNe: 'मनदेखि गरिएको दान',
    categoryNe: 'उदारता',
    moralNe: 'उदारता भनेको साँचो मनले दिनु हो।',
    paragraphsNe: [
      'एउटा वनमा खरायो आफ्ना साथीहरूसँग बस्थ्यो। पाहुनालाई सहयोग गर्नु राम्रो काम हो भन्ने उनीहरूको विश्वास थियो।',
      'एक दिन एक पाहुना जनावरहरूलाई भेट्न आयो। प्रत्येक साथीले आफूले भेटेको खानेकुरा दिन खोज्यो।',
      'खरायोसँग दिनका लागि धेरै कुरा थिएन, तर ऊ पाहुनालाई सहयोग गर्न चाहन्थ्यो।',
      'पाहुनाले उनीहरूको दयालु मनको प्रशंसा गर्‍यो। साथीहरूले दानको मूल्य उपहारको आकारले मात्र निर्धारण हुँदैन भन्ने सिके।'
    ],
    questionsNe: [
      'साथीहरूले के गर्न चाहन्थे?',
      'खरायोको मनसाय किन महत्त्वपूर्ण थियो?',
      'सानो सहयोग पनि उदार हुन सक्छ?'
    ],
  ),
  JatakaStory(
    id: 5,
    title: 'The Loyal Elephant',
    subtitle: 'Friendship and gratitude',
    category: 'Friendship',
    emoji: '🐘',
    moral: 'Remember kindness and treat friends with gratitude.',
    paragraphs: [
      'A gentle elephant lived near a village. The elephant was known for being patient and helpful.',
      'A traveller once became lost in the forest. The elephant guided the traveller toward a safe path.',
      'Later, the traveller returned to the forest and brought food and water for the animals during a dry season.',
      'The elephant and the traveller became friends. Their friendship grew through helpful actions and gratitude.'
    ],
    questions: [
      'How did the elephant help the traveller?',
      'How did the traveller show gratitude?',
      'What helps friendship grow?'
    ],
    titleNe: 'वफादार हात्ती',
    subtitleNe: 'मित्रता र कृतज्ञता',
    categoryNe: 'मित्रता',
    moralNe: 'अरूको सहयोग सम्झनुहोस् र कृतज्ञतापूर्वक व्यवहार गर्नुहोस्।',
    paragraphsNe: [
      'एउटा गाउँनजिकको वनमा दयालु हात्ती बस्थ्यो। ऊ धैर्यवान् र सहयोगी स्वभावका लागि चिनिन्थ्यो।',
      'एक दिन एक यात्रु वनमा बाटो बिराएर अलमलियो। हात्तीले उसलाई सुरक्षित बाटो देखायो।',
      'पछि त्यो यात्रु फेरि वनमा आयो र सुख्खा मौसममा जनावरहरूका लागि खाना र पानी ल्यायो।',
      'हात्ती र यात्रु असल मित्र बने। सहयोग र कृतज्ञताले उनीहरूको मित्रता बलियो भयो।'
    ],
    questionsNe: [
      'हात्तीले यात्रुलाई कसरी सहयोग गर्‍यो?',
      'यात्रुले कसरी कृतज्ञता देखायो?',
      'मित्रता कसरी बलियो हुन्छ?'
    ],
  ),
  JatakaStory(
    id: 6,
    title: 'The Quail and the Hunter',
    subtitle: 'Strength in working together',
    category: 'Unity',
    emoji: '🐦',
    moral: 'Cooperation makes difficult challenges easier.',
    paragraphs: [
      'A family of quails lived together in a grassy field. A wise elder reminded them to stay united.',
      'When a net fell over the birds, they remembered the advice. Instead of struggling separately, they worked together.',
      'The quails lifted the net as one group and flew away. Their teamwork helped them escape.',
      'They understood that cooperation and listening to good advice can protect a community.'
    ],
    questions: [
      'What advice did the elder give?',
      'How did the quails escape?',
      'When can teamwork help you?'
    ],
    titleNe: 'बट्टाई र शिकारी',
    subtitleNe: 'एकतामा शक्ति',
    categoryNe: 'एकता',
    moralNe: 'मिलेर काम गर्दा कठिन चुनौती पनि सजिलो बन्न सक्छ।',
    paragraphsNe: [
      'घाँसे मैदानमा बट्टाई चराहरूको एउटा परिवार बस्थ्यो। परिवारका ज्येष्ठ चराले सधैँ एकताबद्ध रहन सम्झाउँथे।',
      'एक दिन चराहरूमाथि जाल खस्यो। उनीहरूले ज्येष्ठ चराको सल्लाह सम्झे र छुट्टाछुट्टै संघर्ष गर्नुको सट्टा मिलेर काम गरे।',
      'सबै चराले एकैसाथ जाल उठाए र उडेर सुरक्षित ठाउँमा पुगे। उनीहरूको एकताले उनीहरूलाई बचायो।',
      'उनीहरूले सहकार्य र राम्रो सल्लाह सुन्नुको महत्त्व बुझे।'
    ],
    questionsNe: [
      'ज्येष्ठ चराले के सल्लाह दिएका थिए?',
      'बट्टाईहरू कसरी उम्किए?',
      'तपाईंलाई कहिले समूहमा काम गर्दा सहयोग मिल्छ?'
    ],
  ),
  JatakaStory(
    id: 7,
    title: 'The Wise Parrot',
    subtitle: 'Care for the world around you',
    category: 'Responsibility',
    emoji: '🦜',
    moral: 'Care for nature and do what you can to help.',
    paragraphs: [
      'A colourful parrot lived in a large forest with many animals. It loved the trees that gave everyone shade and food.',
      'One day, a small fire began among dry leaves. The parrot flew to a nearby stream and carried drops of water in its beak.',
      'Other animals saw the parrot trying to help. Together they called for help and worked safely to protect the forest.',
      'The fire was brought under control. The animals learned that caring for nature is a responsibility shared by everyone.'
    ],
    questions: [
      'Why did the parrot care about the forest?',
      'How did the other animals help?',
      'Name one way to care for nature.'
    ],
    titleNe: 'बुद्धिमान सुगा',
    subtitleNe: 'आफ्नो वरिपरिको संसारको हेरचाह',
    categoryNe: 'जिम्मेवारी',
    moralNe: 'प्रकृतिको हेरचाह गर्नुहोस् र आफूले सक्ने सहयोग गर्नुहोस्।',
    paragraphsNe: [
      'धेरै जनावर बस्ने ठूलो वनमा एउटा रङ्गीचङ्गी सुगा बस्थ्यो। सबैलाई छाया र खाना दिने रूखहरू उसलाई प्रिय थिए।',
      'एक दिन सुकेका पातहरूमा सानो आगो लाग्यो। सुगा नजिकैको खोलामा उडेर गयो र आफ्नो चुच्चोमा पानीका थोपा बोकेर ल्यायो।',
      'अरू जनावरले सुगाको प्रयास देखे। उनीहरूले सुरक्षित रूपमा सहयोग मागे र वन जोगाउन मिलेर काम गरे।',
      'आगो नियन्त्रणमा आयो। प्रकृतिको हेरचाह सबैको साझा जिम्मेवारी हो भन्ने कुरा जनावरहरूले बुझे।'
    ],
    questionsNe: [
      'सुगाले वनको किन ख्याल राख्थ्यो?',
      'अरू जनावरले कसरी सहयोग गरे?',
      'प्रकृतिको हेरचाह गर्ने एउटा उपाय बताउनुहोस्।'
    ],
  ),
  JatakaStory(
    id: 8,
    title: 'The Merchant and the Parrot',
    subtitle: 'The value of honesty',
    category: 'Honesty',
    emoji: '🪶',
    moral: 'Honesty builds trust and strong relationships.',
    paragraphs: [
      'A merchant travelled with a clever parrot. The parrot often reminded the merchant to speak truthfully.',
      'One day, the merchant was offered a chance to make money by telling a lie. He paused and remembered the parrot’s advice.',
      'He chose to tell the truth, even though it was not the easiest choice.',
      'The people around him learned that they could trust his words. The merchant discovered that honesty brings lasting respect.'
    ],
    questions: [
      'What choice did the merchant face?',
      'What did he decide to do?',
      'Why is trust important?'
    ],
    titleNe: 'व्यापारी र सुगा',
    subtitleNe: 'इमानदारीको महत्त्व',
    categoryNe: 'इमानदारी',
    moralNe: 'इमानदारीले विश्वास र बलियो सम्बन्ध निर्माण गर्छ।',
    paragraphsNe: [
      'एक व्यापारी एउटा बुद्धिमान् सुगासँग यात्रा गर्थ्यो। सुगाले व्यापारीलाई सधैँ सत्य बोल्न सम्झाउँथ्यो।',
      'एक दिन व्यापारीलाई झूट बोलेर पैसा कमाउने अवसर आयो। उसले सुगाको सल्लाह सम्झियो।',
      'उसले सजिलो बाटो रोज्नुको सट्टा सत्य बोल्ने निर्णय गर्‍यो।',
      'वरिपरिका मानिसले उसको कुरा विश्वास गर्न थाले। व्यापारीले इमानदारीले दीर्घकालीन सम्मान दिलाउँछ भन्ने बुझ्यो।'
    ],
    questionsNe: [
      'व्यापारीसामु कस्तो निर्णय थियो?',
      'उसले के गर्ने निर्णय गर्‍यो?',
      'विश्वास किन महत्त्वपूर्ण हुन्छ?'
    ],
  ),
  JatakaStory(
    id: 9,
    title: 'The Hare and the Moon',
    subtitle: 'A story of selfless giving',
    category: 'Generosity',
    emoji: '🌕',
    moral: 'A caring heart is more precious than a grand gift.',
    paragraphs: [
      'A hare and three friends lived in a forest. They agreed to share food with anyone who needed help.',
      'One evening, a visitor came to the forest asking for something to eat. The friends each tried to offer food.',
      'The hare had no food to share, but its wish to help was sincere. The visitor praised the hare’s generous spirit.',
      'In this traditional tale, the hare is remembered in the image of the moon as a symbol of generosity.'
    ],
    questions: [
      'What promise did the friends make?',
      'What did the hare want to show?',
      'What does generosity mean to you?'
    ],
    titleNe: 'खरायो र चन्द्रमा',
    subtitleNe: 'निःस्वार्थ दानको कथा',
    categoryNe: 'उदारता',
    moralNe: 'दयालु मन ठूलो उपहारभन्दा पनि मूल्यवान् हुन्छ।',
    paragraphsNe: [
      'एउटा वनमा खरायो र उसका तीन साथी बस्थे। आवश्यक परेका जोसुकैलाई खाना बाँड्ने उनीहरूको सहमति थियो।',
      'एक साँझ एक पाहुना वनमा खाना माग्दै आयो। प्रत्येक साथीले आफूले सक्ने खानेकुरा दिन खोज्यो।',
      'खरायोसँग बाँड्न खाना थिएन, तर उसको सहयोग गर्ने इच्छा साँचो थियो। पाहुनाले खरायोको उदार मनको प्रशंसा गर्‍यो।',
      'यस परम्परागत कथामा खरायोलाई उदारताको प्रतीकका रूपमा चन्द्रमामा सम्झिने गरिन्छ।'
    ],
    questionsNe: [
      'साथीहरूले के वाचा गरेका थिए?',
      'खरायोले के देखाउन चाहन्थ्यो?',
      'तपाईंका लागि उदारताको अर्थ के हो?'
    ],
  ),
  JatakaStory(
    id: 10,
    title: 'The Two Friends',
    subtitle: 'Wisdom and choosing good company',
    category: 'Wisdom',
    emoji: '🐘',
    moral: 'Good friends encourage wise, kind and thoughtful actions.',
    paragraphs: [
      'Two young animals lived in the same forest. One liked to rush into every situation, while the other preferred to think first.',
      'When they found a strange path, the first friend wanted to run ahead. The second suggested that they look carefully for signs of danger.',
      'They examined the path together and found a safer way around a muddy area.',
      'Both friends learned that listening, thinking and helping one another can lead to wiser choices.'
    ],
    questions: [
      'How were the two friends different?',
      'What helped them find a safer path?',
      'What makes a friendship helpful?'
    ],
    titleNe: 'दुई मित्र',
    subtitleNe: 'बुद्धिमत्ता र असल संगत',
    categoryNe: 'प्रज्ञा',
    moralNe: 'असल मित्रले बुद्धिमानी, दयालु र विचारशील काम गर्न प्रेरित गर्छ।',
    paragraphsNe: [
      'एउटै वनमा दुई जना जनावर साथी बस्थे। एउटा साथी हरेक काम हतारमा गर्न चाहन्थ्यो भने अर्कोले पहिले सोच्न रुचाउँथ्यो।',
      'एक दिन उनीहरूले एउटा अनौठो बाटो भेटे। पहिलो साथी अगाडि दौडिन चाहन्थ्यो, तर दोस्रोले खतरा छ कि भनेर ध्यानपूर्वक हेर्न सुझाव दियो।',
      'उनीहरूले बाटो जाँच गरे र हिलो भएको ठाउँलाई छल्दै सुरक्षित बाटो भेट्टाए।',
      'सुन्ने, सोच्ने र एकअर्कालाई सहयोग गर्ने बानीले बुद्धिमानी निर्णय गर्न मद्दत गर्छ भन्ने दुवैले बुझे।'
    ],
    questionsNe: [
      'दुई साथीको स्वभावमा के फरक थियो?',
      'उनीहरूले सुरक्षित बाटो कसरी भेट्टाए?',
      'असल मित्रताले कसरी सहयोग गर्छ?'
    ],
  ),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tab = 0;
  Set<int> favourites = {};
  bool loading = true;
  bool nepali = false;

  @override
  void initState() {
    super.initState();
    _loadFavourites();
  }

  Future<void> _loadFavourites() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList('favourite_stories') ?? [];
    if (!mounted) return;
    setState(() {
      favourites = saved.map(int.parse).toSet();
      loading = false;
    });
  }

  Future<void> _toggleFavourite(int id) async {
    setState(() {
      if (!favourites.add(id)) favourites.remove(id);
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      'favourite_stories',
      favourites.map((e) => e.toString()).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _homePage(),
      _libraryPage(),
      _favouritesPage(),
      const AboutPage(),
    ];
    return Scaffold(
      body: SafeArea(child: pages[tab]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        backgroundColor: Colors.white,
        indicatorColor: sage.withValues(alpha: .15),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.menu_book_rounded), label: 'Stories'),
          NavigationDestination(icon: Icon(Icons.favorite_rounded), label: 'Saved'),
          NavigationDestination(icon: Icon(Icons.info_outline_rounded), label: 'About'),
        ],
      ),
    );
  }

  Widget _homePage() {
    final featured = stories.first;
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 18, 22, 8),
            child: Row(
              children: [
                Container(
                  width: 46, height: 46,
                  decoration: BoxDecoration(color: sage.withValues(alpha: .14), borderRadius: BorderRadius.circular(16)),
                  child: const Icon(Icons.spa_rounded, color: deepGreen, size: 27),
                ),
                const SizedBox(width: 12),
                const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(nepali ? 'जातक कथाहरू' : 'JATAKA TALES', style: TextStyle(fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.w800, color: sage)),
                  Text(nepali ? 'असल मन बनाउने कथाहरू' : 'Stories that grow kind hearts', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: deepGreen)),
                ])),
                IconButton(onPressed: () => setState(() => tab = 3), icon: const Icon(Icons.help_outline_rounded, color: deepGreen)),
                TextButton(
                  onPressed: () => setState(() => nepali = !nepali),
                  child: Text(nepali ? 'नेपाली' : 'EN', style: const TextStyle(fontWeight: FontWeight.w900, color: deepGreen)),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
            child: Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [deepGreen, sage], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('A LITTLE STORY,\nA BIG LESSON.', style: TextStyle(color: Colors.white, fontSize: 25, height: 1.18, fontWeight: FontWeight.w900)),
                const SizedBox(height: 10),
                Text(nepali ? 'दया, साहस र बुद्धिमत्ताका प्रेरणादायी कथा पढ्नुहोस्।' : 'Discover timeless tales about kindness, courage and wisdom.', style: TextStyle(color: Colors.white.withValues(alpha: .9), fontSize: 14, height: 1.45)),
                const SizedBox(height: 18),
                FilledButton.icon(
                  style: FilledButton.styleFrom(backgroundColor: cream, foregroundColor: deepGreen),
                  onPressed: () => _openStory(featured),
                  icon: const Icon(Icons.auto_stories_rounded),
                  label: Text(nepali ? 'आजको कथा पढ्नुहोस्' : 'Read today’s story'),
                ),
              ]),
            ),
          ),
        ),
        SliverToBoxAdapter(child: _sectionHeader(nepali ? 'असल गुणहरू' : 'Explore by value', nepali ? 'जीवनका साना-साना शिक्षा' : 'Little lessons for life')),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 105,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              children: [
                _valueChip('💚', 'Kindness', 'Kindness'),
                _valueChip('🤝', 'Friendship', 'Friendship'),
                _valueChip('🌱', 'Wisdom', 'Wisdom'),
                _valueChip('🕊️', 'Honesty', 'Honesty'),
                _valueChip('🌟', 'Generosity', 'Generosity'),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(child: _sectionHeader(nepali ? 'लोकप्रिय कथाहरू' : 'Popular stories', nepali ? 'एउटा कथा छान्नुहोस्' : 'Choose a story to begin')),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _storyCard(stories[index]),
              childCount: 4,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, mainAxisSpacing: 13, crossAxisSpacing: 13, childAspectRatio: .92,
            ),
          ),
        ),
      ],
    );
  }

  Widget _sectionHeader(String title, String subtitle) => Padding(
    padding: const EdgeInsets.fromLTRB(22, 8, 22, 14),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: deepGreen)),
      const SizedBox(height: 3),
      Text(subtitle, style: TextStyle(color: Colors.black.withValues(alpha: .55), fontSize: 13)),
    ]),
  );

  Widget _valueChip(String emoji, String label, String category) => Padding(
    padding: const EdgeInsets.only(right: 10),
    child: InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () { setState(() => tab = 1); },
      child: Container(
        width: 92,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(emoji, style: const TextStyle(fontSize: 26)),
          const SizedBox(height: 5),
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: deepGreen)),
        ]),
      ),
    ),
  );

  Widget _storyCard(JatakaStory story) => InkWell(
    borderRadius: BorderRadius.circular(22),
    onTap: () => _openStory(story),
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Center(child: Text(story.emoji, style: const TextStyle(fontSize: 54)))),
          Text(nepali ? story.titleNe : story.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800, color: deepGreen, fontSize: 14)),
          const SizedBox(height: 4),
          Text(nepali ? story.categoryNe : story.category, style: const TextStyle(color: sage, fontSize: 11, fontWeight: FontWeight.w700)),
        ]),
      ),
    ),
  );

  Widget _libraryPage() => _listPage(nepali ? 'कथा संग्रह' : 'Story Library', stories);

  Widget _favouritesPage() => _listPage(nepali ? 'मनपर्ने कथाहरू' : 'My Favourite Stories', stories.where((s) => favourites.contains(s.id)).toList());

  Widget _listPage(String title, List<JatakaStory> list) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(padding: const EdgeInsets.fromLTRB(22, 24, 22, 16), child: Text(title, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900, color: deepGreen))),
      Expanded(
        child: list.isEmpty
          ? Center(child: Column(mainAxisSize: MainAxisSize.min, children: const [
              Icon(Icons.bookmark_border_rounded, size: 54, color: sage),
              SizedBox(height: 10),
              Text(nepali ? 'अहिलेसम्म कथा सुरक्षित गरिएको छैन' : 'No saved stories yet', style: TextStyle(color: deepGreen, fontWeight: FontWeight.w700)),
              Text(nepali ? 'कथा सुरक्षित गर्न मुटुको चिन्ह थिच्नुहोस्।' : 'Tap the heart on a story to save it.', style: TextStyle(color: Colors.black54)),
            ]))
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              itemCount: list.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, i) => ListTile(
                tileColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                leading: CircleAvatar(backgroundColor: sage.withValues(alpha: .12), child: Text(list[i].emoji, style: const TextStyle(fontSize: 23))),
                title: Text(nepali ? list[i].titleNe : list[i].title, style: const TextStyle(fontWeight: FontWeight.w800, color: deepGreen)),
                subtitle: Text(nepali ? list[i].subtitleNe : list[i].subtitle),
                trailing: const Icon(Icons.chevron_right_rounded, color: sage),
                onTap: () => _openStory(list[i]),
              ),
            ),
      ),
    ],
  );

  void _openStory(JatakaStory story) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => StoryPage(
        story: story,
        nepali: nepali,
        isFavourite: favourites.contains(story.id),
        onFavourite: () => _toggleFavourite(story.id),
      ),
    )).then((_) => setState(() {}));
  }
}

class StoryPage extends StatefulWidget {
  final JatakaStory story;
  final bool nepali;
  final bool isFavourite;
  final VoidCallback onFavourite;
  const StoryPage({super.key, required this.story, required this.nepali, required this.isFavourite, required this.onFavourite});
  @override
  State<StoryPage> createState() => _StoryPageState();
}

class _StoryPageState extends State<StoryPage> {
  final FlutterTts tts = FlutterTts();
  bool speaking = false;
  double fontSize = 18;
  bool favourite = false;

  @override
  void initState() {
    super.initState();
    favourite = widget.isFavourite;
    tts.setLanguage('en-US');
    tts.setSpeechRate(.42);
    tts.setCompletionHandler(() { if (mounted) setState(() => speaking = false); });
  }

  @override
  void dispose() {
    tts.stop();
    super.dispose();
  }

  Future<void> _speak() async {
    if (speaking) {
      await tts.stop();
      setState(() => speaking = false);
    } else {
      setState(() => speaking = true);
      await tts.speak(widget.story.paragraphs.join(' '));
    }
  }

  @override
  Widget build(BuildContext context) {
    final story = widget.story;
    final title = widget.nepali ? story.titleNe : story.title;
    final subtitle = widget.nepali ? story.subtitleNe : story.subtitle;
    final category = widget.nepali ? story.categoryNe : story.category;
    final paragraphs = widget.nepali ? story.paragraphsNe : story.paragraphs;
    final moral = widget.nepali ? story.moralNe : story.moral;
    final questions = widget.nepali ? story.questionsNe : story.questions;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.nepali ? 'कथा पढौँ' : 'Story time', style: TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          IconButton(
            tooltip: 'Save story',
            onPressed: () { widget.onFavourite(); setState(() => favourite = !favourite); },
            icon: Icon(favourite ? Icons.favorite_rounded : Icons.favorite_border_rounded, color: favourite ? Colors.redAccent : deepGreen),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(22, 8, 22, 30),
        children: [
          Container(
            height: 180,
            decoration: BoxDecoration(
              color: sage.withValues(alpha: .13),
              borderRadius: BorderRadius.circular(26),
            ),
            child: Center(child: Text(story.emoji, style: const TextStyle(fontSize: 100))),
          ),
          const SizedBox(height: 22),
          Text(category.toUpperCase(), style: const TextStyle(color: sage, fontWeight: FontWeight.w900, letterSpacing: 1.7, fontSize: 11)),
          const SizedBox(height: 7),
          Text(title, style: const TextStyle(color: deepGreen, fontSize: 29, fontWeight: FontWeight.w900)),
          Text(subtitle, style: const TextStyle(color: Colors.black54, fontSize: 15)),
          const SizedBox(height: 18),
          Row(children: [
            FilledButton.tonalIcon(onPressed: _speak, icon: Icon(speaking ? Icons.stop_rounded : Icons.volume_up_rounded), label: Text(speaking ? (widget.nepali ? 'रोक्नुहोस्' : 'Stop reading') : (widget.nepali ? 'सुन्नुहोस्' : 'Listen'))),
            const SizedBox(width: 10),
            IconButton(onPressed: () => setState(() => fontSize = (fontSize + 1).clamp(15, 26)), icon: const Icon(Icons.text_increase_rounded)),
            IconButton(onPressed: () => setState(() => fontSize = (fontSize - 1).clamp(15, 26)), icon: const Icon(Icons.text_decrease_rounded)),
          ]),
          const SizedBox(height: 12),
          ...paragraphs.map((p) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(p, style: TextStyle(fontSize: fontSize, height: 1.65, color: const Color(0xFF343B35))),
          )),
          Container(
            padding: const EdgeInsets.all(19),
            decoration: BoxDecoration(color: const Color(0xFFE9EFE8), borderRadius: BorderRadius.circular(20)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(widget.nepali ? 'कथाको शिक्षा' : 'THE LITTLE LESSON', style: TextStyle(color: sage, fontSize: 11, letterSpacing: 1.4, fontWeight: FontWeight.w900)),
              const SizedBox(height: 8),
              Text(moral, style: const TextStyle(color: deepGreen, fontSize: 17, height: 1.45, fontWeight: FontWeight.w700)),
            ]),
          ),
          const SizedBox(height: 22),
          Text(widget.nepali ? 'कथाबारे छलफल गरौँ' : 'Talk about the story', style: TextStyle(color: deepGreen, fontSize: 20, fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          ...questions.asMap().entries.map((e) => ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(radius: 15, backgroundColor: sage.withValues(alpha: .15), child: Text('${e.key + 1}', style: const TextStyle(color: deepGreen, fontWeight: FontWeight.w800, fontSize: 12))),
            title: Text(e.value, style: const TextStyle(fontWeight: FontWeight.w600)),
          )),
          const SizedBox(height: 12),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: deepGreen, padding: const EdgeInsets.symmetric(vertical: 15)),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => QuizPage(story: story, nepali: widget.nepali))),
            child: Text(widget.nepali ? 'कथाबारे सोचौँ' : 'Reflect on the story'),
          ),
        ],
      ),
    );
  }
}

class QuizPage extends StatefulWidget {
  final JatakaStory story;
  final bool nepali;
  const QuizPage({super.key, required this.story, required this.nepali});
  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int index = 0;
  bool finished = false;

  @override
  Widget build(BuildContext context) {
    final questions = widget.nepali ? widget.story.questionsNe : widget.story.questions;
    return Scaffold(
      appBar: AppBar(title: Text(widget.nepali ? 'कथाबारे सोचौँ' : 'Story reflection')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: finished
            ? Center(
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  const Text('🌟', style: TextStyle(fontSize: 65)),
                  const SizedBox(height: 12),
                  Text(widget.nepali ? 'धेरै राम्रो!' : 'Well done!',
                      style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: deepGreen)),
                  Text(widget.nepali ? 'कथाबाट सिकेको कुरा सम्झनुहोस्।' : 'Think about what you learned from the story.',
                      textAlign: TextAlign.center),
                  const SizedBox(height: 22),
                  FilledButton(onPressed: () => Navigator.pop(context),
                      child: Text(widget.nepali ? 'कथामा फर्कनुहोस्' : 'Back to story')),
                ]),
              )
            : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(widget.nepali ? 'प्रश्न ${index + 1} / ${questions.length}' : 'QUESTION ${index + 1} OF ${questions.length}',
                    style: const TextStyle(color: sage, letterSpacing: 1.2, fontWeight: FontWeight.w900)),
                const SizedBox(height: 12),
                LinearProgressIndicator(value: (index + 1) / questions.length, color: sage,
                    backgroundColor: sage.withValues(alpha: .15)),
                const SizedBox(height: 35),
                Text(questions[index], style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: deepGreen)),
                const SizedBox(height: 20),
                Container(width: double.infinity, padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                  child: Text(widget.nepali
                    ? 'हतार नगर्नुहोस्। आफ्नो विचार अभिभावक, शिक्षक वा साथीसँग बाँड्नुहोस्।'
                    : 'There is no timer and no pressure. Share your thoughts with a parent, teacher or friend.',
                    style: const TextStyle(fontSize: 15, height: 1.5))),
                const Spacer(),
                FilledButton(
                  style: FilledButton.styleFrom(minimumSize: const Size(double.infinity, 52), backgroundColor: deepGreen),
                  onPressed: () {
                    if (index == questions.length - 1) {
                      setState(() => finished = true);
                    } else {
                      setState(() => index++);
                    }
                  },
                  child: Text(index == questions.length - 1
                    ? (widget.nepali ? 'समाप्त' : 'Finish reflection')
                    : (widget.nepali ? 'अर्को प्रश्न' : 'Next question')),
                ),
              ]),
      ),
    );
  }
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(24),
    children: const [
      SizedBox(height: 20),
      CircleAvatar(radius: 42, backgroundColor: Color(0xFFE4ECE5), child: Icon(Icons.spa_rounded, size: 46, color: deepGreen)),
      SizedBox(height: 18),
      Text('Jataka Tales', textAlign: TextAlign.center, style: TextStyle(fontSize: 27, fontWeight: FontWeight.w900, color: deepGreen)),
      SizedBox(height: 8),
      Text(nepali ? 'असल मन बनाउने कथाहरू' : 'Stories that grow kind hearts', textAlign: TextAlign.center, style: TextStyle(color: sage, fontWeight: FontWeight.w700)),
      SizedBox(height: 28),
      Text('A gentle story space for children and families. Explore tales inspired by the Jataka tradition and reflect on values such as compassion, honesty, generosity, courage and wisdom.', style: TextStyle(fontSize: 16, height: 1.6)),
      SizedBox(height: 18),
      Text('For parents and teachers', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900, color: deepGreen)),
      SizedBox(height: 8),
      Text('Read together, invite children to explain what they noticed, and connect each story’s lesson to everyday actions. Stories in this first edition are simplified educational retellings, not scholarly translations.', style: TextStyle(fontSize: 15, height: 1.6)),
      SizedBox(height: 18),
      Text('Child-friendly note', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900, color: deepGreen)),
      SizedBox(height: 8),
      Text('This app is designed as a family learning resource. Children should use devices with guidance from a parent or trusted adult.', style: TextStyle(fontSize: 15, height: 1.6)),
    ],
  );
}
