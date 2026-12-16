import Std

namespace FreeBrachy

set_option linter.unusedSimpArgs false

theorem xor_and_right (a b c : Bool) : ((a ^^ b) && c) = (a && c ^^ b && c) := by
  cases a <;> cases b <;> cases c <;> rfl

inductive Word where
  | x | y | node (l r : Word)
  deriving DecidableEq, Repr

def Word.height : Word → Nat
  | .x | .y => 1
  | .node l r => max l.height r.height + 1

abbrev Coeff := Word → Bool
abbrev Raw := Bool × Coeff

def Bound (h : Nat) (v : Coeff) : Prop := ∀ w, h < w.height → v w = false

def NZ (v : Coeff) : Prop := ∃ w, v w = true

def zeroV : Coeff := fun _ => false

def zero : Raw := (false, zeroV)
def one : Raw := (true, zeroV)
def scalar (c : Bool) : Raw := (c, zeroV)

def add (p q : Raw) : Raw := (p.1 ^^ q.1, fun w => p.2 w ^^ q.2 w)

def graft (p q : Coeff) : Coeff
  | .node l r => p l && q r
  | _ => false

def mul (p q : Raw) : Raw :=
  (p.1 && q.1, fun w => ((p.1 && q.2 w) ^^ (q.1 && p.2 w)) ^^ graft p.2 q.2 w)

def shift (p : Raw) (c : Bool) : Raw := (p.1 ^^ c, p.2)

def X : Raw := (false, fun w => match w with | .x => true | _ => false)
def Y : Raw := (false, fun w => match w with | .y => true | _ => false)

theorem height_pos (w : Word) : 0 < w.height := by cases w <;> simp [Word.height]

theorem bound_mono {h k : Nat} {v : Coeff} (hk : h ≤ k) (hv : Bound h v) : Bound k v := by
  intro w hw
  exact hv w (by omega)

theorem bound0_iff (v : Coeff) : Bound 0 v ↔ v = zeroV := by
  constructor
  · intro h; funext w; exact h w (height_pos w)
  · intro h; subst v; intro w hw; rfl

theorem bound_zero (h : Nat) : Bound h zeroV := by intro w hw; rfl

theorem nz_or_zero (v : Coeff) : NZ v ∨ v = zeroV := by
  classical
  by_cases h : NZ v
  · exact Or.inl h
  · right; funext w
    cases e : v w
    · rfl
    · exact False.elim (h ⟨w,e⟩)

theorem nz_le {h : Nat} {v : Coeff} (hv : Bound h v) {w : Word} (hw : v w = true) : w.height ≤ h := by
  by_cases ht : w.height ≤ h
  · exact ht
  · have ff := hv w (by omega)
    simp_all

theorem add_bound {h : Nat} {p q : Raw} (hp : Bound h p.2) (hq : Bound h q.2) : Bound h (add p q).2 := by
  intro w hw
  simp [add, hp w hw, hq w hw]

theorem mul_bound {h : Nat} {p q : Raw} (hp : Bound h p.2) (hq : Bound h q.2) : Bound (h+1) (mul p q).2 := by
  intro w hw
  have ep := hp w (by omega); have eq := hq w (by omega)
  cases w with
  | x => simp [mul, graft, ep, eq]
  | y => simp [mul, graft, ep, eq]
  | node l r =>
    simp [Word.height] at hw
    have hl : h < l.height ∨ h < r.height := by omega
    rcases hl with hl | hr
    · simp [mul, graft, ep, eq, hp l hl]
    · simp [mul, graft, ep, eq, hq r hr]

theorem raw_ext {p q : Raw} (hc : p.1 = q.1) (hv : p.2 = q.2) : p = q := Prod.ext hc hv

theorem add_comm (p q : Raw) : add p q = add q p := by
  apply raw_ext
  · simp [add, Bool.xor_comm]
  · funext w; simp [add, Bool.xor_comm]

theorem add_assoc (p q r : Raw) : add (add p q) r = add p (add q r) := by
  apply raw_ext
  · simp [add, Bool.xor_assoc]
  · funext w; simp [add, Bool.xor_assoc]

theorem add_zero (p : Raw) : add p zero = p := by
  apply raw_ext
  · simp [add,zero]
  · funext w; simp [add,zero,zeroV]

theorem add_self (p : Raw) : add p p = zero := by
  apply raw_ext
  · simp [add,zero]
  · funext w; simp [add,zero,zeroV]

