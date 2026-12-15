import Std.Tactic

namespace ScherbakRational62

/-- The arithmetic degeneracy criterion for a primitive width-two flag.
The flag begins with degrees 1,...,r, omits r+1, and has at least l
further consecutive degrees; the first repeated quadratic is at index r+l. -/
def Bad (r l d : Int) : Prop :=
  0 < r ∧ 0 < l ∧ r+l+1 < d ∧ r*r*(d-r-1) = l*(r*r+4*d)

/-- Magnitude of the negative additional root is p/q, expressed without division. -/
def AtRoot (p q r d : Int) : Prop :=
  q*r*(r+2) = p*(r*r+4*d)

/-- Factor pair behind the width-two discriminant. -/
theorem factor_identity (r l d : Int) :
    (r*r-4*l)*(r*r+4*d)-(r*(r+2))^2 =
      4*(r*r*(d-r-l-1)-4*l*d) := by grind

theorem equation_iff_factor (r l d : Int) :
    r*r*(d-r-1) = l*(r*r+4*d) ↔
    (r*r-4*l)*(r*r+4*d) = (r*(r+2))^2 := by
  have h := factor_identity r l d
  constructor <;> intro he <;> grind

theorem bad_factor_positive (r l d : Int) (h : Bad r l d) :
    0 < r*r-4*l ∧ 0 < r*r+4*d ∧ r*r-4*l < r*(r+2) ∧ r*(r+2) < r*r+4*d := by
  rcases h with ⟨hr, hl, hd, he⟩
  have hd0 : 0 < d := by omega
  have hrr : 0 < r*r := Int.mul_pos hr hr
  have hu : 0 < r*(r+2) := Int.mul_pos hr (by omega)
  have hv : 0 < r*r+4*d := by omega
  have hprod := (equation_iff_factor r l d).mp he
  have ht : 0 < r*r-4*l := by
    by_cases h0 : 0 < r*r-4*l
    · exact h0
    · have hh := Int.mul_nonpos_of_nonpos_of_nonneg (a := r*r-4*l) (b := r*r+4*d) (by omega) (by omega)
      have hp := Int.mul_pos hu hu
      grind
  refine ⟨ht,hv,?_,?_⟩
  · grind
  · grind

/-- Explicit infinitely many integral flags at every prescribed rational p/(p+s).
No coprimality is needed for this existence construction. -/
def countOne (p s n : Int) : Int := 2*p*(p+s)*n
def countTwo (p s n : Int) : Int := p*p*n*((p+s)*s*n-1)
def ambient (p s n : Int) : Int := (p+s)*(p+s)*n*(p*s*n+1)

theorem construction_gap (p s n : Int) :
    ambient p s n-countOne p s n-countTwo p s n-1 =
      n*(p*(p+s)*n+1)*s*s-1 := by
  unfold ambient countOne countTwo
  grind

theorem construction_equation (p s n : Int) :
    let r := countOne p s n
    let l := countTwo p s n
    let d := ambient p s n
    r*r*(d-r-1) = l*(r*r+4*d) := by
  dsimp [countOne,countTwo,ambient]
  grind

theorem construction_root (p s n : Int) :
    AtRoot p (p+s) (countOne p s n) (ambient p s n) := by
  unfold AtRoot countOne ambient
  grind

