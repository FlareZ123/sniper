import Std

/-!+# Arithmetic support for the finite strongly-regular exception

Agent40 author-team certificate. No graph, automorphism, spectral, or
strong-regularity theorem is encoded by a predicate or claimed formalized.

The analytical graph proof must supply the actual integer parameters:
  a = r+s+1, p = 2a+r, a even, p = 1 mod6,
  2r+s*lambda = s(s-1), 4r>s^2, and p<=1000.
It must separately prove that the eigenvalue discriminant is a square.
The exact square equation is written without truncated subtraction as
  q^2+4*lambda+4 = lambda^2+4*s,
equivalent over integers to q^2=(lambda-2)^2+4(s-2).

This file proves only the finite arithmetic consequence p=157. It uses
ordinary Lean core/Std proof terms, omega, and tiny closed decide facts;
no exhaustive graph scan, new axioms, sorry, or native_decide is used.
-/

namespace PrimeSRGRange40

private theorem complement_residue (r s lam : Nat)
    (hr : r % 2 = 1) (hs : s % 6 = 4)
    (hcount : 2*r+s*lam=s*(s-1)) : s % 12 = 10 := by
  have hs2 : s % 2 = 0 := by omega
  have hs4 : s % 4 = 2 := by
    by_cases h : s % 4 = 2
    · exact h
    · have hs0 : s % 4 = 0 := by omega
      have hm := congrArg (fun n : Nat => n % 4) hcount
      rw [Nat.add_mod (2*r) (s*lam) 4,
        Nat.mul_mod 2 r 4, Nat.mul_mod s lam 4,
        Nat.mul_mod s (s-1) 4, hs0] at hm
      simp only [hs0, Nat.zero_mul, Nat.zero_mod, Nat.add_zero] at hm
      omega
  omega

theorem seven_rows (p r a s lam : Nat)
    (ha : a=r+s+1) (hp : p=2*a+r)
    (haeven : a % 2 = 0) (hp6 : p % 6 = 1)
    (hs : 0<s) (hcount : 2*r+s*lam=s*(s-1))
    (hdense : s*s<4*r) (hbound : p<=1000) :
    (s=10 ∧ r=35 ∧ a=46 ∧ lam=2 ∧ p=127) ∨
    (s=10 ∧ r=45 ∧ a=56 ∧ lam=0 ∧ p=157) ∨
    (s=22 ∧ r=143 ∧ a=166 ∧ lam=8 ∧ p=475) ∨
    (s=22 ∧ r=165 ∧ a=188 ∧ lam=6 ∧ p=541) ∨
    (s=22 ∧ r=187 ∧ a=210 ∧ lam=4 ∧ p=607) ∨
    (s=22 ∧ r=209 ∧ a=232 ∧ lam=2 ∧ p=673) ∨
    (s=22 ∧ r=231 ∧ a=254 ∧ lam=0 ∧ p=739) := by
  have hr : r % 2 = 1 := by omega
  have hs6 : s % 6 = 4 := by omega
  have hs12 := complement_residue r s lam hr hs6 hcount
  have hsmall : s<40 := by
    by_cases h : s<40
    · exact h
    · have hlarge : 40<=s := by omega
      have hsq : 40*40<=s*s := Nat.mul_le_mul hlarge hlarge
      omega
  have hcases : s=10 ∨ s=22 ∨ s=34 := by omega
  rcases hcases with h10 | h22 | h34
  · subst s
    -- Split only the bounded lambda parameter, rather than asking omega
    -- to distribute the seven large conjunctions in the public conclusion.
    have hlam : lam=0 ∨ lam=2 := by omega
    rcases hlam with h0 | h2
    · subst lam
      have hr45 : r=45 := by omega
      subst r
      subst a
      subst p
      decide
    · subst lam
      have hr35 : r=35 := by omega
      subst r
      subst a
      subst p
      decide
  · subst s
    have hlam : lam=0 ∨ lam=2 ∨ lam=4 ∨ lam=6 ∨ lam=8 := by omega
    rcases hlam with h0 | h2 | h4 | h6 | h8
    · subst lam
      have hr231 : r=231 := by omega
      subst r
      subst a
      subst p
      decide
    · subst lam
      have hr209 : r=209 := by omega
      subst r
      subst a
      subst p
      decide
    · subst lam
      have hr187 : r=187 := by omega
      subst r
      subst a
      subst p
      decide
    · subst lam
      have hr165 : r=165 := by omega
      subst r
      subst a
      subst p
      decide
    · subst lam
      have hr143 : r=143 := by omega
      subst r
      subst a
      subst p
      decide
  · subst s
    have hfalse : False := by omega
    exact False.elim hfalse

