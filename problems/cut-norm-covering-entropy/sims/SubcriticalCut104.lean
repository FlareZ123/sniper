import CriticalCut104

namespace SubcriticalCut104

open CriticalCut104

private theorem count_le_n {n} (p : Fin n → Bool) : count p ≤ n := by
  unfold count
  simpa using List.countP_le_length (p := p) (l := List.finRange n)

private theorem count_eq {n} (p q : Fin n → Bool) (h : ∀ i, p i = q i) : count p = count q := by
  rw [show p = q from funext h]

private theorem count_mono_list {α : Type} (p q : α → Bool) (h : ∀ i, p i = true → q i = true) (l : List α) :
    l.countP p ≤ l.countP q := by
  induction l with
  | nil => simp
  | cons a t ih =>
    rw [List.countP_cons, List.countP_cons]
    cases hp : p a <;> cases hq : q a <;> simp_all <;> omega

private theorem count_mono {n} (p q : Fin n → Bool) (h : ∀ i, p i = true → q i = true) : count p ≤ count q :=
  count_mono_list p q h _

private theorem count_split_list {α : Type} (p q : α → Bool) (l : List α) :
    l.countP p = l.countP (fun i => p i && q i) + l.countP (fun i => p i && !q i) := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.countP_cons]
    cases hp : p a <;> cases hq : q a <;> simp_all <;> omega

private theorem count_split {n} (p q : Fin n → Bool) :
    count p = count (fun i => p i && q i) + count (fun i => p i && !q i) :=
  count_split_list p q _

private theorem count_compl_list {α : Type} (p : α → Bool) (l : List α) :
    l.countP p + l.countP (fun i => !p i) = l.length := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.countP_cons, List.length_cons]
    cases hp : p a <;> simp_all <;> omega

private theorem count_compl {n} (p : Fin n → Bool) : count p + count (fun i => !p i) = n := by
  unfold count
  rw [count_compl_list, List.length_finRange]

private theorem sum_mono_list {α : Type} (f g : α → Nat) (h : ∀ x, f x ≤ g x) (l : List α) :
    (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a t ih => simp only [List.map_cons, List.sum_cons]; have := h a; omega

private theorem sum_mono {n} (f g : Fin n → Nat) (h : ∀ x, f x ≤ g x) : rowsum f ≤ rowsum g :=
  sum_mono_list f g h _

private theorem sum_if_count_list {α : Type} (p : α → Bool) (c : Nat) (l : List α) :
    (l.map (fun i => if p i then c else 0)).sum = l.countP p * c := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons, List.countP_cons, ih, Nat.add_mul]
    cases ha : p a <;> simp [Nat.add_comm]

private theorem sum_if_count {n} (p : Fin n → Bool) (c : Nat) :
    rowsum (fun i => if p i then c else 0) = count p * c := sum_if_count_list p c _

private theorem sum_add_list {α : Type} (f g : α → Nat) (l : List α) :
    (l.map (fun i => f i + g i)).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a t ih => simp only [List.map_cons, List.sum_cons, ih]; omega

private theorem sum_add {n} (f g : Fin n → Nat) :
    rowsum (fun i => f i + g i) = rowsum f + rowsum g := sum_add_list f g _

private theorem sum_const_list {α : Type} (c : Nat) (l : List α) :
    (l.map (fun _ => c)).sum = l.length*c := by
  induction l with
  | nil => simp
  | cons a t ih => simp only [List.map_cons, List.sum_cons, List.length_cons, ih, Nat.add_mul, Nat.one_mul]; omega

private theorem sum_const {n} (c : Nat) : rowsum (fun _ : Fin n => c) = n*c := by
  unfold rowsum
  rw [sum_const_list, List.length_finRange]

private theorem row_lower {n} (I J K L P Q : Fin n → Bool)
    (h : ∀ i j, P i = true → Q j = true → ((I i && J j) == (K i && L j)) = true) :
    count P * count Q ≤ rectDiff I J K L := by
  unfold rectDiff
  rw [← sum_if_count]
  apply sum_mono
  intro i
  cases hp : P i with
  | false => simp
  | true =>
    simp only [ite_true]
    apply count_mono
    intro j hq
    exact h i j hp hq

private theorem outside_lower {n} (I J K L : Fin n → Bool) :
    count (fun i => !I i) * count (fun j => !L j) ≤ rectDiff I J K L := by
  apply row_lower
  intro i j hi hj
  have hi' : I i = false := by cases h : I i <;> simp_all
  have hj' : L j = false := by cases h : L j <;> simp_all
  simp [hi', hj']

