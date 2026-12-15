import Std

set_option autoImplicit false

namespace TailReview30

/-- The gap-two witness underlying a collision of positive square tails. -/
theorem square_gap_two (a b k : Int) (h : b - a = 4*k) :
    a + (k+1)*(k+1) = b + (k-1)*(k-1) := by
  simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_one]
  omega

/-- A sufficiently remote same-residue offset reaching the nonpositive ray
    must collide with a fixed tail. -/
theorem square_collision (a b F G k : Int)
    (hgap : b-a=4*k) (hneg : a+F*F <= 0)
    (hk : 5 <= k) (hb : -b <= k) (hg : G+1 <= k) :
    exists n m : Int, F <= n /\ G <= m /\ a+n*n=b+m*m := by
  have hf : F <= k+1 := by
    apply Classical.byContradiction
    intro hn
    have h5 : 5 <= F := by omega
    have hprod : 5*F <= F*F :=
      Int.mul_le_mul_of_nonneg_right h5 (by omega)
    omega
  exact ⟨k+1,k-1,hf,by omega,square_gap_two a b k hgap⟩

/-- This predicate means distinct offsets cannot represent the same integer. -/
def DisjointSquares (A : Int -> Prop) (f : Int -> Int) : Prop :=
  forall a b n m : Int, A a -> A b -> f a <= n -> f b <= m ->
    a+n*n=b+m*m -> a=b

/-- The exact source obstruction: the union of any disjoint positive square
    tails is bounded below. Positivity is required only on the offset set. -/
theorem disjoint_squares_bounded (A : Int -> Prop) (f : Int -> Int)
    (hpos : forall a, A a -> 1 <= f a)
    (hd : DisjointSquares A f) :
    exists L : Int, forall a n : Int, A a -> f a <= n -> L <= a+n*n := by
  classical
  have per : forall r : Int, exists L : Int, forall a : Int,
      A a -> a+f a*f a <= 0 -> a%4=r -> L<=a := by
    intro r
    by_cases h : exists b : Int, A b /\ b+f b*f b<=0 /\ b%4=r
    · obtain ⟨b,hbA,_,hbr⟩ := h
      let K : Int := max 5 (max (-b) (f b+1))
      refine ⟨b-4*K,?_⟩
      intro a haA haNeg har
      apply Classical.byContradiction
      intro hlow
      let k : Int := (b-a)/4
      have heq : b-a=4*k := by dsimp [k]; omega
      have hlarge : K<k := by omega
      have h5 : 5<=k := by
        have hK : 5<=K := by dsimp [K]; omega
        omega
      have hnegB : -b<=k := by
        have hK : -b<=K := by dsimp [K]; omega
        omega
      have hfB : f b+1<=k := by
        have hK : f b+1<=K := by dsimp [K]; omega
        omega
      obtain ⟨n,m,hn,hm,hcol⟩ := square_collision a b (f a) (f b) k heq haNeg h5 hnegB hfB
      have hab := hd a b n m haA hbA hn hm hcol
      omega
    · exact ⟨0,fun a ha hneg har => False.elim (h ⟨a,ha,hneg,har⟩)⟩
  obtain ⟨l0,h0⟩ := per 0
  obtain ⟨l1,h1⟩ := per 1
  obtain ⟨l2,h2⟩ := per 2
  obtain ⟨l3,h3⟩ := per 3
  let L : Int := min 0 (min (min l0 l1) (min l2 l3))
  refine ⟨L,?_⟩
  intro a n ha hn
  have hfa := hpos a ha
  have hn0 : 0<=n := by omega
  have hf0 : 0<=f a := by omega
  have hs1 : f a*f a <= n*f a := Int.mul_le_mul_of_nonneg_right hn hf0
  have hs2 : n*f a <= n*n := Int.mul_le_mul_of_nonneg_left hn hn0
  have hnn : 0<=n*n := Int.mul_nonneg hn0 hn0
  have hL0 : L<=0 := by dsimp [L]; omega
  by_cases hneg : a+n*n<=0
  · have hfirst : a+f a*f a<=0 := by omega
    have hr : a%4=0 \/ a%4=1 \/ a%4=2 \/ a%4=3 := by omega
    rcases hr with hr|hr|hr|hr
    · have h := h0 a ha hfirst hr
      have hl : L<=l0 := by dsimp [L]; omega
      omega
    · have h := h1 a ha hfirst hr
      have hl : L<=l1 := by dsimp [L]; omega
      omega
    · have h := h2 a ha hfirst hr
      have hl : L<=l2 := by dsimp [L]; omega
      omega
    · have h := h3 a ha hfirst hr
      have hl : L<=l3 := by dsimp [L]; omega
      omega
  · omega

