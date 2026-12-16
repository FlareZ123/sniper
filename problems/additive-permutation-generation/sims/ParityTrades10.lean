import Std
set_option maxHeartbeats 0
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
namespace ParityTrades10

abbrev Slot := Fin 6
abbrev Axis := Fin 3
abbrev Row := Fin 7 × Int

def Good (L e d i j : Int) : Prop :=
  0 < L ∧ 0 ≤ e ∧ e ≤ 1 ∧ 0 ≤ d ∧ d ≤ 1 ∧
  1 ≤ i ∧ i < L ∧ 0 ≤ j ∧ j < L ∧
  i + 3*j + 2*d + e ≤ 3*L ∧ (i+j)%2=d

def W (L e d i j : Int) (s : Slot) : Int :=
  match s.val with
  | 0 => -4*j-2*d-e
  | 1 => 2*L-2*i-6*j-4*d-e
  | 2 => -2*L+2*i-2*j-e
  | 3 => -4*i+4*j+e
  | 4 => -4*L-e+4*i+2*d
  | _ => -4*L+8*j+4*d+e

@[simp] theorem W0 (L e d i j : Int) : W L e d i j 0 = -4*j-2*d-e := rfl
@[simp] theorem W1 (L e d i j : Int) : W L e d i j 1 = 2*L-2*i-6*j-4*d-e := rfl
@[simp] theorem W2 (L e d i j : Int) : W L e d i j 2 = -2*L+2*i-2*j-e := rfl
@[simp] theorem W3 (L e d i j : Int) : W L e d i j 3 = -4*i+4*j+e := rfl
@[simp] theorem W4 (L e d i j : Int) : W L e d i j 4 = -4*L-e+4*i+2*d := rfl
@[simp] theorem W5 (L e d i j : Int) : W L e d i j 5 = -4*L+8*j+4*d+e := rfl

theorem slots (s : Slot) : s=0 ∨ s=1 ∨ s=2 ∨ s=3 ∨ s=4 ∨ s=5 := by decide +revert

theorem W_bound (L e d i j : Int) (g : Good L e d i j) (s : Slot) :
    -4*L+e ≤ W L e d i j s ∧ W L e d i j s ≤ 4*L-e := by
  unfold Good at g
  rcases slots s with rfl|rfl|rfl|rfl|rfl|rfl <;> simp only [W0,W1,W2,W3,W4,W5] <;> omega

theorem W_parity (L e d i j : Int) (g : Good L e d i j) (s : Slot) :
    W L e d i j s % 2 = e := by
  unfold Good at g
  rcases slots s with rfl|rfl|rfl|rfl|rfl|rfl <;> simp only [W0,W1,W2,W3,W4,W5] <;> omega

def U (L e d i j : Int) (s : Slot) : Int :=
  if e=0 then (W L e d i j s-4*L)/2 else (4*L+1-W L e d i j s)/2

theorem U_branch (L e d i j : Int) (g : Good L e d i j) (s : Slot) :
    -4*L ≤ U L e d i j s ∧ U L e d i j s ≤ 4*L ∧
    (U L e d i j s ≤ 0 ↔ e=0) := by
  have h := W_bound L e d i j g s
  unfold Good at g
  by_cases he : e=0
  · subst e; simp [U] at *; omega
  · have he1 : e=1 := by omega
    subst e; simp [U] at *; omega

def f (L u : Int) (a : Axis) : Int :=
  if a=0 then u else if a=1 then (if u≤0 then u+4*L else u-4*L-1)
  else -u-(if u≤0 then u+4*L else u-4*L-1)

theorem axes (a : Axis) : a=0 ∨ a=1 ∨ a=2 := by decide +revert

theorem f_sum (L u : Int) : f L u 0+f L u 1+f L u 2=0 := by
  simp [f]; omega

theorem f_bound (L u : Int) (h : -4*L≤u ∧ u≤4*L) (a : Axis) :
    -4*L≤f L u a ∧ f L u a≤4*L := by
  rcases axes a with rfl|rfl|rfl <;> by_cases hu:u≤0 <;> simp [f,hu] <;> omega

