import Std

namespace SupportCompletion150

abbrev Support (I : Type) := I → Bool

def complement {I : Type} (s : Support I) : Support I := fun i => !s i

def Included {I : Type} (s t : Support I) : Prop := ∀ i, s i = true → t i = true

def FullUnion {I : Type} (s t : Support I) : Prop := ∀ i, s i = true ∨ t i = true

def Downward {I : Type} (F : Support I → Prop) : Prop := ∀ s t, F s → Included t s → F t

def IntersectingZeros {I : Type} (F : Support I → Prop) : Prop := ∀ s t, F s → F t → ¬ FullUnion s t

def completion {I : Type} (F : Support I → Prop) (i : I) (s : Support I) : Prop :=
  F s ∨ (¬ F (complement s) ∧ s i = false)

@[simp] theorem complement_complement {I : Type} (s : Support I) : complement (complement s) = s := by
  funext i
  simp [complement]

theorem complement_antitone {I : Type} {s t : Support I} (h : Included s t) :
    Included (complement t) (complement s) := by
  intro i hi
  cases hs : s i <;> cases ht : t i <;> simp_all [complement, Included]

theorem union_iff_complement {I : Type} {s t : Support I} :
    FullUnion s t ↔ Included (complement t) s := by
  constructor
  · intro h i hi
    specialize h i
    cases ht : t i <;> simp_all [complement]
  · intro h i
    cases ht : t i
    · left
      exact h i (by simp [complement, ht])
    · exact Or.inr rfl

theorem complement_full {I : Type} (s : Support I) : FullUnion s (complement s) := by
  intro i
  cases h : s i <;> simp [complement, h]

theorem completion_contains {I : Type} (F : Support I → Prop) (i : I) (s : Support I) :
    F s → completion F i s := Or.inl

theorem completion_downward {I : Type} (F : Support I → Prop) (i : I) (hd : Downward F) :
    Downward (completion F i) := by
  intro s t hs hts
  rcases hs with hs | ⟨hn, hz⟩
  · exact Or.inl (hd s t hs hts)
  · right
    constructor
    · intro hc
      exact hn (hd (complement t) (complement s) hc (complement_antitone hts))
    · cases ht : t i
      · rfl
      · exact False.elim (by simpa [hz] using hts i ht)

theorem completion_valid {I : Type} (F : Support I → Prop) (i : I)
    (hd : Downward F) (hv : IntersectingZeros F) : IntersectingZeros (completion F i) := by
  intro s t hs ht hu
  rcases hs with hs | ⟨hs, hsi⟩ <;> rcases ht with ht | ⟨ht, hti⟩
  · exact hv s t hs ht hu
  · exact ht (hd s (complement t) hs (union_iff_complement.mp hu))
  · have hut : FullUnion t s := fun j => (hu j).symm
    exact hs (hd t (complement s) ht (union_iff_complement.mp hut))
  · simpa [hsi, hti] using hu i

theorem completion_exact {I : Type} (F : Support I → Prop) (i : I)
    (hd : Downward F) (hv : IntersectingZeros F) (s : Support I) :
    completion F i s ↔ ¬ completion F i (complement s) := by
  constructor
  · intro hs hc
    exact completion_valid F i hd hv s (complement s) hs hc (complement_full s)
  · intro hc
    classical
    by_cases h : F s
    · exact Or.inl h
    · have hnot : ¬ F (complement s) := fun hh => hc (Or.inl hh)
      cases hs : s i
      · exact Or.inr ⟨hnot, hs⟩
      · exfalso
        apply hc
        right
        simp [complement, hs, h]

-- A literal enumeration of all 2^n binary supports.  No finite-field or
-- dimension claims are hidden in this combinatorial completion theorem.
def prepend {n : Nat} (b : Bool) (s : Support (Fin n)) : Support (Fin (n+1)) :=
  Fin.cases b s

def allSupports : (n : Nat) → List (Support (Fin n))
  | 0 => [fun i => Fin.elim0 i]
  | n+1 => (allSupports n).map (prepend false) ++ (allSupports n).map (prepend true)

theorem complement_prepend {n : Nat} (b : Bool) (s : Support (Fin n)) :
    complement (prepend b s) = prepend (!b) (complement s) := by
  funext i
  refine Fin.cases ?_ (fun j => ?_) i <;> rfl

