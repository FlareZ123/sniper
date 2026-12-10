import Lean

/-! Universal coefficient identities supporting the four-odd-block closure
proof. These verify the literal triangular relation moves in E(L_1),
not the entire graph induction or the prior capped-cycle classification. -/
namespace Agent30.FourOddClosure

abbrev Poly := Nat → Int

def sh (k : Nat) (P : Poly) (i : Nat) : Int :=
  if k ≤ i then P (i-k) else 0

def subP (P Q : Poly) : Poly := fun i => P i - Q i

def mulP (b : Int) (P : Poly) : Poly := fun i => b * P i

theorem sh_sub (k : Nat) (P Q : Poly) (i : Nat) :
    sh k (subP P Q) i = sh k P i - sh k Q i := by
  by_cases h : k ≤ i <;> simp [sh,subP,h]

theorem sh_comp (a b : Nat) (P : Poly) (i : Nat) :
    sh a (sh b P) i = sh (a+b) P i := by
  unfold sh
  split <;> split <;> try split <;> try omega
  all_goals first | rfl | (congr 1; omega)

-- Coordinates Q=P+U0, W=sum x^(m-2-i) U_i. After the invertible
-- coordinate change the two edge columns are r1=x^k Q-W,r2=xW.
-- Replace r2 by r2+x r1, and bW by bW+b r1; these have explicit inverses.
theorem move_x (k : Nat) (Q W : Poly) (i : Nat) :
    sh 1 W i + sh 1 (subP (sh k Q) W) i = sh (1+k) Q i := by
  rw [sh_sub,sh_comp]
  omega

theorem move_x_inverse (k : Nat) (Q W : Poly) (i : Nat) :
    sh (1+k) Q i - sh 1 (subP (sh k Q) W) i = sh 1 W i := by
  have h := move_x k Q W i
  omega

theorem move_b (k : Nat) (b : Int) (Q W : Poly) (i : Nat) :
    b * W i + b * subP (sh k Q) W i = b * sh k Q i := by
  simp [subP,Int.mul_sub]
  omega

theorem move_b_inverse (k : Nat) (b : Int) (Q W : Poly) (i : Nat) :
    b * sh k Q i - b * subP (sh k Q) W i = b * W i := by
  have h := move_b k b Q W i
  omega

-- The sums here can have arbitrary length; no finite m enumeration.
theorem scalar_sum (b : Int) (xs : List Int) :
    b * xs.sum = (xs.map (fun x => b*x)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [Int.mul_add,ih]

-- Count the excess over 2 fresh vertices per odd block. With at most
-- ten vertices, at least four odd blocks means exactly four and at
-- most one excess vertex. A nontriangle odd block costs >=2 excess.
theorem small_budget (n c extra : Nat) (h : n=1+2*c+extra)
    (hc : 4≤c) (hn : n≤10) : c=4 ∧ extra≤1 := by omega

theorem nine_budget (n c extra : Nat) (h : n=1+2*c+extra)
    (hc : 4≤c) (hn : n≤9) : n=9 ∧ c=4 ∧ extra=0 := by omega

theorem no_long_odd (extra : Nat) (h : extra≤1) (g : Nat) (hg : 2≤g) :
    ¬ g≤extra := by omega

-- Local exceptional coefficient: if at least two child branches each
-- attain the same minimum and the odd budget is <=4 including this
-- parent, one such branch has budget 1. Its nontrivial cap is 1 or m-1.
theorem cheap_branch (a b : Nat) (ha : 1≤a) (hb : 1≤b)
    (h : a+b≤3) : a=1 ∨ b=1 := by omega

theorem coefficient_r (m a : Nat) (hm : 4≤m)
    (ha : a=1 ∨ a=m-1) (h : m+2≤2*a) :
    a=m-1 ∧ 2*a-m=m-2 := by omega

#print axioms sh_sub
#print axioms sh_comp
#print axioms move_x
#print axioms move_x_inverse
#print axioms move_b
#print axioms move_b_inverse
#print axioms scalar_sum
#print axioms small_budget
#print axioms nine_budget
#print axioms no_long_odd
#print axioms cheap_branch
#print axioms coefficient_r
end Agent30.FourOddClosure