theorem f_inj (L u v : Int) (hu : -4*L≤u ∧ u≤4*L) (hv : -4*L≤v ∧ v≤4*L)
    (a : Axis) (h : f L u a=f L v a) : u=v := by
  rcases axes a with rfl|rfl|rfl <;> by_cases hu0:u≤0 <;> by_cases hv0:v≤0 <;> simp [f,hu0,hv0] at h <;> omega

theorem f_surj (L v : Int) (hv : -4*L≤v ∧ v≤4*L) (a : Axis) :
    ∃ u, (-4*L≤u ∧ u≤4*L) ∧ f L u a=v := by
  rcases axes a with rfl|rfl|rfl
  · exact ⟨v,hv,rfl⟩
  · by_cases h:v≥0
    · refine ⟨v-4*L,by omega,?_⟩
      simp [f]; omega
    · refine ⟨v+4*L+1,by omega,?_⟩
      simp [f]; omega
  · by_cases h:v%2=0
    · refine ⟨-2*L-v/2,by omega,?_⟩
      simp [f]; omega
    · refine ⟨2*L+(1-v)/2,by omega,?_⟩
      simp [f]; omega

def ix (s : Slot) : Fin 7 := ⟨s.val+1,by omega⟩
def rot (s : Fin 7) (a : Axis) : Axis :=
  ([[0,1,2],[2,1,0],[2,1,0],[0,1,2],[1,2,0],[0,1,2],[0,2,1]] : List (List Axis))[s.val]![a.val]!
def co (s : Fin 7) (a : Axis) : Int :=
  ([[-3,0,3],[-2,1,1],[-1,2,-1],[0,3,-3],[1,-3,2],[2,-2,0],[3,-1,-2]] : List (List Int))[s.val]![a.val]!
def sy (s : Slot) : Slot := ([2,5,1,4,0,3] : List Slot)[s.val]!
def sz (s : Slot) : Slot := ([1,3,5,0,2,4] : List Slot)[s.val]!

theorem rot_bij : (∀ s a b, rot s a=rot s b → a=b) ∧ (∀ s a, ∃ b,rot s b=a) := by decide
theorem co_bij : (∀ a s t,co s a=co t a → s=t) ∧ (∀ a (z:Fin 7),∃ s,co s a=(z.val:Int)-3) := by decide
theorem co_bound : ∀ s a, -3≤co s a ∧ co s a≤3 := by decide
theorem co_sum : ∀ s,co s 0+co s 1+co s 2=0 := by decide
theorem shift_bij : (∀ s t, sy s=sy t → s=t) ∧ (∀ s,∃ t,sy t=s) ∧ (∀ s t,sz s=sz t → s=t) ∧ (∀ s,∃ t,sz t=s) := by decide
theorem co_switch : ∀ s,co (ix s) 0 + co (ix (sy s)) 1 + co (ix (sz s)) 2=0 := by decide

def row (L e d i j : Int) (s : Slot) : Row := (ix s,U L e d i j s)
def base (L : Int) (r : Row) (a : Axis) : Int := (8*L+1)*co r.1 a + f L r.2 (rot r.1 a)
def InRow (L : Int) (r : Row) : Prop := -4*L≤r.2 ∧ r.2≤4*L

theorem row_good (L e d i j : Int) (g:Good L e d i j) (s:Slot) : InRow L (row L e d i j s) := by
  exact ⟨(U_branch L e d i j g s).1,(U_branch L e d i j g s).2.1⟩

theorem twice_f0 (L d i j : Int) (g:Good L 0 d i j) (s:Slot) :
  2*f L (U L 0 d i j s) 0 = W L 0 d i j s-4*L ∧
  2*f L (U L 0 d i j s) 1 = W L 0 d i j s+4*L ∧
  2*f L (U L 0 d i j s) 2 = -2*W L 0 d i j s := by
  have p := W_parity L 0 d i j g s
  have b := (U_branch L 0 d i j g s).2.2.mpr rfl
  simp [f,b]; unfold U; simp; omega

