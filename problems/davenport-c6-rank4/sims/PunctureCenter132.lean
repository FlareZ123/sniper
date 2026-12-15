import PunctureAffine132
open Lean.Grind
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000

/-! Symmetric second differences of a cubic are affine in its center.
This converts the ten nonconstant reflection conditions into literal
linear equations in four center coordinates. -/
namespace DavenportPunctureCenter132
open DavenportPunctureDual132 DavenportPunctureLinear132 DavenportPunctureAffine132

def neg {n : Nat} (x : Vec n) : Vec n := fun i=> -x i
def sub {n : Nat} (x y : Vec n) : Vec n := fun i=>x i-y i

def curvConst (w : List (Fin 4)) (v : V) : F :=
  match w with | [i,j] => 2*v i*v j | _ => 0

def curvLin (w : List (Fin 4)) (v : V) : V :=
  match w with
  | [i,j,k] => add (delta i (2*v j*v k)) (add (delta j (2*v i*v k)) (delta k (2*v i*v j)))
  | _ => zero 4

theorem mon_curvature (w : List (Fin 4)) (h : w.length≤3) (x v : V) :
    product w (add x v)+product w (sub x v)-2*product w x = curvConst w v+dot (curvLin w v) x := by
  cases w with
  | nil => simp [product,curvConst,curvLin,dot_zero]
  | cons i ws =>
    cases ws with
    | nil => simp [product,curvConst,curvLin,dot_zero,add,sub]; grind
    | cons j ws =>
      cases ws with
      | nil => simp [product,curvConst,curvLin,dot_zero,add,sub]; grind
      | cons k ws =>
        have hw : ws=[] := by apply List.length_eq_zero_iff.mp; simp only [List.length_cons] at h; omega
        subst ws
        simp only [product,curvConst,curvLin,dot_add,dot_delta,add,sub,Fin.mul_one,Fin.zero_add]
        grind

theorem basisWord_degree : ∀ i : Fin 35, (basisWord i).length≤3 := by decide

def polyAt (a : Coeff) (x : V) : F := dot a (basisEval x)
def curvConstCoeff (a : Coeff) (v : V) : F := dot a (fun i=>curvConst (basisWord i) v)
def curvLinCoeff (a : Coeff) (v : V) : V :=
  sumVecFin (fun i=>scale (a i) (curvLin (basisWord i) v))

theorem poly_curvature (a : Coeff) (x v : V) :
    polyAt a (add x v)+polyAt a (sub x v)-2*polyAt a x =
      curvConstCoeff a v+dot (curvLinCoeff a v) x := by
  have hvec : add (add (basisEval (add x v)) (basisEval (sub x v))) (scale (-2) (basisEval x)) =
      add (fun i=>curvConst (basisWord i) v) (fun i=>dot (curvLin (basisWord i) v) x) := by
    funext i
    unfold add scale basisEval
    have H := mon_curvature (basisWord i) (basisWord_degree i) x v
    unfold add at H
    grind
  have hdot := congrArg (dot a) hvec
  rw [dot_add_right,dot_add_right,dot_scale_right,dot_add_right] at hdot
  have he : dot a (fun i=>dot (curvLin (basisWord i) v) x)=dot (curvLinCoeff a v) x := by
    unfold curvLinCoeff
    rw [dot_sumVecFin]
    unfold dot
    congr 1; funext i
    -- Preserve the inner dot in the scalar calculation.
    exact (dot_scale (a i) (curvLin (basisWord i) v) x).symm
  rw [he] at hdot
  unfold polyAt curvConstCoeff
  grind

def curvRow (a : Coeff) (v : V) : LinRow 4 := ⟨curvLinCoeff a v,-curvConstCoeff a v⟩

theorem curvRow_holds (a : Coeff) (x v : V)
    (hc : polyAt a x=0) (h : polyAt a (add x v)+polyAt a (sub x v)=0) :
    Satisfies (curvRow a v) x := by
  have H := poly_curvature a x v
  rw [hc,h] at H
  unfold Satisfies curvRow
  simp only [Fin.mul_zero] at H
  grind

def unit (i : Fin 4) : V := delta i 1
def curvProbes : List V := coords.map unit ++ coords.flatMap (fun i=>
  (coords.filter (fun j=>decide (i<j))).map (fun j=>add (unit i) (unit j)))
def centerRows (a : Coeff) : List (LinRow 4) := curvProbes.map (curvRow a)

theorem centerRows_holds (a : Coeff) (x : V) (hc : polyAt a x=0)
    (h : ∀ v∈curvProbes,polyAt a (add x v)+polyAt a (sub x v)=0) :
    ∀ r∈centerRows a,Satisfies r x := by
  intro r hr
  obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hr
  exact curvRow_holds a x v hc (h v hv)

