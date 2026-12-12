import Std
namespace CenteredMixedCyclic30

set_option maxHeartbeats 10000000

-- Algebra behind the leading scalar and squared divisibility.
theorem scalar_numerator (p m s a : Int) :
    (m-2)*(a*(a-1)*(m-s-1)+(p-a)*(p-a-1)*s)-2*p*(p-1)*s*(m-s-1) =
      a*(a-1)*(m-1)*(m-2)-(p-1)*s*(p*(m-2*s)+2*a*(m-2)) := by grind

theorem scalar_factorization (p m s a : Int) :
    (p*m*a-p*(p*s+a))*(p-1)*(p*m-2*(p*s+a)) - (p*m-2)*(p*m-p)*a*(p-a) =
      p^2*(a*(a-1)*(m-1)*(m-2)-(p-1)*s*(p*(m-2*s)+2*a*(m-2))) := by grind

theorem square_obstruction (D p a H : Int) (hD : 0<D) (hp : 0<p) (hsmall : p<2*D)
    (ha : 0<a) (hap : a<p) (hprod : a*(p-a)=D^2*H) : False := by
  have hpa : 0<p-a := by omega
  have hpos : 0<a*(p-a) := Int.mul_pos ha hpa
  have hDsq : 0<D^2 := by
    have hz := Int.mul_pos hD hD
    grind
  have hH : 0<H := by
    by_cases h : 0<H
    · exact h
    · have hneg : D^2*H<=0 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega)
      omega
  have hH1 : 1<=H := by omega
  have hge : D^2<=D^2*H := by
    have hz := Int.mul_nonneg (show 0<=D^2 by omega) (show 0<=H-1 by omega)
    grind
  have hmax : 4*(a*(p-a))<=p^2 := by
    have hs := Int.sq_nonneg (p-2*a)
    grind
  have hgap : p^2<4*D^2 := by
    have hz := Int.mul_pos (show 0<2*D-p by omega) (show 0<2*D+p by omega)
    grind
  omega

theorem denominator_margin (m s : Int) (hm : 1<m) : 4*s*(m-s-1)<m^2 := by
  have h := Int.sq_nonneg (m-1-2*s)
  grind

theorem large_margin (m : Nat) (hm : 100<=m) : 806400 < m^3 := by
  obtain ⟨x,hx⟩ : ∃ x : Nat, m=100+x := ⟨m-100,by omega⟩
  subst m
  grind

theorem odd_reciprocal_factor (j : Nat) : 4*j*(j+1)<(2*j+1)^2 := by grind

-- Direct finite certificates. Choose is computed by the integer product quotient.
def C (n k : Nat) : Nat :=
  if k>n then 0 else
    ((List.range k).foldl (fun x i => x*(n-i)) 1) /
      ((List.range k).foldl (fun x i => x*(i+1)) 1)

def divsGtOne (L : Nat) : List Nat :=
  ((List.range (L+1)).filter (fun g => g>1 && L%g==0))

def finitePairs : List (Nat × Nat) :=
  (List.range 34).flatMap fun L =>
    ((List.range 34).filter (fun D =>
      L>=11 && L%2==1 && D>=3 && D%2==1 && D*L<100 && Nat.gcd D L==1)).map fun D => (D,L)

def margin (DL : Nat × Nat) : Bool :=
  let D := DL.1
  let L := DL.2
  let gs := divsGtOne L
  let g0 := gs.head!
  let m := D*L
  let c := L-1-L/g0
  let R := m-m/g0-1
  decide (m^2*(2*D-1)*(2*D-2)*(gs.map (fun g => g^2)).sum < 4*C R c)

theorem finite_rows : finitePairs =
    [(3,11),(5,11),(7,11),(9,11),(3,13),(5,13),(7,13),(3,17),(5,17),
     (3,19),(5,19),(3,23),(3,25),(3,29),(3,31)] := by decide

theorem finite_margins : finitePairs.all margin = true := by decide

theorem small_base_margins :
    3*25*5*7<C 27 3 ∧ 3*49*7*5<C 29 5 ∧ 245*63^2<C 53 5 := by decide

-- Raw pure-p moment in the exceptional D=3, E=35 case, computed by layers.
def rawRows (k d g : Nat) : Nat :=
  ((List.range k).map (fun i => if Nat.gcd (i+1) d == g then k-i else 0)).sum

def signedLayerSum (k d g M : Nat) : Int :=
  ((List.range (k/d+1)).map (fun h =>
      ((-1 : Int)^h) * Int.ofNat (C M h) * Int.ofNat (rawRows (k-h*d) d g))).sum

def residualPureFive (k : Nat) : Int := signedLayerSum k 5 1 21 + 6*signedLayerSum k 35 7 3

theorem residual_exact :
    [35,38,41,44,47,50].map residualPureFive =
      [208932,69468,-409146,119964,523104,-417460] := by decide

theorem residual_nonzero : [35,38,41,44,47,50].all (fun k => residualPureFive k != 0) = true := by decide

#print axioms scalar_numerator
#print axioms scalar_factorization
#print axioms square_obstruction
#print axioms denominator_margin
#print axioms large_margin
#print axioms odd_reciprocal_factor
#print axioms finite_rows
#print axioms finite_margins
#print axioms small_base_margins
#print axioms residual_exact
#print axioms residual_nonzero
end CenteredMixedCyclic30
