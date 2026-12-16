import Std

namespace PhaseRectangle3

private theorem nodup_range_map {n g : Nat} (f : Nat → Fin g)
    (hinj : ∀ i j, i<n → j<n → i≠j → f i≠f j) :
    ((List.range n).map f).Nodup := by
  rw [List.nodup_iff_pairwise_ne, List.pairwise_map]
  apply List.Pairwise.imp_of_mem (l := List.range n) _ (List.nodup_iff_pairwise_ne.mp List.nodup_range)
  intro i j hi hj hne
  exact hinj i j (List.mem_range.mp hi) (List.mem_range.mp hj) hne

private theorem pigeonhole {g : Nat} (xs : List (Fin g)) (h : g<xs.length) : ¬xs.Nodup := by
  intro hn
  have hlen := hn.length_le_of_subset (l₂ := List.finRange g) (fun x _ => List.mem_finRange x)
  rw [List.length_finRange] at hlen
  omega

def boxDistinct {g : Nat} (f : Nat×Nat → Fin g) (a b : Nat) : Prop :=
  ∀ i j k l : Nat, i≤k → j≤l → k-i≤a → l-j≤b →
    (i<k ∨ j<l) → f (i,j) ≠ f (k,l)

-- A saturated arm path has only the full-corner signed relation.
-- Swapping one prefix step forces the two step images to agree.
-- The branch omits its terminal point, which is the unique duplicate.
theorem saturated_swap {g a b a0 b0 : Nat} (f : Nat×Nat → Fin g)
    (ha : a0<a) (hb : b0<b) (hg : g=a+b)
    (hb0 : 0<b0) (ha2 : 2≤a)
    (hR : boxDistinct f a b0) (hL : boxDistinct f a0 b)
    (hrel : ∀ i j : Nat, 1≤i → i≤a-a0 → 1≤j → j≤b-b0 →
      f (a0+i,b0) = f (a0,b0+j) → i=a-a0 ∧ j=b-b0)
    (shift : ∀ i j k l : Nat, f (i,j)=f (k,l) → f (i,j+1)=f (k,l+1)) :
    f (1,b0-1)=f (0,b0) := by
  classical
  let V := (List.range (b0+1)).map (fun j => f (0,j))
  let H := (List.range a).map (fun i => f (i+1,b0))
  let B := (List.range (b-b0-1)).map (fun j => f (a0,b0+j+1))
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
        have hh : f (a0+(i+1-a0),b0) = f (a0,b0+(j+1)) := by
          rw [show a0+(i+1-a0)=i+1 by omega, show b0+(j+1)=b0+j+1 by omega]
          exact heq
        have hc := (hrel (i+1-a0) (j+1) (by omega) (by omega) (by omega) (by omega) hh).2
        omega
  have hlen : ((V++H)++B).length = g := by
    simp [V,H,B]
    omega
  have hmem : f (1,b0-1) ∈ ((V++H)++B) := by
    by_cases hn : f (1,b0-1) ∈ ((V++H)++B)
    · exact hn
    · exfalso
      have hnd : (f (1,b0-1)::((V++H)++B)).Nodup := List.nodup_cons.mpr ⟨hn,hall⟩
      exact pigeonhole _ (by rw [List.length_cons, hlen]; omega) hnd
  rcases List.mem_append.mp hmem with hvh|hb'
  · rcases List.mem_append.mp hvh with hv|hh
    · obtain ⟨i,hi,heq⟩ := List.mem_map.mp hv
      have hi' := List.mem_range.mp hi
      by_cases h : i=b0
      · subst i
        exact heq.symm
      · exfalso
        exact hR 0 i 1 (b0-1) (by omega) (by omega) (by omega) (by omega) (Or.inl (by omega)) heq
    · obtain ⟨i,hi,heq⟩ := List.mem_map.mp hh
      have hi' := List.mem_range.mp hi
      exfalso
      exact hR 1 (b0-1) (i+1) b0 (by omega) (by omega) (by omega) (by omega) (Or.inr (by omega)) heq.symm
  · obtain ⟨j,hj,heq⟩ := List.mem_map.mp hb'
    have hj' := List.mem_range.mp hj
    exfalso
    by_cases ha' : 1≤a0
    · exact hL 1 (b0-1) a0 (b0+j+1) ha' (by omega) (by omega) (by omega) (Or.inr (by omega)) heq.symm
    · have hzero : a0=0 := by omega
      subst a0
      have hshift := shift 1 (b0-1) 0 (b0+j+1) heq.symm
      have he : f (0+1,b0)=f (0,b0+(j+2)) := by
        rw [show 0+1=1 by omega, show b0+(j+2)=b0+j+1+1 by omega]
        rw [show b0-1+1=b0 by omega] at hshift
        exact hshift
      have hi := (hrel 1 (j+2) (by omega) (by omega) (by omega) (by omega) he).1
      omega

