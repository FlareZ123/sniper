import Std

namespace WeightedSquarefreeStar3

/-- The actual torsion exponent of an abelian 2-primary partition. -/
def prof (xs : List Nat) (i : Nat) : Nat := (xs.map (fun a => min i a)).sum

/-- Positive nonincreasing partitions, as in A34; the varying odd factor is new. -/
def parts : Nat → Nat → Nat → List (List Nat)
  | 0, n, _ => if n=0 then [[]] else []
  | f+1, n, cap => if n=0 then [[]] else
      (List.range (min n cap)).flatMap (fun i =>
        (parts f (n-(i+1)) (i+1)).map (fun xs => (i+1)::xs))

theorem parts_complete (xs : List Nat) (f n cap : Nat)
    (hf : xs.length ≤ f) (hn : xs.sum = n)
    (hp : ∀ a ∈ xs, 0 < a) (hc : ∀ a ∈ xs, a ≤ cap)
    (hs : xs.Pairwise (· ≥ ·)) : xs ∈ parts f n cap := by
  induction xs generalizing f n cap with
  | nil =>
    simp at hn; subst n
    cases f <;> simp [parts]
  | cons a xs ih =>
    cases f with
    | zero => simp at hf
    | succ f =>
      have ha : 0 < a := hp a (by simp)
      have ha' : a ≤ cap := hc a (by simp)
      have hsum : a + xs.sum = n := by simpa using hn
      have hne : n ≠ 0 := by omega
      have hsorted : (∀ b ∈ xs, a ≥ b) ∧ xs.Pairwise (· ≥ ·) := by simpa using hs
      have hsub : xs ∈ parts f (n-a) a := ih f (n-a) a (by simp at hf; omega)
        (by omega) (by intro b hb; exact hp b (by simp [hb])) hsorted.1 hsorted.2
      simp only [parts, ite_eq_right hne, List.mem_flatMap]
      refine ⟨a-1, ?_, ?_⟩
      · rw [List.mem_range]; omega
      · have he : a-1+1=a := by omega
        rw [he, List.mem_map]
        exact ⟨xs,hsub,rfl⟩

/-- Compute the entire binomial row once, in increasing order. -/
def binRow (n : Nat) : List Nat :=
  let (_, rev) := (List.range n).foldl (fun (c, l) i =>
    let c' := c * (n-i) / (i+1)
    (c', c' :: l)) (1, [1])
  rev.reverse

def coeff (row : Array Nat) (s i R : Nat) : Nat :=
  (List.range (2^(s-i)+1)).foldl (fun z a =>
    if a%2=1 then z + Nat.gcd a R * row[1+a*2^i]! else z) 0

def sig (cs : List Nat) (xs : List Nat) : Nat :=
  (cs.zipIdx).foldl (fun z (c,i) => z + c*2^(prof xs (i+1))) 0

def noDup : List Nat → Bool
  | [] => true
  | a::xs => !(xs.contains a) && noDup xs

theorem noDup_sound (xs : List Nat) (h : noDup xs = true) : xs.Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp [noDup] at h
    exact List.nodup_cons.mpr ⟨h.1, ih h.2⟩

def rawSigs (n R : Nat) : List Nat :=
  let s := n/2
  let row := (binRow (2^s+1)).toArray
  let cs := (List.range s).map (fun i => coeff row s (i+1) R)
  (parts n n n).map (sig cs)

def baseOK (n R : Nat) : Bool :=
  noDup ((rawSigs n R).map (· % 2^32))

theorem baseOK_sound (n R : Nat) (h : baseOK n R = true) : (rawSigs n R).Nodup := by
  have h2 := noDup_sound ((rawSigs n R).map (· % 2^32)) h
  have general : ∀ (l : List Nat), (l.map (· % 2^32)).Nodup → l.Nodup := by
    intro l
    induction l with
    | nil => simp
    | cons a xs ih =>
      intro h
      simp only [List.map_cons, List.nodup_cons] at h ⊢
      exact ⟨fun hm => h.1 (List.mem_map.mpr ⟨a,hm,rfl⟩), ih h.2⟩
  exact general _ h2

/-- For s ≤ 7, only odd a ≤ 63 occur in nonconstant terms.
    Relevant extra primes 1 mod 4 are exactly this finite list. -/
def smallR : List Nat := [3,15,39,51,87,111,123,159,183]

set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem finite_base_2 : smallR.all (baseOK 2) = true := by decide
theorem finite_base_3 : smallR.all (baseOK 3) = true := by decide
theorem finite_base_4 : smallR.all (baseOK 4) = true := by decide
theorem finite_base_5 : smallR.all (baseOK 5) = true := by decide
theorem finite_base_6 : smallR.all (baseOK 6) = true := by decide
theorem finite_base_7 : smallR.all (baseOK 7) = true := by decide
theorem finite_base_8 : smallR.all (baseOK 8) = true := by decide
theorem finite_base_9 : smallR.all (baseOK 9) = true := by decide
theorem finite_base_10 : smallR.all (baseOK 10) = true := by decide
theorem finite_base_11 : smallR.all (baseOK 11) = true := by decide
theorem finite_base_12 : smallR.all (baseOK 12) = true := by decide
theorem finite_base_13 : smallR.all (baseOK 13) = true := by decide
theorem finite_base_14 : smallR.all (baseOK 14) = true := by decide
theorem finite_base_15 : smallR.all (baseOK 15) = true := by decide

