import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace HalasiRankThree40
open Lean.Grind

structure Vec (R : Type) where
  x : R
  y : R
  z : R
  deriving DecidableEq, Repr

variable {R : Type} [CommRing R]
def vzero : Vec R := .mk 0 0 0
def vadd (a b : Vec R) : Vec R := .mk (a.x+b.x) (a.y+b.y) (a.z+b.z)
def vneg (a : Vec R) : Vec R := .mk (-a.x) (-a.y) (-a.z)
def vsub (a b : Vec R) := vadd a (vneg b)
def B (a b : Vec R) : Vec R := .mk (a.y*b.z) (-a.x*b.z) (a.x*b.y)
def beta (a b : Vec R) : Vec R := vsub (B a b) (B b a)
def gamma (u v : R) (w a : Vec R) : R := u*w.x*a.z + w.y*(a.x+v*a.z) + w.z*a.y

def F (u v : R) (a b qb : Vec R) : R :=
  (u*a.y-v*a.x)*qb.z+a.x*qb.y+a.x*a.z*b.x+a.z*qb.x

def binAdd (a b qa qb : Vec R) : Vec R :=
  .mk (qa.x+qb.x+a.x*b.x) (qa.y+qb.y+a.y*b.y) (qa.z+qb.z+a.z*b.z)

-- All-prime cocycle identity with abstract binomial-coordinate addition law.
theorem cocycle (u v : R) (a b c qb qc : Vec R) :
    F u v b c qc - F u v (vadd a b) c qc +
    F u v a (vadd b c) (binAdd b c qb qc) - F u v a b qb =
      gamma u v (B a b) c := by
  cases a; cases b; cases c; cases qb; cases qc
  simp [F, B, gamma, vadd, binAdd]
  grind

-- The cyclic sum identity is the degree-three Jacobi identity.
theorem jacobi (u v : R) (a b c : Vec R) :
    gamma u v (beta a b) c + gamma u v (beta b c) a + gamma u v (beta c a) b = 0 := by
  cases a; cases b; cases c
  simp [gamma,beta,vsub,vadd,vneg,B]
  grind

structure G (C R : Type) where
  high : Vec C
  mid : Vec R
  top : R
  deriving DecidableEq, Repr

variable {C : Type} [CommRing C]
def redV (red : C -> R) (a : Vec C) : Vec R := .mk (red a.x) (red a.y) (red a.z)
def qV (q : C -> R) (a : Vec C) : Vec R := .mk (q a.x) (q a.y) (q a.z)

def one : G C R := .mk vzero vzero 0

def mul (u v : R) (red q : C -> R) (a b : G C R) : G C R :=
  .mk (vadd a.high b.high) (vadd (vadd a.mid b.mid) (B (redV red a.high) (redV red b.high)))
    (a.top+b.top+gamma u v a.mid (redV red b.high)+F u v (redV red a.high) (redV red b.high) (qV q b.high))

def inv (u v : R) (red q : C -> R) (a : G C R) : G C R :=
  .mk (vneg a.high) (vneg (vadd a.mid (B (redV red a.high) (redV red (vneg a.high)))))
    (-a.top-gamma u v a.mid (redV red (vneg a.high))-F u v (redV red a.high) (redV red (vneg a.high)) (qV q (vneg a.high)))

def comm (u v : R) (red q : C -> R) (a b : G C R) : G C R :=
  mul u v red q (mul u v red q (mul u v red q (inv u v red q a) (inv u v red q b)) a) b

theorem redV_add (red : C -> R) (h : forall a b, red (a+b)=red a+red b) (a b : Vec C) :
    redV red (vadd a b)=vadd (redV red a) (redV red b) := by
  cases a; cases b; simp [redV,vadd,h]

theorem qV_add (red q : C -> R) (h : forall a b, q (a+b)=q a+q b+red a*red b) (a b : Vec C) :
    qV q (vadd a b)=binAdd (redV red a) (redV red b) (qV q a) (qV q b) := by
  cases a; cases b; simp [redV,qV,vadd,binAdd,h]