theorem add_eq_zero {p q : Raw} (h : add p q = zero) : p = q := by
  have h' := congrArg (fun r => add r q) h
  simpa [add_assoc,add_self,add_zero,add_comm zero q] using h'

theorem add_shift (p : Raw) (c : Bool) : add p (scalar c) = shift p c := by
  apply raw_ext
  · rfl
  · funext w; simp [add,scalar,shift,zeroV]

theorem add_of_same_coeff {p q : Raw} (h : p.2 = q.2) : add p q = scalar (p.1 ^^ q.1) := by
  apply raw_ext
  · rfl
  · funext w; simp [add, scalar, zeroV, h]

theorem shift_eq_add (p : Raw) (c : Bool) : shift p c = add p (scalar c) := (add_shift p c).symm

theorem shift_shift (p : Raw) (c d : Bool) : shift (shift p c) d = shift p (c ^^ d) := by
  apply raw_ext
  · simp [shift, Bool.xor_assoc]
  · rfl

theorem shift_scalar_same (p q : Raw) (h : p.2 = q.2) : shift p (p.1 ^^ q.1) = q := by
  apply raw_ext
  · simp [shift, Bool.xor_assoc]
  · exact h

theorem mul_scalar_left (c : Bool) (p : Raw) : mul (scalar c) p = if c then p else zero := by
  cases c <;> apply raw_ext <;> try simp [mul,scalar,zero]
  all_goals funext w; cases w <;> simp [mul,graft,scalar,zero,zeroV]

theorem mul_scalar_right (p : Raw) (c : Bool) : mul p (scalar c) = if c then p else zero := by
  cases c <;> apply raw_ext <;> try simp [mul,scalar,zero]
  all_goals funext w; cases w <;> simp [mul,graft,scalar,zero,zeroV]

-- Bilinearity of the graft product, checked on coefficient bits.
theorem graft_add_left (p q r : Coeff) (w : Word) :
  graft (fun v => p v ^^ q v) r w = (graft p r w ^^ graft q r w) := by
  cases w with
  | x => rfl
  | y => rfl
  | node l r' => simp [graft, xor_and_right]

theorem graft_add_right (p q r : Coeff) (w : Word) :
  graft p (fun v => q v ^^ r v) w = (graft p q w ^^ graft p r w) := by
  cases w with
  | x => rfl
  | y => rfl
  | node l r' => simp [graft, Bool.and_xor_distrib_left]

theorem mul_add_left (p q r : Raw) : mul (add p q) r = add (mul p r) (mul q r) := by
  apply raw_ext
  · simp [mul,add,xor_and_right]
  · funext w
    simp only [mul,add,graft_add_left,xor_and_right,Bool.and_xor_distrib_left]
    simp [Bool.xor_assoc,Bool.xor_comm,Bool.xor_left_comm]

theorem mul_add_right (p q r : Raw) : mul p (add q r) = add (mul p q) (mul p r) := by
  apply raw_ext
  · simp [mul,add,Bool.and_xor_distrib_left]
  · funext w
    simp only [mul,add,graft_add_right,xor_and_right,Bool.and_xor_distrib_left]
    simp [Bool.xor_assoc,Bool.xor_comm,Bool.xor_left_comm]

-- A product above both input bounds has only its graft coefficient.
theorem mul_high {h : Nat} {p q : Raw} (hp : Bound h p.2) (hq : Bound h q.2)
    {w : Word} (hw : h < w.height) : (mul p q).2 w = graft p.2 q.2 w := by
  simp [mul, hp w hw, hq w hw]

theorem lower_bounds_of_product {h : Nat} {p q : Raw}
    (hp : Bound (h+1) p.2) (hq : Bound (h+1) q.2)
    (hm : Bound (h+1) (mul p q).2) (np : NZ p.2) (nq : NZ q.2) :
    Bound h p.2 ∧ Bound h q.2 := by
  rcases np with ⟨u,hu⟩
  rcases nq with ⟨v,hv⟩
  constructor
  · intro w hw
    cases e : p.2 w
    · rfl
    · have hnode : h+1 < (Word.node w v).height := by
        simp [Word.height]; omega
      have z := hm (.node w v) hnode
      rw [mul_high hp hq hnode] at z
      simp [graft,e,hv] at z
  · intro w hw
    cases e : q.2 w
    · rfl
    · have hnode : h+1 < (Word.node u w).height := by
        simp [Word.height]; omega
      have z := hm (.node u w) hnode
      rw [mul_high hp hq hnode] at z
      simp [graft,hu,e] at z

