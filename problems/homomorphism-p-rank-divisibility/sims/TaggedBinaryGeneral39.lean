import Std

namespace TaggedBinaryGeneral39

def xorSum : List Bool → Bool
  | [] => false
  | b :: bs => b ^^ xorSum bs

def bits : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (bits n).map (false :: ·) ++ (bits n).map (true :: ·)

def monomial : List Bool → List Bool → Bool
  | [], _ => true
  | _ :: _, [] => false
  | b :: bs, a :: as => (!b || a) && monomial bs as

theorem xorSum_append (xs ys : List Bool) :
    xorSum (xs ++ ys) = (xorSum xs ^^ xorSum ys) := by
  induction xs with
  | nil => simp [xorSum]
  | cons b bs ih =>
    simp only [List.cons_append, xorSum, ih]
    cases b <;> cases xorSum bs <;> cases xorSum ys <;> rfl

theorem xorSum_const_false (xs : List α) :
    xorSum (xs.map (fun _ => false)) = false := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [xorSum, ih]

theorem monomial_parity (mask : List Bool) :
    xorSum ((bits mask.length).map (monomial mask)) = mask.all id := by
  induction mask with
  | nil => rfl
  | cons b bs ih =>
    rw [List.length_cons, bits, List.map_append, xorSum_append]
    cases b
    · simp [List.map_map, monomial, Function.comp_def]
    · simp [List.map_map, monomial, Function.comp_def, xorSum_const_false, ih]

-- If the Boolean monomial omits any variable, its full-cube sum vanishes.
theorem omitted_variable_parity (mask : List Bool) (h : false ∈ mask) :
    xorSum ((bits mask.length).map (monomial mask)) = false := by
  rw [monomial_parity]
  induction mask with
  | nil => simp at h
  | cons b bs ih =>
    simp only [List.mem_cons] at h
    rcases h with rfl | h
    · rfl
    · cases b <;> simp [ih h]

-- Q=2^h+d-h-1, h=d-j+1, in the cyclic radical bound.
theorem cyclic_core_budget (d e a u h p D : Nat)
    (he : e≤d) (hs : e=a+u) (hu : h≤u)
    (hp : 1≤p) (hh : h≤d)
    (hD : D+h+1 ≤ a+p+u) :
    D ≤ p+d-h-1 := by omega

theorem small_core_budget (d u h p D : Nat)
    (hh : 1≤h) (hd : h≤d) (hu : u<h)
    (hD : D≤d-u+p-1) (hm : d-u+p ≤ 2*p+d-h+1)
    (hp : 1≤p) (hstrong : d-u+p≤2*p+d-h) :
    D≤2*p+d-h-1 := by omega

-- A pair of independent rank-two linear relations has kernel cost at least n.
theorem bad_linear_pair (m K U V : Nat)
    (hU : 3*m≤U) (hV : m≤V) (hK : U+V≤K) : 4*m≤K := by omega

-- Common rank-one direction: any nonscalar projection is too expensive.
theorem rank_one_relation_budget (n Q D C : Nat)
    (hD : n+Q<D) (hC : D+C+3≤n+n/2)
    (hn : 2≤n/2) (hcost : n/2-2≤C) : False := by omega

-- Single rank-two relation, written n=8*m. Projection plus its injective
-- S-multiple already exceeds the entire extra kernel budget.
theorem rank_two_relation_budget (m Q D C U : Nat)
    (hm : 1≤m) (hD : 8*m+Q<D) (hC : D+C+2≤10*m)
    (hU : m-1≤U) (hproj : 2*U≤C) : False := by omega

-- For a fixed independent set of w-1 rows, the unrestricted final row has
-- 2^(w-1)*(2^t-1) choices; t>=1 gives an odd cofactor.
theorem free_row_count (w t : Nat) (hw : 1≤w) (ht : 1≤t) :
    ∃ a : Nat, 2^(w-1+t)-2^(w-1) = 2^(w-1)*(2*a+1) := by
  obtain ⟨k, rfl⟩ : ∃ k, t=k+1 := ⟨t-1, by omega⟩
  refine ⟨2^k-1, ?_⟩
  have hpos : 0<2^k := Nat.pow_pos (by decide)
  rw [Nat.pow_add]
  calc
    _ = 2^(w-1)*(2^(k+1)-1) := by rw [Nat.mul_sub_left_distrib, Nat.mul_one]
    _ = _ := by congr 1; simp only [Nat.pow_succ]; omega

-- The rank-two relation's exceptional case has two free rows, and its
-- odd-half coefficient is independent of the affine shifts.
theorem two_row_count (m : Nat) (hm : 2≤m) :
    ∃ a : Nat, (2^m-1)*(2^m-2) = 2*(2*a+1) := by
  obtain ⟨k, rfl⟩ : ∃ k, m=k+2 := ⟨m-2, by omega⟩
  have hp : 0<2^k := Nat.pow_pos (by decide)
  have h1 : 2^(k+2)-1 = 2*(2*2^k-1)+1 := by
    simp only [Nat.pow_succ]
    omega
  have h2 : 2^(k+2)-2 = 2*(2*(2^k-1)+1) := by
    simp only [Nat.pow_succ]
    omega
  rw [h1,h2]
  let b := 2*2^k-1
  let c := 2^k-1
  refine ⟨(2*b+1)*c+b, ?_⟩
  change (2*b+1)*(2*(2*c+1)) = _
  calc
    _ = 2*((2*b+1)*(2*c+1)) := by ac_rfl
    _ = _ := by
      rw [Nat.mul_add, Nat.mul_one]
      have h : (2*b+1)*(2*c) = 2*((2*b+1)*c) := by ac_rfl
      rw [h]
      congr 1
      omega

-- Summing the degree-two determinant over three Boolean parameters is even.
-- The preceding general monomial theorem handles each of its monomials.
example : xorSum ((bits 3).map (monomial [true,true,false]))=false := by decide

#print axioms monomial_parity
#print axioms omitted_variable_parity
#print axioms cyclic_core_budget
#print axioms small_core_budget
#print axioms bad_linear_pair
#print axioms rank_one_relation_budget
#print axioms rank_two_relation_budget
#print axioms free_row_count
#print axioms two_row_count
end TaggedBinaryGeneral39
