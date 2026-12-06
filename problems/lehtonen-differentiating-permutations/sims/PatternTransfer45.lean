import Std

/-! Independent universal pattern transfer for Lehtonen Problem 7.3.
    Rank-domain permutations are genuine finite bijections. Patterns are
    literally factorizations through two strictly increasing selections.
    This file develops the pattern calculus and proves hereditary equalizing
    without using the candidate interval-cycle classification. -/
namespace PatternTransfer45

structure Perm (n : Nat) where
  f : Fin n → Fin n
  g : Fin n → Fin n
  fg : ∀ x, f (g x) = x
  gf : ∀ x, g (f x) = x

namespace Perm

def one (n : Nat) : Perm n := ⟨id,id,fun _ => rfl,fun _ => rfl⟩

def mul {n : Nat} (p q : Perm n) : Perm n where
  f x := p.f (q.f x)
  g x := q.g (p.g x)
  fg x := by rw [q.fg,p.fg]
  gf x := by rw [p.gf,q.gf]

def inv {n : Nat} (p : Perm n) : Perm n := ⟨p.g,p.f,p.gf,p.fg⟩

theorem ext {n : Nat} {p q : Perm n} (h : ∀ x, p.f x = q.f x) : p = q := by
  have hf : p.f = q.f := funext h
  have hg : p.g = q.g := by
    funext x
    calc
      p.g x = p.g (q.f (q.g x)) := by rw [q.fg]
      _ = p.g (p.f (q.g x)) := by rw [h]
      _ = q.g x := p.gf _
  cases p
  cases q
  simp_all

theorem inj {n : Nat} (p : Perm n) : Function.Injective p.f := by
  intro x y h
  have := congrArg p.g h
  simpa only [p.gf] using this

@[simp] theorem mul_f {n : Nat} (p q : Perm n) (x) : (mul p q).f x = p.f (q.f x) := rfl
@[simp] theorem inv_f {n : Nat} (p : Perm n) (x) : (inv p).f x = p.g x := rfl
@[simp] theorem one_f {n : Nat} (x) : (one n).f x = x := rfl
@[simp] theorem mul_assoc {n : Nat} (p q r : Perm n) : mul (mul p q) r = mul p (mul q r) := by apply ext; intro x; rfl
@[simp] theorem inv_inv {n : Nat} (p : Perm n) : inv (inv p) = p := by apply ext; intro x; rfl
@[simp] theorem mul_inv {n : Nat} (p : Perm n) : mul p (inv p) = one n := by apply ext; intro x; exact p.fg x
@[simp] theorem inv_mul {n : Nat} (p : Perm n) : mul (inv p) p = one n := by apply ext; intro x; exact p.gf x
@[simp] theorem one_mul {n : Nat} (p : Perm n) : mul (one n) p = p := by apply ext; intro x; rfl
@[simp] theorem mul_one {n : Nat} (p : Perm n) : mul p (one n) = p := by apply ext; intro x; rfl
@[simp] theorem inv_prod {n : Nat} (p q : Perm n) : inv (mul p q) = mul (inv q) (inv p) := by apply ext; intro x; rfl
end Perm

structure Inc (k n : Nat) where
  f : Fin k → Fin n
  strict : ∀ ⦃x y⦄, x < y → f x < f y

namespace Inc

theorem inj {k n : Nat} (e : Inc k n) : Function.Injective e.f := by
  intro x y h
  apply Fin.ext
  by_cases hn : (x : Nat) = y
  · exact hn
  · rcases Nat.lt_or_gt_of_ne hn with hl | hr
    · have hlt := e.strict (show x < y from hl)
      rw [h] at hlt
      omega
    · have hlt := e.strict (show y < x from hr)
      rw [h] at hlt
      omega

def ident (n : Nat) : Inc n n := ⟨id, fun {_ _} h => h⟩

def comp {k l n : Nat} (j : Inc l n) (i : Inc k l) : Inc k n :=
  ⟨fun x => j.f (i.f x), fun {_ _} h => j.strict (i.strict h)⟩

end Inc

