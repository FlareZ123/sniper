import Std

namespace ForestTripleLattice22

structure Cut where
  c : Nat
  j : Nat
  s : Bool
  deriving DecidableEq, Repr

def ordered (xs : List Cut) : Prop :=
  xs.Pairwise (fun a b => a.c < b.c ∧ a.j ≤ b.j)

def bounded (N : Nat) (xs : List Cut) : Prop :=
  ∀ a ∈ xs, 0 < a.c ∧ a.c ≤ N ∧ a.j ≤ 3

-- A threshold is the first selected cut with j >= k, or the right sentinel.
def threshold (N k : Nat) : List Cut → Nat
  | [] => N + 1
  | a :: xs => if k ≤ a.j then a.c else threshold N k xs

theorem threshold_mem (N k : Nat) (xs : List Cut) :
    threshold N k xs = N + 1 ∨ ∃ a ∈ xs, threshold N k xs = a.c := by
  induction xs with
  | nil => exact Or.inl rfl
  | cons a xs ih =>
    simp only [threshold]
    split
    · exact Or.inr ⟨a, by simp, rfl⟩
    · rcases ih with h | ⟨b, hb, h⟩
      · exact Or.inl h
      · exact Or.inr ⟨b, by simp [hb], h⟩

theorem threshold_bounds (N k : Nat) (xs : List Cut) (h : bounded N xs) :
    0 < threshold N k xs ∧ threshold N k xs ≤ N + 1 := by
  rcases threshold_mem N k xs with e | ⟨a, ha, e⟩
  · omega
  · have hb := h a ha
    omega

theorem threshold_mono (N k l : Nat) (xs : List Cut) (hk : k ≤ l)
    (ho : ordered xs) (hb : bounded N xs) :
    threshold N k xs ≤ threshold N l xs := by
  induction xs with
  | nil => simp [threshold]
  | cons a xs ih =>
    have hp := List.pairwise_cons.mp ho
    have bt : bounded N xs := by
      intro b h
      exact hb b (by simp [h])
    have ha := hb a (by simp)
    by_cases hka : k ≤ a.j
    · by_cases hla : l ≤ a.j
      · simp [threshold, hka, hla]
      · simp [threshold, hka, hla]
        rcases threshold_mem N l xs with e | ⟨b, h, e⟩
        · omega
        · have hab := hp.1 b h
          omega
    · have hla : ¬ l ≤ a.j := by omega
      simp only [threshold, ite_eq_right hka, ite_eq_right hla]
      exact ih hp.2 bt

theorem threshold_iff (N k : Nat) (xs : List Cut) (ho : ordered xs)
    (hb : bounded N xs) (a : Cut) (ha : a ∈ xs) :
    threshold N k xs ≤ a.c ↔ k ≤ a.j := by
  induction xs with
  | nil => simp at ha
  | cons b xs ih =>
    have hp := List.pairwise_cons.mp ho
    have bt : bounded N xs := by
      intro x hx
      exact hb x (by simp [hx])
    have bb := hb b (by simp)
    rcases List.mem_cons.mp ha with e | ht
    · subst a
      by_cases hkb : k ≤ b.j
      · simp [threshold, hkb]
      · simp [threshold, hkb]
        rcases threshold_mem N k xs with e | ⟨x, hx, e⟩
        · omega
        · have hbx := hp.1 x hx
          omega
    · by_cases hkb : k ≤ b.j
      · have hba := hp.1 a ht
        simp [threshold, hkb, Nat.le_of_lt hba.1, Nat.le_trans hkb hba.2]
      · simp only [threshold, ite_eq_right hkb]
        exact ih hp.2 bt ht

def bit (p : Prop) [Decidable p] : Nat := if p then 1 else 0

theorem threshold_count (N : Nat) (xs : List Cut) (ho : ordered xs)
    (hb : bounded N xs) (a : Cut) (ha : a ∈ xs) :
    bit (threshold N 1 xs ≤ a.c) + bit (threshold N 2 xs ≤ a.c) +
      bit (threshold N 3 xs ≤ a.c) = a.j := by
  have h1 := threshold_iff N 1 xs ho hb a ha
  have h2 := threshold_iff N 2 xs ho hb a ha
  have h3 := threshold_iff N 3 xs ho hb a ha
  have hj := (hb a ha).2.2
  simp only [bit]
  split <;> split <;> split <;> omega

