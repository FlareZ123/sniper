import Std

/-! Agent 34: degree-local projection witnesses in arbitrary minimal degree.
The literal exponent collision checks below establish the sparse coefficient
matrix used in the generic-rank argument. The triangular recurrence checks
apply to the coefficients of the actual one-parameter preimage polynomial.
The field-extension density and determinant compatibility arguments are prose. -/
namespace SharpProjection34
open Lean.Grind
universe u

-- Only the term in the same row can contribute to the central matrix.
theorem row_exponent_unique (k d i j t l : Nat)
    (_hk : 3 ≤ k) (hd : k ≤ d) (hi : 1 ≤ i ∧ i < k)
    (hj : 1 ≤ j ∧ j+2 ≤ k) (ht : t ≤ 2)
    (hl : 1 ≤ l ∧ l < k) :
    d*i-j-t = l*(d-1) ↔ l=i ∧ j+t=i := by
  have hdpos : 0<d := by omega
  have hdi : d ≤ d*i := by
    have h := Nat.mul_le_mul_left d hi.1
    simpa using h
  have hsub : l*(d-1)+l=l*d := by
    calc
      l*(d-1)+l = l*(d-1+1) := by rw [Nat.mul_add,Nat.mul_one]
      _ = l*d := by congr 1; omega
  constructor
  · intro h
    have hEq : d*i+l=d*l+j+t := by
      rw [Nat.mul_comm d l]
      omega
    have hli : l=i := by
      by_cases hlt : l<i
      · have hh := Nat.mul_le_mul_left d (show l+1≤i by omega)
        rw [Nat.mul_add,Nat.mul_one] at hh
        omega
      · by_cases hgt : i<l
        · have hh := Nat.mul_le_mul_left d (show i+1≤l by omega)
          rw [Nat.mul_add,Nat.mul_one] at hh
          omega
        · omega
    subst l
    omega
  · rintro ⟨hli,hjt⟩
    subst l
    rw [Nat.mul_comm d i]
    omega

