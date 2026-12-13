import Lean

/-! Arithmetic for the stronger (irregular) cycle-conformal brace candidate.
Graph routing and finite capacity checking are separate. -/
namespace GapOne109

def needF (j : Int) : Int := if j ≤ 2 then 0 else if j ≤ 4 then 2 else j-3
def needR (j : Int) : Int := if j ≤ 2 then 0 else if j ≤ 4 then 4 else j-1

theorem overlap (c p q f r : Int) (h : f+r ≥ c+1)
    (hf : f ≤ p+1) (hr : r ≤ q+1) : p+q ≥ c-1 := by omega

theorem tightPivot (c p q f r : Int) (h : f+r ≥ c+1)
    (hpq : p+q=c-1) (hf : f ≤ p+1) (hr : r ≤ q+1) :
    f=p+1 ∧ r=q+1 := by omega

theorem surplusPool (c p q n : Int) (h : p+q=c-1) (hn : n≤p) : c-n≥q+1 := by omega

theorem universal (k c f r s d : Int) (hd : d=f+r+s) (h : f+r=c+1)
    (hs : s≤k-c) (hm : d≥k+1) : s=k-c ∧ d=k+1 := by omega

theorem oneOrTwoEdges (a g D jA jB tA eF e : Int) (hg : g=a+D)
    (hm : D-(jB-jA+1-eF) ≥ -(a-jA-tA-eF-e)) : jB+tA ≤ g-1-e := by omega

theorem spareBudget (k t e : Int) : k-(t-e)-(2+e)=k-t-2 := by omega

theorem deficientBoth (k g x y : Int) (h : x+y≥k-2)
    (hx : x<g) (hy : y<k-g) : x=g-1 ∧ y=k-g-1 := by omega

theorem evenOneEdge (m j : Int) (hm : m≥8) (hj : 0≤j ∧ j≤m-1) :
    needF j+needR (m-1-j)≤m-2 := by
  unfold needF needR
  repeat' split <;> omega

theorem oddSmallOneEdge (m j : Int) (hm : m≥8) (hj : 0≤j ∧ j≤m-1) :
    needF j+needR (m-1-j)≤m-1 := by
  unfold needF needR
  repeat' split <;> omega

theorem oddHardOne (t : Int) (ht : t≥9) : needF 1+needR (t-2)≤t-3 := by
  unfold needF needR
  repeat' split <;> omega

theorem oddHardThree (t : Int) (ht : t≥9) :
    needF 2+needR (t-3)≤t-3 ∧ needF 3+needR (t-4)≤t-3 := by
  constructor <;> unfold needF needR <;> repeat' split <;> omega

theorem oddHardLastThree (t : Int) (ht : t≥9) :
    needF (t-3)+needR 2≤t-3 ∧ needF (t-4)+needR 3≤t-3 := by
  constructor <;> unfold needF needR <;> repeat' split <;> omega

theorem oddPrivateBonus (t : Int) (ht : t≥9) : needF 1+needR (t-1)-1≤t-3 := by
  unfold needF needR
  repeat' split <;> omega

theorem singletonPrivate (t p q : Int) (h : p+q≥2*t-3) (hp : p≤t-2)
    (hq : q=t-1) : p=t-2 := by omega

end GapOne109
#print axioms GapOne109.overlap
#print axioms GapOne109.tightPivot
#print axioms GapOne109.surplusPool
#print axioms GapOne109.universal
#print axioms GapOne109.oneOrTwoEdges
#print axioms GapOne109.spareBudget
#print axioms GapOne109.deficientBoth
#print axioms GapOne109.evenOneEdge
#print axioms GapOne109.oddSmallOneEdge
#print axioms GapOne109.oddHardOne
#print axioms GapOne109.oddHardThree
#print axioms GapOne109.oddHardLastThree
#print axioms GapOne109.oddPrivateBonus
#print axioms GapOne109.singletonPrivate
