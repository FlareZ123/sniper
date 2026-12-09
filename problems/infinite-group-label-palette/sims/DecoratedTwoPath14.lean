import Std
namespace DecoratedTwoPath14
abbrev C := Fin 3
def f (b : C) : C := b + 1
def g (b : C) : C := b + 2
def q (b x : C) : Nat := if x = f b then 1 else if x = g b then 2 else 0
def P (d : Nat) (b x : C) : Nat := if x = b then d - 3 else q b x
def unitDiff (a b : Nat) : Prop := a + 1 = b ∨ b + 1 = a
instance (a b : Nat) : Decidable (unitDiff a b) := inferInstanceAs (Decidable (_ ∨ _))
def pairCount (a c x : C) : Nat := (if a = x then 1 else 0) + (if c = x then 1 else 0)
def inner (b a c : C) : Prop := ∃ x : C, x ≠ b ∧ unitDiff (q b x) (pairCount a c x)
instance (b a c : C) : Decidable (inner b a c) := inferInstanceAs (Decidable (∃ x : C, _))

theorem common_marker : ∀ b c : C, b ≠ c → ∃ x : C, x ≠ b ∧ x ≠ c ∧ unitDiff (q b x) (q c x) := by decide

theorem direct (d e : Nat) (b c : C) (h : b ≠ c) : ∃ x : C, unitDiff (P d b x) (P e c x) := by
  obtain ⟨x,hb,hc,hu⟩ := common_marker b c h
  exact ⟨x, by simpa [P,hb,hc] using hu⟩

theorem middle_marker : ∀ b : C, ∃ x : C, x ≠ b ∧ q b x = 2 := by decide

theorem decorated (d : Nat) (b : C) : ∃ x : C, unitDiff (P d b x) 1 := by
  obtain ⟨x,hx,hq⟩ := middle_marker b
  exact ⟨x, by simp [P,hx,hq,unitDiff]⟩

theorem leaf_marker : ∀ b : C, ∃ x : C, x ≠ b ∧ q b x = 1 := by decide
theorem bulk_leaf (d : Nat) (b : C) : ∃ x : C, unitDiff (P d b x) (if x = b then 1 else 0) := by
  obtain ⟨x,hx,hq⟩ := leaf_marker b
  exact ⟨x, by simp [P,hx,hq,unitDiff]⟩

theorem inward_two : ∀ b a : C, ∃ x y : C, x ≠ y ∧ inner b a x ∧ inner b a y := by decide
theorem inward_intersection : ∀ b c a z : C, ∃ x : C, inner b a x ∧ inner c z x := by decide

theorem inward_lift (d : Nat) (b a c : C) (h : inner b a c) : ∃ x : C, unitDiff (P d b x) (pairCount a c x) := by
  obtain ⟨x,hx,hu⟩ := h
  exact ⟨x, by simpa [P,hx] using hu⟩

def E : List (C × C) := [(0,1),(0,2),(1,2)]
-- Root bundles in E order, two endpoint pairs per bundle.
def words : Fin 8 → List (C × C)
| 0 => [(0,1),(1,0),(2,0),(2,1),(0,2),(2,1)]
| 1 => [(0,1),(0,2),(2,0),(2,1),(0,1),(0,2)]
| 2 => [(0,1),(0,2),(1,0),(2,1),(0,1),(0,2)]
| 3 => [(0,1),(0,2),(0,1),(2,0),(0,1),(0,2)]
| 4 => [(0,1),(1,0),(2,0),(2,1),(0,1),(1,2)]
| 5 => [(0,1),(0,1),(2,0),(2,1),(0,1),(0,2)]
| 6 => [(0,1),(0,1),(1,0),(2,1),(0,1),(0,2)]
| 7 => [(0,1),(0,1),(0,1),(2,0),(0,1),(0,2)]
def bundleEnds : List (C × C) := E.flatMap (fun x => [x,x])
def rootInc (mask : Fin 8) (v : C) : List C :=
  ((bundleEnds.zip (words mask)).flatMap fun ((u,w),(a,c)) =>
    (if u = v then [a] else []) ++ (if w = v then [c] else [])) ++
  ((E.zipIdx).flatMap fun ((u,w),i) =>
    if mask.val.testBit i && u == v then [w] else [])
theorem root_distinct : ∀ mask : Fin 8, ∀ e : Fin 6, ((words mask)[e.val]!).1 ≠ ((words mask)[e.val]!).2 := by decide

theorem root_quotas : ∀ mask : Fin 8, ∀ b x : C, x ≠ b → (rootInc mask b).count x = q b x := by decide

#print axioms direct
#print axioms decorated
#print axioms bulk_leaf
#print axioms inward_two
#print axioms inward_intersection
#print axioms inward_lift
#print axioms root_distinct
#print axioms root_quotas
end DecoratedTwoPath14
