import Std
open Lean.Grind

/-! Polynomial interpolation and the power-kernel cut, independently checked
without Mathlib. The field typeclass here is Lean.Grind.Field. -/
namespace PowerKernel35
variable {F : Type} [Field F]

def peval (cs : List F) (x : F) : F :=
  cs.foldr (fun c y => c+x*y) 0

def quotient (a : F) : List F -> List F
  | [] => []
  | [_] => []
  | _ :: d :: rest => peval (d::rest) a :: quotient a (d::rest)

def allZero (cs : List F) : Prop := forall c, c ∈ cs -> c=0

@[simp] theorem eval_nil (x : F) : peval [] x = 0 := rfl
@[simp] theorem eval_cons (c : F) (cs : List F) (x : F) :
    peval (c::cs) x = c+x*peval cs x := rfl

theorem quotient_length (a : F) (cs : List F) :
    (quotient a cs).length = cs.length-1 := by
  induction cs with
  | nil => simp [quotient]
  | cons c cs ih =>
    cases cs with
    | nil => simp [quotient]
    | cons d rest =>
      simp only [quotient, List.length_cons] at ih ⊢
      omega

theorem difference_eval (a x : F) (cs : List F) :
    peval cs x - peval cs a = (x-a)*peval (quotient a cs) x := by
  induction cs with
  | nil => simp [quotient]; grind
  | cons c cs ih =>
    cases cs with
    | nil => simp [quotient]; grind
    | cons d rest =>
      simp only [eval_cons, quotient] at ih ⊢
      grind

theorem allZero_eval (cs : List F) (x : F) (h : allZero cs) :
    peval cs x = 0 := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    have hc : c=0 := h c (by simp)
    have hz : allZero cs := by intro d hd; exact h d (by simp [hd])
    simp only [eval_cons, hc, ih hz]
    grind

theorem quotient_zero (a : F) (cs : List F) (h : allZero (quotient a cs))
    (ha : peval cs a = 0) : allZero cs := by
  induction cs with
  | nil => intro c hc; simp at hc
  | cons c cs ih =>
    cases cs with
    | nil =>
      intro d hd
      simp at hd
      subst d
      simp only [eval_cons, eval_nil] at ha
      grind
    | cons d rest =>
      have h' : allZero (peval (d::rest) a :: quotient a (d::rest)) := h
      have hd : peval (d::rest) a = 0 := h' _ (by simp)
      have hz : allZero (quotient a (d::rest)) := by
        intro e he; exact h' e (by simp [he])
      have ht := ih hz hd
      have hc : c=0 := by simp only [eval_cons, hd] at ha; grind
      intro e he
      rcases List.mem_cons.mp he with rfl | he
      · exact hc
      · exact ht e he

