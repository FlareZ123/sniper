import Std

namespace ExplicitWitness40

abbrev Vec (n : Nat) := Fin n → Nat

def zeroV {n : Nat} : Vec n := fun _ => 0
def addV {n : Nat} (a b : Vec n) : Vec n := fun i => a i + b i
def leV {n : Nat} (a b : Vec n) : Prop := ∀ i, a i ≤ b i

def minimal {n : Nat} (P : Vec n → Prop) (x : Vec n) : Prop :=
  P x ∧ ∀ y, P y → leV y x → y=x

theorem addV_assoc {n : Nat} (a b c : Vec n) : addV (addV a b) c = addV a (addV b c) := by
  funext i; simp [addV,Nat.add_assoc]

theorem add_le_parts {n : Nat} (a b : Vec n) : leV a (addV a b) ∧ leV b (addV a b) := by
  constructor <;> intro i <;> simp [addV]

theorem add_eq_left_zero {n : Nat} (a b : Vec n) (h : addV a b = a) : b=zeroV := by
  funext i
  have h' := congrFun h i
  simp [addV,zeroV] at h' ⊢
  omega

theorem add_eq_right_zero {n : Nat} (a b : Vec n) (h : addV a b = b) : a=zeroV := by
  funext i
  have h' := congrFun h i
  simp [addV,zeroV] at h' ⊢
  omega

/-- A componentwise minimal solution in the slice with homogenizing coordinate 1
    is indecomposable in the whole nonnegative homogeneous relation set. -/
theorem minimal_slice_indecomp {n : Nat} (Q : Vec n → Nat → Prop)
    (x a b : Vec n) (t u : Nat) (hx : minimal (fun v => Q v 1) x)
    (he : x=addV a b) (ht : t+u=1) (ha : Q a t) (hb : Q b u) :
    (a=zeroV ∧ t=0) ∨ (b=zeroV ∧ u=0) := by
  have hl := add_le_parts a b
  have hh : t=1 ∨ u=1 := by omega
  rcases hh with h|h
  · have hq : Q a 1 := h ▸ ha
    have hm := hx.2 a hq (he.symm ▸ hl.1)
    exact Or.inr ⟨add_eq_left_zero a b (he.symm.trans hm.symm),by omega⟩
  · have hq : Q b 1 := h ▸ hb
    have hm := hx.2 b hq (he.symm ▸ hl.2)
    exact Or.inl ⟨add_eq_right_zero a b (he.symm.trans hm.symm),by omega⟩

/-- Nontrivial componentwise minimal oriented relation triples are indecomposable.
    Q can encode both free grading equalities and finite-group congruences. -/
theorem minimal_relation_indecomp {n : Nat} (Q : Vec n → Vec n → Nat → Prop)
    (x y a b c d : Vec n) (D s t : Nat)
    (hxy : x≠y)
    (hm : ∀ p q j, Q p q j → p≠q → leV p x → leV q y → j≤D → p=x ∧ q=y ∧ j=D)
    (hx : x=addV a b) (hy : y=addV c d) (hD : D=s+t)
    (h1 : Q a c s) (h2 : Q b d t) :
    (a=zeroV ∧ c=zeroV ∧ s=0) ∨ (b=zeroV ∧ d=zeroV ∧ t=0) := by
  have hne : a≠c ∨ b≠d := by
    by_cases hac : a=c
    · right; intro hbd; apply hxy; rw [hx,hy,hac,hbd]
    · exact Or.inl hac
  rcases hne with hac|hbd
  · have hh := hm a c s h1 hac (hx.symm ▸ (add_le_parts a b).1) (hy.symm ▸ (add_le_parts c d).1) (by omega)
    exact Or.inr ⟨add_eq_left_zero a b (hx.symm.trans hh.1.symm),add_eq_left_zero c d (hy.symm.trans hh.2.1.symm),by omega⟩
  · have hh := hm b d t h2 hbd (hx.symm ▸ (add_le_parts a b).2) (hy.symm ▸ (add_le_parts c d).2) (by omega)
    exact Or.inl ⟨add_eq_right_zero a b (hx.symm.trans hh.1.symm),add_eq_right_zero c d (hy.symm.trans hh.2.1.symm),by omega⟩

/-- A minimal omitted-target divisibility witness lifts to an indecomposable relation
    with any target-containing right side, under positive grading. -/
theorem minimal_tame_relation_indecomp {n : Nat} (Q : Vec n → Vec n → Prop)
    (P : Vec n → Prop) (i : Fin n) (x y a b c d : Vec n)
    (hm : minimal P x) (hyi : 0<y i) (hx : x=addV a b) (hy : y=addV c d)
    (h1 : Q a c) (h2 : Q b d)
    (hp : ∀ u v, leV u x → Q u v → 0<v i → P u)
    (hzero : ∀ v, Q zeroV v → v=zeroV) :
    (a=zeroV ∧ c=zeroV) ∨ (b=zeroV ∧ d=zeroV) := by
  have hei := congrFun hy i
  simp [addV] at hei
  have hcase : 0<c i ∨ 0<d i := by omega
  rcases hcase with hc|hd
  · have hle : leV a x := hx.symm ▸ (add_le_parts a b).1
    have hae := hm.2 a (hp a c hle h1 hc) hle
    have hbz := add_eq_left_zero a b (hx.symm.trans hae.symm)
    exact Or.inr ⟨hbz,hzero d (hbz ▸ h2)⟩
  · have hle : leV b x := hx.symm ▸ (add_le_parts a b).2
    have hbe := hm.2 b (hp b d hle h2 hd) hle
    have haz := add_eq_right_zero a b (hx.symm.trans hbe.symm)
    exact Or.inl ⟨haz,hzero c (haz ▸ h1)⟩

