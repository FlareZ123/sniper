import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ClusteredSpider

abbrev V := Fin 61
abbrev Group := Fin 5
abbrev Leg := Fin 10
abbrev Mark := Fin 11

def g (v : V) : Nat := (v.val - 1) / 12
def pos (v : V) : Nat := (v.val - 1) % 12
def depth (v : V) : Nat :=
  if v.val = 0 then 0 else if pos v < 7 then pos v + 1 else pos v - 4
def lca (v w : V) : Nat :=
  if v.val = 0 ∨ w.val = 0 ∨ g v ≠ g w then 0
  else if pos v < 2 ∨ pos w < 2 ∨ (pos v < 7 ↔ pos w < 7) then min (depth v) (depth w)
  else 2
def dist (v w : V) : Nat := depth v + depth w - 2 * lca v w

def parent (v : V) : V :=
  if v.val = 0 ∨ pos v = 0 then 0
  else if pos v = 7 then Fin.ofNat 61 (v.val - 6)
  else Fin.ofNat 61 (v.val - 1)

def Adj (x y : V) : Prop := x ≠ y ∧ (parent x = y ∨ parent y = x)

def ascend : Nat → V → V
  | 0, v => v
  | n+1, v => ascend n (parent v)

def step (x y : V) : V :=
  if lca x y = depth x then ascend (depth y - depth x - 1) y else parent x

theorem parent_depth : ∀ v : V, v ≠ 0 → depth (parent v) + 1 = depth v := by decide
theorem dist_zero : ∀ x y : V, dist x y = 0 ↔ x = y := by decide
theorem dist_self : ∀ x : V, dist x x = 0 := by decide
theorem edge_bound₁ : ∀ u v : V, dist u v ≤ 1 + dist u (parent v) := by decide
theorem edge_bound₂ : ∀ u v : V, dist u (parent v) ≤ 1 + dist u v := by decide
theorem symmetry : ∀ x y : V, dist x y = dist y x := by decide
theorem step_cert : ∀ x y : V, x ≠ y →
  x ≠ step x y ∧ (parent x = step x y ∨ parent (step x y) = x) ∧
  dist (step x y) y + 1 = dist x y := by decide

inductive WalkLen : V → V → Nat → Prop where
  | nil (x : V) : WalkLen x x 0
  | cons {x y z : V} {n : Nat} : Adj x y → WalkLen y z n → WalkLen x z (n+1)

theorem walk_lower {x y : V} {n : Nat} (w : WalkLen x y n) : dist x y ≤ n := by
  induction w with
  | nil x => simp [dist_self]
  | @cons x y z n hxy _ ih =>
    rw [symmetry x z]
    have hy : dist z y ≤ n := by simpa [symmetry z y] using ih
    rcases hxy.2 with he | he
    · have h := edge_bound₁ z x
      rw [he] at h
      omega
    · have h := edge_bound₂ z y
      rw [he] at h
      omega

theorem walk_exists (x y : V) : WalkLen x y (dist x y) := by
  by_cases h : x = y
  · subst y
    rw [dist_self]
    exact WalkLen.nil x
  · obtain ⟨hneq, hedge, hdec⟩ := step_cert x y h
    rw [← hdec]
    exact WalkLen.cons ⟨hneq, hedge⟩ (walk_exists (step x y) y)
termination_by dist x y
decreasing_by omega

theorem distance_is_shortest (x y : V) : WalkLen x y (dist x y) ∧
  ∀ n, WalkLen x y n → dist x y ≤ n := ⟨walk_exists x y, fun _ => walk_lower⟩

def goodGroup (v : V) : Option Group :=
  if v.val ≠ 0 ∧ (pos v = 0 ∨ pos v = 1 ∨ pos v = 2 ∨ pos v = 7)
  then some (Fin.ofNat 5 (g v)) else none

def mark (v : V) : Mark :=
  if v.val = 0 ∨ goodGroup v ≠ none then 0
  else Fin.ofNat 11 (2 * g v + (if pos v < 7 then 1 else 2))

