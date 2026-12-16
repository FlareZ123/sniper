import Std
namespace RankTwoSeries69

abbrev Series := Int → Int → Int

/-- Coefficientwise multiplication by (1 - s^p)^3, using zero extension of
formal power series to negative exponents. -/
def dx3 (p : Int) (f : Series) (m n : Int) : Int :=
  f m n - 3*f (m-p) n + 3*f (m-2*p) n - f (m-3*p) n

/-- Coefficientwise multiplication by (1 - t^q)^3. -/
def dy3 (q : Int) (f : Series) (m n : Int) : Int :=
  f m n - 3*f m (n-q) + 3*f m (n-2*q) - f m (n-3*q)

def quadratic (a b c d e g : Int) : Series :=
  fun m n => a*m*m + b*m*n + c*n*n + d*m + e*n + g

theorem quadratic_dx3 (a b c d e g p m n : Int) :
    dx3 p (quadratic a b c d e g) m n = 0 := by
  unfold dx3 quadratic
  grind

theorem quadratic_dy3 (a b c d e g q m n : Int) :
    dy3 q (quadratic a b c d e g) m n = 0 := by
  unfold dy3 quadratic
  grind

theorem commute (p q : Int) (f : Series) (m n : Int) :
    dy3 q (dx3 p f) m n = dx3 p (dy3 q f) m n := by
  unfold dx3 dy3
  simp only []
  omega

/-- An eventually quadratic interior and finitely many uniformly annihilated
horizontal strips give a uniform horizontal denominator. -/
theorem interior_and_strips_x (f : Series) (a b c d e g M T p : Int)
    (hp : 0 ≤ p)
    (hint : ∀ m n, M ≤ m → M ≤ n → f m n = quadratic a b c d e g m n)
    (hstrip : ∀ m n, T ≤ m → n < M → dx3 p f m n = 0) :
    ∀ m n, max T (M+3*p) ≤ m → dx3 p f m n = 0 := by
  intro m n hm
  by_cases hn : n < M
  · exact hstrip m n (by omega) hn
  · unfold dx3
    rw [hint m n (by omega) (by omega),
        hint (m-p) n (by omega) (by omega),
        hint (m-2*p) n (by omega) (by omega),
        hint (m-3*p) n (by omega) (by omega)]
    exact quadratic_dx3 a b c d e g p m n

theorem interior_and_strips_y (f : Series) (a b c d e g M T q : Int)
    (hq : 0 ≤ q)
    (hint : ∀ m n, M ≤ m → M ≤ n → f m n = quadratic a b c d e g m n)
    (hstrip : ∀ m n, T ≤ n → m < M → dy3 q f m n = 0) :
    ∀ m n, max T (M+3*q) ≤ n → dy3 q f m n = 0 := by
  intro m n hn
  by_cases hm : m < M
  · exact hstrip m n (by omega) hm
  · unfold dy3
    rw [hint m n (by omega) (by omega),
        hint m (n-q) (by omega) (by omega),
        hint m (n-2*q) (by omega) (by omega),
        hint m (n-3*q) (by omega) (by omega)]
    exact quadratic_dy3 a b c d e g q m n

/-- The actual product denominator coefficient has finite rectangle support.
This is the coefficient-level formal rationality implication, not a heuristic
assertion that arbitrary affine slices of rational series remain rational. -/
theorem bounded_numerator (f : Series) (p q A B : Int)
    (hp : 0 ≤ p) (hq : 0 ≤ q)
    (hzero : ∀ m n, m < 0 ∨ n < 0 → f m n = 0)
    (hx : ∀ m n, A ≤ m → dx3 p f m n = 0)
    (hy : ∀ m n, B ≤ n → dy3 q f m n = 0) :
    ∀ m n, (m < 0 ∨ n < 0 ∨ A ≤ m ∨ B ≤ n) → dy3 q (dx3 p f) m n = 0 := by
  have hdx : ∀ m n, m < 0 ∨ n < 0 → dx3 p f m n = 0 := by
    intro m n h
    unfold dx3
    rw [hzero m n h, hzero (m-p) n (by omega),
        hzero (m-2*p) n (by omega), hzero (m-3*p) n (by omega)]
    omega
  intro m n h
  rcases h with hm | hn | hm | hn
  · unfold dy3
    rw [hdx m n (Or.inl hm), hdx m (n-q) (Or.inl hm),
        hdx m (n-2*q) (Or.inl hm), hdx m (n-3*q) (Or.inl hm)]
    omega
  · unfold dy3
    rw [hdx m n (Or.inr hn), hdx m (n-q) (Or.inr (by omega)),
        hdx m (n-2*q) (Or.inr (by omega)), hdx m (n-3*q) (Or.inr (by omega))]
    omega
  · unfold dy3
    rw [hx m n hm, hx m (n-q) hm, hx m (n-2*q) hm, hx m (n-3*q) hm]
    omega
  · rw [commute]
    unfold dx3
    rw [hy m n hn, hy (m-p) n hn, hy (m-2*p) n hn, hy (m-3*p) n hn]
    omega

