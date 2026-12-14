import Std

/-- The nonzero-vector count for three proper character kernels: even if
all three have cardinality N/3, their common zero prevents covering. -/
theorem threeKernelNoncover (n a b c u : Nat)
    (ha : 3*a ≤ n) (hb : 3*b ≤ n) (hc : 3*c ≤ n)
    (hcommon : u + 2 ≤ a+b+c) : u < n := by omega

/-- A base shear fixes all other block representatives. Its invariance
forces the bottom pairing to vanish. -/
theorem shearRadicalScalar (a b : Fin 3) (h : a+b=a) : b=0 := by
  have t : ∀ a b : Fin 3, a+b=a → b=0 := by decide
  exact t a b h

/-- In a four-dimensional block quotient, any nonzero base translation
moves some block representative. This check is deliberately finite. -/
theorem nonzeroBaseMoves (a b c : Fin 3)
    (h : a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) :
    ∃ i : Fin 3, (if i=0 then a else if i=1 then b else c) ≠ 0 := by
  have t : ∀ a b c : Fin 3,
    (a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) →
    ∃ i : Fin 3, (if i=0 then a else if i=1 then b else c) ≠ 0 := by decide
  exact t a b c h

/-- Incidence estimate after switching the marked plane. -/
theorem switchedPlaneMagnitude (N h m l n nh : Nat)
    (hs : h+m+l+n=N) (hh : 81*(h+nh) ≤ N)
    (he : 4*m ≤ 9*n+18*nh) :
    117*(3*m+l+9*h) ≤ 253*N := by omega

/-- Uniform strict estimate; the switch is stronger than the N/9 bound
in the large-module and regular cases. -/
theorem classFiveMagnitude (N h m l n nh : Nat)
    (hs : h+m+l+n=N) (hh : 9*(h+nh) ≤ N)
    (he : 4*m ≤ 9*n+18*nh) :
    13*(3*m+l+9*h) ≤ 37*N := by omega

#print axioms threeKernelNoncover
#print axioms shearRadicalScalar
#print axioms nonzeroBaseMoves
#print axioms switchedPlaneMagnitude
#print axioms classFiveMagnitude
