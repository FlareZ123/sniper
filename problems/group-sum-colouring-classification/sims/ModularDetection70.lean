import Std

namespace ModularDetection70

abbrev Cong (m a b : Int) : Prop := a % m = b % m

theorem cong_add {m a b c d : Int} (h : Cong m a b) (k : Cong m c d) :
    Cong m (a+c) (b+d) := by
  unfold Cong at *
  rw [Int.add_emod, Int.add_emod b, h, k]

theorem cong_mul {m a b c d : Int} (h : Cong m a b) (k : Cong m c d) :
    Cong m (a*c) (b*d) := by
  unfold Cong at *
  rw [Int.mul_emod, Int.mul_emod b, h, k]

theorem cong_sub {m a b c d : Int} (h : Cong m a b) (k : Cong m c d) :
    Cong m (a-c) (b-d) := by
  unfold Cong at *
  rw [Int.sub_emod, Int.sub_emod b, h, k]

theorem zero_mod_sum {m : Int} (xs : List Int) (h : ∀ a ∈ xs, a % m = 0) :
    xs.sum % m = 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hs := ih (fun b hb => h b (by simp [hb]))
    simpa [Cong, List.sum_cons] using cong_add (m:=m) (a:=a) (b:=0)
      (c:=xs.sum) (d:=0) (by simpa [Cong] using ha) (by simpa [Cong] using hs)

def prod : List Int → Int
  | [] => 1
  | x :: xs => x * prod xs

theorem prod_cong (m : Int) (f g : Nat → Int) (ds : List Nat)
    (h : ∀ i, Cong m (f i) (g i)) :
    Cong m (prod (ds.map f)) (prod (ds.map g)) := by
  induction ds with
  | nil => rfl
  | cons i ds ih => exact cong_mul (h i) ih

-- A Smith term records sign/weight, free dimension, and positive invariant factors.
abbrev SmithTerm := Int × Nat × List Nat

def smithValue (h : Int) (t : Nat → Int) (s : SmithTerm) : Int :=
  s.1 * h ^ s.2.1 * prod (s.2.2.map t)

def smithSum (h : Int) (t : Nat → Int) (ss : List SmithTerm) : Int :=
  (ss.map (smithValue h t)).sum

theorem smith_sum_cong (m h : Int) (f g : Nat → Int) (ss : List SmithTerm)
    (ht : ∀ i, Cong m (f i) (g i)) :
    Cong m (smithSum h f ss) (smithSum h g ss) := by
  induction ss with
  | nil => rfl
  | cons s ss ih =>
    exact cong_add (cong_mul (m:=m) (a:=s.1*h^s.2.1) (b:=s.1*h^s.2.1) rfl
      (prod_cong m f g s.2.2 ht)) ih

-- Literal inclusion-exclusion for any finite list of assignments and bad events.
def avoid {α : Type} (bad : List (α → Bool)) (x : α) : Bool :=
  bad.all (fun p => !(p x))

def countAvoid {α : Type} (xs : List α) (bad : List (α → Bool)) : Nat :=
  (xs.filter (avoid bad)).length

def ieCount {α : Type} (xs : List α) : List (α → Bool) → Int
  | [] => xs.length
  | p :: ps => ieCount xs ps - ieCount (xs.filter p) ps

theorem count_partition {α : Type} (xs : List α) (p f : α → Bool) :
    (xs.filter f).length = ((xs.filter p).filter f).length +
      (xs.filter (fun x => !p x && f x)).length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases hp : p x <;> cases hf : f x <;> simp [hp, hf, ih] <;> omega

theorem ie_count_literal {α : Type} (xs : List α) (bad : List (α → Bool)) :
    ieCount xs bad = (countAvoid xs bad : Int) := by
  induction bad generalizing xs with
  | nil =>
    have he : xs.filter (avoid []) = xs := List.filter_eq_self.mpr (fun x hx => rfl)
    simp [ieCount, countAvoid, he]
  | cons p ps ih =>
    rw [ieCount, ih, ih]
    have h := count_partition xs p (avoid ps)
    have he : countAvoid xs (p::ps) = (xs.filter (fun x => !p x && avoid ps x)).length := rfl
    unfold countAvoid at *
    rw [he]
    omega

-- The triangular star transform, with ordinary Pascal coefficients.
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

theorem choose_above (n k : Nat) (h : n < k) : choose n k = 0 := by
  induction n generalizing k with
  | zero => cases k <;> simp [choose] at *
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k => simp [choose, ih k (by omega), ih (k+1) (by omega)]

theorem choose_diag (n : Nat) : choose n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [choose, ih, choose_above n (n+1) (by omega)]

def starCore (d : Nat) (delta : Nat → Int) : Int :=
  ((List.range d).map (fun i => (choose d (i+1) : Int) * delta i)).sum

theorem star_split (n : Nat) (delta : Nat → Int) :
    starCore (n+1) delta =
      ((List.range n).map (fun i => (choose (n+1) (i+1) : Int) * delta i)).sum + delta n := by
  simp [starCore, List.range_succ, List.map_append, List.sum_append, choose_diag]

theorem weighted_zero (m : Int) (a : Nat → Int) (d : Nat → Int) (n : Nat)
    (h : ∀ i < n, d i % m = 0) :
    ((List.range n).map (fun i => a i * d i)).sum % m = 0 := by
  apply zero_mod_sum
  intro v hv
  obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hv
  have hd := h i (List.mem_range.mp hi)
  rw [Int.mul_emod, hd]
  simp

