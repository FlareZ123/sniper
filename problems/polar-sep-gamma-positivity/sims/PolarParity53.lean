import Std

/- Independent Agent 53 replay of the elementary scalar/ordering core of
   A101 polar SEP manuscript 6418a192229853d6f348aa6dfcb013a0c0c10349.
   No axioms or sorry. The graph-to-poset, lattice-count and generating-series
   bridge is analytic, not claimed formalized by this file. -/
namespace PolarParity53

def GoodEdge (q h k w z : Int) : Prop :=
  -(q-1) <= q*h+w-(q*k+z) ∧ q*h+w-(q*k+z) <= q-1

def QuotEdge (h k w z : Int) : Prop :=
  (h=k) ∨ (h=k+1 ∧ w<z) ∨ (k=h+1 ∧ z<w)

/-- If remainders lie in [0,q-1], the exact edge condition is a
    quotient difference 0 or ±1, with reversed strict remainder order. -/
theorem edge_iff (q h k w z : Int) (hq : 0<q)
    (hw : 0<=w ∧ w<q) (hz : 0<=z ∧ z<q) :
    GoodEdge q h k w z ↔ QuotEdge h k w z := by
  unfold GoodEdge QuotEdge
  constructor
  · intro H
    by_cases e : h=k
    · exact Or.inl e
    · by_cases e1 : h=k+1
      · right; left
        refine ⟨e1, ?_⟩
        subst h
        have he : q*(k+1)=q*k+q := by simp [Int.mul_add]
        omega
      · by_cases e2 : k=h+1
        · right; right
          refine ⟨e2, ?_⟩
          subst k
          have he : q*(h+1)=q*h+q := by simp [Int.mul_add]
          omega
        · exfalso
          rcases (show h>=k+2 ∨ k>=h+2 by omega) with hh|hh
          · have hm := Int.mul_le_mul_of_nonneg_left hh (show 0<=q by omega)
            have he : q*(k+2)=q*k+2*q := by simp [Int.mul_add, Int.mul_comm]
            omega
          · have hm := Int.mul_le_mul_of_nonneg_left hh (show 0<=q by omega)
            have he : q*(h+2)=q*h+2*q := by simp [Int.mul_add, Int.mul_comm]
            omega
  · intro H
    rcases H with h0|⟨h1,hwz⟩|⟨h1,hzw⟩
    · subst h; omega
    · subst h
      have he : q*(k+1)=q*k+q := by simp [Int.mul_add]
      omega
    · subst k
      have he : q*(h+1)=q*h+q := by simp [Int.mul_add]
      omega

/-- Euclidean division handles negative potentials as well. -/
theorem residue_quotient (f q : Int) (hq : 0<q) :
    0 <= (2*f)%q ∧ (2*f)%q < q ∧
      q*((2*f)/q)+(2*f)%q=2*f := by
  exact ⟨Int.emod_nonneg _ (by omega), Int.emod_lt_of_pos _ hq,
    Int.mul_ediv_add_emod _ _⟩

/-- Odd quotient base makes remainder parity equal height parity. -/
theorem parity_equiv (t h w : Int) :
    ((2*t+1)*h+w)%2=0 ↔ w%2=h%2 := by
  have he : (2*t+1)*h+w=2*(t*h)+h+w := by
    simp [Int.add_mul, Int.mul_assoc]
  rw [he]
  omega

/-- Exact cap after writing an odd/even remainder as 2u+p. -/
theorem remainder_cap (t u p : Int) (hp : p=0 ∨ p=1) :
    (0<=2*u+p ∧ 2*u+p<2*t+1) ↔ 0<=u ∧ u<=t-p := by
  rcases hp with h|h <;> subst p <;> omega

/-- Opposite-parity endpoints turn strict remainder order into alternating
    weak/strict half-remainder order. -/
theorem alternating_order (u v p : Int) (hp : p=0 ∨ p=1) :
    2*u+p < 2*v+(1-p) ↔ (if p=0 then u<=v else u<v) := by
  rcases hp with h|h <;> subst p <;> simp <;> omega

/-- A root neighbor of height +1 is impossible; -1 is automatically valid
    provided its remainder is odd. -/
