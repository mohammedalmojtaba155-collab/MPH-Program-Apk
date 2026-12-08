class Subject {
  final String code;
  final String title;
  final int semester;
  final int credits;
  const Subject(this.code, this.title, this.semester, this.credits);
}

// Based on UMST's publicly available 2021 Postgraduate Prospectus.
// This is a historical reference structure, not confirmation of the current approved curriculum.
const curriculum = <Subject>[
  Subject('PTH 601', 'Concepts of Public Health', 1, 5),
  Subject('PTH 602', 'Organization and Management of Health Care', 1, 3),
  Subject('PTH 603', 'Health Measurements', 1, 4),
  Subject('PTH 604', 'Research Methodology', 1, 3),
  Subject('PTH 605', 'Environmental and Occupational Health', 1, 3),
  Subject('Module 6', 'Health Promotion and Primary Health Care', 1, 4),
  Subject('PTH 607', 'Disease Causation and Prevention', 2, 7),
  Subject('PTH 608', 'Medical Sociology, Health Education and Communication Skills', 2, 4),
  Subject('PTH 609', 'Community-Directed Intervention', 2, 2),
  Subject('PTH 610', 'Health Economics', 2, 3),
  Subject('PTH 611', 'Disaster Management', 2, 2),
  Subject('PTH 612', 'Health Ethics', 2, 2),
  Subject('PTH 613', 'Research Project and Dissertation', 3, 6),
];
