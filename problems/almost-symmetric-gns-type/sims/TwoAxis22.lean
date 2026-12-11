import Std

/-! Independent formalization of the two-missing-axis rigidity case of
Bhardwaj--Cisto 3.5. The monoid predicate is literal generated membership,
with the two axial monoids treated as arbitrary additive subsets of Nat.
No finite parameter cutoff is used. -/
namespace TwoAxis22
abbrev NS := Nat → Prop

def Closed (T : NS) : Prop := T 0 ∧ ∀ a b, T a → T b → T (a+b)
def Frobenius (T : NS) (F : Nat) : Prop := ¬ T F ∧ ∀ n, F<n → T n
def Symm (T : NS) (F : Nat) : Prop := ∀ n, n≤F → (¬ T n ↔ T (F-n))
def MaxGap (S : Nat → Nat → Prop) (F G : Nat) : Prop :=
  ¬ S F G ∧ ∀ x y, ¬ S x y → x≤F ∧ y≤G

def Diag (X Y : NS) (x y : Nat) : Prop :=
  ∃ a b k, X a ∧ Y b ∧ x=a+k ∧ y=b+k

def Extra (X Y : NS) (p q x y : Nat) : Prop :=
  ∃ a b k l, X a ∧ Y b ∧ x=a+k+p*l ∧ y=b+k+q*l

def Opposite (X Y : NS) (u v x y : Nat) : Prop :=
  ∃ a b k l, X a ∧ Y b ∧ x=a+u*k+l ∧ y=b+k+v*l

theorem product_mem (X Y : NS) (p q x y : Nat) (hx : X x) (hy : Y y) :
    Extra X Y p q x y := ⟨x,y,0,0,hx,hy,by simp,by simp⟩

theorem small_mul (p l : Nat) (hp : 2≤p) (h : p*l≤1) : l=0 := by
  have h2 : 2*l≤p*l := Nat.mul_le_mul_right l hp
  omega

theorem single_diagonal_no_max (X Y : NS) (F G : Nat)
    (fx : Frobenius X F) (fy : Frobenius Y G)
    (x1 : ¬ X 1) (y1 : ¬ Y 1) : ∀ U V, ¬ MaxGap (Diag X Y) U V := by
  intro U V hm
  have h1 : ¬ Diag X Y (F+1) 1 := by
    rintro ⟨a,b,k,ha,hb,hx,hy⟩
    by_cases hk : k=0
    · have : b=1 := by omega
      exact y1 (this ▸ hb)
    · have : a=F := by omega
      exact fx.1 (this ▸ ha)
  have h2 : ¬ Diag X Y 1 (G+1) := by
    rintro ⟨a,b,k,ha,hb,hx,hy⟩
    by_cases hk : k=0
    · have : a=1 := by omega
      exact x1 (this ▸ ha)
    · have : b=G := by omega
      exact fy.1 (this ▸ hb)
  have hU := (hm.2 _ _ h1).1
  have hV := (hm.2 _ _ h2).2
  exact hm.1 ⟨U,V,0,fx.2 U (by omega),fy.2 V (by omega),by omega,by omega⟩

theorem opposite_no_max (X Y : NS) (F G u v : Nat)
    (fx : Frobenius X F) (fy : Frobenius Y G)
    (x1 : ¬ X 1) (y1 : ¬ Y 1) (hu : 2≤u) (hv : 2≤v) :
    ∀ U V, ¬ MaxGap (Opposite X Y u v) U V := by
  intro U V hm
  have h1 : ¬ Opposite X Y u v (F+u) 1 := by
    rintro ⟨a,b,k,l,ha,hb,hx,hy⟩
    have hl : l=0 := small_mul v l hv (by omega)
    subst l
    simp at hx hy
    by_cases hk : k=0
    · simp [hk] at hy
      exact y1 (hy ▸ hb)
    · have hk' : k=1 := by omega
      subst k
      simp at hx
      have : a=F := by omega
      exact fx.1 (this ▸ ha)
  have h2 : ¬ Opposite X Y u v 1 (G+v) := by
    rintro ⟨a,b,k,l,ha,hb,hx,hy⟩
    have hk : k=0 := small_mul u k hu (by omega)
    subst k
    simp at hx hy
    by_cases hl : l=0
    · simp [hl] at hx
      exact x1 (hx ▸ ha)
    · have hl' : l=1 := by omega
      subst l
      simp at hy
      have : b=G := by omega
      exact fy.1 (this ▸ hb)
  have hU := (hm.2 _ _ h1).1
  have hV := (hm.2 _ _ h2).2
  exact hm.1 ⟨U,V,0,0,fx.2 U (by omega),fy.2 V (by omega),by simp,by simp⟩

