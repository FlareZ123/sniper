/-- Rational interval endpoint certificate for the N=9 Gaussian bridge bound. -/
structure IntervalCert where
  aNum : Nat
  aDen : Nat
  bNum : Nat
  bDen : Nat
  q1Num : Nat
  q1Den : Nat
  q2Num : Nat
  q2Den : Nat

def intervalOK (c : IntervalCert) : Bool :=
  c.q1Num ^ 3 * c.bDen ^ 8 >= c.q1Den ^ 3 * c.bNum ^ 8 &&
  c.q2Num ^ 9 * c.aDen ^ 23 >= c.q2Den ^ 9 * c.aNum ^ 16 * (c.aDen - c.aNum) ^ 7 &&
  621 * c.q1Num * c.q2Den + 3273 * c.q2Num * c.q1Den < 1000 * c.q1Den * c.q2Den

def intervalCertificates : List IntervalCert := [
  { aNum := 16, aDen := 23, bNum := 16, bDen := 23, q1Num := 189968851, q1Den := 500000000, q2Num := 6498829, q2Den := 31250000 },
  { aNum := 16, aDen := 23, bNum := 71, bDen := 100, q1Num := 401195079, q1Den := 1000000000, q2Num := 6498829, q2Den := 31250000 },
  { aNum := 71, aDen := 100, bNum := 18, bDen := 25, q1Num := 8328817, q1Den := 20000000, q2Num := 207699527, q2Den := 1000000000 },
  { aNum := 18, aDen := 25, bNum := 73, bDen := 100, q1Num := 432043651, q1Den := 1000000000, q2Num := 8287827, q2Den := 40000000 },
  { aNum := 73, aDen := 100, bNum := 37, bDen := 50, q1Num := 22400339, q1Den := 50000000, q2Num := 206417157, q2Den := 1000000000 },
  { aNum := 37, aDen := 50, bNum := 3, bDen := 4, q1Num := 5804169, q1Den := 12500000, q2Num := 51338401, q2Den := 250000000 },
  { aNum := 3, aDen := 4, bNum := 19, bDen := 25, q1Num := 481027139, q1Den := 1000000000, q2Num := 40798839, q2Den := 200000000 },
  { aNum := 19, aDen := 25, bNum := 77, bDen := 100, q1Num := 498090893, q1Den := 1000000000, q2Num := 505819, q2Den := 2500000 },
  { aNum := 77, aDen := 100, bNum := 39, bDen := 50, q1Num := 515528019, q1Den := 1000000000, q2Num := 200341919, q2Den := 1000000000 },
  { aNum := 39, aDen := 50, bNum := 79, bDen := 100, q1Num := 106668349, q1Den := 200000000, q2Num := 99012303, q2Den := 500000000 },
  { aNum := 79, aDen := 100, bNum := 4, bDen := 5, q1Num := 551535281, q1Den := 1000000000, q2Num := 39072477, q2Den := 200000000 },
  { aNum := 4, aDen := 5, bNum := 81, bDen := 100, q1Num := 570111827, q1Den := 1000000000, q2Num := 38468229, q2Den := 200000000 },
  { aNum := 81, aDen := 100, bNum := 41, bDen := 50, q1Num := 73634321, q1Den := 125000000, q2Num := 23618227, q2Den := 125000000 },
  { aNum := 41, aDen := 50, bNum := 83, bDen := 100, q1Num := 24337067, q1Den := 40000000, q2Num := 9258011, q2Den := 50000000 },
  { aNum := 83, aDen := 100, bNum := 21, bDen := 25, q1Num := 628171309, q1Den := 1000000000, q2Num := 90483441, q2Den := 500000000 },
  { aNum := 21, aDen := 25, bNum := 17, bDen := 20, q1Num := 129662323, q1Den := 200000000, q2Num := 17634681, q2Den := 100000000 },
  { aNum := 17, aDen := 20, bNum := 43, bDen := 50, q1Num := 668850727, q1Den := 1000000000, q2Num := 214099, q2Den := 1250000 },
  { aNum := 43, aDen := 50, bNum := 87, bDen := 100, q1Num := 86223971, q1Den := 125000000, q2Num := 4143527, q2Den := 25000000 },
  { aNum := 87, aDen := 100, bNum := 22, bDen := 25, q1Num := 711137847, q1Den := 1000000000, q2Num := 31941367, q2Den := 200000000 },
  { aNum := 22, aDen := 25, bNum := 89, bDen := 100, q1Num := 366446031, q1Den := 500000000, q2Num := 153147589, q2Den := 1000000000 },
  { aNum := 89, aDen := 100, bNum := 9, bDen := 10, q1Num := 755057499, q1Den := 1000000000, q2Num := 146030379, q2Den := 1000000000 },
  { aNum := 9, aDen := 10, bNum := 91, bDen := 100, q1Num := 777637233, q1Den := 1000000000, q2Num := 34579251, q2Den := 250000000 },
  { aNum := 91, aDen := 100, bNum := 23, bDen := 25, q1Num := 800634327, q1Den := 1000000000, q2Num := 32490603, q2Den := 250000000 },
  { aNum := 23, aDen := 25, bNum := 93, bDen := 100, q1Num := 824051833, q1Den := 1000000000, q2Num := 4836493, q2Den := 40000000 },
  { aNum := 93, aDen := 100, bNum := 47, bDen := 50, q1Num := 105986599, q1Den := 125000000, q2Num := 111099629, q2Den := 1000000000 },
  { aNum := 47, aDen := 50, bNum := 19, bDen := 20, q1Num := 436080117, q1Den := 500000000, q2Num := 100438563, q2Den := 1000000000 },
  { aNum := 19, aDen := 20, bNum := 24, bDen := 25, q1Num := 448428589, q1Den := 500000000, q2Num := 11101849, q2Den := 125000000 },
  { aNum := 24, aDen := 25, bNum := 97, bDen := 100, q1Num := 460993317, q1Den := 500000000, q2Num := 38033433, q2Den := 500000000 },
  { aNum := 97, aDen := 100, bNum := 49, bDen := 50, q1Num := 947551599, q1Den := 1000000000, q2Num := 61947223, q2Den := 1000000000 },
  { aNum := 49, aDen := 50, bNum := 99, bDen := 100, q1Num := 486777531, q1Den := 500000000, q2Num := 46023623, q2Den := 1000000000 },
  { aNum := 99, aDen := 100, bNum := 1, bDen := 1, q1Num := 1, q1Den := 1, q2Num := 13666421, q2Den := 500000000 },
]

theorem n9_A_constant : 294 ^ 9 * 32 ^ 32 * 7 ^ 7 * 5 ^ 30 * 4 ^ 24 * 1000 ^ 9 < 621 ^ 9 * 39 ^ 39 * 9 ^ 54 := by
  decide

theorem n9_B_constant : 196 ^ 9 * 31 ^ 31 * 23 ^ 23 * 1000 ^ 9 < 3273 ^ 9 * 54 ^ 54 := by
  decide

theorem n9_interval_certificate : intervalCertificates.all intervalOK = true := by
  decide
