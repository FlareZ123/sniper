import Std.Tactic

set_option warningAsError true

namespace BoundedHierarchy119

structure Vertex where
  lev : Nat
  phase : Int
  deriving DecidableEq, Repr

-- At level i we consider the ordered subsequence of vertices of level >= i.
def layer (i : Nat) (w : List Vertex) : List Vertex :=
  w.filter (fun x => decide (i ≤ x.lev))

def Chain (r : Vertex → Vertex → Prop) : List Vertex → Prop
  | [] => True
  | [_] => True
  | x :: y :: xs => r x y ∧ Chain r (y :: xs)

def Join (r : Vertex → Vertex → Prop) (a b : List Vertex) : Prop :=
  ∀ x y, a.getLast? = some x → b.head? = some y → r x y

theorem chain_append (r : Vertex → Vertex → Prop) (a b : List Vertex) :
    Chain r (a ++ b) ↔ Chain r a ∧ Chain r b ∧ Join r a b := by
  induction a with
  | nil => simp [Chain, Join]
  | cons x a ih =>
    cases a with
    | nil =>
      cases b with
      | nil => simp [Chain, Join]
      | cons y ys => simp [Chain, Join, and_comm]
    | cons y ys =>
      change (r x y ∧ Chain r ((y :: ys) ++ b)) ↔ (r x y ∧ Chain r (y :: ys)) ∧ Chain r b ∧ Join r (x :: y :: ys) b
      rw [ih]
      have hj : Join r (x :: y :: ys) b ↔ Join r (y :: ys) b := by
        simp [Join, List.getLast?_cons]
      rw [hj]
      simp only [and_assoc]

-- Consecutive layer-i vertices are never both promoted. If both have exactly
-- level i, their integer phases are consecutive in the common static word.
def Rel (i : Nat) (x y : Vertex) : Prop :=
  ¬ (i < x.lev ∧ i < y.lev) ∧
  (x.lev = i → y.lev = i → y.phase = x.phase + 1)

def Valid (L : Nat) (w : List Vertex) : Prop :=
  (∀ x ∈ w, x.lev ≤ L) ∧ ∀ i, i < L → Chain (Rel i) (layer i w)

theorem empty_valid (L : Nat) : Valid L [] := by simp [Valid, layer, Chain]

theorem layer_append (i : Nat) (a b : List Vertex) :
    layer i (a ++ b) = layer i a ++ layer i b := by simp [layer]

theorem layer_mem (i : Nat) (x : Vertex) (w : List Vertex) :
    x ∈ layer i w ↔ x ∈ w ∧ i ≤ x.lev := by simp [layer]

theorem valid_factor (L : Nat) (a w b : List Vertex) (h : Valid L (a ++ w ++ b)) :
    Valid L w := by
  constructor
  · intro x hx
    exact h.1 x (by simp [hx])
  · intro i hi
    have hc := h.2 i hi
    rw [layer_append, layer_append, chain_append, chain_append] at hc
    exact hc.1.2.1

-- The two neighboring vertices of the prospective gap at layer i.
def low (i : Nat) : Option Vertex → Prop
  | none => False
  | some x => x.lev = i

def bothLow (i : Nat) (a b : List Vertex) : Prop :=
  low i (layer i a).getLast? ∧ low i (layer i b).head?

-- Promote iff both neighbors have exactly the current level. Stop at L.
theorem choose_level (L : Nat) (a b : List Vertex) :
    ∃ k, k ≤ L ∧ (∀ i, i < k → bothLow i a b) ∧ (k = L ∨ ¬ bothLow k a b) := by
  induction L with
  | zero => exact ⟨0, by omega, by omega, Or.inl rfl⟩
  | succ L ih =>
    obtain ⟨k, hk, hp, hs⟩ := ih
    by_cases h : bothLow k a b
    · have hkl : k = L := hs.resolve_right (by simpa using h)
      subst k
      refine ⟨L+1, by omega, ?_, Or.inl rfl⟩
      intro i hi
      by_cases he : i = L
      · simpa [he] using h
      · exact hp i (by omega)
    · exact ⟨k, by omega, hp, Or.inr h⟩

