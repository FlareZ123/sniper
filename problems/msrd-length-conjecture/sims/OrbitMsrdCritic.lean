import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace MSRD
abbrev F := BitVec 5
abbrev E := Fin 31

def add (a b : F) : F := a ^^^ b
-- successive powers of t, with t^5=t^2+1; 5 bits per entry, low entry first.
def expF (e : E) : F := BitVec.ofNat 5 (26123046934389750782758618732681130701236736065 >>> (5*e.val))
def logF (a : F) : E := ⟨((719976087585702537242947323940304841317326324736 >>> (5*a.toNat)) % 32) % 31, Nat.mod_lt _ (by decide)⟩
def mul (a b : F) : F := if a = 0#5 ∨ b = 0#5 then 0#5 else expF (logF a + logF b)
def inv (a : F) : F := expF (0 - logF a)

theorem exp_nonzero : ∀ i : E, expF i ≠ 0#5 := by decide
theorem log_exp : ∀ i : E, logF (expF i) = i := by decide
theorem exp_log : ∀ a : F, a ≠ 0#5 → expF (logF a) = a := by decide
theorem exp_zero : expF 0 = 1#5 := by decide
theorem log_one : logF 1#5 = 0 := by decide
@[simp] theorem mul_zero (a : F) : mul a 0#5 = 0#5 := by simp [mul]
@[simp] theorem zero_mul (a : F) : mul 0#5 a = 0#5 := by simp [mul]
@[simp] theorem mul_one (a : F) : mul a 1#5 = a := by
  by_cases h : a = 0#5
  · simp [h]
  · simp [mul, h, log_one, exp_log]
theorem eadd_comm (a b : E) : a+b=b+a := by
  apply Fin.ext
  simp only [Fin.val_add, Nat.add_comm]
theorem eadd_assoc (a b c : E) : (a+b)+c=a+(b+c) := by
  apply Fin.ext
  simp only [Fin.val_add, Nat.mod_add_mod, Nat.add_mod_mod, Nat.add_assoc]
theorem mul_comm (a b : F) : mul a b = mul b a := by
  simp [mul, Or.comm, eadd_comm]
@[simp] theorem one_mul (a : F) : mul 1#5 a = a := by rw [mul_comm, mul_one]
theorem mul_assoc (a b c : F) : mul (mul a b) c = mul a (mul b c) := by
  by_cases ha : a = 0#5 <;> by_cases hb : b = 0#5 <;> by_cases hc : c = 0#5 <;>
    simp [ha, hb, hc, mul, exp_nonzero, log_exp, eadd_assoc]
@[simp] theorem mul_eq_zero (a b : F) : mul a b = 0#5 ↔ a = 0#5 ∨ b = 0#5 := by
  by_cases ha : a = 0#5 <;> by_cases hb : b = 0#5 <;> simp [mul, ha, hb, exp_nonzero]
theorem mul_inv : ∀ a : F, a ≠ 0#5 → mul a (inv a) = 1#5 := by decide

def els : List F := (List.range 32).map (BitVec.ofNat 5)
theorem mem_els (a : F) : a ∈ els := by
  apply List.mem_map.mpr
  refine ⟨a.toNat, List.mem_range.mpr a.isLt, ?_⟩
  simp

def allF (p : F → Bool) : Bool := els.all p
theorem allF_spec {p : F → Bool} (h : allF p = true) (a : F) : p a = true :=
  List.all_eq_true.mp h a (mem_els a)

