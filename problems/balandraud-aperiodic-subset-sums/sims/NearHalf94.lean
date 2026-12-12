import Reserve94

namespace NearHalf94
open Reserve94

-- The literal original's support is represented by a genuine finite set,
-- not a count of sums with multiplicity.
theorem eraseDups_nodup {α : Type} [BEq α] [LawfulBEq α] (l : List α) :
    l.eraseDups.Nodup := by
  cases l with
  | nil => simp
  | cons a xs =>
    rw [List.eraseDups_cons, List.nodup_cons]
    constructor
    · simp [List.mem_filter]
    · exact eraseDups_nodup (xs.filter fun b => !(b == a))
termination_by l.length
decreasing_by simpa using Nat.lt_succ_of_le (List.length_filter_le _ _)

theorem subsetSums_nodup {α : Type} [Add α] [Zero α] [BEq α] [LawfulBEq α]
    (S : List α) : (subsetSums S).Nodup :=
  eraseDups_nodup (rawSums S)

theorem exact_support_cardinality {α : Type} [Add α] [Zero α] [BEq α] [LawfulBEq α]
    (S B : List α) (hB : B.Nodup)
    (hmem : ∀ x : α, x ∈ B ↔ ∃ T : List α, T.Sublist S ∧ T.sum = x) :
    B.length = (subsetSums S).length := by
  have h1 : B ⊆ subsetSums S := fun x hx => (mem_subsetSums x S).2 ((hmem x).1 hx)
  have h2 : subsetSums S ⊆ B := fun x hx => (hmem x).2 ((mem_subsetSums x S).1 hx)
  exact Nat.le_antisymm (hB.length_le_of_subset h1) ((subsetSums_nodup S).length_le_of_subset h2)

-- Lemma used after rectification. For a descending list of distinct
-- positive integers, adjoining its largest element creates at least
-- length+1 fresh sums above the prior total.
theorem sublist_sum_le (S T : List Int) (hp : ∀ x ∈ S, 0 ≤ x)
    (hsub : T.Sublist S) : T.sum ≤ S.sum := by
  induction hsub with
  | slnil => simp
  | cons a h ih =>
    have ha := hp a (by simp)
    have hb := ih (fun x hx => hp x (by simp [hx]))
    simp [List.sum_cons]
    omega
  | cons_cons a h ih =>
    have hb := ih (fun x hx => hp x (by simp [hx]))
    simp [List.sum_cons]
    omega

