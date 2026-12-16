import Std
set_option warningAsError true
open Lean.Grind
namespace TightPacking26
variable {A : Type} [IntModule A]

-- Common nonzero bipartition sum; the extra pair cancels.
theorem mixed_Y (x y t : A) : (-x)+(-y)=(-(x+y))+t+(-t) := by grind

theorem pad_equal_sums (a b t : A) (h : a=b) : a+t+(-t)=b := by grind

theorem mixed_T (x y : A) (_hx : x≠0) (_hy : y≠0) (hd : x≠y)
    (hs : x+y≠0) : (0 : A)≠(-x)+(-y) ∧ (-x)≠0+(-y) ∧ (-y)≠0+(-x) := by grind

theorem nonzero_zero_sum_is_triangle_safe (x y z : A)
    (h : x+y+z=0) (hx : x≠0) (hy : y≠0) (hz : z≠0)
    (hd : ∀ a : A, a+a=0 → a=0) : x≠y+z ∧ y≠x+z ∧ z≠x+y := by
  constructor
  · intro hn; apply hx; apply hd; grind
  constructor
  · intro hn; apply hy; apply hd; grind
  · intro hn; apply hz; apply hd; grind

theorem nondegenerate_difference (a b : A) (h : a≠b) : a-b≠0 := by grind

theorem nondegenerate_double_difference (a b : A) (h : a≠b)
    (hd : ∀ x : A, x+x=0 → x=0) : (a-b)+(a-b)≠0 := by
  intro hn; exact nondegenerate_difference a b h (hd (a-b) hn)

theorem star_one (x h : A) (hh : h+h+h=0) : (x+h)+(x+h+h)+(-x)=x := by grind

theorem star_two (x y h : A) : (x+h)+y+(-(y+h))=x := by grind

theorem star_four_left (x d h : A) : (x+h)+d+(-(d+h))=x := by grind

theorem star_four_right (y d h : A) : (y-h)+(d+h)+(-d)=y := by grind

theorem star_companion (x h : A) (hh : h+h+h=0) : (-x)+(-(x+h))+(x+h+h)= -(x+h+h) := by grind

theorem star_companion_right (y h : A) (hh : h+h+h=0) : (-y)+(-(y-h))+(y+h)= -(y+h) := by grind

theorem star_six (x d t h : A) : (x+h)+(d+t)+(-(d+t+h))=x := by grind

theorem skolem_lift (x y t : A) : (x+t)+(y+t)=x+y+t+t := by grind

-- All natural-number cutoff and resource statements below are exact.
theorem terminal_upper (m e a z p q s : Nat) (none : Bool)
    (hs : s≤1) (hq : q≤6) (hm : m=4*e+3*(a+z)+2*p+q+s)
    (hn : none=true → z=0 ∧ q=0)
    (ha : m≥39 → z<6 ∧ p<9 ∧ (a<6 ∨ (none=true ∧ e+a<9)))
    (he : m≥45 → e<7 ∨ (none=true ∧ e+a<9)) : m≤77 := by
  by_cases ht : m≤77
  · exact ht
  have h39 : m≥39 := by omega
  have h45 : m≥45 := by omega
  have h1:=ha h39;have h2:=he h45
  rcases h1 with ⟨hz,hp,ha⟩
  rcases ha with ha | ⟨hn1,ha⟩
  · rcases h2 with he | ⟨hn2,he⟩
    · omega
    · have h3:=hn hn2;omega
  · have h3:=hn hn1;omega

theorem remove_good (k b m : Nat) (hb : b<3) (hm : m=18*k+6*b+3)
    (h : m≥39) : k≥1 ∧ m-18≥21 ∧ m-18=18*(k-1)+6*b+3 := by omega

theorem remove_four_pairs (k b m : Nat) (hb : b<3) (hm : m=18*k+6*b+3)
    (h : m≥45) : ∃ k' b', k'≤k ∧ b'<3 ∧ m-24=18*k'+6*b'+3 ∧ m-24≥21 := by
  have hk : k≥2 := by omega
  rcases Nat.eq_zero_or_pos b with h0 | hpos
  · exact ⟨k-2,2,by omega,by omega,by omega,by omega⟩
  by_cases h1 : b=1
  · exact ⟨k-1,0,by omega,by omega,by omega,by omega⟩
  · exact ⟨k-1,1,by omega,by omega,by omega,by omega⟩

theorem even_skolem_budget (j p L b n m : Nat) (hb : b<3)
    (hn : n=6*j+2*p) (hm : m=6*L+2*b+1) (h : m=n+1) :
    L≥j ∧ p=3*(L-j)+b := by omega

theorem odd_skolem_budget (j p L b n m : Nat) (hb : b<3)
    (hn : n=6*j+3+2*p) (hm : m=6*L+2*b+1) (h : m=n+2) :
    L≥j ∧ p+2=3*(L-j)+b := by omega

theorem pad_to_tight (m n : Nat) (h : m≥n) :
    ∃ p s, s≤1 ∧ m=n+2*p+s := by
  exact ⟨(m-n)/2,(m-n)%2,by omega,by omega⟩

theorem rounding_five (n : Nat) : ∃ d : Nat, d≤5 ∧ (n+d)%6=3 := by
  exact ⟨(9-n%6)%6,by omega,by omega⟩

theorem remove_six_a (a e : Nat) (h : a≥6) (hstar : e+a≥9) : e+(a-6)≥3 := by omega

theorem remove_six_e (a e : Nat) (h : e≥7) (hstar : e+a≥9) : e-6≥1 ∧ e-6+a≥3 := by omega

#print axioms mixed_Y
#print axioms pad_equal_sums
#print axioms mixed_T
#print axioms nonzero_zero_sum_is_triangle_safe
#print axioms nondegenerate_difference
#print axioms nondegenerate_double_difference
#print axioms star_one
#print axioms star_two
#print axioms star_four_left
#print axioms star_four_right
#print axioms star_companion
#print axioms star_companion_right
#print axioms star_six
#print axioms skolem_lift
#print axioms terminal_upper
#print axioms remove_good
#print axioms remove_four_pairs
#print axioms even_skolem_budget
#print axioms odd_skolem_budget
#print axioms pad_to_tight
#print axioms rounding_five
#print axioms remove_six_a
#print axioms remove_six_e
end TightPacking26
