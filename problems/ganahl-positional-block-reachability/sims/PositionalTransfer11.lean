import Std

namespace PositionalTransfer11

/-- The selected leading digit must exist. Whole operations abbreviate legal
    whole-number blocks. -/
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

/-- Truncate a padded positive top block until the leading digit exists. -/
theorem trim_width {B X l : Nat} (hB : 2 ≤ B) (hX : 0 < X)
    (hl : 0 < l) (hx : X < B^l) :
    ∃ k, 0 < k ∧ k ≤ l ∧ X < B^k ∧ B^(k-1) ≤ X := by
  by_cases h : B^(l-1) ≤ X
  · exact ⟨l, hl, Nat.le_refl _, hx, h⟩
  · have hh : X < B^(l-1) := by omega
    have hl' : 0 < l-1 := by
      by_cases hz : l-1 = 0
      · rw [hz, Nat.pow_zero] at hh
        omega
      · omega
    obtain ⟨k, hk, hkl, hkx, hlead⟩ := trim_width hB hX hl' hh
    exact ⟨k, hk, by omega, hkx, hlead⟩
termination_by l

/-- Padded blocks are admissible as paths: truncate only if there is no prefix;
    an all-zero selected value changes nothing. -/
theorem block_mul_padded {B M A X C t l : Nat} (hB : 2 ≤ B)
    (hl : 0 < l) (hx : X < B^l) (hc : C < B^t) :
    Reach B M (A*B^(t+l)+X*B^t+C) (A*B^(t+l)+M*X*B^t+C) := by
  by_cases ha : 0 < A
  · exact Reach.single (Move.blockMul A X C t l hl hx hc (Or.inl ha))
  · have ea : A = 0 := by omega
    subst A
    by_cases hz : X=0
    · subst X; simp only [Nat.mul_zero, Nat.zero_mul, Nat.zero_add]; exact Reach.refl _
    · obtain ⟨k, hk, _, hfit, hlead⟩ := trim_width hB (by omega : 0 < X) hl hx
      have h := Reach.single (Move.blockMul (B := B) (M := M) 0 X C t k hk hfit hc (Or.inr hlead))
      simpa only [Nat.zero_mul, Nat.zero_add] using h

theorem block_div_padded {B M A Y C t l : Nat} (hB : 2 ≤ B) (hM : 2 ≤ M)
    (hl : 0 < l) (hx : M*Y < B^l) (hc : C < B^t) :
    Reach B M (A*B^(t+l)+M*Y*B^t+C) (A*B^(t+l)+Y*B^t+C) := by
  by_cases ha : 0 < A
  · exact Reach.single (Move.blockDiv A Y C t l hl hx hc (Or.inl ha))
  · have ea : A = 0 := by omega
    subst A
    by_cases hz : Y=0
    · subst Y; simp only [Nat.mul_zero, Nat.zero_mul, Nat.zero_add]; exact Reach.refl _
    · obtain ⟨k, hk, _, hfit, hlead⟩ := trim_width hB (Nat.mul_pos (by omega : 0 < M) (by omega : 0 < Y)) hl hx
      have h := Reach.single (Move.blockDiv (B := B) (M := M) 0 Y C t k hk hfit hc (Or.inr hlead))
      simpa only [Nat.zero_mul, Nat.zero_add] using h

theorem whole_power_mul {B M n : Nat} (hM : 2 ≤ M) (hn : 0 < n) (k : Nat) :
    Reach B M n (M^k*n) := by
  induction k with
  | zero => simp [Reach.refl]
  | succ k ih =>
    rw [Nat.pow_succ, Nat.mul_comm (M^k) M, Nat.mul_assoc]
    exact ih.trans (Reach.single (Move.wholeMul _ (Nat.mul_pos (Nat.pow_pos (by omega)) hn)))

theorem whole_power_div {B M n : Nat} (hM : 2 ≤ M) (hn : 0 < n) (k : Nat) :
    Reach B M (M^k*n) n := by
  induction k with
  | zero => simp [Reach.refl]
  | succ k ih =>
    rw [Nat.pow_succ, Nat.mul_comm (M^k) M, Nat.mul_assoc]
    exact (Reach.single (Move.wholeDiv _ (Nat.mul_pos (Nat.pow_pos (by omega)) hn))).trans ih

