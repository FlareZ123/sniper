import Lean
namespace Mixed11Agent14
set_option maxHeartbeats 1500000

-- The two possible loss ratios in an extracted composite lifted kernel.
-- v=1/h and w=2/m; all terms are rational so no unproved real axioms.
theorem compositeExtraction (D E v w : Rat)
    (hD : 0<=D) (hE : 0<=E) (hD' : D<=237/1000)
    (hE' : E<=59/100) (_hv : 0<=v) (hv' : v<=1/121) (hw : 0<=w) :
    0 < 1-D-E+D*E/2-v+w*(1-v) := by
  have h1 := Rat.mul_nonneg hD hE
  have h2 := Rat.mul_nonneg hw (show 0<=1-v by grind)
  grind

-- Origin assistance bounds the sum of origin and extraction losses by
-- sqrt(8h). The monotone normalized deficit closes every prime h>=41.
theorem primeExtraction (D E v w : Rat)
    (_hD : 0<=D) (_hE : 0<=E) (hD' : D<=45/100)
    (hE' : E<=64/100) (_hv : 0<=v) (hv' : v<=1/41) (hw : 0<=w) :
    0 < 1-D-E+D*E/2-v+w*(1-v) := by
  have h1 := Rat.mul_nonneg (show 0<=45/100-D by grind) (show 0<=1-E/2 by grind)
  have h2 := Rat.mul_nonneg (show 0<=64/100-E by grind) (show 0<=1-(45/100 : Rat)/2 by grind)
  have h3 := Rat.mul_nonneg hw (show 0<=1-v by grind)
  grind

-- The linear term h*c is essential to retain a quarter budget at p=11.
theorem quarterComposite (v : Rat) (hv : 0<=v) (hv' : v<=302/1000) :
    1+3*v/22 < (11/6 : Rat)*(3/4-v)*(3/4-v)+11*v*(3/4-v) := by
  have h := Rat.mul_nonneg hv (show 0<=302/1000-v by grind)
  grind

theorem quarterLargePrime (v : Rat) (hv : 0<=v) (hv' : v<=302/1000) :
    (3/2 : Rat) < (16/5 : Rat)*(3/4-v)*(3/4-v)+(32/5 : Rat)*v*(3/4-v) := by
  have h := Rat.mul_nonneg (show 0<=302/1000-v by grind) (show 0<=302/1000+v by grind)
  grind

-- The combined representative runs in the odd middle endpoint fill any
-- proper direction because 11 cannot divide k^2+k+1, so index >=13.
theorem properRun (k M h : Int) (hk : 13<=k) (hM : M=k*k+k+1) (hh : 13*h<=M) :
    12*h<k*k+3 := by
  have h1 := Int.mul_nonneg (show 0<=k-13 by omega) (show 0<=k+1 by omega)
  have h2 : (k-13)*(k+1)=k*k-12*k-13 := by grind
  rw [h2] at h1
  omega

theorem elevenNotMiddle (k : Int) : (k*k+k+1)%11 != 0 := by
  have hm : 0<=k%11 := Int.emod_nonneg _ (by decide)
  have hM : k%11<11 := Int.emod_lt_of_pos _ (by decide)
  have h : (k*k+k+1)%11=((k%11)*(k%11)+k%11+1)%11 := by
    rw [Int.add_emod, Int.add_emod (k*k), Int.mul_emod]
    grind
  rw [h]
  have hc : k%11=0 ∨ k%11=1 ∨ k%11=2 ∨ k%11=3 ∨ k%11=4 ∨ k%11=5 ∨ k%11=6 ∨ k%11=7 ∨ k%11=8 ∨ k%11=9 ∨ k%11=10 := by omega
  rcases hc with hh|hh|hh|hh|hh|hh|hh|hh|hh|hh|hh <;> rw [hh] <;> decide

-- Exact monotone-chain lower bound: an occupied integer-sum chain has
-- 2u-1 distinct fibers. Repeating a fiber of multiplicity r gives the
-- indicated total bound. Any r>=2 and u>=4 contradicts doubling 2N+1.
theorem chainMultiplicityOne (N u r total : Int) (hu : 4<=u) (hr : 1<=r)
    (hchain : 2*N-1+(u-1)*(r-1)<=total) (hdouble : total<=2*N+1) : r=1 := by
  by_cases he : r=1
  · exact he
  · have h1 : 1<=r-1 := by omega
    have h2 := Int.mul_le_mul_of_nonneg_left h1 (show 0<=u-1 by omega)
    omega

-- Graph over an integer lift with at most two bad sum coordinates.
-- A mismatch of adjacent increments forces a bad sum. Five adjacent
-- indices suffice to force all increments to be equal, without any
-- assumption on the label type or a particular finite group.
theorem adjacentRigidity {α : Type} (I : List Int) (hI : I.Nodup)
    (hlen : 5<=I.length) (b1 b2 : Int) (δ : Int → α)
    (hbad : ∀ i j, i∈I → j∈I → δ i≠δ j → i+j+1=b1 ∨ i+j+1=b2) :
    ∀ i j, i∈I → j∈I → δ i=δ j := by
  classical
  intro i j hi hj
  by_cases he : δ i=δ j
  · exact he
  · have hs : I ⊆ [b1-i-1,b2-i-1,b1-j-1,b2-j-1] := by
      intro t ht
      by_cases het : δ i=δ t
      · have hn : δ j≠δ t := by intro hh; exact he (het.trans hh.symm)
        have h := hbad j t hj ht hn
        simp only [List.mem_cons, List.not_mem_nil, or_false]
        omega
      · have h := hbad i t hi ht het
        simp only [List.mem_cons, List.not_mem_nil, or_false]
        omega
    have hle := hI.length_le_of_subset hs
    simp at hle
    omega

-- A missing single integer is bridged by comparison with length-two
-- increments along three distinct consecutive triples. A mismatch would
-- put three distinct sum coordinates into the two-element bad set.
theorem bridgeRigidity {α : Type} (I : List Int) (hI : I.Nodup)
    (hlen : 3<=I.length) (b1 b2 j : Int) (jump expected : α)
    (hbad : jump≠expected → ∀ t, t∈I → j+t+2=b1 ∨ j+t+2=b2) : jump=expected := by
  classical
  by_cases he : jump=expected
  · exact he
  · have hs : I ⊆ [b1-j-2,b2-j-2] := by
      intro t ht
      have h := hbad he t ht
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      omega
    have hle := hI.length_le_of_subset hs
    simp at hle
    omega

#print axioms compositeExtraction
#print axioms primeExtraction
#print axioms quarterComposite
#print axioms quarterLargePrime
#print axioms properRun
#print axioms elevenNotMiddle
#print axioms chainMultiplicityOne
#print axioms adjacentRigidity
#print axioms bridgeRigidity
end Mixed11Agent14
