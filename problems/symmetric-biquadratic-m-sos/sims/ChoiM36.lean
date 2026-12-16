import Std
open Lean.Grind Std
namespace ChoiM36
set_option linter.unusedSectionVars false

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- A finite-coordinate Euclidean model over an ordered field.
abbrev Vec (R : Type) (n : Nat) := Fin n → R

def vsum : {n : Nat} → Vec R n → R
  | 0, _ => 0
  | n+1, f => f 0 + vsum (fun i : Fin n => f i.succ)

def dot {n : Nat} (x y : Vec R n) : R := vsum (fun i => x i * y i)
def normSq {n : Nat} (x : Vec R n) : R := dot x x
def zeroV {n : Nat} : Vec R n := fun _ => 0
def addV {n : Nat} (x y : Vec R n) : Vec R n := fun i => x i + y i
def scaleV {n : Nat} (a : R) (x : Vec R n) : Vec R n := fun i => a * x i
def subV {n : Nat} (x y : Vec R n) : Vec R n := addV x (scaleV (-1) y)

theorem sq_nonneg (a : R) : 0 ≤ a*a := by
  rcases (Std.le_total (a := (0 : R)) (b := a)) with h | h
  · exact OrderedRing.mul_nonneg h h
  · exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos h h

theorem vsum_add {n : Nat} (f g : Vec R n) :
    vsum (fun i => f i + g i) = vsum f + vsum g := by
  induction n with
  | zero => simp [vsum]; grind
  | succ n ih =>
    simp only [vsum]
    rw [ih]
    grind

theorem vsum_scale {n : Nat} (a : R) (f : Vec R n) :
    vsum (fun i => a * f i) = a * vsum f := by
  induction n with
  | zero => simp [vsum]; grind
  | succ n ih =>
    simp only [vsum]
    rw [ih]
    grind

theorem vsum_zero (n : Nat) : vsum (fun _ : Fin n => (0:R)) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [vsum, ih]; grind

theorem vsum_nonneg {n : Nat} (f : Vec R n) (h : ∀ i, 0 ≤ f i) : 0 ≤ vsum f := by
  induction n with
  | zero => simp only [vsum]; grind
  | succ n ih =>
    simp only [vsum]
    have ht := ih (fun i : Fin n => f i.succ) (fun i => h i.succ)
    have hh := h 0
    grind

theorem vsum_eq_zero_nonneg {n : Nat} (f : Vec R n) (h : ∀ i, 0 ≤ f i)
    (hz : vsum f = 0) : ∀ i, f i = 0 := by
  induction n with
  | zero => intro i; exact Fin.elim0 i
  | succ n ih =>
    simp only [vsum] at hz
    have ht := vsum_nonneg (fun i : Fin n => f i.succ) (fun i => h i.succ)
    have hh := h 0
    have h0 : f 0 = 0 := by grind
    have htail : vsum (fun i : Fin n => f i.succ) = 0 := by grind
    exact Fin.cases h0 (ih _ (fun i => h i.succ) htail)

theorem dot_comm {n : Nat} (x y : Vec R n) : dot x y = dot y x := by
  unfold dot
  congr 1
  funext i
  grind

theorem dot_add {n : Nat} (x y z : Vec R n) :
    dot (addV x y) z = dot x z + dot y z := by
  unfold dot addV
  have he : (fun i => (x i + y i) * z i) = (fun i => x i * z i + y i * z i) := by
    funext i; grind
  rw [he, vsum_add]

theorem dot_scale {n : Nat} (a : R) (x y : Vec R n) :
    dot (scaleV a x) y = a * dot x y := by
  unfold dot scaleV
  have he : (fun i => a * x i * y i) = (fun i => a * (x i * y i)) := by
    funext i; grind
  rw [he, vsum_scale]

theorem dot_add_right {n : Nat} (x y z : Vec R n) :
    dot x (addV y z) = dot x y + dot x z := by
  rw [dot_comm x (addV y z), dot_add, dot_comm y x, dot_comm z x]

