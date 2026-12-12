import Std

namespace BellChenTheta36

def point (n : Int) : Int × Int := (n*n,n*n+n)
def OnCurve (x y : Int) : Prop := (y-x)*(y-x)=x

theorem point_nonnegative (n : Int) : 0 ≤ (point n).1 ∧ 0 ≤ (point n).2 := by
  have hn : 0 ≤ n*n := by
    by_cases h : 0 ≤ n
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  unfold point
  refine ⟨hn, ?_⟩
  by_cases h : 0 ≤ n
  · omega
  · have hm : 0 ≤ n*(n+1) := Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
    grind

theorem point_on_curve (n : Int) : OnCurve (point n).1 (point n).2 := by
  unfold OnCurve point
  grind

theorem curve_exact (x y : Int) : OnCurve x y ↔ ∃ n : Int, point n = (x,y) := by
  constructor
  · intro h
    refine ⟨y-x, ?_⟩
    unfold point OnCurve at *
    apply Prod.ext
    · exact h
    · skip
      omega
  · intro h
    obtain ⟨n,h⟩ := h
    have he := point_on_curve n
    simpa [h] using he

theorem param_unique (n m : Int) (h : point n = point m) : n=m := by
  unfold point at h
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp at h1 h2
  omega

theorem square_gap (B n s : Int) (hB : 0 ≤ B) (hn : B+1 < n) (hs : 0 ≤ s)
    (hlo : -B ≤ s*s-n*n) (hhi : s*s-n*n ≤ B) : s=n := by
  by_cases he : s=n
  · exact he
  · exfalso
    by_cases hlt : s<n
    · have hp : 0 ≤ (n-s-1)*(n+s) := Int.mul_nonneg (by omega) (by omega)
      grind
    · have hp : 0 ≤ (s-n-1)*(s+n) := Int.mul_nonneg (by omega) (by omega)
      grind

theorem signed_square_gap (B n m : Int) (hB : 0 ≤ B) (hn : B+1 < n)
    (hlo : -B ≤ m*m-n*n) (hhi : m*m-n*n ≤ B) : m=n ∨ m= -n := by
  by_cases hm : 0 ≤ m
  · exact Or.inl (square_gap B n m hB hn hm hlo hhi)
  · have h1 : -B ≤ (-m)*(-m)-n*n := by grind
    have h2 : (-m)*(-m)-n*n ≤ B := by grind
    have hs := square_gap B n (-m) hB hn (by omega) h1 h2
    exact Or.inr (by omega)

theorem shifted_support_unique (B n m a b c d : Int) (hB : 0 ≤ B) (hn : B+1 < n)
    (hac1 : -B ≤ a-c) (hac2 : a-c ≤ B)
    (hbd1 : -B ≤ b-d) (_hbd2 : b-d ≤ B)
    (hx : a+n*n=c+m*m) (hy : b+n*n+n=d+m*m+m) :
    m=n ∧ a=c ∧ b=d := by
  have hlo : -B ≤ m*m-n*n := by omega
  have hhi : m*m-n*n ≤ B := by omega
  rcases signed_square_gap B n m hB hn hlo hhi with he|he
  · subst m
    exact ⟨rfl,by omega,by omega⟩
  · subst m
    have he2 : (-n)*(-n)=n*n := by grind
    rw [he2] at hx hy
    omega

theorem heat_eigenvalue (n : Int) :
    ((point n).2-(point n).1)*((point n).2-(point n).1)=(point n).1 := by
  unfold point
  grind

theorem eliminate_constants (H h1 h2 h3 h4 a : Int)
    (he : h3+12*H*h1=a*h1)
    (he' : h4+12*h1*h1+12*H*h2=a*h2) :
    h4*h1-h3*h2+12*h1*h1*h1=0 := by
  grind

#print axioms point_nonnegative
#print axioms point_on_curve
#print axioms curve_exact
#print axioms param_unique
#print axioms square_gap
#print axioms signed_square_gap
#print axioms shifted_support_unique
#print axioms heat_eigenvalue
#print axioms eliminate_constants
end BellChenTheta36
