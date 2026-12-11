import Lean

/- The algebraic core of the projective scale and centroid arguments.
   These integer identities are polynomial identities, not the finite census. -/

theorem scale_forward (s u v x y : Int)
    (hu : u = s*x) (hy : y = s*v) (h : x+y = 1) :
    u+s*s*v=s := by grind

theorem scale_backward (s u v x y : Int)
    (hs : Not (s = 0)) (hu : u = s*x) (hy : y = s*v)
    (h : u+s*s*v=s) : x+y=1 := by
  have h1 : s*(x+y-1)=0 := by grind
  have h2 : x+y-1=0 := by
    rcases Int.mul_eq_zero.mp h1 with h0 | h0
    · contradiction
    · exact h0
  omega

theorem scale_two_roots (u v s t : Int)
    (hs : u+s*s*v=s) (ht : u+t*t*v=t) :
    (s-t)*((s+t)*v-1)=0 := by grind

theorem scale_distinct_roots (u v s t : Int)
    (hne : Not (s = t)) (hs : u+s*s*v=s) (ht : u+t*t*v=t) :
    (s+t)*v=1 := by
  have h := scale_two_roots u v s t hs ht
  rcases Int.mul_eq_zero.mp h with h0 | h0
  · exact False.elim (hne (by omega))
  · omega

theorem scale_at_most_two (u v s t r : Int)
    (hs : u+s*s*v=s) (ht : u+t*t*v=t) (hr : u+r*r*v=r) :
    s=t ∨ s=r ∨ t=r := by
  by_cases hst : s = t
  · exact Or.inl hst
  by_cases hsr : s = r
  · exact Or.inr (Or.inl hsr)
  by_cases htr : t = r
  · exact Or.inr (Or.inr htr)
  exfalso
  have h1 := scale_distinct_roots u v s t hst hs ht
  have h2 := scale_distinct_roots u v s r hsr hs hr
  have h3 : (t-r)*v=0 := by grind
  rcases Int.mul_eq_zero.mp h3 with hz | hz
  · exact htr (by omega)
  · grind

-- Centralizer of the elementary nilpotent E12 consists of matrices
-- [a b c; 0 a 0; 0 d e].  Commuting such matrices gives the three
-- exterior-product coordinates of (c,d,e-a) and (C,D,E-A).
theorem comm12 (a b c d A B C D : Int) :
    (a*B+b*A+c*D)-(A*b+B*a+C*d)=c*D-C*d := by grind

theorem comm13 (a c e A C E : Int) :
    (a*C+c*E)-(A*c+C*e)=c*(E-A)-C*(e-a) := by grind

theorem comm32 (a d e A D E : Int) :
    (d*A+e*D)-(D*a+E*d)=(e-a)*D-(E-A)*d := by grind

#print axioms scale_forward
#print axioms scale_backward
#print axioms scale_two_roots
#print axioms scale_distinct_roots
#print axioms scale_at_most_two
#print axioms comm12
#print axioms comm13
#print axioms comm32
