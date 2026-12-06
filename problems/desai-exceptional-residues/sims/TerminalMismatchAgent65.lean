import Lean
import Std

/-! Agent65: Runge-type bounded auxiliary-integer reduction and kernel-checked
    modular certificates for terminal Krawtchouk mismatched parity, v=4,5.
    All arithmetic hypotheses are explicit. No native_decide or custom axioms. -/
namespace TerminalMismatch65

set_option maxRecDepth 10000
set_option maxHeartbeats 0

/-- Coefficients in ascending degree order. -/
def ev : List Int → Int → Int
  | [], _ => 0
  | c::cs, x => c+x*ev cs x

def padd : List Int → List Int → List Int
  | [], q => q
  | p, [] => p
  | c::cs, d::ds => (c+d)::padd cs ds

def scale (c : Int) (p : List Int) : List Int := p.map (c*·)

def pmul : List Int → List Int → List Int
  | [], _ => []
  | c::cs, q => padd (scale c q) (0::pmul cs q)

theorem ev_add (p q : List Int) (x : Int) : ev (padd p q) x = ev p x + ev q x := by
  induction p generalizing q with
  | nil => simp [padd,ev]
  | cons c cs ih =>
    cases q with
    | nil => simp [padd,ev]
    | cons d ds => simp [padd,ev,ih]; grind

theorem ev_scale (c : Int) (p : List Int) (x : Int) : ev (scale c p) x = c*ev p x := by
  induction p with
  | nil => simp [scale,ev]
  | cons d ds ih => simp [scale,ev] at *; grind

theorem ev_mul (p q : List Int) (x : Int) : ev (pmul p q) x = ev p x * ev q x := by
  induction p with
  | nil => simp [pmul,ev]
  | cons c cs ih => simp [pmul,ev_add,ev_scale,ev,ih]; grind

theorem ev_mod (p : List Int) (x q : Int) : ev p x % q = ev p (x%q) % q := by
  induction p with
  | nil => rfl
  | cons c cs ih =>
    simp only [ev]
    rw [Int.add_emod,Int.mul_emod,ih]
    have hh := Int.add_emod c (x%q * ev cs (x%q)) q
    rw [Int.mul_emod, Int.emod_emod] at hh
    exact hh.symm

/-- A finite residue certificate excludes every integer, not just a finite range of roots. -/
def modCheck (p : List Int) (q : Nat) : Bool :=
  decide (0<q) && (List.range q).all (fun r => decide (ev p (r:Int) % (q:Int) ≠ 0))

theorem modCheck_sound (p : List Int) (q : Nat) (h : modCheck p q = true) (x : Int) : ev p x ≠ 0 := by
  unfold modCheck at h
  have hh := Bool.and_eq_true_iff.mp h
  have hq : (0:Int)<(q:Int) := by have := of_decide_eq_true hh.1; omega
  let r := (x%(q:Int)).toNat
  have hr : (r:Int)=x%(q:Int) := Int.toNat_of_nonneg (Int.emod_nonneg x (by omega))
  have hlt : r<q := by have := Int.emod_lt_of_pos x hq; omega
  have hc := List.all_eq_true.mp hh.2 r (List.mem_range.mpr hlt)
  have hn : ev p (r:Int) % (q:Int) ≠ 0 := of_decide_eq_true hc
  rw [hr,←ev_mod p x (q:Int)] at hn
  intro hz
  rw [hz] at hn
  exact hn (by simp)

structure Factor where
  cs : List Int
  modulus : Nat
  deriving Repr

structure Certificate where
  p : Int
  scalar : Int
  factors : List Factor
  deriving Repr

/-- Modulus zero is a strict affine sign certificate on m>=100. -/
def checkFactor (f : Factor) : Bool :=
  if f.modulus=0 then
    match f.cs with
    | [c,b] => decide ((0<b ∧ 0<c+100*b) ∨ (b<0 ∧ c+100*b<0))
    | _ => false
  else modCheck f.cs f.modulus

