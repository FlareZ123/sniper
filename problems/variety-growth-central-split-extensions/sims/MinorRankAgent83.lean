import Std
/-! Independent verification of the ordered-duplication and normalized
    indicator lemmas in Agent59's rational free-spectrum proof.
    Lean 4.36.0-rc2, only Std. No claims of full rational-series formalization. -/
namespace MinorRankAgent83

def Strictly {n m : Nat} (p : Fin n → Fin m) : Prop :=
  ∀ i j, i < j → p i < p j

def First {X : Type} {n : Nat} (x : Fin n → X) (i : Fin n) : Prop :=
  ∀ j, j < i → x j ≠ x i

/-- f is an ordered surjection with p specifying the first occurrences
    of the index symbols. Surjectivity follows from f(p i)=i. -/
structure Ordered {n m : Nat} (f : Fin m → Fin n) (p : Fin n → Fin m) : Prop where
  strict : Strictly p
  rightInv : ∀ i, f (p i) = i
  first : ∀ j, p (f j) ≤ j

theorem strict_injective {n m : Nat} {p : Fin n → Fin m} (hp : Strictly p) :
    Function.Injective p := by
  intro i j h
  by_cases hij : i=j
  · exact hij
  · exfalso
    have hor : i<j ∨ j<i := by omega
    rcases hor with hlt|hlt
    · have h' := hp i j hlt; rw [h] at h'; omega
    · have h' := hp j i hlt; rw [h] at h'; omega

theorem strict_reflect {n m : Nat} {p : Fin n → Fin m} (hp : Strictly p)
    (i j : Fin n) (h : p i < p j) : i<j := by
  by_cases hn : i<j
  · exact hn
  · exfalso
    have hor : j<i ∨ i=j := by omega
    rcases hor with hlt|heq
    · have hh := hp j i hlt; omega
    · subst j; omega

theorem duplicate_injective {X : Type} {n m : Nat} {f : Fin m → Fin n}
    {p : Fin n → Fin m} (ho : Ordered f p) :
    Function.Injective (fun x : Fin n → X => fun j => x (f j)) := by
  intro x y he
  funext i
  have hh := congrFun he (p i)
  simpa only [ho.rightInv] using hh

/-- Every variable identification preserving all variables preserves the
    set of entries, hence the generated subalgebra in any signature. -/
theorem duplicate_range {X : Type} {n m : Nat} (x : Fin n → X)
    (f : Fin m → Fin n) (p : Fin n → Fin m) (hr : ∀ i, f (p i)=i) (a : X) :
    (∃ i, x i=a) ↔ (∃ j, x (f j)=a) := by
  constructor
  · rintro ⟨i,hi⟩; exact ⟨p i,by rwa [hr]⟩
  · rintro ⟨j,hj⟩; exact ⟨f j,hj⟩

/-- Lex order is preserved under any ordered surjection, for arbitrary
    strict alphabet relation. This is the pivot transport step. -/
theorem ordered_lex {X : Type} [LT X] {n m : Nat}
    {f : Fin m → Fin n} {p : Fin n → Fin m} (ho : Ordered f p)
    (x y : Fin n → X) (i : Fin n) (he : ∀ k, k<i → x k=y k)
    (hlt : x i<y i) :
    (∀ j, j<p i → x (f j)=y (f j)) ∧ x (f (p i)) < y (f (p i)) := by
  constructor
  · intro j hj
    apply he
    apply strict_reflect ho.strict (f j) i
    have hh := ho.first j
    omega
  · simpa only [ho.rightInv] using hlt

/-- The selected positions of an ordered duplication transport first
    occurrences of letters, not just first occurrences of indices. -/
theorem marker_transport {X : Type} {n m : Nat}
    {f : Fin m → Fin n} {p : Fin n → Fin m} (ho : Ordered f p)
    (x : Fin n → X) (i : Fin n) :
    First x i ↔ First (fun j => x (f j)) (p i) := by
  constructor
  · intro h j hj
    dsimp only
    rw [ho.rightInv]
    apply h
    apply strict_reflect ho.strict (f j) i
    have hh := ho.first j; omega
  · intro h j hj
    have hh := h (p j) (ho.strict j i hj)
    simpa only [ho.rightInv] using hh

theorem all_markers_selected {X : Type} {n m : Nat}
    {f : Fin m → Fin n} {p : Fin n → Fin m} (ho : Ordered f p)
    (x : Fin n → X) (j : Fin m) (hj : First (fun k => x (f k)) j) :
    ∃ i, p i=j := by
  refine ⟨f j,?_⟩
  have he := ho.first j
  by_cases hn : p (f j)=j
  · exact hn
  · exfalso
    have hlt : p (f j)<j := by omega
    exact hj (p (f j)) hlt (by dsimp only; rw [ho.rightInv])

/-- Every letter has a first occurrence at or before any of its
    occurrences. Used in the converse of the marker criterion. -/
theorem earlier_marker {X : Type} {m : Nat} (y : Fin m → X) (j : Fin m) :
    ∃ k, k≤j ∧ y k=y j ∧ First y k := by
  classical
  have h : ∀ v : Nat, ∀ j : Fin m, j.val=v →
      ∃ k, k≤j ∧ y k=y j ∧ First y k := by
    intro v
    induction v using Nat.strongRecOn with
    | ind v ih =>
      intro j hj
      by_cases hex : ∃ k, k<j ∧ y k=y j
      · obtain ⟨k,hkj,heq⟩ := hex
        have hv : k.val<v := by omega
        obtain ⟨l,hlk,hle,hlf⟩ := ih k.val hv k rfl
        exact ⟨l,by omega,hle.trans heq,hlf⟩
      · exact ⟨j,by omega,rfl,fun k hkj he => hex ⟨k,hkj,he⟩⟩
  exact h j.val j rfl

