import Std

set_option warningAsError true
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option maxHeartbeats 2000000

namespace SPZeroDisk61
open Lean.Grind Std

section Ordered
variable {K : Type} [Field K] [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem center_factor (Q k : K) :
    9 * (Q + 4*k*k) * ((Q+1)*(Q+1)) -
      25*k*k*(Q+4*k*k) - 9*Q*(Q+1+3*k*k)*(Q+1+3*k*k) =
    k*k*(36-18*Q*Q-81*Q*k*k-7*Q-100*k*k) := by grind

theorem bracket_nonneg (Q k : K) (hQ : 0 ≤ Q) (hQ' : 27*Q ≤ 32)
    (hk : 0 ≤ k) (hk' : 9*k ≤ 1) :
    0 ≤ 36-18*Q*Q-81*Q*k*k-7*Q-100*k*k := by
  have hA : 0 ≤ 32-27*Q := by grind
  have hB : 0 ≤ 1-9*k := by grind
  have hC : 0 ≤ k*k := OrderedRing.mul_nonneg hk hk
  have hD : 0 ≤ 32+27*Q := by grind
  have hE : 0 ≤ 1+9*k := by grind
  have hF : 0 ≤ 18*(32+27*Q)+27*(81*k*k+7) := by grind
  have hG := OrderedRing.mul_nonneg hA hF
  have hH := OrderedRing.mul_nonneg hB hE
  have hI :
      729*(36-18*Q*Q-81*Q*k*k-7*Q-100*k*k) =
      (32-27*Q)*(18*(32+27*Q)+27*(81*k*k+7)) +
      1764*(1-9*k)*(1+9*k) := by grind
  grind

theorem center_bound (Q k s X : K) (hQ : 0 < Q) (hQ' : 27*Q ≤ 32)
    (hk : 0 ≤ k) (hk' : 9*k ≤ 1) (hs : 0 < s) (hX : 0 < X)
    (hsq : s*s = Q+4*k*k)
    (hXsq : 36*Q*X*X = 9*(Q+1)*(Q+1)-25*k*k) :
    1+s*s-2*s*X ≤ k*k := by
  have hB := bracket_nonneg Q k (Std.le_of_lt hQ) hQ' hk hk'
  have hK := OrderedRing.mul_nonneg hk hk
  have hC := OrderedRing.mul_nonneg hK hB
  have hF := center_factor Q k
  have hM := congrArg (fun z : K => z*(Q+4*k*k)) hXsq
  have hEq : 9*Q*(2*s*X)*(2*s*X) =
      (Q+4*k*k)*(9*(Q+1)*(Q+1)-25*k*k) := by grind
  have hD : 0 ≤ 9*Q*((2*s*X)*(2*s*X)-(Q+1+3*k*k)*(Q+1+3*k*k)) := by grind
  have hS : 0 < 9*Q := by grind
  have hZ : 0 ≤ (2*s*X)*(2*s*X)-(Q+1+3*k*k)*(Q+1+3*k*k) := by
    by_cases hn : 0 ≤ (2*s*X)*(2*s*X)-(Q+1+3*k*k)*(Q+1+3*k*k)
    · exact hn
    · have hneg : (2*s*X)*(2*s*X)-(Q+1+3*k*k)*(Q+1+3*k*k) < 0 := by grind
      have hprod := OrderedRing.mul_lt_mul_of_pos_left hneg hS
      grind
  have hT := OrderedRing.mul_lt_mul_of_pos_left hX hs
  have hP : 0 < 2*s*X := by grind
  have hR : 0 < Q+1+3*k*k := by grind
  have hsum : 0 < 2*s*X+(Q+1+3*k*k) := by grind
  by_cases hn : 1+s*s-2*s*X ≤ k*k
  · exact hn
  · have hdiff : 2*s*X-(Q+1+3*k*k) < 0 := by grind
    have hneg := OrderedRing.mul_lt_mul_of_pos_right hdiff hsum
    grind

-- Inversion about a real center, expressed without division.
theorem inversion_circle_cleared (Q s r x y : K)
    (hQ : Q = s*s-r*r) :
    (Q*x-s*(x*x+y*y))*(Q*x-s*(x*x+y*y))+(Q*y)*(Q*y)-r*r*(x*x+y*y)*(x*x+y*y) =
    Q*(x*x+y*y)*((x-s)*(x-s)+y*y-r*r) := by grind

-- Quantifier-free real Euclidean geometry over an arbitrary ordered field.
abbrev C (K : Type) := K × K

def ns (u : C K) : K := u.1*u.1+u.2*u.2

def cadd (u v : C K) : C K := (u.1+v.1,u.2+v.2)
def csub (u v : C K) : C K := (u.1-v.1,u.2-v.2)
def cmul (u v : C K) : C K := (u.1*v.1-u.2*v.2,u.1*v.2+u.2*v.1)
def cscale (a : K) (u : C K) : C K := (a*u.1,a*u.2)
def cconj (u : C K) : C K := (u.1,-u.2)
def c0 : C K := (0,0)
def c1 : C K := (1,0)

def ball (c : C K) (r : K) (u : C K) : Prop := ns (csub u c) ≤ r*r

theorem sq_nonneg (x : K) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact OrderedRing.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have := OrderedRing.mul_nonneg hn hn
    grind

theorem ns_nonneg (u : C K) : 0 ≤ ns u := by
  have h1 := sq_nonneg u.1
  have h2 := sq_nonneg u.2
  unfold ns
  grind

theorem ns_mul (u v : C K) : ns (cmul u v) = ns u * ns v := by
  unfold ns cmul
  grind

theorem ns_scale (a : K) (u : C K) : ns (cscale a u) = a*a*ns u := by
  unfold ns cscale
  grind

theorem ns_sub_swap (u v : C K) : ns (csub u v) = ns (csub v u) := by
  unfold ns csub
  grind

theorem sq_le (a b : K) (ha : 0 ≤ a) (hab : a ≤ b) : a*a ≤ b*b := by
  have hb : 0 ≤ b := by grind
  have h := OrderedRing.mul_le_mul_of_nonneg_right hab ha
  have h' := OrderedRing.mul_le_mul_of_nonneg_left hab hb
  grind

theorem le_of_sq_le (a b : K) (hb : 0 ≤ b) (h : a*a ≤ b*b) : a ≤ b := by
  by_cases h' : a ≤ b
  · exact h'
  · have hab : 0 < a-b := by grind
    have hs : 0 < a+b := by grind
    have hp := OrderedRing.mul_lt_mul_of_pos_right hab hs
    grind

theorem mul_le (a b A B : K) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hA : a ≤ A) (hB : b ≤ B) : a*b ≤ A*B := by
  have hp := OrderedRing.mul_le_mul_of_nonneg_right hA hb
  have hAn : 0 ≤ A := by grind
  have hq := OrderedRing.mul_le_mul_of_nonneg_left hB hAn
  grind

theorem add_bound (u v : C K) (a b : K) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hu : ns u ≤ a*a) (hv : ns v ≤ b*b) : ns (cadd u v) ≤ (a+b)*(a+b) := by
  let d := u.1*v.1+u.2*v.2
  have hc := sq_nonneg (u.1*v.2-u.2*v.1)
  have hd : d*d ≤ ns u*ns v := by unfold d ns; grind
  have he := mul_le (ns u) (ns v) (a*a) (b*b) (ns_nonneg u) (ns_nonneg v) hu hv
  have hf : d*d ≤ (a*b)*(a*b) := by grind
  have hg := OrderedRing.mul_nonneg ha hb
  have hh := le_of_sq_le d (a*b) hg hf
  have hi : ns (cadd u v) = ns u+ns v+2*d := by unfold ns cadd d; grind
  grind

theorem product_bound (u v : C K) (a : K)
    (hu : ns u ≤ a*a) (hv : ns v ≤ a*a) : ns (cmul u v) ≤ (a*a)*(a*a) := by
  rw [ns_mul]
  exact mul_le (ns u) (ns v) (a*a) (a*a) (ns_nonneg u) (ns_nonneg v) hu hv

theorem ball_outer (c u : C K) (d r : K) (hd : 0 ≤ d) (hr : 0 ≤ r)
    (hc : ns c ≤ d*d) (hu : ball c r u) : ns u ≤ (r+d)*(r+d) := by
  have hh := add_bound (csub u c) c r d hr hd hu hc
  have he : cadd (csub u c) c = u := by cases u; cases c; simp [cadd,csub]; constructor <;> grind
  rwa [he] at hh

theorem ball_inner (c u : C K) (d r : K) (hd : 0 ≤ d) (hr : d ≤ r)
    (hc : ns c ≤ d*d) (hu : ns u ≤ (r-d)*(r-d)) : ball c r u := by
  have hn : 0 ≤ r-d := by grind
  let v : C K := (-c.1,-c.2)
  have he : ns v = ns c := by unfold ns v; grind
  have hh := add_bound u v (r-d) d hn hd hu (by rw [he]; exact hc)
  have ht : cadd u v = csub u c := by cases u; cases c; simp [cadd,csub,v]; constructor <;> grind
  rw [ht] at hh
  unfold ball
  grind

theorem center_norm (s : K) (v : C K) (hv : ns v = 1) :
    ns (csub c1 (cscale s v)) = 1+s*s-2*s*v.1 := by
  unfold ns csub c1 cscale at *
  grind

theorem half_angle_identity (Q : K) (v : C K) (hv : ns v = 1) :
    4*Q*v.1*v.1 = (Q+1)*(Q+1)-ns (csub (cscale Q (cmul v v)) c1) := by
  unfold ns csub cscale cmul c1 at *
  grind

theorem ns_zero_iff (u : C K) : ns u = 0 ↔ u = c0 := by
  constructor
  · intro hn
    have h1 := sq_nonneg u.1
    have h2 := sq_nonneg u.2
    have hp : u.1*u.1 = 0 := by unfold ns at hn; grind
    have hq : u.2*u.2 = 0 := by unfold ns at hn; grind
    have h3 : u.1 = 0 := by grind
    have h4 : u.2 = 0 := by grind
    exact Prod.ext h3 h4
  · intro h
    subst u
    unfold ns c0
    grind

theorem ns_conj (u : C K) : ns (cconj u) = ns u := by unfold ns cconj; grind

def invQ (Q : K) (u : C K) : C K := cscale (Q/ns u) (cconj u)

theorem div_cancel (a b : K) (hb : b ≠ 0) : (a/b)*b = a := by
  rw [Field.div_eq_mul_inv]
  have h := Field.inv_mul_cancel hb
  grind

theorem real_ball_avoids_zero (s r : K) (h : 0 < s*s-r*r) (u : C K)
    (hu : ball (s,0) r u) : ns u ≠ 0 := by
  intro hn
  have hz := (ns_zero_iff u).mp hn
  subst u
  unfold ball ns csub c0 at hu
  grind

theorem invQ_ball (Q s r : K) (hQ : 0 < Q) (hSr : Q = s*s-r*r)
    (u : C K) (hu : ball (s,0) r u) : ball (s,0) r (invQ Q u) := by
  have hs : 0 < s*s-r*r := by grind
  have hn := real_ball_avoids_zero s r hs u hu
  have hn0 := ns_nonneg u
  have hnpos : 0 < ns u := by grind
  let n := ns u
  let t := Q/n
  have htn : t*n = Q := div_cancel Q n hn
  have hId :
      n*n*(ns (csub (invQ Q u) (s,0))-r*r) =
        Q*n*(ns (csub u (s,0))-r*r) := by
    have he := inversion_circle_cleared Q s r u.1 u.2 hSr
    have h1 : n = u.1*u.1+u.2*u.2 := rfl
    have h2 : (invQ Q u).1 = t*u.1 := rfl
    have h3 : (invQ Q u).2 = -t*u.2 := by unfold invQ cscale cconj t n; grind
    unfold ns csub
    grind
  have hdiff : ns (csub u (s,0))-r*r ≤ 0 := by unfold ball at hu; grind
  have hQn := OrderedRing.mul_nonneg (Std.le_of_lt hQ) hn0
  have hmul := OrderedRing.mul_le_mul_of_nonneg_left hdiff hQn
  have hnn := OrderedRing.mul_lt_mul_of_pos_left hnpos hnpos
  have hnnpos : 0 < n*n := by grind
  unfold ball
  by_cases hb : ns (csub (invQ Q u) (s,0)) ≤ r*r
  · exact hb
  · have hb' : 0 < ns (csub (invQ Q u) (s,0))-r*r := by grind
    have hp := OrderedRing.mul_lt_mul_of_pos_left hb' hnnpos
    grind

theorem invQ_invol (Q : K) (hQ : Q ≠ 0) (u : C K) (hn : ns u ≠ 0) :
    invQ Q (invQ Q u) = u := by
  let n := ns u
  let t := Q/n
  have htn : t*n = Q := div_cancel Q n hn
  have ht : t ≠ 0 := by grind
  have hm : ns (invQ Q u) = t*t*n := by
    unfold invQ
    rw [ns_scale, ns_conj]
  have hmn : ns (invQ Q u) ≠ 0 := by grind
  let b := Q/ns (invQ Q u)
  have hb : b*ns (invQ Q u) = Q := div_cancel Q _ hmn
  have hbt : b*t = 1 := by
    have hh : (b*t-1)*Q = 0 := by grind
    grind
  apply Prod.ext
  · change b*(t*u.1) = u.1
    grind
  · change b*(-(t*(-u.2))) = u.2
    grind

def toX (v w : C K) : C K := cmul (cconj v) (csub c1 w)
def fromX (v x : C K) : C K := csub c1 (cmul v x)
def f (Q : K) (v w : C K) : C K := fromX v (invQ Q (toX v w))

theorem from_to (v w : C K) (hv : ns v = 1) : fromX v (toX v w) = w := by
  unfold fromX toX cmul csub cconj c1 ns at *
  apply Prod.ext <;> dsimp <;> grind

theorem to_from (v x : C K) (hv : ns v = 1) : toX v (fromX v x) = x := by
  unfold fromX toX cmul csub cconj c1 ns at *
  apply Prod.ext <;> dsimp <;> grind

theorem affine_ball (v w : C K) (s r : K) (hv : ns v = 1) :
    ball (s,0) r (toX v w) ↔ ball (csub c1 (cscale s v)) r w := by
  have he : ns (csub (toX v w) (s,0)) = ns (csub w (csub c1 (cscale s v))) := by
    unfold ns toX cmul cconj csub c1 cscale at *
    grind
  unfold ball
  rw [he]

theorem f_preserves (Q s r : K) (v w : C K) (hv : ns v = 1) (hQ : 0 < Q)
    (hSr : Q = s*s-r*r) (hw : ball (csub c1 (cscale s v)) r w) :
    ball (csub c1 (cscale s v)) r (f Q v w) := by
  have hx := (affine_ball v w s r hv).mpr hw
  have hi := invQ_ball Q s r hQ hSr (toX v w) hx
  apply (affine_ball v (f Q v w) s r hv).mp
  unfold f
  rw [to_from v _ hv]
  exact hi

theorem f_invol_on_ball (Q s r : K) (v w : C K) (hv : ns v = 1) (hQ : 0 < Q)
    (hSr : Q = s*s-r*r) (hw : ball (csub c1 (cscale s v)) r w) : f Q v (f Q v w) = w := by
  have hx := (affine_ball v w s r hv).mpr hw
  have hs : 0 < s*s-r*r := by grind
  have hn := real_ball_avoids_zero s r hs (toX v w) hx
  have hQn : Q ≠ 0 := by grind
  unfold f
  rw [to_from v _ hv, invQ_invol Q hQn _ hn, from_to v w hv]

theorem f_zero (Q : K) (v : C K) (hv : ns v = 1) : f Q v c0 = csub c1 (cscale Q (cmul v v)) := by
  have ht : toX v c0 = cconj v := by
    unfold toX c0 c1 csub cmul cconj
    apply Prod.ext <;> dsimp <;> grind
  have hn : ns (cconj v) = 1 := by rw [ns_conj, hv]
  unfold f invQ
  rw [ht, hn]
  unfold fromX cmul csub cscale cconj c1
  have hd : Q/1 = Q := by have hh := div_cancel Q 1 (by grind); grind
  rw [hd]
  apply Prod.ext <;> dsimp <;> grind

theorem cmul_nozero (u v : C K) (h : cmul u v = c0) : u = c0 ∨ v = c0 := by
  have hz : ns (cmul u v) = 0 := (ns_zero_iff _).mpr h
  rw [ns_mul] at hz
  have h' : ns u = 0 ∨ ns v = 0 := by grind
  rcases h' with hu | hv
  · exact Or.inl ((ns_zero_iff _).mp hu)
  · exact Or.inr ((ns_zero_iff _).mp hv)

def a (Q : K) (v : C K) : C K := csub c1 (cscale Q (cmul v v))
def V (s k : K) (v : C K) : C K → Prop := ball (csub c1 (cscale s v)) (2*k)

theorem sharp_center (Q k s : K) (v : C K) (hQ : 0 < Q) (hQ' : 27*Q ≤ 32)
    (hk : 0 < k) (hk' : 9*k ≤ 1) (hs : 0 < s) (hX : 0 < v.1)
    (hv : ns v = 1) (hsq : s*s = Q+4*k*k)
    (hdelta : 9*ns (a Q v) = 25*k*k) :
    ns (csub c1 (cscale s v)) ≤ k*k := by
  have ha := ns_sub_swap c1 (cscale Q (cmul v v))
  have hhalf := half_angle_identity Q v hv
  have hh : 36*Q*v.1*v.1 = 9*(Q+1)*(Q+1)-25*k*k := by unfold a at hdelta; grind
  have hc := center_bound Q k s v.1 hQ hQ' (Std.le_of_lt hk) hk' hs hX hsq hh
  rw [center_norm s v hv]
  exact hc

theorem sharp_inner (s k : K) (v u : C K) (hk : 0 ≤ k)
    (hc : ns (csub c1 (cscale s v)) ≤ k*k) (hu : ns u ≤ k*k) : V s k v u := by
  apply ball_inner _ _ k (2*k) hk (by grind) hc
  grind

theorem sharp_outer (s k : K) (v u : C K) (hk : 0 ≤ k)
    (hc : ns (csub c1 (cscale s v)) ≤ k*k) (hu : V s k v u) : ns u ≤ (3*k)*(3*k) := by
  have hh := ball_outer _ u k (2*k) hk (by grind) hc hu
  grind

theorem sharp_product (s k : K) (v u w : C K) (hk : 0 ≤ k) (hk' : 9*k ≤ 1)
    (hc : ns (csub c1 (cscale s v)) ≤ k*k) (hu : V s k v u) (hw : V s k v w) : ns (cmul u w) ≤ k*k := by
  have hp := product_bound u w (3*k) (sharp_outer s k v u hk hc hu) (sharp_outer s k v w hk hc hw)
  have hmul := OrderedRing.mul_le_mul_of_nonneg_right hk' hk
  have hle : (3*k)*(3*k) ≤ k := by grind
  have hnon := sq_nonneg (3*k)
  have hsq := sq_le ((3*k)*(3*k)) k hnon hle
  grind

theorem sharp_avoid (Q k : K) (v u : C K) (hk : 0 < k)
    (hdelta : 9*ns (a Q v) = 25*k*k) (hu : ns u ≤ k*k) : u ≠ a Q v := by
  intro he
  have hp := OrderedRing.mul_lt_mul_of_pos_left hk hk
  have hpos : 0 < k*k := by grind
  rw [he] at hu
  grind

theorem sharp_avoids_pole (s k : K) (v : C K) (hk : 0 ≤ k) (hk' : 9*k ≤ 1)
    (hc : ns (csub c1 (cscale s v)) ≤ k*k) : ¬ V s k v c1 := by
  intro h
  have hh := sharp_outer s k v c1 hk hc h
  have h1 : ns (c1 : C K) = 1 := by unfold ns c1; grind
  have hs : 3*k ≤ 1/3 := by grind
  have hn : 0 ≤ 3*k := by grind
  have hs2 := sq_le (3*k) (1/3) hn hs
  grind

-- The actual series-parallel expression, now allowing inhomogeneous leaves.
inductive SP (K : Type) where
  | edge : C K → SP K
  | parallel : SP K → SP K → SP K
  | series : SP K → SP K → SP K

def Good (D : C K → Prop) (bad : C K) : SP K → Prop
  | .edge y => D y ∧ y ≠ bad
  | .parallel G H => Good D bad G ∧ Good D bad H
  | .series G H => Good D bad G ∧ Good D bad H

def eval (Q : K) (v : C K) : SP K → C K
  | .edge y => y
  | .parallel G H => cmul (eval Q v G) (eval Q v H)
  | .series G H => f Q v (cmul (f Q v (eval Q v G)) (f Q v (eval Q v H)))

theorem eval_domain (Q : K) (v : C K) (D : C K → Prop)
    (hf : ∀ u, D u → D (f Q v u))
    (hi : ∀ u, D u → f Q v (f Q v u) = u)
    (hprod : ∀ u w, D u → D w → D (cmul u w))
    (hbad : ∀ u w, D u → D w → cmul u w ≠ a Q v)
    (hz : D c0) (hv : ns v = 1) (G : SP K) (hG : Good D (a Q v) G) :
    D (eval Q v G) ∧ eval Q v G ≠ a Q v := by
  induction G with
  | edge y => exact hG
  | parallel G H ihG ihH =>
    have h1 := ihG hG.1
    have h2 := ihH hG.2
    exact ⟨hprod _ _ h1.1 h2.1,hbad _ _ h1.1 h2.1⟩
  | series G H ihG ihH =>
    have h1 := ihG hG.1
    have h2 := ihH hG.2
    have f1 := hf _ h1.1
    have f2 := hf _ h2.1
    have hm := hprod _ _ f1 f2
    have h0 := f_zero Q v hv
    constructor
    · exact hf _ hm
    · intro he
      change f Q v (cmul (f Q v (eval Q v G)) (f Q v (eval Q v H))) = a Q v at he
      have hh := congrArg (f Q v) he
      rw [hi _ hm] at hh
      have ha : f Q v (a Q v) = c0 := by
        have hh' : f Q v c0 = a Q v := h0
        rw [← hh', hi _ hz]
      rw [ha] at hh
      rcases cmul_nozero _ _ hh with hg | hh
      · have ht := congrArg (f Q v) hg
        rw [hi _ h1.1, h0] at ht
        exact h1.2 ht
      · have ht := congrArg (f Q v) hh
        rw [hi _ h2.1, h0] at ht
        exact h2.2 ht

theorem sharp_eval (Q k s : K) (v : C K) (hQ : 0 < Q) (hQ' : 27*Q ≤ 32)
    (hk : 0 < k) (hk' : 9*k ≤ 1) (hs : 0 < s) (hX : 0 < v.1)
    (hv : ns v = 1) (hsq : s*s = Q+4*k*k) (hdelta : 9*ns (a Q v) = 25*k*k)
    (G : SP K) (hG : Good (V s k v) (a Q v) G) :
    V s k v (eval Q v G) ∧ eval Q v G ≠ a Q v := by
  have hcenter := sharp_center Q k s v hQ hQ' hk hk' hs hX hv hsq hdelta
  have hkn := Std.le_of_lt hk
  have hSr : Q = s*s-(2*k)*(2*k) := by grind
  apply eval_domain Q v (V s k v) _ _ _ _ _ hv G hG
  · intro u hu
    exact f_preserves Q s (2*k) v u hv hQ hSr hu
  · intro u hu
    exact f_invol_on_ball Q s (2*k) v u hv hQ hSr hu
  · intro u w hu hw
    exact sharp_inner s k v _ hkn hcenter (sharp_product s k v u w hkn hk' hcenter hu hw)
  · intro u w hu hw
    exact sharp_avoid Q k v _ hk hdelta (sharp_product s k v u w hkn hk' hcenter hu hw)
  · apply sharp_inner s k v c0 hkn hcenter
    have h0 : ns (c0 : C K) = 0 := (ns_zero_iff _).mpr rfl
    have hh := sq_nonneg k
    grind

theorem cmul_assoc (u v w : C K) : cmul (cmul u v) w = cmul u (cmul v w) := by
  unfold cmul
  apply Prod.ext <;> dsimp <;> grind

theorem cmul_comm (u v : C K) : cmul u v = cmul v u := by
  unfold cmul
  apply Prod.ext <;> dsimp <;> grind

theorem cmul_one (u : C K) : cmul u c1 = u := by
  unfold cmul c1
  apply Prod.ext <;> dsimp <;> grind

theorem cmul_sub (u v w : C K) : cmul u (csub v w) = csub (cmul u v) (cmul u w) := by
  unfold cmul csub
  apply Prod.ext <;> dsimp <;> grind

theorem csub_zero_iff (u v : C K) : csub u v = c0 ↔ u = v := by
  constructor
  · intro h
    have h1 := congrArg Prod.fst h
    have h2 := congrArg Prod.snd h
    unfold csub c0 at h1 h2
    apply Prod.ext <;> dsimp at * <;> grind
  · intro h
    subst v
    unfold csub c0
    apply Prod.ext <;> dsimp <;> grind

theorem cmul_cancel_left (u v w : C K) (hu : u ≠ c0) (h : cmul u v = cmul u w) : v = w := by
  have hh : cmul u (csub v w) = c0 := by
    rw [cmul_sub,h]
    exact (csub_zero_iff _ _).mpr rfl
  rcases cmul_nozero _ _ hh with h' | h'
  · exact False.elim (hu h')
  · exact (csub_zero_iff _ _).mp h'

theorem invQ_product (Q : K) (u : C K) (hn : ns u ≠ 0) :
    cmul (invQ Q u) u = (Q,0) := by
  have hh := div_cancel Q (ns u) hn
  unfold invQ cmul cscale cconj ns at *
  apply Prod.ext <;> dsimp <;> grind

theorem f_relation (Q : K) (v w : C K) (hv : ns v = 1) (hw : w ≠ c1) :
    cmul (csub (f Q v w) c1) (csub w c1) = cscale Q (cmul v v) := by
  let x := toX v w
  have hx : ns x ≠ 0 := by
    intro hn
    have hx0 := (ns_zero_iff x).mp hn
    have he := from_to v w hv
    change fromX v x = w at he
    rw [hx0] at he
    have hh : fromX v c0 = c1 := by
      unfold fromX cmul csub c0 c1
      apply Prod.ext <;> dsimp <;> grind
    rw [hh] at he
    exact hw he.symm
  have hprod := invQ_product Q x hx
  have h1 : w = fromX v x := (from_to v w hv).symm
  have h2 : f Q v w = fromX v (invQ Q x) := rfl
  have hp := congrArg Prod.fst hprod
  have hq := congrArg Prod.snd hprod
  rw [h2,h1]
  unfold fromX cmul csub c1 cscale at *
  apply Prod.ext <;> dsimp at * <;> grind

def qval (Q : K) (v : C K) : C K := cscale Q (cmul v v)

def qm1 (q : C K) : C K := csub q c1

def qm2 (q : C K) : C K := csub (qm1 q) c1

def numer (q u v : C K) : C K := cadd (cmul u v) (qm1 q)
def denom (q u v : C K) : C K := cadd (cadd u v) (qm2 q)

theorem qval_nonzero (Q : K) (v : C K) (hQ : 0 < Q) (hv : ns v = 1) : qval Q v ≠ c0 := by
  intro he
  have hh := (ns_zero_iff _).mpr he
  unfold qval at hh
  rw [ns_scale,ns_mul,hv] at hh
  have hp := OrderedRing.mul_lt_mul_of_pos_left hQ hQ
  grind

theorem f_linear (Q : K) (v w : C K) (hv : ns v = 1) (hw : w ≠ c1) :
    cmul (f Q v w) (csub w c1) = cadd w (qm1 (qval Q v)) := by
  have alg (q u w : C K) (hr : cmul (csub u c1) (csub w c1) = q) :
      cmul u (csub w c1) = cadd w (qm1 q) := by
    have h1 := congrArg Prod.fst hr
    have h2 := congrArg Prod.snd hr
    simp only [cmul,csub,c1] at h1 h2
    apply Prod.ext <;> simp only [cmul,csub,cadd,c1,qm1] <;> grind
  exact alg _ _ _ (f_relation Q v w hv hw)

-- A ring identity for two virtual interactions, with both poles removed.
theorem series_cross (q u w p t : C K)
    (hp : cmul p (csub u c1) = cadd u (qm1 q))
    (ht : cmul t (csub w c1) = cadd w (qm1 q)) :
    cmul (csub (cmul p t) c1) (cmul (csub u c1) (csub w c1)) = cmul q (denom q u w) := by
  have hL : cmul (cmul p t) (cmul (csub u c1) (csub w c1)) =
      cmul (cmul p (csub u c1)) (cmul t (csub w c1)) := by
    unfold cmul
    apply Prod.ext <;> dsimp <;> grind
  have hS : cmul (csub (cmul p t) c1) (cmul (csub u c1) (csub w c1)) =
      csub (cmul (cmul p t) (cmul (csub u c1) (csub w c1))) (cmul (csub u c1) (csub w c1)) := by
    unfold cmul csub c1
    apply Prod.ext <;> dsimp <;> grind
  rw [hS,hL,hp,ht]
  apply Prod.ext <;> simp only [cmul,csub,cadd,c1,qm1,qm2,denom] <;> grind

theorem series_ratio (Q : K) (v u w : C K) (hQ : 0 < Q) (hv : ns v = 1)
    (hu : u ≠ c1) (hw : w ≠ c1) (ht : cmul (f Q v u) (f Q v w) ≠ c1) :
    denom (qval Q v) u w ≠ c0 ∧
    cmul (f Q v (cmul (f Q v u) (f Q v w))) (denom (qval Q v) u w) = numer (qval Q v) u w := by
  let q := qval Q v
  let T := cmul (f Q v u) (f Q v w)
  let D := cmul (csub u c1) (csub w c1)
  let d := denom q u w
  let y := f Q v T
  have hx : cmul (csub T c1) D = cmul q d := series_cross q u w (f Q v u) (f Q v w) (f_linear Q v u hv hu) (f_linear Q v w hv hw)
  have hq := qval_nonzero Q v hQ hv
  have hD : D ≠ c0 := by
    intro h
    rcases cmul_nozero _ _ h with h | h
    · exact hu ((csub_zero_iff _ _).mp h)
    · exact hw ((csub_zero_iff _ _).mp h)
  have hT : csub T c1 ≠ c0 := by
    intro h
    exact ht ((csub_zero_iff _ _).mp h)
  have hd : d ≠ c0 := by
    intro h
    have hz : cmul q d = c0 := by rw [h]; unfold cmul c0; apply Prod.ext <;> dsimp <;> grind
    rw [← hx] at hz
    rcases cmul_nozero _ _ hz with h' | h'
    · exact hT h'
    · exact hD h'
  have hy : cmul (csub y c1) (csub T c1) = q := f_relation Q v T hv ht
  have hc : cmul q (cmul (csub y c1) d) = cmul q D := by
    calc
      cmul q (cmul (csub y c1) d) = cmul (csub y c1) (cmul q d) := by
        rw [← cmul_assoc,cmul_comm q (csub y c1),cmul_assoc]
      _ = cmul (csub y c1) (cmul (csub T c1) D) := by rw [← hx]
      _ = cmul q D := by rw [← cmul_assoc,hy]
  have hcan := cmul_cancel_left q _ _ hq hc
  constructor
  · exact hd
  · change cmul y d = numer q u w
    have alg (q u w y : C K)
        (hc : cmul (csub y c1) (denom q u w) = cmul (csub u c1) (csub w c1)) :
        cmul y (denom q u w) = numer q u w := by
      have h1 := congrArg Prod.fst hc
      have h2 := congrArg Prod.snd hc
      simp only [denom,cmul,cadd,csub,qm1,qm2,c1] at h1 h2
      apply Prod.ext <;> simp only [denom,numer,cmul,cadd,csub,qm1,qm2,c1] <;> grind
    exact alg q u w y hcan

-- The polynomial two-terminal partition recursion, with arbitrary edge weights.
def ab (q : C K) : SP K → C K × C K
  | .edge y => (y,c1)
  | .parallel G H => (cmul (ab q G).1 (ab q H).1,cmul (ab q G).2 (ab q H).2)
  | .series G H =>
    let (A,B) := ab q G
    let (C,D) := ab q H
    (cadd (cmul A C) (cmul (qm1 q) (cmul B D)),
      cadd (cadd (cmul A D) (cmul B C)) (cmul (qm2 q) (cmul B D)))

theorem parallel_hom (u w B D : C K) :
    cmul (cmul u B) (cmul w D) = cmul (cmul u w) (cmul B D) := by
  apply Prod.ext <;> simp only [cmul] <;> grind

theorem series_hom (q u w B D : C K) :
    cadd (cmul (cmul u B) (cmul w D)) (cmul (qm1 q) (cmul B D)) =
      cmul (numer q u w) (cmul B D) ∧
    cadd (cadd (cmul (cmul u B) D) (cmul B (cmul w D))) (cmul (qm2 q) (cmul B D)) =
      cmul (denom q u w) (cmul B D) := by
  constructor <;> apply Prod.ext <;> simp only [numer,denom,cmul,cadd,csub,qm1,qm2,c1] <;> grind

theorem mul_ne_zero (u w : C K) (hu : u ≠ c0) (hw : w ≠ c0) : cmul u w ≠ c0 := by
  intro he
  rcases cmul_nozero _ _ he with h|h
  · exact hu h
  · exact hw h

theorem ab_ratio (Q : K) (v : C K) (D : C K → Prop)
    (hQ : 0 < Q) (hv : ns v = 1)
    (hf : ∀ u, D u → D (f Q v u))
    (hi : ∀ u, D u → f Q v (f Q v u) = u)
    (hprod : ∀ u w, D u → D w → D (cmul u w))
    (hbad : ∀ u w, D u → D w → cmul u w ≠ a Q v)
    (hz : D c0) (hpole : ¬ D c1)
    (G : SP K) (hG : Good D (a Q v) G) :
    (ab (qval Q v) G).2 ≠ c0 ∧
      (ab (qval Q v) G).1 = cmul (eval Q v G) (ab (qval Q v) G).2 := by
  have domain (H : SP K) (hH : Good D (a Q v) H) := eval_domain Q v D hf hi hprod hbad hz hv H hH
  induction G with
  | edge y =>
    constructor
    · change (c1 : C K) ≠ c0
      intro he
      have hh := congrArg Prod.fst he
      unfold c1 c0 at hh
      grind
    · change y = cmul y c1
      rw [cmul_one]
  | parallel G H ihG ihH =>
    have h1 := ihG hG.1
    have h2 := ihH hG.2
    constructor
    · change cmul (ab (qval Q v) G).2 (ab (qval Q v) H).2 ≠ c0
      exact mul_ne_zero _ _ h1.1 h2.1
    · change cmul (ab (qval Q v) G).1 (ab (qval Q v) H).1 =
        cmul (cmul (eval Q v G) (eval Q v H)) (cmul (ab (qval Q v) G).2 (ab (qval Q v) H).2)
      rw [h1.2,h2.2,parallel_hom]
  | series G H ihG ihH =>
    let q := qval Q v
    let u := eval Q v G
    let w := eval Q v H
    let B := (ab q G).2
    let C := (ab q H).2
    let y := f Q v (cmul (f Q v u) (f Q v w))
    have h1 := ihG hG.1
    have h2 := ihH hG.2
    have hu := (domain G hG.1).1
    have hw := (domain H hG.2).1
    have nh (x : K × K) (hx : D x) : x ≠ c1 := by
      intro he
      exact hpole (he ▸ hx)
    have hr := series_ratio Q v u w hQ hv (nh _ hu) (nh _ hw) (nh _ (hprod _ _ (hf _ hu) (hf _ hw)))
    have hh := series_hom q u w B C
    have hAB : (ab q (.series G H)).1 = cmul (numer q u w) (cmul B C) := by
      change cadd (cmul (ab q G).1 (ab q H).1) (cmul (qm1 q) (cmul B C)) = _
      rw [h1.2,h2.2]
      exact hh.1
    have hBC : (ab q (.series G H)).2 = cmul (denom q u w) (cmul B C) := by
      change cadd (cadd (cmul (ab q G).1 C) (cmul B (ab q H).1)) (cmul (qm2 q) (cmul B C)) = _
      rw [h1.2,h2.2]
      exact hh.2
    constructor
    · change (ab q (.series G H)).2 ≠ c0
      rw [hBC]
      exact mul_ne_zero _ _ hr.1 (mul_ne_zero _ _ h1.1 h2.1)
    · change (ab q (.series G H)).1 = cmul y (ab q (.series G H)).2
      rw [hAB,hBC,← cmul_assoc y (denom q u w) (cmul B C),hr.2]

def partition (q : C K) (G : SP K) : C K :=
    cmul q (cadd (ab q G).1 (cmul (qm1 q) (ab q G).2))

theorem a_eq (Q : K) (v : C K) : a Q v = csub c1 (qval Q v) := by rfl

theorem partition_factor (q u B : C K) :
    cadd (cmul u B) (cmul (qm1 q) B) = cmul (csub u (csub c1 q)) B := by
  apply Prod.ext <;> simp only [cmul,csub,cadd,c1,qm1] <;> grind

theorem sharp_partition (Q k s : K) (v : C K) (hQ : 0 < Q) (hQ' : 27*Q ≤ 32)
    (hk : 0 < k) (hk' : 9*k ≤ 1) (hs : 0 < s) (hX : 0 < v.1)
    (hv : ns v = 1) (hsq : s*s = Q+4*k*k) (hdelta : 9*ns (a Q v) = 25*k*k)
    (G : SP K) (hG : Good (V s k v) (a Q v) G) : partition (qval Q v) G ≠ c0 := by
  have hcenter := sharp_center Q k s v hQ hQ' hk hk' hs hX hv hsq hdelta
  have hkn := Std.le_of_lt hk
  have hSr : Q = s*s-(2*k)*(2*k) := by grind
  have hz : V s k v c0 := by
    apply sharp_inner s k v c0 hkn hcenter
    have h0 : ns (c0 : C K) = 0 := (ns_zero_iff _).mpr rfl
    have hh := sq_nonneg k
    grind
  have hr := ab_ratio Q v (V s k v) hQ hv
    (fun u hu => f_preserves Q s (2*k) v u hv hQ hSr hu)
    (fun u hu => f_invol_on_ball Q s (2*k) v u hv hQ hSr hu)
    (fun u w hu hw => sharp_inner s k v _ hkn hcenter (sharp_product s k v u w hkn hk' hcenter hu hw))
    (fun u w hu hw => sharp_avoid Q k v _ hk hdelta (sharp_product s k v u w hkn hk' hcenter hu hw))
    hz (sharp_avoids_pole s k v hkn hk' hcenter) G hG
  have he := sharp_eval Q k s v hQ hQ' hk hk' hs hX hv hsq hdelta G hG
  unfold partition
  rw [hr.2,partition_factor,← a_eq]
  apply mul_ne_zero _ _ (qval_nonzero Q v hQ hv)
  apply mul_ne_zero _ _ _ hr.1
  intro hh
  exact he.2 ((csub_zero_iff _ _).mp hh)

def Small (k : K) : SP K → Prop
  | .edge y => ns y ≤ k*k
  | .parallel G H => Small k G ∧ Small k H
  | .series G H => Small k G ∧ Small k H

theorem small_good (Q k s : K) (v : C K) (hk : 0 < k)
    (hc : ns (csub c1 (cscale s v)) ≤ k*k) (hd : 9*ns (a Q v) = 25*k*k)
    (G : SP K) (hG : Small k G) : Good (V s k v) (a Q v) G := by
  induction G with
  | edge y => exact ⟨sharp_inner s k v y (Std.le_of_lt hk) hc hG,sharp_avoid Q k v y hk hd hG⟩
  | parallel G H ihG ihH => exact ⟨ihG hG.1,ihH hG.2⟩
  | series G H ihG ihH => exact ⟨ihG hG.1,ihH hG.2⟩

theorem sharp_weighted_partition (Q k s : K) (v : C K) (hQ : 0 < Q) (hQ' : 27*Q ≤ 32)
    (hk : 0 < k) (hk' : 9*k ≤ 1) (hs : 0 < s) (hX : 0 < v.1)
    (hv : ns v = 1) (hsq : s*s = Q+4*k*k) (hdelta : 9*ns (a Q v) = 25*k*k)
    (G : SP K) (hG : Small k G) : partition (qval Q v) G ≠ c0 := by
  apply sharp_partition Q k s v hQ hQ' hk hk' hs hX hv hsq hdelta G
  exact small_good Q k s v hk (sharp_center Q k s v hQ hQ' hk hk' hs hX hv hsq hdelta) hdelta G hG

#print axioms center_bound
#print axioms inversion_circle_cleared
#print axioms sharp_center
#print axioms f_preserves
#print axioms sharp_eval
#print axioms series_ratio
#print axioms ab_ratio
#print axioms sharp_partition
#print axioms sharp_weighted_partition

end Ordered
end SPZeroDisk61
