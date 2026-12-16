import Std

namespace PalisSilverDirector

abbrev Zr := Int × Int

def add (p q : Zr) : Zr := (p.1 + q.1, p.2 + q.2)
-- r^2 = 1 - 2r; multiplication by q = r^2 in Z[r].
def mulQ (p : Zr) : Zr := (p.1 - 2*p.2, 5*p.2 - 2*p.1)

def value : List Zr → Zr
  | [] => (0,0)
  | d :: ds => add d (mulQ (value ds))

theorem rewrite_head (b : Int) (xs : List Zr) :
    value ((1,0) :: (0,b) :: xs) = value ((0,2) :: (1,b) :: xs) := by
  simp [value, add, mulQ]
  constructor <;> omega

theorem rewrite_under_prefix (pre xs : List Zr) (b : Int) :
    value (pre ++ (1,0) :: (0,b) :: xs) =
    value (pre ++ (0,2) :: (1,b) :: xs) := by
  induction pre with
  | nil => exact rewrite_head b xs
  | cons d ds ih => simp only [List.cons_append, value, ih]

-- A: next block must have a=1. B: next block is unrestricted.
-- Rows [1,2], [1,5], with a transition to A iff the block is (1,0).
def counts : Nat → Nat × Nat
  | 0 => (1,1)
  | n+1 => let (a,b) := counts n; (a+2*b,a+5*b)

theorem counts_step (n : Nat) :
    (counts (n+1)).1 = (counts n).1+2*(counts n).2 ∧
    (counts (n+1)).2 = (counts n).1+5*(counts n).2 := by
  cases h : counts n with
  | mk a b => simp [counts, h]

theorem count_characteristic (n : Nat) :
    (counts (n+2)).2 + 3*(counts n).2 = 6*(counts (n+1)).2 := by
  obtain ⟨ha,hb⟩ := counts_step n
  obtain ⟨ha2,hb2⟩ := counts_step (n+1)
  change (counts (n+1+1)).2 + 3*(counts n).2 = 6*(counts (n+1)).2
  rw [hb2, ha, hb]
  omega

theorem initial_counts : (counts 0).2=1 ∧ (counts 1).2=6 ∧
    (counts 2).2=33 ∧ (counts 3).2=180 := by decide

-- Denominator-cleared interval contact 2r(1-q)+q(1+2r)=1.
theorem hull_contact : add (0,2) (add (mulQ (0,-2)) (mulQ (1,2))) = (1,0) := by decide

-- Exact rational brackets used for q>1/6, r>2/5, and lambda<1/q.
theorem silver_brackets : (7 : Nat)^2 < 2*5^2 ∧ 2*12^2 < 17^2 ∧
    3*12-2*17=2 := by decide

theorem spectral_comparison : (6 : Nat) < 2*2*2 := by decide

#print axioms rewrite_head
#print axioms rewrite_under_prefix
#print axioms counts_step
#print axioms count_characteristic
#print axioms initial_counts
#print axioms hull_contact
#print axioms silver_brackets
#print axioms spectral_comparison
end PalisSilverDirector
