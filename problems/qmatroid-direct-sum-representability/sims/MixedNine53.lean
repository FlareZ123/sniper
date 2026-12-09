import Std
namespace MixedNine53
abbrev F := Fin 3
theorem add_assoc3 : ∀ a b c : F, (a+b)+c=a+(b+c) := by decide +kernel
theorem add_comm3 : ∀ a b : F, a+b=b+a := by decide +kernel
theorem mul_add3 : ∀ a b c : F, a*(b+c)=a*b+a*c := by decide +kernel
theorem add_mul3 : ∀ a b c : F, (a+b)*c=a*c+b*c := by decide +kernel
theorem zero_mul3 : ∀ a : F, (0:F)*a=0 := by decide +kernel
theorem mul_zero3 : ∀ a : F, a*(0:F)=0 := by decide +kernel
theorem one_mul3 : ∀ a : F, (1:F)*a=a := by decide +kernel

def sumF {n : Nat} (f : Fin n → F) : F := Fin.foldr n (fun i z => f i + z) 0
@[simp] theorem sumF_zero (f : Fin 0 → F) : sumF f=0 := rfl
 theorem sumF_succ {n : Nat} (f : Fin (n+1) → F) : sumF f=f 0+sumF (fun i => f i.succ) := by
  simp [sumF, Fin.foldr_succ]
 theorem sumF_const_zero (n : Nat) : sumF (fun _ : Fin n => (0:F))=0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sumF_succ, ih, Fin.zero_add]
 theorem add_shuffle (a b c d : F) : (a+b)+(c+d)=(a+c)+(b+d) := by
  rw [add_assoc3, ←add_assoc3 b c d, add_comm3 b c, add_assoc3, ←add_assoc3]
 theorem sumF_add {n : Nat} (f g : Fin n → F) : sumF (fun i => f i+g i)=sumF f+sumF g := by
  induction n with
  | zero => simp
  | succ n ih => rw [sumF_succ, sumF_succ, sumF_succ, ih]; exact add_shuffle _ _ _ _
 theorem mul_sumF {n : Nat} (a : F) (f : Fin n → F) : a*sumF f=sumF (fun i => a*f i) := by
  induction n with
  | zero => simp [mul_zero3]
  | succ n ih => rw [sumF_succ, sumF_succ, mul_add3, ih]
 theorem sumF_mul {n : Nat} (a : F) (f : Fin n → F) : sumF f*a=sumF (fun i => f i*a) := by
  induction n with
  | zero => simp [zero_mul3]
  | succ n ih => rw [sumF_succ, sumF_succ, add_mul3, ih]
 theorem sumF_swap {m n : Nat} (f : Fin m → Fin n → F) :
  sumF (fun i => sumF (f i))=sumF (fun j => sumF (fun i => f i j)) := by
  induction m with
  | zero => simp [sumF_const_zero]
  | succ m ih =>
    rw [sumF_succ, ih]
    rw [←sumF_add]
    congr 1
    funext j
    rw [sumF_succ]
 theorem sumF_delta {n : Nat} (j : Fin n) (c : Fin n → F) :
  sumF (fun k => (if j=k then (1:F) else 0)*c k)=c j := by
  induction n with
  | zero => exact Fin.elim0 j
  | succ n ih =>
    refine Fin.cases ?_ (fun j' => ?_) j
    · rw [sumF_succ]
      have hz : (fun i : Fin n => (if (0:Fin (n+1))=i.succ then (1:F) else 0)*c i.succ) = (fun _ => (0:F)) := by
        funext i; rw [ite_eq_right (Ne.symm (Fin.succ_ne_zero i)), zero_mul3]
      rw [hz, sumF_const_zero]; simp [one_mul3, Fin.add_zero]
    · rw [sumF_succ]
      have hfun : (fun i : Fin n => (if j'.succ=i.succ then (1:F) else 0)*c i.succ) = (fun i => (if j'=i then (1:F) else 0)*c i.succ) := by
        funext i; simp
      rw [hfun, ih]; rw [ite_eq_right (Fin.succ_ne_zero j'), zero_mul3, Fin.zero_add]

def independent {m n : Nat} (A : Fin n → Fin m → F) : Prop :=
  ∀ c : Fin n → F, (∀ p : Fin m, sumF (fun j => A j p*c j)=0) → ∀ i, c i=0

theorem left_inverse_independent {m n : Nat} (A L : Fin n → Fin m → F)
    (h : ∀ i j, sumF (fun p => L i p*A j p)=(if i=j then 1 else 0)) : independent A := by
  intro c hc i
  calc
    c i = sumF (fun j => (if i=j then (1:F) else 0)*c j) := (sumF_delta i c).symm
    _ = sumF (fun j => sumF (fun p => L i p*A j p)*c j) := by
      congr 1; funext j; rw [h]
    _ = sumF (fun j => sumF (fun p => (L i p*A j p)*c j)) := by
      congr 1; funext j; exact sumF_mul _ _
    _ = sumF (fun p => sumF (fun j => L i p*(A j p*c j))) := by
      rw [sumF_swap]; congr 1; funext p; congr 1; funext j; rw [Fin.mul_assoc]
    _ = sumF (fun p => L i p*sumF (fun j => A j p*c j)) := by
      congr 1; funext p; exact (mul_sumF _ _).symm
    _ = 0 := by
      have hz : (fun p => L i p*sumF (fun j => A j p*c j)) = (fun _ => (0:F)) := by
        funext p; rw [hc, mul_zero3]
      rw [hz, sumF_const_zero]

/-! Ternary K = F_3[X]/(X^9 + 2X^3 + X^2 + 1).
The ordinary arithmetic of the quotient is encoded by nine ascending base-3 digits.
The ratio 13712 has degree exactly 3. -/
set_option maxHeartbeats 0
set_option maxRecDepth 100000
private def addAux : Nat → Nat → Nat → Nat
  | 0,_,_ => 0
  | n+1,a,b => ((a%3+b%3)%3)+3*addAux n (a/3) (b/3)
private def smulAux (c : Nat) : Nat → Nat → Nat
  | 0,_ => 0
  | n+1,a => (c*(a%3)%3)+3*smulAux c n (a/3)
def addK (a b : Nat) : Nat := addAux 9 a b
def smulK (c a : Nat) : Nat := smulAux c 9 a
def negK (a : Nat) : Nat := smulK 2 a
-- Reduction code: 27 + 18 + 2 = 47.
def reduction : Nat := 47
def shiftK (a : Nat) : Nat := addK ((3*a)%19683) (smulK (a/6561) reduction)
private def mulAux : Nat → Nat → Nat → Nat
  | 0,_,_ => 0
  | n+1,a,b => addK (smulK (b%3) a) (mulAux n (shiftK a) (b/3))
def mulK (a b : Nat) : Nat := mulAux 9 a b
private def powAux : Nat → Nat → Nat → Nat → Nat
  | 0,_,_,acc => acc
  | n+1,a,e,acc => powAux n (mulK a a) (e/2) (if e%2=1 then mulK acc a else acc)
def powK (a e : Nat) : Nat := powAux 16 a e 1

def digit (a j : Nat) : Nat := a/3^j%3
def modulus : List Nat := [1,0,1,2,0,0,0,0,0,1]
def r : Nat := 13712
-- Since f | X^(3^9)-X, its irreducible factors have degrees 1,3 or 9;
-- if f were reducible, it would divide X^(3^3)-X. Both identities checked.
theorem modulusCheck : powK 3 (3^9)=3 ∧ powK 3 (3^3)≠3 ∧
  ∀ j : Fin 9, digit reduction j.val = (3-(modulus[j.val]!))%3 := by decide +kernel
theorem ratioCheck : powK r 27=r ∧ 3≤r ∧ r<19683 := by decide +kernel

def G : Array (Nat×Nat) := #[(1,0),(0,1),(12648,9648),(4779,2569),(5469,759)]
def Gu (x : Nat) : Nat×Nat := (List.range 5).foldl (fun (a,b) i =>
  (addK a (smulK (digit x i) G[i]!.1), addK b (smulK (digit x i) G[i]!.2))) (0,0)
def det (a b : Nat×Nat) : Nat := addK (mulK a.1 b.2) (negK (mulK a.2 b.1))
def pivot5 (x : Nat) : Nat := if digit x 0 != 0 then 0 else if digit x 1 != 0 then 1 else
  if digit x 2 != 0 then 2 else if digit x 3 != 0 then 3 else 4
def normalized (x : Fin 243) : Prop := digit x.val (pivot5 x.val)=1
instance (x : Fin 243) : Decidable (normalized x) := inferInstanceAs (Decidable (_ = _))
def D : Array (Array Nat) := #[#[0,1,9648,2569,759],#[2,0,16548,2754,4368],
  #[19053,12648,0,4309,9622],#[5057,4779,5450,0,17249],#[1518,5469,19163,12274,0]]
def rD : Array (Array Nat) := #[#[0,13712,7955,6332,1363],#[6982,0,9628,4219,12765],
  #[14926,19166,0,15867,4815],#[3184,5513,11214,0,3295],#[1916,16755,2826,6509,0]]

theorem determinantTables : ∀ i j : Fin 5,
  D[i.val]![j.val]! = det G[i.val]! G[j.val]! ∧
  rD[i.val]![j.val]! = mulK r (det G[i.val]! G[j.val]!) := by decide +kernel
-- F-linearity of the determinant in its first argument and of multiplication by r
-- identifies these literal columns with det(Gu,G_j), r det(Gu,G_j).
def rowCode (x k : Nat) : Nat :=
  let p := pivot5 x
  let j := if k/2<p then k/2 else k/2+1
  let tab := if k%2=0 then D else rD
  (List.range 5).foldl (fun z i => addK z (smulK (digit x i) tab[i]![j]!)) 0

private def dotCode : Nat → Nat → Nat → Nat
  | 0,_,_ => 0
  | n+1,a,b => ((a%3)*(b%3)+dotCode n (a/3) (b/3))%3

theorem digit_div (a j : Nat) : digit (a/3) j = digit a (j+1) := by
  unfold digit
  rw [Nat.div_div_eq_div_mul, Nat.pow_succ, Nat.mul_comm 3]

theorem dotCode_eq_sumF (n a b : Nat) :
  Fin.ofNat 3 (dotCode n a b) = sumF (fun p : Fin n =>
    Fin.ofNat 3 (digit a p.val) * Fin.ofNat 3 (digit b p.val)) := by
  induction n generalizing a b with
  | zero => rfl
  | succ n ih =>
    rw [sumF_succ]
    have heq : (fun i : Fin n => Fin.ofNat 3 (digit a i.succ.val)*Fin.ofNat 3 (digit b i.succ.val)) =
        (fun i : Fin n => Fin.ofNat 3 (digit (a/3) i.val)*Fin.ofNat 3 (digit (b/3) i.val)) := by
      funext i; simp only [Fin.val_succ, digit_div]
    rw [heq, ←ih]
    apply Fin.ext
    simp only [dotCode, Fin.val_ofNat, Fin.val_add, Fin.val_mul, digit, Fin.val_zero,
      Nat.pow_zero, Nat.div_one, Nat.mod_mod]
    rw [Nat.add_mod ((a%3)*(b%3)) (dotCode n (a/3) (b/3)) 3]

def rows : Array (Array Nat) := #[
  #[],
  #[1,13712,9648,7955,2569,6332,759,1363],
  #[],
  #[2,6982,16548,9628,2754,4219,4368,12765],
  #[1,13712,6486,17328,4594,1062,2859,11104],
  #[],
  #[],
  #[1,13712,13548,4969,544,2365,6219,17056],
  #[],
  #[19053,14926,12648,19166,4309,15867,9622,4815],
  #[12649,12922,9648,7955,5897,14882,10300,5125],
  #[],
  #[19055,1946,16548,9628,6091,19357,11452,10749],
  #[12649,12922,6486,17328,2090,16173,12211,9115],
  #[],
  #[],
  #[12649,12922,13548,4969,4115,18205,7012,15283],
  #[],
  #[],
  #[16549,3618,9648,7955,1455,10256,17735,3352],
  #[],
  #[9650,13953,16548,9628,914,8143,14432,8193],
  #[16549,3618,6486,17328,3237,12276,15191,7126],
  #[],
  #[],
  #[16549,3618,13548,4969,5262,7018,16283,19045],
  #[],
  #[5057,3184,4779,5513,5450,11214,17249,3295],
  #[4780,18250,8267,18440,2569,6332,15740,3848],
  #[],
  #[5056,10130,14672,14200,2754,4219,18350,7231],
  #[4780,18250,2207,1461,4594,1062,19100,7595],
  #[],
  #[],
  #[4780,18250,18728,8893,544,2365,14369,18083],
  #[],
  #[17306,15887,10866,15685,4309,15867,4647,1225],
  #[10867,8946,8267,18440,5897,14882,5406,1859],
  #[],
  #[17305,2211,14672,14200,6091,19357,1644,11047],
  #[10867,8946,2207,1461,2090,16173,207,12329],
  #[],
  #[],
  #[10867,8946,18728,8893,4115,18205,4224,15338],
  #[],
  #[],
  #[14038,1598,8267,18440,1455,10256,8386,6323],
  #[],
  #[7900,17101,14672,14200,914,8143,8809,9058],
  #[14038,1598,2207,1461,3237,12276,9478,9611],
  #[],
  #[],
  #[14038,1598,18728,8893,5262,7018,11659,13592],
  #[],
  #[],
  #[2755,17190,11527,3383,2569,6332,13024,4629],
  #[],
  #[2568,12573,17905,5704,2754,4219,6805,9554],
  #[2755,17190,1066,12675,4594,1062,7564,10806],
  #[],
  #[],
  #[2755,17190,16849,13465,544,2365,8935,14085],
  #[],
  #[15061,18312,8112,14382,4309,15867,15254,3791],
  #[8113,7655,11527,3383,5897,14882,13817,2883],
  #[],
  #[15060,5359,17905,5704,6091,19357,16427,7700],
  #[8113,7655,1066,12675,2090,16173,17105,8088],
  #[],
  #[],
  #[8113,7655,16849,13465,4115,18205,18287,18549],
  #[],
  #[],
  #[18574,4678,11527,3383,1455,10256,3402,138],
  #[],
  #[11973,18071,17905,5704,914,8143,6282,12272],
  #[18574,4678,1066,12675,3237,12276,4854,12822],
  #[],
  #[],
  #[18574,4678,16849,13465,5262,7018,1581,16560],
  #[],
  #[1518,1916,5469,16755,19163,2826,12274,6509],
  #[5470,9776,110,9782,7463,3361,759,1363],
  #[],
  #[1520,8616,7253,12346,7738,1005,4368,12765],
  #[5470,9776,16658,19317,9974,4412,2859,11104],
  #[],
  #[],
  #[5470,9776,12758,424,11999,2067,6219,17056],
  #[],
  #[18384,14373,9360,7130,6854,15005,9622,4815],
  #[9361,427,110,9782,9339,18391,10300,5125],
  #[],
  #[18386,943,7253,12346,8879,16062,11452,10749],
  #[9361,427,16658,19317,11364,13610,12211,9115],
  #[],
  #[],
  #[9361,427,12758,424,6585,17097,7012,15283],
  #[],
  #[],
  #[14692,19320,110,9782,12640,8014,17735,3352],
  #[],
  #[8981,13403,7253,12346,12906,12219,14432,8193],
  #[14692,19320,16658,19317,8104,9065,15191,7126],
  #[],
  #[],
  #[14692,19320,12758,424,10858,12552,16283,19045],
  #[],
  #[6485,2874,3444,14726,15592,6642,17249,3295],
  #[3445,8725,5557,14354,7463,3361,15740,3848],
  #[],
  #[6484,8875,11692,16270,7738,1005,18350,7231],
  #[3445,8725,14779,4287,9974,4412,19100,7595],
  #[],
  #[],
  #[3445,8725,9430,11611,11999,2067,14369,18083],
  #[],
  #[16547,16801,6606,11668,6854,15005,4647,1225],
  #[6607,5694,5557,14354,9339,18391,5406,1859],
  #[],
  #[16546,4091,11692,16270,8879,16062,1644,11047],
  #[6607,5694,14779,4287,11364,13610,207,12329],
  #[],
  #[],
  #[6607,5694,9430,11611,6585,17097,4224,15338],
  #[],
  #[],
  #[19228,15833,5557,14354,12640,8014,8386,6323],
  #[],
  #[7141,16557,11692,16270,12906,12219,8809,9058],
  #[19228,15833,14779,4287,8104,9065,9478,9611],
  #[],
  #[],
  #[19228,15833,9430,11611,10858,12552,11659,13592],
  #[],
  #[],
  #[934,11076,4173,5156,7463,3361,13024,4629],
  #[],
  #[3996,12032,10578,1159,7738,1005,6805,9554],
  #[934,11076,17769,8103,9974,4412,7564,10806],
  #[],
  #[],
  #[934,11076,7335,15535,11999,2067,8935,14085],
  #[],
  #[14302,17789,11385,10617,6854,15005,15254,3791],
  #[11386,3665,4173,5156,9339,18391,13817,2883],
  #[],
  #[14301,5049,10578,1159,8879,16062,16427,7700],
  #[11386,3665,17769,8103,11364,13610,17105,8088],
  #[],
  #[],
  #[11386,3665,7335,15535,6585,17097,18287,18549],
  #[],
  #[],
  #[17446,14053,4173,5156,12640,8014,3402,138],
  #[],
  #[11214,19003,10578,1159,12906,12219,6282,12272],
  #[17446,14053,17769,8103,8104,9065,4854,12822],
  #[],
  #[],
  #[17446,14053,7335,15535,10858,12552,1581,16560],
  #[],
  #[],
  #[4369,6038,19027,11798,19491,147,759,1363],
  #[],
  #[761,7364,6460,7558,19031,4598,4368,12765],
  #[4369,6038,7117,14745,14955,4357,2859,11104],
  #[],
  #[],
  #[4369,6038,3217,2251,16980,5417,6219,17056],
  #[],
  #[17625,13346,7512,3230,18360,18352,9622,4815],
  #[7513,16174,19027,11798,14287,15906,10300,5125],
  #[],
  #[17627,390,6460,7558,14553,13823,11452,10749],
  #[7513,16174,7117,14745,16069,19387,12211,9115],
  #[],
  #[],
  #[7513,16174,3217,2251,18823,13886,7012,15283],
  #[],
  #[],
  #[17965,6582,19027,11798,15428,11280,17735,3352],
  #[],
  #[10409,15289,6460,7558,15703,9170,14432,8193],
  #[17965,6582,7117,14745,18182,8200,15191,7126],
  #[],
  #[],
  #[17965,6582,3217,2251,13403,9989,16283,19045],
  #[],
  #[5807,3782,1614,9287,8481,9468,17249,3295],
  #[1615,2548,15699,16424,19491,147,15740,3848],
  #[],
  #[5806,10518,2421,18745,19031,4598,18350,7231],
  #[1615,2548,11799,6276,14955,4357,19100,7595],
  #[],
  #[],
  #[1615,2548,2103,6823,16980,5417,14369,18083],
  #[],
  #[15869,16518,12048,2170,18360,18352,4647,1225],
  #[12049,14880,15699,16424,14287,15906,5406,1859],
  #[],
  #[15868,3538,2421,18745,14553,13823,1644,11047],
  #[12049,14880,11799,6276,16069,19387,207,12329],
  #[],
  #[],
  #[12049,14880,2103,6823,18823,13886,4224,15338],
  #[],
  #[],
  #[15940,12095,15699,16424,15428,11280,8386,6323],
  #[],
  #[8650,15548,2421,18745,15703,9170,8809,9058],
  #[15940,12095,11799,6276,18182,8200,9478,9611],
  #[],
  #[],
  #[15940,12095,2103,6823,13403,9989,11659,13592],
  #[],
  #[],
  #[6151,1254,14561,1313,19491,147,13024,4629],
  #[],
  #[3246,11479,1040,2986,19031,4598,6805,9554],
  #[6151,1254,10688,10929,14955,4357,7564,10806],
  #[],
  #[],
  #[6151,1254,4601,18010,16980,5417,8935,14085],
  #[],
  #[13552,19666,10023,4521,18360,18352,15254,3791],
  #[10024,18206,14561,1313,14287,15906,13817,2883],
  #[],
  #[13551,5993,1040,2986,14553,13823,16427,7700],
  #[10024,18206,10688,10929,16069,19387,17105,8088],
  #[],
  #[],
  #[10024,18206,4601,18010,18823,13886,18287,18549],
  #[],
  #[],
  #[13186,10792,14561,1313,15428,11280,3402,138],
  #[],
  #[12651,18693,1040,2986,15703,9170,6282,12272],
  #[13186,10792,10688,10929,18182,8200,4854,12822],
  #[],
  #[],
  #[13186,10792,4601,18010,13403,9989,1581,16560],
  #[]
]
def certs : Array (Array Nat) := #[
  #[],
  #[5353,6549,5742,4191,4440,1326,3411,5595],
  #[],
  #[2429,2181,702,3525,2847,726,780,4215],
  #[13150,8205,495,1443,1806,1938,15159,13743],
  #[],
  #[],
  #[5005,5367,1599,39,2538,672,3291,5817],
  #[],
  #[2197,5159,4925,1526,2691,5553,994,5024],
  #[4528,2698,2175,4962,34,2718,6210,3351],
  #[],
  #[2957,1814,1326,1465,685,4527,5733,2021],
  #[7890,15291,14439,363,911,14487,2024,1672],
  #[],
  #[],
  #[2788,4459,5852,3785,1020,4178,3882,853],
  #[],
  #[],
  #[1743,1860,3659,6398,817,4508,3259,5829],
  #[],
  #[6005,3184,6093,2026,767,2053,3168,179],
  #[2993,329,3660,416,6057,3591,1280,4885],
  #[],
  #[],
  #[5467,3937,2975,4836,1920,5422,5117,5872],
  #[],
  #[1387,3823,1763,3154,6370,3533,2358,1803],
  #[5811,2959,4884,2539,2436,723,3891,170],
  #[],
  #[8679,7358,807,1492,13557,1845,14226,13508],
  #[3136,5359,3038,1016,5486,5135,3244,1056],
  #[],
  #[],
  #[155,4172,2333,1195,2926,1298,4067,345],
  #[],
  #[14240,7563,8375,1107,460,1935,7111,878],
  #[1948,3588,6103,822,1464,1612,334,3244],
  #[],
  #[2408,1923,5418,3723,4743,3077,4103,939],
  #[4446,5983,2468,4584,594,1326,4022,2358],
  #[],
  #[],
  #[5176,3340,978,5210,1619,199,2664,4324],
  #[],
  #[],
  #[2633,1661,4842,2516,2512,961,732,3551],
  #[],
  #[3751,4066,1799,4469,1828,6352,5614,2275],
  #[4573,11493,126,6764,9289,9046,18216,10953],
  #[],
  #[],
  #[1580,7530,1282,7106,8397,1624,169,1528],
  #[],
  #[],
  #[632,4515,3201,3736,4467,4598,881,2576],
  #[],
  #[13144,8742,14641,7687,7735,14611,1528,14208],
  #[2509,2358,1547,3272,178,560,5616,878],
  #[],
  #[],
  #[1866,8097,7528,2006,8147,14824,13741,14050],
  #[],
  #[14971,859,8236,7043,6896,8266,13220,8655],
  #[5851,5547,664,5745,4331,2571,5774,1272],
  #[],
  #[6287,5277,4761,3684,1528,4314,3139,4376],
  #[510,114,2464,13769,9228,2318,13638,9222],
  #[],
  #[],
  #[2169,5230,600,5197,1074,3385,4020,1184],
  #[],
  #[],
  #[6123,2022,3716,2031,1080,1207,2188,1978],
  #[],
  #[1300,4074,2211,1723,1578,1334,1631,2045],
  #[2254,5906,790,3567,3642,4556,933,184],
  #[],
  #[],
  #[13596,13430,14007,1457,14115,1326,1021,8710],
  #[],
  #[6475,2047,5192,2023,1763,3475,5893,5280],
  #[659,860,1980,14516,14150,6652,8336,1504],
  #[],
  #[4494,1316,5949,4885,6297,5173,5849,6094],
  #[6210,773,3513,517,590,1090,4072,5547],
  #[],
  #[],
  #[14869,7944,2122,14400,503,7041,13676,99],
  #[],
  #[5509,4308,3224,2691,5512,1721,418,2507],
  #[5866,3159,6527,3615,668,4626,4648,4705],
  #[],
  #[7669,7718,644,1326,1089,7112,287,1601],
  #[5716,2062,4043,5955,3795,3274,3481,6373],
  #[],
  #[],
  #[14464,8724,7273,8394,1397,14546,433,1377],
  #[],
  #[],
  #[2133,5058,2368,5456,2416,481,4688,4159],
  #[],
  #[2575,2778,4371,175,4302,5667,1127,4005],
  #[1665,5124,1620,11906,6588,11000,11071,8902],
  #[],
  #[],
  #[5425,5606,231,1251,3967,3816,4775,5902],
  #[],
  #[6987,1719,518,14457,1974,15290,14924,14439],
  #[463,1246,1956,6034,5466,3010,2723,5603],
  #[],
  #[5226,4246,4328,1862,1151,3896,1171,6217],
  #[1443,5392,3756,3763,1197,2800,5466,2129],
  #[],
  #[],
  #[5719,2878,2793,2556,1836,6456,2535,4201],
  #[],
  #[1947,5111,1037,3441,4137,162,1538,4367],
  #[5610,2569,4303,518,2015,5706,3882,5356],
  #[],
  #[6154,6397,2961,1090,4758,573,3625,3165],
  #[13536,13832,7370,664,13888,8478,1766,14587],
  #[],
  #[],
  #[6556,5693,3639,697,1828,2932,4228,55],
  #[],
  #[],
  #[15778,17788,7106,9476,15334,245,6700,4719],
  #[],
  #[9038,17783,8830,9200,2790,13436,11402,15465],
  #[14145,13489,14319,8109,14070,7696,15051,14100],
  #[],
  #[],
  #[2787,2302,4734,6478,396,5925,1728,3185],
  #[],
  #[],
  #[4528,5693,2103,3784,3502,2587,4654,3684],
  #[],
  #[3317,2307,5226,4631,6021,4619,6195,5791],
  #[5089,6353,2242,4621,6491,5802,5099,3442],
  #[],
  #[],
  #[6429,1195,2250,119,855,1341,4121,1644],
  #[],
  #[301,6944,17623,17570,11436,219,105,9184],
  #[13314,8057,4573,9523,16119,3836,1543,111],
  #[],
  #[1131,5335,1428,3674,2033,3815,6369,5768],
  #[12186,14653,559,19254,18286,8328,11194,11962],
  #[],
  #[],
  #[5361,1265,3483,5766,5245,1271,3375,3208],
  #[],
  #[],
  #[3859,2655,2538,2084,6184,5299,4337,2543],
  #[],
  #[5110,4436,3071,6155,6369,5204,780,3936],
  #[1812,3024,5601,5426,2545,4860,3363,2361],
  #[],
  #[],
  #[1098,5934,978,168,2908,5028,2596,6338],
  #[],
  #[],
  #[6699,6660,15032,15102,13465,898,7900,368],
  #[],
  #[4246,1435,1884,3474,2643,4668,2695,1429],
  #[549,2080,6334,6320,1884,4191,947,1339],
  #[],
  #[],
  #[4289,3284,978,5370,5079,3795,2893,5956],
  #[],
  #[2496,9036,7154,6997,17648,6886,9148,13265],
  #[2789,5455,3154,1008,6068,6554,5506,3873],
  #[],
  #[4674,6170,6117,2394,3738,6005,2202,1968],
  #[2099,13448,14937,2132,15247,655,15106,8004],
  #[],
  #[],
  #[6919,6815,8427,14033,8172,7502,14024,13901],
  #[],
  #[],
  #[5427,1123,5319,1348,3576,5749,5493,5468],
  #[],
  #[3887,856,4915,1719,5460,314,1470,539],
  #[1836,4756,3319,5240,5778,28,3078,6062],
  #[],
  #[],
  #[5657,695,757,554,6101,1455,4615,5738],
  #[],
  #[1799,3117,4865,3282,5379,2079,334,5335],
  #[1661,38,1717,860,5517,2148,5455,2673],
  #[],
  #[5318,3194,4184,2998,4333,2646,6042,3656],
  #[8147,14225,15048,351,6977,604,772,1527],
  #[],
  #[],
  #[1684,5738,719,17,4884,958,6293,430],
  #[],
  #[6767,14181,780,355,1871,14192,7257,14829],
  #[1436,5915,5990,4043,540,4303,1935,5981],
  #[],
  #[6303,4904,990,2386,1836,3969,780,4672],
  #[6291,2509,3018,2044,4281,1011,864,1775],
  #[],
  #[],
  #[2617,5933,451,5759,1915,1975,5217,1232],
  #[],
  #[],
  #[4528,5112,5897,5667,3944,5811,5506,4790],
  #[],
  #[175,5799,2814,904,3285,2389,3977,2317],
  #[4900,3924,4627,3780,1115,5187,2051,618],
  #[],
  #[],
  #[749,363,5456,1214,3221,5858,2893,3927],
  #[],
  #[],
  #[6318,4670,22,2327,6127,2164,5506,5776],
  #[],
  #[5450,5755,3738,111,6430,5369,5597,4703],
  #[13902,6836,7848,7614,8315,8109,7987,15106],
  #[],
  #[],
  #[311,15532,8907,4853,4759,13513,4867,15373],
  #[],
  #[13525,2010,266,7997,14923,13918,13952,14603],
  #[5687,1643,2337,3858,5527,306,5193,5217],
  #[],
  #[974,4695,2342,6528,5875,6462,3513,5997],
  #[4829,219,2246,1985,1778,419,3882,598],
  #[],
  #[],
  #[1714,4916,9,1721,912,1769,2893,6560],
  #[],
  #[],
  #[5319,5153,2092,1975,3500,2500,5793,5215],
  #[],
  #[4821,6001,3863,2385,1475,4816,421,2797],
  #[4903,6131,2031,4555,3732,2131,598,6209],
  #[],
  #[],
  #[3693,1287,2249,6471,1394,5770,3986,4849],
  #[]
]

def rowTab (x : Fin 243) (k : Fin 8) : Nat := (rows[x.val]!)[k.val]!
def invTab (x : Fin 243) (k : Fin 8) : Nat := (certs[x.val]!)[k.val]!
def rowVec (x : Fin 243) (k : Fin 8) (p : Fin 9) : F := Fin.ofNat 3 (digit (rowCode x.val k.val) p.val)
def tabVec (x : Fin 243) (k : Fin 8) (p : Fin 9) : F := Fin.ofNat 3 (digit (rowTab x k) p.val)
def invVec (x : Fin 243) (k : Fin 8) (p : Fin 9) : F := Fin.ofNat 3 (digit (invTab x k) p.val)

def checkOne (x : Nat) : Bool :=
  if digit x (pivot5 x) != 1 then true else
    let a := rows[x]!
    let l := certs[x]!
    (List.range 8).all (fun k => a[k]! == rowCode x k) &&
    (List.range 8).all (fun i => (List.range 8).all (fun j =>
      dotCode 9 l[i]! a[j]! == (if i=j then 1 else 0)))

-- Finite certificates checked in bounded blocks, using ordinary kernel reduction.
theorem block0 : (List.range' 0 20).all checkOne=true := by decide +kernel
theorem block20 : (List.range' 20 20).all checkOne=true := by decide +kernel
theorem block40 : (List.range' 40 20).all checkOne=true := by decide +kernel
theorem block60 : (List.range' 60 20).all checkOne=true := by decide +kernel
theorem block80 : (List.range' 80 20).all checkOne=true := by decide +kernel
theorem block100 : (List.range' 100 20).all checkOne=true := by decide +kernel
theorem block120 : (List.range' 120 20).all checkOne=true := by decide +kernel
theorem block140 : (List.range' 140 20).all checkOne=true := by decide +kernel
theorem block160 : (List.range' 160 20).all checkOne=true := by decide +kernel
theorem block180 : (List.range' 180 20).all checkOne=true := by decide +kernel
theorem block200 : (List.range' 200 20).all checkOne=true := by decide +kernel
theorem block220 : (List.range' 220 20).all checkOne=true := by decide +kernel
theorem block240 : (List.range' 240 3).all checkOne=true := by decide +kernel
theorem blockCoverage : List.range 243 = List.range' 0 20 ++ List.range' 20 20 ++ List.range' 40 20 ++ List.range' 60 20 ++ List.range' 80 20 ++ List.range' 100 20 ++ List.range' 120 20 ++ List.range' 140 20 ++ List.range' 160 20 ++ List.range' 180 20 ++ List.range' 200 20 ++ List.range' 220 20 ++ List.range' 240 3 := by decide +kernel

theorem allCheck : (List.range 243).all checkOne=true := by
  rw [blockCoverage]
  simp only [List.all_append, block0, block20, block40, block60, block80, block100, block120, block140, block160, block180, block200, block220, block240, Bool.and_self]

theorem full_ternary_degree_nine_determinant_criterion : ∀ x : Fin 243,
  normalized x → independent (rowVec x) := by
  intro x hx
  have h := List.all_eq_true.mp allCheck x.val (List.mem_range.mpr x.isLt)
  unfold checkOne at h
  have hh : ¬ digit x.val (pivot5 x.val) != 1 := by
    change ¬ (digit x.val (pivot5 x.val) != 1) -- Boolean inequality coerces to Prop
    simp [normalized] at hx
    simp [hx]
  rw [ite_eq_right hh] at h
  rw [Bool.and_eq_true] at h
  have hs := h
  apply left_inverse_independent _ (invVec x)
  intro i j
  have hrow := List.all_eq_true.mp hs.1 j.val (List.mem_range.mpr j.isLt)
  have heq : rowTab x j = rowCode x.val j.val := beq_iff_eq.mp hrow
  have hinv := List.all_eq_true.mp (List.all_eq_true.mp hs.2 i.val (List.mem_range.mpr i.isLt)) j.val (List.mem_range.mpr j.isLt)
  have hdot : dotCode 9 (invTab x i) (rowTab x j) = (if i.val=j.val then 1 else 0) := beq_iff_eq.mp hinv
  have heqv : rowVec x j = tabVec x j := by
    funext p; unfold rowVec tabVec; rw [heq]
  rw [heqv]
  change sumF (fun p : Fin 9 => Fin.ofNat 3 (digit (invTab x i) p.val)*Fin.ofNat 3 (digit (rowTab x j) p.val)) = (if i=j then 1 else 0)
  rw [←dotCode_eq_sumF, hdot]
  by_cases hij : i=j
  · subst j; simp
  · have hne : i.val ≠ j.val := fun h => hij (Fin.ext h)
    rw [ite_eq_right hne, ite_eq_right hij]; rfl

#print axioms modulusCheck
#print axioms ratioCheck
#print axioms determinantTables
#print axioms left_inverse_independent
#print axioms dotCode_eq_sumF
#print axioms allCheck
#print axioms full_ternary_degree_nine_determinant_criterion
end MixedNine53
