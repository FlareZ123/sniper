import Std
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace ModelII32
abbrev F := Fin 32

def add (a b : F) : F := Fin.ofNat 32 (a.val ^^^ b.val)
def xtime (x : Nat) : Nat := if x.testBit 4 then (x <<< 1) ^^^ 37 else x <<< 1
def mulRaw (a b : Nat) : Nat :=
  let a1 := xtime a
  let a2 := xtime a1
  let a3 := xtime a2
  let a4 := xtime a3
  (if b.testBit 0 then a else 0) ^^^ (if b.testBit 1 then a1 else 0) ^^^
  (if b.testBit 2 then a2 else 0) ^^^ (if b.testBit 3 then a3 else 0) ^^^
  (if b.testBit 4 then a4 else 0)
def mul (a b : F) : F := Fin.ofNat 32 (mulRaw a.val b.val)
def sq (a : F) : F := mul a a
def tr (a : F) : Bool := a.val.testBit 0 != a.val.testBit 3
def elems : List F := List.finRange 32
def nonzero : List F := elems.filter (· != 0)

-- x^15 is x^(-1/2) for nonzero x; explicit table verified below.
def invSqrt (a : F) : F := Fin.ofNat 32 ([0, 1, 31, 21, 18, 28, 10, 17, 29, 2, 22, 4, 24, 11, 25, 16, 9, 23, 27, 20, 14, 12, 19, 3, 5, 8, 7, 15, 26, 30, 6, 13][a.val]!)

-- Arithmetic isolation of the two relevant Laurent exponents, uniform in q.
def powerShape (q u : Nat) : Prop := 1 <= u ∧ 2*u <= q ∧ (u=1 ∨ u=2 ∨ u%4=0)
theorem pos_isolation (q u v e : Nat) (hq : 32<=q) (he : e=5 ∨ e=9)
    (hu : powerShape q u) (hv : powerShape q v)
    (hs : u+v=e) : (u=1 ∧ v=e-1) ∨ (v=1 ∧ u=e-1) := by
  unfold powerShape at hu hv
  omega

theorem neg_isolation (q u v e : Nat) (hq : 32<=q) (h4 : q%4=0)
    (he : e=5 ∨ e=9) (hu : powerShape q u) (hv : powerShape q v) : u+v ≠ q-1-e := by
  unfold powerShape at hu hv
  omega

theorem diff_isolation (q u v e : Nat) (hq : 32<=q) (he : e=5 ∨ e=9)
    (hu : powerShape q u) (hv : powerShape q v) : u ≠ v+e := by
  unfold powerShape at hu hv
  omega

theorem single_isolation (q u e : Nat) (hq : 32<=q) (he : e=5 ∨ e=9)
    (hu : powerShape q u) : u ≠ e ∧ u ≠ q-1-e := by
  unfold powerShape at hu
  omega

-- All modular aliases are ruled out by the bounds on powers of two.
theorem pos_alias (q u v e : Nat) (hq : 32<=q) (he : e=5 ∨ e=9)
    (hu : powerShape q u) (hv : powerShape q v) : u+v ≠ q-1+e := by
  unfold powerShape at hu hv
  omega

theorem neg_alias (q u v e : Nat) (hq : 32<=q) (he : e=5 ∨ e=9)
    (hu : powerShape q u) (hv : powerShape q v) : u+v ≠ 2*(q-1)-e := by
  unfold powerShape at hu hv
  omega

theorem diff_alias (q u v e : Nat) (hq : 32<=q) (he : e=5 ∨ e=9)
    (hu : powerShape q u) (hv : powerShape q v) : u+q-1 ≠ v+e := by
  unfold powerShape at hu hv
  omega


-- Literal finite field operations: GF(2)[X]/(X^5+X^2+1).
theorem invSqrt_correct : ∀ a : F, a ≠ 0 → mul a (sq (invSqrt a)) = 1 := by decide

def tracePoly (a : F) : F :=
  let a2 := sq a
  let a4 := sq a2
  let a8 := sq a4
  let a16 := sq a8
  add a (add a2 (add a4 (add a8 a16)))
theorem trace_correct : ∀ a : F, tracePoly a = (if tr a then 1 else 0) := by decide

def crossDiff (a b k : F) : F := add (mul a (add k 1)) (mul b (add (invSqrt k) 1))
-- Fast trace table, independently verified against field multiplication.
def traceTable : Array Nat := #[0,1437226410,252702960,1520805210,3425907660,2576967270,3275539260,2526451350,2774181210,4042322160,2857719210,4294901760,1768527510,1019462460,1717986918,869020620,1010580540,1771465110,859032780,1721342310,4027518960,2779077210,4278255360,2863311530,2573637990,3435973836,2523490710,3284352060,1431677610,16776960,1515870810,267390960]
def trFast (c v : F) : Bool := traceTable[c.val]!.testBit v.val
theorem trFast_correct : ∀ c v : F, trFast c v = tr (mul c v) := by decide

