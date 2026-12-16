import Std

namespace LowFiberAgent17

def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n + n

theorem tri_twice (n : Nat) : 2 * tri n = n * (n-1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    cases n with
    | zero => rfl
    | succ m =>
      simp only [tri, Nat.succ_sub_one] at ih ⊢
      rw [Nat.mul_add, ih]
      try simp only [Nat.succ_eq_add_one, Nat.add_sub_cancel] at *
      simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one] at *
      omega

def edges : List Nat → List (Nat × Nat)
  | [] => []
  | i::is => (is.map fun j => (i,j+1)) ++ edges is

theorem edges_length (ds : List Nat) : (edges ds).length = tri ds.length := by
  induction ds with
  | nil => rfl
  | cons i is ih => simp [edges, tri, ih, Nat.add_comm]

theorem edges_mem {ds : List Nat} {e : Nat × Nat} (h : e ∈ edges ds) :
    ∃ i j, i ∈ ds ∧ j ∈ ds ∧ e = (i,j+1) := by
  induction ds with
  | nil => simp [edges] at h
  | cons x xs ih =>
    simp only [edges, List.mem_append, List.mem_map] at h
    rcases h with ⟨j,hj,he⟩ | he
    · exact ⟨x,j,by simp,by simp [hj],he.symm⟩
    · obtain ⟨i,j,hi,hj,he⟩ := ih he
      exact ⟨i,j,by simp [hi],by simp [hj],he⟩

theorem edges_increasing {ds : List Nat} (hs : ds.Pairwise (· < ·))
    {e : Nat × Nat} (he : e ∈ edges ds) : e.1 + 1 < e.2 := by
  induction ds with
  | nil => simp [edges] at he
  | cons x xs ih =>
    rw [List.pairwise_cons] at hs
    simp only [edges, List.mem_append, List.mem_map] at he
    rcases he with ⟨j,hj,rfl⟩ | he
    · have h := hs.1 j hj
      simp; omega
    · exact ih hs.2 he

theorem edges_nodup {ds : List Nat} (hs : ds.Nodup) : (edges ds).Nodup := by
  induction ds with
  | nil => simp [edges]
  | cons x xs ih =>
    rw [List.nodup_cons] at hs
    rw [edges, List.nodup_append]
    refine ⟨?_,ih hs.2,?_⟩
    · change List.Pairwise (· ≠ ·) _
      rw [List.pairwise_map]
      apply hs.2.imp
      intro a b hab he
      apply hab
      have hh := congrArg Prod.snd he
      simp at hh
      omega
    · intro a ha b hb he
      obtain ⟨j,hj,rfl⟩ := List.mem_map.mp ha
      obtain ⟨i,k,hi,hk,rfl⟩ := edges_mem hb
      have hh := congrArg Prod.fst he
      simp at hh
      exact hs.1 (hh ▸ hi)

def allPairs (n : Nat) : List (Nat × Nat) :=
  (List.range n).flatMap fun i => (List.range n).map fun j => (i,j)

def scored (a : Nat → Nat) (e : Nat × Nat) : Bool :=
  decide (e.1+1 < e.2 ∧
    ((a (e.1+1) < a e.1 ∧ a e.2 < a e.1) ∨
     (a e.2 < a (e.2-1) ∧ a e.1 < a e.2)))

def qCount (n : Nat) (a : Nat → Nat) : Nat :=
  ((allPairs n).filter (scored a)).length

def descents (n : Nat) (a : Nat → Nat) : List Nat :=
  (List.range (n-1)).filter fun i => decide (a (i+1) < a i)

theorem descent_pairs_lower (n : Nat) (a : Nat → Nat)
    (hinj : ∀ i j, i < n → j < n → i ≠ j → a i ≠ a j) :
    tri (descents n a).length ≤ qCount n a := by
  let ds := descents n a
  have hsort : ds.Pairwise (· < ·) := List.pairwise_lt_range.filter _
  have hnd : ds.Nodup := hsort.imp (by intro i j h; omega)
  have hmem : ∀ i, i ∈ ds → i+1 < n ∧ a (i+1) < a i := by
    intro i hi
    have hh := List.mem_filter.mp hi
    have h := List.mem_range.mp hh.1
    have h' := of_decide_eq_true hh.2
    exact ⟨by omega,h'⟩
  have hsubset : edges ds ⊆ (allPairs n).filter (scored a) := by
    intro e he
    have hord := edges_increasing hsort he
    obtain ⟨i,j,hi,hj,rfl⟩ := edges_mem he
    have hi' := hmem i hi
    have hj' := hmem j hj
    have hik : i < n := by omega
    have hne : a i ≠ a (j+1) := hinj i (j+1) hik hj'.1 (by simp at hord; omega)
    apply List.mem_filter.mpr
    constructor
    · apply List.mem_flatMap.mpr
      exact ⟨i,List.mem_range.mpr hik,List.mem_map.mpr ⟨j+1,List.mem_range.mpr hj'.1,rfl⟩⟩
    · apply decide_eq_true
      change i+1 < j+1 ∧ ((a (i+1) < a i ∧ a (j+1) < a i) ∨ (a (j+1) < a (j+1-1) ∧ a i < a (j+1)))
      constructor
      · exact hord
      · simp only [Nat.add_sub_cancel]
        by_cases h : a (j+1) < a i
        · exact Or.inl ⟨hi'.2,h⟩
        · exact Or.inr ⟨hj'.2,by omega⟩
  have h := (edges_nodup hnd).length_le_of_subset hsubset
  rw [edges_length] at h
  exact h

