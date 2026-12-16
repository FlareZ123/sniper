import Std

/-! Universal arithmetic core of the two-step marked-cycle cancellation.
The group-theoretic split/join counting argument is in star-cycle-polynomial-agent45.md. -/
namespace StarCycles45

def tailSum : Nat → Nat
  | 0 => 0
  | k+1 => tailSum k + (if 2 ≤ k then k else 0)

theorem tailSum_even (r : Nat) (hr : 1 ≤ r) :
    (tailSum (2*r) + 1) % 2 = r % 2 := by
  induction r with
  | zero => omega
  | succ r ih =>
    by_cases h : r = 0
    · subst r
      decide
    · have hpos : 1 ≤ r := by omega
      have hp := ih hpos
      have hs : 2*(r+1) = (2*r+1)+1 := by omega
      rw [hs, tailSum, tailSum]
      simp only [ite_eq_left (show 2 ≤ 2*r+1 by omega), ite_eq_left (show 2 ≤ 2*r by omega)]
      omega

theorem consecutive_even (k : Nat) : (k*(k+1)) % 2 = 0 := by
  rw [Nat.mul_mod]
  have h : k % 2 = 0 ∨ k % 2 = 1 := by omega
  rcases h with h | h
  · simp [h]
  · have h' : (k+1)%2=0 := by omega
    simp [h,h']

def bare (n l t : Nat) : Nat :=
    (if t = l+2 then 1 else 0) +
    (if t = l then (n-l)+(n-l+1)+tailSum l else 0) +
    (if t+2 = l then (n-l+1)*(n-l+2) else 0)

theorem bare_even (n r t : Nat) (hr : 1 ≤ r) :
    bare n (2*r) t % 2 =
      ((if t = 2*r+2 then 1 else 0) + (if t = 2*r then r else 0)) % 2 := by
  have hp := tailSum_even r hr
  have he := consecutive_even (n-2*r+1)
  have he' : ((n-2*r+1)*(n-2*r+2)) % 2 = 0 := by
    simpa [Nat.add_assoc] using he
  unfold bare
  split <;> split <;> split <;> omega

-- For one unmarked s-cycle (s≥2), the two paths coincide in pairs,
-- except s=l, whose unpaired coefficient is even when l is even.
def single (n l t s : Nat) : Nat :=
    (if t+s = l+1 then s else 0) +
    (if t+s+1 = l then (n-l+1)*s else 0) +
    (if t+s = l+1 ∧ s < l then s else 0) +
    (if t+s+1 = l then (n-(t+s))*s else 0)

theorem single_even (n r t s : Nat) (hn : 2*r ≤ n) (ht : 1 ≤ t) (_hs : 2 ≤ s) :
    single n (2*r) t s % 2 = 0 := by
  unfold single
  by_cases h₁ : t+s=2*r+1
  · have hn₁ : ¬ (t+s+1=2*r) := by omega
    by_cases hlt : s<2*r
    · have hboth : t+s=2*r+1 ∧ s<2*r := ⟨h₁,hlt⟩
      rw [ite_eq_left h₁, ite_eq_right hn₁, ite_eq_left hboth, ite_eq_right hn₁]
      omega
    · have heq : s=2*r := by omega
      have hboth : ¬ (t+s=2*r+1 ∧ s<2*r) := fun h => hlt h.2
      rw [ite_eq_left h₁, ite_eq_right hn₁, ite_eq_right hboth, ite_eq_right hn₁]
      omega
  · have hboth : ¬ (t+s=2*r+1 ∧ s<2*r) := fun h => h₁ h.1
    by_cases h₂ : t+s+1=2*r
    · have heq : n-(t+s)=n-2*r+1 := by omega
      rw [ite_eq_right h₁, ite_eq_left h₂, ite_eq_right hboth, ite_eq_left h₂, heq]
      omega
    · rw [ite_eq_right h₁, ite_eq_right h₂, ite_eq_right hboth, ite_eq_right h₂]

def double (l t s u : Nat) := if t+s+u=l then 2*s*u else 0

theorem double_even (l t s u : Nat) : double l t s u % 2 = 0 := by
  unfold double
  split
  · rw [Nat.mul_assoc, Nat.mul_mod]
    simp
  · decide

-- Sharp degree and root exponents for n≥3.
theorem degree_split (m : Nat) : 2*(m/2)+1+2*((m+1)/2)=2*m+1 := by omega

#print axioms tailSum_even
#print axioms consecutive_even
#print axioms bare_even
#print axioms single_even
#print axioms double_even
#print axioms degree_split
end StarCycles45
