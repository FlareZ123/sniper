import Std

/- Exact ordered-field core of the qualitative uniform BHC theorem.
   The manuscript gives the compactness, interpolation, Taylor/jet and
   tensor-matrix interpretations, and invokes scalar Putinar. -/
namespace UniformBHC10
open Lean.Grind Std
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- A second-order directional jet, storing Taylor coefficients (not derivatives).
structure J2 (R : Type) where
  c0 : R
  c1 : R
  c2 : R

def jm (p q : J2 R) : J2 R :=
  ⟨p.c0*q.c0,p.c1*q.c0+p.c0*q.c1,
   p.c2*q.c0+p.c1*q.c1+p.c0*q.c2⟩
def one : J2 R := ⟨1,0,0⟩
def damp (c : R) (g : J2 R) : J2 R :=
  ⟨1-c*g.c0,-c*g.c1,-c*g.c2⟩
def jp (p : J2 R) : Nat → J2 R
  | 0 => one
  | k+1 => jm p (jp p k)

def count : Nat → R
  | 0 => 0
  | k+1 => count k + 1

theorem count_add (m n : Nat) : (count (R := R) (m+n)) = count m + count n := by
  induction n with
  | zero => simp [count]; grind
  | succ n ih =>
    rw [show m + (n+1) = (m+n)+1 by omega]
    simp only [count, ih]
    grind

theorem count_twice (k : Nat) : count (R := R) (2*k) = 2*count k := by
  rw [show 2*k=k+k by omega, count_add]
  grind

-- The first-order coefficient of an arbitrary integer power of the damping
-- factor at an active constraint, proved by induction for all k.
theorem power_first (p : J2 R) (h : p.c0=1) (k : Nat) :
  (jp p k).c0 = 1 ∧ (jp p k).c1 = (count (R := R) k)*p.c1 := by
  induction k with
  | zero => simp [jp,one,count]; grind
  | succ k ih =>
    rcases ih with ⟨h0,h1⟩
    simp only [jp,jm,h,h0,h1,count]
    grind

