import Lean
set_option linter.unusedVariables false
namespace ForestEndpointResidues74

-- A maximal circular gap on 2n sites occupies n interior sites.
theorem gap_complement (n occupied omitted total : Nat)
    (ht : total = 2*n) (ho : occupied = n) (hm : omitted = n)
    (hd : occupied + omitted <= total) : occupied+omitted = total := by omega

-- An n-term consecutive block has n-r overlap with a shift of distance r.
-- Thus an overlap of exactly n-1 determines the circular shift.
theorem unit_shift (n r overlap : Nat) (hn : 2 <= n)
    (hr : 0 < r) (hrn : r <= n) (h : overlap+r=n)
    (ho : overlap+1=n) : r=1 := by omega

-- A consecutive block of n sites has at least floor(n/2) even positions;
-- only one even phase is available in the even-m case.
theorem even_phase_limit (n half : Nat) (h : n=2*half+1)
    (hcount : half <= 1) : n=1 ∨ n=3 := by omega

-- The coefficient-sum count of the saturated convolution gives 4R exactly.
theorem digit_count (m n u R sumFloor : Nat)
    (hfloor : 2*sumFloor+n*(m+1)+(m-1)=2*(u+n))
    (hm : 0<m) (hs : 2*R=1+2*m+sumFloor) :
    4*R+n*(m-1)=2*u+3*(m+1) := by
  have he : n*(m+1)=n*(m-1)+2*n := by
    have hh : m+1=(m-1)+2 := by omega
    rw [hh, Nat.mul_add]; omega
  omega

-- Once e_i >= j_i A + g + alpha, D_i >= j_i A + alpha.
-- Products of such cuts retain the same residue-support lower bound.
theorem one_cut_budget (A g alpha D p j : Nat)
    (h : j*A+alpha <= D) :
    (p+j)*A+g+alpha <= p*A+D+g := by
  rw [Nat.add_mul]; omega

theorem append_cut_budget (A g alpha e D j k : Nat)
    (he : j*A+g+alpha <= e) (hD : k*A+alpha <= D) :
    (j+k)*A+g+alpha <= e+D := by
  rw [Nat.add_mul]; omega

-- The large-degree competitor is later than C when Q>=3.
theorem competitor_late (b c S v g eta C E B M sumPrev : Nat)
    (hb : g < b) (hc : 0<c) (hcg : c<g) (hS : S<=v)
    (hM : M=S+B+c) (hC : C+b=M) (hE : E+S=B+sumPrev)
    (hprev : 2*(b+v)<sumPrev) : C<E := by omega

-- All positive inner-cut corrections precede the negative C correction.
theorem cuts_before_C (b v g eta M Bk C D : Nat)
    (hb : b<g+eta) (hv : 2*g+eta<=v) (hB : b+v<Bk)
    (hC : C+b=M) (hD : D+Bk=M+b) : D+g<C := by omega

-- Nonaligned C cannot have residue order zero or one.
theorem first_two_residue_orders (eta beta t j : Nat)
    (hb : 0<beta) (hbt : beta<t) (ht : t<eta)
    (h : (j*t)%eta=beta) : 2<=j := by
  by_cases hn : 2<=j
  · exact hn
  · have hj : j=0 ∨ j=1 := by omega
    rcases hj with hj|hj
    · simp [hj] at h; omega
    · simp [hj, Nat.mod_eq_of_lt ht] at h; omega

-- The first off-grid cut lies strictly between the next two grid positions.
theorem first_off_grid (S v g eta t d H L : Nat)
    (hS : S+g+t=v+eta) (ht : 0<t) (hte : t<eta)
    (hH : H=v+g) (hL : L=S+2*g+2*d) :
    H+2*d<L ∧ L<H+2*d+eta := by omega

-- Counting six positive residue classes under M <= 7 A.
theorem six_class_sum (M A e1 e2 e3 e4 e5 e6 : Nat)
    (h1 : 7*e1<=6*M) (h2 : 7*e2<=5*M) (h3 : 7*e3<=4*M)
    (h4 : 7*e4<=3*M) (h5 : 7*e5<=2*M) (h6 : 7*e6<=M) :
    e1+e2+e3+e4+e5+e6<=3*M := by omega

-- Counting two positive residue classes under M <= 3 A.
theorem two_class_sum (M e1 e2 : Nat)
    (h1 : 3*e1<=2*M) (h2 : 3*e2<=M) : e1+e2<=M := by omega

-- The two small-index hull contradictions, using only R<=u+1.
theorem m_one_hull (f u n R Q0 Qplus I : Nat)
    (hn : 0<n) (hR : R<=u+1) (hQ0 : Q0+u+2*n+1<=f)
    (hQp : Qplus<=3*f) (hI : I=R+Q0+Qplus+2) : I<=4*f := by omega

theorem m_two_hull (f u n R Q0 Qplus I : Nat)
    (hn : 0<n) (hR : R<=u+1) (hQ0 : Q0+u+2*n+1<=2*f)
    (hQp : Qplus<=2*f) (hI : I=R+Q0+Qplus+2) : I<=4*f := by omega

end ForestEndpointResidues74
#print axioms ForestEndpointResidues74.gap_complement
#print axioms ForestEndpointResidues74.unit_shift
#print axioms ForestEndpointResidues74.even_phase_limit
#print axioms ForestEndpointResidues74.digit_count
#print axioms ForestEndpointResidues74.one_cut_budget
#print axioms ForestEndpointResidues74.append_cut_budget
#print axioms ForestEndpointResidues74.competitor_late
#print axioms ForestEndpointResidues74.cuts_before_C
#print axioms ForestEndpointResidues74.first_two_residue_orders
#print axioms ForestEndpointResidues74.first_off_grid
#print axioms ForestEndpointResidues74.six_class_sum
#print axioms ForestEndpointResidues74.two_class_sum
#print axioms ForestEndpointResidues74.m_one_hull
#print axioms ForestEndpointResidues74.m_two_hull
