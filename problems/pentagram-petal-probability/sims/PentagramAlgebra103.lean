import Std

namespace Pentagram103

-- Algebraic lemmas used for the monotone conditional threshold.
-- Rat is the exact-arithmetic model; the real-variable analytic bridge is prose.
theorem cross_q (a q Q : Rat) (ha : 0 < a) (h : q < Q) :
    q*(a+Q) < Q*(a+q) := by
  have hmul := Rat.mul_lt_mul_of_pos_left h ha
  grind

theorem cross_div (x y u v : Rat) (hy : 0 < y) (hv : 0 < v)
    (h : x*v < u*y) : x/y < u/v := by
  apply (Rat.div_lt_iff hy).2
  apply (Rat.mul_lt_mul_right hv).mp
  have hn : v ≠ 0 := by grind
  have he : u/v*y*v = u*y := by
    calc
      u/v*y*v = (u/v*v)*y := by grind
      _ = u*y := by rw [Rat.div_mul_cancel hn]
  rw [he]
  exact h

theorem frac_strict (a q Q : Rat) (ha : 0 < a) (hq : 0 ≤ q) (h : q < Q) :
    q/(a+q) < Q/(a+Q) := by
  have h1 : 0 < a+q := by grind
  have h2 : 0 < a+Q := by grind
  exact cross_div q (a+q) Q (a+Q) h1 h2 (cross_q a q Q ha h)

theorem prod_strict (a A b B : Rat) (ha : 0 ≤ a) (hA : a < A)
    (hb : 0 < b) (hB : b ≤ B) : a*b < A*B := by
  have hpos : 0 ≤ A := by grind
  have h1 := Rat.mul_lt_mul_of_pos_right hA hb
  have h2 := Rat.mul_le_mul_of_nonneg_left hB hpos
  grind

-- Positive-factor version of the root rational function. Its denominator
-- is a+q, and all factors are nonnegative for q >= 0.
def R (a b l q : Rat) : Rat := l*a*(q/(a+q))*(1+a*q)*(1+b*q)^2

theorem R_q_strict (a b l q Q : Rat) (ha : 0 < a) (hb : 0 ≤ b) (hl : 0 < l)
    (hq : 0 ≤ q) (h : q < Q) : R a b l q < R a b l Q := by
  have hla : 0 < l*a := Rat.mul_pos hl ha
  have hd : 0 < a+q := by grind
  have hqf : 0 ≤ q/(a+q) := by
    rw [Rat.div_def]
    apply Rat.mul_nonneg hq
    have hh := Rat.inv_pos.mpr hd
    exact Rat.le_of_lt hh
  have hf := frac_strict a q Q ha hq h
  have h0 := Rat.mul_lt_mul_of_pos_left hf hla
  have h0n := Rat.mul_nonneg (Rat.le_of_lt hla) hqf
  have haq : 0 ≤ a*q := Rat.mul_nonneg (Rat.le_of_lt ha) hq
  have hA : 0 < 1+a*q := by grind
  have hAQ : 1+a*q ≤ 1+a*Q := by
    have h1 := Rat.mul_lt_mul_of_pos_left h ha
    grind
  have h1 := prod_strict _ _ _ _ h0n h0 hA hAQ
  have h1n := Rat.mul_nonneg h0n (Rat.le_of_lt hA)
  have hbq : 0 ≤ b*q := Rat.mul_nonneg hb hq
  have hB : 0 < 1+b*q := by grind
  have hBQ : 1+b*q ≤ 1+b*Q := by
    have h2 := Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt h) hb
    grind
  have hBnon : 0 ≤ 1+b*Q := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_right hBQ (Rat.le_of_lt hB)
  have h3 := Rat.mul_le_mul_of_nonneg_left hBQ hBnon
  have hsq : (1+b*q)^2 ≤ (1+b*Q)^2 := by grind
  exact prod_strict _ _ _ _ h1n h1 (Rat.pow_pos hB) hsq

#print axioms cross_q
#print axioms cross_div
#print axioms frac_strict
#print axioms prod_strict
#print axioms R_q_strict

