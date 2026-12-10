import Std

namespace PlateauFour24

-- All quantities in the scalar budget are integers, avoiding truncated
-- subtraction. The geometric/cardinality input is justified in the paper.
theorem fourBudget (u v E : Int)
    (huv : v ≤ u) (hv : 1 ≤ v) (hm : 7 ≤ u+v)
    (hE : E = 2*(u+v)-2-4*(u-1)) (hEn : 0 ≤ E) :
    4 ≤ u ∧ 3 ≤ v ∧ (u-v=0 ∨ u-v=1) ∧ E<u-1 ∧ E≤2 := by
  omega

-- If any full-support fibre had at most two points, its three
-- predecessor bounds around the cycle would yield N <= 14.
theorem fourFibreMinimum (u v t0 t1 t2 t3 e0 e1 e2 e3 : Int)
    (huv : v ≤ u) (hm : 7 ≤ u+v)
    (he0 : 0≤e0) (he1 : 0≤e1) (he2 : 0≤e2) (he3 : 0≤e3)
    (hE : e0+e1+e2+e3 = 2-2*(u-v))
    (hN : 2*(u+v)+1 ≤ t0+t1+t2+t3)
    (h0 : t3≤t0+(u-v)+e0) (h1 : t0≤t1+(u-v)+e1)
    (h2 : t1≤t2+(u-v)+e2) (h3 : t2≤t3+(u-v)+e3) :
    3≤t0 ∧ 3≤t1 ∧ 3≤t2 ∧ 3≤t3 := by
  omega

-- Since total slack is at most two, at least one of the four
-- summands is exactly zero.
theorem zeroSlack (e0 e1 e2 e3 : Int)
    (h0:0≤e0) (h1:0≤e1) (h2:0≤e2) (h3:0≤e3)
    (h: e0+e1+e2+e3≤2) : e0=0 ∨ e1=0 ∨ e2=0 ∨ e3=0 := by
  omega

-- Alignment around the four-cycle forces the common fibre step
-- 4*d to have d dividing the other B-fibre's residue representative.
theorem cycleDivisibility (b d k : Int) (h : 4*b=4*(d*k)) : b=d*k := by
  omega

-- Both B-fibre endpoints lie in the same odd residue class modulo 4.
-- The tiny extra endpoint budget leaves no internal holes in B1.
theorem evenEndpoints (u lo hi : Int) (hu : 4≤u)
    (hlo : -2≤lo) (hhi : hi≤4*(u-1)+2)
    (hlodd : lo%2=1) (hhodd : hi%2=1)
    (hmod : (hi-lo)%4=0) (hspan : 4*(u-1)≤hi-lo) :
    hi-lo=4*(u-1) ∧ (lo = -1 ∨ lo = 1) := by
  omega

theorem oddEndpoints (u lo hi : Int) (hu : 4≤u)
    (hlo : 0≤lo) (hhi : hi≤4*(u-1))
    (hlodd : lo%2=1) (hhodd : hi%2=1)
    (hmod : (hi-lo)%4=0) (hspan : 4*(u-2)≤hi-lo) :
    hi-lo=4*(u-2) ∧ (lo=1 ∨ lo=3) := by
  omega

def pos (x : Int) : Int := max 0 x

theorem posShift (x d : Int) (hd : 0≤d) : pos (x+d) ≤ pos x + d := by
  unfold pos
  omega

-- Filled-fibre endpoint bound, followed by paying for the H holes.
-- The resulting unit-run bound is <= 4 in either parity.
theorem fourRunBound (u v E H K R L0 L1 L2 L3 U0 U1 U2 U3 : Int)
    (huv : v≤u) (hE : E=2-2*(u-v)) (hn : 0≤E)
    (hKH : K+H=E)
    (hK : pos L0+pos L1+pos L2+pos L3 + pos U0+pos U1+pos U2+pos U3 = K)
    (hR : R≤H+pos L0+pos L1+pos L2+pos L3 +
                    pos (U0+u-v)+pos (U1+u-v)+pos (U2+u-v)+pos (U3+u-v)) : R≤4 := by
  have h0 := posShift U0 (u-v) (by omega)
  have h1 := posShift U1 (u-v) (by omega)
  have h2 := posShift U2 (u-v) (by omega)
  have h3 := posShift U3 (u-v) (by omega)
  have h0' : pos (U0+u-v) ≤ pos U0+(u-v) := by
    simpa [Int.add_sub_assoc] using h0
  have h1' : pos (U1+u-v) ≤ pos U1+(u-v) := by
    simpa [Int.add_sub_assoc] using h1
  have h2' : pos (U2+u-v) ≤ pos U2+(u-v) := by
    simpa [Int.add_sub_assoc] using h2
  have h3' : pos (U3+u-v) ≤ pos U3+(u-v) := by
    simpa [Int.add_sub_assoc] using h3
  omega

-- A positive/negative unit successor of B cannot have a good
-- neighbour except at the corresponding A-terminal site.
theorem neighbourTerminal (A B S : Int → Prop)
    (hSum : ∀ a b, A a → B b → S (a+b))
    (b w c y : Int) (hc : c=b+w) (hb : B b) (hgood : ¬S (c+y)) :
    ¬A (y+w) := by
  intro ha
  have hs := hSum (y+w) b ha hb
  apply hgood
  have he : c+y = (y+w)+b := by omega
  rw [he]
  exact hs

-- If the quotient by a proposed proper stabilizer has order 2,
-- a D meeting both cosets already makes every nonempty translate
-- fill the quotient. This exact finite arithmetic core is unconditional.
theorem orderTwoQuotient (x z : Int) :
    ∃ b : Int, (b=0 ∨ b=1) ∧ (x+b)%2=z%2 := by
  by_cases h : x%2=z%2
  · exact ⟨0,Or.inl rfl,by simpa using h⟩
  · exact ⟨1,Or.inr rfl,by omega⟩

-- A has at least one extra unit run if every B-run remains a run
-- and a nonempty C has no unit adjacency to B.
theorem adjacencyNeeded (u v R : Int) (huv:v≤u) (hm:7≤u+v)
    (hR:R≤4) (hNoAdj:u+1≤R) : False := by omega

end PlateauFour24

#print axioms PlateauFour24.fourBudget
#print axioms PlateauFour24.fourFibreMinimum
#print axioms PlateauFour24.zeroSlack
#print axioms PlateauFour24.cycleDivisibility
#print axioms PlateauFour24.evenEndpoints
#print axioms PlateauFour24.oddEndpoints
#print axioms PlateauFour24.posShift
#print axioms PlateauFour24.fourRunBound
#print axioms PlateauFour24.neighbourTerminal
#print axioms PlateauFour24.orderTwoQuotient
#print axioms PlateauFour24.adjacencyNeeded
