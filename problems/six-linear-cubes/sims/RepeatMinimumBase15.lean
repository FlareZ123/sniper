import Lean
namespace RepeatMinimum15
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- All targets below 50 that are both even and exceptional.
def smallTargets : List Int := [4,14,22,32,40]
def signedRange (b:Nat) : List Int := (List.range (2*b+1)).map (fun (n : Nat) => ((n:Int))-((b:Int)))
def positiveRange (b:Nat) : List Int := (List.range b).map (fun (n : Nat) => ((n:Int))+1)

def moduli : List Nat := [16,9,5,7,11,13]

def squareMod (m:Nat) (x:Int) : Bool :=
  (List.range m).any (fun (n:Nat) => ((n:Int)*(n:Int))%((m:Int)) == x%((m:Int)))

def squareB (x:Int) : Bool := moduli.all (fun m => squareMod m x)

theorem squareMod_sq (m:Nat) (hm:0<m) (z:Int) : squareMod m (z*z)=true := by
  have hm' : (0:Int)<(m:Int) := by omega
  have h0 := Int.emod_nonneg z (show (m:Int)≠0 by omega)
  have h1 := Int.emod_lt_of_pos z hm'
  unfold squareMod
  apply List.any_eq_true.mpr
  refine ⟨(z%((m:Int))).toNat, List.mem_range.mpr (by omega),?_⟩
  have hr : ((z%(m:Int)).toNat:Int) = z%((m:Int)) := Int.toNat_of_nonneg h0
  rw [hr, ← Int.mul_emod z z ((m:Int))]
  simp

theorem squareB_sq (z:Int) : squareB (z*z)=true := by
  apply List.all_eq_true.mpr
  intro m hm
  apply squareMod_sq
  simp [moduli] at hm
  omega

def residual (N t:Int) : Int := 4*N/t+728*t*t

def posCheck (N t h d:Int) : Bool :=
  let e := t/h-d
  let P := 3*d*e
  if P>0 && residual N t%P==0 then !squareB (residual N t/P+h*h) else true

def negCheck (N t h k:Int) : Bool :=
  let L := 3*(k*k-h*h)
  if L<0 && residual N t%L==0 && squareB ((t/h)*(t/h)-4*(residual N t/L))
  then decide (N=22 ∧ t=1 ∧ h=1 ∧ k=0) else true

def checkTH (N t h:Int) : Bool :=
  if t != 0 && 4*N%t==0 && h>0 && t%h==0 then
    (signedRange (t/h).natAbs).all (posCheck N t h) && (signedRange h.natAbs).all (negCheck N t h)
  else true

def fullScan : Bool := smallTargets.all (fun N => (signedRange 200).all (fun t => if t != 0 && 4*N%t==0 then (positiveRange t.natAbs).all (checkTH N t) else true))

-- Only the factor-level exceptional tuple (N,t,h,k)=(22,1,1,0) remains.
theorem fullScan_pass : fullScan=true := by decide

theorem signed_mem (x:Int) (b:Nat) (h1:-((b:Int))≤x) (h2:x≤(b:Int)) : x∈signedRange b := by
  unfold signedRange
  apply List.mem_map.mpr
  refine ⟨(x+(b:Int)).toNat,?_,?_⟩
  · apply List.mem_range.mpr; omega
  · have hx : ((x+(b:Int)).toNat:Int) = x+(b:Int) := Int.toNat_of_nonneg (by omega)
    omega

theorem positive_mem (x:Int) (b:Nat) (h1:1≤x) (h2:x≤(b:Int)) : x∈positiveRange b := by
  unfold positiveRange
  apply List.mem_map.mpr
  refine ⟨(x-1).toNat,?_,?_⟩
  · apply List.mem_range.mpr; omega
  · have hx : ((x-1).toNat:Int) = x-1 := Int.toNat_of_nonneg (by omega)
    omega

