import Std

/-! A literal finite-exponent model of linear quotients.  Coordinate 0 of
`Fin (n+1)` is the new variable; the old variables are its successors.
All degree components include arbitrary nonnegative exponents. -/
namespace RelativeLQ44

abbrev Mono (n : Nat) := Fin n → Nat

def Divides {n : Nat} (a b : Mono n) : Prop := ∀ i, a i ≤ b i

def degree {n : Nat} (a : Mono n) : Nat := (List.ofFn a).sum

def bump {n : Nat} (a : Mono n) (i : Fin n) : Mono n :=
  fun j => a j + if j = i then 1 else 0

def QVar {n : Nat} (a b : Mono n) (i : Fin n) : Prop :=
  a i = b i + 1 ∧ ∀ j, j ≠ i → a j ≤ b j

-- Exactly the monomial colon witness condition, for the set of minimal
-- generators. A bounded injective natural rank represents a finite order.
def HasLQ {n : Nat} (S : Mono n → Prop) : Prop :=
  ∃ (r : Subtype S → Nat) (K : Nat),
    (∀ a, r a < K) ∧ Function.Injective r ∧
    ∀ a b, r b < r a → ∃ (c : Subtype S) (i : Fin n),
      r c < r a ∧ QVar c.val a.val i ∧ a.val i < b.val i

def CanAppend {n : Nat} (S : Mono n → Prop) (b : Mono n) : Prop :=
  ∀ a, S a → ∃ c i, S c ∧ QVar c b i ∧ b i < a i

def Equideg {n : Nat} (S : Mono n → Prop) (d : Nat) : Prop :=
  ∀ a, S a → degree a = d

def Shadow {n : Nat} (S : Mono n → Prop) (u : Mono n) : Prop :=
  ∃ (a : Subtype S) (i : Fin n), u = bump a.val i

def InIdeal {n : Nat} (G : Mono n → Prop) (u : Mono n) : Prop :=
  ∃ g, G g ∧ Divides g u

def Component {n : Nat} (G : Mono n → Prop) (d : Nat) (u : Mono n) : Prop :=
  InIdeal G u ∧ degree u = d

@[simp] theorem degree_zero {a : Mono 0} : degree a = 0 := by
  simp [degree]

theorem degree_succ {n : Nat} (a : Mono (n+1)) :
    degree a = a 0 + degree (fun i : Fin n => a i.succ) := by
  simp [degree, List.ofFn_succ]

theorem degree_mono {n : Nat} {a b : Mono n} (h : Divides a b) :
    degree a ≤ degree b := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [degree_succ, degree_succ]
    have ht := ih (a := fun i : Fin n => a i.succ)
      (b := fun i : Fin n => b i.succ) (fun i => h i.succ)
    have h0 := h 0
    omega

theorem divides_degree_eq {n : Nat} {a b : Mono n}
    (h : Divides a b) (hd : degree a = degree b) : a = b := by
  induction n with
  | zero => funext i; exact Fin.elim0 i
  | succ n ih =>
    rw [degree_succ, degree_succ] at hd
    have ht := degree_mono (a := fun i : Fin n => a i.succ)
      (b := fun i : Fin n => b i.succ) (fun i => h i.succ)
    have h0 := h 0
    have eq0 : a 0 = b 0 := by omega
    have eqt : (fun i : Fin n => a i.succ) = (fun i : Fin n => b i.succ) :=
      ih (fun i => h i.succ) (by omega)
    funext j
    exact Fin.cases eq0 (fun i => congrFun eqt i) j

@[simp] theorem bump_same {n : Nat} (a : Mono n) (i : Fin n) :
    bump a i i = a i + 1 := by simp [bump]

@[simp] theorem bump_other {n : Nat} (a : Mono n) {i j : Fin n}
    (h : j ≠ i) : bump a i j = a j := by simp [bump, h]

theorem degree_bump {n : Nat} (a : Mono n) (i : Fin n) :
    degree (bump a i) = degree a + 1 := by
  induction n with
  | zero => exact Fin.elim0 i
  | succ n ih =>
    cases i using Fin.cases with
    | zero =>
      rw [degree_succ, degree_succ]
      have ht : (fun j : Fin n => bump a 0 j.succ) = fun j => a j.succ := by
        funext j
        have hne : j.succ ≠ (0 : Fin (n+1)) := by
          intro h
          have hv := congrArg Fin.val h
          change j.val+1=0 at hv
          omega
        simp [bump,hne]
      rw [ht, bump_same]
      omega
    | succ i =>
      rw [degree_succ, degree_succ]
      have ht : (fun j : Fin n => bump a i.succ j.succ) =
          bump (fun j => a j.succ) i := by
        funext j; simp [bump]
      have hne : (0 : Fin (n+1)) ≠ i.succ := by
        intro h
        have hv := congrArg Fin.val h
        change 0=i.val+1 at hv
        omega
      rw [ht, ih, bump_other a hne]
      omega

theorem divides_bump {n : Nat} (a : Mono n) (i : Fin n) : Divides a (bump a i) := by
  intro j; unfold bump; omega

theorem qvar_divides_bump {n : Nat} {a b : Mono n} {i : Fin n}
    (h : QVar a b i) : Divides a (bump b i) := by
  intro j
  by_cases e : j = i
  · subst j; rw [bump_same, h.1]; exact Nat.le_refl _
  · rw [bump_other b e]; exact h.2 j e

theorem strict_coordinate {n : Nat} {a b : Mono n} (h : Divides a b)
    (hne : a ≠ b) : ∃ i, a i < b i := by
  classical
  apply Classical.byContradiction
  intro hn
  apply hne
  funext i
  apply Nat.le_antisymm (h i)
  exact Nat.le_of_not_gt (fun hl => hn ⟨i,hl⟩)

