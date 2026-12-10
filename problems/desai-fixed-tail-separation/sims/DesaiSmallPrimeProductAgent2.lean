import Std

/- Local congruence and arithmetic product bridge for the near-triple band
   theorem. Prime cancellation is an explicit hypothesis. The generalized
   binomial, factorial-beta transform and analytic envelope are written proofs. -/
namespace DesaiSmallPrimeProductAgent2
open scoped Rat

def PrimeCancel (p : Int) : Prop :=
  1 < p ∧ ∀ a b : Int, p ∣ a*b → p ∣ a ∨ p ∣ b

def Local (p : Int) (x : Rat) : Prop :=
  ∃ a b : Int, b ≠ 0 ∧ ¬ p ∣ b ∧ x = a /. b

def AtLeast (p : Int) (k : Nat) (x : Rat) : Prop :=
  ∃ a b : Int, b ≠ 0 ∧ ¬ p ∣ b ∧ x = (p^k*a) /. b

theorem atLeast_local (p : Int) (k : Nat) (x : Rat) (h : AtLeast p k x) : Local p x := by
  obtain ⟨a,b,hb,hp,he⟩ := h
  exact ⟨p^k*a,b,hb,hp,he⟩

theorem unit_product (p a b : Int) (hp : PrimeCancel p)
    (ha : ¬ p ∣ a) (hb : ¬ p ∣ b) : ¬ p ∣ a*b := by
  intro h
  exact (hp.2 a b h).elim ha hb

theorem atLeast_zero (p : Int) (k : Nat) (hp : PrimeCancel p) : AtLeast p k 0 := by
  refine ⟨0,1,by decide,?_,by simp⟩
  intro h
  have := Int.le_of_dvd (by decide : (0:Int)<1) h
  have := hp.1
  omega

theorem atLeast_add (p : Int) (k : Nat) (hp : PrimeCancel p) (x y : Rat)
    (hx : AtLeast p k x) (hy : AtLeast p k y) : AtLeast p k (x+y) := by
  obtain ⟨a,b,hb,hpb,rfl⟩ := hx
  obtain ⟨c,d,hd,hpd,rfl⟩ := hy
  refine ⟨a*d+c*b,b*d,Int.mul_ne_zero hb hd,unit_product p b d hp hpb hpd,?_⟩
  rw [Rat.divInt_add_divInt _ _ hb hd]
  congr 1
  grind

theorem atLeast_neg (p : Int) (k : Nat) (x : Rat) (hx : AtLeast p k x) : AtLeast p k (-x) := by
  obtain ⟨a,b,hb,hpb,rfl⟩ := hx
  refine ⟨-a,b,hb,hpb,?_⟩
  rw [Rat.neg_divInt]
  congr 1
  grind

theorem atLeast_mul_local (p : Int) (k : Nat) (hp : PrimeCancel p) (x y : Rat)
    (hx : AtLeast p k x) (hy : Local p y) : AtLeast p k (x*y) := by
  obtain ⟨a,b,hb,hpb,rfl⟩ := hx
  obtain ⟨c,d,hd,hpd,rfl⟩ := hy
  refine ⟨a*c,b*d,Int.mul_ne_zero hb hd,unit_product p b d hp hpb hpd,?_⟩
  rw [Rat.divInt_mul_divInt]
  congr 1
  grind

theorem atLeast_sum (p : Int) (k : Nat) (hp : PrimeCancel p) (xs : List Rat)
    (h : ∀ x ∈ xs, AtLeast p k x) : AtLeast p k xs.sum := by
  induction xs with
  | nil => exact atLeast_zero p k hp
  | cons a xs ih =>
    rw [List.sum_cons]
    exact atLeast_add p k hp a xs.sum (h a (by simp)) (ih (fun x hx => h x (by simp [hx])))

theorem pow_dvd_self (p : Int) (k : Nat) (hk : k > 0) : p ∣ p^k := by
  cases k with
  | zero => omega
  | succ k => exact ⟨p^k, by rw [Int.pow_succ, Int.mul_comm]⟩

theorem shift_unit (p a w d : Int) (k : Nat) (hk : 0 < k) (ha : ¬ p ∣ a) :
    ¬ p ∣ a+p^k*w*d := by
  intro h
  have hw : p ∣ p^k*w*d := Int.dvd_mul_of_dvd_left (Int.dvd_mul_of_dvd_left (pow_dvd_self p k hk))
  exact ha (by simpa using Int.dvd_sub h hw)

theorem shifted_ratio_near (p a w c d : Int) (s k : Nat) (hp : PrimeCancel p)
    (hk : 0 < k) (ha : ¬ p ∣ a) :
    AtLeast p k (((p^s*a+p^(s+k)*w*c) /. (p^s*a+p^(s+k)*w*d))-1) := by
  have hunit := shift_unit p a w d k hk ha
  have hden : a+p^k*w*d ≠ 0 := by
    intro h
    apply hunit
    rw [h]
    exact Int.dvd_zero p
  have hp0 : p ≠ 0 := by have := hp.1; omega
  have hn := Int.pow_ne_zero (m := s) hp0
  have he1 : p^s*a+p^(s+k)*w*c = p^s*(a+p^k*w*c) := by rw [Int.pow_add]; grind
  have he2 : p^s*a+p^(s+k)*w*d = p^s*(a+p^k*w*d) := by rw [Int.pow_add]; grind
  refine ⟨w*(c-d),a+p^k*w*d,hden,hunit,?_⟩
  rw [he1,he2,Rat.divInt_mul_left hn]
  have hone : (1:Rat) = (1:Int) /. 1 := by decide
  rw [hone,Rat.divInt_sub_divInt _ _ hden (by decide)]
  congr 1 <;> grind

