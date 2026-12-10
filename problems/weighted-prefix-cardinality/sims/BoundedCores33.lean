import Std

namespace BoundedCores33

-- The exact length and exponent identities for a split in a fixed header.
theorem lane_length (A B H : Nat) (h : H + 2 <= A) :
    H + (A-H-2) + (B+2) = A+B := by omega

theorem lane_counts (A B alpha beta H : Nat)
    (hh : alpha+beta=H) (h : H+2<=A) :
    alpha + (A-H-2) = A-(beta+2) ∧
    beta + (B+2) = B+(beta+2) := by omega

theorem split_weight (A e : Nat) (h : e <= A) :
    2^e * 2^(A-e) = 2^A := by
  rw [← Nat.pow_add, Nat.add_comm, Nat.sub_add_cancel h]

-- Threshold recurrence d_(r+1)=2*d_r+c; bounded rank intervals.
def threshold (c : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => 2 * threshold c n + c

theorem threshold_strict (c n : Nat) (hc : 0<c) : threshold c n < threshold c (n+1) := by
  simp [threshold]; omega

theorem threshold_mono (c i j : Nat) (h : i <= j) : threshold c i <= threshold c j := by
  induction j with
  | zero =>
    have he : i = 0 := by omega
    subst i
    exact Nat.le_refl _
  | succ j ih =>
    by_cases hij : i = j+1
    · subst i; simp
    · have h' : i <= j := by omega
      have h1 := ih h'
      simp [threshold]; omega

theorem threshold_formula (c n : Nat) : threshold c n + c = c*2^n := by
  induction n with
  | zero => simp [threshold]
  | succ n ih =>
    rw [threshold, Nat.pow_succ, ← Nat.mul_assoc, ← ih]
    omega

-- Tail exponent comparison for the rank-gap bound.
theorem tail_exponent (b d c : Nat) (h : 2*d+c+2 <= b) : 2*d+1+c <= b-1 := by omega

-- Elementary cubic capacity comparison with no divisions. If A is large
-- relative to header H and split multiplier S, the minimum rank-3 lane wins.
theorem cubic_capacity_scaled (A H S : Nat)
    (hH : 2*H+4 <= A) (hS : 128*S <= A) (hA : 2 <= A) :
    3*S*(A+1)*(A+2) <= (A-H+1)*(A-H)*(A-H-1) := by
  have ha : A <= 2*(A-H+1) := by omega
  have hb : A <= 2*(A-H) := by omega
  have hc : A <= 2*(A-H-1) := by omega
  have hab := Nat.mul_le_mul ha hb
  have habc := Nat.mul_le_mul hab hc
  have hbig : A*A*A <= 8*((A-H+1)*(A-H)*(A-H-1)) := by
    calc
      A*A*A <= (2*(A-H+1))*(2*(A-H))*(2*(A-H-1)) := habc
      _ = 8*((A-H+1)*(A-H)*(A-H-1)) := by
        calc
          (2*(A-H+1))*(2*(A-H))*(2*(A-H-1)) = (2*2*2)*((A-H+1)*(A-H)*(A-H-1)) := by ac_rfl
          _ = _ := by rfl
  have hplus1 : A+1 <= 2*A := by omega
  have hplus2 : A+2 <= 2*A := by omega
  have hplus := Nat.mul_le_mul hplus1 hplus2
  have hprod : 3*S*(A+1)*(A+2) <= 12*S*A*A := by
    calc
      3*S*(A+1)*(A+2) = (3*S)*((A+1)*(A+2)) := by ac_rfl
      _ <= (3*S)*((2*A)*(2*A)) := Nat.mul_le_mul_left _ hplus
      _ = 12*S*A*A := by ac_rfl
  have hsmall : 96*S <= A := by omega
  have hsmall' := Nat.mul_le_mul_right (A*A) hsmall
  have h8 : 8*(3*S*(A+1)*(A+2)) <= A*A*A := by
    calc
      8*(3*S*(A+1)*(A+2)) <= 8*(12*S*A*A) := Nat.mul_le_mul_left _ hprod
      _ = (96*S)*(A*A) := by ac_rfl
      _ <= A*(A*A) := hsmall'
      _ = A*A*A := by ac_rfl
  exact Nat.le_of_mul_le_mul_left (Nat.le_trans h8 hbig) (by decide : 0<8)

-- Last b is a stopping time. Use List Bool, b=false.
def bcount (w : List Bool) : Nat := (w.filter (fun x => !x)).length

theorem bcount_append (u v : List Bool) : bcount (u++v) = bcount u + bcount v := by
  simp [bcount, List.filter_append]

theorem ending_b_positive (v : List Bool) (x : List Bool) (h : v=x++[false]) : 0 < bcount v := by
  subst v; rw [bcount_append]; simp [bcount]

theorem ending_b_not_proper_prefix (u v t : List Bool)
    (hcounts : bcount u = bcount v)
    (hv : ∃ x, v=x++[false]) (h : v=u++t) : t=[] := by
  have ht : bcount t=0 := by
    rw [h,bcount_append] at hcounts; omega
  cases t with
  | nil => rfl
  | cons x xs =>
    obtain ⟨z,hz⟩ := hv
    have hl : (u++(x::xs)).getLast? = some false := by rw [← h,hz]; simp
    have hlast : (x::xs).getLast? = some false := by simpa using hl
    have he : x::xs = (x::xs).dropLast ++ [false] := by
      have hne : x::xs ≠ [] := by simp
      have hlast' : (x::xs).getLast hne = false := by
        simpa [List.getLast?_eq_some_getLast hne] using hlast
      exact (List.dropLast_concat_getLast hne).symm.trans (by rw [hlast'])
    have hp := ending_b_positive (x::xs) _ he
    omega

-- Rank tags b^B a pay all B source b's, regardless of magnitude.
theorem rank_lane_length (A B L R : Nat) (h : L+R+1 <= A) :
    L+B+1+(A-L-R-1)+R=A+B := by omega

theorem rank_lane_counts (A B L R alpha beta : Nat)
    (hh : alpha+beta=L) (h : L+R+1<=A) :
    alpha+1+(A-L-R-1)=A-(beta+R) ∧
    beta+B+R=B+(beta+R) := by omega

def rankTag (B : Nat) : List Bool := List.replicate B false ++ [true]

theorem rank_tag_prefix (B C : Nat) (t : List Bool)
    (h : rankTag C = rankTag B ++ t) : B=C := by
  induction B generalizing C with
  | zero =>
    cases C with
    | zero => rfl
    | succ C => simp [rankTag, List.replicate_succ] at h
  | succ B ih =>
    cases C with
    | zero => simp [rankTag, List.replicate_succ] at h
    | succ C =>
      have he : rankTag C = rankTag B ++ t := by
        simpa [rankTag, List.replicate_succ, List.append_assoc] using h
      exact congrArg Nat.succ (ih C he)

#print axioms lane_length
#print axioms lane_counts
#print axioms split_weight
#print axioms threshold_strict
#print axioms threshold_mono
#print axioms threshold_formula
#print axioms tail_exponent
#print axioms cubic_capacity_scaled
#print axioms bcount_append
#print axioms ending_b_not_proper_prefix
#print axioms rank_lane_length
#print axioms rank_lane_counts
#print axioms rank_tag_prefix
end BoundedCores33
