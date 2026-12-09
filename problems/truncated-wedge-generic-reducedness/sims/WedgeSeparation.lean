import Std

/- Coefficient-level certificate of the distinct-linear-power separation.
   No Mathlib; works over Lean.Grind.Field, arbitrary characteristic.
   The external algebraic bridge is to view T_1 as univariate over the
   rational function field in T_2,...,T_d and shift to each root. -/
namespace WedgeSeparation
open Lean.Grind

variable {F : Type} [Field F]
abbrev Seq (F : Type) := Nat → F

-- Finite sum over 0,...,n-1, explicitly defined to avoid auxiliary algebraic classes.
def sumUp (f : Nat → F) : Nat → F
  | 0 => 0
  | n+1 => sumUp f n + f n

theorem sumUp_zero (f : Nat → F) (n : Nat)
    (h : ∀ i, i < n → f i = 0) : sumUp f n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumUp, ih (fun i hi => h i (by omega)), h n (by omega), Semiring.add_zero]

theorem sumUp_single (f : Nat → F) (n m : Nat) (hm : m < n)
    (h : ∀ i, i < n → i ≠ m → f i = 0) : sumUp f n = f m := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hn : m = n
    · subst m
      rw [sumUp, sumUp_zero f n (fun i hi => h i (by omega) (by omega)), AddCommMonoid.zero_add]
    · have hmn : m < n := by omega
      rw [sumUp, ih hmn (fun i hi he => h i (by omega) he), h n (by omega) (by omega), Semiring.add_zero]

def zeroSeq : Seq F := fun _ => 0
def constant (a : F) : Seq F := fun n => if n = 0 then a else 0
def linear (a : F) : Seq F := fun n => if n = 0 then a else if n = 1 then 1 else 0
def padd (p q : Seq F) : Seq F := fun n => p n + q n
def pmul (p q : Seq F) : Seq F := fun n => sumUp (fun i => p i * q (n-i)) (n+1)
def Vanish (p : Seq F) (m : Nat) : Prop := ∀ i, i < m → p i = 0
def Order (p : Seq F) (m : Nat) : Prop := Vanish p m ∧ p m ≠ 0
def Degree (p : Seq F) (m : Nat) : Prop := ∀ i, m < i → p i = 0

theorem nonzero_mul {a b : F} (ha : a ≠ 0) (hb : b ≠ 0) : a*b ≠ 0 := by
  intro h
  exact (Field.of_mul_eq_zero h).elim ha hb

theorem mul_vanish {p q : Seq F} {m n : Nat} (hp : Vanish p m) (hq : Vanish q n) :
    Vanish (pmul p q) (m+n) := by
  intro k hk
  unfold pmul
  apply sumUp_zero
  intro i hi
  by_cases him : i < m
  · rw [hp i him, Semiring.zero_mul]
  · have hin : k-i < n := by omega
    rw [hq (k-i) hin, Semiring.mul_zero]

theorem mul_order_coeff {p q : Seq F} {m n : Nat} (hp : Vanish p m) (hq : Vanish q n) :
    pmul p q (m+n) = p m * q n := by
  unfold pmul
  rw [sumUp_single _ _ m (by omega) (by
    intro i hi hine
    by_cases him : i < m
    · rw [hp i him, Semiring.zero_mul]
    · have hin : m+n-i < n := by omega
      rw [hq _ hin, Semiring.mul_zero])]
  rw [show m+n-m = n by omega]

theorem mul_order {p q : Seq F} {m n : Nat} (hp : Order p m) (hq : Order q n) :
    Order (pmul p q) (m+n) := by
  constructor
  · exact mul_vanish hp.1 hq.1
  · rw [mul_order_coeff hp.1 hq.1]
    exact nonzero_mul hp.2 hq.2

theorem mul_degree {p q : Seq F} {m n : Nat} (hp : Degree p m) (hq : Degree q n) :
    Degree (pmul p q) (m+n) := by
  intro k hk
  unfold pmul
  apply sumUp_zero
  intro i hi
  by_cases him : m < i
  · rw [hp i him, Semiring.zero_mul]
  · have hin : n < k-i := by omega
    rw [hq _ hin, Semiring.mul_zero]

theorem mul_top_coeff {p q : Seq F} {m n : Nat} (hp : Degree p m) (hq : Degree q n) :
    pmul p q (m+n) = p m * q n := by
  unfold pmul
  rw [sumUp_single _ _ m (by omega) (by
    intro i hi hine
    by_cases him : m < i
    · rw [hp i him, Semiring.zero_mul]
    · have hin : n < m+n-i := by omega
      rw [hq _ hin, Semiring.mul_zero])]
  rw [show m+n-m = n by omega]