-- The monic top term contributes only at the exceptional lower-left entry.
theorem top_exponent_unique (k d i j t : Nat)
    (hk : 3≤k) (hd : k≤d) (hi : 1≤i ∧ i<k)
    (hj : 1≤j ∧ j+2≤k) (ht : t≤2) :
    d*i-j-t = k*(d-1)-1 ↔ d=k ∧ i=k-1 ∧ j=1 ∧ t=0 := by
  have hdi : d≤d*i := by
    have h := Nat.mul_le_mul_left d hi.1
    simpa using h
  have hkd : k*(d-1)+k=k*d := by
    calc
      k*(d-1)+k=k*(d-1+1) := by rw [Nat.mul_add,Nat.mul_one]
      _=k*d := by congr 1; omega
  have hpos : 0<k*(d-1) := Nat.mul_pos (by omega) (by omega)
  have hmul := Nat.mul_le_mul_left d (show i+1≤k by omega)
  rw [Nat.mul_add,Nat.mul_one] at hmul
  rw [Nat.mul_comm k d] at hkd
  constructor
  · intro h
    have he : d*i+k+1=d*k+j+t := by omega
    have hdk : d=k := by omega
    have hi' : i=k-1 := by
      by_cases hlt : i+1<k
      · have hh := Nat.mul_le_mul_left d (show i+2≤k by omega)
        rw [Nat.mul_add] at hh
        omega
      · omega
    exact ⟨hdk,hi',by omega,by omega⟩
  · rintro ⟨hdk,hi',hj',ht'⟩
    subst d
    subst j
    subst t
    have he : k*i=k*(k-1) := by rw [hi']
    omega

variable {K : Type u} [Field K]
local instance : NatCast K := Semiring.natCast

noncomputable def rCoeff (k d n : Nat) : K := by
  classical
  exact if n=k*(d-1)-1 ∨ ∃ l, 1≤l ∧ l<k ∧ n=l*(d-1) then 1 else 0

noncomputable def entry (k d i j : Nat) (B C : K) : K :=
  rCoeff k d (d*i-j-2)+B*rCoeff k d (d*i-j-1)+C*rCoeff k d (d*i-j)

-- Exact coefficient of X^(di-j) in R(X)(X^2+B X+C), where R is the
-- explicitly displayed sparse monic specialization. The last term records
-- the only possible contribution of R's monic top coefficient.
theorem rCoeff_window (k d i j t : Nat)
    (hk : 3≤k) (hd : k≤d) (hi : 1≤i ∧ i<k)
    (hj : 1≤j ∧ j+2≤k) (ht : t≤2) :
    rCoeff (K:=K) k d (d*i-j-t) =
      (if j+t=i then 1 else if d=k ∧ i=k-1 ∧ j=1 ∧ t=0 then 1 else 0) := by
  classical
  unfold rCoeff
  have he : (∃ l, 1≤l ∧ l<k ∧ d*i-j-t=l*(d-1)) ↔ j+t=i := by
    constructor
    · rintro ⟨l,hl1,hl2,h⟩
      exact ((row_exponent_unique k d i j t l hk hd hi hj ht ⟨hl1,hl2⟩).mp h).2
    · intro h
      exact ⟨i,hi.1,hi.2,(row_exponent_unique k d i j t i hk hd hi hj ht hi).mpr ⟨rfl,h⟩⟩
  have htop := top_exponent_unique k d i j t hk hd hi hj ht
  by_cases h1 : j+t=i
  · have hh : d*i-j-t=k*(d-1)-1 ∨ ∃ l, 1≤l ∧ l<k ∧ d*i-j-t=l*(d-1) := Or.inr (he.mpr h1)
    simp [hh,h1]
  · by_cases h2 : d=k ∧ i=k-1 ∧ j=1 ∧ t=0
    · have hh : d*i-j-t=k*(d-1)-1 ∨ ∃ l, 1≤l ∧ l<k ∧ d*i-j-t=l*(d-1) := Or.inl (htop.mpr h2)
      simp [h2]
    · have hh : ¬ (d*i-j-t=k*(d-1)-1 ∨ ∃ l, 1≤l ∧ l<k ∧ d*i-j-t=l*(d-1)) := by
        intro h
        exact h.elim (fun e => h2 (htop.mp e)) (fun e => h1 (he.mp e))
      simp [hh,h1,h2]

theorem entry_pattern (k d i j : Nat) (B C : K)
    (hk : 3≤k) (hd : k≤d) (hi : 1≤i ∧ i<k)
    (hj : 1≤j ∧ j+2≤k) :
    entry k d i j B C =
      (if j+2=i then 1 else 0) + (if j+1=i then B else 0) +
      (if j=i then C else 0) + (if d=k ∧ i=k-1 ∧ j=1 then C else 0) := by
  unfold entry
  have h0 := rCoeff_window (K:=K) k d i j 0 hk hd hi hj (by omega)
  simp only [Nat.sub_zero, Nat.add_zero] at h0
  rw [rCoeff_window k d i j 2 hk hd hi hj (by omega),
      rCoeff_window k d i j 1 hk hd hi hj (by omega),h0]
  by_cases h2 : j+2=i <;> by_cases h1 : j+1=i <;> by_cases h : j=i <;> by_cases ht : d=k ∧ i=k-1 ∧ j=1 <;> simp [h2,h1,h,ht] <;> first | omega | grind

-- The leading square minor is lower triangular with its prescribed diagonal.
theorem leading_diagonal (k d i j : Nat) (B C : K)
    (hk : 3≤k) (hd : k≤d) (hi : 1≤i ∧ i+2≤k)
    (hj : 1≤j ∧ j+2≤k) :
    (i<j → entry k d i j B C=0) ∧ (i=j → entry k d i j B C=C) := by
  rw [entry_pattern k d i j B C hk hd ⟨hi.1,by omega⟩ hj]
  constructor <;> intro h <;> split <;> try split <;> try split <;> try split <;> grind

-- The last column changes affinely with B in the last row, while its sole
-- nonzero entry in the leading square is C. Thus the two normal lines at
-- B=0 and B=1 cannot agree when C=1 (even in characteristic two).
theorem last_column (k d i : Nat) (B C : K)
    (hk : 3≤k) (hd : k≤d) (hi : 1≤i ∧ i<k) :
    entry k d i (k-2) B C =
      if i=k-2 then C else if i=k-1 then B+(if d=k ∧ k=3 then C else 0) else 0 := by
  rw [entry_pattern k d i (k-2) B C hk hd hi (by omega)]
  split <;> try split <;> try split <;> try split <;> try split <;> grind

def sumN (f : Nat → K) : Nat → K
  | 0 => 0
  | n+1 => sumN f n+f n

theorem sumN_zero (f : Nat→K) (n : Nat) (h : ∀ j, j<n → f j=0) : sumN f n=0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumN,ih (fun j hj => h j (by omega)),h n (by omega)]
    grind