-- A second factorization makes monotonicity in alpha immediate.
theorem R_factor (a b l q : Rat) :
    R a b l q = l*q*(a/(a+q))*(1+a*q)*(1+b*q)^2 := by
  simp only [R, Rat.div_def]
  grind

theorem prod_mono (a A b B : Rat) (ha : 0 ≤ a) (hA : a ≤ A)
    (hb : 0 ≤ b) (hB : b ≤ B) : a*b ≤ A*B := by
  have hpos : 0 ≤ A := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hA hb
  have h2 := Rat.mul_le_mul_of_nonneg_left hB hpos
  grind

theorem div_nonneg (a d : Rat) (ha : 0 ≤ a) (hd : 0 < d) : 0 ≤ a/d := by
  rw [Rat.div_def]
  exact Rat.mul_nonneg ha (Rat.le_of_lt (Rat.inv_pos.mpr hd))

theorem sq_mono (a A : Rat) (ha : 0 ≤ a) (hA : a ≤ A) : a^2 ≤ A^2 := by
  have h := prod_mono a A a A ha hA ha hA
  grind

theorem R_alpha_strict (a A b l q : Rat) (ha : 0 < a) (hA : a < A)
    (hb : 0 ≤ b) (hl : 0 < l) (hq : 0 < q) : R a b l q < R A b l q := by
  rw [R_factor, R_factor]
  have hf : a/(q+a) < A/(q+A) := frac_strict q a A hq (Rat.le_of_lt ha) hA
  have hda : q+a = a+q := by grind
  have hdA : q+A = A+q := by grind
  rw [hda, hdA] at hf
  have hlq := Rat.mul_pos hl hq
  have h0 := Rat.mul_lt_mul_of_pos_left hf hlq
  have hd : 0 < a+q := by grind
  have hn := Rat.mul_nonneg (Rat.le_of_lt hlq) (div_nonneg a (a+q) (Rat.le_of_lt ha) hd)
  have hap := Rat.mul_pos ha hq
  have h1pos : 0 < 1+a*q := by grind
  have h1le : 1+a*q ≤ 1+A*q := by
    have h := Rat.mul_lt_mul_of_pos_right hA hq
    grind
  have h1 := prod_strict _ _ _ _ hn h0 h1pos h1le
  have h1n := Rat.mul_nonneg hn (Rat.le_of_lt h1pos)
  have hbq := Rat.mul_nonneg hb (Rat.le_of_lt hq)
  have hB : 0 < 1+b*q := by grind
  exact prod_strict _ _ _ _ h1n h1 (Rat.pow_pos hB) (by grind)

theorem R_beta_mono (a b B l q : Rat) (ha : 0 < a) (hb : 0 ≤ b) (hB : b ≤ B)
    (hl : 0 < l) (hq : 0 ≤ q) : R a b l q ≤ R a B l q := by
  unfold R
  have hd : 0 < a+q := by grind
  have hla := Rat.mul_pos hl ha
  have hqf := div_nonneg q (a+q) hq hd
  have h1n := Rat.mul_nonneg (Rat.le_of_lt hla) hqf
  have haq := Rat.mul_nonneg (Rat.le_of_lt ha) hq
  have h2n : 0 ≤ 1+a*q := by grind
  have hp := Rat.mul_nonneg h1n h2n
  have hbq := Rat.mul_nonneg hb hq
  have hbn : 0 ≤ 1+b*q := by grind
  have hble : 1+b*q ≤ 1+B*q := by
    have h := Rat.mul_le_mul_of_nonneg_right hB hq
    grind
  exact Rat.mul_le_mul_of_nonneg_left (sq_mono _ _ hbn hble) hp

