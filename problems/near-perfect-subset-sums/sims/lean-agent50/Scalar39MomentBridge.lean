import Scalar39Jets

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

def rawSums : List Nat → Nat → List Nat
  | [],k => if k=0 then [0] else []
  | x::xs,k => if k=0 then rawSums xs 0 else rawSums xs k ++ (rawSums xs (k-1)).map (x+·)

theorem jet_sums (xs : List Nat) (k h a : Nat) : jet xs k h a=((rawSums xs k).map fun y => (a+y)^h).sum := by
  induction xs generalizing k a with
  | nil => by_cases hk:k=0 <;> simp [jet,rawSums,hk]
  | cons x xs ih =>
    by_cases hk:k=0
    · simp [jet,rawSums,hk,ih]
    · simp [jet,rawSums,hk,ih,List.map_append,List.map_map,List.sum_append,Nat.add_assoc,Function.comp_apply]
      rfl

theorem rawSums_residues (xs : List Nat) (k : Nat) : (rawSums xs k).map (·%11)=indexedSums xs k := by
  induction xs generalizing k with
  | nil => by_cases hk:k=0 <;> simp [rawSums,indexedSums,hk]
  | cons x xs ih =>
    by_cases hk:k=0
    · simp [rawSums,indexedSums,hk,ih]
    · simp only [rawSums,indexedSums,if_neg hk,List.map_append,ih]
      congr 1
      rw [← ih (k-1),List.map_map,List.map_map]
      congr 1
      funext y
      simp [Function.comp_apply,Nat.add_mod_mod]

theorem sum_swap_nat (xs : List α) (ys : List β) (F : α → β → Nat) :
    (xs.map (fun x => (ys.map (F x)).sum)).sum = (ys.map (fun y => (xs.map fun x => F x y).sum)).sum := by
  induction xs with
  | nil => simp [sum_map_zero]
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons,ih]
    rw [sum_map_add_nat]

theorem sum_map_perm_nat {xs ys : List α} (hp:xs.Perm ys) (F : α → Nat) : (xs.map F).sum=(ys.map F).sum := by
  induction hp with
  | nil => rfl
  | cons x h ih => simp [ih]
  | swap x y l => simp [Nat.add_comm,Nat.add_left_comm]
  | trans p q hp hq => exact hp.trans hq

theorem sum_replicate_nat (n x : Nat) : (List.replicate n x).sum=n*x := by
  induction n with
  | zero => simp
  | succ n ih => simp [List.replicate_succ,ih,Nat.add_mul,Nat.add_comm]

theorem sum_map_flatMap_nat (xs : List α) (F : α → List β) (G : β → Nat) :
    ((xs.flatMap F).map G).sum = (xs.map fun x => ((F x).map G).sum).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [List.flatMap_cons,List.map_append,List.sum_append,ih]

theorem binomial_mod11 (a b h : Nat) (hh:h≤10) :
    (a+b)^h%11=((List.range (h+1)).map fun t => choose h t*a^t*b^(h-t)).sum%11 := by
  have hfin := (show ∀ (a b:Fin 11) (h:Fin 11),
    (a.val+b.val)^h.val%11=((List.range (h.val+1)).map fun t => choose h.val t*a.val^t*b.val^(h.val-t)).sum%11 by decide +kernel)
      ⟨a%11,Nat.mod_lt _ (by decide)⟩ ⟨b%11,Nat.mod_lt _ (by decide)⟩ ⟨h,by omega⟩
  change (a%11+b%11)^h%11=((List.range (h+1)).map fun t => choose h t*(a%11)^t*(b%11)^(h-t)).sum%11 at hfin
  have he : (a+b)^h%11=(a%11+b%11)^h%11 := by
    rw [Nat.pow_mod (a+b),Nat.add_mod a b 11,← Nat.pow_mod (a%11+b%11)]
  rw [he,hfin]
  apply sum_map_modEq
  intro t ht
  calc
    _ = ((choose h t*(a%11)^t)%11 * ((b%11)^(h-t)%11))%11 := Nat.mul_mod _ _ _
    _ = ((choose h t*a^t)%11 * (b^(h-t)%11))%11 := by
      rw [← Nat.pow_mod b (h-t) 11]
      have ha : (choose h t*(a%11)^t)%11=(choose h t*a^t)%11 := by
        rw [Nat.mul_mod (choose h t) ((a%11)^t),← Nat.pow_mod a t 11,← Nat.mul_mod]
      rw [ha]
    _ = _ := (Nat.mul_mod _ _ _).symm

