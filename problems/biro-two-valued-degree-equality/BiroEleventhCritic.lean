import Std
namespace BiroEleventhCritic

theorem baseRanges (e w h t i : Int)
    (hw : 0 < w) (he : 2*w < e) (hh : h=2*e-w) (ht : t=4*h+e)
    (hi : 0 <= i) (hie : i < e) :
    e+1 < h /\ t+1 < 5*h+i /\ 5*h+i < 2*t /\
    t+1 < 6*h+i /\ 6*h+i < 2*t /\ t+1 < 9*h+i /\ 9*h+i < 3*t /\
    t+1 < 5*h+3*e /\ 5*h+3*e < 2*t := by omega

theorem gapNoMultiple (t g j z : Int) (ht : 0 < t)
    (hg : 1 <= g) (hj : 1 <= j) (hz : z=j*(g*t+1)) :
    (t+1 < z -> z < 2*t -> False) /\
    (2*t+2 < z -> z < 3*t -> False) := by
  have hgj : j <= g*j := by
    have hm := Int.mul_le_mul_of_nonneg_right hg (show 0 <= j by omega)
    omega
  have heq : z=(g*j)*t+j := by
    rw [hz, Int.mul_add, Int.mul_one, <- Int.mul_assoc, Int.mul_comm j g]
  constructor
  · intro hlo hhi
    by_cases hc : g*j <= 1
    · have h1 : g*j=1 := by omega
      rw [h1, Int.one_mul] at heq
      omega
    · have hmul := Int.mul_le_mul_of_nonneg_right (show 2 <= g*j by omega) (show 0 <= t by omega)
      omega
  · intro hlo hhi
    by_cases hc : g*j <= 2
    · have hmul := Int.mul_le_mul_of_nonneg_right hc (show 0 <= t by omega)
      omega
    · have hmul := Int.mul_le_mul_of_nonneg_right (show 3 <= g*j by omega) (show 0 <= t by omega)
      omega

theorem ninthResonance (e w h t p g i j : Int)
    (hw : 0 < w) (he : 2*w < e) (hh : h=2*e-w) (ht : t=4*h+e)
    (hg : 1 <= g) (hp : p=g*t+1) (hi : 0 <= i) (hie : i < e)
    (hj : 1 <= j) (hm : 9*h+i=j*p) :
    (g=1 /\ i=w+2) \/ (g=2 /\ i=w+1) := by
  have hr := baseRanges e w h t i hw he hh ht hi hie
  have hgj : j <= g*j := by
    have hm := Int.mul_le_mul_of_nonneg_right hg (show 0 <= j by omega)
    omega
  have htpos : 0 < t := by omega
  have heq : 9*h+i=(g*j)*t+j := by
    rw [hm, hp, Int.mul_add, Int.mul_one, <- Int.mul_assoc, Int.mul_comm j g]
  have hlo : 1 < g*j := by
    by_cases hc : g*j <= 1
    · have h1 : g*j=1 := by omega
      rw [h1, Int.one_mul] at heq
      omega
    · omega
  have hhi : g*j < 3 := by
    by_cases hc : 3 <= g*j
    · have hmul := Int.mul_le_mul_of_nonneg_right hc (show 0 <= t by omega)
      omega
    · omega
  have h2 : g*j=2 := by omega
  rw [h2] at heq
  have hjv : j=1 \/ j=2 := by omega
  rcases hjv with h1 | h2j
  · rw [h1, Int.mul_one] at h2
    omega
  · rw [h2j] at h2
    omega

theorem lowBranch (e w k eps m s : Int)
    (hw : 0 < w) (he : 2*w+2*eps < e) (h0 : 0 <= eps) (h1 : eps <= 1)
    (hk : 3*k <= 2*e+w) (hs : 2*(s-m)=4*e+w-5*k+4*eps) :
    m < s /\ w+2*eps < e-w /\ e-w < e := by omega