theorem R_lambda_mono (a b l L q : Rat) (ha : 0 < a) (hb : 0 ≤ b)
    (hl : 0 ≤ l) (hL : l ≤ L) (hq : 0 ≤ q) : R a b l q ≤ R a b L q := by
  unfold R
  have hd : 0 < a+q := by grind
  have hla := Rat.mul_nonneg hl (Rat.le_of_lt ha)
  have hLA := Rat.mul_le_mul_of_nonneg_right hL (Rat.le_of_lt ha)
  have hf := div_nonneg q (a+q) hq hd
  have h0 := Rat.mul_le_mul_of_nonneg_right hLA hf
  have h0n := Rat.mul_nonneg hla hf
  have haq := Rat.mul_nonneg (Rat.le_of_lt ha) hq
  have han : 0 ≤ 1+a*q := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right h0 han
  have hbq := Rat.mul_nonneg hb hq
  have hbn : 0 ≤ 1+b*q := by grind
  exact Rat.mul_le_mul_of_nonneg_right h1 (Rat.pow_nonneg hbn)

-- Exact dyadics, cross-multiplied as integers (no native evaluation).
-- For every i=0..14, D is divisible by (2*i+1)*p^(2*i+1)
-- for p=5,239. Check this finite prerequisite independently.
def D : Nat := 5^29 * 239^29 * (List.range 15).foldl (fun a i => a*(2*i+1)) 1

def termDen (p i : Nat) : Nat := p^(2*i+1)*(2*i+1)

def scaledAtan (p : Nat) : Int := (List.range 14).foldl (fun s i =>
  s + (if i % 2 = 0 then 1 else -1) * ((D / termDen p i : Nat) : Int)) 0

def scaledTail (p : Nat) : Int := (D / termDen p 14 : Nat)
def machinL : Int := 16*scaledAtan 5-4*(scaledAtan 239+scaledTail 239)
def machinU : Int := 16*(scaledAtan 5+scaledTail 5)-4*scaledAtan 239

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem machin_divisibility : (List.range 15).all (fun i =>
    D % termDen 5 i == 0 && D % termDen 239 i == 0) = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem pi_constants : (884279719003555 : Int)*(D : Int) < machinL*281474976710656 ∧
    machinL ≤ machinU ∧ machinU*2251799813685248 < 7074237752028441*(D : Int) := by decide

-- The sine/cosine remainder bounds at x <= 1571/1000; dyadics are
-- the exact stored C++ binary64 numbers, not rounded decimal strings.
theorem trig_constants :
    (1571 : Nat)^22 * 1298074214633706907132624082305024 <
      1298074214633707 * 1000^22 * 25852016738884976640000 ∧
    (1571 : Nat)^22 * 20282409603651670423947251286016 <
      2028240960365167 * 1000^22 * 1124000727777607680000 ∧
    (7074237752028441 : Nat)*1000 < 3142*2251799813685248 := by decide

theorem gauss_constants :
    12*(1300077228592327 : Nat)^2 < 4503599627370496^2 ∧
    (18014398509481984 : Nat)^2 < 12*5200308914369309^2 := by decide

theorem exact_final_numerator : (576449211610346393 : Nat) < 2^59 := by decide

#print axioms R_factor
#print axioms prod_mono
#print axioms div_nonneg
#print axioms sq_mono
#print axioms R_alpha_strict
#print axioms R_beta_mono
#print axioms R_lambda_mono
#print axioms machin_divisibility
#print axioms pi_constants
#print axioms trig_constants
#print axioms gauss_constants
#print axioms exact_final_numerator
-- Exact link from the sine-interpolation substitutions to the cleared
-- rational threshold. A,B,C,D,T denote sin(a),sin(b),sin(a+c),
-- sin(b+c),sin(r), respectively. No division or transcendental axiom.
theorem interpolation_cross (A B C S T a b l q : Rat)
    (ha : a*C = B) (hb : b*A = S) (hl : l*C*T^2 = B^3) :
    (l*a*q*(1+a*q)*(1+b*q)^2)*(A^2*C^2*T^2*(B+C*q)) =
    (q*B^4*(C+B*q)*(A+S*q)^2)*(a+q) := by
  have h1 : A+S*q = A*(1+b*q) := by grind
  have h2 : C+B*q = C*(1+a*q) := by grind
  have h3 : B+C*q = C*(a+q) := by grind
  have h4 : l*a*C^2*T^2 = B^4 := by
    calc
      l*a*C^2*T^2 = (l*C*T^2)*(a*C) := by grind
      _ = B^4 := by rw [hl, ha]; grind
  rw [h1,h2,h3]
  calc
    _ = (l*a*C^2*T^2)*(q*(1+a*q)*(1+b*q)^2*A^2*C*(a+q)) := by grind
    _ = _ := by rw [h4]; grind

