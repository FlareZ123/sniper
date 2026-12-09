import Std
open Lean.Grind
namespace FK63Mom96
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
set_option maxRecDepth 10000
section Algebra
variable {F : Type} [Field F] [IsCharP F 2]

def B (p r : F) : F := r+(r+1)/(p+1)+p/(r+1)
def t (p r : F) : F := B p r+B (p+1) (r+1)
def L (a b : F) : F := a^2*b+a*b^3+b+a*b+b^2+a*b^2
def D (a b : F) : F := (1+a^2*b)*(1+a⁻¹*b^2)

theorem mul_ne (x y : F) (hx:x≠0) (hy:y≠0) : x*y≠0 := by grind

theorem cancel_right {x y d : F} (hd : d≠0) (h : x*d=y*d) : x=y := by
  have h' := congrArg (fun z => z*d⁻¹) h
  simpa [Semiring.mul_assoc, Field.mul_inv_cancel hd, Semiring.mul_one] using h'

theorem trace_factor (p r : F) (hp : p≠0) (hr : r≠0) (hp1 : p+1≠0) (hr1 : r+1≠0) :
    t p r * (p*r*(p+1)*(r+1)) = (p+r^2)*(p^2+r+1) := by
  unfold t B; grind

theorem zero_factor (p r : F) (hp1 : p+1≠0) (hr1 : r+1≠0) :
    p^2+r+1=0 ↔ (p/(p+1))^2*(r/(r+1))=1 := by
  constructor <;> intro h <;> grind

theorem B_clear (a b : F) (ha : a+1≠0) (hb : b+1≠0) :
    B (a/(a+1)) (b/(b+1)) * ((a+1)*(b+1)) = (b+a+1)*(a+1)+a*(b+1)^2 := by
  have ha1 : a/(a+1)+1=(a+1)⁻¹ := by grind
  have hb1 : b/(b+1)+1=(b+1)⁻¹ := by grind
  unfold B
  rw [ha1,hb1]
  grind

theorem t_clear (a b : F) (ha : a≠0) (hb : b≠0) (ha1 : a+1≠0) (hb1 : b+1≠0) :
    t (a/(a+1)) (b/(b+1)) * (a*b*(a+1)*(b+1))=(1+a^2*b)*(a+b^2) := by
  let p:=a/(a+1)
  let r:=b/(b+1)
  have hp0 : p≠0 := by dsimp [p]; grind
  have hr0 : r≠0 := by dsimp [r]; grind
  have hp1 : p+1=(a+1)⁻¹ := by dsimp [p]; grind
  have hr1 : r+1=(b+1)⁻¹ := by dsimp [r]; grind
  have hp1n : p+1≠0 := by grind
  have hr1n : r+1≠0 := by grind
  have ht := trace_factor p r hp0 hr0 hp1n hr1n
  have hpa : p*(a+1)=a := by dsimp [p]; grind
  have hra : r*(b+1)=b := by dsimp [r]; grind
  have hpa1 : (p+1)*(a+1)=1 := by rw [hp1]; grind
  have hra1 : (r+1)*(b+1)=1 := by rw [hr1]; grind
  have hfac1 : (p+r^2)*(a+1)*(b+1)^2=a+b^2 := by grind
  have hfac2 : (p^2+r+1)*(a+1)^2*(b+1)=1+a^2*b := by grind
  calc
    _ = t p r*(p*r*(p+1)*(r+1))*((a+1)^3*(b+1)^3) := by grind
    _ = ((p+r^2)*(p^2+r+1))*((a+1)^3*(b+1)^3) := by rw [ht]
    _ = ((p+r^2)*(a+1)*(b+1)^2)*((p^2+r+1)*(a+1)^2*(b+1)) := by grind
    _ = _ := by rw [hfac1,hfac2]; grind

theorem numerator (a b : F) : b*((b+a+1)*(a+1)+a*(b+1)^2)=L a b := by
  unfold L; grind