theorem root_edge (h w : Int) (hw : 0<=w) (hp : w%2=h%2) :
    QuotEdge h 0 w 0 ↔ (h=0 ∨ h = -1) := by
  unfold QuotEdge
  omega

/-- Complement away from the root interchanges its two permitted heights. -/
theorem root_complement (h : Int) :
    (h=0 ∨ h = -1) ↔ (-1-h=0 ∨ -1-h = -1) := by omega

theorem complement_involutive (h : Int) : -1-(-1-h)=h := by omega

theorem complement_arc (a b : Int) : a=b+1 ↔ -1-b=(-1-a)+1 := by omega

theorem complement_parity (h : Int) : (-1-h)%2 = 1-h%2 := by omega

/-- Last-even cap: no earlier odd can equal t if the sorted keys have
    lexicographic increasing order and the terminal key is even. -/
theorem terminal_even (t u v la lb : Int)
    (horder : u<v ∨ (u=v ∧ la<lb)) (hv : v<=t)
    (ho : 0<la) (he : lb<0) : u<=t-1 := by omega

/-- A strict edge with a descending label cannot have equal half-remainders
    in the sorted order, including when nonadjacent in an extension. -/
theorem strict_edge (u v la lb : Int)
    (horder : u<v ∨ (u=v ∧ la<lb)) (hl : lb<la) : u<v := by omega

/-- A same-parity path of positive length made of unit decreasing steps
    has at least two steps. Its first intermediate vertex has opposite parity. -/
theorem same_parity_steps (h k len : Int) (hlen : 0<len) (hd : h=k+len)
    (hp : h%2=k%2) : 2<=len ∧ (h-1)%2 ≠ h%2 := by omega

/-- Descent-to-zero includes exactly the last odd run. -/
theorem terminal_descent (label : Int) (p : Bool)
    (hl : if p then 0<label else label<0) : (0<label) ↔ p=true := by
  cases p <;> simp_all <;> omega

/-- Equal run counts and the unbalanced paired case have the same degree
    parameter as the original Ehrhart numerator. -/
theorem balanced_center (d a b : Nat) (hab : a=b) (h : a+b<=d) :
    d-(a+b)+2*b=d := by omega

theorem unbalanced_center (d a b : Nat) (hab : a=b+1) (h : a+b<=d) :
    d-(a+b)+1+2*b=d := by omega

/-- Uniqueness of the quotient and remainder, so the analytic reconstruction
    does not count the same potential twice. -/
theorem residue_unique (n q h w : Int) (hq : 0<q) (hw : 0<=w ∧ w<q)
    (hn : n=q*h+w) : n/q=h ∧ n%q=w := by
  have H := (Int.ediv_emod_unique (a:=n) (b:=q) (r:=w) (q:=h) hq)
  exact H.mpr ⟨by omega, hw⟩

/-- The gap shift at a marked strict position is invertible. -/
theorem shifted_gap (g : Nat) (strict : Bool)
    (h : if strict then 1<=g else True) :
    g-(if strict then 1 else 0)+(if strict then 1 else 0)=g := by
  cases strict <;> simp_all <;> omega

/-- Eulerian insertion operator, after removing the shared monomial,
    has the claimed nonnegative two-term expansion. Here m=j*2+s+1. -/
theorem eulerian_basis_scalar (x j s : Int) :
    (1+(2*j+s+1)*x)*(1+x)+j*(1-x)*(1+x)+s*x*(1-x)
      = (j+1)*(1+x)*(1+x)+2*s*x := by
  grind

#print axioms residue_unique
#print axioms shifted_gap
#print axioms eulerian_basis_scalar
#print axioms edge_iff
#print axioms residue_quotient
#print axioms parity_equiv
#print axioms remainder_cap
#print axioms alternating_order
#print axioms root_edge
#print axioms root_complement
#print axioms complement_involutive
#print axioms complement_arc
#print axioms complement_parity
#print axioms terminal_even
#print axioms strict_edge
#print axioms same_parity_steps
#print axioms terminal_descent
#print axioms balanced_center
#print axioms unbalanced_center
end PolarParity53