theorem dot_scale_right {n : Nat} (a : R) (x y : Vec R n) :
    dot x (scaleV a y) = a * dot x y := by
  rw [dot_comm x (scaleV a y), dot_scale, dot_comm y x]

theorem dot_zero {n : Nat} (x : Vec R n) : dot zeroV x = 0 := by
  unfold dot zeroV
  have he : (fun i : Fin n => (0:R) * x i) = (fun _ => 0) := by funext i; grind
  rw [he, vsum_zero]

theorem norm_nonneg {n : Nat} (x : Vec R n) : 0 ≤ normSq x :=
  vsum_nonneg _ (fun i => sq_nonneg (x i))

theorem norm_zero {n : Nat} (x : Vec R n) (h : normSq x = 0) : x = zeroV := by
  have h' := vsum_eq_zero_nonneg (fun i => x i * x i) (fun i => sq_nonneg (x i)) h
  funext i
  have hi := h' i
  change x i = 0
  grind

theorem norm_pos {n : Nat} (x : Vec R n) (h : x ≠ zeroV) : 0 < normSq x := by
  have hn := norm_nonneg x
  have hz : normSq x ≠ 0 := fun h0 => h (norm_zero x h0)
  grind

theorem norm_scale {n : Nat} (a : R) (x : Vec R n) :
    normSq (scaleV a x) = a*a*normSq x := by
  unfold normSq
  rw [dot_scale, dot_scale_right]
  grind

theorem norm_add {n : Nat} (x y : Vec R n) :
    normSq (addV x y) = normSq x + 2*dot x y + normSq y := by
  unfold normSq
  rw [dot_add, dot_add_right, dot_add_right, dot_comm y x]
  grind

theorem norm_sub {n : Nat} (x y : Vec R n) :
    normSq (subV x y) = normSq x - 2*dot x y + normSq y := by
  unfold subV
  rw [norm_add, dot_scale_right, norm_scale]
  grind

theorem dot_sub {n : Nat} (x y z : Vec R n) :
    dot (subV x y) z = dot x z - dot y z := by
  unfold subV
  rw [dot_add, dot_scale]
  grind


-- The cyclic cubic AM-GM inequality, with no roots or compactness needed.
theorem cyclic_cubic (a b c : R) (ha : 0<=a) (hb : 0<=b) (hc : 0<=c) :
    0 <= a*a*b+b*b*c+c*c*a-3*a*b*c := by
  have aux : forall (u v w : R), 0<=u -> 0<=v -> 0<=w ->
      0 <= (w+u)*(w+u)*(w+v)+(w+v)*(w+v)*w+w*w*(w+u)-3*(w+u)*(w+v)*w := by
    intro u v w hu hv hw
    have hs := sq_nonneg (u-v)
    have hp := OrderedRing.mul_nonneg hu hv
    have hq : 0<=u*u-u*v+v*v := by grind
    have h1 := OrderedRing.mul_nonneg hw hq
    have h2 := OrderedRing.mul_nonneg (sq_nonneg u) hv
    grind
  by_cases hca : c<=a
  · by_cases hcb : c<=b
    · have h := aux (a-c) (b-c) c (by grind) (by grind) hc
      grind
    · have h := aux (c-b) (a-b) b (by grind) (by grind) hb
      grind
  · by_cases hab : a<=b
    · have h := aux (b-a) (c-a) a (by grind) (by grind) ha
      grind
    · have h := aux (c-b) (a-b) b (by grind) (by grind) hb
      grind

-- Literal classical cyclic Choi form; variables in source order.
def choi (a b c u v w : R) : R :=
  a*a*u*u+b*b*v*v+c*c*w*w+a*a*v*v+b*b*w*w+c*c*u*u
  -2*(a*b*u*v+b*c*v*w+c*a*w*u)

