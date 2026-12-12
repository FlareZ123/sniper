import Std

namespace CountBridge116

-- Sum over a consecutive integer interval of length n.
def isum (w : Int → Int) (a : Int) : Nat → Int
  | 0 => 0
  | n+1 => isum w a n + w (a + Int.ofNat n)

-- Polynomial summation needs only a verified first-difference identity.
-- This works even if the lower endpoint is negative.
theorem telescope (w F : Int → Int) (d : Int)
    (hd : ∀ z, F (z+1)-F z = d*w z) (a : Int) (n : Nat) :
    d*isum w a n = F (a+Int.ofNat n)-F a := by
  induction n with
  | zero => simp [isum]
  | succ n ih =>
    rw [isum, Int.mul_add, ih]
    have h := hd (a+Int.ofNat n)
    have hn : (Int.ofNat (n+1)) = Int.ofNat n+1 := by
      simpa only [Int.ofNat_eq_natCast] using Int.natCast_succ n
    rw [hn]
    rw [← Int.add_assoc]
    omega

-- Integer-scaled antiderivatives for all polynomials of degree at most two.
def anti (c0 c1 c2 z : Int) : Int :=
  6*c0*z + 3*c1*z*(z-1) + c2*z*(z-1)*(2*z-1)

def poly (c0 c1 c2 z : Int) : Int := c0+c1*z+c2*z*z

theorem anti_difference (c0 c1 c2 z : Int) :
    anti c0 c1 c2 (z+1)-anti c0 c1 c2 z = 6*poly c0 c1 c2 z := by
  simp only [anti, poly]
  grind

theorem quadratic_interval_sum (c0 c1 c2 a : Int) (n : Nat) :
    6*isum (poly c0 c1 c2) a n =
      anti c0 c1 c2 (a+Int.ofNat n)-anti c0 c1 c2 a := by
  exact telescope _ _ _ (anti_difference c0 c1 c2) a n

-- A finite interval decomposition produces an additive count; the external
-- affine decision procedure supplies only the disjoint-interval equality.
def indicator (S : Int → Bool) (x : Int) : Int := if S x then 1 else 0

def disjoint (S T : Int → Bool) : Prop := ∀ x, ¬ (S x = true ∧ T x = true)

theorem isum_add (f g : Int → Int) (a : Int) (n : Nat) :
    isum (fun x => f x+g x) a n = isum f a n+isum g a n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [isum, ih]
    omega

theorem disjoint_count (S T : Int → Bool) (h : disjoint S T) (a : Int) (n : Nat) :
    isum (indicator (fun z => S z || T z)) a n =
    isum (indicator S) a n + isum (indicator T) a n := by
  have eq : indicator (fun z => S z || T z) = fun z => indicator S z+indicator T z := by
    funext z
    have hz := h z
    cases hs : S z <;> cases ht : T z <;> simp_all [indicator]
  rw [eq, isum_add]

#print axioms telescope
#print axioms anti_difference
#print axioms quadratic_interval_sum
#print axioms disjoint_count
end CountBridge116
