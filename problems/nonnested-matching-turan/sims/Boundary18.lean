import Std

set_option linter.unusedVariables false
set_option linter.unnecessarySimpa false

namespace Boundary18

abbrev Edge := Nat × Nat

def block (p q : Nat) (e : Edge) : Prop :=
  2*p < e.1 ∧ e.1 ≤ p+q ∧ e.2 = e.1 + (q-p)

def inside (p q : Nat) (e : Edge) : Prop :=
  2*p < e.1 ∧ e.1 < e.2 ∧ e.2 ≤ 2*q ∧ e.2-e.1 ≤ q-p

def hits (c : Nat → Bool) (bad : Edge → Prop) : Prop :=
  ∀ p q, p < q → c p = true → c q = false → ∃ e, bad e ∧ block p q e

theorem block_inside (h : p < q) (b : block p q e) : inside p q e := by
  unfold block at b
  unfold inside
  omega

theorem inside_extend (h₁ : p ≤ p') (h₂ : q' ≤ q) (h : inside p' q' e) :
    inside p q e := by
  unfold inside at *
  omega

theorem nodup_ofFn_inj {α : Type} {n : Nat} {f : Fin n → α}
    (inj : ∀ i j, f i = f j → i = j) : (List.ofFn f).Nodup := by
  rw [List.nodup_iff_eq_of_getElem_eq]
  intro i j hi hj he
  simp only [List.getElem_ofFn] at he
  exact congrArg Fin.val (inj _ _ he)

-- Extra witnesses on the right, with a shorter induction interval on the left.
def rightType (c : Nat → Bool) (bad : Edge → Prop) (p m q j : Nat) (e : Edge) : Prop :=
  bad e ∧ (if c j = false then block p j e else block j q e)

theorem right_exists (c : Nat → Bool) (bad : Edge → Prop)
    (H : hits c bad) (hp : c p = true) (hq : c q = false)
    (pm : p ≤ m) (mj : m < j) (jq : j ≤ q) :
    ∃ e, rightType c bad p m q j e := by
  by_cases hj : c j = false
  · obtain ⟨e, he, hb⟩ := H p j (by omega) hp hj
    exact ⟨e, he, by simp [hj, hb]⟩
  · have hjt : c j = true := by cases h : c j <;> simp_all
    have jql : j < q := by
      by_cases h : j = q
      · simp_all
      · omega
    obtain ⟨e, he, hb⟩ := H j q jql hjt hq
    exact ⟨e, he, by simp [hj, hb]⟩

theorem right_inj (c : Nat → Bool) (bad : Edge → Prop)
    (pm : p ≤ m) (mj : m < j) (ml : m < l) (jq : j ≤ q) (lq : l ≤ q)
    (bal : q-m ≤ m-p+1) (hj : rightType c bad p m q j e)
    (hl : rightType c bad p m q l e) : j = l := by
  unfold rightType at hj hl
  by_cases jc : c j = false <;> by_cases lc : c l = false <;>
    simp [jc, lc] at hj hl <;> unfold block at hj hl <;> omega

theorem right_sep (c : Nat → Bool) (bad : Edge → Prop)
    (pm : p ≤ m) (mj : m < j) (jq : j ≤ q)
    (hr : rightType c bad p m q j e) : ¬ inside p m e := by
  unfold rightType at hr
  by_cases jc : c j = false <;> simp [jc] at hr <;> unfold block at hr <;>
    unfold inside <;> omega

theorem right_inside (c : Nat → Bool) (bad : Edge → Prop)
    (H : hits c bad) (hp : c p = true) (hq : c q = false)
    (pm : p ≤ m) (mj : m < j) (jq : j ≤ q)
    (hr : rightType c bad p m q j e) : inside p q e := by
  unfold rightType at hr
  by_cases jc : c j = false
  · simp [jc] at hr
    exact inside_extend (Nat.le_refl _) jq (block_inside (by omega) hr.2)
  · simp [jc] at hr
    have jql : j < q := by
      by_cases he : j = q
      · simp_all
      · omega
    exact inside_extend (by omega) (Nat.le_refl _) (block_inside jql hr.2)

-- Extra witnesses on the left, with the induction interval on the right.
def leftType (c : Nat → Bool) (bad : Edge → Prop) (p m q j : Nat) (e : Edge) : Prop :=
  bad e ∧ (if c j = false then block p j e else block j q e)

theorem left_exists (c : Nat → Bool) (bad : Edge → Prop)
    (H : hits c bad) (hp : c p = true) (hq : c q = false)
    (pj : p ≤ j) (jm : j < m) (mq : m ≤ q) :
    ∃ e, leftType c bad p m q j e := by
  by_cases hj : c j = false
  · have pjl : p < j := by
      by_cases he : p = j
      · simp_all
      · omega
    obtain ⟨e, he, hb⟩ := H p j pjl hp hj
    exact ⟨e, he, by simp [hj, hb]⟩
  · have hjt : c j = true := by cases h : c j <;> simp_all
    obtain ⟨e, he, hb⟩ := H j q (by omega) hjt hq
    exact ⟨e, he, by simp [hj, hb]⟩