theorem highDegrees (e w j qa qr : Int)
    (hw : 0 < w) (he : 2*w < e) (hj : 0 <= j)
    (ha : 2*qa=e+w-3*j) (hr : 2*qr=e+w-j) :
    qa < e /\ qr < e /\ j+qa=qr := by omega

theorem linearAndEleventhUnits (e w h t i : Int)
    (hw : 0 < w) (he : 2*w < e) (hh : h=2*e-w) (ht : t=4*h+e)
    (hi : 0 <= i) (hiw : i < w) :
    t+1 < 5*h+3*e-7*i /\ 5*h+3*e-7*i < 2*t /\
    2*t+2 < 11*h+i /\ 11*h+i < 3*t := by omega

theorem linearFullPrecision (e w h t i : Int)
    (hw : 0 < w) (he : 2*w < e) (hh : h=2*e-w) (ht : t=4*h+e)
    (hi : 0 <= i) (hie : i < e-w) :
    0 < 5*h+3*e-7*i /\ 5*h+3*e-7*i < 2*t := by omega

theorem fullResonantIndex (e w h t i : Int)
    (he : 2*w+2 < e) (hh : h=2*e-w) (ht : t=4*h+e)
    (hr : 5*h+3*e-7*i=t+1) : w+2 < i := by omega

theorem eleventhDegree (e w j qr ell : Int)
    (hw : 0 < w) (he : 2*w < e) (hj : 0 <= j)
    (hqr : 2*qr=e+w-j) (hlo : e-w <= qr) (hell : ell=qr-(e-w)) :
    0 <= ell /\ j <= 3*w-e /\ j < w /\ ell < w /\ j+ell < w /\
    11*j < 9*e-4*w+1 /\ ell < 9*e-4*w+1 := by omega

theorem degreeAfterWronskian (e w j qr ell d11 : Int)
    (_hw : 0 < w) (he : 2*w < e) (hj : 0 <= j)
    (hqr : 2*qr=e+w-j) (hell : ell=qr-(e-w))
    (hd : d11 <= ell) (hwron : 11*j=d11) :
    23*j <= 3*w-e /\ 9*j < w := by omega

theorem powerImpossible (e w j qa qr : Int)
    (hw : 0 < w) (he : 2*w < e) (_hj : 0 <= j)
    (ha : 2*qa=e+w-3*j) (hr : 2*qr=e+w-j)
    (ha1 : qa=5*j) (_hr1 : qr=6*j) (hbound : 23*j <= 3*w-e) : False := by omega

theorem zeroBranchDegrees (e k q d9 r : Int)
    (he : 4 < e) (_hk : 0 <= k) (hq : 0 <= q) (hd : 0 <= d9)
    (hr : 0 <= r) (hr2 : r <= 2) (hdr : d9 <= r)
    (hfull : r=2 -> 6 < e) :
    (3*k <= 2*e -> k+d9 < e /\ 9*k < 9*e+1) /\
    (2*q <= e -> q+d9 < e /\ 9*q < 9*e+1) /\ 5*d9 < 9*e+1 /\
    (9*k=5*d9 -> k=0 /\ d9=0) := by omega

theorem ratio (e w t d c : Int)
    (ht : t=9*e-4*w) (hd : d=7*e-3*w) :
    (e <= 2*w+c) <-> (11*t-c <= 14*d) := by omega

end BiroEleventhCritic
#print axioms BiroEleventhCritic.baseRanges
#print axioms BiroEleventhCritic.gapNoMultiple
#print axioms BiroEleventhCritic.ninthResonance
#print axioms BiroEleventhCritic.lowBranch
#print axioms BiroEleventhCritic.highDegrees
#print axioms BiroEleventhCritic.linearAndEleventhUnits
#print axioms BiroEleventhCritic.linearFullPrecision
#print axioms BiroEleventhCritic.fullResonantIndex
#print axioms BiroEleventhCritic.eleventhDegree
#print axioms BiroEleventhCritic.degreeAfterWronskian
#print axioms BiroEleventhCritic.powerImpossible
#print axioms BiroEleventhCritic.zeroBranchDegrees
#print axioms BiroEleventhCritic.ratio
