import Std

namespace GanahlFolding

/-- The suffix multiplication is a literal positional move. -/
def multiplySuffix (M L n : Nat) : Nat := n / L * L + M * (n % L)

/-- Folding means multiplying the suffix then dividing the whole integer. -/
def fold (M h n : Nat) : Nat := n / (M*h) * h + n % (M*h)

theorem suffix_mul_eq (M h n : Nat) :
    multiplySuffix M (M*h) n = M * fold M h n := by
  simp [multiplySuffix, fold, Nat.mul_add, Nat.mul_assoc, Nat.mul_comm]

theorem fold_delta (M h n : Nat) (hm : 1 ≤ M) :
    n = fold M h n + (M-1)*h*(n/(M*h)) := by
  have m : M*h = h+(M-1)*h := by
    have e : M = 1+(M-1) := by omega
    calc
      M*h = (1+(M-1))*h := congrArg (fun z => z*h) e
      _ = h+(M-1)*h := by simp [Nat.add_mul]
  calc
    n = (M*h)*(n/(M*h)) + n%(M*h) := (Nat.div_add_mod n (M*h)).symm
    _ = (h+(M-1)*h)*(n/(M*h)) + n%(M*h) := by
      exact congrArg (fun z => z*(n/(M*h)) + n%(M*h)) m
    _ = fold M h n + (M-1)*h*(n/(M*h)) := by
      simp only [Nat.add_mul, fold]
      ac_rfl

theorem fold_preserves_mod (M h n : Nat) (hm : 1 ≤ M) :
    n % ((M-1)*h) = fold M h n % ((M-1)*h) := by
  conv => lhs; rw [fold_delta M h n hm]
  simp [Nat.add_mod, Nat.mul_mod_right]

theorem fold_decreases (M h n : Nat) (hm : 2 ≤ M) (hh : 1 ≤ h)
    (hn : M*h ≤ n) : fold M h n < n := by
  have q : 0 < n/(M*h) := Nat.div_pos hn (Nat.mul_pos (by omega) (by omega))
  have d : 0 < (M-1)*h*(n/(M*h)) := Nat.mul_pos (Nat.mul_pos (by omega) (by omega)) q
  have e := fold_delta M h n (by omega)
  omega

theorem fold_lower (M h n : Nat) (hm : 2 ≤ M) (hh : 1 ≤ h)
    (hn : h ≤ n) : h ≤ fold M h n := by
  by_cases H : n < M*h
  · simp [fold, Nat.div_eq_of_lt H, Nat.mod_eq_of_lt H, hn]
  · have q : 1 ≤ n/(M*h) := Nat.div_pos (by omega) (Nat.mul_pos (by omega) (by omega))
    have e : h ≤ (n/(M*h))*h := by
      simpa using Nat.mul_le_mul_right h q
    unfold fold
    omega

/-- Canonical representative in an interval of exactly one modulus length. -/
theorem canonical_unique (D h x y : Nat)
    (hx : h ≤ x) (hxx : x < h+D) (hy : h ≤ y) (hyy : y < h+D)
    (he : x % D = y % D) : x = y := by
  have ex := Nat.div_add_mod x D
  have ey := Nat.div_add_mod y D
  by_cases eq : x/D = y/D
  · rw [eq, he] at ex
    omega
  · have neq : x/D < y/D ∨ y/D < x/D := by omega
    rcases neq with lt | lt
    · have e : D*(x/D+1) ≤ D*(y/D) := Nat.mul_le_mul_left D (by omega)
      rw [Nat.mul_add, Nat.mul_one] at e
      omega
    · have e : D*(y/D+1) ≤ D*(x/D) := Nat.mul_le_mul_left D (by omega)
      rw [Nat.mul_add, Nat.mul_one] at e
      omega

/-- A scaled congruence mod M-1 becomes a folding congruence. -/
theorem scale_congruence (M h k n b : Nat) (_hm : 1 ≤ M)
    (hs : h ∣ k) (hc : n % (M-1) = b % (M-1)) :
    (k*n) % ((M-1)*h) = (k*b) % ((M-1)*h) := by
  obtain ⟨v, rfl⟩ := hs
  have en := Nat.div_add_mod n (M-1)
  have eb := Nat.div_add_mod b (M-1)
  conv => lhs; rw [← en, Nat.mul_add]
  conv => rhs; rw [← eb, Nat.mul_add]
  have zn : (h*v*((M-1)*(n/(M-1)))) % ((M-1)*h) = 0 := by
    rw [show h*v*((M-1)*(n/(M-1))) = (v*(n/(M-1)))*((M-1)*h) by ac_rfl]
    simp
  have zb : (h*v*((M-1)*(b/(M-1)))) % ((M-1)*h) = 0 := by
    rw [show h*v*((M-1)*(b/(M-1))) = (v*(b/(M-1)))*((M-1)*h) by ac_rfl]
    simp
  calc
    _ = (h*v*(n % (M-1))) % ((M-1)*h) := by
      rw [Nat.add_mod, zn]; simp
    _ = (h*v*(b % (M-1))) % ((M-1)*h) := by rw [hc]
    _ = _ := by
      symm; rw [Nat.add_mod, zb]; simp

/-- Literal moves on positive integers. A block starting t places from the
    right has length l, value X, prefix A, suffix C. The top digit exists
    iff the prefix is nonzero or the selected block starts nonzero.
    Whole-number operations are included as equivalent shortcuts. -/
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

theorem reach_fold {B M h t n : Nat} (hm : 2 ≤ M) (hh : 1 ≤ h)
    (ht : 0 < t) (hL : B^t = M*h) (hn : M*h ≤ n) : Reach B M n (fold M h n) := by
  have qa : 0 < n/(M*h) := Nat.div_pos hn (Nat.mul_pos (by omega) (by omega))
  have rc : n%(M*h) < B^t := by rw [hL]; exact Nat.mod_lt _ (Nat.mul_pos (by omega) (by omega))
  have hstep := Move.blockMul (B := B) (M := M) (n/(M*h)) (n%(M*h)) 0 0 t ht rc (by simp) (Or.inl qa)
  simp only [Nat.zero_add, Nat.pow_zero, Nat.mul_one, Nat.add_zero] at hstep
  rw [hL] at hstep
  have hs : n/(M*h)*(M*h) + n%(M*h) = n := by
    rw [Nat.mul_comm (n/(M*h))]; exact Nat.div_add_mod _ _
  rw [hs] at hstep
  have hmul := suffix_mul_eq M h n
  unfold multiplySuffix at hmul
  rw [hmul] at hstep
  have x : h ≤ M*h := by simpa using Nat.mul_le_mul_right h (show 1 ≤ M by omega)
  have low := fold_lower M h n hm hh (Nat.le_trans x hn)
  exact Reach.step hstep (Reach.single (Move.wholeDiv _ (by omega)))

theorem canonical_reach {B M h t n : Nat} (hm : 2 ≤ M) (hh : 1 ≤ h)
    (ht : 0 < t) (hL : B^t = M*h) (hn : h ≤ n) :
    ∃ r, h ≤ r ∧ r < M*h ∧ r % ((M-1)*h) = n % ((M-1)*h) ∧ Reach B M n r := by
  by_cases H : n < M*h
  · exact ⟨n, hn, H, rfl, Reach.refl _⟩
  · have dec := fold_decreases M h n hm hh (by omega)
    obtain ⟨r, hr, hrr, he, reach⟩ := canonical_reach hm hh ht hL (fold_lower M h n hm hh hn)
    refine ⟨r, hr, hrr, ?_, (reach_fold hm hh ht hL (by omega)).trans reach⟩
    exact he.trans (fold_preserves_mod M h n (by omega)).symm
termination_by n

theorem whole_power_mul {B M n : Nat} (hm : 0 < M) (hn : 0 < n) (k : Nat) :
    Reach B M n (M^k*n) := by
  induction k with
  | zero => simp [Reach.refl]
  | succ k ih =>
    rw [Nat.pow_succ, Nat.mul_comm (M^k) M, Nat.mul_assoc]
    exact ih.trans (Reach.single (Move.wholeMul _ (Nat.mul_pos (Nat.pow_pos hm) hn)))

theorem whole_power_div {B M n : Nat} (hm : 0 < M) (hn : 0 < n) (k : Nat) :
    Reach B M (M^k*n) n := by
  induction k with
  | zero => simp [Reach.refl]
  | succ k ih =>
    rw [Nat.pow_succ, Nat.mul_comm (M^k) M, Nat.mul_assoc]
    exact Reach.step (Move.wholeDiv _ (Nat.mul_pos (Nat.pow_pos hm) hn)) ih