-- At a selected active constraint: multiplier s^2 with zero first derivative.
-- The second-order coefficient is λ*g2 - 2K*c*λ*g1^2. Doubling
-- yields the manuscript's Hessian penalty 4K*c*λ*g1^2.
theorem active_damping_jet (g s : J2 R) (c : R) (k : Nat)
    (hg : g.c0=0) (hs : s.c1=0) :
    let p := jm (jm g (jm s s)) (jp (damp c g) (2*k))
    p.c0=0 ∧ p.c1=s.c0*s.c0*g.c1 ∧
      p.c2=s.c0*s.c0*(g.c2-(2*(count (R := R) k))*c*g.c1*g.c1) := by
  have hbase : (damp c g).c0=1 := by simp [damp,hg]; grind
  obtain ⟨hp0,hp1⟩ := power_first (damp c g) hbase (2*k)
  have hp1' : (jp (damp c g) (2*k)).c1 = 2*count k*(-c*g.c1) := by
    rw [hp1, count_twice]
    rfl
  simp only [jm,hg,hs,hp0,hp1']
  grind

-- Unselected multiplier with value and first derivative zero contributes no
-- Taylor coefficients through order two, regardless of constraint activity.
theorem inactive_damping_jet (g s : J2 R) (c : R) (k : Nat)
    (h0 : s.c0=0) (h1 : s.c1=0) :
    let p := jm (jm g (jm s s)) (jp (damp c g) (2*k))
    p.c0=0 ∧ p.c1=0 ∧ p.c2=0 := by
  simp [jm,h0,h1]
  grind

-- Hermite interpolation: if A(t_i)=1, B=A(1-A'(t_i)(t-t_i))
-- has value 1 and derivative zero at t_i; double roots at other nodes remain.
theorem hermite_selected (a : J2 R) (h : a.c0=1) :
    let b := jm a (⟨1,-a.c1,0⟩ : J2 R)
    b.c0=1 ∧ b.c1=0 := by
  simp [jm,h]
  grind

theorem hermite_other (a b : J2 R) (h0 : a.c0=0) (h1 : a.c1=0) :
    (jm a b).c0=0 ∧ (jm a b).c1=0 := by
  simp [jm,h0,h1]
  grind

-- A scalar form of the PSD penalty estimate on tangent+normal blocks.
-- The cross term is controlled by one completed square; the extra normal
-- margin (the last term) may be arbitrarily chosen positive.
theorem block_penalty (h L t n : R) (hh : 0 < h) :
    h*t*t-2*L*t*n+((L*L)/h)*n*n ≥ 0 := by
  have hsq0 : 0 ≤ (h*t-L*n)^2 := OrderedRing.sq_nonneg
  have hsq : 0 ≤ (h*t-L*n)*(h*t-L*n) := by grind
  have heq : h*(h*t*t-2*L*t*n+((L*L)/h)*n*n) =
      (h*t-L*n)*(h*t-L*n) := by
    grind
  by_cases hn : h*t*t-2*L*t*n+((L*L)/h)*n*n ≥ 0
  · exact hn
  · have hn' : 0 < -(h*t*t-2*L*t*n+((L*L)/h)*n*n) := by grind
    have hp := OrderedRing.mul_pos hh hn'
    grind

-- Scalar algebra behind the rank-one diagonal-dominance decomposition.
-- Pair (i,j) contributes b to off diagonal and tau to each diagonal.
theorem pair_diagonal (a b tau u v : R) :
    ((tau+b)/2)*(u+v)*(u+v)+((tau-b)/2)*(u-v)*(u-v) =
      tau*u*u + 2*b*u*v + tau*v*v := by
  grind

-- Gram corrections preserve a quadratic evaluation because each syzygy
-- vanishes; here the two-coordinate Koszul identity is exact.
theorem koszul (a b t : R) : b*(t*a)-a*(t*b)=0 := by grind

theorem rank_one_penalty_two (a b : R) :
    a*((a*a+b*b)*a-a*(a*a+b*b))+
      b*((a*a+b*b)*b-b*(a*a+b*b))=0 := by grind

-- Finite-dimensional Lagrange identity, for arbitrary paired coordinates.
-- No enumeration of dimensions or test inputs is used.
def aa : List (R × R) → R
  | [] => 0
  | (a,_)::xs => a*a+aa xs
def bb : List (R × R) → R
  | [] => 0
  | (_,b)::xs => b*b+bb xs
def ab : List (R × R) → R
  | [] => 0
  | (a,b)::xs => a*b+ab xs
def row (a b : R) : List (R × R) → R
  | [] => 0
  | (u,v)::xs => (a*v-b*u)*(a*v-b*u)+row a b xs
def area : List (R × R) → R
  | [] => 0
  | (a,b)::xs => row a b xs+area xs

theorem row_formula (a b : R) (xs : List (R × R)) :
  row a b xs=a*a*bb xs+b*b*aa xs-2*a*b*ab xs := by
  induction xs with
  | nil => simp only [row,aa,bb,ab]; grind
  | cons p xs ih =>
    rcases p with ⟨u,v⟩
    simp only [row,aa,bb,ab,ih]
    grind

theorem lagrange_identity (xs : List (R × R)) :
    aa xs*bb xs-ab xs*ab xs=area xs := by
  induction xs with
  | nil => simp only [aa,bb,ab,area]; grind
  | cons p xs ih =>
    rcases p with ⟨a,b⟩
    simp only [aa,bb,ab,area,row_formula]
    grind

theorem row_nonneg (a b : R) (xs : List (R × R)) : 0 ≤ row a b xs := by
  induction xs with
  | nil => simp only [row]; grind
  | cons p xs ih =>
    rcases p with ⟨u,v⟩
    have h : 0 ≤ (a*v-b*u)^2 := OrderedRing.sq_nonneg
    simp only [row]
    grind

theorem area_nonneg (xs : List (R × R)) : 0 ≤ area xs := by
  induction xs with
  | nil => simp only [area]; grind
  | cons p xs ih =>
    rcases p with ⟨a,b⟩
    have h := row_nonneg a b xs
    simp only [area]
    grind

theorem rank_one_psd (xs : List (R × R)) :
    0 ≤ aa xs*bb xs-ab xs*ab xs := by
  rw [lagrange_identity]
  exact area_nonneg xs

-- A zero row sum forces every individual minor to vanish.
theorem row_zero_minor (a b : R) (xs : List (R × R))
    (h : row a b xs=0) (p : R × R) (hp : p ∈ xs) :
    a*p.2-b*p.1=0 := by
  induction xs with
  | nil => simp at hp
  | cons q xs ih =>
    rcases q with ⟨u,v⟩
    have htail := row_nonneg a b xs
    have hs : 0 ≤ (a*v-b*u)^2 := OrderedRing.sq_nonneg
    simp only [row] at h
    have ht : row a b xs=0 := by grind
    have hz : a*v-b*u=0 := by grind
    simp only [List.mem_cons] at hp
    rcases hp with heq | hp
    · subst p; exact hz
    · exact ih ht hp

-- Zero total area forces every pairwise minor to vanish.
theorem area_zero_minors (xs : List (R × R)) (h : area xs=0)
    (p q : R × R) (hp : p ∈ xs) (hq : q ∈ xs) :
    p.1*q.2-p.2*q.1=0 := by
  induction xs with
  | nil => simp at hp
  | cons t xs ih =>
    rcases t with ⟨a,b⟩
    have hr := row_nonneg a b xs
    have ha := area_nonneg xs
    simp only [area] at h
    have hr0 : row a b xs=0 := by grind
    have ha0 : area xs=0 := by grind
    simp only [List.mem_cons] at hp hq
    rcases hp with hp | hp <;> rcases hq with hq | hq
    · subst p; subst q; grind
    · subst p; exact row_zero_minor a b xs hr0 q hq
    · subst q
      have hm := row_zero_minor a b xs hr0 p hp
      grind
    · exact ih ha0 hp hq

-- Exact kernel statement: if the first vector has any nonzero coordinate,
-- equality in the PSD correction implies proportionality of all coordinates.
theorem rank_one_kernel (xs : List (R × R))
    (h : aa xs*bb xs-ab xs*ab xs=0)
    (p : R × R) (hp : p ∈ xs) (hn : p.1 ≠ 0) :
    ∀ q ∈ xs, q.2=(p.2/p.1)*q.1 := by
  intro q hq
  rw [lagrange_identity] at h
  have hm := area_zero_minors xs h p q hp hq
  grind

#print axioms count_add
#print axioms count_twice
#print axioms power_first
#print axioms active_damping_jet
#print axioms inactive_damping_jet
#print axioms hermite_selected
#print axioms hermite_other
#print axioms block_penalty
#print axioms pair_diagonal
#print axioms koszul
#print axioms rank_one_penalty_two
#print axioms row_formula
#print axioms lagrange_identity
#print axioms row_nonneg
#print axioms area_nonneg
#print axioms rank_one_psd
#print axioms row_zero_minor
#print axioms area_zero_minors
#print axioms rank_one_kernel
end UniformBHC10
