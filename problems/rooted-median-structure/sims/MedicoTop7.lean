import Std

namespace MedicoTop7
abbrev Bits (n : Nat) := Fin n → Bool
abbrev Family (n : Nat) := Bits n → Prop
variable {n : Nat}

def zero : Bits n := fun _ => false
def incl (x y : Bits n) : Prop := ∀ i, x i = true → y i = true
def flip (x : Bits n) (i : Fin n) : Bits n := fun j => if j = i then !x j else x j
def shift (a x : Bits n) : Bits n := fun i => Bool.xor (a i) (x i)
def weightList (s : List (Fin n)) (x : Bits n) : Nat :=
  match s with
  | [] => 0
  | i :: t => (if x i then 1 else 0) + weightList t x
def wt (x : Bits n) : Nat := weightList (List.finRange n) x

def FirstStep (F : Family n) : Prop := ∀ x y, F x → F y → x ≠ y → ∃ i, x i ≠ y i ∧ F (flip x i)
def Boundary (F : Family n) (i : Fin n) (b : Bool) : Family n :=
  fun x => F x ∧ x i = b ∧ F (flip x i)
def AM (F : Family n) : Prop := FirstStep F ∧ ∀ i b, FirstStep (Boundary F i b)
def PairViable (F : Family n) : Prop := ∀ i j : Fin n, ∃ x, F x ∧ x i = false ∧ x j = false
-- The three free coordinates are distinct. Their order can be chosen so that
-- the first two bits of a forbidden missing corner are zero.
def NoBad (F : Family n) : Prop := ∀ z i j k, i ≠ j → i ≠ k → j ≠ k →
  z i = false → z j = false →
  F (flip z i) → F (flip z j) → F (flip z k) →
  F (flip (flip z i) j) → F (flip (flip z i) k) →
  F (flip (flip z j) k) → F (flip (flip (flip z i) j) k) → F z

def Layer (F : Family n) (i : Fin n) (b : Bool) : Family n := fun x => F x ∧ x i = b
def Between (x y z : Bits n) : Prop := ∀ i, x i = y i → z i = x i
def Convex (P Q : Family n) : Prop := ∀ x y z, Q x → Q y → P z → Between x y z → Q z
def MiddleFill (P Q : Family n) : Prop := ∀ z i j, i ≠ j → z i ≠ z j → P z →
  Q (flip z i) → Q (flip z j) → Q (flip (flip z i) j) → Q z
def SquareFill (P Q : Family n) : Prop := ∀ z i j, i ≠ j → P z →
  Q (flip z i) → Q (flip z j) → Q (flip (flip z i) j) → Q z

theorem incl_refl (x : Bits n) : incl x x := fun _ h => h
theorem incl_trans {x y z : Bits n} (h : incl x y) (k : incl y z) : incl x z := fun i hi => k i (h i hi)
theorem incl_false {x y : Bits n} (h : incl x y) {i : Fin n} (hi : y i = false) : x i = false := by
  cases e : x i <;> simp_all [incl]
theorem flip_at (x : Bits n) (i : Fin n) : flip x i i = !x i := by simp [flip]
theorem flip_other (x : Bits n) {i j : Fin n} (h : j ≠ i) : flip x i j = x j := by simp [flip,h]
theorem flip_twice (x : Bits n) (i : Fin n) : flip (flip x i) i = x := by
  funext j; by_cases h : j=i <;> simp [flip,h]
theorem flip_comm (x : Bits n) (i j : Fin n) : flip (flip x i) j = flip (flip x j) i := by
  funext k; by_cases h : k=i <;> by_cases q : k=j <;> simp_all [flip]
theorem flip_ne (x : Bits n) (i : Fin n) : flip x i ≠ x := by
  intro h; have h' := congrFun h i; cases e : x i <;> simp_all [flip]
theorem up_bits {x y : Bits n} (h : incl x y) {i : Fin n} (hi : x i ≠ y i) : x i = false ∧ y i = true := by
  have t := h i; cases e : x i <;> cases f : y i <;> simp_all