theorem roots_force_zero (cs xs : List F) (hxs : xs.Nodup)
    (hlen : cs.length <= xs.length)
    (hr : forall x, x ∈ xs -> peval cs x = 0) : allZero cs := by
  induction hn : cs.length using Nat.strongRecOn generalizing cs xs with
  | ind n ih =>
    cases cs with
    | nil => intro c hc; simp at hc
    | cons c cs =>
      cases xs with
      | nil => simp at hlen
      | cons a xs =>
        have hnod := List.nodup_cons.mp hxs
        have ha : peval (c::cs) a = 0 := hr a (by simp)
        have hqroots : forall x, x ∈ xs -> peval (quotient a (c::cs)) x = 0 := by
          intro x hx
          have hx' : peval (c::cs) x = 0 := hr x (by simp [hx])
          have hdiff := difference_eval a x (c::cs)
          rw [hx', ha] at hdiff
          have hp : (x-a)*peval (quotient a (c::cs)) x = 0 := by grind
          have hne : x-a ≠ 0 := by
            intro hh
            have heq : x=a := by grind
            subst x
            exact hnod.1 hx
          exact (Field.of_mul_eq_zero hp).resolve_left hne
        have hq := quotient_length a (c::cs)
        have hlt : (quotient a (c::cs)).length < n := by simp at hn hq; omega
        have hlen' : (quotient a (c::cs)).length <= xs.length := by simp at hlen hq; omega
        have hz := ih _ hlt _ _ hnod.2 hlen' hqroots rfl
        exact quotient_zero a (c::cs) hz ha

def padd : List F -> List F -> List F
  | [], ys => ys
  | xs, [] => xs
  | x::xs, y::ys => (x+y)::padd xs ys

theorem padd_length (xs ys : List F) : (padd xs ys).length = max xs.length ys.length := by
  induction xs generalizing ys with
  | nil => simp [padd]
  | cons x xs ih =>
    cases ys with
    | nil => simp [padd]
    | cons y ys =>
      simp only [padd, List.length_cons, ih]
      omega

theorem padd_eval (xs ys : List F) (t : F) :
    peval (padd xs ys) t = peval xs t + peval ys t := by
  induction xs generalizing ys with
  | nil => simp [padd]; grind
  | cons x xs ih =>
    cases ys with
    | nil => simp [padd]; grind
    | cons y ys => simp only [padd, eval_cons, ih]; grind

theorem getD_beyond (xs : List F) (j : Nat) (h : xs.length <= j) : xs.getD j 0 = 0 := by
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_none_iff.mpr (by omega)]
  rfl

theorem padd_getD (xs ys : List F) (j : Nat) :
    (padd xs ys).getD j 0 = xs.getD j 0 + ys.getD j 0 := by
  induction xs generalizing ys j with
  | nil => simp [padd]; grind
  | cons x xs ih =>
    cases ys with
    | nil => simp [padd]; grind
    | cons y ys =>
      cases j with
      | zero => simp only [padd, List.getD_cons_zero]
      | succ j => simp only [padd, List.getD_cons_succ]; exact ih ys j

theorem allZero_getD (xs : List F) (j : Nat) (h : allZero xs) : xs.getD j 0 = 0 := by
  by_cases hj : j < xs.length
  · have hg : xs.getD j 0 = xs[j] := (List.getElem_eq_getD 0 (h:=hj)).symm
    rw [hg]
    exact h _ (List.getElem_mem (h:=hj))
  · exact getD_beyond xs j (by omega)

def pneg (xs : List F) : List F := xs.map Neg.neg

theorem pneg_eval (xs : List F) (t : F) : peval (pneg xs) t = -peval xs t := by
  induction xs with
  | nil => simp [pneg]; grind
  | cons x xs ih => simp only [pneg, List.map_cons, eval_cons] at ih ⊢; grind

theorem pneg_getD (xs : List F) (j : Nat) : (pneg xs).getD j 0 = -xs.getD j 0 := by
  induction xs generalizing j with
  | nil => simp [pneg]; grind
  | cons x xs ih =>
    cases j with
    | zero => simp [pneg, List.getD_cons_zero]
    | succ j => simp [pneg, List.getD_cons_succ] at ih ⊢; exact ih j

def monomial (k : Nat) (c : F) : List F := List.replicate k 0 ++ [c]

theorem monomial_eval (k : Nat) (c t : F) : peval (monomial k c) t = t^k*c := by
  induction k with
  | zero => simp [monomial, Semiring.pow_zero]; grind
  | succ k ih =>
    simp only [monomial, List.replicate_succ, List.cons_append, eval_cons] at ih ⊢
    rw [ih, Semiring.pow_succ]
    grind

theorem monomial_length (k : Nat) (c : F) : (monomial k c).length = k+1 := by
  simp [monomial]

theorem monomial_getD (k j : Nat) (c : F) : (monomial k c).getD j 0 = if j=k then c else 0 := by
  induction k generalizing j with
  | zero =>
    cases j with
    | zero => simp [monomial, List.getD_cons_zero]
    | succ j => simp [monomial, List.getD_cons_succ]
  | succ k ih =>
    cases j with
    | zero => simp [monomial, List.replicate_succ, List.getD_cons_zero]
    | succ j =>
      simp only [monomial, List.replicate_succ, List.cons_append, List.getD_cons_succ, Nat.succ.injEq]
      exact ih j

