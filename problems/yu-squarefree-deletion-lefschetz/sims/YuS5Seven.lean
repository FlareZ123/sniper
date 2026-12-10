import Std
open Lean.Grind
namespace YuS5Seven
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- b^2=-9; in C choose b=3*sqrt(-1). All variables below are square zero.
theorem delete_unit {R : Type u} [CommRing R] (a b c d e f t : R)
    (ha : a*a=0) (hb : b*b=0) (hc : c*c=0) (hd : d*d=0) (he : e*e=0) (hf : f*f=0) :
    (a+b+c+d+e+f)^3*(a+b+t*(c+d)-t*(e+f))*(a-b)=0 := by grind

theorem group_nonunit {R : Type u} [CommRing R] (a d z t : R)
    (ha : a*a*a*a=0) (hd : d*d=0) (hz : z*z*z=0) (ht : t*t+9=0) :
    (a+d+z)^3*(a+t*d-t*z)*(3*a+t*d+(t-6)*z)=0 := by grind

theorem delete_nonunit {R : Type u} [CommRing R] (a b c d e f t : R)
    (ha : a*a=0) (hb : b*b=0) (hc : c*c=0) (hd : d*d=0) (he : e*e=0) (hf : f*f=0)
    (ht : t*t+9=0) :
    (a+b+c+d+e+f)^3*(a+b+c+t*d-t*(e+f))*(3*(a+b+c)+t*d+(t-6)*(e+f))=0 := by
  have hA : (a+b+c)*(a+b+c)*(a+b+c)*(a+b+c)=0 := by grind
  have hZ : (e+f)*(e+f)*(e+f)=0 := by grind
  have h := group_nonunit (a+b+c) d (e+f) t hA hd hZ ht
  have hu : a+b+c+d+e+f = (a+b+c)+d+(e+f) := by grind
  rw [hu]
  exact h

def rem (i : Nat) (l : List Nat) := l.filter (· != i)
def retained (i : Nat) := rem i (List.range 7)
def ratio {R : Type u} [CommRing R] (t : R) (j : Nat) : R := if j<3 then 1 else if j<5 then t else -t

def wCoeff {R : Type u} [CommRing R] (t : R) (i j : Nat) : R :=
    if i=j then 0 else if i<3 then
      if j=(rem i [0,1,2]).head! then 1 else if j=(rem i [0,1,2])[1]! then -1 else 0
    else if j<3 then 3 else if i<5 then
      if j<5 then t else t-6
    else if j<5 then -t-6 else -t

def uR {R : Type u} [CommRing R] (X : Nat → R) (i : Nat) : R :=
    (retained i).foldr (fun j acc => X j+acc) 0

def vR {R : Type u} [CommRing R] (X : Nat → R) (t : R) (i : Nat) : R :=
    (retained i).foldr (fun j acc => ratio t j*X j+acc) 0

def wR {R : Type u} [CommRing R] (X : Nat → R) (t : R) (i : Nat) : R :=
    (retained i).foldr (fun j acc => wCoeff t i j*X j+acc) 0

/-- All full-support coefficients nonzero in characteristic zero (only 1,9 nonzero needed). -/
theorem full_support {R : Type u} [CommRing R] (t : R)
    (ht : t*t+9=0) (h1 : (1:R)≠0) (h9 : (9:R)≠0) (j : Fin 7) :
    (1:R)≠0 ∧ ratio t j.val≠0 := by
  have ht0 : t≠0 := by grind
  constructor
  · exact h1
  unfold ratio
  split <;> try assumption
  split <;> grind

/-- Witness coefficients vanish at the deleted variable; the witness is degree 1. -/
theorem avoid_deleted {R : Type u} [CommRing R] (t : R) (i : Fin 7) : wCoeff t i.val i.val=0 := by
  simp [wCoeff]

/-- Nonzero witness coefficient on a retained unit-ratio variable, uniformly. -/
theorem witness_nonzero_coeff {R : Type u} [CommRing R] (t : R)
    (h1 : (1:R)≠0) (h3 : (3:R)≠0) (i : Fin 7) :
    ∃ j : Fin 7, j≠i ∧ wCoeff t i.val j.val≠0 := by
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 := by omega
  rcases hi with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨1,by decide,h1⟩
  · exact ⟨0,by decide,h1⟩
  · exact ⟨0,by decide,h1⟩
  · exact ⟨0,by decide,h3⟩
  · exact ⟨0,by decide,h3⟩
  · exact ⟨0,by decide,h3⟩
  · exact ⟨0,by decide,h3⟩