theorem up_step {x y : Bits n} (h : incl x y) {i : Fin n} (hi : x i ≠ y i) :
    incl x (flip x i) ∧ incl (flip x i) y := by
  obtain ⟨e,f⟩ := up_bits h hi
  constructor <;> intro j hj <;> by_cases q : j=i
  · subst j; simp [flip,e]
  · simpa [flip,q] using hj
  · subst j; exact f
  · apply h j; simpa [flip,q] using hj
theorem down_step {x : Bits n} {i : Fin n} (hi : x i = true) : incl (flip x i) x := by
  intro j hj; by_cases q : j=i
  · subst j; exact hi
  · simpa [flip,q] using hj

theorem weightList_le (s : List (Fin n)) {x y : Bits n} (h : incl x y) : weightList s x ≤ weightList s y := by
  induction s with
  | nil => simp [weightList]
  | cons i t ih =>
    have e := h i; cases hx : x i <;> cases hy : y i <;> simp_all [weightList] <;> omega

theorem weightList_lt (s : List (Fin n)) {x y : Bits n} (h : incl x y) {i : Fin n}
    (hi : i ∈ s) (hx : x i = false) (hy : y i = true) : weightList s x < weightList s y := by
  induction s with
  | nil => simp at hi
  | cons j t ih =>
    by_cases q : j=i
    · subst j; have e := weightList_le t h; simp [weightList,hx,hy]; omega
    · have hmem : i ∈ t := by simpa [List.mem_cons,Ne.symm q] using hi
      have e := ih hmem; have f := h j
      cases h1 : x j <;> cases h2 : y j <;> simp_all [weightList] <;> omega

theorem wt_le {x y : Bits n} (h : incl x y) : wt x ≤ wt y := weightList_le _ h
theorem wt_lt {x y : Bits n} (h : incl x y) (hne : x ≠ y) : wt x < wt y := by
  classical
  have e : ∃ i, x i ≠ y i := by
    by_cases h0 : ∃ i, x i ≠ y i
    · exact h0
    · exfalso; apply hne; funext i; by_cases e : x i = y i
      · exact e
      · exact False.elim (h0 ⟨i,e⟩)
  obtain ⟨i,hi⟩ := e
  obtain ⟨hx,hy⟩ := up_bits h hi
  exact weightList_lt _ h (List.mem_finRange i) hx hy

theorem shift_invol (a x : Bits n) : shift a (shift a x) = x := by
  funext i; cases h : a i <;> cases q : x i <;> simp [shift,h,q]
theorem shift_self (a : Bits n) : shift a a = zero := by
  funext i; cases h : a i <;> simp [shift,zero,h]
theorem shift_flip (a x : Bits n) (i : Fin n) : shift a (flip x i) = flip (shift a x) i := by
  funext j; by_cases h : j=i
  · subst j; cases e : a i <;> cases f : x i <;> simp [shift,flip,e,f]
  · simp [shift,flip,h]
theorem shift_eq_at (a x y : Bits n) (i : Fin n) : shift a x i = shift a y i ↔ x i = y i := by
  cases h : a i <;> cases q : x i <;> cases r : y i <;> simp [shift,h,q,r]
theorem shift_inj (a : Bits n) {x y : Bits n} (h : shift a x = shift a y) : x = y := by
  have e := congrArg (shift a) h; simpa only [shift_invol] using e

theorem relwt_decreases {x y : Bits n} {i : Fin n} (h : x i ≠ y i) :
    wt (shift y (flip x i)) < wt (shift y x) := by
  have e : shift y x i = true := by cases a : x i <;> cases b : y i <;> simp_all [shift]
  rw [shift_flip]
  exact wt_lt (down_step e) (flip_ne _ _)