/-- A strictly increasing letter-preserving embedding whose image contains
    all first-letter occurrences is exactly an ordered duplication.
    This is equivalent to aligning first-occurrence types and embedding
    each segment as a subsequence (the prose proof gives that last step). -/
theorem marker_embedding_equiv {X : Type} {n m : Nat}
    (x : Fin n → X) (y : Fin m → X) :
    (∃ f p, Ordered f p ∧ ∀ j, y j=x (f j)) ↔
    (∃ p : Fin n → Fin m, Strictly p ∧ (∀ i, y (p i)=x i) ∧
          (∀ j, First y j → ∃ i, p i=j)) := by
  constructor
  · rintro ⟨f,p,ho,hy⟩
    refine ⟨p,ho.strict,?_,?_⟩
    · intro i; rw [hy,ho.rightInv]
    · intro j hj
      have hh : First (fun k => x (f k)) j := by
        intro k hk he
        exact hj k hk ((hy k).trans (he.trans (hy j).symm))
      exact all_markers_selected ho x j hh
  · rintro ⟨p,hp,hxy,hm⟩
    classical
    have cover : ∀ j, ∃ i, p i≤j ∧ x i=y j := by
      intro j
      obtain ⟨k,hkj,he,hfirst⟩ := earlier_marker y j
      obtain ⟨i,hi⟩ := hm k hfirst
      refine ⟨i,by rw [hi]; exact hkj,?_⟩
      rw [← hxy,hi,he]
    let f : Fin m → Fin n := fun j =>
      if h : ∃ i, p i=j then Classical.choose h else Classical.choose (cover j)
    have hinv : ∀ i, f (p i)=i := by
      intro i
      have he : ∃ k, p k=p i := ⟨i,rfl⟩
      dsimp [f]
      rw [dite_eq_left he]
      apply strict_injective hp
      exact Classical.choose_spec he
    have hfirst : ∀ j, p (f j)≤j := by
      intro j
      dsimp [f]
      split
      next he => rw [Classical.choose_spec he]; omega
      next hn => exact (Classical.choose_spec (cover j)).1
    have hdup : ∀ j, y j=x (f j) := by
      intro j
      dsimp [f]
      split
      next he => rw [← hxy,Classical.choose_spec he]
      next hn => exact (Classical.choose_spec (cover j)).2.symm
    exact ⟨f,p,⟨hp,hinv,hfirst⟩,hdup⟩

#print axioms ordered_lex
#print axioms duplicate_range
#print axioms marker_transport
#print axioms marker_embedding_equiv

section Indicators
open Lean.Grind AddCommMonoid
variable {R : Type} [AddCommMonoid R]

def sumList : List R → R
  | [] => 0
  | a::xs => a+sumList xs

theorem sumList_zero (xs : List R) (h : ∀ x ∈ xs, x=0) : sumList xs=0 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have ha := h a (by simp)
    have hxs : ∀ x ∈ xs, x=0 := fun x hx => h x (by simp [hx])
    simp [sumList,ha,ih hxs,add_zero]

def evaluationSum {I S : Type} (xs : List I) (c : I→S→R) (u : I→S) : R :=
  sumList (xs.map (fun i => c i (u i)))

/-- Evaluating with all but one diagonal factor at the distinguished
    identity isolates its entire normalized coefficient function. -/
theorem isolate_indicator {I S : Type} [DecidableEq I]
    (xs : List I) (hn : xs.Nodup) (c : I→S→R) (e : S)
    (hz : ∀ i, c i e=0) (i : I) (s : S) :
    evaluationSum xs c (fun j => if i=j then s else e) =
      (if i ∈ xs then c i s else 0) := by
  induction xs with
  | nil => rfl
  | cons j xs ih =>
    have hh := List.nodup_cons.mp hn
    by_cases h : i=j
    · subst j
      simp only [evaluationSum,List.map_cons,sumList] at *
      simp [hh.1,ih hh.2,add_zero]
    · simp only [evaluationSum,List.map_cons,sumList] at *
      simp [h,hz,ih hh.2,zero_add]

/-- Normalized functions of independent diagonal factors form a direct
    sum over any additive coefficient group; in particular this proves
    the linear independence of the nonidentity indicator basis. -/
theorem normalized_direct_sum {I S : Type} [DecidableEq I]
    (xs : List I) (hn : xs.Nodup) (hall : ∀ i, i ∈ xs)
    (c : I→S→R) (e : S) (hz : ∀ i, c i e=0)
    (h : ∀ u : I→S, evaluationSum xs c u=0) :
    ∀ i s, c i s=0 := by
  intro i s
  have he := h (fun j => if i=j then s else e)
  rw [isolate_indicator xs hn c e hz i s] at he
  simpa [hall i] using he

/-- Pullback of a coordinate indicator under restriction of tuples is
    exactly duplication of its index, including inactive coordinates. -/
theorem indicator_pullback {X S : Type} [DecidableEq S] {n m : Nat}
    (f : Fin m → Fin n) (x : Fin n → X) (s : S)
    (u : (Fin m→X)→S) :
    (if (fun y : Fin n→X => u (fun j => y (f j))) x = s then (1:Nat) else 0) =
    (if u (fun j => x (f j)) = s then 1 else 0) := rfl

#print axioms normalized_direct_sum
#print axioms indicator_pullback
end Indicators
end MinorRankAgent83