theorem interior_extra_no_max (X Y : NS) (F G p q : Nat)
    (fx : Frobenius X F) (fy : Frobenius Y G)
    (x1 : ¬ X 1) (y1 : ¬ Y 1) (hp : 2≤p) (hq : 2≤q) :
    ∀ U V, ¬ MaxGap (Extra X Y p q) U V := by
  intro U V hm
  have h1 : ¬ Extra X Y p q (F+1) 1 := by
    rintro ⟨a,b,k,l,ha,hb,hx,hy⟩
    have hl := small_mul q l hq (by omega)
    subst l
    simp at hx hy
    by_cases hk : k=0
    · have : b=1 := by omega
      exact y1 (this ▸ hb)
    · have : a=F := by omega
      exact fx.1 (this ▸ ha)
  have h2 : ¬ Extra X Y p q 1 (G+1) := by
    rintro ⟨a,b,k,l,ha,hb,hx,hy⟩
    have hl := small_mul p l hp (by omega)
    subst l
    simp at hx hy
    by_cases hk : k=0
    · have : a=1 := by omega
      exact x1 (this ▸ ha)
    · have : b=G := by omega
      exact fy.1 (this ▸ hb)
  have hU := (hm.2 _ _ h1).1
  have hV := (hm.2 _ _ h2).2
  exact hm.1 (product_mem X Y p q U V (fx.2 _ (by omega)) (fy.2 _ (by omega)))

theorem even_mem (T : NS) (cl : Closed T) (h2 : T 2) : ∀ n, T (2*n) := by
  intro n
  induction n with
  | zero => simpa using cl.1
  | succ n ih =>
    have h := cl.2 (2*n) 2 ih h2
    have he : 2*(n+1)=2*n+2 := by omega
    rw [he]
    exact h

theorem even_iff_below (T : NS) (F : Nat) (cl : Closed T)
    (fg : ¬ T F) (h2 : T 2) : F%2=1 ∧ ∀ n, n≤F → (T n ↔ n%2=0) := by
  have he : ∀ n, n%2=0 → T n := by
    intro n hn
    have e : n=2*(n/2) := by omega
    rw [e]
    exact even_mem T cl h2 _
  have hf : F%2=1 := by
    apply Classical.byContradiction
    intro h
    exact fg (he F (by omega))
  refine ⟨hf, ?_⟩
  intro n hn
  constructor
  · intro hm
    apply Classical.byContradiction
    intro h
    have hf' : T (F-n) := he _ (by omega)
    have hsum := cl.2 n (F-n) hm hf'
    have : n+(F-n)=F := by omega
    exact fg (this ▸ hsum)
  · exact he n

theorem add_even (T : NS) (cl : Closed T) (h2 : T 2) (b k : Nat) (hb : T b) :
    T (b+2*k) := cl.2 b (2*k) hb (even_mem T cl h2 k)

