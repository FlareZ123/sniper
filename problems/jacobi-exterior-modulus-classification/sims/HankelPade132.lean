import Lean

set_option warningAsError true
set_option maxHeartbeats 0

namespace HankelPade132
open Lean.Grind

section Laurent
variable {R : Type} [CommRing R]
attribute [local instance] Ring.intCast Semiring.natCast
abbrev Series (R : Type) := Int → R

def smAdd (a b : Series R) : Series R := fun k => a k + b k
def smSub (a b : Series R) : Series R := fun k => a k - b k
def sNeg (a : Series R) : Series R := fun k => -a k

def mulP : List R → Series R → Series R
  | [], _ => fun _ => 0
  | c::p, a => fun k => c*a k + mulP p a (k-1)

/-- Multiplication by the formal derivative of the finite polynomial. -/
def mulDP : List R → Series R → Series R
  | [], _ => fun _ => 0
  | _::p, a => fun k => mulP p a k + mulDP p a (k-1)

def deriv (a : Series R) : Series R := fun k => ((k+1 : Int) : R)*a (k+1)
def upper (a : Series R) (d : Int) : Prop := ∀ k, d<k → a k=0
def lower (a : Series R) (d : Int) : Prop := ∀ k, k<d → a k=0

def unitS : Series R := fun k => if k=0 then 1 else 0
def emb (p : List R) : Series R := mulP p unitS

def top : List R → R
  | [] => 0
  | [c] => c
  | _::b::p => top (b::p)

theorem mulP_sub (p : List R) (a b : Series R) :
    mulP p (smSub a b)=smSub (mulP p a) (mulP p b) := by
  induction p with
  | nil => funext k; simp [mulP,smSub]; grind
  | cons c p ih =>
    funext k
    simp only [mulP,smSub]
    have he := congrFun ih (k-1)
    simp only [smSub] at he
    grind

theorem mulP_add (p : List R) (a b : Series R) :
    mulP p (smAdd a b)=smAdd (mulP p a) (mulP p b) := by
  induction p with
  | nil => funext k; simp [mulP,smAdd]; grind
  | cons c p ih =>
    funext k
    simp only [mulP,smAdd]
    have he := congrFun ih (k-1)
    simp only [smAdd] at he
    grind

theorem mulDP_sub (p : List R) (a b : Series R) :
    mulDP p (smSub a b)=smSub (mulDP p a) (mulDP p b) := by
  induction p with
  | nil => funext k; simp [mulDP,smSub]; grind
  | cons c p ih =>
    funext k
    simp only [mulDP,mulP_sub,ih,smSub]
    grind

theorem mulDP_add (p : List R) (a b : Series R) :
    mulDP p (smAdd a b)=smAdd (mulDP p a) (mulDP p b) := by
  induction p with
  | nil => funext k; simp [mulDP,smAdd]; grind
  | cons c p ih =>
    funext k
    simp only [mulDP,mulP_add,ih,smAdd]
    grind

theorem deriv_sub (a b : Series R) : deriv (smSub a b)=smSub (deriv a) (deriv b) := by
  funext k; simp [deriv,smSub]; grind

theorem mulP_shift (p : List R) (a : Series R) (j : Int) :
    mulP p (fun k => a (k+j)) = fun k => mulP p a (k+j) := by
  induction p with
  | nil => rfl
  | cons c p ih =>
    funext k
    simp only [mulP,ih]
    have he : k-1+j=k+j-1 := by omega
    rw [he]

theorem mulP_scale (p : List R) (a : Series R) (c : R) :
    mulP p (fun k => c*a k) = fun k => c*mulP p a k := by
  induction p with
  | nil => funext k; simp [mulP]; grind
  | cons b p ih =>
    funext k
    simp only [mulP,ih]
    grind

theorem mulP_comm (p q : List R) (a : Series R) :
    mulP p (mulP q a)=mulP q (mulP p a) := by
  induction p with
  | nil =>
    induction q with
    | nil => rfl
    | cons c q ih =>
      funext k
      have he := congrFun ih (k-1)
      simp only [mulP] at he ⊢
      grind
  | cons c p ih =>
    have hp : mulP (c::p) a = smAdd (fun k => c*a k) (fun k => mulP p a (k+(-1))) := by
      funext k; simp [mulP,smAdd]; congr 2 <;> omega
    rw [hp,mulP_add,mulP_scale,mulP_shift,←ih]
    funext k
    simp [mulP,smAdd]
    congr 2 <;> omega

theorem mulDP_comm (p q : List R) (a : Series R) :
    mulDP p (mulP q a)=mulP q (mulDP p a) := by
  induction p with
  | nil =>
    induction q with
    | nil => rfl
    | cons c q ih =>
      funext k
      have he := congrFun ih (k-1)
      simp only [mulDP,mulP] at he ⊢
      grind
  | cons c p ih =>
    have hp : mulDP (c::p) a=smAdd (mulP p a) (fun k => mulDP p a (k+(-1))) := by
      funext k; simp [mulDP,smAdd]; congr 2 <;> omega
    rw [hp,mulP_add,mulP_shift,←ih,←mulP_comm p q]
    funext k
    simp [mulDP,smAdd]
    congr 2 <;> omega

