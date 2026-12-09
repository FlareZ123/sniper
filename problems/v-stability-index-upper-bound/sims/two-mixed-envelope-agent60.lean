import Std

/-!
Arithmetic core for the two-mixed-generator envelope method.

For each variable i, a product representation of the augmentation a + e_i
has the form
  a_j + [i=j] = s_i*u_j + t_i*v_j + d*p_{ij} + ell_{ij}.
If every augmentation uses at least the same mixed-count vector (mS,mT),
then the corresponding mixed monomial divides a.  Thus at the first
occurrence of a fixed defect, the coordinatewise meet of all mixed-count
vectors must be zero.
-/

theorem common_mixed_factor_divides_base
    {n : Nat}
    (a u v : Fin n -> Nat)
    (d : Nat)
    (s t : Fin n -> Nat)
    (p ell : Fin n -> Fin n -> Nat)
    (mS mT : Nat)
    (other : Fin n -> Fin n)
    (hother : forall j, other j != j)
    (hs : forall i, mS <= s i)
    (ht : forall i, mT <= t i)
    (hdecomp : forall i j,
      a j + (if i = j then 1 else 0) =
        s i * u j + t i * v j + d * p i j + ell i j) :
    forall j, mS * u j + mT * v j <= a j := by
  intro j
  let i := other j
  have hij : i != j := hother j
  have hrow := hdecomp i j
  have hrow' : a j = s i * u j + t i * v j + d * p i j + ell i j := by
    simpa [i, hij] using hrow
  have hsu : mS * u j <= s i * u j :=
    Nat.mul_le_mul_right (u j) (hs i)
  have htv : mT * v j <= t i * v j :=
    Nat.mul_le_mul_right (v j) (ht i)
  have hmix : mS * u j + mT * v j <= s i * u j + t i * v j :=
    Nat.add_le_add hsu htv
  have hprod : s i * u j + t i * v j <=
      s i * u j + t i * v j + (d * p i j + ell i j) :=
    Nat.le_add_right _ _
  exact hmix.trans (by simpa [hrow'] using hprod)

/-!
If a finite envelope has an axis blocker B = A + d*c*e_j, with c>0,
and B has mixed count h of length at most R and slack degree F=E-1,
then degree comparison gives K+c=|h|.  Consequently its first power
K is at most R-1.  This is the scalar degree calculation behind the
finite-envelope starting-time bound.
-/
theorem finite_envelope_starts_before_R
    (d K F hlen c R : Nat)
    (hd : 0 < d)
    (hc : 0 < c)
    (hdegree : d * hlen + F = d * K + F + d * c)
    (hbound : hlen <= R) :
    K + 1 <= R := by
  have hcancelF : d * hlen = d * (K + c) := by
    have h' : d * hlen + F = d * (K + c) + F := by
      simpa [Nat.mul_add, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using hdegree
    exact Nat.add_right_cancel h'
  have hlenEq : hlen = K + c := Nat.eq_of_mul_eq_mul_left hd hcancelF
  have hc' : 1 <= c := Nat.succ_le_of_lt hc
  have hkc : K + 1 <= K + c := Nat.add_le_add_left hc' K
  have hkr : K + 1 <= hlen := by simpa [← hlenEq] using hkc
  exact Nat.le_trans hkr hbound


/-!
After the common mixed factor has been shown to divide the base exponent
vector, subtracting it from the base and from every mixed-count pair leaves
valid augmentation decompositions at power lower by mS+mT.  This is the
algebraic descent step, before invoking the ideal-membership contradiction
that establishes first occurrence.
-/
theorem common_mixed_factor_subtracts_rows
    {n : Nat}
    (a u v : Fin n -> Nat)
    (d : Nat)
    (s t : Fin n -> Nat)
    (p ell : Fin n -> Fin n -> Nat)
    (mS mT : Nat)
    (other : Fin n -> Fin n)
    (hother : forall j, other j != j)
    (hs : forall i, mS <= s i)
    (ht : forall i, mT <= t i)
    (hdecomp : forall i j,
      a j + (if i = j then 1 else 0) =
        s i * u j + t i * v j + d * p i j + ell i j) :
    forall i j,
      (a j - (mS * u j + mT * v j)) + (if i = j then 1 else 0) =
        (s i - mS) * u j + (t i - mT) * v j + d * p i j + ell i j := by
  have hdiv := common_mixed_factor_divides_base
    a u v d s t p ell mS mT other hother hs ht hdecomp
  intro i j
  let M := mS * u j + mT * v j
  have hbase : a j = M + (a j - M) := by
    calc
      a j = (a j - M) + M := (Nat.sub_add_cancel (by simpa [M] using hdiv j)).symm
      _ = M + (a j - M) := Nat.add_comm _ _
  have hsEq : s i = mS + (s i - mS) := by
    calc
      s i = (s i - mS) + mS := (Nat.sub_add_cancel (hs i)).symm
      _ = mS + (s i - mS) := Nat.add_comm _ _
  have htEq : t i = mT + (t i - mT) := by
    calc
      t i = (t i - mT) + mT := (Nat.sub_add_cancel (ht i)).symm
      _ = mT + (t i - mT) := Nat.add_comm _ _
  have hrow := hdecomp i j
  rw [hbase, hsEq, htEq] at hrow
  have hnorm :
      M + ((a j - M) + (if i = j then 1 else 0)) =
      M + ((s i - mS) * u j + (t i - mT) * v j +
        d * p i j + ell i j) := by
    simpa [M, Nat.add_mul, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using hrow
  exact Nat.add_left_cancel hnorm
