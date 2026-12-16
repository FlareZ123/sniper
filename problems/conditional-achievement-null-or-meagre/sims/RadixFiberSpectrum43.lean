import Std

namespace RadixFiberSpectrum43

/-- The possible floor errors in a difference of two mixed-radix
    expansions can be either zero or minus one.  At a level where
    both digits are extreme, the difference digit is near an edge. -/
theorem extreme_difference_digit (R x y e f z : Int)
    (hR : 4 ≤ R) (hx : x=0 ∨ x=R-1) (hy : y=0 ∨ y=R-1)
    (he : e=0 ∨ e= -1) (hf : f=0 ∨ f= -1)
    (hz : 0 ≤ z ∧ z < R) (hd : z=x-y+e-R*f) :
    z=0 ∨ z=1 ∨ z=R-2 ∨ z=R-1 := by
  rcases hf with hf | hf <;> rw [hf] at hd <;> simp at hd <;> omega

/-- For R congruent to one modulo three, the expansion digit of
    one third lies strictly outside the four edge possibilities. -/
theorem third_digit_interior (R z : Int) (hR : 16 ≤ R)
    (hz : 3*z=R-1) : 2 ≤ z ∧ z ≤ R-3 := by omega

/-- Distance to a circular endpoint is Lipschitz under the three
    possible small-carry residue branches. -/
theorem cyclic_minority_close (R x n c D : Int)
    (hR : 0 < R) (hx : 0 ≤ x ∧ x < R) (hn : 0 ≤ n ∧ n < R)
    (hc : -D ≤ c ∧ c ≤ D) (hD : 0 ≤ D)
    (hbranch : n=x+c ∨ n=x+c+R ∨ n=x+c-R) :
    -D ≤ min n (R-n) - min x (R-x) ∧
      min n (R-n) - min x (R-x) ≤ D := by omega

/-- An optional final binary selector changes the total word's
    minority count by at most one. -/
theorem singleton_minority (R n z : Int) (hn : 0 ≤ n ∧ n < R)
    (hz : z=0 ∨ z=1) :
    -1 ≤ min (n+z) (R-(n+z))-min n (R-n) ∧
      min (n+z) (R-(n+z))-min n (R-n) ≤ 1 := by omega

/-- Removing the unmatched pairs leaves an admissible common
    count of the two signs.  Its minority count differs from the
    full block minority by only the unmatched pairs and singletons. -/
theorem remove_unmatched (R M p q e w B r : Int)
    (hR : R=2*M+2) (hp : 0 ≤ p ∧ p ≤ M)
    (hq : 0 ≤ q ∧ q ≤ M) (he : 0 ≤ e ∧ e ≤ 1)
    (hw : w=max (p-q) (q-p)) (hB : B=M-w) (hr : r=min p q) :
    0 ≤ r ∧ r ≤ B ∧
    -(2*w+2) ≤ 2*min r (B-r)-min (p+q+e) (R-(p+q+e)) ∧
    2*min r (B-r)-min (p+q+e) (R-(p+q+e)) ≤ 2*w+2 := by omega

/-- A prefix of P balanced pairs can use half of its slots or the
    entire available minority, whichever is smaller.  The rest
    fits in the suffix without violating capacity. -/
theorem prefix_minority_allocation (B P h : Nat)
    (hP : P ≤ B) (hh : 2*h ≤ B) :
    min h (P/2) ≤ P ∧ h-min h (P/2) ≤ B-P := by omega

/-- Each paired microblock contributes its prescribed common
    count, hence exactly zero signed imbalance. -/
theorem microblock_balance (p q r : Int) (hp : p=r) (hq : q=r) :
    p-q=0 := by omega

/-- Any prefix of a balanced microblock has imbalance at most
    its number of available positive and negative positions. -/
theorem microblock_excursion (L p q : Int)
    (hp : 0 ≤ p ∧ p ≤ L) (hq : 0 ≤ q ∧ q ≤ L) :
    -L ≤ p-q ∧ p-q ≤ L := by omega

/-- The first coordinate of the old carry can never hit either
    endpoint at a later digit with x=0 except from that endpoint. -/
theorem zero_digit_endpoint (R c m n c' : Int)
    (hR : 2 ≤ R) (hn : 0 ≤ n ∧ n < R)
    (hm : -n ≤ m ∧ m ≤ n ∧ -(R-1-n) ≤ m ∧ m ≤ R-1-n)
    (h : c'=R*(c+m)+n) (hquot : c+m=0 ∨ c+m= -1) :
    (c'=0 → c=0 ∧ m=0) ∧ (c'= -1 → c= -1 ∧ m=0) := by
  rcases hquot with hq | hq <;> rw [hq] at h <;> simp at h <;> omega

#print axioms extreme_difference_digit
#print axioms third_digit_interior
#print axioms cyclic_minority_close
#print axioms singleton_minority
#print axioms remove_unmatched
#print axioms prefix_minority_allocation
#print axioms microblock_balance
#print axioms microblock_excursion
#print axioms zero_digit_endpoint

end RadixFiberSpectrum43
