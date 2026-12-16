import Std
namespace ChungExact111

/-- Little-endian base T digits. -/
def digits (T : Nat) : List Nat → Nat
| [] => 0
| x :: xs => x + T * digits T xs

/-- Unique bounded base-T expansion when lists have the same length. -/
theorem digitUnique (T : Nat) (hT : 0 < T) (xs ys : List Nat)
    (hl : xs.length = ys.length) (hx : ∀ x ∈ xs, x < T)
    (hy : ∀ y ∈ ys, y < T) (he : digits T xs = digits T ys) : xs = ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all
  | cons x xs ih =>
    cases ys with
    | nil => simp at hl
    | cons y ys =>
      have hx0 := hx x (by simp)
      have hy0 := hy y (by simp)
      have hmod := congrArg (fun z => z % T) he
      simp only [digits, Nat.add_mod, Nat.mul_mod_right, Nat.add_zero, Nat.mod_mod] at hmod
      rw [Nat.mod_eq_of_lt hx0, Nat.mod_eq_of_lt hy0] at hmod
      subst y
      have ht : digits T xs = digits T ys := by
        simp only [digits, Nat.add_left_cancel_iff] at he
        exact Nat.eq_of_mul_eq_mul_left hT he
      have htail := ih ys (by simpa using hl)
        (fun z hz => hx z (List.mem_cons_of_mem _ hz))
        (fun z hz => hy z (List.mem_cons_of_mem _ hz)) ht
      rw [htail]

/-- The arithmetic obstruction at any carried plateau position. -/
theorem plateauIntermediate (q K card c : Nat) (_hq : 0 < q)
    (hK : 0 < K) (hcard : 0 < card ∧ card < q)
    (he : q*c = K*card) : 0 < c ∧ c < K := by
  constructor
  · by_cases hc : c = 0
    · have hpos : 0 < K*card := Nat.mul_pos hK hcard.1
      simp [hc] at he
      omega
    · exact Nat.pos_of_ne_zero hc
  · by_cases hlt : c < K
    · exact hlt
    · have hle : K ≤ c := Nat.not_lt.mp hlt
      have h₁ : q*K ≤ q*c := Nat.mul_le_mul_left q hle
      have h₂ : K*card < K*q := Nat.mul_lt_mul_of_pos_left hcard.2 hK
      rw [Nat.mul_comm K q] at h₂
      omega

/-- Gcd of the designated exact-valuation witness: n+V=U*k and k≡1 mod V. -/
theorem witnessCoprime (n k U V : Nat) (_hV : 0 < V)
    (hk : k % V = 1 % V) (hn : n+V = U*k) : Nat.Coprime n k := by
  have hVk : Nat.Coprime V k := by
    change Nat.gcd V k = 1
    rw [Nat.gcd_rec V k, hk]
    rw [← Nat.gcd_rec V 1, Nat.gcd_one_right]
  let d := Nat.gcd n k
  have hdn : d ∣ n := Nat.gcd_dvd_left n k
  have hdk : d ∣ k := Nat.gcd_dvd_right n k
  have hduk : d ∣ U*k := Nat.dvd_mul_left_of_dvd hdk U
  rw [← hn] at hduk
  have hdV : d ∣ V := (Nat.dvd_add_iff_right hdn).mpr hduk
  have hdg : d ∣ Nat.gcd V k := Nat.dvd_gcd hdV hdk
  rw [hVk.gcd_eq_one] at hdg
  exact Nat.dvd_one.mp hdg

/-- A nonzero integer aggregate perturbation smaller than the padding cannot cancel it. -/
theorem paddingSeparation (S D X : Int) (hD : 0 < D)
    (hS : -D < S ∧ S < D) (he : S + D*X = 0) : S = 0 ∧ X = 0 := by
  have hX : X = 0 := by
    by_cases hz : X = 0
    · exact hz
    · have hcases : X ≤ -1 ∨ 1 ≤ X := by omega
      rcases hcases with h | h
      · have hmul := Int.mul_le_mul_of_nonneg_left h (by omega : 0 ≤ D)
        rw [Int.mul_neg, Int.mul_one] at hmul
        omega
      · have hmul := Int.mul_le_mul_of_nonneg_left h (by omega : 0 ≤ D)
        rw [Int.mul_one] at hmul
        omega
  subst X
  simp_all