/-- Exact rational-convolution consequence of the rank-two interior/strip
reduction. All coefficient bounds are explicit, with no truncation of the
series being verified. The surface Riemann-Roch polynomial is allowed to be
rational: clear its fixed denominator first. -/
theorem rank_two_rectangle (f : Series) (a b c d e g M Tx Ty p q : Int)
    (hp : 0 ≤ p) (hq : 0 ≤ q)
    (hzero : ∀ m n, m < 0 ∨ n < 0 → f m n = 0)
    (hint : ∀ m n, M ≤ m → M ≤ n → f m n = quadratic a b c d e g m n)
    (hx : ∀ m n, Tx ≤ m → n < M → dx3 p f m n = 0)
    (hy : ∀ m n, Ty ≤ n → m < M → dy3 q f m n = 0) :
    ∀ m n, (m < 0 ∨ n < 0 ∨ max Tx (M+3*p) ≤ m ∨ max Ty (M+3*q) ≤ n) →
      dy3 q (dx3 p f) m n = 0 := by
  exact bounded_numerator f p q _ _ hp hq hzero
    (interior_and_strips_x f a b c d e g M Tx p hp hint hx)
    (interior_and_strips_y f a b c d e g M Ty q hq hint hy)

/-- Single negative curve chamber: subtracting the integral fixed negative
part eliminates the whole nonnegative negative-direction parameter. This is
an exact abstract integer-coordinate identity. -/
theorem negative_chamber_translate (d f c k m n : Int) :
    d + m*f + n*c - (k+n)*c = d-k*c + m*f := by grind

/-- The ceiling of the rational negative-part coefficient translates exactly. -/
theorem ceiling_translate (a : Rat) (n : Int) : (a + (n : Rat)).ceil = a.ceil+n :=
  Rat.ceil_add_intCast

/-- The step of a finite difference may be any multiple of the original
quasipolynomial period. -/
theorem multiple_residue (m p r j : Int) (h : r ∣ p) :
    (m-j*p)%r=m%r := by
  have hz : p%r=0 := Int.emod_eq_zero_of_dvd h
  rw [Int.sub_emod,Int.mul_emod,hz]
  simp

def univariate3 (p : Int) (f : Int → Int) (m : Int) : Int :=
  f m-3*f (m-p)+3*f (m-2*p)-f (m-3*p)

theorem quasipolynomial_step (f a b c : Int → Int) (T r p : Int)
    (hp : 0 ≤ p) (hdiv : r ∣ p)
    (h : ∀ m, T ≤ m → f m = a (m%r)*m*m+b (m%r)*m+c (m%r)) :
    ∀ m, T+3*p ≤ m → univariate3 p f m=0 := by
  intro m hm
  unfold univariate3
  rw [h m (by omega),h (m-p) (by omega),h (m-2*p) (by omega),h (m-3*p) (by omega)]
  have h1 := multiple_residue m p r 1 hdiv
  simp only [Int.one_mul] at h1
  rw [h1,multiple_residue m p r 2 hdiv,multiple_residue m p r 3 hdiv]
  grind

/-- A common positive period exists for any finite list of positive periods;
no assumption of a common period is needed at the application site. -/
theorem finite_common_period (periods : List Int) (hpos : ∀ r ∈ periods, 0 < r) :
    ∃ p : Int, 0 < p ∧ ∀ r ∈ periods, r ∣ p := by
  induction periods with
  | nil => exact ⟨1,by omega,by simp⟩
  | cons r rs ih =>
    obtain ⟨p,hp,hd⟩ := ih (by intro t ht; exact hpos t (by simp [ht]))
    refine ⟨r*p,Int.mul_pos (hpos r (by simp)) hp,?_⟩
    intro t ht
    simp only [List.mem_cons] at ht
    rcases ht with e | ht
    · subst t; exact Int.dvd_mul_right _ _
    · obtain ⟨k,hk⟩ := hd t ht
      exact ⟨r*k,by rw [hk]; grind⟩

#print axioms ceiling_translate
#print axioms multiple_residue
#print axioms quasipolynomial_step
#print axioms finite_common_period
#print axioms quadratic_dx3
#print axioms quadratic_dy3
#print axioms commute
#print axioms interior_and_strips_x
#print axioms interior_and_strips_y
#print axioms bounded_numerator
#print axioms rank_two_rectangle
#print axioms negative_chamber_translate
end RankTwoSeries69
