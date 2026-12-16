import Std

namespace DDIMatching24

-- Connector column requirements and side regularity.
theorem missingColumn (d a z cross miss : Nat)
    (hd : a+z+cross=d) (hm : a+miss=d) : miss=z+cross := by omega

theorem sideDegree (d internal missing connectors : Nat)
    (hi : internal+missing+1=d) (hc : connectors=missing) :
    internal+1+connectors=d := by omega

-- Short vertices with one opposite connector: its internal and opposite
-- degrees cancel exactly, leaving the triangular-incidence increment.
theorem shortOne (d p z b extra : Nat) (h : b+z+1=d) :
    p+1+z+b+extra=d+p+extra := by omega

theorem shortTwoA (d p q delta j b extra : Nat)
    (hq : 2≤q) (hb : b+q=d+delta) (he : extra+1=j) :
    p+2+(q-2)+b+extra+1=d+p+delta+j := by omega

theorem shortTwoB (d p q delta j a extra : Nat)
    (hp : 2≤p) (ha : a+p=d+delta+1) (he : extra+1=j) :
    q+2+(p-2)+a+extra=d+q+delta+j := by omega

-- Shared connector: side missing vertices, own clique nonneighbors, center
-- pair, B-neighbors of the partner, independent short set, opposite connector
-- neighbors, and extra opposite shared connectors.
theorem sharedProfile (d p L z a F ownOpp extra : Nat)
    (hL : 1≤L) (hp : z+1≤p) (ha : a+z+1=d)
    (hF : F+1≤d) (ho : ownOpp≤F) :
    (d-a)+(p-1-z)+2+(d-1-F)+(L-1)+(F-ownOpp)+extra+ownOpp
      = d+p+L+extra := by omega

-- At a target the missing internal R edges and the opposite side's missing
-- neighbors cancel, even when the shared connector is not in a clique.
theorem targetFourth (q z j : Nat)
    (hz : z+1≤q) (hj : j≤z+1) :
    (z+1-j)+(q-1-z)+1=q-j+1 := by omega

-- Suffix primary/secondary missing-column differences.
theorem nestedA (p h j delta reg dup : Nat)
    (hr : reg+h+j=p+1) (hd : dup+h+j+delta=p) :
    dup+delta+1=reg := by omega

theorem nestedB (q h j delta reg dup : Nat)
    (hr : reg+h+j=q) (hd : dup+h+j+delta=q+1) :
    dup+delta=reg+1 := by omega

-- Both bulk and exclusive profile maps are injective in their two counts.
theorem pairInjection (base i j i' j' s s' : Nat)
    (ha : s+i+j=base) (hb : s'+i'+j'=base)
    (hs : s=s') (hi : i=i') : i=i' ∧ j=j' := by omega

theorem exclusiveAdjusted (p L k0 k i j c s : Nat)
    (hc : c+k0=j+k) (hs : s+i+c=p+L+k) :
    s+i+j=p+L+k0 := by omega

-- Perturbing the largest coordinates by one preserves distinct ordered pairs.
theorem topPerturb (x y x' y' a a' c : Nat)
    (hd : x≠x' ∨ y≠y') (ha : a≤1) (ha' : a'≤1)
    (hm : x<x' → a≤a') (hm' : x'<x → a'≤a) :
    x+c+a≠x'+c+a' ∨ y≠y' := by
  by_cases h : y=y'
  · left
    have hx : x≠x' := by omega
    by_cases hlt : x<x'
    · have h1 := hm hlt
      omega
    · have hgt : x'<x := by omega
      have h1 := hm' hgt
      omega
  · exact Or.inr h

-- Exact finite suffix pattern, relative to L-2. No native_decide or sorry.
theorem suffixA : ([5,3,1,4,2,0] : List Nat).Nodup := by decide

theorem suffixB : ([4,2,0,5,3,1] : List Nat).Nodup := by decide

theorem suffixSeparation (L s a b : Nat)
    (hL : 4≤L) (hs : s≤5) (ha : a≤L-3) (hb : L+5≤b) :
    a<L-2+s ∧ L-2+s<b := by omega

-- Total side complement degree is even if connector count is even.
theorem parityTotal (p d k e total : Nat)
    (hp : p=2*k) (ht : total+2*e=p*d) : total%2=0 := by
  rw [hp, Nat.mul_assoc] at ht
  omega

#print axioms missingColumn
#print axioms sideDegree
#print axioms shortOne
#print axioms shortTwoA
#print axioms shortTwoB
#print axioms sharedProfile
#print axioms targetFourth
#print axioms nestedA
#print axioms nestedB
#print axioms pairInjection
#print axioms exclusiveAdjusted
#print axioms topPerturb
#print axioms suffixA
#print axioms suffixB
#print axioms suffixSeparation
#print axioms parityTotal
end DDIMatching24