def nontrivial : List F := elems.filter (fun v => v != 0 && v != 1)
def maskStep (mask : Nat) (v : F) : Nat := if tr v then mask else mask ||| (1 <<< v.val)
def diffMask (a b : F) : Nat := nonzero.foldl (fun mask k => maskStep mask (crossDiff a b k)) 0

def spanCheck (a b : F) : Bool :=
  let mask := diffMask a b
  nontrivial.all (fun c => (mask &&& traceTable[c.val]!) != 0)

-- All 961 ordered nonzero pairs, checking every annihilator outside F_2.
theorem cross_span32 : ∀ a b : F, a ≠ 0 → b ≠ 0 → spanCheck a b = true := by decide

theorem maskStep_bit (mask : Nat) (v w : F) :
    (maskStep mask v).testBit w.val = (mask.testBit w.val || (!tr v && (v == w))) := by
  unfold maskStep
  have hh : decide (v.val = w.val) = (v == w) := by
    by_cases h : v = w
    · simp [h]
    · have h' : v.val ≠ w.val := fun hval => h (Fin.ext hval)
      simp [h,h']
  split <;> simp_all [Nat.testBit_or, Nat.shiftLeft_eq, Nat.testBit_two_pow]

theorem fold_mask_bit (a b w : F) (xs : List F) (mask : Nat) :
    (xs.foldl (fun mask k => maskStep mask (crossDiff a b k)) mask).testBit w.val =
      (mask.testBit w.val || xs.any (fun k => !tr (crossDiff a b k) && crossDiff a b k == w)) := by
  induction xs generalizing mask with
  | nil => simp
  | cons k ks ih => simp only [List.foldl_cons, List.any_cons, ih, maskStep_bit, Bool.or_assoc]

theorem table_bound : ∀ c : F, traceTable[c.val]! < 2^32 := by decide

theorem cross_witness (a b c : F) (ha : a ≠ 0) (hb : b ≠ 0)
    (hc0 : c ≠ 0) (hc1 : c ≠ 1) :
    ∃ k : F, k ≠ 0 ∧ tr (crossDiff a b k) = false ∧
      tr (mul c (crossDiff a b k)) = true := by
  have h := List.all_eq_true.mp (cross_span32 a b ha hb) c
    (by simp [nontrivial, elems, hc0, hc1])
  have hn : (diffMask a b &&& traceTable[c.val]!) ≠ 0 := by
    simpa [spanCheck] using h
  obtain ⟨n, hnbit⟩ := Nat.exists_testBit_of_ne_zero hn
  rw [Nat.testBit_and, Bool.and_eq_true] at hnbit
  have hlt : n < 32 := by
    by_cases h : n < 32
    · exact h
    · have hle : 2^32 ≤ 2^n := Nat.pow_le_pow_right (by decide) (by omega)
      have hfalse := Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le (table_bound c) hle)
      simp_all
  let w : F := ⟨n,hlt⟩
  have hw : tr (mul c w) = true := by
    rw [← trFast_correct]
    exact hnbit.2
  have hm := hnbit.1
  change (diffMask a b).testBit w.val = true at hm
  rw [diffMask, fold_mask_bit] at hm
  simp at hm
  obtain ⟨k, hk, hcond⟩ := hm
  have hk' : k ≠ 0 := by simpa [nonzero, elems] using hk
  exact ⟨k, hk', hcond.1, by rw [hcond.2]; exact hw⟩

def inv (a : F) : F := sq (invSqrt a)
def rationalTrace (a b x : F) : Bool := tr (add (mul a x) (mul b (inv x)))
theorem trace_variation32 : ∀ a b : F, a ≠ 0 ∨ b ≠ 0 →
    nonzero.any (fun x => rationalTrace a b x != rationalTrace a b 1) = true := by decide

theorem nonconstant_trace (a b : F) (hab : a ≠ 0 ∨ b ≠ 0) :
    ∃ x : F, x ≠ 0 ∧ rationalTrace a b x ≠ rationalTrace a b 1 := by
  obtain ⟨x, hx, ht⟩ := List.any_eq_true.mp (trace_variation32 a b hab)
  exact ⟨x, by simpa [nonzero, elems] using hx, by simpa using ht⟩

#print axioms pos_isolation
#print axioms neg_isolation
#print axioms diff_isolation
#print axioms single_isolation
#print axioms pos_alias
#print axioms neg_alias
#print axioms diff_alias
#print axioms invSqrt_correct
#print axioms trace_correct
#print axioms trFast_correct
#print axioms cross_span32
#print axioms cross_witness
#print axioms trace_variation32
#print axioms nonconstant_trace
end ModelII32
