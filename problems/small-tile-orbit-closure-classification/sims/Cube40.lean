import Std

namespace Cube40

abbrev Field := Int → Int → Int
abbrev Lift := Int → Int → Int → Int

def Binary (f : Field) : Prop := ∀ x y, 0 ≤ f x y ∧ f x y ≤ 1

def sq (f : Field) (x y : Int) : Int := f x y + f (x-1) y + f x (y-1) + f (x-1) (y-1)

def SquareExact (f : Field) : Prop := ∀ x y, sq f x y=1

def layer (g : Lift) (j : Int) : Field := fun x y => g x y j

def B (g : Lift) (j x y : Int) : Int := sq (layer g j) x y

def CubeExact (g : Lift) : Prop := ∀ j x y, B g j x y+B g (j-1) x y=1

def LiftBinary (g : Lift) : Prop := ∀ x y j, 0 ≤ g x y j ∧ g x y j ≤ 1

def RelPeriod (g : Lift) (r s t : Int) : Prop := ∀ x y j, g (x+r) (y+s) (j+t)=g x y j

/-- Integer induction in both directions. -/
theorem int_step_constant {α : Type} (f : Int → α)
    (h : ∀ i, f (i+1) = f i) (i : Int) : f i = f 0 := by
  have hp : ∀ n : Nat, f (Int.ofNat n) = f 0 := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      have hn : (Int.ofNat (n+1)) = Int.ofNat n + 1 := by rfl
      rw [hn, h, ih]
  have hm : ∀ n : Nat, f (-(Int.ofNat n)) = f 0 := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      have hn : -(Int.ofNat (n+1)) + 1 = -(Int.ofNat n) := by
        rw [show Int.ofNat (n+1) = Int.ofNat n + 1 by rfl]
        omega
      have hs := h (-(Int.ofNat (n+1)))
      rw [hn, ih] at hs
      exact hs.symm
  cases i with
  | ofNat n => exact hp n
  | negSucc n =>
    have he : Int.negSucc n = -(Int.ofNat (n+1)) := by rfl
    rw [he]
    exact hm (n+1)

theorem parity_const {α : Type} (f : Int → α) (h : ∀ i, f (i+2)=f i) (i : Int) :
    f i = f (i%2) := by
  have hf := int_step_constant (fun n => f (i%2+2*n)) (by
    intro n
    rw [show i%2+2*(n+1)=i%2+2*n+2 by omega,h]) (i/2)
  simpa only [show i%2+2*(i/2)=i by omega,Int.mul_zero,Int.add_zero] using hf

theorem alternate_sum (f : Int → Int) (c : Int) (h : ∀ i, f i+f (i-1)=c) (i : Int) :
    f i=if i%2=0 then f 0 else c-f 0 := by
  have h2 : ∀ i, f (i+2)=f i := by
    intro i
    have h1 := h (i+1)
    have h2 := h (i+2)
    simp only [show i+1-1=i by omega, show i+2-1=i+1 by omega] at h1 h2
    omega
  rw [parity_const f h2 i]
  split <;> rename_i hh
  · rw [hh]
  · have hh1 : i%2=1 := by omega
    rw [hh1]
    have h1 := h 1
    simp at h1
    omega

theorem alternate_zero (f : Int → Int) (h : ∀ i, f i+f (i-1)=0)
    (j : Int) (hj : f j=0) : ∀ i, f i=0 := by
  have h0 := alternate_sum f 0 h j
  have hz : f 0=0 := by split at h0 <;> omega
  intro i
  rw [alternate_sum f 0 h i,hz]
  split <;> omega

theorem alternate_support (f : Int → Int) (h : ∀ i, f i+f (i-1)=1)
    (hn : ∀ i, 0≤f i) : ∃ e : Int, (e=0∨e=1) ∧ ∀ i, f i≠0 → i%2=e := by
  have h0 : f 0=0 ∨ f 0=1 := by
    have h1 := h 0
    simp at h1
    have hn0 := hn 0
    have hn1 := hn (-1)
    omega
  rcases h0 with h0 | h0
  · refine ⟨1,Or.inr rfl,?_⟩
    intro i hi
    have hs := alternate_sum f 1 h i
    split at hs <;> omega
  · refine ⟨0,Or.inl rfl,?_⟩
    intro i hi
    have hs := alternate_sum f 1 h i
    split at hs <;> omega

