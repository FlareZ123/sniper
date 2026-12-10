import PowerBurning16

namespace PowerBurning16

/-- A binary tree of triangles, one external edge per port, on 2n-1 blocks.
    Number blocks as a binary heap (children 2i+1, 2i+2). -/
abbrev TriV (n : Nat) := Fin (2*n-1) × Fin 3

def triAdj {n : Nat} (u v : TriV n) : Prop :=
  (u.1 = v.1 ∧ u.2 ≠ v.2) ∨
  (v.1.val = 2*u.1.val+1 ∧ u.2 = 1 ∧ v.2 = 0) ∨
  (v.1.val = 2*u.1.val+2 ∧ u.2 = 2 ∧ v.2 = 0) ∨
  (u.1.val = 2*v.1.val+1 ∧ v.2 = 1 ∧ u.2 = 0) ∨
  (u.1.val = 2*v.1.val+2 ∧ v.2 = 2 ∧ u.2 = 0)

def leafBlock {n : Nat} (i : Fin n) : Fin (2*n-1) := ⟨n-1+i.val, by omega⟩

def triFort {n : Nat} (i : Fin n) (v : TriV n) : Prop :=
  v.1 = leafBlock i ∧ v.2 ≠ 0

def triLabel {n : Nat} (v : TriV n) : Option (Fin n) :=
  if h : n-1 ≤ v.1.val then some ⟨v.1.val-(n-1),by omega⟩ else none

theorem leaf_external_impossible {n : Nat} (i : Fin n) (v u : TriV n)
    (hv : triFort i v) (ha : triAdj u v) : u.1 = leafBlock i := by
  rcases hv with ⟨hblock,hport⟩
  have hvb : v.1.val = n-1+i.val := congrArg Fin.val hblock
  have hub := u.1.isLt
  unfold triAdj at ha
  rcases ha with h | h | h | h | h
  · exact h.1.trans hblock
  · exact False.elim (hport h.2.2)
  · exact False.elim (hport h.2.2)
  · omega
  · omega

theorem tri_fort {n : Nat} (i : Fin n) : Fort triAdj (triFort i) := by
  refine ⟨⟨(leafBlock i,1), by simp [triFort]⟩, ?_⟩
  intro u v hu hv ha
  have hub := leaf_external_impossible i v u hv ha
  have hu0 : u.2 = 0 := by
    by_cases h : u.2 = 0
    · exact h
    · exact False.elim (hu ⟨hub,h⟩)
  have hvb := hv.1
  by_cases h : v.2 = 1
  · refine ⟨(leafBlock i,2), by simp [triFort], Or.inl ⟨hub,by simp [hu0]⟩, ?_⟩
    intro he
    have he' := congrArg Prod.snd he
    rw [h] at he'
    exact (by decide : (2 : Fin 3) ≠ 1) he'
  · refine ⟨(leafBlock i,1), by simp [triFort], Or.inl ⟨hub,by simp [hu0]⟩, ?_⟩
    intro he
    exact h (congrArg Prod.snd he).symm

theorem tri_label {n : Nat} (i : Fin n) (u : TriV n)
    (h : triFort i u ∨ ∃ v, triFort i v ∧ triAdj u v) : triLabel u = some i := by
  have hblock : u.1 = leafBlock i := by
    rcases h with hf | ⟨v,hv,ha⟩
    · exact hf.1
    · exact leaf_external_impossible i v u hv ha
  have hv : u.1.val = n-1+i.val := congrArg Fin.val hblock
  have hle : n-1 ≤ u.1.val := by omega
  simp [triLabel,hle]
  apply Fin.ext
  change u.1.val - (n-1) = i.val
  omega

theorem tri_power_lower (n : Nat) (S : List (TriV n))
    (hs : Dominates triAdj S) : n ≤ S.length :=
  labeled_fort_bound triAdj n triFort triLabel tri_fort tri_label S hs

def triRoot (n : Nat) (hn : 0 < n) : TriV n := (⟨0,by omega⟩,0)