-- The cyclic height is linear until the first wrap.  If a >= lambda is
-- permitted at block b, even the next block lies before that wrap.
theorem prewrap {g l b m r : Nat} (hl : 0<l) (hr : 0<r) (hr' : r≤l)
    (hg : g=l*m+r) (h : b<m) : l*(b+1)<g := by
  have hmul := Nat.mul_le_mul_left l (show b+1≤m by omega)
  omega

theorem height_from_first_wrap (a b m r l : Nat)
    (hr : r≤l) (ha : l≤a) (h : m≤b → a<r) : b<m := by
  by_cases hh : b<m
  · exact hh
  · have := h (by omega)
    omega

theorem shifted_rectangle (P Q l b g S T : Int)
    (hP : 0≤P) (hQ : 0≤Q) (hb : 0≤b) (hdom : Q≤P*l)
    (hs : S≤P*(g-l*b)-1) (ht : T≤Q*(b+1)-1) :
    S+T≤g*P+Q-2 := by
  have hh := Int.mul_nonneg (show 0≤P*l-Q by omega) hb
  simp only [Int.mul_sub, Int.mul_add, Int.mul_one, Int.sub_mul, Int.mul_assoc] at hh hs ht
  rw [Int.mul_comm g P]
  omega

theorem exact_surplus (P Q g a b e f : Int) :
    P*a+Q*b+e+f-(g*P+Q-2) =
      Q*(a+b-g+1)-(P-Q)*(g-1-a)-(P-1-e)-(Q-1-f) := by
  simp only [Int.mul_add, Int.mul_sub, Int.mul_one, Int.sub_mul, Int.one_mul]
  rw [Int.mul_comm g P]
  omega

theorem exceptional_surplus (P Q g a M du dv D : Int)
    (hPQ : Q≤P) (hM : M≤g-1-a) (hu : 1≤du) (hv : 1≤dv)
    (hD : D=Q-(P-Q)*(g-1-a)-du-dv) : D≤Q-2-(P-Q)*M := by
  have hh := Int.mul_le_mul_of_nonneg_left (show M≤g-1-a by omega) (show 0≤P-Q by omega)
  omega

theorem tight_surplus (P Q g a M du dv D : Int)
    (hPQ : Q≤P) (hM : M≤g-1-a) (hu : 1≤du) (hv : 1≤dv)
    (hD : D=Q-(P-Q)*(g-1-a)-du-dv)
    (heq : D=Q-2-(P-Q)*M) : du=1 ∧ dv=1 := by
  have hh := Int.mul_le_mul_of_nonneg_left (show M≤g-1-a by omega) (show 0≤P-Q by omega)
  omega

theorem small_blocker_surplus (P Q g a l c du dv D : Int)
    (hPQ : Q≤P) (hQ : 2≤Q) (ha : a<l) (hc : 0≤c) (hc' : c≤1)
    (hu : 0≤du) (hv : 0≤dv) (htrim : c=1 → 2≤du+dv)
    (hD : D=Q*(c+1)-(P-Q)*(g-1-a)-du-dv) :
    D≤2*Q-2-(P-Q)*(g-l) := by
  have hh := Int.mul_le_mul_of_nonneg_left (show g-l≤g-1-a by omega) (show 0≤P-Q by omega)
  by_cases h : c=1
  · have ht := htrim h
    subst c
    rw [show (1:Int)+1=2 by decide, Int.mul_comm Q 2] at hD
    omega
  · have hz : c=0 := by omega
    subst c
    simp at hD
    omega

theorem interval_shift_count (g b w : Int)
    (hb : 2≤b) (hb' : b≤g-2) (hw : 2≤w) (hw' : w≤g-2) :
    max 0 (b-w)+max 0 (b-(g-w))≤b-2 := by
  omega

end PhaseRectangle3

#print axioms PhaseRectangle3.saturated_swap
#print axioms PhaseRectangle3.prewrap
#print axioms PhaseRectangle3.height_from_first_wrap
#print axioms PhaseRectangle3.shifted_rectangle
#print axioms PhaseRectangle3.exact_surplus
#print axioms PhaseRectangle3.exceptional_surplus
#print axioms PhaseRectangle3.tight_surplus
#print axioms PhaseRectangle3.small_blocker_surplus
#print axioms PhaseRectangle3.interval_shift_count
