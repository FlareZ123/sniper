import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace HalasiRankFour40
open Lean.Grind

structure Elt (R : Type) where
  a : R
  b : R
  deriving DecidableEq, Repr

structure Vec (R : Type) where
  x0 : R
  x1 : R
  y0 : R
  y1 : R
  deriving DecidableEq, Repr

structure Mid (R : Type) where
  w : Elt R
  e : R
  f : R
  deriving DecidableEq, Repr

variable {R : Type} [CommRing R]

def ezero : Elt R := ⟨0,0⟩
def eadd (a b : Elt R) : Elt R := ⟨a.a+b.a,a.b+b.b⟩
def eneg (a : Elt R) : Elt R := ⟨-a.a,-a.b⟩
def esub (a b : Elt R) := eadd a (eneg b)
def escale (s : R) (a : Elt R) : Elt R := ⟨s*a.a,s*a.b⟩
-- alpha^2 = c+d*alpha; conjugate(alpha)=d-alpha.
def emul (c d : R) (a b : Elt R) : Elt R :=
  ⟨a.a*b.a+c*a.b*b.b,a.a*b.b+a.b*b.a+d*a.b*b.b⟩
def econj (d : R) (a : Elt R) : Elt R := ⟨a.a+d*a.b,-a.b⟩

def vzero : Vec R := ⟨0,0,0,0⟩
def vadd (a b : Vec R) : Vec R := ⟨a.x0+b.x0,a.x1+b.x1,a.y0+b.y0,a.y1+b.y1⟩
def vneg (a : Vec R) : Vec R := ⟨-a.x0,-a.x1,-a.y0,-a.y1⟩
def getX (v : Vec R) : Elt R := ⟨v.x0,v.x1⟩
def getY (v : Vec R) : Elt R := ⟨v.y0,v.y1⟩
def mzero : Mid R := ⟨ezero,0,0⟩
def madd (a b : Mid R) : Mid R := ⟨eadd a.w b.w,a.e+b.e,a.f+b.f⟩
def mneg (a : Mid R) : Mid R := ⟨eneg a.w,-a.e,-a.f⟩
def msub (a b : Mid R) := madd a (mneg b)

def B (c d : R) (a b : Vec R) : Mid R :=
  ⟨emul c d (getX a) (getY b),a.x0*b.x1,a.y0*b.y1⟩
def beta (c d : R) (a b : Vec R) : Mid R := msub (B c d a b) (B c d b a)
def gamma (c d : R) (L U : Elt R) (w : Mid R) (a : Vec R) : Elt R :=
  eadd (emul c d L (emul c d w.w (getY a)))
    (eadd (escale w.e (getX a)) (emul c d U (escale w.f (econj d (getY a)))))

def binAdd (a b qa qb : Vec R) : Vec R :=
  ⟨qa.x0+qb.x0+a.x0*b.x0,qa.x1+qb.x1+a.x1*b.x1,
   qa.y0+qb.y0+a.y0*b.y0,qa.y1+qb.y1+a.y1*b.y1⟩
-- Q_E(y) polarizes to multiplication in the quadratic algebra.
def QY (c d : R) (b qb : Vec R) : Elt R :=
  ⟨qb.y0+c*qb.y1,d*qb.y1+b.y0*b.y1⟩
def FX (a b qb : Vec R) : Elt R :=
  ⟨-a.x0*a.x1*b.x0-a.x1*qb.x0,a.x0*qb.x1⟩
def FY (a b qb : Vec R) : Elt R :=
  ⟨-a.y0*a.y1*b.y0-a.y1*qb.y0,a.y0*qb.y1⟩
def F (c d : R) (L U : Elt R) (a b qb : Vec R) : Elt R :=
  eadd (emul c d L (emul c d (getX a) (QY c d b qb)))
    (eadd (FX a b qb) (emul c d U (econj d (FY a b qb))))

theorem cocycle (c d : R) (L U : Elt R) (a b z qb qz : Vec R) :
  eadd (esub (F c d L U b z qz) (F c d L U (vadd a b) z qz))
    (esub (F c d L U a (vadd b z) (binAdd b z qb qz)) (F c d L U a b qb))
    = gamma c d L U (B c d a b) z := by
  cases L; cases U; cases a; cases b; cases z; cases qb; cases qz
  simp [F,QY,FX,FY,getX,getY,gamma,B,eadd,esub,eneg,escale,emul,econj,vadd,binAdd]
  grind

