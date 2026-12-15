import Std
namespace FarCharge145

-- All charges scaled by six. r is the number of direct incidences at a far
-- branch, s the number of high incidences (which must be length three).
theorem clean_far_charge (d r s : Int) (_hd : d >= 3) (hr : 0 <= r)
    (_hs : 0 <= s) (hds : r+s <= d)
    (hclean : d >= 5 ∨ (d=4 ∧ r>=1) ∨ (d=3 ∧ r=3)) :
    6*d+3*r-24 >= max 1 s := by omega

theorem large_Z_first (d : Int) (hd : d >= 5) :
    9*d-21-5*(d-1) >= 1 := by omega
theorem large_Z_second (d : Int) (hd : d >= 5) :
    9*d-21-4*(d-1) >= 1 := by omega
theorem bad_far_types (d r : Int) (hd : d>=3) (hr : 0<=r) (hdr : r<=d)
    (h : ¬ (d >= 5 ∨ (d=4 ∧ r>=1) ∨ (d=3 ∧ r=3))) :
    (d=3 ∧ r<=2) ∨ (d=4 ∧ r=0) := by omega

theorem root_three (r q : Nat) (hr : r<=2) (hq : q>=1) :
    4+r*q^4+(3-r)*q^3 <= 4+2*q^4+q^3 := by
  have hq4 : q^3 <= q^4 := by
    rw [show q^4=q^3*q by simp [Nat.pow_succ]]
    exact Nat.le_mul_of_pos_right _ (by omega)
  have hcases : r=0 ∨ r=1 ∨ r=2 := by omega
  rcases hcases with h|h|h <;> subst r <;> simp <;> omega
theorem root_four (q : Nat) (hq : q>=2) :
    5+4*q^3 <= 4+2*q^4+q^3 := by
  have hq3 : q^3>=1 := Nat.pow_pos (by omega)
  have hq4 : 2*q^3 <= q^4 := by
    rw [show q^4=q^3*q by simp [Nat.pow_succ]]
    rw [Nat.mul_comm 2]
    exact Nat.mul_le_mul_left _ hq
  omega

-- Local obstruction to five distinct edges linked pairwise by a matching.
theorem mate_injective {V : Type} (m : V → V) (inv : ∀ x, m (m x)=x)
    (x y : V) (h : m x=m y) : x=y := by
  calc x = m (m x) := (inv x).symm
       _ = m (m y) := congrArg m h
       _ = y := inv y
theorem two_star_leaves {V : Type} (m : V → V) (inv : ∀ x, m (m x)=x)
    (c x y : V) (h0 : m c≠c) (hx : m c≠x) (hy : m c≠y)
    (h : m c=c ∨ m c=y ∨ m x=c ∨ m x=y) : m x=y := by
  rcases h with h|h|h|h
  · contradiction
  · contradiction
  · have hh : m c=x := by rw [← h, inv]
    contradiction
  · exact h
theorem five_pattern_impossible {V : Type} (m : V → V) (inv : ∀ x, m (m x)=x)
    (a b c d e f : V)
    (hab : a≠m b) (hcd : m c=d) (_hef : m e=f) (hefne : e≠f)
    (hd : d≠m b) (_he : e≠m a) (_hf : f≠m a)
    (h1 : m (m a)=m b ∨ m (m a)=e ∨ m c=m b ∨ m c=e)
    (h2 : m (m a)=m b ∨ m (m a)=f ∨ m c=m b ∨ m c=f)
    (hea : e≠a) (hfa : f≠a) : False := by
  have hce : m c=e := by
    rcases h1 with h|h|h|h
    · rw [inv] at h; contradiction
    · rw [inv] at h; exact False.elim (hea h.symm)
    · rw [hcd] at h; contradiction
    · exact h
  have hcf : m c=f := by
    rcases h2 with h|h|h|h
    · rw [inv] at h; contradiction
    · rw [inv] at h; exact False.elim (hfa h.symm)
    · rw [hcd] at h; contradiction
    · exact h
  exact hefne (hce.symm.trans hcf)

theorem incidence (D f h k l T J : Int) (hD : D <= J)
    (hcharge : 6*D >= 6-6*f-30*h-30*k+T*h-2*l-3-4*h) :
    T*h-34*h <= 6*(J-1+f+5*k)+2*l+3 := by omega
theorem branch_bound (D f b h k J : Int) (hD : D <= J)
    (hcharge : 6*D >= 6-6*f+b-h-k-1-30*h-30*k) :
    b <= 31*h+31*k+6*f+6*J-5 := by omega
theorem chain_bound (D J m b a1 a2 a4 a5 a6 eB eI E : Int)
    (hD : D <= J) (h1 : a1 >= 0) (_h2 : a2 >= 0)
    (hB : 3*eB <= 2*a1) (hI : eI <= a2)
    (hL : a4+2*a5+3*a6 <= E)
    (hdef : D=3+m+2*a1+a2-a4-2*a5-3*a6-4*b-eB-eI) :
    m <= 4*b+J+E-3 := by omega
theorem order_bound (n m b J E : Int)
    (hm : m <= 4*b+J+E-3) (hn : n <= b+2*m+E) :
    n <= 9*b+2*J+3*E-6 := by omega

def F : Int := 4+2*41^4+41^3
def M : Int := 1+3*41^2
def K (l : Int) : Int := 2*F+2*l+5*M
def H (J l : Int) : Int := (6*(J-1+F+5*K l)+2*l+3)/8
def B (J l : Int) : Int := 31*H J l+31*K l+6*F+6*J-5
def N (J l E : Int) : Int := max F (9*B J l+2*J+3*E-6)
def C (J t : Int) : Int := N J (12+t) (14+t)
def L2 (J : Int) : Int := C (J+40) (J+9)+(J+23)*C (J+2) 1
def global (J : Int) : Int := C (J+40) (J+9)+(J+23)*L2 (J+2)
theorem constants : F=5720447 ∧ M=5044 ∧ K 11=11466136 := by decide
theorem minimum_bounds : H 1 11=47288348 ∧ B 1 11=1855711687 ∧ N 1 11 12=16701405215 := by decide
theorem rank_bound : (N 1 11 12+1)/3=5567135072 := by decide
theorem marked_values : C 44 13=16701454819 ∧ C 46 15=16701460796 ∧ C 8 1=16701412591 := by decide
theorem global_bound : L2 6=501042425935 ∧ global 4=13544846955064 := by decide
end FarCharge145
#print axioms FarCharge145.clean_far_charge
#print axioms FarCharge145.large_Z_first
#print axioms FarCharge145.large_Z_second
#print axioms FarCharge145.bad_far_types
#print axioms FarCharge145.root_three
#print axioms FarCharge145.root_four
#print axioms FarCharge145.mate_injective
#print axioms FarCharge145.two_star_leaves
#print axioms FarCharge145.five_pattern_impossible
#print axioms FarCharge145.incidence
#print axioms FarCharge145.branch_bound
#print axioms FarCharge145.chain_bound
#print axioms FarCharge145.order_bound
#print axioms FarCharge145.constants
#print axioms FarCharge145.minimum_bounds
#print axioms FarCharge145.rank_bound
#print axioms FarCharge145.marked_values
#print axioms FarCharge145.global_bound
