import Std

/-! A commutative, nonassociative, infinite unital F2 algebra with a
nonadditive brachymorphism to F2.  Coefficient 0 denotes the generator;
positive coefficients denote unordered grafts of smaller indices.
The proof uses the maximum *index* filtration, not the height filtration. -/
namespace CommBrachy22

set_option maxHeartbeats 1000000
set_option linter.unusedSimpArgs false

def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n + n+1

theorem tri_step (n : Nat) : tri (n+1) = tri n + n+1 := rfl

theorem tri_lower (n : Nat) : n ≤ tri n := by
  induction n with
  | zero => decide
  | succ n ih => rw [tri_step]; omega

theorem tri_mono {n m : Nat} (h : n ≤ m) : tri n ≤ tri m := by
  induction m with
  | zero =>
    have he : n = 0 := by omega
    subst n
    exact Nat.le_refl _
  | succ m ih =>
    by_cases h' : n ≤ m
    · have h'' := ih h'
      rw [tri_step]; omega
    · have : n = m+1 := by omega
      subst n; exact Nat.le_refl _

def code (i j : Nat) : Nat := 1 + tri j + i

theorem code_gt (i j : Nat) : j < code i j := by
  unfold code; have := tri_lower j; omega

theorem code_inj {i j a b : Nat} (hij : i ≤ j) (hab : a ≤ b)
    (he : code i j = code a b) : i = a ∧ j = b := by
  have hj : j = b := by
    by_cases hn : j = b
    · exact hn
    · rcases Nat.lt_or_gt_of_ne hn with hl | hg
      · have h := tri_mono (show j+1 ≤ b by omega)
        rw [tri_step] at h
        unfold code at he; omega
      · have h := tri_mono (show b+1 ≤ j by omega)
        rw [tri_step] at h
        unfold code at he; omega
  subst b
  unfold code at he; exact ⟨by omega, rfl⟩

-- Every positive integer is a unique pair of smaller indices (existence
-- is useful to identify the basis with unordered one-generator trees).
theorem code_exists (n : Nat) (hn : 0 < n) : ∃ i j, i ≤ j ∧ code i j = n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hn' : 0 < n
    · obtain ⟨i,j,hij,he⟩ := ih hn'
      by_cases hi : i < j
      · exact ⟨i+1,j,by omega,by unfold code at *; omega⟩
      · have : i = j := by omega
        subst i
        exact ⟨0,j+1,by omega,by rw [code,tri_step]; unfold code at he; omega⟩
    · have : n = 0 := by omega
      subst n; exact ⟨0,0,by omega,rfl⟩

abbrev Coeff := Nat → Bool
abbrev Raw := Bool × Coeff

def zero : Raw := (false, fun _ => false)
def one : Raw := (true, fun _ => false)
def scalar (c : Bool) : Raw := (c, fun _ => false)
def add (p q : Raw) : Raw := (p.1 ^^ q.1, fun i => p.2 i ^^ q.2 i)
def shift (p : Raw) (c : Bool) : Raw := (p.1 ^^ c,p.2)
def nz (p : Raw) : Prop := ∃ i, p.2 i = true
def bound (h : Nat) (p : Raw) : Prop := ∀ i, h ≤ i → p.2 i = false

def mixed (p q : Coeff) (i j : Nat) : Bool :=
  if i = j then p i && q j else (p i && q j) ^^ (p j && q i)

def pairAt (n : Nat) (ij : Nat × Nat) : Prop := ij.1 ≤ ij.2 ∧ code ij.1 ij.2 = n

noncomputable def graft (p q : Coeff) (n : Nat) : Bool := by
  classical
  exact if h : ∃ ij, pairAt n ij then
    let ij := Classical.choose h
    mixed p q ij.1 ij.2
  else false

theorem graft_at (p q : Coeff) {i j : Nat} (hij : i ≤ j) :
    graft p q (code i j) = mixed p q i j := by
  classical
  unfold graft
  have h : ∃ ij, pairAt (code i j) ij := ⟨(i,j),hij,rfl⟩
  rw [dif_pos h]
  have hs := Classical.choose_spec h
  have hi := code_inj hs.1 hij hs.2
  simp [hi.1,hi.2]

theorem graft_no_pair (p q : Coeff) (n : Nat)
    (h : ¬ ∃ ij, pairAt n ij) : graft p q n = false := by
  classical
  unfold graft; rw [dif_neg h]

theorem graft_zero_index (p q : Coeff) : graft p q 0 = false := by
  apply graft_no_pair
  intro h; obtain ⟨⟨i,j⟩,_,he⟩ := h
  have hg := code_gt i j; simp [pairAt] at he; omega

noncomputable def mul (p q : Raw) : Raw :=
  (p.1 && q.1,fun i => (p.1 && q.2 i) ^^ (q.1 && p.2 i) ^^ graft p.2 q.2 i)

theorem raw_ext {p q : Raw} (hc : p.1 = q.1) (hv : ∀ i, p.2 i = q.2 i) : p = q :=
  Prod.ext hc (funext hv)

