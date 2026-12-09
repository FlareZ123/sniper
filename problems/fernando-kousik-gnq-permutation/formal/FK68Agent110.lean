import Lean

/-! Independent algebraic proof of Fernando--Kousik Q6.8, degree four.
The typeclass Field is Lean.Grind.Field, not a bespoke collection of axioms.
The hypothesis x^256 = x is the defining Frobenius identity of F_256.
No finite field enumeration or native_decide is used. -/
namespace FK68Agent110
open Lean.Grind
variable {F : Type} [Field F] [IsCharP F 2]

def B (x : F) : F := x + x^4
def T (x : F) : F := x + x^4 + x^16 + x^64
def f (x : F) : F := x^32 + (T x)^2 * (1 + (B x)^9)

theorem source_formula (x t : F) :
  let b := x + x^4
  let c := x + x^4 + x^16
  x*c + b^4*c + b^5 + b*c + t^2 + x^4*b + x^2*b*t^2 + b*c^2*t^2 =
    x^32 + t^2*(1+b^9) := by
  dsimp
  grind

-- Sum over the four translates by the roots of a^4=a.  The symbol Z
-- lives in a field containing a root of Z^4+Z=x; the shift variables
-- are independent until the exact defining exponent is substituted.
def digitProd (Z A B C D : F) : F := Z*(Z+B)*(Z+A)^2*(Z+C)^2*(Z+D)^2

theorem digit_sum (Z w A B C D : F) (hw : w^2+w=1) :
    digitProd Z A B C D + digitProd (Z+1) A B C D +
      digitProd (Z+w) A B C D + digitProd (Z+w+1) A B C D =
    (Z^4+Z)*B + A^2+C^2+D^2 + B*(A^2*C^2+A^2*D^2+C^2*D^2) := by
  unfold digitProd
  grind

theorem exponent_reduction (x t : F) :
    let A := x
    let B := x+x^4
    let C := x+x^4+x^16
    let D := t+x
    x*B + A^2+C^2+D^2 + B*(A^2*C^2+A^2*D^2+C^2*D^2) =
      x^32+t^2*(1+B^9) := by
  dsimp
  grind

theorem trace_B (x : F) : T x = B x + (B x)^16 := by
  unfold T B
  grind

theorem trace_fixed (x : F) (hx : x^256 = x) : (T x)^4 = T x := by
  unfold T
  grind

theorem induced (x : F) (ht : (T x)^4 = T x) :
    B (f x) = (B x)^32 + (T x)^2 * ((B x)^9 + (B x)^36) := by
  simp only [B, f]
  grind

theorem reduced_q68 (x t u : F) (ht : t^4 = t) (hz : x = t*u)
    (hu : u^16 = u+1) :
    x^32 + t^2*(x^9+x^36) = t^2*(u+u^4+1)*(u^2+(u+u^4+1)*u+1) := by
  grind

-- The degree-four quotient formulas, for the normalized input u.
theorem normalized_output (u c a t y : F)
    (hu : u^16 = u+1) (hc : c = u+u^4) (ha : a=c+1)
    (ht : t^4=t) (hy : y=t^2*a*(u^2+a*u+1)) :
    c^4+c=1 ∧ y^16+y=t^2*(c^2+c) ∧ y^4+y=t^2*(u^2+u+1) := by
  constructor
  · grind
  constructor
  · have hc4 : c^4=c+1 := by grind
    have hc16 : c^16=c := by grind
    have ha16 : a^16=a := by grind
    have ht16 : t^16=t := by grind
    have hpow : y^16 = t^2*a*((u+1)^2+a*(u+1)+1) := by
      rw [hy]
      calc
        (t^2*a*(u^2+a*u+1))^16 = (t^16)^2*a^16*((u^16)^2+a^16*u^16+1) := by grind
        _ = _ := by rw [ht16, ha16, hu]
    rw [hpow, hy, ha]
    clear hpow hy ha hu hc hc4 hc16 ha16 ht16 ht
    grind
  · have hc4 : c^4=c+1 := by grind
    have ha4 : a^4=c := by grind
    have hu4 : u^4=u+c := by grind
    have hpow : y^4=t^2*c*((u+c)^2+c*(u+c)+1) := by
      rw [hy]
      calc
        (t^2*a*(u^2+a*u+1))^4 = (t^4)^2*a^4*((u^4)^2+a^4*u^4+1) := by grind
        _ = _ := by rw [ht, ha4, hu4]
    rw [hpow, hy, ha]
    clear hpow hy ha hu hc hc4 ha4 hu4 ht
    grind

theorem r_root (c : F) (hc : c^4+c=1) : (c^2+c)^2+(c^2+c)=1 := by grind

theorem r_nonzero (r : F) (hr : r^2+r=1) : r ≠ 0 := by grind