theorem left_inj (c : Nat → Bool) (bad : Edge → Prop)
    (pj : p ≤ j) (pl : p ≤ l) (jm : j < m) (lm : l < m) (mq : m ≤ q)
    (bal : m-p ≤ q-m+1) (hj : leftType c bad p m q j e)
    (hl : leftType c bad p m q l e) : j = l := by
  unfold leftType at hj hl
  by_cases jc : c j = false <;> by_cases lc : c l = false <;>
    simp [jc, lc] at hj hl <;> unfold block at hj hl <;> omega

theorem left_sep (c : Nat → Bool) (bad : Edge → Prop)
    (pj : p ≤ j) (jm : j < m) (mq : m ≤ q)
    (hl : leftType c bad p m q j e) : ¬ inside m q e := by
  unfold leftType at hl
  by_cases jc : c j = false <;> simp [jc] at hl <;> unfold block at hl <;>
    unfold inside <;> omega

theorem left_inside (c : Nat → Bool) (bad : Edge → Prop)
    (H : hits c bad) (hp : c p = true) (hq : c q = false)
    (pj : p ≤ j) (jm : j < m) (mq : m ≤ q)
    (hl : leftType c bad p m q j e) : inside p q e := by
  unfold leftType at hl
  by_cases jc : c j = false
  · simp [jc] at hl
    have pjl : p < j := by
      by_cases he : p = j
      · simp_all
      · omega
    exact inside_extend (Nat.le_refl _) (by omega) (block_inside pjl hl.2)
  · simp [jc] at hl
    exact inside_extend pj (Nat.le_refl _) (block_inside (by omega) hl.2)

-- Fully quantified cut lemma. No assumed cardinality, no computation bound.
theorem cut_witnesses (c : Nat → Bool) (bad : Edge → Prop) (H : hits c bad)
    (k : Nat) : ∀ p, c p = true → c (p+k) = false →
    ∃ xs : List Edge, xs.length = k ∧ xs.Nodup ∧
      ∀ e ∈ xs, bad e ∧ inside p (p+k) e := by
  classical
  induction k using Nat.strongRecOn with
  | ind k IH =>
    intro p hp hq
    let q := p+k
    change c q = false at hq
    change ∃ xs : List Edge, xs.length = k ∧ xs.Nodup ∧ ∀ e ∈ xs, bad e ∧ inside p q e
    by_cases h0 : k = 0
    · subst k
      simp_all [q]
    by_cases h1 : k = 1
    · obtain ⟨e, he, hb⟩ := H p q (by dsimp [q]; omega) hp hq
      refine ⟨[e], by simpa [h1], by simp, ?_⟩
      intro e' hm
      have hh : e' = e := by simpa using hm
      subst e'
      exact ⟨he, block_inside (by dsimp [q]; omega) hb⟩
    let m := p+k/2
    have pm : p < m := by dsimp [m]; omega
    have mq : m < q := by dsimp [m,q]; omega
    have b₁ : q-m ≤ m-p+1 := by dsimp [m,q]; omega
    have b₂ : m-p ≤ q-m+1 := by dsimp [m,q]; omega
    by_cases hm : c m = false
    · have hpm : p+(m-p) = m := by omega
      have hs : m-p < k := by dsimp [m]; omega
      obtain ⟨xs, hl, hn, hxs⟩ := IH (m-p) hs p hp (by rw [hpm]; exact hm)
      have ex : ∀ j : Fin (q-m), ∃ e, rightType c bad p m q (m+1+j.val) e := by
        intro j
        have hj := j.isLt
        exact right_exists c bad H hp hq (by omega) (by omega) (by omega)
      let f := fun j : Fin (q-m) => Classical.choose (ex j)
      have spec : ∀ j : Fin (q-m), rightType c bad p m q (m+1+j.val) (f j) :=
        fun j => Classical.choose_spec (ex j)
      have ni : (List.ofFn f).Nodup := by
        apply nodup_ofFn_inj
        intro i j he
        have si := spec i
        have sj := spec j
        rw [← he] at sj
        have hi := i.isLt
        have hj := j.isLt
        have hij := right_inj c bad (by omega) (by omega) (by omega) (by omega) (by omega) b₁ si sj
        exact Fin.ext (by omega)
      refine ⟨xs ++ List.ofFn f, ?_, ?_, ?_⟩
      · rw [List.length_append, hl, List.length_ofFn]
        dsimp [q]
        omega
      · rw [List.nodup_append]
        refine ⟨hn, ni, ?_⟩
        intro a ha b hb he
        obtain ⟨j, hj⟩ := List.mem_ofFn.mp hb
        have hbad := (hxs a ha).2
        rw [hpm] at hbad
        have ht := spec j
        rw [hj, ← he] at ht
        have hjl := j.isLt
        exact right_sep c bad (by omega) (by omega) (by omega) ht hbad
      · intro e he
        rcases List.mem_append.mp he with ha | hb
        · obtain ⟨hb, hi⟩ := hxs e ha
          rw [hpm] at hi
          exact ⟨hb, inside_extend (Nat.le_refl _) (by omega) hi⟩
        · obtain ⟨j, rfl⟩ := List.mem_ofFn.mp hb
          have ht := spec j
          have hj := j.isLt
          exact ⟨ht.1, right_inside c bad H hp hq (by omega) (by omega) (by omega) ht⟩
    · have hmt : c m = true := by cases h : c m <;> simp_all
      have hmq : m+(q-m) = q := by omega
      have hs : q-m < k := by dsimp [m,q]; omega
      obtain ⟨xs, hl, hn, hxs⟩ := IH (q-m) hs m hmt (by rw [hmq]; exact hq)
      have ex : ∀ j : Fin (m-p), ∃ e, leftType c bad p m q (p+j.val) e := by
        intro j
        have hj := j.isLt
        exact left_exists c bad H hp hq (by omega) (by omega) (by omega)
      let f := fun j : Fin (m-p) => Classical.choose (ex j)
      have spec : ∀ j : Fin (m-p), leftType c bad p m q (p+j.val) (f j) :=
        fun j => Classical.choose_spec (ex j)
      have ni : (List.ofFn f).Nodup := by
        apply nodup_ofFn_inj
        intro i j he
        have si := spec i
        have sj := spec j
        rw [← he] at sj
        have hi := i.isLt
        have hj := j.isLt
        have hij := left_inj c bad (by omega) (by omega) (by omega) (by omega) (by omega) b₂ si sj
        exact Fin.ext (by omega)
      refine ⟨xs ++ List.ofFn f, ?_, ?_, ?_⟩
      · rw [List.length_append, hl, List.length_ofFn]
        dsimp [q]
        omega
      · rw [List.nodup_append]
        refine ⟨hn, ni, ?_⟩
        intro a ha b hb he
        obtain ⟨j, hj⟩ := List.mem_ofFn.mp hb
        have hbad := (hxs a ha).2
        rw [hmq] at hbad
        have ht := spec j
        rw [hj, ← he] at ht
        have hjl := j.isLt
        exact left_sep c bad (by omega) (by omega) (by omega) ht hbad
      · intro e he
        rcases List.mem_append.mp he with ha | hb
        · obtain ⟨hb, hi⟩ := hxs e ha
          rw [hmq] at hi
          exact ⟨hb, inside_extend (by omega) (Nat.le_refl _) hi⟩
        · obtain ⟨j, rfl⟩ := List.mem_ofFn.mp hb
          have ht := spec j
          have hj := j.isLt
          exact ⟨ht.1, left_inside c bad H hp hq (by omega) (by omega) (by omega) ht⟩

