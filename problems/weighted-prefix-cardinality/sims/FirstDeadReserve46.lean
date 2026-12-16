import Std

namespace FirstDeadReserve46

abbrev Word := List Bool

def FirstDead (alive : Word → Prop) (w : Word) : Prop :=
  ¬ alive w ∧ ∀ v, v <+: w → v ≠ w → alive v

def LastRoot (root : Word → Prop) (u w : Word) : Prop :=
  root u ∧ u <+: w ∧ ∀ v, root v → v <+: w → v.length ≤ u.length

theorem firstDead_antichain {alive : Word → Prop} {x y : Word}
    (hx : FirstDead alive x) (hy : FirstDead alive y) (h : x <+: y) :
    x = y := by
  classical
  by_cases hn : x = y
  · exact hn
  · exact False.elim (hx.1 (hy.2 x h hn))

theorem lastRoot_unique {root : Word → Prop} {u v w : Word}
    (hu : LastRoot root u w) (hv : LastRoot root v w) : u = v := by
  have h₁ := hu.2.2 v hv.1 hv.2.1
  have h₂ := hv.2.2 u hu.1 hu.2.1
  exact (List.prefix_of_prefix_length_le hu.2.1 hv.2.1 h₂).eq_of_length (by omega)

theorem exists_max_nat (P : Nat → Prop) (h₀ : P 0) (N : Nat) :
    ∃ k, k ≤ N ∧ P k ∧ ∀ j, j ≤ N → P j → j ≤ k := by
  classical
  induction N with
  | zero => exact ⟨0, by omega, h₀, by omega⟩
  | succ N ih =>
    by_cases h : P (N+1)
    · exact ⟨N+1, by omega, h, by omega⟩
    · obtain ⟨k, hk, hp, hm⟩ := ih
      refine ⟨k, by omega, hp, ?_⟩
      intro j hj hpj
      have hj' : j ≤ N := by
        by_cases hgt : j ≤ N
        · exact hgt
        · have he : j = N+1 := by omega
          exact False.elim (h (he ▸ hpj))
      exact hm j hj' hpj

theorem lastRoot_exists {root : Word → Prop} (h₀ : root []) (w : Word) :
    ∃ u, LastRoot root u w := by
  obtain ⟨k, hk, hkr, hm⟩ := exists_max_nat (fun j => root (w.take j)) (by simpa) w.length
  refine ⟨w.take k, hkr, List.take_prefix k w, ?_⟩
  intro v hv hpre
  have hl := hpre.length_le
  have he : v = w.take v.length := by
    apply (List.prefix_of_prefix_length_le hpre (List.take_prefix v.length w) (by simp [List.length_take, Nat.min_eq_left hl])).eq_of_length
    simp [List.length_take, Nat.min_eq_left hl]
  have hv' : root (w.take v.length) := he ▸ hv
  simpa [List.length_take, Nat.min_eq_left hk] using hm v.length hl hv'

theorem between_unary {u v : Word} {a : Bool} {m : Nat}
    (hu : u <+: v) (hv : v <+: u ++ List.replicate m a) :
    ∃ k, k ≤ m ∧ v = u ++ List.replicate k a := by
  have hl := hu.length_le
  have hm := hv.length_le
  simp at hm
  let k := v.length - u.length
  have hk : k ≤ m := by omega
  have he : v = (u ++ List.replicate m a).take v.length := by
    apply (List.prefix_of_prefix_length_le hv (List.take_prefix v.length _) (by simp [List.length_take]; omega)).eq_of_length
    simp [List.length_take]
    omega
  refine ⟨k, hk, ?_⟩
  rw [he, List.take_append, List.take_of_length_le hl, List.take_replicate]
  simp [k, Nat.min_eq_left hk]

theorem unary_lastRoot {root : Word → Prop} {u : Word} {a : Bool} {m : Nat}
    (hu : root u) (hterm : ∀ k, 0 < k → ¬ root (u ++ List.replicate k a)) :
    LastRoot root u (u ++ List.replicate m a) := by
  refine ⟨hu, List.prefix_append _ _, ?_⟩
  intro v hv hpre
  by_cases hn : v.length ≤ u.length
  · exact hn
  · have huv := List.prefix_of_prefix_length_le (List.prefix_append u (List.replicate m a)) hpre (by omega)
    obtain ⟨k, _, he⟩ := between_unary huv hpre
    have hk : 0 < k := by
      have hl := congrArg List.length he
      simp at hl
      omega
    exact False.elim (hterm k hk (he ▸ hv))

theorem terminal_dead_injection {root alive : Word → Prop} {u v : Word} {a : Bool} {m n : Nat}
    (hu : root u) (hv : root v)
    (htu : ∀ k, 0 < k → ¬ root (u ++ List.replicate k a))
    (htv : ∀ k, 0 < k → ¬ root (v ++ List.replicate k a))
    (hdu : FirstDead alive (u ++ List.replicate m a))
    (hdv : FirstDead alive (v ++ List.replicate n a))
    (hp : u ++ List.replicate m a <+: v ++ List.replicate n a) :
    u = v ∧ m = n := by
  have he := firstDead_antichain hdu hdv hp
  have hr := unary_lastRoot (m := m) hu htu
  have hs := unary_lastRoot (m := n) hv htv
  have huv := lastRoot_unique hr (he.symm ▸ hs)
  refine ⟨huv, ?_⟩
  have hl := congrArg List.length he
  simp [huv] at hl
  omega

#print axioms firstDead_antichain
#print axioms lastRoot_unique
#print axioms lastRoot_exists
#print axioms between_unary
#print axioms unary_lastRoot
#print axioms terminal_dead_injection
end FirstDeadReserve46
