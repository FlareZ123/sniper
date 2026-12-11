import Std

set_option linter.unusedVariables false
namespace PureMatches18

-- Core of the repeated-window argument: two private-side edges force
-- every interval to have an endpoint in the shared vertex interval.
abbrev Edge := Nat × Nat
def overlaps (e f : Edge) : Prop := e.1 < f.2 ∧ f.1 < e.2
def apart (e f : Edge) : Prop := e.1 ≠ f.1 ∧ e.1 ≠ f.2 ∧ e.2 ≠ f.1 ∧ e.2 ≠ f.2

theorem endpoint_in_overlap (lo hi : Nat) (e left right : Edge)
    (ordered : e.1 < e.2) (side : e.2 ≤ hi ∨ lo ≤ e.1)
    (l : left.1 < lo) (r : hi < right.2)
    (lhi : left.2 ≤ hi) (rlo : lo ≤ right.1)
    (el : overlaps e left) (er : overlaps e right) :
    (lo ≤ e.1 ∧ e.1 ≤ hi) ∨ (lo ≤ e.2 ∧ e.2 ≤ hi) := by
  unfold overlaps at *
  omega

theorem gluing_cut (k lo hi : Nat) (edges : Fin k → Edge)
    (small : hi+1-lo < k)
    (ordered : ∀ i, (edges i).1 < (edges i).2)
    (side : ∀ i, (edges i).2 ≤ hi ∨ lo ≤ (edges i).1)
    (allOverlap : ∀ i j, overlaps (edges i) (edges j))
    (disjoint : ∀ i j, i ≠ j → apart (edges i) (edges j))
    (left : ∃ i, (edges i).1 < lo) (right : ∃ j, hi < (edges j).2) : False := by
  classical
  obtain ⟨il, hl⟩ := left
  obtain ⟨ir, hr⟩ := right
  have hli : (edges il).2 ≤ hi := by have h := side il; omega
  have hri : lo ≤ (edges ir).1 := by have h := side ir; omega
  have ex : ∀ i, ∃ v, (v = (edges i).1 ∨ v = (edges i).2) ∧ lo ≤ v ∧ v ≤ hi := by
    intro i
    rcases endpoint_in_overlap lo hi (edges i) (edges il) (edges ir) (ordered i) (side i) hl hr hli hri (allOverlap i il) (allOverlap i ir) with h | h
    · exact ⟨(edges i).1, Or.inl rfl, h⟩
    · exact ⟨(edges i).2, Or.inr rfl, h⟩
  let f : Fin k → Nat := fun i => Classical.choose (ex i) - lo
  have spec : ∀ i, (Classical.choose (ex i) = (edges i).1 ∨ Classical.choose (ex i) = (edges i).2) ∧ lo ≤ Classical.choose (ex i) ∧ Classical.choose (ex i) ≤ hi := fun i => Classical.choose_spec (ex i)
  have inject : ∀ i j, f i = f j → i = j := by
    intro i j eq
    by_cases h : i = j
    · exact h
    · have hdis := disjoint i j h
      unfold apart at hdis
      have si := spec i
      have sj := spec j
      dsimp [f] at eq
      have he : Classical.choose (ex i) = Classical.choose (ex j) := by omega
      rcases si.1 with h1 | h1 <;> rcases sj.1 with h2 | h2 <;> omega
  have nd : (List.ofFn f).Nodup := by
    rw [List.nodup_iff_eq_of_getElem_eq]
    intro i j hi hj he
    simp only [List.getElem_ofFn] at he
    exact congrArg Fin.val (inject _ _ he)
  have sub : List.ofFn f ⊆ List.range (hi+1-lo) := by
    intro x hx
    obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hx
    have hs := spec i
    apply List.mem_range.mpr
    dsimp [f]
    omega
  have bound := nd.length_le_of_subset sub
  rw [List.length_ofFn, List.length_range] at bound
  omega

-- Leading clone neighbors in the core on 2*k vertices.
def neighbor (k x : Nat) : Prop := x ≤ k-2 ∨ x = k+2

-- Rank-window form of the argument: a q-clone crossing matching would
-- have its last two clone partners at core ranks k-1,k if q>=2; otherwise
-- its sole partner is at rank k with at most one omitted core vertex.
theorem no_cross_clone (k q : Nat) (u : Nat → Nat)
    (hk : k ≥ 4) (qlo : q ≥ 1) (qhi : q < k)
    (inc : ∀ i, u i < u (i+1))
    (lo : ∀ i, i ≤ u i) (hi : ∀ i, i ≤ 2*k-q → u i ≤ i+q)
    (adj : ∀ i, k-q+1 ≤ i → i ≤ k → neighbor k (u i)) : False := by
  by_cases q1 : q=1
  · have h := adj k (by omega) (by omega)
    have l := lo k
    have r := hi k (by omega)
    unfold neighbor at h
    omega
  · have h1 := adj (k-1) (by omega) (by omega)
    have h2 := adj k (by omega) (by omega)
    have h3 := inc (k-1)
    have h4 := lo (k-1)
    have h5 := lo k
    rw [show k-1+1=k by omega] at h3
    unfold neighbor at h1 h2
    omega

