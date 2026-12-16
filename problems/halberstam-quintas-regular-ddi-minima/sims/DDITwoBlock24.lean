import Std

namespace DDITwoBlock24

-- Ordinary endpoint degrees after the special-endpoint attachment.
def gA (h i : Nat) : Nat := if i≤h then i else i-1

def eA (h i : Nat) : Nat := if i≤h then 0 else 1

theorem ordinaryA (h i : Nat) : gA h i+eA h i=i := by
  simp [gA,eA]; split <;> omega

theorem ordinaryB (h i : Nat) (hi : 1≤i ∧ i≤2*h) :
    (2*h-1-gA h i)+(if i≤h then 1 else 0)=2*h-i := by
  simp [gA]; split <;> omega

-- Internal complement degrees determine remaining missing-column counts.
theorem columnA (r t k i δ c endpointMiss targetMiss : Nat)
    (he : endpointMiss+i=t+1) (ht : targetMiss+δ=k)
    (hc : endpointMiss+targetMiss+c=r+1) :
    c+t+k=r+i+δ := by omega

theorem columnB (r k i δ c endpointMiss targetMiss : Nat)
    (he : endpointMiss=i+1) (ht : targetMiss+δ=k)
    (hc : endpointMiss+targetMiss+c=r+1) :
    c+k+i=r+δ := by omega

theorem columnSpecial (r t k α c endpointMiss : Nat)
    (he : endpointMiss+α=t) (hc : endpointMiss+k+c=r+2) :
    c+t+k=r+α+2 := by omega

-- Two ordinary endpoint spectra, including the antiregular repeated degree.
def offA (h i : Nat) : Nat := if i≤h then i else i+1

def offB (h i : Nat) : Nat := if i≤h then 2*h+1-i else 2*h-i

theorem offA_inj (h i j : Nat)
    (he : offA h i=offA h j) : i=j := by
  simp [offA] at he
  split at he <;> split at he <;> omega

theorem offB_inj (h i j : Nat) (hi : 1≤i ∧ i≤2*h)
    (hj : 1≤j ∧ j≤2*h) (he : offB h i=offB h j) : i=j := by
  simp [offB] at he
  split at he <;> split at he <;> omega

theorem offA_bounds (h i : Nat) (hi : 1≤i ∧ i≤2*h) :
    1≤offA h i ∧ offA h i≤2*h+1 := by
  simp [offA]; split <;> omega

theorem offB_bounds (h i : Nat) (hi : 1≤i ∧ i≤2*h) :
    offB h i≤2*h := by
  simp [offB]; split <;> omega

-- Special, target and bulk sphere computations, expressed additively.
theorem specialS2 (d r s t h k m α z : Nat)
    (ht : t=2*h) (hm : m+t+2+k=d+1+s)
    (hz : z=r+2+h+m+α) : z+h+k=d+1+r+s+α := by omega

theorem targetA (s k i c z : Nat) (hk : 1≤k)
    (hc : c+k+i=s+1) (hz : z=c+k-1) : z+i=s := by omega

theorem targetB (s t k i c z : Nat) (hk : 1≤k)
    (hc : c+t+k=s+i+1) (hz : z=c+k-1) : z+t=s+i := by omega

theorem bulkInjective (base i j i' j' s s' : Nat)
    (ha : s+i+j=base) (hb : s'+i'+j'=base)
    (hs : s=s') (hi : i=i') : i=i' ∧ j=j' := by omega

theorem bulkTargetSeparate (r t i j s : Nat)
    (h : i+j≤t) (hs : s+i+j=r+t+2) : r+1<s := by omega

theorem blockSeparate (r s t x y : Nat)
    (hr : r=s+t+2) (hx : r+1≤x) (hy : y≤s+t+2) : y<x := by omega

theorem shortSeparate (d r s t x y : Nat)
    (hr : r=s+t+2) (hd : 2*t+4<d)
    (hx : x≤r+t+2) (hy : d+s≤y) : x<y := by omega

theorem specialSeparate (d r s t h k α z x : Nat)
    (hz : z+h+k=d+1+r+s+α)
    (hs : t+h+k+1≤s+α) (hx : x≤d+r+t+1) : x<z := by omega

-- Four repaired special offsets; h>=5 makes 1,2,h-2,h-1 distinct.
theorem specialOffsets (h : Nat) (hh : 5≤h) :
    1<2 ∧ 2<h-2 ∧ h-2<h-1 := by omega

-- Integer mass adjustment at the largest coordinates preserves distinctness.
theorem perturb (x y x' y' a a' c : Nat)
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

#print axioms ordinaryA
#print axioms ordinaryB
#print axioms columnA
#print axioms columnB
#print axioms columnSpecial
#print axioms offA_inj
#print axioms offB_inj
#print axioms offA_bounds
#print axioms offB_bounds
#print axioms specialS2
#print axioms targetA
#print axioms targetB
#print axioms bulkInjective
#print axioms bulkTargetSeparate
#print axioms blockSeparate
#print axioms shortSeparate
#print axioms specialSeparate
#print axioms specialOffsets
#print axioms perturb
end DDITwoBlock24
