import Scalar39MomentInversion

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

def affine (s t x : Nat) : Nat := (s*x+t)%11

theorem affine_sums (xs : List Nat) (k s t : Nat) :
    indexedSums (xs.map (affine s t)) k = (indexedSums xs k).map (affine s (k*t)) := by
  induction xs generalizing k with
  | nil => by_cases h:k=0 <;> simp [indexedSums,h,affine]
  | cons x xs ih =>
    by_cases h:k=0
    · simp [indexedSums,h,ih]
    · simp only [List.map_cons,indexedSums,if_neg h,List.map_append,ih]
      congr 1
      rw [List.map_map,List.map_map]
      congr 1
      funext y
      simp only [Function.comp_apply,affine]
      have hk : (k-1)*t+t=k*t := by calc
        (k-1)*t+t = (k-1+1)*t := by rw [Nat.add_mul,Nat.one_mul]
        _ = k*t := by rw [show k-1+1=k by omega]
      rw [Nat.add_mod_mod,Nat.mod_add_mod]
      rw [Nat.add_mod (s*((x+y)%11)) (k*t),Nat.mul_mod_mod,← Nat.add_mod,Nat.mul_add]
      have he : s*x+t+(s*y+(k-1)*t) = s*x+s*y+k*t := by rw [← hk]; ac_rfl
      rw [he]

theorem affine_inj (s t a b : Nat) (hs:0<s) (hS:s<11) (ha:a<11) (hb:b<11) :
    affine s t a=affine s t b ↔ a=b := by
  have h := (show ∀ s t a b : Fin 11, s.val>0 → (affine s.val t.val a.val=affine s.val t.val b.val ↔ a.val=b.val) by decide +kernel)
      ⟨s,hS⟩ ⟨t%11,Nat.mod_lt _ (by decide)⟩ ⟨a,ha⟩ ⟨b,hb⟩ hs
  simpa [affine,Nat.add_mod_mod] using h

theorem affine_surj (s t y : Nat) (hs:0<s) (hS:s<11) (hy:y<11) : ∃ a<11,affine s t a=y := by
  have h := (show ∀ s t y : Fin 11, s.val>0 → ∃ a:Fin 11,affine s.val t.val a.val=y.val by decide +kernel)
      ⟨s,hS⟩ ⟨t%11,Nat.mod_lt _ (by decide)⟩ ⟨y,hy⟩ hs
  obtain ⟨a,ha⟩ := h
  exact ⟨a.val,a.isLt,by simpa [affine,Nat.add_mod_mod] using ha⟩