/-- The extra atom (p,1) is forced beyond the entire gap box; its absence
inside the box leaves a complete parity membership rule. This is the
last and nontrivial two-axis case, with literal existential membership. -/
theorem row_extra_rigidity (X Y : NS) (F G p U V : Nat)
    (cx : Closed X) (cy : Closed Y) (fx : Frobenius X F) (fy : Frobenius Y G)
    (sx : Symm X F) (sy : Symm Y G) (x1 : ¬ X 1) (y1 : ¬ Y 1)
    (hp : 2≤p) (minimal : ¬ X (p-1))
    (hm : MaxGap (Extra X Y p 1) U V) :
    U=F ∧ V=G+1 ∧ p=F+1 ∧ F%2=1 ∧
      ∀ x y, x≤F → y≤G+1 →
        (Extra X Y p 1 x y ↔ (x%2=0 ∧ Y y) ∨ (x%2=1 ∧ 1≤y ∧ Y (y-1))) := by
  have hF : ¬ Extra X Y p 1 F 0 := by
    rintro ⟨a,b,k,l,ha,hb,hx,hy⟩
    have hk : k=0 := by omega
    have hl : l=0 := by omega
    subst k; subst l; simp at hx
    exact fx.1 (hx ▸ ha)
  have hG : ¬ Extra X Y p 1 1 (G+1) := by
    rintro ⟨a,b,k,l,ha,hb,hx,hy⟩
    have hl : l=0 := small_mul p l hp (by omega)
    subst l; simp at hx hy
    by_cases hk : k=0
    · have : a=1 := by omega
      exact x1 (this ▸ ha)
    · have : b=G := by omega
      exact fy.1 (this ▸ hb)
  have hUF := (hm.2 _ _ hF).1
  have hVG := (hm.2 _ _ hG).2
  have hu : U=F := by
    apply Classical.byContradiction
    intro h
    exact hm.1 (product_mem X Y p 1 U V (fx.2 _ (by omega)) (fy.2 _ (by omega)))
  have hf1 : 1≤F := by
    apply Classical.byContradiction
    intro h
    exact x1 (fx.2 _ (by omega))
  have hg1 : 1≤G := by
    apply Classical.byContradiction
    intro h
    exact y1 (fy.2 _ (by omega))
  have hxF : X (F-1) := (sx 1 hf1).1 x1
  have hyG : Y (G-1) := (sy 1 hg1).1 y1
  have hv : V=G+1 := by
    apply Classical.byContradiction
    intro h
    apply hm.1
    exact ⟨F-1,V-1,1,0,hxF,fy.2 _ (by omega),by simp [hu]; omega,by simp; omega⟩
  subst U; subst V
  have hx2 : X 2 := by
    apply Classical.byContradiction
    intro h
    have hle : 2≤F := by
      apply Classical.byContradiction
      intro hh
      exact h (fx.2 _ (by omega))
    have ht := (sx 2 hle).1 h
    exact hm.1 ⟨F-2,G-1,2,0,ht,hyG,by simp; omega,by simp; omega⟩
  have hp1 : X (p+1) := by
    apply Classical.byContradiction
    intro h
    have hle : p+1≤F := by
      apply Classical.byContradiction
      intro hh
      exact h (fx.2 _ (by omega))
    have ht := (sx (p+1) hle).1 h
    exact hm.1 ⟨F-(p+1),G-1,1,1,ht,hyG,by simp; omega,by simp; omega⟩
  obtain ⟨fodd, xpar⟩ := even_iff_below X F cx fx.1 hx2
  have hpm : p-1≤F := by
    apply Classical.byContradiction
    intro h
    exact minimal (fx.2 _ (by omega))
  have hpodd : (p-1)%2=1 := by
    apply Classical.byContradiction
    intro h
    exact minimal ((xpar _ hpm).2 (by omega))
  have hplarge : F<p+1 := by
    apply Classical.byContradiction
    intro h
    have hh := (xpar _ (by omega)).1 hp1
    omega
  have hpeq : p=F+1 := by omega
  have hy2 : 3≤F → Y 2 := by
    intro hF3
    apply Classical.byContradiction
    intro h
    have hG2 : 2≤G := by
      apply Classical.byContradiction
      intro hh
      exact h (fy.2 _ (by omega))
    have h3 : ¬ X 3 := by
      intro ht
      have := (xpar 3 hF3).1 ht
      omega
    have htX := (sx 3 hF3).1 h3
    have htY := (sy 2 hG2).1 h
    exact hm.1 ⟨F-3,G-2,3,0,htX,htY,by simp; omega,by simp; omega⟩
  refine ⟨rfl,rfl,hpeq,fodd,?_⟩
  intro x y hxf hyg
  constructor
  · rintro ⟨a,b,k,l,ha,hb,hx,hy⟩
    have hl : l=0 := by
      apply Classical.byContradiction
      intro hh
      have hm' : p*1≤p*l := Nat.mul_le_mul_left p (by omega)
      simp at hm'
      omega
    subst l; simp at hx hy
    have hae := (xpar a (by omega)).1 ha
    by_cases he : x%2=0
    · left
      refine ⟨he,?_⟩
      have hke : k=2*(k/2) := by omega
      by_cases hsmall : F=1
      · have hk : k=0 := by omega
        have : y=b := by omega
        exact this ▸ hb
      · have hy' := add_even Y cy (hy2 (by omega)) b (k/2) hb
        have : b+2*(k/2)=y := by omega
        exact this ▸ hy'
    · right
      refine ⟨by omega,by omega,?_⟩
      have hke : k=2*(k/2)+1 := by omega
      by_cases hsmall : F=1
      · have : y-1=b := by omega
        exact this ▸ hb
      · have hy' := add_even Y cy (hy2 (by omega)) b (k/2) hb
        have : b+2*(k/2)=y-1 := by omega
        exact this ▸ hy'
  · rintro (⟨he,hy⟩ | ⟨ho,hy,hm'⟩)
    · exact ⟨x,y,0,0,(xpar _ hxf).2 he,hy,by simp,by simp⟩
    · exact ⟨x-1,y-1,1,0,(xpar _ (by omega)).2 (by omega),hm',by simp; omega,by simp; omega⟩

/-- Reflection of every gap belongs to the actual generated monoid. -/
theorem row_extra_reflection (X Y : NS) (F G p U V : Nat)
    (cx : Closed X) (cy : Closed Y) (fx : Frobenius X F) (fy : Frobenius Y G)
    (sx : Symm X F) (sy : Symm Y G) (x1 : ¬ X 1) (y1 : ¬ Y 1)
    (hp : 2≤p) (minimal : ¬ X (p-1))
    (hm : MaxGap (Extra X Y p 1) U V) :
    ∀ x y, ¬ Extra X Y p 1 x y → Extra X Y p 1 (U-x) (V-y) := by
  obtain ⟨hu,hv,_,fodd,rule⟩ := row_extra_rigidity X Y F G p U V cx cy fx fy sx sy x1 y1 hp minimal hm
  subst U; subst V
  intro x y hgap
  obtain ⟨hx,hy⟩ := hm.2 _ _ hgap
  apply (rule _ _ (by omega) (by omega)).2
  by_cases he : x%2=0
  · have hnot : ¬ Y y := fun h => hgap ((rule x y hx hy).2 (Or.inl ⟨he,h⟩))
    have hyle : y≤G := by
      apply Classical.byContradiction
      intro h
      exact hnot (fy.2 _ (by omega))
    right
    refine ⟨by omega,by omega,?_⟩
    have ht := (sy y hyle).1 hnot
    have : G-y=G+1-y-1 := by omega
    exact this ▸ ht
  · left
    refine ⟨by omega,?_⟩
    by_cases hz : y=0
    · subst y
      simpa using fy.2 (G+1) (by omega)
    · have hnot : ¬ Y (y-1) := fun h => hgap ((rule x y hx hy).2 (Or.inr ⟨by omega,by omega,h⟩))
      have ht := (sy (y-1) (by omega)).1 hnot
      have : G-(y-1)=G+1-y := by omega
      exact this ▸ ht

#print axioms single_diagonal_no_max
#print axioms opposite_no_max
#print axioms interior_extra_no_max
#print axioms row_extra_rigidity
#print axioms row_extra_reflection
end TwoAxis22
