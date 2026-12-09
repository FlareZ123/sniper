import ZeroBulkCore
namespace ZeroBulk
open Std

def trimSrc (es : List Edge) : List Edge :=
  let targets := HashSet.ofList (es.map Edge.dst)
  es.filter fun e => targets.contains e.src

def trimSink (es : List Edge) : List Edge :=
  let sources := HashSet.ofList (es.map Edge.src)
  es.filter fun e => sources.contains e.dst

def pruneSrc : Nat → List Edge → List Edge
  | 0, es => es
  | n+1, es =>
    let es' := trimSrc es
    if es'.length = es.length then es' else pruneSrc n es'

def graphOne : Nat → List Edge
  | 0 => initial
  | t+1 =>
    let es := extend (graphOne t)
    pruneSrc es.length es

def pruneSink : Nat → List Edge → List Edge
  | 0, es => es
  | n+1, es => trimSink (pruneSink n es)

theorem mem_trimSrc_of_right_path (w : Int → Nat) (t : Nat) (es : List Edge)
    (h : ∀ j : Int, 0 ≤ j → edgeAt w t j ∈ es) :
    ∀ j : Int, 0 ≤ j → edgeAt w t j ∈ trimSrc es := by
  intro j hj
  apply List.mem_filter.mpr
  refine ⟨h j hj, ?_⟩
  apply HashSet.contains_iff_mem.mpr
  apply HashSet.mem_ofList.mpr
  apply List.contains_iff_mem.mpr
  exact List.mem_map.mpr ⟨edgeAt w t (j+1), h (j+1) (by omega), at_adj w t j⟩

theorem mem_pruneSrc_of_right_path (w : Int → Nat) (t n : Nat) (es : List Edge)
    (h : ∀ j : Int, 0 ≤ j → edgeAt w t j ∈ es) :
    ∀ j : Int, 0 ≤ j → edgeAt w t j ∈ pruneSrc n es := by
  induction n generalizing es with
  | zero => exact h
  | succ n ih =>
    rw [pruneSrc]
    split
    · exact mem_trimSrc_of_right_path w t es h
    · exact ih (trimSrc es) (mem_trimSrc_of_right_path w t es h)

theorem right_path_in_graph (w : Int → Nat) (t : Nat)
    (h1 : ∀ j : Int, 0 ≤ j → 1 ≤ w j ∧ w j ≤ 9)
    (h2 : ∀ u ≤ t, ∀ j : Int, 0 ≤ j → digit w u j ≠ 0) :
    ∀ j : Int, 0 ≤ j → edgeAt w t j ∈ graphOne t := by
  induction t with
  | zero =>
    intro j hj
    simp only [graphOne, initial, List.mem_map, List.mem_range]
    refine ⟨w j - 1, by have := h1 j hj; omega, ?_⟩
    have he : w j - 1 + 1 = w j := by have := h1 j hj; omega
    simp [edgeAt, digit, hist, he]
  | succ t ih =>
    rw [graphOne]
    apply mem_pruneSrc_of_right_path
    intro j hj
    unfold extend
    apply List.mem_flatMap.mpr
    refine ⟨edgeAt w t j, ih (fun u hu => h2 u (by omega)) j hj, ?_⟩
    apply List.mem_filterMap.mpr
    refine ⟨carry (digit w t (j+1)), ?_, at_extend w t j (h2 (t+1) (by omega) j hj)⟩
    have := carry_le (digit w t (j+1))
    simp only [List.mem_cons]
    omega

theorem mem_pruneSink_of_right_path (w : Int → Nat) (t n : Nat) (es : List Edge)
    (h : ∀ j : Int, 0 ≤ j → edgeAt w t j ∈ es) :
    ∀ j : Int, (n : Int) ≤ j → edgeAt w t j ∈ pruneSink n es := by
  induction n with
  | zero => exact h
  | succ n ih =>
    intro j hj
    rw [pruneSink]
    apply List.mem_filter.mpr
    refine ⟨ih j (by omega), ?_⟩
    apply HashSet.contains_iff_mem.mpr
    apply HashSet.mem_ofList.mpr
    apply List.contains_iff_mem.mpr
    exact List.mem_map.mpr ⟨edgeAt w t (j-1), ih (j-1) (by omega), at_adj' w t j⟩

