import Std

namespace GanahlA70

/-- The literal positional relation, identical to GanahlFolding.Move:
    no nonexistent leading digits; carry is part of the integer result. -/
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

inductive Reach (B M : Nat) : Nat → Nat → Prop where
  | refl (n : Nat) : Reach B M n n
  | step {n m k : Nat} : Move B M n m → Reach B M m k → Reach B M n k

theorem Reach.trans {B M n m k : Nat} (h1 : Reach B M n m) (h2 : Reach B M m k) :
    Reach B M n k := by
  induction h1 with
  | refl => exact h2
  | step h _ ih => exact Reach.step h (ih h2)

theorem Reach.single {B M n m : Nat} (h : Move B M n m) : Reach B M n m :=
  Reach.step h (Reach.refl _)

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

private theorem low_lt {B C D t s : Nat} (_hb : 2≤B) (hc : C < B^t) (hd : D < B^s) :
    C*B^s+D < B^(t+s) := by
  have h := Nat.mul_le_mul_right (B^s) (Nat.succ_le_of_lt hc)
  rw [Nat.succ_mul] at h
  rw [Nat.pow_add]
  omega

/-- Whole-prefix multiplication, with any fixed lower suffix. -/
theorem prefix_mul {B M X D s : Nat} (hb : 2≤B) (hx : 0<X) (hd : D < B^s) :
    Move B M (X*B^s+D) (M*X*B^s+D) := by
  obtain ⟨l,hl,htop,hlt⟩ := width hb hx
  simpa using (Move.blockMul (B:=B) (M:=M) 0 X D s l hl hlt hd (Or.inr htop))

/-- Exact whole-prefix division. -/
theorem prefix_div {B M X D s : Nat} (hb : 2≤B) (hm : 0<M) (hx : 0<X) (hd : D < B^s) :
    Move B M (M*X*B^s+D) (X*B^s+D) := by
  obtain ⟨l,hl,htop,hlt⟩ := width hb (Nat.mul_pos hm hx)
  simpa using (Move.blockDiv (B:=B) (M:=M) 0 X D s l hl hlt hd (Or.inr htop))

/-- Literal moves lift to the highest prefix at an arbitrary position. -/
theorem move_prefix {B M n m : Nat} (hb : 2≤B) (hm : 0<M) (h : Move B M n m)
    {s D : Nat} (hd : D < B^s) : Move B M (n*B^s+D) (m*B^s+D) := by
  cases h with
  | wholeMul n hn => exact prefix_mul hb hn hd
  | wholeDiv n hn => exact prefix_div hb hm hn hd
  | blockMul A X C t l hl hx hc htop =>
    have hp := Move.blockMul (B:=B) (M:=M) A X (C*B^s+D) (t+s) l hl hx (low_lt hb hc hd) htop
    simpa only [Nat.pow_add, Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.add_assoc, Nat.mul_comm, Nat.mul_left_comm, Nat.add_comm, Nat.add_left_comm] using hp
  | blockDiv A Y C t l hl hx hc htop =>
    have hp := Move.blockDiv (B:=B) (M:=M) A Y (C*B^s+D) (t+s) l hl hx (low_lt hb hc hd) htop
    simpa only [Nat.pow_add, Nat.add_mul, Nat.mul_add, Nat.mul_assoc, Nat.add_assoc, Nat.mul_comm, Nat.mul_left_comm, Nat.add_comm, Nat.add_left_comm] using hp

theorem reach_prefix {B M n m : Nat} (hb : 2≤B) (hm : 0<M) (h : Reach B M n m)
    {s D : Nat} (hd : D < B^s) : Reach B M (n*B^s+D) (m*B^s+D) := by
  induction h with
  | refl => exact Reach.refl _
  | step h _ ih => exact Reach.step (move_prefix hb hm h hd) ih

