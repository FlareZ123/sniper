import Std

namespace PSTMinimalCensus13

-- All-order reduction: by the A18 parity theorem l>=2. At m=512,
-- distinct positive odd-square gaps (at least one >=16) force l=2,
-- gaps 8 and 16. The exact support fractions are 1/3 and 3/5.
theorem factors512 (l g h : Nat) (hl : 2≤l) (hg : 8≤g) (hh : 16≤h)
    (hm : 512=2*l*g*h) : l=2 ∧ g=8 ∧ h=16 := by
  have hl' : l=2 := by
    by_cases h' : l=2
    · exact h'
    exfalso
    have hl3 : 3≤l := by omega
    have hp := Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul (Nat.le_refl 2) hl3) hg) hh
    omega
  subst l
  have hg' : g=8 := by
    by_cases h' : g=8
    · exact h'
    exfalso
    have hg9 : 9≤g := by omega
    have hp := Nat.mul_le_mul (Nat.mul_le_mul (Nat.le_refl 4) hg9) hh
    have he : 4*g*h = 512 := by simpa using hm.symm
    rw [he] at hp
    omega
  subst g
  omega

def pv (A D u v : Nat) : Int :=
  let a : Int := (u : Int)*(u : Int)
  let b : Int := (v : Int)*(v : Int)
  (A : Int)*a*a-((A : Int)+(D : Int)-1)*a*b+(D : Int)*b*b

def centerOK (d : Nat) : Prop :=
  3≤d ∧ d≤257 ∧ d∣900 ∧ 0<pv (900/d) 18 1 3 ∧ pv (900/d) 18 3 5<0
instance (d : Nat) : Decidable (centerOK d) := by unfold centerOK; infer_instance

theorem centers (d : Nat) (h : centerOK d) :
    d=6 ∨ d=9 ∨ d=10 ∨ d=12 ∨ d=15 := by
  have ht : ∀ i : Fin 258, centerOK i.val →
      i.val=6 ∨ i.val=9 ∨ i.val=10 ∨ i.val=12 ∨ i.val=15 := by decide +kernel
  exact ht ⟨d,by have := h.2.1; omega⟩ h

def starPossible (A L : Nat) : Prop :=
  2≤L ∧ L∣A ∧ 2≤A/L ∧ L≠A/L ∧ (L-1)*(A/L-1)=18
instance (A L : Nat) : Decidable (starPossible A L) := by unfold starPossible; infer_instance

def coeff : Fin 5 → Nat
  | 0 => 150
  | 1 => 100
  | 2 => 90
  | 3 => 75
  | 4 => 60

theorem no_stars_finite : ∀ i : Fin 5, ∀ L : Fin 151,
    ¬starPossible (coeff i) L.val := by decide +kernel

theorem no_stars (i : Fin 5) (L : Nat) : ¬starPossible (coeff i) L := by
  intro h
  have ha : ∀ i : Fin 5, 0<coeff i ∧ coeff i≤150 := by decide +kernel
  have hl := Nat.le_of_dvd (ha i).1 h.2.1
  exact no_stars_finite i ⟨L,by have := (ha i).2; omega⟩ h

-- Count multisets of children with positive deficits from a list of
-- distinct allowed deficits (all >=1). A zero-deficit child fills each
-- of the unused slots uniquely, so only a <= n budget is needed.
def childCount : List Nat → Nat → Nat → Nat
  | [], _, D => if D=0 then 1 else 0
  | t::ts, n, D =>
      ((List.range (min n (D/t)+1)).map
        (fun c => childCount ts (n-c) (D-c*t))).sum

def shapeCount (A L D : Nat) : Nat :=
  if 2≤L ∧ L∣A ∧ 0<D ∧ D<(A/L-1)*(L-1) then
    let deficits := ((List.range D).map (fun i=>i+1)).filter (fun t => L%(t+1)==0)
    childCount deficits (A/L-1) D
  else 0

def types (A : Nat) : List (Nat×Nat) :=
  (((List.range A).map (fun i=>i+1)).map (fun L=>(L,shapeCount A L 18))).filter (fun t=>t.2>0)

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def choose (n k : Nat) : Nat := if k≤n then fac n/(fac k*fac (n-k)) else 0

-- Each of c copies at slope L may independently have one of b distinct
-- rooted branch shapes, modulo permuting the copies. This gives
-- choose(b+c-1,c). Count multisets over all slopes with length k, sum S.
def centerCount : List (Nat×Nat) → Nat → Nat → Nat
  | [], k, S => if k=0 ∧ S=0 then 1 else 0
  | (L,b)::ts, k,S =>
      if S<k*L then 0 else
      ((List.range (min k (S/L)+1)).map
        (fun c=>choose (b+c-1) c * centerCount ts (k-c) (S-c*L))).sum

def shallowTypes (A : Nat) : List (Nat×Nat) :=
  ((types A).filter (fun t=>18%(t.1-1)==0)).map (fun t=>(t.1,1))

-- Exact coefficients, evaluated in the kernel rather than trusting Python.
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem types150 : types 150 = [(2,1),(3,1),(6,24),(10,7),(15,7),(30,8),(50,1)] := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem types100 : types 100 = [(2,1),(4,7),(10,5),(20,3)] := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem types90 : types 90 = [(2,1),(3,1),(6,20),(9,3),(10,4),(15,3),(18,4),(30,2)] := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem types75 : types 75 = [(3,1),(15,2)] := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem types60 : types 60 = [(2,1),(3,1),(4,5),(6,9),(10,2),(12,5),(15,2),(20,1)] := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem count6 : centerCount (types 150) 4 22 = 175 := by rw [types150]; decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem count9 : centerCount (types 100) 7 71 = 0 := by rw [types100]; decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem count10 : centerCount (types 90) 8 74 = 1985303 := by rw [types90]; decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem count12 : centerCount (types 75) 10 70 = 0 := by rw [types75]; decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem count15 : centerCount (types 60) 13 49 = 155662 := by rw [types60]; decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem shallow_counts :
    centerCount (shallowTypes 150) 4 22=0 ∧ centerCount (shallowTypes 100) 7 71=0 ∧
    centerCount (shallowTypes 90) 8 74=0 ∧ centerCount (shallowTypes 75) 10 70=0 ∧
    centerCount (shallowTypes 60) 13 49=11 := by
  unfold shallowTypes
  rw [types150,types100,types90,types75,types60]
  decide +kernel

theorem totals : 175+1985303+155662=2141140 ∧ 2141140-11=2141129 := by decide

end PSTMinimalCensus13
#print axioms PSTMinimalCensus13.factors512
#print axioms PSTMinimalCensus13.centers
#print axioms PSTMinimalCensus13.no_stars_finite
#print axioms PSTMinimalCensus13.no_stars
#print axioms PSTMinimalCensus13.types150
#print axioms PSTMinimalCensus13.types100
#print axioms PSTMinimalCensus13.types90
#print axioms PSTMinimalCensus13.types75
#print axioms PSTMinimalCensus13.types60
#print axioms PSTMinimalCensus13.count6
#print axioms PSTMinimalCensus13.count9
#print axioms PSTMinimalCensus13.count10
#print axioms PSTMinimalCensus13.count12
#print axioms PSTMinimalCensus13.count15
#print axioms PSTMinimalCensus13.shallow_counts
#print axioms PSTMinimalCensus13.totals
