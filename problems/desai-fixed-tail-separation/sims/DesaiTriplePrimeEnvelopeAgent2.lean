import Std

/- Exact polynomial positivity certificates for the weighted near-triple
   envelope. Polynomials are in the nonnegative variable t=L-L0. No
   floating point arithmetic, external solver, or native_decide is used. -/
namespace DesaiTriplePrimeEnvelopeAgent2
abbrev Poly := List Int

def peval : Poly → Int → Int
  | [], _ => 0
  | a::p, t => a+t*peval p t

def padd : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::padd p q

def pscale (a : Int) (p : Poly) : Poly := p.map (a*·)

def pneg (p : Poly) : Poly := pscale (-1) p

def psub (p q : Poly) : Poly := padd p (pneg q)

def pmul : Poly → Poly → Poly
  | [], _ => []
  | a::p, q => padd (pscale a q) (0::pmul p q)

def pprod (ps : List Poly) : Poly := ps.foldr pmul [1]

def lin (L0 b c : Int) : Poly := [b*L0+c,b]

theorem eval_add (p q : Poly) (t : Int) :
    peval (padd p q) t = peval p t + peval q t := by
  induction p generalizing q with
  | nil => simp [padd, peval]
  | cons a p ih =>
    cases q with
    | nil => simp [padd, peval]
    | cons b q =>
      simp only [padd, peval, ih]
      grind

theorem eval_scale (a : Int) (p : Poly) (t : Int) :
    peval (pscale a p) t = a*peval p t := by
  induction p with
  | nil => simp [pscale, peval]
  | cons b p ih =>
    simp only [pscale, List.map_cons, peval] at *
    grind

theorem eval_sub (p q : Poly) (t : Int) :
    peval (psub p q) t = peval p t - peval q t := by
  simp [psub, pneg, eval_add, eval_scale]
  grind

theorem eval_mul (p q : Poly) (t : Int) :
    peval (pmul p q) t = peval p t * peval q t := by
  induction p with
  | nil => simp [pmul, peval]
  | cons a p ih =>
    simp only [pmul, eval_add, eval_scale, peval, ih]
    grind

theorem eval_prod (ps : List Poly) (t : Int) :
    peval (pprod ps) t = (ps.map (fun p => peval p t)).prod := by
  induction ps with
  | nil => simp [pprod, peval]
  | cons p ps ih =>
    simp only [pprod, List.foldr_cons, List.map_cons, List.prod_cons, eval_mul] at *
    rw [ih]

theorem eval_lin (L0 b c t : Int) : peval (lin L0 b c) t = b*(L0+t)+c := by
  simp only [lin, peval]
  grind

def good : Poly → Bool
  | [] => false
  | a::p => decide (0<a) && p.all (fun b => decide (0≤b))

theorem eval_nonneg (p : Poly) (t : Int) (ht : 0≤t)
    (hp : p.all (fun b => decide (0≤b)) = true) : 0≤peval p t := by
  induction p with
  | nil => simp [peval]
  | cons a p ih =>
    simp only [List.all_cons, Bool.and_eq_true, decide_eq_true_eq] at hp
    have hb := ih hp.2
    have hm := Int.mul_nonneg ht hb
    simp only [peval]
    omega

theorem eval_good (p : Poly) (t : Int) (ht : 0≤t) (hp : good p = true) :
    0<peval p t := by
  cases p with
  | nil => simp [good] at hp
  | cons a p =>
    simp only [good, Bool.and_eq_true, decide_eq_true_eq] at hp
    have hb := eval_nonneg p t ht hp.2
    have hm := Int.mul_nonneg ht hb
    simp only [peval]
    omega

-- j is the step from G_(L+j-1) to G_(L+j).
-- For L>=e(e-1), C is replaced by the lower bound L/e-e+1.
def ordinary (e : Int) (L0 : Int) (j : Int) (useLower : Bool) : Poly × Poly :=
  let a := lin L0 1 j
  let B := lin L0 2 (e+5-j)
  let D := lin L0 2 (e+4-j)
  let A := lin L0 1 (e+3-2*j)
  if useLower then
    (pscale e (pmul a D), padd (pscale e (pmul B D)) (pmul (lin L0 1 (e*(3-e))) A))
  else
    (pmul a D, padd (pmul B D) (pscale 2 A))

-- Common denominator and numerators of the beta-prime moment bounds
-- m_k=prod_{i=1}^k (L+j+i)/(2L+7-j-i), with k<=12.
def momentDen (L0 j : Int) : Poly :=
  pprod ((List.range 12).map (fun (i : Nat) => lin L0 2 (6-j-Int.ofNat i)))

def momentNum (L0 j : Int) (k : Nat) : Poly :=
  pprod ((List.range 12).map (fun (i : Nat) =>
    if i<k then lin L0 1 (j+Int.ofNat i+1) else lin L0 2 (6-j-Int.ofNat i)))

def wnum (L0 j : Int) : Poly :=
  psub (psub (psub (momentDen L0 j) (momentNum L0 j 2))
    (momentNum L0 j 4)) (pscale 6 (momentNum L0 j 12))

def improved (L0 j : Int) : Poly × Poly :=
  let D := momentDen L0 j
  (pscale 2 (pmul (lin L0 1 j) D),
    padd (pscale 2 (pmul (lin L0 2 (7-j)) D))
      (pmul (lin L0 1 (-2)) (wnum L0 j)))

def bounds (e : Nat) (L0 : Int) (useLower stronger : Bool) : List (Poly × Poly) :=
  (List.range (e+3)).map (fun (i : Nat) =>
    let j := Int.ofNat i+1
    if stronger && decide (j≤2) then improved L0 j else ordinary e L0 j useLower)

