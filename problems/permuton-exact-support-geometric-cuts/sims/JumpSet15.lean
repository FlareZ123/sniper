import Std
namespace JumpSet15

def DiffClosed (K : Nat → Prop) : Prop := ∀ a b, K a → K b → a < b → K (b-a)

theorem divisible (K : Nat → Prop) (g : Nat) (hg : 0 < g) (hgK : K g)
    (hmin : ∀ b, K b → g ≤ b) (hc : DiffClosed K) : ∀ b, K b → g ∣ b := by
  intro b
  induction b using Nat.strongRecOn with
  | ind b ih =>
    intro hb
    have hl := hmin b hb
    by_cases h : b = g
    · rw [h]; exact Nat.dvd_refl g
    · have hlt : g < b := by omega
      have hd : K (b-g) := hc g b hgK hb hlt
      have hsm : b-g < b := by omega
      obtain ⟨k,hk⟩ := ih (b-g) hsm hd
      refine ⟨k+1, ?_⟩
      rw [Nat.mul_succ]
      omega

theorem multiples_descend (K : Nat → Prop) (g : Nat) (hg : 0 < g) (hgK : K g)
    (hc : DiffClosed K) : ∀ d, K (g*d) → ∀ k, 0 < k → k ≤ d → K (g*k) := by
  intro d
  induction d with
  | zero => intro hd k hk hk'; omega
  | succ d ih =>
    intro hd k hk hk'
    by_cases he : k = d+1
    · simpa [he] using hd
    · have hkd : k ≤ d := by omega
      have hdpos : 0 < d := by omega
      have hlt : g < g*(d+1) := by
        rw [Nat.mul_succ]
        have hmul : 0 < g*d := Nat.mul_pos hg hdpos
        omega
      have hdiff := hc g (g*(d+1)) hgK hd hlt
      rw [Nat.mul_succ,Nat.add_sub_cancel] at hdiff
      exact ih hdiff k hk hkd

theorem difference_closed_classification (K : Nat → Prop) (g M : Nat)
    (hg : 0 < g) (hgK : K g) (hMK : K M)
    (hb : ∀ b, K b → g ≤ b ∧ b ≤ M) (hc : DiffClosed K) :
    ∃ d, 0 < d ∧ M = g*d ∧ ∀ b, K b ↔ ∃ k, 0 < k ∧ k ≤ d ∧ b=g*k := by
  obtain ⟨d,hd⟩ := divisible K g hg hgK (fun b h => (hb b h).1) hc M hMK
  have hdpos : 0 < d := by
    have hh := (hb M hMK).1
    by_cases hz : d = 0
    · simp [hz] at hd
      omega
    · omega
  refine ⟨d,hdpos,hd,?_⟩
  intro b
  constructor
  · intro h
    obtain ⟨k,hk⟩ := divisible K g hg hgK (fun b h => (hb b h).1) hc b h
    have hkp : 0 < k := by
      have hh := (hb b h).1
      by_cases hz : k=0
      · simp [hz] at hk
        omega
      · omega
    have hkd : k ≤ d := by
      apply Nat.le_of_mul_le_mul_left _ hg
      rw [←hk,←hd]
      exact (hb b h).2
    exact ⟨k,hkp,hkd,hk⟩
  · rintro ⟨k,hkp,hkd,rfl⟩
    rw [hd] at hMK
    exact multiples_descend K g hg hgK hc d hMK k hkp hkd

-- The non-difference-closed obstruction on the cyclic orbit of length N=a+b+M.
def cyclicEdge (K : Nat → Prop) (N x y : Nat) : Prop := ∃ k, K k ∧ (x+k)%N = y

theorem obstruction_only_successor (K : Nat → Prop) (a b M : Nat)
    (ha : 0 < a) (hab : a < b) (hbM : b ≤ M)
    (hbound : ∀ k, K k → 0 < k ∧ k ≤ M) (hmiss : ¬ K (b-a)) :
    ∀ x y, (x=a ∨ x=b) → (y=0 ∨ y=a ∨ y=b ∨ y=a+b) →
      cyclicEdge K (a+b+M) x y → y=a+b := by
  intro x y hx hy he
  obtain ⟨k,hk,hm⟩ := he
  have hkb := hbound k hk
  have hsmall : x+k < a+b+M := by omega
  rw [Nat.mod_eq_of_lt hsmall] at hm
  have hno : k ≠ b-a := fun heq => hmiss (heq ▸ hk)
  omega

theorem obstruction_cycles (K : Nat → Prop) (a b M : Nat)
    (ha : 0 < a) (hab : a < b) (hbM : b ≤ M)
    (haK : K a) (hbK : K b) (hMK : K M) :
    let N := a+b+M
    cyclicEdge K N 0 a ∧ cyclicEdge K N a (a+b) ∧ cyclicEdge K N (a+b) 0 ∧
    cyclicEdge K N 0 b ∧ cyclicEdge K N b (a+b) := by
  dsimp
  refine ⟨⟨a,haK,?_⟩,⟨b,hbK,?_⟩,⟨M,hMK,?_⟩,⟨b,hbK,?_⟩,⟨a,haK,?_⟩⟩
  · rw [Nat.mod_eq_of_lt (by omega)]; omega
  · exact Nat.mod_eq_of_lt (by omega)
  · exact Nat.mod_self _
  · rw [Nat.mod_eq_of_lt (by omega)]; omega
  · rw [Nat.mod_eq_of_lt (by omega)]; omega

-- If both a and b must send one unit to the same successor, its unit capacity fails.
theorem two_to_one_impossible (sa sb cap : Nat) (ha : 1 ≤ sa) (hb : 1 ≤ sb) (hc : cap ≤ 1) : ¬ sa+sb ≤ cap := by omega

#print axioms divisible
#print axioms multiples_descend
#print axioms difference_closed_classification
#print axioms obstruction_only_successor
#print axioms obstruction_cycles
#print axioms two_to_one_impossible
end JumpSet15
