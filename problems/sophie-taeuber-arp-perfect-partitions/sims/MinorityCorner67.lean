import Std

namespace MinorityCorner67

def delta {T : Type} [DecidableEq T] (a b x : T) : Int :=
  (if x = a then 1 else 0) - (if x = b then 1 else 0)

def samePair {T : Type} (a b c d : T) : Prop :=
  (a = c ∧ b = d) ∨ (a = d ∧ b = c)

theorem delta_left {T : Type} [DecidableEq T] {a b : T} (h : a ≠ b) :
    delta a b a = 1 := by simp [delta, h]

theorem delta_right {T : Type} [DecidableEq T] {a b : T} (h : a ≠ b) :
    delta a b b = -1 := by simp [delta, Ne.symm h]

theorem delta_nonzero {T : Type} [DecidableEq T] {a b x : T}
    (h : delta a b x ≠ 0) : x = a ∨ x = b := by
  by_cases ha : x = a
  · exact Or.inl ha
  by_cases hb : x = b
  · exact Or.inr hb
  simp [delta, ha, hb] at h

theorem delta_reversal {T : Type} [DecidableEq T] (a b x : T) :
    delta b a x = -delta a b x := by
  unfold delta
  omega

theorem samePair_sign {T : Type} [DecidableEq T] {a b c d : T}
    (h : samePair a b c d) :
    (∀ x, delta a b x = delta c d x) ∨
    (∀ x, delta a b x = -delta c d x) := by
  rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact Or.inl fun _ => rfl
  · exact Or.inr fun x => delta_reversal _ _ x

theorem pair_symm {T : Type} {a b c d : T} (h : samePair a b c d) :
    samePair c d a b := by
  rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact Or.inl ⟨rfl,rfl⟩
  · exact Or.inr ⟨rfl,rfl⟩

theorem samePair_of_support {T : Type} {a b c d : T} (hab : a ≠ b)
    (ha : a = c ∨ a = d) (hb : b = c ∨ b = d) :
    samePair a b c d := by
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
  · exact False.elim (hab rfl)
  · exact Or.inl ⟨rfl,rfl⟩
  · exact Or.inr ⟨rfl,rfl⟩
  · exact False.elim (hab rfl)

theorem delta_minors_force_pair {T : Type} [DecidableEq T] {a b c d : T}
    (hab : a ≠ b) (hcd : c ≠ d)
    (h : ∀ x y, delta a b x * delta c d y = delta a b y * delta c d x) :
    samePair a b c d := by
  have ha : delta c d a ≠ 0 := by
    intro hz
    have he := h a c
    rw [delta_left hab, delta_left hcd, hz] at he
    simp at he
  have hb : delta c d b ≠ 0 := by
    intro hz
    have he := h b c
    rw [delta_right hab, delta_left hcd, hz] at he
    simp at he
  exact samePair_of_support hab (delta_nonzero ha) (delta_nonzero hb)

theorem determinant_expand (a b c d e f g h : Int) :
    (a*e+b*f)*(c*g+d*h)-(a*g+b*h)*(c*e+d*f) =
      (a*d-b*c)*(e*h-f*g) := by
  grind

theorem rank_one_sum_two_axes {X Y : Type} [DecidableEq X] [DecidableEq Y]
    {a b c d s t : X} {e f g h u v : Y}
    (hab : a ≠ b) (hcd : c ≠ d) (hef : e ≠ f) (hgh : g ≠ h)
    (H : ∀ x y, delta a b x * delta e f y + delta c d x * delta g h y =
      delta s t x * delta u v y) :
    samePair a b c d ∨ samePair e f g h := by
  classical
  by_cases Hx : ∀ x x', delta a b x * delta c d x' = delta a b x' * delta c d x
  · exact Or.inl (delta_minors_force_pair hab hcd Hx)
  rcases Classical.not_forall.mp Hx with ⟨x,hx0⟩
  rcases Classical.not_forall.mp hx0 with ⟨x',hx⟩
  right
  apply delta_minors_force_pair hef hgh
  intro y y'
  have he := determinant_expand (delta a b x) (delta c d x)
    (delta a b x') (delta c d x') (delta e f y) (delta g h y)
    (delta e f y') (delta g h y')
  rw [H x y, H x' y', H x y', H x' y] at he
  have hz : (delta a b x * delta c d x' - delta c d x * delta a b x') *
      (delta e f y * delta g h y' - delta g h y * delta e f y') = 0 := by
    grind
  have hn : delta a b x * delta c d x' - delta c d x * delta a b x' ≠ 0 := by
    intro hh
    apply hx
    grind
  rcases Int.mul_eq_zero.mp hz with heq | heq
  · exact False.elim (hn heq)
  · grind

theorem common_x_matches_board {X Y : Type} [DecidableEq X] [DecidableEq Y]
    {a b c d s t : X} {e f g h u v : Y}
    (hst : s ≠ t) (huv : u ≠ v)
    (hx : samePair a b c d)
    (H : ∀ x y, delta a b x * delta e f y + delta c d x * delta g h y =
      delta s t x * delta u v y) : samePair a b s t ∧ samePair c d s t := by
  have hs : s = a ∨ s = b := by
    have he := H s u
    rw [delta_left hst, delta_left huv] at he
    apply Classical.byContradiction
    intro hn
    have hsa : s ≠ a := fun hh => hn (Or.inl hh)
    have hsb : s ≠ b := fun hh => hn (Or.inr hh)
    have hab0 : delta a b s = 0 := by simp [delta, hsa, hsb]
    have hcd0 : delta c d s = 0 := by
      rcases samePair_sign hx with heq | heq
      · have := heq s; omega
      · have := heq s; omega
    simp [hab0, hcd0] at he
  have ht : t = a ∨ t = b := by
    have he := H t u
    rw [delta_right hst, delta_left huv] at he
    apply Classical.byContradiction
    intro hn
    have hta : t ≠ a := fun hh => hn (Or.inl hh)
    have htb : t ≠ b := fun hh => hn (Or.inr hh)
    have hab0 : delta a b t = 0 := by simp [delta, hta, htb]
    have hcd0 : delta c d t = 0 := by
      rcases samePair_sign hx with heq | heq
      · have := heq t; omega
      · have := heq t; omega
    simp [hab0, hcd0] at he
  have hp := pair_symm (samePair_of_support hst hs ht)
  refine ⟨hp, ?_⟩
  rcases hx with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact hp
  · rcases hp with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact Or.inr ⟨rfl,rfl⟩
    · exact Or.inl ⟨rfl,rfl⟩

