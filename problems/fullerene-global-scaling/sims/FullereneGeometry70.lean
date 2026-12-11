import Std

set_option warningAsError true

namespace FullereneGeometry70

/-- Bit blocks in order (0,0),(0,1),(1,0),(1,1). -/
inductive Bits where
  | z | b | a | ab
  deriving DecidableEq, Repr

def states : List Bits := [.z,.b,.a,.ab]
def first : Bits → Nat | .z => 0 | .b => 0 | .a => 1 | .ab => 1
def second : Bits → Nat | .z => 0 | .b => 1 | .a => 0 | .ab => 1

def vertexParity (s : Bits) : Nat := first s + second s + first s * second s
def crossParity (s t : Bits) : Nat := first s * first t + first s * second t + second s * second t

def sign (n : Nat) : Int := if n % 2 = 0 then 1 else -1
def vertSign (s : Bits) : Int := sign (vertexParity s)
def edgeSign (s t : Bits) : Int := sign (vertexParity t + crossParity s t)

/-- The list is ordered from the last block to the first block. -/
def signedWeight : List Bits → Int
  | [] => 1
  | [s] => vertSign s
  | t :: s :: rest => edgeSign s t * signedWeight (s :: rest)

/-- All length-(n+1) block words ending at s, in reverse order. -/
def wordsEnding : Nat → Bits → List (List Bits)
  | 0, s => [[s]]
  | n+1, s => states.flatMap (fun t => (wordsEnding n t).map (fun l => s :: l))

structure V4 where
  z : Int
  b : Int
  a : Int
  ab : Int
  deriving DecidableEq, Repr

def val (v : V4) : Bits → Int
  | .z => v.z | .b => v.b | .a => v.a | .ab => v.ab

def transfer (v : V4) : V4 :=
  ⟨v.z+v.b+v.a+v.ab, -v.z+v.b+v.a-v.ab,
    -v.z-v.b+v.a+v.ab, -v.z+v.b-v.a+v.ab⟩

def dp : Nat → V4
  | 0 => ⟨1,-1,-1,-1⟩
  | n+1 => transfer (dp n)

theorem transfer_eq (v : V4) (s : Bits) :
    val (transfer v) s = ((states.map (fun t => edgeSign t s * val v t)).sum) := by
  cases s <;> simp [val, transfer, states, edgeSign, sign, vertexParity, crossParity, first, second] <;> omega

private theorem weight_prepend (n : Nat) (s t : Bits) (l : List Bits)
    (hl : l ∈ wordsEnding n t) :
    signedWeight (s :: l) = edgeSign t s * signedWeight l := by
  cases n with
  | zero =>
    simp [wordsEnding] at hl
    subst l
    rfl
  | succ n =>
    simp only [wordsEnding, List.mem_flatMap, List.mem_map] at hl
    obtain ⟨u, _, r, _, rfl⟩ := hl
    rfl

private theorem sum_mul (l : List Int) (a : Int) :
    (l.map (fun x => a*x)).sum = a*l.sum := by
  induction l with
  | nil => simp
  | cons x xs ih => simp [ih, Int.mul_add]

private theorem map_weight_eq (n : Nat) (s t : Bits) :
    (((wordsEnding n t).map (fun l => signedWeight (s::l))).sum) =
      edgeSign t s * (((wordsEnding n t).map signedWeight).sum) := by
  rw [← sum_mul, List.map_map]
  congr 1
  apply List.map_congr_left
  intro l hl
  exact weight_prepend n s t l hl

