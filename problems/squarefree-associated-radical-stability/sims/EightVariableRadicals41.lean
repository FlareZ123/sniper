import NineVariableRadicals41

namespace EightVariableRadicals41

/-- Integer scheduling by at most two vertices per round, on four vertices. -/
def CanCover (a b c d N : Nat) : Prop :=
  ∃ ab ac ad bc bd cd sa sb sc sd : Nat,
    a ≤ ab+ac+ad+sa ∧ b ≤ ab+bc+bd+sb ∧
    c ≤ ac+bc+cd+sc ∧ d ≤ ad+bd+cd+sd ∧
    ab+ac+ad+bc+bd+cd+sa+sb+sc+sd ≤ N

set_option maxHeartbeats 0 in
/-- Use d rounds for the fourth demand, pairing enough occurrences of the
    other vertices with it that the remaining three demands fit N-d rounds. -/
theorem canCover_iff (a b c d N : Nat) : CanCover a b c d N ↔
    a≤N ∧ b≤N ∧ c≤N ∧ d≤N ∧ a+b+c+d≤2*N := by
  constructor
  · rintro ⟨ab,ac,ad,bc,bd,cd,sa,sb,sc,sd,ha,hb,hc,hd,hn⟩
    omega
  · rintro ⟨ha,hb,hc,hd,hs⟩
    let t := N-d
    let x0 := a-t
    let y0 := b-t
    let z0 := c-t
    have ht : t+d=N := by dsimp [t]; omega
    have hmin : x0+y0+z0≤d := by dsimp [x0,y0,z0]; omega
    have hx0 : x0≤a := by dsimp [x0]; omega
    have hy0 : y0≤b := by dsimp [y0]; omega
    have hz0 : z0≤c := by dsimp [z0]; omega
    have hxa : a-x0≤t := by dsimp [x0]; omega
    have hyb : b-y0≤t := by dsimp [y0]; omega
    have hzc : c-z0≤t := by dsimp [z0]; omega
    let l := d-(x0+y0+z0)
    let x1 := min (a-x0) l
    let y1 := min (b-y0) (l-x1)
    let z1 := min (c-z0) (l-x1-y1)
    have hx1 : x1≤a-x0 ∧ x1≤l := by dsimp [x1]; omega
    have hy1 : y1≤b-y0 ∧ y1≤l-x1 := by dsimp [y1]; omega
    have hz1 : z1≤c-z0 ∧ z1≤l-x1-y1 := by dsimp [z1]; omega
    have hfill : x1+y1+z1 = l ∨ (x1=a-x0 ∧ y1=b-y0 ∧ z1=c-z0) := by
      have hx : x1=min (a-x0) l := rfl
      have hy : y1=min (b-y0) (l-x1) := rfl
      have hz : z1=min (c-z0) (l-x1-y1) := rfl
      omega
    have hl : l+x0+y0+z0=d := by dsimp [l]; omega
    let x := x0+x1
    let y := y0+y1
    let z := z0+z1
    have hxd : x≤a := by dsimp [x]; omega
    have hyd : y≤b := by dsimp [y]; omega
    have hzd : z≤c := by dsimp [z]; omega
    have hbudget : x+y+z≤d := by dsimp [x,y,z]; omega
    have hA : a-x≤t := by dsimp [x]; omega
    have hB : b-y≤t := by dsimp [y]; omega
    have hC : c-z≤t := by dsimp [z]; omega
    have hsum : (a-x)+(b-y)+(c-z)≤2*t := by dsimp [x,y,z]; omega
    obtain ⟨ab,ac,bc,sa,sb,sc,h1,h2,h3,h4⟩ :=
      (NineVariableRadicals41.canCover_iff (a-x) (b-y) (c-z) t).2 ⟨hA,hB,hC,hsum⟩
    exact ⟨ab,ac,x,bc,y,z,sa,sb,sc,d-(x+y+z),by omega,by omega,by omega,by omega,by omega⟩

def cost4 (a b c d : Nat) : Nat := max (max a (max b (max c d))) ((a+b+c+d+1)/2)

theorem cost_iff (a b c d N : Nat) : CanCover a b c d N ↔ cost4 a b c d≤N := by
  rw [canCover_iff]
  unfold cost4
  omega

/-- Bound the cost of the triple obtained by removing a maximum-demand vertex. -/
theorem minTripleBound (a b c M : Nat) (ha : a≤M) (hb : b≤M) (hc : c≤M) :
    2*NineVariableRadicals41.pairCost a b c ≤ cost4 a b c M + M + 1 := by
  unfold cost4 NineVariableRadicals41.pairCost
  omega

/-- Saturation of the bound forces all four demands equal and odd. -/
theorem minTripleUniform (a b c M : Nat) (ha : a≤M) (hb : b≤M) (hc : c≤M)
    (h : 2*NineVariableRadicals41.pairCost a b c = cost4 a b c M + M + 1) :
    a=M ∧ b=M ∧ c=M ∧ M%2=1 ∧ cost4 a b c M=2*M := by
  unfold cost4 NineVariableRadicals41.pairCost at *
  omega

/-- Two full-plus-singleton positive tests and a two-triple negative test. -/
theorem twoBlockSaturation (s MA MB FA FB TA TB : Nat)
    (hA : FA+MB≤s) (hB : FB+MA≤s) (hn : s<TA+TB)
    (hTA : 2*TA≤FA+MA+1) (hTB : 2*TB≤FB+MB+1) :
    FA+MB=s ∧ FB+MA=s ∧ 2*TA=FA+MA+1 ∧ 2*TB=FB+MB+1 := by omega

theorem equalDemands (s a b : Nat) (hA : 2*a+b=s) (hB : 2*b+a=s) : a=b ∧ s=3*a := by omega

/-- Uniform positive odd-demand cost by subset cardinality. -/
def subsetCost (d k : Nat) : Nat :=
  if k=0 then 0 else if k≤2 then d else if k=3 then (3*d+1)/2 else 2*d

theorem patternStable (d k l : Nat) (hd : 0<d) (ho : d%2=1) (hk : k≤4) (hl : l≤4) :
    subsetCost d k + subsetCost d l≤3*d ↔ k≤2 ∨ l≤2 := by
  have hk' : k=0∨k=1∨k=2∨k=3∨k=4 := by omega
  have hl' : l=0∨l=1∨l=2∨l=3∨l=4 := by omega
  rcases hk' with rfl|rfl|rfl|rfl|rfl <;> rcases hl' with rfl|rfl|rfl|rfl|rfl <;>
    simp [subsetCost] <;> omega

#print axioms canCover_iff
#print axioms cost_iff
#print axioms minTripleBound
#print axioms minTripleUniform
#print axioms twoBlockSaturation
#print axioms equalDemands
#print axioms patternStable

end EightVariableRadicals41