private theorem square_gap (q n value : Nat)
    (hlo : n*n<value) (hhi : value<(n+1)*(n+1)) :
    q*q ≠ value := by
  intro heq
  by_cases h : q<=n
  · have hmul := Nat.mul_le_mul h h
    omega
  · have hlarge : n+1<=q := by omega
    have hmul := Nat.mul_le_mul hlarge hlarge
    omega

theorem bounded_exception (p r a s lam q : Nat)
    (ha : a=r+s+1) (hp : p=2*a+r)
    (haeven : a % 2 = 0) (hp6 : p % 6 = 1)
    (hs : 0<s) (hcount : 2*r+s*lam=s*(s-1))
    (hdense : s*s<4*r) (hbound : p<=1000)
    (hsquare : q*q+4*lam+4=lam*lam+4*s) :
    p=157 ∧ r=45 ∧ a=56 ∧ s=10 ∧ lam=0 := by
  have hrows := seven_rows p r a s lam ha hp haeven hp6 hs hcount hdense hbound
  rcases hrows with h | h | h | h | h | h | h
  · rcases h with ⟨hs10, hr35, ha46, hlam2, hp127⟩
    have hq : q*q=32 := by simp only [hs10, hlam2] at hsquare; omega
    exact False.elim (square_gap q 5 32 (by decide) (by decide) hq)
  · rcases h with ⟨hs10, hr45, ha56, hlam0, hp157⟩
    exact ⟨hp157, hr45, ha56, hs10, hlam0⟩
  · rcases h with ⟨hs22, hr143, ha166, hlam8, hp475⟩
    have hq : q*q=116 := by simp only [hs22, hlam8] at hsquare; omega
    exact False.elim (square_gap q 10 116 (by decide) (by decide) hq)
  · rcases h with ⟨hs22, hr165, ha188, hlam6, hp541⟩
    have hq : q*q=96 := by simp only [hs22, hlam6] at hsquare; omega
    exact False.elim (square_gap q 9 96 (by decide) (by decide) hq)
  · rcases h with ⟨hs22, hr187, ha210, hlam4, hp607⟩
    have hq : q*q=84 := by simp only [hs22, hlam4] at hsquare; omega
    exact False.elim (square_gap q 9 84 (by decide) (by decide) hq)
  · rcases h with ⟨hs22, hr209, ha232, hlam2, hp673⟩
    have hq : q*q=80 := by simp only [hs22, hlam2] at hsquare; omega
    exact False.elim (square_gap q 8 80 (by decide) (by decide) hq)
  · rcases h with ⟨hs22, hr231, ha254, hlam0, hp739⟩
    have hq : q*q=84 := by simp only [hs22, hlam0] at hsquare; omega
    exact False.elim (square_gap q 9 84 (by decide) (by decide) hq)

/-- The surviving row really satisfies every displayed arithmetic premise. -/
theorem surviving_parameters :
    56=45+10+1 ∧ 157=2*56+45 ∧ 56%2=0 ∧ 157%6=1 ∧
    0<10 ∧ 2*45+10*0=10*(10-1) ∧ 10*10<4*45 ∧ 157<=1000 ∧
    6*6+4*0+4=0*0+4*10 := by decide

end PrimeSRGRange40
