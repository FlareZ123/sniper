import Std

namespace GanahlA17Paths

/-- Literal relation, matching GanahlA70.Move; overflow is arithmetic. -/
inductive Move (B M : Nat) : Nat → Nat → Prop where
  | wholeMul (n : Nat) (hn : 0 < n) : Move B M n (M*n)
  | wholeDiv (n : Nat) (hn : 0 < n) : Move B M (M*n) n
  | blockMul (A X C t l : Nat) (hl : 0 < l)
      (hx : X < B^l) (hc : C < B^t)
      (htop : 0 < A ∨ B^(l-1) ≤ X) :
      Move B M (A*B^(t+l)+X*B^t+C) (A*B^(t+l)+M*X*B^t+C)
  | blockDiv (A Y C t l : Nat) (hl : 0 < l)
      (hx : M*Y < B^l) (hc : C < B^t)
      (htop : 0 < A ∨ B^(l-1) ≤ M*Y) :
      Move B M (A*B^(t+l)+M*Y*B^t+C) (A*B^(t+l)+Y*B^t+C)

/-- Exactly l literal moves. -/
inductive Steps (B M : Nat) : Nat → Nat → Nat → Prop where
  | refl (n : Nat) : Steps B M 0 n n
  | step {l n m z : Nat} : Move B M n m → Steps B M l m z → Steps B M (l+1) n z

theorem Steps.trans {B M a b n m z : Nat} (h1 : Steps B M a n m) (h2 : Steps B M b m z) :
    Steps B M (a+b) n z := by
  induction h1 with
  | refl => simpa using h2
  | @step l n m k h _ ih =>
    have hp := Steps.step h (ih h2)
    simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using hp

theorem Steps.single {B M n m : Nat} (h : Move B M n m) : Steps B M 1 n m :=
  Steps.step h (Steps.refl _)

-- Width and prefix lift: copied in substance from the checked A70 bridge.
private theorem widthAux {B n : Nat} (hn : 0<n) (l : Nat) (h : n < B^l) :
    ∃ j, 0<j ∧ B^(j-1) ≤ n ∧ n < B^j := by
  induction l with
  | zero => simp at h; omega
  | succ l ih =>
    by_cases hlt : n < B^l
    · exact ih hlt
    · exact ⟨l+1, by omega, by simpa using Nat.le_of_not_gt hlt, h⟩

private theorem width {B n : Nat} (hb : 2≤B) (hn : 0<n) :
    ∃ j, 0<j ∧ B^(j-1) ≤ n ∧ n < B^j :=
  widthAux hn n (Nat.lt_pow_self (by omega))

private theorem low_lt {B C D t s : Nat} (hc : C < B^t) (hd : D < B^s) :
    C*B^s+D < B^(t+s) := by
  have h := Nat.mul_le_mul_right (B^s) (Nat.succ_le_of_lt hc)
  rw [Nat.succ_mul] at h
  rw [Nat.pow_add]
  omega

theorem prefix_mul {B M X D s : Nat} (hb : 2≤B) (hx : 0<X) (hd : D < B^s) :
    Move B M (X*B^s+D) (M*X*B^s+D) := by
  obtain ⟨l,hl,htop,hlt⟩ := width hb hx
  simpa using (Move.blockMul (B:=B) (M:=M) 0 X D s l hl hlt hd (Or.inr htop))

theorem prefix_div {B M X D s : Nat} (hb : 2≤B) (hm : 0<M) (hx : 0<X) (hd : D < B^s) :
    Move B M (M*X*B^s+D) (X*B^s+D) := by
  obtain ⟨l,hl,htop,hlt⟩ := width hb (Nat.mul_pos hm hx)
  simpa using (Move.blockDiv (B:=B) (M:=M) 0 X D s l hl hlt hd (Or.inr htop))