private theorem overlap_lower {n} (I J K L : Fin n → Bool) :
    count (fun i => I i && K i) * count (fun j => J j && L j) ≤ rectDiff I J K L := by
  apply row_lower
  intro i j hi hj
  have hi' := (Bool.and_eq_true _ _).mp hi
  have hj' := (Bool.and_eq_true _ _).mp hj
  simp [hi'.1, hi'.2, hj'.1, hj'.2]

private theorem inner_lower {n} (I J K L : Fin n → Bool) :
    count (fun i => I i && !K i) * count (fun j => !J j) ≤ rectDiff I J K L := by
  apply row_lower
  intro i j hi hj
  have hi' := (Bool.and_eq_true _ _).mp hi
  have hk : K i = false := by cases h : K i <;> simp_all
  have hj' : J j = false := by cases h : J j <;> simp_all
  simp [hk, hj']

private theorem side_bound {n a b : Nat} (hn : 0 < n) (ha : a ≤ n) (hb : b ≤ n) (h : n*n ≤ 5*(a*b)) :
    n ≤ 5*a ∧ n ≤ 5*b := by
  constructor
  · apply Nat.le_of_mul_le_mul_right (c := n) _ hn
    calc
      n*n ≤ 5*(a*b) := h
      _ = (5*a)*b := by rw [Nat.mul_assoc]
      _ ≤ (5*a)*n := Nat.mul_le_mul_left _ hb
  · apply Nat.le_of_mul_le_mul_right (c := n) _ hn
    calc
      n*n ≤ 5*(a*b) := h
      _ = (5*b)*a := by rw [Nat.mul_comm a b, Nat.mul_assoc]
      _ ≤ (5*b)*n := Nat.mul_le_mul_left _ ha

private theorem area_sum_bound {n} (I J K L : Fin n → Bool) :
    count I * count J + count K * count L ≤ n*n + rectDiff I J K L := by
  rw [← sum_if_count I (count J), ← sum_if_count K (count L), ← sum_add, ← sum_const n]
  unfold rectDiff
  rw [← sum_add]
  apply sum_mono
  intro i
  cases I i <;> cases K i <;> simp only [Bool.false_and, Bool.true_and, Bool.false_eq_true, ite_true, ite_false, Nat.zero_add, Nat.add_zero]
  · omega
  · have := count_le_n L
    omega
  · have := count_le_n J
    omega
  · have hs := count_split J L
    have ht := count_split L J
    have hcap : count (fun j => J j && L j) ≤ count (fun j => J j == L j) := by
      apply count_mono
      intro j hj
      have hj' := (Bool.and_eq_true _ _).mp hj
      simp [hj'.1,hj'.2]
    have he : count (fun j => L j && J j) = count (fun j => J j && L j) := by
      apply count_eq
      intro j
      rw [Bool.and_comm]
    have hu : count (fun j => J j && !L j) ≤ count (fun j => !L j) := by
      apply count_mono
      intro j hj
      exact ((Bool.and_eq_true _ _).mp hj).2
    have hl := count_compl L
    omega

private theorem ten_mul_bound {n a b D : Nat} (ha : n ≤ 10*a) (hab : a*b ≤ D) : n*b ≤ 10*D := by
  calc
    n*b ≤ (10*a)*b := Nat.mul_le_mul_right _ ha
    _ = 10*(a*b) := by rw [Nat.mul_assoc]
    _ ≤ 10*D := Nat.mul_le_mul_left _ hab

private theorem small_side {n b D : Nat} (hn : 0 < n) (hD : 100*D ≤ n*n) (hb : n*b ≤ 10*D) : 10*b ≤ n := by
  apply Nat.le_of_mul_le_mul_left (c := n) _ hn
  have hh := Nat.mul_le_mul_left 10 hb
  have he : n*(10*b) = 10*(n*b) := by grind
  have he' : 10*(10*D)=100*D := by omega
  omega

private theorem approximate_row {n} (I J K L : Fin n → Bool) (hn : 0 < n)
    (hI : n ≤ 5*count I) (hJ : n ≤ 5*count J)
    (hOff : 10*count I ≤ 9*n) (hD : 100*rectDiff I J K L ≤ n*n) :
    n * count (fun j => !J j) ≤ 10*rectDiff I J K L := by
  have hCI := count_compl I
  have hOff' : n ≤ 10*count (fun i => !I i) := by omega
  have hL := ten_mul_bound hOff' (outside_lower I J K L)
  have hLsmall := small_side hn hD hL
  have hs := count_split J L
  have hpart : count (fun j => J j && !L j) ≤ count (fun j => !L j) := by
    apply count_mono
    intro j hj
    exact ((Bool.and_eq_true _ _).mp hj).2
  have hv : n ≤ 10*count (fun j => J j && L j) := by omega
  have hu := ten_mul_bound hv (by rw [Nat.mul_comm]; exact overlap_lower I J K L)
  have hus := small_side hn hD hu
  have hsplit := count_split I K
  have hinner : n ≤ 10*count (fun i => I i && !K i) := by omega
  exact ten_mul_bound hinner (inner_lower I J K L)

-- Fully quantified finite approximate rigidity, with the symmetric difference to a strip bounded by 10D.
theorem approximate_strips {n} (I J K L : Fin n → Bool) (hn : 0 < n)
    (hR : n*n ≤ 5*(count I * count J)) (hS : n*n ≤ 5*(count K * count L))
    (hD : 100*rectDiff I J K L ≤ n*n) :
    count I * count (fun j => !J j) ≤ 10*rectDiff I J K L ∨
    count J * count (fun i => !I i) ≤ 10*rectDiff I J K L := by
  have hb := side_bound hn (count_le_n I) (count_le_n J) hR
  have has := area_sum_bound I J K L
  have hA : 100*(count I * count J) ≤ 81*(n*n) := by omega
  by_cases hI : 10*count I ≤ 9*n
  · left
    exact Nat.le_trans (Nat.mul_le_mul_right _ (count_le_n I)) (approximate_row I J K L hn hb.1 hb.2 hI hD)
  · have hJ : 10*count J ≤ 9*n := by
      by_cases hJ : 10*count J ≤ 9*n
      · exact hJ
      · have h1 : 9*n < 10*count I := by omega
        have h2 : 9*n < 10*count J := by omega
        have hh : (9*n)*(9*n) < (10*count I)*(10*count J) := by
          exact Nat.mul_lt_mul_of_lt_of_lt h1 h2
        have hE1 : (9*n)*(9*n) = 81*(n*n) := by grind
        have hE2 : (10*count I)*(10*count J) = 100*(count I*count J) := by grind
        omega
    right
    have hD' : 100*rectDiff J I L K ≤ n*n := by rw [← transpose_diff I J K L]; exact hD
    have h := approximate_row J I L K hn hb.2 hb.1 hJ hD'
    rw [← transpose_diff I J K L] at h
    exact Nat.le_trans (Nat.mul_le_mul_right _ (count_le_n J)) h

-- A dyadic coordinate tree avoids any hidden finite-dimensional assumptions.
inductive DVec : Nat → Type where
  | scalar : Rat → DVec 0
  | pair : DVec k → DVec k → DVec (k+1)

inductive Word : Nat → Type where
  | empty : Word 0
  | cons : Bool → Word k → Word (k+1)

open DVec Word

def energy : DVec k → Rat
  | scalar x => x*x
  | pair x y => energy x + energy y

def dot : DVec k → DVec k → Rat
  | scalar x, scalar y => x*y
  | pair a b, pair x y => dot a x + dot b y

def plus : DVec k → DVec k → DVec k
  | scalar x, scalar y => scalar (x+y)
  | pair a b, pair x y => pair (plus a x) (plus b y)

def minus : DVec k → DVec k → DVec k
  | scalar x, scalar y => scalar (x-y)
  | pair a b, pair x y => pair (minus a x) (minus b y)

def neg : DVec k → DVec k
  | scalar x => scalar (-x)
  | pair x y => pair (neg x) (neg y)

def pattern : Word k → DVec k
  | empty => scalar 1
  | cons b w => let x := pattern w; pair x (if b then neg x else x)

def isSign : DVec k → Prop
  | scalar x => x=1 ∨ x= -1
  | pair x y => isSign x ∧ isSign y

private theorem neg_sign {k} (v : DVec k) (h : isSign v) : isSign (neg v) := by
  induction v with
  | scalar x => simp only [isSign, neg] at *; grind
  | pair x y ihx ihy => exact ⟨ihx h.1, ihy h.2⟩

theorem pattern_sign {k} (w : Word k) : isSign (pattern w) := by
  induction w with
  | empty => simp [pattern, isSign]
  | cons b w ih => cases b <;> simp [pattern, isSign, ih, neg_sign _ ih]

private theorem dot_plus {k} (a x y : DVec k) : dot a (plus x y) = dot a x + dot a y := by
  induction k with
  | zero => cases a; cases x; cases y; simp [dot, plus]; grind
  | succ k ih =>
    cases a with | pair a b =>
      cases x with | pair x₁ x₂ =>
        cases y with | pair y₁ y₂ =>
          simp only [dot, plus, ih]
          grind

private theorem dot_minus {k} (a x y : DVec k) : dot a (minus x y) = dot a x - dot a y := by
  induction k with
  | zero => cases a; cases x; cases y; simp [dot, minus]; grind
  | succ k ih =>
    cases a with | pair a b =>
      cases x with | pair x₁ x₂ =>
        cases y with | pair y₁ y₂ =>
          simp only [dot, minus, ih]
          grind

private theorem dot_neg {k} (a x : DVec k) : dot (neg a) x = -dot a x := by
  induction k with
  | zero => cases a; cases x; simp [dot, neg]; grind
  | succ k ih =>
    cases a with | pair a b =>
      cases x with | pair x₁ x₂ =>
        simp only [dot, neg, ih]
        grind

private theorem parallelogram {k} (x y : DVec k) :
    energy (plus x y) + energy (minus x y) = 2*(energy x + energy y) := by
  induction k with
  | zero => cases x; cases y; simp [energy, plus, minus]; grind
  | succ k ih =>
    cases x with | pair x₁ x₂ =>
      cases y with | pair y₁ y₂ =>
        simp only [energy, plus, minus]
        have h1 := ih x₁ y₁
        have h2 := ih x₂ y₂
        grind

-- All dyadic dimensions, a fixed sign family indexed by exactly k bits.
theorem exists_large_walsh {k} (x : DVec k) : ∃ w : Word k, energy x ≤ dot (pattern w) x * dot (pattern w) x := by
  induction k with
  | zero => cases x; exact ⟨empty, by simp [energy, dot, pattern]⟩
  | succ k ih =>
    cases x with | pair x y =>
      have h := parallelogram x y
      by_cases hp : energy x + energy y ≤ energy (plus x y)
      · obtain ⟨w, hw⟩ := ih (plus x y)
        refine ⟨cons false w, ?_⟩
        simp only [energy, pattern, Bool.false_eq_true, ite_false, dot]
        rw [dot_plus] at hw
        grind
      · have hm : energy x + energy y ≤ energy (minus x y) := by grind
        obtain ⟨w, hw⟩ := ih (minus x y)
        refine ⟨cons true w, ?_⟩
        simp only [energy, pattern, ite_true, dot, dot_neg]
        rw [dot_minus] at hw
        grind

-- Literal coordinate-list and finite family-size bridges.
def flatten : DVec k → List Rat
  | scalar x => [x]
  | pair x y => flatten x ++ flatten y

theorem flatten_length {k} (x : DVec k) : (flatten x).length = 2^k := by
  induction x with
  | scalar x => simp [flatten]
  | pair x y hx hy => simp only [flatten, List.length_append, hx, hy, Nat.pow_succ]; omega

theorem flatten_surj (k : Nat) (l : List Rat) (h : l.length=2^k) : ∃ v : DVec k, flatten v=l := by
  induction k generalizing l with
  | zero =>
    cases l with
    | nil => simp at h
    | cons a t =>
      have ht : t.length=0 := by
        change t.length+1=2^0 at h
        omega
      have he : t=[] := List.eq_nil_of_length_eq_zero ht
      exact ⟨scalar a, by simp [flatten, he]⟩
  | succ k ih =>
    rw [Nat.pow_succ] at h
    have hl : (l.take (2^k)).length=2^k := List.length_take_of_le (by omega)
    have hr : (l.drop (2^k)).length=2^k := by rw [List.length_drop, h]; omega
    obtain ⟨u,hu⟩ := ih _ hl
    obtain ⟨v,hv⟩ := ih _ hr
    exact ⟨pair u v, by simp [flatten, hu,hv]⟩

private theorem rat_sum_append (a b : List Rat) : (a++b).sum = a.sum+b.sum := by
  induction a with
  | nil => simp [Rat.zero_add]
  | cons x t ih => simp only [List.cons_append, List.sum_cons, ih, Rat.add_assoc]

theorem energy_flatten {k} (x : DVec k) : energy x = ((flatten x).map (fun q => q*q)).sum := by
  induction x with
  | scalar x => simp [energy, flatten, Rat.add_zero]
  | pair x y hx hy => simp only [energy, flatten, List.map_append, rat_sum_append, hx, hy]

theorem dot_flatten {k} (x y : DVec k) : dot x y = (List.zipWith (· * ·) (flatten x) (flatten y)).sum := by
  induction k with
  | zero => cases x; cases y; simp [dot, flatten, Rat.add_zero]
  | succ k ih =>
    cases x with | pair x₁ x₂ =>
      cases y with | pair y₁ y₂ =>
        simp only [dot, flatten]
        rw [List.zipWith_append (by rw [flatten_length, flatten_length]), rat_sum_append, ← ih, ← ih]

theorem flatten_sign {k} (x : DVec k) (h : isSign x) : ∀ q ∈ flatten x, q=1 ∨ q= -1 := by
  induction x with
  | scalar x => intro q hq; simp [flatten] at hq; subst q; exact h
  | pair x y hx hy =>
    intro q hq
    simp only [flatten, List.mem_append] at hq
    exact hq.elim (hx h.1 q) (hy h.2 q)

def allWords : (k : Nat) → List (Word k)
  | 0 => [empty]
  | k+1 => (allWords k).map (cons false) ++ (allWords k).map (cons true)

theorem allWords_length (k : Nat) : (allWords k).length=2^k := by
  induction k with
  | zero => simp [allWords]
  | succ k ih => simp only [allWords, List.length_append, List.length_map, ih, Nat.pow_succ]; omega

theorem allWords_complete {k} (w : Word k) : w ∈ allWords k := by
  induction w with
  | empty => simp [allWords]
  | cons b w ih =>
    cases b
    · exact List.mem_append.mpr (Or.inl (List.mem_map.mpr ⟨w, ih, rfl⟩))
    · exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨w, ih, rfl⟩))

