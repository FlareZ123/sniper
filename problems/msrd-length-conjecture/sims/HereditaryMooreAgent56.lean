import Std

/-! Finite certificate for binary hereditary Moore triples.
All polynomial encodings are natural numbers: bit i is coefficient of X^i.
This file checks concrete quotient-ring arithmetic and exhaustive index coverage.
The manuscript proves the field-theoretic interpretation (Rabin test, trace
adjoint, and quotient determinant). No appeal to native_decide or sorry. -/
namespace MooreCert

set_option maxRecDepth 10000
set_option maxHeartbeats 0

def bx (a b : Nat) : Nat := Nat.xor a b

def qmulAux (m p : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | k+1, a, b =>
    let hi := a.testBit (m-1)
    let shifted := (2*a) % (2^m)
    let a' := if hi then bx shifted (p % (2^m)) else shifted
    let c := if b % 2 == 1 then a else 0
    bx c (qmulAux m p k a' (b/2))

def qmul (m p a b : Nat) : Nat := qmulAux m p m a b

def frob (m p : Nat) (x : Nat) : Nat → Nat
  | 0 => x
  | j+1 => let z := frob m p x j; qmul m p z z

def polyRemAux : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | fuel+1, a, b =>
    if a == 0 || b == 0 || a.log2 < b.log2 then a
    else polyRemAux fuel (bx a (b <<< (a.log2-b.log2))) b

def polyRem (a b : Nat) : Nat := polyRemAux (a.log2+1) a b

def polyGcdAux : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | fuel+1, a, b => if b == 0 then a else polyGcdAux fuel b (polyRem a b)

def polyGcd (a b : Nat) : Nat := polyGcdAux (max a.log2 b.log2 + 2) a b

def irreducibilityCheck (m p : Nat) : Bool :=
  decide (m > 0 ∧ p.log2 = m ∧ p % 2 = 1) &&
  (frob m p 2 m == 2) &&
  (List.range (m/2)).all (fun i => polyGcd (bx (frob m p 2 (i+1)) 2) p == 1)

def ap (m a b : Nat) : Bool :=
  2*a % m == b || 2*b % m == a || (a+b) % m == 0

def admissible (m a b : Nat) : Bool :=
  decide (0 < a ∧ a < b ∧ b < m) &&
  (Nat.gcd a m == 1) && (Nat.gcd b m == 1) && (Nat.gcd (b-a) m == 1) && !ap m a b

def pair (a b : Nat) : Nat × Nat := (min a b, max a b)

/-- The six normalized pairs from translation and sign reversal of {0,a,b}. -/
def orbit (m a b : Nat) : List (Nat × Nat) :=
  [pair a b, pair (m-a) (b-a), pair (m-b) (m-(b-a)),
   pair (m-a) (m-b), pair a (m-(b-a)), pair b (b-a)]

structure Witness where
  a : Nat
  b : Nat
  x : Nat
  y : Nat
  deriving Repr, DecidableEq

def independent (m x y : Nat) : Prop :=
  x < 2^m ∧ y < 2^m ∧ x ≠ 0 ∧ x ≠ 1 ∧ y ≠ 0 ∧ y ≠ 1 ∧ x ≠ y ∧ bx x y ≠ 1

instance (m x y : Nat) : Decidable (independent m x y) := by unfold independent; infer_instance

def determinantZero (m p a b x y : Nat) : Prop :=
  qmul m p (bx (frob m p x a) x) (bx (frob m p y b) y) =
  qmul m p (bx (frob m p x b) x) (bx (frob m p y a) y)

instance (m p a b x y : Nat) : Decidable (determinantZero m p a b x y) := by unfold determinantZero; infer_instance

def valid (m p : Nat) (w : Witness) : Prop :=
  admissible m w.a w.b = true ∧ independent m w.x w.y ∧ determinantZero m p w.a w.b w.x w.y

instance (m p : Nat) (w : Witness) : Decidable (valid m p w) := by unfold valid; infer_instance

def covers (m : Nat) (ws : List Witness) (a b : Nat) : Prop :=
  ∃ w ∈ ws, (w.a,w.b) ∈ orbit m a b

-- Boolean reflection is proved generically rather than assuming it.
def coversBool (m : Nat) (ws : List Witness) (a b : Nat) : Bool :=
  ws.any fun w => (orbit m a b).contains (w.a,w.b)

theorem coversBool_sound {m : Nat} {ws : List Witness} {a b : Nat}
    (h : coversBool m ws a b = true) : covers m ws a b := by
  unfold coversBool at h
  obtain ⟨w, hw, hmem⟩ := List.any_eq_true.mp h
  exact ⟨w, hw, List.contains_iff_mem.mp hmem⟩

/-- Exact coverage of every pair with non-AP, pairwise unit differences. -/
def coverageCheck (m : Nat) (ws : List Witness) : Bool :=
  (List.range m).all fun a => (List.range m).all fun b =>
    !admissible m a b || coversBool m ws a b

theorem coverage_sound {m a b : Nat} {ws : List Witness}
    (h : coverageCheck m ws = true) (ha : a < m) (hb : b < m)
    (had : admissible m a b = true) : covers m ws a b := by
  unfold coverageCheck at h
  have h1 := (List.all_eq_true.mp h) a (List.mem_range.mpr ha)
  have h2 := (List.all_eq_true.mp h1) b (List.mem_range.mpr hb)
  rw [had] at h2
  exact coversBool_sound (by simpa using h2)

structure Case where
  m : Nat
  p : Nat
  ws : List Witness
  deriving Repr

def checked (c : Case) : Prop :=
  irreducibilityCheck c.m c.p = true ∧
  c.ws.all (fun w => decide (valid c.m c.p w)) = true ∧
  coverageCheck c.m c.ws = true
instance (c : Case) : Decidable (checked c) := by unfold checked; infer_instance

/-- A verified case supplies a genuine arithmetic witness for every admissible
pair, up to the six explicit equivalences in `orbit`. -/
theorem checked_witness {c : Case} (hc : checked c) (a b : Nat)
    (ha : a < c.m) (hb : b < c.m) (had : admissible c.m a b = true) :
    ∃ w ∈ c.ws, (w.a,w.b) ∈ orbit c.m a b ∧
      independent c.m w.x w.y ∧ determinantZero c.m c.p w.a w.b w.x w.y := by
  obtain ⟨w, hw, horb⟩ := coverage_sound hc.2.2 ha hb had
  have hv : valid c.m c.p w := of_decide_eq_true ((List.all_eq_true.mp hc.2.1) w hw)
  exact ⟨w,hw,horb,hv.2⟩

-- CASES BEGIN
def case7 : Case := ⟨7, 131, [
  ⟨1, 3, 2, 8⟩
]⟩
theorem irreducible7 : irreducibilityCheck case7.m case7.p = true := by decide
theorem valid7 : case7.ws.all (fun w => decide (valid case7.m case7.p w)) = true := by decide
theorem coverage7 : coverageCheck case7.m case7.ws = true := by decide
theorem checked7 : checked case7 := ⟨irreducible7,valid7,coverage7⟩

def case11 : Case := ⟨11, 2053, [
  ⟨1, 3, 236, 286⟩,
  ⟨1, 4, 98, 158⟩,
  ⟨1, 5, 158, 290⟩,
  ⟨2, 5, 32, 280⟩,
  ⟨2, 6, 180, 302⟩
]⟩
theorem irreducible11 : irreducibilityCheck case11.m case11.p = true := by decide
theorem valid11 : case11.ws.all (fun w => decide (valid case11.m case11.p w)) = true := by decide
theorem coverage11 : coverageCheck case11.m case11.ws = true := by decide
theorem checked11 : checked case11 := ⟨irreducible11,valid11,coverage11⟩

def case13 : Case := ⟨13, 8219, [
  ⟨1, 3, 142, 282⟩,
  ⟨1, 4, 2, 404⟩,
  ⟨1, 5, 150, 304⟩,
  ⟨1, 6, 468, 640⟩,
  ⟨2, 5, 132, 342⟩,
  ⟨2, 6, 174, 264⟩,
  ⟨2, 7, 96, 276⟩,
  ⟨3, 7, 206, 306⟩
]⟩
theorem irreducible13 : irreducibilityCheck case13.m case13.p = true := by decide
theorem valid13 : case13.ws.all (fun w => decide (valid case13.m case13.p w)) = true := by decide
theorem coverage13 : coverageCheck case13.m case13.ws = true := by decide
theorem checked13 : checked case13 := ⟨irreducible13,valid13,coverage13⟩

def case17 : Case := ⟨17, 131081, [
  ⟨1, 3, 928, 1326⟩,
  ⟨1, 4, 542, 1090⟩,
  ⟨1, 5, 568, 2300⟩,
  ⟨1, 6, 546, 1168⟩,
  ⟨1, 7, 174, 332⟩,
  ⟨1, 8, 800, 1530⟩,
  ⟨2, 5, 1022, 1348⟩,
  ⟨2, 6, 146, 794⟩,
  ⟨2, 7, 368, 666⟩,
  ⟨2, 8, 1374, 2048⟩,
  ⟨2, 9, 68, 516⟩,
  ⟨3, 7, 1208, 2440⟩,
  ⟨3, 8, 208, 824⟩,
  ⟨3, 9, 282, 1104⟩,
  ⟨4, 9, 684, 1292⟩,
  ⟨4, 10, 1856, 2622⟩
]⟩
theorem irreducible17 : irreducibilityCheck case17.m case17.p = true := by decide
theorem valid17 : case17.ws.all (fun w => decide (valid case17.m case17.p w)) = true := by decide
theorem coverage17 : coverageCheck case17.m case17.ws = true := by decide
theorem checked17 : checked case17 := ⟨irreducible17,valid17,coverage17⟩

def case19 : Case := ⟨19, 524327, [
  ⟨1, 3, 1700, 2850⟩,
  ⟨1, 4, 584, 1098⟩,
  ⟨1, 5, 1188, 2364⟩,
  ⟨1, 6, 176, 304⟩,
  ⟨1, 7, 2088, 4720⟩,
  ⟨1, 8, 816, 6262⟩,
  ⟨1, 9, 2964, 4152⟩,
  ⟨2, 5, 826, 2226⟩,
  ⟨2, 6, 722, 2322⟩,
  ⟨2, 7, 1440, 2116⟩,
  ⟨2, 8, 2898, 4362⟩,
  ⟨2, 9, 920, 3570⟩,
  ⟨2, 10, 310, 2612⟩,
  ⟨3, 7, 3804, 4290⟩,
  ⟨3, 8, 378, 748⟩,
  ⟨3, 9, 1690, 2398⟩,
  ⟨3, 10, 386, 2632⟩,
  ⟨4, 9, 646, 2280⟩,
  ⟨4, 10, 1680, 2058⟩,
  ⟨4, 11, 590, 1200⟩,
  ⟨5, 11, 1498, 2254⟩
]⟩
theorem irreducible19 : irreducibilityCheck case19.m case19.p = true := by decide
theorem valid19 : case19.ws.all (fun w => decide (valid case19.m case19.p w)) = true := by decide
theorem coverage19 : coverageCheck case19.m case19.ws = true := by decide
theorem checked19 : checked case19 := ⟨irreducible19,valid19,coverage19⟩

def case23 : Case := ⟨23, 8388641, [
  ⟨1, 3, 4814, 9012⟩,
  ⟨1, 4, 470, 12358⟩,
  ⟨1, 5, 1884, 10660⟩,
  ⟨1, 6, 2012, 16908⟩,
  ⟨1, 7, 13732, 16978⟩,
  ⟨1, 8, 1574, 12812⟩,
  ⟨1, 9, 8166, 11600⟩,
  ⟨1, 10, 7690, 24996⟩,
  ⟨1, 11, 872, 1504⟩,
  ⟨2, 5, 8600, 17520⟩,
  ⟨2, 6, 9074, 19822⟩,
  ⟨2, 7, 134, 4946⟩,
  ⟨2, 8, 4566, 9308⟩,
  ⟨2, 9, 684, 10646⟩,
  ⟨2, 10, 1912, 12532⟩,
  ⟨2, 11, 3666, 21486⟩,
  ⟨2, 12, 3222, 5816⟩,
  ⟨3, 7, 282, 3798⟩,
  ⟨3, 8, 8440, 24484⟩,
  ⟨3, 9, 2948, 5116⟩,
  ⟨3, 10, 4390, 10168⟩,
  ⟨3, 11, 3636, 9702⟩,
  ⟨3, 12, 4350, 10562⟩,
  ⟨4, 9, 7990, 10330⟩,
  ⟨4, 10, 1666, 2468⟩,
  ⟨4, 11, 6262, 9656⟩,
  ⟨4, 12, 852, 6608⟩,
  ⟨4, 13, 1060, 8614⟩,
  ⟨5, 11, 8142, 9302⟩,
  ⟨5, 12, 3144, 8648⟩,
  ⟨5, 13, 5320, 17156⟩,
  ⟨6, 13, 894, 2146⟩,
  ⟨6, 14, 16134, 19198⟩
]⟩
theorem irreducible23 : irreducibilityCheck case23.m case23.p = true := by decide
theorem valid23 : case23.ws.all (fun w => decide (valid case23.m case23.p w)) = true := by decide
theorem coverage23 : coverageCheck case23.m case23.ws = true := by decide
theorem checked23 : checked case23 := ⟨irreducible23,valid23,coverage23⟩

def case25 : Case := ⟨25, 33554441, [
  ⟨1, 3, 11402638, 15963628⟩,
  ⟨1, 4, 31472546, 6540730⟩,
  ⟨1, 7, 10820080, 22574576⟩,
  ⟨1, 8, 4178884, 2631566⟩,
  ⟨1, 9, 404940, 7631250⟩,
  ⟨1, 12, 8332744, 35542⟩,
  ⟨2, 6, 12321854, 15283468⟩,
  ⟨2, 8, 11685426, 28430802⟩,
  ⟨2, 9, 18968316, 31736364⟩,
  ⟨2, 11, 22779294, 6781750⟩,
  ⟨2, 13, 24270318, 22416092⟩,
  ⟨3, 7, 33070978, 2963156⟩,
  ⟨3, 9, 20991750, 26138532⟩,
  ⟨3, 11, 1203476, 25910860⟩,
  ⟨3, 12, 23253332, 29986972⟩,
  ⟨4, 11, 19061870, 13611014⟩,
  ⟨4, 12, 9507056, 6362870⟩,
  ⟨4, 13, 26461046, 12601456⟩,
  ⟨6, 13, 25218118, 9593958⟩,
  ⟨6, 14, 13583864, 27230080⟩
]⟩
theorem irreducible25 : irreducibilityCheck case25.m case25.p = true := by decide
theorem valid25 : case25.ws.all (fun w => decide (valid case25.m case25.p w)) = true := by decide
theorem coverage25 : coverageCheck case25.m case25.ws = true := by decide
theorem checked25 : checked case25 := ⟨irreducible25,valid25,coverage25⟩

def case29 : Case := ⟨29, 536870917, [
  ⟨1, 3, 12386102, 80568800⟩,
  ⟨1, 4, 385974454, 75422882⟩,
  ⟨1, 5, 531468998, 51581972⟩,
  ⟨1, 6, 106988052, 312959406⟩,
  ⟨1, 7, 29855172, 488979324⟩,
  ⟨1, 8, 499281568, 93231358⟩,
  ⟨1, 9, 254121850, 30129670⟩,
  ⟨1, 10, 53320256, 278133044⟩,
  ⟨1, 11, 151757656, 40616548⟩,
  ⟨1, 12, 237664166, 251567976⟩,
  ⟨1, 13, 370019810, 75069970⟩,
  ⟨1, 14, 345051788, 403418884⟩,
  ⟨2, 5, 26391734, 219674850⟩,
  ⟨2, 6, 386872820, 390758616⟩,
  ⟨2, 7, 139666528, 16459524⟩,
  ⟨2, 8, 69725410, 282337978⟩,
  ⟨2, 9, 105969538, 207877370⟩,
  ⟨2, 10, 349734328, 476623560⟩,
  ⟨2, 11, 204925614, 61747800⟩,
  ⟨2, 12, 82320844, 426631138⟩,
  ⟨2, 13, 367203578, 403151506⟩,
  ⟨2, 14, 275780394, 440502836⟩,
  ⟨2, 15, 240868378, 392249284⟩,
  ⟨3, 7, 305077202, 257564016⟩,
  ⟨3, 8, 193984158, 237114060⟩,
  ⟨3, 9, 174354540, 145525250⟩,
  ⟨3, 10, 138624458, 324590288⟩,
  ⟨3, 11, 502976982, 391279722⟩,
  ⟨3, 12, 209675934, 117852402⟩,
  ⟨3, 13, 493473046, 272706382⟩,
  ⟨3, 14, 438298304, 488843052⟩,
  ⟨3, 15, 26236980, 302171698⟩,
  ⟨4, 9, 456517642, 12422222⟩,
  ⟨4, 10, 150566366, 245792890⟩,
  ⟨4, 11, 458899672, 61859720⟩,
  ⟨4, 12, 366100958, 210385262⟩,
  ⟨4, 13, 215293252, 389417172⟩,
  ⟨4, 14, 435089294, 237496950⟩,
  ⟨4, 15, 367198228, 104382782⟩,
  ⟨4, 16, 285841594, 81997742⟩,
  ⟨5, 11, 164044036, 45252768⟩,
  ⟨5, 12, 46980832, 367273326⟩,
  ⟨5, 13, 534676580, 328942468⟩,
  ⟨5, 14, 60325226, 121345258⟩,
  ⟨5, 15, 168663694, 259351086⟩,
  ⟨5, 16, 350861020, 208176488⟩,
  ⟨6, 13, 235717486, 42725248⟩,
  ⟨6, 14, 47857394, 165846920⟩,
  ⟨6, 15, 148134514, 162952146⟩,
  ⟨6, 16, 299868722, 252872540⟩,
  ⟨6, 17, 261793134, 201270232⟩,
  ⟨7, 15, 150495788, 512683794⟩,
  ⟨7, 16, 139914930, 195061300⟩,
  ⟨7, 17, 499329740, 503285570⟩,
  ⟨8, 17, 67687420, 514253546⟩,
  ⟨8, 18, 173877328, 234352610⟩
]⟩
theorem irreducible29 : irreducibilityCheck case29.m case29.p = true := by decide
theorem valid29 : case29.ws.all (fun w => decide (valid case29.m case29.p w)) = true := by decide
theorem coverage29 : coverageCheck case29.m case29.ws = true := by decide
theorem checked29 : checked case29 := ⟨irreducible29,valid29,coverage29⟩

def case31 : Case := ⟨31, 2147483657, [
  ⟨1, 3, 1852448236, 1181452676⟩,
  ⟨1, 4, 14460062, 1207983676⟩,
  ⟨1, 5, 412071680, 203985528⟩,
  ⟨1, 6, 578405136, 2081616324⟩,
  ⟨1, 7, 1549720180, 94413964⟩,
  ⟨1, 8, 2018905384, 1680842484⟩,
  ⟨1, 9, 695045740, 1653800320⟩,
  ⟨1, 10, 327869482, 1706282930⟩,
  ⟨1, 11, 785762060, 2030474842⟩,
  ⟨1, 12, 762345570, 1584491120⟩,
  ⟨1, 13, 482840514, 997079062⟩,
  ⟨1, 14, 1533824724, 1160608946⟩,
  ⟨1, 15, 689512232, 1681267284⟩,
  ⟨2, 5, 680927558, 1025859900⟩,
  ⟨2, 6, 1311181970, 621536970⟩,
  ⟨2, 7, 1185562146, 1781127808⟩,
  ⟨2, 8, 1088255036, 216222874⟩,
  ⟨2, 9, 1743541458, 1413632894⟩,
  ⟨2, 10, 1376026842, 1312036916⟩,
  ⟨2, 11, 1776302430, 905169624⟩,
  ⟨2, 12, 1424254752, 752215844⟩,
  ⟨2, 13, 1579725726, 2021891302⟩,
  ⟨2, 14, 429059818, 1041496306⟩,
  ⟨2, 15, 1684502052, 1303679230⟩,
  ⟨2, 16, 846157936, 707059270⟩,
  ⟨3, 7, 1211169196, 1875927630⟩,
  ⟨3, 8, 1309188818, 2025912238⟩,
  ⟨3, 9, 1384959642, 753480996⟩,
  ⟨3, 10, 1964412450, 570652380⟩,
  ⟨3, 11, 1515866940, 788872⟩,
  ⟨3, 12, 689452532, 143837086⟩,
  ⟨3, 13, 1682664866, 1348427156⟩,
  ⟨3, 14, 2126381994, 1833129630⟩,
  ⟨3, 15, 1592840330, 911402736⟩,
  ⟨3, 16, 630918728, 1191731112⟩,
  ⟨4, 9, 165682496, 276993576⟩,
  ⟨4, 10, 219045914, 124038556⟩,
  ⟨4, 11, 557733916, 1313156852⟩,
  ⟨4, 12, 23609198, 630274412⟩,
  ⟨4, 13, 977076976, 824520592⟩,
  ⟨4, 14, 1436019320, 1519724456⟩,
  ⟨4, 15, 291655280, 1572460354⟩,
  ⟨4, 16, 868077670, 434161598⟩,
  ⟨4, 17, 1119450936, 892753482⟩,
  ⟨5, 11, 1459927526, 2091750308⟩,
  ⟨5, 12, 1492278450, 1776548598⟩,
  ⟨5, 13, 1884186704, 1545639240⟩,
  ⟨5, 14, 833539774, 1441950410⟩,
  ⟨5, 15, 1829903424, 326948386⟩,
  ⟨5, 16, 1841919412, 2120643958⟩,
  ⟨5, 17, 2011326012, 1344032932⟩,
  ⟨6, 13, 1998068994, 810490392⟩,
  ⟨6, 14, 605897996, 602545868⟩,
  ⟨6, 15, 258938812, 1176681326⟩,
  ⟨6, 16, 316038450, 1290831616⟩,
  ⟨6, 17, 202601670, 1849043384⟩,
  ⟨6, 18, 782910094, 1529834280⟩,
  ⟨7, 15, 981560288, 293724664⟩,
  ⟨7, 16, 1255041660, 723862126⟩,
  ⟨7, 17, 1219872670, 756376760⟩,
  ⟨7, 18, 1006354960, 1785650560⟩,
  ⟨8, 17, 1367444394, 1642032146⟩,
  ⟨8, 18, 1365769132, 1474312156⟩,
  ⟨8, 19, 367859086, 1911016232⟩,
  ⟨9, 19, 1094556056, 1938461920⟩
]⟩
theorem irreducible31 : irreducibilityCheck case31.m case31.p = true := by decide
theorem valid31 : case31.ws.all (fun w => decide (valid case31.m case31.p w)) = true := by decide
theorem coverage31 : coverageCheck case31.m case31.ws = true := by decide
theorem checked31 : checked case31 := ⟨irreducible31,valid31,coverage31⟩

end MooreCert
