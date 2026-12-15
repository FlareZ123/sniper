import Std

namespace RareDigit142

-- high is a 0/1 digit function, with equal endpoint values.
def digitCount (B : Nat) (high : Nat → Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | d+1, i => high (i%B) + digitCount B high d (i/B)

theorem adjacent_count (B : Nat) (high : Nat → Nat) (d i : Nat)
    (hB : 2≤B) (hbit : ∀ j, j<B → high j≤1)
    (hend : high 0=high (B-1)) :
    digitCount B high d (i+1)≤digitCount B high d i+1 ∧
    digitCount B high d i≤digitCount B high d (i+1)+1 := by
  induction d generalizing i with
  | zero => simp [digitCount]
  | succ d ih =>
    have hp : 0<B := by omega
    have hr := Nat.mod_lt i hp
    have hs := Nat.div_add_mod i B
    by_cases h : i%B+1<B
    · have hq : (i+1)/B=i/B := by
        apply Nat.div_eq_of_lt_le
        · rw [Nat.mul_comm]; omega
        · rw [Nat.add_mul,Nat.one_mul,Nat.mul_comm (i/B) B]; omega
      have hm : (i+1)%B=i%B+1 := by
        have hs' := Nat.div_add_mod (i+1) B
        rw [hq] at hs'
        omega
      have h0 := hbit (i%B) hr
      have h1 := hbit (i%B+1) h
      simp only [digitCount,hq,hm]
      omega
    · have he : i%B=B-1 := by omega
      have hq : (i+1)/B=i/B+1 := by
        apply Nat.div_eq_of_lt_le
        · rw [Nat.add_mul,Nat.one_mul,Nat.mul_comm (i/B) B]; omega
        · rw [Nat.add_mul,Nat.add_mul,Nat.one_mul,Nat.mul_comm (i/B) B]; omega
      have hm : (i+1)%B=0 := by
        have hs' := Nat.div_add_mod (i+1) B
        rw [hq,Nat.mul_add,Nat.mul_one] at hs'
        omega
      have H := ih (i/B)
      simp only [digitCount,hq,hm,he,←hend]
      omega

theorem nearby_quotient (i j M : Nat) (hM : 0<M) (hij : i≤j) (hnear : j<i+M) :
    i/M≤j/M ∧ j/M≤i/M+1 := by
  constructor
  · exact Nat.div_le_div_right hij
  · have H := Nat.div_add_mod i M
    have hm := Nat.mod_lt i hM
    have hj : j < (i/M+2)*M := by
      rw [Nat.add_mul,Nat.mul_comm (i/M) M,show 2*M=M+M by omega]
      omega
    have h := (Nat.div_lt_iff_lt_mul hM).2 hj
    omega

-- Two low digits can change twice; the high quotient is equal or adjacent.
-- This is an all-depth/all-index theorem, not a scan of bounded radices.
theorem nearby_count (B : Nat) (high : Nat → Nat) (d i j : Nat)
    (hB : 2≤B) (hbit : ∀ x, x<B → high x≤1)
    (hend : high 0=high (B-1)) (hij : i≤j) (hnear : j<i+B*B) :
    digitCount B high d j≤digitCount B high d i+3 ∧
    digitCount B high d i≤digitCount B high d j+3 := by
  have hp : 0<B := by omega
  have h0 := hbit (i%B) (Nat.mod_lt i hp)
  have h1 := hbit (j%B) (Nat.mod_lt j hp)
  cases d with
  | zero => simp [digitCount]
  | succ d =>
    cases d with
    | zero => simp only [digitCount]; omega
    | succ d =>
      have h2 := hbit (i/B%B) (Nat.mod_lt (i/B) hp)
      have h3 := hbit (j/B%B) (Nat.mod_lt (j/B) hp)
      have H := nearby_quotient i j (B*B) (Nat.mul_pos hp hp) hij hnear
      have H' : digitCount B high d (j/(B*B))≤digitCount B high d (i/(B*B))+1 ∧
          digitCount B high d (i/(B*B))≤digitCount B high d (j/(B*B))+1 := by
        have he : j/(B*B)=i/(B*B) ∨ j/(B*B)=i/(B*B)+1 := by omega
        rcases he with he|he
        · rw [he]; omega
        · rw [he]; exact adjacent_count B high d _ hB hbit hend
      simp only [digitCount,Nat.div_div_eq_div_mul]
      omega

-- The high-weight fraction is between 1/R and 2/R.  With B digits,
-- H high digits and root weight R, this proves rho <= 9/R exactly.
theorem moment_gap (B H R : Nat) (_hR : 1≤R) (hH : H≤B)
    (hlo : B≤H*R) (hhi : H*R≤2*B) :
    R*((B-H)+H*R)^2≤9*B*((B-H)+H*R^2) := by
  have ha : (B-H)+H*R≤3*B := by omega
  have hb : B*R≤(B-H)+H*R^2 := by
    have hm := Nat.mul_le_mul_right R hlo
    rw [show H*R*R=H*R^2 by simp [Nat.pow_succ,Nat.mul_assoc]] at hm
    omega
  calc
    R*((B-H)+H*R)^2 ≤ R*(3*B)^2 := Nat.mul_le_mul_left R (Nat.pow_le_pow_left ha 2)
    _ = 9*B*(B*R) := by grind
    _ ≤ 9*B*((B-H)+H*R^2) := Nat.mul_le_mul_left _ hb

-- If the root digit weight R is chosen so 6 epsilon R^6 <= 1,
-- the bound 3 R^6 has a strict margin at the target threshold.
theorem ratio_margin (p q R : Nat) (hp : 0<p) (hR : 0<R)
    (h : 6*p*R^6≤q) : 3*p*R^6<q := by
  have hpos : 0<p*R^6 := Nat.mul_pos hp (Nat.pow_pos hR)
  rw [Nat.mul_assoc 6 p (R^6)] at h
  rw [Nat.mul_assoc 3 p (R^6)]
  omega

-- B=4m+3 guarantees every grouping at scale t<4B
-- intersects fewer than B^2 cells (cleared rational denominators).
theorem grid_span (m B l k : Nat) (hm : 2≤m) (hB : B=4*m+3)
    (_hl : 0<l) (hk : k<4*B*l) : m*k+2*l<B*B*l := by
  have H := Nat.mul_lt_mul_of_pos_left hk (show 0<m by omega)
  have he : m*(4*B*l)=4*m*B*l := by ac_rfl
  rw [he] at H
  have HB : B*B*l=4*m*B*l+3*B*l := by
    conv => lhs; rw [hB]
    grind
  have hpos : 2*l≤3*B*l := by
    apply Nat.mul_le_mul_right
    omega
  omega

#print axioms adjacent_count
#print axioms nearby_quotient
#print axioms nearby_count
#print axioms moment_gap
#print axioms ratio_margin
#print axioms grid_span
end RareDigit142