theorem square_diff_x (f : Field) (h : SquareExact f) (x y : Int) :
    (f (x+2) y-f x y)+(f (x+2) (y-1)-f x (y-1))=0 := by
  have h1 := h (x+2) y
  have h2 := h (x+1) y
  unfold sq at h1 h2
  simp only [show x+2-1=x+1 by omega,show x+1-1=x by omega] at h1 h2
  omega

theorem square_diff_y (f : Field) (h : SquareExact f) (x y : Int) :
    (f x (y+2)-f x y)+(f (x-1) (y+2)-f (x-1) y)=0 := by
  have h1 := h x (y+2)
  have h2 := h x (y+1)
  unfold sq at h1 h2
  simp only [show y+2-1=y+1 by omega,show y+1-1=y by omega] at h1 h2
  omega

theorem square_axis (f : Field) (hf : Binary f) (h : SquareExact f) :
    (∀ x y, f (x+2) y=f x y) ∨ (∀ x y, f x (y+2)=f x y) := by
  classical
  by_cases hx : ∀ x y, f (x+2) y=f x y
  · exact Or.inl hx
  · right
    obtain ⟨x, hx⟩ := Classical.not_forall.mp hx
    obtain ⟨y, hy⟩ := Classical.not_forall.mp hx
    let d := fun y => f (x+2) y-f x y
    have hd : ∀ y, d y+d (y-1)=0 := fun y => square_diff_x f h x y
    have hn : ∀ y, d y≠0 := by
      intro z hz
      have hz' := alternate_zero d hd z hz y
      dsimp [d] at hz'; omega
    have hper : ∀ y, d (y+2)=d y := by
      intro y
      have h1 := hd (y+2)
      have h2 := hd (y+1)
      simp only [show y+2-1=y+1 by omega,show y+1-1=y by omega] at h1 h2
      omega
    have hv : ∀ y, f x (y+2)=f x y := by
      intro y
      have h1 := hf x y
      have h2 := hf (x+2) y
      have h3 := hf x (y+2)
      have h4 := hf (x+2) (y+2)
      have he := hper y
      have hh := hn y
      dsimp [d] at he hh
      omega
    intro z y
    let d' := fun x => f x (y+2)-f x y
    have hd' : ∀ x, d' x+d' (x-1)=0 := fun x => square_diff_y f h x y
    have hz : d' x=0 := by dsimp [d']; rw [hv]; omega
    have hz' := alternate_zero d' hd' x hz z
    dsimp [d'] at hz'; omega

/-- Every square tiling has all anchors in one fixed parity of one axis. -/
theorem square_anchor_parity (f : Field) (hf : Binary f) (h : SquareExact f) :
    (∃ e : Int, (e=0∨e=1) ∧ ∀ x y, f x y≠0 → x%2=e) ∨
    (∃ e : Int, (e=0∨e=1) ∧ ∀ x y, f x y≠0 → y%2=e) := by
  rcases square_axis f hf h with hx | hy
  · right
    let U := fun x y => f x y+f (x-1) y
    have hc : ∀ x y, U x y=U 0 y := by
      intro x y
      apply int_step_constant (fun x => U x y) _ x
      intro z
      have hz := hx (z-1) y
      dsimp [U]
      simp only [show z+1-1=z by omega,show z-1+2=z+1 by omega] at hz ⊢
      omega
    have hU : ∀ y, U 0 y+U 0 (y-1)=1 := by
      intro y; have hh := h 0 y; unfold sq at hh; dsimp [U]; simp at hh ⊢; omega
    obtain ⟨e,he,hs⟩ := alternate_support (U 0) hU (fun y => by
      have h1 := hf 0 y; have h2 := hf (-1) y; dsimp [U]; omega)
    refine ⟨e,he,?_⟩
    intro x y hn
    apply hs y
    have h1 := hf x y
    have h2 := hf (x-1) y
    have h3 := hc x y
    dsimp [U] at h3 ⊢
    omega
  · left
    let U := fun x y => f x y+f x (y-1)
    have hc : ∀ x y, U x y=U x 0 := by
      intro x y
      apply int_step_constant (U x) _ y
      intro z
      have hz := hy x (z-1)
      dsimp [U]
      simp only [show z+1-1=z by omega,show z-1+2=z+1 by omega] at hz ⊢
      omega
    have hU : ∀ x, U x 0+U (x-1) 0=1 := by
      intro x; have hh := h x 0; unfold sq at hh; dsimp [U]; simp at hh ⊢; omega
    obtain ⟨e,he,hs⟩ := alternate_support (fun x => U x 0) hU (fun x => by
      have h1 := hf x 0; have h2 := hf x (-1); dsimp [U]; omega)
    refine ⟨e,he,?_⟩
    intro x y hn
    apply hs x
    have h1 := hf x y
    have h2 := hf x (y-1)
    have h3 := hc x y
    dsimp [U] at h3 ⊢
    omega


/-- A square covering split into two colors cannot be flipped by an odd-odd
    translation. This is the obstruction needed for all-odd cube relations. -/
theorem colored_odd_x (f g : Field) (hf : ∀ x y, 0≤f x y)
    (hg : ∀ x y, 0≤g x y) (hex : SquareExact (fun x y => f x y+g x y))
    (r s e : Int) (hr : r%2=1) (hs : s%2=1) (he : e=0∨e=1)
    (hpar : ∀ x y, f x y+g x y≠0 → x%2=e)
    (ha : ∀ x y, sq f (x+r) (y+s)=1-sq f x y) : False := by
  have hz : ∀ x y, x%2≠e → f x y=0 ∧ g x y=0 := by
    intro x y h
    have h1 := hf x y; have h2 := hg x y
    have h3 := hpar x y
    omega
  have hxpair : ∀ x y, x%2=e → sq f (x+1) y=sq f x y := by
    intro x y hx
    have h1 := hz (x-1) y (by omega)
    have h2 := hz (x-1) (y-1) (by omega)
    have h3 := hz (x+1) y (by omega)
    have h4 := hz (x+1) (y-1) (by omega)
    unfold sq
    simp only [show x+1-1=x by omega,h1.1,h2.1,h3.1,h4.1]
    omega
  have hxall : ∀ x y, sq f (x+1) y=sq f x y := by
    intro x y
    by_cases h : x%2=e
    · exact hxpair x y h
    · have hp := hxpair (x-r) (y-s) (by omega)
      have h1 := ha (x-r) (y-s)
      have h2 := ha (x-r+1) (y-s)
      simp only [show x-r+r=x by omega,show y-s+s=y by omega,
        show x-r+1+r=x+1 by omega] at h1 h2
      omega
  have hxc : ∀ x y, sq f x y=sq f e y := by
    intro x y
    rw [int_step_constant (fun x => sq f x y) (fun x => hxall x y) x,
      int_step_constant (fun x => sq f x y) (fun x => hxall x y) e]
  let A := fun y => f e y+g e y
  have hA : ∀ y, A y+A (y-1)=1 := by
    intro y
    have h1 := hz (e-1) y (by omega)
    have h2 := hz (e-1) (y-1) (by omega)
    have h3 := hex e y
    unfold sq at h3
    dsimp at h3
    dsimp [A]
    omega
  obtain ⟨e',he',hp'⟩ := alternate_support A hA (fun y => by
    have h1:=hf e y; have h2:=hg e y; dsimp [A]; omega)
  have hz' : ∀ y, y%2≠e' → f e y=0 := by
    intro y hy
    have h1 := hf e y; have h2 := hg e y
    have h3 := hp' y
    dsimp [A] at h3
    omega
  have hypair : ∀ y, y%2=e' → sq f e (y+1)=sq f e y := by
    intro y hy
    have h1 := hz' (y-1) (by omega)
    have h2 := hz' (y+1) (by omega)
    have h3 := hz (e-1) y (by omega)
    have h4 := hz (e-1) (y-1) (by omega)
    have h5 := hz (e-1) (y+1) (by omega)
    unfold sq
    simp only [show y+1-1=y by omega,h1,h2,h3.1,h4.1,h5.1]
    omega
  have hyanti : ∀ y, sq f e (y+s)=1-sq f e y := by
    intro y
    have h1 := ha e y
    rw [hxc (e+r) (y+s)] at h1
    exact h1
  have hyall : ∀ y, sq f e (y+1)=sq f e y := by
    intro y
    by_cases h : y%2=e'
    · exact hypair y h
    · have hp := hypair (y-s) (by omega)
      have h1 := hyanti (y-s)
      have h2 := hyanti (y-s+1)
      simp only [show y-s+s=y by omega,show y-s+1+s=y+1 by omega] at h1 h2
      omega
  have hconstant := int_step_constant (sq f e) hyall s
  have hanti := hyanti 0
  simp at hanti
  omega

