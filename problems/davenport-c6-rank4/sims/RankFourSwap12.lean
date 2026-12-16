import Std

namespace RankFourSwap12

/-- Five affine groups from a fiber of at least nine positions. After taking
    `mu` copies of a most frequent label, `nu` is the maximum remaining
    multiplicity. The sorted-end pairing construction needs exactly these
    two inequalities. -/
theorem affine_line_pair_budget (s mu nu : Nat)
    (hs : 9 ≤ s) (hmu : 1 ≤ mu) (hmu4 : mu ≤ 4) (hnu : nu ≤ mu) :
    2 * (5 - mu) ≤ s - mu ∧ 5 - mu ≤ (s - mu) - nu := by
  omega

/-- Enough unreserved positions for five groups in a good-triple profile. -/
theorem good_profile_budget (m : Nat) (hm : 4 ≤ m) :
    9 ≤ 2*m+1-(m-4) ∧ (m-4)+5 = m+1 := by
  omega

/-- A line containing all but two positions still contains two different
    labels after two further deletions if every multiplicity is at most four. -/
theorem residual_line_budget (n : Nat) (hn : 9 ≤ n) :
    4 < n-2 ∧ 4 < n-3 ∧ 4 < n-4 := by
  omega

/-- Among thirteen pairs in six duplicate groups, with five inactive groups
    carrying at most one pair each, one of the two active fibers is large. -/
theorem active_group_budget (a b outside : Nat)
    (h : a+b+outside = 13) (ho : outside ≤ 5) : 4 ≤ a ∨ 4 ≤ b := by
  omega

/-- The good-profile Fourier normalization in F5. The denominator 2^34
    is invertible, and the degree-sixteen character coefficient is 3. -/
theorem good_profile_normalization :
    ((2^16 : Nat) * 2) % 5 = (3 * (2^34 : Nat)) % 5 := by decide

abbrev V := Nat × Nat × Nat
def modv (a : V) : V := (a.1 % 5, a.2.1 % 5, a.2.2 % 5)
def twice (a : V) : V := modv (2*a.1, 2*a.2.1, 2*a.2.2)
def cube (a : V) : Nat :=
  (a.1^3 + 2*a.1^2*a.2.1 + 3*a.1*a.2.2^2 + a.2.1^3) % 5
def cov (a : V) : Nat := (a.2.1 + 4*a.1^2 + a.2.1^2) % 5

def labels : List V := [(2,3,0),(3,4,0),(0,1,2),(0,1,3),(3,3,2),(3,3,3)]

theorem cube_values : labels.map cube = [4,3,1,1,4,4] := by decide

theorem double_covariance : labels.map (fun x => cov (twice x)) = [1,1,1,1,1,1] := by decide

theorem covariance_conflict : (13 : Nat) % 5 ≠ 24 % 5 := by decide

/-- The three coordinates of T(d,d,-) in the classified quotient. -/
def selfContract (a : V) : V :=
  modv (a.1^2 + 3*a.1*a.2.1 + a.2.2^2, 4*a.1^2+a.2.1^2, 2*a.1*a.2.2)

def vectors : List V := (List.range 125).map fun i => (i%5,(i/5)%5,i/25)

theorem self_contraction_nonzero :
    (vectors.filter (fun v => selfContract v == (0,0,0))) = [(0,0,0)] := by decide

#print axioms affine_line_pair_budget
#print axioms good_profile_budget
#print axioms residual_line_budget
#print axioms active_group_budget
#print axioms good_profile_normalization
#print axioms cube_values
#print axioms double_covariance
#print axioms covariance_conflict
#print axioms self_contraction_nonzero

end RankFourSwap12