theorem scan_lookup (N t h:Int) (hN:N∈smallTargets) (ht:-200≤t ∧ t≤200)
    (hh:1≤h ∧ h≤(t.natAbs:Int)) (ht0:t≠0) (htd:4*N%t=0) (hhd:t%h=0) :
    (signedRange (t/h).natAbs).all (posCheck N t h)=true ∧ (signedRange h.natAbs).all (negCheck N t h)=true := by
  have H := fullScan_pass
  unfold fullScan at H
  have H := List.all_eq_true.mp H N hN
  have H := List.all_eq_true.mp H t (signed_mem t 200 (by omega) (by omega))
  have hc : (t != 0 && 4*N%t==0)=true := by simp [ht0,htd]
  rw [if_pos hc] at H
  have H := List.all_eq_true.mp H h (positive_mem h t.natAbs hh.1 hh.2)
  unfold checkTH at H
  have hc2 : (t != 0 && 4*N%t==0 && h>0 && t%h==0)=true := by simp [ht0,htd,hhd,show h>0 by omega]
  rw [if_pos hc2] at H
  simpa only [Bool.and_eq_true] using H

theorem abs_range (x:Int) : -(x.natAbs:Int)≤x ∧ x≤(x.natAbs:Int) := by
  by_cases hx : 0≤x
  · rw [Int.natAbs_of_nonneg hx]; omega
  · rw [Int.ofNat_natAbs_of_nonpos (by omega : x≤0)]; omega

theorem same_sign_bound (d e:Int) (hp:0<d*e) : -((d+e).natAbs:Int)≤d ∧ d≤((d+e).natAbs:Int) := by
  by_cases hd : 0≤d
  · have he : 0≤e := by
      by_cases h : 0≤e
      · exact h
      · have hh := Int.mul_nonpos_of_nonneg_of_nonpos hd (show e≤0 by omega)
        omega
    rw [Int.natAbs_of_nonneg (by omega : 0≤d+e)]; omega
  · have he : e≤0 := by
      by_cases h : e≤0
      · exact h
      · have hh := Int.mul_nonpos_of_nonpos_of_nonneg (show d≤0 by omega) (show 0≤e by omega)
        omega
    rw [Int.ofNat_natAbs_of_nonpos (by omega : d+e≤0)]; omega

theorem square_lt_bound (k h:Int) (hh:0<h) (hl:k*k<h*h) : -h≤k ∧ k≤h := by
  constructor
  · apply Int.le_of_not_gt
    intro H
    have H' := Int.mul_nonneg_of_nonpos_of_nonpos (show k-h≤0 by omega) (show k+h≤0 by omega)
    grind
  · apply Int.le_of_not_gt
    intro H
    have H' := Int.mul_nonneg (show 0≤k-h by omega) (show 0≤k+h by omega)
    grind