theorem whole_power_mul {B M n : Nat} (hm : 0<M) (hn : 0<n) (k : Nat) :
    Reach B M n (M^k*n) := by
  induction k with
  | zero => simp [Reach.refl]
  | succ k ih =>
    rw [Nat.pow_succ, Nat.mul_comm (M^k) M, Nat.mul_assoc]
    exact ih.trans (Reach.single (Move.wholeMul _ (Nat.mul_pos (Nat.pow_pos hm) hn)))

theorem whole_power_div {B M n : Nat} (hm : 0<M) (hn : 0<n) (k : Nat) :
    Reach B M (M^k*n) n := by
  induction k with
  | zero => simp [Reach.refl]
  | succ k ih =>
    rw [Nat.pow_succ, Nat.mul_comm (M^k) M, Nat.mul_assoc]
    exact Reach.step (Move.wholeDiv _ (Nat.mul_pos (Nat.pow_pos hm) hn)) ih

/-- The small modular-prefix construction's exact literal path.
    Number-theoretic existence of A,A',x is established analytically. -/
theorem modular_prefix_seed {B M x A A' C e q : Nat}
    (hb : 2≤B) (hm : 0<M) (hx : 0<x) (hc : C<B^e)
    (henc : M*x=A*B^e+C) (hcon : A'=A+M*q)
    (ha : Reach B M A A') : Reach B M x (x+q*B^e) := by
  have h1 := Reach.single (Move.wholeMul (B:=B) (M:=M) x hx)
  rw [henc] at h1
  have h2 := reach_prefix hb hm ha hc
  have he : A'*B^e+C = M*(x+q*B^e) := by
    rw [hcon, Nat.add_mul, Nat.mul_add, henc]
    ac_rfl
  rw [he] at h2
  exact h1.trans (h2.trans (Reach.single (Move.wholeDiv _ (by omega))))

/-- Leading-prefix multiplication after whole scaling, used to create A'. -/
theorem modular_prefix_grow {B M A X C t j : Nat}
    (hb : 2≤B) (hm : 0<M) (ha : 0<A) (hx : 0<X) (hc : C<B^t)
    (henc : M^j*A=X*B^t+C) : Reach B M A (M*X*B^t+C) := by
  have h1 := whole_power_mul (B:=B) hm ha j
  rw [henc] at h1
  exact h1.trans (Reach.single (prefix_mul hb hx hc))

private theorem scaled_base_pow {B M J L k : Nat} (hbase : B^L=M^k*J) (s : Nat) :
    B^(L*s)=M^(k*s)*J^s := by
  rw [Nat.pow_mul, hbase, Nat.mul_pow, ← Nat.pow_mul]

private theorem suffix_mul_sim {B M J L k A X l : Nat}
    (_hb : 2≤B) (hm : 0<M) (hj : 0<J) (hL : 0<L) (hl : 0<l)
    (hbase : B^L=M^k*J) (hx : X<J^l) (hp : 0<A*J^l+X) :
    Reach B M (A*J^l+X) (A*J^l+M*X) := by
  have hsc := scaled_base_pow hbase l
  have hspos : 0<M^(k*l) := Nat.pow_pos hm
  have hX : M^(k*l)*X<B^(L*l) := by
    rw [hsc]
    exact Nat.mul_lt_mul_of_pos_left hx hspos
  have hstart : M^(k*l)*(A*J^l+X)=A*B^(L*l)+M^(k*l)*X := by
    rw [hsc, Nat.mul_add]; ac_rfl
  have hend : M^(k*l)*(A*J^l+M*X)=A*B^(L*l)+M*(M^(k*l)*X) := by
    rw [hsc, Nat.mul_add]; ac_rfl
  have hstep : Move B M (A*B^(L*l)+M^(k*l)*X) (A*B^(L*l)+M*(M^(k*l)*X)) := by
    by_cases hA : 0<A
    · have h := Move.blockMul (B:=B) (M:=M) A (M^(k*l)*X) 0 0 (L*l) (Nat.mul_pos hL hl) hX (by simp) (Or.inl hA)
      simpa using h
    · have hz : A=0 := by omega
      have hxp : 0<X := by simpa [hz] using hp
      simpa [hz] using (Move.wholeMul (B:=B) (M:=M) (M^(k*l)*X) (Nat.mul_pos hspos hxp))
  have htarget : 0<A*J^l+M*X := by
    by_cases hA : 0<A
    · have e := Nat.mul_pos hA (Nat.pow_pos (n:=l) hj); omega
    · have hz : A=0 := by omega
      have hxp : 0<X := by simpa [hz] using hp
      have e := Nat.mul_pos hm hxp; omega
  have h1 := whole_power_mul (B:=B) hm hp (k*l)
  have h3 := whole_power_div (B:=B) hm htarget (k*l)
  rw [hstart] at h1
  rw [hend] at h3
  exact h1.trans (Reach.step hstep h3)

private theorem suffix_div_sim {B M J L k A Y l : Nat}
    (_hb : 2≤B) (hm : 0<M) (hj : 0<J) (hL : 0<L) (hl : 0<l)
    (hbase : B^L=M^k*J) (hx : M*Y<J^l) (hp : 0<A*J^l+M*Y) :
    Reach B M (A*J^l+M*Y) (A*J^l+Y) := by
  have hsc := scaled_base_pow hbase l
  have hspos : 0<M^(k*l) := Nat.pow_pos hm
  have hX : M*(M^(k*l)*Y)<B^(L*l) := by
    rw [hsc, ← Nat.mul_assoc, Nat.mul_comm M (M^(k*l)), Nat.mul_assoc]
    exact Nat.mul_lt_mul_of_pos_left hx hspos
  have hstart : M^(k*l)*(A*J^l+M*Y)=A*B^(L*l)+M*(M^(k*l)*Y) := by
    rw [hsc, Nat.mul_add]; ac_rfl
  have hend : M^(k*l)*(A*J^l+Y)=A*B^(L*l)+M^(k*l)*Y := by
    rw [hsc, Nat.mul_add]; ac_rfl
  have hstep : Move B M (A*B^(L*l)+M*(M^(k*l)*Y)) (A*B^(L*l)+M^(k*l)*Y) := by
    by_cases hA : 0<A
    · have h := Move.blockDiv (B:=B) (M:=M) A (M^(k*l)*Y) 0 0 (L*l) (Nat.mul_pos hL hl) hX (by simp) (Or.inl hA)
      simpa using h
    · have hz : A=0 := by omega
      have hyp : 0<Y := by
        by_cases hy : Y=0
        · simp [hz,hy] at hp
        · omega
      simpa [hz] using (Move.wholeDiv (B:=B) (M:=M) (M^(k*l)*Y) (Nat.mul_pos hspos hyp))
  have htarget : 0<A*J^l+Y := by
    by_cases hA : 0<A
    · have e := Nat.mul_pos hA (Nat.pow_pos (n:=l) hj); omega
    · have hz : A=0 := by omega
      by_cases hy : Y=0
      · simp [hz,hy] at hp
      · omega
  have h1 := whole_power_mul (B:=B) hm hp (k*l)
  have h3 := whole_power_div (B:=B) hm htarget (k*l)
  rw [hstart] at h1
  rw [hend] at h3
  exact h1.trans (Reach.step hstep h3)

/-- Prefix positivity for a legal move, in either multiplication or division. -/
private theorem block_pos {J A X l : Nat} (hj : 0<J) (htop : 0<A ∨ J^(l-1)≤X) :
    0<A*J^l+X := by
  rcases htop with ha|hx
  · have h := Nat.mul_pos ha (Nat.pow_pos (n:=l) hj); omega
  · have h := Nat.pow_pos (n:=l-1) hj; omega

private theorem scale_block_eq {B M J L k A X C t l : Nat}
    (hbase : B^L=M^k*J) :
    M^(k*t)*(A*J^(t+l)+X*J^t+C)=(A*J^l+X)*B^(L*t)+M^(k*t)*C := by
  rw [scaled_base_pow hbase t, Nat.pow_add, Nat.mul_add, Nat.mul_add, Nat.add_mul]
  ac_rfl

/-- Every literal move in J=B^L/M^k simulates in B. -/
theorem effective_move {B M J L k n m : Nat} (hb : 2≤B) (hm : 0<M) (hj : 2≤J)
    (hL : 0<L) (hbase : B^L=M^k*J) (h : Move J M n m) : Reach B M n m := by
  cases h with
  | wholeMul n hn => exact Reach.single (Move.wholeMul _ hn)
  | wholeDiv n hn => exact Reach.single (Move.wholeDiv _ hn)
  | blockMul A X C t l hl hx hc htop =>
    have hp := block_pos (by omega : 0<J) htop
    have hpre := suffix_mul_sim hb hm (by omega : 0<J) hL hl hbase hx hp
    have hlow : M^(k*t)*C<B^(L*t) := by
      rw [scaled_base_pow hbase t]
      exact Nat.mul_lt_mul_of_pos_left hc (Nat.pow_pos hm)
    have hstep := reach_prefix hb hm hpre hlow
    have hn : 0<A*J^(t+l)+X*J^t+C := by
      have he : A*J^(t+l)+X*J^t+C=(A*J^l+X)*J^t+C := by
        rw [Nat.pow_add, Nat.add_mul]; ac_rfl
      rw [he]
      have ep := Nat.mul_pos hp (Nat.pow_pos (n:=t) (by omega : 0<J)); omega
    have hmp : 0<A*J^l+M*X := by
      rcases htop with ha|hx
      · have ep := Nat.mul_pos ha (Nat.pow_pos (n:=l) (by omega : 0<J)); omega
      · have ep := Nat.mul_pos hm (show 0<X from Nat.lt_of_lt_of_le (Nat.pow_pos (by omega : 0<J)) hx); omega
    have hn' : 0<A*J^(t+l)+M*X*J^t+C := by
      have he : A*J^(t+l)+M*X*J^t+C=(A*J^l+M*X)*J^t+C := by
        rw [Nat.pow_add, Nat.add_mul]; ac_rfl
      rw [he]
      have ep := Nat.mul_pos hmp (Nat.pow_pos (n:=t) (by omega : 0<J)); omega
    have h1 := whole_power_mul (B:=B) hm hn (k*t)
    have h3 := whole_power_div (B:=B) hm hn' (k*t)
    rw [scale_block_eq hbase] at h1
    rw [scale_block_eq hbase] at h3
    exact h1.trans (hstep.trans h3)
  | blockDiv A Y C t l hl hx hc htop =>
    have hp := block_pos (by omega : 0<J) htop
    have hpre := suffix_div_sim hb hm (by omega : 0<J) hL hl hbase hx hp
    have hlow : M^(k*t)*C<B^(L*t) := by
      rw [scaled_base_pow hbase t]
      exact Nat.mul_lt_mul_of_pos_left hc (Nat.pow_pos hm)
    have hstep := reach_prefix hb hm hpre hlow
    have hn : 0<A*J^(t+l)+M*Y*J^t+C := by
      have he : A*J^(t+l)+M*Y*J^t+C=(A*J^l+M*Y)*J^t+C := by
        rw [Nat.pow_add, Nat.add_mul]; ac_rfl
      rw [he]
      have ep := Nat.mul_pos hp (Nat.pow_pos (n:=t) (by omega : 0<J)); omega
    have hmp : 0<A*J^l+Y := by
      rcases htop with ha|hx
      · have ep := Nat.mul_pos ha (Nat.pow_pos (n:=l) (by omega : 0<J)); omega
      · by_cases hy : Y=0
        · have ep := Nat.pow_pos (n:=l-1) (by omega : 0<J)
          simp [hy] at hx
          omega
        · omega
    have hn' : 0<A*J^(t+l)+Y*J^t+C := by
      have he : A*J^(t+l)+Y*J^t+C=(A*J^l+Y)*J^t+C := by
        rw [Nat.pow_add, Nat.add_mul]; ac_rfl
      rw [he]
      have ep := Nat.mul_pos hmp (Nat.pow_pos (n:=t) (by omega : 0<J)); omega
    have h1 := whole_power_mul (B:=B) hm hn (k*t)
    have h3 := whole_power_div (B:=B) hm hn' (k*t)
    rw [scale_block_eq hbase] at h1
    rw [scale_block_eq hbase] at h3
    exact h1.trans (hstep.trans h3)

/-- The effective-base transfer for complete directed paths. -/
theorem effective_reach {B M J L k n m : Nat} (hb : 2≤B) (hm : 0<M) (hj : 2≤J)
    (hL : 0<L) (hbase : B^L=M^k*J) (h : Reach J M n m) : Reach B M n m := by
  induction h with
  | refl => exact Reach.refl _
  | step h _ ih => exact (effective_move hb hm hj hL hbase h).trans ih

/-- Each literal block move can be embedded in a sufficiently wide low window. -/
private theorem block_mul_window {B M A X C t l e P : Nat}
    (hl : 0<l) (hx : X<B^l) (hc : C<B^t)
    (htop : 0<A ∨ B^(l-1)≤X) (he : t+l≤e) :
    Move B M (P*B^e+(A*B^(t+l)+X*B^t+C))
             (P*B^e+(A*B^(t+l)+M*X*B^t+C)) := by
  have ht : 0<P*B^(e-(t+l))+A ∨ B^(l-1)≤X := by omega
  have h := Move.blockMul (B:=B) (M:=M) (P*B^(e-(t+l))+A) X C t l hl hx hc ht
  rw [Nat.add_mul, Nat.mul_assoc P, ← Nat.pow_add, Nat.sub_add_cancel he] at h
  simpa only [Nat.add_assoc] using h

private theorem block_div_window {B M A Y C t l e P : Nat}
    (hl : 0<l) (hx : M*Y<B^l) (hc : C<B^t)
    (htop : 0<A ∨ B^(l-1)≤M*Y) (he : t+l≤e) :
    Move B M (P*B^e+(A*B^(t+l)+M*Y*B^t+C))
             (P*B^e+(A*B^(t+l)+Y*B^t+C)) := by
  have ht : 0<P*B^(e-(t+l))+A ∨ B^(l-1)≤M*Y := by omega
  have h := Move.blockDiv (B:=B) (M:=M) (P*B^(e-(t+l))+A) Y C t l hl hx hc ht
  rw [Nat.add_mul, Nat.mul_assoc P, ← Nat.pow_add, Nat.sub_add_cancel he] at h
  simpa only [Nat.add_assoc] using h

private theorem move_window {B M n m : Nat} (hb : 2≤B) (hm : 0<M)
    (h : Move B M n m) : ∃ f, ∀ e≥f, ∀ P,
      Move B M (P*B^e+n) (P*B^e+m) := by
  cases h with
  | wholeMul n hn =>
    obtain ⟨l,hl,htop,hlt⟩ := width hb hn
    refine ⟨l, ?_⟩
    intro e he P
    have h := block_mul_window (B:=B) (M:=M) (A:=0) (X:=n) (C:=0) (t:=0) (P:=P) hl hlt (by simp) (Or.inr htop) (by omega : 0+l≤e)
    simpa using h
  | wholeDiv n hn =>
    obtain ⟨l,hl,htop,hlt⟩ := width hb (Nat.mul_pos hm hn)
    refine ⟨l, ?_⟩
    intro e he P
    have h := block_div_window (B:=B) (M:=M) (A:=0) (C:=0) (t:=0) (P:=P) hl hlt (by simp) (Or.inr htop) (by omega : 0+l≤e)
    simpa using h
  | blockMul A X C t l hl hx hc htop =>
    exact ⟨t+l, fun _ he _ => block_mul_window hl hx hc htop he⟩
  | blockDiv A Y C t l hl hx hc htop =>
    exact ⟨t+l, fun _ he _ => block_div_window hl hx hc htop he⟩

/-- A fixed finite path works in any sufficiently wide low window, uniformly
    in the outer prefix. No implicit multiplication of nonexistent digits. -/
theorem reach_window {B M n m : Nat} (hb : 2≤B) (hm : 0<M)
    (h : Reach B M n m) : ∃ f, ∀ e≥f, ∀ P,
      Reach B M (P*B^e+n) (P*B^e+m) := by
  induction h with
  | refl => exact ⟨0,fun _ _ _ => Reach.refl _⟩
  | step h _ ih =>
    obtain ⟨f,hf⟩ := move_window hb hm h
    obtain ⟨g,hg⟩ := ih
    exact ⟨max f g,fun e he P => Reach.step (hf e (by omega) P) (hg e (by omega) P)⟩

/-- One high-window multiplication, allowing carries but retaining the low e digits. -/
private theorem window_mul {B M P z x e l : Nat} (hb : 2≤B)
    (hl : 0<l) (hz : z<B^l) (hx : x<B^e) :
    Reach B M (P*B^(e+l)+z*B^e+x) (P*B^(e+l)+M*z*B^e+x) := by
  by_cases hp : 0<P
  · exact Reach.single (Move.blockMul P z x e l hl hz hx (Or.inl hp))
  · have hP : P=0 := by omega
    by_cases hzp : 0<z
    · simpa [hP] using Reach.single (prefix_mul (M:=M) hb hzp hx)
    · have hzz : z=0 := by omega
      simp [hzz,Reach.refl]

private theorem carry_eq (B M P z x e l : Nat) :
    P*B^(e+l)+M*z*B^e+x =
      (P+M*z/B^l)*B^(e+l)+(M*z%B^l)*B^e+x := by
  rw [Nat.pow_add, Nat.add_mul]
  have he := Nat.div_add_mod (M*z) (B^l)
  have hf : (M*z/B^l)*B^l+M*z%B^l=M*z := by simpa [Nat.mul_comm] using he
  calc
    P*(B^e*B^l)+M*z*B^e+x = P*(B^e*B^l)+((M*z/B^l)*B^l+M*z%B^l)*B^e+x := by rw [hf]
    _ = _ := by rw [Nat.add_mul]; ac_rfl

def carry (W M z : Nat) : Nat → Nat × Nat
  | 0 => (0,z)
  | k+1 => let (a,r) := carry W M z k; (a+M*r/W,M*r%W)

private theorem carry_remainder {W M z : Nat} (hz : z<W) (k : Nat) :
    (carry W M z k).2=(M^k*z)%W := by
  induction k with
  | zero => simp [carry,Nat.mod_eq_of_lt hz]
  | succ k ih =>
    simp only [carry,ih,Nat.pow_succ]
    rw [Nat.mul_comm (M^k) M, Nat.mul_assoc, Nat.mul_mod_mod]

private theorem carry_nondec {W M z : Nat} (_hw : 0<W) (hm : 1≤M) (k : Nat) :
    z≤(carry W M z k).1*W+(carry W M z k).2 := by
  induction k with
  | zero => simp [carry]
  | succ k ih =>
    simp only [carry,Nat.add_mul]
    have he := Nat.div_add_mod (M*(carry W M z k).2) W
    have he' : (M*(carry W M z k).2/W)*W+(M*(carry W M z k).2)%W = M*(carry W M z k).2 := by simpa [Nat.mul_comm] using he
    have hm' : (carry W M z k).2 ≤ M*(carry W M z k).2 := by
      simpa using Nat.mul_le_mul_right (carry W M z k).2 hm
    omega

private theorem carry_path {B M P z x e l : Nat} (hb : 2≤B) (hl : 0<l)
    (hz : z<B^l) (hx : x<B^e) (k : Nat) :
    Reach B M (P*B^(e+l)+z*B^e+x)
      ((P+(carry (B^l) M z k).1)*B^(e+l)+(carry (B^l) M z k).2*B^e+x) := by
  induction k with
  | zero => simp [carry,Reach.refl]
  | succ k ih =>
    have hpos : 0<B^l := Nat.pow_pos (by omega)
    have hlt : (carry (B^l) M z k).2<B^l := by rw [carry_remainder hz]; exact Nat.mod_lt _ hpos
    have hs := window_mul (M:=M) (P:=P+(carry (B^l) M z k).1) hb hl hlt hx
    rw [carry_eq] at hs
    exact ih.trans (by simpa only [carry,Nat.add_assoc] using hs)

/-- Nilpotent high-window clearing makes a single strict suffix-preserving
    increase into a repeatable positive translation. The path is literal. -/
theorem local_seed_translation {B M x q e : Nat} (hb : 2≤B) (hm : 2≤M)
    (hx : x<B^e) (hq : 0<q) (hs : ∀ l, ∃ K, B^l ∣ M^K)
    (h : Reach B M x (x+q*B^e)) : ∃ D, 0<D ∧ ∀ k, Reach B M x (x+k*D) := by
  obtain ⟨f,hf⟩ := reach_window hb (by omega) h
  let l := f+q+1
  have hl : 0<l := by dsimp [l]; omega
  have hle : f≤e+l := by dsimp [l]; omega
  have hq' : q<B^l := by
    have hlt := Nat.lt_pow_self (n:=q) (by omega : 1<B)
    exact Nat.lt_of_lt_of_le hlt (Nat.pow_le_pow_right (by omega) (by dsimp [l]; omega))
  obtain ⟨K,hK⟩ := hs l
  let a := (carry (B^l) M q K).1
  have hr : (carry (B^l) M q K).2=0 := by
    rw [carry_remainder hq']
    exact Nat.mod_eq_zero_of_dvd (Nat.dvd_mul_right_of_dvd hK q)
  have ha : 0<a := by
    have hnd := carry_nondec (W:=B^l) (M:=M) (z:=q) (Nat.pow_pos (by omega)) (by omega) K
    rw [hr] at hnd
    change q≤a*B^l+0 at hnd
    by_cases haz : a=0
    · simp [haz] at hnd; omega
    · omega
  let D := a*B^(e+l)
  have hD : 0<D := Nat.mul_pos ha (Nat.pow_pos (by omega))
  have hrepeat (P : Nat) : Reach B M (P*B^(e+l)+x) ((P+a)*B^(e+l)+x) := by
    have h1 := hf (e+l) hle P
    have h2 := carry_path (M:=M) (P:=P) hb hl hq' hx K
    rw [hr] at h2
    change Reach B M (P*B^(e+l)+q*B^e+x) ((P+a)*B^(e+l)+0*B^e+x) at h2
    simp only [Nat.zero_mul,Nat.add_zero] at h2
    exact h1.trans (by simpa only [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using h2)
  refine ⟨D,hD,?_⟩
  intro k
  induction k with
  | zero => simp [Reach.refl]
  | succ k ih =>
    have hs := hrepeat (k*a)
    have h1 : k*a*B^(e+l)+x=x+k*D := by dsimp [D]; ac_rfl
    have h2 : (k*a+a)*B^(e+l)+x=x+(k+1)*D := by dsimp [D]; rw [Nat.add_mul,Nat.add_mul,Nat.one_mul]; ac_rfl
    rw [h1,h2] at hs
    exact ih.trans hs

end GanahlA70

#print axioms GanahlA70.modular_prefix_seed
#print axioms GanahlA70.modular_prefix_grow

#print axioms GanahlA70.effective_reach

#print axioms GanahlA70.reach_window
#print axioms GanahlA70.local_seed_translation