-- A nodup list in increasing order gives the increasing enumeration of its set.
theorem ofFn_nodup {k n : Nat} (f : Fin k → Fin n) (hf : Function.Injective f) :
    (List.ofFn f).Nodup := by
  apply List.nodup_iff_eq_of_getElem_eq.mpr
  intro a b ha hb he
  simp only [List.getElem_ofFn] at he
  exact congrArg Fin.val (hf he)

theorem sorted_embedding {k n : Nat} (l : List (Fin n)) (hlen : l.length = k)
    (hn : l.Nodup) : ∃ e : Inc k n, ∀ x, (∃ i, e.f i = x) ↔ x ∈ l := by
  let s := l.mergeSort (fun a b => decide (a ≤ b))
  have hslen : s.length = k := by simp [s, hlen]
  have hperm : s.Perm l := List.mergeSort_perm _ _
  have hsn : s.Nodup := hperm.nodup_iff.mpr hn
  have hsorted : s.Pairwise (fun a b => decide (a ≤ b) = true) := by
    apply List.pairwise_mergeSort
    · intro a b c hab hbc
      simp only [decide_eq_true_eq] at hab hbc ⊢
      exact Nat.le_trans hab hbc
    · intro a b
      by_cases h : a ≤ b
      · simp [h]
      · have hb : b ≤ a := by omega
        simp [h,hb]
  let e : Inc k n := {
    f := fun i => s[i.val]'(by omega)
    strict := by
      intro i j hij
      have hi : i.val < s.length := by omega
      have hj : j.val < s.length := by omega
      have hh := List.pairwise_iff_getElem.mp hsorted i.val j.val hi hj hij
      have hle : s[i.val] ≤ s[j.val] := of_decide_eq_true hh
      have hne : s[i.val] ≠ s[j.val] := by
        intro he
        have heq := hsn.eq_of_getElem_eq hi hj he
        omega
      exact Fin.lt_def.mpr (by
        have hne' : (s[i.val] : Nat) ≠ (s[j.val] : Nat) := fun he => hne (Fin.ext he)
        exact Nat.lt_of_le_of_ne hle hne') }
  refine ⟨e, ?_⟩
  intro x
  constructor
  · rintro ⟨i, rfl⟩
    apply hperm.mem_iff.mp
    exact List.getElem_mem (by omega)
  · intro hx
    obtain ⟨i,hi,he⟩ := List.getElem_of_mem (hperm.mem_iff.mpr hx)
    exact ⟨⟨i,by omega⟩,he⟩

-- Every injective word factors uniquely in ranks; existence is enough for the calculus.
theorem factor {k n : Nat} (f : Fin k → Fin n) (hf : Function.Injective f) :
    ∃ (e : Inc k n) (p : Perm k), ∀ i, f i = e.f (p.f i) := by
  classical
  obtain ⟨e,he⟩ := sorted_embedding (List.ofFn f) List.length_ofFn (ofFn_nodup f hf)
  have forward (i : Fin k) : ∃ j, e.f j = f i := (he _).mpr (List.mem_ofFn.mpr ⟨i,rfl⟩)
  have backward (j : Fin k) : ∃ i, f i = e.f j := List.mem_ofFn.mp ((he _).mp ⟨j,rfl⟩)
  let p : Perm k := {
    f := fun i => Classical.choose (forward i)
    g := fun j => Classical.choose (backward j)
    fg := by
      intro j
      apply e.inj
      rw [Classical.choose_spec (forward (Classical.choose (backward j))),Classical.choose_spec (backward j)]
    gf := by
      intro i
      apply hf
      rw [Classical.choose_spec (backward (Classical.choose (forward i))),Classical.choose_spec (forward i)] }
  exact ⟨e,p,fun i => (Classical.choose_spec (forward i)).symm⟩

-- Source-faithful subsequence standardization: select positions in increasing
-- order and enumerate selected values in increasing order. The middle map
-- is exactly the standardized permutation of the selected word.
def Pat {k n : Nat} (w : Perm n) (p : Perm k) : Prop :=
  ∃ (i j : Inc k n), ∀ x, w.f (i.f x) = j.f (p.f x)

theorem pattern_at {k n : Nat} (w : Perm n) (i : Inc k n) :
    ∃ (p : Perm k) (j : Inc k n), ∀ x, w.f (i.f x) = j.f (p.f x) := by
  obtain ⟨j,p,h⟩ := factor (fun x => w.f (i.f x)) (fun _ _ h => i.inj (w.inj h))
  exact ⟨p,j,h⟩

theorem pat_inv {k n : Nat} {w : Perm n} {p : Perm k} (h : Pat w p) : Pat (Perm.inv w) (Perm.inv p) := by
  obtain ⟨i,j,h⟩ := h
  refine ⟨j,i,?_⟩
  intro x
  have h' := h (p.g x)
  rw [p.fg] at h'
  simp only [Perm.inv_f]
  rw [← h',w.gf]

theorem pat_trans {a b c : Nat} {w : Perm c} {p : Perm b} {q : Perm a} (hp : Pat w p) (hq : Pat p q) : Pat w q := by
  obtain ⟨i,j,h⟩ := hp
  obtain ⟨u,v,h'⟩ := hq
  exact ⟨Inc.comp i u,Inc.comp j v, fun x => by simp only [Inc.comp]; rw [h,h']⟩

-- Restriction of a product factors through the actual intermediate value set.
theorem pat_product {k n : Nat} {w z : Perm n} {r : Perm k} (h : Pat (Perm.mul w z) r) :
    ∃ u v : Perm k, Pat w u ∧ Pat z v ∧ r = Perm.mul u v := by
  obtain ⟨i,j,h⟩ := h
  obtain ⟨v,e,hv⟩ := pattern_at z i
  let u := Perm.mul r (Perm.inv v)
  refine ⟨u,v,⟨e,j,?_⟩,⟨i,e,hv⟩,?_⟩
  · intro x
    have H := h (v.g x)
    simp only [Perm.mul_f] at H
    rw [hv,v.fg] at H
    exact H
  · apply Perm.ext
    intro x
    simp only [u,Perm.mul_f,Perm.inv_f,v.gf]

-- Any strictly increasing map of a finite interval into itself has lower
-- rank bound; applying the bound to a permutation and its inverse gives identity.
theorem lower_rank {n : Nat} (e : Inc n n) (i : Fin n) : i ≤ e.f i := by
  have H : ∀ (m : Nat) (hm : m < n), m ≤ (e.f ⟨m,hm⟩).val := by
    intro m
    induction m with
    | zero => intro hm; omega
    | succ m ih =>
      intro hm
      have hm' : m < n := by omega
      have hlt := e.strict (show (⟨m,hm'⟩ : Fin n) < ⟨m+1,hm⟩ from Fin.lt_def.mpr (by simp))
      have H := ih hm'
      omega
  exact H i.val i.isLt

theorem inverse_strict {n : Nat} (p : Perm n)
    (h : ∀ ⦃x y⦄, x < y → p.f x < p.f y) : ∀ ⦃x y⦄, x < y → p.g x < p.g y := by
  intro x y hxy
  by_cases he : (p.g x : Nat) = p.g y
  · have H := congrArg p.f (Fin.ext he)
    rw [p.fg,p.fg] at H
    omega
  · rcases Nat.lt_or_gt_of_ne he with hl | hr
    · exact hl
    · have H := h (show p.g y < p.g x from hr)
      rw [p.fg,p.fg] at H
      omega

theorem strict_perm_one {n : Nat} (p : Perm n)
    (h : ∀ ⦃x y⦄, x < y → p.f x < p.f y) : p = Perm.one n := by
  apply Perm.ext
  intro x
  have hx := lower_rank (⟨p.f,h⟩ : Inc n n) x
  change x ≤ p.f x at hx
  have hy := lower_rank (⟨p.g,inverse_strict p h⟩ : Inc n n) (p.f x)
  change p.f x ≤ p.g (p.f x) at hy
  rw [p.gf] at hy
  apply Fin.ext
  simp only [Perm.one_f]
  omega

theorem pat_one {k n : Nat} {r : Perm k} (h : Pat (Perm.one n) r) : r = Perm.one k := by
  obtain ⟨i,j,h⟩ := h
  apply strict_perm_one
  intro x y hxy
  have hi := i.strict hxy
  simp only [Perm.one_f] at h
  rw [h,h] at hi
  by_cases he : (r.f x : Nat) = r.f y
  · have H := r.inj (Fin.ext he)
    omega
  · rcases Nat.lt_or_gt_of_ne he with hl | hr
    · exact hl
    · have hh := j.strict (show r.f y < r.f x from hr)
      omega

-- Strictness of a selection reflects the order of its rank domain.
theorem Inc.reflect_lt {k n : Nat} (e : Inc k n) {x y : Fin k}
    (h : e.f x < e.f y) : x < y := by
  by_cases he : (x : Nat) = y
  · have H : x = y := Fin.ext he
    rw [H] at h
    omega
  · rcases Nat.lt_or_gt_of_ne he with hl | hr
    · exact hl
    · have H := e.strict (show y < x from hr)
      omega

-- The literal order-type criterion, including the converse, confirms that
-- the factorization model is exactly standardized subsequence containment.
theorem pat_iff_order_type {k n : Nat} (w : Perm n) (p : Perm k) :
    Pat w p ↔ ∃ i : Inc k n, ∀ x y, w.f (i.f x) < w.f (i.f y) ↔ p.f x < p.f y := by
  constructor
  · rintro ⟨i,j,h⟩
    refine ⟨i,fun x y => ?_⟩
    rw [h,h]
    exact ⟨fun h => j.reflect_lt h,fun h => j.strict h⟩
  · rintro ⟨i,h⟩
    obtain ⟨q,j,hq⟩ := pattern_at w i
    let z := Perm.mul q (Perm.inv p)
    have hz : ∀ ⦃x y : Fin k⦄, x < y → z.f x < z.f y := by
      intro x y hxy
      have H : p.f (p.g x) < p.f (p.g y) := by simpa only [p.fg] using hxy
      have H' := (h (p.g x) (p.g y)).mpr H
      rw [hq,hq] at H'
      exact j.reflect_lt H'
    have ho := strict_perm_one z hz
    have he : q = p := by
      have H := congrArg (fun t => Perm.mul t p) ho
      simp [z] at H
      exact H
    exact ⟨i,j,fun x => by simpa only [he] using hq x⟩

-- Least subgroup on an arbitrary set of literal permutations.
inductive Generated {n : Nat} (S : Perm n → Prop) : Perm n → Prop
  | gen (p) : S p → Generated S p
  | one : Generated S (Perm.one n)
  | mul {p q} : Generated S p → Generated S q → Generated S (Perm.mul p q)
  | inv {p} : Generated S p → Generated S (Perm.inv p)

-- This is exactly Lehtonen's left difference set ΔS=S^{-1}S.
def Delta {n : Nat} (S : Perm n → Prop) (g : Perm n) : Prop :=
  ∃ p q, S p ∧ S q ∧ g = Perm.mul (Perm.inv p) q

def H {n : Nat} (w : Perm n) (k : Nat) : Perm k → Prop :=
  Generated (Delta (Pat w))

def Equalizing {n : Nat} (w : Perm n) (k : Nat) : Prop :=
  ∃ p : Perm k, Pat w p ∧ H w k p

def Differentiating {n : Nat} (w : Perm n) (k : Nat) : Prop :=
  ¬ Equalizing w k

-- All patterns of a product of differences remain in the lower difference
-- group, rather than merely in the group generated by lower patterns.
theorem generated_pattern {k l n : Nat} (w : Perm n) {g : Perm l}
    (hg : H w l g) : ∀ p : Perm k, Pat g p → H w k p := by
  induction hg with
  | gen g hg =>
    intro p hp
    obtain ⟨u,v,hu,hv,rfl⟩ := hg
    obtain ⟨a,b,ha,hb,rfl⟩ := pat_product hp
    have ha' := pat_inv ha
    rw [Perm.inv_inv] at ha'
    apply Generated.gen
    exact ⟨Perm.inv a,b,pat_trans hu ha',pat_trans hv hb,by simp⟩
  | one =>
    intro p hp
    rw [pat_one hp]
    exact Generated.one
  | mul _ _ ih ih' =>
    intro p hp
    obtain ⟨a,b,ha,hb,rfl⟩ := pat_product hp
    exact Generated.mul (ih a ha) (ih' b hb)
  | inv _ ih =>
    intro p hp
    have hp' := pat_inv hp
    rw [Perm.inv_inv] at hp'
    have h : H w k (Perm.inv (Perm.inv p)) := Generated.inv (ih (Perm.inv p) hp')
    rw [Perm.inv_inv] at h
    exact h

-- Lehtonen Lemma 6.2 in the actual finite rank model: one member implies all.
theorem equalizing_all {k n : Nat} (w : Perm n) (h : Equalizing w k) :
    ∀ p : Perm k, Pat w p → H w k p := by
  obtain ⟨q,hq,hq'⟩ := h
  intro p hp
  have hd : H w k (Perm.mul (Perm.inv q) p) :=
    Generated.gen _ ⟨q,p,hq,hp,rfl⟩
  have hm : H w k (Perm.mul q (Perm.mul (Perm.inv q) p)) := Generated.mul hq' hd
  rw [← Perm.mul_assoc,Perm.mul_inv,Perm.one_mul] at hm
  exact hm

-- Any k-selection from a length-l pattern is again a pattern of the original.
-- Thus equalizing is downward closed, independently of any classification.
theorem equalizing_down {k l n : Nat} (w : Perm n) (hkl : k ≤ l)
    (h : Equalizing w l) : Equalizing w k := by
  obtain ⟨p,hp,hg⟩ := h
  let e : Inc k l := ⟨Fin.castLE hkl, fun {_ _} h => h⟩
  obtain ⟨q,j,hq⟩ := pattern_at p e
  have hpat : Pat p q := ⟨e,j,hq⟩
  exact ⟨q,pat_trans hp hpat,generated_pattern w hg q hpat⟩

theorem differentiating_up {k l n : Nat} (w : Perm n) (hkl : k ≤ l)
    (h : Differentiating w k) : Differentiating w l :=
  fun he => h (equalizing_down w hkl he)

-- For the original question, the top pattern is the original permutation.
theorem pat_self {n : Nat} (w : Perm n) : Pat w w :=
  ⟨Inc.ident n,Inc.ident n,fun _ => rfl⟩

-- The right-difference convention used in rank-exchange arguments is
-- equivalent to the original left-difference convention, not a change of
-- the problem's definition.
def RightDelta {n : Nat} (S : Perm n → Prop) (g : Perm n) : Prop :=
  ∃ p q, S p ∧ S q ∧ g = Perm.mul p (Perm.inv q)

def conj {n : Nat} (p g : Perm n) : Perm n := Perm.mul (Perm.mul p g) (Perm.inv p)

@[simp] theorem conj_one {n : Nat} (p : Perm n) : conj p (Perm.one n) = Perm.one n := by
  simp [conj]

theorem conj_mul {n : Nat} (p g h : Perm n) :
    conj p (Perm.mul g h) = Perm.mul (conj p g) (conj p h) := by
  apply Perm.ext
  intro x
  simp [conj, p.gf]

theorem conj_inv {n : Nat} (p g : Perm n) :
    conj p (Perm.inv g) = Perm.inv (conj p g) := by
  apply Perm.ext
  intro x
  rfl

@[simp] theorem conj_self {n : Nat} (p : Perm n) : conj p p = p := by
  apply Perm.ext
  intro x
  simp [conj]

@[simp] theorem conj_cancel {n : Nat} (p g : Perm n) : conj (Perm.inv p) (conj p g) = g := by
  apply Perm.ext
  intro x
  simp [conj, p.gf]

theorem left_to_right {n : Nat} (S : Perm n → Prop) (p : Perm n) (hp : S p)
    {g : Perm n} (hg : Generated (Delta S) g) : Generated (RightDelta S) (conj p g) := by
  induction hg with
  | gen g hg =>
    obtain ⟨u,v,hu,hv,rfl⟩ := hg
    have h₁ : Generated (RightDelta S) (Perm.mul p (Perm.inv u)) :=
      Generated.gen _ ⟨p,u,hp,hu,rfl⟩
    have h₂ : Generated (RightDelta S) (Perm.mul v (Perm.inv p)) :=
      Generated.gen _ ⟨v,p,hv,hp,rfl⟩
    have he : conj p (Perm.mul (Perm.inv u) v) =
        Perm.mul (Perm.mul p (Perm.inv u)) (Perm.mul v (Perm.inv p)) := by
      simp [conj]
    rw [he]
    exact Generated.mul h₁ h₂
  | one => simpa only [conj_one] using (Generated.one : Generated (RightDelta S) (Perm.one n))
  | mul _ _ ih ih' => rw [conj_mul]; exact Generated.mul ih ih'
  | inv _ ih => rw [conj_inv]; exact Generated.inv ih

theorem right_to_left {n : Nat} (S : Perm n → Prop) (p : Perm n) (hp : S p)
    {g : Perm n} (hg : Generated (RightDelta S) g) : Generated (Delta S) (conj (Perm.inv p) g) := by
  induction hg with
  | gen g hg =>
    obtain ⟨u,v,hu,hv,rfl⟩ := hg
    have h₁ : Generated (Delta S) (Perm.mul (Perm.inv p) u) :=
      Generated.gen _ ⟨p,u,hp,hu,rfl⟩
    have h₂ : Generated (Delta S) (Perm.mul (Perm.inv v) p) :=
      Generated.gen _ ⟨v,p,hv,hp,rfl⟩
    have he : conj (Perm.inv p) (Perm.mul u (Perm.inv v)) =
        Perm.mul (Perm.mul (Perm.inv p) u) (Perm.mul (Perm.inv v) p) := by
      simp [conj]
    rw [he]
    exact Generated.mul h₁ h₂
  | one => rw [conj_one]; exact Generated.one
  | mul _ _ ih ih' => rw [conj_mul]; exact Generated.mul ih ih'
  | inv _ ih => rw [conj_inv]; exact Generated.inv ih

theorem difference_conjugacy {n : Nat} (S : Perm n → Prop) (p : Perm n) (hp : S p)
    (g : Perm n) : Generated (Delta S) g ↔ Generated (RightDelta S) (conj p g) := by
  constructor
  · exact left_to_right S p hp
  · intro h
    have hh := right_to_left S p hp h
    rw [conj_cancel] at hh
    exact hh

theorem difference_membership {n : Nat} (S : Perm n → Prop) (p : Perm n) (hp : S p) :
    Generated (Delta S) p ↔ Generated (RightDelta S) p := by
  simpa only [conj_self] using difference_conjugacy S p hp p

theorem rank_convention {n k : Nat} (w : Perm n) :
    Equalizing w k ↔ ∃ p : Perm k, Pat w p ∧ Generated (RightDelta (Pat w)) p := by
  constructor
  · rintro ⟨p,hp,h⟩
    exact ⟨p,hp,(difference_membership (Pat w) p hp).mp h⟩
  · rintro ⟨p,hp,h⟩
    exact ⟨p,hp,(difference_membership (Pat w) p hp).mpr h⟩

-- Fixed-k equalizing is upward closed in the classical pattern order.
theorem group_pattern_monotone {n l k : Nat} {w : Perm n} {v : Perm l}
    (h : Pat w v) {g : Perm k} (hg : H v k g) : H w k g := by
  induction hg with
  | gen g hg =>
    obtain ⟨u,v',hu,hv,rfl⟩ := hg
    exact Generated.gen _ ⟨u,v',pat_trans h hu,pat_trans h hv,rfl⟩
  | one => exact Generated.one
  | mul _ _ ih ih' => exact Generated.mul ih ih'
  | inv _ ih => exact Generated.inv ih

theorem equalizing_pattern_up {n l k : Nat} {w : Perm n} {v : Perm l}
    (h : Pat w v) (he : Equalizing v k) : Equalizing w k := by
  obtain ⟨p,hp,hg⟩ := he
  exact ⟨p,pat_trans h hp,group_pattern_monotone h hg⟩

theorem differentiating_pattern_down {n l k : Nat} {w : Perm n} {v : Perm l}
    (h : Pat w v) (hd : Differentiating w k) : Differentiating v k :=
  fun he => hd (equalizing_pattern_up h he)

#print axioms difference_conjugacy
#print axioms rank_convention
#print axioms group_pattern_monotone
#print axioms differentiating_pattern_down

#print axioms sorted_embedding
#print axioms factor
#print axioms pattern_at
#print axioms pat_iff_order_type
#print axioms pat_product
#print axioms pat_inv
#print axioms pat_trans
#print axioms pat_one
#print axioms generated_pattern
#print axioms equalizing_all
#print axioms equalizing_down
#print axioms differentiating_up

end PatternTransfer45
