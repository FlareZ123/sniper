import Std
open Lean.Grind
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace S5Eight62

def ratios {R : Type u} [CommRing R] (i : Fin 8) : R := if i.val=0 then -18 else if i.val<3 then 12 else if i.val<5 then -3 else 2

def witness {R : Type u} [CommRing R] (i j : Fin 8) : R :=
  if j=i then 0 else if i.val=0 then
    if j.val=1 then 1 else if j.val=2 then -1 else 0
  else if i.val<3 then
    if j.val=3 then 1 else if j.val=4 then -1 else 0
  else if i.val<5 then
    if j.val=0 then -2 else if j.val<3 then -4 else if j.val<5 then -1 else 2
  else if i.val=5 then
    if j.val=6 then 1 else if j.val=7 then -1 else 0
  else if i.val=6 then
    if j.val=5 then 1 else if j.val=7 then -1 else 0
  else if j.val=5 then 1 else if j.val=6 then -1 else 0

def row (i p q : Fin 8) : Int := if i=p || i=q || p=q then 0 else 6-ratios i-ratios p-ratios q

def dot (i p : Fin 8) : Int := (List.ofFn (fun q : Fin 8 => row i p q*witness i q)).sum

theorem total : (List.ofFn (ratios (R:=Int))).sum=6 := by decide
theorem full_support : ∀ i : Fin 8, ratios (R:=Int) i ≠ 0 := by decide
theorem deleted_avoidance : ∀ i : Fin 8, witness (R:=Int) i i=0 := by decide
theorem nonzero_witness : ∀ i : Fin 8, ∃ j : Fin 8, j≠i ∧ witness (R:=Int) i j≠0 := by decide
theorem all_rows : ∀ i p : Fin 8, dot i p=0 := by decide

/-- The non-eigen deletion identity grouped by nilpotency degree. -/
theorem core_ring {R : Type u} [CommRing R] (a b c d : R)
    (ha : a*a=0) (hb : b*b*b=0) (hc : c*c=0) (hd : d*d*d*d=0) :
    (a+b+c+d)^4 * (-18*a+12*b-3*c+2*d) * (-2*a-4*b-c+2*d)=0 := by grind

/-- Any pair-difference kills the contribution of the equal-ratio pair. -/
theorem pair_ring {R : Type u} [CommRing R] (a b U V r : R)
    (ha : a*a=0) (hb : b*b=0) (hV : U^4*V=0) :
    (U+a+b)^4*(V+r*(a+b))*(a-b)=0 := by grind

/-- The individual degree-five coefficient in the squarefree expansion. -/
theorem five_monomial {R : Type u} [CommRing R] (a b c d e : R)
    (ha : a*a=0) (hb : b*b=0) (hc : c*c=0) (hd : d*d=0) (he : e*e=0) :
    (a+b+c+d+e)^4*a=24*a*b*c*d*e := by grind

/-- The five-variable residual with coefficient sum zero. -/
theorem five_ring {R : Type u} [CommRing R] (a b c d e A B C D E : R)
    (ha : a*a=0) (hb : b*b=0) (hc : c*c=0) (hd : d*d=0) (he : e*e=0)
    (h : A+B+C+D+E=0) :
    (a+b+c+d+e)^4*(A*a+B*b+C*c+D*d+E*e)=0 := by
  have p := five_monomial a b c d e ha hb hc hd he
  have q := five_monomial b a c d e hb ha hc hd he
  have r := five_monomial c a b d e hc ha hb hd he
  have s := five_monomial d a b c e hd ha hb hc he
  have t := five_monomial e a b c d he ha hb hc hd
  have hq : b+a+c+d+e=a+b+c+d+e := by grind
  have hr : c+a+b+d+e=a+b+c+d+e := by grind
  have hs : d+a+b+c+e=a+b+c+d+e := by grind
  have ht : e+a+b+c+d=a+b+c+d+e := by grind
  rw [hq] at q
  rw [hr] at r
  rw [hs] at s
  rw [ht] at t
  calc
    _ = A*((a+b+c+d+e)^4*a)+B*((a+b+c+d+e)^4*b)+C*((a+b+c+d+e)^4*c)+D*((a+b+c+d+e)^4*d)+E*((a+b+c+d+e)^4*e) := by grind
    _ = 0 := by rw [p,q,r,s,t]; grind

