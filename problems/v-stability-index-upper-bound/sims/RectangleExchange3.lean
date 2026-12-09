import Std

namespace RectangleExchange3

private theorem nodup_range_map {n g : Nat} (f : Nat → Fin g)
    (hinj : ∀ i j, i<n → j<n → i≠j → f i≠f j) :
    ((List.range n).map f).Nodup := by
  rw [List.nodup_iff_pairwise_ne, List.pairwise_map]
  apply List.Pairwise.imp_of_mem (l := List.range n) _ (List.nodup_iff_pairwise_ne.mp List.nodup_range)
  intro i j hi hj hne
  exact hinj i j (List.mem_range.mp hi) (List.mem_range.mp hj) hne

theorem pigeonhole {g : Nat} (xs : List (Fin g)) (h : g<xs.length) : ¬xs.Nodup := by
  intro hn
  have hlen := hn.length_le_of_subset (l₂ := List.finRange g) (fun x _ => List.mem_finRange x)
  rw [List.length_finRange] at hlen
  omega

-- The zero-sum-free boxes give distinct images for any two comparable
-- points whose differences lie in either box. No group machinery is needed
-- for this finite arm-path pigeonhole lemma.
def boxDistinct {g : Nat} (f : Nat×Nat → Fin g) (a b : Nat) : Prop :=
  ∀ i j k l : Nat, i≤k → j≤l → k-i≤a → l-j≤b →
    (i<k ∨ j<l) → f (i,j) ≠ f (k,l)

theorem arm_pigeonhole {g a b a0 b0 : Nat} (f : Nat×Nat → Fin g)
    (ha : a0≤a) (hb : b0≤b) (hbig : g≤a+b)
    (hR : boxDistinct f a b0) (hL : boxDistinct f a0 b) :
    ∃ i j : Nat, 1≤i ∧ i≤a-a0 ∧ 1≤j ∧ j≤b-b0 ∧
      f (a0+i,b0) = f (a0,b0+j) := by
  classical
  by_cases hex : ∃ i j : Nat, 1≤i ∧ i≤a-a0 ∧ 1≤j ∧ j≤b-b0 ∧ f (a0+i,b0) = f (a0,b0+j)
  · exact hex
  · exfalso
    let V := (List.range (b0+1)).map (fun j => f (0,j))
    let H := (List.range a).map (fun i => f (i+1,b0))
    let B := (List.range (b-b0)).map (fun j => f (a0,b0+j+1))
    have hV : V.Nodup := by
      apply nodup_range_map
      intro i j hi hj hne
      by_cases h : i<j
      · exact hR 0 i 0 j (by omega) (by omega) (by omega) (by omega) (Or.inr h)
      · exact Ne.symm (hR 0 j 0 i (by omega) (by omega) (by omega) (by omega) (Or.inr (by omega)))
    have hH : H.Nodup := by
      apply nodup_range_map
      intro i j hi hj hne
      by_cases h : i<j
      · exact hR (i+1) b0 (j+1) b0 (by omega) (by omega) (by omega) (by omega) (Or.inl (by omega))
      · exact Ne.symm (hR (j+1) b0 (i+1) b0 (by omega) (by omega) (by omega) (by omega) (Or.inl (by omega)))
    have hB : B.Nodup := by
      apply nodup_range_map
      intro i j hi hj hne
      by_cases h : i<j
      · exact hL a0 (b0+i+1) a0 (b0+j+1) (by omega) (by omega) (by omega) (by omega) (Or.inr (by omega))
      · exact Ne.symm (hL a0 (b0+j+1) a0 (b0+i+1) (by omega) (by omega) (by omega) (by omega) (Or.inr (by omega)))
    have hVH : (V++H).Nodup := by
      rw [List.nodup_append]
      refine ⟨hV,hH,?_⟩
      intro x hx y hy
      obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hx
      obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hy
      have hi' := List.mem_range.mp hi
      have hj' := List.mem_range.mp hj
      exact hR 0 i (j+1) b0 (by omega) (by omega) (by omega) (by omega) (Or.inl (by omega))
    have hall : ((V++H)++B).Nodup := by
      rw [List.nodup_append]
      refine ⟨hVH,hB,?_⟩
      intro x hx y hy
      obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hy
      have hj' := List.mem_range.mp hj
      rcases List.mem_append.mp hx with hx|hx
      · obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hx
        have hi' := List.mem_range.mp hi
        exact hL 0 i a0 (b0+j+1) (by omega) (by omega) (by omega) (by omega) (Or.inr (by omega))
      · obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hx
        have hi' := List.mem_range.mp hi
        by_cases h : i+1≤a0
        · exact hL (i+1) b0 a0 (b0+j+1) h (by omega) (by omega) (by omega) (Or.inr (by omega))
        · intro heq
          apply hex
          refine ⟨i+1-a0,j+1,by omega,by omega,by omega,by omega,?_⟩
          rw [show a0+(i+1-a0)=i+1 by omega, show b0+(j+1)=b0+j+1 by omega]
          exact heq
    have hlen : ((V++H)++B).length = a+b+1 := by
      simp [V,H,B]
      omega
    exact pigeonhole _ (by omega) hall

