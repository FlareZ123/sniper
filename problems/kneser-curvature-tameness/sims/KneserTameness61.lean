import Std

namespace KneserTameness61

/-- The distance formula, with s the intersection size and m the difference size.
    Combinatorial proof of the formula is in the manuscript. -/
def d1 (s m : Int) : Int := min (2*m) (2*s+1)
def d2 (s m : Int) : Int := min (2*((m+1)/2)) (2*((s+1)/2)+1)
def rad1 (s m i : Int) : Int := d1 (m-i) (s+i)
def rad2 (s m i : Int) : Int := d2 (m-i) (s+i)

/-- The four inequalities are precisely feasibility of intersection s+u for
    two neighbours of types i,j.  The bounds on i,j are hypotheses separately. -/
def edge1 (s m i j h : Int) : Prop :=
  ∃ u : Int, -s ≤ u ∧ i+j-1 ≤ u ∧ u ≤ i ∧ u ≤ j ∧ d1 (s+u) (m-u) = d1 s m+h

def edge2 (s m i j h : Int) : Prop :=
  ∃ u : Int, -s ≤ u ∧ i+j-2 ≤ u ∧ u ≤ i ∧ u ≤ j ∧ d2 (s+u) (m-u) = d2 s m+h

/-- Every type in the middle radial layer in the odd graph has a
    witness of its own type, giving a perfect matching of the orbit. -/
theorem odd_star_self (s m i : Int) (hs : 0 ≤ s) (hm : 1 ≤ m)
    (hi : 0 ≤ i ∧ i ≤ 1 ∧ i ≤ m) (h : rad1 s m i = d1 s m) :
    edge1 s m i i (-1) := by
  unfold rad1 d1 at h
  have hc : i = 0 ∨ i = 1 := by omega
  rcases hc with rfl | rfl
  · refine ⟨-1, ?_⟩
    unfold d1
    omega
  · refine ⟨1, ?_⟩
    unfold d1
    omega

/-- A plus type of index zero is always a zero-layer type. -/
theorem odd_zero_self (s m : Int) (hs : 0 ≤ s) : edge1 s m 0 0 0 := by
  refine ⟨0, ?_⟩
  simp [d1]
  omega

/-- If the type 1 is plus, there is no middle radial layer at all.
    The remaining plus layer has at most one type. -/
theorem odd_plus_no_star (s m j : Int) (hj : 0 ≤ j ∧ j ≤ 1)
    (h : rad1 s m 1 = d1 s m+1) : rad1 s m j ≠ d1 s m := by
  unfold rad1 d1 at *
  omega

/-- Interior and boundary cases simultaneously: every middle type of the
    excess-two graph is self-witnessed except one explicitly described type. -/
theorem two_star_self (s m i : Int) (hs : 0 ≤ s) (_hm : 1 ≤ m)
    (hk : 4 ≤ s+m) (hi : 0 ≤ i ∧ i ≤ 2 ∧ i ≤ m)
    (h : rad2 s m i = d2 s m)
    (he : ¬ (s % 2 = 1 ∧ m = s+1 ∧ i = 1)) :
    edge2 s m i i (-1) := by
  unfold rad2 d2 at h
  have hc : i = 0 ∨ i = 1 ∨ i = 2 := by omega
  rcases hc with rfl | rfl | rfl
  · by_cases hp : s % 2 = 0
    · refine ⟨-2, ?_⟩
      unfold d2
      omega
    · refine ⟨-1, ?_⟩
      unfold d2
      omega
  · refine ⟨1, ?_⟩
    unfold d2
    omega
  · refine ⟨2, ?_⟩
    unfold d2
    omega

/-- For either type 0 or 1 there is always a same-type witness at
    the original pair distance, provided it belongs to the plus layer. -/
theorem two_zero_self (s m i : Int) (hs : 0 ≤ s) (hi : 0 ≤ i ∧ i ≤ 1) :
    edge2 s m i i 0 := by
  refine ⟨0, ?_⟩
  simp [d2]
  omega

/-- If type 2 lies in the plus layer there cannot be any middle type.
    Thus there is no mixed pair outside the zero layers. -/
theorem two_plus_no_star (s m j : Int) (hj : 0 ≤ j ∧ j ≤ 2)
    (h : rad2 s m 2 = d2 s m+1) : rad2 s m j ≠ d2 s m := by
  unfold rad2 d2 at *
  omega