/-- General dominance from a spaced-binomial interval bound q*C≤R*T.
    K is any certified integer bound for T/B. -/
theorem fixed_weight_dominance (q C R T B K M N : Nat)
    (_hq : 0 < q) (hb : 0 < B) (hN : q*M=N)
    (hc : q*C ≤ R*T) (ht : T ≤ K*B) (hk : R*K < N) : C < M*B := by
  have h1 := Nat.mul_le_mul_left R ht
  have h2 := Nat.mul_lt_mul_of_pos_right hk hb
  have h3 : q*C < q*(M*B) := by
    calc
      q*C ≤ R*T := hc
      _ ≤ R*(K*B) := h1
      _ = (R*K)*B := by ac_rfl
      _ < N*B := h2
      _ = q*(M*B) := by rw [← hN]; ac_rfl
  exact Nat.lt_of_mul_lt_mul_left h3

/-- Small extra-prime case, after the analytic AP estimate:
    C/B ≤ 3p+(27/64)M and 6p≤M. -/
theorem small_prime_dominance (C B p M : Nat)
    (hM : 0<M) (hB : 0<B) (hp : 6*p≤M)
    (h : 64*C ≤ (192*p+27*M)*B) : C<M*B := by
  have hh : 192*p ≤ 32*M := by omega
  have hs : 192*p+27*M ≤ 59*M := by omega
  have h1 := Nat.mul_le_mul_right B hs
  have h2 : 59*M < 64*M := by omega
  have h3 := Nat.mul_lt_mul_of_pos_right h2 hB
  have he : (64*M)*B = 64*(M*B) := by ac_rfl
  rw [he] at h3
  exact Nat.lt_of_mul_lt_mul_left (Nat.lt_of_le_of_lt (Nat.le_trans h h1) h3)

/-- Large extra-prime case: the near contribution is at most 5M/8,
    the far contribution strictly less than 3M/32, and the base ≤9M/32. -/
theorem large_prime_dominance (base near far C B M : Nat)
    (h : C ≤ base+near+far)
    (hb : 32*base ≤ 9*M*B)
    (hn : 32*near ≤ 20*M*B)
    (hf : 32*far < 3*M*B) : C<M*B := by
  have hh := Nat.mul_le_mul_left 32 h
  simp only [Nat.mul_add] at hh
  have he : 9*M*B+20*M*B+3*M*B = 32*(M*B) := by
    simp only [Nat.mul_assoc]
    omega
  have h1 : 32*C < 32*(M*B) := by omega
  exact Nat.lt_of_mul_lt_mul_left h1

/-- A fixed binomial-ratio product is strictly below 1/32. -/
theorem far_ratio_literal : 32 * 4^16 < 5^16 := by decide

/-- Every last-factor ratio is at most 4/5: j≥m/8, m≥8. -/
theorem far_ratio_factor (m j : Nat) (hm : 8≤m) (hj : m≤8*j)
    (hjm : j≤m+1) : 5*(m+1-j)≤4*(m+1+j) := by omega

/-- Ratio of the odd central binomial lower bound to the even one:
    2(m+1)/(2m+1) ≤ 3/(2√2) follows by squaring. -/
theorem central_ratio_square (m : Nat) (hm : 8≤m) :
    32*(m+1)^2 ≤ 9*(2*m+1)^2 := by
  have hm2 := Nat.mul_le_mul_right m hm
  have hL : 32*(m+1)^2 = 32*(m*m)+64*m+32 := by
    simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    omega
  have hR : 9*(2*m+1)^2 = 36*(m*m)+36*m+9 := by
    simp only [Nat.pow_two, Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    have he : (2*m)*(2*m)=4*(m*m) := by
      calc
        (2*m)*(2*m) = (2*2)*(m*m) := by ac_rfl
        _ = 4*(m*m) := rfl
    rw [he]
    omega
  rw [hL,hR]
  omega

/-- Finite base, upper- and lower-weight late-tail inequalities at q=8. -/
def c8 (R i : Nat) : Nat := coeff (binRow 33).toArray 5 i R

theorem tail_q8_all : 2*c8 3 3+8 < c8 1 4 ∧ 64 < c8 1 3 := by decide

#print axioms parts_complete
#print axioms noDup_sound
#print axioms baseOK_sound
#print axioms finite_base_2
#print axioms finite_base_3
#print axioms finite_base_4
#print axioms finite_base_5
#print axioms finite_base_6
#print axioms finite_base_7
#print axioms finite_base_8
#print axioms finite_base_9
#print axioms finite_base_10
#print axioms finite_base_11
#print axioms finite_base_12
#print axioms finite_base_13
#print axioms finite_base_14
#print axioms finite_base_15
#print axioms fixed_weight_dominance
#print axioms small_prime_dominance
#print axioms large_prime_dominance
#print axioms far_ratio_literal
#print axioms far_ratio_factor
#print axioms central_ratio_square
#print axioms tail_q8_all

end WeightedSquarefreeStar3