theorem zero_mul_seq {p q : Seq F} (hp : ∀ i, p i = 0) : ∀ i, pmul p q i = 0 := by
  intro i; unfold pmul
  exact sumUp_zero _ _ (fun j _ => by rw [hp j, Semiring.zero_mul])

theorem mul_zero_seq {p q : Seq F} (hq : ∀ i, q i = 0) : ∀ i, pmul p q i = 0 := by
  intro i; unfold pmul
  exact sumUp_zero _ _ (fun j _ => by rw [hq (i-j), Semiring.mul_zero])

theorem constant_order {a : F} (ha : a ≠ 0) : Order (constant a) 0 := by
  constructor
  · intro i hi; omega
  · simpa [constant] using ha

theorem linear_order_zero {a : F} (ha : a ≠ 0) : Order (linear a) 0 := by
  constructor
  · intro i hi; omega
  · simpa [linear] using ha

theorem linear_order_one : Order (linear (0:F)) 1 := by
  constructor
  · intro i hi
    have he : i=0 := by omega
    subst i
    simp [linear]
  · simp [linear, Ne.symm Field.zero_ne_one]

theorem linear_degree (a : F) : Degree (linear a) 1 := by
  intro i hi
  have h0 : i ≠ 0 := by omega
  have h1 : i ≠ 1 := by omega
  simp [linear,h0,h1]

-- Translate a coefficient list (low coefficient first) to the variable Y+c.
def translate (c : F) : List F → Seq F
  | [] => zeroSeq
  | a::as => padd (constant a) (pmul (linear c) (translate c as))

-- A nonzero finite coefficient list cannot vanish upon translation.
-- Stronger top-degree certificate is useful for the root separation.
theorem translate_top (c : F) (l : List F) :
    ((∀ a ∈ l, a = 0) ∧ (∀ i, translate c l i = 0)) ∨
    (∃ m, m < l.length ∧ translate c l m ≠ 0 ∧ Degree (translate c l) m) := by
  induction l with
  | nil => left; simp [translate, zeroSeq]
  | cons a as ih =>
    rcases ih with ⟨hall,hzero⟩ | ⟨m,hm,hnz,hd⟩
    · have hz : ∀ i, pmul (linear c) (translate c as) i = 0 := mul_zero_seq hzero
      by_cases ha : a = 0
      · left; constructor
        · intro x hx
          rcases List.mem_cons.mp hx with he | he
          · simpa [he] using ha
          · exact hall x he
        · intro i; simp [translate,padd,constant,ha,hz,Semiring.add_zero]
      · right; refine ⟨0, by simp, ?_, ?_⟩
        · simpa [translate,padd,constant,hz,Semiring.add_zero] using ha
        · intro i hi; have h0 : i ≠ 0 := by omega
          simp [translate,padd,constant,h0,hz,Semiring.add_zero]
    · right; refine ⟨1+m, by simp; omega, ?_, ?_⟩
      · have h0 : 1+m ≠ 0 := by omega
        have hc := mul_top_coeff (linear_degree c) hd
        simp [translate,padd,constant,hc,linear,Semiring.one_mul,AddCommMonoid.zero_add,hnz]
      · intro i hi
        have h0 : i ≠ 0 := by omega
        have hz := mul_degree (linear_degree c) hd i hi
        simp [translate,padd,constant,h0,hz,Semiring.add_zero]

-- Existence of the least nonzero coefficient below a known nonzero one.
theorem least_nonzero {p : Seq F} (m : Nat) (hm : p m ≠ 0) :
    ∃ j, j ≤ m ∧ Order p j := by
  induction m using Nat.strongRecOn with
  | ind m ih =>
    by_cases h : Vanish p m
    · exact ⟨m, Nat.le_refl _, h, hm⟩
    · have h' : ∃ j, j < m ∧ p j ≠ 0 := by
        unfold Vanish at h
        apply Classical.byContradiction
        intro hn
        apply h
        intro j hj
        apply Classical.byContradiction
        intro hne
        exact hn ⟨j,hj,hne⟩
      rcases h' with ⟨j,hj,hjnz⟩
      rcases ih j hj hjnz with ⟨i,hi,ho⟩
      exact ⟨i,by omega,ho⟩