-- At the stopping level at most one neighbor is low, so extend that run by
-- one phase, or start a fresh run at phase zero.
theorem choose_phase (i : Nat) (a b : Option Vertex)
    (h : ¬ (low i a ∧ low i b)) :
    ∃ z : Int,
      (∀ x, a = some x → x.lev = i → z = x.phase + 1) ∧
      (∀ y, b = some y → y.lev = i → y.phase = z + 1) := by
  cases a with
  | none =>
    cases b with
    | none => exact ⟨0, by simp, by simp⟩
    | some y => exact ⟨y.phase - 1, by simp, by intro x e _; cases e; omega⟩
  | some x =>
    by_cases hx : x.lev = i
    · refine ⟨x.phase + 1, by intro y e _; cases e; rfl, ?_⟩
      intro y hy hl
      exact False.elim (h ⟨hx, by simp [low, hy, hl]⟩)
    · cases b with
      | none => exact ⟨0, by intro y e hy; cases e; contradiction, by simp⟩
      | some y => exact ⟨y.phase - 1, by intro t e ht; cases e; contradiction,
                           by intro t e _; cases e; omega⟩

theorem neighbor_rel_promote (i k : Nat) (z : Int) (a b : List Vertex)
    (hk : i < k) (h : bothLow i a b) :
    Join (Rel i) (layer i a) [⟨k,z⟩] ∧
    Join (Rel i) [⟨k,z⟩] (layer i b) := by
  constructor
  · intro x y hx hy
    simp at hy
    subst y
    have hl := h.1
    rw [hx] at hl
    have hl' : x.lev = i := hl
    simp [Rel, hl', Nat.ne_of_gt hk, hk]
  · intro x y hx hy
    simp at hx
    subst x
    have hl := h.2
    rw [hy] at hl
    have hl' : y.lev = i := hl
    simp [Rel, hl', Nat.ne_of_gt hk, hk]

theorem neighbor_rel_stop (i : Nat) (a b : List Vertex) (z : Int)
    (hl : ∀ x, (layer i a).getLast? = some x → x.lev = i → z = x.phase + 1)
    (hr : ∀ y, (layer i b).head? = some y → y.lev = i → y.phase = z + 1) :
    Join (Rel i) (layer i a) [⟨i,z⟩] ∧
    Join (Rel i) [⟨i,z⟩] (layer i b) := by
  constructor
  · intro x y hx hy
    simp at hy
    subst y
    simpa [Rel] using hl x hx
  · intro x y hx hy
    simp at hx
    subst x
    simpa [Rel] using hr y hy

theorem chain_insert (r : Vertex → Vertex → Prop) (a b : List Vertex) (x : Vertex)
    (ha : Chain r a) (hb : Chain r b)
    (hleft : Join r a [x]) (hright : Join r [x] b) :
    Chain r (a ++ [x] ++ b) := by
  rw [chain_append, chain_append]
  refine ⟨⟨ha, by simp [Chain], hleft⟩, hb, ?_⟩
  intro u v hu hv
  apply hright u v
  · simpa [List.getLast?_append] using hu
  · exact hv

-- This is the online insertion step: the old state and both sides of any
-- adversarially chosen gap are fixed before the new level/phase is assigned.
theorem strategy_step (L : Nat) (a b : List Vertex) (h : Valid L (a ++ b)) :
    ∃ x : Vertex, Valid L (a ++ [x] ++ b) := by
  obtain ⟨k, hk, hp, hs⟩ := choose_level L a b
  have hz : ∃ z : Int, k < L →
      Join (Rel k) (layer k a) [⟨k,z⟩] ∧ Join (Rel k) [⟨k,z⟩] (layer k b) := by
    by_cases he : k = L
    · exact ⟨0, by omega⟩
    · have hn := hs.resolve_left he
      obtain ⟨z, hl, hr⟩ := choose_phase k (layer k a).getLast? (layer k b).head? hn
      exact ⟨z, fun _ => neighbor_rel_stop k a b z hl hr⟩
  obtain ⟨z, hz⟩ := hz
  refine ⟨⟨k,z⟩, ?_⟩
  constructor
  · intro x hx
    simp only [List.mem_append, List.mem_singleton] at hx
    rcases hx with (ha | he) | hb
    · exact h.1 x (by simp [ha])
    · simpa [he] using hk
    · exact h.1 x (by simp [hb])
  · intro i hi
    have hc := h.2 i hi
    rw [layer_append, chain_append] at hc
    rw [layer_append, layer_append]
    by_cases hik : i ≤ k
    · have hsingle : layer i [⟨k,z⟩] = [⟨k,z⟩] := by simp [layer, hik]
      rw [hsingle]
      have hj : Join (Rel i) (layer i a) [⟨k,z⟩] ∧
          Join (Rel i) [⟨k,z⟩] (layer i b) := by
        by_cases he : i = k
        · subst i; exact hz hi
        · have hlt : i < k := by omega
          exact neighbor_rel_promote i k z a b hlt (hp i hlt)
      exact chain_insert _ _ _ _ hc.1 hc.2.1 hj.1 hj.2
    · have hsingle : layer i [⟨k,z⟩] = [] := by simp [layer, hik]
      rw [hsingle, List.append_nil, chain_append]
      exact hc

-- The high-level subsequence has no adjacent high vertices before thinning.
-- Head bonus makes the induction exact even when the head is high.
def headBonus (i : Nat) : List Vertex → Nat
  | [] => 0
  | x :: _ => if i < x.lev then 1 else 0

theorem thinning_head (i : Nat) (w : List Vertex) (h : Chain (Rel i) w) :
    2 * (layer (i+1) w).length ≤ w.length + headBonus i w := by
  induction w with
  | nil => simp [layer, headBonus]
  | cons x xs ih =>
    cases xs with
    | nil =>
      by_cases hx : i < x.lev
      · have hx' : i+1 ≤ x.lev := by omega
        simp [layer, headBonus, hx, hx']
      · have hx' : ¬ i+1 ≤ x.lev := by omega
        simp [layer, headBonus, hx, hx']
    | cons y ys =>
      have hxy : Rel i x y := h.1
      have ht := ih h.2
      by_cases hx : i < x.lev
      · have hy : ¬ i < y.lev := fun he => hxy.1 ⟨hx,he⟩
        have hx' : i+1 ≤ x.lev := by omega
        simp [headBonus, hy] at ht
        simp [layer, headBonus, hx, hx'] at *
        omega
      · have hx' : ¬ i+1 ≤ x.lev := by omega
        have hb : headBonus i (y :: ys) ≤ 1 := by
          simp [headBonus]; split <;> omega
        simp [layer, headBonus, hx, hx']
        simp [layer] at ht
        omega

theorem layer_nested (i : Nat) (w : List Vertex) :
    layer (i+1) (layer i w) = layer (i+1) w := by
  simp only [layer, List.filter_filter]
  apply List.filter_congr
  intro x _
  by_cases hx : i+1 ≤ x.lev
  · have hi : i ≤ x.lev := by omega
    simp [hx, hi]
  · simp [hx]

theorem thinning (L i : Nat) (w : List Vertex) (h : Valid L w) (hi : i < L) :
    2 * (layer (i+1) w).length ≤ (layer i w).length + 1 := by
  have ht := thinning_head i (layer i w) (h.2 i hi)
  rw [layer_nested] at ht
  have hb : headBonus i (layer i w) ≤ 1 := by
    cases layer i w with
    | nil => simp [headBonus]
    | cons x xs => simp [headBonus]; split <;> omega
  omega

theorem layer_zero (w : List Vertex) : layer 0 w = w := by simp [layer]

-- A factor of length <= 2^L contains at most one top-level vertex.
theorem layer_spacing (L i : Nat) (w : List Vertex) (h : Valid L w) (hi : i ≤ L) :
    2^i * ((layer i w).length - 1) ≤ w.length - 1 := by
  induction i with
  | zero => simp [layer_zero]
  | succ i ih =>
    have ht := thinning L i w h (by omega)
    have hs : 2 * ((layer (i+1) w).length - 1) ≤ (layer i w).length - 1 := by omega
    have hm := Nat.mul_le_mul_left (2^i) hs
    rw [← Nat.mul_assoc, ← Nat.pow_succ] at hm
    exact Nat.le_trans hm (ih (by omega))

theorem top_unique (L : Nat) (w : List Vertex) (h : Valid L w)
    (hlen : w.length ≤ 2^L) : (layer L w).length ≤ 1 := by
  have hs := layer_spacing L L w h (by omega)
  apply Classical.byContradiction
  intro hn
  have h1 : 1 ≤ (layer L w).length - 1 := by omega
  have hm := Nat.mul_le_mul_left (2^L) h1
  have hp : 0 < 2^L := Nat.pow_pos (by decide)
  simp at hm
  omega

-- A static two-sided word, or a periodic word satisfying the finite cap, is
-- a parameter of the reduction. No axiom about Keranen is inserted here.
def segment (f : Int → α) (z : Int) : Nat → List α
  | 0 => []
  | n+1 => f z :: segment f (z+1) n

theorem segment_length (f : Int → α) (z : Int) (n : Nat) :
    (segment f z n).length = n := by
  induction n generalizing z with
  | zero => rfl
  | succ n ih => simp [segment, ih]

theorem segment_append (f : Int → α) (z : Int) (m n : Nat) :
    segment f z (m+n) = segment f z m ++ segment f (z+(m : Int)) n := by
  induction m generalizing z with
  | zero => simp [segment]
  | succ m ih =>
    have he : m+1+n = (m+n)+1 := by omega
    rw [he]
    simp only [segment, List.cons_append]
    rw [ih]
    have hz : z+1+(m : Int) = z+((m+1 : Nat) : Int) := by omega
    rw [hz]

theorem phase_segment_cons (f : Int → α) (i : Nat) (x : Vertex) (xs : List Vertex)
    (hlev : ∀ v ∈ x :: xs, v.lev = i) (hc : Chain (Rel i) (x :: xs)) :
    (x :: xs).map (fun v => f v.phase) = segment f x.phase (xs.length+1) := by
  induction xs generalizing x with
  | nil => simp [segment]
  | cons y ys ih =>
    have hxy : Rel i x y := hc.1
    have hx : x.lev = i := hlev x (by simp)
    have hy : y.lev = i := hlev y (by simp)
    have hp := hxy.2 hx hy
    have ht := ih y (fun v hv => hlev v (by simp [hv])) hc.2
    change f x.phase :: (y :: ys).map (fun v => f v.phase) = f x.phase :: segment f (x.phase+1) (ys.length+1)
    rw [← hp]
    exact congrArg (List.cons (f x.phase)) ht

theorem phase_segment (f : Int → α) (i : Nat) (w : List Vertex)
    (hlev : ∀ v ∈ w, v.lev = i) (hc : Chain (Rel i) w) :
    ∃ z, w.map (fun v => f v.phase) = segment f z w.length := by
  cases w with
  | nil => exact ⟨0, rfl⟩
  | cons x xs => exact ⟨x.phase, phase_segment_cons f i x xs hlev hc⟩

-- The first coordinate is the level palette. Every top-level vertex uses
-- a single fixed color, independent of its phase.
def color (L : Nat) (f : Int → α) (x : Vertex) : Nat × α :=
  (x.lev, if x.lev = L then f 0 else f x.phase)

def StaticSafe (N : Nat) (f : Int → α) : Prop :=
  ∀ z : Int, ∀ n : Nat, 0 < n → 2*n ≤ N →
    ¬ (segment f z n).Perm (segment f (z+(n : Int)) n)

theorem max_level (w : List Vertex) (hne : w ≠ []) :
    ∃ i : Nat, (∃ x ∈ w, x.lev = i) ∧ (∀ x ∈ w, x.lev ≤ i) := by
  cases he : (w.map Vertex.lev).max? with
  | none =>
    have hn := List.max?_eq_none_iff.mp he
    exact False.elim (hne (List.map_eq_nil_iff.mp hn))
  | some i =>
    obtain ⟨hm,hu⟩ := List.max?_eq_some_iff.mp he
    refine ⟨i, List.mem_map.mp hm, ?_⟩
    intro x hx
    exact hu x.lev (List.mem_map.mpr ⟨x,hx,rfl⟩)

theorem map_layer_perm (L i : Nat) (f : Int → α) (u v : List Vertex)
    (h : (u.map (color L f)).Perm (v.map (color L f))) :
    ((layer i u).map (color L f)).Perm ((layer i v).map (color L f)) := by
  have hp := h.filter (fun c => decide (i ≤ c.1))
  have he (w : List Vertex) : ((w.map (color L f)).filter (fun c => decide (i ≤ c.1))) = (layer i w).map (color L f) := by
    rw [List.filter_map]
    rfl
  rw [he u, he v] at hp
  exact hp

theorem layer_symbols_perm (L i : Nat) (f : Int → α) (u v : List Vertex)
    (hi : i < L) (hu : ∀ x ∈ layer i u, x.lev = i)
    (hv : ∀ x ∈ layer i v, x.lev = i)
    (h : (u.map (color L f)).Perm (v.map (color L f))) :
    ((layer i u).map (fun x => f x.phase)).Perm ((layer i v).map (fun x => f x.phase)) := by
  have hp := (map_layer_perm L i f u v h).map Prod.snd
  rw [List.map_map, List.map_map] at hp
  have he (w : List Vertex) (hw : ∀ x ∈ layer i w, x.lev = i) :
      (layer i w).map (Prod.snd ∘ color L f) = (layer i w).map (fun x => f x.phase) := by
    apply List.map_congr_left
    intro x hx
    simp [color, hw x hx, Nat.ne_of_lt hi]
  rw [he u hu, he v hv] at hp
  exact hp

-- The two adjacent halves are underlying vertices, and equality of their
-- visible letter multiplicities is List.Perm of their color projections.
theorem valid_no_short_square (L N : Nat) (f : Int → α) (hf : StaticSafe N f)
    (hN : N ≤ 2^L) (u v : List Vertex) (h : Valid L (u ++ v))
    (hlen : (u ++ v).length ≤ N) (hne : u ≠ []) :
    ¬ (u.map (color L f)).Perm (v.map (color L f)) := by
  intro hp
  have hne' : u ++ v ≠ [] := by simp [hne]
  obtain ⟨i, ⟨x,hx,hxi⟩, hmax⟩ := max_level (u ++ v) hne'
  have hiL : i ≤ L := by simpa [hxi] using h.1 x hx
  have hlx : x ∈ layer i (u ++ v) := (layer_mem i x _).mpr ⟨hx, by omega⟩
  have hpos : 0 < (layer i (u ++ v)).length := List.length_pos_iff.mpr (List.ne_nil_of_mem hlx)
  have hlp := (map_layer_perm L i f u v hp).length_eq
  simp only [List.length_map] at hlp
  rw [layer_append, List.length_append] at hpos
  have hup : 0 < (layer i u).length := by omega
  by_cases hi : i = L
  · rw [hi] at hpos hlp hup
    have ht := top_unique L (u ++ v) h (Nat.le_trans hlen hN)
    rw [layer_append, List.length_append] at ht
    omega
  · have hlt : i < L := by omega
    have heq : ∀ y ∈ layer i (u ++ v), y.lev = i := by
      intro y hy
      obtain ⟨hyw,hiy⟩ := (layer_mem i y _).mp hy
      have hmy := hmax y hyw
      omega
    have hc := h.2 i hlt
    obtain ⟨z,hz⟩ := phase_segment f i (layer i (u ++ v)) heq hc
    rw [layer_append, List.map_append, List.length_append, segment_append] at hz
    have hparts := List.append_inj hz (by simp [segment_length])
    have hu : ∀ y ∈ layer i u, y.lev = i := by
      intro y hy
      exact heq y (by rw [layer_append]; simp [hy])
    have hv : ∀ y ∈ layer i v, y.lev = i := by
      intro y hy
      exact heq y (by rw [layer_append]; simp [hy])
    have hperm := layer_symbols_perm L i f u v hlt hu hv hp
    rw [hparts.1, hparts.2, ← hlp] at hperm
    have hleu := List.length_filter_le (fun x : Vertex => decide (i ≤ x.lev)) u
    have hlev := List.length_filter_le (fun x : Vertex => decide (i ≤ x.lev)) v
    change (layer i u).length ≤ u.length at hleu
    change (layer i v).length ≤ v.length at hlev
    simp only [List.length_append] at hlen
    exact hf z (layer i u).length hup (by omega) hperm

-- Exact factor model: arbitrary outside context can be removed, because
-- the validity invariants restrict to every contiguous factor.
theorem valid_avoids (L N : Nat) (f : Int → α) (hf : StaticSafe N f)
    (hN : N ≤ 2^L) (a u v b : List Vertex) (h : Valid L (a ++ u ++ v ++ b))
    (hlen : (u ++ v).length ≤ N) (hne : u ≠ []) :
    ¬ (u.map (color L f)).Perm (v.map (color L f)) := by
  apply valid_no_short_square L N f hf hN u v _ hlen hne
  apply valid_factor L a (u ++ v) b
  simpa [List.append_assoc] using h

-- The factor model below uses only the visible word. Every decomposition of
-- the color list lifts to the same contiguous decomposition of the vertices.
def BoundedBad (N : Nat) (w : List (Nat × α)) : Prop :=
  ∃ a u v b, w = a ++ u ++ v ++ b ∧ u ≠ [] ∧
    u.length + v.length ≤ N ∧ u.Perm v

theorem color_word_avoids (L N : Nat) (f : Int → α) (hf : StaticSafe N f)
    (hN : N ≤ 2^L) (w : List Vertex) (h : Valid L w) :
    ¬ BoundedBad N (w.map (color L f)) := by
  intro hb
  obtain ⟨a,u,v,b,he,hne,hlen,hp⟩ := hb
  obtain ⟨auv,b',hw,hauv,hb'⟩ := List.map_eq_append_iff.mp he
  obtain ⟨au,v',hauv',hau,hv'⟩ := List.map_eq_append_iff.mp hauv
  obtain ⟨a',u',hau',ha',hu'⟩ := List.map_eq_append_iff.mp hau
  rw [hauv',hau'] at hw
  rw [hw] at h
  have hne' : u' ≠ [] := by
    intro hu
    apply hne
    simpa [hu] using hu'.symm
  have hlen' : (u' ++ v').length ≤ N := by
    have hu := congrArg List.length hu'
    have hv := congrArg List.length hv'
    simp at hu hv ⊢
    omega
  apply valid_avoids L N f hf hN a' u' v' b' h hlen' hne'
  rwa [hu',hv']

-- A finite palette of size exactly 4L+1 contains every legal visible color.
def palette (L : Nat) (f : Int → Fin 4) : List (Nat × Fin 4) :=
  (List.range L).flatMap (fun i => (List.finRange 4).map (fun c => (i,c))) ++ [(L,f 0)]

theorem palette_length (L : Nat) (f : Int → Fin 4) :
    (palette L f).length = 4*L+1 := by
  induction L with
  | zero => simp [palette]
  | succ L ih =>
    simp [palette, List.range_succ, List.flatMap_append] at ih ⊢
    omega

theorem color_in_palette (L : Nat) (f : Int → Fin 4) (x : Vertex)
    (h : x.lev ≤ L) : color L f x ∈ palette L f := by
  by_cases he : x.lev = L
  · simp [color, palette, he]
  · have hl : x.lev < L := by omega
    simp only [color, he, ite_false, palette, List.mem_append]
    left
    apply List.mem_flatMap.mpr
    exact ⟨x.lev, List.mem_range.mpr hl, List.mem_map.mpr ⟨f x.phase, List.mem_finRange _, rfl⟩⟩

-- Inductive winning strategy: every adversarial gap admits one new vertex,
-- its visible color is in the finite palette, the entire resulting visible
-- word is safe, and the same invariant is available for the next move.
theorem bounded_strategy_step (L N : Nat) (f : Int → Fin 4)
    (hf : StaticSafe N f) (hN : N ≤ 2^L) (a b : List Vertex)
    (h : Valid L (a ++ b)) :
    ∃ x : Vertex, Valid L (a ++ [x] ++ b) ∧
      color L f x ∈ palette L f ∧
      ¬ BoundedBad N ((a ++ [x] ++ b).map (color L f)) := by
  obtain ⟨x,hx⟩ := strategy_step L a b h
  exact ⟨x,hx,color_in_palette L f x (hx.1 x (by simp)),
    color_word_avoids L N f hf hN _ hx⟩

#print axioms color_word_avoids
#print axioms palette_length
#print axioms bounded_strategy_step

#print axioms strategy_step
#print axioms thinning
#print axioms layer_spacing
#print axioms top_unique
#print axioms phase_segment
#print axioms valid_no_short_square
#print axioms valid_avoids

end BoundedHierarchy119