theorem choi_psd (a b c u v w : R) : 0<=choi a b c u v w := by
  let A:=a*a; let B:=b*b; let C:=c*c
  let d1:=2*A+C; let d2:=2*B+A; let d3:=2*C+B
  have hA : 0<=A := sq_nonneg a
  have hB : 0<=B := sq_nonneg b
  have hC : 0<=C := sq_nonneg c
  have hd1 : 0<=d1 := by dsimp [d1]; grind
  have hd2 : 0<=d2 := by dsimp [d2]; grind
  have hd3 : 0<=d3 := by dsimp [d3]; grind
  by_cases h1 : d1=0
  · have ha : a=0 := by
      dsimp [d1,A,C] at h1
      have hn1 := sq_nonneg a
      have hn2 := sq_nonneg c
      have hz : a*a=0 := by grind
      grind
    have hc : c=0 := by
      dsimp [d1,A,C] at h1
      have hn1 := sq_nonneg a
      have hn2 := sq_nonneg c
      have hz : c*c=0 := by grind
      grind
    simp [choi,ha,hc]
    have hv := sq_nonneg (b*v)
    have hw := sq_nonneg (b*w)
    grind
  by_cases h2 : d2=0
  · have ha : a=0 := by
      dsimp [d2,A,B] at h2
      have hn1 := sq_nonneg a
      have hn2 := sq_nonneg b
      have hz : a*a=0 := by grind
      grind
    have hb : b=0 := by
      dsimp [d2,A,B] at h2
      have hn1 := sq_nonneg a
      have hn2 := sq_nonneg b
      have hz : b*b=0 := by grind
      grind
    simp [choi,ha,hb]
    have hu := sq_nonneg (c*u)
    have hw := sq_nonneg (c*w)
    grind
  by_cases h3 : d3=0
  · have hb : b=0 := by
      dsimp [d3,B,C] at h3
      have hn1 := sq_nonneg b
      have hn2 := sq_nonneg c
      have hz : b*b=0 := by grind
      grind
    have hc : c=0 := by
      dsimp [d3,B,C] at h3
      have hn1 := sq_nonneg b
      have hn2 := sq_nonneg c
      have hz : c*c=0 := by grind
      grind
    simp [choi,hb,hc]
    have hu := sq_nonneg (a*u)
    have hv := sq_nonneg (a*v)
    grind
  have hp1 : 0<d1 := by grind
  have hp2 : 0<d2 := by grind
  have hp3 : 0<d3 := by grind
  have hp := OrderedRing.mul_pos (OrderedRing.mul_pos hp1 hp2) hp3
  let S:=d1*u*u+d2*v*v+d3*w*w
  have hS : 0<=S := by
    have hu := OrderedRing.mul_nonneg hd1 (sq_nonneg u)
    have hv := OrderedRing.mul_nonneg hd2 (sq_nonneg v)
    have hw := OrderedRing.mul_nonneg hd3 (sq_nonneg w)
    dsimp [S]; grind
  have hgap : 0<=d1*d2*d3-(A*d2*d3+B*d1*d3+C*d1*d2) := by
    have H := cyclic_cubic A B C hA hB hC
    dsimp [d1,d2,d3]
    grind
  have hmain := OrderedRing.mul_nonneg hgap hS
  have h12 := OrderedRing.mul_nonneg hd3 (sq_nonneg (a*d2*v-b*d1*u))
  have h13 := OrderedRing.mul_nonneg hd2 (sq_nonneg (a*d3*w-c*d1*u))
  have h23 := OrderedRing.mul_nonneg hd1 (sq_nonneg (b*d3*w-c*d2*v))
  have hid : d1*d2*d3*choi a b c u v w =
      (d1*d2*d3-(A*d2*d3+B*d1*d3+C*d1*d2))*S+
      d3*(a*d2*v-b*d1*u)*(a*d2*v-b*d1*u)+
      d2*(a*d3*w-c*d1*u)*(a*d3*w-c*d1*u)+
      d1*(b*d3*w-c*d2*v)*(b*d3*w-c*d2*v) := by
    dsimp [d1,d2,d3,S,A,B,C,choi]
    grind
  have hnon : 0<=d1*d2*d3*choi a b c u v w := by grind
  by_cases hn : 0<=choi a b c u v w
  · exact hn
  · have hh := OrderedRing.mul_pos hp (show 0< -choi a b c u v w by grind)
    grind