theorem factor_survivor (N t h d e k:Int) (hN:N∈smallTargets) (hh:0<h)
    (hs:h*(d+e)=t) (hf:4*N=t*(-728*t*t+3*d*e*(k*k-h*h))) :
    N=22 ∧ t=1 ∧ h=1 ∧ k=0 := by
  have hN0 : 0<N ∧ N≤40 := by simp [smallTargets] at hN; omega
  have ht0 : t≠0 := by intro ht; rw [ht] at hf; omega
  have htD : t ∣ 4*N := ⟨_,hf⟩
  have hK : (-728*t*t+3*d*e*(k*k-h*h)) ∣ 4*N := ⟨t,by grind⟩
  have htA : (t.natAbs:Int)≤4*N := Int.le_of_dvd (by omega) (Int.natAbs_dvd.mpr htD)
  have hKA : ((-728*t*t+3*d*e*(k*k-h*h)).natAbs:Int)≤4*N := Int.le_of_dvd (by omega) (Int.natAbs_dvd.mpr hK)
  have hhd : h ∣ t := ⟨d+e,hs.symm⟩
  have hhA : h≤(t.natAbs:Int) := Int.le_of_dvd (by omega) (Int.dvd_natAbs.mpr hhd)
  have hdiv : t/h=d+e := by rw [← hs,Int.mul_ediv_cancel_left _ (by omega : h≠0)]
  have htDiv : 4*N/t=(-728*t*t+3*d*e*(k*k-h*h)) := by rw [hf,Int.mul_ediv_cancel_left _ ht0]
  have hR : residual N t=3*d*e*(k*k-h*h) := by unfold residual; rw [htDiv]; grind
  have hKneg := (abs_range (-728*t*t+3*d*e*(k*k-h*h))).1
  have htSq : 1≤t*t := by
    by_cases h : 0<t
    · have h' := Int.mul_pos h h; omega
    · have h' := Int.mul_pos (show 0< -t by omega) (show 0< -t by omega)
      grind
  have hRpos : 0<residual N t := by unfold residual; rw [htDiv]; grind
  have H := scan_lookup N t h hN (by have H:=abs_range t; omega) (by omega) ht0 (Int.emod_eq_zero_of_dvd htD) (Int.emod_eq_zero_of_dvd hhd)
  by_cases hde : 0<d*e
  · have hdBound := same_sign_bound d e hde
    rw [← hdiv] at hdBound
    have Hpos := List.all_eq_true.mp H.1 d (signed_mem d (t/h).natAbs hdBound.1 hdBound.2)
    unfold posCheck at Hpos
    rw [hdiv,show d+e-d=e by omega] at Hpos
    have hP : 0<3*d*e := by grind
    have hpd : (3*d*e) ∣ residual N t := ⟨k*k-h*h,hR⟩
    have hpdiv : residual N t/(3*d*e)+h*h=k*k := by rw [hR,Int.mul_ediv_cancel_left _ (by omega : 3*d*e≠0)]; omega
    have hc : (3*d*e>0 && residual N t%(3*d*e)==0)=true := by simp [hP,Int.emod_eq_zero_of_dvd hpd]
    rw [if_pos hc,hpdiv,squareB_sq] at Hpos
    contradiction
  · have hdeNeg : d*e<0 := by
      by_cases hd : d*e=0
      · have heq : residual N t=0 := by rw [hR]; grind
        omega
      · omega
    have hl : k*k-h*h<0 := by
      by_cases hneg : k*k-h*h<0
      · exact hneg
      · have hnon := Int.mul_nonpos_of_nonpos_of_nonneg (show 3*d*e≤0 by grind) (show 0≤k*k-h*h by omega)
        omega
    have hkBound := square_lt_bound k h hh (by omega)
    have hAbs : (h.natAbs:Int)=h := Int.natAbs_of_nonneg (by omega)
    have Hneg := List.all_eq_true.mp H.2 k (signed_mem k h.natAbs (by omega) (by omega))
    unfold negCheck at Hneg
    have hL : 3*(k*k-h*h)<0 := by omega
    have hR' : residual N t=3*(k*k-h*h)*(d*e) := by rw [hR]; grind
    have hld : (3*(k*k-h*h)) ∣ residual N t := ⟨d*e,hR'⟩
    have hldiv : residual N t/(3*(k*k-h*h))=d*e := by rw [hR',Int.mul_ediv_cancel_left _ (by omega : 3*(k*k-h*h)≠0)]
    have hsq : (t/h)*(t/h)-4*(residual N t/(3*(k*k-h*h)))=(d-e)*(d-e) := by rw [hdiv,hldiv]; grind
    have hsqB : squareB ((t/h)*(t/h)-4*(residual N t/(3*(k*k-h*h))))=true := by rw [hsq,squareB_sq]
    have hc : (3*(k*k-h*h)<0 && residual N t%(3*(k*k-h*h))==0 && squareB ((t/h)*(t/h)-4*(residual N t/(3*(k*k-h*h)))))=true := by simp [hL,Int.emod_eq_zero_of_dvd hld,hsqB]
    rw [if_pos hc] at Hneg
    exact of_decide_eq_true Hneg

theorem parity_eliminates (t h d e k U V W:Int)
    (ht:t=1) (hh:h=1) (hk:k=0) (hs:h*(d+e)=t)
    (hv:V=3*U+e*k) (hw:W=3*U-d*k)
    (hU:U%2=(-9*t)%2) (hV:V%2=(h*d)%2) (hW:W%2=(h*e)%2) : False := by
  rw [ht,hh,hk] at *
  grind

-- Direct polynomial witness for the minimum.
theorem witness50 (x:Int) : (x-22)^3+(-x-23)^3+(3*x-76)^3+(-3*x-19)^3+(3*x+23)^3+(-3*x+77)^3=50 := by grind

#print axioms squareMod_sq
#print axioms squareB_sq
#print axioms fullScan_pass
#print axioms scan_lookup
#print axioms factor_survivor
#print axioms parity_eliminates
#print axioms witness50
end RepeatMinimum15