theorem checkFactor_sound (f : Factor) (h : checkFactor f=true) (m : Int) (hm : 100≤m) : ev f.cs m ≠ 0 := by
  unfold checkFactor at h
  split at h
  · cases hcs : f.cs with
    | nil => simp [hcs] at h
    | cons c cs =>
      cases cs with
      | nil => simp [hcs] at h
      | cons b bs =>
        cases bs with
        | nil =>
          simp only [hcs] at h ⊢
          have hh : (0<b ∧ 0<c+100*b) ∨ (b<0 ∧ c+100*b<0) := of_decide_eq_true h
          simp [ev]
          rcases hh with hh|hh
          · have hp := Int.mul_nonneg (show 0≤m-100 by omega) (show 0≤b by omega)
            grind
          · have hp := Int.mul_nonneg (show 0≤m-100 by omega) (show 0≤ -b by omega)
            grind
        | cons d ds => simp [hcs] at h
  · exact modCheck_sound f.cs f.modulus h m

def product (fs : List Factor) : List Int := fs.foldr (fun f r => pmul f.cs r) [1]

def checkCertificate (coeffs : Int → List Int) (c : Certificate) : Bool :=
  decide (c.scalar≠0) && c.factors.all checkFactor && decide (coeffs c.p = scale c.scalar (product c.factors))

theorem ev_product_nonzero (fs : List Factor) (h : fs.all checkFactor=true) (m : Int) (hm : 100≤m) : ev (product fs) m ≠ 0 := by
  induction fs with
  | nil => simp [product,ev]
  | cons f fs ih =>
    have hf := List.all_eq_true.mp h f (by simp)
    have ht : fs.all checkFactor=true := List.all_eq_true.mpr (fun z hz => List.all_eq_true.mp h z (by simp [hz]))
    have h1 := checkFactor_sound f hf m hm
    have h2 := ih ht
    simp only [product,List.foldr_cons,ev_mul] at *
    intro hz
    exact (Int.mul_eq_zero.mp hz).elim h1 h2

theorem checkCertificate_sound (coeffs : Int → List Int) (c : Certificate) (h : checkCertificate coeffs c=true) (m : Int) (hm : 100≤m) : ev (coeffs c.p) m≠0 := by
  unfold checkCertificate at h
  have h1 := Bool.and_eq_true_iff.mp h
  have h2 := Bool.and_eq_true_iff.mp h1.1
  have hs : c.scalar≠0 := of_decide_eq_true h2.1
  have he : coeffs c.p = scale c.scalar (product c.factors) := of_decide_eq_true h1.2
  rw [he,ev_scale]
  intro hz
  exact (Int.mul_eq_zero.mp hz).elim hs (ev_product_nonzero c.factors h2.2 m hm)

-- Resultant quartics after the bounded auxiliary integer is fixed.
def F4 (p : Int) : List Int := [
  -p*(p*p-3152*p+206400),
  -1794*p*p+202656*p+662400,
  351*p*p-64560*p-940608,
  -30*p*p+8160*p+305280,
  p*p-336*p-27072]

def F5 (p : Int) : List Int := [
  -p^3+7232*p*p-1627456*p+2073600,
  -3070*p*p+900000*p+26043520,
  479*p*p-178128*p-18483776,
  -34*p*p+15328*p+3651456,
  p*p-432*p-209344]