theorem construction_valid (p s n : Int) (hp : 0 < p) (hs : 0 < s) (hn : 0 < n) :
    Bad (countOne p s n) (countTwo p s n) (ambient p s n) ∧
    AtRoot p (p+s) (countOne p s n) (ambient p s n) := by
  have hq : 2 ≤ p+s := by omega
  have hq0 : 0 < p+s := by omega
  have hsn := Int.mul_pos hs hn
  have hqsn := Int.mul_le_mul_of_nonneg_right hq (Int.le_of_lt hsn)
  have hqsn2 : 2 ≤ (p+s)*s*n := by
    have h : 1 ≤ s*n := by omega
    calc
      2 ≤ 2*(s*n) := by omega
      _ ≤ (p+s)*(s*n) := hqsn
      _ = (p+s)*s*n := by grind
  have hpqn := Int.mul_pos (Int.mul_pos hp hq0) hn
  have hpqn2 : 2 ≤ p*(p+s)*n := by
    have hp1 : 1 ≤ p*n := by have := Int.mul_pos hp hn; omega
    have h1 := Int.mul_le_mul_of_nonneg_right hq (Int.le_of_lt (Int.mul_pos hp hn))
    calc
      2 ≤ 2*(p*n) := by omega
      _ ≤ (p+s)*(p*n) := h1
      _ = p*(p+s)*n := by grind
  have hns := Int.mul_pos (Int.mul_pos hn hs) hs
  have hprod := Int.mul_le_mul_of_nonneg_right (show 2 ≤ p*(p+s)*n+1 by omega) (Int.le_of_lt hns)
  have hg : 0 < n*(p*(p+s)*n+1)*s*s-1 := by
    calc
      0 < 2*(n*s*s)-1 := by omega
      _ ≤ n*(p*(p+s)*n+1)*s*s-1 := by
        have he : (p*(p+s)*n+1)*(n*s*s) = n*(p*(p+s)*n+1)*s*s := by grind
        omega
  refine ⟨⟨?_,?_,?_,construction_equation p s n⟩,construction_root p s n⟩
  · unfold countOne
    exact Int.mul_pos (Int.mul_pos (Int.mul_pos (by decide) hp) hq0) hn
  · unfold countTwo
    exact Int.mul_pos (Int.mul_pos (Int.mul_pos hp hp) hn) (by omega)
  · have he := construction_gap p s n
    omega

/-- Different positive n yield distinct primitive ranks/initial linear runs. -/
theorem countOne_strict (p s n m : Int) (hp : 0 < p) (hs : 0 < s) (hnm : n < m) :
    countOne p s n < countOne p s m := by
  unfold countOne
  exact Int.mul_lt_mul_of_pos_left hnm (Int.mul_pos (Int.mul_pos (by decide) hp) (by omega))

/-- Euclid cancellation for integers with gcd one, via the core gcd theorem. -/
theorem coprime_cancel (p q u : Int) (hcop : p.gcd q = 1) (h : p ∣ q*u) : p ∣ u := by
  have h' := (Int.dvd_gcd_mul_iff_dvd_mul (k := p) (n := q) (m := u)).mpr h
  simpa [hcop] using h'

/-- Every solution at the reduced prescribed root p/q is exactly a factor pair
   k*p^2, k*q^2 with midpoint k*p*q, and the converse. -/
theorem exact_factor_params (p q r l d : Int) (hp : 0 < p) (hpq : p < q)
    (hcop : p.gcd q = 1) :
    Bad r l d ∧ AtRoot p q r d ↔
    0 < r ∧ 0 < l ∧ 0 < d ∧ ∃ k : Int, 0 < k ∧
      r*(r+2) = k*p*q ∧ r*r-4*l = k*p*p ∧ r*r+4*d = k*q*q := by
  have hq : 0 < q := by omega
  constructor
  · intro hb
    rcases hb with ⟨hb, hroot⟩
    have hpfs := bad_factor_positive r l d hb
    rcases hb with ⟨hr, hl, hd, he⟩
    unfold AtRoot at hroot
    have hu : 0 < r*(r+2) := Int.mul_pos hr (by omega)
    have hd0 : 0 < d := by omega
    have hpdu : p ∣ q*(r*(r+2)) := ⟨r*r+4*d, by grind⟩
    obtain ⟨h,hh⟩ := coprime_cancel p q (r*(r+2)) hcop hpdu
    have hh0 : 0 < h := by
      by_cases hh0 : 0 < h
      · exact hh0
      · have hh1 := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt hp) (show h ≤ 0 by omega)
        omega
    have hv : r*r+4*d = q*h := by
      apply Int.eq_of_mul_eq_mul_left (show p ≠ 0 by omega)
      grind
    have hf := (equation_iff_factor r l d).mp he
    have ht : q*(r*r-4*l) = p*p*h := by
      apply Int.eq_of_mul_eq_mul_right (show h ≠ 0 by omega)
      grind
    have hqdp : q ∣ p*(p*h) := ⟨r*r-4*l, by grind⟩
    have hcop' : q.gcd p = 1 := by rw [Int.gcd_comm, hcop]
    obtain ⟨k,hk⟩ := coprime_cancel q p h hcop' (coprime_cancel q p (p*h) hcop' hqdp)
    have hk0 : 0 < k := by
      by_cases hk0 : 0 < k
      · exact hk0
      · have hqk := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt hq) (show k ≤ 0 by omega)
        omega
    refine ⟨hr,hl,hd0,k,hk0,?_,?_,?_⟩
    · grind
    · apply Int.eq_of_mul_eq_mul_left (show q ≠ 0 by omega)
      grind
    · grind
  · intro hb
    rcases hb with ⟨hr,hl,hd,k,hk,hu,ht,hv⟩
    have hf : (r*r-4*l)*(r*r+4*d) = (r*(r+2))^2 := by grind
    have he := (equation_iff_factor r l d).mpr hf
    have hgap : 0 < d-r-l-1 := by
      have he' : r*r*(d-r-l-1) = 4*l*d := by grind
      have hrr : 0 < r*r := Int.mul_pos hr hr
      have hld : 0 < 4*l*d := Int.mul_pos (Int.mul_pos (by decide) hl) hd
      by_cases h0 : 0 < d-r-l-1
      · exact h0
      · have h1 := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt hrr) (show d-r-l-1 ≤ 0 by omega)
        omega
    refine ⟨⟨hr,hl,by omega,he⟩,?_⟩
    unfold AtRoot
    grind

