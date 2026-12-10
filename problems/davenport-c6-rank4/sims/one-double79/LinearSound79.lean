import Std

/-! A kernel-checked algebraic soundness layer for the exact F5 affine
    elimination used in BasisPairs79/BasisSimple79. It does not assert that
    the billion-case C++ enumeration itself is checked by the kernel. -/
namespace LinearSound79
abbrev F := Fin 5
abbrev Vec := Nat → F
structure Row where
  lhs : Vec
  rhs : F

def dot : Nat → Vec → Vec → F
  | 0, _, _ => 0
  | n+1, a, x => dot n a x + a n * x n

def sat (n : Nat) (r : Row) (x : Vec) : Prop := dot n r.lhs x = r.rhs

def plus (r s : Row) : Row := ⟨fun i => r.lhs i+s.lhs i,r.rhs+s.rhs⟩
def scale (k : F) (r : Row) : Row := ⟨fun i => k*r.lhs i,k*r.rhs⟩

theorem add_shuffle : ∀ a b c d : F, (a+b)+(c+d)=(a+c)+(b+d) := by decide
theorem mul_left_add : ∀ a b c : F, (a+b)*c=a*c+b*c := by decide
theorem mul_right_add : ∀ a b c : F, a*(b+c)=a*b+a*c := by decide
theorem mul_assoc5 : ∀ a b c : F, (a*b)*c=a*(b*c) := by decide
theorem add_assoc5 : ∀ a b c : F, (a+b)+c=a+(b+c) := by decide
theorem zero_mul5 : ∀ a : F, 0*a=0 := by decide
theorem mul_zero5 : ∀ a : F, a*0=0 := by decide
theorem add_zero5 : ∀ a : F, a+0=a := by decide
theorem zero_add5 : ∀ a : F, 0+a=a := by decide
theorem one_mul5 : ∀ a : F, 1*a=a := by decide
theorem neg_add_cancel5 : ∀ a : F, a + (-a)=0 := by decide

theorem dot_plus (n : Nat) (a b x : Vec) :
    dot n (fun i => a i+b i) x=dot n a x+dot n b x := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [dot,ih,mul_left_add,add_shuffle]

theorem dot_scale (n : Nat) (a x : Vec) (k : F) :
    dot n (fun i => k*a i) x=k*dot n a x := by
  induction n with
  | zero => simp [dot,mul_zero5]
  | succ n ih => simp only [dot,ih,mul_assoc5,mul_right_add]

theorem plus_sat (n : Nat) (r s : Row) (x : Vec) (hr : sat n r x) (hs : sat n s x) :
    sat n (plus r s) x := by
  unfold sat at hr hs ⊢
  simp only [plus,dot_plus,hr,hs]

theorem scale_sat (n : Nat) (k : F) (r : Row) (x : Vec) (hr : sat n r x) :
    sat n (scale k r) x := by
  unfold sat at hr ⊢
  simp only [scale,dot_scale,hr]

theorem dot_zero_left (n : Nat) (a x : Vec) (ha : ∀ i, i<n → a i=0) : dot n a x=0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [dot,ha n (by omega),zero_mul5,ih (fun i hi => ha i (by omega)),add_zero5]

inductive Derived (input : List Row) : Row → Prop
  | original {r} : r∈input → Derived input r
  | sum {r s} : Derived input r → Derived input s → Derived input (plus r s)
  | scalar {r} (k : F) : Derived input r → Derived input (scale k r)

theorem derived_sat {input : List Row} {n : Nat} {r : Row} {x : Vec}
    (h : Derived input r) (s : ∀ q∈input, sat n q x) : sat n r x := by
  induction h with
  | original h => exact s _ h
  | sum _ _ ih1 ih2 => exact plus_sat _ _ _ _ ih1 ih2
  | scalar k _ ih => exact scale_sat _ k _ _ ih

-- A zero-coefficient row with nonzero RHS is a rigorous infeasibility
-- certificate for every input system, with arbitrary dimension n.
theorem contradiction {input : List Row} {n : Nat} {r : Row}
    (h : Derived input r) (hz : ∀ i, i<n → r.lhs i=0) (hn : r.rhs≠0) :
    ¬ ∃ x : Vec, ∀ q∈input, sat n q x := by
  rintro ⟨x,hx⟩
  have he := derived_sat h hx
  unfold sat at he
  rw [dot_zero_left n r.lhs x hz] at he
  exact hn he.symm

-- A derived row equal to the kth coordinate functional certifies that
-- every solution has its kth coordinate equal to the row's RHS.
theorem unit_dot (n k : Nat) (x : Vec) (hk : k<n) :
    dot n (fun i => if i=k then 1 else 0) x=x k := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : k=n
    · subst k
      rw [dot,dot_zero_left n _ x (fun i hi => by simp [Nat.ne_of_lt hi])]
      simp [one_mul5,zero_add5]
    · have hlt : k<n := by omega
      rw [dot,ih hlt,if_neg (Ne.symm h),zero_mul5,add_zero5]

theorem unit_certificate {input : List Row} {n k : Nat} {r : Row} {x : Vec}
    (h : Derived input r) (hu : ∀ i, i<n → r.lhs i=if i=k then 1 else 0)
    (hk : k<n) (hx : ∀ q∈input, sat n q x) : x k=r.rhs := by
  have hd : ∀ m≤n, dot m r.lhs x=dot m (fun i => if i=k then 1 else 0) x := by
    intro m hm
    induction m with
    | zero => rfl
    | succ m ih => rw [dot,dot,ih (by omega),hu m (by omega)]
  have he := derived_sat h hx
  unfold sat at he
  rw [hd n (by omega),unit_dot n k x hk] at he
  exact he

-- Both update types in the scalar and bit-plane echelon solvers are derived
-- rows. This explicitly justifies pivot cancellation and normalization.
def inv (a : F) : F := if a=1 then 1 else if a=2 then 3 else if a=3 then 2 else if a=4 then 4 else 0
theorem inv_exact : ∀ a : F, a≠0 → inv a*a=1 := by decide

theorem pivot_cancel {input : List Row} {r p : Row} {i : Nat}
    (hr : Derived input r) (hp : Derived input p) (h1 : p.lhs i=1) :
    Derived input (plus r (scale (-(r.lhs i)) p)) ∧
      (plus r (scale (-(r.lhs i)) p)).lhs i=0 := by
  refine ⟨Derived.sum hr (Derived.scalar _ hp),?_⟩
  simp only [plus,scale,h1,show ∀ a : F,a*1=a from by decide,neg_add_cancel5]

theorem pivot_normalize {input : List Row} {r : Row} {i : Nat}
    (hr : Derived input r) (h0 : r.lhs i≠0) :
    Derived input (scale (inv (r.lhs i)) r) ∧
      (scale (inv (r.lhs i)) r).lhs i=1 :=
  ⟨Derived.scalar _ hr, inv_exact _ h0⟩

#print axioms dot_plus
#print axioms dot_scale
#print axioms derived_sat
#print axioms contradiction
#print axioms unit_certificate
#print axioms pivot_cancel
#print axioms pivot_normalize
end LinearSound79