theorem twice_f1 (L d i j : Int) (g:Good L 1 d i j) (s:Slot) :
  2*f L (U L 1 d i j s) 0 = 4*L+1-W L 1 d i j s ∧
  2*f L (U L 1 d i j s) 1 = -4*L-1-W L 1 d i j s ∧
  2*f L (U L 1 d i j s) 2 = 2*W L 1 d i j s := by
  have p := W_parity L 1 d i j g s
  have b : ¬ U L 1 d i j s ≤ 0 := by intro h; have := (U_branch L 1 d i j g s).2.2.mp h; omega
  simp [f,b]; unfold U; simp; omega

theorem switched_fine_sum (L e d i j : Int) (g : Good L e d i j) (s:Slot) :
    f L (U L e d i j s) (rot (ix s) 0) +
    f L (U L e d i j (sy s)) (rot (ix (sy s)) 1) +
    f L (U L e d i j (sz s)) (rot (ix (sz s)) 2)=0 := by
  have he : e=0 ∨ e=1 := by unfold Good at g; omega
  rcases he with rfl|rfl
  · rcases slots s with rfl|rfl|rfl|rfl|rfl|rfl
    · change f L (U L 0 d i j 0) 2 + f L (U L 0 d i j 2) 1 + f L (U L 0 d i j 1) 0=0
      have h0 := twice_f0 L d i j g 0
      have h1 := twice_f0 L d i j g 2
      have h2 := twice_f0 L d i j g 1
      simp only [W0,W1,W2,W3,W4,W5] at h0 h1 h2
      omega
    · change f L (U L 0 d i j 1) 2 + f L (U L 0 d i j 5) 2 + f L (U L 0 d i j 3) 0=0
      have h0 := twice_f0 L d i j g 1
      have h1 := twice_f0 L d i j g 5
      have h2 := twice_f0 L d i j g 3
      simp only [W0,W1,W2,W3,W4,W5] at h0 h1 h2
      omega
    · change f L (U L 0 d i j 2) 0 + f L (U L 0 d i j 1) 1 + f L (U L 0 d i j 5) 1=0
      have h0 := twice_f0 L d i j g 2
      have h1 := twice_f0 L d i j g 1
      have h2 := twice_f0 L d i j g 5
      simp only [W0,W1,W2,W3,W4,W5] at h0 h1 h2
      omega
    · change f L (U L 0 d i j 3) 1 + f L (U L 0 d i j 4) 1 + f L (U L 0 d i j 0) 0=0
      have h0 := twice_f0 L d i j g 3
      have h1 := twice_f0 L d i j g 4
      have h2 := twice_f0 L d i j g 0
      simp only [W0,W1,W2,W3,W4,W5] at h0 h1 h2
      omega
    · change f L (U L 0 d i j 4) 0 + f L (U L 0 d i j 0) 1 + f L (U L 0 d i j 2) 2=0
      have h0 := twice_f0 L d i j g 4
      have h1 := twice_f0 L d i j g 0
      have h2 := twice_f0 L d i j g 2
      simp only [W0,W1,W2,W3,W4,W5] at h0 h1 h2
      omega
    · change f L (U L 0 d i j 5) 0 + f L (U L 0 d i j 3) 2 + f L (U L 0 d i j 4) 2=0
      have h0 := twice_f0 L d i j g 5
      have h1 := twice_f0 L d i j g 3
      have h2 := twice_f0 L d i j g 4
      simp only [W0,W1,W2,W3,W4,W5] at h0 h1 h2
      omega
  · rcases slots s with rfl|rfl|rfl|rfl|rfl|rfl
    · change f L (U L 1 d i j 0) 2 + f L (U L 1 d i j 2) 1 + f L (U L 1 d i j 1) 0=0
      have h0 := twice_f1 L d i j g 0
      have h1 := twice_f1 L d i j g 2
      have h2 := twice_f1 L d i j g 1
      simp only [W0,W1,W2,W3,W4,W5] at h0 h1 h2
      omega
    · change f L (U L 1 d i j 1) 2 + f L (U L 1 d i j 5) 2 + f L (U L 1 d i j 3) 0=0
      have h0 := twice_f1 L d i j g 1
      have h1 := twice_f1 L d i j g 5
      have h2 := twice_f1 L d i j g 3
      simp only [W0,W1,W2,W3,W4,W5] at h0 h1 h2
      omega
    · change f L (U L 1 d i j 2) 0 + f L (U L 1 d i j 1) 1 + f L (U L 1 d i j 5) 1=0
      have h0 := twice_f1 L d i j g 2
      have h1 := twice_f1 L d i j g 1
      have h2 := twice_f1 L d i j g 5
      simp only [W0,W1,W2,W3,W4,W5] at h0 h1 h2
      omega
    · change f L (U L 1 d i j 3) 1 + f L (U L 1 d i j 4) 1 + f L (U L 1 d i j 0) 0=0
      have h0 := twice_f1 L d i j g 3
      have h1 := twice_f1 L d i j g 4
      have h2 := twice_f1 L d i j g 0
      simp only [W0,W1,W2,W3,W4,W5] at h0 h1 h2
      omega
    · change f L (U L 1 d i j 4) 0 + f L (U L 1 d i j 0) 1 + f L (U L 1 d i j 2) 2=0
      have h0 := twice_f1 L d i j g 4
      have h1 := twice_f1 L d i j g 0
      have h2 := twice_f1 L d i j g 2
      simp only [W0,W1,W2,W3,W4,W5] at h0 h1 h2
      omega
    · change f L (U L 1 d i j 5) 0 + f L (U L 1 d i j 3) 2 + f L (U L 1 d i j 4) 2=0
      have h0 := twice_f1 L d i j g 5
      have h1 := twice_f1 L d i j g 3
      have h2 := twice_f1 L d i j g 4
      simp only [W0,W1,W2,W3,W4,W5] at h0 h1 h2
      omega