theorem normalized (a b : F) (ha : a≠0) (hb : b≠0) (ha1 : a+1≠0) (hb1 : b+1≠0)
    (h1 : 1+a^2*b≠0) (h2 : a+b^2≠0) :
    B (a/(a+1)) (b/(b+1)) / t (a/(a+1)) (b/(b+1)) = L a b / D a b := by
  let p := a/(a+1)
  let r := b/(b+1)
  have ht := t_clear a b ha hb ha1 hb1
  have hB := B_clear a b ha1 hb1
  have hn := numerator a b
  have haInv : a*a⁻¹=1 := Field.mul_inv_cancel ha
  have hax : (1+a⁻¹*b^2)*a=a+b^2 := by
    clear ht hB hn
    calc
      _ = a+(a*a⁻¹)*b^2 := by grind
      _ = _ := by rw [haInv, Semiring.one_mul]
  have hDen : D a b*a=(1+a^2*b)*(a+b^2) := by
    unfold D
    rw [Semiring.mul_assoc, hax]
  have hprod := mul_ne (1+a^2*b) (a+b^2) h1 h2
  have hD : D a b≠0 := by
    intro H
    rw [H, Semiring.zero_mul] at hDen
    exact hprod hDen.symm
  have htn : t p r≠0 := by
    intro H
    dsimp [p,r] at H
    rw [H, Semiring.zero_mul] at ht
    exact hprod ht.symm
  
  have hc : B p r * D a b * (a*b*(a+1)*(b+1)) = L a b * t p r * (a*b*(a+1)*(b+1)) := by
    change B p r * D a b * (a*b*(a+1)*(b+1)) = L a b * t p r * (a*b*(a+1)*(b+1))
    calc
      _ = (b*(B p r*((a+1)*(b+1))))*(D a b*a) := by grind
      _ = L a b*((1+a^2*b)*(a+b^2)) := by dsimp [p,r]; rw [hB,hn,hDen]
      _ = _ := by dsimp [p,r]; rw [←ht]; grind
  have hh : a*b*(a+1)*(b+1) ≠ 0 := mul_ne _ _ (mul_ne _ _ (mul_ne _ _ ha hb) ha1) hb1
  have hcross : B p r * D a b = L a b * t p r := cancel_right hh hc
  have H := congrArg (fun z => z*(t p r)⁻¹*(D a b)⁻¹) hcross
  change B p r/t p r = L a b/D a b
  rw [Field.div_eq_mul_inv,Field.div_eq_mul_inv]
  calc
    _ = (B p r * D a b)*(t p r)⁻¹*(D a b)⁻¹ := by
      calc
        _ = (B p r * (t p r)⁻¹)*(D a b*(D a b)⁻¹) := by rw [Field.mul_inv_cancel hD,Semiring.mul_one]
        _ = _ := by clear ht hB hn hDen hc hcross H; grind
    _ = (L a b*t p r)*(t p r)⁻¹*(D a b)⁻¹ := H
    _ = _ := by rw [Semiring.mul_assoc (L a b) (t p r) (t p r)⁻¹,Field.mul_inv_cancel htn,Semiring.mul_one]

end Algebra
#print axioms trace_factor
#print axioms zero_factor
#print axioms B_clear
#print axioms t_clear
#print axioms numerator
#print axioms normalized

section Digits

def delta (l d v : Int) : Int :=
  if l ≤ 2 then -1 else if l ≤ 4 then -2 else if 1-2*(d/5)-v ≥ 0 then -2 else -3

theorem delta_cases (l d v : Int) : delta l d v = -1 ∨ delta l d v = -2 ∨ delta l d v = -3 := by
  unfold delta
  split <;> try (first | exact Or.inl rfl | split <;> try (exact Or.inr (Or.inl rfl)) | skip)
  all_goals split <;> decide

theorem large_digits (q u v l n : Int)
    (hq : 256≤q) (hd1 : -40≤u-2*v) (hd2 : u-2*v≤0)
    (hv1 : 6≤v) (hv2 : v≤24) (hl1 : 1≤l) (hl5 : l≤5)
    (hn : 5*n=u-2*v+l*(q+2)) :
    let de := delta l (u-2*v) v
    let T := n+de
    let U := -2*n+l-v-de*q
    0≤T ∧ T<q ∧ 0≤U ∧ U<q := by
  have hcase : l=1 ∨ l=2 ∨ l=3 ∨ l=4 ∨ l=5 := by omega
  rcases hcase with h|h|h|h|h
  · subst l; simp [delta] at *; omega
  · subst l; simp [delta] at *; omega
  · subst l; simp [delta] at *; omega
  · subst l; simp [delta] at *; omega
  · subst l
    dsimp [delta]
    by_cases h : v ≤ 1 - 2 * ((u - 2 * v) / 5)
    · simp [h]; omega
    · simp [h]; omega

theorem modular_n (q u v l n : Int) (hq : q%16=0)
    (hl1 : 1≤l) (hl5 : l≤5) (hn : 5*n=u-2*v+l*(q+2)) :
    n%16=((u-2*v+2*l)*13)%16 := by
  have hcase : l=1 ∨ l=2 ∨ l=3 ∨ l=4 ∨ l=5 := by omega
  rcases hcase with h|h|h|h|h <;> subst l <;> omega

