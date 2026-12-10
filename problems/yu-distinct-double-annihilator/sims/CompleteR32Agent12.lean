import «ReviewR32-agent12»
open Lean.Grind
namespace Agent12
attribute [local instance] Semiring.natCast
set_option linter.unusedSimpArgs false

theorem comp_comp {n : Nat} (s : Mask n) : comp (comp s)=s := by
  induction n with
  | zero => cases s; rfl
  | succ n ih => rcases s with ⟨b,s⟩; cases b <;> simp [comp,ih] <;> rfl

theorem DD {R : Type} {n : Nat} (p : Vec R n) : D (D p)=p := by
  funext s; simp [D,comp_comp]

theorem D_E {R : Type} [CommRing R] {n : Nat} (p : Vec R n) : D (E p)=F (D p) := by
  funext s
  have h := D_Ew (fun _ => (1:R)) n p s
  have he : E p=Ew (fun _ => (1:R)) p := funext (E_eq_Ew n p)
  rw [he,F_eq_Fw]; exact h

theorem D_F {R : Type} [CommRing R] {n : Nat} (p : Vec R n) : D (F p)=E (D p) := by
  have h := congrArg D (D_E (D p))
  rw [DD,DD] at h
  exact h.symm

theorem D_grade {R : Type} [CommRing R] (n d : Nat) (p : Vec R n) (_hd : d≤n)
    (hp : homogeneous d p) : homogeneous (n-d) (D p) := by
  intro s hs; unfold D; apply hp; have h := comp_weight s; omega

theorem scale_grade {R : Type} [CommRing R] (w : Nat → R) {n d : Nat} (p : Vec R n)
    (hp : homogeneous d p) : homogeneous d (scale w p) := by
  intro s hs; unfold scale; rw [hp s hs]; grind

def allProd {R : Type} [CommRing R] (w : Nat → R) : Nat → R
  | 0 => 1
  | n+1 => w 0 * allProd (fun i => w (i+1)) n

theorem prodW_comp {R : Type} [CommRing R] (w : Nat → R) (n : Nat) (s : Mask n) :
    prodW w (comp s) * prodW w s = allProd w n := by
  induction n generalizing w with
  | zero => simp [prodW,allProd]; grind
  | succ n ih =>
    rcases s with ⟨b,s⟩; have h := ih (fun i => w (i+1)) s
    cases b <;> simp [prodW,comp,allProd] <;> grind

theorem allProd_nonzero {R : Type} [Field R] (w : Nat → R) (n : Nat) (hw : ∀ i, i<n → w i≠0) :
    allProd w n≠0 := by
  induction n generalizing w with
  | zero => simp [allProd]; exact Ne.symm Field.zero_ne_one
  | succ n ih =>
    have h := ih (fun i => w (i+1)) (by intro i hi; exact hw _ (by omega))
    have h0 := hw 0 (by omega); simp [allProd]; grind

theorem scale_D_stretch {R : Type} [Field R] (w : Nat → R) (n : Nat) (hw : ∀ i, i<n → w i≠0) (p : Vec R n) :
    scale w (D p)=fun s => allProd w n * D (stretch w p) s := by
  funext s
  have h := prodW_comp w n s
  have hn := prodW_nonzero w n hw (comp s)
  unfold scale D stretch
  grind

theorem scale_smul {R : Type} [CommRing R] (w : Nat → R) {n : Nat} (c : R) (p : Vec R n) :
    scale w (fun s => c*p s)=fun s => c*scale w p s := by
  funext s; unfold scale; grind

theorem smul_eq_zero_vec {R : Type} [Field R] {n : Nat} (c : R) (hc : c≠0) (p : Vec R n)
    (h : (fun s => c*p s) = (fun _ => 0)) : p=fun _ => 0 := by
  funext s; have hs := congrFun h s; grind

theorem scale_Fw_primitive {R : Type} [CommRing R] (w : Nat → R) {n : Nat} (p : Vec R n)
    (h : Fw w p = fun _ => 0) : F (scale w p) = fun _ => 0 := by
  funext s; rw [F_scale,h]; unfold scale; grind

