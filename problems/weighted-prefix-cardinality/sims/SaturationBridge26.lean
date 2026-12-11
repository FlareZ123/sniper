import Std

namespace SaturationBridge26

abbrev Word := List Bool
abbrev Code := Word → Prop
abbrev Factors := List Word

def Good (C : Code) (u : Factors) : Prop := ∀ w ∈ u, C w

def UD (C : Code) : Prop := ∀ u v : Factors, Good C u → Good C v → u.flatten = v.flatten → u = v

def Closed (C : Code) (R : Word → Prop) : Prop :=
  ¬ R [] ∧
  (∀ u v r, C u → C v → u ≠ v → u = v ++ r → R r) ∧
  (∀ s w t, R s → C w → (s = w ++ t ∨ w = s ++ t) → R t)

theorem good_append {C : Code} {u v : Factors} (hu : Good C u) (hv : Good C v) : Good C (u ++ v) := by
  intro w h
  simp only [List.mem_append] at h
  exact h.elim (hu w) (hv w)

theorem good_tail {C : Code} {w : Word} {u : Factors} (h : Good C (w :: u)) : Good C u := by
  intro t ht
  exact h t (List.mem_cons_of_mem _ ht)

theorem good_head {C : Code} {w : Word} {u : Factors} (h : Good C (w :: u)) : C w := by
  exact h w (by simp)

theorem head_append_nonempty {u v : Factors} (h : u ≠ []) : (u ++ v).head? = u.head? := by
  cases u with
  | nil => contradiction
  | cons _ _ => rfl

-- A closed residual cannot be consumed by two selected factor streams.
theorem closed_no_match {C : Code} {R : Word → Prop} (hR : Closed C R)
    (u v : Factors) (hu : Good C u) (hv : Good C v) (s : Word) (hs : R s) :
    s ++ u.flatten ≠ v.flatten := by
  intro eq
  cases v with
  | nil =>
    have he : s = [] := by
      have hl := congrArg List.length eq
      simp at hl
      simpa using hl.1
    exact hR.1 (he ▸ hs)
  | cons w v =>
    have hw := good_head hv
    have hv' := good_tail hv
    change s ++ u.flatten = w ++ v.flatten at eq
    rcases List.append_eq_append_iff.mp eq with ⟨t, e1, e2⟩ | ⟨t, e1, e2⟩
    · have ht := hR.2.2 s w t hs hw (Or.inr e1)
      exact closed_no_match hR v u hv' hu t ht e2.symm
    · have ht := hR.2.2 s w t hs hw (Or.inl e1)
      exact closed_no_match hR u v hu hv' t ht e2.symm
termination_by u.length + v.length

decreasing_by all_goals (simp_wf; simp_all <;> omega)

-- The elementary Sardinas-Patterson closed-set criterion.
theorem closed_implies_ud {C : Code} {R : Word → Prop} (hne : ∀ w, C w → w ≠ [])
    (hR : Closed C R) : UD C := by
  intro u
  induction u with
  | nil =>
    intro v _ hv eq
    cases v with
    | nil => rfl
    | cons w v =>
      have hw := hne w (good_head hv)
      exfalso
      apply hw
      have eq' : [] = w ++ v.flatten := eq
      have hl := congrArg List.length eq'
      simp at hl
      have hlen : w.length = 0 := by omega
      exact List.length_eq_zero_iff.mp hlen
  | cons w u ih =>
    intro v hu hv eq
    cases v with
    | nil =>
      exfalso
      apply hne w (good_head hu)
      have eq' : w ++ u.flatten = [] := eq
      have hl := congrArg List.length eq'
      simp at hl
      exact hl.1
    | cons z v =>
      change w ++ u.flatten = z ++ v.flatten at eq
      by_cases e : w = z
      · subst z
        have e2 := List.append_cancel_left eq
        exact congrArg (List.cons w) (ih v (good_tail hu) (good_tail hv) e2)
      · rcases List.append_eq_append_iff.mp eq with ⟨t, e1, e2⟩ | ⟨t, e1, e2⟩
        · have ht := hR.2.1 z w t (good_head hv) (good_head hu) (Ne.symm e) e1
          exact False.elim (closed_no_match hR v u (good_tail hv) (good_tail hu) t ht e2.symm)
        · have ht := hR.2.1 w z t (good_head hu) (good_head hv) e e1
          exact False.elim (closed_no_match hR u v (good_tail hu) (good_tail hv) t ht e2.symm)

inductive Reach (C : Code) : Word → Prop
| seed (u v r : Word) : C u → C v → u ≠ v → u = v ++ r → Reach C r
| step (s w t : Word) : Reach C s → C w → (s = w ++ t ∨ w = s ++ t) → Reach C t