/-- Exceptional central pair: exactly the types 0,1 are in the middle
    radial layer.  This is the entire candidate layer -1. -/
theorem exceptional_stars (s m i : Int) (hp : s%2=1) (hm : m=s+1)
    (hi : 0 ≤ i ∧ i ≤ 2) : (rad2 s m i = d2 s m) ↔ i ≤ 1 := by
  unfold rad2 d2
  omega

/-- Exceptional type 1 has a witness only of type 0 (and does have one). -/
theorem exceptional_cross (s m : Int) (hs : 1 ≤ s) (hp : s%2=1) (hm : m=s+1) :
    edge2 s m 1 0 (-1) := by
  refine ⟨-1, ?_⟩
  unfold d2
  omega

theorem exceptional_no_self (s m : Int) (hp : s%2=1) (hm : m=s+1) :
    ¬ edge2 s m 1 1 (-1) := by
  rintro ⟨u, hu1, hu2, hu3, hu4, hD⟩
  unfold d2 at hD
  omega

/-- k=s+m is 3 modulo 4 precisely in the exceptional central case;
    conversely that residue gives a valid s,m for k>=7. -/
theorem exceptional_residue (s m : Int) (hp : s%2=1) (hm : m=s+1) :
    (s+m)%4 = 3 := by omega

theorem exceptional_exists (k : Int) (hk : 7 ≤ k) (hp : k%4=3) :
    ∃ s m : Int, 1 ≤ s ∧ 2 ≤ m ∧ k=s+m ∧ s%2=1 ∧ m=s+1 := by
  refine ⟨(k-1)/2, (k+1)/2, ?_⟩
  omega

/-- Twice the count of type 0 (before dividing by 2) equals the count
    of type 1 when m=s+1.  The manuscript uses C(s+2,2). -/
theorem exceptional_count (s m : Int) (hm : m=s+1) :
    m*(s+2) = (s+2)*(s+1) := by
  rw [hm, Int.mul_comm]

/-- Pascal binomial coefficients (no mathlib dependency). -/
def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, r+1 => choose n r + choose n (r+1)

theorem choose_zero (n : Nat) : choose n 0 = 1 := by
  cases n <;> rfl

theorem choose_one (n : Nat) : choose n 1 = n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [show choose (n+1) 1 = choose n 0 + choose n 1 by rfl, choose_zero, ih]
    omega

theorem choose_pos (n r : Nat) (h : r ≤ n) : 0 < choose n r := by
  induction n generalizing r with
  | zero =>
    have hr : r=0 := by omega
    subst r
    decide
  | succ n ih =>
    cases r with
    | zero => simp [choose]
    | succ r =>
      have hn : r ≤ n := by omega
      rw [choose]
      have hh := ih r hn
      omega

theorem choose_ge_n (n r : Nat) (h : 1 ≤ r ∧ r < n) : n ≤ choose n r := by
  induction n generalizing r with
  | zero => omega
  | succ n ih =>
    cases r with
    | zero => omega
    | succ r =>
      by_cases hr : r=0
      · subst r
        change n+1 ≤ choose (n+1) 1
        simp [choose_one]
      · rw [choose]
        have h1 := ih r (by omega)
        have h2 := choose_pos n (r+1) (by omega)
        omega

theorem choose_interior_strict (n r : Nat) (h : 2 ≤ r ∧ r+2 ≤ n) : n < choose n r := by
  cases n with
  | zero => omega
  | succ n =>
    cases r with
    | zero => omega
    | succ r =>
      rw [choose]
      have h1 := choose_ge_n n r (by omega)
      have h2 := choose_ge_n n (r+1) (by omega)
      omega

/-- The actual weighted Hall obstruction for t >= 3, k >= t+1. -/
theorem adjacent_hall_count (k t : Nat) (h : 3 ≤ t ∧ t+1 ≤ k) :
    t*k < t*choose k (t-1) := by
  have h1 := choose_interior_strict k (t-1) (by omega)
  exact Nat.mul_lt_mul_of_pos_left h1 (by omega)

#print axioms adjacent_hall_count
#print axioms odd_star_self
#print axioms odd_zero_self
#print axioms odd_plus_no_star
#print axioms two_star_self
#print axioms two_zero_self
#print axioms two_plus_no_star
#print axioms exceptional_stars
#print axioms exceptional_cross
#print axioms exceptional_no_self
#print axioms exceptional_residue
#print axioms exceptional_exists
#print axioms exceptional_count
end KneserTameness61
