import Std
import Std.Tactic

/-! Finite residue-key and signed-digit core of the disjoint (1,2,2)
M3/d5 obstruction. States 0,1,2,3 stand for AB,BB,BC,CC.
Types 0,1,2,3,4 stand for ABC, AC|B, AB|C, A|BC, A|B|C.
The graph, filtration and Fourier inversion bridges are proved in prose. -/
namespace DisjointM3A2

def key (t : Fin 5) (s : Fin 4) : Nat :=
  if t = 0 then 0
  else if t = 1 then (if s = 0 || s = 2 then 0 else if s = 1 then 1 else 2)
  else if t = 2 then (if s = 0 || s = 1 then 0 else if s = 2 then 1 else 2)
  else if t = 3 then (if s = 0 then 0 else 1)
  else s.val

def kind (a b c : Fin 3) : Fin 5 :=
  if a = c then (if a = b then 0 else 1)
  else if a = b then 2 else if b = c then 3 else 4

def labels (a b c : Fin 3) (s : Fin 4) : Fin 3 × Fin 3 :=
  if s = 0 then (a,b) else if s = 1 then (b,b)
  else if s = 2 then (b,c) else (c,c)

def samePair (x y : Fin 3 × Fin 3) : Prop :=
  (x.1 = y.1 ∧ x.2 = y.2) ∨ (x.1 = y.2 ∧ x.2 = y.1)

instance (x y : Fin 3 × Fin 3) : Decidable (samePair x y) :=
  inferInstanceAs (Decidable ((x.1 = y.1 ∧ x.2 = y.2) ∨ (x.1 = y.2 ∧ x.2 = y.1)))

theorem residue_keys_faithful :
    ∀ a b c : Fin 3, ∀ s t : Fin 4,
      key (kind a b c) s = key (kind a b c) t ↔ samePair (labels a b c s) (labels a b c t) := by
  decide

theorem rectangle_needs_ac :
    ∀ u v : Fin 5, ∀ b c : Fin 4,
      key u 0 = key u b → key v b = key v 2 →
      key v 0 = key v c → key u c = key u 2 →
      (u = 0 ∨ u = 1) ∨ (v = 0 ∨ v = 1) := by
  decide

theorem ac_only_change :
    ∀ s t : Fin 4, key 1 s = key 1 t →
      s = t ∨ (s = 0 ∧ t = 2) ∨ (s = 2 ∧ t = 0) := by
  decide

theorem rectangle_needs_universal_after_ac_frozen :
    ∀ u v : Fin 5, ∀ b c : Fin 4,
      key u 0 = key u b → key v b = key v 2 →
      key v 0 = key v c → key u c = key u 2 →
      (u = 1 → b = 0 ∧ c = 2) → (v = 1 → c = 0 ∧ b = 2) →
      u = 0 ∨ v = 0 := by
  decide

def off (X Y : Int) (s : Fin 4) : Int :=
  if s = 0 then X else if s = 1 then Y else if s = 2 then 0 else -Y

theorem ac_trace_multiple (X Y : Int) (s t : Fin 4) (h : key 1 s = key 1 t) :
    off X Y s - off X Y t = 0 ∨ off X Y s - off X Y t = X ∨
    off X Y s - off X Y t = -X := by
  rcases ac_only_change s t h with rfl | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · simp
  · simp [off]
  · simp [off]

theorem ac_frozen_by_exact_trace (X Y : Int) (s t : Fin 4)
    (hX : X ≠ 0) (h : key 1 s = key 1 t) (ht : off X Y s = off X Y t) : s = t := by
  rcases ac_only_change s t h with rfl | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · rfl
  · exfalso; exact hX (by simpa [off] using ht)
  · exfalso; exact hX (by simpa [off] using ht.symm)

theorem two_odd_prime_bound (p q : Nat) (hp : 3 ≤ p) (hq : 3 ≤ q) : 8 < p*q := by
  have h := Nat.mul_le_mul hp hq
  omega

theorem digit_forced_zero (m : Nat) (z : Int) (hm : 8 < m)
    (hzlo : -8 ≤ z) (hzhi : z ≤ 8) (hd : (m : Int) ∣ z) : z = 0 := by
  have hdiv : m ∣ z.natAbs := by
    simpa using Int.natAbs_dvd_natAbs.mpr hd
  have habs : z.natAbs ≤ 8 := by omega
  by_cases hn : z = 0
  · exact hn
  · have hp : 0 < z.natAbs := by omega
    have hle := Nat.le_of_dvd hp hdiv
    omega

#print axioms residue_keys_faithful
#print axioms rectangle_needs_ac
#print axioms ac_only_change
#print axioms rectangle_needs_universal_after_ac_frozen
#print axioms ac_trace_multiple
#print axioms ac_frozen_by_exact_trace
#print axioms two_odd_prime_bound
#print axioms digit_forced_zero
end DisjointM3A2