-- Arbitrary finite number of squares: nine coefficient vectors, no symmetry restriction.
structure Coeff (R : Type) (n : Nat) where
  c11 : Vec R n
  c12 : Vec R n
  c13 : Vec R n
  c21 : Vec R n
  c22 : Vec R n
  c23 : Vec R n
  c31 : Vec R n
  c32 : Vec R n
  c33 : Vec R n

def Coeff.eval {n : Nat} (d : Coeff R n) (a b c u v w : R) : Vec R n := fun i =>
  a*u*d.c11 i+a*v*d.c12 i+a*w*d.c13 i+
  b*u*d.c21 i+b*v*d.c22 i+b*w*d.c23 i+
  c*u*d.c31 i+c*v*d.c32 i+c*w*d.c33 i

def Represent {n : Nat} (d : Coeff R n) : Prop :=
  forall a b c u v w : R, normSq (d.eval a b c u v w)=choi a b c u v w

theorem choi_not_sos {n : Nat} (d : Coeff R n) (H : Represent d) : False := by
  have h13 := H 1 0 0 0 0 1
  have he13 : d.eval 1 0 0 0 0 1=d.c13 := by funext i; simp [Coeff.eval]; grind
  rw [he13] at h13
  have z13 : d.c13=zeroV := norm_zero _ (by unfold choi at h13; grind)
  have h21 := H 0 1 0 1 0 0
  have he21 : d.eval 0 1 0 1 0 0=d.c21 := by funext i; simp [Coeff.eval]; grind
  rw [he21] at h21
  have z21 : d.c21=zeroV := norm_zero _ (by unfold choi at h21; grind)
  have h32 := H 0 0 1 0 1 0
  have he32 : d.eval 0 0 1 0 1 0=d.c32 := by funext i; simp [Coeff.eval]; grind
  rw [he32] at h32
  have z32 : d.c32=zeroV := norm_zero _ (by unfold choi at h32; grind)
  have H0 : d.eval 1 1 1 1 1 1=zeroV := norm_zero _ (by have := H 1 1 1 1 1 1; unfold choi at this; grind)
  have H1 : d.eval (-1) 1 1 (-1) 1 1=zeroV := norm_zero _ (by have := H (-1) 1 1 (-1) 1 1; unfold choi at this; grind)
  have H2 : d.eval 1 (-1) 1 1 (-1) 1=zeroV := norm_zero _ (by have := H 1 (-1) 1 1 (-1) 1; unfold choi at this; grind)
  have H3 : d.eval 1 1 (-1) 1 1 (-1)=zeroV := norm_zero _ (by have := H 1 1 (-1) 1 1 (-1); unfold choi at this; grind)
  have z12 : d.c12=zeroV := by
    funext i
    have h0 := congrFun H0 i
    have h1 := congrFun H1 i
    have h2 := congrFun H2 i
    have h3 := congrFun H3 i
    simp [Coeff.eval,z13,z21,z32,zeroV] at h0 h1 h2 h3
    simp [zeroV]; grind
  have h12 := H 1 0 0 0 1 0
  have he12 : d.eval 1 0 0 0 1 0=d.c12 := by funext i; simp [Coeff.eval]; grind
  rw [he12,z12] at h12
  have hz : normSq (zeroV (R:=R) (n:=n))=0 := by unfold normSq; exact dot_zero _
  rw [hz] at h12
  unfold choi at h12
  grind


-- A strictly positive perturbation, still outside the SOS cone.
def strongChoi (a b c u v w : R) : R :=
  32*choi a b c u v w+(a*a+b*b+c*c)*(u*u+v*v+w*w)

