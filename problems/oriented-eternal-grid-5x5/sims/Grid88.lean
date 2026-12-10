import Std

namespace EternalGrid88

-- A hole set is independent if each hole has a cut separating just it.
def Indep {V C : Type} (cross : C → V → Bool) (H : List V) : Prop :=
  ∀ e ∈ H, ∃ c, cross c e = true ∧ ∀ g ∈ H, g ≠ e → cross c g = false

-- Literal one-guard move: a guard at f travels along f -> e into the hole e.
def Move {V : Type} [DecidableEq V] (arc : V → V → Bool)
    (H : List V) (e f : V) (H' : List V) : Prop :=
  e ∈ H ∧ f ∉ H ∧ arc f e = true ∧ H' = f :: H.erase e

-- A winning family consists of distinct-hole lists of fixed length and
-- has an answer to every possible attack on a hole. Closure suffices for
-- arbitrary finite play, without an assumption about the attack sequence.
def Wins {V : Type} [DecidableEq V] (arc : V → V → Bool) (k : Nat) : Prop :=
  ∃ W : List V → Prop, (∃ H, W H) ∧
    ∀ H, W H → H.Nodup ∧ H.length = k ∧
      ∀ e ∈ H, ∃ f H', Move arc H e f H' ∧ W H'

-- Cut exchange lemma, in fact valid for any binary vector representation.
theorem exchange {V C : Type} [DecidableEq V]
    (arc : V → V → Bool) (cross : C → V → Bool) (add : C → C → C)
    (hadd : ∀ c d g, cross (add c d) g = (cross c g ^^ cross d g))
    (hpred : ∀ e c, cross c e = true →
      ∃ f, f ≠ e ∧ arc f e = true ∧ cross c f = true)
    (H : List V) (hn : H.Nodup) (hi : Indep cross H) (e : V) (he : e ∈ H) :
    ∃ f H', Move arc H e f H' ∧ H'.Nodup ∧ H'.length = H.length ∧ Indep cross H' := by
  obtain ⟨c, hce, hc⟩ := hi e he
  obtain ⟨f, hfe, hfa, hcf⟩ := hpred e c hce
  have hf : f ∉ H := by
    intro h
    have := hc f h hfe
    simp_all
  let H' := f :: H.erase e
  refine ⟨f, H', ⟨he,hf,hfa,rfl⟩, ?_, ?_, ?_⟩
  · apply List.nodup_cons.mpr
    exact ⟨fun h => hf (List.mem_of_mem_erase h), hn.erase e⟩
  · have hlen := List.length_erase_of_mem he
    have hp : H.length > 0 := List.length_pos_of_mem he
    simp [H', hlen]; omega
  · intro g hg
    have hg' : g = f ∨ g ≠ e ∧ g ∈ H := by
      simpa [H', List.mem_cons, hn.mem_erase_iff] using hg
    rcases hg' with rfl | ⟨hge, hgH⟩
    · refine ⟨c,hcf,?_⟩
      intro v hv hvf
      have hv' : v ≠ e ∧ v ∈ H := hn.mem_erase_iff.mp ((List.mem_cons.mp hv).resolve_left hvf)
      exact hc v hv'.2 hv'.1
    · obtain ⟨d, hdg, hd⟩ := hi g hgH
      have hgf : g ≠ f := fun h => hf (h ▸ hgH)
      cases hdf : cross d f with
      | false =>
        refine ⟨d,hdg,?_⟩
        intro v hv hvg
        rcases List.mem_cons.mp hv with h | h
        · simpa [h] using hdf
        · exact hd v (List.mem_of_mem_erase h) hvg
      | true =>
        refine ⟨add d c, ?_, ?_⟩
        · simp [hadd,hdg,hc g hgH hge]
        · intro v hv hvg
          rcases List.mem_cons.mp hv with rfl | h
          · simp [hadd,hdf,hcf]
          · obtain ⟨hve,hvH⟩ := hn.mem_erase_iff.mp h
            simp [hadd,hd v hvH hvg,hc v hvH hve]

theorem independent_wins {V C : Type} [DecidableEq V]
    (arc : V → V → Bool) (cross : C → V → Bool) (add : C → C → C)
    (hadd : ∀ c d g, cross (add c d) g = (cross c g ^^ cross d g))
    (hpred : ∀ e c, cross c e = true →
      ∃ f, f ≠ e ∧ arc f e = true ∧ cross c f = true)
    (H : List V) (hn : H.Nodup) (hi : Indep cross H) : Wins arc H.length := by
  refine ⟨fun X => X.Nodup ∧ X.length = H.length ∧ Indep cross X,
    ⟨H,hn,rfl,hi⟩,?_⟩
  intro X ⟨hX,hl,hI⟩
  refine ⟨hX,hl,?_⟩
  intro e he
  obtain ⟨f,Y,hm,hY,hy,hi'⟩ := exchange arc cross add hadd hpred X hX hI e he
  exact ⟨f,Y,hm,hY,hy.trans hl,hi'⟩

-- Concrete grid certificate; vertices in row-major order.
abbrev V := Fin 25
abbrev Cut := BitVec 7

def arcs : List (V × V) :=
 [(0,1),(1,2),(2,3),(3,4),(6,5),(6,7),(8,7),(8,9),
  (10,11),(11,12),(13,12),(14,13),(16,15),(16,17),(18,17),(18,19),
  (21,20),(22,21),(23,22),(24,23),
  (5,0),(1,6),(7,2),(3,8),(4,9),(10,5),(11,6),(12,7),(13,8),(9,14),
  (15,10),(11,16),(12,17),(13,18),(14,19),(20,15),(21,16),(17,22),(23,18),(19,24)]

def arc (u v : V) : Bool := arcs.contains (u,v)

def adjacent (u v : V) : Bool :=
  (u.val / 5 == v.val / 5 && (u.val + 1 == v.val || v.val + 1 == u.val)) ||
  (u.val + 5 == v.val || v.val + 5 == u.val)

def Orientation (a : V → V → Bool) : Prop :=
  ∀ u v, (a u v || a v u) = adjacent u v ∧ (a u v && a v u) = false

theorem grid_orientation : Orientation arc := by unfold Orientation; decide

-- Seven multigraph vertices 0, A,...,F. Every grid vertex is one edge.
def ends : V → Nat × Nat
  | 0 | 1 | 5 => (0,1)
  | 2 | 3 | 4 => (0,2)
  | 9 | 13 | 14 => (0,3)
  | 10 | 11 | 15 => (0,4)
  | 19 | 23 | 24 => (0,5)
  | 20 | 21 | 22 => (0,6)
  | 6 => (1,4)
  | 7 => (1,2)
  | 8 => (2,3)
  | 12 => (3,4)
  | 16 => (4,6)
  | 17 => (5,6)
  | 18 => (3,5)
  | _ => (0,0)

-- Use an array-indexed predecessor path to reduce the finite check.
def paths : V → List V
  | 0 => [5] | 1 => [0] | 2 => [7,1] | 3 => [2] | 4 => [3]
  | 5 => [6,10] | 6 => [1,11] | 7 => [6,12,8] | 8 => [3,13] | 9 => [8,4]
  | 10 => [15] | 11 => [10] | 12 => [11,13] | 13 => [14] | 14 => [9]
  | 15 => [16,20] | 16 => [11,21] | 17 => [16,12,18] | 18 => [13,23] | 19 => [18,14]
  | 20 => [21] | 21 => [22] | 22 => [17,23] | 23 => [24] | 24 => [19]
  | _ => []

def cross (c : Cut) (v : V) : Bool :=
  c.getLsbD (ends v).1 ^^ c.getLsbD (ends v).2

theorem cross_add (c d : Cut) (v : V) :
    cross (c ^^^ d) v = (cross c v ^^ cross d v) := by
  simp only [cross, BitVec.getLsbD_xor]
  generalize c.getLsbD (ends v).1 = a
  generalize c.getLsbD (ends v).2 = b
  generalize d.getLsbD (ends v).1 = x
  generalize d.getLsbD (ends v).2 = y
  cases a <;> cases b <;> cases x <;> cases y <;> decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem path_checks : ∀ e : V, ∀ c : Cut, cross c e = true →
    (paths e).any (fun f => f != e && arc f e && cross c f) = true := by decide

theorem predecessors (e : V) (c : Cut) (he : cross c e = true) :
    ∃ f, f ≠ e ∧ arc f e = true ∧ cross c f = true := by
  obtain ⟨f,_,hf⟩ := List.any_eq_true.mp (path_checks e c he)
  simp only [Bool.and_eq_true, bne_iff_ne] at hf
  exact ⟨f,hf.1.1,hf.1.2,hf.2⟩

def initial : List V := [0,2,9,10,19,20]

def initialCut (e : V) : Cut := BitVec.ofNat 7 (2 ^ (ends e).2)

theorem initial_nodup : initial.Nodup := by decide

theorem initial_length : initial.length = 6 := by decide

theorem initial_checks : ∀ e : V, e ∈ initial →
    cross (initialCut e) e = true ∧
    ∀ g : V, g ∈ initial → g ≠ e → cross (initialCut e) g = false := by decide

theorem initial_indep : Indep cross initial := by
  intro e he
  exact ⟨initialCut e,initial_checks e he⟩

theorem grid_six_holes : Wins arc 6 := by
  have h := independent_wins arc cross (fun c d => c ^^^ d) cross_add predecessors
    initial initial_nodup initial_indep
  simpa [initial_length] using h

#print axioms grid_orientation
#print axioms exchange
#print axioms initial_checks
#print axioms path_checks
#print axioms grid_six_holes

end EternalGrid88
