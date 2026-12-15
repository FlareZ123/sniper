import AffineEven132

set_option warningAsError true

namespace AffinePexider132

def bit (b : Bool) : Nat := if b then 1 else 0

theorem square_bound (s00 s01 s10 s11 a b c : Bool)
    (ha1 : s00 && s10 = true -> a = true)
    (ha2 : s01 && s11 = true -> a = true)
    (hb1 : s00 && s01 = true -> b = true)
    (hb2 : s10 && s11 = true -> b = true)
    (hc1 : s00 && s11 = true -> c = true)
    (hc2 : s01 && s10 = true -> c = true) :
    bit s00 + bit s01 + bit s10 + bit s11 <= 1 + bit a + bit b + bit c := by
  cases s00 <;> cases s01 <;> cases s10 <;> cases s11 <;>
    cases a <;> cases b <;> cases c <;> simp_all [bit]

def Two (a b c : Prop) : Prop := (a ∧ b) ∨ (b ∧ c) ∨ (c ∧ a)

theorem two_unique {α : Type} (P Q R : α → Prop)
    (hP : ∀ a b, P a → P b → a = b)
    (hQ : ∀ a b, Q a → Q b → a = b)
    (hR : ∀ a b, R a → R b → a = b)
    (a b : α) (ha : Two (P a) (Q a) (R a))
    (hb : Two (P b) (Q b) (R b)) : a = b := by
  rcases ha with ha | ha | ha <;> rcases hb with hb | hb | hb
  · exact hP a b ha.1 hb.1
  · exact hQ a b ha.2 hb.1
  · exact hP a b ha.1 hb.2
  · exact hQ a b ha.1 hb.2
  · exact hQ a b ha.1 hb.1
  · exact hR a b ha.2 hb.1
  · exact hP a b ha.2 hb.1
  · exact hR a b ha.1 hb.2
  · exact hR a b ha.1 hb.1

theorem no_rotated_cover (j : Nat) (C : Nat → Nat → Prop)
    (uniq : ∀ t u v, C t u → C t v → u = v)
    (distinct : ∀ t u, C t u → t ≠ u)
    (rot : ∀ t u, C t u → ∃ v, C u v ∧ C v t)
    (closed : ∀ t u, t ∈ (List.range (2^(2*j+1))).erase 0 → C t u →
      u ∈ (List.range (2^(2*j+1))).erase 0)
    (cover : ∀ t ∈ (List.range (2^(2*j+1))).erase 0, ∃ u, C t u) : False := by
  classical
  let l := (List.range (2^(2*j+1))).erase 0
  let L : Nat → Nat := fun t => if h : t ∈ l then Classical.choose (cover t h) else 0
  have good : ∀ t ∈ l, C t (L t) := by
    intro t ht
    simp only [L, dite_eq_left ht]
    exact Classical.choose_spec (cover t ht)
  have cl : ∀ t ∈ l, L t ∈ l := fun t ht => closed t (L t) ht (good t ht)
  apply AffineEven132.odd_binary_no_cycle_partition j L cl
  · intro t ht
    have gu := good t ht
    obtain ⟨v, gv, gt⟩ := rot t (L t) gu
    have hu := cl t ht
    have hv := closed (L t) v hu gv
    have hv' : L (L t) = v := uniq (L t) (L (L t)) v (good (L t) hu) gv
    rw [hv']
    exact uniq v (L v) t (good v hv) gt
  · intro t ht h
    exact distinct t (L t) (good t ht) h.symm

#print axioms square_bound
#print axioms two_unique
#print axioms no_rotated_cover
end AffinePexider132