/-- Universal transfer identity, not merely a checked numeric output. -/
theorem dp_correct (n : Nat) (s : Bits) :
    val (dp n) s = (((wordsEnding n s).map signedWeight).sum) := by
  induction n generalizing s with
  | zero => cases s <;> decide
  | succ n ih =>
    rw [dp, transfer_eq]
    simp only [wordsEnding, states, List.flatMap_cons, List.flatMap_nil,
      List.append_nil, List.map_append, List.sum_append, List.map_map,
      List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    simp only [Function.comp_def, map_weight_eq, ← ih]
    omega

/-- For ten blocks (rank twenty), the Gauss sign sum is 2^10. -/
theorem dp10 : dp 9 = ⟨-512,512,512,512⟩ := by decide

theorem gauss20 : (dp 9).z + (dp 9).b + (dp 9).a + (dp 9).ab = 1024 := by decide

theorem mod2_counts (zeroes ones : Nat) (ht : zeroes+ones=2^20)
    (hs : (zeroes : Int)-(ones : Int)=1024) :
    zeroes=524800 ∧ ones=523776 := by omega

/-- The zeta/archimedean volume normalization used in the proof. -/
theorem mass_normalization : 2^10 * 93555 = (362880 : Nat) * 264 := by decide

/-- The hexagonal word norm in integer triangular-lattice coordinates. -/
def absI (a : Int) : Int := max a (-a)
def gauge (a b : Int) : Int := max (absI a) (max (absI b) (absI (a+b)))

theorem gauge_le (a b c : Int) : gauge a b ≤ c ↔
    a≤c ∧ -a≤c ∧ b≤c ∧ -b≤c ∧ a+b≤c ∧ -(a+b)≤c := by
  simp only [gauge, absI, Int.max_le, and_assoc]

theorem gauge_nonneg (a b : Int) : 0 ≤ gauge a b := by
  have h := (gauge_le a b (gauge a b)).mp (Int.le_refl _)
  omega

theorem gauge_triangle (a b c d : Int) :
    gauge (a+c) (b+d) ≤ gauge a b + gauge c d := by
  have ha := (gauge_le a b _).mp (Int.le_refl _)
  have hb := (gauge_le c d _).mp (Int.le_refl _)
  apply (gauge_le _ _ _).mpr
  omega

theorem gauge_rot60 (a b : Int) : gauge (-b) (a+b) = gauge a b := by
  apply Int.le_antisymm
  · apply (gauge_le _ _ _).mpr
    have h := (gauge_le a b _).mp (Int.le_refl _)
    omega
  · apply (gauge_le _ _ _).mpr
    have h := (gauge_le (-b) (a+b) _).mp (Int.le_refl _)
    omega

theorem gauge_reflect (a b : Int) : gauge b a = gauge a b := by
  apply Int.le_antisymm <;> apply (gauge_le _ _ _).mpr
  · have h := (gauge_le a b _).mp (Int.le_refl _); omega
  · have h := (gauge_le b a _).mp (Int.le_refl _); omega

def step (u : Int × Int) : Prop := u = (1,0) ∨ u = (-1,0) ∨ u = (0,1) ∨
    u = (0,-1) ∨ u = (1,-1) ∨ u = (-1,1)

theorem step_gauge (u : Int × Int) (h : step u) : gauge u.1 u.2 = 1 := by
  unfold step at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl <;> decide

def sumSteps : List (Int × Int) → Int × Int
  | [] => (0,0)
  | u::l => (u.1+(sumSteps l).1, u.2+(sumSteps l).2)

theorem gauge_path_lower (l : List (Int × Int)) (h : ∀ u ∈ l, step u) :
    gauge (sumSteps l).1 (sumSteps l).2 ≤ (l.length : Int) := by
  induction l with
  | nil => decide
  | cons u l ih =>
    have hu := step_gauge u (h u (by simp))
    have hl := ih (fun v hv => h v (by simp [hv]))
    have ht := gauge_triangle u.1 u.2 (sumSteps l).1 (sumSteps l).2
    rw [hu] at ht
    simp only [sumSteps, List.length_cons]
    omega

private theorem gauge_eq_nonneg (a b : Int) (ha : 0≤a) (hb : 0≤b) :
    gauge a b = a+b := by
  have h := (gauge_le a b _).mp (Int.le_refl _)
  apply Int.le_antisymm
  · apply (gauge_le _ _ _).mpr; omega
  · omega

private theorem gauge_eq_nonpos (a b : Int) (ha : a≤0) (hb : b≤0) :
    gauge a b = -a-b := by
  have h := (gauge_le a b _).mp (Int.le_refl _)
  apply Int.le_antisymm
  · apply (gauge_le _ _ _).mpr; omega
  · omega

private theorem gauge_eq_mixed_pos (a b : Int) (ha : 0≤a) (hb : b≤0) (hc : 0≤a+b) :
    gauge a b = a := by
  have h := (gauge_le a b _).mp (Int.le_refl _)
  apply Int.le_antisymm
  · apply (gauge_le _ _ _).mpr; omega
  · omega

private theorem gauge_eq_mixed_neg (a b : Int) (ha : 0≤a) (hb : b≤0) (hc : a+b≤0) :
    gauge a b = -b := by
  have h := (gauge_le a b _).mp (Int.le_refl _)
  apply Int.le_antisymm
  · apply (gauge_le _ _ _).mpr; omega
  · omega

/-- Every lattice displacement has an optimal two-direction decomposition. -/
theorem optimal_decomposition (a b : Int) :
    ∃ (p q : Nat) (u v : Int × Int), step u ∧ step v ∧
      a = (p : Int)*u.1 + (q : Int)*v.1 ∧
      b = (p : Int)*u.2 + (q : Int)*v.2 ∧
      gauge a b = (p : Int)+(q : Int) := by
  by_cases ha : 0≤a
  · by_cases hb : 0≤b
    · refine ⟨a.toNat,b.toNat,(1,0),(0,1),by simp [step],by simp [step],?_⟩
      rw [gauge_eq_nonneg a b ha hb]
      simp [Int.toNat_of_nonneg ha, Int.toNat_of_nonneg hb]
    · by_cases hc : 0≤a+b
      · have hb' : 0≤ -b := by omega
        refine ⟨(a+b).toNat,(-b).toNat,(1,0),(1,-1),by simp [step],by simp [step],?_⟩
        rw [gauge_eq_mixed_pos a b ha (by omega) hc]
        simp [Int.toNat_of_nonneg hc, Int.toNat_of_nonneg hb'] <;> omega
      · have hc' : 0≤ -a-b := by omega
        refine ⟨a.toNat,(-a-b).toNat,(1,-1),(0,-1),by simp [step],by simp [step],?_⟩
        rw [gauge_eq_mixed_neg a b ha (by omega) (by omega)]
        simp [Int.toNat_of_nonneg ha, Int.toNat_of_nonneg hc'] <;> omega
  · by_cases hb : 0≤b
    · by_cases hc : 0≤a+b
      · have ha' : 0≤ -a := by omega
        refine ⟨(a+b).toNat,(-a).toNat,(0,1),(-1,1),by simp [step],by simp [step],?_⟩
        rw [← gauge_reflect a b, gauge_eq_mixed_pos b a hb (by omega) (by omega)]
        simp [Int.toNat_of_nonneg hc, Int.toNat_of_nonneg ha'] <;> omega
      · have hc' : 0≤ -a-b := by omega
        refine ⟨b.toNat,(-a-b).toNat,(-1,1),(-1,0),by simp [step],by simp [step],?_⟩
        rw [← gauge_reflect a b, gauge_eq_mixed_neg b a hb (by omega) (by omega)]
        simp [Int.toNat_of_nonneg hb, Int.toNat_of_nonneg hc'] <;> omega
    · have ha' : 0≤ -a := by omega
      have hb' : 0≤ -b := by omega
      refine ⟨(-a).toNat,(-b).toNat,(-1,0),(0,-1),by simp [step],by simp [step],?_⟩
      rw [gauge_eq_nonpos a b (by omega) (by omega)]
      simp [Int.toNat_of_nonneg ha', Int.toNat_of_nonneg hb'] <;> omega

#print axioms transfer_eq
#print axioms dp_correct
#print axioms dp10
#print axioms gauss20
#print axioms mod2_counts
#print axioms mass_normalization
#print axioms gauge_le
#print axioms gauge_nonneg
#print axioms gauge_triangle
#print axioms gauge_rot60
#print axioms gauge_reflect
#print axioms step_gauge
#print axioms gauge_path_lower
#print axioms optimal_decomposition

end FullereneGeometry70
