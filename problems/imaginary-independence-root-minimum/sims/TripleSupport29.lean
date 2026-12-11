import Std

namespace TripleSupport29

-- A scalar image of each summand lies between its exact finite-domain extrema.
theorem triple_arc (a b c t lo hi : Int)
    (h : a+b+c=t) (hb : lo ≤ b ∧ b ≤ hi) (hc : lo ≤ c ∧ c ≤ hi) :
    t-2*hi ≤ a ∧ a ≤ t-2*lo := by omega

theorem three_root (a b c t h : Int) (ha : a ≤ h) (hb : b ≤ h) (hc : c ≤ h)
    (he : a+b+c=t) : t ≤ 3*h := by omega

theorem one_edge_root (a b c d t h k : Int)
    (ha : a ≤ h) (hb : b ≤ h) (hc : c ≤ h) (hd : d ≤ k)
    (he : a+b+c+d=t) : t ≤ 3*h+k := by omega

theorem path_root (a b c d e t h k : Int)
    (ha : a ≤ h) (hb : b ≤ h) (hc : c ≤ h) (hd : d ≤ k) (hf : e ≤ k)
    (he : a+b+c+d+e=t) : t ≤ 3*h+2*k := by omega

theorem triangle_root (a b c d e f g t h k l : Int)
    (ha : a ≤ h) (hb : b ≤ h) (hc : c ≤ h) (hd : d ≤ k)
    (he : e ≤ k) (hf : f ≤ k) (hg : g ≤ l)
    (ht : a+b+c+d+e+f+g=t) : t ≤ 3*h+3*k+l := by omega

-- The weighted pair projection is a necessary bound for a triangle insertion.
theorem triangle_pair (a b c d e f g t q : Int)
    (h : a+b+c+d+e+f+g=t)
    (hab : 3*a+3*b+6*d+2*g ≤ q)
    (hac : 3*a+3*c+6*e+2*g ≤ q)
    (hbc : 3*b+3*c+6*f+2*g ≤ q) : 2*t ≤ q := by omega

theorem path_center (a b c d e t l : Int)
    (h : a+b+c+d+e=t) (h1 : b+d ≤ l) (h2 : c+e ≤ l) :
    a+2*l ≥ t := by omega

end TripleSupport29

#print axioms TripleSupport29.triple_arc
#print axioms TripleSupport29.three_root
#print axioms TripleSupport29.one_edge_root
#print axioms TripleSupport29.path_root
#print axioms TripleSupport29.triangle_root
#print axioms TripleSupport29.triangle_pair
#print axioms TripleSupport29.path_center