-- Oriented witnesses for the actual least residual closure.
def Witness (C : Code) (r : Word) : Prop :=
  ∃ u v : Factors, Good C u ∧ Good C v ∧ u ≠ [] ∧ v ≠ [] ∧
    u.head? ≠ v.head? ∧ u.flatten = v.flatten ++ r

theorem reach_witness {C : Code} {r : Word} (h : Reach C r) : Witness C r := by
  induction h with
  | seed u v r hu hv hn eq =>
    refine ⟨[u], [v], ?_, ?_, by simp, by simp, ?_, ?_⟩
    · simpa [Good] using hu
    · simpa [Good] using hv
    · simpa using hn
    · simpa using eq
  | step s w t hs hw eq ih =>
    obtain ⟨u,v,hu,hv,un,vn,heads,es⟩ := ih
    have hsingle : Good C [w] := by simpa [Good] using hw
    have nonempty : v ++ [w] ≠ [] := by simp
    have headv := head_append_nonempty (v := [w]) vn
    rcases eq with e | e
    · refine ⟨u,v++[w],hu,good_append hv hsingle,un,nonempty,?_,?_⟩
      · rw [headv]; exact heads
      · simp [List.flatten_append, es, e, List.append_assoc]
    · refine ⟨v++[w],u,good_append hv hsingle,hu,nonempty,un,?_,?_⟩
      · rw [headv]; exact Ne.symm heads
      · simp [List.flatten_append, es, e, List.append_assoc]

theorem reach_closed {C : Code} (h : UD C) : Closed C (Reach C) := by
  refine ⟨?_,?_,?_⟩
  · intro hn
    obtain ⟨u,v,hu,hv,_,_,heads,eq⟩ := reach_witness hn
    have e : u = v := h u v hu hv (by simpa using eq)
    exact heads (congrArg List.head? e)
  · exact Reach.seed
  · exact Reach.step

-- Two-sided residual bridge. Backward comparison is given in original orientation.
theorem forward_backward_disjoint {C : Code} (h : UD C) {s : Word}
    (hf : Witness C s) (x y : Factors) (hx : Good C x) (hy : Good C y)
    (hb : x.flatten = s ++ y.flatten) : False := by
  obtain ⟨u,v,hu,hv,un,vn,heads,eq⟩ := hf
  have he : (u ++ y).flatten = (v ++ x).flatten := by
    simp [List.flatten_append, eq, hb, List.append_assoc]
  have he' := h _ _ (good_append hu hy) (good_append hv hx) he
  have hh := congrArg List.head? he'
  rw [head_append_nonempty un, head_append_nonempty vn] at hh
  exact heads hh

-- Pure runs are represented by false; selected words must contain true.
def arun : Nat → Word
| 0 => []
| n+1 => false :: arun n

theorem arun_add (m n : Nat) : arun (m+n) = arun m ++ arun n := by
  induction m with
  | zero => simp [arun]
  | succ m ih => rw [Nat.succ_add]; simp [arun, ih]

theorem arun_len (n : Nat) : (arun n).length = n := by
  induction n <;> simp [arun, *]

theorem arun_no_true (n : Nat) : true ∉ arun n := by
  induction n <;> simp [arun, *]

theorem arun_cancel (i j : Nat) (h : i ≤ j) : arun j = arun i ++ arun (j-i) := by
  rw [← arun_add, Nat.add_sub_of_le h]

-- If a long pure run is prefix-comparable with a mixed word having bounded
-- total a-count, the mixed word cannot be a prefix of that run or vice versa.
def HasB (w : Word) : Prop := true ∈ w

def ACount (w : Word) : Nat := (w.filter (· == false)).length

theorem acount_append (u v : Word) : ACount (u++v) = ACount u + ACount v := by
  simp [ACount, List.filter_append]

theorem acount_arun (n : Nat) : ACount (arun n) = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [ACount, arun] at *; omega

theorem mixed_no_long_comparison {w t : Word} {M m : Nat} (hm : M < m)
    (hb : HasB w) (ha : ACount w ≤ M) : ¬ (w = arun m ++ t ∨ arun m = w ++ t) := by
  intro e
  rcases e with e | e
  · have hc : ACount w = m + ACount t := by rw [e, acount_append, acount_arun]
    omega
  · have hmem : true ∈ arun m := by rw [e]; exact List.mem_append_left _ hb
    exact arun_no_true m hmem


-- Every actual residual is bounded in a-count by the maximum codeword rank.
theorem reach_acount {C : Code} {s : Word} {M : Nat}
    (bound : ∀ w, C w → ACount w ≤ M) (h : Reach C s) : ACount s ≤ M := by
  induction h with
  | seed u v r hu hv hn eq =>
    have hb := bound u hu
    rw [eq, acount_append] at hb
    omega
  | step s w t hs hw e ih =>
    rcases e with e | e
    · rw [e, acount_append] at ih
      omega
    · have hb := bound w hw
      rw [e, acount_append] at hb
      omega

