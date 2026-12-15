import Lean

/-! Scalar consequences of the class-four +7 incidence. The group-theoretic
and character-fiber arguments are analytic; these declarations check only
integer inequalities after clearing denominators. -/
namespace OrbitDepthClass4_22

theorem general_nine (N h m l n q t : Int)
    (_hN : 0 ≤ N) (_hh : 0 ≤ h) (_hm : 0 ≤ m) (hl : 0 ≤ l)
    (_hn : 0 ≤ n) (_hq : 0 ≤ q) (_ht : 0 ≤ t)
    (hs : h+m+l+n=N) (inc : 4*(m+3*h) ≤ 9*n+18*q+72*t)
    (cap : 96*h+18*q+72*t < 4*N) : 27*h+3*m+l < 3*N := by
  omega

theorem general_three (N h m l n q t : Int)
    (_hN : 0 ≤ N) (_hh : 0 ≤ h) (_hm : 0 ≤ m) (hl : 0 ≤ l)
    (_hn : 0 ≤ n) (_hq : 0 ≤ q) (_ht : 0 ≤ t)
    (hs : h+m+l+n=N) (inc : 4*(m+3*h) ≤ 9*n+18*q+72*t)
    (cap : 18*(h+q)+72*t < 4*N) : 9*h+3*m+l < 3*N := by
  omega

theorem sparse_nine (N h m l n : Int)
    (_hN : 0 < N) (_hh : 0 ≤ h) (_hm : 0 ≤ m) (hl : 0 ≤ l)
    (_hn : 0 ≤ n) (hs : h+m+l+n=N)
    (cap : 243*h ≤ N) (inc : 4*m ≤ 81*n) :
    765*(27*h+3*m+l) ≤ 2263*N := by
  omega

theorem low_only (N m l n : Int)
    (_hN : 0 ≤ N) (_hm : 0 ≤ m) (hl : 0 ≤ l) (_hn : 0 ≤ n)
    (hs : m+l+n=N) (inc : 4*m ≤ 81*n) : 85*(3*m+l) ≤ 243*N := by
  omega

theorem noncore_class_two_quotient (N a b c : Int)
    (hN : 0 < N) (_ha : 0 ≤ a) (_hb : 0 ≤ b) (hc : 0 ≤ c)
    (outside : 243*a ≤ 8*N) (inside : 27*(b+c) ≤ N) :
    18*(a+b)+72*c < 4*N := by
  omega

theorem noncore_higher_quotient (N h q t : Int)
    (hN : 0 < N) (_hh : 0 ≤ h) (hq : 0 ≤ q) (ht : 0 ≤ t)
    (cap : 729*(h+q+t) ≤ 17*N) : 96*h+18*q+72*t < 4*N := by
  omega

theorem identity_exception (N h m l n t : Int)
    (_hN : 0 < N) (_hh : 0 ≤ h) (_hm : 0 ≤ m) (hl : 0 ≤ l)
    (_hn : 0 ≤ n) (_ht : 0 ≤ t) (hs : h+m+l+n=N)
    (cap : 27*(h+t) ≤ N) (inc : 4*(m+3*h) ≤ 27*n+54*t) :
    31*(9*h+3*m+l) ≤ 87*N := by
  omega

theorem cap9_three (N h q : Int) (hN : 0 < N)
    (cap : 9*(h+q) ≤ N) : 18*(h+q) < 4*N := by omega

theorem cap27_nine (N h q : Int) (hN : 0 < N) (_hh : 0 ≤ h)
    (hq : 0 ≤ q) (cap : 27*(h+q) ≤ N) : 96*h+18*q < 4*N := by omega

#print axioms general_nine
#print axioms general_three
#print axioms sparse_nine
#print axioms low_only
#print axioms noncore_class_two_quotient
#print axioms noncore_higher_quotient
#print axioms identity_exception
#print axioms cap9_three
#print axioms cap27_nine
end OrbitDepthClass4_22