-- A fixed list of exactly 2^k sign patterns, each of length 2^k, works for all rational vectors of that length.
theorem walsh_list (k : Nat) : ∃ F : List (List Rat), F.length=2^k ∧
    (∀ v ∈ F, v.length=2^k ∧ ∀ x ∈ v, x=1 ∨ x= -1) ∧
    (∀ a : List Rat, a.length=2^k → ∃ v ∈ F,
      (a.map (fun x => x*x)).sum ≤ (List.zipWith (· * ·) v a).sum * (List.zipWith (· * ·) v a).sum) := by
  let F := (allWords k).map (fun w => flatten (pattern w))
  refine ⟨F, ?_, ?_, ?_⟩
  · simp [F, allWords_length]
  · intro v hv
    obtain ⟨w,hw,he⟩ := List.mem_map.mp hv
    subst v
    exact ⟨flatten_length _, flatten_sign _ (pattern_sign w)⟩
  · intro a ha
    obtain ⟨x,hx⟩ := flatten_surj k a ha
    obtain ⟨w,hw⟩ := exists_large_walsh x
    refine ⟨flatten (pattern w), List.mem_map.mpr ⟨w, allWords_complete w, rfl⟩, ?_⟩
    rwa [energy_flatten, dot_flatten, hx] at hw