theorem jacobi (c d : R) (L U : Elt R) (a b z : Vec R) :
  eadd (eadd (gamma c d L U (beta c d a b) z) (gamma c d L U (beta c d b z) a))
    (gamma c d L U (beta c d z a) b) = ezero := by
  cases L; cases U; cases a; cases b; cases z
  simp [gamma,beta,B,msub,madd,mneg,getX,getY,eadd,eneg,emul,escale,econj,ezero]
  grind

structure G (C R : Type) where
  high : Vec C
  mid : Mid R
  top : Elt R
  deriving DecidableEq, Repr

variable {C : Type} [CommRing C]
def redV (red : C -> R) (a : Vec C) : Vec R := ⟨red a.x0,red a.x1,red a.y0,red a.y1⟩
def qV (q : C -> R) (a : Vec C) : Vec R := ⟨q a.x0,q a.x1,q a.y0,q a.y1⟩
def one : G C R := ⟨vzero,mzero,ezero⟩
def mul (c d : R) (L U : Elt R) (red q : C -> R) (a b : G C R) : G C R :=
  ⟨vadd a.high b.high,madd (madd a.mid b.mid) (B c d (redV red a.high) (redV red b.high)),
   eadd (eadd a.top b.top) (eadd (gamma c d L U a.mid (redV red b.high))
       (F c d L U (redV red a.high) (redV red b.high) (qV q b.high)))⟩
def inv (c d : R) (L U : Elt R) (red q : C -> R) (a : G C R) : G C R :=
  ⟨vneg a.high,mneg (madd a.mid (B c d (redV red a.high) (redV red (vneg a.high)))),
   eneg (eadd a.top (eadd (gamma c d L U a.mid (redV red (vneg a.high)))
       (F c d L U (redV red a.high) (redV red (vneg a.high)) (qV q (vneg a.high)))))⟩
def comm (c d : R) (L U : Elt R) (red q : C -> R) (a b : G C R) : G C R :=
  mul c d L U red q (mul c d L U red q (mul c d L U red q (inv c d L U red q a) (inv c d L U red q b)) a) b

theorem redV_add (red : C -> R) (h : forall a b, red (a+b)=red a+red b) (a b : Vec C) :
    redV red (vadd a b)=vadd (redV red a) (redV red b) := by
  cases a; cases b; simp [redV,vadd,h]
theorem qV_add (red q : C -> R) (h : forall a b, q (a+b)=q a+q b+red a*red b) (a b : Vec C) :
    qV q (vadd a b)=binAdd (redV red a) (redV red b) (qV q a) (qV q b) := by
  cases a; cases b; simp [redV,qV,vadd,binAdd,h]

theorem assoc (c d : R) (L U : Elt R) (red q : C -> R)
    (hr : forall a b, red (a+b)=red a+red b)
    (hq : forall a b, q (a+b)=q a+q b+red a*red b)
    (a b z : G C R) : mul c d L U red q (mul c d L U red q a b) z=mul c d L U red q a (mul c d L U red q b z) := by
  cases a with | mk ah aw az =>
  cases b with | mk bh bw bz =>
  cases z with | mk zh zw zz =>
  simp only [mul,redV_add red hr,qV_add red q hq]
  have he := cocycle c d L U (redV red ah) (redV red bh) (redV red zh) (qV q bh) (qV q zh)
  cases L; cases U; cases ah; cases bh; cases zh
  rcases aw with ⟨⟨aw0,aw1⟩,ae,af⟩
  rcases bw with ⟨⟨bw0,bw1⟩,be,bf⟩
  rcases zw with ⟨⟨zw0,zw1⟩,ze,zf⟩
  cases az; cases bz; cases zz
  simp [B,gamma,F,QY,FX,FY,getX,getY,eadd,esub,eneg,emul,escale,econj,madd,redV,qV,vadd,binAdd] at he |-
  grind