/-- The full sufficient condition, including the actual legal path. -/
theorem canonical_power_leads_one {B M h t k n : Nat}
    (hm : 2 ≤ M) (hh : 1 ≤ h) (ht : 0 < t) (hL : B^t = M*h)
    (hdiv : h ∣ M^k) (hk : h ≤ M^k) (hkk : M^k < M*h)
    (hn : 0 < n) (hc : n%(M-1) = 1%(M-1)) : Reach B M n 1 := by
  have mul := whole_power_mul (B := B) (M := M) (by omega) hn k
  have hh' : h ≤ M^k*n := by
    have e : M^k ≤ M^k*n := by simpa using Nat.mul_le_mul_left (M^k) (show 1 ≤ n by omega)
    omega
  obtain ⟨r, hr, hrr, he, reach⟩ := canonical_reach hm hh ht hL hh'
  have eq := scale_congruence M h (M^k) n 1 (by omega) hdiv hc
  simp only [Nat.mul_one] at eq
  have ed : M*h = h+(M-1)*h := by
    have e : M = 1+(M-1) := by omega
    calc M*h = (1+(M-1))*h := congrArg (fun z => z*h) e
         _ = _ := by simp [Nat.add_mul]
  have rpow : r = M^k := canonical_unique ((M-1)*h) h r (M^k) hr
    (by omega) hk (by omega) (he.trans eq)
  rw [rpow] at reach
  have div := whole_power_div (B := B) (M := M) (n := 1) (by omega) (by decide) k
  simp only [Nat.mul_one] at div
  exact mul.trans (reach.trans div)

/-- The arithmetic invariant holds for each literal block operation, not
    merely the folding subgraph. -/
theorem mul_congr (M x : Nat) (hm : 1 ≤ M) : (M*x)%(M-1) = x%(M-1) := by
  have e : M*x = x+(M-1)*x := by
    have f : M = 1+(M-1) := by omega
    calc M*x = (1+(M-1))*x := congrArg (fun z => z*x) f
         _ = _ := by simp [Nat.add_mul]
  rw [e, Nat.add_mod]
  simp

theorem block_congr (M a x b c : Nat) (hm : 1 ≤ M) :
    (a+M*x*b+c)%(M-1) = (a+x*b+c)%(M-1) := by
  have e : M*x*b = x*b+(M-1)*(x*b) := by
    have f : M = 1+(M-1) := by omega
    calc M*x*b = (1+(M-1))*x*b := congrArg (fun z => z*x*b) f
         _ = _ := by simp [Nat.add_mul, Nat.mul_assoc]
  rw [e]
  have f : a+(x*b+(M-1)*(x*b))+c = (a+x*b+c)+(M-1)*(x*b) := by ac_rfl
  rw [f, Nat.add_mod]
  simp

theorem Move.congr {B M n m : Nat} (h : Move B M n m) (hm : 1 ≤ M) :
    n%(M-1) = m%(M-1) := by
  cases h with
  | wholeMul => exact (mul_congr M _ hm).symm
  | wholeDiv => exact mul_congr M _ hm
  | blockMul A X C t l _ _ _ _ => exact (block_congr M (A*B^(t+l)) X (B^t) C hm).symm
  | blockDiv A Y C t l _ _ _ _ => exact block_congr M (A*B^(t+l)) Y (B^t) C hm

theorem Reach.congr {B M n m : Nat} (h : Reach B M n m) (hm : 1 ≤ M) :
    n%(M-1) = m%(M-1) := by
  induction h with
  | refl => rfl
  | step h _ ih => exact (h.congr hm).trans ih

/-- A single certified bounded seed implies the entire congruence class. -/
theorem canonical_seed_leads_one {B M h t k n r : Nat}
    (hm : 2 ≤ M) (hh : 1 ≤ h) (ht : 0 < t) (hL : B^t = M*h)
    (hdiv : h ∣ M^k) (hk : h ≤ M^k)
    (hr : h ≤ r) (hrr : r < M*h)
    (hmod : M^k % ((M-1)*h) = r % ((M-1)*h))
    (seed : Reach B M r 1) (hn : 0 < n)
    (hc : n%(M-1) = 1%(M-1)) : Reach B M n 1 := by
  have mul := whole_power_mul (B := B) (M := M) (by omega) hn k
  have hh' : h ≤ M^k*n := by
    have e : M^k ≤ M^k*n := by simpa using Nat.mul_le_mul_left (M^k) (show 1 ≤ n by omega)
    omega
  obtain ⟨u, hu, huu, he, reach⟩ := canonical_reach hm hh ht hL hh'
  have eq := scale_congruence M h (M^k) n 1 (by omega) hdiv hc
  simp only [Nat.mul_one] at eq
  have ed : M*h = h+(M-1)*h := by
    have e : M = 1+(M-1) := by omega
    calc M*h = (1+(M-1))*h := congrArg (fun z => z*h) e
         _ = _ := by simp [Nat.add_mul]
  have ur : u = r := canonical_unique ((M-1)*h) h u r hu
    (by omega) hr (by omega) (he.trans (eq.trans hmod))
  rw [ur] at reach
  exact mul.trans (reach.trans seed)

/-- A complete classification under the bounded-seed hypothesis. -/
theorem canonical_seed_iff {B M h t k r n : Nat}
    (hm : 2 ≤ M) (hh : 1 ≤ h) (ht : 0 < t) (hL : B^t = M*h)
    (hdiv : h ∣ M^k) (hk : h ≤ M^k)
    (hr : h ≤ r) (hrr : r < M*h)
    (hmod : M^k % ((M-1)*h) = r % ((M-1)*h))
    (seed : Reach B M r 1) (hn : 0 < n) :
    Reach B M n 1 ↔ n%(M-1) = 1%(M-1) := by
  constructor
  · intro H; exact H.congr (by omega)
  · intro H; exact canonical_seed_leads_one hm hh ht hL hdiv hk hr hrr hmod seed hn H

#print axioms suffix_mul_eq
#print axioms fold_delta
#print axioms fold_preserves_mod
#print axioms fold_decreases
#print axioms fold_lower
#print axioms canonical_unique
#print axioms scale_congruence
#print axioms reach_fold
#print axioms canonical_reach
#print axioms canonical_power_leads_one
#print axioms Move.congr
#print axioms Reach.congr
#print axioms canonical_seed_leads_one
#print axioms canonical_seed_iff
theorem seed_24_6 : Reach 24 6 16 1 := by
  apply Reach.step (m := 96)
  · exact Move.blockMul 0 16 0 0 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 576)
  · exact Move.blockMul 0 96 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 3456)
  · exact Move.blockMul 0 576 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 20736)
  · exact Move.blockMul 0 3456 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 55296)
  · exact Move.blockMul 1 6912 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 9216)
  · exact Move.blockDiv 0 9216 0 0 4 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1536)
  · exact Move.blockDiv 0 1536 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1216)
  · exact Move.blockDiv 2 64 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1296)
  · exact Move.blockMul 50 16 0 0 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 216)
  · exact Move.blockDiv 0 216 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 36)
  · exact Move.blockDiv 0 36 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 6)
  · exact Move.blockDiv 0 6 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 1 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_24_6 (n : Nat) (hn : 0 < n) : Reach 24 6 n 1 ↔ n%5 = 1%5 :=
  canonical_seed_iff (h := 4) (t := 1) (k := 2) (r := 16) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) seed_24_6 hn

#print axioms classification_24_6

theorem seed_192_6 : Reach 192 6 96 1 := by
  apply Reach.step (m := 576)
  · exact Move.blockMul 0 96 0 0 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 3456)
  · exact Move.blockMul 0 576 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 20736)
  · exact Move.blockMul 0 3456 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 124416)
  · exact Move.blockMul 0 20736 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 193536)
  · exact Move.blockMul 3 13824 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 185856)
  · exact Move.blockDiv 5 1536 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 184576)
  · exact Move.blockDiv 5 256 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 184896)
  · exact Move.blockMul 961 64 0 0 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 30816)
  · exact Move.blockDiv 0 30816 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 5136)
  · exact Move.blockDiv 0 5136 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 856)
  · exact Move.blockDiv 0 856 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1296)
  · exact Move.blockMul 4 88 0 0 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 216)
  · exact Move.blockDiv 0 216 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 36)
  · exact Move.blockDiv 0 36 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 6)
  · exact Move.blockDiv 0 6 0 0 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 1 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_192_6 (n : Nat) (hn : 0 < n) : Reach 192 6 n 1 ↔ n%5 = 1%5 :=
  canonical_seed_iff (h := 32) (t := 1) (k := 5) (r := 96) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) seed_192_6 hn

#print axioms classification_192_6

theorem seed_12_18 : Reach 12 18 120 1 := by
  apply Reach.step (m := 2160)
  · exact Move.blockMul 0 120 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 9504)
  · exact Move.blockMul 1 432 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 24192)
  · exact Move.blockMul 5 864 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 82944)
  · exact Move.blockMul 1 3456 0 0 4 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 4608)
  · exact Move.blockDiv 0 4608 0 0 5 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 256)
  · exact Move.blockDiv 0 256 0 0 4 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 324)
  · exact Move.blockMul 21 4 0 0 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 18)
  · exact Move.blockDiv 0 18 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 2 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_12_18 (n : Nat) (hn : 0 < n) : Reach 12 18 n 1 ↔ n%17 = 1%17 :=
  canonical_seed_iff (h := 8) (t := 2) (k := 3) (r := 120) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) seed_12_18 hn

#print axioms classification_12_18