def common {n : Nat} (x y : Vec n) : Vec n := fun i => min (x i) (y i)
def residual {n : Nat} (x y : Vec n) : Vec n := fun i => x i - min (x i) (y i)

theorem residual_rebuild {n : Nat} (x y : Vec n) : addV (residual x y) (common x y)=x := by
  funext i; simp [addV,residual,common]; omega

theorem residual_disjoint {n : Nat} (x y : Vec n) (i : Fin n) :
    min (residual x y i) (residual y x i)=0 := by
  simp [residual]; omega

theorem residual_translation {n : Nat} (x y c : Vec n) :
    residual (addV x c) (addV y c)=residual x y := by
  funext i; simp [residual,addV]; omega

def len {n : Nat} (x : Vec n) : Nat := (List.ofFn x).sum

def dist {n : Nat} (x y : Vec n) : Nat := max (len (residual x y)) (len (residual y x))

theorem len_add {n : Nat} (x y : Vec n) : len (addV x y)=len x+len y := by
  induction n with
  | zero => simp [len]
  | succ n ih =>
    simp only [len,List.ofFn_succ,List.sum_cons,addV]
    have h := ih (fun i => x i.succ) (fun i => y i.succ)
    change (List.ofFn (fun i : Fin n => x i.succ + y i.succ)).sum =
      (List.ofFn (fun i : Fin n => x i.succ)).sum + (List.ofFn (fun i : Fin n => y i.succ)).sum at h
    omega

theorem dist_translation {n : Nat} (x y c : Vec n) : dist (addV x c) (addV y c)=dist x y := by
  simp [dist,residual_translation]

def BadGap {n : Nat} {G : Type} (grade : Vec n → G) (u v c : Vec n) : Prop :=
  ∃ z, grade z=grade (addV u c) ∧ len (addV u c)<len z ∧ len z<len (addV v c)

def BadCross {n : Nat} {G : Type} (grade : Vec n → G) (u v c : Vec n) (j : Nat) : Prop :=
  ∃ x y, grade x=grade (addV u c) ∧ grade y=grade (addV u c) ∧
    len x=len (addV u c) ∧ len y=len (addV v c) ∧ dist x y<j

/-- Both ways of invalidating a consecutive-length shortest crossing are upward
    under a common factorization shift; no directed reachability is needed. -/
theorem bad_gap_shift {n : Nat} {G : Type} (grade : Vec n → G)
    (hg : ∀ a b w, grade a=grade b → grade (addV a w)=grade (addV b w))
    (u v c w : Vec n) (h : BadGap grade u v c) : BadGap grade u v (addV c w) := by
  rcases h with ⟨z,hz,h1,h2⟩
  refine ⟨addV z w,?_,?_,?_⟩
  · rw [←addV_assoc]; exact hg z (addV u c) w hz
  · rw [←addV_assoc,len_add (addV u c) w,len_add z w]; omega
  · rw [←addV_assoc,len_add (addV v c) w,len_add z w]; omega

theorem bad_cross_shift {n : Nat} {G : Type} (grade : Vec n → G)
    (hg : ∀ a b w, grade a=grade b → grade (addV a w)=grade (addV b w))
    (u v c w : Vec n) (j : Nat) (h : BadCross grade u v c j) : BadCross grade u v (addV c w) j := by
  rcases h with ⟨x,y,hx,hy,h1,h2,hd⟩
  refine ⟨addV x w,addV y w,?_,?_,?_,?_,?_⟩
  · rw [←addV_assoc]; exact hg x (addV u c) w hx
  · rw [←addV_assoc]; exact hg y (addV u c) w hy
  · rw [←addV_assoc,len_add,len_add,h1]
  · rw [←addV_assoc,len_add,len_add,h2]
  · rw [dist_translation]; exact hd

/-- A common divisor cancellation gives exactly the two residual lengths in the
    distance and leaves the original difference of factorization lengths. -/
theorem cancel_length_gap {n : Nat} (x y : Vec n) :
    (len x : Int) - (len y : Int) = (len (residual x y) : Int) - (len (residual y x) : Int) := by
  have hx := congrArg len (residual_rebuild x y)
  have hy := congrArg len (residual_rebuild y x)
  have hc : common x y=common y x := by funext i; simp [common,Nat.min_comm]
  rw [len_add] at hx hy
  rw [←hc] at hy
  omega

end ExplicitWitness40

#print axioms ExplicitWitness40.minimal_slice_indecomp
#print axioms ExplicitWitness40.minimal_relation_indecomp
#print axioms ExplicitWitness40.minimal_tame_relation_indecomp
#print axioms ExplicitWitness40.residual_rebuild
#print axioms ExplicitWitness40.residual_disjoint
#print axioms ExplicitWitness40.residual_translation
#print axioms ExplicitWitness40.len_add
#print axioms ExplicitWitness40.dist_translation
#print axioms ExplicitWitness40.bad_gap_shift
#print axioms ExplicitWitness40.bad_cross_shift
#print axioms ExplicitWitness40.cancel_length_gap
