import Std

namespace TightAtomBrooksDirector

/-- The arithmetic behind the outgoing-cut size of a regular tournament. -/
theorem product_cut (s t : Nat) (hs : 0 < s) (ht : 0 < t) :
    s + t - 1 ≤ s * t := by
  cases s with
  | zero => omega
  | succ a =>
    cases t with
    | zero => omega
    | succ b =>
      simp only [Nat.succ_mul, Nat.mul_succ]
      omega

theorem regular_cut_bound (d s t out : Nat)
    (hs : 0 < s) (ht : 0 < t) (hm : s + t = 2*d + 1)
    (hc : 2*out = s*t) : d ≤ out := by
  have h := product_cut s t hs ht
  omega

/-- Closed sets and a single directed-edge switch. The robust-cut hypothesis
    demands two distinct old outgoing edges in every nontrivial cut of T. -/
def Closed {V : Type} (arc : V → V → Prop) (s : V → Prop) : Prop :=
  ∀ ⦃u v⦄, s u → arc u v → s v

def Robust {V : Type} (arc : V → V → Prop) (t : V → Prop) : Prop :=
  ∀ (s : V → Prop), (∃ x, t x ∧ s x) → (∃ y, t y ∧ ¬ s y) →
    ∃ u v u' v', t u ∧ t v ∧ t u' ∧ t v' ∧
      s u ∧ ¬ s v ∧ s u' ∧ ¬ s v' ∧
      arc u v ∧ arc u' v' ∧ (u ≠ u' ∨ v ≠ v')

def Switch {V : Type} (arc : V → V → Prop) (a b c : V) : V → V → Prop :=
  fun x y => (arc x y ∧ (x ≠ a ∨ y ≠ b)) ∨ (x = a ∧ y = c)