theorem seed_18_12 : Reach 18 12 243 1 := by
  apply Reach.step (m := 342)
  · exact Move.blockMul 13 9 0 0 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 540)
  · exact Move.blockMul 1 18 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 45)
  · exact Move.blockDiv 0 45 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 144)
  · exact Move.blockMul 2 9 0 0 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 12)
  · exact Move.blockDiv 0 12 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 1 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_18_12 (n : Nat) (hn : 0 < n) : Reach 18 12 n 1 ↔ n%11 = 1%11 :=
  canonical_seed_iff (h := 27) (t := 2) (k := 3) (r := 243) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) seed_18_12 hn

#print axioms classification_18_12

theorem seed_48_6 : Reach 48 6 16 1 := by
  apply Reach.step (m := 96)
  · exact Move.blockMul 0 16 0 0 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 576)
  · exact Move.blockMul 0 96 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 3456)
  · exact Move.blockMul 0 576 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 9216)
  · exact Move.blockMul 1 1152 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1536)
  · exact Move.blockDiv 0 1536 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 256)
  · exact Move.blockDiv 0 256 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1456)
  · exact Move.blockMul 0 5 16 1 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 8736)
  · exact Move.blockMul 0 1456 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 7216)
  · exact Move.blockDiv 3 304 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1216)
  · exact Move.blockDiv 0 25 16 1 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1296)
  · exact Move.blockMul 25 16 0 0 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 216)
  · exact Move.blockDiv 0 216 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 36)
  · exact Move.blockDiv 0 36 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 6)
  · exact Move.blockDiv 0 6 0 0 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 1 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_48_6 (n : Nat) (hn : 0 < n) : Reach 48 6 n 1 ↔ n%5 = 1%5 :=
  canonical_seed_iff (h := 8) (t := 1) (k := 3) (r := 16) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) seed_48_6 hn

#print axioms classification_48_6

theorem seed_96_6 : Reach 96 6 16 1 := by
  apply Reach.step (m := 96)
  · exact Move.blockMul 0 16 0 0 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 576)
  · exact Move.blockMul 0 96 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 3456)
  · exact Move.blockMul 0 576 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 20736)
  · exact Move.blockMul 0 3456 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 32256)
  · exact Move.blockMul 2 2304 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 28416)
  · exact Move.blockDiv 3 768 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 27776)
  · exact Move.blockDiv 3 128 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 28256)
  · exact Move.blockMul 3 1 32 1 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 31296)
  · exact Move.blockMul 3 608 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 49536)
  · exact Move.blockMul 3 3648 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 46656)
  · exact Move.blockDiv 5 576 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 7776)
  · exact Move.blockDiv 0 7776 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1296)
  · exact Move.blockDiv 0 1296 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 216)
  · exact Move.blockDiv 0 216 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 36)
  · exact Move.blockDiv 0 36 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 6)
  · exact Move.blockDiv 0 6 0 0 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 1 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_96_6 (n : Nat) (hn : 0 < n) : Reach 96 6 n 1 ↔ n%5 = 1%5 :=
  canonical_seed_iff (h := 16) (t := 1) (k := 4) (r := 16) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) seed_96_6 hn

#print axioms classification_96_6

theorem seed_54_12 : Reach 54 12 243 1 := by
  apply Reach.step (m := 2619)
  · exact Move.blockMul 0 4 27 1 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 31131)
  · exact Move.blockMul 0 48 27 1 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 52812)
  · exact Move.blockMul 10 1971 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 4401)
  · exact Move.blockDiv 0 4401 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 20736)
  · exact Move.blockMul 1 1485 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1728)
  · exact Move.blockDiv 0 1728 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 144)
  · exact Move.blockDiv 0 144 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 12)
  · exact Move.blockDiv 0 12 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 1 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_54_12 (n : Nat) (hn : 0 < n) : Reach 54 12 n 1 ↔ n%11 = 1%11 :=
  canonical_seed_iff (h := 243) (t := 2) (k := 5) (r := 243) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) seed_54_12 hn

#print axioms classification_54_12

theorem seed_72_18 : Reach 72 18 52 1 := by
  apply Reach.step (m := 936)
  · exact Move.blockMul 0 52 0 0 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 16848)
  · exact Move.blockMul 0 936 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 38880)
  · exact Move.blockMul 3 1296 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 82944)
  · exact Move.blockMul 7 2592 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 4608)
  · exact Move.blockDiv 0 4608 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 256)
  · exact Move.blockDiv 0 256 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 3928)
  · exact Move.blockMul 0 3 40 1 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 70704)
  · exact Move.blockMul 0 3928 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 127008)
  · exact Move.blockMul 13 3312 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 7056)
  · exact Move.blockDiv 0 7056 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 5288)
  · exact Move.blockDiv 1 104 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 5832)
  · exact Move.blockMul 73 32 0 0 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 324)
  · exact Move.blockDiv 0 324 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 18)
  · exact Move.blockDiv 0 18 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 1 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_72_18 (n : Nat) (hn : 0 < n) : Reach 72 18 n 1 ↔ n%17 = 1%17 :=
  canonical_seed_iff (h := 4) (t := 1) (k := 2) (r := 52) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) seed_72_18 hn

#print axioms classification_72_18

theorem seed_50_20 : Reach 50 20 875 1 := by
  apply Reach.step (m := 17025)
  · exact Move.blockMul 0 17 25 1 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 55500)
  · exact Move.blockMul 6 2025 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 2775)
  · exact Move.blockDiv 0 2775 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 8000)
  · exact Move.blockMul 1 275 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 400)
  · exact Move.blockDiv 0 400 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 20)
  · exact Move.blockDiv 0 20 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 1 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_50_20 (n : Nat) (hn : 0 < n) : Reach 50 20 n 1 ↔ n%19 = 1%19 :=
  canonical_seed_iff (h := 125) (t := 2) (k := 3) (r := 875) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) seed_50_20 hn

#print axioms classification_50_20

theorem seed_40_10 : Reach 40 10 28 1 := by
  apply Reach.step (m := 280)
  · exact Move.blockMul 0 28 0 0 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 2800)
  · exact Move.blockMul 0 280 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 17200)
  · exact Move.blockMul 0 1 1200 2 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 172000)
  · exact Move.blockMul 0 17200 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 560800)
  · exact Move.blockMul 2 27 800 2 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1000000)
  · exact Move.blockMul 8 48800 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 100000)
  · exact Move.blockDiv 0 100000 0 0 4 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 10000)
  · exact Move.blockDiv 0 10000 0 0 4 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1000)
  · exact Move.blockDiv 0 1000 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 100)
  · exact Move.blockDiv 0 100 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 10)
  · exact Move.blockDiv 0 10 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 1 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_40_10 (n : Nat) (hn : 0 < n) : Reach 40 10 n 1 ↔ n%9 = 1%9 :=
  canonical_seed_iff (h := 4) (t := 1) (k := 2) (r := 28) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) seed_40_10 hn

#print axioms classification_40_10

/-- A legal move on a prefix lifts by inserting any fixed number of trailing
    zero digits. No assumption on common prime factors is needed. -/
theorem Move.shift {B M n m : Nat} (hB : 0 < B) (h : Move B M n m) (s : Nat) :
    Move B M (n*B^s) (m*B^s) := by
  have p : 0 < B^s := Nat.pow_pos hB
  cases h with
  | wholeMul =>
      simpa [Nat.mul_assoc] using (Move.wholeMul (B := B) (M := M) (_*B^s) (Nat.mul_pos (by assumption) p))
  | wholeDiv =>
      simpa [Nat.mul_assoc] using (Move.wholeDiv (B := B) (M := M) (_*B^s) (Nat.mul_pos (by assumption) p))
  | blockMul A X C t l hl hx hc top =>
      have hc' : C*B^s < B^(t+s) := by rw [Nat.pow_add]; exact Nat.mul_lt_mul_of_pos_right hc p
      have H := Move.blockMul (B := B) (M := M) A X (C*B^s) (t+s) l hl hx hc' top
      have e : B^(t+s+l) = B^(t+l)*B^s := by rw [show t+s+l = t+l+s by omega, Nat.pow_add]
      rw [e, Nat.pow_add B t s] at H
      simpa [Nat.add_mul, Nat.mul_assoc] using H
  | blockDiv A Y C t l hl hx hc top =>
      have hc' : C*B^s < B^(t+s) := by rw [Nat.pow_add]; exact Nat.mul_lt_mul_of_pos_right hc p
      have H := Move.blockDiv (B := B) (M := M) A Y (C*B^s) (t+s) l hl hx hc' top
      have e : B^(t+s+l) = B^(t+l)*B^s := by rw [show t+s+l = t+l+s by omega, Nat.pow_add]
      rw [e, Nat.pow_add B t s] at H
      simpa [Nat.add_mul, Nat.mul_assoc] using H

theorem Reach.shift {B M n m : Nat} (hB : 0 < B) (h : Reach B M n m) (s : Nat) :
    Reach B M (n*B^s) (m*B^s) := by
  induction h with
  | refl => exact Reach.refl _
  | step h _ ih => exact Reach.step (h.shift hB s) ih