-- Reducible special cases for which an entire primitive polynomial lacks a modular obstruction.
def special4 : List Certificate := [
  ⟨-120, 27648, [⟨[-26, 1], 0⟩, ⟨[-4, 1], 0⟩, ⟨[-5, 1], 0⟩, ⟨[-5, 1], 0⟩]⟩,
  ⟨-72, 2304, [⟨[-3, 1], 0⟩, ⟨[-4568, 1838, -187, 1], 19⟩]⟩,
  ⟨-24, -18432, [⟨[-4, 1], 0⟩, ⟨[-2, 1], 0⟩, ⟨[-46, 1, 1], 3⟩]⟩,
  ⟨0, -576, [⟨[-1, 1], 0⟩, ⟨[0, 1], 0⟩, ⟨[1150, -483, 47], 11⟩]⟩,
  ⟨24, -6912, [⟨[-3, 1], 0⟩, ⟨[-2, 1], 0⟩, ⟨[76, -45, 5], 5⟩]⟩,
  ⟨72, -9216, [⟨[-5, 1], 0⟩, ⟨[-4, 1], 0⟩, ⟨[-6, -35, 5], 5⟩]⟩,
  ⟨96, -1728, [⟨[1, 1], 0⟩, ⟨[-4832, 2758, -499, 29], 13⟩]⟩,
  ⟨168, -55296, [⟨[-8, 1], 0⟩, ⟨[-8, 1], 0⟩, ⟨[-14, 1, 1], 5⟩]⟩,
  ⟨240, -1728, [⟨[-9, 1], 0⟩, ⟨[10, 1], 0⟩, ⟨[760, -339, 29], 13⟩]⟩,
  ⟨360, -18432, [⟨[-10, 1], 0⟩, ⟨[-10, 1], 0⟩, ⟨[-156, 55, 1], 11⟩]⟩,
  ⟨504, 2304, [⟨[-13, 1], 0⟩, ⟨[-12, 5], 0⟩, ⟨[1582, -201, 5], 17⟩]⟩,
  ⟨528, 1728, [⟨[-23, 1], 0⟩, ⟨[-15664, 9194, -1181, 43], 13⟩]⟩,
  ⟨744, 55296, [⟨[-2, 1], 0⟩, ⟨[-10664, 2278, -175, 5], 11⟩]⟩]

def special5 : List Certificate := [
  ⟨-744, 51200, [⟨[-12, 1], 0⟩, ⟨[-9160, 3050, -363, 13], 3⟩]⟩,
  ⟨-464, 4800, [⟨[-31, 1], 0⟩, ⟨[-16224, 6550, -913, 43], 19⟩]⟩,
  ⟨-264, -25600, [⟨[-6, 1], 0⟩, ⟨[6212, -1735, 114, 1], 3⟩]⟩,
  ⟨-200, -27648, [⟨[-5, 1], 0⟩, ⟨[-20, 3], 0⟩, ⟨[-226, 21, 1], 13⟩]⟩,
  ⟨-104, -153600, [⟨[-6, 1], 0⟩, ⟨[-4, 1], 0⟩, ⟨[-68, -1, 1], 5⟩]⟩,
  ⟨-24, -6400, [⟨[-3, 1], 0⟩, ⟨[2360, 926, -417, 31], 3⟩]⟩,
  ⟨16, -43200, [⟨[-2, 1], 0⟩, ⟨[-1, 1], 0⟩, ⟨[256, -75, 5], 5⟩]⟩,
  ⟨56, -25600, [⟨[-5, 1], 0⟩, ⟨[-520, 418, -127, 9], 7⟩]⟩,
  ⟨136, -19200, [⟨[-4, 1], 0⟩, ⟨[-3, 1], 0⟩, ⟨[382, -175, 13], 9⟩]⟩,
  ⟨280, -6144, [⟨[-12, 1], 0⟩, ⟨[1240, 610, -367, 41], 7⟩]⟩,
  ⟨376, -230400, [⟨[-13, 1], 0⟩, ⟨[-6, 1], 0⟩, ⟨[-5, 1], 0⟩, ⟨[4, 1], 0⟩]⟩,
  ⟨1816, 460800, [⟨[-12, 1], 0⟩, ⟨[-2696, 1306, -115, 5], 17⟩]⟩,
  ⟨2536, 57600, [⟨[-13, 1], 0⟩, ⟨[-34824, 20606, -1901, 89], 17⟩]⟩]

