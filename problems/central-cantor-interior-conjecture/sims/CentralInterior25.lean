import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace CentralInterior25

def weights : List Int := [325,159,77,37,19,10,4]

def signedSums : List Int → List Int
  | [] => [0]
  | a :: as =>
    let s := signedSums as
    s.map (fun x => x-a) ++ s ++ s.map (fun x => x+a)

def digits := signedSums weights

-- A ternary integer encodes one signed choice for every atom.
def value : List Int → Nat → Int
  | [], _ => 0
  | a :: as, c => value as (c/3) + ((c%3 : Nat):Int)*a-a

theorem value_mem (l : List Int) (c : Nat) : value l c ∈ signedSums l := by
  induction l generalizing c with
  | nil => simp [value,signedSums]
  | cons a l ih =>
    have hx := ih (c/3)
    rw [signedSums,List.mem_append,List.mem_append,List.mem_map,List.mem_map]
    simp only [value]
    have hm : c%3=0 ∨ c%3=1 ∨ c%3=2 := by omega
    rcases hm with hm|hm|hm
    · exact Or.inl (Or.inl ⟨_,hx,by rw [hm]; simp⟩)
    · exact Or.inl (Or.inr (by rw [hm]; simpa using hx))
    · exact Or.inr ⟨_,hx,by rw [hm]; simp; omega⟩

-- A short independent witness table; the kernel checks all 318 codes.
def witnesses : List Nat := [
  67,202,607,22,796,931,1336,751,7,1660,310,445,736,265,1039,2,1465,994,
  250,148,553,688,103,508,1282,245,832,88,493,391,1561,817,346,1120,83,488,
  1075,331,229,634,49,184,589,1363,326,34,169,574,472,763,292,427,29,164,
  569,277,412,893,715,130,535,670,272,407,115,520,655,1136,844,373,1384,110,
  515,650,358,839,1244,76,211,616,1973,353,61,196,601,16,790,319,454,56,
  191,596,11,439,920,259,157,562,697,299,434,142,254,682,97,502,400,1411,
  137,542,677,92,497,1271,340,238,643,2000,380,967,223,335,43,178,583,481,
  772,218,623,38,173,578,286,421,902,724,1015,461,1631,281,416,124,529,664,
  1145,853,1258,704,119,524,659,367,848,1253,1388,1096,1577,1982,362,70,205,610,
  25,799,934,1339,65,200,605,20,448,929,268,749,5,1658,308,443,151,263,
  691,106,511,992,248,146,551,686,101,506,1280,349,830,86,491,389,1559,232,
  344,52,187,592,1073,329,227,632,47,182,587,295,430,32,167,572,470,761,
  290,425,133,538,673,275,410,1267,713,128,533,668,376,857,113,518,653,1586,
  842,371,79,214,619,1100,356,943,1348,74,209,614,322,457,59,194,599,14,
  788,317,452,160,565,700,302,437,1294,257,155,560,695,403,884,140,545,680,
  95,500,398,1409,241,646,1127,383,970,1375,338,236,641,2104,484,965,221,626,
  41,176,581,479,770,905,727,1208,464,1634,284,419,1193,722,1013,1148,1922,1451,
  707,122,527,662,1436,851,1256,1391,2165,1580,1985,365]

theorem witness_length : witnesses.length = 318 := by decide

theorem central_digit_check :
    (List.range 318).all (fun k => decide (value weights (witnesses[k]!) = (k:Int)+4)) = true := by
  decide

theorem central_digits (k : Nat) (hk : k < 318) : ((k : Int)+4) ∈ digits := by
  have h := List.all_eq_true.mp central_digit_check k (List.mem_range.mpr hk)
  have he := of_decide_eq_true h
  rw [← he]
  exact value_mem weights _