theorem one_step_of_degree {n : Nat} {a b : Mono n}
    (h : Divides a b) (hd : degree b = degree a + 1) :
    ∃ i, b = bump a i := by
  have hne : a ≠ b := by intro e; rw [e] at hd; omega
  obtain ⟨i, hi⟩ := strict_coordinate h hne
  have hb : Divides (bump a i) b := by
    intro j
    by_cases e : j = i
    · subst j; rw [bump_same]; omega
    · rw [bump_other a e]; exact h j
  refine ⟨i, (divides_degree_eq hb ?_).symm⟩
  rw [degree_bump, hd]

theorem qvar_bump_both {n : Nat} {a b : Mono n} {i : Fin n}
    (h : QVar a b i) (j : Fin n) : QVar (bump a j) (bump b j) i := by
  constructor
  · unfold bump; rw [h.1]; omega
  · intro k hk; unfold bump; have hh := h.2 k hk; omega

theorem qvar_two_bumps {n : Nat} (a : Mono n) {i j : Fin n} (h : i ≠ j) :
    QVar (bump a i) (bump a j) i := by
  constructor
  · rw [bump_same, bump_other a h]
  · intro k hk; rw [bump_other a hk]; exact divides_bump a j k

theorem min_rank {α : Type} (r : α → Nat) (P : α → Prop)
    (h : ∃ x, P x) : ∃ x, P x ∧ ∀ y, P y → r x ≤ r y := by
  classical
  obtain ⟨x, hx⟩ := h
  have aux : ∀ m : Nat, (∃ x, P x ∧ r x = m) →
      ∃ x, P x ∧ ∀ y, P y → r x ≤ r y := by
    intro m
    induction m using Nat.strongRecOn with
    | ind m ih =>
      rintro ⟨x, hx, hr⟩
      by_cases hh : ∃ y, P y ∧ r y < m
      · obtain ⟨y, hy, hl⟩ := hh
        exact ih (r y) hl ⟨y, hy, rfl⟩
      · refine ⟨x, hx, ?_⟩
        intro y hy
        exact Nat.le_of_not_gt (fun hh2 => hh ⟨y,hy,by omega⟩)
  exact aux (r x) ⟨x, hx, rfl⟩

-- Lexicographic packing, valid even when n=0 (then the premises are empty).
theorem packed_lt {a b i j n : Nat} (h : a < b) (hi : i < n) :
    a*n+i < b*n+j := by
  have hh : (a+1)*n ≤ b*n := Nat.mul_le_mul_right n (by omega)
  rw [Nat.add_mul, Nat.one_mul] at hh
  omega

theorem packed_eq_rank {a b i j n : Nat} (hi : i < n) (hj : j < n)
    (h : a*n+i = b*n+j) : a = b := by
  by_cases hh : a = b
  · exact hh
  · rcases Nat.lt_or_gt_of_ne hh with hlt | hgt
    · have := packed_lt (j := j) hlt hi; omega
    · have := packed_lt (j := i) hgt hj; omega

-- Formal one-degree shadow lemma. Earliest parent, then variable, is the
-- order; repeated products are represented by their unique earliest parent.
theorem shadow_hasLQ {n d : Nat} {S : Mono n → Prop}
    (he : Equideg S d) (h : HasLQ S) : HasLQ (Shadow S) := by
  classical
  obtain ⟨r, K, hbound, hinj, hw⟩ := h
  have hmin (u : Subtype (Shadow S)) :
      ∃ a : Subtype S, (∃ i, u.val = bump a.val i) ∧
        ∀ b : Subtype S, (∃ i, u.val = bump b.val i) → r a ≤ r b :=
    min_rank r (fun a => ∃ i, u.val = bump a.val i) u.property
  let p (u : Subtype (Shadow S)) := Classical.choose (hmin u)
  have hparent (u : Subtype (Shadow S)) := Classical.choose_spec (hmin u)
  let ix (u : Subtype (Shadow S)) : Fin n := Classical.choose (hparent u).1
  have hix (u : Subtype (Shadow S)) : u.val = bump (p u).val (ix u) :=
    Classical.choose_spec (hparent u).1
  have hpmin (u : Subtype (Shadow S)) (a : Subtype S) (ha : ∃ i, u.val = bump a.val i) :
      r (p u) ≤ r a := (hparent u).2 a ha
  let rank (u : Subtype (Shadow S)) := r (p u)*n+(ix u).val
  refine ⟨rank, K*n, ?_, ?_, ?_⟩
  · intro u
    exact packed_lt (j := 0) (hbound (p u)) (ix u).isLt
  · intro u v hr
    change r (p u)*n+(ix u).val = r (p v)*n+(ix v).val at hr
    have eqr := packed_eq_rank (ix u).isLt (ix v).isLt hr
    have eqp := hinj eqr
    have eqi : ix u = ix v := by
      apply Fin.ext
      rw [eqr] at hr
      omega
    apply Subtype.ext
    rw [hix u, hix v, eqp, eqi]
  · intro u v hv
    change r (p v)*n+(ix v).val < r (p u)*n+(ix u).val at hv
    have hle : r (p v) ≤ r (p u) := by
      apply Nat.le_of_not_gt
      intro hh
      have z := packed_lt (j := (ix v).val) hh (ix u).isLt
      omega
    rcases Nat.lt_or_eq_of_le hle with hlt | heq
    · obtain ⟨a, i, ha, hq, hdiff⟩ := hw (p u) (p v) hlt
      have hne : i ≠ ix u := by
        intro e
        have hdv : Divides a.val u.val := by
          rw [hix u, ← e]
          exact qvar_divides_bump hq
        have hdu : degree u.val = degree a.val + 1 := by
          rw [hix u, degree_bump, he _ (p u).property, he _ a.property]
        obtain ⟨j, hj⟩ := one_step_of_degree hdv hdu
        have hpm := hpmin u a ⟨j, hj⟩
        omega
      let w : Subtype (Shadow S) := ⟨bump a.val (ix u), ⟨a, ix u, rfl⟩⟩
      have hwmin := hpmin w a ⟨ix u, rfl⟩
      have hrw : r (p w) < r (p u) := by omega
      refine ⟨w, i, packed_lt hrw (ix w).isLt, ?_, ?_⟩
      · change QVar (bump a.val (ix u)) u.val i
        rw [hix u]
        exact qvar_bump_both hq (ix u)
      · rw [hix u, hix v, bump_other _ hne]
        have hvb := divides_bump (p v).val (ix v) i
        omega
    · have hp : p v = p u := hinj heq
      have hij : ix v ≠ ix u := by
        intro hh; rw [heq, hh] at hv; omega
      refine ⟨v, ix v, hv, ?_, ?_⟩
      · rw [hix v, hix u, hp]
        exact qvar_two_bumps (p u).val hij
      · rw [hix v, hix u, hp, bump_same, bump_other _ hij]
        omega


