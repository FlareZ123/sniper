import Std
namespace FourTorsion104
def RepLE (k a b c e : Nat) : Prop :=
  exists s t p q r w : Nat, s+t+p+q+r+w=k /\
    s+7*t+37*p<=a /\ 12*s+t+37*q<=b /\ 11*s+21*t+37*r<=c /\ 13*s+8*t+37*w<=e
def capacityCheck (s t : Nat) : Bool :=
  if s+7*t<=146 && 12*s+t<=371 && 11*s+21*t<=562 && 13*s+8*t<=458 then
    s+t+(146-s-7*t)/37+(371-12*s-t)/37+(562-11*s-21*t)/37+(458-13*s-8*t)/37 <= 40
  else true
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem capacity_finite : forall s : Fin 31, forall t : Fin 21,
    capacityCheck s.val t.val = true := by decide
theorem nonmember : Not (RepLE 41 146 371 562 458) := by
  rintro ⟨s,t,p,q,r,w,hk,ha,hb,hc,he⟩
  have hs : s < 31 := by omega
  have ht : t < 21 := by omega
  have h := capacity_finite ⟨s,hs⟩ ⟨t,ht⟩
  dsimp [capacityCheck] at h
  have h1 : s+7*t<=146 := by omega
  have h2 : 12*s+t<=371 := by omega
  have h3 : 11*s+21*t<=562 := by omega
  have h4 : 13*s+8*t<=458 := by omega
  simp [h1,h2,h3,h4] at h
  have hp : p <= (146-s-7*t)/37 := (Nat.le_div_iff_mul_le (by decide)).mpr (by omega)
  have hq : q <= (371-12*s-t)/37 := (Nat.le_div_iff_mul_le (by decide)).mpr (by omega)
  have hr : r <= (562-11*s-21*t)/37 := (Nat.le_div_iff_mul_le (by decide)).mpr (by omega)
  have hw : w <= (458-13*s-8*t)/37 := (Nat.le_div_iff_mul_le (by decide)).mpr (by omega)
  omega
theorem aug1 : RepLE 41 147 371 562 458 := by
  exact ⟨5,15,1,8,5,7,by decide,by decide,by decide,by decide,by decide⟩
theorem aug2 : RepLE 41 146 372 562 458 := by
  exact ⟨2,15,1,9,6,8,by decide,by decide,by decide,by decide,by decide⟩
theorem aug3 : RepLE 41 146 371 563 458 := by
  exact ⟨11,14,1,6,4,5,by decide,by decide,by decide,by decide,by decide⟩
theorem aug4 : RepLE 41 146 371 562 459 := by
  exact ⟨5,3,3,8,12,10,by decide,by decide,by decide,by decide,by decide⟩
theorem pure1 : RepLE 42 183 371 562 458 := by
  exact ⟨1,26,0,9,0,6,by decide,by decide,by decide,by decide,by decide⟩
theorem pure2 : RepLE 42 146 408 562 458 := by
  exact ⟨34,0,3,0,5,0,by decide,by decide,by decide,by decide,by decide⟩
theorem pure3 : RepLE 42 146 371 599 458 := by
  exact ⟨20,18,0,3,0,1,by decide,by decide,by decide,by decide,by decide⟩
theorem pure4 : RepLE 42 146 371 562 495 := by
  exact ⟨30,11,1,0,0,0,by decide,by decide,by decide,by decide,by decide⟩
theorem four_torsion : Not (RepLE 41 146 371 562 458) /\
    RepLE 41 147 371 562 458 /\ RepLE 41 146 372 562 458 /\
    RepLE 41 146 371 563 458 /\ RepLE 41 146 371 562 459 /\
    RepLE 42 183 371 562 458 /\ RepLE 42 146 408 562 458 /\
    RepLE 42 146 371 599 458 /\ RepLE 42 146 371 562 495 :=
  ⟨nonmember,aug1,aug2,aug3,aug4,pure1,pure2,pure3,pure4⟩
#print axioms capacity_finite
#print axioms four_torsion
end FourTorsion104
