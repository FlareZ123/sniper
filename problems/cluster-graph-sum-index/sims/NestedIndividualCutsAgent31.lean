import Lean

-- Integer arithmetic only: combinatorial and inverse-addition lemmas are external.
namespace NestedIndividualCutsAgent31

theorem sameLargeImpossible (t u e g : Int) (hu : 2 <= u) (ht : 28*u <= t)
    (he : e <= 3*u-2) (hg : g <= 3*u-2)
    (hi : 2*t-2*(e+g)+u-3 <= 4*u-3) : False := by omega

theorem badStepImpossible (t u i : Int) (hu : 2 <= u) (ht : 28*u <= t)
    (hi : t-2*u-3 <= i) (hp : 2*i <= t+3*u-1) : False := by omega

theorem prefixAlignment (u p e g ko kf : Int) (hu : 2 <= u)
    (he : e <= 3*u-2) (hg : g <= 3*u-2) (ho : ko <= u) (hf : kf <= u)
    (hpos : 1 <= p -> 2*p-1 <= 2*ko+2*g-u)
    (hneg : p <= 0 -> 1-2*p <= 2*kf+2*e-u) :
    -4*u+4 <= p ∧ p <= 4*u-3 := by omega

theorem crossStart (u a vj vk S K l kj kk : Int) (hu : 2 <= u)
    (hS : 2*S = vj+vk-1) (hK : K <= 3*u-1)
    (hl : l = kj+kk) (hlb : l <= 2*u+2)
    (hloJ : a-vj <= u-1+2*kj) (hloK : a-vk <= u-1+2*kk)
    (hhi : vj+vk-2*a <= 2*K+2*u+2) :
    a-(4*u-1) <= S ∧ S <= a+4*u-1 := by omega

theorem coreEnvelope (t u a v k size : Int) (hu : 2 <= u) (ht : 28*u <= t)
    (hk : k <= 2*u+2) (hsize : t-u-1 <= 2*size)
    (hvlo : a-5*u-3 <= v) (hvhi : v <= a+5*u+1) :
    v+2*k <= a+12*u-1 ∧ a+t-10*u <= v+2*size-4 := by omega

theorem lowOrientation (u a S l d maxE maxG : Int) (hu : 2 <= u)
    (hS : S <= a+4*u-1) (hl : l <= 2*u+2)
    (hlo : 2*a <= S+l+1) (hd : a <= d) (hd' : d <= a+8*u-5)
    (he : maxE <= a+4*u-4) (hg : maxG <= d+4*u-4) :
    a <= 7*u ∧ maxE <= 11*u-4 ∧ maxG <= 19*u-9 := by omega

theorem cutO (t u a d e ko LH UH maxE maxG : Int) (hu : 2 <= u)
    (ht : 28*u <= t) (he : e <= 3*u-2) (hk : ko <= u)
    (hLH : LH <= a+6*u+1) (hUH : a+t-5*u <= UH)
    (hE : maxE <= a+4*u-4) (hG : maxG <= 19*u-9) :
    2*ko <= t-e-ko-2 ∧ LH-a-1 <= t-e-ko-2 ∧ maxG <= t-e-ko-2 ∧
    2*ko <= UH-maxE ∧ LH-a-1 <= UH-maxE ∧ maxG <= UH-maxE := by omega

theorem cutF (t u a d p g kf LH UH maxE maxG : Int) (hu : 2 <= u)
    (ht : 28*u <= t) (hg : g <= 3*u-2) (hk : kf <= u)
    (hp : -4*u+4 <= p) (hp' : p <= 4*u-3)
    (hd : a <= d) (hd' : d <= a+8*u-5)
    (hLH : LH <= a+6*u+1) (hUH : a+t-5*u <= UH)
    (hE : maxE <= 11*u-4) (hG : maxG <= d+4*u-4) :
    p+2*kf <= p+t-g-kf-2 ∧ LH-d-1 <= p+t-g-kf-2 ∧ maxE <= p+t-g-kf-2 ∧
    p+2*kf <= UH-maxG ∧ LH-d-1 <= UH-maxG ∧ maxE <= UH-maxG := by omega

theorem cutZ (t u size k LT S : Int) (hu : 2 <= u) (ht : 28*u <= t)
    (hs : t-u-1 <= 2*size) (hk : k <= 2*u+2)
    (hLT : LT <= 2*u+2) (hS : -7*u+4 <= S) :
    2*k <= size-k-2 ∧ LT-S-1 <= size-k-2 ∧ 0 <= size-k-2 := by omega

end NestedIndividualCutsAgent31