theorem star_transform_iff (m : Int) (delta : Nat → Int) :
    (∀ n, starCore (n+1) delta % m = 0) ↔ (∀ n, delta n % m = 0) := by
  constructor
  · intro hs n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      have hp := weighted_zero m (fun i => (choose (n+1) (i+1) : Int)) delta n ih
      have hn := hs n
      rw [star_split, Int.add_emod, hp] at hn
      simpa [Int.emod_emod] using hn
  · intro hd n
    exact weighted_zero m (fun i => (choose (n+1) (i+1) : Int)) delta (n+1)
      (fun i _ => hd i)

-- Exponents for H=(C_(q^k))^(2L), K=(C_(q^(k-1)))^L x (C_(q^(k+1)))^L.
def expH (k j : Nat) := 2 * min k j
def expK (k j : Nat) := min (k-1) j + min (k+1) j

theorem exponents_equal_off (k j : Nat) (hk : k > 0) (hj : j ≠ k) :
    expH k j = expK k j := by
  unfold expH expK
  rcases Nat.lt_or_gt_of_ne hj with hj | hj
  · have h1 : j ≤ k-1 := by omega
    have h2 : j ≤ k+1 := by omega
    simp [Nat.min_eq_right (Nat.le_of_lt hj), Nat.min_eq_right h1, Nat.min_eq_right h2]
    omega
  · have h1 : k-1 ≤ j := by omega
    have h2 : k+1 ≤ j := by omega
    simp [Nat.min_eq_left (Nat.le_of_lt hj), Nat.min_eq_left h1, Nat.min_eq_left h2]
    omega

theorem exponent_at (k : Nat) (hk : k > 0) :
    expH k k = 2*k ∧ expK k k = 2*k-1 := by
  unfold expH expK
  have h1 : k-1 ≤ k := by omega
  have h2 : k ≤ k+1 := by omega
  simp [Nat.min_eq_left h1, Nat.min_eq_right h2]
  omega

def torsH (x : Int) (k j : Nat) := x ^ expH k j
def torsK (x : Int) (k j : Nat) := x ^ expK k j

theorem torsion_gap (x : Int) (k j : Nat) (hk : k > 0) :
    torsH x k j - torsK x k j = if j = k then x^(2*k-1)*(x-1) else 0 := by
  by_cases hj : j=k
  · subst j
    have h := exponent_at k hk
    have hsucc : 2*k = (2*k-1)+1 := by omega
    have hp : x ^ (2*k) = x ^ (2*k-1) * x := by
      calc
        x ^ (2*k) = x ^ ((2*k-1)+1) := congrArg (fun n : Nat => x^n) hsucc
        _ = _ := Int.pow_succ ..
    simp [torsH, torsK, h.1, h.2, hp, Int.mul_sub]
  · simp [torsH, torsK, exponents_equal_off k j hk hj, hj]

theorem exact_family_modulus (m x : Int) (k : Nat) (hk : k > 0) :
    (∀ j, Cong m (torsH x k j) (torsK x k j)) ↔
    m ∣ x^(2*k-1)*(x-1) := by
  constructor
  · intro h
    have he := (Int.emod_eq_emod_iff_emod_sub_eq_zero).mp (h k)
    rw [torsion_gap x k k hk, ite_eq_left rfl] at he
    exact Int.dvd_iff_emod_eq_zero.mpr he
  · intro hd j
    apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
    rw [torsion_gap x k j hk]
    by_cases hj : j=k
    · simp [hj, Int.emod_eq_zero_of_dvd hd]
    · simp [hj]

-- Algebraic cores of the bipartite cubic parity argument.
def spinDot (a b c d : Int) (u v : Bool) : Int :=
  if u == v then a*c+b*d else a*d+b*c

theorem spin_dot_swap (a b c d : Int) (u v : Bool) :
    spinDot a b c d u v = spinDot c d a b u v := by
  cases u <;> cases v <;> simp [spinDot, Int.mul_comm, Int.add_comm]

def spinWeight (a b c d : Int) (edges : List (Bool × Bool)) : Int :=
  prod (edges.map fun (u,v) => spinDot a b c d u v)

theorem spin_product_swap (a b c d : Int) (edges : List (Bool × Bool)) :
    spinWeight a b c d edges = spinWeight c d a b edges := by
  induction edges with
  | nil => rfl
  | cons e es ih =>
    rcases e with ⟨u,v⟩
    change spinDot a b c d u v * spinWeight a b c d es =
      spinDot c d a b u v * spinWeight c d a b es
    rw [spin_dot_swap a b c d u v, ih]

theorem cubic_signature (a b : Int) :
    a*a*a+b*b*b+(a*b)*(a+b) = (a+b)*(a*a+b*b) := by
  simp [Int.mul_add, Int.mul_comm, Int.mul_left_comm,
    Int.add_assoc, Int.add_comm, Int.add_left_comm]

#print axioms smith_sum_cong
#print axioms ie_count_literal
#print axioms choose_diag
#print axioms star_transform_iff
#print axioms exponents_equal_off
#print axioms torsion_gap
#print axioms exact_family_modulus

#print axioms spin_dot_swap
#print axioms spin_product_swap
#print axioms cubic_signature

end ModularDetection70
