import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace PositiveCore22

structure Graph (V : Type) where
  adj : V → V → Prop
  symm : ∀ {x y}, adj x y → adj y x
  loopless : ∀ x, ¬ adj x x

def Clique {V : Type} (G : Graph V) (s : List V) : Prop :=
  s.Nodup ∧ ∀ x ∈ s, ∀ y ∈ s, x ≠ y → G.adj x y

def KFree {V : Type} (G : Graph V) (k : Nat) : Prop :=
  ∀ s, Clique G s → s.length ≠ k

def Extension {V : Type} (G : Graph V) (s : List V) (a x : V) : Prop :=
  ∀ y ∈ s, y ≠ a → G.adj x y

theorem anchor_mem {V : Type} (G : Graph V) {s : List V} (hs : Clique G s)
    {a : V} (ha : a ∈ s) : Extension G s a a := by
  intro y hy hya
  exact hs.2 a ha y hy (Ne.symm hya)

theorem extension_disjoint {V : Type} (G : Graph V) {s : List V}
    (hs : Clique G s) (hf : KFree G (s.length+1)) {a b x : V}
    (hab : a ≠ b) (ha : Extension G s a x) (hb : Extension G s b x) : False := by
  classical
  have hall : ∀ y ∈ s, G.adj x y := by
    intro y hy
    by_cases h : y = a
    · exact hb y hy (h ▸ hab)
    · exact ha y hy h
  have hn : x ∉ s := fun hx => G.loopless x (hall x hx)
  have hc : Clique G (x::s) := by
    constructor
    · exact List.nodup_cons.mpr ⟨hn,hs.1⟩
    · intro u hu v hv huv
      rcases List.mem_cons.mp hu with hu | hu
      · subst u
        rcases List.mem_cons.mp hv with hv | hv
        · subst v; exact False.elim (huv rfl)
        · exact hall v hv
      · rcases List.mem_cons.mp hv with hv | hv
        · subst v; exact G.symm (hall u hu)
        · exact hs.2 u hu v hv huv
  exact hf (x::s) hc (by simp)

theorem extension_independent {V : Type} [DecidableEq V] (G : Graph V) {s : List V}
    (hs : Clique G s) (hf : KFree G (s.length+1)) {a x y : V}
    (ha : a ∈ s) (hx : Extension G s a x) (hy : Extension G s a y) : ¬ G.adj x y := by
  intro hxy
  let t := s.erase a
  have ht : ∀ z ∈ t, z ∈ s ∧ z ≠ a := by
    intro z hz
    constructor
    · exact List.mem_of_mem_erase hz
    · intro h
      subst z
      exact (List.Nodup.not_mem_erase hs.1) hz
  have hxt : x ∉ t := fun h => G.loopless x (hx x (ht x h).1 (ht x h).2)
  have hyt : y ∉ t := fun h => G.loopless y (hy y (ht y h).1 (ht y h).2)
  have hne : x ≠ y := by intro e; subst y; exact G.loopless x hxy
  have hc : Clique G (x::y::t) := by
    constructor
    · exact List.nodup_cons.mpr ⟨by simp [hne,hxt], List.nodup_cons.mpr ⟨hyt,hs.1.erase a⟩⟩
    · intro u hu v hv huv
      rcases List.mem_cons.mp hu with hu | hu
      · subst u
        rcases List.mem_cons.mp hv with hv | hv
        · subst v; exact False.elim (huv rfl)
        · rcases List.mem_cons.mp hv with hv | hv
          · subst v; exact hxy
          · exact hx v (ht v hv).1 (ht v hv).2
      · rcases List.mem_cons.mp hu with hu | hu
        · subst u
          rcases List.mem_cons.mp hv with hv | hv
          · subst v; exact G.symm hxy
          · rcases List.mem_cons.mp hv with hv | hv
            · subst v; exact False.elim (huv rfl)
            · exact hy v (ht v hv).1 (ht v hv).2
        · rcases List.mem_cons.mp hv with hv | hv
          · subst v; exact G.symm (hx u (ht u hu).1 (ht u hu).2)
          · rcases List.mem_cons.mp hv with hv | hv
            · subst v; exact G.symm (hy u (ht u hu).1 (ht u hu).2)
            · exact hs.2 u (ht u hu).1 v (ht v hv).1 huv
  have hlen : t.length = s.length - 1 := List.length_erase_of_mem ha
  have hp : 0 < s.length := List.length_pos_of_mem ha
  exact hf _ hc (by simp; omega)

-- If the extension classes cover the vertex set, every edge lies across classes.
theorem covered_partite {V : Type} [DecidableEq V] (G : Graph V) {s : List V}
    (hs : Clique G s) (hf : KFree G (s.length+1))
    (f : V → V) (hmem : ∀ x, f x ∈ s) (hext : ∀ x, Extension G s (f x) x)
    {x y : V} (hxy : G.adj x y) : f x ≠ f y := by
  intro h
  have hy : Extension G s (f x) y := h ▸ hext y
  exact extension_independent G hs hf (hmem x) (hext x) hy hxy

-- Integer convexity at consecutive integers 1 and 2, generalized to any a.
theorem square_lower (d : Nat) : 3*d ≤ d*d+2 := by
  cases d with
  | zero => decide
  | succ d =>
    cases d with
    | zero => decide
    | succ d =>
      simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
      omega

-- Count binary projections of the first m binary words, in colex order.
def pop (i : Nat) : Nat := ((List.range 7).filter (fun j => i.testBit j)).length
def prefixPop (m : Nat) : Nat := ((List.range m).map pop).sum

def shadow6 (m : Nat) : Nat :=
  if m ≤ 64 then 6*m-prefixPop m else 192+5*(m-64)-prefixPop (m-64)
def shadow7 (m : Nat) : Nat := 7*m-prefixPop m

theorem shadow6_small : (List.range 86).all (fun m => decide (shadow6 m ≥ 3*m)) = true := by decide
theorem shadow7_small : (List.range 86).all (fun m => decide (shadow7 m ≥ 4*m)) = true := by decide
theorem first_positive : shadow6 86 = 257 ∧ shadow7 86 = 343 := by decide

#print axioms anchor_mem
#print axioms extension_disjoint
#print axioms extension_independent
#print axioms covered_partite
#print axioms square_lower
#print axioms shadow6_small
#print axioms shadow7_small
#print axioms first_positive
end PositiveCore22
