import Scalar39Affine
import Scalar39Normalized

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

def lowDigits (xs : List Nat) : List Nat := (List.range 11).map fun x => xs.count x%11
def highDigits (xs : List Nat) : List Nat := (List.range 11).map fun x => xs.count x/11

theorem lowDigits_length (xs : List Nat) : (lowDigits xs).length=11 := by simp [lowDigits]
theorem highDigits_length (xs : List Nat) : (highDigits xs).length=11 := by simp [highDigits]

theorem getD_lowDigits (xs : List Nat) (x : Nat) (hx:x<11) : (lowDigits xs).getD x 0=xs.count x%11 := by
  simp [lowDigits,List.getD_eq_getElem?_getD,hx]

theorem getD_highDigits (xs : List Nat) (x : Nat) (hx:x<11) : (highDigits xs).getD x 0=xs.count x/11 := by
  simp [highDigits,List.getD_eq_getElem?_getD,hx]

theorem digitSum (xs : List Nat) : (profile xs).sum=(lowDigits xs).sum+11*(highDigits xs).sum := by
  unfold profile lowDigits highDigits
  rw [← sum_map_scale_nat,← sum_map_add_nat]
  congr 1
  apply List.map_congr_left
  intro x hx
  omega

theorem build_digits (xs : List Nat) : build (lowDigits xs) (highLabels 0 (highDigits xs)) = profile xs := by
  apply List.ext_getElem
  · rw [build_length,lowDigits_length,profile_length]
  · intro i h1 h2
    have hi : i<11 := by rwa [profile_length] at h2
    have hi' : i<(lowDigits xs).length := by rwa [lowDigits_length]
    have he := getD_build (lowDigits xs) (highLabels 0 (highDigits xs)) i hi'
    rw [getD_lowDigits xs i hi,highLabels_count] at he
    simp only [Nat.zero_le,ite_true,Nat.sub_zero] at he
    rw [getD_highDigits xs i hi] at he
    have hc := getD_profile xs i hi
    simp only [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem h1,Option.getD_some] at he
    simp only [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem h2,Option.getD_some] at hc
    omega

theorem low_eq_digits (xs : List Nat) (hm:xs.length=78) (hv:∀ a∈xs,a<11)
    (hu : (List.range 11).map (fun k => labelMoment xs k%11)=moments (oddMoment xs)) :
    low (oddMoment xs)=lowDigits xs := by
  unfold low lowDigits
  apply List.map_congr_left
  intro x hx
  have hx' := List.mem_range.mp hx
  rw [← hu,moment_invert xs hm hv x hx']
  congr 2

-- All exact multiplicities arise from the low digits and a sorted high-digit
-- list; the finite-search size assumptions are deduced from actual length.
theorem centered_canonical_balanced (xs : List Nat) (hm:xs.length=78) (hv:∀ a∈xs,a<11)
    (hcanon:canon (oddMoment xs)=true)
    (hu : (List.range 11).map (fun k => labelMoment xs k%11)=moments (oddMoment xs))
    (hU:∀ y<11,countAt xs 39 y=target) : profile xs=balanced := by
  let u := oddMoment xs
  let i := code u
  have hi : i<14641 := by
    change 1331*(labelMoment xs 3%11)+121*(labelMoment xs 5%11)+11*(labelMoment xs 7%11)+labelMoment xs 9%11<14641
    have h3 := Nat.mod_lt (labelMoment xs 3) (by decide : 0<11)
    have h5 := Nat.mod_lt (labelMoment xs 5) (by decide : 0<11)
    have h7 := Nat.mod_lt (labelMoment xs 7) (by decide : 0<11)
    have h9 := Nat.mod_lt (labelMoment xs 9) (by decide : 0<11)
    omega
  have hd : decode i=u := decode_code _ _ _ _ (Nat.mod_lt _ (by decide)) (Nat.mod_lt _ (by decide)) (Nat.mod_lt _ (by decide)) (Nat.mod_lt _ (by decide))
  have hl : low (decode i)=lowDigits xs := by rw [hd]; exact low_eq_digits xs hm hv hu
  let hs := highLabels 0 (highDigits xs)
  have hsum : (lowDigits xs).sum+11*(highDigits xs).sum=78 := by rw [← digitSum,profile_sum xs hv,hm]
  have hlen : hs.length=(78-(low (decode i)).sum)/11 := by
    unfold hs; rw [highLabels_length,hl]; omega
  have hbuild : build (low (decode i)) hs=profile xs := by rw [hl]; exact build_digits xs
  have hU' : ∀ y<11,countAt (labels (build (low (decode i)) hs)) 39 y=target := by
    rw [hbuild]
    intro y hy
    have he := congrFun (congrFun (counts_perm (profile_perm xs hv)) 39) ⟨y,hy⟩
    exact he.trans (hU y hy)
  have h := normalizedProfileBalanced i hi (by rw [hd]; exact hcanon) (by rw [hl]; omega) (by rw [hl]; omega) hs hlen (highLabels_valid 0 _ (by rw [highDigits_length]; decide)) hU'
  rwa [hbuild] at h

#print axioms digitSum
#print axioms build_digits
#print axioms low_eq_digits
#print axioms centered_canonical_balanced
end Scalar39Agent50
