import Std
namespace AcmeSaddle74

-- A finite rational law with unnormalized nonnegative weights.  The identity
-- proves the exact pairwise variance bridge used for the Fourier block bound.
abbrev Atom := Rat × Rat

def mass : List Atom → Rat
  | [] => 0
  | (p, _) :: xs => p + mass xs

def moment1 : List Atom → Rat
  | [] => 0
  | (p, y) :: xs => p*y + moment1 xs

def moment2 : List Atom → Rat
  | [] => 0
  | (p, y) :: xs => p*y^2 + moment2 xs

def cross (x : Rat) : List Atom → Rat
  | [] => 0
  | (p, y) :: xs => p*(y-x)^2 + cross x xs

def pairCost : List Atom → Rat
  | [] => 0
  | (p, y) :: xs => p * cross y xs + pairCost xs

theorem cross_formula (x : Rat) (l : List Atom) :
    cross x l = moment2 l - 2*x*moment1 l + x^2*mass l := by
  induction l with
  | nil => simp [cross,moment2,moment1,mass]; grind
  | cons a xs ih =>
    rcases a with ⟨p,y⟩
    simp only [cross,moment2,moment1,mass,ih]
    grind

theorem pair_variance (l : List Atom) :
    pairCost l = mass l * moment2 l - (moment1 l)^2 := by
  induction l with
  | nil => simp [pairCost,mass,moment2,moment1]; grind
  | cons a xs ih =>
    rcases a with ⟨p,y⟩
    simp only [pairCost,mass,moment2,moment1,ih,cross_formula]
    grind

theorem cross_nonnegative (x : Rat) (l : List Atom)
    (h : ∀ a ∈ l, 0 ≤ a.1) : 0 ≤ cross x l := by
  induction l with
  | nil => simp [cross]
  | cons a xs ih =>
    rcases a with ⟨p,y⟩
    have hp : 0 ≤ p := h (p,y) (by simp)
    have hxs : ∀ a ∈ xs, 0 ≤ a.1 := by
      intro a ha
      exact h a (by simp [ha])
    have hsq : 0 ≤ (y-x)^2 := by
      rcases Rat.le_total (a:=0) (b:=y-x) with hpos|hneg
      · exact Rat.pow_nonneg hpos
      · have hn := Rat.neg_le_neg hneg
        have hn' : 0 ≤ -(y-x) := by grind
        have hp' : 0 ≤ (-(y-x))^2 := Rat.pow_nonneg hn'
        have he : (-(y-x))^2 = (y-x)^2 := by grind
        rwa [he] at hp' 
    have hprod := Rat.mul_nonneg hp hsq
    simp only [cross]
    exact Rat.add_nonneg hprod (ih hxs)

theorem pair_nonnegative (l : List Atom) (h : ∀ a ∈ l, 0 ≤ a.1) :
    0 ≤ pairCost l := by
  induction l with
  | nil => simp [pairCost]
  | cons a xs ih =>
    rcases a with ⟨p,y⟩
    have hp : 0 ≤ p := h (p,y) (by simp)
    have hxs : ∀ a ∈ xs, 0 ≤ a.1 := by
      intro a ha
      exact h a (by simp [ha])
    simp only [pairCost]
    exact Rat.add_nonneg (Rat.mul_nonneg hp (cross_nonnegative y xs hxs)) (ih hxs)

theorem two_atoms_variance_lower (p q x y : Rat) (l : List Atom)
    (hp : 0 ≤ p) (hq : 0 ≤ q) (hl : ∀ a ∈ l, 0 ≤ a.1)
    (hm : mass ((p,x)::(q,y)::l) = 1) :
    p*q*(y-x)^2 ≤ moment2 ((p,x)::(q,y)::l) - (moment1 ((p,x)::(q,y)::l))^2 := by
  have hpair := pair_variance ((p,x)::(q,y)::l)
  rw [hm, Rat.one_mul] at hpair
  rw [← hpair]
  simp only [pairCost,cross]
  have h1 := Rat.mul_nonneg hp (cross_nonnegative x l hl)
  have h2 := Rat.mul_nonneg hq (cross_nonnegative y l hl)
  have h3 := pair_nonnegative l hl
  grind

-- Oppositely ordered multiplier gives nonpositive covariance, independent
-- of normalization.  Specializing u to increasing raw moments and v to
-- d_m*r_m^(-alpha) yields the geometric stochastic domination.
abbrev CovAtom := Rat × Rat × Rat

def cmass : List CovAtom → Rat
  | [] => 0
  | (p, _, _)::xs => p + cmass xs

def cmu : List CovAtom → Rat
  | [] => 0
  | (p, u, _)::xs => p*u + cmu xs

def cmv : List CovAtom → Rat
  | [] => 0
  | (p, _, v)::xs => p*v + cmv xs

def cmuv : List CovAtom → Rat
  | [] => 0
  | (p, u, v)::xs => p*u*v + cmuv xs

def ccross (u v : Rat) : List CovAtom → Rat
  | [] => 0
  | (p,a,b)::xs => p*(a-u)*(b-v) + ccross u v xs

