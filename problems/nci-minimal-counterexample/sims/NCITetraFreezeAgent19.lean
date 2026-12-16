import Std

/- Local obstruction: marks 0,1,2 have color A, mark 3 color B,
   and the four sources have the third color.  The edge indicators
   aij, bij record membership in the first two color classes. -/
theorem tetraLocal
    (a01 a02 a12 a03 a13 a23 b03 b13 b23 b01 b02 b12 : Int)
    (ha01 : 0 ≤ a01 ∧ a01 ≤ 1) (ha02 : 0 ≤ a02 ∧ a02 ≤ 1)
    (ha12 : 0 ≤ a12 ∧ a12 ≤ 1) (ha03 : 0 ≤ a03 ∧ a03 ≤ 1)
    (ha13 : 0 ≤ a13 ∧ a13 ≤ 1) (ha23 : 0 ≤ a23 ∧ a23 ≤ 1)
    (hb03 : 0 ≤ b03) (hb13 : 0 ≤ b13) (hb23 : 0 ≤ b23)
    (hb01 : 0 ≤ b01) (hb02 : 0 ≤ b02) (hb12 : 0 ≤ b12)
    (h01 : a01 + b01 ≤ 1) (h02 : a02 + b02 ≤ 1)
    (h12 : a12 + b12 ≤ 1) (h03 : a03 + b03 ≤ 1)
    (h13 : a13 + b13 ≤ 1) (h23 : a23 + b23 ≤ 1)
    (hmono : 3 ≤ a01+a02+a12)
    (h013A : 2 ≤ a01+a03+a13) (h013B : 1 ≤ b01+b03+b13)
    (h023A : 2 ≤ a02+a03+a23) (h023B : 1 ≤ b02+b03+b23)
    (h123A : 2 ≤ a12+a13+a23) (h123B : 1 ≤ b12+b13+b23) : False := by
  have p01 : a01 = 1 := by omega
  have p02 : a02 = 1 := by omega
  have p12 : a12 = 1 := by omega
  have e01 : a03+a13 = 1 := by omega
  have e02 : a03+a23 = 1 := by omega
  have e12 : a13+a23 = 1 := by omega
  omega

/- Second local obstruction: marks A,A,B,C and source of each
   triangle has the color of its omitted mark.  Inputs are the six
   edges' B and C indicators. The two monochromatic pair constraints
   force one B and one C edge on their respective sides. -/
theorem tetraLocalThreeColor
    (b02 b12 c03 c13 b23 c23 : Int)
    (hb02 : 0 ≤ b02 ∧ b02 ≤ 1) (hb12 : 0 ≤ b12 ∧ b12 ≤ 1)
    (hc03 : 0 ≤ c03 ∧ c03 ≤ 1) (hc13 : 0 ≤ c13 ∧ c13 ≤ 1)
    (hb23 : 0 ≤ b23 ∧ b23 ≤ 1) (hc23 : 0 ≤ c23 ∧ c23 ≤ 1)
    (hdisj : b23+c23 ≤ 1)
    (hB : b02+b12=1) (hC : c03+c13=1)
    (h023B : 1 ≤ b02+b23) (h123B : 1 ≤ b12+b23)
    (h023C : 1 ≤ c03+c23) (h123C : 1 ≤ c13+c23) : False := by
  omega

/- Arithmetic of the deepest large node and freeze prefix.
   Scale parameter k gives n=28k, a=2k, N=13k, beta=9k. -/
theorem deepestExterior (k x y : Int) (hk : 1 ≤ k)
    (hx : x < 13*k) (hy : y < 13*k) : 2*k ≤ 28*k-x-y := by omega

theorem deepestLargeChild (k x y : Int)
    (h : 13*k ≤ x+y) (hs : y < 2*k) : 11*k ≤ x := by omega

theorem descendantExterior (k x : Int) (hk : 0 ≤ k)
    (h : x < 13*k) : 2*k ≤ 28*k-x := by omega

theorem freezeChange (k x y : Int) (hx : 11*k ≤ x) (hy : y < 9*k) :
    2*k < x-y := by omega

theorem firstCrossing (k previous step current : Int)
    (hp : previous < 2*k) (hs : step < 2*k)
    (hadd : current ≤ previous+step) (hc : 2*k ≤ current) :
    2*k ≤ current ∧ current ≤ 4*k := by omega

theorem freezePopulations (k t x i : Int)
    (ht : 11*k ≤ t ∧ t < 13*k) (hx : 2*k ≤ x ∧ x ≤ 4*k)
    (hi : 0 ≤ i ∧ i ≤ x) : 7*k ≤ t-i ∧ 11*k ≤ 28*k-t-x+i := by omega

#print axioms tetraLocal
#print axioms tetraLocalThreeColor
#print axioms deepestExterior
#print axioms deepestLargeChild
#print axioms descendantExterior
#print axioms freezeChange
#print axioms firstCrossing
#print axioms freezePopulations