theorem eval_append_zero (xs : List F) (t : F) : peval (xs++[0]) t = peval xs t := by
  induction xs with
  | nil => simp; grind
  | cons x xs ih => simp [ih]

theorem roots_leading_zero (xs ts : List F) (n : Nat)
    (hlen : xs.length = n+1) (hlead : xs.getD n 0 = 0)
    (hnd : ts.Nodup) (htlen : n <= ts.length)
    (hroots : forall t, t ∈ ts -> peval xs t = 0) : allZero xs := by
  have hne : xs ≠ [] := by intro h; simp [h] at hlen
  obtain ⟨ys,z,hxz⟩ : ∃ ys z, xs=ys++[z] := by
    exact ⟨xs.take (xs.length-1), xs.getLast hne, (List.take_append_getLast xs hne).symm⟩
  subst xs
  have hylen : ys.length = n := by simp at hlen; omega
  have hz : z=0 := by
    have hh : (ys++[z]).getD n 0 = z := by
      subst n
      rw [List.getD_eq_getElem?_getD, List.getElem?_append_right (by omega)]
      simp
    rw [hh] at hlead
    exact hlead
  subst z
  have hzy : allZero ys := roots_force_zero ys ts hnd (by omega) (by
    intro t ht; simpa [eval_append_zero] using hroots t ht)
  intro c hc
  simp only [List.mem_append, List.mem_singleton] at hc
  rcases hc with hc|rfl
  · exact hzy c hc
  · rfl

-- Actual coordinate-vector linear operators. Polynomial coefficients are
-- constructed recursively, not postulated.
abbrev Vec (F I : Type) := I -> F
abbrev Op (F I : Type) := Vec F I -> Vec F I
variable {I : Type}

def vz : Vec F I := fun _ => 0
def va (x y : Vec F I) : Vec F I := fun i => x i + y i
def sm (t : F) (x : Vec F I) : Vec F I := fun i => t*x i

def Linear (b : Op F I) : Prop :=
  (forall x y, b (va x y) = va (b x) (b y)) ∧
  (forall t x, b (sm t x) = sm t (b x))

def mix (b a : Op F I) (t : F) : Op F I := fun x => va (b x) (sm t (a x))

def opPow (b : Op F I) : Nat -> Op F I
  | 0 => id
  | n+1 => fun x => opPow b n (b x)

theorem mix_linear (b a : Op F I) (t : F) (hb : Linear b) (ha : Linear a) : Linear (mix b a t) := by
  constructor
  · intro x y; funext i
    simp only [mix, hb.1, ha.1, va, sm]
    grind
  · intro s x; funext i
    simp only [mix, hb.2, ha.2, va, sm]
    grind

theorem pow_linear (b : Op F I) (n : Nat) (hb : Linear b) : Linear (opPow b n) := by
  induction n with
  | zero => simp [opPow, Linear]
  | succ n ih =>
    constructor
    · intro x y; simp only [opPow, hb.1, ih.1]
    · intro t x; simp only [opPow, hb.2, ih.2]

def coeffs (b a : Op F I) : Nat -> Vec F I -> I -> List F
  | 0, x, i => [x i]
  | n+1, x, i => padd (coeffs b a n (b x) i) (0::coeffs b a n (a x) i)

def derivative (b a : Op F I) : Nat -> Op F I
  | 0 => fun _ => vz
  | n+1 => fun x => va (derivative b a n (b x)) (opPow b n (a x))

theorem coeffs_length (b a : Op F I) (n : Nat) (x : Vec F I) (i : I) :
    (coeffs b a n x i).length = n+1 := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => simp [coeffs, padd_length, ih]