-- If the finite pruning certificate succeeds, every right-infinite row lies
-- in the already classified two-sided graph beyond its bounded prefix.
def tailValid (t n : Nat) : Bool :=
  let core := graph t
  (pruneSink n (graphOne t)).all fun e => core.any fun a => decide (a = e)

theorem right_tail_in_core (w : Int → Nat) (t n : Nat)
    (hv : tailValid t n = true)
    (h1 : ∀ j : Int, 0 ≤ j → 1 ≤ w j ∧ w j ≤ 9)
    (h2 : ∀ u ≤ t, ∀ j : Int, 0 ≤ j → digit w u j ≠ 0) :
    ∀ j : Int, (n : Int) ≤ j → edgeAt w t j ∈ graph t := by
  intro j hj
  have h := mem_pruneSink_of_right_path w t n (graphOne t) (right_path_in_graph w t h1 h2) j hj
  obtain ⟨a, ha, he⟩ := List.any_eq_true.mp (List.all_eq_true.mp hv _ h)
  simpa [of_decide_eq_true he] using ha

-- On the infinite suffix, the unique-next argument from ZeroBulkCore applies.
theorem right_walk_at (w : Int → Nat) (t : Nat) (es : List Edge) (J : Int)
    (hv : valid es = true) (hp : ∀ j : Int, J ≤ j → edgeAt w t j ∈ es)
    (j : Int) (hj : J ≤ j) (n : Nat) :
    walk es n (edgeAt w t j) = edgeAt w t (j+(n : Int)) := by
  induction n with
  | zero => simp [walk]
  | succ n ih =>
    rw [walk, ih]
    have hnext : next es (edgeAt w t (j+(n : Int))) = edgeAt w t (j+(n : Int)+1) := by
      apply headD_eq_of_mem_len_one (valid_at hv (hp _ (by omega))).1
      exact incoming_mem (hp _ (by omega)) (at_adj w t _)
    rw [hnext]
    congr 1 <;> omega

theorem right_periodic_tail (w : Int → Nat) (t : Nat) (J : Int) (es : List Edge)
    (hv : valid es = true) (hp : ∀ j : Int, J ≤ j → edgeAt w t j ∈ es) :
    ∃ a ∈ rotations, 0 < a.length ∧
      (∀ j : Int, J ≤ j → w (j+(a.length : Int)) = w j) ∧
      (∀ i : Nat, i < a.length → a[i]? = some (w (J+(i : Int)))) := by
  obtain ⟨a, ha, hpos, hret, hspell⟩ := (valid_at hv (hp J (by omega))).2.2
  refine ⟨a, ha, hpos, ?_, ?_⟩
  · intro j hj
    rw [right_walk_at w t es J hv hp J (by omega)] at hret
    have hs : j = J + ((j-J).toNat : Int) := by omega
    have hh := congrArg (walk es (j-J).toNat) hret
    rw [right_walk_at w t es J hv hp _ (by omega), right_walk_at w t es J hv hp _ (by omega)] at hh
    have he : J + (a.length : Int) + ((j-J).toNat : Int) = j+(a.length : Int) := by omega
    rw [he, ← hs] at hh
    exact congrArg Edge.initial hh
  · intro i hi
    rw [← hspell]
    unfold spelled
    rw [List.getElem?_map, List.getElem?_range]
    · simp only [Option.map_some, Option.some.injEq]
      rw [right_walk_at w t es J hv hp J (by omega)]
      rfl
    · exact hi

#print axioms right_path_in_graph
#print axioms right_periodic_tail
end ZeroBulk
