import Std
namespace RankSixTail13

/- Scalar interface to the analytic affine geometry. Capacities for a proper
   normal space of ranks 1..5 are 1,2,4,5,7. -/
def cap (r : Nat) : Nat :=
  match r with
  | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 4 | 4 => 5 | 5 => 7 | _ => 10

theorem small_overlap (a r : Nat) (ha : 3 ≤ a) (har : r ≤ a)
    (hc : a+2 ≤ cap r) : 5 ≤ a := by
  by_cases h : 5 ≤ a
  · exact h
  · have hr : r = 0 ∨ r = 1 ∨ r = 2 ∨ r = 3 ∨ r = 4 := by omega
    rcases hr with h0 | h1 | h2 | h3 | h4 <;> subst r <;> simp [cap] at hc <;> omega

theorem triple_overlap (a r : Nat) (ha : 5 ≤ a) (har : r ≤ a)
    (hc : a+3 ≤ cap r) : 6 ≤ a := by
  by_cases h : 6 ≤ a
  · exact h
  · have hr : r = 0 ∨ r = 1 ∨ r = 2 ∨ r = 3 ∨ r = 4 ∨ r = 5 := by omega
    rcases hr with h0 | h1 | h2 | h3 | h4 | h5 <;> subst r <;> simp [cap] at hc <;> omega

/- If the three sets lie in a universe of size at most seven, a small one
   cannot be disjoint from both others unless the latter overlap. -/
theorem other_overlap (n a b c : Nat) (hn : n ≤ 7) (ha : 3 ≤ a)
    (hb : 3 ≤ b) (hc : 3 ≤ c) (hab : a+b ≤ n) (hac : a+c ≤ n) :
    b ≤ 4 ∧ c ≤ 4 ∧ a+b+c > n := by omega

theorem big_overlap (n a b : Nat) (hn : n ≤ 7) (ha : 5 ≤ a) (hb : 5 ≤ b) : n < a+b := by omega

theorem no_seven_equal_omissions (w t : Nat) (h1 : t=32+w) (h2 : t=7*w) : False := by omega

theorem outside_weight (t w : Nat) (h1 : t=32+w) (hw : w≤16) : t<64 := by omega

/- If 2 or 3 blocks have the greatest codimension and there is exactly
   one at the next lower codimension, reducing the volume modulo four
   forces their coactivity: active highest count is zero or two. -/
theorem unique_tail (a b z : Nat) (ha : a≤3) (hb : b≤1)
    (h : a+2*b=4*z) : (a=0 ∧ b=0) ∨ (a=2 ∧ b=1) := by omega

theorem quadruple_tail (a z : Nat) (ha : a≤4) (h : a=4*z) : a=0 ∨ a=4 := by omega

theorem three_cover_large (n a b c : Nat) (hn : 0<n) (ha : 2*a≤n)
    (hb : 2*b≤n) (hc : 2*c≤n) (h : a+b+c=2*n) : False := by omega

theorem xor_pair (a b : Bool) (h : (a ^^ b)=false) : a=b := by
  cases a <;> cases b <;> simp_all

theorem xor_pair_masks {X : Type} (a b : X → Bool)
    (h : ∀ x, (a x ^^ b x)=false) : a=b := funext (fun x => xor_pair (a x) (b x) (h x))

#print axioms small_overlap
#print axioms triple_overlap
#print axioms other_overlap
#print axioms big_overlap
#print axioms no_seven_equal_omissions
#print axioms outside_weight
#print axioms unique_tail
#print axioms quadruple_tail
#print axioms three_cover_large
#print axioms xor_pair_masks
end RankSixTail13
