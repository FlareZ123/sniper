import Std

namespace EllipseEar12

def step (n i k : Nat) : Nat := (i+k)%n

def SuffixDown (n : Nat) (d : Nat → Nat → Nat) : Prop :=
  ∀ i a b c, i < n → 0 < a → a < b → b < c → c < n →
    d i (step n i b) ≤ d i (step n i a) →
    d i (step n i c) < d i (step n i b)

def DiagLower (n m : Nat) (d : Nat → Nat → Nat) : Prop :=
  ∀ i k, i < n → 2 ≤ k → k+2 ≤ n → m ≤ d i (step n i k)

def StrictEar (n : Nat) (d : Nat → Nat → Nat) (v : Nat) : Prop :=
  v < n ∧ ∀ k, 2 ≤ k → k+2 ≤ n →
    d v (step n v 1) < d v (step n v k) ∧
    d v (step n v (n-1)) < d v (step n v k)

theorem step_lt {n i k : Nat} (hn : 0 < n) : step n i k < n := Nat.mod_lt _ hn

theorem step_comp (n i a b : Nat) : step n (step n i a) b = step n i (a+b) := by
  unfold step
  rw [Nat.mod_add_mod]
  rw [Nat.add_assoc]

theorem step_period (n i k : Nat) : step n i (n+k) = step n i k := by
  unfold step
  rw [show i+(n+k) = (i+k)+n by omega]
  simp

theorem step_zero {n i : Nat} (hi : i < n) : step n i 0 = i := by
  unfold step
  simpa using Nat.mod_eq_of_lt hi

theorem forward_skip_hit {n m : Nat} {d : Nat → Nat → Nat}
    (hn : 5 ≤ n) (hs : ∀ i j, d i j = d j i)
    (hdown : SuffixDown n d) (hlower : DiagLower n m d)
    (hhit : ∃ i k, i < n ∧ 2 ≤ k ∧ k+2 ≤ n ∧ d i (step n i k) = m) :
    ∃ i, i < n ∧ d i (step n i 2) = m := by
  obtain ⟨i,k,hi,hk,hkn,he⟩ := hhit
  have hn0 : 0<n := by omega
  by_cases hk2 : k=2
  · subst k
    exact ⟨i,hi,he⟩
  by_cases hlast : k=n-2
  · let j := step n i k
    have hj : j<n := step_lt hn0
    have hback : step n j 2 = i := by
      change step n (step n i k) 2 = i
      rw [step_comp, show k+2=n+0 by omega, step_period, step_zero hi]
    refine ⟨j,hj,?_⟩
    rw [hback, hs]
    exact he
  · have h2 : m ≤ d i (step n i 2) := hlower i 2 hi (by omega) (by omega)
    by_cases hEq : d i (step n i 2)=m
    · exact ⟨i,hi,hEq⟩
    · have hdesc := hdown i 2 k (n-2) hi (by omega) (by omega) (by omega) (by omega) (by omega)
      have hlastlower := hlower i (n-2) hi (by omega) (by omega)
      omega

theorem strict_ear_from_min {n m : Nat} {d : Nat → Nat → Nat}
    (hn : 5 ≤ n) (hs : ∀ i j, d i j = d j i)
    (hdown : SuffixDown n d) (hlower : DiagLower n m d)
    (hhit : ∃ i k, i < n ∧ 2 ≤ k ∧ k+2 ≤ n ∧ d i (step n i k) = m) :
    ∃ v, StrictEar n d v := by
  obtain ⟨i,hi,he⟩ := forward_skip_hit hn hs hdown hlower hhit
  have hn0 : 0<n := by omega
  let v := step n i 1
  let c := step n i 2
  have hv : v<n := step_lt hn0
  have hc : c<n := step_lt hn0
  have hvc : step n v 1 = c := by
    change step n (step n i 1) 1 = step n i 2
    rw [step_comp]
  have hvi : step n v (n-1) = i := by
    change step n (step n i 1) (n-1) = i
    rw [step_comp, show 1+(n-1)=n+0 by omega, step_period, step_zero hi]
  have hci : step n c (n-2) = i := by
    change step n (step n i 2) (n-2) = i
    rw [step_comp, show 2+(n-2)=n+0 by omega, step_period, step_zero hi]
  have hcv : step n c (n-1) = v := by
    change step n (step n i 2) (n-1) = step n i 1
    rw [step_comp, show 2+(n-1)=n+1 by omega, step_period]
  have hic : d i c = m := he
  have hciD : d c i = m := by rw [hs]; exact hic
  have hleft : d i v < m := by
    by_cases h : d i v < m
    · exact h
    have hle : d i (step n i 2) ≤ d i (step n i 1) := by
      change d i c ≤ d i v
      omega
    have hdesc := hdown i 1 2 3 hi (by omega) (by omega) (by omega) (by omega) hle
    have hdiag := hlower i 3 hi (by omega) (by omega)
    omega
  have hright : d c v < m := by
    have he2 : d c (step n c (n-2)) = m := by rw [hci,hciD]
    have hdiag := hlower c (n-3) hc (by omega) (by omega)
    have hdesc := hdown c (n-3) (n-2) (n-1) hc (by omega) (by omega) (by omega) (by omega) (by omega)
    rw [hcv,he2] at hdesc
    exact hdesc
  refine ⟨v,hv,?_⟩
  intro k hk hkn
  have hdiag := hlower v k hv hk hkn
  rw [hvc,hvi, hs v c, hs v i]
  omega

-- Literal arithmetic behind the independent angle comparison:
-- For nonnegative lengths u,v and dot product w >= -u*v/2,
-- twice the squared length of the vector sum dominates u^2+v^2.
theorem two_chord_energy (u v w : Int) (h : -u*v ≤ 2*w) :
    u*u+v*v ≤ 2*(u*u+v*v+2*w) := by
  have hsq : 0 ≤ (u-v)*(u-v) := by
    by_cases h : 0 ≤ u-v
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  grind

#print axioms forward_skip_hit
#print axioms strict_ear_from_min
#print axioms two_chord_energy
end EllipseEar12