-- Signed finite sums are bounded by the positive mass of their block.
theorem signed_bound (l : List Int) (h : ∀ a ∈ l, 0 ≤ a) (d : Int)
    (hd : d ∈ signedSums l) : -l.sum ≤ d ∧ d ≤ l.sum := by
  induction l generalizing d with
  | nil => simp [signedSums] at hd; subst d; simp
  | cons a l ih =>
    have ha := h a (by simp)
    have h' : ∀ v ∈ l, 0 ≤ v := fun v hv => h v (by simp [hv])
    rw [signedSums,List.mem_append,List.mem_append,List.mem_map,List.mem_map] at hd
    simp only [List.sum_cons]
    rcases hd with (⟨v,hv,he⟩|hv)|⟨v,hv,he⟩
    · have h := ih h' v hv; omega
    · have h := ih h' d hv; omega
    · have h := ih h' v hv; omega

def Sep : List Int → Prop
  | [] => True
  | a :: as => as.sum+4 ≤ a ∧ Sep as

theorem separated (l : List Int) (hp : ∀ a ∈ l, 0 ≤ a) (h : Sep l)
    (d : Int) (hd : d ∈ signedSums l) : d=0 ∨ d≤ -4 ∨ 4≤d := by
  induction l generalizing d with
  | nil => simp [signedSums] at hd; exact Or.inl hd
  | cons a l ih =>
    have h' : ∀ v ∈ l, 0 ≤ v := fun v hv => hp v (by simp [hv])
    rw [signedSums,List.mem_append,List.mem_append,List.mem_map,List.mem_map] at hd
    have ha := h.1
    rcases hd with (⟨v,hv,he⟩|hv)|⟨v,hv,he⟩
    · have hb := signed_bound l h' v hv; omega
    · exact ih h' h.2 d hv
    · have hb := signed_bound l h' v hv; omega

theorem digit_gap (d : Int) (hd : d ∈ digits) : d=0 ∨ d≤ -4 ∨ 4≤d := by
  apply separated weights _ _ d hd
  · intro a ha; simp [weights] at ha; omega
  · simp [Sep, weights]

theorem zero_digit : (0 : Int) ∈ digits := by
  have h := value_mem weights 1093
  change (0:Int) ∈ signedSums weights
  have he : value weights 1093 = 0 := by decide
  rwa [he] at h

theorem min_digit : (-631 : Int) ∈ digits := by
  have h := value_mem weights 0
  have he : value weights 0 = -631 := by decide
  rwa [he] at h

theorem max_digit : (631 : Int) ∈ digits := by
  have h := value_mem weights 2186
  have he : value weights 2186 = 631 := by decide
  rwa [he] at h

theorem weight_sum : weights.sum = 631 := by decide

-- The descending positive block is fast even after appending any tail R<2.
def Fast (l : List Rat) (R : Rat) : Prop :=
  match l with
  | [] => True
  | a :: as => as.sum+R < a ∧ Fast as R

theorem fast_block (R : Rat) (hR : R < 2) :
    Fast [325,159,77,37,19,10,4] R := by
  simp [Fast]
  grind

-- All ratios in the claimed interval satisfy the needed tail bound and
-- central consecutive-digit interval overlap.
theorem ratio_bounds (q R : Rat) (hq1 : (1:Rat)/318 ≤ q)
    (hq2 : q < (2:Rat)/633) (hR : R*(1-q)=631*q) :
    0 < q ∧ q < 1 ∧ 0 < R ∧ R < 2 ∧ 1-q ≤ 317*q := by
  have hp : 0 < 1-q := by grind
  have he : 0 < 631*q := by grind
  have hlt : R < 2 := by
    by_cases hn : R < 2
    · exact hn
    · have hm := Rat.mul_le_mul_of_nonneg_right (by grind : (2:Rat) ≤ R) (by grind : 0 ≤ 1-q)
      grind
  have hr : 0 < R := by
    by_cases hn : 0 < R
    · exact hn
    · have hm := Rat.mul_le_mul_of_nonneg_right (by grind : R ≤ 0) (by grind : 0 ≤ 1-q)
      grind
  grind

-- A rational self-similar predicate; its real version is proved directly
-- by the analytic signed-series coding in the manuscript.
def hull (P : Rat → Prop) (R : Rat) : Prop := ∀ x, P x → -R ≤ x ∧ x ≤ R