def cpairs : List CovAtom → Rat
  | [] => 0
  | (p,u,v)::xs => p*ccross u v xs + cpairs xs

theorem ccross_formula (u v : Rat) (l : List CovAtom) :
    ccross u v l = cmuv l - u*cmv l - v*cmu l + u*v*cmass l := by
  induction l with
  | nil => simp [ccross,cmuv,cmv,cmu,cmass]; grind
  | cons a xs ih =>
    rcases a with ⟨p,a,b⟩
    simp only [ccross,cmuv,cmv,cmu,cmass,ih]
    grind

theorem pair_covariance (l : List CovAtom) :
    cpairs l = cmass l*cmuv l - cmu l*cmv l := by
  induction l with
  | nil => simp [cpairs,cmass,cmuv,cmu,cmv]; grind
  | cons a xs ih =>
    rcases a with ⟨p,u,v⟩
    simp only [cpairs,cmass,cmuv,cmu,cmv,ih,ccross_formula]
    grind

theorem ccross_nonpositive (u v : Rat) (l : List CovAtom)
    (hw : ∀ a ∈ l, 0 ≤ a.1)
    (hs : ∀ a ∈ l, (a.2.1-u)*(a.2.2-v) ≤ 0) : ccross u v l ≤ 0 := by
  induction l with
  | nil => simp [ccross]
  | cons a xs ih =>
    rcases a with ⟨p,a,b⟩
    have hp : 0 ≤ p := hw (p,a,b) (by simp)
    have hab : (a-u)*(b-v) ≤ 0 := hs (p,a,b) (by simp)
    have hw' : ∀ a ∈ xs, 0 ≤ a.1 := by
      intro a ha
      exact hw a (by simp [ha])
    have hs' : ∀ a ∈ xs, (a.2.1-u)*(a.2.2-v) ≤ 0 := by
      intro a ha
      exact hs a (by simp [ha])
    have hprod : p*(a-u)*(b-v) ≤ 0 := by
      rw [Rat.mul_assoc]
      have hh := Rat.mul_le_mul_of_nonneg_left hab hp
      have hz : p*0 = 0 := by grind
      rwa [hz] at hh
    simp only [ccross]
    have hh := ih hw' hs'
    grind

theorem covariance_nonpositive (l : List CovAtom)
    (hw : ∀ a ∈ l, 0 ≤ a.1)
    (hs : ∀ a ∈ l, ∀ b ∈ l, (a.2.1-b.2.1)*(a.2.2-b.2.2) ≤ 0) :
    cmass l*cmuv l ≤ cmu l*cmv l := by
  suffices hh : cpairs l ≤ 0 by
    rw [pair_covariance] at hh
    grind
  induction l with
  | nil => simp [cpairs]
  | cons a xs ih =>
    rcases a with ⟨p,u,v⟩
    have hp : 0 ≤ p := hw (p,u,v) (by simp)
    have hw' : ∀ a ∈ xs, 0 ≤ a.1 := by
      intro a ha
      exact hw a (by simp [ha])
    have hs' : ∀ a ∈ xs, ∀ b ∈ xs, (a.2.1-b.2.1)*(a.2.2-b.2.2) ≤ 0 := by
      intro a ha b hb
      exact hs a (by simp [ha]) b (by simp [hb])
    have hc : ccross u v xs ≤ 0 := ccross_nonpositive u v xs hw' (by
      intro a ha
      exact hs a (by simp [ha]) (p,u,v) (by simp))
    simp only [cpairs]
    have hh := Rat.mul_le_mul_of_nonneg_left hc hp
    have hz : p*0 = 0 := by grind
    rw [hz] at hh
    have hh2 := ih hw' hs'
    grind

-- Polynomial identity in the logarithm's sixth-order remainder.
theorem square_remainder (w u b : Rat) :
    w^2-u^2-2*u*b = (w-u)^2+2*u*(w-u-b) := by grind

theorem sixth_constant : (1:Rat)/720 + 1/72 + 1/48 + 1/12 ≤ 1/8 := by grind

theorem edgeworth_sign (beta : Rat) :
    (beta+2)*(beta+3)/8 - 5*(beta+2)^2/24 = -(beta+2)*(2*beta+1)/24 := by grind

-- Explicit Gaussian moments appearing in the error estimate.
def oddDouble : Nat → Nat
  | 0 => 1
  | n+1 => (2*n+1)*oddDouble n

theorem gaussian_moments :
    oddDouble 2 = 3 ∧ oddDouble 3 = 15 ∧ oddDouble 4 = 105 ∧
    oddDouble 5 = 945 ∧ oddDouble 6 = 10395 := by decide

-- Pairwise difference block: sum_{i=1}^h i^2 >= h^3/3.
def squareSum : Nat → Nat
  | 0 => 0
  | n+1 => squareSum n + (n+1)^2