theorem odd_primitive_E2 {R : Type} [Field R] (m : Nat) (p : Vec R (2*m+1)) (hp : homogeneous m p)
    (hc : ∀ a : Nat, 0<a → a≤m → (a:R)≠0) (hF : F p = fun _ => 0) : E (E p)=fun _ => 0 := by
  have h := primitive_complement m p hp hc hF
  have hh : D (E (E p)) = fun _ => 0 := by
    rw [D_E,h]
    funext s; rw [F_smul,hF]; grind
  have h' := congrArg D hh
  rw [DD] at h'; exact h'

theorem char0_small_cast {R : Type} [Field R] [IsCharP R 0] (a : Nat) (ha : 0<a) : (a:R)≠0 := by
  intro hz; have h := (IsCharP.natCast_eq_zero_iff (α:=R) 0 a).mp hz; omega

theorem sign_nonzero {R : Type} [Field R] (m : Nat) : (-1:R)^m≠0 := by
  intro h; have h' := Field.of_pow_eq_zero (-1:R) m h; have hz := Field.zero_ne_one (α:=R); grind

theorem odd_primitive_reciprocal_moment {R : Type} [Field R] (w : Nat → R) (m : Nat)
    (hw : ∀ i, i<2*m+1 → w i≠0) (hc : ∀ a : Nat, 0<a → a≤m → (a:R)≠0)
    (p : Vec R (2*m+1)) (hp : homogeneous m p) (hF : F p = fun _ => 0)
    (hFw : Fw w p = fun _ => 0) : F (F (stretch w p))=fun _ => 0 := by
  let n := 2*m+1
  let c : R := (-1:R)^m * allProd w n
  have hn : c≠0 := by
    have h1 : (-1:R)^m≠0 := sign_nonzero m
    have h2 := allProd_nonzero w n hw
    unfold c; grind
  have hs : F (scale w p)=fun _ => 0 := scale_Fw_primitive w p hFw
  have hEE := odd_primitive_E2 m (scale w p) (scale_grade w p hp) hc hs
  have hcomp := primitive_complement m p hp hc hF
  have hDE : E p=fun s => (-1:R)^m * D p s := by
    have h := congrArg D hcomp; rw [DD] at h; exact h
  have hscale : Ew w (scale w p)=fun s => c * D (stretch w p) s := by
    have h := funext (Ew_scale w n p)
    rw [hDE,scale_smul,scale_D_stretch w n hw] at h
    funext s; have hh := congrFun h s; unfold c; grind
  have h0 : E (E (Ew w (scale w p))) = fun _ => 0 := by
    have hcomm (z : Vec R n) : E (Ew w z)=Ew w (E z) := funext (E_Ew_comm w n z)
    rw [hcomm,hcomm,hEE]; funext s; exact Ew_zero w n s
  have h1 : (fun s => c * E (E (D (stretch w p))) s) = fun _ => 0 := by
    rw [hscale] at h0
    funext s; have h := congrFun h0 s
    have hs : E (fun s => c * D (stretch w p) s)=fun s => c * E (D (stretch w p)) s := funext (E_smul n c _)
    rw [hs,E_smul] at h; exact h
  have hz := smul_eq_zero_vec c hn _ h1
  have hD : D (F (F (stretch w p)))=fun _ => 0 := by rw [D_F,D_F,hz]
  have h := congrArg D hD; rw [DD] at h; exact h

-- Unconditional arbitrary-dimension full-support original R3.2.
theorem R32_full_support {R : Type} [Field R] [IsCharP R 0] (w : Nat → R) (m : Nat)
    (hm : 2≤m) (hw : ∀ i, i<2*m+1 → w i≠0)
    (hwd : ∀ i j, i<2*m+1 → j<2*m+1 → i≠j → w i≠w j)
    (f : Vec R (2*m+1)) (hf : R32Witness w m f) : f=fun _ => 0 := by
  apply R32_full_support_from_primitive_moment w m hm hw hwd _ f hf
  intro p hp hF hFw
  exact odd_primitive_reciprocal_moment w m hw (by intro a ha _; exact char0_small_cast a ha) p hp hF hFw