/-- The ambient degree and the repeated-prefix offset are uniquely determined
by r and the prescribed reduced rational root, with positive coefficients. -/
theorem root_linear_identities (p q r l d : Int) (hp : 0 < p) (hpq : p < q)
    (hcop : p.gcd q = 1) (h : Bad r l d ∧ AtRoot p q r d) :
    4*p*d = (q-p)*r*r+2*q*r ∧ 4*q*l = (q-p)*r*r-2*p*r := by
  obtain ⟨hr,hl,hd,k,hk,hu,ht,hv⟩ := (exact_factor_params p q r l d hp hpq hcop).mp h
  constructor <;> grind

theorem root_threshold (p q r l d : Int) (hp : 0 < p) (hpq : p < q)
    (hcop : p.gcd q = 1) (h : Bad r l d ∧ AtRoot p q r d) :
    2*p < (q-p)*r := by
  obtain ⟨h1,h2⟩ := root_linear_identities p q r l d hp hpq hcop h
  have hr := h.1.1
  have hl := h.1.2.1
  have hq : 0 < q := by omega
  have hql : 0 < 4*q*l := Int.mul_pos (Int.mul_pos (by decide) hq) hl
  by_cases h0 : 2*p < (q-p)*r
  · exact h0
  · have h3 := Int.mul_nonpos_of_nonneg_of_nonpos (Int.le_of_lt hr) (show (q-p)*r-2*p ≤ 0 by omega)
    grind

/-- Modular square identities used to classify every permitted primitive r. -/
theorem odd_square_mod4 (a : Int) (ha : a % 2 = 1) : a*a % 4 = 1 := by
  rw [Int.mul_emod]
  have h : a % 4 = 1 ∨ a % 4 = 3 := by omega
  rcases h with h | h <;> rw [h] <;> decide

theorem even_square_mod4 (a : Int) (ha : a % 2 = 0) : a*a % 4 = 0 := by
  rw [Int.mul_emod]
  have h : a % 4 = 0 ∨ a % 4 = 2 := by omega
  rcases h with h | h <;> rw [h] <;> decide

theorem odd_midpoint_mod4 (a : Int) (ha : a % 2 = 1) : a*(a+2) % 4 = 3 := by
  rw [Int.mul_emod, Int.add_emod]
  have h : a % 4 = 1 ∨ a % 4 = 3 := by omega
  rcases h with h | h <;> rw [h] <;> decide