-- Exact polynomial constants used in the small-window proof.
theorem bracket_shift (t d r : Rat) (ht : 0 ≤ t) (hd : d=1/4-t) (hmin : 1/5 ≤ d)
    (hr : d < r) : 1/4 ≤ d+8*t*r := by
  have h : (1/5:Rat)*t ≤ r*t := Rat.mul_le_mul_of_nonneg_right (by grind) ht
  grind

theorem walsh_budget (k m : Nat) (hk : 1 ≤ k) (hm : 1048576*k*k ≤ m) :
    13440*k ≤ m ∧ 128*(32*k)*(32*k) ≤ m := by
  have h := Nat.mul_le_mul_left k hk
  have e : 128*(32*k)*(32*k) = 131072*k*k := by grind
  constructor
  · have hh : 1048576*k ≤ 1048576*k*k := by
      simpa [Nat.mul_assoc] using Nat.mul_le_mul_left 1048576 h
    omega
  · have h' := Nat.mul_le_mul_right (k*k) (show 131072 ≤ 1048576 by decide)
    have he : 131072*(k*k) = 131072*k*k := by grind
    have he' : 1048576*(k*k) = 1048576*k*k := by grind
    omega

-- Geometric series tail for the multiscale discrepancy budget, no transcendentals needed.
def geom : Nat → Rat
  | 0 => 0
  | k+1 => geom k + ((k:Rat)+2)*(3/4:Rat)^k

theorem geom_identity (k : Nat) : geom k + (3/4:Rat)^k * (4*(k:Rat)+20) = 20 := by
  induction k with
  | zero => simp [geom]; grind
  | succ k ih =>
    simp only [geom, Rat.pow_succ, Rat.natCast_add, Rat.natCast_ofNat]
    grind

#print axioms approximate_strips
#print axioms pattern_sign
#print axioms exists_large_walsh
#print axioms walsh_list
#print axioms bracket_shift
#print axioms walsh_budget
#print axioms geom_identity

end SubcriticalCut104