-- Nested clone partners are the largest q core ranks.
theorem no_nest_clone (k q : Nat) (u : Nat → Nat)
    (hk : k ≥ 4) (qlo : q ≥ 1) (qhi : q < k)
    (inc : ∀ i, u i < u (i+1)) (lo : ∀ i, i ≤ u i)
    (adj : ∀ i, 2*k-2*q+1 ≤ i → i ≤ 2*k-q → neighbor k (u i)) : False := by
  by_cases q1 : q=1
  · have h := adj (2*k-1) (by omega) (by omega)
    have l := lo (2*k-1)
    unfold neighbor at h
    omega
  · have h1 := adj (2*k-q-1) (by omega) (by omega)
    have h2 := adj (2*k-q) (by omega) (by omega)
    have h3 := inc (2*k-q-1)
    have h4 := lo (2*k-q-1)
    have h5 := lo (2*k-q)
    rw [show 2*k-q-1+1=2*k-q by omega] at h3
    unfold neighbor at h1 h2
    omega

-- For an omitted core vertex h, the rank map of all other core vertices.
def used (h i : Nat) : Nat := if i < h then i else i+1

-- Two ordered adjacent deletions, one even-start and one odd-start, hit
-- the separated matching after one leading clone and one core omission.
theorem separated_one_clone (k a b h : Nat)
    (ha : 2 ≤ a) (hab : a+1 < b) (hb : b+1 ≤ 2*k)
    (even : a%2=0) (odd : b%2=1) :
    ∃ i, 2 ≤ i ∧ i+1 ≤ 2*k-1 ∧ i%2=0 ∧
      ((used h i = a ∧ used h (i+1)=a+1) ∨
       (used h i=b ∧ used h (i+1)=b+1)) := by
  by_cases h1 : a+1 < h
  · refine ⟨a, ha, by omega, even, Or.inl ?_⟩
    simp [used, h1, show a<h by omega]
  · refine ⟨b-1, by omega, by omega, by omega, Or.inr ?_⟩
    have h2 : ¬ b-1 < h := by omega
    have h3 : ¬ b-1+1 < h := by omega
    simp [used, h2, h3]
    omega

theorem parity_deletions (k : Nat) (hk : k ≥ 4) :
    ∃ a b, 2 ≤ a ∧ a+1 < b ∧ b+1 ≤ 2*k ∧ a%2=0 ∧ b%2=1 ∧ (a=k ∨ b=k) := by
  by_cases even : k%2=0
  · exact ⟨k,k+3,by omega,by omega,by omega,even,by omega,Or.inl rfl⟩
  · exact ⟨k-3,k,by omega,by omega,by omega,by omega,by omega,Or.inr rfl⟩

-- Exact finite certificate for k=3 clone compressions. 1..8: core 1,
-- two clones, core 2..6; the two core deletions are (1,4),(4,7).
def smallEdge (a b : Nat) : Bool :=
  if a=2 || a=3 then b=5 || b=8
  else if b=2 || b=3 then a=5 || a=8
  else !(a=1 && b=4) && !(a=4 && b=7)

-- 1..11: eight core vertices, two clones, final core vertex 11.
def largeEdge (a b : Nat) : Bool :=
  if b=9 || b=10 then a=1 || a=7
  else if a=9 || a=10 then false
  else if b=11 then a≤7
  else [(1,4),(1,5),(1,7),(1,8),(2,4),(3,4),(3,5),
        (4,5),(4,6),(4,7),(5,7),(6,7),(6,8),(7,8)].contains (a,b)

def validTriple (E : Nat → Nat → Bool) (a b c d e f : Nat) : Bool :=
  !(E a d && E b e && E c f) &&
  !(E a f && E b e && E c d) &&
  !(E a b && E c d && E e f)

def allTriples (n : Nat) (E : Nat → Nat → Bool) : Bool :=
  (List.range' 1 n).all (fun a =>
  (List.range' (a+1) (n-a)).all (fun b =>
  (List.range' (b+1) (n-b)).all (fun c =>
  (List.range' (c+1) (n-c)).all (fun d =>
  (List.range' (d+1) (n-d)).all (fun e =>
  (List.range' (e+1) (n-e)).all (fun f => validTriple E a b c d e f))))))

theorem small_certificate : allTriples 8 smallEdge = true := by decide

theorem large_certificate : allTriples 11 largeEdge = true := by decide

#print axioms gluing_cut
#print axioms no_cross_clone
#print axioms no_nest_clone
#print axioms separated_one_clone
#print axioms parity_deletions
#print axioms small_certificate
#print axioms large_certificate
end PureMatches18
