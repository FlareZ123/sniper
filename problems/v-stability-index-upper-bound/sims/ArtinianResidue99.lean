import Std
namespace ArtinianResidue99

-- At a residue-class representation, a mixed-product seed has a length h
-- and a list c of quotient-coordinate capacities. Its gain is h-sum(c).
structure Seed where
  h : Nat
  c : List Nat

def gain (a : Seed) : Int := (a.h : Int) - (a.c.sum : Int)

-- If h equal-degree factors have total exponent h*d, and each coordinate is
-- bounded by d*c_i+r_i, summing gives the gain bound.
theorem gain_bound (h c d r n : Nat) (hd : 1 ≤ d) (hn : 2 ≤ n)
    (hr : r ≤ n*(d-1)) (hfit : h*d ≤ c*d+r) : (h : Int) - c ≤ n-1 := by
  have hnd : n*(d-1)+n = n*d := by
    have hh : d-1+1=d := by omega
    calc
      n*(d-1)+n = n*(d-1+1) := by rw [Nat.mul_add, Nat.mul_one]
      _ = n*d := by rw [hh]
  by_cases hh : h < c+n
  · omega
  · have hm := Nat.mul_le_mul_right d (show c+n ≤ h by omega)
    rw [Nat.add_mul] at hm
    omega

-- A socle witness of total exponent d*q+r at power k=q+g+1 has degree
-- at least d*k-1. Thus the gain is actually at most n-2.
theorem socle_gain_bound (d q r g n : Nat) (hd : 1 ≤ d) (hn : 2 ≤ n)
    (hr : r ≤ n*(d-1)) (hsoc : d*(q+g+1) ≤ d*q+r+1) : g ≤ n-2 := by
  have hnd : n*(d-1)+n = n*d := by
    have hh : d-1+1=d := by omega
    calc
      n*(d-1)+n = n*(d-1+1) := by rw [Nat.mul_add, Nat.mul_one]
      _ = n*d := by rw [hh]
  simp only [Nat.mul_add, Nat.mul_one] at hsoc
  by_cases h : g+1 < n
  · omega
  · have hm := Nat.mul_le_mul_left d (show n ≤ g+1 by omega)
    rw [Nat.mul_add, Nat.mul_one] at hm
    rw [Nat.mul_comm d n] at hm
    omega

-- Coordinatewise feasibility is unchanged by increasing an already saturated
-- quotient coordinate. This models all finite seeds with c_i≤delta-1.
def Feasible (c q : Nat → Nat) : Prop := ∀ j, c j ≤ q j

def inc (q : Nat → Nat) (i : Nat) : Nat → Nat := fun j => if j=i then q j+1 else q j

theorem saturated_inc (c q : Nat → Nat) (i B : Nat) (hc : c i ≤ B)
    (hq : B ≤ q i) : Feasible c (inc q i) ↔ Feasible c q := by
  constructor
  · intro h j
    by_cases hj : j=i
    · subst j; omega
    · simpa [inc, hj] using h j
  · intro h j
    by_cases hj : j=i
    · subst j; simp [inc]; have hj := h i; omega
    · simpa [inc, hj] using h j

-- The arithmetic pigeonhole contradiction for a socle at sufficiently large
-- power if every quotient coordinate is below the extraction threshold.
theorem extraction_threshold (k q g n delta : Nat) (hn : 2 ≤ n) (hd : 1 ≤ delta)
    (hk : k ≥ n*delta) (hs : k=q+g+1) (hg : g ≤ n-2) : ¬ q ≤ n*(delta-1) := by
  have hh : n*(delta-1)+n = n*delta := by
    have he : delta-1+1=delta := by omega
    calc
      n*(delta-1)+n = n*(delta-1+1) := by rw [Nat.mul_add, Nat.mul_one]
      _ = n*delta := by rw [he]
  omega

theorem pump_threshold (k q g n delta : Nat) (hn : 2 ≤ n) (hd : 2 ≤ delta)
    (hk : k ≥ n*delta-1) (hs : k=q+g+1) (hg : g ≤ n-2) : ¬ q ≤ n*(delta-2) := by
  have hh : n*(delta-2)+n*2 = n*delta := by
    have he : delta-2+2=delta := by omega
    calc
      n*(delta-2)+n*2 = n*(delta-2+2) := by rw [Nat.mul_add]
      _ = n*delta := by rw [he]
  omega

-- Bidirectional one-step propagation is enough for the entire affine tail.
theorem tail_constant (f : Nat → Int) (D : Int) (K : Nat)
    (h : ∀ k ≥ K, f (k+1) = f k + D) (t : Nat) : f (K+t)=f K+(t : Int)*D := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [show K+(t+1)=K+t+1 by omega, h (K+t) (by omega), ih]
    simp [Int.natCast_succ, Int.add_mul]
    omega

#print axioms gain_bound
#print axioms socle_gain_bound
#print axioms saturated_inc
#print axioms extraction_threshold
#print axioms pump_threshold
#print axioms tail_constant
end ArtinianResidue99