theorem omit_sum (S : List Int) (x : Int) (hx : x ∈ S) :
    ∃ T : List Int, T.Sublist S ∧ T.sum = S.sum-x := by
  induction S with
  | nil => simp at hx
  | cons a S ih =>
    rw [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact ⟨S, (List.Sublist.refl S).cons x, by simp; omega⟩
    · obtain ⟨T,ht,hs⟩ := ih hx
      exact ⟨a::T, ht.cons_cons a, by simp [hs]; omega⟩

theorem upper_sum_of_support (S : List Int) (hp : ∀ x ∈ S, 0 ≤ x)
    (x : Int) (hx : x ∈ subsetSums S) : x ≤ S.sum := by
  obtain ⟨T, ht, rfl⟩ := (mem_subsetSums x S).1 hx
  exact sublist_sum_le S T hp ht

def fresh (a : Int) (S : List Int) : List Int :=
  (a+S.sum) :: S.map (fun x => a+S.sum-x)

theorem fresh_length (a : Int) (S : List Int) :
    (fresh a S).length = S.length+1 := by simp [fresh]

theorem fresh_nodup (a : Int) (S : List Int) (hn : S.Nodup)
    (hp : ∀ x ∈ S, 0 < x) : (fresh a S).Nodup := by
  rw [fresh, List.nodup_cons]
  constructor
  · intro hm
    obtain ⟨x,hx,he⟩ := List.mem_map.mp hm
    have := hp x hx
    omega
  · change (S.map (fun x => a+S.sum-x)).Pairwise (· ≠ ·)
    rw [List.pairwise_map]
    exact hn.imp (by intro x y h he; apply h; omega)

theorem fresh_above (a : Int) (S : List Int) (ha : 0 < a)
    (hl : ∀ x ∈ S, x < a) (x : Int) (hx : x ∈ fresh a S) : S.sum < x := by
  rw [fresh,List.mem_cons] at hx
  rcases hx with rfl | hx
  · omega
  · obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
    have := hl y hy
    omega

theorem fresh_in_support (a : Int) (S : List Int) : fresh a S ⊆ subsetSums (a::S) := by
  intro x hx
  rw [fresh,List.mem_cons] at hx
  apply (mem_subsetSums x (a::S)).2
  rcases hx with rfl | hx
  · exact ⟨a::S, List.Sublist.refl _, by simp⟩
  · obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
    obtain ⟨T,ht,hs⟩ := omit_sum S y hy
    exact ⟨a::T, ht.cons_cons a, by simp [hs]; omega⟩

theorem append_fresh_bound (a : Int) (S : List Int) (ha : 0 < a)
    (hp : ∀ x ∈ S, 0 < x) (hl : ∀ x ∈ S, x < a) (hn : S.Nodup) :
    (subsetSums S).length + S.length+1 ≤ (subsetSums (a::S)).length := by
  let B := subsetSums S ++ fresh a S
  have hB : B.Nodup := by
    change (subsetSums S ++ fresh a S).Nodup
    rw [List.nodup_append]
    refine ⟨subsetSums_nodup S, fresh_nodup a S hn hp, ?_⟩
    intro x hx y hy he
    have h1 := upper_sum_of_support S (fun z hz => Int.le_of_lt (hp z hz)) x hx
    have h2 := fresh_above a S ha hl y hy
    omega
  have hs : B ⊆ subsetSums (a::S) := by
    intro x hx
    change x ∈ subsetSums S ++ fresh a S at hx
    rw [List.mem_append] at hx
    rcases hx with hx | hx
    · obtain ⟨T, ht, he⟩ := (mem_subsetSums x S).1 hx
      exact (mem_subsetSums x (a::S)).2 ⟨T,ht.cons a,he⟩
    · exact fresh_in_support a S hx
  have hh := hB.length_le_of_subset hs
  simp [B,fresh_length] at hh
  omega

def tri (n : Nat) : Nat := n*(n+1)/2

theorem tri_succ (n : Nat) : tri (n+1) = tri n+n+1 := by
  unfold tri
  have he : (n+1)*(n+1+1) = n*(n+1)+2*(n+1) := by grind
  rw [he]
  omega

theorem positive_distinct_triangle (S : List Int) (hp : ∀ x ∈ S, 0 < x)
    (hs : S.Pairwise (fun x y => y < x)) :
    tri S.length+1 ≤ (subsetSums S).length := by
  induction S with
  | nil => decide
  | cons a S ih =>
    have ha := hp a (by simp)
    have hp' : ∀ x ∈ S, 0 < x := fun x hx => hp x (by simp [hx])
    have hl := (List.pairwise_cons.mp hs).1
    have hs' := (List.pairwise_cons.mp hs).2
    have hn : S.Nodup := hs'.imp (by intro x y h he; omega)
    have h1 := ih hp' hs'
    have h2 := append_fresh_bound a S ha hp' hl hn
    simp only [List.length_cons,tri_succ]
    omega

-- Scalar coverage for the smaller-prime near-half method.
-- h>=101, h/3<m<=h, 100c>=90m-21h. Convex-square correction
-- and a secant bound on the concave quadratic prove the dense-coset lift.
theorem cap_same_small (h m c : Int) (hh : 101 ≤ h)
    (hm0 : h ≤ 3*m) (hm1 : m ≤ h) (hc : 90*m-21*h ≤ 100*c) :
    m*m+2*m+4 < 4*h+c*c+2*h*c := by
  have hm : 0 ≤ m := by omega
  have hc0 : 0 ≤ c := by omega
  have hu : 0 ≤ 90*m-21*h := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hc (show 0 ≤ 100*c by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hc hu
  have he : (90*m-21*h)*(90*m-21*h) = 8100*(m*m)-3780*(m*h)+441*(h*h) := by grind
  have he1 : (100*c)*(100*c) = 10000*(c*c) := by grind
  rw [he] at h2
  rw [he1] at h1
  have hec : (90*m-21*h)*(100*c) = (100*c)*(90*m-21*h) := by grind
  rw [hec] at h1
  have h3 := Int.mul_le_mul_of_nonneg_right hc (show 0 ≤ h by omega)
  have h4 := Int.mul_le_mul_of_nonneg_right hm1 hm
  have h5 := Int.mul_le_mul_of_nonneg_right hm0 (show 0 ≤ h by omega)
  have he3 : (100*c)*h=100*(h*c) := by grind
  have he4 : (90*m-21*h)*h=90*(m*h)-21*(h*h) := by grind
  have he5 : (3*m)*h=3*(m*h) := by grind
  have hcomm : h*m=m*h := by grind
  rw [he3,he4] at h3
  rw [hcomm] at h4
  rw [he5] at h5
  have hp := Int.mul_pos (show 0 < h by omega) (show 0 < h by omega)
  have hsq := Int.mul_le_mul_of_nonneg_right hh (show 0 ≤ h by omega)
  rw [show 2*h*c=2*(h*c) by grind]
  omega

theorem cap_same_large (h m c : Int) (hh : 101 ≤ h) (hm : h ≤ m)
    (hc : 100*m-41*h ≤ 100*c) : m*m+2*m+4 < 4*h+c*c+2*h*c := by
  have hm0 : 0 ≤ m := by omega
  have hu : 0 ≤ 100*m-41*h := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hc (show 0 ≤ 100*c by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hc hu
  have he : (100*m-41*h)*(100*m-41*h) = 10000*(m*m)-8200*(m*h)+1681*(h*h) := by grind
  have he1 : (100*c)*(100*c) = 10000*(c*c) := by grind
  rw [he] at h2
  rw [he1] at h1
  have hec : (100*m-41*h)*(100*c) = (100*c)*(100*m-41*h) := by grind
  rw [hec] at h1
  have h3 := Int.mul_le_mul_of_nonneg_right hc (show 0 ≤ h by omega)
  have he3 : (100*c)*h=100*(h*c) := by grind
  have he4 : (100*m-41*h)*h=100*(m*h)-41*(h*h) := by grind
  rw [he3,he4] at h3
  have h4 := Int.mul_le_mul_of_nonneg_right hm (show 0 ≤ 11800*h-20000 by omega)
  have e4 : h*(11800*h-20000)=11800*(h*h)-20000*h := by grind
  have e5 : m*(11800*h-20000)=11800*(m*h)-20000*m := by grind
  rw [e4,e5] at h4
  have hp := Int.mul_pos (show 0 < h by omega) (show 0 < h by omega)
  rw [show 2*h*c=2*(h*c) by grind]
  omega

theorem cheap_coset (h m c : Int) (hh : 101 ≤ h) (hm : 0 ≤ m)
    (hc : 13*m ≤ 20*c) : m*m+2*m+4 < 4*h+3*c*c+2*h*c := by
  have hc0 : 0 ≤ c := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hc (show 0 ≤ 20*c by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hc (show 0 ≤ 13*m by omega)
  have e1 : (20*c)*(20*c) = 400*(c*c) := by grind
  have e2 : (13*m)*(13*m) = 169*(m*m) := by grind
  have e3 : (13*m)*(20*c)=(20*c)*(13*m) := by grind
  rw [e1,e3] at h1
  rw [e2] at h2
  have h3 := Int.mul_le_mul_of_nonneg_right hh hc0
  have e4 : 2*h*c=2*(h*c) := by grind
  have e5 : 3*c*c=3*(c*c) := by grind
  rw [e4,e5]
  have hm2 := Int.mul_nonneg hm hm
  omega

-- Integer geometry of the largest of five runs in the last endpoint.
theorem run_extract_tail (k n p h M : Int) (hk : 505 ≤ k) (hn : 0 ≤ n)
    (hN : k-2 ≤ 5*n) (hp : 101 ≤ p) (hH : p*h ≤ M) (hh : 0 ≤ h)
    (hM : M = k*k+k+1) : 4*h < n*n := by
  have h1 := Int.mul_le_mul_of_nonneg_right hN (show 0 ≤ 5*n by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hN (show 0 ≤ k-2 by omega)
  have e1 : (k-2)*(5*n)=(5*n)*(k-2) := by grind
  have e2 : (5*n)*(5*n)=25*(n*n) := by grind
  have e3 : (k-2)*(k-2)=k*k-4*k+4 := by grind
  rw [e1,e2] at h1
  rw [e3] at h2
  have h3 := Int.mul_le_mul_of_nonneg_right hp hh
  have h4 := Int.mul_le_mul_of_nonneg_right hk (show 0 ≤ k by omega)
  omega

-- Two pairs of reflected runs: either 5x5 boxes, or use 8x5 boxes
-- and a (not necessarily even) multiplier, since the unique fixed
-- run is the one centered at zero. Lengths sum to at most k.
theorem rectify_balanced (M l q : Int) (_hM : 0 < M) (hl : 0 ≤ l)
    (hL : 250*l ≤ M) (hq : q ≤ 25) : 10*q*l ≤ M := by
  have h := Int.mul_le_mul_of_nonneg_right hq hl
  have e : 10*q*l=10*(q*l) := by grind
  rw [e]
  omega

theorem rectify_skew (k M l1 l2 q : Int) (hk : 163 ≤ k) (hM : k*k ≤ M)
    (h1 : 0 ≤ l1) (h2 : 0 ≤ l2) (hs : l1+l2 ≤ k)
    (hl : M < 250*l1) (hq : q ≤ 40) :
    4*q*l1 ≤ M ∧ 10*q*l2 ≤ M ∧ 4*q*k < M := by
  have hA := Int.mul_le_mul_of_nonneg_right hq h1
  have hB := Int.mul_le_mul_of_nonneg_right hq h2
  have hC := Int.mul_le_mul_of_nonneg_right hq (show 0 ≤ k by omega)
  have hD := Int.mul_le_mul_of_nonneg_right hk (show 0 ≤ k by omega)
  have e1 : 4*q*l1=4*(q*l1) := by grind
  have e2 : 10*q*l2=10*(q*l2) := by grind
  have e3 : 4*q*k=4*(q*k) := by grind
  rw [e1,e2,e3]
  omega

theorem rectify_single_pair (k M l q : Int) (hk : 101 ≤ k)
    (hM : k*k ≤ M) (hl : 0 ≤ l) (hlen : l ≤ k) (hq : q ≤ 5) :
    20*q*l < M := by
  have h := Int.mul_le_mul_of_nonneg_right hq hl
  have h2 := Int.mul_le_mul_of_nonneg_right hk (show 0 ≤ k by omega)
  have e : 20*q*l=20*(q*l) := by grind
  rw [e]
  omega

#print axioms eraseDups_nodup
#print axioms subsetSums_nodup
#print axioms exact_support_cardinality
#print axioms sublist_sum_le
#print axioms omit_sum
#print axioms upper_sum_of_support
#print axioms fresh_length
#print axioms fresh_nodup
#print axioms fresh_above
#print axioms fresh_in_support
#print axioms append_fresh_bound
#print axioms tri_succ
#print axioms positive_distinct_triangle
#print axioms cap_same_small
#print axioms cap_same_large
#print axioms cheap_coset
#print axioms run_extract_tail
#print axioms rectify_balanced
#print axioms rectify_skew
#print axioms rectify_single_pair
end NearHalf94
