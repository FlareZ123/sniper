import Lean

namespace Period60

-- Exact block count behind the order of the Pochhammer quotient.
-- d=2s+1; the count of odd multiples <= 2J+1 is (J+s+1)/d.
theorem blockCount (J s : Nat) :
    (J+s+1)/(2*s+1) = J/(2*s+1) + (if s ≤ J%(2*s+1) then 1 else 0) := by
  let d := 2*s+1
  have hd : 0 < d := by omega
  have hr : J%d < d := Nat.mod_lt _ hd
  have hJ : J%d + d*(J/d) = J := Nat.mod_add_div J d
  change (J+s+1)/d = J/d + (if s ≤ J%d then 1 else 0)
  have he : J+s+1 = (J%d+s+1)+d*(J/d) := by omega
  conv => lhs; rw [he, Nat.add_mul_div_left _ _ hd]
  by_cases hs : s ≤ J%d
  · have hlo : d ≤ J%d+s+1 := by omega
    have hhi : J%d+s+1 < 2*d := by omega
    have h : (J%d+s+1)/d = 1 := by
      apply Nat.le_antisymm
      · have h' := (Nat.div_lt_iff_lt_mul hd).2 hhi
        omega
      · exact (Nat.le_div_iff_mul_le hd).2 (by simpa using hlo)
    rw [ite_eq_left hs,h]
    omega
  · have h : (J%d+s+1)/d = 0 := Nat.div_eq_of_lt (by omega)
    rw [ite_eq_right hs,h]
    omega

-- If e*M is in the upper-half window, its e-block is within the first M
-- blocks and contains every digit-supported index <= (M-1)/2.
theorem upperWindow (J e M : Nat) (he : 0 < e) (hM : 0 < M)
    (hlo : J+1 ≤ e*M) (hhi : e*M ≤ 2*J+1) :
    J/e < M ∧ M ≤ 2*(J/e)+1 ∧
      (M = 2*(J/e)+1 → e ≤ 2*(J%e)+1) := by
  have hq : J/e < M := (Nat.div_lt_iff_lt_mul he).2 (by simpa [Nat.mul_comm] using (show J < e*M by omega))
  have hr : J%e < e := Nat.mod_lt _ he
  have hJ : J%e + e*(J/e) = J := Nat.mod_add_div J e
  refine ⟨hq, ?_, ?_⟩
  · apply Classical.byContradiction
    intro hn
    have hm : 2*(J/e)+2 ≤ M := by omega
    have hh := Nat.mul_le_mul_left e hm
    have hh2 : e*(2*(J/e)+2) = 2*(e*(J/e))+2*e := by grind
    rw [hh2] at hh
    omega
  · intro hm
    have hprod : e*M = 2*(e*(J/e))+e := by rw [hm, Nat.mul_add, Nat.mul_one]; grind
    omega

-- The exact multiplicity of a characteristic-p root of order e is
-- bounded by p^v for any proposed period. A phi(p^a) contribution alone
-- therefore forces a ≤ v for odd p.
theorem multiplicity_forces_exponent (p a v : Nat) (hp : 3 ≤ p)
    (ha : 0 < a) (hm : (p-1)*p^(a-1) ≤ p^v) : a ≤ v := by
  apply Classical.byContradiction
  intro hn
  have hv : v ≤ a-1 := by omega
  have hle := Nat.pow_le_pow_right (show p>0 by omega) hv
  have hp0 : 0 < p^(a-1) := Nat.pow_pos (by omega)
  have ht := Nat.mul_le_mul_right (p^(a-1)) (show 2 ≤ p-1 by omega)
  omega

-- The q-Lucas identity supplies these digit factors. The next lemmas
-- certify the arbitrary-length digit collapse as an exact integer sum.
def sumTo (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => sumTo f n + f n

def digitProd (p : Nat) (f : Nat → Int) : Nat → Nat → Int
  | 0, _ => 1
  | n+1, a => digitProd p f n (a/p) * f (a%p)

theorem digit_support (p : Nat) (f : Nat → Int) (hp : 0 < p) (hodd : p%2=1)
    (hf : ∀ i, p < 2*i+1 → f i=0) (n a : Nat) (ha : a < p^n)
    (h : p^n < 2*a+1) : digitProd p f n a = 0 := by
  induction n generalizing a with
  | zero => simp at ha h; omega
  | succ n ih =>
    have hb : a/p < p^n := (Nat.div_lt_iff_lt_mul hp).2 (by simpa [Nat.pow_succ] using ha)
    have hd : a%p < p := Nat.mod_lt _ hp
    have he : a%p+p*(a/p)=a := Nat.mod_add_div a p
    by_cases hr : p < 2*(a%p)+1
    · simp [digitProd,hf _ hr]
    · have hq : p^n < 2*(a/p)+1 := by
        apply Classical.byContradiction
        intro hn
        have hs : 2*(a/p)+1 ≤ p^n := by omega
        have ht := Nat.mul_le_mul_left p hs
        rw [Nat.pow_succ] at h
        have hu : p*(2*(a/p)+1) = 2*(p*(a/p))+p := by grind
        have hv : p*p^n = p^n*p := Nat.mul_comm _ _
        omega
      simp [digitProd, ih _ hb hq]

-- Sums distribute over constant factors.
theorem sumTo_mul (c : Int) (f : Nat → Int) (n : Nat) :
    sumTo (fun j => c*f j) n = c*sumTo f n := by
  induction n with
  | zero => simp [sumTo]
  | succ n ih => simp [sumTo,ih,Int.mul_add]

theorem sumTo_shift (f : Nat → Int) (a b : Nat) :
    sumTo f (a+b) = sumTo f a + sumTo (fun j => f (a+j)) b := by
  induction b with
  | zero => simp [sumTo]
  | succ b ih => simp [sumTo, ih, Int.add_assoc]

theorem digitProd_block (p : Nat) (f : Nat → Int) (n a j : Nat)
    (hp : 0 < p) (hj : j < p) :
    digitProd p f (n+1) (p*a+j) = digitProd p f n a * f j := by
  have hdiv : (p*a+j)/p = a := by
    rw [Nat.add_comm, Nat.add_mul_div_left _ _ hp, Nat.div_eq_of_lt hj]
    simp
  have hmod : (p*a+j)%p = j := by
    rw [Nat.add_comm, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hj]
  simp [digitProd,hdiv,hmod]

theorem sumTo_congr (f g : Nat → Int) (n : Nat)
    (h : ∀ j, j<n → f j=g j) : sumTo f n = sumTo g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumTo]
    rw [ih (fun j hj => h j (by omega)), h n (by omega)]