/-- Actual coefficient-wise product rule, with an arbitrary Laurent series. -/
theorem deriv_mulP (p : List R) (a : Series R) :
    deriv (mulP p a)=smAdd (mulP p (deriv a)) (mulDP p a) := by
  induction p with
  | nil => funext k; simp [deriv,mulP,mulDP,smAdd]; grind
  | cons c p ih =>
    funext k
    have he := congrFun ih (k-1)
    simp only [deriv,mulP,mulDP,smAdd] at he ⊢
    have hidx : k-1+1=k := by omega
    have hidx' : k+1-1=k := by omega
    rw [hidx] at he
    rw [hidx']
    have hcast : ((k+1 : Int) : R)=(k : R)+1 := by grind
    rw [hcast]
    grind

theorem mulP_upper (p : List R) (a : Series R) (d : Int) (ha : upper a d) :
    upper (mulP p a) (d+(p.length : Int)-1) := by
  induction p with
  | nil => intro k _; rfl
  | cons c p ih =>
    intro k hk
    simp only [List.length_cons] at hk
    have h1 : d<k := by omega
    have h2 : d+(p.length : Int)-1<k-1 := by omega
    simp only [mulP,ha k h1,ih (k-1) h2]
    grind

theorem mulDP_upper (p : List R) (a : Series R) (d : Int) (ha : upper a d) :
    upper (mulDP p a) (d+(p.length : Int)-2) := by
  induction p with
  | nil => intro k _; rfl
  | cons c p ih =>
    intro k hk
    simp only [List.length_cons] at hk
    have h1 : d+(p.length : Int)-1<k := by omega
    have h2 : d+(p.length : Int)-2<k-1 := by omega
    simp only [mulDP,mulP_upper p a d ha k h1,ih (k-1) h2]
    grind

theorem deriv_upper (a : Series R) (d : Int) (ha : upper a d) : upper (deriv a) (d-1) := by
  intro k hk
  simp [deriv,ha (k+1) (by omega)]
  grind

theorem mulP_top (p : List R) (a : Series R) (d : Int) (ha : upper a d) :
    mulP p a (d+(p.length : Int)-1)=top p*a d := by
  induction p with
  | nil => simp [mulP,top]; grind
  | cons c p ih =>
    cases p with
    | nil => simp [mulP,top]; grind
    | cons b p =>
      simp only [List.length_cons,top,mulP] at ⊢
      have h1 : d<d+((p.length+1+1 : Nat):Int)-1 := by omega
      have hidx : d+((p.length+1+1 : Nat):Int)-1-1=d+((p.length+1 : Nat):Int)-1 := by omega
      -- Use the inductive statement without expanding the remaining convolution.
      change c*a (d+((p.length+1+1 : Nat):Int)-1)+mulP (b::p) a (d+((p.length+1+1 : Nat):Int)-1-1)=top (b::p)*a d
      rw [ha _ h1,hidx]
      have he : mulP (b::p) a (d+((p.length+1 : Nat):Int)-1)=top (b::p)*a d := by simpa [List.length_cons] using ih
      rw [he]
      grind

theorem mulDP_top (p : List R) (a : Series R) (d : Int) (ha : upper a d) :
    mulDP p a (d+(p.length : Int)-2)=(((p.length : Int)-1 : Int) : R)*top p*a d := by
  induction p with
  | nil => simp [mulDP,top]; grind
  | cons c p ih =>
    cases p with
    | nil => simp [mulDP,mulP,top]; grind
    | cons b p =>
      have h1 : d+(((p.length+1+1 : Nat):Int))-2 = d+((p.length+1 : Nat):Int)-1 := by omega
      have h2 : d+(((p.length+1+1 : Nat):Int))-2-1 = d+((p.length+1 : Nat):Int)-2 := by omega
      change mulP (b::p) a (d+((p.length+1+1 : Nat):Int)-2)+mulDP (b::p) a (d+((p.length+1+1 : Nat):Int)-2-1)=((((p.length+1+1 : Nat):Int)-1 : Int):R)*top (b::p)*a d
      rw [h1]
      have h2' : d+((p.length+1 : Nat):Int)-1-1 = d+((p.length+1 : Nat):Int)-2 := by omega
      rw [h2']
      have htop : mulP (b::p) a (d+((p.length+1 : Nat):Int)-1)=top (b::p)*a d := by simpa using mulP_top (b::p) a d ha
      have he : mulDP (b::p) a (d+((p.length+1 : Nat):Int)-2)=((((p.length+1 : Nat):Int)-1 : Int):R)*top (b::p)*a d := by simpa using ih
      rw [htop,he]
      have hc : ((((p.length+1+1 : Nat):Int)-1 : Int):R)=((((p.length+1 : Nat):Int)-1 : Int):R)+1 := by grind
      rw [hc]
      grind

theorem mulP_lower (p : List R) (a : Series R) (d : Int) (ha : lower a d) :
    lower (mulP p a) d := by
  induction p with
  | nil => intro k _; rfl
  | cons c p ih =>
    intro k hk
    simp [mulP,ha k hk,ih (k-1) (by omega : k-1<d)]
    grind

theorem mulDP_lower (p : List R) (a : Series R) (d : Int) (ha : lower a d) :
    lower (mulDP p a) d := by
  induction p with
  | nil => intro k _; rfl
  | cons c p ih =>
    intro k hk
    simp [mulDP,mulP_lower p a d ha k hk,ih (k-1) (by omega : k-1<d)]
    grind

theorem deriv_lower_zero (a : Series R) (ha : lower a 0) : lower (deriv a) 0 := by
  intro k hk
  by_cases h : k+1=0
  · simp [deriv,h]; grind
  · have hl : k+1<0 := by omega
    simp [deriv,ha (k+1) hl]; grind

theorem emb_lower (p : List R) : lower (emb p) 0 := by
  apply mulP_lower
  intro k hk
  simp [unitS,show k≠0 by omega]

/-- The two polynomials and the ODE term appearing in the Padé cancellation.
    This definition is coefficientwise, not an assumed polynomial ring axiom. -/
def Wform (q P Rpoly : List R) (a : Series R) : Series R :=
  smSub (smSub (mulP q (mulP P (deriv a))) (mulP P (mulDP q a))) (mulP Rpoly (mulP q a))

theorem Wform_sub (q P Rpoly : List R) (a b : Series R) :
    Wform q P Rpoly (smSub a b)=smSub (Wform q P Rpoly a) (Wform q P Rpoly b) := by
  simp only [Wform,deriv_sub,mulP_sub,mulDP_sub]
  funext k; simp [smSub]; grind

theorem Wform_zero_of_ode (q P Rpoly : List R) (G : Series R)
    (ode : mulP P (deriv G)=mulP Rpoly G) :
    Wform q P Rpoly (mulP q G)=fun _ => 0 := by
  simp only [Wform,deriv_mulP,mulP_add,mulDP_comm]
  rw [←mulP_comm q P (mulDP q G)]
  -- The second term is q*P*q'*G; the first derivative term is q*q*P*G'.
  rw [mulP_comm P q (deriv G),ode]
  rw [mulP_comm Rpoly q (mulP q G)]
  rw [mulP_comm Rpoly q G]
  funext k; simp [smSub,smAdd]; grind

/-- Formal Wronskian identity: for A=qG-p the left side equals minus W(p).
    All Laurent operations and the product rule above are explicitly defined. -/
theorem pade_cancellation (q p P Rpoly : List R) (G : Series R)
    (ode : mulP P (deriv G)=mulP Rpoly G) :
    Wform q P Rpoly (smSub (mulP q G) (emb p))=sNeg (Wform q P Rpoly (emb p)) := by
  rw [Wform_sub,Wform_zero_of_ode _ _ _ _ ode]
  funext k; simp [smSub,sNeg]; grind

theorem Wform_polynomial (q p P Rpoly : List R) : lower (Wform q P Rpoly (emb p)) 0 := by
  intro k hk
  have h1 := mulP_lower q _ 0 (mulP_lower P _ 0 (deriv_lower_zero _ (emb_lower p))) k hk
  have h2 := mulP_lower P _ 0 (mulDP_lower q _ 0 (emb_lower p)) k hk
  have h3 := mulP_lower Rpoly _ 0 (mulP_lower q _ 0 (emb_lower p)) k hk
  simp [Wform,smSub,h1,h2,h3]; grind

/-- Degree obstruction: when len(q)≤m−1, the Padé Wronskian is zero.
    Here len(q)=degree(q)+1 for a nonzero polynomial without trailing zeros. -/
theorem pade_degree_obstruction (q p P Rpoly : List R) (G : Series R) (m : Nat)
    (hq : q.length<m) (hP : P.length=4) (hR : Rpoly.length=3)
    (ode : mulP P (deriv G)=mulP Rpoly G)
    (decay : upper (smSub (mulP q G) (emb p)) (-(m : Int)-1)) :
    Wform q P Rpoly (emb p)=fun _ => 0 := by
  let A := smSub (mulP q G) (emb p)
  have du := deriv_upper A (-(m : Int)-1) decay
  have u1 := mulP_upper q _ _ (mulP_upper P _ _ du)
  have u2 := mulP_upper P _ _ (mulDP_upper q A _ decay)
  have u3 := mulP_upper Rpoly _ _ (mulP_upper q A _ decay)
  have cancel := pade_cancellation q p P Rpoly G ode
  have lo := Wform_polynomial q p P Rpoly
  funext k
  by_cases hk : k<0
  · exact lo k hk
  · have z1 := u1 k (by rw [hP]; omega)
    have z2 := u2 k (by rw [hP]; omega)
    have z3 := u3 k (by rw [hR]; omega)
    have hc := congrFun cancel k
    change Wform q P Rpoly A k = -Wform q P Rpoly (emb p) k at hc
    simp only [Wform,smSub,z1,z2,z3] at hc ⊢
    grind

/-- With len(q)=m, the same computation gives a constant polynomial. -/
theorem pade_constant_support (q p P Rpoly : List R) (G : Series R) (m : Nat)
    (hq : q.length=m) (hP : P.length=4) (hR : Rpoly.length=3)
    (ode : mulP P (deriv G)=mulP Rpoly G)
    (decay : upper (smSub (mulP q G) (emb p)) (-(m : Int)-1)) :
    ∀ k, k≠0 → Wform q P Rpoly (emb p) k=0 := by
  let A := smSub (mulP q G) (emb p)
  have du := deriv_upper A (-(m : Int)-1) decay
  have u1 := mulP_upper q _ _ (mulP_upper P _ _ du)
  have u2 := mulP_upper P _ _ (mulDP_upper q A _ decay)
  have u3 := mulP_upper Rpoly _ _ (mulP_upper q A _ decay)
  have cancel := pade_cancellation q p P Rpoly G ode
  have lo := Wform_polynomial q p P Rpoly
  intro k hk0
  by_cases hk : k<0
  · exact lo k hk
  · have z1 := u1 k (by rw [hP,hq]; omega)
    have z2 := u2 k (by rw [hP,hq]; omega)
    have z3 := u3 k (by rw [hR,hq]; omega)
    have hc := congrFun cancel k
    change Wform q P Rpoly A k = -Wform q P Rpoly (emb p) k at hc
    simp only [Wform,smSub,z1,z2,z3] at hc ⊢
    grind

/-- The nonzero constant forced by the Padé obstruction has precisely the
    coefficient (n+2m-1)*A[-m-1]. This is a coefficientwise theorem. -/
theorem pade_constant_value (q p P Rpoly : List R) (G : Series R) (m n : Nat)
    (hq : q.length=m) (hqt : top q=1) (hP : P.length=4) (hPt : top P=1)
    (hR : Rpoly.length=3) (hRt : top Rpoly=(((n : Int)-1 : Int) : R))
    (ode : mulP P (deriv G)=mulP Rpoly G)
    (decay : upper (smSub (mulP q G) (emb p)) (-(m : Int)-1)) :
    Wform q P Rpoly (emb p) 0 = (((n : Int)+2*(m : Int)-1 : Int) : R)*
      smSub (mulP q G) (emb p) (-(m : Int)-1) := by
  let A := smSub (mulP q G) (emb p)
  let d : Int := -(m : Int)-1
  have ha : upper A d := decay
  have du := deriv_upper A d ha
  have hpderiv : mulP P (deriv A) (d+2)= (d : R)*A d := by
    have ht := mulP_top P (deriv A) (d-1) du
    have hi : d-1+(P.length : Int)-1=d+2 := by rw [hP]; omega
    rw [hi,hPt] at ht
    have hj : d-1+1=d := by omega
    simp only [deriv,hj] at ht
    grind
  have hup : upper (mulP P (deriv A)) (d+2) := by
    have hu := mulP_upper P (deriv A) (d-1) du
    have hi : d-1+(P.length : Int)-1=d+2 := by rw [hP]; omega
    rwa [hi] at hu
  have term1 : mulP q (mulP P (deriv A)) 0=(d : R)*A d := by
    have ht := mulP_top q _ (d+2) hup
    have hi : d+2+(q.length : Int)-1=0 := by rw [hq]; dsimp [d]; omega
    rw [hi,hqt,hpderiv] at ht
    grind
  have hD : mulDP q A (-3)=(((m : Int)-1 : Int):R)*A d := by
    have ht := mulDP_top q A d ha
    have hi : d+(q.length : Int)-2 = -3 := by rw [hq]; dsimp [d]; omega
    rw [hi,hq,hqt] at ht
    grind
  have huD : upper (mulDP q A) (-3) := by
    have ht := mulDP_upper q A d ha
    have hi : d+(q.length : Int)-2 = -3 := by rw [hq]; dsimp [d]; omega
    rwa [hi] at ht
  have term2 : mulP P (mulDP q A) 0=(((m : Int)-1 : Int):R)*A d := by
    have ht := mulP_top P _ (-3) huD
    have hi : (-3 : Int)+(P.length : Int)-1=0 := by rw [hP]; omega
    rw [hi,hPt,hD] at ht
    grind
  have hQ : mulP q A (-2)=A d := by
    have ht := mulP_top q A d ha
    have hi : d+(q.length : Int)-1 = -2 := by rw [hq]; dsimp [d]; omega
    rw [hi,hqt] at ht
    grind
  have huQ : upper (mulP q A) (-2) := by
    have ht := mulP_upper q A d ha
    have hi : d+(q.length : Int)-1 = -2 := by rw [hq]; dsimp [d]; omega
    rwa [hi] at ht
  have term3 : mulP Rpoly (mulP q A) 0=(((n : Int)-1 : Int):R)*A d := by
    have ht := mulP_top Rpoly _ (-2) huQ
    have hi : (-2 : Int)+(Rpoly.length : Int)-1=0 := by rw [hR]; omega
    rw [hi,hRt,hQ] at ht
    exact ht
  have hc := congrFun (pade_cancellation q p P Rpoly G ode) 0
  change Wform q P Rpoly A 0 = -Wform q P Rpoly (emb p) 0 at hc
  change Wform q P Rpoly (emb p) 0=(((n : Int)+2*(m : Int)-1 : Int):R)*A d
  simp only [Wform,smSub,term1,term2,term3] at hc
  simp only [Wform,smSub]
  have he : (((n : Int)+2*(m : Int)-1 : Int):R)= -((d : Int):R)+(((m : Int)-1 : Int):R)+(((n : Int)-1 : Int):R) := by
    dsimp [d]
    grind
  rw [he]
  grind

/-- Polynomial operations used to prove exact evaluation and synthetic division. -/
def pAdd : List R → List R → List R
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::pAdd p q

def pScale (c : R) (p : List R) : List R := p.map (fun x => c*x)
def pNeg (p : List R) : List R := p.map (fun x => -x)
def pSub (p q : List R) : List R := pAdd p (pNeg q)

def pMul : List R → List R → List R
  | [], _ => []
  | c::p, q => pAdd (pScale c q) (0::pMul p q)

def pDeriv : List R → List R
  | [] => []
  | _::p => pAdd p (0::pDeriv p)

def ev (t : R) : List R → R
  | [] => 0
  | c::p => c+t*ev t p

def lin (t : R) : List R := [-t,1]

def quotient (t : R) : List R → List R
  | [] => []
  | _::p => pAdd p (pScale t (quotient t p))

theorem mulP_nil_right (p : List R) : mulP p (fun _ => 0)=fun _ => 0 := by
  induction p with
  | nil => rfl
  | cons c p ih => funext k; simp [mulP,ih]; grind

theorem mulP_pAdd (p q : List R) (a : Series R) :
    mulP (pAdd p q) a=smAdd (mulP p a) (mulP q a) := by
  induction p generalizing q with
  | nil => funext k; simp [pAdd,mulP,smAdd]; grind
  | cons c p ih =>
    cases q with
    | nil => funext k; simp [pAdd,mulP,smAdd]; grind
    | cons b q =>
      funext k
      simp only [pAdd,mulP,ih,smAdd]
      grind

theorem mulP_pScale (c : R) (p : List R) (a : Series R) :
    mulP (pScale c p) a=fun k => c*mulP p a k := by
  induction p with
  | nil => funext k; simp [pScale,mulP]; grind
  | cons b p ih =>
    funext k
    simp only [pScale,List.map_cons,mulP]
    have he := congrFun ih (k-1)
    simp only [pScale] at he
    grind

theorem mulP_pNeg (p : List R) (a : Series R) :
    mulP (pNeg p) a=sNeg (mulP p a) := by
  induction p with
  | nil => funext k; simp [pNeg,mulP,sNeg]; grind
  | cons c p ih =>
    funext k
    simp only [pNeg,List.map_cons,mulP,sNeg]
    have he := congrFun ih (k-1)
    simp only [pNeg,sNeg] at he
    grind

theorem mulP_pSub (p q : List R) (a : Series R) :
    mulP (pSub p q) a=smSub (mulP p a) (mulP q a) := by
  rw [pSub,mulP_pAdd,mulP_pNeg]
  funext k; simp [smAdd,sNeg,smSub]; grind

theorem mulP_pMul (p q : List R) (a : Series R) :
    mulP (pMul p q) a=mulP p (mulP q a) := by
  induction p with
  | nil => rfl
  | cons c p ih =>
    funext k
    simp only [pMul,mulP_pAdd,mulP_pScale,smAdd,mulP,ih]
    grind

theorem mulP_pDeriv (p : List R) (a : Series R) :
    mulP (pDeriv p) a=mulDP p a := by
  induction p with
  | nil => rfl
  | cons c p ih =>
    funext k
    simp only [pDeriv,mulP_pAdd,smAdd,mulP,mulDP,ih]
    grind

theorem deriv_unit : deriv (unitS : Series R)=fun _ => 0 := by
  funext k
  by_cases h : k+1=0
  · simp [deriv,unitS,h]; grind
  · simp [deriv,unitS,h]; grind

theorem deriv_emb (p : List R) : deriv (emb p)=emb (pDeriv p) := by
  unfold emb
  rw [deriv_mulP,deriv_unit,mulP_nil_right,mulP_pDeriv]
  funext k; simp [smAdd]; grind

theorem ev_pAdd (t : R) (p q : List R) : ev t (pAdd p q)=ev t p+ev t q := by
  induction p generalizing q with
  | nil => simp [pAdd,ev]; grind
  | cons c p ih =>
    cases q with
    | nil => simp [pAdd,ev]; grind
    | cons b q => simp [pAdd,ev,ih]; grind

theorem ev_pScale (t c : R) (p : List R) : ev t (pScale c p)=c*ev t p := by
  induction p with
  | nil => simp [pScale,ev]; grind
  | cons b p ih =>
    simp only [pScale,List.map_cons,ev]
    have he : ev t (List.map (fun x => c*x) p)=c*ev t p := ih
    rw [he]; grind

theorem ev_pNeg (t : R) (p : List R) : ev t (pNeg p)= -ev t p := by
  induction p with
  | nil => simp [pNeg,ev]; grind
  | cons c p ih =>
    simp only [pNeg,List.map_cons,ev]
    have he : ev t (List.map (fun x => -x) p)= -ev t p := ih
    rw [he]; grind

theorem ev_pSub (t : R) (p q : List R) : ev t (pSub p q)=ev t p-ev t q := by
  simp [pSub,ev_pAdd,ev_pNeg]; grind

theorem ev_pMul (t : R) (p q : List R) : ev t (pMul p q)=ev t p*ev t q := by
  induction p with
  | nil => simp [pMul,ev]; grind
  | cons c p ih => simp [pMul,ev_pAdd,ev_pScale,ev,ih]; grind

theorem pAdd_length (p q : List R) : (pAdd p q).length=max p.length q.length := by
  induction p generalizing q with
  | nil => simp [pAdd]
  | cons c p ih =>
    cases q with
    | nil => simp [pAdd]
    | cons b q => simp [pAdd,ih]

theorem quotient_length (t : R) (p : List R) : (quotient t p).length≤p.length-1 := by
  induction p with
  | nil => simp [quotient]
  | cons c p ih =>
    simp only [quotient,pAdd_length,pScale,List.length_map,List.length_cons]
    omega

/-- Actual synthetic division, as a multiplier identity on every Laurent series. -/
theorem synthetic_division (t : R) (p : List R) (a : Series R) :
    mulP p a=smAdd (mulP (lin t) (mulP (quotient t p) a)) (fun k => ev t p*a k) := by
  induction p with
  | nil => funext k; simp [quotient,lin,mulP,ev,smAdd]; grind
  | cons c p ih =>
    funext k
    have he := congrFun ih k
    have hf := congrFun ih (k-1)
    simp only [lin,mulP,smAdd] at he hf
    simp only [quotient,mulP_pAdd,mulP_pScale,lin,mulP,smAdd,ev]
    grind

/-- At each coefficient of a polynomial embedding, a zero constant tail can be
    removed by Horner induction. In particular a constant-support polynomial
    evaluates to its coefficient at zero, even when its list has trailing zeros. -/
theorem ev_const_support (t : R) (p : List R)
    (h : ∀ k : Int, 0<k → emb p k=0) : ev t p=emb p 0 := by
  induction p with
  | nil => rfl
  | cons c p ih =>
    have hp : ∀ k : Int, 0≤k → emb p k=0 := by
      intro k hk
      have he := h (k+1) (by omega)
      have hn : k+1≠0 := by omega
      have hi : k+1-1=k := by omega
      simp only [emb,mulP,unitS,hn,ite_false,hi] at he
      change mulP p unitS k=0
      grind
    have he := ih (fun k hk => hp k (by omega))
    rw [hp 0 (by omega)] at he
    have hl := emb_lower p (-1) (by omega)
    simp only [ev,emb,mulP,unitS,ite_true]
    change c+t*ev t p=c*1+emb p (0-1)
    rw [he,show (0:Int)-1= -1 by omega,hl]
    grind

def Wpoly (q p P Rp : List R) : List R :=
  pSub (pSub (pMul q (pMul P (pDeriv p))) (pMul P (pMul (pDeriv q) p))) (pMul Rp (pMul q p))

theorem emb_Wpoly (q p P Rp : List R) : emb (Wpoly q p P Rp)=Wform q P Rp (emb p) := by
  unfold Wpoly Wform
  simp only [emb,mulP_pSub,mulP_pMul,mulP_pDeriv]
  have hd := deriv_emb (R:=R) p
  simp only [emb,mulP_pDeriv] at hd
  rw [hd]

/-- Evaluating the constant Wronskian at a root of P. -/
theorem pade_eval_at_root (q p P Rp : List R) (t : R)
    (hP : ev t P=0) (hc : ∀ k : Int, k≠0 → Wform q P Rp (emb p) k=0) :
    Wform q P Rp (emb p) 0= -(ev t Rp*ev t q*ev t p) := by
  have he := ev_const_support t (Wpoly q p P Rp) (fun k hk => by rw [emb_Wpoly]; exact hc k (by omega))
  rw [emb_Wpoly] at he
  rw [←he]
  simp [Wpoly,ev_pSub,ev_pMul,hP]
  grind

/-- A finite Laurent series upper bound can be lowered through a monic linear
    multiplier when the product has no positive coefficients. -/
theorem linear_upper_inverse (t : R) (a : Series R) (d : Nat)
    (ha : upper a (d : Int)) (hb : upper (mulP (lin t) a) 0) : upper a (-1) := by
  induction d with
  | zero =>
    intro k hk
    by_cases h : k=0
    · subst k
      have he := hb 1 (by omega)
      have h1 := ha 1 (by omega)
      simp only [lin,mulP] at he
      rw [h1,show (1:Int)-1=0 by omega] at he
      grind
    · exact ha k (by omega)
  | succ d ih =>
    apply ih
    · intro k hk
      by_cases h : k=(d : Int)+1
      · have he := hb (k+1) (by omega)
        have h1 := ha (k+1) (by omega)
        simp only [lin,mulP] at he
        have hi : k+1-1=k := by omega
        rw [hi,h1] at he
        grind
      · exact ha k (by omega)

/-- The residue of a finite-upper-bounded solution of (ξ−t)Y=λ(p+A) equals
    λ p(t), whenever A has only negative coefficients. -/
theorem linear_residue (t lam : R) (p : List R) (Y A : Series R) (d : Nat)
    (hy : upper Y (d : Int)) (ha : upper A (-1))
    (heq : mulP (lin t) Y=fun k => lam*(emb p k+A k)) :
    Y (-1)=lam*ev t p := by
  let Q := emb (quotient t p)
  let Z := smSub Y (fun k => lam*Q k)
  have hd := synthetic_division t p (unitS : Series R)
  change emb p=smAdd (mulP (lin t) Q) (fun k => ev t p*unitS k) at hd
  have hz : mulP (lin t) Z=fun k => lam*(ev t p*unitS k+A k) := by
    change mulP (lin t) (smSub Y (fun k => lam*Q k))=_
    rw [mulP_sub,mulP_scale,heq]
    funext k
    have hd' := congrFun hd k
    simp only [smAdd,smSub] at hd' ⊢
    grind
  have hzupper : upper (mulP (lin t) Z) 0 := by
    intro k hk
    rw [hz]
    change lam*(ev t p*unitS k+A k)=0
    rw [ha k (by omega)]
    simp [unitS,show k≠0 by omega]; grind
  have hQ : upper Q ((quotient t p).length : Int) := by
    have hu : upper (unitS : Series R) 0 := by
      intro k hk; simp [unitS,show k≠0 by omega]
    have ht := mulP_upper (quotient t p) unitS 0 hu
    intro k hk; exact ht k (by omega)
  have hZ : upper Z ((d+(quotient t p).length : Nat) : Int) := by
    intro k hk
    simp only [Z,smSub,hy k (by omega),hQ k (by omega)]
    grind
  have hu := linear_upper_inverse t Z (d+(quotient t p).length) hZ hzupper
  have hZ0 := hu 0 (by omega)
  have hf := congrFun hz 0
  simp only [lin,mulP,unitS,ite_true] at hf
  have ha0 := ha 0 (by omega)
  rw [hZ0,ha0,show (0:Int)-1= -1 by omega] at hf
  have hQ0 : Q (-1)=0 := emb_lower _ _ (by omega)
  simp only [Z,smSub,hQ0] at hf
  grind

/-- Coefficientwise derivative reduction in the Padé lemma. The relation `dt`
    is the exact formal generating-function identity (ξ−t) ∂t G=λG. -/
theorem pade_derivative_residue (q p : List R) (G dG : Series R) (t lam : R) (m d : Nat)
    (hq : q.length≤m) (hdG : upper dG (d : Int))
    (dt : mulP (lin t) dG=fun k => lam*G k)
    (decay : upper (smSub (mulP q G) (emb p)) (-(m : Int)-1)) :
    mulP q (mulP q dG) (-1)=lam*ev t q*ev t p := by
  let A := smSub (mulP q G) (emb p)
  let Y := mulP q dG
  have hsum : mulP q G=smAdd (emb p) A := by
    funext k; simp [A,smAdd,smSub]; grind
  have hy : upper Y ((d+q.length : Nat) : Int) := by
    have hu := mulP_upper q dG (d : Int) hdG
    intro k hk; exact hu k (by omega)
  have hYeq : mulP (lin t) Y=fun k => lam*(emb p k+A k) := by
    change mulP (lin t) (mulP q dG)=_
    rw [mulP_comm (lin t) q dG,dt,mulP_scale,hsum]
    rfl
  have hA : upper A (-1) := by
    intro k hk; exact decay k (by omega)
  have hres := linear_residue t lam p Y A (d+q.length) hy hA hYeq
  have hdiv := synthetic_division t q Y
  have hmain : mulP (lin t) (mulP (quotient t q) Y)=fun k => lam*mulP (quotient t q) (mulP q G) k := by
    rw [mulP_comm (lin t) (quotient t q) Y]
    change mulP (quotient t q) (mulP (lin t) (mulP q dG))=_
    rw [mulP_comm (lin t) q dG,dt,mulP_scale,mulP_scale]
  have hzero : mulP (quotient t q) (mulP q G) (-1)=0 := by
    rw [hsum,mulP_add]
    have hp := mulP_lower (quotient t q) (emb p) 0 (emb_lower p) (-1) (by omega)
    have hu := mulP_upper (quotient t q) A (-(m : Int)-1) decay
    have hlen := quotient_length t q
    have ha := hu (-1) (by omega)
    simp only [smAdd,hp,ha]
    grind
  have he := congrFun hdiv (-1)
  rw [hmain] at he
  simp only [smAdd,hzero,hres] at he
  change mulP q (mulP q dG) (-1)=lam*ev t q*ev t p
  grind


/-- Literal coefficient lists of the Gegenbauer moment differential equation. -/
def Pcoeff (t : R) : List R := [0,t,-(1+t),1]
def Rcoeff (t lam : R) (n : Nat) : List R :=
  [(((n:Int):R)+2*lam-1)*t,-(((n:Int):R)+lam-1)*(1+t),(((n:Int)-1:Int):R)]

theorem ev_Pcoeff (t : R) : ev t (Pcoeff t)=0 := by
  simp [Pcoeff,ev]; grind

theorem ev_Rcoeff (t lam : R) (n : Nat) : ev t (Rcoeff t lam n)=lam*t*(1-t) := by
  simp [Rcoeff,ev]; grind

/-- The actual denominator-cleared derivative identity at a singular moment
    matrix, in coefficientwise form. No divisions or domain axioms are needed. -/
theorem pade_full_derivative_identity (q p : List R) (G dG : Series R)
    (t lam : R) (m n d : Nat) (hq : q.length=m) (hqt : top q=1)
    (ode : mulP (Pcoeff t) (deriv G)=mulP (Rcoeff t lam n) G)
    (dt : mulP (lin t) dG=fun k => lam*G k)
    (hdG : upper dG (d : Int))
    (decay : upper (smSub (mulP q G) (emb p)) (-(m : Int)-1)) :
    t*(1-t)*mulP q (mulP q dG) (-1) =
      -(((n : Int)+2*(m : Int)-1 : Int):R)*smSub (mulP q G) (emb p) (-(m : Int)-1) := by
  have hP : (Pcoeff t).length=4 := rfl
  have hR : (Rcoeff t lam n).length=3 := rfl
  have hPt : top (Pcoeff t)=1 := rfl
  have hRt : top (Rcoeff t lam n)=(((n : Int)-1 : Int):R) := by
    rfl
  have hv := pade_constant_value q p (Pcoeff t) (Rcoeff t lam n) G m n hq hqt hP hPt hR hRt ode decay
  have hc := pade_constant_support q p (Pcoeff t) (Rcoeff t lam n) G m hq hP hR ode decay
  have he := pade_eval_at_root q p (Pcoeff t) (Rcoeff t lam n) t (ev_Pcoeff t) hc
  rw [ev_Rcoeff] at he
  have hd := pade_derivative_residue q p G dG t lam m d (by omega) hdG dt decay
  rw [hd]
  grind

end Laurent

section Counts

def alt (L M : Nat) : Nat := M/2 + if M%2=1 ∧ L%2=1 then 1 else 0
def initCount (L m : Nat) : Nat := alt L (min m (L+1))
def endCount (L K m : Nat) : Nat :=
  alt L (min m (K+1)) + if K%2=L%2 then 0 else m-K-1
def halfCount (L K m : Nat) : Nat := alt L (min m K)
def excess (L m : Nat) : Nat := if L%2=1 then m-2*L else 0

theorem count_above_integer (L m : Nat) :
    endCount L (2*L) m - initCount L m = min L (m-L)/2+excess L m := by
  unfold endCount initCount alt excess
  simp only [Nat.min_def]
  split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem count_below_integer (L m : Nat) (hL : 0<L) :
    endCount (L-1) (2*L-1) m - initCount (L-1) m = (min L (m-L)+1)/2+excess L m := by
  unfold endCount initCount alt excess
  simp only [Nat.min_def]
  split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem count_at_half_even (L m : Nat) (h : L%2=0) :
    halfCount L (2*L+1) m = endCount L (2*L) m := by
  simp [halfCount,endCount,h]

theorem count_at_half_odd (L m : Nat) (h : L%2=1) :
    halfCount L (2*L+1) m = endCount L (2*L+1) m := by
  unfold halfCount endCount alt
  simp only [Nat.min_def]
  split <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> (try split) <;> omega

end Counts

#print axioms mulP_comm
#print axioms deriv_mulP
#print axioms pade_cancellation
#print axioms pade_degree_obstruction
#print axioms pade_constant_support
#print axioms pade_constant_value
#print axioms synthetic_division
#print axioms ev_const_support
#print axioms pade_eval_at_root
#print axioms linear_upper_inverse
#print axioms linear_residue
#print axioms pade_derivative_residue
#print axioms ev_Pcoeff
#print axioms ev_Rcoeff
#print axioms pade_full_derivative_identity
#print axioms count_above_integer
#print axioms count_below_integer
#print axioms count_at_half_even
#print axioms count_at_half_odd
end HankelPade132