theorem move_prefix {B M n m : Nat} (hb : 2≤B) (hm : 0<M) (h : Move B M n m)
    {s D : Nat} (hd : D < B^s) : Move B M (n*B^s+D) (m*B^s+D) := by
  cases h with
  | wholeMul n hn => exact prefix_mul hb hn hd
  | wholeDiv n hn => exact prefix_div hb hm hn hd
  | blockMul A X C t l hl hx hc htop =>
    have hp := Move.blockMul (B:=B) (M:=M) A X (C*B^s+D) (t+s) l hl hx (low_lt hc hd) htop
    simpa only [Nat.pow_add, Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.add_assoc, Nat.mul_comm, Nat.mul_left_comm, Nat.add_comm, Nat.add_left_comm] using hp
  | blockDiv A Y C t l hl hx hc htop =>
    have hp := Move.blockDiv (B:=B) (M:=M) A Y (C*B^s+D) (t+s) l hl hx (low_lt hc hd) htop
    simpa only [Nat.pow_add, Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.add_assoc, Nat.mul_comm, Nat.mul_left_comm, Nat.add_comm, Nat.add_left_comm] using hp

theorem steps_prefix {B M l n m : Nat} (hb : 2≤B) (hm : 0<M) (h : Steps B M l n m)
    {s D : Nat} (hd : D < B^s) : Steps B M l (n*B^s+D) (m*B^s+D) := by
  induction h with
  | refl => exact Steps.refl _
  | step h _ ih => exact Steps.step (move_prefix hb hm h hd) ih

theorem whole_power_mul {B M n : Nat} (hm : 0<M) (hn : 0<n) (k : Nat) :
    Steps B M k n (M^k*n) := by
  induction k with
  | zero => simp [Steps.refl]
  | succ k ih =>
    rw [Nat.pow_succ, Nat.mul_comm (M^k) M, Nat.mul_assoc]
    simpa using ih.trans (Steps.single (Move.wholeMul _ (Nat.mul_pos (Nat.pow_pos hm) hn)))

theorem whole_power_div {B M n : Nat} (hm : 0<M) (hn : 0<n) (k : Nat) :
    Steps B M k (M^k*n) n := by
  induction k with
  | zero => simp [Steps.refl]
  | succ k ih =>
    rw [Nat.pow_succ, Nat.mul_comm (M^k) M, Nat.mul_assoc]
    exact Steps.step (Move.wholeDiv _ (Nat.mul_pos (Nat.pow_pos hm) hn)) ih

/-- Exact length for the new bounded alignment bridge, given an alignment
    M^r * J^t = B^p. In the commensurate setting the analytic Bézout
    argument selects r<b, independently of t. -/
theorem bounded_alignment {B M J r t p U V C l : Nat}
    (hb : 2≤B) (hm : 0<M) (hj : 0<J) (hu : 0<U) (hv : 0<V)
    (hC : C<J^t) (halign : M^r*J^t=B^p)
    (h : Steps B M l U V) :
    Steps B M (r+l+r) (U*J^t+C) (V*J^t+C) := by
  have hlow : M^r*C<B^p := by
    rw [← halign]
    exact Nat.mul_lt_mul_of_pos_left hC (Nat.pow_pos hm)
  have he (A : Nat) : M^r*(A*J^t+C)=A*B^p+M^r*C := by
    rw [← halign, Nat.mul_add]; ac_rfl
  have hn : 0<U*J^t+C := by
    have e := Nat.mul_pos hu (Nat.pow_pos (n:=t) hj); omega
  have hn' : 0<V*J^t+C := by
    have e := Nat.mul_pos hv (Nat.pow_pos (n:=t) hj); omega
  have h1 := whole_power_mul (B:=B) hm hn r
  have h3 := whole_power_div (B:=B) hm hn' r
  rw [he] at h1 h3
  exact (h1.trans (steps_prefix hb hm h hlow)).trans h3

/-- Exact length of a one-digit multiplication in the effective root
    on an aligned prefix; no padding or nonexistent leading digits. -/