-- Coefficientwise recurrence for W_(k-1-r) as a polynomial in the
-- quadratic-factor parameter B. The r-th step has degree at most r.
theorem triangular_degree (v A L : Nat→Nat→K) (g : Nat→K)
    (base : ∀ n, v 0 n=if n=0 then 1 else 0)
    (rec : ∀ r n, v (r+1) n = (if n=0 then g r else 0)-
      sumN (fun j => A r j*v j n+(if n=0 then 0 else L r j*v j (n-1))) (r+1)) :
    ∀ r n, r<n → v r n=0 := by
  intro r
  induction r using Nat.strongRecOn with
  | ind r ih =>
    intro n hn
    cases r with
    | zero => rw [base]; simp [show n≠0 by omega]
    | succ r =>
      have hn0 : n≠0 := by omega
      rw [rec,ite_eq_right hn0]
      have hs : sumN (fun j => A r j*v j n+(if n=0 then 0 else L r j*v j (n-1))) (r+1)=0 := by
        apply sumN_zero
        intro j hj
        rw [ite_eq_right hn0,ih j (by omega) n (by omega),ih j (by omega) (n-1) (by omega)]
        grind
      rw [hs]
      grind

theorem triangular_leading (v A L : Nat→Nat→K) (g : Nat→K)
    (base : ∀ n, v 0 n=if n=0 then 1 else 0)
    (rec : ∀ r n, v (r+1) n = (if n=0 then g r else 0)-
      sumN (fun j => A r j*v j n+(if n=0 then 0 else L r j*v j (n-1))) (r+1)) :
    ∀ r, v (r+1) (r+1) = -(L r r*v r r) := by
  intro r
  have hdeg := triangular_degree v A L g base rec
  rw [rec,ite_eq_right (show r+1≠0 by omega),sumN]
  have hs : sumN (fun j => A r j*v j (r+1)+(if r+1=0 then 0 else L r j*v j (r+1-1))) r=0 := by
    apply sumN_zero
    intro j hj
    rw [ite_eq_right (show r+1≠0 by omega),hdeg j (r+1) (by omega),hdeg j (r+1-1) (by omega)]
    grind
  rw [hs,ite_eq_right (show r+1≠0 by omega),hdeg r (r+1) (by omega)]
  have he : r+1-1=r := by omega
  rw [he]
  grind

theorem triangular_nonzero_top (v A L : Nat→Nat→K) (g : Nat→K) (m : Nat)
    (base : ∀ n, v 0 n=if n=0 then 1 else 0)
    (rec : ∀ r n, v (r+1) n = (if n=0 then g r else 0)-
      sumN (fun j => A r j*v j n+(if n=0 then 0 else L r j*v j (n-1))) (r+1))
    (hnz : ∀ r, r<m → L r r≠0) : ∀ r, r≤m → v r r≠0 := by
  intro r
  induction r with
  | zero => intro _; rw [base]; simp; grind
  | succ r ih =>
    intro hr
    rw [triangular_leading v A L g base rec]
    have h1 := ih (by omega)
    have h2 := hnz r (by omega)
    intro h
    have hm : L r r*v r r=0 := by grind
    exact (Field.of_mul_eq_zero hm).elim h2 h1

-- Normalized last-coordinate-one left kernels at B=0 and B=1
-- cannot coincide: the last-column equations differ by one.
theorem normal_lines_distinct (x e : K) :
    ¬ (x+e=0 ∧ x+(1+e)=0) := by
  grind

#print axioms normal_lines_distinct
#print axioms row_exponent_unique
#print axioms top_exponent_unique
#print axioms rCoeff_window
#print axioms entry_pattern
#print axioms leading_diagonal
#print axioms last_column
#print axioms triangular_degree
#print axioms triangular_leading
#print axioms triangular_nonzero_top
end SharpProjection34