/-- Algebra for a near-constant aggregate row. -/
theorem eliminate (q K t U d r Y W D S Z : Int)
    (hn : q + (r*U + Y*W)*Z = 0)
    (hk : K*t + (r*d + S + Y*D)*Z = 0) :
    K*t*U - q*d + (U*(S+Y*D)-d*Y*W)*Z = 0 := by
  calc
    _ = U*(K*t + (r*d + S+Y*D)*Z) - d*(q+(r*U+Y*W)*Z) := by
      simp only [Int.sub_eq_add_neg, Int.mul_add, Int.mul_neg,
        Int.neg_add, Int.mul_comm, Int.mul_left_comm]
      omega
    _ = 0 := by rw [hk,hn]; simp

/-- Convolution with a run of ones: all subset positions contribute on the plateau. -/
def coefficient (q h i : Nat) (selected : Nat → Bool) : Nat :=
  ((List.range q).filter fun j => selected j && decide (j ≤ i ∧ i-j ≤ h)).length

theorem plateauCoefficient (q h i : Nat) (selected : Nat → Bool)
    (hi : q ≤ i+1) (hh : i ≤ h) :
    coefficient q h i selected = ((List.range q).filter selected).length := by
  unfold coefficient
  rw [← List.filter_filter]
  have he : (List.range q).filter (fun j => decide (j ≤ i ∧ i-j ≤ h)) = List.range q := by
    apply List.filter_eq_self.mpr
    intro j hj
    have hj0 := List.mem_range.mp hj
    simp only [decide_eq_true_eq]
    omega
  rw [he]

/-- Each plateau digit forced by a proper subset is intermediate; B+1 exceed budget B. -/
theorem plateauExceeds (q K card B : Nat) (cs : List Nat)
    (hq : 0 < q) (hK : 0 < K) (hc : 0 < card ∧ card < q)
    (hl : cs.length = B+1) (he : ∀ c ∈ cs, q*c = K*card) :
    B < (cs.filter fun c => decide (0 < c ∧ c < K)).length := by
  have hf : (cs.filter fun c => decide (0 < c ∧ c < K)) = cs := by
    apply List.filter_eq_self.mpr
    intro c hmem
    exact decide_eq_true (plateauIntermediate q K card c hq hK hc (he c hmem))
  rw [hf,hl]
  omega

/-- Borrow scan in any radix >=2. The outgoing borrow depends on local digits and incoming borrow. -/
def outgoing (top bottom : Nat) (incoming : Bool) : Bool :=
  decide (top < bottom + incoming.toNat)

def scan : List (Nat × Nat) → Bool → Nat × Bool
| [], b => (0,b)
| (x,y)::rest, b =>
  let t := outgoing x y b
  let (s,f) := scan rest t
  (s+t.toNat,f)

theorem scanAppend (xs ys : List (Nat × Nat)) (b : Bool) :
    scan (xs++ys) b = ((scan xs b).1 + (scan ys (scan xs b).2).1,
      (scan ys (scan xs b).2).2) := by
  induction xs generalizing b with
  | nil => simp [scan]
  | cons x xs ih =>
    rcases x with ⟨x,y⟩
    simp [scan,ih,Nat.add_comm,Nat.add_left_comm]

theorem carryPair : scan [(0,1),(1,0)] false = (1,false) := by decide

theorem noBorrowBlock (xs : List (Nat × Nat)) (h : ∀ z ∈ xs, z.2 ≤ z.1) :
    scan xs false = (0,false) := by
  induction xs with
  | nil => rfl
  | cons z zs ih =>
    rcases z with ⟨x,y⟩
    have hxy := h (x,y) (by simp)
    have ht : outgoing x y false = false := by simp [outgoing, Nat.not_lt.mpr hxy]
    have hrest := ih (fun z hz => h z (List.mem_cons_of_mem _ hz))
    simp [scan,ht,hrest]

#print axioms digitUnique
#print axioms plateauIntermediate
#print axioms witnessCoprime
#print axioms paddingSeparation
#print axioms eliminate
#print axioms plateauCoefficient
#print axioms plateauExceeds
#print axioms scanAppend
#print axioms carryPair
#print axioms noBorrowBlock
end ChungExact111