-- All assignments of k F5 free parameters, with a symbolic coverage proof.
def allVecs : (k : Nat) → List (Vec k)
  | 0 => [fun i=>Fin.elim0 i]
  | k+1 => (List.finRange 5).flatMap (fun a=>(allVecs k).map (fun v=>Fin.cases a v))

theorem allVecs_contains (k : Nat) (v : Vec k) : v∈allVecs k := by
  induction k with
  | zero =>
    have he : v=(fun i=>Fin.elim0 i) := by funext i; exact Fin.elim0 i
    simp [allVecs,he]
  | succ k ih =>
    unfold allVecs
    apply List.mem_flatMap.mpr
    refine ⟨v 0,List.mem_finRange _,?_⟩
    apply List.mem_map.mpr
    refine ⟨fun i=>v i.succ,ih _,?_⟩
    funext i
    refine Fin.cases ?_ (fun j=>?_) i <;> rfl

def eqVec {k : Nat} (v w : Vec k) : Bool := (List.finRange k).all (fun i=>v i==w i)
theorem eqVec_eq {k : Nat} (v w : Vec k) (h : eqVec v w=true) : v=w := by
  funext i
  exact beq_iff_eq.mp (List.all_eq_true.mp h i (List.mem_finRange i))

def labelOfCenter (U x : V) : V := sub (neg U) (scale 2 x)

def containsVec (xs : List V) (x : V) : Bool := xs.any (fun y=>eqVec x y)
theorem containsVec_mem (xs : List V) (x : V) (h : containsVec xs x=true) : x∈xs := by
  obtain ⟨y,hy,he⟩ := List.any_eq_true.mp h
  rw [eqVec_eq _ _ he]
  exact hy

inductive CenterPlan where
  | inconsistent (es : List Entry)
  | affineSpace (j : Nat) (cert : AffineCert 4 j)

def checkPlan (a : Coeff) (U : V) (allowed : List V) (plan : CenterPlan) : Bool :=
  match plan with
  | .inconsistent es => residualCheck (centerRows a) es
  | .affineSpace j cert => checkAffine (centerRows a) cert &&
      (allVecs j).all (fun v=>let x:=affine cert v;
        (polyAt a x != 0) || containsVec allowed (labelOfCenter U x))

theorem checkPlan_sound (a : Coeff) (U x : V) (allowed : List V) (plan : CenterPlan)
    (h : checkPlan a U allowed plan=true) (hc : polyAt a x=0)
    (hr : ∀ r∈centerRows a,Satisfies r x) : labelOfCenter U x∈allowed := by
  cases plan with
  | inconsistent es => exact False.elim (residualCheck_sound _ es x h hr)
  | affineSpace j cert =>
    simp only [checkPlan,Bool.and_eq_true] at h
    have he := affine_sound (centerRows a) cert x h.1 hr
    let v : Vec j := fun i=>x (cert.free i)
    have hv := List.all_eq_true.mp h.2 v (allVecs_contains j v)
    change ((polyAt a (affine cert v) != 0) || containsVec allowed (labelOfCenter U (affine cert v)))=true at hv
    rw [←show x=affine cert v from he,hc] at hv
    simp at hv
    exact containsVec_mem _ _ hv

-- All possible polynomials compatible with the certified base affine space
-- receive a center plan. A plan may certify an impossible center system or
-- an affine center cover with exact constant-term checks.
def checkPencil {k : Nat} (base : List (LinRow 35)) (cert : AffineCert 35 k)
    (U : V) (allowed : List V) (plans : Vec k→CenterPlan) : Bool :=
  checkAffine base cert && (allVecs k).all (fun v=>checkPlan (affine cert v) U allowed (plans v))

theorem checkPencil_sound {k : Nat} (base : List (LinRow 35)) (cert : AffineCert 35 k)
    (U x : V) (allowed : List V) (plans : Vec k→CenterPlan) (a : Coeff)
    (h : checkPencil base cert U allowed plans=true)
    (hb : ∀ r∈base,Satisfies r a) (hc : polyAt a x=0)
    (hr : ∀ r∈centerRows a,Satisfies r x) : labelOfCenter U x∈allowed := by
  simp only [checkPencil,Bool.and_eq_true] at h
  have he := affine_sound base cert a h.1 hb
  let v : Vec k := fun i=>a (cert.free i)
  have hv := List.all_eq_true.mp h.2 v (allVecs_contains k v)
  rw [←show a=affine cert v from he] at hv
  exact checkPlan_sound a U x allowed (plans v) hv hc hr

#print axioms mon_curvature
#print axioms poly_curvature
#print axioms allVecs_contains
#print axioms checkPlan_sound
#print axioms checkPencil_sound
end DavenportPunctureCenter132