theorem jet_shift_poly (xs : List Nat) (k h a : Nat) (hh:h≤10) :
    jet xs k h a%11=((List.range (h+1)).map fun t => choose h t*a^t*jet xs k (h-t) 0).sum%11 := by
  rw [jet_sums]
  calc
    _ = ((rawSums xs k).map fun y => ((List.range (h+1)).map fun t => choose h t*a^t*y^(h-t)).sum).sum%11 := by
      apply sum_map_modEq
      intro y hy
      exact binomial_mod11 a y h hh
    _ = _ := by
      rw [sum_swap_nat]
      congr 1
      congr 1
      apply List.map_congr_left
      intro t ht
      rw [sum_map_scale_nat,jet_sums]
      simp

def labelMoment (xs : List Nat) (h : Nat) : Nat := (xs.map (·^h)).sum

theorem fullMark_poly (xs : List Nat) (k h j : Nat) (hh:h≤10) :
    fullMark xs k h j%11 = ((List.range (h+1)).map fun t => choose h t*j^t*labelMoment xs (t+1)*jet xs k (h-t) 0).sum%11 := by
  unfold fullMark
  calc
    _ = (xs.map fun x => x*((List.range (h+1)).map fun t => choose h t*(j*x)^t*jet xs k (h-t) 0).sum).sum%11 := by
      apply sum_map_modEq
      intro x hx
      rw [Nat.mul_mod,jet_shift_poly xs k h (j*x) hh,← Nat.mul_mod]
    _ = _ := by
      have he : (xs.map fun x => x*((List.range (h+1)).map fun t => choose h t*(j*x)^t*jet xs k (h-t) 0).sum) =
          xs.map (fun x => ((List.range (h+1)).map fun t => x*(choose h t*(j*x)^t*jet xs k (h-t) 0)).sum) := by
        apply List.map_congr_left; intro x hx; rw [sum_map_scale_nat]
      rw [he,sum_swap_nat]
      congr 1
      congr 1
      apply List.map_congr_left
      intro t ht
      have he' : (xs.map fun x => x*(choose h t*(j*x)^t*jet xs k (h-t) 0)) =
          xs.map (fun x => (choose h t*j^t*jet xs k (h-t) 0)*x^(t+1)) := by
        apply List.map_congr_left
        intro x hx
        rw [Nat.mul_pow,Nat.pow_succ]; ac_rfl
      rw [he',sum_map_scale_nat]
      unfold labelMoment
      ac_rfl

theorem highLabels_replicate_sum (n start c : Nat) (F : Nat → Nat) :
    ((highLabels start (List.replicate n c)).map F).sum = c*((List.range' start n).map F).sum := by
  induction n generalizing start with
  | zero => simp [highLabels]
  | succ n ih =>
    simp only [List.replicate_succ,highLabels,List.map_append,List.sum_append,List.map_replicate,sum_replicate_nat,ih]
    rw [List.range'_succ]
    simp [Nat.mul_add]

theorem uniform_jet (xs : List Nat) (h : Nat) (hU:∀ y<11,countAt xs 39 y=target) :
    jet xs 39 h 0%11 = ((List.range 11).map fun y => target*y^h).sum%11 := by
  have hp : (indexedSums xs 39).Perm (highLabels 0 (List.replicate 11 target)) := by
    apply List.perm_iff_count.mpr
    intro y
    rw [highLabels_count]
    simp only [Nat.zero_le,ite_true,Nat.sub_zero]
    by_cases hy:y<11
    · have h := hU y hy
      unfold countAt at h
      rw [h]; simp only [List.getD_eq_getElem?_getD,List.getElem?_replicate,if_pos hy,Option.getD_some]
    · have h1:y∉indexedSums xs 39 := fun h => hy (indexedSums_bound xs 39 y h)
      rw [List.count_eq_zero.mpr h1]
      simp only [List.getD_eq_getElem?_getD,List.getElem?_replicate,if_neg hy,Option.getD_none]
  rw [jet_sums]
  simp only [Nat.zero_add]
  calc
    _ = ((indexedSums xs 39).map (·^h)).sum%11 := by
      rw [← rawSums_residues,List.map_map]
      apply sum_map_modEq
      intro y hy
      exact Nat.pow_mod y h 11
    _ = ((highLabels 0 (List.replicate 11 target)).map (·^h)).sum%11 := by rw [sum_map_perm_nat hp]
    _ = _ := by
      rw [highLabels_replicate_sum,sum_map_scale_nat,List.range_eq_range']

#print axioms binomial_mod11
#print axioms fullMark_poly
#print axioms uniform_jet
end Scalar39Agent50
