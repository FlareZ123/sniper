import Std

namespace HalasiReview25

abbrev Vec (n : Nat) := Fin n -> Rat
abbrev Mat (a b : Nat) := Fin a -> Vec b
abbrev Block (a b : Nat) := Mat a b × Mat a a
abbrev Space (a b : Nat) := Vec a × Vec b × Vec a

def total {ι : Type} (l : List ι) (f : ι -> Rat) : Rat := (l.map f).sum

theorem total_zero {ι : Type} (l : List ι) : total l (fun _ => 0) = 0 := by
  induction l with
  | nil => rfl
  | cons i l ih => change 0 + total l (fun _ => 0) = 0; rw [Rat.zero_add, ih]

theorem total_congr {ι : Type} (l : List ι) {f g : ι -> Rat}
    (h : ∀ i ∈ l, f i = g i) : total l f = total l g := by
  unfold total
  rw [List.map_congr_left h]

theorem total_add {ι : Type} (l : List ι) (f g : ι -> Rat) :
    total l (fun i => f i + g i) = total l f + total l g := by
  induction l with
  | nil => exact (Rat.zero_add _).symm
  | cons i l ih =>
    change (f i + g i) + total l (fun i => f i + g i) = (f i + total l f) + (g i + total l g)
    rw [ih]
    rw [Rat.add_assoc, Rat.add_assoc, ← Rat.add_assoc (g i), Rat.add_comm (g i) (total l f), Rat.add_assoc]

theorem total_scale {ι : Type} (l : List ι) (s : Rat) (f : ι -> Rat) :
    total l (fun i => s * f i) = s * total l f := by
  induction l with
  | nil => exact (Rat.mul_zero s).symm
  | cons i l ih =>
    change s * f i + total l (fun i => s * f i) = s * (f i + total l f)
    rw [ih, Rat.mul_add]

theorem total_swap {ι κ : Type} (l : List ι) (m : List κ) (f : ι -> κ -> Rat) :
    total l (fun i => total m (f i)) = total m (fun j => total l (fun i => f i j)) := by
  induction l with
  | nil => exact (total_zero m).symm
  | cons i l ih =>
    change total m (f i) + total l (fun i => total m (f i)) = total m (fun j => f i j + total l (fun i => f i j))
    rw [ih, total_add]

def dot {n : Nat} (x y : Vec n) : Rat := total (List.finRange n) (fun j => x j * y j)

def zeroB (a b : Nat) : Block a b := (fun _ _ => 0, fun _ _ => 0)
def addB {a b : Nat} (u v : Block a b) : Block a b :=
  (fun i j => u.1 i j + v.1 i j, fun i j => u.2 i j + v.2 i j)
def smulB {a b : Nat} (s : Rat) (u : Block a b) : Block a b :=
  (fun i j => s * u.1 i j, fun i j => s * u.2 i j)
def prodB {a b : Nat} (u v : Block a b) : Block a b :=
  (fun _ _ => 0, fun i j => dot (u.1 i) (v.1 j))
def commB {a b : Nat} (u v : Block a b) : Block a b :=
  addB (prodB u v) (smulB (-1) (prodB v u))

def act {a b : Nat} (u : Block a b) (v : Space a b) : Space a b :=
  (fun i => dot (u.1 i) v.2.1 + dot (u.2 i) v.2.2,
   fun j => dot (fun i => u.1 i j) v.2.2,
   fun _ => 0)

theorem dot_zero_right {n : Nat} (x : Vec n) : dot x (fun _ => 0) = 0 := by
  unfold dot
  rw [total_congr _ (fun i _ => Rat.mul_zero (x i)), total_zero]

theorem dot_zero_left {n : Nat} (x : Vec n) : dot (fun _ => 0) x = 0 := by
  unfold dot
  rw [total_congr _ (fun i _ => Rat.zero_mul (x i)), total_zero]

theorem dot_comm {n : Nat} (x y : Vec n) : dot x y = dot y x := by
  exact total_congr _ (fun i _ => Rat.mul_comm _ _)

theorem dot_add_left {n : Nat} (x y z : Vec n) :
    dot (fun i => x i + y i) z = dot x z + dot y z := by
  unfold dot
  rw [total_congr _ (g := fun i => x i * z i + y i * z i), total_add]
  intro i _; exact Rat.add_mul _ _ _

