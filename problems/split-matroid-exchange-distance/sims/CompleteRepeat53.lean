import Std
namespace CompleteRepeat53

theorem large_cover (k n m : Nat) (h : 14 <= k) (hm : k = 2*m)
    (hn : 3*n <= k) : n+3 <= m := by omega

theorem small_cover (k n m : Nat) (hk : k = 8 ∨ k = 10 ∨ k = 12)
    (hm : k = 2*m) (hn : 3*n <= k) (hfail : m < n+3) :
    n+2 = m ∧ k < 3*n+3 := by omega

theorem triangle_flow (a b c : Bool)
    (h1 : a = b) (h2 : b = c) : (a = false ∧ b = false ∧ c = false) ∨
    (a = true ∧ b = true ∧ c = true) := by cases a <;> cases b <;> cases c <;> simp_all

def pair (a b : Nat) : Nat := (1 <<< a) ||| (1 <<< b)
def opts : List (Nat × Nat) := [(pair 1 2,pair 3 0),(pair 2 5,pair 4 3),(pair 5 1,pair 0 4)]
def pick (b : Bool) (p : Nat × Nat) : Nat := if b then p.1 else p.2
def disjoint (p q : Nat) : Bool := p &&& q == 0
def triplePossible : Bool := ([false,true].any fun x => [false,true].any fun y => [false,true].any fun z =>
  let a := pick x opts[0]!
  let b := pick y opts[1]!
  let c := pick z opts[2]!
  disjoint a b && disjoint b c && disjoint c a)
theorem reciprocal_not_all_blocked : triplePossible = false := by decide

theorem reserved_candidates (m s p : Nat) (hm : m = 2 ∨ m = 3)
    (hs : s = 3*m-2) (hp : 2*p + 2*(m-1)*(m-2) = s*(s-1)) : s < p := by
  rcases hm with hm|hm <;> subst m <;> simp at hs hp <;> subst s <;> omega

theorem unique_first_budget (k c r : Nat) (hk : 6 <= k)
    (hc : c <= 2*k-4) (hr : r <= k+1) : c+r <= 3*k-3 := by omega

#print axioms large_cover
#print axioms small_cover
#print axioms triangle_flow
#print axioms reciprocal_not_all_blocked
#print axioms reserved_candidates
#print axioms unique_first_budget
end CompleteRepeat53