theorem suffix_digit_mul {B M J L q A X : Nat}
    (hm : 0<M) (hj : 0<J) (hL : 0<L) (hbase : B^L=M^q*J)
    (hx : X<J) (hp : 0<A*J+X) :
    Steps B M (q+1+q) (A*J+X) (A*J+M*X) := by
  have hspos : 0<M^q := Nat.pow_pos hm
  have hX : M^q*X<B^L := by
    rw [hbase]
    exact Nat.mul_lt_mul_of_pos_left hx hspos
  have hstart : M^q*(A*J+X)=A*B^L+M^q*X := by
    rw [hbase, Nat.mul_add]; ac_rfl
  have hend : M^q*(A*J+M*X)=A*B^L+M*(M^q*X) := by
    rw [hbase, Nat.mul_add]; ac_rfl
  have hstep : Move B M (A*B^L+M^q*X) (A*B^L+M*(M^q*X)) := by
    by_cases hA : 0<A
    · have h := Move.blockMul (B:=B) (M:=M) A (M^q*X) 0 0 L hL hX (by simp) (Or.inl hA)
      simpa using h
    · have hz : A=0 := by omega
      have hxp : 0<X := by simpa [hz] using hp
      simpa [hz] using (Move.wholeMul (B:=B) (M:=M) (M^q*X) (Nat.mul_pos hspos hxp))
  have htarget : 0<A*J+M*X := by
    by_cases hA : 0<A
    · have e := Nat.mul_pos hA hj; omega
    · have hz : A=0 := by omega
      have hxp : 0<X := by simpa [hz] using hp
      have e := Nat.mul_pos hm hxp; omega
  have h1 := whole_power_mul (B:=B) hm hp q
  have h3 := whole_power_div (B:=B) hm htarget q
  rw [hstart] at h1
  rw [hend] at h3
  exact (h1.trans (Steps.single hstep)).trans h3

/-- Complete exact-length one-digit simulation, with the two number-theoretic
    alignment equalities as hypotheses. -/
theorem bounded_digit_mul {B M J L q A X C t r p : Nat}
    (hb : 2≤B) (hm : 0<M) (hj : 0<J) (hL : 0<L)
    (hbase : B^L=M^q*J) (halign : M^r*J^t=B^p)
    (hx : X<J) (hC : C<J^t) (hp : 0<A*J+X) :
    Steps B M (r+(q+1+q)+r) ((A*J+X)*J^t+C) ((A*J+M*X)*J^t+C) := by
  have htarget : 0<A*J+M*X := by
    by_cases hA : 0<A
    · have e := Nat.mul_pos hA hj; omega
    · have hz : A=0 := by omega
      have hxp : 0<X := by simpa [hz] using hp
      have e := Nat.mul_pos hm hxp; omega
  exact bounded_alignment hb hm hj hp htarget hC halign (suffix_digit_mul hm hj hL hbase hx hp)

/-- The arithmetic equalities needed for the commensurate alignment. -/
theorem commensurate_alignment {C b k t r p : Nat} (h : k*r+t=b*p) :
    (C^k)^r*C^t=(C^b)^p := by
  rw [← Nat.pow_mul, ← Nat.pow_add, h, Nat.pow_mul]

theorem commensurate_base {C b k L q : Nat} (h : b*L=k*q+1) :
    (C^b)^L=(C^k)^q*C := by
  rw [← Nat.pow_mul, h, Nat.pow_add, Nat.pow_mul, Nat.pow_one]

/-- Reversal of the scaling bridge for a literal prefix division. -/
theorem bounded_prefix_div {B M J r t p U C : Nat}
    (hb : 2≤B) (hm : 0<M) (hj : 0<J) (hu : 0<U)
    (hC : C<J^t) (halign : M^r*J^t=B^p) :
    Steps B M (r+1+r) ((M*U)*J^t+C) (U*J^t+C) :=
  bounded_alignment hb hm hj (Nat.mul_pos hm hu) hu hC halign
    (Steps.single (Move.wholeDiv U hu))