theorem local_times_relative (p : Int) (k : Nat) (hp : PrimeCancel p) (x y : Rat)
    (hx : Local p x) (hy : AtLeast p k (y-1)) : AtLeast p k (x*y-x) := by
  have he : x*y-x = (y-1)*x := by
    rw [Rat.mul_comm (y-1) x, Rat.sub_eq_add_neg y 1, Rat.mul_add]
    simp [Rat.sub_eq_add_neg, Rat.mul_neg]
  rw [he]
  exact atLeast_mul_local p k hp (y-1) x hy hx

theorem pow_dvd_cancel (p b : Int) (hp : PrimeCancel p) (hb : ¬ p ∣ b)
    (k : Nat) (a : Int) (h : p^k ∣ a*b) : p^k ∣ a := by
  induction k generalizing a with
  | zero => simp
  | succ k ih =>
    obtain ⟨w,hw⟩ := h
    have hpd : p ∣ a*b := ⟨p^k*w,by rw [Int.pow_succ] at hw; grind⟩
    obtain ⟨a0,ha⟩ := (hp.2 a b hpd).resolve_right hb
    have hp0 : p ≠ 0 := by have := hp.1; omega
    have hnew : p^k ∣ a0*b := by
      refine ⟨w,Int.eq_of_mul_eq_mul_left hp0 ?_⟩
      rw [ha,Int.pow_succ] at hw
      grind
    obtain ⟨u,hu⟩ := ih a0 hnew
    exact ⟨u,by rw [ha,hu,Int.pow_succ]; grind⟩

theorem integer_gate (p a : Int) (k : Nat) (hp : PrimeCancel p)
    (h : AtLeast p k (a:Rat)) : p^k ∣ a := by
  obtain ⟨c,b,hb,hpb,heq⟩ := h
  have ha : (a:Rat) = a /. 1 := by simpa using (Rat.num_divInt_den (a:Rat)).symm
  rw [ha] at heq
  have he := (Rat.divInt_eq_divInt_iff (by decide) hb).1 heq
  have hd : p^k ∣ a*b := ⟨c,by simpa using he⟩
  exact pow_dvd_cancel p b hp hpb k a hd

theorem common_band_divisor (n i j d : Nat) (hi : 2*i ≤ n) (hj : 2*j ≤ n)
    (hc : Nat.Coprime d 2) (h1 : d ∣ n-2*i) (h2 : d ∣ n-2*j) :
    d ∣ max i j - min i j := by
  by_cases h : i ≤ j
  · rw [Nat.max_eq_right h,Nat.min_eq_left h]
    have he : (n-2*i)-(n-2*j) = 2*(j-i) := by omega
    apply hc.dvd_of_dvd_mul_left
    rw [← he]
    exact Nat.dvd_sub h1 h2
  · have hh : j ≤ i := by omega
    rw [Nat.max_eq_left hh,Nat.min_eq_right hh]
    have he : (n-2*j)-(n-2*i) = 2*(i-j) := by omega
    apply hc.dvd_of_dvd_mul_left
    rw [← he]
    exact Nat.dvd_sub h2 h1

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

theorem factorial_split (a b : Nat) : fact a * fact b ∣ fact (a+b) := by
  induction a generalizing b with
  | zero => simp [fact]
  | succ a iha =>
    induction b with
    | zero => simp [fact]
    | succ b ihb =>
      have h1 := iha (b+1)
      have h2 := ihb
      have h3 := Nat.mul_dvd_mul (show a+1 ∣ a+1 by simp) h1
      have h4 := Nat.mul_dvd_mul h2 (show b+1 ∣ b+1 by simp)
      have h3' : fact (a+1)*fact (b+1) ∣ (a+1)*fact (a+b+1) := by
        simpa [fact, Nat.add_assoc, Nat.mul_assoc] using h3
      have h4' : fact (a+1)*fact (b+1) ∣ (b+1)*fact (a+b+1) := by
        have he : a+1+b = a+b+1 := by omega
        rw [he] at h4
        simpa [fact, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h4
      have h5 := Nat.dvd_add h3' h4'
      have he : (a+1)*fact (a+b+1)+(b+1)*fact (a+b+1) = fact (a+1+(b+1)) := by
        rw [← Nat.add_mul]
        rw [show a+1+(b+1)=a+b+1+1 by omega]
        rfl
      rwa [he] at h5

end DesaiSmallPrimeProductAgent2

#print axioms DesaiSmallPrimeProductAgent2.atLeast_local
#print axioms DesaiSmallPrimeProductAgent2.unit_product
#print axioms DesaiSmallPrimeProductAgent2.atLeast_zero
#print axioms DesaiSmallPrimeProductAgent2.atLeast_add
#print axioms DesaiSmallPrimeProductAgent2.atLeast_neg
#print axioms DesaiSmallPrimeProductAgent2.atLeast_mul_local
#print axioms DesaiSmallPrimeProductAgent2.atLeast_sum
#print axioms DesaiSmallPrimeProductAgent2.shift_unit
#print axioms DesaiSmallPrimeProductAgent2.shifted_ratio_near
#print axioms DesaiSmallPrimeProductAgent2.local_times_relative
#print axioms DesaiSmallPrimeProductAgent2.pow_dvd_cancel
#print axioms DesaiSmallPrimeProductAgent2.integer_gate
#print axioms DesaiSmallPrimeProductAgent2.common_band_divisor
#print axioms DesaiSmallPrimeProductAgent2.factorial_split
