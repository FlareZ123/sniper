import Std
namespace Binomial63

def binom : Nat → Nat → Nat
  | _,0 => 1
  | 0,_+1 => 0
  | n+1,k+1 => binom n k + binom n (k+1)

theorem binom_one (n : Nat) : binom n 1 = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [binom, ih, Nat.add_comm]

theorem binom_above (n k : Nat) (h : n<k) : binom n k=0 := by
  induction n generalizing k with
  | zero => cases k with
    | zero => omega
    | succ k => rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k =>
      have h1 : n<k := by omega
      have h2 : n<k+1 := by omega
      simp [binom, ih _ h1, ih _ h2]

theorem mul_binom (n k : Nat) : (k+1)*binom (n+1) (k+1)=(n+1)*binom n k := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => decide
    | succ k =>
      have h1 : binom 1 (k+1+1)=0 := binom_above _ _ (by omega)
      have h2 : binom 0 (k+1)=0 := binom_above _ _ (by omega)
      rw [h1,h2]
      simp
  | succ n ih =>
    cases k with
    | zero => simp [binom_one,binom]; omega
    | succ k =>
      have ih1 := ih k
      have ih2 := ih (k+1)
      rw [show (n+1+1)=(n+1).succ by omega, show (k+1+1)=(k+1).succ by omega, binom]
      rw [Nat.mul_add]
      have h : (k+1+1)*binom (n+1) (k+1) = (k+1)*binom (n+1) (k+1)+binom (n+1) (k+1) := by
        rw [Nat.add_mul, Nat.one_mul]
      rw [h,ih1,ih2]
      have he : binom (n+1) (k+1)=binom n k+binom n (k+1) := rfl
      rw [he]
      simp only [Nat.succ_eq_add_one, Nat.add_mul, Nat.mul_add, Nat.one_mul]
      omega

theorem odd_cancel (h j b : Nat) (hj : j%2=1) (hd : 2^h ∣ j*b) : 2^h ∣ b := by
  induction h generalizing b with
  | zero => simp
  | succ h ih =>
    have hp : 2 ∣ 2^(h+1) := by rw [Nat.pow_succ]; exact Nat.dvd_mul_left _ _
    have hprod := Nat.dvd_trans hp hd
    have hb : b%2=0 := by
      have hm := Nat.mod_eq_zero_of_dvd hprod
      rw [Nat.mul_mod, hj, Nat.one_mul, Nat.mod_mod] at hm
      exact hm
    obtain ⟨c,hc⟩ := Nat.dvd_of_mod_eq_zero hb
    rw [hc, Nat.pow_succ, Nat.mul_comm (2^h) 2, ← Nat.mul_assoc, Nat.mul_comm j 2, Nat.mul_assoc] at hd
    have hh := (Nat.mul_dvd_mul_iff_left (by decide : 0<2)).mp hd
    have hh2 := ih c hh
    rw [hc, Nat.pow_succ, Nat.mul_comm (2^h) 2]
    exact (Nat.mul_dvd_mul_iff_left (by decide : 0<2)).mpr hh2

