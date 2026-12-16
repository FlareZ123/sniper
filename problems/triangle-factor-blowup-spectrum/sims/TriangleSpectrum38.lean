import Std

namespace TriangleSpectrum38

-- All numbers are natural. Rows L/R and spoke multiplicities S have
-- the incidence equations of the cyclic synchronization gadget.
theorem synchronize (m t : Nat) (L R : Nat → Nat) (S : Nat → Nat → Nat)
    (hm : 0 < m)
    (hL : ∀ i, i < m → ∀ k, k < 3 → L i + S k i = t)
    (hR : ∀ i, i < m → ∀ k, k < 3 → R ((i+k)%m) + S k i = t) :
    ∃ x, x ≤ t ∧ (∀ i, i < m → L i = t-x ∧ R i = t-x ∧
      ∀ k, k < 3 → S k i = x) := by
  have hLR : ∀ i, i < m → L i = R i := by
    intro i hi
    have a := hL i hi 0 (by decide)
    have b := hR i hi 0 (by decide)
    rw [Nat.add_zero, Nat.mod_eq_of_lt hi] at b
    omega
  have hconst : ∀ i, i < m → L i = L 0 := by
    intro i
    induction i with
    | zero => simp
    | succ i ih =>
      intro hi
      have hi' : i < m := by omega
      have a := hL i hi' 1 (by decide)
      have b := hR i hi' 1 (by decide)
      rw [Nat.mod_eq_of_lt hi] at b
      have c := hLR (i+1) hi
      have d := ih hi'
      omega
  have hzero := hL 0 hm 0 (by decide)
  refine ⟨S 0 0, by omega, ?_⟩
  intro i hi
  have a := hconst i hi
  have b := hLR i hi
  refine ⟨by omega, by omega, ?_⟩
  intro k hk
  have c := hL i hi k hk
  omega

theorem sum_map_congr {α : Type} (l : List α) (f g : α → Nat)
    (h : ∀ a ∈ l, f a = g a) : (l.map f).sum = (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (by intro b hb; exact h b (by simp [hb]))
    simp [ha, hl]

-- O(e) is an occurrence list. The repeated variable case is permitted.
-- In the graph, three copies of each equation are hubs, one per part.
-- The following theorem establishes both directions of the exact
-- integer feasibility transfer for arbitrary occurrence lists.
theorem transfer {J E : Type} (r : J → Nat) (O : E → List (J × Nat))
    (hr : ∀ j, 0 < r j)
    (hO : ∀ e p, p ∈ O e → p.2 < r p.1) (t : Nat) :
    (∃ x : J → Nat, (∀ j, x j ≤ t) ∧
      (∀ e, ((O e).map (fun p => x p.1)).sum = t)) ↔
    (∃ (L R : J → Nat → Nat) (S : J → Nat → Nat → Nat),
      (∀ j i, i < r j → ∀ k, k < 3 → L j i + S j k i = t) ∧
      (∀ j i, i < r j → ∀ k, k < 3 → R j ((i+k)%r j) + S j k i = t) ∧
      (∀ e k, k < 3 → ((O e).map (fun p => S p.1 k p.2)).sum = t)) := by
  constructor
  · rintro ⟨x, hx, he⟩
    refine ⟨fun j _ => t-x j, fun j _ => t-x j, fun j _ _ => x j, ?_, ?_, ?_⟩
    · intro j i hi k hk; change t - x j + x j = t; have := hx j; omega
    · intro j i hi k hk; change t - x j + x j = t; have := hx j; omega
    · intro e k hk; exact he e
  · rintro ⟨L, R, S, hL, hR, hE⟩
    let x := fun j => S j 0 0
    have hx : ∀ j, x j ≤ t := by
      intro j
      have h := hL j 0 (hr j) 0 (by decide)
      dsimp [x]; omega
    have hS : ∀ j i, i < r j → ∀ k, k < 3 → S j k i = x j := by
      intro j i hi k hk
      obtain ⟨z, hz, h⟩ := synchronize (r j) t (L j) (R j) (S j) (hr j) (hL j) (hR j)
      have a := (h i hi).2.2 k hk
      have b := (h 0 (hr j)).2.2 0 (by decide)
      exact a.trans b.symm
    refine ⟨x, hx, ?_⟩
    intro e
    rw [sum_map_congr (O e) (fun p => x p.1) (fun p => S p.1 0 p.2)
      (by intro p hp; exact (hS p.1 p.2 (hO e p hp) 0 (by decide)).symm)]
    exact hE e 0 (by decide)

-- Exact arithmetic gate; the shared slack is unique.
theorem add_gate (t u v w : Nat) :
    (∃ z, u+v+z=t ∧ w+z=t) ↔ (w=u+v ∧ w≤t) := by
  constructor
  · rintro ⟨z,h1,h2⟩; omega
  · rintro ⟨h1,h2⟩; exact ⟨t-w, by omega, by omega⟩

theorem add_gate_unique (t u v w z : Nat) (h1 : u+v+z=t) (h2 : w+z=t) :
    w = u+v ∧ z=t-w := by omega

-- Binary addition circuit invariant.
theorem double_gate (m x t a b z : Nat) (ha : a=m*x)
    (h1 : a+a+z=t) (h2 : b+z=t) : b=(m+m)*x := by
  have hh : b=a+a := by omega
  rw [hh, ha, Nat.add_mul]

theorem append_bit_gate (m x t a b z : Nat) (ha : a=m*x)
    (h1 : a+x+z=t) (h2 : b+z=t) : b=(m+1)*x := by
  have hh : b=a+x := by omega
  rw [hh, ha, Nat.add_mul, Nat.one_mul]

#print axioms synchronize
#print axioms transfer
#print axioms add_gate
#print axioms add_gate_unique
#print axioms double_gate
#print axioms append_bit_gate

end TriangleSpectrum38