theorem append_bound {B C s t z : Nat} (_hB : 2 ≤ B)
    (hC : C < B^t) (hz : z < B^s) : C*B^s+z < B^(t+s) := by
  have h := Nat.mul_le_mul_right (B^s) (show C+1 ≤ B^t by omega)
  rw [Nat.add_mul, Nat.one_mul] at h
  rw [Nat.pow_add]
  omega

/-- The prefix operation can also be lifted as exactly one legal move. -/
theorem lift_move_exact {B M n m : Nat} (hB : 2 ≤ B) (hM : 2 ≤ M)
    (h : Move B M n m) (s z : Nat) (hz : z < B^s) :
    Move B M (n*B^s+z) (m*B^s+z) := by
  cases h with
  | wholeMul n hn =>
    obtain ⟨l, hl, _, hf, htop⟩ := trim_width hB hn hn (Nat.lt_pow_self (by omega : 1 < B))
    have hh := Move.blockMul (B:=B) (M:=M) 0 n z s l hl hf hz (Or.inr htop)
    simpa only [Nat.zero_mul, Nat.zero_add] using hh
  | wholeDiv n hn =>
    have hp : 0 < M*m := Nat.mul_pos (by omega) hn
    obtain ⟨l, hl, _, hf, htop⟩ := trim_width hB hp hp (Nat.lt_pow_self (by omega : 1 < B))
    have hh := Move.blockDiv (B:=B) (M:=M) 0 m z s l hl hf hz (Or.inr htop)
    simpa only [Nat.zero_mul, Nat.zero_add] using hh
  | blockMul A X C t l hl hx hc htop =>
    have hh := Move.blockMul (B:=B) (M:=M) A X (C*B^s+z) (t+s) l hl hx (append_bound hB hc hz) htop
    simp only [Nat.pow_add, Nat.add_mul] at hh ⊢
    have e1 : A*(B^t*B^l)*B^s+X*B^t*B^s+C*B^s+z = A*(B^t*B^s*B^l)+X*(B^t*B^s)+(C*B^s+z) := by ac_rfl
    have e2 : A*(B^t*B^l)*B^s+M*X*B^t*B^s+C*B^s+z = A*(B^t*B^s*B^l)+M*X*(B^t*B^s)+(C*B^s+z) := by ac_rfl
    rw [e1,e2]
    exact hh
  | blockDiv A Y C t l hl hx hc htop =>
    have hh := Move.blockDiv (B:=B) (M:=M) A Y (C*B^s+z) (t+s) l hl hx (append_bound hB hc hz) htop
    simp only [Nat.pow_add, Nat.add_mul] at hh ⊢
    have e1 : A*(B^t*B^l)*B^s+M*Y*B^t*B^s+C*B^s+z = A*(B^t*B^s*B^l)+M*Y*(B^t*B^s)+(C*B^s+z) := by ac_rfl
    have e2 : A*(B^t*B^l)*B^s+Y*B^t*B^s+C*B^s+z = A*(B^t*B^s*B^l)+Y*(B^t*B^s)+(C*B^s+z) := by ac_rfl
    rw [e1,e2]
    exact hh

theorem lift_reach {B M n m : Nat} (hB : 2 ≤ B) (hM : 2 ≤ M)
    (h : Reach B M n m) (s z : Nat) (hz : z < B^s) :
    Reach B M (n*B^s+z) (m*B^s+z) := by
  induction h with
  | refl => exact Reach.refl _
  | step h _ ih => exact (Reach.single (lift_move_exact hB hM h s z hz)).trans ih

theorem whole_power_mul_any {B M n : Nat} (hM : 2 ≤ M) (k : Nat) :
    Reach B M n (M^k*n) := by
  by_cases hn : 0 < n
  · exact whole_power_mul hM hn k
  · have hn0 : n=0 := by omega
    subst n
    simp [Reach.refl]

theorem whole_power_div_any {B M n : Nat} (hM : 2 ≤ M) (k : Nat) :
    Reach B M (M^k*n) n := by
  by_cases hn : 0 < n
  · exact whole_power_div hM hn k
  · have hn0 : n=0 := by omega
    subst n
    simp [Reach.refl]