theorem mul_nonconstant {h : Nat} {p q : Raw}
    (hp : Bound h p.2) (hq : Bound h q.2) (np : NZ p.2) (nq : NZ q.2) :
    NZ (mul p q).2 := by
  induction h with
  | zero =>
    rcases np with ⟨w, hw⟩
    have := hp w (height_pos w)
    simp_all
  | succ h ih =>
    rcases nz_or_zero (mul p q).2 with hm | hm
    · exact hm
    · have hb : Bound (h+1) (mul p q).2 := by rw [hm]; exact bound_zero _
      obtain ⟨hp',hq'⟩ := lower_bounds_of_product hp hq hb np nq
      exact ih hp' hq'

theorem eq_scalar_of_coeff {p : Raw} (h : p.2 = zeroV) : p = scalar p.1 :=
  raw_ext rfl h

theorem mul_const_cancel_left {h : Nat} {p q : Raw}
    (hp : Bound h p.2) (hq : Bound h q.2) (nq : NZ q.2)
    (hm : (mul p q).2 = zeroV) : p = zero := by
  rcases nz_or_zero p.2 with np | zp
  · rcases mul_nonconstant hp hq np nq with ⟨w,hw⟩
    rw [hm] at hw; contradiction
  · have hs : p = scalar p.1 := eq_scalar_of_coeff zp
    cases hc : p.1
    · rw [hc] at hs; exact hs
    · rw [hc] at hs; rw [hs,mul_scalar_left] at hm
      simp at hm
      rcases nq with ⟨w,hw⟩
      rw [hm] at hw; contradiction

theorem mul_const_cancel_right {h : Nat} {p q : Raw}
    (hp : Bound h p.2) (hq : Bound h q.2) (np : NZ p.2)
    (hm : (mul p q).2 = zeroV) : q = zero := by
  rcases nz_or_zero q.2 with nq | zq
  · rcases mul_nonconstant hp hq np nq with ⟨w,hw⟩
    rw [hm] at hw; contradiction
  · have hs : q = scalar q.1 := eq_scalar_of_coeff zq
    cases hc : q.1
    · rw [hc] at hs; exact hs
    · rw [hc] at hs; rw [hs,mul_scalar_right] at hm
      simp at hm
      rcases np with ⟨w,hw⟩
      rw [hm] at hw; contradiction

-- At a new height, two factorizations with the same nonscalar part have a
-- common left or right nonscalar factor. No unique factorization assumption.
theorem common_factor {h : Nat} {p q r s : Raw}
    (hp : Bound h p.2) (hq : Bound h q.2)
    (hr : Bound h r.2) (hs : Bound h s.2)
    (hm : ¬ Bound h (mul p q).2) (he : (mul p q).2 = (mul r s).2) :
    (q.2 = s.2 ∧ NZ q.2) ∨ (p.2 = r.2 ∧ NZ p.2) := by
  classical
  have hw : ∃ w, h < w.height ∧ (mul p q).2 w = true := by
    by_cases hn : ∃ w, h < w.height ∧ (mul p q).2 w = true
    · exact hn
    · exfalso; apply hm; intro w hgt
      cases e : (mul p q).2 w
      · rfl
      · exact False.elim (hn ⟨w,hgt,e⟩)
  rcases hw with ⟨w, hgt, hw⟩
  rw [mul_high hp hq hgt] at hw
  cases w with
  | x => contradiction
  | y => contradiction
  | node u v =>
    simp [graft] at hw
    obtain ⟨hu,hv⟩ := hw
    have hlu := nz_le hp hu
    have hlv := nz_le hq hv
    have htop : u.height = h ∨ v.height = h := by
      simp [Word.height] at hgt
      omega
    have e' (w : Word) (hgt : h < w.height) : graft p.2 q.2 w = graft r.2 s.2 w := by
      rw [← mul_high hp hq hgt, he, mul_high hr hs hgt]
    rcases htop with huH | hvH
    · left; refine ⟨?_,⟨v,hv⟩⟩
      have hn (z : Word) : h < (Word.node u z).height := by simp [Word.height]; omega
      have htest := e' (.node u v) (hn v)
      simp [graft,hu,hv] at htest
      have hru : r.2 u = true := by
        cases h1 : r.2 u <;> simp_all
      funext z
      have hh := e' (.node u z) (hn z)
      simpa [graft,hu,hru] using hh
    · right; refine ⟨?_,⟨u,hu⟩⟩
      have hn (z : Word) : h < (Word.node z v).height := by simp [Word.height]; omega
      have htest := e' (.node u v) (hn u)
      simp [graft,hu,hv] at htest
      have hsv : s.2 v = true := by
        cases h1 : s.2 v <;> simp_all
      funext z
      have hh := e' (.node z v) (hn z)
      simpa [graft,hv,hsv] using hh