theorem sq_swap (f : Field) (x y : Int) : sq (fun a b => f b a) x y=sq f y x := by
  unfold sq; dsimp; omega

theorem colored_odd (f g : Field) (hf : ∀ x y, 0≤f x y)
    (hg : ∀ x y, 0≤g x y) (hex : SquareExact (fun x y => f x y+g x y))
    (r s : Int) (hr : r%2=1) (hs : s%2=1)
    (ha : ∀ x y, sq f (x+r) (y+s)=1-sq f x y) : False := by
  have hbinary : Binary (fun x y => f x y+g x y) := by
    intro x y
    have he := hex x y
    have h1 := hf x y; have h2 := hg x y
    have h3 := hf (x-1) y; have h4 := hg (x-1) y
    have h5 := hf x (y-1); have h6 := hg x (y-1)
    have h7 := hf (x-1) (y-1); have h8 := hg (x-1) (y-1)
    unfold sq at he
    dsimp at he ⊢
    omega
  rcases square_anchor_parity _ hbinary hex with ⟨e,he,hp⟩ | ⟨e,he,hp⟩
  · exact colored_odd_x f g hf hg hex r s e hr hs he hp ha
  · let f' := fun x y => f y x
    let g' := fun x y => g y x
    have hex' : SquareExact (fun x y => f' x y+g' x y) := by
      intro x y
      exact (sq_swap (fun x y => f x y+g x y) x y).trans (hex y x)
    have ha' : ∀ x y, sq f' (x+s) (y+r)=1-sq f' x y := by
      intro x y
      dsimp [f']
      rw [sq_swap f (x+s) (y+r),sq_swap f x y]
      exact ha y x
    exact colored_odd_x f' g' (fun x y => hf y x) (fun x y => hg y x) hex'
      s r e hs hr he (fun x y h => hp y x h) ha'

theorem B_binary (g : Lift) (hb : LiftBinary g) (ht : CubeExact g) (j x y : Int) :
    0 ≤ B g j x y ∧ B g j x y ≤ 1 := by
  have hn : ∀ j, 0≤B g j x y := by
    intro j
    have h1 := hb x y j
    have h2 := hb (x-1) y j
    have h3 := hb x (y-1) j
    have h4 := hb (x-1) (y-1) j
    unfold B sq layer
    omega
  have h := ht j x y
  have h1 := hn j; have h2 := hn (j-1)
  omega

theorem B_rel (g : Lift) (r s t : Int) (hp : RelPeriod g r s t) (j x y : Int) :
    B g (j+t) (x+r) (y+s)=B g j x y := by
  unfold B sq layer
  unfold RelPeriod at hp
  simp only [show x+r-1=(x-1)+r by omega,show y+s-1=(y-1)+s by omega,hp]

theorem B_alternates (g : Lift) (ht : CubeExact g) (j x y : Int) :
    B g j x y=if j%2=0 then B g 0 x y else 1-B g 0 x y :=
  alternate_sum (fun j => B g j x y) 1 (fun j => ht j x y) j

theorem B_odd_anti (g : Lift) (r s t : Int) (ht : CubeExact g)
    (hp : RelPeriod g r s t) (ho : t%2=1) (x y : Int) :
    B g 0 (x+r) (y+s)=1-B g 0 x y := by
  have h1 := B_rel g r s t hp 0 x y
  simp at h1
  rw [B_alternates g ht t (x+r) (y+s)] at h1
  have hh : ¬ t%2=0 := by omega
  rw [if_neg hh] at h1
  omega

/-- The all-odd primitive relation is impossible for a lifted exact cube tiling. -/
theorem cube_all_odd_impossible (g : Lift) (hb : LiftBinary g) (ht : CubeExact g)
    (r s t : Int) (hp : RelPeriod g r s t) (hr : r%2=1) (hs : s%2=1) (ho : t%2=1) : False := by
  let f := layer g 0
  let f' := layer g (-1)
  have hex : SquareExact (fun x y => f x y+f' x y) := by
    intro x y
    have h1 := ht 0 x y
    unfold B sq layer at h1
    simp at h1
    unfold sq
    dsimp [f,f',layer]
    omega
  exact colored_odd f f' (fun x y => (hb x y 0).1) (fun x y => (hb x y (-1)).1)
    hex r s hr hs (B_odd_anti g r s t ht hp ho)

/-- Odd transverse relation coefficient forbids two perpendicular full
    partial-cover lines, even in distinct layers. -/
theorem odd_no_two_lines (g : Lift) (r s t : Int) (ht : CubeExact g)
    (hp : RelPeriod g r s t) (ho : t%2=1) (j l x0 y0 : Int)
    (hx : ∀ x, B g j x y0=1) (hy : ∀ y, B g l x0 y=1) : False := by
  have hX : ∀ x, B g 0 x y0=if j%2=0 then 1 else 0 := by
    intro x
    have h1 := hx x
    rw [B_alternates g ht j x y0] at h1
    by_cases hh : j%2=0 <;> simp [hh] at h1 ⊢ <;> omega
  have hY : ∀ y, B g 0 x0 y=if l%2=0 then 1 else 0 := by
    intro y
    have h1 := hy y
    rw [B_alternates g ht l x0 y] at h1
    by_cases hh : l%2=0 <;> simp [hh] at h1 ⊢ <;> omega
  have h1 := hX x0
  have h2 := hX (x0-r)
  have h3 := hY y0
  have h4 := hY (y0+s)
  have h5 := B_odd_anti g r s t ht hp ho (x0-r) y0
  rw [show x0-r+r=x0 by omega] at h5
  omega

#print axioms square_anchor_parity
#print axioms colored_odd
#print axioms cube_all_odd_impossible
#print axioms odd_no_two_lines

/-- Independent exact square layers, repeated by the primitive relation. -/
def witness (r s t : Int) (A : Int → Field) : Lift := fun x y j =>
  if j%2=0 then A (j%t) (x-(j/t)*r) (y-(j/t)*s) else 0

theorem witness_binary (r s t : Int) (A : Int → Field)
    (hb : ∀ j, Binary (A j)) : LiftBinary (witness r s t A) := by
  intro x y j
  unfold witness
  split
  · exact hb _ _ _
  · omega

theorem witness_rel (r s t : Int) (A : Int → Field) (ht : t≠0) (he : t%2=0) :
    RelPeriod (witness r s t A) r s t := by
  intro x y j
  have hq : (j+t)/t=j/t+1 := by
    have hd : t ∣ t := ⟨1,by omega⟩
    rw [Int.add_ediv_of_dvd_right hd, Int.ediv_self ht]
  have hx : x+r-((j/t)+1)*r=x-(j/t)*r := by rw [Int.add_mul]; omega
  have hy : y+s-((j/t)+1)*s=y-(j/t)*s := by rw [Int.add_mul]; omega
  have hj : (j+t)%2=j%2 := by omega
  unfold witness
  rw [hj,Int.add_emod_right,hq,hx,hy]

theorem witness_B (r s t : Int) (A : Int → Field) (hA : ∀ j, SquareExact (A j))
    (x y j : Int) : B (witness r s t A) j x y=if j%2=0 then 1 else 0 := by
  unfold B sq layer witness
  by_cases h : j%2=0
  · simp only [h,ite_true]
    have he := hA (j%t) (x-(j/t)*r) (y-(j/t)*s)
    unfold sq at he
    rw [show x-1-(j/t)*r=x-(j/t)*r-1 by omega,show y-1-(j/t)*s=y-(j/t)*s-1 by omega]
    exact he
  · simp [h]

theorem witness_exact (r s t : Int) (A : Int → Field) (hA : ∀ j, SquareExact (A j)) :
    CubeExact (witness r s t A) := by
  intro j x y
  rw [witness_B r s t A hA x y j,witness_B r s t A hA x y (j-1)]
  by_cases h : j%2=0
  · have hh : ¬ (j-1)%2=0 := by omega
    simp [h,hh]
  · have hh : (j-1)%2=0 := by omega
    simp [h,hh]

def rowBrick (a : Int → Int) : Field := fun x y =>
  if y%2=0 ∧ x%2=a (y/2) then 1 else 0

def colBrick (a : Int → Int) : Field := fun x y => rowBrick a y x

theorem row_binary (a : Int → Int) : Binary (rowBrick a) := by
  intro x y; unfold rowBrick; split <;> omega

theorem row_exact (a : Int → Int) (ha : ∀ i, a i=0∨a i=1) : SquareExact (rowBrick a) := by
  intro x y
  unfold sq rowBrick
  by_cases h : y%2=0
  · have hh : ¬ (y-1)%2=0 := by omega
    simp only [h,hh,true_and,false_and,ite_false,Int.add_zero]
    rcases ha (y/2) with h0|h1
    · rw [h0]; split <;> split <;> omega
    · rw [h1]; split <;> split <;> omega
  · have hh : (y-1)%2=0 := by omega
    simp only [h,hh,true_and,false_and,ite_false,Int.zero_add]
    rcases ha ((y-1)/2) with h0|h1
    · rw [h0]; split <;> split <;> omega
    · rw [h1]; split <;> split <;> omega

theorem col_binary (a : Int → Int) : Binary (colBrick a) := fun x y => row_binary a y x

theorem col_exact (a : Int → Int) (ha : ∀ i, a i=0∨a i=1) : SquareExact (colBrick a) := by
  intro x y
  exact (sq_swap (rowBrick a) x y).trans (row_exact a ha y x)

/-- A common period of a row brick with both coordinates even reads out a
    period of its phase; all phases need only be binary. -/
theorem row_period (a : Int → Int) (ha : ∀ i, a i=0∨a i=1) (p q : Int)
    (h : ∀ x y, rowBrick a (x+2*p) (y+2*q)=rowBrick a x y) :
    ∀ i, a (i+q)=a i := by
  intro i
  have hh := h (a i) (2*i)
  have h0 : (a i)%2=a i := by rcases ha i with h0|h1 <;> omega
  have h1 : (a i+2*p)%2=a i := by omega
  unfold rowBrick at hh
  simp only [show (2*i)%2=0 by omega,show (2*i+2*q)%2=0 by omega,
    show (2*i)/2=i by omega,show (2*i+2*q)/2=i+q by omega,h0,h1,true_and,ite_true] at hh
  split at hh <;> omega

/-- Two independent square phases in distinct even layers force the two
    components of every doubled in-plane period to be phase periods. -/
theorem two_layer_period (r s t : Int) (ht : 2<t) (A : Int → Field)
    (a b : Int → Int) (ha : ∀ i, a i=0∨a i=1) (hb : ∀ i, b i=0∨b i=1)
    (h0 : A 0=rowBrick a) (h2 : A 2=colBrick b) (p q : Int)
    (h : ∀ x y j, witness r s t A (x+2*p) (y+2*q) j=witness r s t A x y j) :
    (∀ i, a (i+q)=a i) ∧ (∀ i, b (i+p)=b i) := by
  have hq0 : (0:Int)/t=0 := by simp
  have hq2 : (2:Int)/t=0 := Int.ediv_eq_zero_of_lt (by omega) ht
  have hm2 : (2:Int)%t=2 := Int.emod_eq_of_lt (by omega) ht
  constructor
  · apply row_period a ha p q
    intro x y
    have hh := h x y 0
    simpa [witness,hq0,h0] using hh
  · apply row_period b hb q p
    intro x y
    have hh := h y x 2
    simpa [witness,hq2,hm2,h2,colBrick] using hh

#print axioms witness_binary
#print axioms witness_rel
#print axioms witness_exact
#print axioms row_exact
#print axioms col_exact
#print axioms two_layer_period
end Cube40