def denprod (bs : List (Poly × Poly)) : Poly := pprod (bs.map Prod.snd)

def pref (bs : List (Poly × Poly)) (k : Nat) : Poly :=
  pmul (pprod ((bs.take k).map Prod.fst)) (pprod ((bs.drop k).map Prod.snd))

def gap (bs : List (Poly × Poly)) (e : Nat) : Poly :=
  psub (psub (psub (psub (denprod bs) (pref bs 1))
    (pscale 2 (pref bs 2))) (pref bs e)) (pref bs (e+3))

theorem eval_gap (bs : List (Poly × Poly)) (e : Nat) (t : Int) :
    peval (gap bs e) t = peval (denprod bs) t - peval (pref bs 1) t -
      2*peval (pref bs 2) t - peval (pref bs e) t - peval (pref bs (e+3)) t := by
  simp only [gap, eval_sub, eval_scale]

-- Kernel-check all coefficients of these exact, unbounded certificates.
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem large2_w : good (wnum 36 1) = true ∧ good (wnum 36 2) = true := by
  decide +kernel

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem large2_cert :
    (bounds 2 36 true true).all (fun b => good b.2) = true ∧
    good (gap (bounds 2 36 true true) 2) = true := by
  decide +kernel

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem large4_cert :
    (bounds 4 12 true false).all (fun b => good b.2) = true ∧
    good (gap (bounds 4 12 true false) 4) = true := by
  decide +kernel

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem large6_cert :
    (bounds 6 30 true false).all (fun b => good b.2) = true ∧
    good (gap (bounds 6 30 true false) 6) = true := by
  decide +kernel

-- Finite intervals below the shifts. Evaluate the cleared polynomials at t=0.
def pointCheck (e : Nat) (L : Nat) (useLower : Bool) : Bool :=
  let bs := bounds e L useLower false
  bs.all (fun b => decide (0<peval b.2 0)) && decide (0<peval (gap bs e) 0)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem small2_cert : (List.range 29).all (fun i => pointCheck 2 (i+7) true) = true := by
  decide +kernel

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem small4_cert : (List.range 3).all (fun i => pointCheck 4 (i+9) false) = true := by
  decide +kernel

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem small6_cert : (List.range 19).all (fun i => pointCheck 6 (i+11) false) = true := by
  decide +kernel

-- Expose the consequences for every t>=0 (not merely the finite sample).
theorem large2_gap_pos (t : Int) (ht : 0≤t) :
    0<peval (gap (bounds 2 36 true true) 2) t :=
  eval_good _ t ht large2_cert.2

theorem large4_gap_pos (t : Int) (ht : 0≤t) :
    0<peval (gap (bounds 4 12 true false) 4) t :=
  eval_good _ t ht large4_cert.2

theorem large6_gap_pos (t : Int) (ht : 0≤t) :
    0<peval (gap (bounds 6 30 true false) 6) t :=
  eval_good _ t ht large6_cert.2

-- The elementary l=3 derivative comparison used in the proof.
theorem cubic_derivative (t : Rat) (h0 : 0≤t) (h1 : t≤1) :
    2*(1+t^3)*(1-t^2-t^4) ≤ 3*(1-t^2) := by
  have ht2 : t^2≤t := by
    have h := Rat.mul_le_mul_of_nonneg_left h1 h0
    simpa [Rat.pow_succ] using h
  have ht3 : t^3≤t := by
    have h := Rat.mul_le_mul_of_nonneg_left ht2 h0
    have h' := Rat.mul_le_mul_of_nonneg_left h1 h0
    grind
  have h := Rat.mul_nonneg (show 0≤1-t by grind) (show 0≤1+t-2*t^3 by grind)
  have hpow : ∀ n : Nat, 0≤t^n := by
    intro n
    induction n with
    | zero => simp [Rat.pow_zero]; decide
    | succ n ih => rw [Rat.pow_succ]; exact Rat.mul_nonneg ih h0
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg (by decide : (0:Rat)≤2) (hpow 5)) (show 0≤1+t^2 by have := hpow 2; grind)
  have he : 3*(1-t^2)-2*(1+t^3)*(1-t^2-t^4) = (1-t)*(1+t-2*t^3)+2*t^5*(1+t^2) := by
    simp only [Rat.pow_succ, Rat.pow_zero, Rat.one_mul]
    grind
  grind

end DesaiTriplePrimeEnvelopeAgent2

#print axioms DesaiTriplePrimeEnvelopeAgent2.eval_add
#print axioms DesaiTriplePrimeEnvelopeAgent2.eval_mul
#print axioms DesaiTriplePrimeEnvelopeAgent2.eval_prod
#print axioms DesaiTriplePrimeEnvelopeAgent2.eval_good
#print axioms DesaiTriplePrimeEnvelopeAgent2.eval_gap
#print axioms DesaiTriplePrimeEnvelopeAgent2.large2_w
#print axioms DesaiTriplePrimeEnvelopeAgent2.large2_cert
#print axioms DesaiTriplePrimeEnvelopeAgent2.large4_cert
#print axioms DesaiTriplePrimeEnvelopeAgent2.large6_cert
#print axioms DesaiTriplePrimeEnvelopeAgent2.small2_cert
#print axioms DesaiTriplePrimeEnvelopeAgent2.small4_cert
#print axioms DesaiTriplePrimeEnvelopeAgent2.small6_cert
#print axioms DesaiTriplePrimeEnvelopeAgent2.large2_gap_pos
#print axioms DesaiTriplePrimeEnvelopeAgent2.large4_gap_pos
#print axioms DesaiTriplePrimeEnvelopeAgent2.large6_gap_pos
#print axioms DesaiTriplePrimeEnvelopeAgent2.cubic_derivative