theorem scale_power {B M J L k : Nat} (h : B^L = M^k*J) (t : Nat) :
    B^(L*t) = M^(k*t)*J^t := by
  rw [Nat.pow_mul, h, Nat.mul_pow, ← Nat.pow_mul]

/-- Exact arithmetic scaling of a positional cut. -/
theorem scale_split {B M J L k : Nat} (h : B^L = M^k*J) (t A X : Nat) :
    M^(k*t)*(A*J^t+X) = A*B^(L*t)+M^(k*t)*X := by
  rw [Nat.mul_add, scale_power h]
  ac_rfl

theorem suffix_mul_transfer {B M J L k A X l : Nat} (hB : 2 ≤ B) (hM : 2 ≤ M)
    (hL : 0 < L) (h : B^L = M^k*J) (hl : 0 < l) (hx : X < J^l) :
    Reach B M (A*J^l+X) (A*J^l+M*X) := by
  have hf : M^(k*l)*X < B^(L*l) := by
    rw [scale_power h]
    exact Nat.mul_lt_mul_of_pos_left hx (Nat.pow_pos (by omega))
  have hmid := block_mul_padded (B:=B) (M:=M) (A:=A) (X:=M^(k*l)*X)
      (t:=0) (l:=L*l) (C:=0) hB (Nat.mul_pos hL hl) hf (by simp)
  simp only [Nat.zero_add, Nat.pow_zero, Nat.mul_one, Nat.add_zero] at hmid
  rw [← scale_split h l A X] at hmid
  have he : A*B^(L*l)+M*(M^(k*l)*X) = M^(k*l)*(A*J^l+M*X) := by
    rw [scale_split h]
    ac_rfl
  rw [he] at hmid
  exact (whole_power_mul_any hM (k*l)).trans (hmid.trans (whole_power_div_any hM (k*l)))

theorem suffix_div_transfer {B M J L k A Y l : Nat} (hB : 2 ≤ B) (hM : 2 ≤ M)
    (hL : 0 < L) (h : B^L = M^k*J) (hl : 0 < l) (hy : M*Y < J^l) :
    Reach B M (A*J^l+M*Y) (A*J^l+Y) := by
  have hf : M*(M^(k*l)*Y) < B^(L*l) := by
    rw [scale_power h, show M*(M^(k*l)*Y) = M^(k*l)*(M*Y) by ac_rfl]
    exact Nat.mul_lt_mul_of_pos_left hy (Nat.pow_pos (by omega))
  have hmid := block_div_padded (B:=B) (M:=M) (A:=A) (Y:=M^(k*l)*Y)
      (t:=0) (l:=L*l) (C:=0) hB hM (Nat.mul_pos hL hl) hf (by simp)
  simp only [Nat.zero_add, Nat.pow_zero, Nat.mul_one, Nat.add_zero] at hmid
  have he : A*B^(L*l)+M*(M^(k*l)*Y) = M^(k*l)*(A*J^l+M*Y) := by
    rw [scale_split h]
    ac_rfl
  rw [he, ← scale_split h l A Y] at hmid
  exact (whole_power_mul_any hM (k*l)).trans (hmid.trans (whole_power_div_any hM (k*l)))

/-- Scale only to align the lower cut, lift an arbitrary prefix path, and
    undo the scale. This preserves the untouched suffix including carries. -/
theorem align_lift {B M J L k n m C t : Nat} (hB : 2 ≤ B) (hM : 2 ≤ M)
    (h : B^L = M^k*J) (hc : C < J^t) (hp : Reach B M n m) :
    Reach B M (n*J^t+C) (m*J^t+C) := by
  have hf : M^(k*t)*C < B^(L*t) := by
    rw [scale_power h]
    exact Nat.mul_lt_mul_of_pos_left hc (Nat.pow_pos (by omega))
  have hmid := lift_reach hB hM hp (L*t) (M^(k*t)*C) hf
  rw [← scale_split h t n C, ← scale_split h t m C] at hmid
  exact (whole_power_mul_any hM (k*t)).trans (hmid.trans (whole_power_div_any hM (k*t)))