theorem pure_of_no_true (w : Word) (h : true ∉ w) : w = arun w.length := by
  induction w with
  | nil => rfl
  | cons b w ih =>
    cases b with
    | false =>
      have hn : true ∉ w := by intro ht; exact h (List.mem_cons_of_mem _ ht)
      simp only [List.length_cons, arun]
      rw [← ih hn]
    | true => exact False.elim (h (by simp))

theorem arun_split {s t : Word} {n : Nat} (e : arun n = s ++ t) :
    s = arun s.length ∧ t = arun t.length ∧ s.length + t.length = n := by
  refine ⟨pure_of_no_true s ?_, pure_of_no_true t ?_, ?_⟩
  · intro hm
    have he : true ∈ arun n := by rw [e]; exact List.mem_append_left t hm
    exact arun_no_true n he
  · intro hm
    have he : true ∈ arun n := by rw [e]; exact List.mem_append_right s hm
    exact arun_no_true n he
  · have hl := congrArg List.length e
    simp [arun_len] at hl
    omega

-- A long marker of twice the rank is always safely adjoinable.
theorem safe_double_marker {C : Code} {M : Nat} (pos : 0 < M)
    (mixed : ∀ w, C w → HasB w) (bound : ∀ w, C w → ACount w ≤ M)
    (hu : UD C) : UD (fun w => C w ∨ w = arun (2*M)) := by
  let R : Word → Prop := fun s => Reach C s ∨ ∃ i, 0 < i ∧ i ≤ M ∧ Reach C (arun i) ∧ s = arun (2*M-i)
  have rc : Closed C (Reach C) := reach_closed hu
  apply closed_implies_ud (R := R)
  · intro w hw he
    rcases hw with hw | hw
    · have hm := mixed w hw
      rw [he] at hm
      simp [HasB] at hm
    · have hl := congrArg List.length (hw.symm.trans he)
      simp [arun_len] at hl
      omega
  · refine ⟨?_,?_,?_⟩
    · intro h
      rcases h with h | ⟨i,hi,him,hr,e⟩
      · exact rc.1 h
      · have hl := congrArg List.length e
        simp [arun_len] at hl
        omega
    · intro u v s hu hv hn eq
      rcases hu with hu | hu <;> rcases hv with hv | hv
      · exact Or.inl (Reach.seed u v s hu hv hn eq)
      · exact False.elim ((mixed_no_long_comparison (show M < 2*M by omega) (mixed u hu) (bound u hu)) (Or.inl (by simpa [hv] using eq)))
      · exact False.elim ((mixed_no_long_comparison (show M < 2*M by omega) (mixed v hv) (bound v hv)) (Or.inr (by simpa [hu] using eq)))
      · exact False.elim (hn (hu.trans hv.symm))
    · intro s w t hs hw eq
      rcases hs with hs | ⟨i,hi,him,hr,es⟩ <;> rcases hw with hw | hw
      · exact Or.inl (Reach.step s w t hs hw eq)
      · rcases eq with eq | eq
        · have hb := reach_acount bound hs
          rw [eq, hw, acount_append, acount_arun] at hb
          omega
        · rw [hw] at eq
          obtain ⟨e1,e2,e3⟩ := arun_split eq
          have hb := reach_acount bound hs
          have hp : 0 < s.length := by
            by_cases hn : 0 < s.length
            · exact hn
            · exfalso
              have he : s = [] := List.length_eq_zero_iff.mp (by omega)
              exact rc.1 (he ▸ hs)
          rw [e1, acount_arun] at hb
          exact Or.inr ⟨s.length,hp,hb,e1 ▸ hs, by rw [e2]; congr 1; omega⟩
      · by_cases h : i = M
        · have he : s = arun i := by rw [es]; congr 1; omega
          exact Or.inl (Reach.step s w t (he.symm ▸ hr) hw eq)
        · have hlt : M < 2*M-i := by omega
          rw [es] at eq
          exact False.elim ((mixed_no_long_comparison hlt (mixed w hw) (bound w hw)) (eq.elim Or.inr Or.inl))
      · rw [es,hw] at eq
        rcases eq with eq | eq
        · have hl := congrArg List.length eq
          simp [arun_len] at hl
          omega
        · have et : arun (2*M) = arun (2*M-i) ++ arun i := by
            rw [← arun_add]; congr 1; omega
          have ht : t = arun i := List.append_cancel_left (eq.symm.trans et)
          exact Or.inl (ht.symm ▸ hr)

end SaturationBridge26

#print axioms SaturationBridge26.closed_implies_ud
#print axioms SaturationBridge26.reach_witness
#print axioms SaturationBridge26.reach_closed
#print axioms SaturationBridge26.forward_backward_disjoint
#print axioms SaturationBridge26.mixed_no_long_comparison

#print axioms SaturationBridge26.safe_double_marker