theorem assoc (u v : R) (red q : C -> R)
    (hred : forall a b, red (a+b)=red a+red b)
    (hq : forall a b, q (a+b)=q a+q b+red a*red b)
    (a b c : G C R) : mul u v red q (mul u v red q a b) c=mul u v red q a (mul u v red q b c) := by
  cases a with | mk ah aw az =>
  cases b with | mk bh bw bz =>
  cases c with | mk ch cw cz =>
  simp only [mul,redV_add red hred,qV_add red q hq]
  have he := cocycle u v (redV red ah) (redV red bh) (redV red ch) (qV q bh) (qV q ch)
  cases ah; cases bh; cases ch; cases aw; cases bw; cases cw
  simp [vadd,B,gamma,redV,F,binAdd,qV] at he |-
  grind

theorem inv_right (u v : R) (red q : C -> R) (a : G C R) :
    mul u v red q a (inv u v red q a)=one := by
  cases a with | mk ah aw az =>
  cases ah; cases aw
  simp [mul,inv,one,vadd,vneg,vzero,B,gamma,redV,F,qV]
  grind

theorem one_left (u v : R) (red q : C -> R) (h0 : red 0 = 0) (a : G C R) :
    mul u v red q one a=a := by
  cases a with | mk ah aw az =>
  cases ah; cases aw
  simp [mul,one,vadd,vzero,B,gamma,redV,F,qV,h0]
  grind

theorem one_right (u v : R) (red q : C -> R) (h0 : red 0 = 0) (hq0 : q 0 = 0) (a : G C R) :
    mul u v red q a one=a := by
  cases a with | mk ah aw az =>
  cases ah; cases aw
  simp [mul,one,vadd,vzero,B,gamma,redV,F,qV,h0,hq0]
  grind

theorem inv_left (u v : R) (red q : C -> R)
    (hr : forall a b, red (a+b)=red a+red b)
    (hq : forall a b, q (a+b)=q a+q b+red a*red b)
    (h0 : red 0 = 0) (hq0 : q 0 = 0) (a : G C R) :
    mul u v red q (inv u v red q a) a=one := by
  have h := inv_right u v red q (inv u v red q a)
  calc
    mul u v red q (inv u v red q a) a =
        mul u v red q (inv u v red q a) (mul u v red q a one) := by rw [one_right u v red q h0 hq0]
    _ = mul u v red q (inv u v red q a) (mul u v red q a (mul u v red q (inv u v red q a) (inv u v red q (inv u v red q a)))) := by rw [h]
    _ = mul u v red q (mul u v red q (inv u v red q a) (mul u v red q a (inv u v red q a))) (inv u v red q (inv u v red q a)) := by rw [assoc u v red q hr hq, assoc u v red q hr hq]
    _ = one := by rw [inv_right u v red q a,one_right u v red q h0 hq0,h]