-- Reach a boundary along a monotone path from x to y.
theorem monotone_cross (P : Family n) (hs : FirstStep P) (i : Fin n)
    (x y : Bits n) (hx : P x) (hy : P y) (hxy : incl x y)
    (xi : x i = false) (yi : y i = true) :
    ∃ w, Boundary P i false w ∧ incl x w ∧ incl w y := by
  generalize hd : wt y - wt x = d
  induction d using Nat.strongRecOn generalizing x with
  | ind d ih =>
    have hne : x ≠ y := by intro e; subst y; simp_all
    obtain ⟨j,hj,hnext⟩ := hs x y hx hy hne
    obtain ⟨hxp,hpy⟩ := up_step hxy hj
    by_cases q : j=i
    · subst j; exact ⟨x,⟨hx,xi,hnext⟩,incl_refl _,hxy⟩
    · have hpi : flip x j i = false := by simpa [flip,Ne.symm q] using xi
      have hlt : wt y - wt (flip x j) < d := by
        have a := wt_lt hxp (Ne.symm (flip_ne x j)); have b := wt_le hpy
        omega
      obtain ⟨w,hw,hpw,hwy⟩ := ih _ hlt (flip x j) hnext hpy hpi rfl
      exact ⟨w,hw,incl_trans hxp hpw,hwy⟩

-- Lift a monotone boundary path, using the known mates on its other side.
theorem boundary_bridge (P Q : Family n) (hs : FirstStep (Boundary P i false))
    (mf : MiddleFill P Q) (x w : Bits n) (hx : Boundary P i false x)
    (hw : Boundary P i false w) (hqw : incl x w) (hqx : Q x)
    (mates : ∀ p, Boundary P i false p → incl x p → incl p w → Q (flip p i)) : Q w := by
  generalize hd : wt w - wt x = d
  induction d using Nat.strongRecOn generalizing x with
  | ind d ih =>
    by_cases e : x=w
    · simpa [e] using hqx
    obtain ⟨j,hj,hp⟩ := hs x w hx hw e
    obtain ⟨hxp,hpw⟩ := up_step hqw hj
    obtain ⟨xj,wj⟩ := up_bits hqw hj
    have ji : j ≠ i := by intro q; subst j; simp_all [Boundary]
    have p0 := hp.2.1
    have p1 : flip x j j = true := by simp [flip,xj]
    have hneq : flip x j i ≠ flip x j j := by rw [p0,p1]; decide
    have qm := mates x hx (incl_refl _) hqw
    have qmp := mates (flip x j) hp hxp hpw
    have hqp : Q (flip x j) := by
      apply mf (flip x j) i j (Ne.symm ji) hneq hp.1 qmp
      · simpa only [flip_twice] using hqx
      · rw [flip_comm (flip x j) i j,flip_twice]; exact qm
    have hlt : wt w - wt (flip x j) < d := by
      have a := wt_lt hxp (Ne.symm (flip_ne x j)); have b := wt_le hpw
      omega
    exact ih _ hlt (flip x j) hp hpw hqp (fun p hb hpp hww => mates p hb (incl_trans hxp hpp) hww) rfl