theorem even_middle_primitive_E_zero {R : Type} [Field R] [IsCharP R 0] (d : Nat)
    (p : Vec R (2*d)) (hp : homogeneous d p) (hF : F p=fun _ => 0) : E p=fun _ => 0 := by
  cases d with
  | zero => rfl
  | succ d =>
    let q := E p
    have hq : homogeneous (d+2) q := E_grade _ _ p hp
    have hFq : F q=fun _ => 0 := by
      funext s; have h := FE_grade (2*(d+1)) (d+1) p hp s
      rw [hF,E_zero] at h
      simp only [Semiring.natCast_mul,Semiring.natCast_succ] at h
      unfold q; grind
    have hdq : homogeneous d (D q) := by
      have h := D_grade (2*(d+1)) (d+2) q (by omega) hq
      simpa [show 2*(d+1)-(d+2)=d by omega] using h
    have hEd : E (D q)=fun _ => 0 := by rw [←D_F,hFq]; rfl
    have hz := E_injective_below_middle _ d (by omega) _ hdq hEd
    have h := congrArg D hz; rw [DD] at h; exact h

theorem primitive_image_E_zero {R : Type} [Field R] [IsCharP R 0] (n d : Nat) (hd : 2*d<n)
    (f : Vec R n) (hf : homogeneous d f) (hFE : F (E f)=fun _ => 0) : f=fun _ => 0 := by
  have hsplit : n=(n-2*d)+2*d := by omega
  have hcast : ((n-2*d:Nat):R)=(n:R)-2*(d:R) := by
    have h := congrArg (fun x : Nat => (x:R)) hsplit
    rw [Semiring.natCast_add,Semiring.natCast_mul] at h; grind
  apply negative_eigen_no n d (n-2*d) (by omega) (by omega) f hf
  intro s; have h := FE_grade n d f hf s; rw [hFE] at h; rw [hcast]; grind

theorem primitive_stretch_from_complement {R : Type} [Field R] (w : Nat → R) (n : Nat)
    (hw : ∀ i, i<n → w i≠0) (p q : Vec R n) (c : R) (hc : c≠0)
    (hcomp : E p=fun s => c * D q s) (hE : E (scale w p)=fun _ => 0) : F (stretch w q)=fun _ => 0 := by
  have hh : Ew w (scale w p)=fun s => (c*allProd w n)*D (stretch w q) s := by
    have h := funext (Ew_scale w n p)
    rw [hcomp,scale_smul,scale_D_stretch w n hw] at h
    funext s; have hh := congrFun h s; grind
  have he : E (Ew w (scale w p))=fun _ => 0 := by
    rw [funext (E_Ew_comm w n (scale w p)),hE]; funext s; exact Ew_zero w n s
  rw [hh] at he
  have h : (fun s => (c*allProd w n) * E (D (stretch w q)) s)=fun _ => 0 := by
    funext s; have hs := congrFun he s; rw [E_smul] at hs; exact hs
  have hc' : c*allProd w n≠0 := by have h := allProd_nonzero w n hw; grind
  have hz := smul_eq_zero_vec _ hc' _ h
  have hD : D (F (stretch w q))=fun _ => 0 := by rw [D_F,hz]
  have hf := congrArg D hD; rw [DD] at hf; exact hf

theorem primitive_stretch_from_self_complement {R : Type} [Field R] (w : Nat → R) (n : Nat)
    (hw : ∀ i, i<n → w i≠0) (p : Vec R n) (c : R)
    (hcomp : D p=fun s => c*p s) (hE : E (scale w p)=fun _ => 0) : F (stretch w p)=fun _ => 0 := by
  have h := scale_D_stretch w n hw p
  rw [hcomp,scale_smul] at h
  have he := congrArg E h
  have hh : (fun s => allProd w n * E (D (stretch w p)) s)=fun _ => 0 := by
    funext s; have hs := congrFun he s; rw [E_smul,E_smul,hE] at hs; grind
  have hz := smul_eq_zero_vec _ (allProd_nonzero w n hw) _ hh
  have hd : D (F (stretch w p))=fun _ => 0 := by rw [D_F,hz]
  have hf := congrArg D hd; rw [DD] at hf; exact hf

theorem slice_false_grade {R : Type} [CommRing R] (n d : Nat) (p : Vec R (n+1))
    (hp : homogeneous d p) : homogeneous d (fun s : Mask n => p (false,s)) := by
  intro s hs; apply hp; simpa [wt] using hs

theorem slice_true_grade {R : Type} [CommRing R] (n d : Nat) (p : Vec R (n+1))
    (hp : homogeneous (d+1) p) : homogeneous d (fun s : Mask n => p (true,s)) := by
  intro s hs; apply hp; simp [wt]; omega

