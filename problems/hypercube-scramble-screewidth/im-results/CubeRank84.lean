import Std

namespace CubeRank84

def flip (x : Nat -> Bool) (i : Nat) : Nat -> Bool :=
  fun j => if j = i then !(x j) else x j

def bitSign (b : Bool) : Int := if b then -1 else 1

def prefixSign (x : Nat -> Bool) : Nat -> Int
  | 0 => 1
  | k+1 => prefixSign x k * bitSign (x k)

theorem bitSign_not (b : Bool) : bitSign (!b) = -bitSign b := by
  cases b <;> decide

theorem prefixSign_flip (x : Nat -> Bool) (i k : Nat) :
    prefixSign (flip x i) k = if i < k then -prefixSign x k else prefixSign x k := by
  induction k with
  | zero => simp [prefixSign]
  | succ k ih =>
    by_cases h : i < k
    · have h' : i < k+1 := by omega
      have hk : k ≠ i := by omega
      simp [prefixSign, ih, h, h', flip, hk, Int.neg_mul]
    · by_cases hi : k = i
      · have h' : i < k+1 := by omega
        have hpre : prefixSign (flip x i) k = prefixSign x k := by simpa [h] using ih
        rw [prefixSign, prefixSign, hpre, ite_eq_left h']
        simp [flip, hi, bitSign_not, Int.mul_neg]
      · have h' : ¬ i < k+1 := by omega
        simp [prefixSign, ih, h, h', flip, hi]

theorem flip_comm (x : Nat -> Bool) (i j : Nat) :
    flip (flip x i) j = flip (flip x j) i := by
  funext k
  by_cases hij : i = j
  · subst j; rfl
  · by_cases hi : k = i
    · subst k; simp [flip, hij]
    · by_cases hj : k = j
      · subst k; simp [flip, Ne.symm hij]
      · simp [flip, hi, hj]

theorem flip_invol (x : Nat -> Bool) (i : Nat) : flip (flip x i) i = x := by
  funext k
  by_cases h : k = i <;> simp [flip, h]

theorem square_sign_cancel (x : Nat -> Bool) (i j : Nat) (h : i ≠ j) :
    prefixSign x i * prefixSign (flip x i) j +
      prefixSign x j * prefixSign (flip x j) i = 0 := by
  by_cases hij : i < j
  · have hji : ¬ j < i := by omega
    simp [prefixSign_flip, hij, hji]
    grind
  · have hji : j < i := by omega
    simp [prefixSign_flip, hij, hji]
    grind

theorem prefixSign_square (x : Nat -> Bool) (i : Nat) :
    prefixSign x i * prefixSign x i = 1 := by
  induction i with
  | zero => simp [prefixSign]
  | succ k ih =>
    simp only [prefixSign]
    have hb : bitSign (x k) * bitSign (x k) = 1 := by
      cases h : x k <;> decide
    grind

def sqSum : List Int -> Int
  | [] => 0
  | x::xs => x*x + sqSum xs

def diffSqSum (x : Int) : List Int -> Int
  | [] => 0
  | y::ys => (x-y)*(x-y) + diffSqSum x ys

theorem diff_nonneg (x : Int) (xs : List Int) : 0 ≤ diffSqSum x xs := by
  induction xs with
  | nil => simp [diffSqSum]
  | cons y ys ih =>
    have h : 0 ≤ (x-y)*(x-y) := by simpa [Int.pow_succ] using Int.sq_nonneg (x-y)
    simp only [diffSqSum]
    omega

theorem diff_expansion (x : Int) (xs : List Int) :
    diffSqSum x xs = (xs.length : Int)*x*x - 2*x*xs.sum + sqSum xs := by
  induction xs with
  | nil => simp [diffSqSum, sqSum]
  | cons y ys ih =>
    simp only [diffSqSum, sqSum, List.length_cons, Int.natCast_add, Int.cast_ofNat_Int,
      List.sum_cons, ih]
    grind

theorem list_cauchy (xs : List Int) : xs.sum*xs.sum ≤ (xs.length : Int)*sqSum xs := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have hd := diff_nonneg x xs
    rw [diff_expansion] at hd
    simp only [List.sum_cons, List.length_cons, Int.natCast_add, Int.cast_ofNat_Int, sqSum]
    grind

theorem two_flip_equal (x : Nat -> Bool) (i j k l : Nat)
    (hij : i ≠ j) (hkl : k ≠ l)
    (h : flip (flip x i) j = flip (flip x k) l) :
    (i = k ∧ j = l) ∨ (i = l ∧ j = k) := by
  have hi : i = k ∨ i = l := by
    by_cases hik : i = k
    · exact Or.inl hik
    · by_cases hil : i = l
      · exact Or.inr hil
      · have he := congrFun h i
        simp [flip, hij, hik, hil] at he
  have hj : j = k ∨ j = l := by
    by_cases hjk : j = k
    · exact Or.inl hjk
    · by_cases hjl : j = l
      · exact Or.inr hjl
      · have he := congrFun h j
        simp [flip, Ne.symm hij, hjk, hjl] at he
  omega

-- All other coordinate directions, with the matched direction separate.
def pairTotals (xs : List (Int × Int)) : List Int := xs.map (fun p => p.1 + p.2)
def pairSqSum : List (Int × Int) -> Int
  | [] => 0
  | p::ps => p.1*p.1 + p.2*p.2 + pairSqSum ps

def pairCross : List (Int × Int) -> Int
  | [] => 0
  | p::ps => p.1*p.2 + pairCross ps

theorem pair_square_expansion (xs : List (Int × Int)) :
    sqSum (pairTotals xs) = pairSqSum xs + 2*pairCross xs := by
  induction xs with
  | nil => rfl
  | cons p ps ih =>
    simp only [pairTotals, List.map_cons, sqSum, pairSqSum, pairCross] at *
    grind

def localTerms (a : Int) (xs : List (Int × Int)) : List Int := a::a::pairTotals xs

theorem local_energy_identity (a : Int) (xs : List (Int × Int)) :
    sqSum (localTerms a xs) = 2*a*a + pairSqSum xs + 2*pairCross xs := by
  simp only [localTerms, sqSum, pair_square_expansion]
  grind

theorem weighted_local_cauchy (a M n : Int) (xs : List (Int × Int))
    (ha : 0 ≤ a) (hlen : (xs.length : Int)+2 = n+1)
    (hs : (localTerms a xs).sum = 2*M) :
    a*4*M*M ≤ (n+1)*(a*(2*a*a + pairSqSum xs + 2*pairCross xs)) := by
  have hc := list_cauchy (localTerms a xs)
  have hl : ((localTerms a xs).length : Int) = n+1 := by
    simp [localTerms, pairTotals]
    omega
  rw [hs, hl, local_energy_identity] at hc
  have hm := Int.mul_le_mul_of_nonneg_left hc ha
  grind

structure EdgeProfile where
  weight : Int
  other : List (Int × Int)

def edgeEnergy (e : EdgeProfile) : Int :=
  e.weight*(2*e.weight*e.weight + pairSqSum e.other + 2*pairCross e.other)

def edgeWeight (es : List EdgeProfile) : Int := (es.map (·.weight)).sum

def totalEnergy (es : List EdgeProfile) : Int := (es.map edgeEnergy).sum

theorem weighted_local_sum (es : List EdgeProfile) (M n : Int)
    (h : ∀ e ∈ es, 0 ≤ e.weight ∧ (e.other.length : Int)+2 = n+1 ∧
      (localTerms e.weight e.other).sum = 2*M) :
    4*M*M*edgeWeight es ≤ (n+1)*totalEnergy es := by
  induction es with
  | nil => simp [edgeWeight,totalEnergy]
  | cons e es ih =>
    have he := h e (by simp)
    have hi := ih (fun f hf => h f (by simp [hf]))
    have hl := weighted_local_cauchy e.weight M n e.other he.1 he.2.1 he.2.2
    simp only [edgeWeight,totalEnergy,List.map_cons,List.sum_cons,edgeEnergy] at *
    grind

structure SquareData where
  a : Int
  b : Int
  c : Int
  d : Int

def squareProd (s : SquareData) : Int := s.a*s.d

def squareEnergy (s : SquareData) : Int :=
  s.a*s.b*s.c + s.b*s.a*s.d + s.c*s.a*s.d + s.d*s.b*s.c

theorem rank_one_rectangle (u v w z : Int) : (u*w)*(v*z) = (u*z)*(v*w) := by grind

theorem square_energy_identity (s : SquareData) (h : s.a*s.d = s.b*s.c) :
    squareEnergy s = squareProd s*(s.a+s.b+s.c+s.d) := by
  simp only [squareEnergy,squareProd]
  grind

theorem square_energy_bound (s : SquareData) (M : Int)
    (h : s.a*s.d = s.b*s.c) (ha : 0 ≤ s.a) (hd : 0 ≤ s.d)
    (h1 : s.a+s.b ≤ M) (h2 : s.c+s.d ≤ M) :
    squareEnergy s ≤ 2*M*squareProd s := by
  have hp : 0 ≤ squareProd s := Int.mul_nonneg ha hd
  have hs : s.a+s.b+s.c+s.d ≤ 2*M := by omega
  rw [square_energy_identity s h]
  have hm := Int.mul_le_mul_of_nonneg_left hs hp
  grind

def totalSquareProd (ss : List SquareData) : Int := (ss.map squareProd).sum

def totalSquareEnergy (ss : List SquareData) : Int := (ss.map squareEnergy).sum

theorem square_energy_sum (ss : List SquareData) (M : Int)
    (h : ∀ s ∈ ss, s.a*s.d = s.b*s.c ∧ 0 ≤ s.a ∧ 0 ≤ s.d ∧
      s.a+s.b ≤ M ∧ s.c+s.d ≤ M) :
    totalSquareEnergy ss ≤ 2*M*totalSquareProd ss := by
  induction ss with
  | nil => simp [totalSquareEnergy,totalSquareProd]
  | cons s ss ih =>
    have hs := h s (by simp)
    have hi := ih (fun t ht => h t (by simp [ht]))
    have hb := square_energy_bound s M hs.1 hs.2.1 hs.2.2.1 hs.2.2.2.1 hs.2.2.2.2
    simp only [totalSquareEnergy,totalSquareProd,List.map_cons,List.sum_cons] at *
    grind

-- Homogeneous scalar reduction of the doubly stochastic trace argument.
theorem deficit_bound (n k M s p l : Int) (hn : 0 ≤ n) (hM : 0 < M)
    (hlocal : 4*k*M*M*M ≤ (n+1)*(2*M*s + 2*l))
    (hsquares : l ≤ 2*M*p) :
    2*k*M*M ≤ (n+1)*(s+2*p) := by
  have h1 : 2*M*s+2*l ≤ 2*M*s+4*M*p := by
    calc
      _ ≤ 2*M*s+2*(2*M*p) := by omega
      _ = _ := by grind
  have h2 := Int.mul_le_mul_of_nonneg_left h1 (show 0 ≤ n+1 by omega)
  have h3 : 2*M*(2*k*M*M) ≤ 2*M*((n+1)*(s+2*p)) := by grind
  exact Int.le_of_mul_le_mul_left h3 (by omega)

theorem rank_trace_bound (n k M r s p t : Int) (hn : 0 < n)
    (hk : 0 < k) (hM : 0 < M) (hr : 0 ≤ r) (hp : 0 ≤ p)
    (hdef : 2*k*M*M ≤ (n+1)*(s+2*p))
    (htrace : t = 2*k*M*M-s-4*p)
    (hcs : k*k*M*M ≤ r*t) :
    k*(n+1) ≤ 2*n*r := by
  have h1 : (n+1)*t ≤ 2*n*k*M*M := by
    have hpos := Int.mul_nonneg (show 0 ≤ n+1 by omega) hp
    have heq : (n+1)*t + (n+1)*(s+2*p) + 2*((n+1)*p) =
        2*n*k*M*M+2*k*M*M := by rw [htrace]; grind
    omega
  have h2 := Int.mul_le_mul_of_nonneg_left h1 hr
  have h3 := Int.mul_le_mul_of_nonneg_left hcs (show 0 ≤ n+1 by omega)
  have hc : (k*M*M)*(k*(n+1)) ≤ (k*M*M)*(2*n*r) := by grind
  exact Int.le_of_mul_le_mul_left hc (Int.mul_pos (Int.mul_pos hk hM) hM)

end CubeRank84

#print axioms CubeRank84.prefixSign_flip
#print axioms CubeRank84.square_sign_cancel
#print axioms CubeRank84.prefixSign_square
#print axioms CubeRank84.two_flip_equal
#print axioms CubeRank84.list_cauchy
#print axioms CubeRank84.local_energy_identity
#print axioms CubeRank84.weighted_local_cauchy
#print axioms CubeRank84.weighted_local_sum
#print axioms CubeRank84.rank_one_rectangle
#print axioms CubeRank84.square_energy_identity
#print axioms CubeRank84.square_energy_sum
#print axioms CubeRank84.deficit_bound
#print axioms CubeRank84.rank_trace_bound
