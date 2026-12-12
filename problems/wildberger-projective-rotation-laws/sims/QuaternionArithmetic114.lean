import Std
namespace QuaternionArithmetic114
open Lean.Grind

-- The three diagonal entries of the unnormalized Euclidean rotation matrix.
def norm [CommRing R] (a b c d : R) := a*a+b*b+c*c+d*d
def diag1 [CommRing R] (a b c d : R) := a*a+b*b-c*c-d*d
def diag2 [CommRing R] (a b c d : R) := a*a-b*b+c*c-d*d
def diag3 [CommRing R] (a b c d : R) := a*a-b*b-c*c+d*d

theorem no_odd_prime_cancellation {F : Type} [Field F] (h2 : (2:F)≠0)
    (a b c d : F) (hn : norm a b c d=0) (h1 : diag1 a b c d=0)
    (h22 : diag2 a b c d=0) (h3 : diag3 a b c d=0) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 := by
  have cancel4 (x : F) (h : 2*(2*x)=0) : x=0 := by
    have hh := (Field.of_mul_eq_zero h).resolve_left h2
    exact (Field.of_mul_eq_zero hh).resolve_left h2
  simp [norm,diag1,diag2,diag3] at *
  have ha : a*a=0 := cancel4 _ (by grind)
  have hb : b*b=0 := cancel4 _ (by grind)
  have hc : c*c=0 := cancel4 _ (by grind)
  have hd : d*d=0 := cancel4 _ (by grind)
  exact ⟨(Field.of_mul_eq_zero ha).elim id id,
    (Field.of_mul_eq_zero hb).elim id id,
    (Field.of_mul_eq_zero hc).elim id id,
    (Field.of_mul_eq_zero hd).elim id id⟩

-- A mod-4 square is 0 or 1, equal to the parity of the root.
theorem sqmod4 (x : Int) : x*x%4=x%2 := by
  rw [Int.mul_emod]
  have hr : 0 ≤ x%4 ∧ x%4 < 4 := by omega
  have h : x%4=0 ∨ x%4=1 ∨ x%4=2 ∨ x%4=3 := by omega
  rcases h with h|h|h|h <;> rw [h] <;> omega

theorem odd_sqmod8 (x : Int) (h : x%2=1) : x*x%8=1 := by
  rw [Int.mul_emod]
  have hr : x%8=1 ∨ x%8=3 ∨ x%8=5 ∨ x%8=7 := by omega
  rcases hr with hh|hh|hh|hh <;> rw [hh] <;> decide

def countOdd (a b c d : Int) := a%2+b%2+c%2+d%2

theorem normmod4 (a b c d : Int) : norm a b c d%4=countOdd a b c d%4 := by
  simp only [norm,countOdd]
  rw [Int.add_emod (a*a+b*b+c*c) (d*d),Int.add_emod (a*a+b*b) (c*c),Int.add_emod (a*a) (b*b)]
  rw [sqmod4 a,sqmod4 b,sqmod4 c,sqmod4 d]
  omega

theorem norm_one_or_three (a b c d : Int) (h : countOdd a b c d=1 ∨ countOdd a b c d=3) :
    norm a b c d%2=1 := by
  have h4:=normmod4 a b c d
  rcases h with hh|hh <;> rw [hh] at h4 <;> omega

theorem norm_two (a b c d : Int) (h : countOdd a b c d=2) : norm a b c d%4=2 := by
  rw [normmod4,h]; decide

theorem norm_four (a b c d : Int) (h : countOdd a b c d=4) : norm a b c d%8=4 := by
  have hh : a%2=1 ∧ b%2=1 ∧ c%2=1 ∧ d%2=1 := by unfold countOdd at h; omega
  rcases hh with ⟨ha,hb,hc,hd⟩
  simp only [norm]
  rw [Int.add_emod (a*a+b*b+c*c) (d*d),Int.add_emod (a*a+b*b) (c*c),Int.add_emod (a*a) (b*b)]
  rw [odd_sqmod8 a ha,odd_sqmod8 b hb,odd_sqmod8 c hc,odd_sqmod8 d hd]
  decide

def entries (a b c d : Int) : List Int := [
  diag1 a b c d,diag2 a b c d,diag3 a b c d,
  2*(b*c-a*d),2*(b*c+a*d),2*(b*d+a*c),2*(b*d-a*c),2*(c*d-a*b),2*(c*d+a*b)]

theorem diagonal_even (a b c d : Int) (h : norm a b c d%2=0) :
    diag1 a b c d%2=0 ∧ diag2 a b c d%2=0 ∧ diag3 a b c d%2=0 := by
  have h1 : diag1 a b c d=norm a b c d-2*(c*c+d*d) := by simp [diag1,norm]; grind
  have h2 : diag2 a b c d=norm a b c d-2*(b*b+d*d) := by simp [diag2,norm]; grind
  have h3 : diag3 a b c d=norm a b c d-2*(b*b+c*c) := by simp [diag3,norm]; grind
  rw [h1,h2,h3]; omega

theorem entries_two (a b c d : Int) (h : countOdd a b c d=2) :
    ∀ x ∈ entries a b c d, x%2=0 := by
  have hn := norm_two a b c d h
  have he := diagonal_even a b c d (by omega)
  intro x hx
  simp only [entries,List.mem_cons,List.mem_nil_iff,or_false] at hx
  rcases hx with hh|hh|hh|hh|hh|hh|hh|hh|hh <;> subst x <;> omega

