import Std
set_option maxHeartbeats 0

-- Scalar reductions for n=7. Additive and linear-algebra bridges in manuscript.
theorem supportAtTen (D : Nat) (h : 5 + 5*D <= 100) : D <= 19 := by omega

theorem supportAtEleven (p : Nat) (hp : p >= 23)
    (h : 5 + 5*19 + min p 37 <= 121) : False := by omega

theorem boundAtSixteen (p : Nat) (hp : p >= 37)
    (h : 5 + 5*15 + 5*29 + min p 43 <= 256) : False := by omega

theorem supportAfterEquality (D : Nat) (h : D <= 19) (ho : D % 2 = 1)
    (h19 : D ≠ 19) : D <= 17 := by omega

theorem twoComponents (m z n t : Nat) (hz : z+n>=m)
    (ht : t+4=m+n) (hn : n>=2) : z+2*(n-1)>t := by omega

theorem rowIntersectsUnion (m n z k U T : Nat)
    (hz : z<m) (hb : k+(m-z-1)<=n)
    (hu : U+1>=z+n) (ht : T+4<=m+n) (hUT : U<=T) :
    n-k>T-U := by omega

theorem extraCap (m n z U T : Nat) (hz : z+n>=m)
    (hu : U+1>=z+n) (ht : T+4<=m+n) : T-U<=n-3 := by omega

theorem determinantAndGap : (6:Nat)^3=216 ∧ 14*10<216 := by decide

#print axioms supportAtTen
#print axioms supportAtEleven
#print axioms boundAtSixteen
#print axioms supportAfterEquality
#print axioms twoComponents
#print axioms rowIntersectsUnion
#print axioms extraCap
#print axioms determinantAndGap