theorem square_sum_formula (h : Nat) : 6*squareSum h = h*(h+1)*(2*h+1) := by
  induction h with
  | zero => decide
  | succ h ih =>
    simp only [squareSum,Nat.mul_add,ih]
    grind

theorem square_sum_lower (h : Nat) : h^3 ≤ 3*squareSum h := by
  have hf := square_sum_formula h
  have hprod : 2*h^3 ≤ h*(h+1)*(2*h+1) := by
    calc
      2*h^3 = h*h*(2*h) := by grind
      _ ≤ h*(h+1)*(2*h+1) := by
        exact Nat.mul_le_mul (Nat.mul_le_mul_left h (Nat.le_succ h)) (Nat.le_succ _)
  omega

theorem half_floor_bound (m : Nat) (hm : 2 ≤ m) : m ≤ 3*(m/2) := by omega

theorem half_square_block (m : Nat) (hm : 2 ≤ m) : m^3 ≤ 81*squareSum (m/2) := by
  have h1 := half_floor_bound m hm
  have h2 := Nat.pow_le_pow_left h1 3
  have h3 := square_sum_lower (m/2)
  have he : (3*(m/2))^3 = 27*(m/2)^3 := by grind
  rw [he] at h2
  omega

-- All pairwise differences in a consecutive block of length m.
-- weightedSquare m = sum_{h=1}^{m-1} (m-h)*h^2.
def weightedSquare : Nat → Nat
  | 0 => 0
  | m+1 => weightedSquare m + squareSum m

theorem weighted_square_formula (m : Nat) : 12*weightedSquare m + m^2 = m^4 := by
  induction m with
  | zero => decide
  | succ m ih =>
    have hs := square_sum_formula m
    simp only [weightedSquare,Nat.mul_add]
    grind

theorem weighted_square_lower (m : Nat) (hm : 2 ≤ m) :
    m^4 ≤ 16*weightedSquare m := by
  have hf := weighted_square_formula m
  have h2 : 4 ≤ m^2 := by
    have h := Nat.pow_le_pow_left hm 2
    exact h
  have hp := Nat.mul_le_mul_right (m^2) h2
  have he : m^2*m^2 = m^4 := by grind
  rw [he] at hp
  omega

-- Rising-factorial inequality for rigorous geometric-moment tails.
def rising (m : Nat) : Nat → Nat
  | 0 => 1
  | j+1 => rising m j * (m+j)

theorem power_le_rising (m j : Nat) : m^j ≤ rising m j := by
  induction j with
  | zero => simp [rising]
  | succ j ih =>
    rw [Nat.pow_succ,rising]
    exact Nat.mul_le_mul ih (by omega)

-- Every positive-index composition has a part at least average size.
theorem sum_le_length_mul (l : List Nat) (b : Nat) (h : ∀ k ∈ l, k ≤ b) :
    l.sum ≤ l.length*b := by
  induction l with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hx : ∀ k ∈ xs, k ≤ b := by intro k hk; exact h k (by simp [hk])
    have ht := ih hx
    simp only [List.sum_cons,List.length_cons,Nat.add_mul,Nat.one_mul]
    omega

def maxPart : List Nat → Nat
  | [] => 0
  | a::xs => max a (maxPart xs)

theorem part_le_max (l : List Nat) (k : Nat) (hk : k ∈ l) : k ≤ maxPart l := by
  induction l with
  | nil => simp at hk
  | cons a xs ih =>
    simp only [List.mem_cons] at hk
    simp only [maxPart]
    rcases hk with h|h
    · rw [h]; exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih h) (Nat.le_max_right _ _)

theorem max_mem (l : List Nat) (h : 0 < l.length) : maxPart l ∈ l := by
  induction l with
  | nil => simp at h
  | cons a xs ih =>
    cases xs with
    | nil => simp [maxPart]
    | cons b ys =>
      have hm := ih (by simp)
      change max a (maxPart (b::ys)) ∈ a::b::ys
      by_cases hh : maxPart (b::ys) ≤ a
      · rw [Nat.max_eq_left hh]
        exact List.mem_cons_self
      · have hh' : a ≤ maxPart (b::ys) := by omega
        rw [Nat.max_eq_right hh']
        exact List.mem_cons_of_mem _ hm

theorem composition_large_part (l : List Nat) (hn : 0 < l.length) :
    ∃ k ∈ l, l.sum ≤ l.length*k := by
  exact ⟨maxPart l, max_mem l hn, sum_le_length_mul l (maxPart l) (by intro k hk; exact part_le_max l k hk)⟩

#print axioms cross_formula
#print axioms pair_variance
#print axioms two_atoms_variance_lower
#print axioms ccross_formula
#print axioms pair_covariance
#print axioms covariance_nonpositive
#print axioms square_remainder
#print axioms sixth_constant
#print axioms edgeworth_sign
#print axioms gaussian_moments
#print axioms square_sum_formula
#print axioms square_sum_lower
#print axioms half_square_block
#print axioms weighted_square_formula
#print axioms weighted_square_lower
#print axioms power_le_rising
#print axioms composition_large_part
end AcmeSaddle74
