import Std

/-! Core support lemma and sample arithmetic. Full finite certificate is in Python. -/
namespace IntersectingCode
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def columns : List Nat :=
  [33,258,483,324,997,742,135,840,809,106,203,300,973,174,655,464,
   593,722,403,788,533,694,887,88,921,378,635,444,253,574,959]

def parity (x : Nat) : Nat := (List.range 10).foldl (fun p i => (p + (x / 2^i) % 2) % 2) 0

def weight (u : Nat) : Nat := (columns.map (fun v => parity (u &&& v))).sum

def pairs : List Nat :=
  ((List.range columns.length).flatMap fun i =>
    ((List.range columns.length).filter fun j => i < j).map fun j =>
      columns[i]! ^^^ columns[j]!)

theorem weight_samples : weight 1 = 16 ∧ weight 32 = 16 := by decide

def supportDisjoint {ι : Type} (x y : ι → Bool) : Prop :=
  ∀ i, ¬ (x i = true ∧ y i = true)

def xorWord {ι : Type} (x y : ι → Bool) : ι → Bool := fun i => x i ^^ y i

theorem xor_disjoint_of_inclusion {ι : Type} (x y : ι → Bool)
    (h : ∀ i, x i = true → y i = true) : supportDisjoint x (xorWord x y) := by
  intro i hi
  have hy := h i hi.1
  have hx := hi.1
  have hz := hi.2
  simp [xorWord, hx, hy] at hz

theorem support_antichain {ι : Type} (C : (ι → Bool) → Prop)
    (closed : ∀ x y, C x → C y → C (xorWord x y))
    (intersect : ∀ x y, C x → C y → x ≠ (fun _ => false) → y ≠ (fun _ => false) →
      ¬ supportDisjoint x y)
    (x y : ι → Bool) (hx : C x) (hy : C y)
    (hxn : x ≠ (fun _ => false)) (h : ∀ i, x i = true → y i = true) : x = y := by
  classical
  apply Classical.byContradiction
  intro hn
  have hxy : xorWord x y ≠ (fun _ => false) := by
    intro hzero
    apply hn
    funext i
    have hi := congrFun hzero i
    unfold xorWord at hi
    cases hxi : x i <;> cases hyi : y i <;> simp_all
  exact intersect x (xorWord x y) hx (closed x y hx hy) hxn hxy (xor_disjoint_of_inclusion x y h)

#print axioms weight_samples
#print axioms xor_disjoint_of_inclusion
#print axioms support_antichain
end IntersectingCode