-- The actual count for any concrete list of missing edges.
theorem cut_count (c : Nat → Bool) (missing : List Edge)
    (H : hits c (fun e => e ∈ missing)) (k p : Nat)
    (hp : c p = true) (hq : c (p+k) = false) : k ≤ missing.length := by
  obtain ⟨xs, hl, hn, hsub⟩ := cut_witnesses c (fun e => e ∈ missing) H k p hp hq
  rw [← hl]
  exact hn.length_le_of_subset (fun e he => (hsub e he).1)

-- Reachability exactly models a sequence of consecutive crossing blocks.
-- Each step consumes vertices 2*p+1,...,2*q, and all its q-p edges exist.
inductive Reach (missing : List Edge) : Nat → Prop where
  | start : Reach missing 0
  | step {p q : Nat} : Reach missing p → p < q →
      (∀ e, block p q e → e ∉ missing) → Reach missing q

-- A graph with fewer than k missing edges has such a perfect block matching
-- on vertices 1,...,2*k. Reach is the formal existence certificate.
theorem perfect_block (missing : List Edge) (k : Nat)
    (small : missing.length < k) : Reach missing k := by
  classical
  by_cases hk : Reach missing k
  · exact hk
  · let c : Nat → Bool := fun p => if Reach missing p then true else false
    have hc0 : c 0 = true := by simp [c, Reach.start]
    have hck : c k = false := by simp [c, hk]
    have H : hits c (fun e => e ∈ missing) := by
      intro p q hpq hp hq
      have rp : Reach missing p := by simpa [c] using hp
      have nq : ¬ Reach missing q := by simpa [c] using hq
      by_cases hex : ∃ e, e ∈ missing ∧ block p q e
      · exact hex
      · exfalso
        apply nq
        apply Reach.step rp hpq
        intro e hb hm
        exact hex ⟨e, hm, hb⟩
    have bound := cut_count c missing H k 0 hc0 (by simpa using hck)
    omega

#print axioms cut_count
#print axioms perfect_block
end Boundary18