-- A zero in the first position is allowed. No distinctness assumption on
-- the other (nonzero) coefficients is needed for this stronger subcase.
theorem R32_zero_head {R : Type} [Field R] [IsCharP R 0] (w : Nat → R) (m : Nat)
    (hm : 2≤m) (hw0 : w 0=0) (hw : ∀ i, i<2*m → w (i+1)≠0)
    (f : Vec R (2*m+1)) (hf : R32Witness w m f) : f=fun _ => 0 := by
  let n := 2*m
  let v : Nat → R := fun i => w (i+1)
  let p := Ew w f
  let p0 : Vec R n := fun s => p (false,s)
  let p1 : Vec R n := fun s => p (true,s)
  let f0 : Vec R n := fun s => f (false,s)
  let f1 : Vec R n := fun s => f (true,s)
  obtain ⟨hp,hFp,hFwp⟩ := R32_primitive_reduction_char0 w m (by omega) f hf
  have hp0 : homogeneous m p0 := slice_false_grade n m p hp
  have hf0 : homogeneous (m-1) f0 := slice_false_grade n (m-1) f hf.1
  have hf1 : homogeneous (m-2) f1 := by
    apply slice_true_grade n (m-2) f
    simpa [show m-2+1=m-1 by omega] using hf.1
  have hwp0 : Fw v p0=fun _ => 0 := by
    funext s; have h := congrFun hFwp (false,s)
    change Fw v p0 s + w 0*p1 s=0 at h
    grind
  have hsc0 := scale_Fw_primitive v p0 hwp0
  have hE0 := even_middle_primitive_E_zero m (scale v p0) (scale_grade v p0 hp0) hsc0
  have hcomp := primitive_complement m p hp (by intro a ha _; exact char0_small_cast a ha) hFp
  have hcomp1 : E p0=fun s => (-1:R)^m * D p1 s := by
    funext s; have h := congrFun hcomp (true,comp s)
    change E p0 (comp (comp s)) + 0 = (-1:R)^m*p1 (comp s) at h
    rw [comp_comp] at h; unfold D; grind
  have hq1 := primitive_stretch_from_complement v n hw p0 p1 ((-1:R)^m) (sign_nonzero m) hcomp1 hE0
  have hp1U : Ew v f1=p1 := by
    funext s
    change Ew v f1 s = Ew v f1 s+w 0*f0 s
    grind
  have hE1 : F (E (stretch v f1))=fun _ => 0 := by
    rw [stretch_Ew v n hw,hp1U]; exact hq1
  have hf1s := primitive_image_E_zero n (m-2) (by dsimp [n]; omega) _ (stretch_grade v n _ f1 hf1) hE1
  have hf1z := stretch_inj_zero v n hw f1 hf1s
  have hp1z : p1=fun _ => 0 := by
    rw [←hp1U,hf1z]; funext s; exact Ew_zero v n s
  have hcomp0 : D p0=fun s => (-1:R)^m*p0 s := by
    funext s; have h := congrFun hcomp (false,s)
    change E p1 (comp s)+p0 (comp s)=(-1:R)^m*p0 s at h
    rw [hp1z,E_zero] at h; unfold D; grind
  have hq0 := primitive_stretch_from_self_complement v n hw p0 ((-1:R)^m) hcomp0 hE0
  have hp0U : Ew v f0=p0 := by funext s; change Ew v f0 s=Ew v f0 s+0; grind
  have hEf0 : F (E (stretch v f0))=fun _ => 0 := by rw [stretch_Ew v n hw,hp0U]; exact hq0
  have hf0s := primitive_image_E_zero n (m-1) (by dsimp [n]; omega) _ (stretch_grade v n _ f0 hf0) hEf0
  have hf0z := stretch_inj_zero v n hw f0 hf0s
  funext s; rcases s with ⟨b,s⟩; cases b
  · exact congrFun hf0z s
  · exact congrFun hf1z s


def consW {R : Type} (a : R) (v : Nat → R) : Nat → R
  | 0 => a
  | i+1 => v i

def pullVec {R : Type} {n : Nat} (P : Mask n → Mask n) (f : Vec R n) : Vec R n := fun s => f (P s)

def liftP {n : Nat} (P : Mask n → Mask n) : Mask (n+1) → Mask (n+1) := fun (b,s) => (b,P s)

def swap01 {n : Nat} : Mask (n+2) → Mask (n+2) := fun (b,c,s) => (c,b,s)