def StrongRepresent {n : Nat} (d : Coeff R n) : Prop :=
  forall a b c u v w : R, normSq (d.eval a b c u v w)=strongChoi a b c u v w

theorem vsum_le {n : Nat} (f g : Vec R n) (h : ∀ i, f i ≤ g i) : vsum f ≤ vsum g := by
  induction n with
  | zero => simp [vsum]
  | succ n ih =>
    simp only [vsum]
    have ht := ih (fun i : Fin n => f i.succ) (fun i : Fin n => g i.succ) (fun i => h i.succ)
    have h0 := h 0
    grind

theorem strong_not_sos {n : Nat} (d : Coeff R n) (H : StrongRepresent d) : False := by
  let w0:=d.eval 1 1 1 1 1 1
  let w1:=d.eval (-1) 1 1 (-1) 1 1
  let w2:=d.eval 1 (-1) 1 1 (-1) 1
  let w3:=d.eval 1 1 (-1) 1 1 (-1)
  have H0 : normSq w0=9 := by dsimp [w0]; rw [H]; unfold strongChoi choi; grind
  have H1 : normSq w1=9 := by dsimp [w1]; rw [H]; unfold strongChoi choi; grind
  have H2 : normSq w2=9 := by dsimp [w2]; rw [H]; unfold strongChoi choi; grind
  have H3 : normSq w3=9 := by dsimp [w3]; rw [H]; unfold strongChoi choi; grind
  have hp := H 1 0 0 0 1 0
  have he : d.eval 1 0 0 0 1 0=d.c12 := by funext i; simp [Coeff.eval]; grind
  rw [he] at hp
  have hp' : normSq d.c12=33 := by unfold strongChoi choi at hp; grind
  have hq := H 0 1 0 1 0 0
  have heq : d.eval 0 1 0 1 0 0=d.c21 := by funext i; simp [Coeff.eval]; grind
  rw [heq] at hq
  have hq' : normSq d.c21=1 := by unfold strongChoi choi at hq; grind
  have hpt : forall i, d.c12 i*d.c12 i <= (1/2 : R)*(w0 i*w0 i+w1 i*w1 i+w2 i*w2 i+w3 i*w3 i)+2*(d.c21 i*d.c21 i) := by
    intro i
    let p:=d.c12 i; let q:=d.c21 i
    let s0:=w0 i; let s1:=w1 i; let s2:=w2 i; let s3:=w3 i
    have heq : s0-s1-s2+s3=4*(p+q) := by dsimp [s0,s1,s2,s3,w0,w1,w2,w3,p,q,Coeff.eval]; grind
    have h01 := sq_nonneg (s0+s1)
    have h02 := sq_nonneg (s0+s2)
    have h03 := sq_nonneg (s0-s3)
    have h12 := sq_nonneg (s1-s2)
    have h13 := sq_nonneg (s1+s3)
    have h23 := sq_nonneg (s2+s3)
    have hcs : 4*(p+q)*(p+q)<=s0*s0+s1*s1+s2*s2+s3*s3 := by
      have hh : (s0-s1-s2+s3)*(s0-s1-s2+s3)=16*(p+q)*(p+q) := by rw [heq]; grind
      grind
    have h := sq_nonneg (p+2*q)
    change p*p <= (1/2 : R)*(s0*s0+s1*s1+s2*s2+s3*s3)+2*(q*q)
    grind
  have hs := vsum_le _ _ hpt
  simp only [vsum_add,vsum_scale] at hs
  change normSq d.c12 <= (1/2 : R)*(normSq w0+normSq w1+normSq w2+normSq w3)+2*normSq d.c21 at hs
  rw [hp',hq',H0,H1,H2,H3] at hs
  grind

-- Exact symmetric tensor for 2*Choi, with entries 2, 0, -1.
abbrev Tensor (R : Type) := Fin 3 → Fin 3 → Fin 3 → Fin 3 → R

def identity (i j k l : Fin 3) : R := if i=k ∧ j=l then 1 else 0

