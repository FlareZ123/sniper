import Std

/-! Concrete scalar periodicity certificate for C6 square C8.
Any homomorphism from a finite abelian group of exponent six to Z/6
can be checked coordinatewise. Such homomorphisms separate points of
(C2)^4 x C3, using embeddings 1 -> 3 and 1 -> 2 respectively. -/
namespace CyclePeriod

def Pair (a : Int → Int → Int) (i j : Int) : Int := a i j + a (i+1) (j+1)

def Magic (a : Int → Int → Int) (mu : Int) : Prop :=
  ∀ i j : Int, (a (i-1) j + a (i+1) j + a i (j-1) + a i (j+1) - mu) % 6 = 0

theorem pair_relation (a : Int → Int → Int) (mu : Int) (h : Magic a mu) (i j : Int) :
    (Pair a i j + Pair a (i-1) (j+1) - mu) % 6 = 0 := by
  have h1 := h i (j+1)
  unfold Pair
  have e1 : j+1-1=j := by omega
  have e2 : i-1+1=i := by omega
  rw [e1] at h1
  rw [e2]
  omega

theorem pair_shift (a : Int → Int → Int) (mu : Int) (h : Magic a mu) (i j : Int) :
    Pair a (i-2) (j+2) % 6 = Pair a i j % 6 := by
  have h1 := pair_relation a mu h i j
  have h2 := pair_relation a mu h (i-1) (j+1)
  have ei : i-1-1=i-2 := by omega
  have ej : j+1+1=j+2 := by omega
  rw [ei,ej] at h2
  omega

theorem pair_period_x (a : Int → Int → Int) (hx : ∀ i j, a (i+6) j = a i j) (i j : Int) :
    Pair a (i+6) j = Pair a i j := by
  unfold Pair
  have e : i+6+1=i+1+6 := by omega
  rw [e,hx,hx]

theorem pair_period_y (a : Int → Int → Int) (hy : ∀ i j, a i (j+8) = a i j) (i j : Int) :
    Pair a i (j+8) = Pair a i j := by
  unfold Pair
  have e : j+8+1=j+1+8 := by omega
  rw [e,hy,hy]

def U (a : Int → Int → Int) (t : Int) : Int := Pair a t t

theorem diag_period_six (a : Int → Int → Int) (mu : Int) (h : Magic a mu)
    (hx : ∀ i j, a (i+6) j = a i j) (t : Int) : U a (t+6) % 6 = U a t % 6 := by
  have h1 := pair_shift a mu h t t
  have h2 := pair_shift a mu h (t-2) (t+2)
  have h3 := pair_shift a mu h (t-4) (t+4)
  have e1 : t-2-2=t-4 := by omega
  have e2 : t+2+2=t+4 := by omega
  have e3 : t-4-2=t-6 := by omega
  have e4 : t+4+2=t+6 := by omega
  rw [e1,e2] at h2
  rw [e3,e4] at h3
  have h4 := pair_period_x a hx (t-6) (t+6)
  have h5 := pair_period_x a hx t (t+6)
  have e5 : t-6+6=t := by omega
  rw [e5] at h4
  unfold U
  omega

theorem diag_period_four (a : Int → Int → Int) (mu : Int) (h : Magic a mu)
    (hy : ∀ i j, a i (j+8) = a i j) (t : Int) : U a (t+4) % 6 = U a t % 6 := by
  have h1 := pair_shift a mu h (t+4) (t+4)
  have h2 := pair_shift a mu h (t+2) (t+6)
  have e1 : t+4-2=t+2 := by omega
  have e2 : t+4+2=t+6 := by omega
  have e3 : t+2-2=t := by omega
  have e4 : t+6+2=t+8 := by omega
  rw [e1,e2] at h1
  rw [e3,e4] at h2
  have h3 := pair_period_y a hy t t
  unfold U
  omega

theorem diag_period_two (a : Int → Int → Int) (mu : Int) (h : Magic a mu)
    (hx : ∀ i j, a (i+6) j = a i j)
    (hy : ∀ i j, a i (j+8) = a i j) (t : Int) : U a (t+2) % 6 = U a t % 6 := by
  have h1 := diag_period_six a mu h hx t
  have h2 := diag_period_four a mu h hy (t+2)
  have e : t+2+4=t+6 := by omega
  rw [e] at h2
  omega

theorem drift (a : Int → Int → Int) (mu : Int) (h : Magic a mu)
    (hx : ∀ i j, a (i+6) j = a i j)
    (hy : ∀ i j, a i (j+8) = a i j) (t : Int) :
    (a (t+4) (t+4) - a (t+2) (t+2)) % 6 = (a (t+2) (t+2) - a t t) % 6 := by
  have h1 := diag_period_two a mu h hx hy t
  have h2 := diag_period_two a mu h hx hy (t+1)
  unfold U Pair at h1 h2
  have e1 : t+2+1=t+3 := by omega
  have e2 : t+1+2=t+3 := by omega
  have e3 : t+1+2+1=t+4 := by omega
  have e4 : t+1+1=t+2 := by omega
  rw [e1] at h1
  rw [e3,e2,e4] at h2
  omega

theorem scalar_collision (a : Int → Int → Int) (mu : Int) (h : Magic a mu)
    (hx : ∀ i j, a (i+6) j = a i j)
    (hy : ∀ i j, a i (j+8) = a i j) : a 0 0 % 6 = a 0 4 % 6 := by
  have d0 := drift a mu h hx hy 0
  have d2 := drift a mu h hx hy 2
  have d4 := drift a mu h hx hy 4
  have d6 := drift a mu h hx hy 6
  have d8 := drift a mu h hx hy 8
  change (a 4 4 - a 2 2) % 6 = (a 2 2 - a 0 0) % 6 at d0
  change (a 6 6 - a 4 4) % 6 = (a 4 4 - a 2 2) % 6 at d2
  change (a 8 8 - a 6 6) % 6 = (a 6 6 - a 4 4) % 6 at d4
  change (a 10 10 - a 8 8) % 6 = (a 8 8 - a 6 6) % 6 at d6
  change (a 12 12 - a 10 10) % 6 = (a 10 10 - a 8 8) % 6 at d8
  have h1 := hx 6 12
  have h2 := hx 0 12
  have h3 := hy 0 4
  change a 12 12 = a 6 12 at h1
  change a 6 12 = a 0 12 at h2
  change a 0 12 = a 0 4 at h3
  omega

#print axioms scalar_collision
end CyclePeriod
