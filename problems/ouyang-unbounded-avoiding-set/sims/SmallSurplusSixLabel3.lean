import Std
/-! Exact arithmetic core of the six-label weight-five small-surplus reduction.
The group-theoretic input is Agent 28's joint-hole inequality (J).
-/
namespace SmallSurplusSixLabel3

theorem doubled_hole_positive (delta h : Nat) (hd : 0 < delta)
    (hJ : 5 * delta <= 51 * h) : 0 < h := by omega

theorem singleton_hole_positive (delta h : Nat) (hd : 0 < delta)
    (hJ : 5 * delta <= 58 * h) : 0 < h := by omega

theorem six_label_order_bound
    (N delta a d : Nat) (h1 h2 h3 h4 h5 h6 : Nat)
    (r1 r2 r3 r4 r5 r6 : Nat)
    (hd : 0 < delta)
    (hJ1 : 5 * delta <= 51 * h1) (hJ2 : 5 * delta <= 51 * h2)
    (hJ3 : 5 * delta <= 51 * h3) (hJ4 : 5 * delta <= 51 * h4)
    (hJ5 : 5 * delta <= 58 * h5) (hJ6 : 5 * delta <= 58 * h6)
    (hr1 : delta + h1 = r1) (hr2 : delta + h2 = r2)
    (hr3 : delta + h3 = r3) (hr4 : delta + h4 = r4)
    (hr5 : delta + h5 = r5) (hr6 : delta + h6 = r6)
    (hA : r1+r2+r3+r4+r5+r6 <= a)
    (hD : r1+r2+r3+r4+r5+r6 <= d)
    (hsize : a+d = N+delta) :
    11*delta+12 <= N := by
  have hp1 : 0 < h1 := doubled_hole_positive delta h1 hd hJ1
  have hp2 : 0 < h2 := doubled_hole_positive delta h2 hd hJ2
  have hp3 : 0 < h3 := doubled_hole_positive delta h3 hd hJ3
  have hp4 : 0 < h4 := doubled_hole_positive delta h4 hd hJ4
  have hp5 : 0 < h5 := singleton_hole_positive delta h5 hd hJ5
  have hp6 : 0 < h6 := singleton_hole_positive delta h6 hd hJ6
  omega

theorem boundary_rigidity
    (N delta a d : Nat) (h1 h2 h3 h4 h5 h6 : Nat)
    (r1 r2 r3 r4 r5 r6 : Nat)
    (hd : 0 < delta)
    (hJ1 : 5 * delta <= 51 * h1) (hJ2 : 5 * delta <= 51 * h2)
    (hJ3 : 5 * delta <= 51 * h3) (hJ4 : 5 * delta <= 51 * h4)
    (hJ5 : 5 * delta <= 58 * h5) (hJ6 : 5 * delta <= 58 * h6)
    (hr1 : delta + h1 = r1) (hr2 : delta + h2 = r2)
    (hr3 : delta + h3 = r3) (hr4 : delta + h4 = r4)
    (hr5 : delta + h5 = r5) (hr6 : delta + h6 = r6)
    (hA : r1+r2+r3+r4+r5+r6 <= a)
    (hD : r1+r2+r3+r4+r5+r6 <= d)
    (hsize : a+d = N+delta) (hN : N = 11*delta+12) :
    a = 6*(delta+1) /\ d = 6*(delta+1) /\
    r1 = delta+1 /\ r2 = delta+1 /\ r3 = delta+1 /\
    r4 = delta+1 /\ r5 = delta+1 /\ r6 = delta+1 := by
  have hp1 : 0 < h1 := doubled_hole_positive delta h1 hd hJ1
  have hp2 : 0 < h2 := doubled_hole_positive delta h2 hd hJ2
  have hp3 : 0 < h3 := doubled_hole_positive delta h3 hd hJ3
  have hp4 : 0 < h4 := doubled_hole_positive delta h4 hd hJ4
  have hp5 : 0 < h5 := singleton_hole_positive delta h5 hd hJ5
  have hp6 : 0 < h6 := singleton_hole_positive delta h6 hd hJ6
  omega

theorem order_80_surplus_le_six
    (N delta a d : Nat) (h1 h2 h3 h4 h5 h6 : Nat)
    (r1 r2 r3 r4 r5 r6 : Nat)
    (hd : 0 < delta)
    (hJ1 : 5 * delta <= 51 * h1) (hJ2 : 5 * delta <= 51 * h2)
    (hJ3 : 5 * delta <= 51 * h3) (hJ4 : 5 * delta <= 51 * h4)
    (hJ5 : 5 * delta <= 58 * h5) (hJ6 : 5 * delta <= 58 * h6)
    (hr1 : delta + h1 = r1) (hr2 : delta + h2 = r2)
    (hr3 : delta + h3 = r3) (hr4 : delta + h4 = r4)
    (hr5 : delta + h5 = r5) (hr6 : delta + h6 = r6)
    (hA : r1+r2+r3+r4+r5+r6 <= a)
    (hD : r1+r2+r3+r4+r5+r6 <= d)
    (hsize : a+d = N+delta) (hN : N <= 80) : delta <= 6 := by
  have h := six_label_order_bound N delta a d h1 h2 h3 h4 h5 h6
    r1 r2 r3 r4 r5 r6 hd hJ1 hJ2 hJ3 hJ4 hJ5 hJ6
    hr1 hr2 hr3 hr4 hr5 hr6 hA hD hsize
  omega

theorem order_77_surplus_le_five
    (N delta a d : Nat) (h1 h2 h3 h4 h5 h6 : Nat)
    (r1 r2 r3 r4 r5 r6 : Nat)
    (hd : 0 < delta)
    (hJ1 : 5 * delta <= 51 * h1) (hJ2 : 5 * delta <= 51 * h2)
    (hJ3 : 5 * delta <= 51 * h3) (hJ4 : 5 * delta <= 51 * h4)
    (hJ5 : 5 * delta <= 58 * h5) (hJ6 : 5 * delta <= 58 * h6)
    (hr1 : delta + h1 = r1) (hr2 : delta + h2 = r2)
    (hr3 : delta + h3 = r3) (hr4 : delta + h4 = r4)
    (hr5 : delta + h5 = r5) (hr6 : delta + h6 = r6)
    (hA : r1+r2+r3+r4+r5+r6 <= a)
    (hD : r1+r2+r3+r4+r5+r6 <= d)
    (hsize : a+d = N+delta) (hN : N <= 77) : delta <= 5 := by
  have h := six_label_order_bound N delta a d h1 h2 h3 h4 h5 h6
    r1 r2 r3 r4 r5 r6 hd hJ1 hJ2 hJ3 hJ4 hJ5 hJ6
    hr1 hr2 hr3 hr4 hr5 hr6 hA hD hsize
  omega

#print axioms six_label_order_bound
#print axioms boundary_rigidity
#print axioms order_80_surplus_le_six
#print axioms order_77_surplus_le_five
end SmallSurplusSixLabel3