theorem shift_true_back (p : Raw) : shift (shift p true) true = p := by
  rw [shift_shift]; rcases p with ⟨c,v⟩; cases c <;> rfl

theorem mul_shift_true_right (p q : Raw) : mul p (shift q true) = add (mul p q) p := by
  rw [shift_eq_add, mul_add_right, mul_scalar_right]
  rfl

theorem mul_shift_true_left (p q : Raw) : mul (shift p true) q = add (mul p q) q := by
  rw [shift_eq_add, mul_add_left, mul_scalar_left]
  rfl

theorem solve_add {p q r : Raw} (h : add p q = r) : p = add r q := by
  have h' := congrArg (fun z => add z q) h
  simpa [add_assoc,add_self,add_zero] using h'

theorem shift_add_cancel (p r : Raw) (k : Bool) :
    add (shift r k) (add p r) = shift p k := by
  apply raw_ext
  · simp [shift,add,Bool.xor_assoc,Bool.xor_comm,Bool.xor_left_comm]
  · funext w; simp [shift,add,Bool.xor_assoc,Bool.xor_comm,Bool.xor_left_comm]

def ShiftLaw (F : Raw → Bool) : Prop := ∀ p c, F (shift p c) = (F p ^^ c)
def ProductLaw (h : Nat) (F : Raw → Bool) : Prop :=
  ∀ p q, Bound h p.2 → Bound h q.2 → Bound h (mul p q).2 →
    F (mul p q) = (F p && F q)

-- Finite Boolean laws, proved by ordinary kernel reduction (not native_decide).
theorem compat_right_bits : ∀ a b c d u k : Bool,
    (c ^^ k) = (u && b) → (a ^^ k) = (u && d) → d = (b ^^ true) →
    ((a && b) ^^ (c && d)) = k := by decide

theorem compat_left_bits : ∀ a b c d u k : Bool,
    (d ^^ k) = (a && u) → (b ^^ k) = (c && u) → c = (a ^^ true) →
    ((a && b) ^^ (c && d)) = k := by decide

theorem extend_bits : ∀ a b c d e k : Bool,
    ((a && b) ^^ (c && d)) = (e ^^ k) →
    (e ^^ ((c && d) ^^ k)) = (a && b) := by decide