def WeightEquiv {R : Type} [CommRing R] (n : Nat) (w v : Nat → R) (P : Mask n → Mask n) : Prop :=
    Function.Surjective P ∧ (∀ s, wt (P s)=wt s) ∧
    (∀ f : Vec R n, E (pullVec P f)=pullVec P (E f)) ∧
    (∀ f : Vec R n, Ew v (pullVec P f)=pullVec P (Ew w f))

theorem weightEquiv_id {R : Type} [CommRing R] (n : Nat) (w : Nat → R) : WeightEquiv n w w id := by
  refine ⟨?_,?_,?_,?_⟩
  · intro s; exact ⟨s,rfl⟩
  · intro s; rfl
  · intro f; rfl
  · intro f; rfl

theorem weightEquiv_lift {R : Type} [CommRing R] (n : Nat) (a : R) (w v : Nat → R) (P : Mask n → Mask n)
    (h : WeightEquiv n w v P) : WeightEquiv (n+1) (consW a w) (consW a v) (liftP P) := by
  obtain ⟨hsur,hwt,hE,hEw⟩ := h
  refine ⟨?_,?_,?_,?_⟩
  · rintro ⟨b,s⟩; obtain ⟨t,ht⟩ := hsur s; exact ⟨(b,t),by simp [liftP,ht]; rfl⟩
  · rintro ⟨b,s⟩; simp [liftP,wt,hwt]
  · intro f; funext s; rcases s with ⟨b,s⟩
    have h := congrFun (hE (fun t => f (b,t))) s
    change E (fun t => f (b,P t)) s = E (fun t => f (b,t)) (P s) at h
    change E (fun t => f (b,P t)) s + (if b then f (false,P s) else 0) = E (fun t => f (b,t)) (P s) + (if b then f (false,P s) else 0)
    rw [h]
  · intro f; funext s; rcases s with ⟨b,s⟩
    have h := congrFun (hEw (fun t => f (b,t))) s
    change Ew v (fun t => f (b,P t)) s = Ew w (fun t => f (b,t)) (P s) at h
    change Ew v (fun t => f (b,P t)) s + (if b then a*f (false,P s) else 0) = Ew w (fun t => f (b,t)) (P s) + (if b then a*f (false,P s) else 0)
    rw [h]

theorem weightEquiv_swap {R : Type} [CommRing R] (n : Nat) (a b : R) (v : Nat → R) :
    WeightEquiv (n+2) (consW a (consW b v)) (consW b (consW a v)) (@swap01 n) := by
  refine ⟨?_,?_,?_,?_⟩
  · rintro ⟨x,y,s⟩; exact ⟨(y,x,s),rfl⟩
  · rintro ⟨x,y,s⟩; cases x <;> cases y <;> simp [wt,swap01] <;> omega
  · intro f; funext s; rcases s with ⟨x,y,s⟩
    cases x <;> cases y <;> simp [E,pullVec,swap01] <;> grind
  · intro f; funext s; rcases s with ⟨x,y,s⟩
    cases x <;> cases y <;> simp [Ew,pullVec,swap01,consW] <;> grind

theorem weightEquiv_trans {R : Type} [CommRing R] (n : Nat) (w v z : Nat → R) (P Q : Mask n → Mask n)
    (hP : WeightEquiv n w v P) (hQ : WeightEquiv n v z Q) : WeightEquiv n w z (fun s => P (Q s)) := by
  obtain ⟨hp,hpw,hpe,hpu⟩ := hP
  obtain ⟨hq,hqw,hqe,hqu⟩ := hQ
  refine ⟨?_,?_,?_,?_⟩
  · intro s; obtain ⟨t,ht⟩ := hp s; obtain ⟨r,hr⟩ := hq t; exact ⟨r,by change P (Q r)=s; rw [hr,ht]⟩
  · intro s; rw [hpw,hqw]
  · intro f
    change E (pullVec Q (pullVec P f))=pullVec Q (pullVec P (E f))
    rw [hqe,hpe]
  · intro f
    change Ew z (pullVec Q (pullVec P f))=pullVec Q (pullVec P (Ew w f))
    rw [hqu,hpu]