/-- Primitive normalization and finite search for a modulus <=60.  Correctness is checked, not assumed. -/
def autoCert (coeffs : Int → List Int) (p : Int) : Certificate :=
  let cs := coeffs p
  let g := cs.foldl (fun g c => Nat.gcd g c.natAbs) 0
  let norm := cs.map (fun c => c/(g:Int))
  let q := ((List.range 61).find? (modCheck norm)).getD 0
  ⟨p,g,[⟨norm,q⟩]⟩

def cert (coeffs : Int → List Int) (special : List Certificate) (p : Int) : Certificate :=
  match special.find? (fun c => decide (c.p=p)) with
  | some c => c
  | none => autoCert coeffs p

/-- The selected certificate has the intended parameter; avoids trusting search implementation. -/
theorem cert_p (coeffs : Int → List Int) (special : List Certificate) (p : Int) : (cert coeffs special p).p=p := by
  unfold cert
  split
  · rename_i c h
    have hh := List.find?_some h
    exact of_decide_eq_true hh
  · rfl

-- Exactly the admissible finite p ranges, computed by kernel reduction.
theorem all4 : ∀ i : Fin 48, checkCertificate F4 (cert F4 special4 (24*((i.val:Int)-6)))=true := by decide

theorem all5 : ∀ i : Fin 88, ∀ j : Fin 2, let p := 40*((i.val:Int)-20)+16*(j.val:Int);
    -800<p ∧ p<2700 → checkCertificate F5 (cert F5 special5 p)=true := by decide

theorem noF4 (p m : Int) (hp1 : -150<p) (hp2 : p<1000) (hmod : p%24=0) (hm : 100≤m) : ev (F4 p) m≠0 := by
  let i := p/24+6
  have hi : 0≤i ∧ i<48 := by dsimp [i]; omega
  have hcast : ((i.toNat):Int)=i := Int.toNat_of_nonneg hi.1
  let I : Fin 48 := ⟨i.toNat,by omega⟩
  have he : 24*((I.val:Int)-6)=p := by dsimp [I]; rw [hcast]; dsimp [i]; omega
  have hc := all4 I
  rw [he] at hc
  have h := checkCertificate_sound F4 (cert F4 special4 p) hc m hm
  rw [cert_p] at h
  exact h

theorem noF5 (p m : Int) (hp1 : -800<p) (hp2 : p<2700) (hmod : p%40=0 ∨ p%40=16) (hm : 100≤m) : ev (F5 p) m≠0 := by
  let i := p/40+20
  let j : Int := if p%40=0 then 0 else 1
  have hi : 0≤i ∧ i<88 := by dsimp [i]; omega
  have hj : 0≤j ∧ j<2 := by dsimp [j]; split <;> omega
  have hci : (i.toNat:Int)=i := Int.toNat_of_nonneg hi.1
  have hcj : (j.toNat:Int)=j := Int.toNat_of_nonneg hj.1
  let I : Fin 88 := ⟨i.toNat,by omega⟩
  let J : Fin 2 := ⟨j.toNat,by omega⟩
  have he : 40*((I.val:Int)-20)+16*(J.val:Int)=p := by
    dsimp [I,J]; rw [hci,hcj]; dsimp [i,j]; split <;> omega
  have hc := all5 I J
  dsimp only at hc
  rw [he] at hc
  have h := checkCertificate_sound F5 (cert F5 special5 p) (hc ⟨hp1,hp2⟩) m hm
  rw [cert_p] at h
  exact h


def Q4 (x m : Int) : Int := x^3+x^2*m^2-24*x^2*m+60*x^2-6*x*m^3+107*x*m^2-402*x*m+344*x+3*m^4-48*m^3+204*m^2-240*m

def Q5 (x m : Int) : Int := x^3+x^2*m^2-32*x^2*m+100*x^2-10*x*m^3+235*x*m^2-1150*x*m+1384*x+15*m^4-320*m^3+1864*m^2-3528*m+1440

