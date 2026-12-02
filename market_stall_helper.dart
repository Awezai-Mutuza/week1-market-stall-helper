
void main() {
  // Kuonyesha taarifa za kibanda
  printStallCard(
    owner: 'Ekai',
    stall: 'Kibanda cha Samaki Tilapia',
    town: 'Kalokol',
  );

  // Bei ya kilo moja
  int pricePerKg = 250;

  // Orodha ya bei za samaki
  print('\nORODHA YA BEI');

  for (int kg = 1; kg <= 12; kg++) {
    int total = calculateTotal(kg, pricePerKg);
    int finalPrice = applyDiscount(total, kg);

    print('$kg kg = KES $finalPrice');
  }

  // Mauzo ya leo
  int todayKg = 14;

  int todayTotal = calculateTotal(todayKg, pricePerKg);
  int todayFinalPrice = applyDiscount(todayTotal, todayKg);

  print('\nMAUZO YA LEO');
  print('Samaki waliouzwa: $todayKg kg');
  print('Jumla ya mauzo: KES $todayFinalPrice');

  print(marketAdvice(todayFinalPrice));

  // Kuweka akiba kwa ajili ya sola
  int solarPanelCost = 12000;
  int weeklySavings = 1500;
  int weeks = 0;
  int savings = 0;

  while (savings < solarPanelCost) {
    savings += weeklySavings;
    weeks++;
  }

  print('\nAKIBA YA KUNUNUA SOLA');
  print('Idadi ya wiki zinazohitajika: $weeks');
  print('Jumla ya akiba: KES $savings');
}

// Function 1: Kuonyesha taarifa za kibanda
void printStallCard({
  required String owner,
  required String stall,
  required String town,
  String phone = 'Haipatikani',
}) {
  print('==============================');
  print('       TAARIFA ZA KIBANDA');
  print('Mmiliki: $owner');
  print('Kibanda: $stall');
  print('Mji: $town');
  print('Simu: $phone');
  print('==============================');
}

// Function 2: Kuhesabu bei ya samaki
int calculateTotal(int kg, int pricePerKg) {
  return kg * pricePerKg;
}

// Function 3: Kutoa punguzo
int applyDiscount(int total, int kg) {
  if (kg >= 10) {
    return total - (total * 10 ~/ 100);
  } else {
    return total;
  }
}

// Function 4: Ushauri kuhusu mauzo
String marketAdvice(int total) {
  if (total >= 3000) {
    return 'Siku nzuri ya biashara!';
  } else if (total >= 1500) {
    return 'Siku ya wastani.';
  } else {
    return 'Mauzo ni madogo. Jaribu wateja wa jioni.';
  }
}
