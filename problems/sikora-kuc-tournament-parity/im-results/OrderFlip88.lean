import Std
namespace OrderFlip88

-- The skew-kernel pair bound used in the row small-ball argument.
theorem skew_pair (a b t : Rat) (ha : -1 ≤ a) (ha' : a ≤ 1)
    (hb : -1 ≤ b) (hb' : b ≤ 1) (ht : -1 ≤ t) (ht' : t ≤ 1) :
    (a-b)*t ≤ 1-a*b := by
  by_cases hab : b ≤ a
  · have h1 := Rat.mul_nonneg (show 0 ≤ a-b by grind) (show 0 ≤ 1-t by grind)
    have h2 := Rat.mul_nonneg (show 0 ≤ 1-a by grind) (show 0 ≤ 1+b by grind)
    grind
  · have h1 := Rat.mul_nonneg (show 0 ≤ b-a by grind) (show 0 ≤ t+1 by grind)
    have h2 := Rat.mul_nonneg (show 0 ≤ 1-b by grind) (show 0 ≤ 1+a by grind)
    grind

theorem skew_pair_deficit (a b t : Rat) (ha : -1 ≤ a) (ha' : a ≤ 1)
    (hb : -1 ≤ b) (hb' : b ≤ 1) (ht : -1 ≤ t) (ht' : t ≤ 1) :
    (1-a*t)+(1-b*(-t)) ≥ 1+a*b := by
  have h := skew_pair a b t ha ha' hb hb' ht ht'
  grind

-- Literal parity of a list of edge incidences after reversing selected edges.
def parity (bs : List Bool) : Bool := bs.foldr Bool.xor false

theorem parity_flip (xs ys : List Bool) (h : xs.length = ys.length) :
    parity (List.zipWith Bool.xor xs ys) = (parity xs ^^ parity ys) := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all [parity]
  | cons x xs ih =>
    cases ys with
    | nil => simp at h
    | cons y ys =>
      have hh : xs.length = ys.length := by simpa using h
      simp only [parity, List.zipWith_cons_cons, List.foldr_cons] at *
      rw [ih ys hh]
      cases x <;> cases y <;> cases (List.foldr Bool.xor false xs) <;>
        cases (List.foldr Bool.xor false ys) <;> decide

def k (h : Nat) : Nat := if h % 2 = 0 then h else h+1

theorem central_even (h : Nat) : k h % 2 = 0 := by
  unfold k
  split <;> omega

theorem central_balance (h : Nat) : 2*k h+1 = 2*h+1 ∨ 2*k h = 2*h+2 := by
  unfold k
  split <;> omega

def parityWord (h : Nat) : List Bool := (List.range (2*h+1)).map (fun i => (i+h)%2 == 1)

theorem even_range_count (h a : Nat) :
    ((List.range (2*h)).map (fun i => (i+a)%2 == 1)).countP id = h := by
  induction h with
  | zero => rfl
  | succ h ih =>
    rw [show 2*(h+1) = (2*h+1)+1 by omega, List.range_succ, List.range_succ]
    simp only [List.map_append, List.map_cons, List.map_nil, List.countP_append,
      List.countP_cons, List.countP_nil, id_eq, beq_iff_eq]
    rw [ih]
    rcases Nat.mod_two_eq_zero_or_one a with ha | ha
    · have h1 : (2*h+a)%2 = 0 := by omega
      have h2 : (2*h+1+a)%2 = 1 := by omega
      simp [h1,h2]
    · have h1 : (2*h+a)%2 = 1 := by omega
      have h2 : (2*h+1+a)%2 = 0 := by omega
      simp [h1,h2]

theorem actual_central_word (h : Nat) : (parityWord h).countP id = k h := by
  unfold parityWord k
  rw [List.range_succ]
  simp only [List.map_append, List.map_cons, List.map_nil, List.countP_append,
    List.countP_cons, List.countP_nil, id_eq, beq_iff_eq]
  rw [even_range_count]
  rcases Nat.mod_two_eq_zero_or_one h with hh | hh
  · have h1 : (2*h+h)%2 = 0 := by omega
    simp [hh,h1]
  · have h1 : (2*h+h)%2 = 1 := by omega
    simp [hh,h1]


-- Binomial expansion by elementary symmetric coefficients, no library polynomial assumptions.
def coef : List Int → Nat → Int
  | [], j => if j = 0 then 1 else 0
  | _::xs, 0 => coef xs 0
  | x::xs, j+1 => coef xs (j+1) + x * coef xs j

def pairs : Nat → List Int
  | 0 => []
  | n+1 => 1::(-1)::pairs n

def binom : Nat → Nat → Int
  | 0, j => if j = 0 then 1 else 0
  | _+1, 0 => 1
  | n+1, j+1 => binom n (j+1) + binom n j

def sgn : Nat → Int
  | 0 => 1
  | j+1 => -(sgn j)

theorem pair_step (xs : List Int) (j : Nat) :
    coef (1::(-1)::xs) (j+2) = coef xs (j+2) - coef xs j := by
  simp [coef, Nat.add_assoc] <;> omega

theorem pair_zero (n : Nat) : coef (pairs n) 0 = 1 := by
  induction n with
  | zero => decide
  | succ n ih => simpa [pairs,coef] using ih

theorem pair_odd (n j : Nat) : coef (pairs n) (2*j+1) = 0 := by
  induction n generalizing j with
  | zero => simp [pairs, coef]
  | succ n ih =>
    cases j with
    | zero => have h := ih 0; simp [pairs,coef] at *; omega
    | succ j =>
      change coef (1::(-1)::pairs n) (2*(j+1)+1) = 0
      rw [show 2*(j+1)+1 = (2*j+1)+2 by omega, pair_step]
      rw [ih j]
      have h := ih (j+1)
      rw [show 2*(j+1)+1 = (2*j+1)+2 by omega] at h
      omega

theorem pair_even (n j : Nat) : coef (pairs n) (2*j) = sgn j * binom n j := by
  induction n generalizing j with
  | zero => cases j <;> simp [pairs,coef,binom,sgn] <;> omega
  | succ n ih =>
    cases j with
    | zero => simp [pair_zero,sgn,binom]
    | succ j =>
      change coef (1::(-1)::pairs n) (2*(j+1)) = sgn (j+1) * binom (n+1) (j+1)
      rw [show 2*(j+1) = 2*j+2 by omega, pair_step]
      have h1 := ih (j+1)
      rw [show 2*(j+1) = 2*j+2 by omega] at h1
      rw [h1, ih j]
      simp only [sgn,binom]
      grind

-- For a balanced word on 2h+1 positions, the unpaired sign does not change any even coefficient.
theorem central_fourier_numerator (n j : Nat) (s : Int) :
    coef (s::pairs n) (2*j) = sgn j * binom n j := by
  cases j with
  | zero => simp [coef,pair_zero,sgn]; cases n <;> rfl
  | succ j =>
    rw [show 2*(j+1) = (2*j+1)+1 by omega]
    simp only [coef]
    rw [pair_odd n j]
    have h := pair_even n (j+1)
    rw [show 2*(j+1) = (2*j+1)+1 by omega] at h
    omega

#print axioms skew_pair
#print axioms skew_pair_deficit
#print axioms parity_flip
#print axioms central_even
#print axioms central_balance
#print axioms actual_central_word
#print axioms pair_odd
#print axioms pair_even
#print axioms central_fourier_numerator
end OrderFlip88
