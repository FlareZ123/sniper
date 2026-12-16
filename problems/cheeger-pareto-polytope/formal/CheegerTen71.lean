import Std
namespace CheegerTen71
set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- All edges are explicitly listed with the smaller endpoint first.
-- Vertex 0 is universal; (1,2,3),(4,5,6),(7,8,9) are triangles;
-- (1,5,7) is the triangle of distinguished vertices.
def edges : List (Nat × Nat) := [(0,1),(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(0,8),(0,9),
  (1,2),(1,3),(1,5),(1,7),(2,3),(4,5),(4,6),(5,6),(5,7),(7,8),(7,9),(8,9)]
def card (m : Nat) : Nat := (List.range 10).countP (fun i => m.testBit i)
def cut (m : Nat) : Nat := edges.countP (fun e => m.testBit e.1 != m.testBit e.2)
def good (m : Nat) : Bool :=
  if 0 < card m ∧ card m <= 5 then decide (5 * card m <= 3 * cut m ∧ (m.testBit 0 = true → 8 <= cut m)) else true

def block (i : Nat) : Bool := (List.range 128).all (fun j => good (128*i+j))
theorem block0 : block 0 = true := by decide
theorem block1 : block 1 = true := by decide
theorem block2 : block 2 = true := by decide
theorem block3 : block 3 = true := by decide
theorem block4 : block 4 = true := by decide
theorem block5 : block 5 = true := by decide
theorem block6 : block 6 = true := by decide
theorem block7 : block 7 = true := by decide

theorem all_blocks (i : Nat) (hi : i < 8) : block i = true := by
  have h : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 := by omega
  rcases h with h|h|h|h|h|h|h|h <;> subst i
  exact block0
  exact block1
  exact block2
  exact block3
  exact block4
  exact block5
  exact block6
  exact block7

theorem all_masks (m : Nat) (hm : m < 1024) : good m = true := by
  let i := m / 128
  let j := m % 128
  have hi : i < 8 := by dsimp [i]; omega
  have hj : j ∈ List.range 128 := by rw [List.mem_range]; dsimp [j]; omega
  have h := List.all_eq_true.mp (all_blocks i hi) j hj
  have hm' : 128*i+j=m := by dsimp [i,j]; omega
  rwa [hm'] at h

theorem cut_certificate (m : Nat) (hm : m<1024) (hp : 0<card m) (hk : card m<=5) :
    5*card m<=3*cut m ∧ (m.testBit 0=true → 8<=cut m) := by
  have h := all_masks m hm
  simp only [good, ite_eq_left (And.intro hp hk), decide_eq_true_eq] at h
  exact h

theorem simple_graph : edges.Nodup ∧ edges.length=21 ∧
    ∀ e ∈ edges, e.1 < e.2 ∧ e.2 < 10 := by decide

theorem cheeger_equality : card 14=3 ∧ cut 14=5 := by decide

def tightMasks : List Nat := [15,113,897]
theorem tight_masks : ∀ m ∈ tightMasks, m<1024 ∧ card m=4 ∧ cut m=8 ∧ m.testBit 0=true := by decide

theorem cover (i : Fin 10) : ∃ m ∈ tightMasks, m.testBit i.val=true := by
  have h : i.val=0 ∨ i.val=1 ∨ i.val=2 ∨ i.val=3 ∨ i.val=4 ∨ i.val=5 ∨ i.val=6 ∨ i.val=7 ∨ i.val=8 ∨ i.val=9 := by omega
  rcases h with h|h|h|h|h|h|h|h|h|h <;> rw [h] <;> decide

theorem strict_gap : 8*3 < 5*5 := by decide

end CheegerTen71
#print axioms CheegerTen71.cut_certificate
#print axioms CheegerTen71.simple_graph
#print axioms CheegerTen71.cheeger_equality
#print axioms CheegerTen71.tight_masks
#print axioms CheegerTen71.cover
#print axioms CheegerTen71.strict_gap

namespace CheegerTen71

def vertices (m : Nat) : List Nat := (List.range 10).filter (fun i => m.testBit i)
def mass (x : Nat → Rat) (m : Nat) : Rat := ((vertices m).map x).sum
def spike (i : Nat) : Rat := if i=0 then 8 else 0

theorem tail_zero (xs : List Nat) (m : Nat) (h : 0 ∉ xs) :
    (((xs.filter (fun i => m.testBit i)).map spike).sum) = 0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have ha : a ≠ 0 := by intro e; subst a; exact h (List.mem_cons_self)
    have ht : 0 ∉ xs := by intro hx; exact h (List.mem_cons_of_mem _ hx)
    simp only [List.filter_cons]
    split
    · simp only [List.map_cons, List.sum_cons, spike, ite_eq_right ha, ih ht]
      grind
    · exact ih ht

theorem spike_mass (m : Nat) : mass spike m = if m.testBit 0 then 8 else 0 := by
  have hr : List.range 10 = 0 :: [1,2,3,4,5,6,7,8,9] := by decide
  unfold mass vertices
  rw [hr]
  rw [List.filter_cons]
  have hz := tail_zero [1,2,3,4,5,6,7,8,9] m (by decide)
  cases hb : m.testBit 0
  · simp only [Bool.false_eq_true, ite_false]
    exact hz
  · simp only [ite_true, List.map_cons, List.sum_cons, hz]
    simp only [spike, ite_true]
    grind

end CheegerTen71

namespace CheegerTen71

def feasible (x : Nat → Rat) : Prop := (∀ i < 10, 0 ≤ x i) ∧
  ∀ m < 1024, 0 < card m → card m ≤ 5 → mass x m ≤ (cut m : Rat)

theorem spike_feasible : feasible spike := by
  constructor
  · intro i hi; unfold spike; split <;> grind
  · intro m hm hp hk
    rw [spike_mass]
    cases hb : m.testBit 0
    · simp only [Bool.false_eq_true, ite_false]
      grind
    · simp only [ite_true]
      have hn := (cut_certificate m hm hp hk).2 hb
      exact (Rat.natCast_le_natCast.mpr hn)

theorem sum_mono (xs : List Nat) (a b : Nat → Rat) (h : ∀ i ∈ xs, a i ≤ b i) :
    (xs.map a).sum ≤ (xs.map b).sum := by
  induction xs with
  | nil => simp
  | cons i xs ih =>
    have hi := h i List.mem_cons_self
    have ht := ih (fun j hj => h j (List.mem_cons_of_mem _ hj))
    simp only [List.map_cons, List.sum_cons]
    grind

theorem sum_strict (xs : List Nat) (a b : Nat → Rat) (h : ∀ i ∈ xs, a i ≤ b i)
    (j : Nat) (hj : j ∈ xs) (hs : a j < b j) : (xs.map a).sum < (xs.map b).sum := by
  induction xs with
  | nil => simp at hj
  | cons i xs ih =>
    have hi := h i List.mem_cons_self
    have ht : ∀ t ∈ xs, a t ≤ b t := fun t ht => h t (List.mem_cons_of_mem _ ht)
    simp only [List.map_cons, List.sum_cons]
    rcases List.mem_cons.mp hj with he | hm
    · subst j
      have hh := sum_mono xs a b ht
      grind
    · have hh := ih ht hm
      grind

theorem member_vertices (m i : Nat) : i ∈ vertices m ↔ i < 10 ∧ m.testBit i=true := by
  simp [vertices]

theorem spike_efficient (y : Nat → Rat) (hy : feasible y)
    (hd : ∀ i < 10, spike i ≤ y i) : ∀ i < 10, y i=spike i := by
  intro i hi
  have hle := hd i hi
  by_cases hn : y i = spike i
  · exact hn
  exfalso
  have hstrict : spike i < y i := by grind
  obtain ⟨m, hm, hb⟩ := cover ⟨i, hi⟩
  obtain ⟨hm0, hc, hcut, hv⟩ := tight_masks m hm
  have hsum : mass spike m < mass y m := by
    exact sum_strict (vertices m) spike y (fun j hj => hd j ((member_vertices m j).mp hj).1)
      i ((member_vertices m i).mpr ⟨hi,hb⟩) hstrict
  have hf := hy.2 m hm0 (by omega) (by omega)
  rw [spike_mass, hv] at hsum
  rw [hcut] at hf
  grind

end CheegerTen71
#print axioms CheegerTen71.spike_feasible
#print axioms CheegerTen71.spike_efficient