def P4 (x m : Int) : Int := x^2-6*x*m+3*m^2-4*x+6*m

def P5 (x m : Int) : Int := x^2-10*x*m+15*m^2+10*m

theorem division4 (x m : Int) : Q4 x m = (m^2+x-18*m+64)*P4 x m + 24*m*(5*m-4*x)+24*(25*x-26*m) := by unfold Q4 P4; grind

theorem division5 (x m : Int) : Q5 x m = (m^2+x-22*m+100)*P5 x m + 584*m^2-160*x*m-4528*m+1384*x+1440 := by unfold Q5 P5; grind

theorem bound_x4 (x m : Int) (hx : 0≤x) (hm : 100≤m) (hz : Q4 x m=0) : x<9*m := by
  apply Classical.byContradiction
  intro h
  have h9 : 9*m≤x := by omega
  have hm0 : 0≤m := by omega
  have hx3 : 0≤x^3 := Int.pow_nonneg hx
  have hx2 : 0≤x^2 := Int.pow_nonneg hx
  have hm2 : 0≤m^2 := Int.pow_nonneg hm0
  have hxm2 : 0≤x*m^2 := Int.mul_nonneg hx hm2
  have h1 := Int.mul_nonneg (show 0≤x-9*m by omega) (show 0≤m-24 by omega)
  have h2 := Int.mul_nonneg (show 0≤m-100 by omega) (show 0≤m-100 by omega)
  have h3 : 0<x*(m-24)-6*m^2-402 := by grind
  have h4 : 0<x*m := Int.mul_pos (by omega) (by omega)
  have h5 := Int.mul_pos h4 h3
  have h6 := Int.mul_nonneg (show 0≤m-100 by omega) (show 0≤m+100 by omega)
  have h7 := Int.mul_nonneg hm2 (show 0≤3*m-49 by omega)
  have h8 : 0<3*m^3-48*m^2-240 := by grind
  have h9' := Int.mul_pos (show 0<m by omega) h8
  unfold Q4 at hz
  grind

theorem bound_x5 (x m : Int) (hx : 0≤x) (hm : 100≤m) (hz : Q5 x m=0) : x<16*m := by
  apply Classical.byContradiction
  intro h
  have h16 : 16*m≤x := by omega
  have hm0 : 0≤m := by omega
  have hx3 : 0≤x^3 := Int.pow_nonneg hx
  have hx2 : 0≤x^2 := Int.pow_nonneg hx
  have hm2 : 0≤m^2 := Int.pow_nonneg hm0
  have hxm2 : 0≤x*m^2 := Int.mul_nonneg hx hm2
  have h1 := Int.mul_nonneg (show 0≤x-16*m by omega) (show 0≤m-32 by omega)
  have h2 := Int.mul_nonneg (show 0≤m-100 by omega) (show 0≤m-100 by omega)
  have h3 : 0<x*(m-32)-10*m^2-1150 := by grind
  have h4 : 0<x*m := Int.mul_pos (by omega) (by omega)
  have h5 := Int.mul_pos h4 h3
  have h6 := Int.mul_nonneg (show 0≤m-100 by omega) (show 0≤m+100 by omega)
  have h7 := Int.mul_nonneg hm2 (show 0≤15*m-321 by omega)
  have h8 : 0<15*m^3-320*m^2-3528 := by grind
  have h9 := Int.mul_pos (show 0<m by omega) h8
  unfold Q5 at hz
  grind