theorem suffix_reach {B M t n : Nat} (hB : 2 ≤ B) (_hm : 2 ≤ M) (ht : 0 < t)
    (hn : 0 < n) : Reach B M n (multiplySuffix M (B^t) n) := by
  have p : 0 < B^t := Nat.pow_pos (by omega)
  by_cases H : n < B^t
  · unfold multiplySuffix
    simp only [Nat.div_eq_of_lt H, Nat.zero_mul, Nat.zero_add, Nat.mod_eq_of_lt H]
    exact Reach.single (Move.wholeMul _ hn)
  · have q : 0 < n/B^t := Nat.div_pos (by omega) p
    have Hstep := Move.blockMul (B := B) (M := M) (n/B^t) (n%B^t) 0 0 t ht (Nat.mod_lt _ p) (by simp) (Or.inl q)
    simp only [Nat.zero_add, Nat.pow_zero, Nat.mul_one, Nat.add_zero] at Hstep
    have eq : n/B^t*B^t+n%B^t = n := by rw [Nat.mul_comm (n/B^t)]; exact Nat.div_add_mod _ _
    rw [eq] at Hstep
    exact Reach.single Hstep

theorem suffix_pos (M L n : Nat) (hm : 1 ≤ M) (hn : 0 < n) :
    0 < multiplySuffix M L n := by
  have e := Nat.div_add_mod n L
  have le : n%L ≤ M*(n%L) := by simpa using Nat.mul_le_mul_right (n%L) hm
  unfold multiplySuffix
  rw [Nat.mul_comm (n/L)]
  omega

theorem suffix_mod (M L n : Nat) :
    multiplySuffix M L n % L = (M*n)%L := by
  unfold multiplySuffix
  rw [Nat.add_mod]
  simp only [Nat.mul_mod_left, Nat.zero_add, Nat.mod_mod]
  calc
    (M*(n%L))%L = ((M%L)*(n%L))%L := by simpa only [Nat.mod_mod] using Nat.mul_mod M (n%L) L
    _ = _ := (Nat.mul_mod M n L).symm

theorem suffix_quot_bound (M L n : Nat) (hm : 1 ≤ M) (hL : 0 < L) :
    multiplySuffix M L n / L ≤ n/L+(M-1) := by
  unfold multiplySuffix
  have q : (M*(n%L))/L < M := by
    apply (Nat.div_lt_iff_lt_mul hL).2
    exact Nat.mul_lt_mul_of_pos_left (Nat.mod_lt _ hL) (by omega)
  rw [Nat.mul_comm (n/L) L, Nat.mul_add_div hL]
  omega

def iterateSuffix (M L : Nat) : Nat → Nat → Nat
  | 0, n => n
  | k+1, n => multiplySuffix M L (iterateSuffix M L k n)

theorem iterate_pos (M L k n : Nat) (hm : 1 ≤ M) (hn : 0 < n) :
    0 < iterateSuffix M L k n := by
  induction k with
  | zero => exact hn
  | succ k ih => exact suffix_pos _ _ _ hm ih

theorem iterate_reach {B M t n : Nat} (hB : 2 ≤ B) (hm : 2 ≤ M) (ht : 0 < t)
    (hn : 0 < n) (k : Nat) : Reach B M n (iterateSuffix M (B^t) k n) := by
  induction k with
  | zero => exact Reach.refl _
  | succ k ih => exact ih.trans (suffix_reach hB hm ht (iterate_pos _ _ _ _ (by omega) hn))

theorem iterate_mod (M L k n : Nat) :
    iterateSuffix M L k n % L = (M^k*n)%L := by
  induction k with
  | zero => simp [iterateSuffix]
  | succ k ih =>
      rw [iterateSuffix, suffix_mod, Nat.mul_mod M (iterateSuffix M L k n) L, ih]
      rw [← Nat.mul_mod, Nat.pow_succ, Nat.mul_comm (M^k) M, Nat.mul_assoc]

theorem iterate_quot_bound (M L k n : Nat) (hm : 1 ≤ M) (hL : 0 < L) :
    iterateSuffix M L k n / L ≤ n/L+k*(M-1) := by
  induction k with
  | zero => simp [iterateSuffix]
  | succ k ih =>
      rw [iterateSuffix, Nat.succ_mul]
      have e := suffix_quot_bound M L (iterateSuffix M L k n) hm hL
      omega

theorem carry_to_multiple {B M t k n : Nat} (hB : 2 ≤ B) (hm : 2 ≤ M) (ht : 0 < t)
    (hd : B^t ∣ M^k) (hn : 0 < n) :
    ∃ u, 0 < u ∧ u ≤ n/(B^t)+k*(M-1) ∧ Reach B M n ((B^t)*u) := by
  have hL : 0 < B^t := Nat.pow_pos (by omega)
  let w := iterateSuffix M (B^t) k n
  have wz : w%(B^t)=0 := by
    unfold w
    rw [iterate_mod]
    exact Nat.mod_eq_zero_of_dvd (Nat.dvd_mul_right_of_dvd hd _)
  have wpos : 0 < w := iterate_pos _ _ _ _ (by omega) hn
  have e : B^t*(w/(B^t))=w := by have H := Nat.div_add_mod w (B^t); omega
  refine ⟨w/(B^t), ?_, iterate_quot_bound _ _ _ _ (by omega) hL, ?_⟩
  · by_cases hz : w/(B^t)=0
    · rw [hz, Nat.mul_zero] at e; omega
    · exact Nat.pos_of_ne_zero hz
  · rw [e]; exact iterate_reach hB hm ht hn k

/-- For every smooth base, all positive inputs reduce to a bounded
    coefficient times a power of the chosen base cut L=B^t. -/
theorem carry_normal {B M t k n : Nat} (hB : 2 ≤ B) (hm : 2 ≤ M) (ht : 0 < t)
    (hk : 0 < k) (hd : B^t ∣ M^k) (hn : 0 < n) :
    ∃ d s, 0 < d ∧ d ≤ 2*k*(M-1) ∧ Reach B M n ((B^t)^s*d) := by
  by_cases H : n ≤ 2*k*(M-1)
  · exact ⟨n, 0, hn, H, by simp [Reach.refl]⟩
  · obtain ⟨u, up, ub, ur⟩ := carry_to_multiple hB hm ht hd hn
    have hL : 2 ≤ B^t := by
      cases t with
      | zero => omega
      | succ t =>
          rw [Nat.pow_succ]
          have p : 1 ≤ B^t := Nat.pow_pos (by omega)
          have e : B ≤ B^t*B := by simpa using Nat.mul_le_mul_right B p
          omega
    have ud : u < n := by
      have le : n/(B^t) ≤ n/2 := Nat.div_le_div_left hL (by decide)
      rw [Nat.mul_assoc, Nat.mul_comm 2] at H
      omega
    obtain ⟨d,s,dp,db,dr⟩ := carry_normal hB hm ht hk hd up
    refine ⟨d,s+1,dp,db,ur.trans ?_⟩
    have rr := dr.shift (by omega) t
    simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using rr
termination_by n

#print axioms Move.shift
#print axioms Reach.shift
#print axioms carry_to_multiple
#print axioms carry_normal

/-- A path from one base power to 1 removes every positive multiple of its
    exponent by shifting the same path. -/
theorem base_power_multiples {B M t : Nat} (hB : 0 < B) (seed : Reach B M (B^t) 1) (q : Nat) :
    Reach B M (B^(t*q)) 1 := by
  induction q with
  | zero => simp [Reach.refl]
  | succ q ih =>
    have s := seed.shift hB (t*q)
    simp only [Nat.one_mul] at s
    rw [Nat.mul_succ, Nat.add_comm (t*q) t, Nat.pow_add]
    exact s.trans ih

/-- Finite ray representatives suffice for the entire original congruence
    class, even when M contains primes outside the base. -/
theorem finite_ray_iff {B M t k T n : Nat}
    (hB : 2 ≤ B) (hm : 2 ≤ M) (ht : 0 < t) (hk : 0 < k) (hT : 0 < T)
    (hd : B^t ∣ M^k) (baseSeed : Reach B M ((B^t)^T) 1)
    (small : ∀ d r, 0 < d → d ≤ 2*k*(M-1) → r < T →
       ((B^t)^r*d)%(M-1) = 1%(M-1) → Reach B M ((B^t)^r*d) 1)
    (hn : 0 < n) : Reach B M n 1 ↔ n%(M-1) = 1%(M-1) := by
  constructor
  · intro H; exact H.congr (by omega)
  · intro hc
    obtain ⟨d,s,dp,db,dr⟩ := carry_normal hB hm ht hk hd hn
    let q := s/T
    let r := s%T
    have re : r < T := Nat.mod_lt _ hT
    have es : s = T*q+r := (Nat.div_add_mod s T).symm
    have sh := baseSeed.congr (by omega : 1 ≤ M)
    have hpow : ((B^t)^T)^q%(M-1) = 1%(M-1) := by
      induction q with
      | zero => simp
      | succ q ih =>
        rw [Nat.pow_succ, Nat.mul_mod, ih, sh]
        simp [← Nat.mul_mod]
    have es2 : (B^t)^s*d = ((B^t)^T)^q*((B^t)^r*d) := by
      rw [es, Nat.pow_add, Nat.pow_mul, Nat.mul_assoc]
    have cr := (dr.congr (by omega : 1 ≤ M)).symm.trans hc
    rw [es2, Nat.mul_mod, hpow, ← Nat.mul_mod, Nat.one_mul] at cr
    have sm := small d r dp db re cr
    have sm' := sm.shift (by omega : 0 < B) (t*(T*q))
    have e : B^(t*(T*q)) = ((B^t)^T)^q := by rw [← Nat.mul_assoc, Nat.pow_mul, Nat.pow_mul]
    rw [e, Nat.one_mul] at sm'
    have sm'' : Reach B M ((B^t)^s*d) (((B^t)^T)^q) := by
      rw [es2, Nat.mul_comm (((B^t)^T)^q)]
      exact sm'
    have base0 : Reach B M (B^(t*T)) 1 := by rw [Nat.pow_mul]; exact baseSeed
    have base := base_power_multiples (by omega : 0 < B) base0 q
    rw [Nat.pow_mul, Nat.pow_mul] at base
    exact dr.trans (sm''.trans base)