-- A threshold crossing produces a genuine descending edge, not just an inversion.
theorem threshold_cross (a : Nat → Nat) (v u m : Nat)
    (hstart : v < a u) (hend : a (u+m) ≤ v) :
    ∃ p, u ≤ p ∧ p < u+m ∧ v < a p ∧ a (p+1) ≤ v := by
  induction m generalizing u with
  | zero => simp at hend; omega
  | succ m ih =>
    by_cases h : a (u+1) ≤ v
    · exact ⟨u,by omega,by omega,hstart,h⟩
    · have hh : a ((u+1)+m) ≤ v := by
        rw [show (u+1)+m = u+(m+1) by omega]
        exact hend
      obtain ⟨p,h1,h2,h3,h4⟩ := ih (u+1) (by omega) hh
      exact ⟨p,by omega,by omega,h3,h4⟩

theorem prior_left_charge (a : Nat → Nat) (u j : Nat)
    (huj : u < j) (hbelow : a j < a u)
    (hnotbottom : a (j-1) ≤ a j) :
    ∃ p, u ≤ p ∧ p+1 < j ∧ a (p+1) < a p ∧ a j < a p := by
  have hh : a (u+(j-u)) ≤ a j := by rw [show u+(j-u)=j by omega]; omega
  obtain ⟨p,h1,h2,h3,h4⟩ := threshold_cross a (a j) u (j-u) hbelow hh
  have h2' : p < j := by omega
  have hp : p+1 < j := by
    by_cases h : p+1 < j
    · exact h
    · have he : p=j-1 := by omega
      rw [he] at h3
      omega
  exact ⟨p,h1,hp,by omega,h3⟩

-- An explicit finite descent cutoff from the analytic charging inequality.
theorem descent_cutoff (d c k : Nat) (h : tri d ≤ k + c*(d+1)) :
    d < 4*(c+k+1) := by
  by_cases hn : d < 4*(c+k+1)
  · exact hn
  · exfalso
    have hd : 4*(c+k+1) ≤ d := by omega
    have hd2 : 2 ≤ d := by omega
    have hbig : 2*(c+k+1) ≤ d-1 := by omega
    have hm := Nat.mul_le_mul_right d hbig
    have htw := tri_twice d
    have hp : 2 * tri d ≤ 2*(k+c*(d+1)) := Nat.mul_le_mul_left 2 h
    -- A stronger coefficient suffices for a contradiction, including c=0.
    have hc : 2*(c+k+1)*d ≤ 2*tri d := by
      rw [htw, Nat.mul_comm d (d-1)]
      exact hm
    have h0 : c*(d+1) = c*d+c := Nat.mul_add c d 1 |>.trans (by simp)
    have h1 : 2*(c+k+1)*d = 2*c*d + 2*k*d + 2*d := by
      simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one]
    have hk : k ≤ k*d := by
      have := Nat.mul_le_mul_left k (show 1 ≤ d by omega)
      simpa using this
    have hcd : c ≤ d/4 := by omega
    rw [h0] at hp
    rw [h1] at hc
    simp only [Nat.mul_add, Nat.mul_assoc] at hp hc
    omega

-- If positive integer contributions sum to one there is exactly one.
theorem unique_unit_sum (xs : List Nat) (hp : ∀ x ∈ xs, 0 < x)
    (hs : xs.sum = 1) : xs = [1] := by
  cases xs with
  | nil => simp at hs
  | cons x xs =>
    have hx := hp x (by simp)
    simp at hs
    cases xs with
    | nil => simp at hs; simp [hs]
    | cons y ys =>
      have hy := hp y (by simp)
      simp at hs
      omega

#print axioms tri_twice
#print axioms edges_length
#print axioms edges_nodup
#print axioms descent_pairs_lower
#print axioms threshold_cross
#print axioms prior_left_charge
#print axioms descent_cutoff
#print axioms unique_unit_sum
end LowFiberAgent17