theorem bound_p4 (x m : Int) (hx : 0≤x) (hm : 100≤m) (hz : Q4 x m=0) : -150<P4 x m ∧ P4 x m<1000 := by
  have hxm := bound_x4 x m hx hm hz
  have hdiv := division4 x m
  let p := P4 x m
  let B := m^2+x-18*m+64
  let N := 24*(4*x*m-5*m^2-25*x+26*m)
  have hEq : p*B=N := by dsimp [p,B,N]; grind
  have h1 := Int.mul_nonneg (show 0≤m-100 by omega) (show 0≤m by omega)
  have h2 := Int.mul_nonneg (show 0≤9*m-x by omega) (show 0≤m by omega)
  have h3 := Int.mul_nonneg hx (show 0≤96*m-450 by omega)
  have hB : 0<B := by dsimp [B]; grind
  have hU : 0<1000*B-N := by dsimp [B,N]; grind
  have hL : 0<N+150*B := by dsimp [B,N]; grind
  change -150<p ∧ p<1000
  constructor
  · apply Classical.byContradiction
    intro hc
    have hh := Int.mul_nonneg (show 0≤ -150-p by omega) (show 0≤B by omega)
    grind
  · apply Classical.byContradiction
    intro hc
    have hh := Int.mul_nonneg (show 0≤p-1000 by omega) (show 0≤B by omega)
    grind

theorem bound_p5 (x m : Int) (hx : 0≤x) (hm : 100≤m) (hz : Q5 x m=0) : -800<P5 x m ∧ P5 x m<2700 := by
  have hxm := bound_x5 x m hx hm hz
  have hdiv := division5 x m
  let p := P5 x m
  let B := m^2+x-22*m+100
  let N := 160*x*m-584*m^2-1384*x+4528*m-1440
  have hEq : p*B=N := by dsimp [p,B,N]; grind
  have h1 := Int.mul_nonneg (show 0≤m-100 by omega) (show 0≤m by omega)
  have h2 := Int.mul_nonneg (show 0≤16*m-x by omega) (show 0≤m by omega)
  have h3 := Int.mul_nonneg hx (show 0≤160*m-584 by omega)
  have hB : 0<B := by dsimp [B]; grind
  have hU : 0<2700*B-N := by dsimp [B,N]; grind
  have hL : 0<N+800*B := by dsimp [B,N]; grind
  change -800<p ∧ p<2700
  constructor
  · apply Classical.byContradiction
    intro hc
    have hh := Int.mul_nonneg (show 0≤ -800-p by omega) (show 0≤B by omega)
    grind
  · apply Classical.byContradiction
    intro hc
    have hh := Int.mul_nonneg (show 0≤p-2700 by omega) (show 0≤B by omega)
    grind

/-- Congruences in both integer variables follow from the Horner lemma. -/
theorem P4_mod (a m q : Int) : P4 (a*a) m % q = P4 ((a%q)*(a%q)) (m%q) % q := by
  calc
    P4 (a*a) m % q = ev [3*m*m+6*m,0,-6*m-4,0,1] a % q := by congr 1; simp [P4,ev]; grind
    _ = ev [3*m*m+6*m,0,-6*m-4,0,1] (a%q) % q := ev_mod _ _ _
    _ = ev [(a%q)^4-4*(a%q)^2,6-6*(a%q)^2,3] m % q := by congr 1; simp [ev]; grind
    _ = ev [(a%q)^4-4*(a%q)^2,6-6*(a%q)^2,3] (m%q) % q := ev_mod _ _ _
    _ = P4 ((a%q)*(a%q)) (m%q) % q := by congr 1; simp [P4,ev]; grind

theorem P5_mod (a m q : Int) : P5 (a*a) m % q = P5 ((a%q)*(a%q)) (m%q) % q := by
  calc
    P5 (a*a) m % q = ev [15*m*m+10*m,0,-10*m,0,1] a % q := by congr 1; simp [P5,ev]; grind
    _ = ev [15*m*m+10*m,0,-10*m,0,1] (a%q) % q := ev_mod _ _ _
    _ = ev [(a%q)^4,10-10*(a%q)^2,15] m % q := by congr 1; simp [ev]; grind
    _ = ev [(a%q)^4,10-10*(a%q)^2,15] (m%q) % q := ev_mod _ _ _
    _ = P5 ((a%q)*(a%q)) (m%q) % q := by congr 1; simp [P5,ev]; grind

