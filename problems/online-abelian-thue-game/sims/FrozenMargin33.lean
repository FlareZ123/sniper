import Std

namespace FrozenMargin33

variable {α : Type}

-- Ordered extension in which every new letter is active (f x = false).
inductive Ext (f : α → Bool) : List α → List α → Prop
  | nil : Ext f [] []
  | keep (x : α) {u v : List α} : Ext f u v → Ext f (x :: u) (x :: v)
  | add (x : α) {u v : List α} : f x = false → Ext f u v → Ext f u (x :: v)

namespace Ext
variable {f : α → Bool} {u v w : List α}

theorem refl (f : α → Bool) (u : List α) : Ext f u u := by
  induction u with
  | nil => exact .nil
  | cons x u ih => exact .keep x ih

theorem append {a b c d : List α} (h : Ext f a b) (k : Ext f c d) :
    Ext f (a ++ c) (b ++ d) := by
  induction h with
  | nil => simpa using k
  | keep x h ih => exact .keep x ih
  | add x hx h ih => exact .add x hx ih

theorem sublist (h : Ext f u v) : u.Sublist v := by
  induction h with
  | nil => exact .slnil
  | keep x h ih => exact .cons_cons x ih
  | add x hx h ih => exact .cons x ih

theorem filter_eq (h : Ext f u v) : u.filter f = v.filter f := by
  induction h with
  | nil => rfl
  | keep x h ih => rw [List.filter_cons, List.filter_cons, ih]
  | add x hx h ih => simp [hx, ih]

theorem all_add {v : List α} (h : ∀ x ∈ v, f x = false) : Ext f [] v := by
  induction v with
  | nil => exact .nil
  | cons x v ih => exact .add x (h x (by simp)) (ih (by intro y hy; exact h y (by simp [hy])))

theorem split {w l r : List α} (h : Ext f w (l ++ r)) :
    ∃ a b, w = a ++ b ∧ Ext f a l ∧ Ext f b r := by
  induction l generalizing w with
  | nil => exact ⟨[], w, rfl, .nil, h⟩
  | cons x l ih =>
    cases h with
    | keep _ h =>
      obtain ⟨a,b,e,ha,hb⟩ := ih h
      exact ⟨x::a,b,by simp [e], .keep x ha,hb⟩
    | add _ hx h =>
      obtain ⟨a,b,e,ha,hb⟩ := ih h
      exact ⟨a,b,e,.add x hx ha,hb⟩

theorem trans (h : Ext f u v) (k : Ext f v w) : Ext f u w := by
  induction k generalizing u with
  | nil => cases h; exact .nil
  | keep x k ih =>
    cases h with
    | keep _ h => exact .keep x (ih h)
    | add _ hx h => exact .add x hx (ih h)
  | add x hx k ih => exact .add x hx (ih h)

theorem insert (f : α → Bool) (l r : List α) (x : α) (hx : f x = false) :
    Ext f (l ++ r) (l ++ x :: r) := (refl f l).append (.add x hx (refl f r))

end Ext

-- A square with at least one frozen occurrence in each half.
def FrozenSquare (f : α → Bool) (w : List α) : Prop :=
  ∃ a u v b : List α, u.filter f ≠ [] ∧ u.Perm v ∧ w = a ++ u ++ v ++ b

-- Elementary finite sum identities, avoiding a Mathlib dependency.
private theorem sum_add {β : Type} (l : List β) (g k : β → Nat) :
    (l.map (fun x => g x + k x)).sum = (l.map g).sum + (l.map k).sum := by
  induction l with
  | nil => simp
  | cons x l ih => simp [ih]; omega

private theorem sum_le {β : Type} (l : List β) (g k : β → Nat)
    (h : ∀ x ∈ l, g x ≤ k x) : (l.map g).sum ≤ (l.map k).sum := by
  induction l with
  | nil => simp
  | cons x l ih =>
    have hx := h x (by simp)
    have ht := ih (by intro y hy; exact h y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons]
    omega

private theorem sum_indicator {β : Type} [DecidableEq β] (l : List β) (a : β) (k : Nat)
    (hn : l.Nodup) :
    (l.map (fun x => if x = a then k else 0)).sum = if a ∈ l then k else 0 := by
  induction l with
  | nil => simp
  | cons x l ih =>
    have hnd := List.nodup_cons.mp hn
    by_cases h : x = a
    · subst x; simp [hnd.1, ih hnd.2]
    · simp [h, Ne.symm h, ih hnd.2]