def grp (k : Leg) : Group := Fin.ofNat 5 (k.val / 2)
def leaf (k : Leg) : V := Fin.ofNat 61 (1 + 12 * (k.val / 2) + (if k.val % 2 = 0 then 6 else 11))
def label (k : Leg) : Mark := k.succ

theorem good_clique : ∀ v w : V, goodGroup v ≠ none → goodGroup w ≠ none → dist v w ≤ 6 := by decide
theorem cert : ∀ (v : V) (k : Leg), dist v (leaf k) ≤ 6 → goodGroup v = some (grp k) ∨ mark v = label k := by decide
theorem good_mark : ∀ v : V, goodGroup v ≠ none → mark v = 0 := by decide

def need (i : Group) : List Mark := (List.finRange 11).filter (fun z => decide (z.val = 0 ∨ (z.val - 1) / 2 ≠ i.val))
def allLabels : List Mark := (List.finRange 10).map label
theorem need_nodup : ∀ i, (need i).Nodup := by decide
theorem need_len : ∀ i, (need i).length = 9 := by decide
theorem need_spec : ∀ (i : Group) (z : Mark), z ∈ need i → z = 0 ∨ ∃ k : Leg, z = label k ∧ grp k ≠ i := by decide
theorem all_nodup : allLabels.Nodup := by decide
theorem all_len : allLabels.length = 10 := by decide
theorem all_spec : ∀ z : Mark, z ∈ allLabels → ∃ k : Leg, z = label k := by decide

def Packing (S : List V) : Prop := ∀ v ∈ S, ∀ w ∈ S, v ≠ w → 6 < dist v w
def Dominating (S : List V) : Prop := ∀ v : V, ∃ w ∈ S, dist w v ≤ 6

theorem lower_bound (S : List V) (hp : Packing S) (hd : Dominating S) : 9 ≤ S.length := by
  by_cases hex : ∃ v ∈ S, ∃ i : Group, goodGroup v = some i
  · obtain ⟨v,hv,i,hi⟩ := hex
    have hvGood : goodGroup v ≠ none := by simp [hi]
    have hsub : need i ⊆ S.map mark := by
      intro z hz
      rcases need_spec i z hz with hzero | ⟨k,hk,hki⟩
      · rw [hzero]
        exact List.mem_map.mpr ⟨v,hv,good_mark v hvGood⟩
      · obtain ⟨w,hw,hwd⟩ := hd (leaf k)
        rcases cert w k hwd with hc | hm
        · have hwGood : goodGroup w ≠ none := by simp [hc]
          have hvw : v = w := by
            by_cases heq : v = w
            · exact heq
            · have hne := heq
              have := hp v hv w hw hne
              have := good_clique v w hvGood hwGood
              omega
          have he : some i = some (grp k) := by rw [← hi, hvw, hc]
          exact False.elim (hki (Option.some.inj he).symm)
        · exact List.mem_map.mpr ⟨w,hw,hm.trans hk.symm⟩
    have hlen := (need_nodup i).length_le_of_subset hsub
    simpa [need_len i] using hlen
  · have hsub : allLabels ⊆ S.map mark := by
      intro z hz
      obtain ⟨k,hk⟩ := all_spec z hz
      obtain ⟨w,hw,hwd⟩ := hd (leaf k)
      rcases cert w k hwd with hc | hm
      · exact False.elim (hex ⟨w,hw,grp k,hc⟩)
      · exact List.mem_map.mpr ⟨w,hw,hm.trans hk.symm⟩
    have hlen := all_nodup.length_le_of_subset hsub
    rw [all_len, List.length_map] at hlen
    omega

def witness : List V := [2,19,24,31,36,43,48,55,60]
theorem witness_len : witness.length = 9 := by decide
theorem witness_pack : Packing witness := by unfold Packing; decide
theorem witness_dom : Dominating witness := by unfold Dominating; decide

theorem exact_value : (∃ S : List V, Packing S ∧ Dominating S ∧ S.length = 9) ∧
  (∀ S : List V, Packing S → Dominating S → 9 ≤ S.length) :=
  ⟨⟨witness,witness_pack,witness_dom,witness_len⟩,lower_bound⟩

#print axioms distance_is_shortest
#print axioms exact_value
end ClusteredSpider
