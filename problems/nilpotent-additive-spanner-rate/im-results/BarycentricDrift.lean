import Std

namespace Sniper.Spanner

/- Each pair is (transverse commutator coordinate, run length).
   This is the actual scalar coordinate identity, before summing over coordinates. -/
def mass : List (Int × Int) → Int
  | [] => 0
  | (_,n)::xs => n + mass xs

def weighted : List (Int × Int) → Int
  | [] => 0
  | (b,n)::xs => n*b + weighted xs

def drift (p : Int) : List (Int × Int) → Int
  | [] => 0
  | (b,n)::xs => (n + mass xs)*(b-p) + drift b xs

theorem drift_eq (xs : List (Int × Int)) (p : Int) :
    drift p xs = weighted xs - mass xs*p := by
  induction xs generalizing p with
  | nil => simp [drift, weighted, mass]
  | cons h xs ih =>
    obtain ⟨b,n⟩ := h
    simp only [drift, weighted, mass, ih, Int.mul_sub, Int.add_mul]
    omega

/- Reduction of integer normal-form group laws with a bilinear cocycle:
   equality of the residue classes is preserved by sums and products. -/
def Cong (m a b : Int) : Prop := ∃ k : Int, a - b = m*k

theorem cong_add {m a b c d : Int} (h : Cong m a b) (h' : Cong m c d) :
    Cong m (a+c) (b+d) := by
  obtain ⟨k,hk⟩ := h
  obtain ⟨l,hl⟩ := h'
  refine ⟨k+l, ?_⟩
  rw [Int.mul_add]
  omega

theorem cong_mul {m a b c d : Int} (h : Cong m a b) (h' : Cong m c d) :
    Cong m (a*c) (b*d) := by
  obtain ⟨k,hk⟩ := h
  obtain ⟨l,hl⟩ := h'
  have ha : a = b+m*k := by omega
  have hc : c = d+m*l := by omega
  refine ⟨b*l+k*d+m*k*l, ?_⟩
  rw [ha,hc]
  simp only [Int.add_mul, Int.mul_add]
  have t1 : b*(m*l) = m*(b*l) := by ac_rfl
  have t2 : m*k*d = m*(k*d) := by ac_rfl
  have t3 : m*k*(m*l) = m*(m*k*l) := by ac_rfl
  omega

/- Coordinate-wise rounding: clear the common positive denominator.
   Each integer run rounding has absolute scaled error ≤ den. -/
theorem mul_interval (den m e b : Int) (_hd : 0 ≤ den) (hm : 0 ≤ m)
    (he : -den ≤ e ∧ e ≤ den) (hb : -m ≤ b ∧ b ≤ m) :
    -(den*m) ≤ e*b ∧ e*b ≤ den*m := by
  by_cases ep : 0 ≤ e
  · have h1 := Int.mul_le_mul_of_nonneg_left hb.1 ep
    have h2 := Int.mul_le_mul_of_nonneg_left hb.2 ep
    have h3 := Int.mul_le_mul_of_nonneg_right he.2 hm
    rw [Int.mul_neg] at h1
    omega
  · have en : 0 ≤ -e := by omega
    have hn : -e ≤ den := by omega
    have h1 := Int.mul_le_mul_of_nonneg_left hb.1 en
    have h2 := Int.mul_le_mul_of_nonneg_left hb.2 en
    have h3 := Int.mul_le_mul_of_nonneg_right hn hm
    simp only [Int.mul_neg, Int.neg_mul, Int.neg_neg] at h1 h2 h3
    omega

theorem weighted_interval (xs : List (Int × Int)) (den m : Int)
    (hd : 0 ≤ den) (hm : 0 ≤ m)
    (h : ∀ q ∈ xs, (-m ≤ q.1 ∧ q.1 ≤ m) ∧ (-den ≤ q.2 ∧ q.2 ≤ den)) :
    -((xs.length : Int)*(den*m)) ≤ weighted xs ∧
      weighted xs ≤ (xs.length : Int)*(den*m) := by
  induction xs with
  | nil => simp [weighted]
  | cons q xs ih =>
    have hq := h q (by simp)
    have ht := ih (fun r hr => h r (by simp [hr]))
    have hp := mul_interval den m q.2 q.1 hd hm hq.2 hq.1
    obtain ⟨b,e⟩ := q
    simp only [weighted, List.length_cons, Int.natCast_succ, Int.add_mul, Int.one_mul]
    simp only at hp
    omega

/- Each triple is (commutator coordinate, rounded length, weight numerator).
   Common denominator is positive and the exact barycenter is certified
   by integer equations. The scaled residual is the weighted rounding error. -/
def runs (xs : List (Int × Int × Int)) : List (Int × Int) :=
  xs.map fun (b,n,_) => (b,n)

def weights (xs : List (Int × Int × Int)) : List (Int × Int) :=
  xs.map fun (b,_,a) => (b,a)

def errors (den n : Int) (xs : List (Int × Int × Int)) : List (Int × Int) :=
  xs.map fun (b,k,a) => (b,den*k-n*a)

theorem weighted_errors (xs : List (Int × Int × Int)) (den n : Int) :
    weighted (errors den n xs) =
      den*weighted (runs xs) - n*weighted (weights xs) := by
  induction xs with
  | nil => simp [errors, runs, weights, weighted]
  | cons q xs ih =>
    obtain ⟨b,k,a⟩ := q
    simp only [errors, runs, weights, List.map_cons, weighted]
    change (den*k-n*a)*b + weighted (errors den n xs) =
      den*(k*b+weighted (runs xs)) - n*(a*b+weighted (weights xs))
    rw [ih]
    simp only [Int.sub_mul, Int.mul_add, Int.mul_assoc]
    omega

theorem scaled_drift (xs : List (Int × Int × Int)) (den n p : Int)
    (hr : mass (runs xs) = n) (hb : weighted (weights xs) = den*p) :
    den*drift p (runs xs) = weighted (errors den n xs) := by
  rw [drift_eq, weighted_errors, hr, hb, Int.mul_sub]
  have t : den*(n*p) = n*(den*p) := by ac_rfl
  omega

theorem rounded_drift_bound (xs : List (Int × Int × Int)) (den n m : Int)
    (hd : 0 < den) (hm : 0 ≤ m)
    (hr : mass (runs xs) = n) (hb : weighted (weights xs) = 0)
    (h : ∀ q ∈ errors den n xs,
      (-m ≤ q.1 ∧ q.1 ≤ m) ∧ (-den ≤ q.2 ∧ q.2 ≤ den)) :
    -((xs.length : Int)*m) ≤ drift 0 (runs xs) ∧
      drift 0 (runs xs) ≤ (xs.length : Int)*m := by
  have hw := weighted_interval (errors den n xs) den m (by omega) hm h
  have he := scaled_drift xs den n 0 hr (by simp [hb])
  have hl : (errors den n xs).length = xs.length := by simp [errors]
  rw [hl, ← he] at hw
  have ha : (xs.length : Int)*(den*m) = den*((xs.length : Int)*m) := by ac_rfl
  rw [ha, ← Int.mul_neg] at hw
  exact ⟨Int.le_of_mul_le_mul_left hw.1 hd, Int.le_of_mul_le_mul_left hw.2 hd⟩

/- The central coordinate of the n-th power in integral coordinates
   with a bilinear cocycle C is n*z + binom(n,2)*c, where c=C(x,x). -/
def centralPow (z c : Int) : Nat → Int
  | 0 => 0
  | n+1 => centralPow z c n + z + (n : Int)*c

theorem centralPow_twice (n : Nat) (z c : Int) :
    2*centralPow z c n = 2*(n : Int)*z + (n : Int)*((n : Int)-1)*c := by
  induction n with
  | zero => simp [centralPow]
  | succ n ih =>
    simp only [centralPow, Int.natCast_succ]
    grind

theorem centralPow_even (q : Nat) (z c : Int) :
    centralPow z c (2*q) = (q : Int)*(2*z+(2*(q : Int)-1)*c) := by
  have h := centralPow_twice (2*q) z c
  simp only [Int.natCast_mul] at h
  grind

theorem even_power_residue (m k : Nat) (z c : Int) :
    Cong (m : Int) (centralPow z c (2*(m*k))) 0 := by
  refine ⟨(k : Int)*(2*z+(2*((m*k : Nat) : Int)-1)*c), ?_⟩
  simp only [centralPow_even, Int.natCast_mul, Int.sub_zero, Int.mul_assoc]

#print axioms drift_eq
#print axioms cong_add
#print axioms cong_mul
#print axioms mul_interval
#print axioms weighted_interval
#print axioms weighted_errors
#print axioms scaled_drift
#print axioms rounded_drift_bound
#print axioms centralPow_twice
#print axioms centralPow_even
#print axioms even_power_residue
end Sniper.Spanner