private theorem sum_counts {q : Nat} (w : List (Fin q)) :
    ((List.finRange q).map (fun c => w.count c)).sum = w.length := by
  induction w with
  | nil =>
    change ((List.finRange q).map (fun _ => 0)).sum = 0
    generalize List.finRange q = l
    induction l with
    | nil => rfl
    | cons x l ih => simp [ih]
  | cons x w ih =>
    simp only [List.count_cons, beq_iff_eq, List.length_cons]
    rw [sum_add, ih]
    have h := sum_indicator (List.finRange q) x 1 (List.nodup_finRange q)
    have he : (fun c : Fin q => if x = c then 1 else 0) = (fun c => if c = x then 1 else 0) := by
      funext c; by_cases h : x = c
      · simp [h]
      · simp [h, Ne.symm h]
    rw [he, h]
    simp [List.mem_finRange]

variable {q : Nat}

-- This is exactly the L1 difference of the full Parikh vectors.
-- If the frozen projections are permutations, their coordinates contribute 0.
def cost (u v : List (Fin q)) : Nat :=
  ((List.finRange q).map (fun c => (u.count c - v.count c) + (v.count c - u.count c))).sum

theorem cost_bound {u v p r : List (Fin q)} (hu : u.Sublist p) (hv : v.Sublist r)
    (hp : p.Perm r) : cost u v + u.length + v.length ≤ p.length + r.length := by
  let d : Fin q → Nat := fun c => (u.count c-v.count c)+(v.count c-u.count c)
  have h : ∀ c ∈ List.finRange q,
      (d c + u.count c) + v.count c ≤ p.count c + r.count c := by
    intro c _
    have ha := hu.count_le c
    have hb := hv.count_le c
    have hc := hp.count_eq c
    dsimp [d]
    omega
  have hs := sum_le (List.finRange q) (fun c => (d c + u.count c) + v.count c)
    (fun c => p.count c + r.count c) h
  rw [sum_add (List.finRange q) (fun c => d c + u.count c) (fun c => v.count c),
    sum_add (List.finRange q) d (fun c => u.count c),
    sum_add (List.finRange q) (fun c => p.count c) (fun c => r.count c),
    sum_counts, sum_counts, sum_counts, sum_counts] at hs
  exact hs

-- Construct the missing letters for a given vector of multiplicities.
def fill (k : Fin q → Nat) : List (Fin q) :=
  (List.finRange q).flatMap (fun c => List.replicate (k c) c)

