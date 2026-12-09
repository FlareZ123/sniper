import Std

/-! Arithmetic and well-founded dependency cores of Agent22's finite
q-adic solver. The representation-count and analytic q-series identities,
formal series coefficient interpretation, and actual finite certificates
are established separately in the manuscript and exact checker. -/
namespace FrobeniusTruncation22

theorem quadratic_period (r L H n b : Int) (hb : r*r*L = 2*b) :
    r*r*(n+L)*(n+L)-2*H*(n+L) - (r*r*n*n-2*H*n)
      = 2*L*(r*r*n-H+b) := by grind

-- A difference of integral exponents on the same residue is an integer.
-- The ceiling remainders in the half-open interval must therefore coincide.
theorem fractional_period (D a b j : Int) (hD : 0 < D)
    (ha : 0 ≤ a ∧ a < D) (hb : 0 ≤ b ∧ b < D)
    (h : a-b = D*j) : a=b := by
  by_cases hj : 0 < j
  · have hh := Int.mul_nonneg (by omega : 0 ≤ D) (by omega : 0 ≤ j-1)
    grind
  · by_cases hk : j < 0
    · have hh := Int.mul_nonneg (by omega : 0 ≤ D) (by omega : 0 ≤ -j-1)
      grind
    · have hj0 : j=0 := by omega
      simp [hj0] at h
      omega

-- Fractional normalization changes the exponent by less than one.
-- Therefore an integral off-edge exponent with real cost >=1 is positive.
theorem off_exponent_positive (D c a b e : Int) (hD : 0 < D)
    (hc : D ≤ c) (ha : 0 ≤ a ∧ a < D) (hb : 0 ≤ b ∧ b < D)
    (he : D*e = c+a-b) : 1 ≤ e := by
  by_cases h : 1 ≤ e
  · exact h
  · have hh := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0 ≤ D) (by omega : e ≤ 0)
    omega

-- At a precision boundary the same argument shows the term vanishes.
theorem off_exponent_prune (D c a b e K : Int) (hD : 0 < D)
    (hc : D*K ≤ c) (ha : 0 ≤ a ∧ a < D) (hb : 0 ≤ b ∧ b < D)
    (he : D*e = c+a-b) : K ≤ e := by
  by_cases h : K ≤ e
  · exact h
  · have hh := Int.mul_nonneg (by omega : 0 ≤ D) (by omega : 0 ≤ K-e-1)
    grind

-- No retained forward coefficient crosses N when the off-edge cost
-- grows at least linearly and the maximum forward offset is D0.
-- All valuations are scaled by a positive integer denominator.
theorem forward_boundary (N m k n D0 cutoff : Int)
    (hn : n=m+k) (hk : k≤D0) (hN : cutoff+D0≤N)
    (h : N<n) : cutoff<m := by omega

-- The exact polynomial intercept is a quadratic in the Euler degree.
theorem intercept_group (d L r k0 u v C0 A B C : Int)
    (hA : A=d*L+r*d*d)
    (hB : B= -d*L-2*L*u*d-2*r*k0*d-((2-r)*d-r)*d)
    (hC : C=C0+2*L*u*k0+r*k0*k0+((2-r)*d-r)*k0) :
    A*v*v+B*v+C = C0+d*L*v*(v-1)+2*L*u*(k0-d*v)
                  +r*(k0-d*v)*(k0-d*v)+((2-r)*d-r)*(k0-d*v) := by
  subst A B C
  grind

theorem cost_at_fixed (A B C d r delta0 T v : Int) :
    A*v*v+B*v+C+2*d*(delta0-r*v)*T
      = A*v*v+(B-2*d*r*T)*v+C+2*d*delta0*T := by grind

theorem cost_at_boundary (A B C d r delta0 k0 v : Int) :
    A*v*v+B*v+C+2*d*(delta0-r*v)*(d*v-k0)
      = (A-2*d*d*r)*v*v+(B+2*d*(delta0*d+r*k0))*v+C-2*d*delta0*k0 := by grind

theorem concave_min (A B C lo x hi : Int) (ha : A≤0)
    (hl : lo≤x) (hh : x≤hi) :
    A*lo*lo+B*lo+C ≤ A*x*x+B*x+C ∨
    A*hi*hi+B*hi+C ≤ A*x*x+B*x+C := by
  by_cases hs : 0≤A*(x+lo)+B
  · left
    have h := Int.mul_nonneg (by omega : 0≤x-lo) hs
    grind
  · right
    have hm := Int.mul_nonpos_of_nonpos_of_nonneg ha (by omega : 0≤hi-lo)
    have hs2 : A*(hi+x)+B ≤ 0 := by grind
    have h := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0≤hi-x) hs2
    grind

theorem convex_min (A B C u x : Int) (ha : 0≤A)
    (hl : A*(2*u-1)+B ≤ 0) (hh : 0≤A*(2*u+1)+B) :
    A*u*u+B*u+C ≤ A*x*x+B*x+C := by
  by_cases h : x=u
  · simp [h]
  · by_cases hx : u<x
    · have hm := Int.mul_nonneg ha (by omega : 0≤x-u-1)
      have hs : 0≤A*(x+u)+B := by grind
      have hp := Int.mul_nonneg (by omega : 0≤x-u) hs
      grind
    · have hm := Int.mul_nonpos_of_nonneg_of_nonpos ha (by omega : x-u+1≤0)
      have hs : A*(x+u)+B≤0 := by grind
      have hp := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0≤u-x) hs
      grind

-- The coefficient of degree j at index m depends only on lower degree
-- anywhere in the finite range or on degree j at a strictly lower index.
-- This is the exact lexicographic induction, not a forward-only assumption.
theorem triangular_unique (f g : Nat → Nat → Int) (T N : Nat)
    (hbase : ∀ j m, m<T → f j m=g j m)
    (hstep : ∀ j m, T≤m → m≤N →
      (∀ i n, n≤N → (i<j ∨ (i=j ∧ n<m)) → f i n=g i n) → f j m=g j m) :
    ∀ j m, m≤N → f j m=g j m := by
  intro j
  induction j using Nat.strongRecOn with
  | ind j ih =>
    intro m
    induction m using Nat.strongRecOn with
    | ind m hm =>
      intro hn
      by_cases h : m<T
      · exact hbase j m h
      · apply hstep j m (by omega) hn
        intro i n hn' hp
        rcases hp with hp | ⟨rfl,hp⟩
        · exact ih i hp n hn'
        · exact hm n hp hn'

#print axioms quadratic_period
#print axioms fractional_period
#print axioms off_exponent_positive
#print axioms off_exponent_prune
#print axioms forward_boundary
#print axioms intercept_group
#print axioms cost_at_fixed
#print axioms cost_at_boundary
#print axioms concave_min
#print axioms convex_min
#print axioms triangular_unique
end FrobeniusTruncation22