theorem xor4 (a b c d : Bool) : (a ^^ b) ^^ (c ^^ d) = (a ^^ c) ^^ (b ^^ d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem xor3 (a b c : Bool) : (a ^^ b ^^ c) = (a ^^ c ^^ b) := by
  cases a <;> cases b <;> cases c <;> decide

theorem add_comm (p q : Raw) : add p q = add q p := by
  apply raw_ext <;> simp [add,Bool.xor_comm]

theorem add_assoc (p q r : Raw) : add (add p q) r = add p (add q r) := by
  apply raw_ext <;> simp [add,Bool.xor_assoc]

theorem add_zero (p : Raw) : add p zero = p := by
  apply raw_ext <;> simp [add,zero]

theorem add_self (p : Raw) : add p p = zero := by
  apply raw_ext <;> simp [add,zero]

theorem add_scalar (p : Raw) (c : Bool) : add p (scalar c) = shift p c := by
  apply raw_ext <;> simp [add,scalar,shift]

theorem scalar0 : scalar false = zero := rfl
theorem scalar1 : scalar true = one := rfl

theorem shift_eq_of_coeff {p q : Raw} (h : ∀ i, p.2 i = q.2 i) :
    q = shift p (p.1 ^^ q.1) := by
  apply raw_ext
  · simp [shift,Bool.xor_assoc]
  · intro i; exact (h i).symm

theorem add_eq_scalar {p q : Raw} (h : ∀ i, p.2 i = q.2 i) :
    add p q = scalar (p.1 ^^ q.1) := by
  apply raw_ext
  · rfl
  · intro i; simp [add,scalar,h i]

theorem add_add_cancel (p q : Raw) : add (add p q) p = q := by
  apply raw_ext <;> simp [add,Bool.xor_assoc,Bool.xor_comm,Bool.xor_left_comm]

theorem add_add_cancel_right (p q : Raw) : add (add p q) q = p := by
  rw [add_assoc,add_self,add_zero]

theorem shift_shift (p : Raw) (a b : Bool) : shift (shift p a) b = shift p (a ^^ b) := by
  apply raw_ext <;> simp [shift,Bool.xor_assoc]

theorem shift_false (p : Raw) : shift p false = p := by
  apply raw_ext <;> simp [shift]

theorem mixed_comm (p q : Coeff) (i j : Nat) : mixed p q i j = mixed q p i j := by
  by_cases h : i=j
  · subst j; simp [mixed,Bool.and_comm]
  · simp [mixed,h,Bool.and_comm,Bool.xor_comm]

theorem mixed_add (p q r : Coeff) (i j : Nat) :
    mixed p (fun n => q n ^^ r n) i j = (mixed p q i j ^^ mixed p r i j) := by
  by_cases h : i=j
  · subst j; simp only [mixed,if_pos rfl]; exact Bool.and_xor_distrib_left _ _ _
  · simp only [mixed,if_neg h]; cases p i <;> cases p j <;> cases q i <;> cases q j <;> cases r i <;> cases r j <;> rfl

theorem mixed_zero (p : Coeff) (i j : Nat) : mixed p (fun _ => false) i j = false := by
  simp [mixed]

theorem graft_comm (p q : Coeff) (n : Nat) : graft p q n = graft q p n := by
  classical
  unfold graft
  split
  · apply mixed_comm
  · rfl

theorem graft_add (p q r : Coeff) (n : Nat) :
    graft p (fun i => q i ^^ r i) n = (graft p q n ^^ graft p r n) := by
  classical
  unfold graft
  split
  · apply mixed_add
  · rfl

theorem graft_zero (p : Coeff) (n : Nat) : graft p (fun _ => false) n = false := by
  classical
  unfold graft
  split
  · apply mixed_zero
  · rfl

theorem mul_comm (p q : Raw) : mul p q = mul q p := by
  apply raw_ext
  · simp [mul,Bool.and_comm]
  · intro i; simp [mul,graft_comm,Bool.xor_comm]

theorem mul_add (p q r : Raw) : mul p (add q r) = add (mul p q) (mul p r) := by
  apply raw_ext
  · simp [mul,add,Bool.and_xor_distrib_left]
  · intro i
    change (p.1 && (q.2 i ^^ r.2 i) ^^ (q.1 ^^ r.1) && p.2 i ^^ graft p.2 (fun n => q.2 n ^^ r.2 n) i) = ((p.1 && q.2 i ^^ q.1 && p.2 i ^^ graft p.2 q.2 i) ^^ (p.1 && r.2 i ^^ r.1 && p.2 i ^^ graft p.2 r.2 i))
    rw [graft_add]
    cases p.1 <;> cases q.1 <;> cases r.1 <;>
      cases p.2 i <;> cases q.2 i <;> cases r.2 i <;>
      cases graft p.2 q.2 i <;> cases graft p.2 r.2 i <;> rfl

theorem mul_add_left (p q r : Raw) : mul (add p q) r = add (mul p r) (mul q r) := by
  rw [mul_comm (add p q) r,mul_add,mul_comm r p,mul_comm r q]

theorem mul_scalar (p : Raw) (c : Bool) : mul p (scalar c) = if c then p else zero := by
  cases c <;> apply raw_ext <;> simp [mul,scalar,zero,graft_zero]

theorem mul_zero (p : Raw) : mul p zero = zero := mul_scalar p false

theorem mul_one (p : Raw) : mul p one = p := mul_scalar p true

theorem mul_shift (p q : Raw) (c : Bool) :
    mul p (shift q c) = add (mul p q) (if c then p else zero) := by
  rw [←add_scalar,mul_add,mul_scalar]

theorem bound_mono {h k : Nat} {p : Raw} (hh : h ≤ k) (hp : bound h p) : bound k p := by
  intro i hi; exact hp i (Nat.le_trans hh hi)

theorem bound_scalar (h : Nat) (c : Bool) : bound h (scalar c) := by intro i hi; rfl

theorem bound_add {h : Nat} {p q : Raw} (hp : bound h p) (hq : bound h q) : bound h (add p q) := by
  intro i hi; simp [add,hp i hi,hq i hi]

theorem bound_shift {h : Nat} {p : Raw} (hp : bound h p) (c : Bool) : bound h (shift p c) := hp

theorem bound_down {h : Nat} {p : Raw} (hp : bound (h+1) p) (hh : p.2 h = false) : bound h p := by
  intro i hi
  by_cases he : i=h
  · subst i; exact hh
  · exact hp i (by omega)

theorem scalar_of_not_nz {p : Raw} (h : ¬ nz p) : p = scalar p.1 := by
  apply raw_ext
  · rfl
  intro i
  cases he : p.2 i
  · rfl
  · exact False.elim (h ⟨i,he⟩)

theorem bound_zero_iff_scalar (p : Raw) : bound 0 p ↔ p = scalar p.1 := by
  constructor
  · intro h; apply raw_ext
    · rfl
    · intro i; exact h i (by omega)
  · intro h i hi; rw [h]; rfl

-- A highest row is above every old coefficient, so its value is pure graft.
theorem top_pair {h i : Nat} {p q : Raw} (hp : bound (h+1) p) (hq : bound (h+1) q)
    (hi : i ≤ h) : (mul p q).2 (code i h) = mixed p.2 q.2 i h := by
  have hg := code_gt i h
  simp [mul,hp (code i h) (by omega),hq (code i h) (by omega),graft_at _ _ hi]

theorem top_diag {h : Nat} {p q : Raw} (hp : bound (h+1) p) (hq : bound (h+1) q) :
    (mul p q).2 (code h h) = (p.2 h && q.2 h) := by
  rw [top_pair hp hq (by omega)]; simp [mixed]

-- Nonconstant product cannot be bounded at the top index of an input.
theorem top_factor_forces {h : Nat} {p q : Raw} (hp : bound (h+1) p) (hq : bound (h+1) q)
    (hm : bound (h+1) (mul p q)) (hp' : p.2 h = true) (hnq : nz q) : False := by
  have hd := hm (code h h) (by have := code_gt h h; omega)
  rw [top_diag hp hq,hp'] at hd
  have hhq : q.2 h = false := by simpa using hd
  obtain ⟨i,hi⟩ := hnq
  have hil : i < h := by
    by_cases hn : i < h
    · exact hn
    · by_cases he : i=h
      · subst i; simp [hhq] at hi
      · have hf := hq i (by omega); simp [hf] at hi
  have hm' := hm (code i h) (by have := code_gt i h; omega)
  rw [top_pair hp hq (by omega)] at hm'
  simp [mixed,show i ≠ h by omega,hp',hhq,hi] at hm'

theorem lower_factors {h : Nat} {p q : Raw} (hp : bound (h+1) p) (hq : bound (h+1) q)
    (hm : bound (h+1) (mul p q)) (hnp : nz p) (hnq : nz q) : bound h p ∧ bound h q := by
  constructor
  · apply bound_down hp
    cases he : p.2 h
    · rfl
    · exact False.elim (top_factor_forces hp hq hm he hnq)
  · apply bound_down hq
    cases he : q.2 h
    · rfl
    · rw [mul_comm] at hm
      exact False.elim (top_factor_forces hq hp hm he hnp)

theorem nonconstant_product {h : Nat} {p q : Raw} (hp : bound h p) (hq : bound h q)
    (hnp : nz p) (hnq : nz q) : nz (mul p q) := by
  induction h with
  | zero => obtain ⟨i,hi⟩ := hnp; have hf := hp i (by omega); simp [hf] at hi
  | succ h ih =>
    by_cases hn : nz (mul p q)
    · exact hn
    · have hb : bound (h+1) (mul p q) := by
        rw [scalar_of_not_nz hn]; exact bound_scalar _ _
      obtain ⟨hpl,hql⟩ := lower_factors hp hq hb hnp hnq
      exact False.elim (hn (ih hpl hql))

-- If pq is constant and q is nonconstant, p must be zero.
theorem constant_product_cancel {h : Nat} {p q : Raw} (hp : bound h p) (hq : bound h q)
    (hnq : nz q) (hn : ¬ nz (mul p q)) : p = zero := by
  by_cases hnp : nz p
  · exact False.elim (hn (nonconstant_product hp hq hnp hnq))
  · rw [scalar_of_not_nz hnp]
    cases hc : p.1
    · rfl
    · rw [scalar_of_not_nz hnp,hc,mul_comm,mul_scalar] at hn
      exact False.elim (hn hnq)

-- Closure of finite support. Any graft in the product has smaller indices
-- than the common bound h, hence code at most tri h (plus a harmless margin).
theorem mul_bound {h : Nat} {p q : Raw} (hp : bound h p) (hq : bound h q) :
    bound (1 + tri (h+1) + h) (mul p q) := by
  intro n hn
  have hh : h ≤ n := by omega
  simp only [mul,hp n hh,hq n hh,Bool.and_false,Bool.false_xor]
  classical
  by_cases he : ∃ ij, pairAt n ij
  · obtain ⟨⟨i,j⟩,hij,hc⟩ := he
    simp only [pairAt] at hij hc
    have hj : h ≤ j := by
      by_cases hneg : h ≤ j
      · exact hneg
      · have hm := tri_mono (show j ≤ h+1 by omega)
        unfold code at hc; omega
    rw [←hc,graft_at _ _ hij]
    simp [mixed,hp j hj,hq j hj]
  · exact graft_no_pair _ _ _ he


def same (p q : Raw) : Prop := ∀ i, p.2 i = q.2 i

theorem same_symm {p q : Raw} (h : same p q) : same q p := fun i => (h i).symm

theorem same_of_row {h : Nat} {p q : Raw} (hp : bound (h+1) p) (hq : bound (h+1) q)
    (hh : p.2 h = q.2 h) (hl : ∀ i, i < h → p.2 i = q.2 i) : same p q := by
  intro i
  by_cases hi : i < h
  · exact hl i hi
  · by_cases he : i=h
    · subst i; exact hh
    · rw [hp i (by omega), hq i (by omega)]

theorem not_nz_of_row_zero {h : Nat} {p : Raw} (hp : bound (h+1) p)
    (hh : p.2 h = false) (hl : ∀ i, i < h → p.2 i = false) : ¬ nz p := by
  intro he
  obtain ⟨i,hi⟩ := he
  have hz : same p zero := same_of_row hp (bound_scalar _ false) hh hl
  have hzi := hz i
  change p.2 i = false at hzi
  rw [hzi] at hi
  contradiction

theorem row_eq_of_product {h : Nat} {p q r s : Raw}
    (hp : bound (h+1) p) (hq : bound (h+1) q) (hr : bound (h+1) r) (hs : bound (h+1) s)
    (he : same (mul p q) (mul r s)) (i : Nat) (hi : i < h) :
    ((p.2 i && q.2 h) ^^ (p.2 h && q.2 i)) = ((r.2 i && s.2 h) ^^ (r.2 h && s.2 i)) := by
  have e := he (code i h)
  rw [top_pair hp hq (by omega),top_pair hr hs (by omega)] at e
  simpa only [mixed,ite_eq_right (show i ≠ h by omega)] using e

-- The only possible high-row configurations are a common factor modulo
-- scalars (possibly after swapping factors), or equal sums modulo scalars.
theorem factor_shape {h : Nat} {p q r s : Raw}
    (hp : bound h p) (hq : bound h q) (hr : bound h r) (hs : bound h s)
    (hnp : nz p) (hnq : nz q) (hnr : nz r) (hns : nz s)
    (he : same (mul p q) (mul r s)) :
    same p r ∨ same p s ∨ same q r ∨ same q s ∨ same (add p q) (add r s) := by
  induction h with
  | zero => obtain ⟨i,hi⟩ := hnp; have hf := hp i (by omega); simp [hf] at hi
  | succ h ih =>
    have hd := he (code h h)
    rw [top_diag hp hq,top_diag hr hs] at hd
    have hl := row_eq_of_product hp hq hr hs he
    cases ep : p.2 h <;> cases eq : q.2 h <;> cases er : r.2 h <;> cases es : s.2 h <;>
      simp only [ep,eq,er,es,Bool.false_and,Bool.and_false,Bool.true_and,Bool.and_true,Bool.false_xor,Bool.xor_false] at hd hl
    all_goals try contradiction
    · exact ih (bound_down hp ep) (bound_down hq eq) (bound_down hr er) (bound_down hs es)
    · exact False.elim (not_nz_of_row_zero hr er (fun i hi => (hl i hi).symm) hnr)
    · exact False.elim (not_nz_of_row_zero hs es (fun i hi => (hl i hi).symm) hns)
    · exact False.elim (not_nz_of_row_zero hp ep hl hnp)
    · exact Or.inl (same_of_row hp hr (by rw [ep,er]) hl)
    · exact Or.inr (Or.inl (same_of_row hp hs (by rw [ep,es]) hl))
    · exact False.elim (not_nz_of_row_zero hq eq hl hnq)
    · exact Or.inr (Or.inr (Or.inl (same_of_row hq hr (by rw [eq,er]) hl)))
    · exact Or.inr (Or.inr (Or.inr (Or.inl (same_of_row hq hs (by rw [eq,es]) hl))))
    · apply Or.inr; apply Or.inr; apply Or.inr; apply Or.inr
      apply same_of_row (bound_add hp hq) (bound_add hr hs)
      · simp [add,ep,eq,er,es]
      · intro i hi; simpa only [add] using hl i hi

structure StageLaw (h : Nat) (F : Raw → Bool) : Prop where
  scalar : ∀ c, F (CommBrachy22.scalar c) = c
  shift : ∀ p c, bound h p → F (CommBrachy22.shift p c) = (F p ^^ c)
  mul : ∀ p q, bound h p → bound h q → bound h (CommBrachy22.mul p q) →
    F (CommBrachy22.mul p q) = (F p && F q)

theorem solve_add {p q : Raw} {c : Bool} (he : add p q = scalar c) : p = shift q c := by
  calc
    p = add (add p q) q := (add_add_cancel_right p q).symm
    _ = add (scalar c) q := by rw [he]
    _ = shift q c := by rw [add_comm,add_scalar]

theorem mul_eq_scalar_iff_const {p q : Raw} {k : Bool} (he : add (mul p q) (mul p q) = scalar k) : k = false := by
  rw [add_self] at he
  exact (congrArg Prod.fst he).symm

theorem scalar_bit {p q : Raw} {k : Bool} (he : add (mul p q) (mul p q) = scalar k) : k = false :=
  mul_eq_scalar_iff_const he

theorem common_bits : ∀ a b c d u k : Bool,
    d = (b ^^ true) → (u && b) = (c ^^ k) → (u && d) = (a ^^ k) →
    ((a && b) ^^ (c && d)) = k := by decide

theorem common_factor_compat {h : Nat} {F : Raw → Bool} (law : StageLaw h F)
    {p q r s : Raw} {k : Bool}
    (hp : bound h p) (hq : bound h q) (hr : bound h r) (hs : bound h s)
    (hnq : nz q) (he : same q s) (hrel : add (mul p q) (mul r s) = scalar k) :
    ((F p && F q) ^^ (F r && F s)) = k := by
  have hshift := shift_eq_of_coeff he
  generalize hc : (q.1 ^^ s.1) = t at hshift
  cases t with
  | false =>
    rw [shift_false] at hshift
    subst s
    have hh : mul (add p r) q = scalar k := by rw [mul_add_left,hrel]
    have hn : ¬ nz (mul (add p r) q) := by rw [hh]; intro ⟨i,hi⟩; contradiction
    have hz := constant_product_cancel (bound_add hp hr) hq hnq hn
    have hpr : p=r := by
      calc
        p = add (add p r) r := (add_add_cancel_right p r).symm
        _ = r := by rw [hz,add_comm,add_zero]
    subst r
    have hk := scalar_bit hrel
    simp [hk]
  | true =>
    let u := add p r
    have hu : bound h u := bound_add hp hr
    have h1 : mul u q = shift r k := by
      apply solve_add
      change add (mul (add p r) q) r = scalar k
      rw [mul_add_left,add_assoc]
      rw [hshift,mul_shift] at hrel
      exact hrel
    have h2 : mul u s = shift p k := by
      rw [hshift,mul_shift,h1]
      change add (shift r k) (add p r) = shift p k
      rw [←add_scalar,add_comm (add r (scalar k)) (add p r),add_assoc,←add_assoc r r,add_self,add_comm zero (scalar k),add_zero,add_scalar]
    have hm1 : bound h (mul u q) := h1 ▸ bound_shift hr k
    have hm2 : bound h (mul u s) := h2 ▸ bound_shift hp k
    have hf1 := law.mul u q hu hq hm1
    have hf2 := law.mul u s hu hs hm2
    rw [h1,law.shift r k hr] at hf1
    rw [h2,law.shift p k hp] at hf2
    have hf3 : F s = (F q ^^ true) := by rw [hshift,law.shift q true hq]
    exact common_bits _ _ _ _ _ _ hf3 hf1.symm hf2.symm


theorem shift_add (r u : Raw) (k : Bool) : add (shift r k) u = shift (add r u) k := by
  apply raw_ext
  · change ((r.1 ^^ k) ^^ u.1) = ((r.1 ^^ u.1) ^^ k)
    exact xor3 _ _ _
  · intro i; rfl

theorem shift_add_right (r u : Raw) (k : Bool) : add r (shift u k) = shift (add r u) k := by
  rw [add_comm r (shift u k),shift_add,add_comm u r]

theorem add_left_zero (p : Raw) : add zero p = p := by rw [add_comm,add_zero]

theorem add_cancel_left (r p : Raw) : add r (add p r) = p := by rw [add_comm r _,add_add_cancel_right]

-- The proportional-high-factor case is a rectangle identity, not an
-- unjustified assertion of common factors or unique factorization.
theorem rectangle_identity (r u v : Raw) (t : Bool) :
    add (mul (add r u) (add r v)) (mul r (shift (add (add r u) v) t)) =
      add (mul u v) (if t then r else zero) := by
  rw [mul_add_left,mul_add r r v,mul_add u r v,mul_shift,mul_add r (add r u) v,mul_add r r u,mul_comm u r]
  apply raw_ext
  · simp only [add]
    cases (mul r r).1 <;> cases (mul r v).1 <;> cases (mul r u).1 <;> cases (mul u v).1 <;> cases (if t then r else zero).1 <;> rfl
  · intro i
    simp only [add]
    cases (mul r r).2 i <;> cases (mul r v).2 i <;> cases (mul r u).2 i <;> cases (mul u v).2 i <;> cases (if t then r else zero).2 i <;> rfl

theorem shift_both_prod (u v : Raw) :
    mul (shift u true) (shift v true) = shift (add (add (mul u v) u) v) true := by
  rw [mul_shift,mul_comm (shift u true) v,mul_shift,mul_comm v u]
  change add (add (mul u v) v) (shift u true) = shift (add (add (mul u v) u) v) true
  rw [shift_add_right,add_assoc,add_comm v u,←add_assoc]

theorem xor_rect_cancel : ∀ a b c d : Bool, (a ^^ b) = (c ^^ d) → ((c ^^ (a ^^ c)) ^^ (b ^^ c)) = d := by decide

theorem scalar_rect_bits : ∀ a b c : Bool,
    (((a ^^ b) && (a ^^ c)) ^^ (a && ((a ^^ b) ^^ c))) = (b && c) := by decide

theorem true_rect_bits : ∀ a b c d u v k : Bool,
    (u && v) = (c ^^ k) → (u && (v ^^ true)) = (a ^^ k) →
    ((u ^^ true) && v) = (b ^^ k) → ((u ^^ true) && (v ^^ true)) = (d ^^ k) →
    ((a && b) ^^ (c && d)) = k := by decide

theorem rectangle_compat {h : Nat} {F : Raw → Bool} (law : StageLaw h F)
    {p q r s : Raw} {k : Bool}
    (hp : bound h p) (hq : bound h q) (hr : bound h r) (hs : bound h s)
    (he : same (add p q) (add r s)) (hrel : add (mul p q) (mul r s) = scalar k) :
    ((F p && F q) ^^ (F r && F s)) = k := by
  let u := add p r
  let v := add q r
  have hu : bound h u := bound_add hp hr
  have hv : bound h v := bound_add hq hr
  have hp' : p = add r u := (add_cancel_left r p).symm
  have hq' : q = add r v := (add_cancel_left r q).symm
  have he' : same (add (add r u) v) s := by
    intro i
    have e := he i
    change (p.2 i ^^ q.2 i) = (r.2 i ^^ s.2 i) at e
    change ((r.2 i ^^ (p.2 i ^^ r.2 i)) ^^ (q.2 i ^^ r.2 i)) = s.2 i
    exact xor_rect_cancel _ _ _ _ e
  have hs' := shift_eq_of_coeff he'
  generalize ht : ((add (add r u) v).1 ^^ s.1) = t at hs'
  have hrect : add (mul u v) (if t then r else zero) = scalar k := by
    rw [←rectangle_identity r u v t,←hs',←hp',←hq']; exact hrel
  cases t with
  | false =>
    change add (mul u v) zero = scalar k at hrect
    rw [add_zero] at hrect
    rw [shift_false] at hs'
    have hn : ¬ nz (mul u v) := by rw [hrect]; intro ⟨i,hi⟩; contradiction
    by_cases hnu : nz u
    · have hnv0 : v = zero := constant_product_cancel hv hu hnu (by rw [mul_comm]; exact hn)
      have hqr : q = r := by rw [hq',hnv0,add_zero]
      have hsp : s = p := by rw [hs',←hp',hnv0,add_zero]
      rw [hqr,hsp,mul_comm r p] at hrel
      have hk := scalar_bit hrel
      rw [hqr,hsp,hk,Bool.and_comm (F r) (F p),Bool.xor_self]
    · by_cases hnv : nz v
      · have hnu0 : u = zero := constant_product_cancel hu hv hnv hn
        have hpr : p = r := by rw [hp',hnu0,add_zero]
        have hsq : s = q := by rw [hs',hnu0,add_zero,←hq']
        rw [hpr,hsq] at hrel
        have hk := scalar_bit hrel
        rw [hpr,hsq,hk,Bool.xor_self]
      · have hus := scalar_of_not_nz hnu
        have hvs := scalar_of_not_nz hnv
        have hk : k = (u.1 && v.1) := (congrArg Prod.fst hrect).symm
        have hfp : F p = (F r ^^ u.1) := by rw [hp',hus,add_scalar,law.shift r _ hr] <;> rfl
        have hfq : F q = (F r ^^ v.1) := by rw [hq',hvs,add_scalar,law.shift r _ hr] <;> rfl
        have hfs : F s = ((F r ^^ u.1) ^^ v.1) := by
          rw [hs',hus,hvs,add_scalar,add_scalar,law.shift _ _ (bound_shift hr _),law.shift r _ hr] <;> rfl
        rw [hfp,hfq,hfs,hk]
        exact scalar_rect_bits _ _ _
  | true =>
    change add (mul u v) r = scalar k at hrect
    have hm0 := solve_add hrect
    have hm1 : mul u (shift v true) = shift p k := by
      rw [mul_shift,hm0]
      change add (shift r k) u = shift p k
      rw [shift_add,←hp']
    have hm2 : mul (shift u true) v = shift q k := by
      rw [mul_comm,mul_shift,mul_comm v u,hm0]
      change add (shift r k) v = shift q k
      rw [shift_add,←hq']
    have hm3 : mul (shift u true) (shift v true) = shift s k := by
      rw [shift_both_prod,hm0,shift_add,shift_add,shift_shift,hs',shift_shift,Bool.xor_comm k true]
    have hm0b : bound h (mul u v) := hm0 ▸ bound_shift hr k
    have hm1b : bound h (mul u (shift v true)) := hm1 ▸ bound_shift hp k
    have hm2b : bound h (mul (shift u true) v) := hm2 ▸ bound_shift hq k
    have hm3b : bound h (mul (shift u true) (shift v true)) := hm3 ▸ bound_shift hs k
    have hf0 := law.mul u v hu hv hm0b
    have hf1 := law.mul u (shift v true) hu (bound_shift hv _) hm1b
    have hf2 := law.mul (shift u true) v (bound_shift hu _) hv hm2b
    have hf3 := law.mul (shift u true) (shift v true) (bound_shift hu _) (bound_shift hv _) hm3b
    rw [hm0,law.shift r k hr] at hf0
    rw [hm1,law.shift p k hp,law.shift v true hv] at hf1
    rw [hm2,law.shift q k hq,law.shift u true hu] at hf2
    rw [hm3,law.shift s k hs,law.shift u true hu,law.shift v true hv] at hf3
    exact true_rect_bits _ _ _ _ _ _ _ hf0.symm hf1.symm hf2.symm hf3.symm

-- All nonconstant-factor prescriptions agree on a pair modulo scalars.
theorem compatibility {h : Nat} {F : Raw → Bool} (law : StageLaw h F)
    {p q r s : Raw}
    (hp : bound h p) (hq : bound h q) (hr : bound h r) (hs : bound h s)
    (hnp : nz p) (hnq : nz q) (hnr : nz r) (hns : nz s)
    (he : same (mul p q) (mul r s)) :
    ((F p && F q) ^^ (F r && F s)) = ((mul p q).1 ^^ (mul r s).1) := by
  have hrel := add_eq_scalar he
  rcases factor_shape hp hq hr hs hnp hnq hnr hns he with hpr | hps | hqr | hqs | hsum
  · have hh := common_factor_compat law hq hp hs hr hnp hpr (by rw [mul_comm q p,mul_comm s r]; exact hrel)
    simpa only [Bool.and_comm (F q) (F p),Bool.and_comm (F s) (F r)] using hh
  · have hh := common_factor_compat law hq hp hr hs hnp hps (by rw [mul_comm q p]; exact hrel)
    simpa only [Bool.and_comm (F q) (F p)] using hh
  · have hh := common_factor_compat law hp hq hs hr hnq hqr (by rw [mul_comm s r]; exact hrel)
    simpa only [Bool.and_comm (F s) (F r)] using hh
  · exact common_factor_compat law hp hq hr hs hnq hqs hrel
  · exact rectangle_compat law hp hq hr hs hsum hrel


def Witness (h : Nat) (v : Coeff) (ab : Raw × Raw) : Prop :=
  bound h ab.1 ∧ bound h ab.2 ∧ nz ab.1 ∧ nz ab.2 ∧ (mul ab.1 ab.2).2 = v

noncomputable def baseValue (h : Nat) (F : Raw → Bool) (seed : Coeff → Bool) (v : Coeff) : Bool := by
  classical
  exact if he : ∃ ab, Witness h v ab then
    let ab := Classical.choose he
    (F ab.1 && F ab.2) ^^ (mul ab.1 ab.2).1
  else seed v

noncomputable def extend (h : Nat) (F : Raw → Bool) (seed : Coeff → Bool) (p : Raw) : Bool := by
  classical
  exact if bound h p then F p else baseValue h F seed p.2 ^^ p.1

theorem extend_old {h : Nat} {F : Raw → Bool} {seed : Coeff → Bool} {p : Raw}
    (hp : bound h p) : extend h F seed p = F p := by
  classical
  unfold extend; rw [ite_eq_left hp]

theorem extend_free {h : Nat} {F : Raw → Bool} {seed : Coeff → Bool} {p : Raw}
    (hp : ¬ bound h p) (hw : ¬ ∃ ab, Witness h p.2 ab) :
    extend h F seed p = (seed p.2 ^^ p.1) := by
  classical
  unfold extend baseValue
  rw [ite_eq_right hp,dite_eq_right hw]

theorem prescribed_bits : ∀ a b c d : Bool, (a ^^ b) = (c ^^ d) → ((b ^^ d) ^^ c) = a := by decide

theorem extend_new_product {h : Nat} {F : Raw → Bool} {seed : Coeff → Bool}
    (law : StageLaw h F) {p q : Raw} (hp : bound h p) (hq : bound h q)
    (hnp : nz p) (hnq : nz q) (hm : ¬ bound h (mul p q)) :
    extend h F seed (mul p q) = (F p && F q) := by
  classical
  unfold extend baseValue
  rw [ite_eq_right hm]
  have he : ∃ ab, Witness h (mul p q).2 ab := ⟨(p,q),hp,hq,hnp,hnq,rfl⟩
  rw [dite_eq_left he]
  let ab := Classical.choose he
  have hw : Witness h (mul p q).2 ab := Classical.choose_spec he
  obtain ⟨ha,hb,hna,hnb,hcoeff⟩ := hw
  have hsame : same (mul p q) (mul ab.1 ab.2) := fun i => (congrFun hcoeff i).symm
  exact prescribed_bits _ _ _ _ (compatibility law hp hq ha hb hnp hnq hna hnb hsame)

theorem extend_law {h : Nat} {F : Raw → Bool} (law : StageLaw h F) (seed : Coeff → Bool) :
    StageLaw (h+1) (extend h F seed) := by
  classical
  constructor
  · intro c; rw [extend_old (bound_scalar h c),law.scalar]
  · intro p c hp
    by_cases hpo : bound h p
    · rw [extend_old (bound_shift hpo c),extend_old hpo,law.shift p c hpo]
    · have hps : ¬ bound h (shift p c) := hpo
      unfold extend
      rw [ite_eq_right hps,ite_eq_right hpo]
      change (baseValue h F seed p.2 ^^ (p.1 ^^ c)) = ((baseValue h F seed p.2 ^^ p.1) ^^ c)
      exact (Bool.xor_assoc _ _ _).symm
  · intro p q hp hq hm
    by_cases hnp : nz p
    · by_cases hnq : nz q
      · obtain ⟨hpo,hqo⟩ := lower_factors hp hq hm hnp hnq
        rw [extend_old hpo,extend_old hqo]
        by_cases hmo : bound h (mul p q)
        · rw [extend_old hmo,law.mul p q hpo hqo hmo]
        · exact extend_new_product law hpo hqo hnp hnq hmo
      · have hqs := scalar_of_not_nz hnq
        rw [hqs,mul_scalar,extend_old (bound_scalar h _),law.scalar]
        cases q.1
        · rw [show (if false then p else zero) = zero from rfl,←scalar0,extend_old (bound_scalar h _),law.scalar]
          simp
        · simp
    · have hps := scalar_of_not_nz hnp
      rw [hps,mul_comm (scalar p.1) q,mul_scalar,extend_old (bound_scalar h _),law.scalar]
      cases p.1
      · rw [show (if false then q else zero) = zero from rfl,←scalar0,extend_old (bound_scalar h _),law.scalar]
        simp
      · simp

def baseStage (p : Raw) : Bool := p.1

theorem baseStage_law : StageLaw 0 baseStage := by
  constructor
  · intro c; rfl
  · intro p c hp; rfl
  · intro p q hp hq hm; rfl

def seed (v : Coeff) : Bool := v 3 && v 1 && v 0 && !(v 2)

noncomputable def F : Nat → Raw → Bool
  | 0 => baseStage
  | h+1 => extend h (F h) seed

theorem F_law (h : Nat) : StageLaw h (F h) := by
  induction h with
  | zero => exact baseStage_law
  | succ h ih => exact extend_law ih seed

theorem F_step {h : Nat} {p : Raw} (hp : bound h p) : F (h+1) p = F h p := extend_old hp

theorem F_stable {h k : Nat} {p : Raw} (hp : bound h p) (hh : h ≤ k) : F k p = F h p := by
  induction k with
  | zero =>
    have he : h=0 := by omega
    subst h
    rfl
  | succ k ih =>
    by_cases he : h ≤ k
    · rw [F_step (bound_mono he hp),ih he]
    · have he' : h=k+1 := by omega
      subst h; rfl

abbrev Poly := {p : Raw // ∃ h, bound h p}

def pzero : Poly := ⟨zero,0,bound_scalar 0 false⟩
def pone : Poly := ⟨one,0,bound_scalar 0 true⟩
def padd (p q : Poly) : Poly := ⟨add p.1 q.1,by
  obtain ⟨h,hp⟩ := p.2; obtain ⟨k,hq⟩ := q.2
  exact ⟨max h k,bound_add (bound_mono (Nat.le_max_left ..) hp) (bound_mono (Nat.le_max_right ..) hq)⟩⟩
noncomputable def pmul (p q : Poly) : Poly := ⟨mul p.1 q.1,by
  obtain ⟨h,hp⟩ := p.2; obtain ⟨k,hq⟩ := q.2
  exact ⟨_,mul_bound (bound_mono (Nat.le_max_left ..) hp) (bound_mono (Nat.le_max_right ..) hq)⟩⟩

theorem padd_assoc (p q r : Poly) : padd (padd p q) r = padd p (padd q r) := Subtype.ext (add_assoc ..)
theorem padd_comm (p q : Poly) : padd p q = padd q p := Subtype.ext (add_comm ..)
theorem padd_zero (p : Poly) : padd p pzero = p := Subtype.ext (add_zero ..)
theorem padd_self (p : Poly) : padd p p = pzero := Subtype.ext (add_self ..)
theorem pmul_comm (p q : Poly) : pmul p q = pmul q p := Subtype.ext (mul_comm ..)
theorem pmul_one (p : Poly) : pmul p pone = p := Subtype.ext (mul_one ..)
theorem pone_mul (p : Poly) : pmul pone p = p := by rw [pmul_comm,pmul_one]
theorem pmul_add (p q r : Poly) : pmul p (padd q r) = padd (pmul p q) (pmul p r) := Subtype.ext (mul_add ..)
theorem pmul_add_left (p q r : Poly) : pmul (padd p q) r = padd (pmul p r) (pmul q r) := Subtype.ext (mul_add_left ..)

noncomputable def polyF (p : Poly) : Bool := F (Classical.choose p.2) p.1

theorem polyF_at (p : Poly) {h : Nat} (hp : bound h p.1) : polyF p = F h p.1 := by
  unfold polyF
  let k := Classical.choose p.2
  have hk : bound k p.1 := Classical.choose_spec p.2
  by_cases he : h ≤ k
  · exact F_stable hp he
  · exact (F_stable hk (by omega)).symm

theorem polyF_zero : polyF pzero = false := by rw [polyF_at pzero (bound_scalar 0 false)]; rfl

theorem polyF_one : polyF pone = true := by rw [polyF_at pone (bound_scalar 0 true)]; rfl

theorem polyF_succ (p : Poly) : polyF (padd pone p) = (true ^^ polyF p) := by
  obtain ⟨h,hp⟩ := p.2
  have he : (padd pone p).1 = shift p.1 true := by change add one p.1 = shift p.1 true; rw [add_comm,←scalar1,add_scalar]
  have hb : bound h (padd pone p).1 := he ▸ bound_shift hp true
  rw [polyF_at _ hb,polyF_at _ hp,he,(F_law h).shift _ _ hp,Bool.xor_comm]

theorem polyF_mul (p q : Poly) : polyF (pmul p q) = (polyF p && polyF q) := by
  obtain ⟨h,hp⟩ := p.2; obtain ⟨k,hq⟩ := q.2; obtain ⟨l,hl⟩ := (pmul p q).2
  let m := max (max h k) l
  have hp' : bound m p.1 := bound_mono (by dsimp [m]; omega) hp
  have hq' : bound m q.1 := bound_mono (by dsimp [m]; omega) hq
  have hl' : bound m (pmul p q).1 := bound_mono (by dsimp [m]; omega) hl
  rw [polyF_at _ hp',polyF_at _ hq',polyF_at _ hl']
  exact (F_law m).mul _ _ hp' hq' hl'


def basis (n : Nat) : Raw := (false,fun i => decide (i=n))
theorem basis_bound (n : Nat) : bound (n+1) (basis n) := by
  intro i hi; simp [basis,show i ≠ n by omega]
def pbasis (n : Nat) : Poly := ⟨basis n,n+1,basis_bound n⟩

theorem mixed_basis {i j a b : Nat} (hij : i ≤ j) (hab : a ≤ b) :
    mixed (basis i).2 (basis j).2 a b = decide (a=i ∧ b=j) := by
  by_cases hab' : a=b
  · subst b; simp [mixed,basis]
  · by_cases h : a=j ∧ b=i
    · have h' : a=b := by omega
      contradiction
    · simp [mixed,basis,hab',h]
      by_cases ha : a=i <;> by_cases hb : b=j <;> by_cases hc : b=i <;> by_cases hd : a=j <;> simp_all

theorem mul_basis {i j : Nat} (hij : i ≤ j) : mul (basis i) (basis j) = basis (code i j) := by
  apply raw_ext
  · rfl
  · intro n
    change (false && _ ^^ false && _ ^^ graft (basis i).2 (basis j).2 n) = decide (n=code i j)
    simp only [Bool.false_and,Bool.false_xor]
    classical
    by_cases h : ∃ ab, pairAt n ab
    · obtain ⟨⟨a,b⟩,hab,hc⟩ := h
      simp only [pairAt] at hab hc
      rw [←hc,graft_at _ _ hab,mixed_basis hij hab]
      by_cases he : code a b = code i j
      · have hh := code_inj hab hij he
        simp [hh.1,hh.2]
      · have hn : ¬ (a=i ∧ b=j) := by intro hh; rcases hh with ⟨rfl,rfl⟩; contradiction
        simp [he,hn]
    · rw [graft_no_pair _ _ n h]
      have hn : n ≠ code i j := by intro he; exact h ⟨(i,j),hij,he.symm⟩
      simp [hn]

theorem pmul_basis {i j : Nat} (hij : i ≤ j) : pmul (pbasis i) (pbasis j) = pbasis (code i j) :=
  Subtype.ext (mul_basis hij)

def x : Poly := pbasis 0
def u : Poly := pbasis 1
def w : Poly := pbasis 3
def target : Poly := padd (padd w u) x

theorem x_sq : pmul x x = u := by exact pmul_basis (show 0 ≤ 0 by omega)
theorem u_sq : pmul u u = w := by exact pmul_basis (show 1 ≤ 1 by omega)
theorem xu : pmul x u = pbasis 2 := by exact pmul_basis (show 0 ≤ 1 by omega)
theorem x_xu : pmul x (pbasis 2) = pbasis 4 := by exact pmul_basis (show 0 ≤ 2 by omega)

theorem nonassoc : ∃ a b c : Poly, pmul (pmul a b) c ≠ pmul a (pmul b c) := by
  refine ⟨x,x,u,?_⟩
  rw [x_sq,u_sq,xu,x_xu]
  intro he
  have hh := congrArg (fun p : Poly => p.1.2 3) he
  change true = false at hh
  contradiction

theorem target_bound : bound 4 target.1 := by
  apply bound_add
  · exact bound_add (basis_bound 3) (bound_mono (by omega) (basis_bound 1))
  · exact bound_mono (by omega) (basis_bound 0)

theorem target_bits : target.1.2 0 = true ∧ target.1.2 1 = true ∧ target.1.2 2 = false ∧
    target.1.2 3 = true ∧ target.1.2 4 = false ∧ target.1.2 5 = false ∧ target.1.2 6 = false := by decide

theorem target_not_old : ¬ bound 3 target.1 := by intro h; have he := h 3 (by omega); change true = false at he; contradiction

-- Pure Boolean finite calculation: not even a product plus a scalar can
-- equal (x*x)*(x*x) + x*x + x when both factors use indices 0,1,2.
theorem target_no_factor_bits : ∀ a b p0 p1 p2 q0 q1 q2 : Bool,
    ((a && q0) ^^ (b && p0)) = true →
    ((a && q1) ^^ (b && p1) ^^ (p0 && q0)) = true →
    ((a && q2) ^^ (b && p2) ^^ ((p0 && q1) ^^ (p1 && q0))) = false →
    (p1 && q1) = true →
    ((p1 && q2) ^^ (p2 && q1)) = false →
    (p2 && q2) = false → False := by decide

theorem target_no_witness : ¬ ∃ ab, Witness 3 target.1.2 ab := by
  intro he
  obtain ⟨⟨p,q⟩,hp,hq,hnp,hnq,hcoeff⟩ := he
  have h0 := congrFun hcoeff 0
  have h1 := congrFun hcoeff 1
  have h2 := congrFun hcoeff 2
  have h3 := congrFun hcoeff 3
  have h5 := congrFun hcoeff 5
  have h6 := congrFun hcoeff 6
  change (mul p q).2 0 = true at h0
  change (mul p q).2 1 = true at h1
  change (mul p q).2 2 = false at h2
  change (mul p q).2 3 = true at h3
  change (mul p q).2 5 = false at h5
  change (mul p q).2 6 = false at h6
  have g1 := graft_at p.2 q.2 (show 0 ≤ 0 by omega)
  have g2 := graft_at p.2 q.2 (show 0 ≤ 1 by omega)
  have g3 := graft_at p.2 q.2 (show 1 ≤ 1 by omega)
  have g5 := graft_at p.2 q.2 (show 1 ≤ 2 by omega)
  have g6 := graft_at p.2 q.2 (show 2 ≤ 2 by omega)
  change graft p.2 q.2 1 = mixed p.2 q.2 0 0 at g1
  change graft p.2 q.2 2 = mixed p.2 q.2 0 1 at g2
  change graft p.2 q.2 3 = mixed p.2 q.2 1 1 at g3
  change graft p.2 q.2 5 = mixed p.2 q.2 1 2 at g5
  change graft p.2 q.2 6 = mixed p.2 q.2 2 2 at g6
  change bound 3 p at hp
  change bound 3 q at hq
  simp only [mul,graft_zero_index,Bool.xor_false] at h0
  simp only [mul,g1,mixed,ite_true] at h1
  simp only [mul,g2,mixed,show 0 ≠ 1 by omega,ite_false] at h2
  simp only [mul,g3,mixed,ite_true,hp 3 (by omega),hq 3 (by omega),Bool.and_false,Bool.false_xor] at h3
  simp only [mul,g5,mixed,show 1 ≠ 2 by omega,ite_false,hp 5 (by omega),hq 5 (by omega),Bool.and_false,Bool.false_xor] at h5
  simp only [mul,g6,mixed,ite_true,hp 6 (by omega),hq 6 (by omega),Bool.and_false,Bool.false_xor] at h6
  exact target_no_factor_bits _ _ _ _ _ _ _ _ h0 h1 h2 h3 h5 h6

theorem x_not_old : ¬ bound 0 x.1 := by intro h; have he := h 0 (by omega); change true = false at he; contradiction

theorem x_no_witness : ¬ ∃ ab, Witness 0 x.1.2 ab := by
  intro he
  obtain ⟨⟨p,q⟩,hp,hq,hnp,hnq,_⟩ := he
  obtain ⟨i,hi⟩ := hnp
  have he := hp i (Nat.zero_le i)
  rw [he] at hi; contradiction

theorem polyF_x : polyF x = false := by
  rw [polyF_at x (basis_bound 0)]
  change extend 0 baseStage seed x.1 = false
  rw [extend_free x_not_old x_no_witness]
  rfl

theorem polyF_u : polyF u = false := by rw [←x_sq,polyF_mul,polyF_x]; rfl

theorem polyF_w : polyF w = false := by rw [←u_sq,polyF_mul,polyF_u]; rfl

theorem polyF_target : polyF target = true := by
  rw [polyF_at target target_bound]
  change extend 3 (F 3) seed target.1 = true
  rw [extend_free target_not_old target_no_witness]
  rfl

theorem polyF_ux : polyF (padd u x) = false := by
  have he : padd u x = pmul x (padd pone x) := by
    rw [pmul_add,pmul_one,x_sq,padd_comm]
  rw [he,polyF_mul,polyF_x]
  rfl

theorem nonadditive : ¬ ∀ p q : Poly, polyF (padd p q) = (polyF p ^^ polyF q) := by
  intro he
  have h := he (padd w u) x
  rw [he w u,polyF_w,polyF_u,polyF_x] at h
  change polyF target = false at h
  rw [polyF_target] at h; contradiction

-- Explicit axioms of a unital commutative (not necessarily associative) ring.
structure RingLaws (R : Type) (z o : R) (a m : R → R → R) : Prop where
  add_assoc : ∀ x y t, a (a x y) t = a x (a y t)
  add_comm : ∀ x y, a x y = a y x
  add_zero : ∀ x, a x z = x
  add_self : ∀ x, a x x = z
  mul_one : ∀ x, m x o = x
  one_mul : ∀ x, m o x = x
  mul_comm : ∀ x y, m x y = m y x
  distrib_left : ∀ x y t, m x (a y t) = a (m x y) (m x t)
  distrib_right : ∀ x y t, m (a x y) t = a (m x t) (m y t)

theorem poly_ring : RingLaws Poly pzero pone padd pmul :=
  ⟨padd_assoc,padd_comm,padd_zero,padd_self,pmul_one,pone_mul,pmul_comm,pmul_add,pmul_add_left⟩

theorem bool_ring : RingLaws Bool false true Bool.xor Bool.and := by
  constructor <;> decide

theorem basis_injective : ∀ i j : Nat, pbasis i = pbasis j → i=j := by
  intro i j h
  have he := congrArg (fun p : Poly => p.1.2 i) h
  change decide (i=i) = decide (i=j) at he
  simp at he
  exact he

-- Every basis element can be produced by multiplying copies of x, with
-- arbitrary parentheses. This verifies the actual one-generator scope.
inductive Generated : Poly → Prop where
  | gen : Generated x
  | unit : Generated pone
  | zero : Generated pzero
  | add {a b : Poly} : Generated a → Generated b → Generated (padd a b)
  | mul {a b : Poly} : Generated a → Generated b → Generated (pmul a b)

theorem basis_generated (n : Nat) : Generated (pbasis n) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases he : n=0
    · subst n; exact Generated.gen
    · obtain ⟨i,j,hij,hc⟩ := code_exists n (by omega)
      have hj := code_gt i j
      rw [hc] at hj
      rw [←hc,←pmul_basis hij]
      exact Generated.mul (ih i (by omega)) (ih j hj)

theorem scalar_generated (b : Bool) : Generated (⟨scalar b,0,bound_scalar 0 b⟩ : Poly) := by
  cases b
  · exact Generated.zero
  · exact Generated.unit

theorem generated_bound (h : Nat) (p : Poly) (hp : bound h p.1) : Generated p := by
  induction h generalizing p with
  | zero =>
    have he := (bound_zero_iff_scalar p.1).mp hp
    have hp' : p = ⟨scalar p.1.1,0,bound_scalar 0 p.1.1⟩ := Subtype.ext he
    rw [hp']
    exact scalar_generated _
  | succ h ih =>
    cases he : p.1.2 h
    · exact ih p (bound_down hp he)
    · let q := padd p (pbasis h)
      have hb : bound (h+1) q.1 := bound_add hp (basis_bound h)
      have ht : q.1.2 h = false := by change (p.1.2 h ^^ decide (h=h)) = false; simp [he]
      have hq := ih q (bound_down hb ht)
      have heq : p = padd q (pbasis h) := Subtype.ext (add_add_cancel_right p.1 (basis h)).symm
      rw [heq]
      exact Generated.add hq (basis_generated h)

theorem one_generator (p : Poly) : Generated p := by
  obtain ⟨h,hp⟩ := p.2
  exact generated_bound h p hp

-- Complete, exact theorem: all the axioms, both defining preservation
-- identities, and nonadditivity on a genuinely nonassociative,
-- commutative, one-generated ring with infinitely many distinct elements.
theorem commutative_one_generator_counterexample :
    RingLaws Poly pzero pone padd pmul ∧ RingLaws Bool false true Bool.xor Bool.and ∧
    (∀ i j : Nat, pbasis i = pbasis j → i=j) ∧
    (∀ p : Poly, Generated p) ∧
    (∃ a b c : Poly, pmul (pmul a b) c ≠ pmul a (pmul b c)) ∧
    ∃ f : Poly → Bool,
      (∀ a, f (padd pone a) = (true ^^ f a)) ∧
      (∀ a b, f (pmul a b) = (f a && f b)) ∧
      f x = false ∧ f u = false ∧ f w = false ∧ f target = true ∧
      ¬ (∀ a b, f (padd a b) = (f a ^^ f b)) :=
  ⟨poly_ring,bool_ring,basis_injective,one_generator,nonassoc,
    polyF,polyF_succ,polyF_mul,polyF_x,polyF_u,polyF_w,polyF_target,nonadditive⟩

#print axioms factor_shape
#print axioms common_factor_compat
#print axioms rectangle_compat
#print axioms compatibility
#print axioms extend_law
#print axioms target_no_witness
#print axioms one_generator
#print axioms commutative_one_generator_counterexample

end CommBrachy22