theorem affine_count (xs : List Nat) (s t a : Nat) (hs:0<s) (hS:s<11) (ha:a<11) (hx:∀ x∈xs,x<11) :
    (xs.map (affine s t)).count (affine s t a)=xs.count a := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have he := affine_inj s t x a hs hS (hx x (by simp)) ha
    simp only [List.map_cons,List.count_cons,ih (fun z hz => hx z (by simp [hz]))]
    by_cases h:x=a
    · simp [h]
    · have h' : affine s t x ≠ affine s t a := fun e => h (he.mp e)
      simp [h,h']

theorem affine_uniform (xs : List Nat) (s t : Nat) (hs:0<s) (hS:s<11)
    (hU:∀ y<11,countAt xs 39 y=target) : ∀ y<11,countAt (xs.map (affine s t)) 39 y=target := by
  intro y hy
  obtain ⟨a,ha,he⟩ := affine_surj s (39*t) y hs hS hy
  unfold countAt
  rw [affine_sums,← he,affine_count _ _ _ _ hs hS ha (indexedSums_bound xs 39)]
  exact hU a ha

theorem affine_valid (xs : List Nat) (s t : Nat) : ∀ x∈xs.map (affine s t),x<11 := by
  intro x hx
  obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hx
  exact Nat.mod_lt _ (by decide)

theorem moment_one (xs : List Nat) : labelMoment xs 1=xs.sum := by simp [labelMoment]

theorem sum_translate (xs : List Nat) (t : Nat) : ((xs.map (affine 1 t)).sum)%11=(xs.sum+xs.length*t)%11 := by
  rw [show (xs.map (affine 1 t)).sum%11=(xs.map fun x => x+t).sum%11 by
    apply sum_map_modEq; intro x hx; simp [affine,Nat.mod_mod]]
  rw [sum_map_add_nat]
  have he : (xs.map (fun _ => t)).sum=xs.length*t := by
    induction xs with
    | nil => simp
    | cons x xs ih => simp [ih,Nat.add_mul,Nat.add_comm]
  rw [he]
  simp

theorem center_exists (xs : List Nat) (hm:xs.length=78) : ∃ t<11,labelMoment (xs.map (affine 1 t)) 1%11=0 := by
  refine ⟨(11-xs.sum%11)%11,Nat.mod_lt _ (by decide),?_⟩
  rw [moment_one,sum_translate,hm]
  omega

theorem scale_moment (xs : List Nat) (s h : Nat) :
    labelMoment (xs.map (affine s 0)) h%11=(labelMoment xs h*s^h)%11 := by
  unfold labelMoment
  rw [← sum_map_scale_right_nat,List.map_map]
  apply sum_map_modEq
  intro x hx
  simp [Function.comp_apply,affine,← Nat.pow_mod (s*x) h 11,Nat.mul_pow,Nat.mul_comm]

def oddMoment (xs : List Nat) : Odd := (labelMoment xs 3%11,labelMoment xs 5%11,labelMoment xs 7%11,labelMoment xs 9%11)

theorem oddMoment_scale (xs : List Nat) (s : Nat) : oddMoment (xs.map (affine s 0))=scale s (oddMoment xs) := by
  unfold oddMoment scale
  simp only [scale_moment,Nat.mod_mul_mod]

theorem scale_comp (s t : Nat) (u : Odd) : scale t (scale s u)=scale ((s*t)%11) u := by
  rcases u with ⟨a,b,c,d⟩
  simp only [scale,Nat.mod_mul_mod]
  have he (v h : Nat) : v*s^h*t^h%11 = v*((s*t)%11)^h%11 := by
    rw [Nat.mul_assoc,← Nat.mul_pow,Nat.mul_mod v (((s*t)%11)^h),← Nat.pow_mod (s*t) h 11,← Nat.mul_mod]
  rw [he,he,he,he]

theorem scale_nonzero (s t : Nat) (hs:0<s) (hS:s<11) (ht:0<t) (hT:t<11) : 0<(s*t)%11 :=
  (show ∀ s t : Fin 11,s.val>0 → t.val>0 → 0<(s.val*t.val)%11 by decide +kernel) ⟨s,hS⟩ ⟨t,hT⟩ hs ht

theorem canonical_scale (u : Odd) : ∃ s,0<s ∧ s<11 ∧ canon (scale s u)=true := by
  let cs := (List.range 10).map fun i => code (scale (i+1) u)
  have hn : cs≠[] := by simp [cs]
  cases he : cs.min? with
  | none => exact False.elim (hn (List.min?_eq_none_iff.mp he))
  | some v =>
    obtain ⟨hm,hmin⟩ := List.min?_eq_some_iff.mp he
    obtain ⟨i,hi,heq⟩ := List.mem_map.mp hm
    have hi' := List.mem_range.mp hi
    refine ⟨i+1,by omega,by omega,?_⟩
    unfold canon
    apply List.all_eq_true.mpr
    intro j hj
    have hj' := List.mem_range.mp hj
    simp only [decide_eq_true_eq]
    rw [scale_comp,heq]
    let r := ((i+1)*(j+1))%11
    have hr : r<11 := Nat.mod_lt _ (by decide)
    have hr' : r>0 := scale_nonzero (i+1) (j+1) (by omega) (by omega) (by omega) (by omega)
    apply hmin
    apply List.mem_map.mpr
    exact ⟨r-1,List.mem_range.mpr (by omega),by rw [show r-1+1=r by omega]⟩

#print axioms affine_sums
#print axioms affine_uniform
#print axioms center_exists
#print axioms oddMoment_scale
#print axioms canonical_scale
end Scalar39Agent50