theorem mandatory_threshold (d N : Nat) (xs : List Cut) (ho : ordered xs)
    (hb : bounded N xs) (a : Cut) (ha : a ∈ xs) (hc : a.c=d) (hj : a.j=1) :
    threshold N 1 xs ≤ d ∧ d < threshold N 2 xs ∧
      threshold N 2 xs ≤ threshold N 3 xs := by
  have h1 := threshold_iff N 1 xs ho hb a ha
  have h2 := threshold_iff N 2 xs ho hb a ha
  have h3 := threshold_mono N 2 3 xs (by omega) ho hb
  omega

theorem bit_mono (a b c : Nat) (h : a ≤ b) : bit (b ≤ c) ≤ bit (a ≤ c) := by
  simp only [bit]
  split <;> split <;> omega

-- Any choice of three enclosing threshold intervals gives conservative j bounds.
theorem box_cover (c j t1 t2 t3 l1 l2 l3 u1 u2 u3 : Nat)
    (h1 : l1 ≤ t1 ∧ t1 ≤ u1) (h2 : l2 ≤ t2 ∧ t2 ≤ u2)
    (h3 : l3 ≤ t3 ∧ t3 ≤ u3)
    (hj : bit (t1 ≤ c) + bit (t2 ≤ c) + bit (t3 ≤ c) = j) :
    bit (u1 ≤ c) + bit (u2 ≤ c) + bit (u3 ≤ c) ≤ j ∧
      j ≤ bit (l1 ≤ c) + bit (l2 ≤ c) + bit (l3 ≤ c) := by
  have a1 := bit_mono t1 u1 c h1.2
  have a2 := bit_mono t2 u2 c h2.2
  have a3 := bit_mono t3 u3 c h3.2
  have b1 := bit_mono l1 t1 c h1.1
  have b2 := bit_mono l2 t2 c h2.1
  have b3 := bit_mono l3 t3 c h3.1
  omega

def binLo (start h t : Nat) := start + ((t-start)/h)*h
def binHi (start stop h t : Nat) := min (binLo start h t + h - 1) stop

theorem bin_contains (start stop h t : Nat) (hh : 0 < h)
    (ht : start ≤ t ∧ t ≤ stop) :
    binLo start h t ≤ t ∧ t ≤ binHi start stop h t := by
  have hdiv := Nat.div_mul_le_self (t-start) h
  have hmod := Nat.mod_add_div (t-start) h
  have hlt := Nat.mod_lt (t-start) hh
  rw [Nat.mul_comm h ((t-start)/h)] at hmod
  unfold binHi binLo
  apply And.intro
  · omega
  · apply Nat.le_min.mpr
    omega

-- The one-step group coefficient for two possible reflected inverse cuts.
def sel (b : Bool) : Int := if b then 1 else 0
def coeff (a b : Bool) : Int := sel a - sel b

theorem inverse_pair_bound (a b : Bool) :
    -1 ≤ coeff a b ∧ coeff a b ≤ 1 ∧
      coeff a b * coeff a b ≤ sel a + sel b := by
  cases a <;> cases b <;> decide

theorem inverse_pair_sum (a b : Bool) (v : Int) :
    v * coeff a b = v * sel a + (-v) * sel b := by
  cases a <;> cases b <;> simp [coeff,sel] <;> omega

def normSq (xs : List (Bool × Bool)) : Int :=
  (xs.map (fun p => coeff p.1 p.2 * coeff p.1 p.2)).sum

def selected (xs : List (Bool × Bool)) : Int :=
  (xs.map (fun p => sel p.1 + sel p.2)).sum

theorem grouped_norm (xs : List (Bool × Bool)) : normSq xs ≤ selected xs := by
  induction xs with
  | nil => decide
  | cons p xs ih =>
    have h := (inverse_pair_bound p.1 p.2).2.2
    simp only [normSq, selected, List.map_cons, List.sum_cons] at *
    omega

theorem deletion_order (xs ys : List Cut) (h : ys.Sublist xs) (ho : ordered xs) :
    ordered ys := List.Pairwise.sublist h ho

-- Exact integer interval used at each rational sphere enumeration node.
theorem interval_complete (z a b H : Int) (hb : 0 < b) :
    (-H ≤ b*z+a ∧ b*z+a ≤ H) ↔
    (-((H+a)/b) ≤ z ∧ z ≤ (H-a)/b) := by
  constructor
  · intro h
    have h1 : (-z)*b ≤ H+a := by rw [Int.neg_mul, Int.mul_comm z b]; omega
    have h2 : z*b ≤ H-a := by rw [Int.mul_comm z b]; omega
    have l := (Int.le_ediv_iff_mul_le hb).mpr h1
    have r := (Int.le_ediv_iff_mul_le hb).mpr h2
    omega
  · intro h
    have l : -z ≤ (H+a)/b := by omega
    have h1 := (Int.le_ediv_iff_mul_le hb).mp l
    have h2 := (Int.le_ediv_iff_mul_le hb).mp h.2
    rw [Int.neg_mul, Int.mul_comm z b] at h1
    rw [Int.mul_comm z b] at h2
    omega