theorem general_cancel (h j b : Nat) (hj : 0<j) (hd : 2^h ∣ j*b) :
    2^(h-(j-1)) ∣ b := by
  induction h generalizing j with
  | zero => simp
  | succ h ih =>
    by_cases hodd : j%2=1
    · exact Nat.dvd_trans (Nat.pow_dvd_pow _ (by omega)) (odd_cancel _ _ _ hodd hd)
    · have heven : j%2=0 := by omega
      obtain ⟨c,hc⟩ := Nat.dvd_of_mod_eq_zero heven
      have hcpos : 0<c := by omega
      rw [hc, Nat.pow_succ, Nat.mul_comm (2^h) 2, Nat.mul_assoc] at hd
      have h' := (Nat.mul_dvd_mul_iff_left (by decide : 0<2)).mp hd
      exact Nat.dvd_trans (Nat.pow_dvd_pow _ (by omega)) (ih c hcpos h')

theorem binom_divisibility (T a j : Nat) (hT : 2^a∣T) : 2^(a-j) ∣ binom T (j+1) := by
  cases T with
  | zero => simp [binom]
  | succ T =>
    apply general_cancel a (j+1) (binom (T+1) (j+1)) (by omega)
    rw [mul_binom]
    exact Nat.dvd_trans hT (Nat.dvd_mul_right _ _)

#print axioms mul_binom
#print axioms odd_cancel
#print axioms general_cancel
#print axioms binom_divisibility
end Binomial63

namespace PeriodEven63

/-- Negative Laurent coefficient c r corresponds to z^(-(r+1)). -/
def Weighted (w : Nat → Nat) (c : Nat → Int) : Prop :=
  ∀ r, (2:Int)^(w r) ∣ c r

def weakWeight (r : Nat) : Nat := r-1
def strongWeight (r : Nat) : Nat := r+1
def Weak (c : Nat → Int) : Prop := Weighted weakWeight c
def Strong (c : Nat → Int) : Prop := Weighted strongWeight c

/-- Finite convolution of regular coefficients g with negative Laurent coefficients c.
    Taking n beyond the support of c gives the entire negative coefficient. -/
def conv (g c : Nat → Int) (r : Nat) : Nat → Int
  | 0 => 0
  | n+1 => g n * c (r+n) + conv g c r n

theorem int_pow_dvd (a b : Nat) (h : a ≤ b) : (2:Int)^a ∣ (2:Int)^b := by
  refine ⟨(2:Int)^(b-a), ?_⟩
  rw [← Int.pow_add]
  congr 1
  omega

theorem conv_weight (w : Nat → Nat) (hw : ∀ a b, a ≤ b → w a ≤ w b)
    (g c : Nat → Int) (hc : Weighted w c) (r n : Nat) :
    (2:Int)^(w r) ∣ conv g c r n := by
  induction n with
  | zero => exact Int.dvd_zero _
  | succ n ih =>
    unfold conv
    apply Int.dvd_add _ ih
    have h : (2:Int)^(w r) ∣ c (r+n) :=
      Int.dvd_trans (int_pow_dvd _ _ (hw _ _ (by omega))) (hc _)
    exact Int.dvd_trans h (Int.dvd_mul_left _ _)

theorem conv_weak (g c : Nat → Int) (hc : Weak c) (n : Nat) :
    Weak (fun r => conv g c r n) := by
  intro r
  exact conv_weight weakWeight (by intro a b hab; unfold weakWeight; omega) g c hc r n

theorem conv_strong (g c : Nat → Int) (hc : Strong c) (n : Nat) :
    Strong (fun r => conv g c r n) := by
  intro r
  exact conv_weight strongWeight (by intro a b hab; unfold strongWeight; omega) g c hc r n

theorem weak_of_strong (c : Nat → Int) (hc : Strong c) : Weak c := by
  intro r
  exact Int.dvd_trans (int_pow_dvd _ _ (by unfold weakWeight strongWeight; omega)) (hc r)

/-- Erasure: multiplying by 2*z*g(z) + z^2*h(z) strengthens the weight
    from 2^(poleOrder-2) to 2^poleOrder. -/
def erase (g h c : Nat → Int) (n r : Nat) : Int :=
  2 * conv g c (r+1) n + conv h c (r+2) n

theorem erase_strong (g h c : Nat → Int) (hc : Weak c) (n : Nat) :
    Strong (erase g h c n) := by
  intro r
  have h1 := conv_weak g c hc n (r+1)
  have h2 := conv_weak h c hc n (r+2)
  change (2:Int)^((r+1)-1) ∣ conv g c (r+1) n at h1
  change (2:Int)^((r+2)-1) ∣ conv h c (r+2) n at h2
  rw [show r+1-1=r by omega] at h1
  rw [show r+2-1=r+1 by omega] at h2
  have hd := Int.mul_dvd_mul (Int.dvd_refl 2) h1
  rw [Int.mul_comm 2 ((2:Int)^r), ← Int.pow_succ] at hd
  exact Int.dvd_add hd h2

/-- Creation: division by z^2 gives two unrestricted new negative coefficients;
    every other negative coefficient shifts up by two. -/
def create (c : Nat → Int) (low1 low2 : Int) (r : Nat) : Int :=
  if r=0 then low1 else if r=1 then low2 else c (r-2)

theorem create_weak (c : Nat → Int) (hc : Strong c) (low1 low2 : Int) :
    Weak (create c low1 low2) := by
  intro r
  unfold create weakWeight
  by_cases h0 : r=0
  · subst r
    simp
  by_cases h1 : r=1
  · subst r
    simp
  · simp [h0,h1]
    have hd := hc (r-2)
    change (2:Int)^((r-2)+1) ∣ c (r-2) at hd
    rwa [show (r-2)+1 = r-1 by omega] at hd

/-- The arithmetic bound needed for the binomial valuation v2(j) ≤ j-1. -/
theorem two_pow_ge_succ (v : Nat) : v+1 ≤ 2^v := by
  induction v with
  | zero => decide
  | succ v ih => rw [Nat.pow_succ]; omega

theorem exponent_bound_of_dvd (v j : Nat) (hj : 0<j) (hd : 2^v ∣ j) : v ≤ j-1 := by
  have h := Nat.le_of_dvd hj hd
  have hp := two_pow_ge_succ v
  omega

/-- Each binomial coefficient of z^(j+1) in (1+z)^T-1 is divisible by
    2^(a-j) if 2^a divides T. This lemma proves the needed convolution
    implication from that coefficient divisibility. -/
def nonconstantConv (b c : Nat → Int) (r : Nat) : Nat → Int
  | 0 => 0
  | n+1 => b n * c (r+n+1) + nonconstantConv b c r n

theorem period_convolution (a : Nat) (b c : Nat → Int)
    (hb : ∀ j, (2:Int)^(a-j) ∣ b j) (hc : Weak c) (r n : Nat) :
    (2:Int)^a ∣ nonconstantConv b c r n := by
  induction n with
  | zero => exact Int.dvd_zero _
  | succ n ih =>
    unfold nonconstantConv
    apply Int.dvd_add _ ih
    have h1 := hb n
    have h2 := hc (r+n+1)
    change (2:Int)^(r+n+1-1) ∣ c (r+n+1) at h2
    have h := Int.mul_dvd_mul h1 h2
    rw [← Int.pow_add] at h
    exact Int.dvd_trans (int_pow_dvd _ _ (by omega)) h

/-- If an order d is absent from the odd upper-half lcm, then it is in
    the one-creation, one-erasure window J >= d, 3d > 2J+1. -/
theorem upper_or_one_erasure (d J : Nat) (hd : 0<d) (hwindow : d≤2*J+1) :
    (∃ e, e%2=1 ∧ J<e*d ∧ e*d≤2*J+1) ∨ (d≤J ∧ 2*J+1<3*d) := by
  by_cases htop : J<d
  · left
    exact ⟨1,by decide,by simpa using htop,by simpa using hwindow⟩
  by_cases hlarge : 2*d>J+1
  · by_cases hthree : 3*d≤2*J+1
    · left
      exact ⟨3,by decide,by omega,hthree⟩
    · right; omega
  · left
    let a := J/d
    let e := if a%2=0 then a+1 else a+2
    have ha := Nat.div_add_mod J d
    have hr := Nat.mod_lt J hd
    have hbase : d*a≤J := by dsimp [a]; omega
    have hnext : J<(a+1)*d := by
      rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm a d]
      dsimp [a]
      omega
    have helo : a+1≤e := by unfold e; split <;> omega
    have hehi : e≤a+2 := by unfold e; split <;> omega
    have hel : (a+1)*d≤e*d := Nat.mul_le_mul_right d helo
    have heh : e*d≤(a+2)*d := Nat.mul_le_mul_right d hehi
    rw [Nat.add_mul, Nat.mul_comm a d] at heh
    have heodd : e%2=1 := by
      unfold e
      split <;> omega
    exact ⟨e,heodd,by omega,by omega⟩

/-- Actual Pascal-recursion binomial coefficients satisfy the weighted
    coefficient upper bound, not just a stipulated valuation premise. -/
theorem pascal_period_convolution (T a : Nat) (hT : 2^a ∣ T)
    (c : Nat → Int) (hc : Weak c) (r n : Nat) :
    (2:Int)^a ∣ nonconstantConv (fun j => (Binomial63.binom T (j+1) : Int)) c r n := by
  apply period_convolution a _ c _ hc r n
  intro j
  have h := Binomial63.binom_divisibility T a j hT
  exact_mod_cast h

#print axioms pascal_period_convolution
#print axioms int_pow_dvd
#print axioms conv_weight
#print axioms conv_weak
#print axioms conv_strong
#print axioms weak_of_strong
#print axioms erase_strong
#print axioms create_weak
#print axioms two_pow_ge_succ
#print axioms exponent_bound_of_dvd
#print axioms period_convolution
#print axioms upper_or_one_erasure

end PeriodEven63
