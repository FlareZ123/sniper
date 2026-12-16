import Init.Data.Rat.Lemmas
import Init.Data.Int.Gcd
import Init.Data.Int.Pow
import Std

open scoped Rat

namespace DesaiDiagonalPrimeAgent26

/-- Congruence expressed with divisibility, permitting composite moduli. -/
def Cong (p x y : Int) : Prop := p ∣ x - y

theorem cong_add {p a b c d : Int} (h : Cong p a b) (h' : Cong p c d) :
    Cong p (a+c) (b+d) := by
  unfold Cong at *
  have he : a+c-(b+d) = (a-b)+(c-d) := by omega
  rw [he]
  exact Int.dvd_add h h'

theorem cong_mul {p a b c d : Int} (h : Cong p a b) (h' : Cong p c d) :
    Cong p (a*c) (b*d) := by
  unfold Cong at *
  have h3 := Int.dvd_add (show p ∣ (a-b)*c by
    obtain ⟨k,hk⟩ := h
    exact ⟨k*c, by rw [hk, Int.mul_assoc]⟩) (show p ∣ b*(c-d) by
    obtain ⟨k,hk⟩ := h'
    exact ⟨b*k, by rw [hk]; ac_rfl⟩)
  rw [Int.sub_mul, Int.mul_sub] at h3
  have he : a*c-b*c+(b*c-b*d)=a*c-b*d := by omega
  rwa [he] at h3

def fall (a D : Int) : Nat → Int
  | 0 => 1
  | k+1 => fall a D k * (a-D*(k:Int))

/-- Numerator of binom((D*b-p)/D,k) has the predicted residue.
    No division or primality hypothesis is hidden in this identity. -/
theorem falling_residue (D b p : Int) (k : Nat) :
    Cong p (fall (D*b-p) D k) (D^k * fall b 1 k) := by
  induction k with
  | zero => simp [Cong, fall]
  | succ k ih =>
    have h : Cong p (D*b-p-D*(k:Int)) (D*(b-1*(k:Int))) := by
      unfold Cong
      rw [Int.mul_sub, Int.one_mul]
      have h' : D*b-p-D*(k:Int)-(D*b-D*(k:Int)) = -p := by omega
      rw [h']; exact ⟨-1, by simp⟩
    have hm := cong_mul ih h
    simp only [fall, Int.pow_succ]
    have he : D^k * D * (fall b 1 k * (b-1*(k:Int))) =
        (D^k * fall b 1 k) * (D*(b-1*(k:Int))) := by ac_rfl
    rw [he]
    exact hm

theorem cancel_coprime {p c x : Int} (hc : Int.gcd p c = 1) (h : p ∣ c*x) : p ∣ x := by
  have h' := Int.dvd_gcd_mul_iff_dvd_mul.mpr h
  simpa [hc] using h'

/-- Dividing the congruence by any common p-coprime integer preserves the
    equality of residues. -/
theorem congruence_cancel {p c x y : Int} (hc : Int.gcd p c = 1)
    (h : Cong p (c*x) (c*y)) : Cong p x y := by
  unfold Cong at *
  rw [← Int.mul_sub] at h
  exact cancel_coprime hc h

/-- The denominator of a normalized rational divides any positive integral
    denominator representing it. -/
theorem reduced_den_dvd (c : Int) (d : Nat) (hd : d ≠ 0) :
    (c /. (d:Int)).den ∣ d := by
  rw [Rat.divInt_ofNat, Rat.den_mkRat, if_neg hd]
  exact Nat.div_dvd_of_dvd (Nat.gcd_dvd_left d c.natAbs)

def Local (p : Int) (r : Rat) : Prop := Int.gcd p (r.den:Int) = 1

theorem local_fraction (p c : Int) (d : Nat) (hd : d ≠ 0)
    (h : Int.gcd p (d:Int) = 1) : Local p (c /. (d:Int)) := by
  unfold Local
  have hdvd := reduced_den_dvd c d hd
  have hdvd' : (((c /. (d:Int)).den):Int) ∣ (d:Int) := by
    obtain ⟨k,hk⟩ := hdvd
    exact ⟨(k:Int), by simp only [← Int.natCast_mul]; rw [← hk]⟩
  have hg := Int.gcd_dvd_gcd_of_dvd_right p hdvd'
  rw [h] at hg
  exact Nat.dvd_one.mp hg

theorem local_add {p : Int} {r s : Rat} (hr : Local p r) (hs : Local p s) :
    Local p (r+s) := by
  unfold Local at hr hs
  have hd : r.den*s.den ≠ 0 := Nat.mul_ne_zero r.den_nz s.den_nz
  have h : Int.gcd p ((r.den*s.den:Nat):Int) = 1 := by
    rw [Int.natCast_mul, Int.gcd_mul_right_right_of_gcd_eq_one hr, hs]
  have hrep : r+s = (r.num*(s.den:Int)+s.num*(r.den:Int)) /. ((r.den*s.den:Nat):Int) := by
    calc
      r+s = (r.num /. (r.den:Int))+(s.num /. (s.den:Int)) := by rw [Rat.num_divInt_den, Rat.num_divInt_den]
      _ = _ := by
        rw [Rat.divInt_add_divInt r.num s.num (by simp [r.den_nz]) (by simp [s.den_nz])]
        simp [Int.natCast_mul]
  rw [hrep]
  exact local_fraction p _ _ hd h

theorem local_sum (p : Int) (rs : List Rat) (h : ∀ r ∈ rs, Local p r) :
    Local p rs.sum := by
  induction rs with
  | nil => simp [Local]
  | cons r rs ih =>
    simp only [List.sum_cons]
    exact local_add (h r (by simp)) (ih (fun s hs => h s (by simp [hs])))

/-- A nonzero pole residue modulo p forces p into the reduced denominator,
    even when the remaining sum has arbitrary numerator. -/
theorem denominator_pole (p c : Int) (s : Rat) (hp : p ≠ 0)
    (hc : Int.gcd p c = 1) (hs : Int.gcd p (s.den:Int) = 1) :
    p ∣ (((c /. p) + s).den : Int) := by
  let r := (c /. p) + s
  have hsd : (s.den:Int) ≠ 0 := by simp [s.den_nz]
  have hrd : (r.den:Int) ≠ 0 := by simp [r.den_nz]
  have hpd : p*(s.den:Int) ≠ 0 := Int.mul_ne_zero hp hsd
  have hq : r.num /. (r.den:Int) = (c*(s.den:Int) + s.num*p) /. (p*(s.den:Int)) := by
    rw [Rat.num_divInt_den]
    dsimp [r]
    have hsrep := Rat.num_divInt_den s
    calc
      (c /. p) + s = (c /. p) + (s.num /. (s.den:Int)) := by rw [hsrep]
      _ = _ := Rat.divInt_add_divInt c s.num hp hsd
  have he := (Rat.divInt_eq_divInt_iff hrd hpd).mp hq
  have h1 : p ∣ r.num*(p*(s.den:Int)) := ⟨r.num*(s.den:Int), by ac_rfl⟩
  rw [he, Int.add_mul] at h1
  have h2 : p ∣ s.num*p*(r.den:Int) := ⟨s.num*(r.den:Int), by ac_rfl⟩
  have h3 := (Int.dvd_add_left h2).mp h1
  have h4 : p ∣ c*((s.den:Int)*(r.den:Int)) := by simpa [Int.mul_assoc] using h3
  exact cancel_coprime hs (cancel_coprime hc h4)

/-- In a sequence of positive odd denominators below 3p, the term at p
    is the only one divisible by p (the hypotheses describe an odd quotient). -/
theorem isolated_odd_multiple (p n k : Nat) (_hp : 0 < p) (h : n=p*k)
    (hk : k%2=1) (hn : n<3*p) : n=p := by
  have hk' : k < 3 := by
    by_cases hgood : k < 3
    · exact hgood
    · have hm : p*3 ≤ p*k := Nat.mul_le_mul_left p (by omega)
      omega
  have : k=1 := by omega
  simp [h,this]

/-- Top-denominator arithmetic: a larger number of parts by more than 2j
    excludes the prime at offset 2j from the other multiset's denominators. -/
theorem gap_excludes_prime (M r s p j : Nat) (hr : r≤M) (hs : s≤M)
    (h : M-r+2=p+2*j) (hg : r+2*j<s) : M-s+2<p := by omega

#print axioms falling_residue
#print axioms congruence_cancel
#print axioms local_sum
#print axioms denominator_pole
#print axioms isolated_odd_multiple
#print axioms gap_excludes_prime

end DesaiDiagonalPrimeAgent26