theorem robust_switch_closure {V : Type} (arc : V → V → Prop)
    (t s : V → Prop) (a b c : V) (hr : Robust arc t)
    (ha : t a) (has : s a) (hc : Closed (Switch arc a b c) s) :
    ∀ x, t x → s x := by
  classical
  intro x hxt
  by_cases hx : s x
  · exact hx
  · exfalso
    obtain ⟨u,v,u',v',_,_,_,_,hu,hv,hu',hv',h1,h2,hd⟩ :=
      hr s ⟨a,ha,has⟩ ⟨x,hxt,hx⟩
    by_cases h : u = a ∧ v = b
    · have hn' : u' ≠ a ∨ v' ≠ b := by
        by_cases he : u' = a
        · apply Or.inr
          intro hf
          rcases hd with hd | hd
          · exact hd (h.1.trans he.symm)
          · exact hd (h.2.trans hf.symm)
        · exact Or.inl he
      exact hv' (hc hu' (Or.inl ⟨h2,hn'⟩))
    · have hn' : u ≠ a ∨ v ≠ b := by
        by_cases he : u = a
        · exact Or.inr (fun hf => h ⟨he,hf⟩)
        · exact Or.inl he
      exact hv (hc hu (Or.inl ⟨h1,hn'⟩))

theorem switched_closed_set_too_large {V : Type}
    (arc : V → V → Prop) (t s : List V) (a b c : V)
    (hr : Robust arc (fun x => x ∈ t)) (hnt : t.Nodup)
    (ha : a ∈ t) (has : a ∈ s) (hct : c ∉ t)
    (hc : Closed (Switch arc a b c) (fun x => x ∈ s)) :
    t.length < s.length := by
  have hin : ∀ x, x ∈ t → x ∈ s :=
    robust_switch_closure arc (fun x => x ∈ t) (fun x => x ∈ s) a b c hr ha has hc
  have hcs : c ∈ s := hc has (Or.inr ⟨rfl,rfl⟩)
  have hnd : (c :: t).Nodup := List.nodup_cons.mpr ⟨hct,hnt⟩
  have hsub : c :: t ⊆ s := by
    intro x hx
    rcases List.mem_cons.mp hx with hx | hx
    · simpa [hx] using hcs
    · exact hin x hx
  have h := hnd.length_le_of_subset hsub
  change t.length + 1 ≤ s.length at h
  omega

/-- Even complete local pair saturation is strictly below d*t on ≤2d
    vertices, so deduplicating local pairs is sufficient. -/
theorem small_atom_strict (d t p : Nat) (ht : 0 < t) (htd : t ≤ 2*d)
    (hp : 2*p ≤ t*(t-1)) : p+1 ≤ d*t := by
  have hmul := Nat.mul_le_mul_left t (show t-1 ≤ 2*d-1 by omega)
  have h2 : t*(2*d-1) + t = t*(2*d) := by
    calc
      _ = t*((2*d-1)+1) := by rw [Nat.mul_add, Nat.mul_one]
      _ = _ := by rw [show (2*d-1)+1=2*d by omega]
  have h3 : t*(2*d) = 2*(d*t) := by
    rw [Nat.mul_comm t (2*d), Nat.mul_assoc]
  omega

theorem two_full_stars_too_many (m b : Nat) (hm : 4 ≤ m)
    (hb : b = 2*m-3) : m < b := by omega

/-- The two-cell product and successive doubling used in the ordinary
    cross-pair lemma. -/
theorem doubling (n : Nat → Nat) (t : Nat) (h0 : 1 ≤ n 0)
    (hstep : ∀ i, i < t → n i * 2 ≤ n (i+1)) : 2^t ≤ n t := by
  induction t with
  | zero => simpa using h0
  | succ t ih =>
    have hp := ih (fun i hi => hstep i (by omega))
    rw [Nat.pow_succ]
    exact Nat.le_trans (Nat.mul_le_mul_right 2 hp) (hstep t (by omega))

theorem power2_exceeds_rank (r : Nat) (hr : 4 ≤ r) :
    r < 2^(r-1)-1 := by
  have h : ∀ n : Nat, n+4 < 2^(n+3)-1 := by
    intro n
    induction n with
    | zero => decide
    | succ n ih =>
      rw [show n+1+3 = (n+3)+1 by omega, Nat.pow_succ]
      omega
  have h' := h (r-4)
  have e1 : r-4+4 = r := by omega
  have e2 : r-4+3 = r-1 := by omega
  rwa [e1,e2] at h'

theorem cross_three_parity (lines : Nat) : 2*lines ≠ 9 := by omega

/-- Every label appearing in one of two disjoint supports must be in a
    third support on their line, as follows from the circuit-span inclusion
    in the analytic matroid argument. A support of size at most two cannot
    contain three distinct labels. -/
theorem three_not_in_small_support {V : Type} (s : List V) (a b c : V)
    (hs : s.length ≤ 2) (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : False := by
  have hn : [a,b,c].Nodup := by
    simp [List.nodup_cons, hab, hac, hbc]
  have hh : [a,b,c] ⊆ s := by
    intro x hx
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl
    · exact ha
    · exact hb
    · exact hc
  have hl := hn.length_le_of_subset hh
  simp at hl
  omega

theorem disjoint_pair_third_impossible {V : Type} (s : List V) (a b c : V)
    (hs : s.length ≤ 2) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (hleft : ∀ x, x = a ∨ x = b → x ∈ s) (hright : c ∈ s) : False :=
  three_not_in_small_support s a b c hs (hleft a (Or.inl rfl))
    (hleft b (Or.inr rfl)) hright hab hac hbc

#print axioms product_cut
#print axioms regular_cut_bound
#print axioms robust_switch_closure
#print axioms switched_closed_set_too_large
#print axioms small_atom_strict
#print axioms two_full_stars_too_many
#print axioms doubling
#print axioms power2_exceeds_rank
#print axioms cross_three_parity
#print axioms three_not_in_small_support
#print axioms disjoint_pair_third_impossible

end TightAtomBrooksDirector