theorem smallMod4 : ∀ i j : Fin 12, P4 ((2*(i.val:Int)+1)^2) (2*(j.val:Int)+1)%24=0 := by decide

theorem smallMod5 : ∀ i j : Fin 20, P5 ((2*(i.val:Int))^2) (2*(j.val:Int))%40=0 ∨ P5 ((2*(i.val:Int))^2) (2*(j.val:Int))%40=16 := by decide

theorem P4_congruence (a m : Int) (ha : a%2=1) (hm : m%2=1) : P4 (a*a) m%24=0 := by
  rw [P4_mod a m 24]
  let i := (a%24)/2
  let j := (m%24)/2
  have hi : 0≤i ∧ i<12 := by dsimp [i]; omega
  have hj : 0≤j ∧ j<12 := by dsimp [j]; omega
  let I : Fin 12 := ⟨i.toNat,by omega⟩
  let J : Fin 12 := ⟨j.toNat,by omega⟩
  have hc := smallMod4 I J
  have hI : 2*(I.val:Int)+1=a%24 := by dsimp [I]; rw [Int.toNat_of_nonneg hi.1]; dsimp [i]; omega
  have hJ : 2*(J.val:Int)+1=m%24 := by dsimp [J]; rw [Int.toNat_of_nonneg hj.1]; dsimp [j]; omega
  rw [hI,hJ] at hc
  simpa [Int.pow_succ] using hc

theorem P5_congruence (a m : Int) (ha : a%2=0) (hm : m%2=0) : P5 (a*a) m%40=0 ∨ P5 (a*a) m%40=16 := by
  rw [P5_mod a m 40]
  let i := (a%40)/2
  let j := (m%40)/2
  have hi : 0≤i ∧ i<20 := by dsimp [i]; omega
  have hj : 0≤j ∧ j<20 := by dsimp [j]; omega
  let I : Fin 20 := ⟨i.toNat,by omega⟩
  let J : Fin 20 := ⟨j.toNat,by omega⟩
  have hc := smallMod5 I J
  have hI : 2*(I.val:Int)=a%40 := by dsimp [I]; rw [Int.toNat_of_nonneg hi.1]; dsimp [i]; omega
  have hJ : 2*(J.val:Int)=m%40 := by dsimp [J]; rw [Int.toNat_of_nonneg hj.1]; dsimp [j]; omega
  rw [hI,hJ] at hc
  simpa [Int.pow_succ] using hc

/-- Elimination is an exact resultant identity, without division by a possible zero. -/
theorem eliminate4 (x m : Int) (hz : Q4 x m=0) : ev (F4 (P4 x m)) m=0 := by
  let p := P4 x m
  let A := (p+120)*m^2-(18*p+624)*m+64*p
  let q := 96*m-p-600
  have hdiv := division4 x m
  have hqx : q*x=A := by dsimp [q,A,p]; grind
  have hf : ev (F4 p) m = A*A-(6*m+4)*A*q+(3*m*m+6*m-p)*q*q := by simp [F4,ev,A,q]; grind
  rw [← hqx] at hf
  have hp : x*x-(6*m+4)*x+3*m*m+6*m-p=0 := by dsimp [p,P4]; grind
  have hg : (q*x)*(q*x)-(6*m+4)*(q*x)*q+(3*m*m+6*m-p)*q*q = (x*x-(6*m+4)*x+3*m*m+6*m-p)*(q*q) := by grind
  rw [hg,hp] at hf
  simpa [p] using hf

