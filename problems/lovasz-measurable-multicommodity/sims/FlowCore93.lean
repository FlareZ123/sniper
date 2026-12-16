import Std

namespace FlowCore93

/-- Finite-coordinate algebra; no analytical compactness is asserted here. -/
def Pseudo {V : Type} (d : V → V → Nat) : Prop :=
  (∀ x, d x x = 0) ∧ (∀ x y, d x y = d y x) ∧
  (∀ x y z, d x z ≤ d x y + d y z)

theorem pullback {V W : Type} (f : V → W) {d : W → W → Nat}
    (h : Pseudo d) : Pseudo (fun x y => d (f x) (f y)) := by
  exact ⟨fun x => h.1 (f x), fun x y => h.2.1 (f x) (f y),
    fun x y z => h.2.2 (f x) (f y) (f z)⟩

theorem truncate {V : Type} {d : V → V → Nat} (h : Pseudo d) (M : Nat) :
    Pseudo (fun x y => min M (d x y)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x; simp [h.1 x]
  · intro x y; simp only [h.2.1 x y]
  · intro x y z
    have ht := h.2.2 x y z
    dsimp; omega

theorem add {V : Type} {d e : V → V → Nat} (hd : Pseudo d) (he : Pseudo e) :
    Pseudo (fun x y => d x y + e x y) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x; simp [hd.1 x, he.1 x]
  · intro x y; simp only [hd.2.1 x y, he.2.1 x y]
  · intro x y z; have h₁ := hd.2.2 x y z; have h₂ := he.2.2 x y z; dsimp; omega

theorem max_closed {V : Type} {d e : V → V → Nat} (hd : Pseudo d) (he : Pseudo e) :
    Pseudo (fun x y => max (d x y) (e x y)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x; simp [hd.1 x, he.1 x]
  · intro x y; simp only [hd.2.1 x y, he.2.1 x y]
  · intro x y z; have h₁ := hd.2.2 x y z; have h₂ := he.2.2 x y z; dsimp; omega

def absDiff (a b : Int) : Nat := (a-b).natAbs

theorem absDiff_pseudo : Pseudo absDiff := by
  refine ⟨?_, ?_, ?_⟩
  · intro x; simp [absDiff]
  · intro x y; simp [absDiff]; omega
  · intro x y z; simp [absDiff]; omega

def coordMax {V : Type} (fs : List (V → Int)) (x y : V) : Nat :=
  fs.foldr (fun f n => max (absDiff (f x) (f y)) n) 0

theorem coordMax_pseudo {V : Type} (fs : List (V → Int)) : Pseudo (coordMax fs) := by
  induction fs with
  | nil => exact ⟨fun _ => rfl, fun _ _ => rfl, fun _ _ _ => Nat.zero_le _⟩
  | cons f fs ih => exact max_closed (pullback f absDiff_pseudo) ih

structure Edge (V C : Type) where
  src : V
  dst : V
  tag : C
  mass : Int

/-- Tagged signed divergence: the atom at (v,c) in the two projected marginals' difference. -/
def edgeDiv {V C : Type} [DecidableEq V] [DecidableEq C]
    (e : Edge V C) (v : V) (c : C) : Int :=
  if e.tag = c then (if e.src = v then e.mass else 0) -
    (if e.dst = v then e.mass else 0) else 0

def div {V C : Type} [DecidableEq V] [DecidableEq C]
    (es : List (Edge V C)) (v : V) (c : C) : Int :=
  (es.map (fun e => edgeDiv e v c)).sum

/-- Restricting commodity coordinates commutes exactly with divergence. -/
theorem div_restrict {V C : Type} [DecidableEq V] [DecidableEq C]
    (es : List (Edge V C)) (keep : C → Bool) (v : V) (c : C) :
    div (es.filter (fun e => keep e.tag)) v c =
      if keep c then div es v c else 0 := by
  induction es with
  | nil => simp [div]
  | cons e es ih =>
    by_cases h : e.tag = c
    · subst c
      cases hk : keep e.tag <;> simp [div, edgeDiv, hk] at * <;> omega
    · cases hk : keep c <;> cases he : keep e.tag <;>
        simp [div, edgeDiv, h, hk, he] at * <;> omega

/-- Restricting to a set whose discarded commodities have zero demand preserves all demands. -/
theorem div_restrict_preserves {V C : Type} [DecidableEq V] [DecidableEq C]
    (es : List (Edge V C)) (keep : C → Bool) (b : V → C → Int)
    (hb : ∀ v c, div es v c = b v c)
    (hz : ∀ v c, keep c = false → b v c = 0) :
    ∀ v c, div (es.filter (fun e => keep e.tag)) v c = b v c := by
  intro v c
  rw [div_restrict, hb]
  cases hc : keep c
  · simp [hz v c hc]
  · simp

/-- Commodity restriction cannot increase a nonnegative edge marginal. -/
def edgeLoad {V C : Type} [DecidableEq V] (es : List (Edge V C))
    (u v : V) : Int := (es.map (fun e => if e.src = u ∧ e.dst = v then e.mass else 0)).sum

theorem load_restrict_le {V C : Type} [DecidableEq V]
    (es : List (Edge V C)) (keep : C → Bool) (u v : V)
    (hp : ∀ e ∈ es, 0 ≤ e.mass) :
    edgeLoad (es.filter (fun e => keep e.tag)) u v ≤ edgeLoad es u v := by
  induction es with
  | nil => simp [edgeLoad]
  | cons e es ih =>
    have he := hp e (by simp)
    have hh := ih (fun f hf => hp f (by simp [hf]))
    cases hk : keep e.tag <;> simp [edgeLoad, hk] at * <;> (try split) <;> omega

/-- Directed path length and endpoint; holds even for repeated vertices. -/
def pathCost {V : Type} (d : V → V → Nat) (x : V) : List V → Nat
  | [] => 0
  | y :: ys => d x y + pathCost d y ys

def endpoint {V : Type} (x : V) : List V → V
  | [] => x
  | y :: ys => endpoint y ys

theorem path_bound {V : Type} {d : V → V → Nat} (h : Pseudo d)
    (x : V) (ys : List V) : d x (endpoint x ys) ≤ pathCost d x ys := by
  induction ys generalizing x with
  | nil => simp [endpoint, pathCost, h.1 x]
  | cons y ys ih =>
    have h₁ := h.2.2 x y (endpoint y ys)
    have h₂ := ih y
    simp only [endpoint, pathCost]; omega

#print axioms pullback
#print axioms truncate
#print axioms add
#print axioms max_closed
#print axioms absDiff_pseudo
#print axioms coordMax_pseudo
#print axioms div_restrict
#print axioms div_restrict_preserves
#print axioms load_restrict_le
#print axioms path_bound
end FlowCore93