theorem allSupports_length (n : Nat) : (allSupports n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [allSupports, ih, Nat.pow_succ, Nat.mul_two]

theorem allSupports_mem {n : Nat} (s : Support (Fin n)) : s ∈ allSupports n := by
  induction n with
  | zero =>
    have he : s = (fun i => Fin.elim0 i) := by funext i; exact Fin.elim0 i
    simp [allSupports, he]
  | succ n ih =>
    let t : Support (Fin n) := fun j => s j.succ
    have ht : t ∈ allSupports n := ih t
    have he : s = prepend (s 0) t := by
      funext i
      refine Fin.cases ?_ (fun j => ?_) i <;> rfl
    cases h : s 0
    · apply List.mem_append.mpr
      left
      apply List.mem_map.mpr
      exact ⟨t, ht, by simpa [h] using he.symm⟩
    · apply List.mem_append.mpr
      right
      apply List.mem_map.mpr
      exact ⟨t, ht, by simpa [h] using he.symm⟩

theorem allSupports_perm_complement (n : Nat) :
    ((allSupports n).map complement).Perm (allSupports n) := by
  induction n with
  | zero =>
    have he : complement (fun i : Fin 0 => Fin.elim0 i) = (fun i => Fin.elim0 i) := by
      funext i
      exact Fin.elim0 i
    simp [allSupports, he]
  | succ n ih =>
    simp only [allSupports, List.map_append, List.map_map]
    have hfalse : complement ∘ prepend (n := n) false = prepend true ∘ complement := by
      funext s
      exact complement_prepend false s
    have htrue : complement ∘ prepend (n := n) true = prepend false ∘ complement := by
      funext s
      exact complement_prepend true s
    rw [hfalse, htrue, ← List.map_map, ← List.map_map]
    exact ((ih.map (prepend true)).append (ih.map (prepend false))).trans List.perm_append_comm

theorem allSupports_nodup (n : Nat) : (allSupports n).Nodup := by
  induction n with
  | zero => simp [allSupports]
  | succ n ih =>
    have hinj (b : Bool) : Function.Injective (prepend (n := n) b) := by
      intro s t h
      funext j
      exact congrFun h j.succ
    rw [allSupports, List.nodup_append]
    refine ⟨List.Pairwise.map (prepend false) (fun a b hn he => hn (hinj false he)) ih, List.Pairwise.map (prepend true) (fun a b hn he => hn (hinj true he)) ih, ?_⟩
    intro x hx y hy he
    obtain ⟨s, _, rfl⟩ := List.mem_map.mp hx
    obtain ⟨t, _, rfl⟩ := List.mem_map.mp hy
    have h0 := congrFun he 0
    exact Bool.noConfusion h0

noncomputable def selected {I : Type} (F : Support I → Prop) (s : Support I) : Bool :=
  @decide (F s) (Classical.propDecidable _)

theorem selected_complement {I : Type} (F : Support I → Prop) (i : I)
    (hd : Downward F) (hv : IntersectingZeros F) (s : Support I) :
    selected (completion F i) (complement s) = !selected (completion F i) s := by
  classical
  have h := completion_exact F i hd hv (complement s)
  simp only [complement_complement] at h
  simp only [selected]
  by_cases hs : completion F i s <;> simp_all

-- Exactly half of the 2^n distinct supports, without a maximality argument.
theorem completion_cardinality {n : Nat} (F : Support (Fin n) → Prop) (i : Fin n)
    (hd : Downward F) (hv : IntersectingZeros F) :
    2 * (allSupports n).countP (selected (completion F i)) = 2^n := by
  let p := selected (completion F i)
  have he : ∀ s, p (complement s) = !p s := selected_complement F i hd hv
  have hp := (allSupports_perm_complement n).countP_eq p
  rw [List.countP_map] at hp
  have hc : (allSupports n).countP (fun s => p (complement s)) =
      (allSupports n).countP (fun s => !p s) := by
    apply List.countP_congr
    intro s _
    rw [he]
  change (allSupports n).countP (fun s => p (complement s)) = (allSupports n).countP p at hp
  rw [hc] at hp
  have hlen := List.length_eq_countP_add_countP p (l := allSupports n)
  have hh := allSupports_length n
  have heq : (allSupports n).countP (fun s => decide (¬ p s)) =
      (allSupports n).countP (fun s => !p s) := by
    apply List.countP_congr
    intro s _
    cases p s <;> simp
  rw [heq] at hlen
  change 2 * (allSupports n).countP p = 2^n
  omega

-- Exact finite exceptional graph; encoded vertices 0..8 as (row,column).
def vertices : List Nat := List.range 9

def adjacent (u v : Nat) : Bool := (u/3 != v/3) && (u%3 != v%3)

def occupied (mask v : Nat) : Bool := mask.testBit v

def chosen (mask : Nat) : List Nat := vertices.filter (occupied mask)

def lonely (mask v : Nat) : Bool := (chosen mask).all (fun u => !adjacent v u)

def privateNeighbor (mask v w : Nat) : Bool :=
  !occupied mask w && adjacent v w &&
    (chosen mask).all (fun u => u == v || !adjacent u w)

def irredundant (mask : Nat) : Bool :=
  (chosen mask).all (fun v => lonely mask v || vertices.any (privateNeighbor mask v))

def bad (mask : Nat) : Bool := irredundant mask && decide ((chosen mask).length > 3)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_exception_check : (List.range 512).all (fun mask => !bad mask) = true := by decide

theorem finite_exception (mask : Nat) (h : mask < 512) (hi : irredundant mask = true) :
    (chosen mask).length ≤ 3 := by
  have hh := List.all_eq_true.mp finite_exception_check mask (List.mem_range.mpr h)
  simp [bad, hi] at hh
  exact hh

-- Literal formulation on all subsets of the nine actual grid vertices.
def vertices9 : List (Fin 9) := List.finRange 9

def adjacent9 (u v : Fin 9) : Bool := (u.val/3 != v.val/3) && (u.val%3 != v.val%3)

def chosen9 (S : Support (Fin 9)) : List (Fin 9) := vertices9.filter S

def lonely9 (S : Support (Fin 9)) (v : Fin 9) : Bool :=
  (chosen9 S).all (fun u => !adjacent9 v u)

def private9 (S : Support (Fin 9)) (v w : Fin 9) : Bool :=
  !S w && adjacent9 v w &&
    (chosen9 S).all (fun u => u == v || !adjacent9 u w)

def irredundant9 (S : Support (Fin 9)) : Bool :=
  (chosen9 S).all (fun v => lonely9 S v || vertices9.any (private9 S v))

def closedIrredundant9 (S : Support (Fin 9)) : Prop :=
  ∀ v, S v = true → ∃ w, (w = v ∨ adjacent9 v w = true) ∧
    ∀ u, S u = true → u ≠ v → w ≠ u ∧ adjacent9 u w = false

@[simp] theorem chosen9_mem (S : Support (Fin 9)) (v : Fin 9) :
    v ∈ chosen9 S ↔ S v = true := by simp [chosen9, vertices9]

theorem adjacent9_symm (u v : Fin 9) : adjacent9 u v = adjacent9 v u := by
  simp [adjacent9, bne_comm]

@[simp] theorem adjacent9_self (v : Fin 9) : adjacent9 v v = false := by simp [adjacent9]

-- Equivalence with the private closed-neighborhood definition in the source.
theorem irredundant9_iff_closed (S : Support (Fin 9)) :
    irredundant9 S = true ↔ closedIrredundant9 S := by
  constructor
  · intro h v hv
    have hb := List.all_eq_true.mp h v (chosen9_mem S v |>.mpr hv)
    rcases Bool.or_eq_true_iff.mp hb with hl | hp
    · refine ⟨v, Or.inl rfl, ?_⟩
      intro u hu hne
      refine ⟨hne.symm, ?_⟩
      have hn := List.all_eq_true.mp hl u (chosen9_mem S u |>.mpr hu)
      simpa [adjacent9_symm v u] using hn
    · obtain ⟨w, _, hw⟩ := List.any_eq_true.mp hp
      have hw' : S w = false ∧ adjacent9 v w = true ∧
          (chosen9 S).all (fun u => u == v || !adjacent9 u w) = true := by
        simpa [private9, Bool.and_eq_true, and_assoc] using hw
      refine ⟨w, Or.inr hw'.2.1, ?_⟩
      intro u hu hne
      constructor
      · intro he
        simp [he, hu] at hw'
      · have hb := List.all_eq_true.mp hw'.2.2 u (chosen9_mem S u |>.mpr hu)
        simpa [hne] using hb
  · intro h
    apply List.all_eq_true.mpr
    intro v hv
    obtain ⟨w, hw, hother⟩ := h v (chosen9_mem S v |>.mp hv)
    by_cases he : w = v
    · apply Bool.or_eq_true_iff.mpr
      left
      apply List.all_eq_true.mpr
      intro u hu
      by_cases huv : u = v
      · simp [huv]
      · have hn := (hother u (chosen9_mem S u |>.mp hu) huv).2
        simpa [he, adjacent9_symm v u] using hn
    · apply Bool.or_eq_true_iff.mpr
      right
      apply List.any_eq_true.mpr
      refine ⟨w, by simp [vertices9], ?_⟩
      have hsw : S w = false := by
        cases hsw : S w
        · rfl
        · exact False.elim ((hother w hsw he).1 rfl)
      have ha := hw.resolve_left he
      simp only [private9, hsw, ha, Bool.not_false, Bool.true_and]
      apply List.all_eq_true.mpr
      intro u hu
      by_cases huv : u = v
      · simp [huv]
      · have hn := (hother u (chosen9_mem S u |>.mp hu) huv).2
        simp [hn]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem literal_exception_check : (allSupports 9).all
    (fun S => !(irredundant9 S && decide ((chosen9 S).length > 3))) = true := by decide

theorem literal_exception (S : Support (Fin 9)) (h : closedIrredundant9 S) :
    (chosen9 S).length ≤ 3 := by
  have hi := irredundant9_iff_closed S |>.mpr h
  have hh := List.all_eq_true.mp literal_exception_check S (allSupports_mem S)
  simp [hi] at hh
  exact hh

#print axioms completion_valid
#print axioms completion_downward
#print axioms completion_exact
#print axioms completion_cardinality
#print axioms allSupports_nodup
#print axioms allSupports_mem
#print axioms finite_exception
#print axioms irredundant9_iff_closed
#print axioms literal_exception

end SupportCompletion150