-- The abstract first-coordinate and middle-coordinate commutator calculation.
theorem red_neg (red : C -> R) (hr : forall a b, red (a+b)=red a+red b) (h0 : red 0 = 0) (a : C) :
    red (-a) = -red a := by
  have h := hr a (-a)
  have h' : a + -a = 0 := by grind
  rw [h',h0] at h
  grind

theorem comm_high_mid (u v : R) (red q : C -> R)
    (hr : forall a b, red (a+b)=red a+red b) (h0 : red 0 = 0) (a b : G C R) :
    (comm u v red q a b).high=vzero /\ (comm u v red q a b).mid=beta (redV red a.high) (redV red b.high) := by
  cases a with | mk ah aw az =>
  cases b with | mk bh bw bz =>
  cases ah; cases bh; cases aw; cases bw
  simp [comm,mul,inv,vadd,vneg,vzero,redV,hr,red_neg red hr h0,B,beta,vsub]
  grind

-- Commuting an element with high coordinate zero with another arbitrary
-- element is central, and the top coordinate is exactly gamma(mid,red(high)).
theorem comm_zero_high (u v : R) (red q : C -> R)
    (hr : forall a b, red (a+b)=red a+red b)
    (hq : forall a b, q (a+b)=q a+q b+red a*red b)
    (h0 : red 0 = 0) (hq0 : q 0 = 0) (a b : G C R) (ha : a.high=vzero) :
    comm u v red q a b = .mk vzero vzero (gamma u v a.mid (redV red b.high)) := by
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
  cases aw; cases bh; cases bw
  simp [comm,mul,inv,vadd,vneg,vzero,B,gamma,redV,F,qV,hr,h0,hq0,red_neg red hr h0,qneg]
  grind

theorem triple (u v : R) (red q : C -> R)
    (hr : forall a b, red (a+b)=red a+red b)
    (hq : forall a b, q (a+b)=q a+q b+red a*red b)
    (h0 : red 0 = 0) (hq0 : q 0 = 0) (a b c : G C R) :
    comm u v red q (comm u v red q a b) c = .mk vzero vzero (gamma u v (beta (redV red a.high) (redV red b.high)) (redV red c.high)) := by
  have h := comm_high_mid u v red q hr h0 a b
  rw [comm_zero_high u v red q hr hq h0 hq0 _ c h.1, h.2]

-- Binary instance: C4^3 x F2^3 x F2, hence order 1024.
abbrev G1024 := G (Fin 4) (Fin 2)
def red (a : Fin 4) : Fin 2 := .mk (a.val%2) (by omega)
def qbin (a : Fin 4) : Fin 2 := .mk ((a.val/2)%2) (by omega)
theorem red_add (a b : Fin 4) : red (a+b)=red a+red b := by decide +revert
theorem qbin_add (a b : Fin 4) : qbin (a+b)=qbin a+qbin b+red a*red b := by decide +revert
abbrev mul1024 : G1024 -> G1024 -> G1024 := mul (1 : Fin 2) 1 red qbin
abbrev inv1024 : G1024 -> G1024 := inv (1 : Fin 2) 1 red qbin
abbrev comm1024 : G1024 -> G1024 -> G1024 := comm (1 : Fin 2) 1 red qbin
abbrev delta1024 (a : G1024) : Vec (Fin 2) := redV red a.high

theorem assoc1024 (a b c : G1024) : mul1024 (mul1024 a b) c=mul1024 a (mul1024 b c) :=
  assoc 1 1 red qbin red_add qbin_add a b c
theorem one_left1024 (a : G1024) : mul1024 one a=a := one_left 1 1 red qbin (by decide) a
theorem one_right1024 (a : G1024) : mul1024 a one=a := one_right 1 1 red qbin (by decide) (by decide) a
theorem inv_left1024 (a : G1024) : mul1024 (inv1024 a) a=one := inv_left 1 1 red qbin red_add qbin_add (by decide) (by decide) a
theorem inv_right1024 (a : G1024) : mul1024 a (inv1024 a)=one := inv_right 1 1 red qbin a

theorem high_mul1024 (a b : G1024) : (mul1024 a b).high=vadd a.high b.high := rfl
theorem high_surj1024 (t : Vec (Fin 4)) : Exists (fun a : G1024 => a.high=t) :=
  Exists.intro (G.mk t vzero 0) rfl

theorem delta_mul1024 (a b : G1024) : delta1024 (mul1024 a b)=vadd (delta1024 a) (delta1024 b) :=
  redV_add red red_add a.high b.high

-- A kernel element has square 1; proof separates the high coordinates
-- from the unconstrained middle and top coordinates.
theorem kernel_square1024 (a : G1024) (h : delta1024 a=vzero) : mul1024 a a=one := by
  cases a with | mk ah aw az =>
  cases ah; cases aw
  simp [delta1024,redV,vzero] at h
  simp [mul1024,mul,vadd,B,gamma,redV,F,qV,one,vzero,h.1,h.2.1,h.2.2]
  all_goals revert h; decide +revert

-- Exact check of the two triple commutators for any independent pair of
-- residues in F2^3. There are just 42 ordered independent pairs.
theorem independent_triple (a b : Vec (Fin 2))
    (ha : Not (a=vzero)) (hb : Not (b=vzero)) (hab : Not (a=b)) :
    Not (gamma 1 1 (beta a b) a=0) ∨ Not (gamma 1 1 (beta a b) b=0) := by
  cases a; cases b; revert ha hb hab; decide +revert

theorem triple_obstruction1024 (a b : G1024) (ha : Not (delta1024 a=vzero))
    (hb : Not (delta1024 b=vzero)) (hab : Not (delta1024 a=delta1024 b)) :
    Not (comm1024 (comm1024 a b) a=one) ∨ Not (comm1024 (comm1024 a b) b=one) := by
  have h := independent_triple (delta1024 a) (delta1024 b) ha hb hab
  rcases h with ha'|hb'
  . left; intro he; have ht := congrArg G.top he
    change (comm (1 : Fin 2) 1 red qbin (comm 1 1 red qbin a b) a).top = 0 at ht
    rw [triple 1 1 red qbin red_add qbin_add (by decide) (by decide)] at ht
    exact ha' ht
  . right; intro he; have ht := congrArg G.top he
    change (comm (1 : Fin 2) 1 red qbin (comm 1 1 red qbin a b) b).top = 0 at ht
    rw [triple 1 1 red qbin red_add qbin_add (by decide) (by decide)] at ht
    exact hb' ht

def targetAdd (a b : Fin 4 × Fin 4) : Fin 4 × Fin 4 := (a.1+b.1,a.2+b.2)

theorem vadd_self_binary (a : Vec (Fin 2)) : vadd a a=vzero := by cases a; decide +revert

-- Quantifies over arbitrary subgroup maps, not just the given projection.
theorem no_class_two_rank_two_quotient1024
    (S : G1024 -> Prop) (f : G1024 -> Fin 4 × Fin 4)
    (closed : forall x y, S x -> S y -> S (mul1024 x y))
    (hom : forall x y, S x -> S y -> f (mul1024 x y)=targetAdd (f x) (f y))
    (idmap : f one=(0,0))
    (class2 : forall x y z, S x -> S y -> S z -> comm1024 (comm1024 x y) z=one)
    (surj : forall t, Exists (fun x => S x /\ f x=t)) : False := by
  have h1 := surj (1,0)
  cases h1 with | intro x hx =>
  have h2 := surj (0,1)
  cases h2 with | intro y hy =>
  have key : forall z, S z -> delta1024 z=vzero -> targetAdd (f z) (f z)=(0,0) := by
    intro z hz hdz
    rw [← hom z z hz hz,kernel_square1024 z hdz,idmap]
  have dx : Not (delta1024 x=vzero) := by
    intro h
    have e := key x hx.1 h
    rw [hx.2] at e
    exact (by decide : Not (targetAdd (1,0) (1,0)=(0,0))) e
  have dy : Not (delta1024 y=vzero) := by
    intro h
    have e := key y hy.1 h
    rw [hy.2] at e
    exact (by decide : Not (targetAdd (0,1) (0,1)=(0,0))) e
  have dxy : Not (delta1024 x=delta1024 y) := by
    intro h
    have hd : delta1024 (mul1024 x y)=vzero := by rw [delta_mul1024,h,vadd_self_binary]
    have e := key (mul1024 x y) (closed x y hx.1 hy.1) hd
    rw [hom x y hx.1 hy.1,hx.2,hy.2] at e
    exact (by decide : Not (targetAdd (targetAdd (1,0) (0,1)) (targetAdd (1,0) (0,1))=(0,0))) e
  rcases triple_obstruction1024 x y dx dy dxy with h|h
  . exact h (class2 x y x hx.1 hy.1 hx.1)
  . exact h (class2 x y y hx.1 hy.1 hy.1)

-- Explicit cardinality witness, positional binary encoding.
def pack1024 (a : G1024) : Fin 1024 :=
  .mk (a.high.x.val+4*a.high.y.val+16*a.high.z.val+
    64*a.mid.x.val+128*a.mid.y.val+256*a.mid.z.val+512*a.top.val) (by omega)
def unpack1024 (a : Fin 1024) : G1024 :=
  .mk (.mk (.mk (a.val%4) (by omega)) (.mk ((a.val/4)%4) (by omega)) (.mk ((a.val/16)%4) (by omega)))
    (.mk (.mk ((a.val/64)%2) (by omega)) (.mk ((a.val/128)%2) (by omega)) (.mk ((a.val/256)%2) (by omega)))
    (.mk ((a.val/512)%2) (by omega))
theorem pack_unpack1024 (a : Fin 1024) : pack1024 (unpack1024 a)=a := by decide +revert
theorem unpack_pack1024 (a : G1024) : unpack1024 (pack1024 a)=a := by
  cases a with | mk ah aw az =>
  cases ah; cases aw
  decide +revert

#print axioms assoc1024
#print axioms kernel_square1024
#print axioms triple_obstruction1024
#print axioms no_class_two_rank_two_quotient1024
#print axioms pack_unpack1024
#print axioms unpack_pack1024
#print axioms cocycle
#print axioms jacobi
#print axioms assoc
#print axioms inv_right
#print axioms inv_left
#print axioms comm_high_mid
#print axioms comm_zero_high
#print axioms triple
end HalasiRankThree40