theorem coprime_one_odd (p q : Int) (hc : p.gcd q = 1) : p % 2 = 1 ∨ q % 2 = 1 := by
  by_cases hp : p % 2 = 1
  · exact Or.inl hp
  · by_cases hq : q % 2 = 1
    · exact Or.inr hq
    · have hpd : (2:Int) ∣ p := Int.dvd_of_emod_eq_zero (by omega)
      have hqd : (2:Int) ∣ q := Int.dvd_of_emod_eq_zero (by omega)
      have hg := Int.dvd_gcd (c := 2) hpd hqd
      rw [hc] at hg
      omega

theorem mul_odd_square_mod4 (k a : Int) (ha : a % 2 = 1) : (k*a*a) % 4 = k % 4 := by
  have he : k*a*a = k*(a*a) := by grind
  rw [he, Int.mul_emod k (a*a) 4, odd_square_mod4 a ha]
  simp

theorem factor_parity (p q r k : Int) (hc : p.gcd q = 1)
    (hu : r*(r+2)=k*p*q)
    (hp : (k*p*p)%4=(r*r)%4) (hq : (k*q*q)%4=(r*r)%4) :
    ((r%2=0 ∧ k%4=0) ∨ (r%2=1 ∧ k%4=1 ∧ (p*q)%4=3)) := by
  obtain ho | ho := coprime_one_odd p q hc
  · have hk := mul_odd_square_mod4 k p ho
    by_cases hr : r%2=0
    · exact Or.inl ⟨hr,by rw [← hk,hp,even_square_mod4 r hr]⟩
    · have hr' : r%2=1 := by omega
      have hk1 : k%4=1 := by rw [← hk,hp,odd_square_mod4 r hr']
      have hu' := odd_midpoint_mod4 r hr'
      rw [hu, show k*p*q = k*(p*q) by grind, Int.mul_emod k (p*q) 4,hk1] at hu'
      exact Or.inr ⟨hr',hk1,by simpa using hu'⟩
  · have hk := mul_odd_square_mod4 k q ho
    by_cases hr : r%2=0
    · exact Or.inl ⟨hr,by rw [← hk,hq,even_square_mod4 r hr]⟩
    · have hr' : r%2=1 := by omega
      have hk1 : k%4=1 := by rw [← hk,hq,odd_square_mod4 r hr']
      have hu' := odd_midpoint_mod4 r hr'
      rw [hu, show k*p*q = k*(p*q) by grind, Int.mul_emod k (p*q) 4,hk1] at hu'
      exact Or.inr ⟨hr',hk1,by simpa using hu'⟩

/-- The arithmetic condition on r alone. For even r, write r=2s;
    for odd r, the parity of pq selects the second residue family. -/
def AdmissibleResidue (p q r : Int) : Prop :=
  (∃ s : Int, r=2*s ∧ p*q ∣ s*(s+1)) ∨
    (r%2=1 ∧ (p*q)%4=3 ∧ p*q ∣ r*(r+2))

theorem necessary_residue (p q r l d : Int) (hp : 0 < p) (hpq : p < q)
    (hcop : p.gcd q = 1) (h : Bad r l d ∧ AtRoot p q r d) :
    AdmissibleResidue p q r := by
  obtain ⟨hr,hl,hd,k,hk,hu,ht,hv⟩ := (exact_factor_params p q r l d hp hpq hcop).mp h
  have hp4 : (k*p*p)%4=(r*r)%4 := by
    rw [← ht, Int.sub_emod]
    have he := Int.mul_emod_right 4 l
    rw [he,Int.sub_zero,Int.emod_emod]
  have hq4 : (k*q*q)%4=(r*r)%4 := by
    rw [← hv, Int.add_emod]
    have he := Int.mul_emod_right 4 d
    rw [he,Int.add_zero,Int.emod_emod]
  rcases factor_parity p q r k hcop hu hp4 hq4 with he | ho
  · obtain ⟨hr2,hk4⟩ := he
    obtain ⟨s,hs⟩ := Int.dvd_of_emod_eq_zero hr2
    obtain ⟨j,hj⟩ := Int.dvd_of_emod_eq_zero hk4
    refine Or.inl ⟨s,hs, j,?_⟩
    apply Int.eq_of_mul_eq_mul_left (show (4:Int) ≠ 0 by decide)
    grind
  · obtain ⟨hr2,hk4,hpq4⟩ := ho
    exact Or.inr ⟨hr2,hpq4,k,by grind⟩

/-- Given the exact congruence condition, construct the midpoint multiplier
    and both mod-four conditions needed for integral l and d. -/
theorem residue_params (p q r : Int) (hp : 0 < p) (hpq : p < q) (hr : 0 < r)
    (h : AdmissibleResidue p q r) :
    ∃ k : Int, 0 < k ∧ r*(r+2)=k*p*q ∧
      (k*p*p)%4=(r*r)%4 ∧ (k*q*q)%4=(r*r)%4 := by
  have hq : 0 < q := by omega
  have hu0 : 0 < r*(r+2) := Int.mul_pos hr (by omega)
  rcases h with he | ho
  · obtain ⟨s,hs,j,hj⟩ := he
    have hu : r*(r+2)=(4*j)*p*q := by grind
    have hj0 : 0 < j := by
      by_cases hj0 : 0 < j
      · exact hj0
      · have hh := Int.mul_nonpos_of_nonpos_of_nonneg
          (a := 4*j) (b := p*q) (by omega) (Int.le_of_lt (Int.mul_pos hp hq))
        grind
    have hr2 : r%2=0 := by omega
    refine ⟨4*j,by omega,hu,?_,?_⟩
    · rw [even_square_mod4 r hr2,show 4*j*p*p=4*(j*p*p) by grind]
      exact Int.mul_emod_right 4 _
    · rw [even_square_mod4 r hr2,show 4*j*q*q=4*(j*q*q) by grind]
      exact Int.mul_emod_right 4 _
  · obtain ⟨hr2,hpq4,k,hk⟩ := ho
    have hu : r*(r+2)=k*p*q := by grind
    have hk0 : 0 < k := by
      by_cases hk0 : 0 < k
      · exact hk0
      · have hh := Int.mul_nonpos_of_nonpos_of_nonneg
          (a := k) (b := p*q) (by omega) (Int.le_of_lt (Int.mul_pos hp hq))
        grind
    have hpq2 : (p*q)%2=1 := by omega
    have hpq2' := Int.mul_emod p q 2
    have hp2 : p%2=1 := by
      by_cases h0 : p%2=0
      · rw [h0,Int.zero_mul] at hpq2'
        omega
      · omega
    have hq2 : q%2=1 := by
      by_cases h0 : q%2=0
      · rw [h0,Int.mul_zero] at hpq2'
        omega
      · omega
    have hmod := odd_midpoint_mod4 r hr2
    rw [hu,show k*p*q=k*(p*q) by grind,Int.mul_emod k (p*q) 4,hpq4] at hmod
    have hk4 : k%4=1 := by omega
    refine ⟨k,hk0,hu,?_,?_⟩
    · rw [mul_odd_square_mod4 k p hp2,hk4,odd_square_mod4 r hr2]
    · rw [mul_odd_square_mod4 k q hq2,hk4,odd_square_mod4 r hr2]

/-- Complete classification for every fixed reduced rational p/q:
    the threshold and residue conditions are necessary AND sufficient.
    No unproved existence assumption remains in the integer parameter step. -/
theorem exact_residue_classification (p q r : Int) (hp : 0 < p) (hpq : p < q)
    (hcop : p.gcd q = 1) :
    (∃ l d : Int, Bad r l d ∧ AtRoot p q r d) ↔
    0 < r ∧ 2*p < (q-p)*r ∧ AdmissibleResidue p q r := by
  constructor
  · intro h
    obtain ⟨l,d,h⟩ := h
    exact ⟨h.1.1,root_threshold p q r l d hp hpq hcop h,necessary_residue p q r l d hp hpq hcop h⟩
  · intro h
    obtain ⟨hr,hth,hres⟩ := h
    obtain ⟨k,hk,hu,hp4,hq4⟩ := residue_params p q r hp hpq hr hres
    have hq : 0 < q := by omega
    have hdivl : (4:Int) ∣ r*r-k*p*p := by
      apply Int.dvd_of_emod_eq_zero
      exact (Int.emod_eq_emod_iff_emod_sub_eq_zero (m := r*r) (n := 4) (k := k*p*p)).mp hp4.symm
    have hdivd : (4:Int) ∣ k*q*q-r*r := by
      apply Int.dvd_of_emod_eq_zero
      exact (Int.emod_eq_emod_iff_emod_sub_eq_zero (m := k*q*q) (n := 4) (k := r*r)).mp hq4
    obtain ⟨l,hl⟩ := hdivl
    obtain ⟨d,hd⟩ := hdivd
    have hlid : 4*q*l=(q-p)*r*r-2*p*r := by grind
    have hdid : 4*p*d=(q-p)*r*r+2*q*r := by grind
    have hl0 : 0 < l := by
      have hpos := Int.mul_pos hr (show 0 < (q-p)*r-2*p by omega)
      by_cases h0 : 0 < l
      · exact h0
      · have hn := Int.mul_nonpos_of_nonneg_of_nonpos (a := 4*q) (b := l) (by omega) (by omega)
        grind
    have hd0 : 0 < d := by
      have hpos := Int.mul_pos (Int.mul_pos (show 0 < q-p by omega) hr) hr
      have hpos2 := Int.mul_pos (Int.mul_pos (show 0 < (2:Int) by decide) hq) hr
      by_cases h0 : 0 < d
      · exact h0
      · have hn := Int.mul_nonpos_of_nonneg_of_nonpos (a := 4*p) (b := d) (by omega) (by omega)
        omega
    refine ⟨l,d,(exact_factor_params p q r l d hp hpq hcop).mpr ⟨hr,hl0,hd0,k,hk,hu,?_,?_⟩⟩
    · omega
    · omega

/-- The arithmetic classification counts flags without duplicate l,d parameters. -/
theorem unique_parameters (p q r l d l' d' : Int) (hp : 0 < p) (hpq : p < q)
    (hc : p.gcd q = 1) (h : Bad r l d ∧ AtRoot p q r d)
    (h' : Bad r l' d' ∧ AtRoot p q r d') : l=l' ∧ d=d' := by
  obtain ⟨hd,hl⟩ := root_linear_identities p q r l d hp hpq hc h
  obtain ⟨hd',hl'⟩ := root_linear_identities p q r l' d' hp hpq hc h'
  constructor
  · apply Int.eq_of_mul_eq_mul_left (show 4*q ≠ 0 by omega)
    omega
  · apply Int.eq_of_mul_eq_mul_left (show 4*p ≠ 0 by omega)
    omega

/-- For a fixed rational root, the primitive ambient degree increases strictly
    with r, so different r give distinct derivative lifts at fixed ambient D. -/
theorem primitive_degree_strict (p q r1 r2 l1 l2 d1 d2 : Int)
    (hp : 0 < p) (hpq : p < q) (hc : p.gcd q = 1) (hr : r1 < r2)
    (h1 : Bad r1 l1 d1 ∧ AtRoot p q r1 d1)
    (h2 : Bad r2 l2 d2 ∧ AtRoot p q r2 d2) : d1 < d2 := by
  have hr1 := h1.1.1
  have hr2 := h2.1.1
  obtain ⟨hd1,_⟩ := root_linear_identities p q r1 l1 d1 hp hpq hc h1
  obtain ⟨hd2,_⟩ := root_linear_identities p q r2 l2 d2 hp hpq hc h2
  have hsq := Int.mul_pos (show 0 < r2-r1 by omega) (show 0 < r2+r1 by omega)
  have hpos := Int.mul_pos (show 0 < q-p by omega) (show 0 < r2*r2-r1*r1 by grind)
  have hlin := Int.mul_pos (show 0 < 2*q by omega) (show 0 < r2-r1 by omega)
  by_cases hlt : d1 < d2
  · exact hlt
  · have hn := Int.mul_nonpos_of_nonneg_of_nonpos (a := 4*p) (b := d2-d1) (by omega) (by omega)
    grind

#print axioms unique_parameters
#print axioms primitive_degree_strict
#print axioms exact_residue_classification
#print axioms factor_identity
#print axioms equation_iff_factor
#print axioms bad_factor_positive
#print axioms construction_valid
#print axioms countOne_strict
#print axioms exact_factor_params
#print axioms root_linear_identities
#print axioms root_threshold

end ScherbakRational62