theorem modular_digits (q u v l n : Int) (hq : q%16=0)
    (hl1 : 1≤l) (hl5 : l≤5) (hn : 5*n=u-2*v+l*(q+2)) :
    let de := delta l (u-2*v) v
    let n0 := ((u-2*v+2*l)*13)%16
    (n+de+1)%16=(n0+de+1)%16 ∧
      (-2*n+l-v-de*q)%16=(-2*n0+l-v)%16 := by
  have hm := modular_n q u v l n hq hl1 hl5 hn
  dsimp
  rcases delta_cases l (u-2*v) v with h|h|h <;> rw [h] <;> omega

-- This certificate uses a signed Laurent support, with cancellation modulo 2.
-- L' is x^2*y*L(y,x^-1).
abbrev Exp := Int × Int
def base : List Exp := [(2,1),(1,3),(0,1),(1,1),(0,2),(1,2)]
def baseQ : List Exp := base.map fun p => (2-p.2,1+p.1)
-- Encode x^(u+b)*y^v at bit (u+b)+32*v. For a+b<=8,
-- the shifted x exponent is 0..16, v is 0..24, so no carries alias.
def baseBits : List Nat := base.map fun p => p.1.toNat+32*p.2.toNat
def baseQBits : List Nat := baseQ.map fun p => (p.1+1).toNat+32*p.2.toNat
def mulBits (bits : Nat) (shifts : List Nat) : Nat :=
  shifts.foldl (fun r d => Nat.xor r (Nat.shiftLeft bits d)) 0
def powBits (shifts : List Nat) (bits : Nat) : Nat → Nat
  | 0 => bits
  | n+1 => mulBits (powBits shifts bits n) shifts
def encode (a b : Nat) : Nat := powBits baseQBits (powBits baseBits 1 a) b
def support (a b : Nat) : List Exp :=
  let bits := encode a b
  (List.range 25).flatMap (fun v => (List.range 17).filterMap (fun u =>
    if bits.testBit (u+32*v) then some ((Int.ofNat u)-(Int.ofNat b), Int.ofNat v) else none))
def coeff (s : Nat) (j : Int) : Bool :=
  if s=6 then j%8==1 || j%8==2 else decide (1≤j%16 ∧ j%16≤8)

def ell (res d : Int) : Int :=
  let inv := if res=1 then 2 else if res=2 then 4 else 1
  1+((-d*inv-1)%5)
def stableHit (s : Nat) (res : Int) (p : Exp) : Bool :=
  let d := p.1-2*p.2
  let l := ell res d
  let n0 := ((d+2*l)*13)%16
  let de := delta l d p.2
  coeff s (n0+de+1) && coeff s (-2*n0+l-p.2)
def finiteHit (s : Nat) (q inv : Int) (p : Exp) : Bool :=
  let t := (-(p.1+p.2*q)*inv)%(q*q+1)
  coeff s (t/q+1) && coeff s (t%q)

theorem ell_correct (res d : Int) (hr : res=1 ∨ res=2 ∨ res=4) :
    1≤ell res d ∧ ell res d≤5 ∧ (d+ell res d*(res+2))%5=0 := by
  rcases hr with h|h|h <;> subst res <;> simp [ell] <;> omega

theorem residue_0_certificate :
    (support 3 3).length=80 ∧ (support 3 3).countP (stableHit 6 1)=3 ∧
    (support 3 3).countP (finiteHit 6 16 100)%2=1 := by decide

theorem residue_1_certificate :
    (support 7 1).length=114 ∧ (support 7 1).countP (stableHit 8 2)=23 ∧
    (support 7 1).countP (finiteHit 8 32 814)%2=1 := by decide

theorem residue_2_certificate :
    (support 5 3).length=114 ∧ (support 5 3).countP (stableHit 8 4)=25 ∧
    (support 5 3).countP (finiteHit 8 64 807)%2=1 := by decide

theorem finite_inverses :
    (18*100)%257=1 ∧ (34*814)%1025=1 ∧ (66*807)%4097=1 := by decide

theorem support_bounds :
    (support 3 3 ++ support 7 1 ++ support 5 3).all
      (fun p => decide (-40 ≤ p.1-2*p.2 ∧ p.1-2*p.2 ≤ 0 ∧ 6 ≤ p.2 ∧ p.2 ≤ 24))=true := by decide

end Digits
#print axioms large_digits
#print axioms modular_n
#print axioms modular_digits
#print axioms ell_correct
#print axioms residue_0_certificate
#print axioms residue_1_certificate
#print axioms residue_2_certificate
#print axioms finite_inverses
#print axioms support_bounds
end FK63Mom96