theorem singleton_axes {X Y : Type} [DecidableEq X] [DecidableEq Y]
    {a b s t : X} {e f u v : Y} (hst : s ≠ t) (huv : u ≠ v)
    (H : ∀ x y, delta a b x * delta e f y = delta s t x * delta u v y) :
    (a = s ∧ b = t ∧ e = u ∧ f = v) ∨
    (a = t ∧ b = s ∧ e = v ∧ f = u) := by
  have Hsu := H s u
  rw [delta_left hst,delta_left huv] at Hsu
  have Htu := H t u
  rw [delta_right hst,delta_left huv] at Htu
  have Hsv := H s v
  rw [delta_left hst,delta_right huv] at Hsv
  have hs : s = a ∨ s = b := delta_nonzero (by intro hz; simp [hz] at Hsu)
  have ht : t = a ∨ t = b := delta_nonzero (by intro hz; simp [hz] at Htu)
  have hu : u = e ∨ u = f := delta_nonzero (by intro hz; simp [hz] at Hsu)
  have hv : v = e ∨ v = f := delta_nonzero (by intro hz; simp [hz] at Hsv)
  have hX := pair_symm (samePair_of_support hst hs ht)
  have hY := pair_symm (samePair_of_support huv hu hv)
  rcases hX with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> rcases hY with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact Or.inl ⟨rfl,rfl,rfl,rfl⟩
  · rw [delta_left hst,delta_right (Ne.symm huv)] at Hsu
    simp at Hsu
  · rw [delta_right (Ne.symm hst),delta_left huv] at Hsu
    simp at Hsu
  · exact Or.inr ⟨rfl,rfl,rfl,rfl⟩


theorem delta_add {T : Type} [DecidableEq T] (a b c x : T) :
    delta a b x + delta b c x = delta a c x := by
  unfold delta
  omega

theorem common_y_matches_board {X Y : Type} [DecidableEq X] [DecidableEq Y]
    {a b c d s t : X} {e f g h u v : Y}
    (hst : s ≠ t) (huv : u ≠ v)
    (hy : samePair e f g h)
    (H : ∀ x y, delta a b x * delta e f y + delta c d x * delta g h y =
      delta s t x * delta u v y) : samePair e f u v ∧ samePair g h u v := by
  apply common_x_matches_board huv hst hy (e:=a) (f:=b) (g:=c) (h:=d)
  intro y x
  simpa only [Int.mul_comm] using H x y

theorem two_axes_exclusive {X Y : Type} [DecidableEq X] [DecidableEq Y]
    {a b c d s t : X} {e f g h u v : Y}
    (hst : s ≠ t) (huv : u ≠ v)
    (H : ∀ x y, delta a b x * delta e f y + delta c d x * delta g h y =
      delta s t x * delta u v y) : ¬(samePair a b c d ∧ samePair e f g h) := by
  rintro ⟨hx,hy⟩
  obtain ⟨hx1,hx2⟩ := common_x_matches_board hst huv hx H
  obtain ⟨hy1,hy2⟩ := common_y_matches_board hst huv hy H
  have he := H s u
  rw [delta_left hst, delta_left huv] at he
  rcases samePair_sign hx1 with h1 | h1 <;>
    rcases samePair_sign hx2 with h2 | h2 <;>
    rcases samePair_sign hy1 with h3 | h3 <;>
    rcases samePair_sign hy2 with h4 | h4 <;>
    rw [h1 s,h2 s,h3 u,h4 u,delta_left hst,delta_left huv] at he <;>
    omega

theorem residue_sum_squares (m w h e U V : Int)
    (hw : w*w - 2*e = m*U) (hp : w*h-e=m*V)
    (X Y : Int) (bez : m*X+e*Y=1) : m ∣ 2*(w*w+h*h)-5*e := by
  have H : e*(2*h*h-e)=m*(V*(w*h+e)-U*h*h) := by grind
  have H' : 2*h*h-e=m*(X*(2*h*h-e)+Y*(V*(w*h+e)-U*h*h)) := by grind
  exact ⟨2*U+X*(2*h*h-e)+Y*(V*(w*h+e)-U*h*h), by grind⟩

theorem eliminate_two (r A n e w h ell : Int)
    (hp : w*h=A+e) (ha : n*n=r*A+2*e)
    (hs : 2*(w*w+h*h)-5*e=ell*A) :
    2*r*(w-h)*(w-h)-(ell-4)*n*n=e*(r-2*(ell-4)) := by grind

end MinorityCorner67

#print axioms MinorityCorner67.delta_minors_force_pair
#print axioms MinorityCorner67.rank_one_sum_two_axes
#print axioms MinorityCorner67.common_x_matches_board
#print axioms MinorityCorner67.singleton_axes

#print axioms MinorityCorner67.delta_add
#print axioms MinorityCorner67.two_axes_exclusive
#print axioms MinorityCorner67.residue_sum_squares
#print axioms MinorityCorner67.eliminate_two