/-- Literal original exponents i=3,j=1,k=1, on each of the seven restrictions. -/
theorem actual_all_deletions {R : Type u} [CommRing R] (X : Nat → R) (t : R)
    (hx : ∀ i : Nat, i<7 → X i*X i=0) (ht : t*t+9=0) (i : Fin 7) :
    (uR X i.val)^3 * vR X t i.val * wR X t i.val=0 := by
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 := by omega
  rcases hi with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · have hu : uR X 0 = X 1+X 2+X 3+X 4+X 5+X 6 := by
      change (X 1+(X 2+(X 3+(X 4+(X 5+(X 6+0)))))) = _
      grind
    have hv : vR X t 0 = X 1+X 2+t*(X 3+X 4)-t*(X 5+X 6) := by
      change (1*X 1+(1*X 2+(t*X 3+(t*X 4+((-t)*X 5+((-t)*X 6+0)))))) = _
      grind
    have hw : wR X t 0 = X 1-X 2 := by
      change (1*X 1+((-1)*X 2+(0*X 3+(0*X 4+(0*X 5+(0*X 6+0)))))) = _
      grind
    change (uR X 0)^3 * vR X t 0 * wR X t 0=0
    rw [hu,hv,hw]
    exact delete_unit (X 1) (X 2) (X 3) (X 4) (X 5) (X 6) t (hx 1 (by decide)) (hx 2 (by decide)) (hx 3 (by decide)) (hx 4 (by decide)) (hx 5 (by decide)) (hx 6 (by decide))
  · have hu : uR X 1 = X 0+X 2+X 3+X 4+X 5+X 6 := by
      change (X 0+(X 2+(X 3+(X 4+(X 5+(X 6+0)))))) = _
      grind
    have hv : vR X t 1 = X 0+X 2+t*(X 3+X 4)-t*(X 5+X 6) := by
      change (1*X 0+(1*X 2+(t*X 3+(t*X 4+((-t)*X 5+((-t)*X 6+0)))))) = _
      grind
    have hw : wR X t 1 = X 0-X 2 := by
      change (1*X 0+((-1)*X 2+(0*X 3+(0*X 4+(0*X 5+(0*X 6+0)))))) = _
      grind
    change (uR X 1)^3 * vR X t 1 * wR X t 1=0
    rw [hu,hv,hw]
    exact delete_unit (X 0) (X 2) (X 3) (X 4) (X 5) (X 6) t (hx 0 (by decide)) (hx 2 (by decide)) (hx 3 (by decide)) (hx 4 (by decide)) (hx 5 (by decide)) (hx 6 (by decide))
  · have hu : uR X 2 = X 0+X 1+X 3+X 4+X 5+X 6 := by
      change (X 0+(X 1+(X 3+(X 4+(X 5+(X 6+0)))))) = _
      grind
    have hv : vR X t 2 = X 0+X 1+t*(X 3+X 4)-t*(X 5+X 6) := by
      change (1*X 0+(1*X 1+(t*X 3+(t*X 4+((-t)*X 5+((-t)*X 6+0)))))) = _
      grind
    have hw : wR X t 2 = X 0-X 1 := by
      change (1*X 0+((-1)*X 1+(0*X 3+(0*X 4+(0*X 5+(0*X 6+0)))))) = _
      grind
    change (uR X 2)^3 * vR X t 2 * wR X t 2=0
    rw [hu,hv,hw]
    exact delete_unit (X 0) (X 1) (X 3) (X 4) (X 5) (X 6) t (hx 0 (by decide)) (hx 1 (by decide)) (hx 3 (by decide)) (hx 4 (by decide)) (hx 5 (by decide)) (hx 6 (by decide))
  · have hu : uR X 3 = X 0+X 1+X 2+X 4+X 5+X 6 := by
      change (X 0+(X 1+(X 2+(X 4+(X 5+(X 6+0)))))) = _
      grind
    have hv : vR X t 3 = X 0+X 1+X 2+t*X 4-t*(X 5+X 6) := by
      change (1*X 0+(1*X 1+(1*X 2+(t*X 4+((-t)*X 5+((-t)*X 6+0)))))) = _
      grind
    have hw : wR X t 3 = 3*(X 0+X 1+X 2)+t*X 4+(t-6)*(X 5+X 6) := by
      change (3*X 0+(3*X 1+(3*X 2+(t*X 4+((t-6)*X 5+((t-6)*X 6+0)))))) = _
      grind
    change (uR X 3)^3 * vR X t 3 * wR X t 3=0
    rw [hu,hv,hw]
    exact delete_nonunit (X 0) (X 1) (X 2) (X 4) (X 5) (X 6) t (hx 0 (by decide)) (hx 1 (by decide)) (hx 2 (by decide)) (hx 4 (by decide)) (hx 5 (by decide)) (hx 6 (by decide)) ht
  · have hu : uR X 4 = X 0+X 1+X 2+X 3+X 5+X 6 := by
      change (X 0+(X 1+(X 2+(X 3+(X 5+(X 6+0)))))) = _
      grind
    have hv : vR X t 4 = X 0+X 1+X 2+t*X 3-t*(X 5+X 6) := by
      change (1*X 0+(1*X 1+(1*X 2+(t*X 3+((-t)*X 5+((-t)*X 6+0)))))) = _
      grind
    have hw : wR X t 4 = 3*(X 0+X 1+X 2)+t*X 3+(t-6)*(X 5+X 6) := by
      change (3*X 0+(3*X 1+(3*X 2+(t*X 3+((t-6)*X 5+((t-6)*X 6+0)))))) = _
      grind
    change (uR X 4)^3 * vR X t 4 * wR X t 4=0
    rw [hu,hv,hw]
    exact delete_nonunit (X 0) (X 1) (X 2) (X 3) (X 5) (X 6) t (hx 0 (by decide)) (hx 1 (by decide)) (hx 2 (by decide)) (hx 3 (by decide)) (hx 5 (by decide)) (hx 6 (by decide)) ht
  · have hu : uR X 5 = X 0+X 1+X 2+X 6+X 3+X 4 := by
      change (X 0+(X 1+(X 2+(X 3+(X 4+(X 6+0)))))) = _
      grind
    have hv : vR X t 5 = X 0+X 1+X 2+(-t)*X 6-(-t)*(X 3+X 4) := by
      change (1*X 0+(1*X 1+(1*X 2+(t*X 3+(t*X 4+((-t)*X 6+0)))))) = _
      grind
    have hw : wR X t 5 = 3*(X 0+X 1+X 2)+(-t)*X 6+((-t)-6)*(X 3+X 4) := by
      change (3*X 0+(3*X 1+(3*X 2+(((-t)-6)*X 3+(((-t)-6)*X 4+((-t)*X 6+0)))))) = _
      grind
    change (uR X 5)^3 * vR X t 5 * wR X t 5=0
    rw [hu,hv,hw]
    exact delete_nonunit (X 0) (X 1) (X 2) (X 6) (X 3) (X 4) (-t) (hx 0 (by decide)) (hx 1 (by decide)) (hx 2 (by decide)) (hx 6 (by decide)) (hx 3 (by decide)) (hx 4 (by decide)) (by grind)
  · have hu : uR X 6 = X 0+X 1+X 2+X 5+X 3+X 4 := by
      change (X 0+(X 1+(X 2+(X 3+(X 4+(X 5+0)))))) = _
      grind
    have hv : vR X t 6 = X 0+X 1+X 2+(-t)*X 5-(-t)*(X 3+X 4) := by
      change (1*X 0+(1*X 1+(1*X 2+(t*X 3+(t*X 4+((-t)*X 5+0)))))) = _
      grind
    have hw : wR X t 6 = 3*(X 0+X 1+X 2)+(-t)*X 5+((-t)-6)*(X 3+X 4) := by
      change (3*X 0+(3*X 1+(3*X 2+(((-t)-6)*X 3+(((-t)-6)*X 4+((-t)*X 5+0)))))) = _
      grind
    change (uR X 6)^3 * vR X t 6 * wR X t 6=0
    rw [hu,hv,hw]
    exact delete_nonunit (X 0) (X 1) (X 2) (X 5) (X 3) (X 4) (-t) (hx 0 (by decide)) (hx 1 (by decide)) (hx 2 (by decide)) (hx 5 (by decide)) (hx 3 (by decide)) (hx 4 (by decide)) (by grind)

#print axioms group_nonunit
#print axioms delete_unit
#print axioms delete_nonunit
#print axioms full_support
#print axioms avoid_deleted
#print axioms witness_nonzero_coeff
#print axioms actual_all_deletions
end YuS5Seven