theorem coeffs_eval (b a : Op F I) (n : Nat) (x : Vec F I) (i : I) (t : F)
    (hb : Linear b) (ha : Linear a) : peval (coeffs b a n x i) t = opPow (mix b a t) n x i := by
  induction n generalizing x with
  | zero => simp [coeffs, opPow]; grind
  | succ n ih =>
    have hp := pow_linear (mix b a t) n (mix_linear b a t hb ha)
    simp only [coeffs, padd_eval, eval_cons, ih, opPow, mix, hp.1, hp.2, va, sm]
    grind

theorem coeffs_constant (b a : Op F I) (n : Nat) (x : Vec F I) (i : I) :
    (coeffs b a n x i).getD 0 0 = opPow b n x i := by
  induction n generalizing x with
  | zero => simp [coeffs, opPow, List.getD_cons_zero]
  | succ n ih => simp only [coeffs, padd_getD, List.getD_cons_zero, ih, opPow]; grind

theorem coeffs_linear_term (b a : Op F I) (n : Nat) (x : Vec F I) (i : I) :
    (coeffs b a n x i).getD 1 0 = derivative b a n x i := by
  induction n generalizing x with
  | zero => simp [coeffs, derivative, vz, List.getD_cons_succ]
  | succ n ih =>
    simp only [coeffs, padd_getD, List.getD_cons_succ, ih, coeffs_constant, derivative, va]

theorem coeffs_leading (b a : Op F I) (n : Nat) (x : Vec F I) (i : I) :
    (coeffs b a n x i).getD n 0 = opPow a n x i := by
  induction n generalizing x with
  | zero => simp [coeffs, opPow, List.getD_cons_zero]
  | succ n ih =>
    simp only [coeffs, padd_getD, List.getD_cons_succ, ih, opPow]
    rw [getD_beyond _ _ (by simp [coeffs_length])]
    grind

-- Evaluation of every lower power at the p scalar nodes kills its linear
-- coefficient. No commutation of b and a is required.
theorem lower_derivative_zero (b a : Op F I) (n : Nat) (x : Vec F I)
    (ts : List F) (hnd : ts.Nodup) (hlen : n+1 <= ts.length)
    (hb : Linear b) (ha : Linear a)
    (hz : forall t, t ∈ ts -> opPow (mix b a t) n x = vz) : derivative b a n x = vz := by
  funext i
  have hp := roots_force_zero (coeffs b a n x i) ts hnd (by rw [coeffs_length]; exact hlen) (by
    intro t ht; rw [coeffs_eval b a n x i t hb ha, hz t ht]; rfl)
  rw [← coeffs_linear_term]
  exact allZero_getD _ 1 hp

-- If the power is additive with the expected Frobenius scalar factor at
-- p distinct nodes, subtract its two pure terms. Its leading coefficient
-- vanishes, and interpolation of the remaining polynomial kills D_p.
theorem additive_derivative_zero (b a : Op F I) (p : Nat) (hp : 2 <= p)
    (x : Vec F I) (ts : List F) (hnd : ts.Nodup) (hlen : p <= ts.length)
    (hb : Linear b) (ha : Linear a)
    (hadd : forall t, t ∈ ts -> opPow (mix b a t) p x = va (opPow b p x) (sm (t^p) (opPow a p x))) :
    derivative b a p x = vz := by
  funext i
  let cs := coeffs b a p x i
  let pure := padd (monomial 0 (opPow b p x i)) (monomial p (opPow a p x i))
  let diff := padd cs (pneg pure)
  have hdlen : diff.length = p+1 := by
    simp [diff, cs, pure, padd_length, coeffs_length, pneg, monomial_length]
  have hlead : diff.getD p 0 = 0 := by
    simp only [diff, cs, pure, padd_getD, pneg_getD, monomial_getD, coeffs_leading, if_pos rfl]
    have hp0 : p ≠ 0 := by omega
    simp only [if_neg hp0]
    grind
  have hroots : forall t, t ∈ ts -> peval diff t = 0 := by
    intro t ht
    simp only [diff, cs, pure, padd_eval, pneg_eval, monomial_eval, Semiring.pow_zero]
    rw [coeffs_eval b a p x i t hb ha, hadd t ht]
    simp only [va, sm]
    grind
  have hz := roots_leading_zero diff ts p hdlen hlead hnd hlen hroots
  have h1 := allZero_getD diff 1 hz
  simp only [diff, cs, pure, padd_getD, pneg_getD, monomial_getD, coeffs_linear_term] at h1
  have hp1 : 1 ≠ p := by omega
  simp only [if_neg (by decide : (1:Nat) ≠ 0), if_neg hp1] at h1
  change derivative b a p x i = 0
  grind