-- Arithmetic bounds for arbitrary relative residue orders.
theorem surplus_bound (P Q g a b e f eps zeta : Int)
    (hPQ : Q≤P) (hb : a+b-g+1≤b)
    (he : e≤P-1-eps) (hf : f≤Q-1-zeta) :
    P*a+Q*b+e+f-(g*P+Q-2) ≤ Q*(a+b-g+1)-eps-zeta := by
  have hh := Int.mul_nonneg (show 0≤P-Q by omega) (show 0≤b-(a+b-g+1) by omega)
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.mul_one] at hh ⊢
  rw [Int.mul_comm g P]
  omega

theorem trim_surplus (Q c eps zeta : Int) (hQ : 2≤Q)
    (he : 0≤eps) (he' : eps≤1) (hz : 0≤zeta) (hz' : zeta≤1)
    (h : 4*Q-1≤Q*(c+1)-eps-zeta) : 2+eps+zeta≤c := by
  by_cases hc : c≤2
  · have hh := Int.mul_nonneg (show 0≤Q by omega) (show 0≤2-c by omega)
    simp only [Int.mul_sub, Int.mul_add] at hh h
    rw [Int.mul_comm Q 2] at hh
    omega
  · by_cases hc' : c=3
    · subst c
      rw [show (3: Int)+1=4 by decide, Int.mul_comm Q 4] at h
      omega
    · omega

theorem rectangle_trim (P A a0 e e0 eps : Int) (hP : 1≤P)
    (he : 0≤e) (he' : e<P) (h0 : 0≤e0) (h0' : e0<P)
    (hf : eps=0 ∧ e0≤e ∨ eps=1 ∧ e<e0) :
    P*(A-1-eps-a0) ≤ (P*A+e)-(P*a0+e0)-P := by
  rcases hf with h|h
  · obtain ⟨rfl,h⟩ := h
    simp only [Int.sub_zero, Int.mul_sub, Int.mul_one]
    omega
  · obtain ⟨rfl,h⟩ := h
    simp only [Int.mul_sub, Int.mul_one]
    omega

theorem double_overrun (Q D : Int) (h : D≤Q-2) (hQ : Q=2) : D≤0 := by omega

theorem slope_compare (x y A B u v : Int)
    (hy : 0<y) (hu : 0≤u) (hshift : 0≤y*v-x*u)
    (hgap : y≤B) (hslope : y*A≤x*B) :
    0≤(x-A)*u+(B-y)*v := by
  -- Multiply the target by y and decompose into two nonnegative products.
  have h1 := Int.mul_nonneg (show 0≤x*B-y*A by omega) hu
  have h2 := Int.mul_nonneg (show 0≤B-y by omega) hshift
  have heq : y*((x-A)*u+(B-y)*v) = (x*B-y*A)*u+(B-y)*(y*v-x*u) := by
    simp only [Int.mul_add, Int.mul_sub, Int.sub_mul, Int.add_mul, Int.mul_assoc]
    simp only [Int.mul_comm, Int.mul_left_comm]
    omega
  have hprod : 0≤y*((x-A)*u+(B-y)*v) := by rw [heq]; omega
  exact Int.nonneg_of_mul_nonneg_right hprod hy

theorem blocker_threshold (k R Q n S T : Int)
    (h : k+2*n≤S+T+1) (h' : S+T≤R+4*Q-2) :
    k<R+4*Q-2*n := by omega

end RectangleExchange3

#print axioms RectangleExchange3.pigeonhole
#print axioms RectangleExchange3.arm_pigeonhole
#print axioms RectangleExchange3.surplus_bound
#print axioms RectangleExchange3.trim_surplus
#print axioms RectangleExchange3.rectangle_trim
#print axioms RectangleExchange3.double_overrun
#print axioms RectangleExchange3.slope_compare
#print axioms RectangleExchange3.blocker_threshold