theorem odd_product (a b : Int) (ha : a%2=1) (hb : b%2=1) : (a*b)%2=1 := by
  rw [Int.mul_emod,ha,hb]; decide

theorem diag_four_aux (m u v : Int) (hm : m%8=4) (hu : u%4=1) (hv : v%4=1) :
    (m-2*(u+v))%4=0 := by omega

theorem twice_sum_four (u v : Int) (hu : u%2=1) (hv : v%2=1) : 2*(u+v)%4=0 := by omega
theorem twice_diff_four (u v : Int) (hu : u%2=1) (hv : v%2=1) : 2*(u-v)%4=0 := by omega

theorem entries_four (a b c d : Int) (h : countOdd a b c d=4) :
    ∀ x ∈ entries a b c d, x%4=0 := by
  have hh : a%2=1 ∧ b%2=1 ∧ c%2=1 ∧ d%2=1 := by unfold countOdd at h; omega
  rcases hh with ⟨ha,hb,hc,hd⟩
  have hn := norm_four a b c d h
  have h1 : diag1 a b c d=norm a b c d-2*(c*c+d*d) := by simp [diag1,norm]; grind
  have h2 : diag2 a b c d=norm a b c d-2*(b*b+d*d) := by simp [diag2,norm]; grind
  have h3 : diag3 a b c d=norm a b c d-2*(b*b+c*c) := by simp [diag3,norm]; grind
  have hsb := sqmod4 b; rw [hb] at hsb
  have hsc := sqmod4 c; rw [hc] at hsc
  have hsd := sqmod4 d; rw [hd] at hsd
  have hab := odd_product a b ha hb; have hac := odd_product a c ha hc; have had := odd_product a d ha hd
  have hbc := odd_product b c hb hc; have hbd := odd_product b d hb hd; have hcd := odd_product c d hc hd
  intro x hx
  simp only [entries,List.mem_cons,List.mem_nil_iff,or_false] at hx
  rcases hx with hh|hh|hh|hh|hh|hh|hh|hh|hh <;> subst x
  · rw [h1]; exact diag_four_aux _ _ _ hn hsc hsd
  · rw [h2]; exact diag_four_aux _ _ _ hn hsb hsd
  · rw [h3]; exact diag_four_aux _ _ _ hn hsb hsc
  · exact twice_diff_four _ _ hbc had
  · exact twice_sum_four _ _ hbc had
  · exact twice_sum_four _ _ hbd hac
  · exact twice_diff_four _ _ hbd hac
  · exact twice_diff_four _ _ hcd hab
  · exact twice_sum_four _ _ hcd hab

def twoPart (a b c d : Int) := if countOdd a b c d=4 then 4 else if countOdd a b c d=2 then 2 else 1

theorem exact_two_part (a b c d : Int) (h : countOdd a b c d>0) :
    (norm a b c d)%(2*twoPart a b c d)=twoPart a b c d ∧
    ∀ x ∈ entries a b c d, x%(twoPart a b c d)=0 := by
  have hcases : countOdd a b c d=1 ∨ countOdd a b c d=2 ∨ countOdd a b c d=3 ∨ countOdd a b c d=4 := by unfold countOdd at *; omega
  rcases hcases with hh|hh|hh|hh
  · have hn := norm_one_or_three a b c d (Or.inl hh)
    simp [twoPart,hh,hn]
  · have hn := norm_two a b c d hh
    simpa [twoPart,hh] using And.intro hn (entries_two a b c d hh)
  · have hn := norm_one_or_three a b c d (Or.inr hh)
    simp [twoPart,hh,hn]
  · have hn := norm_four a b c d hh
    simpa [twoPart,hh] using And.intro hn (entries_four a b c d hh)

-- Split quaternion order: integral quadruples map to matrices of paired parity.
theorem split_norm (x t r s : Int) : (x+s)*(x-s)-(r-t)*(r+t)=x*x+t*t-r*r-s*s := by grind

theorem paired_parity (x t r s : Int) : (x+s)%2=(x-s)%2 ∧ (r-t)%2=(r+t)%2 := by omega

theorem split_integral_inverse (a b c d : Int) (h1 : a%2=d%2) (h2 : b%2=c%2) :
    ((a+d)/2+(a-d)/2=a) ∧ ((a+d)/2-(a-d)/2=d) ∧
    ((b+c)/2-(c-b)/2=b) ∧ ((b+c)/2+(c-b)/2=c) := by omega

theorem order_closed_parity (a b c d e f g h : Int) (h1 : a%2=d%2) (h2 : b%2=c%2)
    (h3 : e%2=h%2) (h4 : f%2=g%2) :
    (a*e+b*g)%2=(c*f+d*h)%2 ∧ (a*f+b*h)%2=(c*e+d*g)%2 := by
  rw [Int.add_emod (a*e) (b*g),Int.add_emod (c*f) (d*h),Int.add_emod (a*f) (b*h),Int.add_emod (c*e) (d*g)]
  rw [Int.mul_emod a e,Int.mul_emod b g,Int.mul_emod c f,Int.mul_emod d h,Int.mul_emod a f,Int.mul_emod b h,Int.mul_emod c e,Int.mul_emod d g]
  rw [h1,h2,h3,h4]
  constructor <;> congr 1 <;> grind

#print axioms no_odd_prime_cancellation
#print axioms exact_two_part
#print axioms split_norm
#print axioms paired_parity
#print axioms split_integral_inverse
#print axioms order_closed_parity
end QuaternionArithmetic114