#print axioms base_power_multiples
#print axioms finite_ray_iff

/-- If the multiplier is a multiple of the base, one units multiplication
    pushes the entire units digit into the prefix. -/
def carryOne (B Q n : Nat) : Nat := n/B+Q*(n%B)

theorem carryOne_eq (B Q n : Nat) : multiplySuffix (B*Q) B n = B*carryOne B Q n := by
  simp [multiplySuffix, carryOne, Nat.mul_add, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]

theorem carryOne_reach {B Q n : Nat} (hB : 2 ≤ B) (hQ : 1 ≤ Q) (hn : 0 < n) :
    Reach B (B*Q) n (B*carryOne B Q n) := by
  have hm : 2 ≤ B*Q := by
    have e : B ≤ B*Q := by simpa using Nat.mul_le_mul_left B hQ
    omega
  have s := suffix_reach (B := B) (M := B*Q) (t := 1) hB hm (by decide) hn
  simp only [Nat.pow_one] at s
  rwa [carryOne_eq] at s

theorem carryOne_pos {B Q n : Nat} (hQ : 1 ≤ Q) (hn : 0 < n) :
    0 < carryOne B Q n := by
  have e := Nat.div_add_mod n B
  by_cases H : n/B = 0
  · rw [H, Nat.mul_zero, Nat.zero_add] at e
    unfold carryOne
    have p : 0 < Q*(n%B) := Nat.mul_pos (by omega) (by omega)
    omega
  · unfold carryOne
    exact Nat.lt_of_lt_of_le (Nat.pos_of_ne_zero H) (Nat.le_add_right _ _)

theorem carryOne_small {B Q n : Nat} (hB : 2 ≤ B) (hQ : 1 ≤ Q) (hn : n < B*Q) :
    carryOne B Q n < B*Q := by
  have e : n/B < Q := by
    apply (Nat.div_lt_iff_lt_mul (by omega)).2
    simpa [Nat.mul_comm] using hn
  have rem : n%B < B := Nat.mod_lt _ (by omega)
  have le : Q*(n%B) ≤ Q*(B-1) := Nat.mul_le_mul_left Q (by omega)
  have eq : Q*B = Q*(B-1)+Q := by
    have e : B = (B-1)+1 := by omega
    calc Q*B = Q*((B-1)+1) := congrArg (fun z => Q*z) e
         _ = _ := by simp [Nat.mul_add]
  unfold carryOne
  rw [Nat.mul_comm B Q]
  omega

theorem carryOne_descent {B Q n : Nat} (hB : 2 ≤ B) (hQ : 1 ≤ Q) (hn : B*Q ≤ n) :
    carryOne B Q n < n := by
  have q : Q ≤ n/B := by
    apply (Nat.le_div_iff_mul_le (by omega)).2
    simpa [Nat.mul_comm] using hn
  have r : n%B < B := Nat.mod_lt _ (by omega)
  have e := Nat.div_add_mod n B
  have bb : B*(n/B) = n/B+(B-1)*(n/B) := by
    have e : B = 1+(B-1) := by omega
    calc B*(n/B) = (1+(B-1))*(n/B) := congrArg (fun z => z*(n/B)) e
         _ = _ := by simp [Nat.add_mul]
  have qq : Q*(n%B) = n%B+(Q-1)*(n%B) := by
    have e : Q = 1+(Q-1) := by omega
    calc Q*(n%B) = (1+(Q-1))*(n%B) := congrArg (fun z => z*(n%B)) e
         _ = _ := by simp [Nat.add_mul]
  have x : (Q-1)*(n%B) < (B-1)*(n/B) := by
    have p : 0 < B-1 := by omega
    have le : (Q-1)*(n%B) ≤ (Q-1)*(B-1) := Nat.mul_le_mul_left (Q-1) (by omega)
    have lt : (Q-1)*(B-1) < (n/B)*(B-1) := Nat.mul_lt_mul_of_pos_right (by omega) p
    rw [Nat.mul_comm (n/B)] at lt
    exact Nat.lt_of_le_of_lt le lt
  unfold carryOne
  omega

theorem carryOne_normal {B Q n : Nat} (hB : 2 ≤ B) (hQ : 1 ≤ Q) (hn : 0 < n) :
    ∃ d s, 0 < d ∧ d < B*Q ∧ Reach B (B*Q) n (B^s*d) := by
  by_cases H : n < B*Q
  · exact ⟨n,0,hn,H,by simp [Reach.refl]⟩
  · have dec := carryOne_descent hB hQ (by omega : B*Q ≤ n)
    obtain ⟨d,s,dp,db,dr⟩ := carryOne_normal hB hQ (carryOne_pos hQ hn)
    have rr := dr.shift (by omega : 0 < B) 1
    refine ⟨d,s+1,dp,db,(carryOne_reach hB hQ hn).trans ?_⟩
    simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using rr
termination_by n

theorem carryOne_extend {B Q d : Nat} (hB : 2 ≤ B) (hQ : 1 ≤ Q) (dp : 0 < d) (db : d < B*Q) (j : Nat) :
    ∃ e, 0 < e ∧ e < B*Q ∧ Reach B (B*Q) d (B^j*e) := by
  induction j with
  | zero => exact ⟨d,dp,db,by simp [Reach.refl]⟩
  | succ j ih =>
    obtain ⟨e,ep,eb,er⟩ := ih
    have r := (carryOne_reach hB hQ ep).shift (by omega : 0 < B) j
    have r' : Reach B (B*Q) (B^j*e) (B^(j+1)*carryOne B Q e) := by
      simpa [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using r
    exact ⟨carryOne B Q e,carryOne_pos hQ ep,carryOne_small hB hQ eb,er.trans r'⟩

/-- For B|M, a single base-power certificate solves the entire infinite
    reach-to-1 problem. The original literal moves and both directions of
    the modular classification are checked. -/
theorem divisible_base_single_iff {B Q T n : Nat} (hB : 2 ≤ B) (hQ : 1 ≤ Q) (hT : 0 < T)
    (seed : Reach B (B*Q) (B^T) 1) (hn : 0 < n) :
    Reach B (B*Q) n 1 ↔ n%(B*Q-1) = 1%(B*Q-1) := by
  have hm : 2 ≤ B*Q := by
    have e : B ≤ B*Q := by simpa using Nat.mul_le_mul_left B hQ
    omega
  constructor
  · intro H; exact H.congr (by omega)
  · intro hc
    obtain ⟨d,s,dp,db,dr⟩ := carryOne_normal hB hQ hn
    -- Add enough deterministic carry steps to reach a multiple of T.
    let j := T-s%T
    let q := s/T+1
    have es : s+j = T*q := by
      have e := Nat.div_add_mod s T
      have r : s%T < T := Nat.mod_lt _ hT
      dsimp [j,q]
      rw [Nat.mul_succ]
      omega
    obtain ⟨e,ep,eb,er⟩ := carryOne_extend hB hQ dp db j
    have ext := er.shift (by omega : 0 < B) s
    have ext' : Reach B (B*Q) (B^s*d) (B^(s+j)*e) := by
      rw [Nat.pow_add]
      simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using ext
    have rr := dr.trans ext'
    have bs := base_power_multiples (by omega : 0 < B) seed q
    have p := bs.congr (by omega : 1 ≤ B*Q)
    have c := (rr.congr (by omega : 1 ≤ B*Q)).symm.trans hc
    rw [es, Nat.mul_mod, p, ← Nat.mul_mod, Nat.one_mul] at c
    have ee : e = 1 := canonical_unique (B*Q-1) 1 e 1 (by omega) (by omega) (by decide) (by omega) c
    rw [es, ee, Nat.mul_one] at rr
    exact rr.trans bs

#print axioms carryOne_normal
#print axioms carryOne_extend
#print axioms divisible_base_single_iff

theorem base_seed_2_6 : Reach 2 6 16 1 := by
  apply Reach.step (m := 96)
  · exact Move.blockMul 0 16 0 0 5 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 416)
  · exact Move.blockMul 0 1 32 6 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1056)
  · exact Move.blockMul 1 2 32 6 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 176)
  · exact Move.blockDiv 0 176 0 0 11 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 336)
  · exact Move.blockMul 2 1 16 5 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 56)
  · exact Move.blockDiv 0 56 0 0 9 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 36)
  · exact Move.blockDiv 1 4 0 0 5 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 6)
  · exact Move.blockDiv 0 6 0 0 6 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 3 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_2_6 (n : Nat) (hn : 0 < n) : Reach 2 6 n 1 ↔ n%5 = 1%5 :=
  divisible_base_single_iff (B := 2) (Q := 3) (T := 4) (by decide) (by decide) (by decide) base_seed_2_6 hn

