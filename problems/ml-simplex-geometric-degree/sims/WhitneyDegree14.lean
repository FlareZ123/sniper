import Std

namespace WhitneyDegree14

/-- Coefficient of T^k in the product of (1 + x*T) for x in xs. -/
def es : List Nat -> Nat -> Nat
  | [], 0 => 1
  | [], _+1 => 0
  | _::_, 0 => 1
  | a::xs, k+1 => es xs (k+1) + a * es xs k

@[simp] theorem es_zero (xs : List Nat) : es xs 0 = 1 := by
  cases xs <;> rfl

@[simp] theorem es_cons_succ (a : Nat) (xs : List Nat) (k : Nat) :
    es (a::xs) (k+1) = es xs (k+1) + a * es xs k := rfl

theorem es_bump (pre post : List Nat) (a k : Nat) :
    es (pre ++ (a+1)::post) (k+1) =
      es (pre ++ a::post) (k+1) + es (pre ++ post) k := by
  induction pre generalizing k with
  | nil => simp [Nat.add_mul, Nat.add_assoc]
  | cons b pre ih =>
    cases k with
    | zero =>
      simp only [List.cons_append, es_cons_succ, es_zero, Nat.mul_one]
      rw [ih 0]
      simp only [es_zero]
      omega
    | succ k =>
      simp only [List.cons_append, es_cons_succ]
      rw [ih (k+1), ih k]
      simp only [Nat.mul_add]
      omega

theorem es_swap (pre post : List Nat) (a b k : Nat) :
    es (pre ++ a::b::post) k = es (pre ++ b::a::post) k := by
  induction pre generalizing k with
  | nil =>
    cases k with
    | zero => simp
    | succ k =>
      cases k with
      | zero => simp [Nat.add_comm, Nat.add_left_comm]
      | succ k =>
        simp only [List.nil_append, es_cons_succ, Nat.mul_add]
        rw [← Nat.mul_assoc, ← Nat.mul_assoc, Nat.mul_comm a b]
        omega
  | cons c pre ih =>
    cases k with
    | zero => simp
    | succ k =>
      simp only [List.cons_append, es_cons_succ]
      rw [ih (k+1), ih k]

theorem balance_product (a b : Nat) (h : b+2 <= a) :
    a*b + (a-b-1) = (a-1)*(b+1) := by
  obtain ⟨c, hc⟩ : ∃ c, a = b+2+c := ⟨a-(b+2), by omega⟩
  subst a
  have h1 : b+2+c-1 = b+1+c := by omega
  have h2 : b+2+c-b-1 = c+1 := by omega
  rw [h1,h2]
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

theorem es_balance_pair (post : List Nat) (a b k : Nat) (h : b+2 <= a) :
    es ((a-1)::(b+1)::post) (k+2) =
      es (a::b::post) (k+2) + (a-b-1) * es post k := by
  have hs : (a-1)+(b+1)=a+b := by omega
  have hp := balance_product a b h
  simp only [show k+2 = (k+1)+1 by omega, es_cons_succ, Nat.mul_add]
  rw [← Nat.mul_assoc, ← Nat.mul_assoc]
  calc
    es post (k+1+1) + (b+1)*es post (k+1) +
          ((a-1)*es post (k+1) + ((a-1)*(b+1))*es post k) =
        es post (k+1+1) + ((a-1)+(b+1))*es post (k+1) +
          ((a-1)*(b+1))*es post k := by
            simp only [Nat.add_mul, Nat.one_mul]
            omega
    _ = es post (k+1+1) + (a+b)*es post (k+1) +
          (a*b+(a-b-1))*es post k := by rw [hs, hp]
    _ = _ := by
      simp only [Nat.add_mul]
      omega

theorem es_balance_first (post : List Nat) (a b : Nat) (h : b+2 <= a) :
    es ((a-1)::(b+1)::post) 1 = es (a::b::post) 1 := by
  simp only [es_cons_succ, es_zero, Nat.mul_one]
  omega

theorem propagate (pre post : List Nat) (a k x y z : Nat)
    (hx : x <= es (pre ++ a::post) (k+1))
    (hy : y <= es (pre ++ post) k)
    (hz : z <= x+y) :
    z <= es (pre ++ (a+1)::post) (k+1) := by
  rw [es_bump]
  omega

theorem balance_strict_two (post : List Nat) (a b : Nat) (h : b+2 <= a) :
    es (a::b::post) 2 < es ((a-1)::(b+1)::post) 2 := by
  change es (a::b::post) (0+2) < es ((a-1)::(b+1)::post) (0+2)
  rw [es_balance_pair post a b 0 h, es_zero, Nat.mul_one]
  omega

#print axioms es_bump
#print axioms es_swap
#print axioms balance_product
#print axioms es_balance_pair
#print axioms es_balance_first
#print axioms propagate
#print axioms balance_strict_two

end WhitneyDegree14