theorem inv_right (c d : R) (L U : Elt R) (red q : C -> R) (a : G C R) :
  mul c d L U red q a (inv c d L U red q a)=one := by
  cases a with | mk ah aw az =>
  cases L; cases U; cases ah
  rcases aw with ⟨⟨aw0,aw1⟩,ae,af⟩
  cases az
  simp [mul,inv,one,vadd,vneg,vzero,mzero,ezero,madd,mneg,B,gamma,redV,F,QY,FX,FY,qV,getX,getY,eadd,eneg,emul,escale,econj]
  grind

theorem one_left (c d : R) (L U : Elt R) (red q : C -> R) (h0 : red 0 = 0) (a : G C R) :
    mul c d L U red q one a=a := by
  cases a with | mk ah aw az =>
  cases L; cases U; cases ah
  rcases aw with ⟨⟨aw0,aw1⟩,ae,af⟩
  cases az
  simp [mul,one,vadd,vzero,mzero,ezero,madd,B,gamma,redV,F,QY,FX,FY,qV,getX,getY,eadd,emul,escale,econj,h0]
  grind

theorem one_right (c d : R) (L U : Elt R) (red q : C -> R) (h0 : red 0 = 0) (hq0 : q 0 = 0) (a : G C R) :
    mul c d L U red q a one=a := by
  cases a with | mk ah aw az =>
  cases L; cases U; cases ah
  rcases aw with ⟨⟨aw0,aw1⟩,ae,af⟩
  cases az
  simp [mul,one,vadd,vzero,mzero,ezero,madd,B,gamma,redV,F,QY,FX,FY,qV,getX,getY,eadd,emul,escale,econj,h0,hq0]
  grind

theorem inv_left (c d : R) (L U : Elt R) (red q : C -> R)
    (hr : forall a b, red (a+b)=red a+red b)
    (hq : forall a b, q (a+b)=q a+q b+red a*red b)
    (h0 : red 0=0) (hq0 : q 0=0) (a : G C R) :
    mul c d L U red q (inv c d L U red q a) a=one := by
  have h := inv_right c d L U red q (inv c d L U red q a)
  calc
    mul c d L U red q (inv c d L U red q a) a =
        mul c d L U red q (inv c d L U red q a) (mul c d L U red q a one) := by rw [one_right c d L U red q h0 hq0]
    _ = mul c d L U red q (inv c d L U red q a) (mul c d L U red q a (mul c d L U red q (inv c d L U red q a) (inv c d L U red q (inv c d L U red q a)))) := by rw [h]
    _ = mul c d L U red q (mul c d L U red q (inv c d L U red q a) (mul c d L U red q a (inv c d L U red q a))) (inv c d L U red q (inv c d L U red q a)) := by rw [assoc c d L U red q hr hq, assoc c d L U red q hr hq]
    _ = one := by rw [inv_right c d L U red q a,one_right c d L U red q h0 hq0,h]