def distribCheck : Bool := allF (fun a => allF (fun b => mul a (add 1#5 b) == add a (mul a b)))
theorem distribCheck_ok : distribCheck = true := by rfl

theorem distrib_normal (a b : F) : mul a (add 1#5 b) = add a (mul a b) :=
  beq_iff_eq.mp (allF_spec (allF_spec distribCheck_ok a) b)

@[simp] theorem zero_add (a : F) : add 0#5 a = a := by simp [add]
@[simp] theorem add_zero (a : F) : add a 0#5 = a := by simp [add]
theorem add_comm (a b : F) : add a b = add b a := BitVec.xor_comm a b
theorem add_assoc (a b c : F) : add (add a b) c = add a (add b c) := BitVec.xor_assoc a b c
@[simp] theorem add_self (a : F) : add a a = 0#5 := by simp [add]
theorem left_distrib (a b c : F) : mul a (add b c) = add (mul a b) (mul a c) := by
  by_cases hb : b = 0#5
  · simp [hb]
  · let d := mul (inv b) c
    have hbd : mul b d = c := by simp [d, ← mul_assoc, mul_inv b hb]
    calc
      mul a (add b c) = mul a (mul b (add 1#5 d)) := by rw [distrib_normal, hbd]
      _ = mul (mul a b) (add 1#5 d) := (mul_assoc a b (add 1#5 d)).symm
      _ = add (mul a b) (mul (mul a b) d) := distrib_normal _ _
      _ = add (mul a b) (mul a c) := by rw [mul_assoc, hbd]

#print axioms left_distrib
#print axioms mul_assoc
-- A list of every binary coefficient vector's sum, with multiplicities.
def combos : List F → List F
  | [] => [0#5]
  | x :: xs => let ys := combos xs; ys ++ ys.map (add x)

def zeroCount (xs : List F) : Nat := (combos xs).countP (· == 0#5)
def rank (xs : List F) : Nat := xs.length - Nat.log2 (zeroCount xs)
def hweight (xs : List F) : Nat := xs.countP (· != 0#5)

theorem combos_mul (s : F) (xs : List F) :
    combos (xs.map (mul s)) = (combos xs).map (mul s) := by
  induction xs with
  | nil => simp [combos]
  | cons x xs ih =>
    simp only [List.map_cons, combos, ih, List.map_append, List.map_map]
    congr 1
    apply List.map_congr_left
    intro a _
    exact (left_distrib s x a).symm

theorem count_zero_mul (s : F) (hs : s ≠ 0#5) (xs : List F) :
    (xs.map (mul s)).countP (· == 0#5) = xs.countP (· == 0#5) := by
  rw [List.countP_map]
  apply List.countP_congr
  intro x _
  simp [beq_iff_eq, mul_eq_zero, hs]

theorem count_nonzero_mul (s : F) (hs : s ≠ 0#5) (xs : List F) :
    hweight (xs.map (mul s)) = hweight xs := by
  unfold hweight
  rw [List.countP_map]
  apply List.countP_congr
  intro x _
  simp [bne_iff_ne, mul_eq_zero, hs]

theorem rank_mul (s : F) (hs : s ≠ 0#5) (xs : List F) :
    rank (xs.map (mul s)) = rank xs := by
  simp only [rank, zeroCount, List.length_map, combos_mul, count_zero_mul s hs]

-- Frobenius powers and the coefficient-form code.
theorem mul_left_comm (a b c : F) : mul a (mul b c) = mul b (mul a c) := by
  rw [← mul_assoc, mul_comm a b, mul_assoc]
theorem add_left_comm (a b c : F) : add a (add b c) = add b (add a c) := by
  rw [← add_assoc, add_comm a b, add_assoc]
theorem right_distrib (a b c : F) : mul (add a b) c = add (mul a c) (mul b c) := by
  rw [mul_comm (add a b), left_distrib, mul_comm c a, mul_comm c b]
def sq (a : F) : F := mul a a
theorem sq_mul (a b : F) : sq (mul a b) = mul (sq a) (sq b) := by
  simp only [sq, mul_left_comm, mul_comm]
theorem sq_add (a b : F) : sq (add a b) = add (sq a) (sq b) := by
  unfold sq
  rw [right_distrib, left_distrib, left_distrib, mul_comm b a]
  rw [add_assoc, ← add_assoc (mul a b), add_self, zero_add]
def frob : Nat → F → F
  | 0, x => x
  | n+1, x => sq (frob n x)
theorem frob_mul (n : Nat) (a b : F) : frob n (mul a b) = mul (frob n a) (frob n b) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [frob, ih, sq_mul]
theorem frob_add (n : Nat) (a b : F) : frob n (add a b) = add (frob n a) (frob n b) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [frob, ih, sq_add]
@[simp] theorem frob_zero (n : Nat) : frob n 0#5 = 0#5 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [frob, sq, ih]
@[simp] theorem frob_one (n : Nat) : frob n 1#5 = 1#5 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [frob, sq, ih]
theorem frob_eq_zero (n : Nat) (a : F) : frob n a = 0#5 ↔ a = 0#5 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [frob, sq, mul_eq_zero, ih]

structure Msg where
  a : F
  b : F
  c : F
  d : F
  deriving DecidableEq

def zeroMsg : Msg := ⟨0#5,0#5,0#5,0#5⟩
def eval (x : Msg) (a b c d : F) : F :=
  add (add (mul x.a a) (mul x.b b)) (add (mul x.c c) (mul x.d d))
def L (x : Msg) (t : F) : F := eval x (frob 1 t) (frob 2 t) (frob 3 t) (frob 4 t)
-- Reversed polynomial basis gives the canonical binary enumeration 0,...,31.
def basis : List F := [16#5,8#5,4#5,2#5,1#5]
def block (x : Msg) : List F :=
  [eval x 13 27 2 4, eval x 10 14 30 19, eval x 16 13 27 2, eval x 4 16 13 27, eval x 1 1 1 1]
def singles (x : Msg) : List F := [x.a,x.b,x.c]
def weight (x : Msg) : Nat := rank (block x) + hweight (singles x)
theorem block_spec (x : Msg) : block x = basis.map (L x) := by rfl

theorem L_zero (x : Msg) : L x 0#5 = 0#5 := by simp [L, eval]
theorem L_add (x : Msg) (a b : F) : L x (add a b) = add (L x a) (L x b) := by
  simp only [L, eval, frob_add, left_distrib, add_assoc, add_left_comm]
theorem combos_linear (f : F → F) (hz : f 0#5 = 0#5)
    (ha : ∀ a b, f (add a b) = add (f a) (f b)) (xs : List F) :
    combos (xs.map f) = (combos xs).map f := by
  induction xs with
  | nil => simp [combos, hz]
  | cons x xs ih =>
    simp only [List.map_cons, combos, ih, List.map_append, List.map_map]
    congr 1
    apply List.map_congr_left
    intro a _
    exact (ha x a).symm

theorem combos_basis : combos basis = els := by rfl
theorem rank_spec (x : Msg) : rank (block x) = 5 - Nat.log2 ((els.map (L x)).countP (· == 0#5)) := by
  rw [block_spec, rank, zeroCount, combos_linear (L x) (L_zero x) (L_add x), combos_basis]
  rfl

def transform (s t : F) (x : Msg) : Msg :=
  ⟨mul (mul s (frob 1 t)) x.a, mul (mul s (frob 2 t)) x.b,
    mul (mul s (frob 3 t)) x.c, mul (mul s (frob 4 t)) x.d⟩
theorem L_transform (s t : F) (x : Msg) (v : F) : L (transform s t x) v = mul s (L x (mul t v)) := by
  simp only [L, eval, transform, frob_mul, left_distrib, mul_left_comm, mul_comm]

theorem perm_mul : ∀ t : F, t ≠ 0#5 → (els.map (mul t)).Perm els := by decide

theorem rank_transform (s t : F) (hs : s ≠ 0#5) (ht : t ≠ 0#5) (x : Msg) :
    rank (block (transform s t x)) = rank (block x) := by
  rw [rank_spec, rank_spec]
  have he : els.map (L (transform s t x)) = ((els.map (mul t)).map (L x)).map (mul s) := by
    simp only [List.map_map]
    apply List.map_congr_left
    intro a _
    exact L_transform s t x a
  rw [he, count_zero_mul s hs, (perm_mul t ht).map (L x) |>.countP_eq (· == 0#5)]

theorem singles_transform (s t : F) (hs : s ≠ 0#5) (ht : t ≠ 0#5) (x : Msg) :
    hweight (singles (transform s t x)) = hweight (singles x) := by
  simp [singles, transform, hweight, List.countP_cons, bne_iff_ne, mul_eq_zero, frob_eq_zero, hs, ht]
theorem weight_transform (s t : F) (hs : s ≠ 0#5) (ht : t ≠ 0#5) (x : Msg) :
    weight (transform s t x) = weight x := by
  simp only [weight, rank_transform s t hs ht, singles_transform s t hs ht]

-- Exponents 2,4,8,16 have distinct residues modulo 31. The table contains
-- inverse differences for the six ordered pairs, not a search for witnesses.
def invDiff (i j : Fin 4) : E :=
  match i.val, j.val with
  | 0,1 => 16 | 0,2 => 26 | 0,3 => 20
  | 1,2 => 8  | 1,3 => 13 | 2,3 => 4
  | _,_ => 0

def ratioScale (i j : Fin 4) (r : F) : F := expF (logF r * invDiff i j)
theorem ratioScale_ok : ∀ i j : Fin 4, i < j → ∀ r : F, r ≠ 0#5 →
    mul (frob (i.val+1) (ratioScale i j r)) r = frob (j.val+1) (ratioScale i j r) := by decide

theorem pairNormalize (i j : Fin 4) (hij : i < j) (u v : F) (hu : u ≠ 0#5) (hv : v ≠ 0#5) :
    ∃ s t : F, s ≠ 0#5 ∧ t ≠ 0#5 ∧
      mul (mul s (frob (i.val+1) t)) u = 1#5 ∧ mul (mul s (frob (j.val+1) t)) v = 1#5 := by
  have hiv : inv v ≠ 0#5 := exp_nonzero _
  let r := mul u (inv v)
  have hr : r ≠ 0#5 := by simp [r, mul_eq_zero, hu, hiv]
  let t := ratioScale i j r
  have ht : t ≠ 0#5 := exp_nonzero _
  have h := ratioScale_ok i j hij r hr
  change mul (frob (i.val+1) t) (mul u (inv v)) = frob (j.val+1) t at h
  have hh : mul (frob (i.val+1) t) u = mul (frob (j.val+1) t) v := by
    have hh := congrArg (fun w => mul w v) h
    rw [mul_assoc, mul_assoc, mul_comm (inv v) v, mul_inv v hv, mul_one] at hh
    exact hh
  let w := mul (frob (i.val+1) t) u
  have hw : w ≠ 0#5 := by simp [w, mul_eq_zero, frob_eq_zero, ht, hu]
  refine ⟨inv w,t,exp_nonzero _,ht,?_,?_⟩
  · rw [mul_assoc, ← show w = mul (frob (i.val+1) t) u from rfl, mul_comm, mul_inv w hw]
  · rw [mul_assoc, ← hh, ← show w = mul (frob (i.val+1) t) u from rfl, mul_comm, mul_inv w hw]

-- Only 1095 orbit representatives: 1024+64+3+4.
def checkWeight (x : Msg) : Bool := 5 ≤ weight x
def checkAB : Bool := allF (fun c => allF (fun d => checkWeight ⟨1#5,1#5,c,d⟩))
theorem checkAB_ok : checkAB = true := by rfl
#print axioms checkAB_ok
def checkAC : Bool := allF (fun d => checkWeight ⟨1#5,0#5,1#5,d⟩)
def checkBC : Bool := allF (fun d => checkWeight ⟨0#5,1#5,1#5,d⟩)
theorem checkAC_ok : checkAC = true := by rfl
theorem checkBC_ok : checkBC = true := by rfl
theorem lowerAB (c d : F) : 5 ≤ weight ⟨1#5,1#5,c,d⟩ :=
  of_decide_eq_true (allF_spec (allF_spec checkAB_ok c) d)
theorem lowerAC (d : F) : 5 ≤ weight ⟨1#5,0#5,1#5,d⟩ := of_decide_eq_true (allF_spec checkAC_ok d)
theorem lowerBC (d : F) : 5 ≤ weight ⟨0#5,1#5,1#5,d⟩ := of_decide_eq_true (allF_spec checkBC_ok d)
theorem lowerAD : 5 ≤ weight ⟨1#5,0#5,0#5,1#5⟩ := by decide
theorem lowerBD : 5 ≤ weight ⟨0#5,1#5,0#5,1#5⟩ := by decide
theorem lowerCD : 5 ≤ weight ⟨0#5,0#5,1#5,1#5⟩ := by decide
theorem lowerA : 5 ≤ weight ⟨1#5,0#5,0#5,0#5⟩ := by decide
theorem lowerB : 5 ≤ weight ⟨0#5,1#5,0#5,0#5⟩ := by decide
theorem lowerC : 5 ≤ weight ⟨0#5,0#5,1#5,0#5⟩ := by decide
theorem lowerD : 5 ≤ weight ⟨0#5,0#5,0#5,1#5⟩ := by decide

theorem inv_ne_zero (a : F) : inv a ≠ 0#5 := exp_nonzero _
theorem inv_mul (a : F) (ha : a ≠ 0#5) : mul (inv a) a = 1#5 := by rw [mul_comm, mul_inv a ha]

theorem weight_ge (x : Msg) (hx : x ≠ zeroMsg) : 5 ≤ weight x := by
  rcases x with ⟨a,b,c,d⟩
  by_cases ha : a = 0#5
  · subst a
    by_cases hb : b = 0#5
    · subst b
      by_cases hc : c = 0#5
      · subst c
        by_cases hd : d = 0#5
        · subst d; exact False.elim (hx rfl)
        · rw [← weight_transform (inv d) 1#5 (inv_ne_zero d) (by decide) ⟨0#5,0#5,0#5,d⟩]
          simpa only [transform, frob_one, mul_one, mul_zero, inv_mul d hd] using lowerD
      · by_cases hd : d = 0#5
        · subst d
          rw [← weight_transform (inv c) 1#5 (inv_ne_zero c) (by decide) ⟨0#5,0#5,c,0#5⟩]
          simpa only [transform, frob_one, mul_one, mul_zero, inv_mul c hc] using lowerC
        · obtain ⟨s,t,hs,ht,hc1,hd1⟩ := pairNormalize 2 3 (by decide) c d hc hd
          change mul (mul s (frob 3 t)) c = 1#5 at hc1
          change mul (mul s (frob 4 t)) d = 1#5 at hd1
          rw [← weight_transform s t hs ht ⟨0#5,0#5,c,d⟩]
          simpa only [transform, mul_zero, hc1, hd1] using lowerCD
    · by_cases hc : c = 0#5
      · subst c
        by_cases hd : d = 0#5
        · subst d
          rw [← weight_transform (inv b) 1#5 (inv_ne_zero b) (by decide) ⟨0#5,b,0#5,0#5⟩]
          simpa only [transform, frob_one, mul_one, mul_zero, inv_mul b hb] using lowerB
        · obtain ⟨s,t,hs,ht,hb1,hd1⟩ := pairNormalize 1 3 (by decide) b d hb hd
          change mul (mul s (frob 2 t)) b = 1#5 at hb1
          change mul (mul s (frob 4 t)) d = 1#5 at hd1
          rw [← weight_transform s t hs ht ⟨0#5,b,0#5,d⟩]
          simpa only [transform, mul_zero, hb1, hd1] using lowerBD
      · obtain ⟨s,t,hs,ht,hb1,hc1⟩ := pairNormalize 1 2 (by decide) b c hb hc
        change mul (mul s (frob 2 t)) b = 1#5 at hb1
        change mul (mul s (frob 3 t)) c = 1#5 at hc1
        rw [← weight_transform s t hs ht ⟨0#5,b,c,d⟩]
        simpa only [transform, mul_zero, hb1, hc1] using lowerBC (mul (mul s (frob 4 t)) d)
  · by_cases hb : b = 0#5
    · subst b
      by_cases hc : c = 0#5
      · subst c
        by_cases hd : d = 0#5
        · subst d
          rw [← weight_transform (inv a) 1#5 (inv_ne_zero a) (by decide) ⟨a,0#5,0#5,0#5⟩]
          simpa only [transform, frob_one, mul_one, mul_zero, inv_mul a ha] using lowerA
        · obtain ⟨s,t,hs,ht,ha1,hd1⟩ := pairNormalize 0 3 (by decide) a d ha hd
          change mul (mul s (frob 1 t)) a = 1#5 at ha1
          change mul (mul s (frob 4 t)) d = 1#5 at hd1
          rw [← weight_transform s t hs ht ⟨a,0#5,0#5,d⟩]
          simpa only [transform, mul_zero, ha1, hd1] using lowerAD
      · obtain ⟨s,t,hs,ht,ha1,hc1⟩ := pairNormalize 0 2 (by decide) a c ha hc
        change mul (mul s (frob 1 t)) a = 1#5 at ha1
        change mul (mul s (frob 3 t)) c = 1#5 at hc1
        rw [← weight_transform s t hs ht ⟨a,0#5,c,d⟩]
        simpa only [transform, mul_zero, ha1, hc1] using lowerAC (mul (mul s (frob 4 t)) d)
    · obtain ⟨s,t,hs,ht,ha1,hb1⟩ := pairNormalize 0 1 (by decide) a b ha hb
      change mul (mul s (frob 1 t)) a = 1#5 at ha1
      change mul (mul s (frob 2 t)) b = 1#5 at hb1
      rw [← weight_transform s t hs ht ⟨a,b,c,d⟩]
      simpa only [transform, ha1, hb1] using lowerAB (mul (mul s (frob 3 t)) c) (mul (mul s (frob 4 t)) d)

theorem weight_exact : ∃ x : Msg, x ≠ zeroMsg ∧ weight x = 5 :=
  ⟨⟨0#5,0#5,0#5,1#5⟩, by decide, by decide⟩
#print axioms weight_ge
#print axioms weight_exact
-- Source interface: a four-dimensional linear code and its geometric system.
def word (x : Msg) : List F := block x ++ singles x
def msgAdd (x y : Msg) : Msg := ⟨add x.a y.a,add x.b y.b,add x.c y.c,add x.d y.d⟩
def msgScale (s : F) (x : Msg) : Msg := ⟨mul s x.a,mul s x.b,mul s x.c,mul s x.d⟩
theorem eval_msgAdd (x y : Msg) (a b c d : F) : eval (msgAdd x y) a b c d = add (eval x a b c d) (eval y a b c d) := by
  simp only [eval, msgAdd, right_distrib, add_assoc, add_left_comm]
theorem eval_msgScale (s : F) (x : Msg) (a b c d : F) : eval (msgScale s x) a b c d = mul s (eval x a b c d) := by
  simp only [eval, msgScale, mul_assoc, left_distrib]
theorem word_add (x y : Msg) : word (msgAdd x y) = List.zipWith add (word x) (word y) := by
  simp only [word, block, singles, eval_msgAdd, List.cons_append, List.nil_append, List.zipWith_cons_cons, List.zipWith_nil_left]
  rfl
theorem word_scale (s : F) (x : Msg) : word (msgScale s x) = (word x).map (mul s) := by
  simp only [word, block, singles, eval_msgScale, List.map_append, List.map_cons, List.map_nil]
  rfl
theorem add_left_cancel (a b c : F) (h : add a b = add a c) : b = c := by
  have hh := congrArg (add a) h
  simpa only [← add_assoc, add_self, zero_add] using hh
theorem add_eq_zero (a b : F) : add a b = 0#5 ↔ a = b := by
  constructor
  · intro h
    apply add_left_cancel a
    rw [add_self, h]
  · intro h; rw [h, add_self]
theorem word_injective (x y : Msg) (h : word x = word y) : x = y := by
  rcases x with ⟨a,b,c,d⟩
  rcases y with ⟨a',b',c',d'⟩
  have ha := congrArg (fun w : List F => w.getD 5 0#5) h
  have hb := congrArg (fun w : List F => w.getD 6 0#5) h
  have hc := congrArg (fun w : List F => w.getD 7 0#5) h
  change a = a' at ha
  change b = b' at hb
  change c = c' at hc
  subst a'; subst b'; subst c'
  have hd := congrArg (fun w : List F => w.getD 4 0#5) h
  change eval ⟨a,b,c,d⟩ 1#5 1#5 1#5 1#5 = eval ⟨a,b,c,d'⟩ 1#5 1#5 1#5 1#5 at hd
  simp only [eval, mul_one] at hd
  have hdd := add_left_cancel c d d' (add_left_cancel (add a b) _ _ hd)
  subst d'; rfl

theorem frob_injective (n : Nat) (a b : F) (h : frob n a = frob n b) : a = b := by
  apply (add_eq_zero a b).mp
  apply (frob_eq_zero n (add a b)).mp
  rw [frob_add, h, add_self]
def fullColumn (t : F) : Msg := ⟨frob 1 t,frob 2 t,frob 3 t,frob 4 t⟩
theorem fullColumn_add (a b : F) : fullColumn (add a b) = msgAdd (fullColumn a) (fullColumn b) := by
  simp only [fullColumn, msgAdd, frob_add]
theorem fullColumn_injective (a b : F) (h : fullColumn a = fullColumn b) : a = b :=
  frob_injective 1 a b (congrArg Msg.a h)
theorem basis_complete : combos basis = els ∧ els.Nodup ∧ els.length = 32 :=
  ⟨combos_basis, by decide, by decide⟩

def rootCount (x : Msg) : Nat := (els.map (L x)).countP (· == 0#5)
def zeroSingletons (x : Msg) : Nat := (singles x).countP (· == 0#5)
def hyperplaneWeight (x : Msg) : Nat := Nat.log2 (rootCount x) + zeroSingletons x

theorem rootCount_le (x : Msg) : rootCount x ≤ 32 := by
  unfold rootCount
  exact Nat.le_trans List.countP_le_length (by simp [els])
theorem logBound : ∀ n : Fin 33, Nat.log2 n.val ≤ 5 := by decide
theorem singleton_complement (x : Msg) : hweight (singles x) + zeroSingletons x = 3 := by
  rcases x with ⟨a,b,c,d⟩
  by_cases ha : a = 0#5 <;> by_cases hb : b = 0#5 <;> by_cases hc : c = 0#5 <;>
    simp [hweight, zeroSingletons, singles, bne_iff_ne, beq_iff_eq, ha,hb,hc]
theorem hyperplane_bound (x : Msg) (hx : x ≠ zeroMsg) : hyperplaneWeight x ≤ 3 := by
  have hw := weight_ge x hx
  unfold weight at hw
  rw [rank_spec] at hw
  change 5 ≤ 5 - Nat.log2 (rootCount x) + hweight (singles x) at hw
  have hl := logBound ⟨rootCount x, Nat.lt_succ_of_le (rootCount_le x)⟩
  have hc := singleton_complement x
  unfold hyperplaneWeight
  omega

def profile : List Nat := [5,1,1,1]
def N : Nat := profile.sum
def k : Nat := 4
def pointSum : Nat := (profile.map (fun n => (2^n-1)/(2-1))).sum
-- q=2, m=5, Q=32. The source requires 1<=n_i<=m and min(k,N-k)>=4.
theorem conjecture621_counterexample :
    (∀ n ∈ profile, 1 ≤ n ∧ n ≤ 5) ∧ N = 8 ∧ k = 4 ∧ min k (N-k) ≥ 4 ∧
    pointSum > 2^5+1 ∧
    (∀ x : Msg, (word x).length = N) ∧
    (∀ x y : Msg, word (msgAdd x y) = List.zipWith add (word x) (word y)) ∧
    (∀ s x, word (msgScale s x) = (word x).map (mul s)) ∧
    (∀ x y, word x = word y → x = y) ∧
    (∀ x, x ≠ zeroMsg → weight x ≥ N-k+1) ∧
    (∃ x, x ≠ zeroMsg ∧ weight x = N-k+1) ∧
    (∀ x, x ≠ zeroMsg → hyperplaneWeight x ≤ k-1) := by
  refine ⟨?_,rfl,rfl,by decide,by decide,?_,word_add,word_scale,word_injective,?_,?_,?_⟩
  · simp [profile]
  · intro x; rfl
  · exact weight_ge
  · exact weight_exact
  · exact hyperplane_bound

theorem minimum_length (n j : Nat) (h : min j (n-j) ≥ 4) : n ≥ 8 := by
  have h1 := Nat.min_le_left j (n-j)
  have h2 := Nat.min_le_right j (n-j)
  omega
#print axioms conjecture621_counterexample
#print axioms fullColumn_injective
#print axioms basis_complete
#print axioms minimum_length
end MSRD