def lower {n : Nat} (u : Mono n) (i : Fin n) : Mono n :=
  fun j => u j - if j = i then 1 else 0

theorem lower_bump {n : Nat} {u : Mono n} {i : Fin n} (hi : 0 < u i) :
    bump (lower u i) i = u := by
  funext j
  by_cases e : j = i
  · subst j; simp [bump,lower]; omega
  · simp [bump,lower,e]

theorem divides_lower {n : Nat} {g u : Mono n} {i : Fin n}
    (h : Divides g u) (hi : g i < u i) : Divides g (lower u i) := by
  intro j
  by_cases e : j=i
  · subst j; simp [lower]; omega
  · simp [lower,e]; exact h j

theorem divides_trans {n : Nat} {a b c : Mono n}
    (h : Divides a b) (h' : Divides b c) : Divides a c :=
  fun i => Nat.le_trans (h i) (h' i)

theorem component_equideg {n d : Nat} (G : Mono n → Prop) :
    Equideg (Component G d) d := fun _ h => h.2

-- No truncation: once all generators have degree at most d, the next
-- ordinary homogeneous component is exactly the entire shadow.
theorem component_step {n d : Nat} {G : Mono n → Prop}
    (hg : ∀ g, G g → degree g ≤ d) :
    Component G (d+1) = Shadow (Component G d) := by
  funext u
  apply propext
  constructor
  · rintro ⟨⟨g,hg',hgu⟩,hdu⟩
    have hne : g ≠ u := by
      intro e; have hh := hg g hg'; rw [e,hdu] at hh; omega
    obtain ⟨i,hi⟩ := strict_coordinate hgu hne
    have hb := lower_bump (Nat.zero_lt_of_lt hi)
    have hd := degree_bump (lower u i) i
    rw [hb,hdu] at hd
    exact ⟨⟨lower u i,⟨⟨g,hg',divides_lower hgu hi⟩,by omega⟩⟩,i,hb.symm⟩
  · rintro ⟨a,i,ha⟩
    obtain ⟨⟨g,hg',hga⟩,hda⟩ := a.property
    rw [ha]
    exact ⟨⟨g,hg',divides_trans hga (divides_bump a.val i)⟩,by rw [degree_bump,hda]⟩

theorem component_tail_hasLQ {n d : Nat} {G : Mono n → Prop}
    (hg : ∀ g, G g → degree g ≤ d) (h : HasLQ (Component G d)) :
    ∀ k, HasLQ (Component G (d+k)) := by
  intro k
  induction k with
  | zero => simpa using h
  | succ k ih =>
    rw [Nat.add_succ,component_step (d:=d+k) (G:=G) (fun g hh => by have := hg g hh; omega)]
    exact shadow_hasLQ (component_equideg G) ih

def tail {n : Nat} (u : Mono (n+1)) : Mono n := fun i => u i.succ

def lift {n : Nat} (k : Nat) (a : Mono n) : Mono (n+1) := Fin.cases k a

@[simp] theorem lift_zero {n : Nat} (k : Nat) (a : Mono n) : lift k a 0 = k := rfl
@[simp] theorem lift_succ {n : Nat} (k : Nat) (a : Mono n) (i : Fin n) :
    lift k a i.succ = a i := rfl
@[simp] theorem tail_lift {n : Nat} (k : Nat) (a : Mono n) : tail (lift k a) = a := rfl

theorem lift_reconstruct {n : Nat} (u : Mono (n+1)) : lift (u 0) (tail u) = u := by
  funext i; exact Fin.cases rfl (fun _ => rfl) i

theorem degree_tail {n : Nat} (u : Mono (n+1)) : degree u = u 0 + degree (tail u) :=
  degree_succ u

@[simp] theorem degree_lift {n : Nat} (k : Nat) (a : Mono n) : degree (lift k a) = k+degree a := by
  rw [degree_tail,lift_zero,tail_lift]

def Lift {n : Nat} (k : Nat) (S : Mono n → Prop) (u : Mono (n+1)) : Prop :=
  u 0 = k ∧ S (tail u)

theorem lift_mem {n k : Nat} {S : Mono n → Prop} {a : Mono n} (h : S a) :
    Lift k S (lift k a) := ⟨rfl,h⟩

theorem lift_eq {n k : Nat} {S : Mono n → Prop} {u : Mono (n+1)} (h : Lift k S u) :
    lift k (tail u) = u := by rw [← h.1,lift_reconstruct]

theorem divides_lift {n k l : Nat} {a b : Mono n} (h : k≤l) (hab : Divides a b) :
    Divides (lift k a) (lift l b) := fun i => Fin.cases h hab i

theorem divides_tail {n : Nat} {a b : Mono (n+1)} (h : Divides a b) :
    Divides (tail a) (tail b) := fun i => h i.succ

theorem qvar_lift {n k : Nat} {a b : Mono n} {i : Fin n} (h : QVar a b i) :
    QVar (lift k a) (lift k b) i.succ := by
  constructor
  · exact h.1
  · intro j hj
    cases j using Fin.cases with
    | zero => exact Nat.le_refl k
    | succ j =>
      exact h.2 j (fun e => hj (congrArg Fin.succ e))

theorem lift_hasLQ {n k : Nat} {S : Mono n → Prop} (h : HasLQ S) : HasLQ (Lift k S) := by
  obtain ⟨r,K,hb,hinj,hw⟩ := h
  let p (u : Subtype (Lift k S)) : Subtype S := ⟨tail u.val,u.property.2⟩
  let rank (u : Subtype (Lift k S)) := r (p u)
  refine ⟨rank,K,fun u => hb (p u),?_,?_⟩
  · intro a b hr
    have he := congrArg Subtype.val (hinj hr)
    apply Subtype.ext
    rw [← lift_eq a.property,← lift_eq b.property]
    exact congrArg (lift k) he
  · intro a b hr
    obtain ⟨c,i,hc,hq,hi⟩ := hw (p a) (p b) hr
    let w : Subtype (Lift k S) := ⟨lift k c.val,lift_mem c.property⟩
    refine ⟨w,i.succ,hc,?_,hi⟩
    change QVar (lift k c.val) a.val i.succ
    rw [← lift_eq a.property]
    exact qvar_lift hq

def Union {n : Nat} (S T : Mono n → Prop) : Mono n → Prop := fun u => S u ∨ T u

theorem union_hasLQ {n : Nat} {S T : Mono n → Prop}
    (hS : HasLQ S) (hT : HasLQ T) (hdisj : ∀ u, S u → ¬T u)
    (hcross : ∀ u v, T u → S v → ∃ w i, S w ∧ QVar w u i ∧ u i < v i) :
    HasLQ (Union S T) := by
  classical
  obtain ⟨r,K,hb,hi,hw⟩ := hS
  obtain ⟨s,L,gb,gi,gw⟩ := hT
  let rank (u : Subtype (Union S T)) : Nat :=
    if h : S u.val then r ⟨u.val,h⟩ else K+s ⟨u.val,u.property.resolve_left h⟩
  have rs (u : Subtype (Union S T)) (h : S u.val) : rank u = r ⟨u.val,h⟩ := by
    simp [rank,h]
  have rt (u : Subtype (Union S T)) (h : T u.val) : rank u = K+s ⟨u.val,h⟩ := by
    have hn : ¬S u.val := fun hs => hdisj _ hs h
    simp [rank,hn]
  refine ⟨rank,K+L,?_,?_,?_⟩
  · intro u; rcases u.property with h|h
    · rw [rs u h]; have := hb ⟨u.val,h⟩; omega
    · rw [rt u h]; have := gb ⟨u.val,h⟩; omega
  · intro a b hr
    rcases a.property with ha|ha <;> rcases b.property with hbb|hbb
    · rw [rs a ha,rs b hbb] at hr
      apply Subtype.ext
      exact congrArg (fun u : Subtype S => u.val) (hi hr)
    · rw [rs a ha,rt b hbb] at hr
      have := hb ⟨a.val,ha⟩; omega
    · rw [rt a ha,rs b hbb] at hr
      have := hb ⟨b.val,hbb⟩; omega
    · rw [rt a ha,rt b hbb] at hr
      have hh : s ⟨a.val,ha⟩ = s ⟨b.val,hbb⟩ := by omega
      apply Subtype.ext
      exact congrArg (fun u : Subtype T => u.val) (gi hh)
  · intro a b hr
    rcases a.property with ha|ha <;> rcases b.property with hbb|hbb
    · rw [rs a ha,rs b hbb] at hr
      obtain ⟨c,i,hc,hq,hd⟩ := hw ⟨a.val,ha⟩ ⟨b.val,hbb⟩ hr
      let w : Subtype (Union S T) := ⟨c.val,Or.inl c.property⟩
      refine ⟨w,i,?_,hq,hd⟩
      rw [rs w c.property,rs a ha]; exact hc
    · rw [rs a ha,rt b hbb] at hr
      have := hb ⟨a.val,ha⟩; omega
    · obtain ⟨w,i,hs,hq,hd⟩ := hcross a.val b.val ha hbb
      let c : Subtype (Union S T) := ⟨w,Or.inl hs⟩
      refine ⟨c,i,?_,hq,hd⟩
      rw [rs c hs,rt a ha]
      change r ⟨w,hs⟩ < K+s ⟨a.val,ha⟩
      have := hb ⟨w,hs⟩; omega
    · rw [rt a ha,rt b hbb] at hr
      have hh : s ⟨b.val,hbb⟩ < s ⟨a.val,ha⟩ := by omega
      obtain ⟨c,i,hc,hq,hd⟩ := gw ⟨a.val,ha⟩ ⟨b.val,hbb⟩ hh
      let w : Subtype (Union S T) := ⟨c.val,Or.inr c.property⟩
      refine ⟨w,i,?_,hq,hd⟩
      rw [rt w c.property,rt a ha]
      change K+s c < K+s ⟨a.val,ha⟩
      omega

-- First yB, then x-shadow of A: cross-block witnesses always use y.
theorem layered_hasLQ {n d : Nat} {A B : Mono n → Prop}
    (hA : HasLQ A) (hB : HasLQ B) (he : Equideg A d)
    (hab : ∀ a, A a → B a) :
    HasLQ (Union (Lift 1 B) (Lift 0 (Shadow A))) := by
  apply union_hasLQ (lift_hasLQ hB) (lift_hasLQ (shadow_hasLQ he hA))
  · intro u hu hv; have h1 := hu.1; have h0 := hv.1; omega
  · intro u v hu hv
    obtain ⟨a,j,ha⟩ := hu.2
    refine ⟨lift 1 a.val,0,lift_mem (hab _ a.property),?_,?_⟩
    · constructor
      · rw [lift_zero,hu.1]
      · intro k hk
        cases k using Fin.cases with
        | zero => exact False.elim (hk rfl)
        | succ k =>
          change a.val k ≤ tail u k
          rw [ha]; exact divides_bump a.val j k
    · rw [hu.1,hv.1]; decide


def Difference {n : Nat} (B A : Mono n → Prop) : Mono n → Prop := fun b => B b ∧ ¬A b

def Gen {n : Nat} (A B : Mono n → Prop) : Mono (n+1) → Prop :=
  Union (Lift 0 A) (Lift 1 (Difference B A))

theorem gen_degrees {n d : Nat} {A B : Mono n → Prop}
    (ha : Equideg A d) (hb : Equideg B d) {g : Mono (n+1)} (hg : Gen A B g) :
    degree g = d ∨ degree g = d+1 := by
  rcases hg with h|h
  · left; rw [degree_tail,h.1,ha _ h.2]; omega
  · right; rw [degree_tail,h.1,hb _ h.2.1]; omega

theorem gen_antichain {n d : Nat} {A B : Mono n → Prop}
    (ha : Equideg A d) (hb : Equideg B d) {g h : Mono (n+1)}
    (hg : Gen A B g) (hh : Gen A B h) (hd : Divides g h) : g=h := by
  have h0 := hd 0
  have ht := divides_tail hd
  rcases hg with gg|gg <;> rcases hh with hg|hg
  · apply divides_degree_eq hd
    rw [degree_tail,degree_tail,gg.1,hg.1,ha _ gg.2,ha _ hg.2]
  · have et : tail g = tail h := divides_degree_eq ht (by rw [ha _ gg.2,hb _ hg.2.1])
    exact False.elim (hg.2.2 (et ▸ gg.2))
  · rw [gg.1,hg.1] at h0; omega
  · apply divides_degree_eq hd
    rw [degree_tail,degree_tail,gg.1,hg.1,hb _ gg.2.1,hb _ hg.2.1]

theorem component_base {n d : Nat} {A B : Mono n → Prop}
    (ha : Equideg A d) (hb : Equideg B d) :
    Component (Gen A B) d = Lift 0 A := by
  funext u; apply propext; constructor
  · rintro ⟨⟨g,hg,hgu⟩,hdu⟩
    have hm := degree_mono hgu
    rcases hg with h|h
    · have hgd : degree g = d := by rw [degree_tail,h.1,ha _ h.2]; omega
      have eq := divides_degree_eq hgu (hgd.trans hdu.symm)
      exact eq ▸ h
    · have hgd : degree g = d+1 := by rw [degree_tail,h.1,hb _ h.2.1]; omega
      omega
  · intro hu
    exact ⟨⟨u,Or.inl hu,fun _ => Nat.le_refl _⟩,by rw [degree_tail,hu.1,ha _ hu.2]; omega⟩

theorem bump_lift_zero {n : Nat} (k : Nat) (a : Mono n) :
    bump (lift k a) 0 = lift (k+1) a := by
  funext j
  cases j using Fin.cases with
  | zero => simp
  | succ j =>
    have hn : j.succ ≠ (0 : Fin (n+1)) := by
      intro h; have hh := congrArg Fin.val h; change j.val+1=0 at hh; omega
    simp [bump,hn]

theorem bump_lift_succ {n : Nat} (k : Nat) (a : Mono n) (i : Fin n) :
    bump (lift k a) i.succ = lift k (bump a i) := by
  funext j
  cases j using Fin.cases with
  | zero =>
    have hn : (0 : Fin (n+1)) ≠ i.succ := by
      intro h; have hh := congrArg Fin.val h; change 0=i.val+1 at hh; omega
    simp [bump,hn]
  | succ j => simp [bump]

theorem component_next {n d : Nat} {A B : Mono n → Prop}
    (ha : Equideg A d) (hb : Equideg B d) (hab : ∀ a, A a → B a) :
    Component (Gen A B) (d+1) = Union (Lift 1 B) (Lift 0 (Shadow A)) := by
  funext u; apply propext; constructor
  · rintro ⟨⟨g,hg,hgu⟩,hdu⟩
    rcases hg with h|h
    · have hgd : degree g = d := by rw [degree_tail,h.1,ha _ h.2]; omega
      obtain ⟨i,hi⟩ := one_step_of_degree hgu (by omega)
      rw [hi,← lift_eq h]
      cases i using Fin.cases with
      | zero => rw [bump_lift_zero]; exact Or.inl (lift_mem (hab _ h.2))
      | succ i =>
        rw [bump_lift_succ]
        exact Or.inr (lift_mem ⟨⟨tail g,h.2⟩,i,rfl⟩)
    · have hgd : degree g = d+1 := by rw [degree_tail,h.1,hb _ h.2.1]; omega
      have eq := divides_degree_eq hgu (hgd.trans hdu.symm)
      rw [← eq]; exact Or.inl ⟨h.1,h.2.1⟩
  · intro hu
    rcases hu with h|h
    · have hd : degree u = d+1 := by rw [degree_tail,h.1,hb _ h.2]; omega
      refine ⟨?_,hd⟩
      by_cases hA : A (tail u)
      · refine ⟨lift 0 (tail u),Or.inl (lift_mem hA),?_⟩
        rw [← lift_eq h]
        exact divides_lift (by decide) (fun _ => Nat.le_refl _)
      · exact ⟨u,Or.inr ⟨h.1,h.2,hA⟩,fun _ => Nat.le_refl _⟩
    · obtain ⟨a,i,hi⟩ := h.2
      refine ⟨⟨lift 0 a.val,Or.inl (lift_mem a.property),?_⟩,?_⟩
      · rw [← lift_eq h,hi]; exact divides_lift (by decide) (divides_bump a.val i)
      · rw [degree_tail,h.1,hi,degree_bump,ha _ a.property]; omega

theorem empty_hasLQ {n : Nat} {S : Mono n → Prop} (h : ∀ u, ¬S u) : HasLQ S := by
  exact ⟨fun _ => 0,0,fun u => False.elim (h u.val u.property),
    fun a => False.elim (h a.val a.property),fun a => False.elim (h a.val a.property)⟩

-- All natural degrees, including empty lower components and every higher
-- ordinary homogeneous component, not only the squarefree components.
theorem all_components {n d : Nat} {A B : Mono n → Prop}
    (ha : Equideg A d) (hb : Equideg B d) (hab : ∀ a, A a → B a)
    (hA : HasLQ A) (hB : HasLQ B) : ∀ k, HasLQ (Component (Gen A B) k) := by
  intro k
  by_cases hk : k < d
  · apply empty_hasLQ
    rintro u ⟨⟨g,hg,hgu⟩,hd⟩
    have hm := degree_mono hgu
    rcases gen_degrees ha hb hg with h|h <;> omega
  · by_cases eq : k=d
    · subst k; rw [component_base ha hb]; exact lift_hasLQ hA
    · have hg : ∀ g, Gen A B g → degree g ≤ d+1 := by
        intro g h; rcases gen_degrees ha hb h with h|h <;> omega
      have hnext : HasLQ (Component (Gen A B) (d+1)) := by
        rw [component_next ha hb hab]; exact layered_hasLQ hA hB ha hab
      have h := component_tail_hasLQ hg hnext (k-(d+1))
      have hrew : d+1+(k-(d+1))=k := by omega
      rwa [hrew] at h


-- If no upper-layer generator can be a variable-quotient witness for a
-- lower one, a global LQ order forces the earliest upper generator to be
-- appendable after the ENTIRE lower layer. Strong induction on rank handles
-- the lower generators that lie after it; no degree-sorting lemma is assumed.
theorem first_upper_appendable {n : Nat} {P Q : Mono n → Prop}
    (hdisj : ∀ a, P a → ¬Q a)
    (hno : ∀ a b i, P a → Q b → ¬QVar b a i)
    (hne : ∃ b, Q b) (h : HasLQ (Union P Q)) :
    ∃ b, Q b ∧ CanAppend P b := by
  obtain ⟨r,K,hb,hinj,hw⟩ := h
  have hex : ∃ b : Subtype (Union P Q), Q b.val := by
    obtain ⟨b,hb⟩ := hne; exact ⟨⟨b,Or.inr hb⟩,hb⟩
  obtain ⟨b,hqb,hmin⟩ := min_rank r (fun b => Q b.val) hex
  refine ⟨b.val,hqb,?_⟩
  have aux : ∀ m : Nat, ∀ a : Subtype (Union P Q),
      P a.val → r a = m → ∃ w j, P w ∧ QVar w b.val j ∧ b.val j < a.val j := by
    intro m
    induction m using Nat.strongRecOn with
    | ind m ih =>
      intro a ha hr
      by_cases hh : r a < r b
      · obtain ⟨c,j,hc,hq,hd⟩ := hw b a hh
        have hp : P c.val := by
          rcases c.property with hp|hq
          · exact hp
          · have := hmin c hq; omega
        exact ⟨c.val,j,hp,hq,hd⟩
      · have hba : r b < r a := by
          by_cases eq : r a = r b
          · have eq' := hinj eq
            exact False.elim (hdisj _ ha (eq'.symm ▸ hqb))
          · omega
        obtain ⟨c,i,hc,hq,hd⟩ := hw a b hba
        have hp : P c.val := by
          rcases c.property with hp|hq'
          · exact hp
          · exact False.elim (hno a.val c.val i ha hq' hq)
        obtain ⟨w,j,hpw,hqw,hdw⟩ := ih (r c) (by omega) c hp rfl
        have hne : j ≠ i := by
          intro e; subst j
          have hh := hq.1
          omega
        have hca := hq.2 j hne
        exact ⟨w,j,hpw,hqw,by omega⟩
  intro a ha
  exact aux (r ⟨a,Or.inl ha⟩) ⟨a,Or.inl ha⟩ ha rfl

theorem no_upper_witness {n d : Nat} {A B : Mono n → Prop}
    (ha : Equideg A d) (hb : Equideg B d)
    {a b : Mono (n+1)} (hA : Lift 0 A a) (hB : Lift 1 (Difference B A) b)
    (i : Fin (n+1)) : ¬QVar b a i := by
  intro hq
  cases i using Fin.cases with
  | zero =>
    have ht : Divides (tail b) (tail a) := by
      intro j
      apply hq.2 j.succ
      intro e; have hh := congrArg Fin.val e; change j.val+1=0 at hh; omega
    have eq := divides_degree_eq ht (by rw [hb _ hB.2.1,ha _ hA.2])
    exact hB.2.2 (eq.symm ▸ hA.2)
  | succ i =>
    have hn : (0 : Fin (n+1)) ≠ i.succ := by
      intro e; have hh := congrArg Fin.val e; change 0=i.val+1 at hh; omega
    have hh := hq.2 0 hn
    rw [hB.1,hA.1] at hh
    omega

theorem append_project {n : Nat} {A : Mono n → Prop} {b : Mono (n+1)}
    (hb : b 0 = 1) (h : CanAppend (Lift 0 A) b) : CanAppend A (tail b) := by
  intro a ha
  obtain ⟨c,i,hc,hq,hd⟩ := h (lift 0 a) (lift_mem ha)
  cases i using Fin.cases with
  | zero => have hh := hq.1; rw [hc.1,hb] at hh; omega
  | succ i =>
    refine ⟨tail c,i,hc.2,?_,hd⟩
    constructor
    · exact hq.1
    · intro j hj
      exact hq.2 j.succ (fun e => hj (Fin.succ_inj.mp e))

theorem blocked_global {n d : Nat} {A B : Mono n → Prop}
    (ha : Equideg A d) (hb : Equideg B d)
    (hproper : ∃ b, Difference B A b)
    (hblocked : ∀ b, Difference B A b → ¬CanAppend A b) : ¬HasLQ (Gen A B) := by
  intro h
  have hdisj : ∀ a, Lift 0 A a → ¬Lift 1 (Difference B A) a := by
    intro a ha hb; have x := ha.1; have y := hb.1; omega
  have hne : ∃ b, Lift 1 (Difference B A) b := by
    obtain ⟨b,hb⟩ := hproper; exact ⟨lift 1 b,lift_mem hb⟩
  obtain ⟨b,hb',happ⟩ := first_upper_appendable hdisj
    (fun _ _ i hA hB => no_upper_witness ha hb hA hB i) hne h
  exact hblocked _ hb'.2 (append_project hb'.1 happ)

theorem relative_obstruction {n d : Nat} {A B : Mono n → Prop}
    (ha : Equideg A d) (hb : Equideg B d) (hab : ∀ a, A a → B a)
    (hA : HasLQ A) (hB : HasLQ B)
    (hproper : ∃ b, Difference B A b)
    (hblocked : ∀ b, Difference B A b → ¬CanAppend A b) :
    (∀ g h, Gen A B g → Gen A B h → Divides g h → g=h) ∧
    (∀ k, HasLQ (Component (Gen A B) k)) ∧ ¬HasLQ (Gen A B) :=
  ⟨fun _ _ => gen_antichain ha hb, all_components ha hb hab hA hB,
    blocked_global ha hb hproper hblocked⟩


def Enumerated {n m : Nat} (f : Fin m → Mono n) : Mono n → Prop := fun u => ∃ j, f j = u

theorem enumerated_hasLQ {n m : Nat} {f : Fin m → Mono n}
    (hinj : Function.Injective f)
    (hw : ∀ i j : Fin m, j.val < i.val → ∃ (k : Fin m) (s : Fin n),
      k.val < i.val ∧ QVar (f k) (f i) s ∧ f i s < f j s) : HasLQ (Enumerated f) := by
  classical
  let ix (u : Subtype (Enumerated f)) : Fin m := Classical.choose u.property
  have hix (u : Subtype (Enumerated f)) : f (ix u) = u.val := Classical.choose_spec u.property
  have huniq (i : Fin m) (h : Enumerated f (f i)) : ix ⟨f i,h⟩ = i :=
    hinj (hix ⟨f i,h⟩)
  let rank (u : Subtype (Enumerated f)) := (ix u).val
  refine ⟨rank,m,fun u => (ix u).isLt,?_,?_⟩
  · intro a b hr
    have he : ix a = ix b := Fin.ext hr
    apply Subtype.ext; rw [← hix a,← hix b,he]
  · intro a b hr
    obtain ⟨k,s,hk,hq,hd⟩ := hw (ix a) (ix b) hr
    let c : Subtype (Enumerated f) := ⟨f k,⟨k,rfl⟩⟩
    refine ⟨c,s,?_,?_,?_⟩
    · change (ix c).val < (ix a).val
      rw [huniq k ⟨k,rfl⟩]; exact hk
    · change QVar (f k) a.val s; rw [← hix a]; exact hq
    · rw [← hix a,← hix b]; exact hd

def squarefree (l : List Nat) : Mono 6 := fun i => if l.contains (i.val+1) then 1 else 0

def aSupports : Fin 4 → List Nat := fun i => #[[1,4,6],[4,5,6],[1,2,6],[1,3,4]][i.val]!
def bSupports : Fin 9 → List Nat := fun i =>
  #[[2,3,4],[2,3,6],[3,5,6],[4,5,6],[2,3,5],[1,3,5],[1,3,4],[1,4,6],[1,2,6]][i.val]!

def aList (i : Fin 4) : Mono 6 := squarefree (aSupports i)
def bList (i : Fin 9) : Mono 6 := squarefree (bSupports i)
def A : Mono 6 → Prop := Enumerated aList
def B : Mono 6 → Prop := Enumerated bList

instance {n : Nat} (a b : Mono n) (i : Fin n) : Decidable (QVar a b i) := by
  unfold QVar; infer_instance
instance {n : Nat} (a b : Mono n) : Decidable (a=b) := by
  apply decidable_of_iff (∀ i, a i=b i)
  exact ⟨fun h => funext h,fun h i => congrFun h i⟩

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finite_A_inj : ∀ i j : Fin 4, aList i = aList j → i=j := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finite_B_inj : ∀ i j : Fin 9, bList i = bList j → i=j := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finite_A_witness : ∀ i j : Fin 4, j.val<i.val → ∃ (k : Fin 4) (s : Fin 6),
      k.val<i.val ∧ QVar (aList k) (aList i) s ∧ aList i s<aList j s := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finite_B_witness : ∀ i j : Fin 9, j.val<i.val → ∃ (k : Fin 9) (s : Fin 6),
      k.val<i.val ∧ QVar (bList k) (bList i) s ∧ bList i s<bList j s := by decide

set_option maxRecDepth 10000 in
theorem finite_A_deg : ∀ i : Fin 4, degree (aList i)=3 := by decide
set_option maxRecDepth 10000 in
theorem finite_B_deg : ∀ i : Fin 9, degree (bList i)=3 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finite_subset : ∀ i : Fin 4, ∃ j : Fin 9, bList j=aList i := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finite_proper : ∃ j : Fin 9, ∀ i : Fin 4, aList i ≠ bList j := by decide

-- Explicit quantified nonappendability test: for each new monomial there
-- is an old one for which all potential old variable witnesses fail.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finite_blocked : ∀ j : Fin 9, (∀ i : Fin 4, aList i ≠ bList j) →
    ∃ i : Fin 4, ∀ (k : Fin 4) (s : Fin 6),
       ¬(QVar (aList k) (bList j) s ∧ bList j s<aList i s) := by decide

theorem A_equideg : Equideg A 3 := by
  rintro a ⟨i,rfl⟩; exact finite_A_deg i

theorem B_equideg : Equideg B 3 := by
  rintro b ⟨j,rfl⟩; exact finite_B_deg j

theorem A_subset_B : ∀ a, A a → B a := by
  rintro a ⟨i,rfl⟩; exact finite_subset i

theorem B_proper : ∃ b, Difference B A b := by
  obtain ⟨j,hj⟩ := finite_proper
  exact ⟨bList j,⟨j,rfl⟩,fun ⟨i,hi⟩ => hj i hi⟩

theorem B_blocked : ∀ b, Difference B A b → ¬CanAppend A b := by
  rintro b ⟨⟨j,rfl⟩,hn⟩ happ
  have hne : ∀ i : Fin 4, aList i ≠ bList j := fun i hi => hn ⟨i,hi⟩
  obtain ⟨i,hi⟩ := finite_blocked j hne
  obtain ⟨c,s,⟨k,rfl⟩,hq,hd⟩ := happ (aList i) ⟨i,rfl⟩
  exact hi k s ⟨hq,hd⟩

-- Coordinates 1..6 (successors of Fin 6) are x_1..x_6; coordinate 0
-- is x_7. G is the literal minimal-generator set of the published ideal.
def G : Mono 7 → Prop := Gen A B

theorem explicit_counterexample :
    (∀ g h, G g → G h → Divides g h → g=h) ∧
    (∀ k : Nat, HasLQ (Component G k)) ∧ ¬HasLQ G :=
  relative_obstruction A_equideg B_equideg A_subset_B
    (enumerated_hasLQ finite_A_inj finite_A_witness)
    (enumerated_hasLQ finite_B_inj finite_B_witness) B_proper B_blocked

-- Literal nine-generator list, in the manuscript's notation (0 = x_7).
def gSupports : Fin 9 → List Nat := fun i =>
  #[[1,4,6],[4,5,6],[1,2,6],[1,3,4],[0,2,3,4],[0,2,3,6],
    [0,3,5,6],[0,2,3,5],[0,1,3,5]][i.val]!
def gList (i : Fin 9) : Mono 7 := fun j => if (gSupports i).contains j.val then 1 else 0

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem literal_lower : ∀ i : Fin 4, ∃ j : Fin 9, gList j=lift 0 (aList i) := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem literal_upper : ∀ i : Fin 9, (∀ j : Fin 4, aList j ≠ bList i) →
    ∃ j : Fin 9, gList j=lift 1 (bList i) := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem literal_reverse : ∀ i : Fin 9,
    (∃ j : Fin 4, gList i=lift 0 (aList j)) ∨
    (∃ j : Fin 9, gList i=lift 1 (bList j) ∧ ∀ k : Fin 4, aList k ≠ bList j) := by decide

theorem G_literal : G = Enumerated gList := by
  funext u; apply propext; constructor
  · intro hu
    rcases hu with h|h
    · obtain ⟨i,hi⟩ := h.2
      obtain ⟨j,hj⟩ := literal_lower i
      refine ⟨j,?_⟩
      rw [hj,hi,lift_eq h]
    · obtain ⟨⟨i,hi⟩,hn⟩ := h.2
      obtain ⟨j,hj⟩ := literal_upper i (fun k hk => hn ⟨k,hk.trans hi⟩)
      refine ⟨j,?_⟩
      rw [hj,hi,lift_eq h]
  · rintro ⟨i,rfl⟩
    rcases literal_reverse i with h|h
    · obtain ⟨j,hj⟩ := h
      rw [hj]
      exact Or.inl (lift_mem ⟨j,rfl⟩)
    · obtain ⟨j,hj,hn⟩ := h
      rw [hj]
      exact Or.inr (lift_mem ⟨⟨j,rfl⟩,fun ⟨k,hk⟩ => hn k hk⟩)

theorem literal_counterexample :
    (∀ g h, Enumerated gList g → Enumerated gList h → Divides g h → g=h) ∧
    (∀ k : Nat, HasLQ (Component (Enumerated gList) k)) ∧
    ¬HasLQ (Enumerated gList) := by
  rw [← G_literal]; exact explicit_counterexample

#print axioms shadow_hasLQ
#print axioms component_step
#print axioms all_components
#print axioms first_upper_appendable
#print axioms relative_obstruction
#print axioms finite_A_witness
#print axioms finite_B_witness
#print axioms finite_blocked
#print axioms explicit_counterexample
#print axioms literal_counterexample
end RelativeLQ44