theorem bounded_prefix_mul {B M J r t p U C : Nat}
    (hb : 2≤B) (hm : 0<M) (hj : 0<J) (hu : 0<U)
    (hC : C<J^t) (halign : M^r*J^t=B^p) :
    Steps B M (r+1+r) (U*J^t+C) ((M*U)*J^t+C) :=
  bounded_alignment hb hm hj hu (Nat.mul_pos hm hu) hC halign
    (Steps.single (Move.wholeMul U hu))

theorem suffix_digit_div {B M J L q A Y : Nat}
    (hm : 0<M) (hj : 0<J) (hL : 0<L) (hbase : B^L=M^q*J)
    (hy : M*Y<J) (hp : 0<A*J+Y) :
    Steps B M (q+1+q) (A*J+M*Y) (A*J+Y) := by
  have hspos : 0<M^q := Nat.pow_pos hm
  have hY : M*(M^q*Y)<B^L := by
    rw [hbase, show M*(M^q*Y)=M^q*(M*Y) by ac_rfl]
    exact Nat.mul_lt_mul_of_pos_left hy hspos
  have hstart : M^q*(A*J+M*Y)=A*B^L+M*(M^q*Y) := by
    rw [hbase, Nat.mul_add]; ac_rfl
  have hend : M^q*(A*J+Y)=A*B^L+M^q*Y := by
    rw [hbase, Nat.mul_add]; ac_rfl
  have hstep : Move B M (A*B^L+M*(M^q*Y)) (A*B^L+M^q*Y) := by
    by_cases hA : 0<A
    · have h := Move.blockDiv (B:=B) (M:=M) A (M^q*Y) 0 0 L hL hY (by simp) (Or.inl hA)
      simpa using h
    · have hz : A=0 := by omega
      have hyp : 0<Y := by simpa [hz] using hp
      simpa [hz] using (Move.wholeDiv (B:=B) (M:=M) (M^q*Y) (Nat.mul_pos hspos hyp))
  have hsource : 0<A*J+M*Y := by
    by_cases hA : 0<A
    · have e := Nat.mul_pos hA hj; omega
    · have hz : A=0 := by omega
      have hyp : 0<Y := by simpa [hz] using hp
      have e := Nat.mul_pos hm hyp; omega
  have h1 := whole_power_mul (B:=B) hm hsource q
  have h3 := whole_power_div (B:=B) hm hp q
  rw [hstart] at h1
  rw [hend] at h3
  exact (h1.trans (Steps.single hstep)).trans h3

theorem bounded_digit_div {B M J L q A Y C t r p : Nat}
    (hb : 2≤B) (hm : 0<M) (hj : 0<J) (hL : 0<L)
    (hbase : B^L=M^q*J) (halign : M^r*J^t=B^p)
    (hy : M*Y<J) (hC : C<J^t) (hp : 0<A*J+Y) :
    Steps B M (r+(q+1+q)+r) ((A*J+M*Y)*J^t+C) ((A*J+Y)*J^t+C) := by
  have hsource : 0<A*J+M*Y := by
    by_cases hA : 0<A
    · have e := Nat.mul_pos hA hj; omega
    · have hz : A=0 := by omega
      have hyp : 0<Y := by simpa [hz] using hp
      have e := Nat.mul_pos hm hyp; omega
  exact bounded_alignment hb hm hj hsource hp hC halign (suffix_digit_div hm hj hL hbase hy hp)

#print axioms commensurate_alignment
#print axioms commensurate_base
#print axioms bounded_prefix_div
#print axioms bounded_prefix_mul
#print axioms suffix_digit_div
#print axioms bounded_digit_div

#print axioms bounded_alignment
#print axioms suffix_digit_mul
#print axioms bounded_digit_mul

end GanahlA17Paths