/-- Explicit formulation of the negation of the original existence question. -/
theorem no_square_partition (A : Int -> Prop) (f : Int -> Int)
    (hpos : forall a, A a -> 1 <= f a)
    (hd : DisjointSquares A f) :
    Not (forall z : Int, exists a n : Int, A a /\ f a<=n /\ z=a+n*n) := by
  intro cover
  obtain ⟨L,hL⟩ := disjoint_squares_bounded A f hpos hd
  obtain ⟨a,n,ha,hn,heq⟩ := cover (L-1)
  have h := hL a n ha hn
  omega

/-- Literal unique-pair formulation. All represented indices are positive
    since the cutoff is positive on the offset set. -/
theorem no_unique_representation : Not (exists (A : Int -> Prop) (f : Int -> Int),
    (forall a, A a -> 1 <= f a) /\
    (forall z : Int, exists a n : Int, A a /\ f a<=n /\ z=a+n*n /\
      (forall b m : Int, A b -> f b<=m -> z=b+m*m -> b=a /\ m=n))) := by
  intro h
  obtain ⟨A,f,hp,hu⟩ := h
  have hd : DisjointSquares A f := by
    intro a b n m ha hb hn hm heq
    obtain ⟨c,k,_,_,_,uniq⟩ := hu (a+n*n)
    have h1 := (uniq a n ha hn rfl).1
    have h2 := (uniq b m hb hm heq).1
    exact h1.trans h2.symm
  apply no_square_partition A f hp hd
  intro z
  obtain ⟨a,n,ha,hn,heq,_⟩ := hu z
  exact ⟨a,n,ha,hn,heq⟩

/-- The exact general-quadratic difference identity. -/
def quad (A B C n : Int) : Int := A*n*n+B*n+C

theorem quadratic_difference (A B C m d : Int) :
    quad A B C (m+d) - quad A B C m = d*(2*A*m+A*d+B) := by
  unfold quad
  grind

/-- A nonpositive point bounds a positive tail's cutoff quadratically.
    No monotonicity at small indices is needed. -/
theorem quadratic_cutoff_bound (A B C a F n : Int)
    (hA : 0 < A) (hF : 0 <= F) (hn : F <= n)
    (hneg : a+quad A B C n<=0) :
    A*A*(F*F) <= -2*A*a+B*B-2*A*C := by
  have hn0 : 0<=n := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hn hF
  have h2 := Int.mul_le_mul_of_nonneg_left hn hn0
  have h3 : F*F<=n*n := by omega
  have h4 := Int.mul_le_mul_of_nonneg_left h3 (Int.mul_nonneg (by omega : 0<=A) (by omega : 0<=A))
  have h5 : quad A B C n<= -a := by omega
  have h6 := Int.mul_le_mul_of_nonneg_left h5 (by omega : 0<=2*A)
  have hs : 0 <= (A*n+B)*(A*n+B) := by
    by_cases h : 0<=A*n+B
    · exact Int.mul_nonneg h h
    · have h' : A*n+B<=0 := by omega
      exact Int.mul_nonneg_of_nonpos_of_nonpos h' h'
  have hid : 2*A*quad A B C n = (A*n+B)*(A*n+B)+A*A*(n*n)-B*B+2*A*C := by
    unfold quad
    grind
  have hsigned : 2*A*(-a) = -2*A*a := by grind
  omega

/-- Arithmetic witness used by the general-quadratic obstruction. -/
theorem quadratic_collision (A B C a b d m F G : Int)
    (hgap : b-a=d*(2*A*m+A*d+B))
    (hf : F<=m+d) (hg : G<=m) :
    exists n t : Int, F<=n /\ G<=t /\ a+quad A B C n=b+quad A B C t := by
  refine ⟨m+d,m,hf,hg,?_⟩
  have h := quadratic_difference A B C m d
  omega

#print axioms square_gap_two
#print axioms square_collision
#print axioms disjoint_squares_bounded
#print axioms no_square_partition
#print axioms no_unique_representation
#print axioms quadratic_difference
#print axioms quadratic_cutoff_bound
#print axioms quadratic_collision

end TailReview30
