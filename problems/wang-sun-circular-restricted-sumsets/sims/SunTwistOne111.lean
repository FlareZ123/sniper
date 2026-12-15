import Std
import Lean

namespace SunTwistOne111
open Lean.Grind
structure Mat (F : Type) where
  a : F
  b : F
  c : F
  d : F
def mul {F : Type} [CommRing F] (X Y : Mat F) : Mat F :=
  ⟨X.a*Y.a+X.b*Y.c,X.a*Y.b+X.b*Y.d,
   X.c*Y.a+X.d*Y.c,X.c*Y.b+X.d*Y.d⟩
def sub {F : Type} [CommRing F] (X Y : Mat F) : Mat F :=
  ⟨X.a-Y.a,X.b-Y.b,X.c-Y.c,X.d-Y.d⟩
def add {F : Type} [CommRing F] (X Y : Mat F) : Mat F :=
  ⟨X.a+Y.a,X.b+Y.b,X.c+Y.c,X.d+Y.d⟩
def scale {F : Type} [CommRing F] (a : F) (X : Mat F) : Mat F :=
  ⟨a*X.a,a*X.b,a*X.c,a*X.d⟩
def tr {F : Type} [CommRing F] (X : Mat F) : F := X.a+X.d
def M {F : Type} [CommRing F] (z x : F) : Mat F :=
  ⟨x*z,-1,x*(x-1)*z,-x⟩
def comm {F : Type} [CommRing F] (z t : F) : Mat F :=
  sub (mul (M z t) (M z (t-1))) (mul (M z (t-1)) (M z t))

theorem comm_trace_identity {F : Type} [CommRing F] (z t : F) (X : Mat F) :
  tr (mul (mul (M z t) (comm z t)) X) + tr (mul (comm z t) (mul (M z t) X)) =
  t*(z-1)*tr (mul (comm z t) X) := by
  simp [tr,mul,M,comm,sub]; grind

theorem recurrence {F : Type} [CommRing F] (z t : F) (X : Mat F) :
  tr (mul (comm z t) (mul (M z t) (mul (M z t) X))) =
  t*(z-1)*tr (mul (comm z t) (mul (M z t) X)) + t*z*tr (mul (comm z t) X) := by
  simp [tr,mul,M,comm,sub]; grind

theorem diag_trace {F : Type} [CommRing F] (z t r : F) :
  tr (mul (comm z t) ⟨r,0,0,1⟩) = 2*z*(t-1)*(r-1) := by
  simp [tr,mul,M,comm,sub]; grind

theorem backstep {F : Type} [Field F] (z t a b c : F) (hz : z ≠ 0) (ht : t ≠ 0)
    (hb : b=0) (hc : c=0) (h : c=t*(z-1)*b+t*z*a) : a=0 := by grind

theorem trace_nonzero {F : Type} [Field F] (z t r : F) (hz : z ≠ 0) (ht : t-1 ≠ 0)
    (hr : r-1 ≠ 0) (h2 : (2:F) ≠ 0) : tr (mul (comm z t) ⟨r,0,0,1⟩) ≠ 0 := by
  rw [diag_trace]; grind

#print axioms comm_trace_identity
#print axioms recurrence
#print axioms diag_trace
#print axioms backstep
#print axioms trace_nonzero
end SunTwistOne111