theorem move_unique_zero {R : Type} [CommRing R] (n : Nat) (w : Nat → R) (i : Nat) (hi : i<n+1)
    (h0 : w i=0) (hn : ∀ j, j<n+1 → j≠i → w j≠0) :
    ∃ (v : Nat → R) (P : Mask (n+1) → Mask (n+1)), v 0=0 ∧
      (∀ j, j<n → v (j+1)≠0) ∧ WeightEquiv (n+1) w v P := by
  induction n generalizing w i with
  | zero =>
    have h : i=0 := by omega
    subst i
    refine ⟨w,id,h0,?_,weightEquiv_id 1 w⟩
    intro j hj; omega
  | succ n ih =>
    cases i with
    | zero =>
      refine ⟨w,id,h0,?_,weightEquiv_id (n+2) w⟩
      intro j hj; exact hn _ (by omega) (by omega)
    | succ i =>
      let tail : Nat → R := fun j => w (j+1)
      have hn' : ∀ j, j<n+1 → j≠i → tail j≠0 := by
        intro j hj hji; exact hn _ (by omega) (by omega)
      obtain ⟨v,P,hv0,hv,hP⟩ := ih tail i (by omega) h0 hn'
      have hw : w=consW (w 0) tail := by funext j; cases j <;> rfl
      have hv' : v=consW (v 0) (fun j => v (j+1)) := by funext j; cases j <;> rfl
      let z := consW (v 0) (consW (w 0) (fun j => v (j+1)))
      have hLift := weightEquiv_lift (n+1) (w 0) tail v P hP
      have hLift' : WeightEquiv (n+2) w (consW (w 0) (consW (v 0) (fun j => v (j+1)))) (liftP P) := by
        have h1 : consW (w 0) v = consW (w 0) (consW (v 0) (fun j => v (j+1))) := congrArg (consW (w 0)) hv'
        rw [←hw,h1] at hLift
        exact hLift
      have hSwap := weightEquiv_swap n (w 0) (v 0) (fun j => v (j+1))
      have hBoth := weightEquiv_trans _ _ _ z _ _ hLift' hSwap
      refine ⟨z,(fun s => liftP P (swap01 s)),hv0,?_,hBoth⟩
      intro j hj
      cases j with
      | zero => exact hn 0 (by omega) (by omega)
      | succ j => exact hv j (by omega)

theorem weightEquiv_witness {R : Type} [CommRing R] (m : Nat) (w v : Nat → R) (P : Mask (2*m+1) → Mask (2*m+1))
    (h : WeightEquiv (2*m+1) w v P) (f : Vec R (2*m+1)) (hf : R32Witness w m f) :
    R32Witness v m (pullVec P f) := by
  obtain ⟨_,hwt,hE,hU⟩ := h
  obtain ⟨hgrade,h1,h2⟩ := hf
  refine ⟨?_,?_,?_⟩
  · intro s hs; apply hgrade; rw [hwt]; exact hs
  · rw [hE,hU,hU,h1]; rfl
  · rw [hE,hE,hU,h2]; rfl

-- Exact original R3.2, over any characteristic-zero field and pairwise
-- distinct weights in the n active variables, including a zero anywhere.
theorem R32_distinct_char0 {R : Type} [Field R] [IsCharP R 0] (w : Nat → R) (m : Nat)
    (hm : 2≤m) (hwd : ∀ i j, i<2*m+1 → j<2*m+1 → i≠j → w i≠w j)
    (f : Vec R (2*m+1)) (hf : R32Witness w m f) : f=fun _ => 0 := by
  by_cases hw : ∀ i, i<2*m+1 → w i≠0
  · exact R32_full_support w m hm hw hwd f hf
  · have hex : ∃ i, i<2*m+1 ∧ w i=0 := by
      classical
      apply Classical.byContradiction
      intro hn
      exact hw (fun i hi h0 => hn ⟨i,hi,h0⟩)
    obtain ⟨i,hi,h0⟩ := hex
    have hn : ∀ j, j<2*m+1 → j≠i → w j≠0 := by
      intro j hj hji; have h := hwd j i hj hi hji; rw [h0] at h; exact h
    obtain ⟨v,P,hv0,hv,hP⟩ := move_unique_zero (2*m) w i hi h0 hn
    have hnew := weightEquiv_witness m w v P hP f hf
    have hz := R32_zero_head v m hm hv0 hv (pullVec P f) hnew
    funext s; obtain ⟨t,ht⟩ := hP.1 s
    have h := congrFun hz t; change f (P t)=0 at h; rw [ht] at h; exact h

#print axioms odd_primitive_reciprocal_moment
#print axioms R32_full_support
#print axioms R32_zero_head
#print axioms R32_distinct_char0
end Agent12