#print axioms classification_2_6

theorem base_seed_2_10 : Reach 2 10 64 1 := by
  apply Reach.step (m := 640)
  · exact Move.blockMul 0 64 0 0 7 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 5248)
  · exact Move.blockMul 0 2 128 8 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 51328)
  · exact Move.blockMul 0 20 128 8 5 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 34624)
  · exact Move.blockDiv 1 1856 0 0 15 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 41536)
  · exact Move.blockMul 33 6 64 7 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 115264)
  · exact Move.blockMul 2 8 576 10 4 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 100000)
  · exact Move.blockDiv 3 1696 0 0 15 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 10000)
  · exact Move.blockDiv 0 10000 0 0 17 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1000)
  · exact Move.blockDiv 0 1000 0 0 14 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 100)
  · exact Move.blockDiv 0 100 0 0 10 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 10)
  · exact Move.blockDiv 0 10 0 0 7 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 4 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_2_10 (n : Nat) (hn : 0 < n) : Reach 2 10 n 1 ↔ n%9 = 1%9 :=
  divisible_base_single_iff (B := 2) (Q := 5) (T := 6) (by decide) (by decide) (by decide) base_seed_2_10 hn

#print axioms classification_2_10

theorem base_seed_2_12 : Reach 2 12 1024 1 := by
  apply Reach.step (m := 12288)
  · exact Move.blockMul 0 1024 0 0 11 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 102400)
  · exact Move.blockMul 0 1 4096 13 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 507904)
  · exact Move.blockMul 1 36864 0 0 16 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 282624)
  · exact Move.blockDiv 1 20480 0 0 18 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 23552)
  · exact Move.blockDiv 0 23552 0 0 19 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 20736)
  · exact Move.blockDiv 5 256 0 0 12 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1728)
  · exact Move.blockDiv 0 1728 0 0 15 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 144)
  · exact Move.blockDiv 0 144 0 0 11 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 12)
  · exact Move.blockDiv 0 12 0 0 8 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 4 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_2_12 (n : Nat) (hn : 0 < n) : Reach 2 12 n 1 ↔ n%11 = 1%11 :=
  divisible_base_single_iff (B := 2) (Q := 6) (T := 10) (by decide) (by decide) (by decide) base_seed_2_12 hn

#print axioms classification_2_12

theorem base_seed_2_24 : Reach 2 24 2048 1 := by
  apply Reach.step (m := 49152)
  · exact Move.blockMul 0 2048 0 0 12 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 425984)
  · exact Move.blockMul 1 16384 0 0 15 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 3440640)
  · exact Move.blockMul 1 2 32768 16 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 143360)
  · exact Move.blockDiv 0 143360 0 0 22 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 331776)
  · exact Move.blockMul 8 1 4096 13 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 13824)
  · exact Move.blockDiv 0 13824 0 0 19 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 576)
  · exact Move.blockDiv 0 576 0 0 14 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 24)
  · exact Move.blockDiv 0 24 0 0 10 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 5 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_2_24 (n : Nat) (hn : 0 < n) : Reach 2 24 n 1 ↔ n%23 = 1%23 :=
  divisible_base_single_iff (B := 2) (Q := 12) (T := 11) (by decide) (by decide) (by decide) base_seed_2_24 hn

#print axioms classification_2_24

theorem base_seed_2_36 : Reach 2 36 4096 1 := by
  apply Reach.step (m := 147456)
  · exact Move.blockMul 0 4096 0 0 13 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 720896)
  · exact Move.blockMul 4 16384 0 0 15 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 23658496)
  · exact Move.blockMul 0 5 65536 17 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 115408896)
  · exact Move.blockMul 5 20 65536 17 5 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 2464219136)
  · exact Move.blockMul 0 1 48300032 26 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 2156281856)
  · exact Move.blockDiv 4 8798208 0 0 29 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 2156138496)
  · exact Move.blockDiv 8225 4096 0 0 18 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 59892736)
  · exact Move.blockDiv 0 59892736 0 0 32 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 60466176)
  · exact Move.blockMul 1827 1 9216 14 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1679616)
  · exact Move.blockDiv 0 1679616 0 0 26 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 46656)
  · exact Move.blockDiv 0 46656 0 0 21 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1296)
  · exact Move.blockDiv 0 1296 0 0 16 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 36)
  · exact Move.blockDiv 0 36 0 0 11 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 6 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_2_36 (n : Nat) (hn : 0 < n) : Reach 2 36 n 1 ↔ n%35 = 1%35 :=
  divisible_base_single_iff (B := 2) (Q := 18) (T := 12) (by decide) (by decide) (by decide) base_seed_2_36 hn

#print axioms classification_2_36

theorem base_seed_2_40 : Reach 2 40 4096 1 := by
  apply Reach.step (m := 163840)
  · exact Move.blockMul 0 4096 0 0 13 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 5275648)
  · exact Move.blockMul 0 2 32768 16 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 46170112)
  · exact Move.blockMul 2 16 32768 16 5 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 33869824)
  · exact Move.blockDiv 2 315392 0 0 24 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 34508800)
  · exact Move.blockMul 1033 2 4096 13 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 862720)
  · exact Move.blockDiv 0 862720 0 0 26 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 21568)
  · exact Move.blockDiv 0 21568 0 0 20 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 64000)
  · exact Move.blockMul 10 1088 0 0 11 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1600)
  · exact Move.blockDiv 0 1600 0 0 16 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 40)
  · exact Move.blockDiv 0 40 0 0 11 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 6 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_2_40 (n : Nat) (hn : 0 < n) : Reach 2 40 n 1 ↔ n%39 = 1%39 :=
  divisible_base_single_iff (B := 2) (Q := 20) (T := 12) (by decide) (by decide) (by decide) base_seed_2_40 hn

#print axioms classification_2_40

theorem base_seed_2_44 : Reach 2 44 16384 1 := by
  apply Reach.step (m := 720896)
  · exact Move.blockMul 0 16384 0 0 15 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 28901376)
  · exact Move.blockMul 0 5 65536 17 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 51445760)
  · exact Move.blockMul 27 4 65536 17 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1494286336)
  · exact Move.blockMul 0 1 17891328 25 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1345634304)
  · exact Move.blockDiv 5 3457024 0 0 28 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1492172800)
  · exact Move.blockMul 320 52 49152 16 6 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1484951552)
  · exact Move.blockDiv 177 167936 0 0 23 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 7256313856)
  · exact Move.blockMul 5 8 8556544 24 4 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 164916224)
  · exact Move.blockDiv 0 164916224 0 0 33 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 3748096)
  · exact Move.blockDiv 0 3748096 0 0 28 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 85184)
  · exact Move.blockDiv 0 85184 0 0 22 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1936)
  · exact Move.blockDiv 0 1936 0 0 17 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 44)
  · exact Move.blockDiv 0 44 0 0 11 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 6 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_2_44 (n : Nat) (hn : 0 < n) : Reach 2 44 n 1 ↔ n%43 = 1%43 :=
  divisible_base_single_iff (B := 2) (Q := 22) (T := 14) (by decide) (by decide) (by decide) base_seed_2_44 hn

#print axioms classification_2_44

theorem base_seed_3_6 : Reach 3 6 81 1 := by
  apply Reach.step (m := 486)
  · exact Move.blockMul 0 81 0 0 5 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 2916)
  · exact Move.blockMul 0 486 0 0 6 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 13851)
  · exact Move.blockMul 0 1 729 7 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 79461)
  · exact Move.blockMul 0 6 729 7 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 177876)
  · exact Move.blockMul 1 9 729 7 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 29646)
  · exact Move.blockDiv 0 29646 0 0 12 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 4941)
  · exact Move.blockDiv 0 4941 0 0 10 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1296)
  · exact Move.blockDiv 0 1 567 6 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 216)
  · exact Move.blockDiv 0 216 0 0 7 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 36)
  · exact Move.blockDiv 0 36 0 0 5 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 6)
  · exact Move.blockDiv 0 6 0 0 4 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 2 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_3_6 (n : Nat) (hn : 0 < n) : Reach 3 6 n 1 ↔ n%5 = 1%5 :=
  divisible_base_single_iff (B := 3) (Q := 2) (T := 4) (by decide) (by decide) (by decide) base_seed_3_6 hn

#print axioms classification_3_6