-- A local middle-square condition is sufficient for order convexity in AM.
theorem middle_convex (P Q : Family n) (ha : AM P) (hq : FirstStep Q)
    (sub : ∀ x, Q x → P x) (mf : MiddleFill P Q) (x y : Bits n)
    (hx : Q x) (hy : Q y) (hxy : incl x y) : ∀ z, P z → incl x z → incl z y → Q z := by
  generalize hd : wt y - wt x = d
  induction d using Nat.strongRecOn generalizing x y with
  | ind d ih =>
    intro z hz hxz hzy
    by_cases e : x=y
    · subst y
      have ez : z=x := by
        funext i; have a := hxz i; have b := hzy i; cases h1 : x i <;> cases h2 : z i <;> simp_all
      simpa [ez] using hx
    obtain ⟨i,hi,hp⟩ := hq x y hx hy e
    obtain ⟨hxp,hpy⟩ := up_step hxy hi
    obtain ⟨xi,yi⟩ := up_bits hxy hi
    have hlt : wt y - wt (flip x i) < d := by
      have a := wt_lt hxp (Ne.symm (flip_ne x i)); have b := wt_le hpy
      omega
    cases zi : z i
    · obtain ⟨w,hw,hzw,hwy⟩ := monotone_cross P ha.1 i z y hz (sub y hy) hzy zi yi
      have hxw := incl_trans hxz hzw
      have hb : Boundary P i false x := ⟨sub x hx,xi,sub _ hp⟩
      have mates : ∀ p, Boundary P i false p → incl x p → incl p w → Q (flip p i) := by
        intro p hb' hxp' hpw
        have hp' : incl (flip x i) (flip p i) := by
          intro j hj; by_cases q : j=i
          · subst j; simp [flip,hb'.2.1]
          · simp [flip,q] at hj ⊢; exact hxp' j hj
        have hpy' : incl (flip p i) y := by
          intro j hj; by_cases q : j=i
          · subst j; exact yi
          · simp [flip,q] at hj; exact hwy j (hpw j hj)
        exact ih _ hlt (flip x i) y hp hy hpy rfl _ hb'.2.2 hp' hpy'
      have hqw := boundary_bridge P Q (ha.2 i false) mf x w hb hw hxw hx mates
      have hwylt : wt w < wt y := by
        apply wt_lt hwy; intro ee; have h := hw.2.1; simp_all
      have hlt' : wt w - wt x < d := by have a := wt_le hxw; omega
      exact ih _ hlt' x w hx hqw hxw rfl z hz hxz hzw
    · have hpz : incl (flip x i) z := by
        intro j hj; by_cases q : j=i
        · subst j; exact zi
        · simp [flip,q] at hj; exact hxz j hj
      exact ih _ hlt (flip x i) y hp hy hpy rfl z hz hpz hzy


def shifted (a : Bits n) (F : Family n) : Family n := fun x => F (shift a x)
theorem shifted_step (a : Bits n) (F : Family n) (h : FirstStep F) : FirstStep (shifted a F) := by
  intro x y hx hy hn
  have hne : shift a x ≠ shift a y := fun e => hn (shift_inj a e)
  obtain ⟨i,hi,hf⟩ := h _ _ hx hy hne
  exact ⟨i,fun e => hi ((shift_eq_at a x y i).2 e),by simpa only [shifted,shift_flip] using hf⟩
theorem shifted_am (a : Bits n) (F : Family n) (h : AM F) : AM (shifted a F) := by
  refine ⟨shifted_step a F h.1,?_⟩
  intro i b x y hx hy hn
  let c := Bool.xor (a i) b
  have hx' : Boundary F i c (shift a x) := by
    refine ⟨hx.1,?_,?_⟩
    · simp [c,shift,hx.2.1]
    · rw [← shift_flip]; exact hx.2.2
  have hy' : Boundary F i c (shift a y) := by
    refine ⟨hy.1,?_,?_⟩
    · simp [c,shift,hy.2.1]
    · rw [← shift_flip]; exact hy.2.2
  obtain ⟨j,hj,hp⟩ := h.2 i c _ _ hx' hy' (fun e => hn (shift_inj a e))
  refine ⟨j,fun e => hj ((shift_eq_at a x y j).2 e),?_,?_,?_⟩
  · change F (shift a (flip x j)); rw [shift_flip]; exact hp.1
  · have ee := hp.2.1.trans hx'.2.1.symm
    rw [← shift_flip] at ee
    exact ((shift_eq_at a (flip x j) x i).1 ee).trans hx.2.1
  · change F (shift a (flip (flip x j) i))
    rw [shift_flip,shift_flip]; exact hp.2.2

theorem shifted_square (a : Bits n) (P Q : Family n) (h : SquareFill P Q) :
    SquareFill (shifted a P) (shifted a Q) := by
  intro z i j hij hp h1 h2 h3
  change Q (shift a z)
  apply h _ i j hij hp
  · rw [← shift_flip]; exact h1
  · rw [← shift_flip]; exact h2
  · rw [← shift_flip,← shift_flip]; exact h3

-- Full square filling forces metric convexity in every almost-median family.
theorem square_convex (P Q : Family n) (ha : AM P) (hq : FirstStep Q)
    (sub : ∀ x, Q x → P x) (sf : SquareFill P Q) : Convex P Q := by
  intro x y z hx hy hz hb
  let P' := shifted x P
  let Q' := shifted x Q
  have a : AM P' := shifted_am x P ha
  have b : FirstStep Q' := shifted_step x Q hq
  have c : ∀ u, Q' u → P' u := fun u h => sub _ h
  have d : MiddleFill P' Q' := fun u i j hij _ => shifted_square x P Q sf u i j hij
  have h1 : Q' (shift x x) := by change Q (shift x (shift x x)); simpa only [shift_invol] using hx
  have h2 : Q' (shift x y) := by change Q (shift x (shift x y)); simpa only [shift_invol] using hy
  have h3 : P' (shift x z) := by change P (shift x (shift x z)); simpa only [shift_invol] using hz
  have h4 : incl (shift x x) (shift x z) := by rw [shift_self]; intro i h; simp [zero] at h
  have h5 : incl (shift x z) (shift x y) := by
    intro i hi
    cases e : x i <;> cases f : y i <;> cases g : z i <;> simp_all [shift,Between]
  have h6 : incl (shift x x) (shift x y) := incl_trans h4 h5
  have h7 := middle_convex P' Q' a b c d _ _ h1 h2 h6 _ h3 h4 h5
  change Q (shift x (shift x z)) at h7
  simpa only [shift_invol] using h7

theorem layer_am (F : Family n) (h : AM F) (i : Fin n) (b : Bool) : AM (Layer F i b) := by
  constructor
  · intro x y hx hy hn
    obtain ⟨j,hj,hp⟩ := h.1 x y hx.1 hy.1 hn
    have ji : j ≠ i := by intro e; subst j; exact hj (hx.2.trans hy.2.symm)
    exact ⟨j,hj,hp,by simpa [flip,Ne.symm ji] using hx.2⟩
  · intro j c x y hx hy hn
    have hx' : Boundary F j c x := ⟨hx.1.1,hx.2.1,hx.2.2.1⟩
    have hy' : Boundary F j c y := ⟨hy.1.1,hy.2.1,hy.2.2.1⟩
    obtain ⟨k,hk,hp⟩ := h.2 j c x y hx' hy' hn
    have ki : k ≠ i := by intro e; subst k; exact hk (hx.1.2.trans hy.1.2.symm)
    have hpi : flip x k i = b := by simpa [flip,Ne.symm ki] using hx.1.2
    have hmi : flip (flip x k) j i = b := by
      by_cases ji : j=i
      · subst j; have hh := hx.2.2.2; simp [flip,hx.1.2] at hh
      · simpa [flip,Ne.symm ji] using hpi
    exact ⟨k,hk,⟨hp.1,hpi⟩,hp.2.1,hp.2.2,hmi⟩

theorem layer_nobad (F : Family n) (h : NoBad F) (a : Fin n) (b : Bool) : NoBad (Layer F a b) := by
  intro z i j k hij hik hjk hi hj h1 h2 h3 h4 h5 h6 h7
  refine ⟨h z i j k hij hik hjk hi hj h1.1 h2.1 h3.1 h4.1 h5.1 h6.1 h7.1,?_⟩
  by_cases e : a=i
  · subst a; simpa [flip,hij] using h2.2
  · simpa [flip,e] using h1.2

-- A missing lower mate below an upper square is forbidden if either of
-- the square's free coordinates is zero at the missing corner.
theorem mate_fill (F : Family n) (nb : NoBad F) (a : Fin n)
    (z : Bits n) (i j : Fin n) (hij : i ≠ j) (hz : Layer F a true z)
    (zi : z i = false) (h1 : Boundary F a true (flip z i))
    (h2 : Boundary F a true (flip z j)) (h3 : Boundary F a true (flip (flip z i) j)) :
    Boundary F a true z := by
  have ai : a ≠ i := by intro e; subst i; have hh := h1.2.1; simp [flip,hz.2] at hh
  have aj : a ≠ j := by intro e; subst j; have hh := h2.2.1; simp [flip,hz.2] at hh
  refine ⟨hz.1,hz.2,?_⟩
  apply nb (flip z a) a i j ai aj hij
  · simp [flip,hz.2]
  · simpa [flip,Ne.symm ai] using zi
  · simpa only [flip_twice] using hz.1
  · rw [flip_comm]; exact h1.2.2
  · rw [flip_comm]; exact h2.2.2
  · rw [flip_twice]; exact h1.1
  · rw [flip_twice]; exact h2.1
  · rw [flip_comm z a i,flip_comm (flip z i) a j]; exact h3.2.2
  · rw [flip_twice]; exact h3.1

theorem upper_middle (F : Family n) (nb : NoBad F) (a : Fin n) :
    MiddleFill (Layer F a true) (Boundary F a true) := by
  intro z i j hij hneq hz h1 h2 h3
  cases e : z i
  · exact mate_fill F nb a z i j hij hz e h1 h2 h3
  · have f : z j = false := by cases q : z j <;> simp_all
    exact mate_fill F nb a z j i (Ne.symm hij) hz f h2 h1 (by rwa [flip_comm])

theorem upper_square (F : Family n) (h : AM F) (nb : NoBad F) (v : Bits n)
    (hv : F v) (top : ∀ x, F x → incl x v) (a : Fin n)
    (ha : v a = true) (hva : F (flip v a)) : SquareFill (Layer F a true) (Boundary F a true) := by
  let P := Layer F a true
  let Q := Boundary F a true
  have up : ∀ x z, Q x → P z → incl x z → Q z := by
    intro x z hx hz hle
    exact middle_convex P Q (layer_am F h a true) (h.2 a true) (fun u hu => ⟨hu.1,hu.2.1⟩)
      (upper_middle F nb a) x v hx ⟨hv,ha,hva⟩ (top x hx.1) z hz hle (top z hz.1)
  intro z i j hij hz h1 h2 h3
  cases e : z i
  · exact mate_fill F nb a z i j hij hz e h1 h2 h3
  · exact up (flip z i) z h1 hz (down_step e)

-- Crossing from an upper to a lower vertex, using only first steps.
theorem cross_down (F : Family n) (hs : FirstStep F) (i : Fin n)
    (x y : Bits n) (hx : F x) (hy : F y) (xi : x i = true) (yi : y i = false) :
    ∃ w, Boundary F i true w := by
  generalize hd : wt (shift y x) = d
  induction d using Nat.strongRecOn generalizing x with
  | ind d ih =>
    have hne : x ≠ y := by intro e; subst y; simp_all
    obtain ⟨j,hj,hp⟩ := hs x y hx hy hne
    by_cases q : j=i
    · subst j; exact ⟨x,hx,xi,hp⟩
    · have hp' : flip x j i = true := by simpa [flip,Ne.symm q] using xi
      have hl := relwt_decreases hj
      rw [hd] at hl
      exact ih _ hl (flip x j) hp hp' rfl

-- A convex subfamily with all the ambient coordinate values is the whole family.
theorem convex_full (P Q : Family n) (hs : FirstStep P) (cv : Convex P Q)
    (sub : ∀ x, Q x → P x) (coverage : ∀ y, P y → ∀ i, ∃ z, Q z ∧ z i = y i)
    (x y : Bits n) (hx : Q x) (hy : P y) : Q y := by
  generalize hd : wt (shift y x) = d
  induction d using Nat.strongRecOn generalizing x with
  | ind d ih =>
    by_cases e : x=y
    · simpa [e] using hx
    obtain ⟨i,hi,hp⟩ := hs x y (sub _ hx) hy e
    obtain ⟨z,hz,hzi⟩ := coverage y hy i
    have hb : Between x z (flip x i) := by
      intro j hj
      by_cases q : j=i
      · subst j; exact False.elim (hi (hj.trans hzi))
      · simp [flip,q]
    have hq := cv x z (flip x i) hx hz hp hb
    have hl := relwt_decreases hi
    rw [hd] at hl
    exact ih _ hl (flip x i) hq rfl

-- Every vertex in the upper layer can delete this coordinate.
theorem delete_direction (F : Family n) (h : AM F) (nb : NoBad F) (pv : PairViable F)
    (v : Bits n) (hv : F v) (top : ∀ x, F x → incl x v) (i : Fin n)
    (vi : v i = true) (hvi : F (flip v i)) : ∀ x, F x → x i = true → F (flip x i) := by
  let P := Layer F i true
  let Q := Boundary F i true
  have ha := layer_am F h i true
  have sub : ∀ x, Q x → P x := fun x hx => ⟨hx.1,hx.2.1⟩
  have cv := square_convex P Q ha (h.2 i true) sub (upper_square F h nb v hv top i vi hvi)
  have cov : ∀ y, P y → ∀ j, ∃ z, Q z ∧ z j = y j := by
    intro y hy j
    by_cases e : v j = y j
    · exact ⟨v,⟨hv,vi,hvi⟩,e⟩
    · have yj : y j = false := (up_bits (top y hy.1) (Ne.symm e)).1
      obtain ⟨t,ht,ti,tj⟩ := pv i j
      obtain ⟨z,hz⟩ := cross_down (Layer F j false) (layer_am F h j false).1 i y t ⟨hy.1,yj⟩ ⟨ht,tj⟩ hy.2 ti
      exact ⟨z,⟨hz.1.1,hz.2.1,hz.2.2.1⟩,hz.1.2.trans yj.symm⟩
  intro x hx xi
  exact (convex_full P Q ha.1 cv sub cov v x ⟨hv,vi,hvi⟩ ⟨hx,xi⟩).2.2

theorem layer_viable (F : Family n) (pv : PairViable F) (i : Fin n)
    (del : ∀ x, F x → x i = true → F (flip x i)) : PairViable (Layer F i false) := by
  intro a b
  obtain ⟨x,hx,ha,hb⟩ := pv a b
  cases e : x i
  · exact ⟨x,⟨hx,e⟩,ha,hb⟩
  · have ai : a ≠ i := by intro t; subst a; simp_all
    have bi : b ≠ i := by intro t; subst b; simp_all
    exact ⟨flip x i,⟨del x hx e,by simp [flip,e]⟩,by simpa [flip,ai] using ha,by simpa [flip,bi] using hb⟩

-- No prior medico vertex is assumed. The ambient greatest support is actual.
theorem top_pair_puncture_present (F : Family n) (h : AM F) (nb : NoBad F) (pv : PairViable F)
    (v : Bits n) (hv : F v) (top : ∀ x, F x → incl x v) : F zero := by
  generalize hd : wt v = d
  induction d using Nat.strongRecOn generalizing F v with
  | ind d ih =>
    by_cases e : v=zero
    · simpa [e] using hv
    have ex : ∃ i, v i = true := by
      classical
      by_cases ee : ∃ i, v i = true
      · exact ee
      · exfalso; apply e; funext i; cases q : v i
        · rfl
        · exact False.elim (ee ⟨i,q⟩)
    obtain ⟨i,vi⟩ := ex
    obtain ⟨y,hy,yi,_⟩ := pv i i
    have hne : v ≠ y := by intro eq; subst y; simp_all
    obtain ⟨j,hj,hvj⟩ := h.1 v y hv hy hne
    have vj := (up_bits (top y hy) (Ne.symm hj)).2
    have del := delete_direction F h nb pv v hv top j vj hvj
    have hlt : wt (flip v j) < d := by rw [← hd]; exact wt_lt (down_step vj) (flip_ne _ _)
    have nt : ∀ x, Layer F j false x → incl x (flip v j) := by
      intro x hx k hk
      by_cases q : k=j
      · subst k; simp_all [Layer]
      · simpa [flip,q] using top x hx.1 k hk
    have res := ih _ hlt (Layer F j false) (layer_am F h j false) (layer_nobad F nb j false)
      (layer_viable F pv j del) (flip v j) ⟨hvj,by simp [flip,vj]⟩ nt rfl
    exact res.1

#print axioms middle_convex
#print axioms square_convex
#print axioms delete_direction
#print axioms top_pair_puncture_present
end MedicoTop7