theorem red_neg (red : C -> R) (hr : forall a b, red (a+b)=red a+red b) (h0 : red 0 = 0) (a : C) : red (-a) = -red a := by
  have h := hr a (-a)
  have h' : a + -a = 0 := by grind
  rw [h',h0] at h
  grind

theorem comm_high_mid (c d : R) (L U : Elt R) (red q : C -> R)
    (hr : forall a b, red (a+b)=red a+red b) (h0 : red 0=0) (a b : G C R) :
    (comm c d L U red q a b).high=vzero /\ (comm c d L U red q a b).mid=beta c d (redV red a.high) (redV red b.high) := by
  cases a with | mk ah aw az =>
  cases b with | mk bh bw bz =>
  cases ah; cases bh
  rcases aw with ⟨⟨aw0,aw1⟩,ae,af⟩
  rcases bw with ⟨⟨bw0,bw1⟩,be,bf⟩
  simp [comm,mul,inv,vadd,vneg,vzero,redV,hr,red_neg red hr h0,B,beta,msub,madd,mneg,getX,getY,eadd,eneg,emul]
  grind

theorem comm_zero_high (c d : R) (L U : Elt R) (red q : C -> R)
    (hr : forall a b, red (a+b)=red a+red b)
    (hq : forall a b, q (a+b)=q a+q b+red a*red b)
    (h0 : red 0=0) (hq0 : q 0=0) (a b : G C R) (ha : a.high=vzero) :
    comm c d L U red q a b = ⟨vzero,mzero,gamma c d L U a.mid (redV red b.high)⟩ := by
  cases a with | mk ah aw az =>
  cases b with | mk bh bw bz =>
  simp only at ha
  subst ah
  have qneg : forall a, q (-a) = -q a+red a*red a := by
    intro a
    have h := hq a (-a)
    have h' : a + -a=0 := by grind
    rw [h',hq0,red_neg red hr h0] at h
    grind
  cases L; cases U; cases bh
  rcases aw with ⟨⟨aw0,aw1⟩,ae,af⟩
  rcases bw with ⟨⟨bw0,bw1⟩,be,bf⟩
  cases az; cases bz
  simp [comm,mul,inv,vadd,vneg,vzero,mzero,ezero,B,madd,mneg,gamma,redV,F,QY,FX,FY,qV,getX,getY,eadd,eneg,emul,escale,econj,hr,h0,hq0,red_neg red hr h0,qneg]
  grind

theorem triple (c d : R) (L U : Elt R) (red q : C -> R)
    (hr : forall a b, red (a+b)=red a+red b)
    (hq : forall a b, q (a+b)=q a+q b+red a*red b)
    (h0 : red 0=0) (hq0 : q 0=0) (a b z : G C R) :
    comm c d L U red q (comm c d L U red q a b) z = ⟨vzero,mzero,gamma c d L U (beta c d (redV red a.high) (redV red b.high)) (redV red z.high)⟩ := by
  have h := comm_high_mid c d L U red q hr h0 a b
  rw [comm_zero_high c d L U red q hr hq h0 hq0 _ z h.1, h.2]

-- Every bad graph plane forces this scalar identity, independent of prime.
theorem graph_elimination {E : Type} [Field E] (b bc u uc q qc s sc h : E)
    (hb : b ≠ 0) (hbc : bc ≠ 0) (hq : q ≠ 0) (hqc : qc ≠ 0)
    (hu : u*uc = -1) (hd : h=s*sc-q*qc)
    (h1 : b*q*s+1+u*h*qc=0) (h2 : b*q*q+u*h*sc=0)
    (h1c : bc*qc*sc+1+uc*h*q=0) (h2c : bc*qc*qc+uc*h*s=0) :
    h ≠ 0 /\ 1-h*h*h+b*bc*h*h*h*h*h=0 := by
  have hn : h ≠ 0 := by
    intro hz
    rw [hz] at h2
    grind
  have hs : sc + b*q*h=0 := by grind
  have hsc : s + bc*qc*h=0 := by grind
  have eq1 : q=u*h*h := by
    have e : b*q*(q-u*h*h)=0 := by grind
    grind
  have eq2 : qc=uc*h*h := by
    have e : bc*qc*(qc-uc*h*h)=0 := by grind
    grind
  have normq : q*qc = -(h*h*h*h) := by rw [eq1,eq2]; grind
  have norms : s*sc=b*bc*(q*qc)*h*h := by grind
  have hh' : h=b*bc*(-(h*h*h*h))*h*h-(-(h*h*h*h)) := by rw [← normq,← norms,← hd]
  clear hd h1 h2 h1c h2c hs hsc eq1 eq2 normq norms hb hbc hq hqc hu
  have hh : h*(1-h*h*h+b*bc*h*h*h*h*h)=0 := by grind
  clear hh'
  exact ⟨hn,by grind⟩

-- Concrete quadratic field F4 = F2[alpha]/(alpha^2+alpha+1).
abbrev G16384 := G (Fin 4) (Fin 2)
def red (a : Fin 4) : Fin 2 := ⟨a.val%2,by omega⟩
def qbin (a : Fin 4) : Fin 2 := ⟨(a.val/2)%2,by omega⟩
theorem red_add (a b : Fin 4) : red (a+b)=red a+red b := by decide +revert
theorem qbin_add (a b : Fin 4) : qbin (a+b)=qbin a+qbin b+red a*red b := by decide +revert
def unity : Elt (Fin 2) := ⟨1,0⟩
abbrev mul16384 : G16384 -> G16384 -> G16384 := mul 1 1 unity unity red qbin
abbrev inv16384 : G16384 -> G16384 := inv 1 1 unity unity red qbin
abbrev comm16384 : G16384 -> G16384 -> G16384 := comm 1 1 unity unity red qbin
abbrev delta16384 (a : G16384) : Vec (Fin 2) := redV red a.high

theorem assoc16384 (a b c : G16384) : mul16384 (mul16384 a b) c=mul16384 a (mul16384 b c) :=
  assoc 1 1 unity unity red qbin red_add qbin_add a b c
theorem one_left16384 (a : G16384) : mul16384 one a=a := one_left 1 1 unity unity red qbin (by decide) a
theorem one_right16384 (a : G16384) : mul16384 a one=a := one_right 1 1 unity unity red qbin (by decide) (by decide) a
theorem inv_left16384 (a : G16384) : mul16384 (inv16384 a) a=one := inv_left 1 1 unity unity red qbin red_add qbin_add (by decide) (by decide) a
theorem inv_right16384 (a : G16384) : mul16384 a (inv16384 a)=one := inv_right 1 1 unity unity red qbin a

theorem high_mul16384 (a b : G16384) : (mul16384 a b).high=vadd a.high b.high := rfl
theorem high_surj16384 (t : Vec (Fin 4)) : Exists (fun a : G16384 => a.high=t) :=
  Exists.intro (G.mk t mzero ezero) rfl
theorem delta_mul16384 (a b : G16384) : delta16384 (mul16384 a b)=vadd (delta16384 a) (delta16384 b) :=
  redV_add red red_add a.high b.high

theorem redzero_double (a : Fin 4) : red a=0 -> a+a=0 := by decide +revert
theorem binary_double (a : Fin 2) : a+a=0 := by decide +revert

theorem kernel_square16384 (a : G16384) (h : delta16384 a=vzero) : mul16384 a a=one := by
  cases a with | mk ah aw az =>
  cases ah
  rcases aw with ⟨⟨aw0,aw1⟩,ae,af⟩
  cases az
  simp [delta16384,redV,vzero] at h
  simp [mul16384,mul,vadd,B,gamma,redV,F,QY,FX,FY,qV,one,vzero,mzero,ezero,madd,emul,eadd,escale,econj,getX,getY,h.1,h.2.1,h.2.2.1,h.2.2.2,
    unity,binary_double,redzero_double]
  grind

theorem independent_triple (a b : Vec (Fin 2))
    (ha : Not (a=vzero)) (hb : Not (b=vzero)) (hab : Not (a=b)) :
    Not (gamma 1 1 unity unity (beta 1 1 a b) a=ezero) ∨ Not (gamma 1 1 unity unity (beta 1 1 a b) b=ezero) := by
  cases a; cases b; revert ha hb hab; decide +revert

theorem triple_obstruction16384 (a b : G16384) (ha : Not (delta16384 a=vzero))
    (hb : Not (delta16384 b=vzero)) (hab : Not (delta16384 a=delta16384 b)) :
    Not (comm16384 (comm16384 a b) a=one) ∨ Not (comm16384 (comm16384 a b) b=one) := by
  have h := independent_triple (delta16384 a) (delta16384 b) ha hb hab
  rcases h with ha'|hb'
  · left; intro he; have ht := congrArg G.top he
    change (comm (1 : Fin 2) 1 unity unity red qbin (comm 1 1 unity unity red qbin a b) a).top = ezero at ht
    rw [triple 1 1 unity unity red qbin red_add qbin_add (by decide) (by decide)] at ht
    exact ha' ht
  · right; intro he; have ht := congrArg G.top he
    change (comm (1 : Fin 2) 1 unity unity red qbin (comm 1 1 unity unity red qbin a b) b).top = ezero at ht
    rw [triple 1 1 unity unity red qbin red_add qbin_add (by decide) (by decide)] at ht
    exact hb' ht

def targetAdd (a b : Fin 4 × Fin 4) : Fin 4 × Fin 4 := (a.1+b.1,a.2+b.2)
theorem vadd_self_binary (a : Vec (Fin 2)) : vadd a a=vzero := by cases a; simp [vadd,vzero,binary_double]

theorem no_class_two_rank_two_quotient16384
    (S : G16384 -> Prop) (f : G16384 -> Fin 4 × Fin 4)
    (closed : forall x y, S x -> S y -> S (mul16384 x y))
    (hom : forall x y, S x -> S y -> f (mul16384 x y)=targetAdd (f x) (f y))
    (idmap : f one=(0,0))
    (class2 : forall x y z, S x -> S y -> S z -> comm16384 (comm16384 x y) z=one)
    (surj : forall t, Exists (fun x => S x /\ f x=t)) : False := by
  have h1 := surj (1,0)
  cases h1 with | intro x hx =>
  have h2 := surj (0,1)
  cases h2 with | intro y hy =>
  have key : forall z, S z -> delta16384 z=vzero -> targetAdd (f z) (f z)=(0,0) := by
    intro z hz hdz
    rw [← hom z z hz hz,kernel_square16384 z hdz,idmap]
  have dx : Not (delta16384 x=vzero) := by
    intro h
    have e := key x hx.1 h
    rw [hx.2] at e
    exact (by decide : Not (targetAdd (1,0) (1,0)=(0,0))) e
  have dy : Not (delta16384 y=vzero) := by
    intro h
    have e := key y hy.1 h
    rw [hy.2] at e
    exact (by decide : Not (targetAdd (0,1) (0,1)=(0,0))) e
  have dxy : Not (delta16384 x=delta16384 y) := by
    intro h
    have hd : delta16384 (mul16384 x y)=vzero := by rw [delta_mul16384,h,vadd_self_binary]
    have e := key (mul16384 x y) (closed x y hx.1 hy.1) hd
    rw [hom x y hx.1 hy.1,hx.2,hy.2] at e
    exact (by decide : Not (targetAdd (targetAdd (1,0) (0,1)) (targetAdd (1,0) (0,1))=(0,0))) e
  rcases triple_obstruction16384 x y dx dy dxy with h|h
  · exact h (class2 x y x hx.1 hy.1 hx.1)
  · exact h (class2 x y y hx.1 hy.1 hy.1)

-- Cardinality via mixed radix, without enumerating group multiplication.
def pack16384 (a : G16384) : Fin 16384 :=
  ⟨a.high.x0.val+4*a.high.x1.val+16*a.high.y0.val+64*a.high.y1.val+
    256*a.mid.w.a.val+512*a.mid.w.b.val+1024*a.mid.e.val+2048*a.mid.f.val+
    4096*a.top.a.val+8192*a.top.b.val,by omega⟩
def unpack16384 (a : Fin 16384) : G16384 :=
  ⟨⟨⟨a.val%4,by omega⟩,⟨(a.val/4)%4,by omega⟩,⟨(a.val/16)%4,by omega⟩,⟨(a.val/64)%4,by omega⟩⟩,
   ⟨⟨⟨(a.val/256)%2,by omega⟩,⟨(a.val/512)%2,by omega⟩⟩,⟨(a.val/1024)%2,by omega⟩,⟨(a.val/2048)%2,by omega⟩⟩,
   ⟨⟨(a.val/4096)%2,by omega⟩,⟨(a.val/8192)%2,by omega⟩⟩⟩
theorem pack_unpack16384 (a : Fin 16384) : pack16384 (unpack16384 a)=a := by
  apply Fin.ext
  simp [pack16384,unpack16384]
  omega
theorem unpack_pack16384 (a : G16384) : unpack16384 (pack16384 a)=a := by
  rcases a with ⟨⟨x0,x1,y0,y1⟩,⟨⟨w0,w1⟩,e,f⟩,⟨t0,t1⟩⟩
  simp [pack16384,unpack16384,Fin.ext_iff]
  omega

#print axioms graph_elimination
#print axioms assoc16384
#print axioms high_surj16384
#print axioms kernel_square16384
#print axioms triple_obstruction16384
#print axioms no_class_two_rank_two_quotient16384
#print axioms pack_unpack16384
#print axioms unpack_pack16384

#print axioms cocycle
#print axioms jacobi
#print axioms assoc
#print axioms inv_right
#print axioms inv_left
#print axioms comm_high_mid
#print axioms comm_zero_high
#print axioms triple
end HalasiRankFour40