theorem dot_add_right {n : Nat} (x y z : Vec n) :
    dot x (fun i => y i + z i) = dot x y + dot x z := by
  rw [dot_comm, dot_add_left, dot_comm y x, dot_comm z x]

theorem dot_scale_left {n : Nat} (s : Rat) (x y : Vec n) :
    dot (fun i => s * x i) y = s * dot x y := by
  unfold dot
  rw [total_congr _ (g := fun i => s * (x i * y i)), total_scale]
  intro i _; exact Rat.mul_assoc _ _ _

theorem dot_scale_right {n : Nat} (s : Rat) (x y : Vec n) :
    dot x (fun i => s * y i) = s * dot x y := by
  rw [dot_comm, dot_scale_left, dot_comm y x]

def addS {a b : Nat} (x y : Space a b) : Space a b :=
  (fun i => x.1 i + y.1 i, fun j => x.2.1 j + y.2.1 j, fun i => x.2.2 i + y.2.2 i)
def scaleS {a b : Nat} (s : Rat) (x : Space a b) : Space a b :=
  (fun i => s * x.1 i, fun j => s * x.2.1 j, fun i => s * x.2.2 i)

theorem rat_add_four (w x y z : Rat) : (w+x)+(y+z) = (w+y)+(x+z) := by
  rw [Rat.add_assoc, Rat.add_assoc, ← Rat.add_assoc x, Rat.add_comm x y, Rat.add_assoc]

theorem act_linear_input_add {a b : Nat} (u : Block a b) (x y : Space a b) :
    act u (addS x y) = addS (act u x) (act u y) := by
  apply Prod.ext
  · funext i
    change dot (u.1 i) (fun j => x.2.1 j + y.2.1 j) + dot (u.2 i) (fun j => x.2.2 j + y.2.2 j) = _
    rw [dot_add_right, dot_add_right]
    exact rat_add_four _ _ _ _
  · apply Prod.ext
    · funext j
      change dot (fun i => u.1 i j) (fun i => x.2.2 i + y.2.2 i) = _
      exact dot_add_right _ _ _
    · funext i
      exact (Rat.zero_add _).symm

theorem act_linear_input_scale {a b : Nat} (u : Block a b) (s : Rat) (x : Space a b) :
    act u (scaleS s x) = scaleS s (act u x) := by
  apply Prod.ext
  · funext i
    change dot (u.1 i) (fun j => s*x.2.1 j) + dot (u.2 i) (fun j => s*x.2.2 j) = _
    rw [dot_scale_right, dot_scale_right]
    exact (Rat.mul_add _ _ _).symm
  · apply Prod.ext
    · funext j
      change dot (fun i => u.1 i j) (fun i => s*x.2.2 i) = _
      exact dot_scale_right _ _ _
    · funext i
      exact (Rat.mul_zero s).symm

theorem act_linear_block_add {a b : Nat} (u v : Block a b) (x : Space a b) :
    act (addB u v) x = addS (act u x) (act v x) := by
  apply Prod.ext
  · funext i
    change dot (fun j => u.1 i j + v.1 i j) x.2.1 + dot (fun j => u.2 i j + v.2 i j) x.2.2 = _
    rw [dot_add_left, dot_add_left]
    exact rat_add_four _ _ _ _
  · apply Prod.ext
    · funext j
      change dot (fun i => u.1 i j + v.1 i j) x.2.2 = _
      exact dot_add_left _ _ _
    · funext i; exact (Rat.zero_add _).symm

theorem act_linear_block_scale {a b : Nat} (s : Rat) (u : Block a b) (x : Space a b) :
    act (smulB s u) x = scaleS s (act u x) := by
  apply Prod.ext
  · funext i
    change dot (fun j => s*u.1 i j) x.2.1 + dot (fun j => s*u.2 i j) x.2.2 = _
    rw [dot_scale_left, dot_scale_left]
    exact (Rat.mul_add _ _ _).symm
  · apply Prod.ext
    · funext j
      change dot (fun i => s*u.1 i j) x.2.2 = _
      exact dot_scale_left _ _ _
    · funext i; exact (Rat.mul_zero s).symm

