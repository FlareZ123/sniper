import Std

/-! Arithmetic of gamma-pole cancellation in the subcritical Fox-Wright region.
The normalized denominator-pole coordinate is t = c*s. A positive numerator
slope a contributes poles t=(c/a)*n (n=1,2,...). The single denominator has
simple zeros in the reciprocal gamma factor at t=1+d+j (j=0,1,...).
The analytic Mellin-Barnes necessity and the gamma-factor sufficiency are prose;
this file proves exact arithmetic of those pole progressions over rational data.
The same arithmetic proof applies over the reals by their ordered field laws. -/
namespace FoxWrightSubcritical52

def Covered (r d : Rat) : Prop :=
  ∀ n : Nat, 0 < n → ∃ j : Nat, r * (n : Rat) = 1 + d + (j : Rat)

def DisjointPoles (r s : Rat) : Prop :=
  ∀ m n : Nat, 0 < m → 0 < n → r * (m : Rat) ≠ s * (n : Rat)

/-- The first two poles already force integral slope ratio and integral shift. -/
theorem first_two_force_integral (r d : Rat) (hr : 0 < r) (hd : 0 ≤ d)
    (j₁ j₂ : Nat) (h₁ : r = 1+d+(j₁ : Rat))
    (h₂ : r*2 = 1+d+(j₂ : Rat)) :
    ∃ N D : Nat, 0 < N ∧ D < N ∧ r = (N : Rat) ∧ d = (D : Rat) := by
  have h₂' : r+r = 1+d+(j₂ : Rat) := by
    rw [show (2 : Rat) = 1+1 by change ((1+1:Nat):Rat) = 1+1; rw [Rat.natCast_add]; rfl, Rat.mul_add, Rat.mul_one] at h₂
    exact h₂
  have hj : r + (j₁ : Rat) = (j₂ : Rat) := by
    apply Rat.add_left_cancel (1+d)
    calc
      (1+d)+(r+(j₁ : Rat)) = ((1+d)+(j₁ : Rat))+r := by
        rw [Rat.add_comm r, ← Rat.add_assoc]
      _ = r+r := by rw [← h₁]
      _ = (1+d)+(j₂ : Rat) := h₂'
  have hjlt : j₁ < j₂ := by
    apply Rat.natCast_lt_natCast.mp
    rw [← hj]
    have h := (Rat.add_lt_add_right (a:=0) (b:=r) (c:=(j₁ : Rat))).2 hr
    rwa [Rat.zero_add] at h
  let N := j₂-j₁
  have hn : 0 < N := by omega
  have hnadd : N+j₁ = j₂ := by omega
  have hN : r = (N : Rat) := by
    apply Rat.add_right_cancel (j₁ : Rat)
    rw [hj, ← Rat.natCast_add, hnadd]
  have hNd : (1+j₁ : Nat) ≤ N := by
    apply Rat.natCast_le_natCast.mp
    rw [Rat.natCast_add, show ((1:Nat):Rat)=1 by rfl, ← hN, h₁]
    have h := (Rat.add_le_add_right (a:=1) (b:=1+d) (c:=(j₁:Rat))).2
      (by simpa only [Rat.add_zero] using ((Rat.add_le_add_left (a:=0) (b:=d) (c:=1)).2 hd))
    simpa [Rat.add_zero] using h
  let D := N-(1+j₁)
  have hDlt : D < N := by omega
  have hDadd : 1+D+j₁ = N := by omega
  have hD : d = (D : Rat) := by
    have h : 1+(D:Rat)+(j₁:Rat) = (N:Rat) := by
      simpa only [Rat.natCast_add, Rat.natCast_ofNat] using congrArg (fun x : Nat => (x:Rat)) hDadd
    apply Rat.add_left_cancel 1
    apply Rat.add_right_cancel (j₁:Rat)
    rw [← h₁, hN, h]
  exact ⟨N,D,hn,hDlt,hN,hD⟩

/-- Exact one-numerator cancellation condition (d>=0). -/
theorem covered_iff (r d : Rat) (hr : 0 < r) (hd : 0 ≤ d) :
    Covered r d ↔ ∃ N D : Nat, 0 < N ∧ D < N ∧ r = (N:Rat) ∧ d = (D:Rat) := by
  constructor
  · intro h
    obtain ⟨j₁,h₁⟩ := h 1 (by decide)
    obtain ⟨j₂,h₂⟩ := h 2 (by decide)
    have h₁' : r = 1+d+(j₁:Rat) := by simpa [Rat.mul_one] using h₁
    exact first_two_force_integral r d hr hd j₁ j₂ h₁' h₂
  · rintro ⟨N,D,hN,hD,rfl,rfl⟩ n hn
    have hprod : N ≤ N*n := by
      have h := Nat.mul_le_mul_left N (show 1 ≤ n by omega)
      simpa using h
    let j := N*n-(1+D)
    have h : N*n = 1+D+j := by omega
    refine ⟨j,?_⟩
    simpa only [Rat.natCast_mul, Rat.natCast_add, Rat.natCast_ofNat] using congrArg (fun x : Nat => (x:Rat)) h

/-- A single denominator reciprocal gamma cannot cancel a double numerator pole.
If both progressions are covered, a common positive pole necessarily exists. -/
theorem two_numerators_impossible (r s d : Rat) (hr : 0 < r) (hs : 0 < s) (hd : 0 ≤ d)
    (ha : Covered r d) (hb : Covered s d) : ¬ DisjointPoles r s := by
  obtain ⟨N,D,hN,_,hNr,_⟩ := (covered_iff r d hr hd).1 ha
  obtain ⟨M,E,hM,_,hMs,_⟩ := (covered_iff s d hs hd).1 hb
  intro h
  exact h M N hM hN (by rw [hNr,hMs,Rat.mul_comm])

/-- Literal slope version of the cancellation predicates. -/
def PoleCovered (a c d : Rat) : Prop :=
  ∀ n : Nat, 0 < n → ∃ j : Nat, c * ((n : Rat)/a) = 1+d+(j:Rat)

theorem scaled_pole_equivalence (a c d : Rat) :
    PoleCovered a c d ↔ Covered (c/a) d := by
  have h (n : Nat) : c*((n:Rat)/a) = (c/a)*(n:Rat) := by
    rw [Rat.div_def, Rat.div_def, ← Rat.mul_assoc, Rat.mul_comm c (n:Rat), Rat.mul_assoc,
      Rat.mul_comm (n:Rat)]
  unfold PoleCovered Covered
  simp only [h]

#print axioms first_two_force_integral
#print axioms covered_iff
#print axioms two_numerators_impossible
#print axioms scaled_pole_equivalence
end FoxWrightSubcritical52