theorem eliminate5 (x m : Int) (hz : Q5 x m=0) : ev (F5 (P5 x m)) m=0 := by
  let p := P5 x m
  let A := (p+584)*m^2-(22*p+4528)*m+100*p+1440
  let q := 160*m-p-1384
  have hdiv := division5 x m
  have hqx : q*x=A := by dsimp [q,A,p]; grind
  have hf : ev (F5 p) m = A*A-10*m*A*q+(15*m*m+10*m-p)*q*q := by simp [F5,ev,A,q]; grind
  rw [← hqx] at hf
  have hp : x*x-10*m*x+15*m*m+10*m-p=0 := by dsimp [p,P5]; grind
  have hg : (q*x)*(q*x)-10*m*(q*x)*q+(15*m*m+10*m-p)*q*q = (x*x-10*m*x+15*m*m+10*m-p)*(q*q) := by grind
  rw [hg,hp] at hf
  simpa [p] using hf

set_option maxRecDepth 100000 in
theorem small4 : ∀ i j : Fin 50, 1≤i.val → i.val+8≤j.val → Q4 ((2*(i.val:Int)+1)^2) (2*(j.val:Int)+1)≠0 := by decide

set_option maxRecDepth 100000 in
theorem small5 : ∀ i j : Fin 50, 2≤i.val → i.val+10≤j.val → Q5 ((2*(i.val:Int))^2) (2*(j.val:Int))≠0 := by decide

theorem noOpposite4 (a m : Int) (ha : 3≤a) (hamod : a%2=1) (hmmod : m%2=1) (hm : a+16≤m) : Q4 (a*a) m≠0 := by
  intro hz
  by_cases h : 100≤m
  · have hb := bound_p4 (a*a) m (Int.mul_nonneg (by omega) (by omega)) h hz
    exact noF4 (P4 (a*a) m) m hb.1 hb.2 (P4_congruence a m hamod hmmod) h (eliminate4 _ _ hz)
  · let i := a/2
    let j := m/2
    have hi : 0≤i ∧ i<50 := by dsimp [i]; omega
    have hj : 0≤j ∧ j<50 := by dsimp [j]; omega
    let I : Fin 50 := ⟨i.toNat,by omega⟩
    let J : Fin 50 := ⟨j.toNat,by omega⟩
    have hI : 2*(I.val:Int)+1=a := by dsimp [I]; rw [Int.toNat_of_nonneg hi.1]; dsimp [i]; omega
    have hJ : 2*(J.val:Int)+1=m := by dsimp [J]; rw [Int.toNat_of_nonneg hj.1]; dsimp [j]; omega
    have hc := small4 I J (by omega) (by omega)
    rw [hI,hJ] at hc
    apply hc
    simpa [Int.pow_succ] using hz

theorem noOpposite5 (a m : Int) (ha : 4≤a) (hamod : a%2=0) (hmmod : m%2=0) (hm : a+20≤m) : Q5 (a*a) m≠0 := by
  intro hz
  by_cases h : 100≤m
  · have hb := bound_p5 (a*a) m (Int.mul_nonneg (by omega) (by omega)) h hz
    exact noF5 (P5 (a*a) m) m hb.1 hb.2 (P5_congruence a m hamod hmmod) h (eliminate5 _ _ hz)
  · let i := a/2
    let j := m/2
    have hi : 0≤i ∧ i<50 := by dsimp [i]; omega
    have hj : 0≤j ∧ j<50 := by dsimp [j]; omega
    let I : Fin 50 := ⟨i.toNat,by omega⟩
    let J : Fin 50 := ⟨j.toNat,by omega⟩
    have hI : 2*(I.val:Int)=a := by dsimp [I]; rw [Int.toNat_of_nonneg hi.1]; dsimp [i]; omega
    have hJ : 2*(J.val:Int)=m := by dsimp [J]; rw [Int.toNat_of_nonneg hj.1]; dsimp [j]; omega
    have hc := small5 I J (by omega) (by omega)
    rw [hI,hJ] at hc
    apply hc
    simpa [Int.pow_succ] using hz

#print axioms noOpposite4
#print axioms noOpposite5

end TerminalMismatch65