theorem translate_order (c : F) (l : List F) (a : Nat) (hlen : l.length ≤ a)
    (hnz : ∃ x ∈ l, x ≠ 0) : ∃ j, j < a ∧ Order (translate c l) j := by
  rcases translate_top c l with ⟨hall,_⟩ | ⟨m,hm,hn,_⟩
  · rcases hnz with ⟨x,hx,hxn⟩; exact False.elim (hxn (hall x hx))
  · rcases least_nonzero m hn with ⟨j,hj,ho⟩; exact ⟨j,by omega,ho⟩

-- Actual products of formal linear powers, coefficient by coefficient.
def ppow (p : Seq F) : Nat → Seq F
  | 0 => constant 1
  | n+1 => pmul p (ppow p n)

theorem pow_order {p : Seq F} {m : Nat} (hp : Order p m) (n : Nat) :
    Order (ppow p n) (n*m) := by
  induction n with
  | zero => simpa [ppow] using (constant_order (F:=F) (Ne.symm Field.zero_ne_one))
  | succ n ih =>
    have h := mul_order hp ih
    simpa [ppow, Nat.succ_mul, Nat.add_comm] using h

def prodSeq : List (Seq F) → Seq F
  | [] => constant 1
  | p::ps => pmul p (prodSeq ps)

theorem prod_order_zero (ps : List (Seq F))
    (h : ∀ p ∈ ps, Order p 0) : Order (prodSeq ps) 0 := by
  induction ps with
  | nil => exact constant_order (Ne.symm Field.zero_ne_one)
  | cons p ps ih =>
    exact mul_order (h p (by simp)) (ih (fun q hq => h q (by simp [hq])))

theorem prod_vanish_of_mem (ps : List (Seq F)) (p : Seq F) (m : Nat)
    (hm : p ∈ ps) (hp : Vanish p m) : Vanish (prodSeq ps) m := by
  induction ps with
  | nil => simp at hm
  | cons q qs ih =>
    rcases List.mem_cons.mp hm with he | he
    · subst q
      simpa [prodSeq] using mul_vanish hp (show Vanish (prodSeq qs) 0 from fun i hi => by omega)
    · simpa [prodSeq] using mul_vanish (show Vanish q 0 from fun i hi => by omega) (ih he)

-- Sum over a finite vertex list, exact coefficient at one distinguished term.
def sumSeq (ps : List (Seq F)) : Seq F := fun j =>
  let rec go : List (Seq F) → F
    | [] => 0
    | p::ps => p j + go ps
  go ps

theorem sumSeq_nil (j : Nat) : sumSeq ([] : List (Seq F)) j = 0 := rfl

theorem sumSeq_cons (p : Seq F) (ps : List (Seq F)) (j : Nat) :
    sumSeq (p::ps) j = p j + sumSeq ps j := rfl

theorem sumSeq_zero (ps : List (Seq F)) (j : Nat) (h : ∀ p ∈ ps, p j = 0) : sumSeq ps j = 0 := by
  induction ps with
  | nil => rfl
  | cons p ps ih => rw [sumSeq_cons, h p (by simp), ih (fun q hq => h q (by simp [hq])), Semiring.add_zero]


variable {ι : Type} [DecidableEq ι]

def sumOver (f : ι → F) : List ι → F
  | [] => 0
  | v::vs => f v + sumOver f vs

omit [DecidableEq ι] in
theorem sumOver_zero (f : ι → F) (l : List ι)
    (h : ∀ v ∈ l, f v = 0) : sumOver f l = 0 := by
  induction l with
  | nil => rfl
  | cons w ws ih => rw [sumOver, h w (by simp), ih (fun v hv => h v (by simp [hv])), Semiring.add_zero]