-- The actual new kernel inclusion: the D_p=0 and D_{p-1}=0 identities
-- force the final word b^(p-1) a to annihilate the cut vector.
theorem derivative_cut_identity (b a : Op F I) (k : Nat) (x : Vec F I)
    (hbig : derivative b a (k+1) x = vz) (hsmall : derivative b a k (b x) = vz) :
    opPow b k (a x) = vz := by
  funext i
  have h := congrFun hbig i
  simp only [derivative, va, hsmall, vz] at h
  change opPow b k (a x) i = 0
  grind

def inKernel (S : Op F I -> Prop) (k : Nat) (x : Vec F I) : Prop :=
  forall b, S b -> opPow b k x = vz

def cut (S : Op F I -> Prop) (k : Nat) (x : Vec F I) (b : Op F I) : Prop :=
  S b ∧ inKernel S k (b x)

theorem kernel_nested {S T : Op F I -> Prop} {k : Nat} {x : Vec F I}
    (hle : forall f, T f -> S f) (hx : inKernel S k x) : inKernel T k x := by
  intro b hb; exact hx b (hle b hb)

theorem cut_image_kernel (S : Op F I -> Prop) (k : Nat) (hk : 1 <= k)
    (ts : List F) (hnd : ts.Nodup) (hlen : k+1 <= ts.length)
    (hlin : forall b, S b -> Linear b)
    (hmix : forall b a t, S b -> S a -> S (mix b a t))
    (hadd : forall b a x t, S b -> S a -> t ∈ ts ->
       opPow (mix b a t) (k+1) x = va (opPow b (k+1) x) (sm (t^(k+1)) (opPow a (k+1) x)))
    (x : Vec F I) {a : Op F I} (ha : S a) : inKernel (cut S k x) k (a x) := by
  intro b hb
  have hbig := additive_derivative_zero b a (k+1) (by omega) x ts hnd hlen (hlin b hb.1) (hlin a ha)
    (fun t ht => hadd b a x t hb.1 ha ht)
  have hsmall := lower_derivative_zero b a k (b x) ts hnd hlen (hlin b hb.1) (hlin a ha)
    (fun t _ => hb.2 _ (hmix b a t hb.1 ha))
  exact derivative_cut_identity b a k x hbig hsmall

theorem nonzero_power_cut_proper (S : Op F I -> Prop) (k : Nat) (b : Op F I)
    (hb : S b) (x : Vec F I) (hnz : opPow b (k+1) x ≠ vz) : ¬ cut S k x b := by
  intro h
  apply hnz
  exact h.2 b hb

#print axioms quotient_length
#print axioms difference_eval
#print axioms allZero_eval
#print axioms quotient_zero
#print axioms roots_force_zero
#print axioms padd_eval
#print axioms roots_leading_zero
#print axioms coeffs_eval
#print axioms coeffs_linear_term
#print axioms coeffs_leading
#print axioms lower_derivative_zero
#print axioms additive_derivative_zero
#print axioms derivative_cut_identity
#print axioms kernel_nested
#print axioms cut_image_kernel
#print axioms nonzero_power_cut_proper
end PowerKernel35