def choiTensor (i j k l : Fin 3) : R :=
  if i=k ∧ j=l then
    if i=j ∨ (i.val+1)%3=j.val then 2 else 0
  else if i≠k ∧ j≠l ∧ ((i=j ∧ k=l) ∨ (i=l ∧ k=j)) then -1 else 0

def nonnegativePart (i j k l : Fin 3) : R := 2*identity i j k l-choiTensor i j k l

def tensorForm (A : Tensor R) (x y : Fin 3 → R) : R :=
  vsum (fun i => vsum (fun k => vsum (fun j => vsum (fun l => A i j k l*x i*x k*y j*y l))))

def contractX (A : Tensor R) (x y : Fin 3 → R) (i : Fin 3) : R :=
  vsum (fun k => vsum (fun j => vsum (fun l => A i j k l*y j*x k*y l)))

-- Exhaustive finite index symmetry of the literal coefficient function, not an assumed symmetry.
macro "cases3 " x:ident : tactic => `(tactic|
  refine Fin.cases ?_ (fun i => Fin.cases ?_ (fun j => Fin.cases ?_ (fun k => Fin.elim0 k) j) i) $x)

theorem tensor_symmetry (i j k l : Fin 3) :
    choiTensor (R:=R) i j k l=choiTensor k j i l ∧ choiTensor (R:=R) i j k l=choiTensor k l i j := by
  cases3 i <;> cases3 j <;> cases3 k <;> cases3 l <;> simp [choiTensor,Fin.succ] <;> grind

theorem part_nonnegative (i j k l : Fin 3) : 0<=nonnegativePart (R:=R) i j k l := by
  cases3 i <;> cases3 j <;> cases3 k <;> cases3 l <;> simp [nonnegativePart,identity,choiTensor,Fin.succ] <;> grind

theorem vsum3 (f : Fin 3 → R) : vsum f=f 0+f 1+f 2 := by
  change f 0+(f 1+(f 2+0))=f 0+f 1+f 2
  grind

theorem tensor_choi (x y : Fin 3 → R) :
    tensorForm choiTensor x y=2*choi (x 0) (x 1) (x 2) (y 0) (y 1) (y 2) := by
  simp only [tensorForm,vsum3,choiTensor,choi]
  simp [Fin.reduceFinMk,Fin.val_ofNat] <;> grind

theorem tensor_part (x y : Fin 3 → R) :
    tensorForm nonnegativePart x y=2*(normSq x*normSq y)-2*choi (x 0) (x 1) (x 2) (y 0) (y 1) (y 2) := by
  simp only [tensorForm,vsum3,nonnegativePart,identity,choiTensor,choi,normSq,dot]
  simp [Fin.reduceFinMk,Fin.val_ofNat] <;> grind

theorem contraction_identity (A : Tensor R) (x y : Fin 3 → R) :
    vsum (fun i => x i*contractX A x y i)=tensorForm A x y := by
  simp [tensorForm,contractX,vsum3]
  grind

theorem part_eigen_bound (x y : Fin 3 → R) (lambda : R)
    (hx : normSq x=1) (hy : normSq y=1)
    (he : forall i, contractX nonnegativePart x y i=lambda*x i) : lambda<=2 := by
  have hi := contraction_identity nonnegativePart x y
  have heq : (fun i => x i*contractX nonnegativePart x y i)=(fun i => lambda*(x i*x i)) := by
    funext i; rw [he]; grind
  rw [heq,vsum_scale] at hi
  change lambda*normSq x=tensorForm nonnegativePart x y at hi
  rw [hx,tensor_part,hx,hy] at hi
  have hp := choi_psd (x 0) (x 1) (x 2) (y 0) (y 1) (y 2)
  grind


-- Strong M example: 16*(2*Choi tensor)+I = 33*I-16*B.
def strongTensor (i j k l : Fin 3) : R := 16*choiTensor i j k l+identity i j k l
def strongPart (i j k l : Fin 3) : R := 16*nonnegativePart i j k l

theorem strong_tensor_symmetry (i j k l : Fin 3) :
    strongTensor (R:=R) i j k l=strongTensor k j i l ∧ strongTensor (R:=R) i j k l=strongTensor k l i j := by
  cases3 i <;> cases3 j <;> cases3 k <;> cases3 l <;> simp [strongTensor,choiTensor,identity,Fin.succ] <;> grind

theorem strong_tensor_decomp (i j k l : Fin 3) :
    strongTensor (R:=R) i j k l=33*identity i j k l-strongPart i j k l := by
  unfold strongTensor strongPart nonnegativePart
  grind

theorem strong_part_nonneg (i j k l : Fin 3) : 0<=strongPart (R:=R) i j k l := by
  unfold strongPart
  have h := part_nonnegative (R:=R) i j k l
  grind

theorem strong_tensor_form (x y : Fin 3 → R) :
    tensorForm strongTensor x y=strongChoi (x 0) (x 1) (x 2) (y 0) (y 1) (y 2) := by
  simp only [tensorForm,vsum3,strongTensor,identity,choiTensor,strongChoi,choi]
  simp <;> grind

theorem strong_part_form (x y : Fin 3 → R) :
    tensorForm strongPart x y=32*(normSq x*normSq y)-32*choi (x 0) (x 1) (x 2) (y 0) (y 1) (y 2) := by
  simp only [tensorForm,vsum3,strongPart,nonnegativePart,identity,choiTensor,choi,normSq,dot]
  simp <;> grind

theorem strong_part_eigen_bound (x y : Fin 3 → R) (lambda : R)
    (hx : normSq x=1) (hy : normSq y=1)
    (he : forall i, contractX strongPart x y i=lambda*x i) : lambda<=32 := by
  have hi := contraction_identity strongPart x y
  have heq : (fun i => x i*contractX strongPart x y i)=(fun i => lambda*(x i*x i)) := by
    funext i; rw [he]; grind
  rw [heq,vsum_scale] at hi
  change lambda*normSq x=tensorForm strongPart x y at hi
  rw [hx,strong_part_form,hx,hy] at hi
  have hp := choi_psd (x 0) (x 1) (x 2) (y 0) (y 1) (y 2)
  grind

theorem strong_tensor_pd (x y : Fin 3 → R) (hx : x≠zeroV) (hy : y≠zeroV) :
    0<tensorForm strongTensor x y := by
  rw [strong_tensor_form]
  have h := choi_psd (x 0) (x 1) (x 2) (y 0) (y 1) (y 2)
  have hp := OrderedRing.mul_pos (norm_pos x hx) (norm_pos y hy)
  unfold normSq dot at hp
  rw [vsum3,vsum3] at hp
  unfold strongChoi
  grind

def TensorRepresent {n : Nat} (T : Tensor R) (d : Coeff R n) : Prop :=
  forall x y : Fin 3 → R, normSq (d.eval (x 0) (x 1) (x 2) (y 0) (y 1) (y 2))=tensorForm T x y

def vec3 (a b c : R) : Vec R 3 := Fin.cases a (Fin.cases b (Fin.cases c Fin.elim0))

theorem strong_tensor_not_sos {n : Nat} (d : Coeff R n) (H : TensorRepresent strongTensor d) : False := by
  apply strong_not_sos d
  intro a b c u v w
  have h := H (vec3 a b c) (vec3 u v w)
  rw [strong_tensor_form] at h
  exact h

#print axioms cyclic_cubic
#print axioms choi_psd
#print axioms choi_not_sos
#print axioms strong_not_sos
#print axioms tensor_symmetry
#print axioms part_nonnegative
#print axioms tensor_choi
#print axioms tensor_part
#print axioms part_eigen_bound
#print axioms strong_tensor_symmetry
#print axioms strong_tensor_decomp
#print axioms strong_part_nonneg
#print axioms strong_tensor_form
#print axioms strong_part_eigen_bound
#print axioms strong_tensor_pd
#print axioms strong_tensor_not_sos
end ChoiM36
