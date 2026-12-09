import Std

/-! Arithmetic core of the minimal-witness corrected cap argument.
The monomial factorization and finite antichain bridges are proved in prose. -/
namespace MinimalWitness109

-- Ceil((z-r)/d) using integer division; z,r are nonnegative,
-- but the augmented cap may be negative.
def cap (d r z : Int) : Int := (z-r+d-1)/d

theorem hit_cap (d r z q : Int) (hd : 0 < d)
    (hh : z-r=d*q+1) : cap d r z = q+1 := by
  unfold cap
  have h : z-r+d-1=d*(q+1) := by grind
  rw [h, Int.mul_comm]
  have hn : d ≠ 0 := by omega
  exact Int.mul_ediv_cancel (q+1) hn

theorem strict_hit_drop (d r z z' q : Int) (hd : 0 < d)
    (hh : z-r=d*q+1) (hlt : z'<z) : cap d r z' <= q := by
  unfold cap
  apply (Int.ediv_le_iff_le_mul hd).2
  rw [Int.mul_comm q d]
  omega

-- Minimal witness: a smaller retained-hit state with gain gamma is impossible.
theorem retained_hit_gain (g gamma : Int) (hg : g <= gamma)
    (hmin : g ≠ gamma) : g <= gamma-1 := by omega

theorem drop_two_contradiction (l c c' gamma : Int)
    (h : l-c=gamma) (hdrop : c' <= c-2)
    (hfeas : l-1-c' <= gamma) : False := by omega

theorem single_drop_replacement (l c c' gamma : Int)
    (h : l-c=gamma) (hdrop : c' <= c-1)
    (hfeas : l-1-c' <= gamma) : l-1-c'=gamma := by omega

-- Directed step from exact corrected sums and corrected meet lower bound.
theorem corrected_step (s s' t' gamma cmin cnext p eps misses : Int)
    (hs : cnext=s'+t'-gamma-p)
    (hm : s+t'-gamma+eps-misses <= cmin) :
    cnext-cmin <= s'-s-(p+eps-misses) := by omega

-- p records a positive hit; a carry must retain its hit at a count meet.
-- a records an unchanged hit.  All finite possibilities are checked.
def bit (b : Bool) : Int := if b then 1 else 0
def saving (p q a b : Bool) : Int :=
  bit q + bit (a || b) - bit (p && a) - bit (q && b)

theorem saving_nonnegative (p q a b : Bool)
    (hp : p=false -> a=true) (hq : q=false -> b=true) :
    0 <= saving p q a b := by
  revert hp hq
  cases p <;> cases q <;> cases a <;> cases b <;> decide

theorem zero_saving_shape (p q a b : Bool)
    (hp : p=false -> a=true) (hq : q=false -> b=true)
    (hz : saving p q a b=0) : p=true /\ a=true /\ b=true := by
  revert hp hq hz
  cases p <;> cases q <;> cases a <;> cases b <;> decide

theorem first_carry_saving (q a b : Bool)
    (ha : a=true) (hq : q=false -> b=true) :
    1 <= saving false q a b := by
  revert ha hq
  cases q <;> cases a <;> cases b <;> decide

theorem carry_middle_extra (a b : Bool)
    (ha : a=true) (hb : b=false) :
    saving false true a b=2 := by
  revert ha hb
  cases a <;> cases b <;> decide

-- At an active coordinate, both mixed exponents cannot be zero.
-- Two adjacent zero-savings would force that impossible pair of zeros.
theorem no_consecutive_zero (u v : Nat) (h : 0 < u+v)
    (hu : u=0) (hv : v=0) : False := by omega

theorem telescoped_budget (Q gamma S T p sig k : Int)
    (henv : Q <= S+T-gamma-p-sig) (hk : k=Q+gamma+1) :
    k <= S+T+1-(p+sig) := by omega

theorem final_threshold (k S T A B savings : Int)
    (hs : S <= A) (ht : T <= B) (h : k <= S+T+1-savings)
    (hb : 1 <= savings) : k <= A+B := by omega

theorem improved_threshold (k S T A B savings : Int)
    (hs : S <= A) (ht : T <= B) (h : k <= S+T+1-savings)
    (hb : 2 <= savings) : k <= A+B-1 := by omega

theorem ascent_cutoff (k n A B : Int)
    (hn : 2 <= n) (hk : A+B-1 <= k) : A+B+1 < k+2*n := by omega

#print axioms hit_cap
#print axioms strict_hit_drop
#print axioms retained_hit_gain
#print axioms drop_two_contradiction
#print axioms single_drop_replacement
#print axioms corrected_step
#print axioms saving_nonnegative
#print axioms zero_saving_shape
#print axioms first_carry_saving
#print axioms carry_middle_extra
#print axioms no_consecutive_zero
#print axioms telescoped_budget
#print axioms final_threshold
#print axioms improved_threshold
#print axioms ascent_cutoff
end MinimalWitness109