theorem base_seed_3_12 : Reach 3 12 243 1 := by
  apply Reach.step (m := 2916)
  · exact Move.blockMul 0 243 0 0 6 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 26973)
  · exact Move.blockMul 0 1 729 7 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 315657)
  · exact Move.blockMul 0 12 729 7 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1831248)
  · exact Move.blockMul 1 63 729 7 4 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 152604)
  · exact Move.blockDiv 0 152604 0 0 14 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 12717)
  · exact Move.blockDiv 0 12717 0 0 11 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 12420)
  · exact Move.blockDiv 17 27 0 0 6 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1035)
  · exact Move.blockDiv 0 1035 0 0 9 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 144)
  · exact Move.blockDiv 0 1 63 4 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 12)
  · exact Move.blockDiv 0 12 0 0 5 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 3 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_3_12 (n : Nat) (hn : 0 < n) : Reach 3 12 n 1 ↔ n%11 = 1%11 :=
  divisible_base_single_iff (B := 3) (Q := 4) (T := 5) (by decide) (by decide) (by decide) base_seed_3_12 hn

#print axioms classification_3_12

theorem base_seed_3_15 : Reach 3 15 729 1 := by
  apply Reach.step (m := 10935)
  · exact Move.blockMul 0 729 0 0 7 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 102789)
  · exact Move.blockMul 0 1 4374 8 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 61965)
  · exact Move.blockDiv 1 2916 0 0 10 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 4131)
  · exact Move.blockDiv 0 4131 0 0 11 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 55161)
  · exact Move.blockMul 0 5 486 6 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 40419)
  · exact Move.blockDiv 2 1053 0 0 9 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 50625)
  · exact Move.blockMul 18 1 324 6 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 3375)
  · exact Move.blockDiv 0 3375 0 0 10 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 225)
  · exact Move.blockDiv 0 225 0 0 8 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 15)
  · exact Move.blockDiv 0 15 0 0 5 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 3 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_3_15 (n : Nat) (hn : 0 < n) : Reach 3 15 n 1 ↔ n%14 = 1%14 :=
  divisible_base_single_iff (B := 3) (Q := 5) (T := 6) (by decide) (by decide) (by decide) base_seed_3_15 hn

#print axioms classification_3_15

theorem base_seed_3_21 : Reach 3 21 81 1 := by
  apply Reach.step (m := 1701)
  · exact Move.blockMul 0 81 0 0 5 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 30861)
  · exact Move.blockMul 0 2 243 6 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 249561)
  · exact Move.blockMul 1 15 243 6 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 512001)
  · exact Move.blockMul 12 18 243 6 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 24381)
  · exact Move.blockDiv 0 24381 0 0 12 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1161)
  · exact Move.blockDiv 0 1161 0 0 10 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 9261)
  · exact Move.blockMul 1 5 27 4 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 441)
  · exact Move.blockDiv 0 441 0 0 9 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 21)
  · exact Move.blockDiv 0 21 0 0 6 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 3 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_3_21 (n : Nat) (hn : 0 < n) : Reach 3 21 n 1 ↔ n%20 = 1%20 :=
  divisible_base_single_iff (B := 3) (Q := 7) (T := 4) (by decide) (by decide) (by decide) base_seed_3_21 hn

#print axioms classification_3_21

theorem base_seed_3_33 : Reach 3 33 6561 1 := by
  apply Reach.step (m := 216513)
  · exact Move.blockMul 0 6561 0 0 9 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 5885217)
  · exact Move.blockMul 0 3 39366 10 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 192952449)
  · exact Move.blockMul 0 99 39366 10 5 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 243970785)
  · exact Move.blockMul 40 27 39366 10 4 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 3917290977)
  · exact Move.blockMul 1 1944 39366 10 7 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 3875510529)
  · exact Move.blockDiv 30 1305639 0 0 17 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 117439713)
  · exact Move.blockDiv 0 117439713 0 0 21 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 122688513)
  · exact Move.blockMul 662 25 4374 8 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1293590817)
  · exact Move.blockMul 2 5577 4374 8 8 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1291467969)
  · exact Move.blockDiv 270 66339 0 0 14 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 39135393)
  · exact Move.blockDiv 0 39135393 0 0 20 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1185921)
  · exact Move.blockDiv 0 1185921 0 0 16 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 35937)
  · exact Move.blockDiv 0 35937 0 0 13 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1089)
  · exact Move.blockDiv 0 1089 0 0 10 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 33)
  · exact Move.blockDiv 0 33 0 0 7 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 4 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_3_33 (n : Nat) (hn : 0 < n) : Reach 3 33 n 1 ↔ n%32 = 1%32 :=
  divisible_base_single_iff (B := 3) (Q := 11) (T := 8) (by decide) (by decide) (by decide) base_seed_3_33 hn

#print axioms classification_3_33

theorem base_seed_3_45 : Reach 3 45 59049 1 := by
  apply Reach.step (m := 2657205)
  · exact Move.blockMul 0 59049 0 0 11 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 49424013)
  · exact Move.blockMul 1 1062882 0 0 13 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 2153930373)
  · exact Move.blockMul 0 10 1594323 14 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 2068191225)
  · exact Move.blockDiv 16 1948617 0 0 17 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 45959805)
  · exact Move.blockDiv 0 45959805 0 0 20 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 162876825)
  · exact Move.blockMul 9 5 255879 12 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 3619485)
  · exact Move.blockDiv 0 3619485 0 0 18 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 80433)
  · exact Move.blockDiv 0 80433 0 0 14 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 91125)
  · exact Move.blockMul 110 243 0 0 6 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 2025)
  · exact Move.blockDiv 0 2025 0 0 11 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 45)
  · exact Move.blockDiv 0 45 0 0 7 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 4 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_3_45 (n : Nat) (hn : 0 < n) : Reach 3 45 n 1 ↔ n%44 = 1%44 :=
  divisible_base_single_iff (B := 3) (Q := 15) (T := 10) (by decide) (by decide) (by decide) base_seed_3_45 hn

#print axioms classification_3_45

theorem base_seed_4_12 : Reach 4 12 1024 1 := by
  apply Reach.step (m := 12288)
  · exact Move.blockMul 0 1024 0 0 6 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 147456)
  · exact Move.blockMul 0 12288 0 0 7 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1589248)
  · exact Move.blockMul 0 2 16384 8 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1093632)
  · exact Move.blockDiv 1 45056 0 0 10 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 91136)
  · exact Move.blockDiv 0 91136 0 0 11 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 181248)
  · exact Move.blockMul 5 2 1024 6 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 15104)
  · exact Move.blockDiv 0 15104 0 0 9 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 14400)
  · exact Move.blockDiv 14 64 0 0 5 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1200)
  · exact Move.blockDiv 0 1200 0 0 7 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 100)
  · exact Move.blockDiv 0 100 0 0 6 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 144)
  · exact Move.blockMul 6 4 0 0 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 12)
  · exact Move.blockDiv 0 12 0 0 4 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 2 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_4_12 (n : Nat) (hn : 0 < n) : Reach 4 12 n 1 ↔ n%11 = 1%11 :=
  divisible_base_single_iff (B := 4) (Q := 3) (T := 5) (by decide) (by decide) (by decide) base_seed_4_12 hn

#print axioms classification_4_12

theorem base_seed_4_36 : Reach 4 36 4096 1 := by
  apply Reach.step (m := 147456)
  · exact Move.blockMul 0 4096 0 0 7 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 4734976)
  · exact Move.blockMul 0 2 16384 8 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 23085056)
  · exact Move.blockMul 4 8 16384 8 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 830488576)
  · exact Move.blockMul 0 352 16384 8 5 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 822317056)
  · exact Move.blockDiv 49 233472 0 0 12 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 830345216)
  · exact Move.blockMul 3136 14 4096 7 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 829449216)
  · exact Move.blockDiv 791 25600 0 0 10 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 23040256)
  · exact Move.blockDiv 0 23040256 0 0 15 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 59740416)
  · exact Move.blockMul 5 1 1020160 10 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1659456)
  · exact Move.blockDiv 0 1659456 0 0 13 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 46656)
  · exact Move.blockDiv 0 45 576 5 6 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1296)
  · exact Move.blockDiv 0 1296 0 0 8 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 36)
  · exact Move.blockDiv 0 36 0 0 6 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 3 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_4_36 (n : Nat) (hn : 0 < n) : Reach 4 36 n 1 ↔ n%35 = 1%35 :=
  divisible_base_single_iff (B := 4) (Q := 9) (T := 6) (by decide) (by decide) (by decide) base_seed_4_36 hn

#print axioms classification_4_36

theorem base_seed_4_40 : Reach 4 40 4096 1 := by
  apply Reach.step (m := 163840)
  · exact Move.blockMul 0 4096 0 0 7 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 5275648)
  · exact Move.blockMul 0 2 32768 8 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 46170112)
  · exact Move.blockMul 1 16 32768 8 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 33869824)
  · exact Move.blockDiv 2 315392 0 0 12 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 35786752)
  · exact Move.blockMul 516 3 4096 7 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 40898560)
  · exact Move.blockMul 136 8 4096 7 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1022464)
  · exact Move.blockDiv 0 1022464 0 0 13 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 2560000)
  · exact Move.blockMul 15 39424 0 0 8 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 64000)
  · exact Move.blockDiv 0 64000 0 0 11 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1600)
  · exact Move.blockDiv 0 1600 0 0 8 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 40)
  · exact Move.blockDiv 0 40 0 0 6 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 3 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_4_40 (n : Nat) (hn : 0 < n) : Reach 4 40 n 1 ↔ n%39 = 1%39 :=
  divisible_base_single_iff (B := 4) (Q := 10) (T := 6) (by decide) (by decide) (by decide) base_seed_4_40 hn