/-- A70 effective-base transfer for every legal move, not just suffixes. -/
theorem effective_move {B M J L k n m : Nat} (hB : 2 ≤ B) (hM : 2 ≤ M)
    (hL : 0 < L) (h : B^L = M^k*J) (hm : Move J M n m) :
    Reach B M n m := by
  cases hm with
  | wholeMul n hn => exact Reach.single (Move.wholeMul n hn)
  | wholeDiv n hn => exact Reach.single (Move.wholeDiv m hn)
  | blockMul A X C t l hl hx hc ht =>
    have hp := suffix_mul_transfer (B:=B) (M:=M) (J:=J) (L:=L) (k:=k) (A:=A) hB hM hL h hl hx
    have hh := align_lift hB hM h hc hp
    simp only [Nat.pow_add, Nat.add_mul] at hh ⊢
    have e1 : A*(J^t*J^l)+X*J^t+C = A*J^l*J^t+X*J^t+C := by ac_rfl
    have e2 : A*(J^t*J^l)+M*X*J^t+C = A*J^l*J^t+M*X*J^t+C := by ac_rfl
    rw [e1,e2]
    exact hh
  | blockDiv A Y C t l hl hy hc ht =>
    have hp := suffix_div_transfer (B:=B) (M:=M) (J:=J) (L:=L) (k:=k) (A:=A) hB hM hL h hl hy
    have hh := align_lift hB hM h hc hp
    simp only [Nat.pow_add, Nat.add_mul] at hh ⊢
    have e1 : A*(J^t*J^l)+M*Y*J^t+C = A*J^l*J^t+M*Y*J^t+C := by ac_rfl
    have e2 : A*(J^t*J^l)+Y*J^t+C = A*J^l*J^t+Y*J^t+C := by ac_rfl
    rw [e1,e2]
    exact hh

theorem effective_reach {B M J L k n m : Nat} (hB : 2 ≤ B) (hM : 2 ≤ M)
    (hL : 0 < L) (h : B^L = M^k*J) (hr : Reach J M n m) :
    Reach B M n m := by
  induction hr with
  | refl => exact Reach.refl _
  | step hm _ ih => exact (effective_move hB hM hL h hm).trans ih

#print axioms effective_reach
#print axioms lift_reach

/-- A path with exactly k moves, every integer strictly below H. -/
inductive BPath (B M H : Nat) : Nat → Nat → Nat → Prop where
  | refl (n : Nat) (hn : n < H) : BPath B M H n n 0
  | step {n m v k : Nat} (hn : n < H) : Move B M n m → BPath B M H m v k → BPath B M H n v (k+1)

theorem BPath.trans {B M H n m v i j : Nat} (a : BPath B M H n m i) (b : BPath B M H m v j) :
    BPath B M H n v (i+j) := by
  induction a with
  | refl => simpa using b
  | step hn hm _ ih =>
    have hh := BPath.step hn hm (ih b)
    simpa only [Nat.add_assoc, Nat.add_left_comm, Nat.add_comm] using hh

theorem BPath.mono {B M H H' n m k : Nat} (hp : BPath B M H n m k) (hle : H ≤ H') :
    BPath B M H' n m k := by
  induction hp with
  | refl n hn => exact BPath.refl n (Nat.lt_of_lt_of_le hn hle)
  | step hn hm _ ih => exact BPath.step (Nat.lt_of_lt_of_le hn hle) hm ih

theorem BPath.lift {B M H n m k : Nat} (hB : 2 ≤ B) (hM : 2 ≤ M)
    (hp : BPath B M H n m k) (d : Nat) (hd : d < B) :
    BPath B M (H*B) (n*B+d) (m*B+d) k := by
  have hb : ∀ x, x < H → x*B+d < H*B := by
    intro x hx
    have e := Nat.mul_le_mul_right B (show x+1 ≤ H by omega)
    rw [Nat.add_mul, Nat.one_mul] at e
    omega
  induction hp with
  | refl n hn => exact BPath.refl _ (hb n hn)
  | step hn hm _ ih =>
    have hh := lift_move_exact hB hM hm 1 d (by simpa using hd)
    simp only [Nat.pow_one] at hh
    exact BPath.step (hb _ hn) hh ih

/-- The positive representative of a residue. -/
def rep (D n : Nat) : Nat := if n%D=0 then D else n%D