theorem fill_count (k : Fin q → Nat) (c : Fin q) : (fill k).count c = k c := by
  rw [fill, List.count_flatMap]
  change ((List.finRange q).map (fun x => (List.replicate (k x) x).count c)).sum = k c
  simp only [List.count_replicate, beq_iff_eq]
  -- The only nonzero summand is the entry for c.
  have h : ∀ (l : List (Fin q)), l.Nodup →
      (l.map (fun x => if x = c then k x else 0)).sum = if c ∈ l then k c else 0 := by
    intro l hn
    induction l with
    | nil => simp
    | cons x l ih =>
      have hn' := List.nodup_cons.mp hn
      by_cases he : x = c
      · subst x; simp [hn'.1, ih hn'.2]
      · simp [he, Ne.symm he, ih hn'.2]
  rw [h _ (List.nodup_finRange q)]
  simp [List.mem_finRange]

theorem fill_length (k : Fin q → Nat) : (fill k).length = ((List.finRange q).map k).sum := by
  simp [fill, List.length_flatMap, List.length_replicate]

theorem fill_active (f : Fin q → Bool) (k : Fin q → Nat)
    (hk : ∀ c, f c = true → k c = 0) : ∀ x ∈ fill k, f x = false := by
  intro x hx
  cases hfx : f x with
  | false => rfl
  | true =>
    have hpos := List.count_pos_iff.mpr hx
    rw [fill_count, hk x hfx] at hpos
    omega

-- Repair two old adjacent halves by adding their respective deficits.
theorem repair (f : Fin q → Bool) {u v : List (Fin q)}
    (hp : (u.filter f).Perm (v.filter f)) :
    ∃ p r : List (Fin q), Ext f u p ∧ Ext f v r ∧ p.Perm r ∧
      p.length + r.length = u.length + v.length + cost u v := by
  let ku : Fin q → Nat := fun c => v.count c - u.count c
  let kv : Fin q → Nat := fun c => u.count c - v.count c
  have hzero : ∀ c, f c = true → u.count c = v.count c := by
    intro c hf
    have hh := hp.count_eq c
    simpa [List.count_filter hf] using hh
  have hu : ∀ c, f c = true → ku c = 0 := by
    intro c hf; simp [ku, hzero c hf]
  have hv : ∀ c, f c = true → kv c = 0 := by
    intro c hf; simp [kv, hzero c hf]
  refine ⟨u ++ fill ku, v ++ fill kv,
    (by simpa using (Ext.refl f u).append (Ext.all_add (fill_active f ku hu))),
    (by simpa using (Ext.refl f v).append (Ext.all_add (fill_active f kv hv))), ?_, ?_⟩
  · apply List.perm_iff_count.mpr
    intro c
    simp only [List.count_append, fill_count, ku, kv]
    omega
  · simp only [List.length_append, fill_length, cost]
    rw [sum_add]
    change u.length + ((List.finRange q).map ku).sum +
      (v.length + ((List.finRange q).map kv).sum) =
      u.length + v.length + (((List.finRange q).map kv).sum + ((List.finRange q).map ku).sum)
    omega

-- The exact minimum-cost theorem in threshold form, including infinity:
-- the left side is possible iff some adjacent old factors have cost <= h.
theorem frozen_cost_iff (f : Fin q → Bool) (w : List (Fin q)) (h : Nat) :
    (∃ w', Ext f w w' ∧ w'.length ≤ w.length + h ∧ FrozenSquare f w') ↔
    (∃ a u v b : List (Fin q), w = a ++ u ++ v ++ b ∧
      u.filter f ≠ [] ∧ (u.filter f).Perm (v.filter f) ∧ cost u v ≤ h) := by
  constructor
  · rintro ⟨w',he,hl,⟨a,p,r,b,hne,hp,hw⟩⟩
    rw [hw] at he hl
    have he' : Ext f w (a ++ (p ++ (r ++ b))) := by simpa [List.append_assoc] using he
    obtain ⟨a',t,hw',ha,ht⟩ := he'.split
    obtain ⟨u,t',ht',hu,ht2⟩ := ht.split
    obtain ⟨v,b',ht'',hv,hb⟩ := ht2.split
    refine ⟨a',u,v,b',by simp [hw',ht',ht'',List.append_assoc], ?_, ?_, ?_⟩
    · simpa [hu.filter_eq] using hne
    · rw [hu.filter_eq,hv.filter_eq]; exact hp.filter f
    · have hcost := cost_bound hu.sublist hv.sublist hp
      have hla := ha.sublist.length_le
      have hlb := hb.sublist.length_le
      rw [hw',ht',ht''] at hl
      simp only [List.length_append] at hl
      omega
  · rintro ⟨a,u,v,b,hw,hne,hp,hc⟩
    obtain ⟨p,r,hu,hv,he,hl⟩ := repair f hp
    refine ⟨a++p++r++b, ?_, ?_, ⟨a,p,r,b,?_,he,rfl⟩⟩
    · rw [hw]
      exact (((Ext.refl f a).append hu).append hv).append (Ext.refl f b)
    · rw [hw]; simp only [List.length_append]; omega
    · simpa [← hu.filter_eq] using hne


-- A concrete sequence of exactly k active insertions (not necessarily safe).
inductive Reach (f : α → Bool) : Nat → List α → List α → Prop
  | refl (w : List α) : Reach f 0 w w
  | step {k : Nat} {u l r : List α} (x : α) : f x = false →
      Reach f k u (l ++ r) → Reach f (k+1) u (l ++ x :: r)

namespace Reach
variable {f : α → Bool} {k : Nat} {u v : List α}

theorem prepend (p : List α) (h : Reach f k u v) : Reach f k (p ++ u) (p ++ v) := by
  induction h with
  | refl => exact .refl _
  | @step k u l r x hx h ih =>
    have he : Reach f k (p ++ u) ((p ++ l) ++ r) := by
      simpa [List.append_assoc] using ih
    simpa [List.append_assoc] using Reach.step x hx he

theorem extension (h : Reach f k u v) : Ext f u v := by
  induction h with
  | refl => exact Ext.refl _ _
  | @step k u l r x hx h ih => exact ih.trans (Ext.insert f l r x hx)

theorem length_eq (h : Reach f k u v) : v.length = u.length + k := by
  induction h with
  | refl => simp
  | step x hx h ih => simp only [List.length_append, List.length_cons] at *; omega

end Reach

theorem Ext.reach {f : α → Bool} {u v : List α} (h : Ext f u v) :
    Reach f (v.length - u.length) u v := by
  induction h with
  | nil => exact .refl []
  | keep x h ih => simpa using ih.prepend [x]
  | @add x u v hx h ih =>
    have hlen := h.sublist.length_le
    have he : Reach f (v.length-u.length) u ([]++v) := by simpa using ih
    have hs := Reach.step x hx he
    have hk : (x::v).length-u.length = v.length-u.length+1 := by
      simp only [List.length_cons]; omega
    rw [hk]; exact hs

theorem sequential_cost_iff (f : Fin q → Bool) (w : List (Fin q)) (h : Nat) :
    (∃ k ≤ h, ∃ w', Reach f k w w' ∧ FrozenSquare f w') ↔
    (∃ a u v b : List (Fin q), w = a ++ u ++ v ++ b ∧
      u.filter f ≠ [] ∧ (u.filter f).Perm (v.filter f) ∧ cost u v ≤ h) := by
  rw [← frozen_cost_iff f w h]
  constructor
  · rintro ⟨k,hk,w',hr,hs⟩
    refine ⟨w',hr.extension,?_,hs⟩
    have he := hr.length_eq
    omega
  · rintro ⟨w',he,hl,hs⟩
    exact ⟨w'.length-w.length,by omega,w',he.reach,hs⟩

-- A horizon budget excludes every frozen-containing square, even under
-- arbitrary (possibly unsafe) insertions of active letters.
def Robust (f : α → Bool) (h : Nat) (w : List α) : Prop :=
  ∀ v, Ext f w v → v.length ≤ w.length+h → ¬ FrozenSquare f v

theorem robust_iff_cost (f : Fin q → Bool) (h : Nat) (w : List (Fin q)) :
    Robust f h w ↔ ¬ (∃ a u v b : List (Fin q), w = a ++ u ++ v ++ b ∧
      u.filter f ≠ [] ∧ (u.filter f).Perm (v.filter f) ∧ cost u v ≤ h) := by
  rw [← frozen_cost_iff f w h]
  constructor
  · intro hr he; obtain ⟨v,hv,hl,hs⟩ := he; exact hr v hv hl hs
  · intro hr v hv hl hs; exact hr ⟨v,hv,hl,hs⟩

theorem robust_step {f : α → Bool} {h : Nat} {l r : List α} {x : α}
    (hx : f x = false) (hr : Robust f (h+1) (l++r)) :
    Robust f h (l++x::r) := by
  intro v hv hl
  apply hr v ((Ext.insert f l r x hx).trans hv)
  simp only [List.length_append,List.length_cons] at *
  omega

theorem robust_now {f : α → Bool} {h : Nat} {w : List α}
    (hr : Robust f h w) : ¬ FrozenSquare f w :=
  hr w (Ext.refl f w) (by omega)

theorem robust_factor {f : α → Bool} {h : Nat} {a w b : List α}
    (hr : Robust f h (a++w++b)) : Robust f h w := by
  intro v hv hl hs
  apply hr (a++v++b) (((Ext.refl f a).append hv).append (Ext.refl f b))
  · simp only [List.length_append]; omega
  · obtain ⟨p,u,t,s,hn,hp,he⟩ := hs
    exact ⟨a++p,u,t,s++b,hn,hp,by rw [he]; simp [List.append_assoc]⟩

-- Independent game predicates, following the definitions in Frozen80.
def Square (w : List α) : Prop :=
  ∃ a u v b : List α, u ≠ [] ∧ u.Perm v ∧ w = a ++ u ++ v ++ b

def Safe (w : List α) : Prop := ¬ Square w

def Survive (A : α → Prop) : Nat → List α → Prop
  | 0, w => Safe w
  | h+1, w => Safe w ∧ ∀ l r, w = l ++ r → ∃ x, A x ∧ Survive A h (l ++ x :: r)

def Active (f : α → Bool) : α → Prop := fun x => f x = false

theorem safe_factor {a w b : List α} (hs : Safe (a ++ w ++ b)) : Safe w := by
  intro h
  obtain ⟨p, u, v, s, hn, hp, he⟩ := h
  apply hs
  refine ⟨a ++ p, u, v, s ++ b, hn, hp, ?_⟩
  rw [he]
  simp [List.append_assoc]

theorem survive_safe {A : α → Prop} {h : Nat} {w : List α}
    (hs : Survive A h w) : Safe w := by
  cases h with
  | zero => exact hs
  | succ h => exact hs.1

theorem survive_factor {A : α → Prop} {h : Nat} {a w b : List α}
    (hs : Survive A h (a ++ w ++ b)) : Survive A h w := by
  induction h generalizing a w b with
  | zero => exact safe_factor hs
  | succ h ih =>
    refine ⟨safe_factor hs.1, ?_⟩
    intro l r e
    obtain ⟨x, hx, hc⟩ := hs.2 (a ++ l) (r ++ b) (by rw [e]; simp [List.append_assoc])
    refine ⟨x, hx, ih (a := a) (b := b) ?_⟩
    simpa [List.append_assoc] using hc

theorem survive_down {A : α → Prop} {h : Nat} {w : List α}
    (hs : Survive A (h+1) w) : Survive A h w := by
  obtain ⟨z,_,ht⟩ := hs.2 [] w (by simp)
  exact survive_factor (a := [z]) (b := []) (by simpa using ht)

-- A factor avoiding a marked occurrence lies wholly on one side.
-- This structural argument is adapted from Agent80's Frozen80.lean.
theorem active_factor (f : α → Bool) {u v a z b : List α} {x : α}
    (hx : f x = true) (hz : z.filter f = [])
    (hn : z ≠ []) (e : u ++ x :: v = a ++ z ++ b) :
    (∃ p s, u = p ++ z ++ s) ∨ (∃ p s, v = p ++ z ++ s) := by
  have noMark : x ∉ z := by
    intro hm
    have h : x ∈ z.filter f := List.mem_filter.mpr ⟨hm, hx⟩
    simp [hz] at h
  have e' : u ++ x :: v = a ++ (z ++ b) := by simpa [List.append_assoc] using e
  rcases List.append_eq_append_iff.mp e' with ⟨t, ha, ht⟩ | ⟨t, hu, ht⟩
  · cases t with
    | nil =>
      have he : x :: v = z ++ b := by simpa using ht
      rcases List.cons_eq_append_iff.mp he with ⟨he, _⟩ | ⟨zs, he, _⟩
      · exact False.elim (hn he)
      · exact False.elim (noMark (by rw [he]; simp))
    | cons y ys =>
      have he : x :: v = y :: (ys ++ (z ++ b)) := ht
      have hv : v = ys ++ (z ++ b) := (List.cons.inj he).2
      exact Or.inr ⟨ys, b, by simpa [List.append_assoc] using hv⟩
  · rcases List.append_eq_append_iff.mp ht with ⟨s, ht', _⟩ | ⟨s, hz', hs⟩
    · exact Or.inl ⟨a, s, by rw [hu, ht']; simp [List.append_assoc]⟩
    · cases s with
      | nil => exact Or.inl ⟨a, [], by simpa [hz'] using hu⟩
      | cons y ys =>
        have he : x :: v = y :: (ys ++ b) := hs
        have hy : x = y := (List.cons.inj he).1
        exact False.elim (noMark (by rw [hz', hy]; simp))

theorem safe_join (f : α → Bool) {u v : List α} {x : α}
    (hx : f x = true) (hp : ¬ FrozenSquare f (u ++ x :: v))
    (hu : Safe u) (hv : Safe v) : Safe (u ++ x :: v) := by
  intro hs
  obtain ⟨a, p, q, b, hn, he, hw⟩ := hs
  by_cases h : p.filter f = []
  · have hq : q.filter f = [] := List.Perm.eq_nil (h ▸ (he.filter f).symm)
    have hzero : (p ++ q).filter f = [] := by simp [h, hq]
    have hne : p ++ q ≠ [] := by
      intro e
      exact hn (List.append_eq_nil_iff.mp e).1
    rcases active_factor f hx hzero hne (by simpa [List.append_assoc] using hw) with ⟨a', b', hh⟩ | ⟨a', b', hh⟩
    · exact hu ⟨a', p, q, b', hn, he, by simpa [List.append_assoc] using hh⟩
    · exact hv ⟨a', p, q, b', hn, he, by simpa [List.append_assoc] using hh⟩
  · exact hp ⟨a,p,q,b,h,he,hw⟩

theorem gap_split {u v l r : List α} {x : α}
    (e : u ++ x :: v = l ++ r) :
    (∃ t, u = l ++ t ∧ r = t ++ x :: v) ∨
    (∃ t, l = u ++ x :: t ∧ v = t ++ r) := by
  rcases List.append_eq_append_iff.mp e with ⟨s, hl, hr⟩ | ⟨s, hu, hr⟩
  · cases s with
    | nil => exact Or.inl ⟨[], by simpa using hl.symm, by simpa using hr.symm⟩
    | cons y ys =>
      have he : x :: v = y :: (ys ++ r) := hr
      obtain ⟨hxy, hv⟩ := List.cons.inj he
      exact Or.inr ⟨ys, by simpa [hxy] using hl, hv⟩
  · exact Or.inl ⟨s, hu, hr⟩

-- Exact horizon-aware decomposition across any frozen occurrence.
theorem robust_survive_join (f : α → Bool) {h : Nat} {u v : List α} {x : α}
    (hx : f x = true) (hp : Robust f h (u ++ x :: v))
    (hu : Survive (Active f) h u) (hv : Survive (Active f) h v) :
    Survive (Active f) h (u ++ x :: v) := by
  induction h generalizing u v with
  | zero => exact safe_join f hx (robust_now hp) hu hv
  | succ h ih =>
    refine ⟨safe_join f hx (robust_now hp) hu.1 hv.1, ?_⟩
    intro l r e
    rcases gap_split e with ⟨t, he, hr⟩ | ⟨t, hl, he⟩
    · obtain ⟨y, hy, hs⟩ := hu.2 l t he
      refine ⟨y, hy, ?_⟩
      have hnext : Robust f h (l ++ y :: r) := robust_step hy (e ▸ hp)
      have hnext' : Robust f h ((l ++ y :: t) ++ x :: v) := by
        simpa [hr,List.append_assoc] using hnext
      simpa [hr,List.append_assoc] using ih hnext' hs (survive_down hv)
    · obtain ⟨y, hy, hs⟩ := hv.2 t r he
      refine ⟨y, hy, ?_⟩
      have hnext : Robust f h (l ++ y :: r) := robust_step hy (e ▸ hp)
      have hnext' : Robust f h (u ++ x :: (t ++ y :: r)) := by
        simpa [hl,List.append_assoc] using hnext
      simpa [hl,List.append_assoc] using ih hnext' (survive_down hu) hs

theorem robust_split_iff (f : α → Bool) {h : Nat} {u v : List α} {x : α}
    (hx : f x = true) (hp : Robust f h (u ++ x :: v)) :
    Survive (Active f) h (u ++ x :: v) ↔
    Survive (Active f) h u ∧ Survive (Active f) h v := by
  constructor
  · intro hs
    exact ⟨survive_factor (a := []) (b := x :: v) (by simpa using hs),
      survive_factor (a := u ++ [x]) (b := []) (by simpa [List.append_assoc] using hs)⟩
  · rintro ⟨hu,hv⟩; exact robust_survive_join f hx hp hu hv

-- Maximal active runs, including empty runs.
inductive Decomp (f : α → Bool) : List α → List (List α) → Prop
  | base (u : List α) (hu : u.filter f = []) : Decomp f u [u]
  | next (u : List α) (x : α) (v : List α) (rs : List (List α))
      (hu : u.filter f = []) (hx : f x = true) (hv : Decomp f v rs) :
      Decomp f (u ++ x :: v) (u :: rs)

theorem robust_decomposition_iff (f : α → Bool) {w : List α} {rs : List (List α)}
    (hd : Decomp f w rs) (hp : Robust f h w) :
    Survive (Active f) h w ↔ ∀ u ∈ rs, Survive (Active f) h u := by
  induction hd with
  | base u hu => simp
  | next u x v rs hu hx hd ih =>
    have hpv : Robust f h v := robust_factor (a := u++[x]) (b := [])
      (by simpa [List.append_assoc] using hp)
    rw [robust_split_iff f hx hp, ih hpv]
    simp

-- A specified gap certificate: all untouched runs have one fewer move
-- budget, while the run containing the gap has the full h+1 budget.
inductive GapCert (f : α → Bool) (h : Nat) : List α → List α → Prop
  | base (l r : List α) : Survive (Active f) (h+1) (l++r) → GapCert f h l r
  | left (l t v : List α) (x : α) : f x = true →
      Survive (Active f) (h+1) (l++t) → Survive (Active f) h v →
      GapCert f h l (t++x::v)
  | right (u l r : List α) (x : α) : f x = true →
      Survive (Active f) h u → GapCert f h l r → GapCert f h (u++x::l) r

theorem gap_certificate (f : α → Bool) {h : Nat} {l r : List α}
    (hc : GapCert f h l r) (hr : Robust f (h+1) (l++r)) :
    ∃ x, Active f x ∧ Survive (Active f) h (l++x::r) := by
  induction hc with
  | base l r hs => exact hs.2 l r rfl
  | left l t v x hx hs hv =>
    obtain ⟨y,hy,hy'⟩ := hs.2 l t rfl
    have hnext := robust_step hy hr
    refine ⟨y,hy,?_⟩
    have hr' : Robust f h ((l++y::t)++x::v) := by
      simpa [List.append_assoc] using hnext
    simpa [List.append_assoc] using robust_survive_join f hx hr' hy' hv
  | right u l r x hx hu hc ih =>
    have htail : Robust f (h+1) (l++r) := robust_factor (a := u++[x]) (b := [])
      (by simpa [List.append_assoc] using hr)
    obtain ⟨y,hy,hy'⟩ := ih htail
    have hr' : Robust f h (u++x::(l++y::r)) := by
      simpa [List.append_assoc] using robust_step hy hr
    exact ⟨y,hy,by simpa [List.append_assoc] using robust_survive_join f hx hr' hu hy'⟩

-- Every word has a decomposition; the empty active runs are retained.
theorem decomp_exists (f : α → Bool) (w : List α) : ∃ rs, Decomp f w rs := by
  induction w with
  | nil => exact ⟨[[]], Decomp.base [] rfl⟩
  | cons x w ih =>
    obtain ⟨rs, hd⟩ := ih
    by_cases hx : f x = true
    · exact ⟨[] :: rs, Decomp.next [] x w rs rfl hx hd⟩
    · have hfx : f x = false := Bool.eq_false_iff.mpr hx
      cases hd with
      | base _ => exact ⟨[x :: w], Decomp.base (x :: w) (by simp_all)⟩
      | next u y v rs hu hy hd =>
        exact ⟨(x :: u) :: rs, Decomp.next (x :: u) y v rs (by simp [hfx, hu]) hy hd⟩

theorem survive_mono {A B : α → Prop} (hAB : ∀ x, A x → B x)
    {h : Nat} {w : List α} (hs : Survive A h w) : Survive B h w := by
  induction h generalizing w with
  | zero => exact hs
  | succ h ih =>
    refine ⟨hs.1, ?_⟩
    intro l r e
    obtain ⟨x, hx, hc⟩ := hs.2 l r e
    exact ⟨x, hAB x hx, ih hc⟩

-- A different robust frozen palette may certify each adversarial gap.
theorem unrestricted_gap_cover {h : Nat} {w : List α} (hs : Safe w)
    (hc : ∀ l r, w = l++r → ∃ f : α → Bool,
      Robust f (h+1) w ∧ GapCert f h l r) :
    Survive (fun _ => True) (h+1) w := by
  refine ⟨hs, ?_⟩
  intro l r e
  obtain ⟨f,hr,hg⟩ := hc l r e
  obtain ⟨x,_,hx⟩ := gap_certificate f hg (e ▸ hr)
  exact ⟨x,trivial,survive_mono (fun _ _ => trivial) hx⟩

#print axioms cost_bound
#print axioms repair
#print axioms frozen_cost_iff
#print axioms sequential_cost_iff
#print axioms robust_iff_cost
#print axioms robust_decomposition_iff
#print axioms gap_certificate
#print axioms unrestricted_gap_cover
#print axioms decomp_exists
end FrozenMargin33