theorem reconstruct (u c a t y r d v : F)
    (hc : c=u+u^4) (ha : a=c+1) (hr : r=c^2+c)
    (hy : y=t^2*a*(u^2+a*u+1))
    (ht : t ≠ 0) (hnr : r ≠ 0)
    (hd : t^2*r*d=t^2*(u^2+u+1))
    (hv : t^2*r*v=y) :
    u^2+u+1=r*d ∧ c=r^2*d^2+r*d ∧ v=u+(c+1)*d := by
  have hdu : u^2+u+1=r*d := by grind
  have hcd : c=r^2*d^2+r*d := by grind
  have hvu : v=u+(c+1)*d := by grind
  exact ⟨hdu,hcd,hvu⟩

-- If the output is fixed, two distinct candidate r values cannot coexist.
theorem unique_normalized (u u' c c' r r' d v : F)
    (hr : r^2+r=1) (hr' : r'^2+r'=1) (hd : d^4+d=1)
    (hu : u^2+u+1=r*d) (hu' : u'^2+u'+1=r'*d)
    (hc : c=r^2*d^2+r*d) (hc' : c'=r'^2*d^2+r'*d)
    (hv : v=u+(c+1)*d) (hv' : v=u'+(c'+1)*d) : r=r' ∧ u=u' := by
  have hrr : r=r' := by
    by_cases hn : r = r'
    · exact hn
    exfalso
    have hprod : (r+r')*(r+r'+1)=0 := by grind
    have hsum : r+r'=1 := by grind
    have hcs : c+c'=d^2+d := by grind
    have hus : u+u'=d^3+d^2 := by grind
    have hcon : d^6+d^4+d^3+d^2=d := by grind
    grind
  exact ⟨hrr, by grind⟩

def Q (z : F) : F := z^32 + (z+z^16)^2*(z^9+z^36)

theorem pow32_injective (x y : F) (h : x^32=y^32) : x=y := by
  have hz : (x+y)^32=0 := by grind
  grind

theorem normalized_exists (z : F) (ht : (z+z^16)^4=z+z^16)
    (hn : z+z^16 ≠ 0) :
    ∃ (u c r : F), z=(z+z^16)*u ∧ c=u+u^4 ∧ r=c^2+c ∧
      r^2+r=1 ∧ Q z=(z+z^16)^2*(c+1)*(u^2+(c+1)*u+1) ∧
      (Q z)^16+Q z=(z+z^16)^2*r ∧ (Q z)^4+Q z=(z+z^16)^2*(u^2+u+1) := by
  let t := z+z^16
  change t^4=t at ht
  change t ≠ 0 at hn
  let u := z/t
  have hz : z=t*u := by
    dsimp [u]
    grind
  have ht16 : t^16=t := by grind
  have heq : z^16=t*u^16 := by
    rw [hz]
    grind
  have hu : u^16=u+1 := by
    have htz : t=z+z^16 := rfl
    grind
  let c := u+u^4
  let r := c^2+c
  have hq : Q z=t^2*(c+1)*(u^2+(c+1)*u+1) := by
    unfold Q
    exact reduced_q68 z t u ht hz hu
  have hf := normalized_output u c (c+1) t (Q z) hu rfl rfl ht hq
  exact ⟨u,c,r,hz,rfl,rfl,r_root c hf.1,hq,hf.2.1,hf.2.2⟩

private theorem q_zero (z : F) (h : z+z^16=0) : Q z=z^32 := by
  unfold Q
  rw [h]
  grind

private theorem q_zero_trace (z : F) (h : z+z^16=0) : (z^32)^16+z^32=0 := by
  have he : (z^32)^16+z^32=(z+z^16)^32 := by grind
  rw [he,h]
  grind

private theorem mul_sq_ne (a b : F) (ha : a ≠ 0) (hb : b ≠ 0) : a^2*b ≠ 0 := by grind
private theorem div_cancel (s y : F) (hs : s ≠ 0) : s*(y/s)=y := by grind
private theorem trace_prod_fixed (t r : F) (ht : t^4=t) (hr : r^2+r=1) : (t^2*r)^4=t^2*r := by grind
private theorem trace_d (s y d : F) (hs : s=y^16+y) (hs4 : s^4=s)
    (hsn : s ≠ 0) (hd : s*d=y^4+y) : d^4+d=1 := by
  have hh : (s*d)^4=(y^4+y)^4 := congrArg (fun w : F => w^4) hd
  grind
private theorem cancel_sq (t t' r : F) (hr : r ≠ 0) (h : t^2*r=t'^2*r) : t=t' := by grind

theorem quotient_injective (z z' : F)
    (ht : (z+z^16)^4=z+z^16) (ht' : (z'+z'^16)^4=z'+z'^16)
    (hy : Q z=Q z') : z=z' := by
  let t := z+z^16
  let t' := z'+z'^16
  let y := Q z
  have ht0 : t^4=t := ht
  have ht0' : t'^4=t' := ht'
  have htz : t=z+z^16 := rfl
  have htz' : t'=z'+z'^16 := rfl
  have hyy : y=Q z' := hy
  by_cases hn : t=0
  · have hq : y=z^32 := q_zero z hn
    have hs : y^16+y=0 := by rw [hq]; exact q_zero_trace z hn
    by_cases hn' : t'=0
    · have hq' : y=z'^32 := hyy.trans (q_zero z' hn')
      exact pow32_injective z z' (hq.symm.trans hq')
    · obtain ⟨u',c',r',hz',hc',hr',hroot',hQ',hS',hD'⟩ := normalized_exists z' ht' hn'
      rw [← hyy, ← htz', hs] at hS'
      exact False.elim (mul_sq_ne t' r' hn' (r_nonzero r' hroot') hS'.symm)
  · obtain ⟨u,c,r,hz,hc,hr,hroot,hQ,hS,hD⟩ := normalized_exists z ht hn
    have hrn := r_nonzero r hroot
    change y^16+y=t^2*r at hS
    change y^4+y=t^2*(u^2+u+1) at hD
    change y=t^2*(c+1)*(u^2+(c+1)*u+1) at hQ
    change z=t*u at hz
    by_cases hn' : t'=0
    · have hq' : y=z'^32 := hyy.trans (q_zero z' hn')
      have hs : y^16+y=0 := by rw [hq']; exact q_zero_trace z' hn'
      rw [hs] at hS
      exact False.elim (mul_sq_ne t r hn hrn hS.symm)
    · obtain ⟨u',c',r',hz',hc',hr',hroot',hQ',hS',hD'⟩ := normalized_exists z' ht' hn'
      rw [← hyy, ← htz'] at hQ' hS' hD'
      change z'=t'*u' at hz'
      have hrn' := r_nonzero r' hroot'
      let s := y^16+y
      have hs : s=t^2*r := hS
      have hs' : s=t'^2*r' := hS'
      have hsn : s ≠ 0 := by rw [hs]; exact mul_sq_ne t r hn hrn
      let d := (y^4+y)/s
      let v := y/s
      have hsd : s*d=y^4+y := div_cancel s (y^4+y) hsn
      have hsv : s*v=y := div_cancel s y hsn
      have hs4 : s^4=s := by rw [hs]; exact trace_prod_fixed t r ht0 hroot
      have hd : d^4+d=1 := trace_d s y d rfl hs4 hsn hsd
      have hdu : t^2*r*d=t^2*(u^2+u+1) := by rw [← hs, hsd, hD]
      have hvu : t^2*r*v=y := by rw [← hs, hsv]
      have hdu' : t'^2*r'*d=t'^2*(u'^2+u'+1) := by rw [← hs', hsd, hD']
      have hvu' : t'^2*r'*v=y := by rw [← hs', hsv]
      obtain ⟨hU,hC,hV⟩ := reconstruct u c (c+1) t y r d v hc rfl hr hQ hn hrn hdu hvu
      obtain ⟨hU',hC',hV'⟩ := reconstruct u' c' (c'+1) t' y r' d v hc' rfl hr' hQ' hn' hrn' hdu' hvu'
      obtain ⟨hR,hUU⟩ := unique_normalized u u' c c' r r' d v hroot hroot' hd hU hU' hC hC' hV hV'
      rw [← hR] at hs'
      have htt : t=t' := cancel_sq t t' r hrn (hs.symm.trans hs')
      rw [hz,hz',htt,hUU]

-- Whole degree-four reduced polynomial theorem over a characteristic-two
-- field with the Frobenius identity of F_256 (no arbitrary finite table).
theorem degree_four_injective (hF : ∀ x : F, x^256=x) (x x' : F)
    (h : f x=f x') : x=x' := by
  have ht := trace_fixed x (hF x)
  have ht' := trace_fixed x' (hF x')
  have hb := congrArg B h
  rw [induced x ht, induced x' ht'] at hb
  rw [trace_B x, trace_B x'] at hb
  change Q (B x)=Q (B x') at hb
  rw [trace_B x] at ht
  rw [trace_B x'] at ht'
  have hB := quotient_injective (B x) (B x') ht ht' hb
  have hT : T x=T x' := by rw [trace_B x, trace_B x', hB]
  unfold f at h
  rw [hB,hT] at h
  have hpow : x^32=x'^32 := by grind
  exact pow32_injective x x' hpow

#print axioms source_formula
#print axioms digit_sum
#print axioms exponent_reduction
#print axioms trace_B
#print axioms trace_fixed
#print axioms induced
#print axioms reduced_q68
#print axioms normalized_output
#print axioms r_root
#print axioms r_nonzero
#print axioms reconstruct
#print axioms unique_normalized
#print axioms pow32_injective
#print axioms normalized_exists
#print axioms quotient_injective
#print axioms degree_four_injective
end FK68Agent110
