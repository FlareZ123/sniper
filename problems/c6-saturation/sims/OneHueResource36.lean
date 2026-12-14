import Std

namespace OneHueResource36

/- Integral improvement of the four-contact resource count. -/
theorem integral_contact (m s : Nat) (h : 4 ≤ 3*m+s) :
    2 ≤ m+s := by omega

theorem self_le_square (n : Nat) : n ≤ n*n := by
  by_cases h : n=0
  · subst n
    decide
  · have hn : 1 ≤ n := by omega
    have hm := Nat.mul_le_mul_right n hn
    simpa only [Nat.one_mul] using hm

/- The integer minimum of D^2-3D is -2. -/
theorem square_lower (D : Nat) : 3*D ≤ D*D+2 := by
  by_cases h0 : D=0
  · subst D
    decide
  · by_cases h1 : D=1
    · subst D
      decide
    · by_cases h2 : D=2
      · subst D
        decide
      · have h3 : 3 ≤ D := by omega
        have hm := Nat.mul_le_mul_right D h3
        omega

/- Twice the pseudoforest edge count, together with the integral
   D-pair resource inequality. The graph hypotheses are inputs. -/
theorem pseudoforest_resource (D T N m L : Nat)
    (count : N=D+T)
    (contacts : D*(D-1) ≤ m+L)
    (forest : 2*m+2*(D*T)+T*(T-1) ≤ 4*D+2*T) :
    N*N+D*D ≤ 2*L+3*N+3*D := by
  have hd := self_le_square D
  have ht := self_le_square T
  have expand : N*N = D*D+D*T+T*D+T*T := by
    rw [count]
    simp only [Nat.add_mul, Nat.mul_add]
    omega
  have comm : T*D=D*T := Nat.mul_comm T D
  simp only [Nat.mul_sub_left_distrib, Nat.mul_one] at contacts forest
  omega

theorem generic_deficit_three (N D L : Nat)
    (resource : N*N+D*D ≤ 2*L+3*N+3*D) :
    N ≤ L+3 := by
  have hd := square_lower D
  by_cases large : 5 ≤ N
  · have hn := Nat.mul_le_mul_right N large
    omega
  · by_cases small : N ≤ 3
    · omega
    · have h4 : N=4 := by omega
      subst N
      omega

theorem augmented_one (N L : Nat) (h : N+1 ≤ L+3) :
    N ≤ L+2 := by omega

theorem augmented_two (N L : Nat) (h : N+2 ≤ L+3) :
    N ≤ L+1 := by omega

theorem one_anchor_budget (w r N e L : Nat)
    (weight : w ≤ 2) (normal : N ≤ L+3) (exception : e ≤ 1)
    (caseBound : w ≤ 1 ∨ 1 ≤ r ∨ e=0 ∨ N ≤ L+2) :
    w+N+e ≤ r+L+5 := by omega

theorem two_anchor_budget (r N e L : Nat)
    (rank : 1 ≤ r) (normal : N ≤ L+3) (exception : e ≤ 1)
    (caseBound : 3 ≤ r ∨ (2 ≤ r ∧ N ≤ L+2) ∨
      (e=0 ∧ N ≤ L+2) ∨ N ≤ L+1) :
    4+N+e ≤ r+L+5 := by omega

theorem aggregate_five (f rb rho S U p beta rm L r w N e : Nat)
    (localPayment : f+p+beta+rm+rb+L ≤ rho+S)
    (discarded : S ≤ U+p)
    (attachment : r+U ≤ beta+rm+w+N+e)
    (budget : w+N+e ≤ r+L+5) :
    f+rb ≤ rho+5 := by omega

theorem mixed_gap_five (fL fNonL rb rho E J : Nat)
    (selected : fL+rb ≤ rho+5)
    (negative : rho+J+E ≤ fL+fNonL) :
    J+E+rb ≤ fNonL+5 := by omega

end OneHueResource36

#print axioms OneHueResource36.integral_contact
#print axioms OneHueResource36.self_le_square
#print axioms OneHueResource36.square_lower
#print axioms OneHueResource36.pseudoforest_resource
#print axioms OneHueResource36.generic_deficit_three
#print axioms OneHueResource36.augmented_one
#print axioms OneHueResource36.augmented_two
#print axioms OneHueResource36.one_anchor_budget
#print axioms OneHueResource36.two_anchor_budget
#print axioms OneHueResource36.aggregate_five
#print axioms OneHueResource36.mixed_gap_five