theorem switched_literal_sum (L e d i j : Int) (g : Good L e d i j) (s:Slot) :
    base L (row L e d i j s) 0 + base L (row L e d i j (sy s)) 1 + base L (row L e d i j (sz s)) 2=0 := by
  have hf := switched_fine_sum L e d i j g s
  have hc := co_switch s
  have hm := congrArg (fun x:Int => (8*L+1)*x) hc
  simp [Int.mul_add] at hm
  unfold base row; dsimp
  omega

def A (d i : Int) : Int := 2*i+d
def B (d j : Int) : Int := 2*j+d
def C (i j : Int) : Int := i-j
def D (d i j : Int) : Int := i+3*j+2*d

theorem W_eq_label (L e d i j d' i' j' : Int) (s:Slot)
    (h : W L e d i j s = W L e d' i' j' s) :
    A d i=A d' i' ∨ B d j=B d' j' ∨ C i j=C i' j' ∨ D d i j=D d' i' j' := by
  rcases slots s with rfl|rfl|rfl|rfl|rfl|rfl <;> simp only [W0,W1,W2,W3,W4,W5,A,B,C,D] at * <;> omega

theorem labels_cross_fam (L e d i j d' i' j' : Int) (g:Good L e d i j) (g':Good L e d' i' j') (h:d≠d') :
    A d i≠A d' i' ∧ B d j≠B d' j' ∧ C i j≠C i' j' ∧ D d i j≠D d' i' j' := by
  unfold Good at g g'
  unfold A B C D
  omega

theorem row_collision (L e d i j e' d' i' j' : Int) (g:Good L e d i j) (g':Good L e' d' i' j') (s t:Slot)
    (h:row L e d i j s = row L e' d' i' j' t) :
    s=t ∧ e=e' ∧ (A d i=A d' i' ∨ B d j=B d' j' ∨ C i j=C i' j' ∨ D d i j=D d' i' j') := by
  have hh := congrArg Prod.fst h
  have hu := congrArg Prod.snd h
  change ix s=ix t at hh
  change U L e d i j s=U L e' d' i' j' t at hu
  have heq : s=t := by have H := congrArg Fin.val hh; simp [ix] at H; exact Fin.ext H
  subst t
  have b := U_branch L e d i j g s
  have b' := U_branch L e' d' i' j' g' s
  have p := W_parity L e d i j g s
  have p' := W_parity L e' d' i' j' g' s
  have ee : e=e' := by
    unfold Good at g g'
    rw [hu,b'.2.2] at b
    omega
  subst e'
  refine ⟨rfl,rfl,W_eq_label L e d i j d' i' j' s ?_⟩
  by_cases he : e=0
  · subst e; simp [U] at hu; omega
  · simp [U,he] at hu; omega

theorem row_disjoint (L e d i j e' d' i' j' : Int) (g:Good L e d i j) (g':Good L e' d' i' j')
    (sep : e≠e' ∨ d≠d' ∨ (i≠i' ∧ j≠j' ∧ C i j≠C i' j' ∧ D d i j≠D d' i' j'))
    (s t:Slot) : row L e d i j s≠row L e' d' i' j' t := by
  intro h
  obtain ⟨_,he,H⟩ := row_collision L e d i j e' d' i' j' g g' s t h
  subst e'
  rcases sep with bad|hd|Hsep
  · exact bad rfl
  · have hc := labels_cross_fam L e d i j d' i' j' g g' hd
    omega
  · by_cases hd:d=d'
    · subst d'; unfold A B at H; omega
    · have hc := labels_cross_fam L e d i j d' i' j' g g' hd
      omega

-- The regular virtual hypergraph labels use i, j, normalized C, normalized D.
-- L is even and t=2*s+d; on the nonwrapping portion these are literal.
def VC (L s d i : Int) : Int := i-L/2-s-d
def VD (L s d i : Int) : Int := 3*(L/2)+3*s+2*d-i

theorem virtual_literal (L s d i j : Int) (hL:L%2=0) (h:i+j=L+2*s+d) :
    C i j=2*VC L s d i+d ∧ D d i j=2*VD L s d i+d := by
  unfold C D VC VD; omega

theorem interior_good (L e d i j s R : Int) (hL:0<L) (hLe:L%2=0) (he:0≤e ∧ e≤1) (hd:0≤d ∧ d≤1)
    (hs:0≤s ∧ s≤R) (hi:3*R+3≤i ∧ i<L) (hj:i+j=L+2*s+d) : Good L e d i j := by
  unfold Good; omega

theorem recovery_labels (L e d i j d' i' j' : Int) (g:Good L e d i j) (g':Good L e d' i' j')
    (h4:row L e d i j 4=row L e d' i' j' 4) (h0:row L e d i j 0=row L e d' i' j' 0) :
    d=d' ∧ i=i' ∧ j=j' := by
  have p4 := W_parity L e d i j g 4
  have p4' := W_parity L e d' i' j' g' 4
  have p0 := W_parity L e d i j g 0
  have p0' := W_parity L e d' i' j' g' 0
  have h4' := congrArg Prod.snd h4
  have h0' := congrArg Prod.snd h0
  change U L e d i j 4=U L e d' i' j' 4 at h4'
  change U L e d i j 0=U L e d' i' j' 0 at h0'
  unfold Good at g g'
  by_cases he:e=0 <;> simp only [U,he,ite_true,ite_false,W0,W4] at h4' h0' <;> simp only [W0,W4] at p4 p4' p0 p0' <;> omega

#print axioms W_bound
#print axioms switched_literal_sum
#print axioms row_disjoint
#print axioms virtual_literal
#print axioms interior_good
#print axioms recovery_labels
end ParityTrades10