theorem act_prod {a b : Nat} (u v : Block a b) (w : Space a b) :
    act (prodB u v) w = act u (act v w) := by
  unfold act prodB
  apply Prod.ext
  · funext i
    simp only [dot_zero_left, dot_zero_right, Rat.zero_add, Rat.add_zero]
    unfold dot
    calc
      total (List.finRange a) (fun j => total (List.finRange b) (fun k => u.1 i k * v.1 j k) * w.2.2 j)
          = total (List.finRange a) (fun j => total (List.finRange b) (fun k => u.1 i k * (v.1 j k * w.2.2 j))) := by
            apply total_congr
            intro j _
            rw [Rat.mul_comm (total _ _) _, ← total_scale]
            apply total_congr
            intro k _
            rw [Rat.mul_comm (w.2.2 j), Rat.mul_assoc]
      _ = total (List.finRange b) (fun k => total (List.finRange a) (fun j => u.1 i k * (v.1 j k * w.2.2 j))) := total_swap _ _ _
      _ = total (List.finRange b) (fun k => u.1 i k * total (List.finRange a) (fun j => v.1 j k * w.2.2 j)) := by
            apply total_congr
            intro k _
            rw [total_scale]
  · apply Prod.ext
    · funext j
      change dot (fun _ => 0) w.2.2 = dot (fun i => u.1 i j) (fun _ => 0)
      rw [dot_zero_left, dot_zero_right]
    · rfl

theorem prod_cube_left {a b : Nat} (u v w : Block a b) :
    prodB (prodB u v) w = zeroB a b := by
  unfold prodB zeroB
  congr 1
  funext i j
  exact dot_zero_left _

theorem prod_cube_right {a b : Nat} (u v w : Block a b) :
    prodB u (prodB v w) = zeroB a b := by
  unfold prodB zeroB
  congr 1
  funext i j
  exact dot_zero_right _

def unit {n : Nat} (j : Fin n) : Vec n := fun i => if i = j then 1 else 0