def retained (i : Fin 8) : List (Fin 8) := (List.ofFn id).filter (· != i)
def uR {R : Type u} [CommRing R] (X : Fin 8 → R) (i : Fin 8) : R :=
  (retained i).foldr (fun j acc => X j+acc) 0
def vR {R : Type u} [CommRing R] (X : Fin 8 → R) (i : Fin 8) : R :=
  (retained i).foldr (fun j acc => (ratios j : R)*X j+acc) 0
def wR {R : Type u} [CommRing R] (X : Fin 8 → R) (i : Fin 8) : R :=
  (retained i).foldr (fun j acc => (witness i j : R)*X j+acc) 0

/-- All eight literal squarefree ring restrictions, with original exponents
    (i,j,k)=(4,1,1). -/
theorem actual_all_deletions {R : Type u} [CommRing R] (X : Fin 8 → R)
    (hx : ∀ i, X i * X i=0) (i : Fin 8) :
    (uR X i)^4*vR X i*wR X i=0 := by
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 := by omega
  rcases hi with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change (X 1+(X 2+(X 3+(X 4+(X 5+(X 6+(X 7+0)))))))^4 * ((12 : R)*X 1+((12 : R)*X 2+((-3 : R)*X 3+((-3 : R)*X 4+((2 : R)*X 5+((2 : R)*X 6+((2 : R)*X 7+0))))))) * ((1 : R)*X 1+((-1 : R)*X 2+((0 : R)*X 3+((0 : R)*X 4+((0 : R)*X 5+((0 : R)*X 6+((0 : R)*X 7+0)))))))=0
    have hV : (X 3+X 4+X 5+X 6+X 7)^4*((-3 : R)*X 3+(-3 : R)*X 4+(2 : R)*X 5+(2 : R)*X 6+(2 : R)*X 7)=0 :=
      five_ring (X 3) (X 4) (X 5) (X 6) (X 7) (-3 : R) (-3 : R) (2 : R) (2 : R) (2 : R) (hx 3) (hx 4) (hx 5) (hx 6) (hx 7) (by grind)
    have h := pair_ring (X 1) (X 2) (X 3+X 4+X 5+X 6+X 7) ((-3 : R)*X 3+(-3 : R)*X 4+(2 : R)*X 5+(2 : R)*X 6+(2 : R)*X 7) (12 : R) (hx 1) (hx 2) hV
    have hU : (X 1+(X 2+(X 3+(X 4+(X 5+(X 6+(X 7+0))))))) = (X 3+X 4+X 5+X 6+X 7)+X 1+X 2 := by grind
    have hVr : ((12 : R)*X 1+((12 : R)*X 2+((-3 : R)*X 3+((-3 : R)*X 4+((2 : R)*X 5+((2 : R)*X 6+((2 : R)*X 7+0))))))) = ((-3 : R)*X 3+(-3 : R)*X 4+(2 : R)*X 5+(2 : R)*X 6+(2 : R)*X 7)+(12 : R)*(X 1+X 2) := by grind
    have hW : ((1 : R)*X 1+((-1 : R)*X 2+((0 : R)*X 3+((0 : R)*X 4+((0 : R)*X 5+((0 : R)*X 6+((0 : R)*X 7+0))))))) = X 1-X 2 := by grind
    rw [hU,hVr,hW]
    exact h
  · change (X 0+(X 2+(X 3+(X 4+(X 5+(X 6+(X 7+0)))))))^4 * ((-18 : R)*X 0+((12 : R)*X 2+((-3 : R)*X 3+((-3 : R)*X 4+((2 : R)*X 5+((2 : R)*X 6+((2 : R)*X 7+0))))))) * ((0 : R)*X 0+((0 : R)*X 2+((1 : R)*X 3+((-1 : R)*X 4+((0 : R)*X 5+((0 : R)*X 6+((0 : R)*X 7+0)))))))=0
    have hV : (X 0+X 2+X 5+X 6+X 7)^4*((-18 : R)*X 0+(12 : R)*X 2+(2 : R)*X 5+(2 : R)*X 6+(2 : R)*X 7)=0 :=
      five_ring (X 0) (X 2) (X 5) (X 6) (X 7) (-18 : R) (12 : R) (2 : R) (2 : R) (2 : R) (hx 0) (hx 2) (hx 5) (hx 6) (hx 7) (by grind)
    have h := pair_ring (X 3) (X 4) (X 0+X 2+X 5+X 6+X 7) ((-18 : R)*X 0+(12 : R)*X 2+(2 : R)*X 5+(2 : R)*X 6+(2 : R)*X 7) (-3 : R) (hx 3) (hx 4) hV
    have hU : (X 0+(X 2+(X 3+(X 4+(X 5+(X 6+(X 7+0))))))) = (X 0+X 2+X 5+X 6+X 7)+X 3+X 4 := by grind
    have hVr : ((-18 : R)*X 0+((12 : R)*X 2+((-3 : R)*X 3+((-3 : R)*X 4+((2 : R)*X 5+((2 : R)*X 6+((2 : R)*X 7+0))))))) = ((-18 : R)*X 0+(12 : R)*X 2+(2 : R)*X 5+(2 : R)*X 6+(2 : R)*X 7)+(-3 : R)*(X 3+X 4) := by grind
    have hW : ((0 : R)*X 0+((0 : R)*X 2+((1 : R)*X 3+((-1 : R)*X 4+((0 : R)*X 5+((0 : R)*X 6+((0 : R)*X 7+0))))))) = X 3-X 4 := by grind
    rw [hU,hVr,hW]
    exact h
  · change (X 0+(X 1+(X 3+(X 4+(X 5+(X 6+(X 7+0)))))))^4 * ((-18 : R)*X 0+((12 : R)*X 1+((-3 : R)*X 3+((-3 : R)*X 4+((2 : R)*X 5+((2 : R)*X 6+((2 : R)*X 7+0))))))) * ((0 : R)*X 0+((0 : R)*X 1+((1 : R)*X 3+((-1 : R)*X 4+((0 : R)*X 5+((0 : R)*X 6+((0 : R)*X 7+0)))))))=0
    have hV : (X 0+X 1+X 5+X 6+X 7)^4*((-18 : R)*X 0+(12 : R)*X 1+(2 : R)*X 5+(2 : R)*X 6+(2 : R)*X 7)=0 :=
      five_ring (X 0) (X 1) (X 5) (X 6) (X 7) (-18 : R) (12 : R) (2 : R) (2 : R) (2 : R) (hx 0) (hx 1) (hx 5) (hx 6) (hx 7) (by grind)
    have h := pair_ring (X 3) (X 4) (X 0+X 1+X 5+X 6+X 7) ((-18 : R)*X 0+(12 : R)*X 1+(2 : R)*X 5+(2 : R)*X 6+(2 : R)*X 7) (-3 : R) (hx 3) (hx 4) hV
    have hU : (X 0+(X 1+(X 3+(X 4+(X 5+(X 6+(X 7+0))))))) = (X 0+X 1+X 5+X 6+X 7)+X 3+X 4 := by grind
    have hVr : ((-18 : R)*X 0+((12 : R)*X 1+((-3 : R)*X 3+((-3 : R)*X 4+((2 : R)*X 5+((2 : R)*X 6+((2 : R)*X 7+0))))))) = ((-18 : R)*X 0+(12 : R)*X 1+(2 : R)*X 5+(2 : R)*X 6+(2 : R)*X 7)+(-3 : R)*(X 3+X 4) := by grind
    have hW : ((0 : R)*X 0+((0 : R)*X 1+((1 : R)*X 3+((-1 : R)*X 4+((0 : R)*X 5+((0 : R)*X 6+((0 : R)*X 7+0))))))) = X 3-X 4 := by grind
    rw [hU,hVr,hW]
    exact h
  · change (X 0+(X 1+(X 2+(X 4+(X 5+(X 6+(X 7+0)))))))^4 * ((-18 : R)*X 0+((12 : R)*X 1+((12 : R)*X 2+((-3 : R)*X 4+((2 : R)*X 5+((2 : R)*X 6+((2 : R)*X 7+0))))))) * ((-2 : R)*X 0+((-4 : R)*X 1+((-4 : R)*X 2+((-1 : R)*X 4+((2 : R)*X 5+((2 : R)*X 6+((2 : R)*X 7+0)))))))=0
    have hB : (X 1+X 2)*(X 1+X 2)*(X 1+X 2)=0 := by grind [hx 1,hx 2]
    have hD : (X 5+X 6+X 7)*(X 5+X 6+X 7)*(X 5+X 6+X 7)*(X 5+X 6+X 7)=0 := by grind [hx 5,hx 6,hx 7]
    have h := core_ring (X 0) (X 1+X 2) (X 4) (X 5+X 6+X 7) (hx 0) hB (hx 4) hD
    have hU : (X 0+(X 1+(X 2+(X 4+(X 5+(X 6+(X 7+0))))))) = X 0+(X 1+X 2)+X 4+(X 5+X 6+X 7) := by grind
    have hVr : ((-18 : R)*X 0+((12 : R)*X 1+((12 : R)*X 2+((-3 : R)*X 4+((2 : R)*X 5+((2 : R)*X 6+((2 : R)*X 7+0))))))) = -18*X 0+12*(X 1+X 2)-3*X 4+2*(X 5+X 6+X 7) := by grind
    have hW : ((-2 : R)*X 0+((-4 : R)*X 1+((-4 : R)*X 2+((-1 : R)*X 4+((2 : R)*X 5+((2 : R)*X 6+((2 : R)*X 7+0))))))) = -2*X 0-4*(X 1+X 2)-X 4+2*(X 5+X 6+X 7) := by grind
    rw [hU,hVr,hW]
    exact h
  · change (X 0+(X 1+(X 2+(X 3+(X 5+(X 6+(X 7+0)))))))^4 * ((-18 : R)*X 0+((12 : R)*X 1+((12 : R)*X 2+((-3 : R)*X 3+((2 : R)*X 5+((2 : R)*X 6+((2 : R)*X 7+0))))))) * ((-2 : R)*X 0+((-4 : R)*X 1+((-4 : R)*X 2+((-1 : R)*X 3+((2 : R)*X 5+((2 : R)*X 6+((2 : R)*X 7+0)))))))=0
    have hB : (X 1+X 2)*(X 1+X 2)*(X 1+X 2)=0 := by grind [hx 1,hx 2]
    have hD : (X 5+X 6+X 7)*(X 5+X 6+X 7)*(X 5+X 6+X 7)*(X 5+X 6+X 7)=0 := by grind [hx 5,hx 6,hx 7]
    have h := core_ring (X 0) (X 1+X 2) (X 3) (X 5+X 6+X 7) (hx 0) hB (hx 3) hD
    have hU : (X 0+(X 1+(X 2+(X 3+(X 5+(X 6+(X 7+0))))))) = X 0+(X 1+X 2)+X 3+(X 5+X 6+X 7) := by grind
    have hVr : ((-18 : R)*X 0+((12 : R)*X 1+((12 : R)*X 2+((-3 : R)*X 3+((2 : R)*X 5+((2 : R)*X 6+((2 : R)*X 7+0))))))) = -18*X 0+12*(X 1+X 2)-3*X 3+2*(X 5+X 6+X 7) := by grind
    have hW : ((-2 : R)*X 0+((-4 : R)*X 1+((-4 : R)*X 2+((-1 : R)*X 3+((2 : R)*X 5+((2 : R)*X 6+((2 : R)*X 7+0))))))) = -2*X 0-4*(X 1+X 2)-X 3+2*(X 5+X 6+X 7) := by grind
    rw [hU,hVr,hW]
    exact h
  · change (X 0+(X 1+(X 2+(X 3+(X 4+(X 6+(X 7+0)))))))^4 * ((-18 : R)*X 0+((12 : R)*X 1+((12 : R)*X 2+((-3 : R)*X 3+((-3 : R)*X 4+((2 : R)*X 6+((2 : R)*X 7+0))))))) * ((0 : R)*X 0+((0 : R)*X 1+((0 : R)*X 2+((0 : R)*X 3+((0 : R)*X 4+((1 : R)*X 6+((-1 : R)*X 7+0)))))))=0
    have hV : (X 0+X 1+X 2+X 3+X 4)^4*((-18 : R)*X 0+(12 : R)*X 1+(12 : R)*X 2+(-3 : R)*X 3+(-3 : R)*X 4)=0 :=
      five_ring (X 0) (X 1) (X 2) (X 3) (X 4) (-18 : R) (12 : R) (12 : R) (-3 : R) (-3 : R) (hx 0) (hx 1) (hx 2) (hx 3) (hx 4) (by grind)
    have h := pair_ring (X 6) (X 7) (X 0+X 1+X 2+X 3+X 4) ((-18 : R)*X 0+(12 : R)*X 1+(12 : R)*X 2+(-3 : R)*X 3+(-3 : R)*X 4) (2 : R) (hx 6) (hx 7) hV
    have hU : (X 0+(X 1+(X 2+(X 3+(X 4+(X 6+(X 7+0))))))) = (X 0+X 1+X 2+X 3+X 4)+X 6+X 7 := by grind
    have hVr : ((-18 : R)*X 0+((12 : R)*X 1+((12 : R)*X 2+((-3 : R)*X 3+((-3 : R)*X 4+((2 : R)*X 6+((2 : R)*X 7+0))))))) = ((-18 : R)*X 0+(12 : R)*X 1+(12 : R)*X 2+(-3 : R)*X 3+(-3 : R)*X 4)+(2 : R)*(X 6+X 7) := by grind
    have hW : ((0 : R)*X 0+((0 : R)*X 1+((0 : R)*X 2+((0 : R)*X 3+((0 : R)*X 4+((1 : R)*X 6+((-1 : R)*X 7+0))))))) = X 6-X 7 := by grind
    rw [hU,hVr,hW]
    exact h
  · change (X 0+(X 1+(X 2+(X 3+(X 4+(X 5+(X 7+0)))))))^4 * ((-18 : R)*X 0+((12 : R)*X 1+((12 : R)*X 2+((-3 : R)*X 3+((-3 : R)*X 4+((2 : R)*X 5+((2 : R)*X 7+0))))))) * ((0 : R)*X 0+((0 : R)*X 1+((0 : R)*X 2+((0 : R)*X 3+((0 : R)*X 4+((1 : R)*X 5+((-1 : R)*X 7+0)))))))=0
    have hV : (X 0+X 1+X 2+X 3+X 4)^4*((-18 : R)*X 0+(12 : R)*X 1+(12 : R)*X 2+(-3 : R)*X 3+(-3 : R)*X 4)=0 :=
      five_ring (X 0) (X 1) (X 2) (X 3) (X 4) (-18 : R) (12 : R) (12 : R) (-3 : R) (-3 : R) (hx 0) (hx 1) (hx 2) (hx 3) (hx 4) (by grind)
    have h := pair_ring (X 5) (X 7) (X 0+X 1+X 2+X 3+X 4) ((-18 : R)*X 0+(12 : R)*X 1+(12 : R)*X 2+(-3 : R)*X 3+(-3 : R)*X 4) (2 : R) (hx 5) (hx 7) hV
    have hU : (X 0+(X 1+(X 2+(X 3+(X 4+(X 5+(X 7+0))))))) = (X 0+X 1+X 2+X 3+X 4)+X 5+X 7 := by grind
    have hVr : ((-18 : R)*X 0+((12 : R)*X 1+((12 : R)*X 2+((-3 : R)*X 3+((-3 : R)*X 4+((2 : R)*X 5+((2 : R)*X 7+0))))))) = ((-18 : R)*X 0+(12 : R)*X 1+(12 : R)*X 2+(-3 : R)*X 3+(-3 : R)*X 4)+(2 : R)*(X 5+X 7) := by grind
    have hW : ((0 : R)*X 0+((0 : R)*X 1+((0 : R)*X 2+((0 : R)*X 3+((0 : R)*X 4+((1 : R)*X 5+((-1 : R)*X 7+0))))))) = X 5-X 7 := by grind
    rw [hU,hVr,hW]
    exact h
  · change (X 0+(X 1+(X 2+(X 3+(X 4+(X 5+(X 6+0)))))))^4 * ((-18 : R)*X 0+((12 : R)*X 1+((12 : R)*X 2+((-3 : R)*X 3+((-3 : R)*X 4+((2 : R)*X 5+((2 : R)*X 6+0))))))) * ((0 : R)*X 0+((0 : R)*X 1+((0 : R)*X 2+((0 : R)*X 3+((0 : R)*X 4+((1 : R)*X 5+((-1 : R)*X 6+0)))))))=0
    have hV : (X 0+X 1+X 2+X 3+X 4)^4*((-18 : R)*X 0+(12 : R)*X 1+(12 : R)*X 2+(-3 : R)*X 3+(-3 : R)*X 4)=0 :=
      five_ring (X 0) (X 1) (X 2) (X 3) (X 4) (-18 : R) (12 : R) (12 : R) (-3 : R) (-3 : R) (hx 0) (hx 1) (hx 2) (hx 3) (hx 4) (by grind)
    have h := pair_ring (X 5) (X 6) (X 0+X 1+X 2+X 3+X 4) ((-18 : R)*X 0+(12 : R)*X 1+(12 : R)*X 2+(-3 : R)*X 3+(-3 : R)*X 4) (2 : R) (hx 5) (hx 6) hV
    have hU : (X 0+(X 1+(X 2+(X 3+(X 4+(X 5+(X 6+0))))))) = (X 0+X 1+X 2+X 3+X 4)+X 5+X 6 := by grind
    have hVr : ((-18 : R)*X 0+((12 : R)*X 1+((12 : R)*X 2+((-3 : R)*X 3+((-3 : R)*X 4+((2 : R)*X 5+((2 : R)*X 6+0))))))) = ((-18 : R)*X 0+(12 : R)*X 1+(12 : R)*X 2+(-3 : R)*X 3+(-3 : R)*X 4)+(2 : R)*(X 5+X 6) := by grind
    have hW : ((0 : R)*X 0+((0 : R)*X 1+((0 : R)*X 2+((0 : R)*X 3+((0 : R)*X 4+((1 : R)*X 5+((-1 : R)*X 6+0))))))) = X 5-X 6 := by grind
    rw [hU,hVr,hW]
    exact h

/-- Integer count parametrization: exact full ratio sum and retained kernel
    coefficient sum in the entire fixed-ratio infinite family. -/
theorem infinite_counts (A s : Int) :
    -18*A+12*(A+s)-3*(8*s-6)+2*(3*A+6*s-6)=6 ∧
    -2*A-4*(A+s)-(8*s-7)+2*(3*A+6*s-6) = -5 ∧
    -2*45*A-4*(-15)*(A+s)-15*(8*s-7)+2*5*(3*A+6*s-6)=45 := by omega

/-- A rank-two row-sum formula with scaled kernel coefficients. -/
theorem core_row (d w : Int) (h : 2*d*w=45-5*d) : d*(-5)+45-2*d*w=0 := by omega

#print axioms total
#print axioms full_support
#print axioms deleted_avoidance
#print axioms nonzero_witness
#print axioms all_rows
#print axioms core_ring
#print axioms pair_ring
#print axioms five_ring
#print axioms actual_all_deletions
#print axioms infinite_counts
#print axioms core_row
end S5Eight62