def inverse (P : Rat → Prop) (b : Rat) : Prop := ∀ x, P x →
  ∃ d : Int, d ∈ digits ∧ P (b*x-(d:Rat))

theorem small_branch (P : Rat → Prop) (R b x : Rat) (hR : R < 2)
    (hb : 0 < b) (hh : hull P R) (hi : inverse P b)
    (hx : P x) (hpos : 0 ≤ b*x) (hsmall : b*x < 4-R) : P (b*x) := by
  obtain ⟨d,hd,hy⟩ := hi x hx
  have hyh := hh _ hy
  rcases digit_gap d hd with h0|hn|hp
  · subst d
    have he : b*x-((0:Int):Rat) = b*x := by grind
    rwa [he] at hy
  · have hc : (d:Rat) ≤ ((-4:Int):Rat) := Rat.intCast_le_intCast.mpr hn
    have he : ((-4:Int):Rat)=(-4:Rat) := by decide
    rw [he] at hc
    grind
  · have hp' : (4:Rat) ≤ (d:Rat) := by exact_mod_cast hp
    grind

theorem first_gap (P : Rat → Prop) (R b x : Rat) (hR : R < 2)
    (hb : 0 < b) (hh : hull P R) (hi : inverse P b)
    (hl : R < b*x) (hu : b*x < 4-R) (hn : 0 ≤ b*x) : ¬ P x := by
  intro hx
  have h := hh _ (small_branch P R b x hR hb hh hi hx hn hu)
  grind

-- All-depth form: if b^n*x is in (R,4-R), every earlier scaling is
-- too small for a nonzero digit, so x is excluded.
theorem scale_power (b : Rat) (hb : 1 ≤ b) (n : Nat) : 1 ≤ b^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Rat.pow_succ]
    have h := Rat.mul_le_mul_of_nonneg_right ih (by grind : 0 ≤ b)
    grind

theorem all_depth_gap (P : Rat → Prop) (R b x : Rat) (hr : 0 ≤ R)
    (hR : R < 2) (hb : 1 ≤ b) (hh : hull P R) (hi : inverse P b)
    (n : Nat) (hn : 0 < n) (hl : R < b^n*x) (hu : b^n*x < 4-R) : ¬ P x := by
  induction n generalizing x with
  | zero => omega
  | succ n ih =>
    have hpow := scale_power b hb n
    have hpos : 0 ≤ x := by
      by_cases hneg : 0 ≤ x
      · exact hneg
      · have hp := scale_power b hb (n+1)
        have hh' := Rat.mul_le_mul_of_nonneg_left (by grind : x ≤ 0) (by grind : 0 ≤ b^(n+1))
        grind
    have hbx : 0 ≤ b*x := Rat.mul_nonneg (by grind) hpos
    have he : b^(n+1)*x = b^n*(b*x) := by rw [Rat.pow_succ,Rat.mul_assoc]
    rw [he] at hl hu
    have hle : b*x ≤ b^n*(b*x) := by
      simpa using Rat.mul_le_mul_of_nonneg_right hpow hbx
    intro hx
    have hsmall : b*x < 4-R := by grind
    have hy := small_branch P R b x hR (by grind) hh hi hx hbx hsmall
    cases n with
    | zero => simp at hl; have h := hh _ hy; grind
    | succ m => exact ih (b*x) (by omega) hl hu hy

end CentralInterior25

#print axioms CentralInterior25.central_digit_check
#print axioms CentralInterior25.value_mem
#print axioms CentralInterior25.signed_bound
#print axioms CentralInterior25.separated
#print axioms CentralInterior25.witness_length
#print axioms CentralInterior25.central_digits
#print axioms CentralInterior25.digit_gap
#print axioms CentralInterior25.zero_digit
#print axioms CentralInterior25.min_digit
#print axioms CentralInterior25.max_digit
#print axioms CentralInterior25.weight_sum
#print axioms CentralInterior25.fast_block
#print axioms CentralInterior25.ratio_bounds
#print axioms CentralInterior25.small_branch
#print axioms CentralInterior25.first_gap
#print axioms CentralInterior25.scale_power
#print axioms CentralInterior25.all_depth_gap
