import Foundation

let quranDataJSON = """
[
  {
    "level": 1,
    "surah": "Al-Fatiha",
    "arabic": "بسم الله الرحمن الرحيم",
    "arabic_tashkeel": "بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ",
    "phonetic": "Bismi llāhi r-raḥmāni r-raḥīm",
    "translation_fr": "Au nom d'Allah, le Tout Miséricordieux, le Très Miséricordieux",
    "translation_en": "In the name of Allah, the Most Gracious, the Most Merciful",
    "exercise_words": ["الرحمن", "بسم", "الرحيم", "الله"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 2,
    "surah": "Al-Fatiha",
    "arabic": "الحمد لله رب العالمين",
    "arabic_tashkeel": "الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ",
    "phonetic": "Al-ḥamdu li-llāhi rabbi l-ʿālamīn",
    "translation_fr": "Louange à Allah, Seigneur de l'univers",
    "translation_en": "All praise is due to Allah, the Lord of the worlds",
    "exercise_words": ["رب", "الحمد", "العالمين", "لله"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 3,
    "surah": "Al-Fatiha",
    "arabic": "الرحمن الرحيم",
    "arabic_tashkeel": "الرَّحْمَٰنِ الرَّحِيمِ",
    "phonetic": "Ar-raḥmāni r-raḥīm",
    "translation_fr": "Le Tout Miséricordieux, le Très Miséricordieux",
    "translation_en": "The Most Gracious, the Most Merciful",
    "exercise_words": ["الرحيم", "الرحمن"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 4,
    "surah": "Al-Fatiha",
    "arabic": "مالك يوم الدين",
    "arabic_tashkeel": "مَالِكِ يَوْمِ الدِّينِ",
    "phonetic": "Māliki yawmi d-dīn",
    "translation_fr": "Maître du Jour de la rétribution",
    "translation_en": "Master of the Day of Judgment",
    "exercise_words": ["يوم", "الدين", "مالك"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 5,
    "surah": "Al-Fatiha",
    "arabic": "إياك نعبد وإياك نستعين",
    "arabic_tashkeel": "إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ",
    "phonetic": "Iyyāka naʿbudu wa-iyyāka nastaʿīn",
    "translation_fr": "C'est Toi que nous adorons et c'est Toi dont nous implorons le secours",
    "translation_en": "You alone we worship and You alone we ask for help",
    "exercise_words": ["وإياك", "إياك", "نستعين", "نعبد"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 6,
    "surah": "Al-Fatiha",
    "arabic": "اهدنا الصراط المستقيم",
    "arabic_tashkeel": "اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ",
    "phonetic": "Ihdinā ṣ-ṣirāṭa l-mustaqīm",
    "translation_fr": "Guide-nous dans le droit chemin",
    "translation_en": "Guide us to the straight path",
    "exercise_words": ["المستقيم", "اهدنا", "الصراط"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 7,
    "surah": "Al-Fatiha",
    "arabic": "صراط الذين أنعمت عليهم",
    "arabic_tashkeel": "صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ",
    "phonetic": "Ṣirāṭa l-ladhīna anʿamta ʿalayhim",
    "translation_fr": "Le chemin de ceux que Tu as comblés de bienfaits",
    "translation_en": "The path of those upon whom You have bestowed favor",
    "exercise_words": ["أنعمت", "صراط", "عليهم", "الذين"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 8,
    "surah": "Al-Ikhlas",
    "arabic": "قل هو الله أحد",
    "arabic_tashkeel": "قُلْ هُوَ اللَّهُ أَحَدٌ",
    "phonetic": "Qul huwa llāhu aḥad",
    "translation_fr": "Dis : Il est Allah, Unique",
    "translation_en": "Say, He is Allah, [who is] One",
    "exercise_words": ["أحد", "هو", "قل", "الله"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 9,
    "surah": "Al-Ikhlas",
    "arabic": "الله الصمد",
    "arabic_tashkeel": "اللَّهُ الصَّمَدُ",
    "phonetic": "Allāhu ṣ-ṣamad",
    "translation_fr": "Allah, le Seul à être imploré pour ce que nous désirons",
    "translation_en": "Allah, the Eternal Refuge",
    "exercise_words": ["الصمد", "الله"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 10,
    "surah": "Al-Ikhlas",
    "arabic": "لم يلد ولم يولد",
    "arabic_tashkeel": "لَمْ يَلِدْ وَلَمْ يُولَدْ",
    "phonetic": "Lam yalid wa-lam yūlad",
    "translation_fr": "Il n'a jamais engendré, n'a pas été engendré non plus",
    "translation_en": "He neither begets nor is born",
    "exercise_words": ["يولد", "ولم", "يلد", "لم"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 11,
    "surah": "Al-Ikhlas",
    "arabic": "ولم يكن له كفوا أحد",
    "arabic_tashkeel": "وَلَمْ يَكُن لَّهُ كُفُوًا أَحَدٌ",
    "phonetic": "Wa-lam yakun lahū kufuwan aḥad",
    "translation_fr": "Et nul n'est égal à Lui",
    "translation_en": "Nor is there to Him any equivalent",
    "exercise_words": ["أحد", "كفوا", "يكن", "له", "ولم"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 12,
    "surah": "Al-Falaq",
    "arabic": "قل أعوذ برب الفلق",
    "arabic_tashkeel": "قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ",
    "phonetic": "Qul aʿūdhu bi-rabbi l-falaq",
    "translation_fr": "Dis : Je cherche protection auprès du Seigneur de l'aube naissante",
    "translation_en": "Say, I seek refuge in the Lord of daybreak",
    "exercise_words": ["برب", "أعوذ", "الفلق", "قل"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 13,
    "surah": "Al-Falaq",
    "arabic": "من شر ما خلق",
    "arabic_tashkeel": "مِن شَرِّ مَا خَلَقَ",
    "phonetic": "Min sharri mā khalaq",
    "translation_fr": "Contre le mal de ce qu'Il a créé",
    "translation_en": "From the evil of that which He created",
    "exercise_words": ["ما", "من", "خلق", "شر"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 14,
    "surah": "Al-Falaq",
    "arabic": "ومن شر غاسق إذا وقب",
    "arabic_tashkeel": "وَمِن شَرِّ غَاسِقٍ إِذَا وَقَبَ",
    "phonetic": "Wa-min sharri ghāsiqin idhā waqab",
    "translation_fr": "Contre le mal de l'obscurité quand elle s'étend",
    "translation_en": "And from the evil of darkness when it settles",
    "exercise_words": ["إذا", "ومن", "وقب", "غاسق", "شر"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 15,
    "surah": "Al-Falaq",
    "arabic": "ومن شر النفاثات في العقد",
    "arabic_tashkeel": "وَمِن شَرِّ النَّفَّاثَاتِ فِي الْعُقَدِ",
    "phonetic": "Wa-min sharri n-naffāthāti fī l-ʿuqad",
    "translation_fr": "Contre le mal de celles qui soufflent sur les nœuds",
    "translation_en": "And from the evil of those who blow on knots",
    "exercise_words": ["العقد", "ومن", "النفاثات", "في", "شر"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 16,
    "surah": "Al-Falaq",
    "arabic": "ومن شر حاسد إذا حسد",
    "arabic_tashkeel": "وَمِن شَرِّ حَاسِدٍ إِذَا حَسَدَ",
    "phonetic": "Wa-min sharri ḥāsidin idhā ḥasad",
    "translation_fr": "Contre le mal de l'envieux quand il envie",
    "translation_en": "And from the evil of an envier when he envies",
    "exercise_words": ["إذا", "شر", "ومن", "حسد", "حاسد"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 17,
    "surah": "An-Nas",
    "arabic": "قل أعوذ برب الناس",
    "arabic_tashkeel": "قُلْ أَعُوذُ بِرَبِّ النَّاسِ",
    "phonetic": "Qul aʿūdhu bi-rabbi n-nās",
    "translation_fr": "Dis : Je cherche protection auprès du Seigneur des hommes",
    "translation_en": "Say, I seek refuge in the Lord of mankind",
    "exercise_words": ["برب", "قل", "الناس", "أعوذ"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 18,
    "surah": "An-Nas",
    "arabic": "ملك الناس",
    "arabic_tashkeel": "مَلِكِ النَّاسِ",
    "phonetic": "Maliki n-nās",
    "translation_fr": "Le Roi des hommes",
    "translation_en": "The Sovereign of mankind",
    "exercise_words": ["الناس", "ملك"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 19,
    "surah": "An-Nas",
    "arabic": "إله الناس",
    "arabic_tashkeel": "إِلَٰهِ النَّاسِ",
    "phonetic": "Ilāhi n-nās",
    "translation_fr": "Le Dieu des hommes",
    "translation_en": "The God of mankind",
    "exercise_words": ["الناس", "إله"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 20,
    "surah": "An-Nas",
    "arabic": "من شر الوسواس الخناس",
    "arabic_tashkeel": "مِن شَرِّ الْوَسْوَاسِ الْخَنَّاسِ",
    "phonetic": "Min sharri l-waswāsi l-khannās",
    "translation_fr": "Contre le mal du mauvais conseiller, le tentateur",
    "translation_en": "From the evil of the retreating whisperer",
    "exercise_words": ["الخناس", "شر", "من", "الوسواس"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 21,
    "surah": "An-Nas",
    "arabic": "الذي يوسوس في صدور الناس",
    "arabic_tashkeel": "الَّذِي يُوَسْوِسُ فِي صُدُورِ النَّاسِ",
    "phonetic": "Alladhī yuwaswisu fī ṣudūri n-nās",
    "translation_fr": "Qui souffle le mal dans les cœurs des hommes",
    "translation_en": "Who whispers in the breasts of mankind",
    "exercise_words": ["في", "الذي", "الناس", "صدور", "يوسوس"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 22,
    "surah": "An-Nas",
    "arabic": "من الجنة والناس",
    "arabic_tashkeel": "مِنَ الْجِنَّةِ وَالنَّاسِ",
    "phonetic": "Mina l-jinnati wa-n-nās",
    "translation_fr": "Qu'ils soient djinns ou hommes",
    "translation_en": "From among the jinn and mankind",
    "exercise_words": ["والناس", "من", "الجنة"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 23,
    "surah": "Al-Asr",
    "arabic": "والعصر",
    "arabic_tashkeel": "وَالْعَصْرِ",
    "phonetic": "Wa-l-ʿaṣr",
    "translation_fr": "Par le Temps",
    "translation_en": "By time",
    "exercise_words": ["والعصر"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 24,
    "surah": "Al-Asr",
    "arabic": "إن الإنسان لفي خسر",
    "arabic_tashkeel": "إِنَّ الْإِنسَانَ لَفِي خُسْرٍ",
    "phonetic": "Inna l-insāna la-fī khusr",
    "translation_fr": "Certes l'homme est en perdition",
    "translation_en": "Indeed, mankind is in loss",
    "exercise_words": ["لفي", "إن", "خسر", "الإنسان"],
    "exercise_type": "complete_the_phrase"
  },
  {
    "level": 25,
    "surah": "Al-Asr",
    "arabic": "إلا الذين آمنوا وعملوا الصالحات",
    "arabic_tashkeel": "إِلَّا الَّذِينَ آمَنُوا وَعَمِلُوا الصَّالِحَاتِ",
    "phonetic": "Illā l-ladhīna āmanū wa-ʿamilū ṣ-ṣāliḥāt",
    "translation_fr": "Sauf ceux qui ont cru et accompli de bonnes œuvres",
    "translation_en": "Except for those who have believed and done righteous deeds",
    "exercise_words": ["آمنوا", "وعملوا", "إلا", "الصالحات", "الذين"],
    "exercise_type": "complete_the_phrase"
  }
]
"""