theorem sumOver_single (f : ι → F) (l : List ι) (v : ι)
    (hnd : l.Nodup) (hv : v ∈ l)
    (h : ∀ w ∈ l, w ≠ v → f w = 0) : sumOver f l = f v := by
  induction l with
  | nil => simp at hv
  | cons w ws ih =>
    have hnd' := List.nodup_cons.mp hnd
    by_cases hwv : w = v
    · subst w
      rw [sumOver, sumOver_zero f ws (fun u hu => h u (by simp [hu]) (by
        intro he; subst u; exact hnd'.1 hu)), Semiring.add_zero]
    · have hvs : v ∈ ws := (List.mem_cons.mp hv).resolve_left (Ne.symm hwv)
      rw [sumOver, h w (by simp) hwv, ih hnd'.2 hvs (fun u hu he => h u (by simp [hu]) he), AddCommMonoid.zero_add]

theorem diff_nonzero {a b : F} (h : a ≠ b) : a-b ≠ 0 := by
  intro hz
  have he : a-b+b = a := by
    rw [Ring.sub_eq_add_neg, Semiring.add_assoc, Ring.neg_add_cancel, Semiring.add_zero]
  rw [hz, AddCommMonoid.zero_add] at he
  exact h he.symm

theorem diff_self (a : F) : a-a = 0 := by
  rw [Ring.sub_eq_add_neg, Semiring.add_comm, Ring.neg_add_cancel]

-- Product of all shifted powers except the indexed factor w.
def otherFactors (l : List ι) (root : ι → F) (a : ι → Nat) (c : F) (w : ι) : List (Seq F) :=
  (l.filter (fun v => v != w)).map (fun v => ppow (linear (c-root v)) (a v))

def otherProd (l : List ι) (root : ι → F) (a : ι → Nat) (c : F) (w : ι) : Seq F :=
  prodSeq (otherFactors l root a c w)

def termAt (l : List ι) (root : ι → F) (a : ι → Nat) (b : ι → F)
    (z : ι → List F) (c : F) (w : ι) : Seq F :=
  pmul (constant (b w)) (pmul (translate c (z w)) (otherProd l root a c w))

def relationAt (l : List ι) (root : ι → F) (a : ι → Nat) (b : ι → F)
    (z : ι → List F) (c : F) : Seq F :=
  fun j => sumOver (fun w => termAt l root a b z c w j) l

theorem distinguished_product_order (l : List ι) (root : ι → F) (a : ι → Nat)
    (v : ι) (hroot : ∀ w ∈ l, w ≠ v → root v ≠ root w) :
    Order (otherProd l root a (root v) v) 0 := by
  unfold otherProd
  apply prod_order_zero
  intro p hp
  unfold otherFactors at hp
  rcases List.mem_map.mp hp with ⟨w, hw, he⟩
  have hwm := List.mem_filter.mp hw
  have hne : w ≠ v := by simpa using hwm.2
  subst p
  simpa using pow_order (linear_order_zero (diff_nonzero (hroot w hwm.1 hne))) (a w)

theorem competitor_product_vanish (l : List ι) (root : ι → F) (a : ι → Nat)
    (v w : ι) (hv : v ∈ l) (hvw : v ≠ w) :
    Vanish (otherProd l root a (root v) w) (a v) := by
  unfold otherProd
  have hp : ppow (linear (root v - root v)) (a v) ∈ otherFactors l root a (root v) w := by
    unfold otherFactors
    apply List.mem_map.mpr
    exact ⟨v,List.mem_filter.mpr ⟨hv,by simpa using hvw⟩,rfl⟩
  have ho : Order (ppow (linear (root v - root v)) (a v)) (a v) := by
    rw [diff_self]
    simpa using pow_order (F:=F) linear_order_one (a v)
  exact prod_vanish_of_mem _ _ _ hp ho.1

theorem competitor_term_vanish (l : List ι) (root : ι → F) (a : ι → Nat) (b : ι → F)
    (z : ι → List F) (v w : ι) (hv : v ∈ l) (hvw : v ≠ w) :
    Vanish (termAt l root a b z (root v) w) (a v) := by
  unfold termAt
  have h := competitor_product_vanish l root a v w hv hvw
  have h1 := mul_vanish (show Vanish (translate (root v) (z w)) 0 from fun i hi => by omega) h
  have h2 := mul_vanish (show Vanish (constant (b w)) 0 from fun i hi => by omega) h1
  simpa using h2

-- Main algebraic separation. If the specialized polynomial relation is zero,
-- it is zero after translating to every root. This coefficient formulation
-- proves all its low-degree numerators with nonzero scalar are zero.
-- No characteristic, cardinality, or bound on the number of terms is imposed.
theorem linear_power_separation (l : List ι) (root : ι → F) (a : ι → Nat) (b : ι → F)
    (z : ι → List F) (hnd : l.Nodup)
    (hroot : ∀ v ∈ l, ∀ w ∈ l, w ≠ v → root v ≠ root w)
    (hlen : ∀ v ∈ l, (z v).length ≤ a v)
    (hrel : ∀ v ∈ l, ∀ j, relationAt l root a b z (root v) j = 0) :
    ∀ v ∈ l, b v ≠ 0 → ∀ x ∈ z v, x = 0 := by
  intro v hv hb x hx
  apply Classical.byContradiction
  intro hnz
  rcases translate_order (root v) (z v) (a v) (hlen v hv) ⟨x,hx,hnz⟩ with ⟨j,hj,hz⟩
  have hp := distinguished_product_order l root a v (hroot v hv)
  have ht := mul_order (constant_order hb) (mul_order hz hp)
  have htv : Order (termAt l root a b z (root v) v) j := by
    simpa [termAt] using ht
  have he : relationAt l root a b z (root v) j = termAt l root a b z (root v) v j := by
    unfold relationAt
    apply sumOver_single _ l v hnd hv
    intro w hw hne
    exact competitor_term_vanish l root a b z v w hv (Ne.symm hne) j hj
  exact htv.2 (he.symm.trans (hrel v hv j))

-- A degree-deficit lower bound: an order-h truncation cannot detect a
-- perturbation of deficit j when the edge slack is at least j.
theorem invisible_deficit (h S j : Nat) (hS : h ≤ S) (hj : j ≤ S-h) : h ≤ S-j := by omega

theorem visible_deficit (h S j : Nat) (hh : 0 < h) (hS : h ≤ S) (hj : S-h < j) : S-j < h := by
  -- A positive truncation bound is required when the subtraction saturates.
  omega


-- Direct weighted relation, without canceling a common polynomial factor.
-- The exponent m(w) is a positive integer; the scalar b(w) may be zero
-- (e.g. the image of m(w) in positive characteristic).
def weightedFactors (l : List ι) (root : ι → F) (a m : ι → Nat) (c : F) (w : ι) : List (Seq F) :=
  (l.filter (fun v => v != w)).map (fun v => ppow (linear (c-root v)) (a v * m v))

def weightedProd (l : List ι) (root : ι → F) (a m : ι → Nat) (c : F) (w : ι) : Seq F :=
  prodSeq (weightedFactors l root a m c w)

def weightedTermAt (l : List ι) (root : ι → F) (a m : ι → Nat) (b : ι → F)
    (z : ι → List F) (c : F) (w : ι) : Seq F :=
  pmul (constant (b w)) (pmul (translate c (z w))
    (pmul (ppow (linear (c-root w)) (a w * (m w-1))) (weightedProd l root a m c w)))

def weightedRelationAt (l : List ι) (root : ι → F) (a m : ι → Nat) (b : ι → F)
    (z : ι → List F) (c : F) : Seq F :=
  fun j => sumOver (fun w => weightedTermAt l root a m b z c w j) l

theorem weighted_competitor_vanish (l : List ι) (root : ι → F) (a m : ι → Nat) (b : ι → F)
    (z : ι → List F) (v w : ι) (hv : v ∈ l) (hvw : v ≠ w) :
    Vanish (weightedTermAt l root a m b z (root v) w) (a v * m v) := by
  have hp : ppow (linear (root v - root v)) (a v*m v) ∈ weightedFactors l root a m (root v) w := by
    unfold weightedFactors
    apply List.mem_map.mpr
    exact ⟨v,List.mem_filter.mpr ⟨hv,by simpa using hvw⟩,rfl⟩
  have ho : Order (ppow (linear (root v - root v)) (a v*m v)) (a v*m v) := by
    rw [diff_self]
    simpa using pow_order (F:=F) linear_order_one (a v*m v)
  have hprod : Vanish (weightedProd l root a m (root v) w) (a v*m v) :=
    prod_vanish_of_mem _ _ _ hp ho.1
  unfold weightedTermAt
  have h1 := mul_vanish (show Vanish (ppow (linear (root v-root w)) (a w*(m w-1))) 0 from fun i hi => by omega) hprod
  have h2 := mul_vanish (show Vanish (translate (root v) (z w)) 0 from fun i hi => by omega) h1
  have h3 := mul_vanish (show Vanish (constant (b w)) 0 from fun i hi => by omega) h2
  simpa using h3

theorem weighted_distinguished_order (l : List ι) (root : ι → F) (a m : ι → Nat) (b : ι → F)
    (z : ι → List F) (v : ι) (j : Nat)
    (hroot : ∀ w ∈ l, w ≠ v → root v ≠ root w)
    (hb : b v ≠ 0) (hz : Order (translate (root v) (z v)) j) :
    Order (weightedTermAt l root a m b z (root v) v) (j+a v*(m v-1)) := by
  have hprod : Order (weightedProd l root a m (root v) v) 0 := by
    unfold weightedProd
    apply prod_order_zero
    intro p hp
    unfold weightedFactors at hp
    rcases List.mem_map.mp hp with ⟨w, hw, he⟩
    have hwm := List.mem_filter.mp hw
    have hne : w ≠ v := by simpa using hwm.2
    subst p
    simpa using pow_order (linear_order_zero (diff_nonzero (hroot w hwm.1 hne))) (a w*m w)
  have hself : Order (ppow (linear (root v-root v)) (a v*(m v-1))) (a v*(m v-1)) := by
    rw [diff_self]
    simpa using pow_order (F:=F) linear_order_one (a v*(m v-1))
  have ht := mul_order (constant_order hb) (mul_order hz (mul_order hself hprod))
  simpa [weightedTermAt] using ht

theorem weighted_linear_power_separation (l : List ι) (root : ι → F) (a m : ι → Nat)
    (b : ι → F) (z : ι → List F) (hnd : l.Nodup)
    (hroot : ∀ v ∈ l, ∀ w ∈ l, w ≠ v → root v ≠ root w)
    (hm : ∀ v ∈ l, 0 < m v)
    (hlen : ∀ v ∈ l, (z v).length ≤ a v)
    (hrel : ∀ v ∈ l, ∀ j, weightedRelationAt l root a m b z (root v) j = 0) :
    ∀ v ∈ l, b v ≠ 0 → ∀ x ∈ z v, x = 0 := by
  intro v hv hb x hx
  apply Classical.byContradiction
  intro hnz
  rcases translate_order (root v) (z v) (a v) (hlen v hv) ⟨x,hx,hnz⟩ with ⟨j,hj,hz⟩
  have htv := weighted_distinguished_order l root a m b z v j (hroot v hv) hb hz
  let k := j+a v*(m v-1)
  have hk : k < a v*m v := by
    have hm' : m v = (m v-1)+1 := by have := hm v hv; omega
    calc
      k < a v+a v*(m v-1) := by dsimp [k]; omega
      _ = a v*m v := by
        conv => rhs; rw [hm']
        rw [Nat.mul_succ, Nat.add_comm]
  have he : weightedRelationAt l root a m b z (root v) k = weightedTermAt l root a m b z (root v) v k := by
    unfold weightedRelationAt
    apply sumOver_single _ l v hnd hv
    intro w hw hne
    exact weighted_competitor_vanish l root a m b z v w hv (Ne.symm hne) k hk
  exact htv.2 (he.symm.trans (hrel v hv k))

-- Edge/deficit formulation of the specialization. The family of homogeneous
-- perturbations Z(v,j) is supplied as univariate coefficient lists over the
-- fraction field of the other parameters. At every visible deficit on an
-- edge, its actual homogeneous relation must vanish after each root shift.
-- This is exactly the constraint derived from the truncated differential;
-- even a_v=h is allowed, by using a polynomial lift of its zero high part.
def weightSum (l : List ι) (a m : ι → Nat) : Nat := (l.map (fun v => a v*m v)).sum

theorem visible_homogeneous_part_zero {E : Type} (edges : E → List ι)
    (root : ι → F) (a : ι → Nat) (m : E → ι → Nat) (b : E → ι → F)
    (z : ι → Nat → List F) (h : Nat)
    (hnd : ∀ e, (edges e).Nodup)
    (hroot : ∀ v w, w ≠ v → root v ≠ root w)
    (hm : ∀ e v, v ∈ edges e → 0 < m e v)
    (hlen : ∀ v j, (z v j).length ≤ a v)
    (hrel : ∀ e j, weightSum (edges e) a (m e) - h < j →
      ∀ v ∈ edges e, ∀ q,
        weightedRelationAt (edges e) root a (m e) (b e) (fun w => z w j) (root v) q = 0) :
    ∀ v j e, v ∈ edges e → b e v ≠ 0 → weightSum (edges e) a (m e) - h < j →
      ∀ x ∈ z v j, x = 0 := by
  intro v j e hv hb hj
  exact weighted_linear_power_separation (edges e) root a (m e) (b e) (fun w => z w j)
    (hnd e) (fun v _ w _ hne => hroot v w hne) (fun v hv => hm e v hv)
    (fun v _ => hlen v j) (hrel e j hj) v hv hb

#print axioms linear_power_separation
#print axioms weighted_linear_power_separation
#print axioms visible_homogeneous_part_zero
#print axioms mul_order
#print axioms translate_order
#print axioms invisible_deficit
#print axioms visible_deficit
end WedgeSeparation