theorem digitSum_blocks (p : Nat) (f : Nat → Int) (n b : Nat) (hp : 0<p) :
    sumTo (digitProd p f (n+1)) (p*b) =
      sumTo (digitProd p f n) b * sumTo f p := by
  induction b with
  | zero => simp [sumTo]
  | succ b ih =>
    rw [Nat.mul_succ,sumTo_shift,ih]
    have he : sumTo (fun j => digitProd p f (n+1) (p*b+j)) p =
        digitProd p f n b * sumTo f p := by
      rw [← sumTo_mul]
      apply sumTo_congr
      intro j hj
      exact digitProd_block p f n b j hp hj
    rw [he]
    simp [sumTo, Int.add_mul]

theorem digitSum_full (p : Nat) (f : Nat → Int) (hp : 0<p) (n : Nat) :
    sumTo (digitProd p f n) (p^n) = (sumTo f p)^n := by
  induction n with
  | zero => simp [digitProd,sumTo]
  | succ n ih =>
    rw [Nat.pow_succ, Nat.mul_comm (p^n) p, digitSum_blocks p f n (p^n) hp, ih, Int.pow_succ]

-- With a truncated last block that has reached the half threshold,
-- the tail vanishes; if exactly at the half threshold, the partial
-- q-binomial factor contains every required lower-digit contribution.
theorem sumTo_truncate (f : Nat → Int) (a b : Nat) (hab : a ≤ b)
    (h : ∀ j, a ≤ j → j < b → f j=0) : sumTo f b = sumTo f a := by
  have he : b = a+(b-a) := by omega
  rw [he,sumTo_shift]
  have hz : sumTo (fun j => f (a+j)) (b-a)=sumTo (fun _ => 0) (b-a) := by
    apply sumTo_congr
    intro j hj
    exact h _ (by omega) (by omega)
  rw [hz]
  have hs : ∀ n, sumTo (fun _ => 0) n=0 := by
    intro n; induction n with
    | zero => rfl
    | succ n ih => simp [sumTo,ih]
  simp [hs]

theorem digitSum_truncated (p : Nat) (f : Nat → Int) (hp : 0 < p) (ho : p%2=1)
    (hf : ∀ i, p < 2*i+1 → f i=0) (n a : Nat)
    (ha : a < p^n) (hhalf : p^n ≤ 2*a+1) :
    sumTo (digitProd p f n) (a+1) = (sumTo f p)^n := by
  rw [← digitSum_full p f hp n]
  symm
  apply sumTo_truncate _ _ _ (by omega)
  intro j hj hjb
  exact digit_support p f hp ho hf n j hjb (by omega)

-- The preceding exact sum remains nonzero after reducing mod p if
-- its digit sum is ±1 modulo p. This small integer congruence statement
-- is independent of p being prime.
theorem pmOne_pow_mod (p : Int) (h : p>1) (u : Int)
    (hu : u % p = 1 ∨ u % p = (-1)%p) (n : Nat) :
    (u^n)%p=1 ∨ (u^n)%p=(-1)%p := by
  induction n with
  | zero => left; simp [Int.emod_eq_of_lt (by decide : (0:Int)≤1) h]
  | succ n ih =>
    rw [Int.pow_succ, Int.mul_emod]
    rcases ih with h1|h1 <;> rcases hu with h2|h2 <;> rw [h1,h2]
    · left; simp [Int.emod_eq_of_lt (by decide : (0:Int)≤1) h]
    · right; simp
    · right; simp
    · left
      rw [← Int.mul_emod]
      simp [Int.emod_eq_of_lt (by decide : (0:Int)≤1) h]

#print axioms blockCount
#print axioms upperWindow
#print axioms multiplicity_forces_exponent
#print axioms digit_support
#print axioms digitSum_full
#print axioms digitSum_truncated
#print axioms pmOne_pow_mod
end Period60