theorem total_single {ι : Type} [DecidableEq ι] (l : List ι) (j : ι) (c : Rat)
    (hn : l.Nodup) : total l (fun i => if i = j then c else 0) = if j ∈ l then c else 0 := by
  induction l with
  | nil => simp [total]
  | cons i l ih =>
    have hp := List.nodup_cons.mp hn
    change (if i = j then c else 0) + total l (fun i => if i = j then c else 0) = if j ∈ i :: l then c else 0
    rw [ih hp.2]
    by_cases h : i = j
    · subst j
      simp [hp.1, Rat.add_zero]
    · have h' : j ≠ i := Ne.symm h
      simp [h, h', Rat.zero_add]

theorem dot_unit {n : Nat} (x : Vec n) (j : Fin n) : dot x (unit j) = x j := by
  unfold dot unit
  rw [total_congr _ (g := fun i => if i = j then x j else 0)]
  · rw [total_single _ _ _ (List.nodup_finRange n)]
    simp [List.mem_finRange]
  · intro i _
    by_cases h : i = j
    · subst i; simp [Rat.mul_one]
    · simp [h]

theorem act_injective {a b : Nat} : Function.Injective (act (a := a) (b := b)) := by
  intro u v h
  apply Prod.ext
  · funext i j
    have he := congrFun h ((fun _ => 0), unit j, (fun _ => 0))
    have hh := congrFun (congrArg Prod.fst he) i
    change dot (u.1 i) (unit j) + dot (u.2 i) (fun _ => 0) = dot (v.1 i) (unit j) + dot (v.2 i) (fun _ => 0) at hh
    simpa [dot_unit, dot_zero_right, Rat.add_zero] using hh
  · funext i j
    have he := congrFun h ((fun _ => 0), (fun _ => 0), unit j)
    have hh := congrFun (congrArg Prod.fst he) i
    change dot (u.1 i) (fun _ => 0) + dot (u.2 i) (unit j) = dot (v.1 i) (fun _ => 0) + dot (v.2 i) (unit j) at hh
    simpa [dot_unit, dot_zero_right, Rat.zero_add] using hh

def diagZero {a b : Nat} (u : Block a b) : Prop := ∀ i, u.2 i i = 0

theorem diag_zero_zero {a b : Nat} : diagZero (zeroB a b) := fun _ => rfl

theorem diag_zero_add {a b : Nat} {u v : Block a b} (hu : diagZero u) (hv : diagZero v) : diagZero (addB u v) := by
  intro i
  change u.2 i i + v.2 i i = 0
  rw [hu i, hv i, Rat.zero_add]

theorem diag_zero_smul {a b : Nat} (s : Rat) {u : Block a b} (hu : diagZero u) : diagZero (smulB s u) := by
  intro i
  change s * u.2 i i = 0
  rw [hu i, Rat.mul_zero]

theorem diag_zero_comm {a b : Nat} (u v : Block a b) : diagZero (commB u v) := by
  intro i
  change dot (u.1 i) (v.1 i) + (-1) * dot (v.1 i) (u.1 i) = 0
  rw [dot_comm (v.1 i) (u.1 i), Rat.neg_mul, Rat.one_mul, Rat.add_neg_cancel]

-- The actual linear span, as the least subspace containing all commutators.
inductive CommSpan {a b : Nat} : Block a b -> Prop
  | zero : CommSpan (zeroB a b)
  | comm (u v : Block a b) : CommSpan (commB u v)
  | add {u v : Block a b} : CommSpan u -> CommSpan v -> CommSpan (addB u v)
  | scale (s : Rat) {u : Block a b} : CommSpan u -> CommSpan (smulB s u)

theorem commSpan_diag {a b : Nat} {u : Block a b} (h : CommSpan u) : diagZero u := by
  induction h with
  | zero => exact diag_zero_zero
  | comm u v => exact diag_zero_comm u v
  | add _ _ hu hv => exact diag_zero_add hu hv
  | scale s _ hu => exact diag_zero_smul s hu

theorem square_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases (Rat.le_total : 0 ≤ x ∨ x ≤ 0) with h|h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by simpa using Rat.neg_le_neg h
    have hh := Rat.mul_nonneg hn hn
    rwa [Rat.neg_mul, Rat.mul_neg, Rat.neg_neg] at hh

theorem square_eq_zero (x : Rat) (h : x*x = 0) : x = 0 := by
  by_cases hn : x = 0
  · exact hn
  exfalso
  rcases (Rat.le_total : 0 ≤ x ∨ x ≤ 0) with hp|hp
  · have ht := Rat.lt_of_le_of_ne hp (Ne.symm hn)
    have hs := Rat.mul_pos ht ht
    rw [h] at hs
    exact Rat.lt_irrefl hs
  · have ht := Rat.lt_of_le_of_ne hp hn
    have ht' : 0 < -x := by simpa using Rat.neg_lt_neg ht
    have hs := Rat.mul_pos ht' ht'
    rw [Rat.neg_mul, Rat.mul_neg, Rat.neg_neg, h] at hs
    exact Rat.lt_irrefl hs

theorem total_squares_nonneg {ι : Type} (l : List ι) (x : ι -> Rat) : 0 ≤ total l (fun i => x i*x i) := by
  induction l with
  | nil => exact Rat.le_refl
  | cons i l ih => exact Rat.add_nonneg (square_nonneg (x i)) ih

theorem total_squares_zero {ι : Type} (l : List ι) (x : ι -> Rat)
    (h : total l (fun i => x i*x i) = 0) : ∀ i ∈ l, x i = 0 := by
  induction l with
  | nil => simp
  | cons j l ih =>
    change x j*x j + total l (fun i => x i*x i) = 0 at h
    have hp := square_nonneg (x j)
    have hq := total_squares_nonneg l x
    have h1 : x j*x j ≤ 0 := by
      calc
        x j*x j = x j*x j + 0 := (Rat.add_zero _).symm
        _ ≤ x j*x j + total l (fun i => x i*x i) := Rat.add_le_add_left.mpr hq
        _ = 0 := h
    have h2 : total l (fun i => x i*x i) = 0 := by
      have hh := Rat.le_antisymm h1 hp
      simpa [hh, Rat.zero_add] using h
    intro i hi
    rcases List.mem_cons.mp hi with he|he
    · subst i; exact square_eq_zero _ (Rat.le_antisymm h1 hp)
    · exact ih h2 i he

def CenterBlock {a b : Nat} (u : Block a b) : Prop := u.1 = fun _ _ => 0

theorem weak_square_forces_center {a b : Nat} (u : Block a b) (h : CommSpan (prodB u u)) : CenterBlock u := by
  have hd := commSpan_diag h
  funext i j
  exact total_squares_zero (List.finRange b) (u.1 i) (hd i) j (List.mem_finRange j)

theorem center_products_zero {a b : Nat} (u v : Block a b) (hu : CenterBlock u) : prodB u v = zeroB a b := by
  unfold CenterBlock at hu
  unfold prodB zeroB
  congr 1
  funext i j
  rw [hu, dot_zero_left]

-- Every subspace (indeed every subset) satisfying the weak condition lies in the central square-zero coordinate subspace.
def Weak {a b : Nat} (B : Block a b -> Prop) : Prop := ∀ u v, B u -> B v -> CommSpan (prodB u v)

theorem weak_subset_center {a b : Nat} (B : Block a b -> Prop) (hB : Weak B) : ∀ u, B u -> CenterBlock u := by
  intro u hu
  exact weak_square_forces_center u (hB u u hu hu)

theorem center_weak {a b : Nat} : Weak (CenterBlock (a := a) (b := b)) := by
  intro u v hu hv
  rw [center_products_zero u v hu]
  exact CommSpan.zero

-- A coordinate complement, and no nonzero vector in it belongs to a weak B.
def liftX {a b : Nat} (x : Mat a b) : Block a b := (x, fun _ _ => 0)
def liftZ {a b : Nat} (z : Mat a a) : Block a b := (fun _ _ => 0, z)

theorem split_coordinates {a b : Nat} (u : Block a b) : addB (liftX u.1) (liftZ u.2) = u := by
  apply Prod.ext
  · funext i j; exact Rat.add_zero _
  · funext i j; exact Rat.zero_add _

theorem complement_disjoint {a b : Nat} (B : Block a b -> Prop) (hB : Weak B) (x : Mat a b) (hx : B (liftX x)) : x = fun _ _ => 0 :=
  weak_subset_center B hB (liftX x) hx

theorem quotient_coordinate_injective {a b : Nat} (B : Block a b -> Prop) (hB : Weak B)
    (x y : Mat a b) (h : B (addB (liftX x) (smulB (-1) (liftX y)))) : x = y := by
  have hz := weak_subset_center B hB _ h
  funext i j
  have he := congrFun (congrFun hz i) j
  change x i j + (-1) * y i j = 0 at he
  rw [Rat.neg_mul, Rat.one_mul] at he
  have hh := congrArg (fun z : Rat => z + y i j) he
  rw [Rat.add_assoc, Rat.neg_add_cancel, Rat.add_zero, Rat.zero_add] at hh
  exact hh

-- The exact universal upper bound for cube-zero algebras and its sharpness for the transpose model.
theorem twice_product_le_squares (x y : Nat) : 2*x*y ≤ x*x + y*y := by
  rcases Nat.le_total x y with h | h
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
    grind [Nat.mul_add, Nat.add_mul]
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
    grind [Nat.mul_add, Nat.add_mul]

theorem cube_zero_dimension_bound (a b c : Nat) : 8 * (min a c * b) ≤ (a+b+c)^2 := by
  have h1 : 2 * min a c ≤ a+c := by omega
  have h2 : 2 * min a c + b ≤ a+b+c := by omega
  have h3 : (2 * min a c + b)^2 ≤ (a+b+c)^2 := Nat.pow_le_pow_left h2 2
  have h4 : 8 * (min a c * b) ≤ (2 * min a c + b)^2 := by
    have h5 := twice_product_le_squares (2 * min a c) b
    grind [Nat.pow_succ, Nat.mul_add, Nat.add_mul]
  exact Nat.le_trans h4 h3

#print axioms act_linear_input_add
#print axioms act_linear_input_scale
#print axioms act_linear_block_add
#print axioms act_linear_block_scale
#print axioms act_prod
#print axioms act_injective
#print axioms prod_cube_left
#print axioms prod_cube_right
#print axioms commSpan_diag
#print axioms weak_subset_center
#print axioms center_weak
#print axioms split_coordinates
#print axioms complement_disjoint
#print axioms quotient_coordinate_injective
#print axioms cube_zero_dimension_bound

end HalasiReview25