theorem R_cross (a b l q : Rat) (ha : 0 < a) (hq : 0 ≤ q) :
    R a b l q * (a+q) = l*a*q*(1+a*q)*(1+b*q)^2 := by
  have hd : a+q ≠ 0 := by grind
  unfold R
  calc
    _ = l*a*(q/(a+q)*(a+q))*(1+a*q)*(1+b*q)^2 := by grind
    _ = _ := by rw [Rat.div_mul_cancel hd]

theorem R_threshold (a b l q : Rat) (ha : 0 < a) (hq : 0 ≤ q) :
    R a b l q < 1 ↔ l*a*q*(1+a*q)*(1+b*q)^2 < a+q := by
  have hd : 0 < a+q := by grind
  have h := Rat.mul_lt_mul_right (a := R a b l q) (b := 1) hd
  rw [R_cross a b l q ha hq] at h
  simpa using h.symm

-- A zero-constant truncated jet x=x1*t+x2*t^2+x3*t^3+x4*t^4.
-- Formal coefficient extraction, independently of numerical derivative code.
structure Jet where
  c0 : Rat
  c1 : Rat
  c2 : Rat
  c3 : Rat
  c4 : Rat

def mulJ (x y : Jet) : Jet :=
  ⟨x.c0*y.c0,
   x.c0*y.c1+x.c1*y.c0,
   x.c0*y.c2+x.c1*y.c1+x.c2*y.c0,
   x.c0*y.c3+x.c1*y.c2+x.c2*y.c1+x.c3*y.c0,
   x.c0*y.c4+x.c1*y.c3+x.c2*y.c2+x.c3*y.c1+x.c4*y.c0⟩

def addJ (x y : Jet) : Jet :=
  ⟨x.c0+y.c0,x.c1+y.c1,x.c2+y.c2,x.c3+y.c3,x.c4+y.c4⟩

def scaleJ (a : Rat) (x : Jet) : Jet := ⟨a*x.c0,a*x.c1,a*x.c2,a*x.c3,a*x.c4⟩

def composeJ (l1 l2 l3 l4 : Rat) (x : Jet) : Jet :=
  let x2 := mulJ x x
  let x3 := mulJ x2 x
  let x4 := mulJ x3 x
  addJ (addJ (scaleJ l1 x) (scaleJ l2 x2)) (addJ (scaleJ l3 x3) (scaleJ l4 x4))

theorem jet_comp (l1 l2 l3 l4 x1 x2 x3 x4 : Rat) :
    let y := composeJ l1 l2 l3 l4 ⟨0,x1,x2,x3,x4⟩
    y.c1 = l1*x1 ∧
    y.c2 = l1*x2+l2*x1^2 ∧
    y.c3 = l1*x3+2*l2*x1*x2+l3*x1^3 ∧
    y.c4 = l1*x4+l2*(2*x1*x3+x2^2)+3*l3*x1^2*x2+l4*x1^4 := by
  dsimp [composeJ, addJ, scaleJ, mulJ]
  constructor <;> try grind

theorem jet_density (g0 g1 g2 e0 e1 e2 e3 e4 : Rat) :
    let y := mulJ ⟨g0,g1,g2,0,0⟩ ⟨e0,e1,e2,e3,e4⟩
    y.c2 = g0*e2+g1*e1+g2*e0 ∧ y.c4 = g0*e4+g1*e3+g2*e2 := by
  dsimp [mulJ]
  constructor <;> grind

theorem gauss_moment_exact : (180 : Nat)*(144-80) = 80*144 := by decide

theorem local_replay_numerator : (576449207173528915 : Nat) < 2^59 := by decide

#print axioms interpolation_cross
#print axioms R_cross
#print axioms R_threshold
#print axioms jet_comp
#print axioms jet_density
#print axioms gauss_moment_exact
#print axioms local_replay_numerator
end Pentagram103
