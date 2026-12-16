import Std

namespace AllFieldsSeed79

/-- The final ten boundary equations after the eleven unit pivots.
The conclusion uses only associativity, commutativity, right identity,
and additive cancellation; hence it applies to the additive group of
any field, in every characteristic. -/
theorem reduced_kernel {G : Type} [Add G] [Zero G]
    (assoc : forall x y z : G, (x + y) + z = x + (y + z))
    (comm : forall x y : G, x + y = y + x)
    (zeroR : forall x : G, x + 0 = x)
    (cancelL : forall x y z : G, x + y = x + z -> y = z)
    (a b c d e f g h i j : G)
    (eq1 : a + b = 0) (eq2 : c = a) (eq3 : d = c)
    (eq4 : e + f = 0) (eq5 : h = g) (eq6 : b = h)
    (eq7 : i + j = 0) (eq8 : g = i) (eq9 : e + j = 0)
    (eq10 : (d + f) + h = 0) :
    a = 0 /\ b = 0 /\ c = 0 /\ d = 0 /\ e = 0 /\ f = 0 /\
      g = 0 /\ h = 0 /\ i = 0 /\ j = 0 := by
  have hd : d = a := eq3.trans eq2
  have hg : g = b := eq5.symm.trans eq6.symm
  have hi : i = b := eq8.symm.trans hg
  have hj : j = a := by
    apply cancelL b
    calc
      b + j = i + j := by rw [hi]
      _ = 0 := eq7
      _ = b + a := by rw [comm b a, eq1]
  have he : e = b := by
    apply cancelL a
    calc
      a + e = e + a := comm a e
      _ = e + j := by rw [hj]
      _ = 0 := eq9
      _ = a + b := eq1.symm
  have hf : f = a := by
    apply cancelL b
    calc
      b + f = e + f := by rw [he]
      _ = 0 := eq4
      _ = b + a := by rw [comm b a, eq1]
  have ha0 : a = 0 := by
    have H := eq10
    rw [hd, hf, <- eq6, assoc, eq1, zeroR] at H
    exact H
  have hb0 : b = 0 := by
    have H := eq1
    rw [ha0, comm 0 b, zeroR] at H
    exact H
  exact ⟨ha0, hb0, eq2.trans ha0, hd.trans ha0, he.trans hb0,
    hf.trans ha0, hg.trans hb0, eq6.symm.trans hb0, hi.trans hb0, hj.trans ha0⟩

/-- The two parity constraints force either the direct decorated pair,
or both complementary decorated pairs. -/
theorem parity_cover (a b c : Nat)
    (h1 : (a+b)%2=1) (h2 : (a+c)%2=1) :
    1<=a \/ (1<=b /\ 1<=c) := by omega

/-- The nonempty threshold slice in the t-block regularity bound. -/
theorem threshold_slice_bound (k t m h r1 r3 : Nat)
    (ht : 1<=t) (hh : 1<=h) (hm : h<=m) (hk : h<=k)
    (hq : m+r1+r3<=t) :
    2*(k-h)+2*m+r1+r3+(5*m+h-1)<=2*k+7*t-2 := by omega

/-- The empty threshold slice is dominated by the same global bound. -/
theorem empty_slice_bound (k t m h r1 r3 : Nat)
    (ht : 1<=t) (hm : m<h) (hk : h<=k)
    (hq : m+r1+r3<=t) :
    2*(k-h)+2*m+r1+r3<=2*k+7*t-2 := by omega

/-- Summing the block v-witness lower bounds over a composition of k-1. -/
theorem block_v_sum (k t s : Nat) (hs : s+1=k) :
    2*s+8*t=2*k+8*t-2 := by omega

/-- The h=1, m=t regularity slice attains the upper bound. -/
theorem block_reg_attain (k t q : Nat) (hq : q+1=k) :
    2*q+2*t+5*t=2*k+7*t-2 := by omega

/-- Adding the linear variable minimizes the v-number at j=1. -/
theorem linear_v_min (k t j : Nat) (hj : 1<=j) (hjk : j<=k) :
    k+8*t-1<=k-j+(2*j+8*t-2) := by omega

/-- Adding the linear variable maximizes regularity at j=k. -/
theorem linear_reg_max (k t j : Nat) (hjk : j<=k) :
    k-j+(2*j+7*t-1)<=2*k+7*t-1 := by omega

/-- Square padding converts the two intercepts to (d+t,d). -/
theorem padding_identity (d t r : Nat) (h : 7*t+r=d+1) :
    8*t+r-1=d+t := by omega

#print axioms reduced_kernel
#print axioms parity_cover
#print axioms threshold_slice_bound
#print axioms empty_slice_bound
#print axioms block_v_sum
#print axioms block_reg_attain
#print axioms linear_v_min
#print axioms linear_reg_max
#print axioms padding_identity

end AllFieldsSeed79