#print axioms classification_4_40

theorem base_seed_4_44 : Reach 4 44 16384 1 := by
  apply Reach.step (m := 720896)
  · exact Move.blockMul 0 16384 0 0 8 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 23265280)
  · exact Move.blockMul 0 2 196608 9 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 16924672)
  · exact Move.blockDiv 1 147456 0 0 12 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 22560768)
  · exact Move.blockMul 64 2 16384 8 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 22032384)
  · exact Move.blockDiv 21 12288 0 0 10 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 500736)
  · exact Move.blockDiv 0 500736 0 0 13 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 10716160)
  · exact Move.blockMul 1 58 1024 6 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 10683136)
  · exact Move.blockDiv 163 768 0 0 8 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 100860672)
  · exact Move.blockMul 2 8 197376 9 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 2292288)
  · exact Move.blockDiv 0 2292288 0 0 14 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 2295040)
  · exact Move.blockMul 8954 64 0 0 4 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 52160)
  · exact Move.blockDiv 0 52160 0 0 11 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 85184)
  · exact Move.blockMul 50 3 192 4 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1936)
  · exact Move.blockDiv 0 1936 0 0 9 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 44)
  · exact Move.blockDiv 0 44 0 0 6 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 3 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_4_44 (n : Nat) (hn : 0 < n) : Reach 4 44 n 1 ↔ n%43 = 1%43 :=
  divisible_base_single_iff (B := 4) (Q := 11) (T := 7) (by decide) (by decide) (by decide) base_seed_4_44 hn

#print axioms classification_4_44

theorem base_seed_5_10 : Reach 5 10 15625 1 := by
  apply Reach.step (m := 156250)
  · exact Move.blockMul 0 15625 0 0 7 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1562500)
  · exact Move.blockMul 0 156250 0 0 8 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 15625000)
  · exact Move.blockMul 0 1562500 0 0 9 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 156250000)
  · exact Move.blockMul 0 15625000 0 0 11 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1474609375)
  · exact Move.blockMul 0 3 9765625 11 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1246093750)
  · exact Move.blockDiv 1 25390625 0 0 13 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 124609375)
  · exact Move.blockDiv 0 124609375 0 0 14 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 191406250)
  · exact Move.blockMul 12 7421875 0 0 10 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 19140625)
  · exact Move.blockDiv 0 19140625 0 0 12 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 10703125)
  · exact Move.blockDiv 1 937500 0 0 10 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 12109375)
  · exact Move.blockMul 27 156250 0 0 8 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 10000000)
  · exact Move.blockDiv 1 234375 0 0 10 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1000000)
  · exact Move.blockDiv 0 1000000 0 0 11 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 100000)
  · exact Move.blockDiv 0 100000 0 0 9 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 10000)
  · exact Move.blockDiv 0 10000 0 0 8 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1000)
  · exact Move.blockDiv 0 1000 0 0 6 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 100)
  · exact Move.blockDiv 0 100 0 0 5 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 10)
  · exact Move.blockDiv 0 10 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 2 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_5_10 (n : Nat) (hn : 0 < n) : Reach 5 10 n 1 ↔ n%9 = 1%9 :=
  divisible_base_single_iff (B := 5) (Q := 2) (T := 6) (by decide) (by decide) (by decide) base_seed_5_10 hn

#print axioms classification_5_10

theorem base_seed_5_15 : Reach 5 15 15625 1 := by
  apply Reach.step (m := 234375)
  · exact Move.blockMul 0 15625 0 0 7 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 3515625)
  · exact Move.blockMul 0 234375 0 0 8 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 25390625)
  · exact Move.blockMul 1 1562500 0 0 9 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 19921875)
  · exact Move.blockDiv 2 390625 0 0 10 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1328125)
  · exact Move.blockDiv 0 1328125 0 0 11 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 17734375)
  · exact Move.blockMul 0 3 156250 8 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 10296875)
  · exact Move.blockDiv 1 531250 0 0 10 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 11390625)
  · exact Move.blockMul 26 1 62500 7 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 759375)
  · exact Move.blockDiv 0 759375 0 0 11 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 50625)
  · exact Move.blockDiv 0 50625 0 0 9 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 3375)
  · exact Move.blockDiv 0 3375 0 0 7 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 225)
  · exact Move.blockDiv 0 225 0 0 6 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 15)
  · exact Move.blockDiv 0 15 0 0 4 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 2 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_5_15 (n : Nat) (hn : 0 < n) : Reach 5 15 n 1 ↔ n%14 = 1%14 :=
  divisible_base_single_iff (B := 5) (Q := 3) (T := 6) (by decide) (by decide) (by decide) base_seed_5_15 hn

#print axioms classification_5_15

theorem base_seed_5_40 : Reach 5 40 625 1 := by
  apply Reach.step (m := 25000)
  · exact Move.blockMul 0 625 0 0 5 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 634375)
  · exact Move.blockMul 0 1 9375 6 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 9775000)
  · exact Move.blockMul 1 15 9375 6 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 244375)
  · exact Move.blockDiv 0 244375 0 0 11 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 9750625)
  · exact Move.blockMul 0 78 625 5 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 12188125)
  · exact Move.blockMul 124 20 625 5 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 88360000)
  · exact Move.blockMul 1 1 469375 9 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 2209000)
  · exact Move.blockDiv 0 2209000 0 0 12 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 55225)
  · exact Move.blockDiv 0 55225 0 0 10 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 64000)
  · exact Move.blockMul 88 225 0 0 4 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1600)
  · exact Move.blockDiv 0 1600 0 0 7 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 40)
  · exact Move.blockDiv 0 40 0 0 5 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 3 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_5_40 (n : Nat) (hn : 0 < n) : Reach 5 40 n 1 ↔ n%39 = 1%39 :=
  divisible_base_single_iff (B := 5) (Q := 8) (T := 4) (by decide) (by decide) (by decide) base_seed_5_40 hn

#print axioms classification_5_40

theorem base_seed_5_45 : Reach 5 45 3125 1 := by
  apply Reach.step (m := 140625)
  · exact Move.blockMul 0 3125 0 0 6 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 2890625)
  · exact Move.blockMul 1 62500 0 0 7 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 123203125)
  · exact Move.blockMul 0 7 156250 8 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 5537265625)
  · exact Move.blockMul 0 315 156250 8 4 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 5518015625)
  · exact Move.blockDiv 113 437500 0 0 11 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 4896928125)
  · exact Move.blockDiv 4 14115625 0 0 13 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 108820625)
  · exact Move.blockDiv 0 108820625 0 0 14 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 109095625)
  · exact Move.blockMul 6964 2 1875 5 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 177845625)
  · exact Move.blockMul 55 4 111250 8 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 3952125)
  · exact Move.blockDiv 0 3952125 0 0 12 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 87825)
  · exact Move.blockDiv 0 87825 0 0 10 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 91125)
  · exact Move.blockMul 702 75 0 0 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 2025)
  · exact Move.blockDiv 0 2025 0 0 8 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 45)
  · exact Move.blockDiv 0 45 0 0 5 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 3 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_5_45 (n : Nat) (hn : 0 < n) : Reach 5 45 n 1 ↔ n%44 = 1%44 :=
  divisible_base_single_iff (B := 5) (Q := 9) (T := 5) (by decide) (by decide) (by decide) base_seed_5_45 hn

#print axioms classification_5_45

theorem base_seed_7_21 : Reach 7 21 2401 1 := by
  apply Reach.step (m := 50421)
  · exact Move.blockMul 0 2401 0 0 5 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1058841)
  · exact Move.blockMul 0 50421 0 0 6 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 17529701)
  · exact Move.blockMul 0 1 235298 7 1 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 363417761)
  · exact Move.blockMul 0 21 235298 7 2 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1977562041)
  · exact Move.blockMul 1 98 235298 7 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 94169621)
  · exact Move.blockDiv 0 94169621 0 0 12 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 95178041)
  · exact Move.blockMul 800 50421 0 0 6 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 81396301)
  · exact Move.blockDiv 2 689087 0 0 9 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 81300261)
  · exact Move.blockDiv 691 4802 0 0 6 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 3871441)
  · exact Move.blockDiv 0 3871441 0 0 10 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 3892021)
  · exact Move.blockMul 1612 1029 0 0 4 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 194481)
  · exact Move.blockDiv 0 11 9604 5 3 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 9261)
  · exact Move.blockDiv 0 9261 0 0 7 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 441)
  · exact Move.blockDiv 0 441 0 0 5 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 21)
  · exact Move.blockDiv 0 21 0 0 4 (by decide) (by decide) (by decide) (by decide)
  apply Reach.step (m := 1)
  · exact Move.blockDiv 0 1 0 0 2 (by decide) (by decide) (by decide) (by decide)
  exact Reach.refl _

theorem classification_7_21 (n : Nat) (hn : 0 < n) : Reach 7 21 n 1 ↔ n%20 = 1%20 :=
  divisible_base_single_iff (B := 7) (Q := 3) (T := 4) (by decide) (by decide) (by decide) base_seed_7_21 hn

#print axioms classification_7_21


end GanahlFolding