-- Small exact order checks for the two added prime-order characters.
theorem added_orders :
    (41 : Nat)^11 % 4499415031 = 1 ∧
    41 % 4499415031 ≠ 1 ∧
    (41 : Nat)^22 % 5669871130991 = 1 ∧
    (41 : Nat)^11 % 5669871130991 ≠ 1 ∧
    (41 : Nat)^2 % 5669871130991 ≠ 1 := by decide

-- Every smaller deficit embeds in a larger one without changing any exponent.
def expandCut (k : Nat) (a : Cut) : Cut := ⟨a.c+k*a.j, a.j, a.s⟩

theorem expansion_order (k : Nat) (xs : List Cut) (h : ordered xs) :
    ordered (xs.map (expandCut k)) := by
  unfold ordered at *
  apply List.pairwise_map.mpr
  apply h.imp
  intro a b hab
  have hm := Nat.mul_le_mul_left k hab.2
  simp only [expandCut]
  omega

theorem expansion_bounds (d k : Nat) (xs : List Cut)
    (h : bounded (3*d-1) xs) : bounded (3*(d+k)-1) (xs.map (expandCut k)) := by
  intro a ha
  rcases List.mem_map.mp ha with ⟨b,hb,rfl⟩
  have hh := h b hb
  have hm := Nat.mul_le_mul_left k hh.2.2
  simp only [expandCut]
  rw [Nat.mul_comm k 3] at hm
  omega

def exp (d : Nat) (a : Cut) : Int :=
  1089 * (if a.s then 0 else 1) + (847+(d : Int))*(a.j : Int) - (a.c : Int)

theorem expansion_exponent (d k : Nat) (a : Cut) :
    exp (d+k) (expandCut k a) = exp d a := by
  rcases a with ⟨c,j,s⟩
  cases s <;> simp [exp, expandCut, Int.add_mul, Int.natCast_add, Int.natCast_mul] <;> omega

theorem expansion_factors {M : Type} (d k : Nat)
    (f : Bool → Int → M) (xs : List Cut) :
    ((xs.map (expandCut k)).map (fun a => f a.s (exp (d+k) a))) =
      (xs.map (fun a => f a.s (exp d a))) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.map_cons, expansion_exponent, ih]
    rfl

-- Centering each binary singleton makes its norm contribution constant.
theorem singleton_center (e x a : Int) (he : e = 1 ∨ e = -1)
    (hx : x = 0 ∨ x = e) :
    (2*a*x-a*e)*(2*a*x-a*e) = a*a := by
  have H : 2*a*x-a*e = a ∨ 2*a*x-a*e = -a := by
    rcases he with rfl | rfl <;> rcases hx with rfl | rfl <;>
      simp <;> omega
  rcases H with h | h
  · rw [h]
  · rw [h, Int.neg_mul, Int.mul_neg, Int.neg_neg]

-- A threshold completion reflects using the complement of the reversed thresholds.
theorem reflected_threshold (N c t : Nat) (hc : c ≤ N) (ht : t ≤ N+1) :
    bit (N+1-t ≤ N-c) + bit (t ≤ c) = 1 := by
  simp only [bit]
  split <;> split <;> omega

end ForestTripleLattice22

#print axioms ForestTripleLattice22.threshold_mem
#print axioms ForestTripleLattice22.threshold_bounds
#print axioms ForestTripleLattice22.threshold_mono
#print axioms ForestTripleLattice22.threshold_iff
#print axioms ForestTripleLattice22.threshold_count
#print axioms ForestTripleLattice22.mandatory_threshold
#print axioms ForestTripleLattice22.bit_mono
#print axioms ForestTripleLattice22.box_cover
#print axioms ForestTripleLattice22.bin_contains
#print axioms ForestTripleLattice22.inverse_pair_bound
#print axioms ForestTripleLattice22.inverse_pair_sum
#print axioms ForestTripleLattice22.grouped_norm
#print axioms ForestTripleLattice22.deletion_order
#print axioms ForestTripleLattice22.interval_complete
#print axioms ForestTripleLattice22.added_orders

#print axioms ForestTripleLattice22.expansion_order
#print axioms ForestTripleLattice22.expansion_bounds
#print axioms ForestTripleLattice22.expansion_exponent
#print axioms ForestTripleLattice22.expansion_factors
#print axioms ForestTripleLattice22.singleton_center
#print axioms ForestTripleLattice22.reflected_threshold