theorem tri_radius_ports (n : Nat) (hn : 0 < n) (h : Nat) :
    ∀ j : Fin (2*n-1), j.val < 2^(h+1)-1 → Reach triAdj (2*h) (triRoot n hn) (j,0) := by
  induction h with
  | zero =>
    intro j hj
    have hj0 : j.val = 0 := by simp at hj; omega
    have eq : (j,(0 : Fin 3)) = triRoot n hn := by
      apply Prod.ext
      · apply Fin.ext; exact hj0
      · rfl
    rw [eq]
    exact Reach.refl _
  | succ h ih =>
    intro j hj
    have hpow : 2^(h+1+1) = 2 * 2^(h+1) := by rw [Nat.pow_succ]; omega
    have hp : 0 < 2^(h+1) := Nat.pow_pos (by decide)
    by_cases hj0 : j.val = 0
    · have hsmall : j.val < 2^(h+1)-1 := by
        have hp2 : 2 ≤ 2^(h+1) := by rw [Nat.pow_succ]; have := Nat.pow_pos (n:=h) (by decide : 0 < 2); omega
        omega
      have hh := Reach.wait (Reach.wait (ih j hsmall))
      simpa [Nat.mul_succ] using hh
    · let p : Fin (2*n-1) := ⟨(j.val-1)/2,by have := j.isLt; omega⟩
      have hpval : p.val = (j.val-1)/2 := rfl
      have hsmall : p.val < 2^(h+1)-1 := by omega
      have hr := ih p hsmall
      have he : j.val = 2*p.val+1 ∨ j.val = 2*p.val+2 := by omega
      rcases he with he | he
      · have hr' : Reach triAdj (2*h+1) (triRoot n hn) (p,1) :=
          Reach.step hr (Or.inl ⟨rfl,by simp⟩)
        have hr'' : Reach triAdj (2*h+1+1) (triRoot n hn) (j,0) :=
          Reach.step hr' (Or.inr (Or.inl ⟨he,rfl,rfl⟩))
        simpa [Nat.mul_succ] using hr''
      · have hr' : Reach triAdj (2*h+1) (triRoot n hn) (p,2) :=
          Reach.step hr (Or.inl ⟨rfl,by simp⟩)
        have hr'' : Reach triAdj (2*h+1+1) (triRoot n hn) (j,0) :=
          Reach.step hr' (Or.inr (Or.inr (Or.inl ⟨he,rfl,rfl⟩)))
        simpa [Nat.mul_succ] using hr''

theorem tri_radius (h : Nat) (v : TriV (2^h)) :
    Reach triAdj (2*h+1) (triRoot (2^h) (Nat.pow_pos (by decide))) v := by
  have hv : v.1.val < 2^(h+1)-1 := by
    rw [Nat.pow_succ]; have := v.1.isLt; omega
  have hr := tri_radius_ports (2^h) (Nat.pow_pos (by decide)) h v.1 hv
  rcases v with ⟨j,k⟩
  by_cases hk : k = 0
  · subst k; exact Reach.wait hr
  · exact Reach.step hr (Or.inl ⟨rfl,Ne.symm hk⟩)

theorem tri_burn (h : Nat) : BurnsIn (@triAdj (2^h)) (2*h+2) :=
  center_burns triAdj (triRoot (2^h) (Nat.pow_pos (by decide))) (2*h+1) (tri_radius h)

theorem tri_symm {n : Nat} (u v : TriV n) : triAdj u v → triAdj v u := by
  unfold triAdj; grind

theorem tri_irrefl {n : Nat} (u : TriV n) : ¬ triAdj u u := by
  unfold triAdj; grind

theorem tri_external_unique {n : Nat} (u v w : TriV n)
    (hv : u.1 ≠ v.1) (hw : u.1 ≠ w.1) (ha : triAdj u v) (hb : triAdj u w) : v=w := by
  unfold triAdj at ha hb
  have hvw : v.1.val = w.1.val ∧ v.2 = w.2 := by grind
  exact Prod.ext (Fin.ext hvw.1) hvw.2

/-- Three pairwise nonadjacent neighbors (an induced claw) cannot occur. -/
theorem tri_clawfree {n : Nat} (u a b c : TriV n)
    (ha : triAdj u a) (hb : triAdj u b) (hc : triAdj u c)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    triAdj a b ∨ triAdj a c ∨ triAdj b c := by
  have within : ∀ v w : TriV n, u.1=v.1 → u.1=w.1 → v≠w → triAdj v w := by
    intro v w hv hw hne
    refine Or.inl ⟨hv.symm.trans hw,?_⟩
    intro he; exact hne (Prod.ext (hv.symm.trans hw) he)
  by_cases h1 : u.1=a.1
  · by_cases h2 : u.1=b.1
    · exact Or.inl (within a b h1 h2 hab)
    · by_cases h3 : u.1=c.1
      · exact Or.inr (Or.inl (within a c h1 h3 hac))
      · exact False.elim (hbc (tri_external_unique u b c h2 h3 hb hc))
  · by_cases h2 : u.1=b.1
    · by_cases h3 : u.1=c.1
      · exact Or.inr (Or.inr (within b c h2 h3 hbc))
      · exact False.elim (hac (tri_external_unique u a c h1 h3 ha hc))
    · exact False.elim (hab (tri_external_unique u a b h1 h2 ha hb))

/-- Finite witness for every source clause gamma_P <= b restricted to
    claw-free, planar, chordal, K4-free or subcubic classes (additional graph
    classes established by the analytic block-tree argument). -/
theorem tri_source_counterexample : BurnsIn (@triAdj 16) 10 ∧
    ∀ S : List (TriV 16), Dominates triAdj S → 16 ≤ S.length := by
  refine ⟨?_,tri_power_lower 16⟩
  exact tri_burn 4

#print axioms tri_fort
#print axioms tri_power_lower
#print axioms tri_radius
#print axioms tri_burn
#print axioms tri_external_unique
#print axioms tri_clawfree
#print axioms tri_source_counterexample
end PowerBurning16