theorem right_compat {h : Nat} {F : Raw → Bool} (sf : ShiftLaw F) (mf : ProductLaw h F)
    {p q r s : Raw}
    (hp : Bound h p.2) (hq : Bound h q.2) (hr : Bound h r.2) (hs : Bound h s.2)
    (hm : (mul p q).2 = (mul r s).2) (hqs : q.2 = s.2) (nq : NZ q.2) :
    ((F p && F q) ^^ (F r && F s)) = ((mul p q).1 ^^ (mul r s).1) := by
  let k := (mul p q).1 ^^ (mul r s).1
  have rel : add (mul p q) (mul r s) = scalar k := add_of_same_coeff hm
  let U := add p r
  have hU : Bound h U.2 := add_bound hp hr
  by_cases hc : q.1 = s.1
  · have eq : q = s := raw_ext hc hqs
    subst s
    rw [← mul_add_left] at rel
    have hz : (mul U q).2 = zeroV := congrArg Prod.snd rel
    have he := mul_const_cancel_left hU hq nq hz
    have hpr : p = r := add_eq_zero he
    subst r
    simp
  · have hc' : (q.1 ^^ s.1) = true := by cases h1 : q.1 <;> cases h2 : s.1 <;> simp_all
    have hss : shift q true = s := by rw [← hc']; exact shift_scalar_same q s hqs
    have hA : add (mul U q) r = scalar k := by
      rw [← hss, mul_shift_true_right, ← add_assoc, ← mul_add_left] at rel
      exact rel
    have hB : mul U q = shift r k := by
      rw [solve_add hA, add_comm, add_shift]
    have hC : mul U s = shift p k := by
      rw [← hss, mul_shift_true_right, hB]
      exact shift_add_cancel p r k
    have hb : Bound h (mul U q).2 := by rw [hB]; exact hr
    have hcB : Bound h (mul U s).2 := by rw [hC]; exact hp
    have fB := mf U q hU hq hb
    have fC := mf U s hU hs hcB
    rw [hB, sf] at fB
    rw [hC, sf] at fC
    have fs := sf q true
    rw [hss] at fs
    change ((F p && F q) ^^ (F r && F s)) = k
    exact compat_right_bits (F p) (F q) (F r) (F s) (F U) k fB fC fs

theorem left_compat {h : Nat} {F : Raw → Bool} (sf : ShiftLaw F) (mf : ProductLaw h F)
    {p q r s : Raw}
    (hp : Bound h p.2) (hq : Bound h q.2) (hr : Bound h r.2) (hs : Bound h s.2)
    (hm : (mul p q).2 = (mul r s).2) (hpr : p.2 = r.2) (np : NZ p.2) :
    ((F p && F q) ^^ (F r && F s)) = ((mul p q).1 ^^ (mul r s).1) := by
  let k := (mul p q).1 ^^ (mul r s).1
  have rel : add (mul p q) (mul r s) = scalar k := add_of_same_coeff hm
  let U := add q s
  have hU : Bound h U.2 := add_bound hq hs
  by_cases hc : p.1 = r.1
  · have eq : p = r := raw_ext hc hpr
    subst r
    rw [← mul_add_right] at rel
    have hz : (mul p U).2 = zeroV := congrArg Prod.snd rel
    have he := mul_const_cancel_right hp hU np hz
    have hqs : q = s := add_eq_zero he
    subst s
    simp
  · have hc' : (p.1 ^^ r.1) = true := by cases h1 : p.1 <;> cases h2 : r.1 <;> simp_all
    have hrr : shift p true = r := by rw [← hc']; exact shift_scalar_same p r hpr
    have hA : add (mul p U) s = scalar k := by
      rw [← hrr, mul_shift_true_left, ← add_assoc, ← mul_add_right] at rel
      exact rel
    have hB : mul p U = shift s k := by
      rw [solve_add hA, add_comm, add_shift]
    have hC : mul r U = shift q k := by
      rw [← hrr, mul_shift_true_left, hB]
      exact shift_add_cancel q s k
    have hb : Bound h (mul p U).2 := by rw [hB]; exact hs
    have hcB : Bound h (mul r U).2 := by rw [hC]; exact hq
    have fB := mf p U hp hU hb
    have fC := mf r U hr hU hcB
    rw [hB, sf] at fB
    rw [hC, sf] at fC
    have fr := sf p true
    rw [hrr] at fr
    change ((F p && F q) ^^ (F r && F s)) = k
    exact compat_left_bits (F p) (F q) (F r) (F s) (F U) k fB fC fr

theorem compatibility {h : Nat} {F : Raw → Bool} (sf : ShiftLaw F) (mf : ProductLaw h F)
    {p q r s : Raw}
    (hp : Bound h p.2) (hq : Bound h q.2) (hr : Bound h r.2) (hs : Bound h s.2)
    (hn : ¬Bound h (mul p q).2) (he : (mul p q).2 = (mul r s).2) :
    ((F p && F q) ^^ (F r && F s)) = ((mul p q).1 ^^ (mul r s).1) := by
  rcases common_factor hp hq hr hs hn he with ⟨eq,nz⟩ | ⟨eq,nz⟩
  · exact right_compat sf mf hp hq hr hs he eq nz
  · exact left_compat sf mf hp hq hr hs he eq nz

-- A factorization modulo the scalar coordinate, with both factors at an
-- earlier height. The choice of factorization will be proved immaterial.
def FactorAt (h : Nat) (v : Coeff) : Prop :=
  ∃ pq : Raw × Raw, Bound h pq.1.2 ∧ Bound h pq.2.2 ∧ (mul pq.1 pq.2).2 = v

noncomputable def G : Nat → Coeff → Bool
  | 0, _ => false
  | h+1, v => by
    classical
    exact if Bound h v then G h v else
      if e : FactorAt h v then
        let pq := Classical.choose e
        (((pq.1.1 ^^ G h pq.1.2) && (pq.2.1 ^^ G h pq.2.2)) ^^ (mul pq.1 pq.2).1)
      else if v = (add X Y).2 then true else false

noncomputable def F (h : Nat) (p : Raw) : Bool := p.1 ^^ G h p.2

theorem G_stable {h : Nat} {v : Coeff} (hb : Bound h v) : G (h+1) v = G h v := by
  rw [G]; simp [hb]

theorem F_stable {h : Nat} {p : Raw} (hb : Bound h p.2) : F (h+1) p = F h p := by
  rw [F,F,G_stable hb]

theorem G_zero (h : Nat) : G h zeroV = false := by
  induction h with
  | zero => rfl
  | succ h ih => rw [G_stable (bound_zero h),ih]

theorem F_scalar (h : Nat) (c : Bool) : F h (scalar c) = c := by
  simp [F,scalar,G_zero]

theorem F_zero (h : Nat) : F h zero = false := F_scalar h false

theorem F_shift (h : Nat) : ShiftLaw (F h) := by
  intro p c
  simp [F,shift,Bool.xor_assoc,Bool.xor_comm,Bool.xor_left_comm]

theorem G_choice {h : Nat} {v : Coeff} (hb : ¬Bound h v) (e : FactorAt h v) :
    G (h+1) v = (((F h (Classical.choose e).1) && (F h (Classical.choose e).2)) ^^
      (mul (Classical.choose e).1 (Classical.choose e).2).1) := by
  rw [G]
  simp [hb,e,F]

theorem G_free {h : Nat} {v : Coeff} (hb : ¬Bound h v) (e : ¬FactorAt h v) :
    G (h+1) v = (by classical exact if v = (add X Y).2 then true else false) := by
  classical
  rw [G]; simp [hb,e]

theorem F_product (h : Nat) : ProductLaw h (F h) := by
  induction h with
  | zero =>
    intro p q hp hq hm
    have pe := eq_scalar_of_coeff ((bound0_iff _).1 hp)
    rw [pe,mul_scalar_left,F_scalar]
    cases e : p.1 <;> simp [e,F_zero]
  | succ h ih =>
    intro p q hp hq hm
    rcases (nz_or_zero p.2).symm with zp | np
    · have pe := eq_scalar_of_coeff zp
      have fp : F (h+1) p = p.1 := by rw [pe,F_scalar]; rfl
      rw [pe,mul_scalar_left, F_scalar]
      cases e : p.1 <;> simp [e,F_zero]
    rcases (nz_or_zero q.2).symm with zq | nq
    · have qe := eq_scalar_of_coeff zq
      rw [qe,mul_scalar_right,F_scalar]
      cases e : q.1 <;> simp [e,F_zero]
    obtain ⟨hp',hq'⟩ := lower_bounds_of_product hp hq hm np nq
    rw [F_stable hp',F_stable hq']
    by_cases hm' : Bound h (mul p q).2
    · rw [F_stable hm']; exact ih p q hp' hq' hm'
    · have e : FactorAt h (mul p q).2 := ⟨(p,q),hp',hq',rfl⟩
      let rs := Classical.choose e
      have spec : Bound h rs.1.2 ∧ Bound h rs.2.2 ∧ (mul rs.1 rs.2).2 = (mul p q).2 := Classical.choose_spec e
      have comp := compatibility (F_shift h) ih hp' hq' spec.1 spec.2.1 hm' spec.2.2.symm
      have cg := G_choice hm' e
      change G (h+1) (mul p q).2 = ((F h rs.1 && F h rs.2) ^^ (mul rs.1 rs.2).1) at cg
      change ((mul p q).1 ^^ G (h+1) (mul p q).2) = (F h p && F h q)
      rw [cg]
      exact extend_bits (F h p) (F h q) (F h rs.1) (F h rs.2) (mul p q).1 (mul rs.1 rs.2).1 comp

theorem F_agree {h k : Nat} {p : Raw} (hk : h ≤ k) (hp : Bound h p.2) : F k p = F h p := by
  induction k with
  | zero =>
    have he : h = 0 := by omega
    subst h
    rfl
  | succ k ih =>
    by_cases e : h = k+1
    · rw [e]
    · have hle : h ≤ k := by omega
      rw [F_stable (bound_mono hle hp), ih hle]

def FinitePoly (p : Raw) : Prop := ∃ h, Bound h p.2
abbrev Poly := {p : Raw // FinitePoly p}

def pZero : Poly := ⟨zero,⟨0,bound_zero 0⟩⟩
def pOne : Poly := ⟨one,⟨0,bound_zero 0⟩⟩

theorem X_bound : Bound 1 X.2 := by
  intro w hw; cases w <;> simp_all [X,Word.height]
theorem Y_bound : Bound 1 Y.2 := by
  intro w hw; cases w <;> simp_all [Y,Word.height]

def pX : Poly := ⟨X,⟨1,X_bound⟩⟩
def pY : Poly := ⟨Y,⟨1,Y_bound⟩⟩

def pAdd (p q : Poly) : Poly := ⟨add p.val q.val, by
  rcases p.property with ⟨h,hp⟩
  rcases q.property with ⟨k,hq⟩
  exact ⟨max h k,add_bound (bound_mono (Nat.le_max_left ..) hp)
    (bound_mono (Nat.le_max_right ..) hq)⟩⟩

def pMul (p q : Poly) : Poly := ⟨mul p.val q.val, by
  rcases p.property with ⟨h,hp⟩
  rcases q.property with ⟨k,hq⟩
  exact ⟨max h k + 1,mul_bound (bound_mono (Nat.le_max_left ..) hp)
    (bound_mono (Nat.le_max_right ..) hq)⟩⟩

-- All ring laws are explicit (no associativity of multiplication is assumed).
structure UnitalNonassocRing (R : Type) where
  zero : R
  one : R
  add : R → R → R
  neg : R → R
  mul : R → R → R
  addAssoc : ∀ a b c, add (add a b) c = add a (add b c)
  addComm : ∀ a b, add a b = add b a
  addZero : ∀ a, add a zero = a
  addNeg : ∀ a, add a (neg a) = zero
  mulOne : ∀ a, mul a one = a
  oneMul : ∀ a, mul one a = a
  leftDistrib : ∀ a b c, mul a (add b c) = add (mul a b) (mul a c)
  rightDistrib : ∀ a b c, mul (add a b) c = add (mul a c) (mul b c)
  nontrivial : zero ≠ one

def polyRing : UnitalNonassocRing Poly where
  zero := pZero
  one := pOne
  add := pAdd
  neg := id
  mul := pMul
  addAssoc a b c := Subtype.ext (add_assoc a.val b.val c.val)
  addComm a b := Subtype.ext (add_comm a.val b.val)
  addZero a := Subtype.ext (add_zero a.val)
  addNeg a := Subtype.ext (add_self a.val)
  mulOne a := Subtype.ext (mul_scalar_right a.val true)
  oneMul a := Subtype.ext (mul_scalar_left true a.val)
  leftDistrib a b c := Subtype.ext (mul_add_right a.val b.val c.val)
  rightDistrib a b c := Subtype.ext (mul_add_left a.val b.val c.val)
  nontrivial := by
    intro h
    have e := congrArg (fun p : Poly => p.val.1) h
    contradiction

def boolRing : UnitalNonassocRing Bool where
  zero := false
  one := true
  add := Bool.xor
  neg := id
  mul := Bool.and
  addAssoc := by decide
  addComm := by decide
  addZero := by decide
  addNeg := by decide
  mulOne := by decide
  oneMul := by decide
  leftDistrib := by decide
  rightDistrib := by decide
  nontrivial := by decide

theorem bool_assoc : ∀ a b c : Bool, boolRing.mul (boolRing.mul a b) c =
  boolRing.mul a (boolRing.mul b c) := by decide

theorem poly_nonassoc : ∃ a b c : Poly, polyRing.mul (polyRing.mul a b) c ≠
    polyRing.mul a (polyRing.mul b c) := by
  refine ⟨pX,pY,pX,?_⟩
  intro h
  have e := congrArg (fun p : Poly => p.val.2 (.node (.node .x .y) .x)) h
  contradiction

noncomputable def polyF (p : Poly) : Bool := F (Classical.choose p.property) p.val

theorem polyF_at (p : Poly) {h : Nat} (hp : Bound h p.val.2) : polyF p = F h p.val := by
  let k := Classical.choose p.property
  have hk : Bound k p.val.2 := Classical.choose_spec p.property
  change F k p.val = F h p.val
  calc
    F k p.val = F (max k h) p.val := (F_agree (Nat.le_max_left ..) hk).symm
    _ = F h p.val := F_agree (Nat.le_max_right ..) hp

theorem polyF_zero : polyF pZero = false := by
  rw [polyF_at pZero (bound_zero 0)]
  exact F_zero 0

theorem polyF_succ (p : Poly) : polyF (pAdd pOne p) = (true ^^ polyF p) := by
  rcases p.property with ⟨h,hp⟩
  have he : (pAdd pOne p).val = shift p.val true := by
    change add one p.val = shift p.val true
    rw [add_comm]; exact add_shift p.val true
  have hb : Bound h (pAdd pOne p).val.2 := by rw [he]; exact hp
  rw [polyF_at _ hb, polyF_at _ hp, he, F_shift]
  exact Bool.xor_comm _ _

theorem polyF_mul (p q : Poly) : polyF (pMul p q) = (polyF p && polyF q) := by
  rcases p.property with ⟨h,hp⟩
  rcases q.property with ⟨k,hq⟩
  let t := max h k
  have hp' : Bound t p.val.2 := bound_mono (Nat.le_max_left ..) hp
  have hq' : Bound t q.val.2 := bound_mono (Nat.le_max_right ..) hq
  have hm : Bound (t+1) (pMul p q).val.2 := mul_bound hp' hq'
  have hpt : Bound (t+1) p.val.2 := bound_mono (by omega) hp'
  have hqt : Bound (t+1) q.val.2 := bound_mono (by omega) hq'
  rw [polyF_at _ hm,polyF_at _ hpt,polyF_at _ hqt]
  exact F_product (t+1) p.val q.val hpt hqt hm

theorem no_factor_zero {v : Coeff} (hn : ¬Bound 0 v) : ¬FactorAt 0 v := by
  intro e
  rcases e with ⟨⟨p,q⟩,hp,hq,hm⟩
  change Bound 0 p.2 at hp
  change Bound 0 q.2 at hq
  change (mul p q).2 = v at hm
  have ep := eq_scalar_of_coeff ((bound0_iff _).1 hp)
  have hb : Bound 0 (mul p q).2 := by
    rw [ep,mul_scalar_left]
    cases ec : p.1
    · exact bound_zero 0
    · exact hq
  rw [hm] at hb; exact hn hb

theorem nx : ¬Bound 0 X.2 := by intro h; have e := h .x (by decide); contradiction
theorem ny : ¬Bound 0 Y.2 := by intro h; have e := h .y (by decide); contradiction
theorem nxy : ¬Bound 0 (add X Y).2 := by intro h; have e := h .x (by decide); contradiction

theorem xne : X.2 ≠ (add X Y).2 := by
  intro h; have e := congrFun h Word.y; contradiction
theorem yne : Y.2 ≠ (add X Y).2 := by
  intro h; have e := congrFun h Word.x; contradiction

theorem polyF_x : polyF pX = false := by
  classical
  rw [polyF_at pX X_bound]
  change (false ^^ G 1 X.2) = false
  rw [G_free nx (no_factor_zero nx)]
  simp [xne]

theorem polyF_y : polyF pY = false := by
  classical
  rw [polyF_at pY Y_bound]
  change (false ^^ G 1 Y.2) = false
  rw [G_free ny (no_factor_zero ny)]
  simp [yne]

theorem polyF_xy : polyF (pAdd pX pY) = true := by
  classical
  rw [polyF_at _ (add_bound X_bound Y_bound)]
  change (false ^^ G 1 (add X Y).2) = true
  rw [G_free nxy (no_factor_zero nxy)]
  simp

def IsBrachy {R S : Type} (r : UnitalNonassocRing R) (s : UnitalNonassocRing S)
    (f : R → S) : Prop :=
  (∀ a, f (r.add r.one a) = s.add s.one (f a)) ∧
  (∀ a b, f (r.mul a b) = s.mul (f a) (f b))

def IsAdditive {R S : Type} (r : UnitalNonassocRing R) (s : UnitalNonassocRing S)
    (f : R → S) : Prop := ∀ a b, f (r.add a b) = s.add (f a) (f b)

-- Wehrung, Section 11.4, Problem 1: a negative answer, even with target F₂.
theorem wehrung_problem1_counterexample :
    ∃ f : Poly → Bool, IsBrachy polyRing boolRing f ∧
      f pZero = false ∧ f pX = false ∧ f pY = false ∧ f (pAdd pX pY) = true ∧
      ¬ IsAdditive polyRing boolRing f := by
  refine ⟨polyF,⟨polyF_succ,polyF_mul⟩,polyF_zero,polyF_x,polyF_y,polyF_xy,?_⟩
  intro h
  have e := h pX pY
  change polyF (pAdd pX pY) = (polyF pX ^^ polyF pY) at e
  rw [polyF_xy,polyF_x,polyF_y] at e
  contradiction

#print axioms polyRing
#print axioms boolRing
#print axioms bool_assoc
#print axioms poly_nonassoc
#print axioms wehrung_problem1_counterexample

end FreeBrachy