theorem rep_bounds {D n : Nat} (hD : 0 < D) : 0 < rep D n ∧ rep D n ≤ D := by
  unfold rep
  split
  · omega
  · have h := Nat.mod_lt n hD
    omega

theorem rep_mod {D n : Nat} : rep D n % D = n % D := by
  unfold rep
  split
  · simp [*]
  · simp

/-- It is enough to store finitely many directed paths between numbers at most
    B*D+B in each residue. For every h-digit input both normalization and its
    reverse use at most K*h moves and peak strictly below H*B^h. -/
theorem finite_bridge_bound {B M D K H : Nat} (hB : 2 ≤ B) (hM : 2 ≤ M)
    (hD : 0 < D) (_hH : 0 < H)
    (bridge : ∀ u v, 0 < u → u ≤ B*D+B → 0 < v → v ≤ B*D+B → u%D=v%D →
       ∃ k, k ≤ K ∧ BPath B M H u v k)
    (h n : Nat) (hn : 0 < n) (hfit : n < B^h) :
    ∃ i j, i ≤ K*h ∧ j ≤ K*h ∧ BPath B M (H*B^h) n (rep D n) i ∧
      BPath B M (H*B^h) (rep D n) n j := by
  induction h generalizing n with
  | zero => simp at hfit; omega
  | succ h ih =>
    have r := rep_bounds (n:=n) hD
    have hlim : D ≤ B*D+B := by
      have q := Nat.mul_le_mul_right D (show 1 ≤ B by omega)
      simp at q
      omega
    have hc : H ≤ H*B^(h+1) := by
      have b : 0 < B^(h+1) := Nat.pow_pos (by omega)
      simpa using Nat.mul_le_mul_left H (show 1 ≤ B^(h+1) by omega)
    by_cases small : n < B
    · obtain ⟨i, hi, pi⟩ := bridge n (rep D n) hn (by omega) r.1 (by omega) rep_mod.symm
      obtain ⟨j, hj, pj⟩ := bridge (rep D n) n r.1 (by omega) hn (by omega) rep_mod
      have hh : K ≤ K*(h+1) := by simpa using Nat.mul_le_mul_left K (show 1 ≤ h+1 by omega)
      exact ⟨i,j,by omega,by omega,pi.mono hc,pj.mono hc⟩
    · let p := n/B
      let d := n%B
      have hp : 0 < p := Nat.div_pos (by omega) (by omega)
      have hd : d < B := Nat.mod_lt _ (by omega)
      have en : p*B+d=n := by
        dsimp [p,d]; rw [Nat.mul_comm]; exact Nat.div_add_mod _ _
      have hf : p < B^h := by
        rw [Nat.pow_succ] at hfit
        by_cases q : B^h ≤ p
        · have e := Nat.mul_le_mul_right B q
          omega
        · omega
      obtain ⟨i,j,hi,hj,pi,pj⟩ := ih p hp hf
      have pr := rep_bounds (n:=p) hD
      let u := rep D p*B+d
      have hu : 0 < u := by
        dsimp [u]; have e := Nat.mul_pos pr.1 (show 0 < B by omega); omega
      have hul : u ≤ B*D+B := by
        have e := Nat.mul_le_mul_right B pr.2
        dsimp [u]; rw [Nat.mul_comm D B] at e
        omega
      have hm : u%D=rep D n % D := by
        rw [rep_mod, ← en]
        dsimp [u]
        rw [Nat.add_mod (rep D p*B), Nat.add_mod (p*B), Nat.mul_mod (rep D p), Nat.mul_mod p, rep_mod]
      obtain ⟨a,ha,pa⟩ := bridge u (rep D n) hu hul r.1 (by omega) hm
      obtain ⟨b,hb,pb⟩ := bridge (rep D n) u r.1 (by omega) hu hul hm.symm
      have li := pi.lift hB hM d hd
      have lj := pj.lift hB hM d hd
      rw [en, Nat.mul_assoc H, ← Nat.pow_succ] at li lj
      have f := li.trans (pa.mono hc)
      have g := (pb.mono hc).trans lj
      rw [Nat.mul_succ]
      exact ⟨i+a,b+j,by omega,by omega,f,g⟩

#print axioms finite_bridge_bound

end PositionalTransfer11
