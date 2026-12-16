import Std

/-! Independent logical core for the Cantorval classification. The ordered
line is Rat; hypotheses are the exact interval/reflection properties used in
the real proof. No claims of a formalization of real compactness or infinite
Cantor sets.  The parameters q and h are separate: only linear inequalities
are used in the pointwise argument. -/
namespace CantorvalWindow56

def Center (A : Rat → Prop) (a : Rat) : Prop :=
  0 ≤ a ∧ ∀ x, A x → A (x-a) ∨ A (x+a)

def Prefix (A : Rat → Prop) (d : Rat) : Prop :=
  ∀ x, 0 ≤ x → x ≤ d → A x → A (d-x)

def Admissible (A : Rat → Prop) (m : Rat) : Prop :=
  ∀ u, 0 ≤ u → u ≤ m → A u ∨ A (m-u)

def Window (A : Rat → Prop) (q a : Rat) : Prop :=
  ∀ x, q ≤ x → x ≤ 1-q → A (x-a) ∨ A (x+a)

structure Geometry (A : Rat → Prop) (q h : Rat) : Prop where
  hp : 0 < h
  qh : 3*h < q
  short : q+h < 1/2
  bounded : ∀ x, A x → 0 ≤ x ∧ x ≤ 1
  central : ∀ x, q ≤ x → x ≤ 1-q → A x
  symmetric : ∀ x, A (1-x) ↔ A x
  gap : ∀ x, h < x → x < q-h → ¬ A x
  second : ∀ x, q-h ≤ x → x ≤ q → (A x ↔ A (q-x))
  zero : A 0
  midpoint : A (h/2)
  tinyGap : ∀ t, 0 < t → t ≤ h → ∃ s, 0 < s ∧ s < t ∧ ¬ A s

/-- The gap immediately preceding the second block excludes every positive
fundamental distance below p=q-h. -/
theorem lower_bound (A : Rat → Prop) (q h a : Rat) (G : Geometry A q h)
    (ha : h/2 < a) (hc : Center A a) : q-h ≤ a := by
  apply Classical.byContradiction
  intro hn
  have hlt : a < q-h := by grind
  have hh := G.hp
  by_cases hs : a ≤ h
  · have H := hc.2 (h/2) G.midpoint
    rcases H with hm | hp
    · have hneg := (G.bounded _ hm).1
      grind
    · exact G.gap _ (by grind) (by have := G.qh; grind) hp
  · have H := hc.2 0 G.zero
    rcases H with hm | hp
    · have hneg := (G.bounded _ hm).1
      grind
    · have he : (0:Rat)+a = a := by grind
      rw [he] at hp
      exact G.gap _ (by grind) hlt hp

/-- Upper bound on every center distance, using the fixed midpoint. -/
theorem half_bound (A : Rat → Prop) (q h a : Rat) (G : Geometry A q h)
    (hc : Center A a) : a ≤ 1/2 := by
  have hmid := G.central (1/2) (by have := G.short; have := G.hp; grind)
    (by have := G.short; have := G.hp; grind)
  rcases hc.2 (1/2) hmid with hm | hp
  · have := (G.bounded _ hm).1
    grind
  · have := (G.bounded _ hp).2
    grind

/-- The reflected gap is available even when q-h exceeds half the central
interval. This is the new large-band exclusion, without q<=q0. -/
theorem upper_bound (A : Rat → Prop) (q h a : Rat) (G : Geometry A q h)
    (hc : Center A a) : a ≤ 1/2-(q-h) := by
  have ha := half_bound A q h a G hc
  have hq := G.qh
  have hh := G.hp
  have hshort := G.short
  apply Classical.byContradiction
  intro hn
  have hu : 1/2-a < q-h := by grind
  have hmid := G.central (1/2) (by grind) (by grind)
  have hl : A (1/2-a) := by
    rcases hc.2 (1/2) hmid with hm | hp
    · exact hm
    · have hs := (G.symmetric (1/2+a)).2 hp
      have he : 1-(1/2+a) = 1/2-a := by grind
      rwa [he] at hs
  have hh' : 1/2-a ≤ h := by
    apply Classical.byContradiction
    intro hc'
    exact G.gap _ (by grind) hu hl
  let L : Rat := 1-(q-h)-a
  let R : Rat := 1-h-a
  have hLR : L < R := by dsimp [L,R]; grind
  have hLa : L < a := by dsimp [L]; grind
  have hqR : q < R := by dsimp [R]; grind
  have hqa : q < a := by grind
  have hex : ∃ x : Rat, q < x ∧ L < x ∧ x < R ∧ x < a := by
    by_cases h1 : q ≤ L
    · by_cases h2 : R ≤ a
      · exact ⟨(L+R)/2, by grind, by grind, by grind, by grind⟩
      · exact ⟨(L+a)/2, by grind, by grind, by grind, by grind⟩
    · by_cases h2 : R ≤ a
      · exact ⟨(q+R)/2, by grind, by grind, by grind, by grind⟩
      · exact ⟨(q+a)/2, by grind, by grind, by grind, by grind⟩
  obtain ⟨x,hxq,hxL,hxR,hxa⟩ := hex
  have hx : A x := G.central x (by grind) (by grind)
  rcases hc.2 x hx with hm | hp
  · have := (G.bounded _ hm).1
    grind
  · have hs := (G.symmetric (x+a)).2 hp
    exact G.gap _ (by dsimp [R] at hxR; grind) (by dsimp [L] at hxL; grind) hs

/-- Prefix reflection is exactly the first-copy partner condition. -/
theorem first_copy_iff (A : Rat → Prop) (q h a : Rat) (G : Geometry A q h)
    (ha : q-h ≤ a) (hb : a ≤ 1/2-(q-h)) :
    (∀ x, 0 ≤ x → x ≤ h → A x → A (x-a) ∨ A (x+a)) ↔
    (q ≤ a ∨ Prefix A (q-a)) := by
  have hq := G.qh
  have hh := G.hp
  have hshort := G.short
  constructor
  · intro H
    by_cases hc : q ≤ a
    · exact Or.inl hc
    · right
      intro x hx0 hxd hx
      have hxh : x ≤ h := by grind
      have hxa : x < a := by grind
      rcases H x hx0 hxh hx with hm | hp
      · have := (G.bounded _ hm).1
        grind
      · have hs := (G.second (x+a) (by grind) (by grind)).1 hp
        have he : q-(x+a) = (q-a)-x := by grind
        rwa [he] at hs
  · intro H x hx0 hxh hx
    right
    by_cases hc : q ≤ x+a
    · exact G.central _ hc (by grind)
    · have hpre : Prefix A (q-a) := by
        rcases H with hqa | hpre
        · grind
        · exact hpre
      have hs := hpre x hx0 (by grind) hx
      apply (G.second (x+a) (by grind) (by grind)).2
      have he : q-(x+a) = (q-a)-x := by grind
      rwa [he]

/-- Exact central-window equivalence. The m>h branch must be rejected,
not passed to an admissibility predicate outside its normalized domain. -/
theorem central_iff (A : Rat → Prop) (q h a : Rat) (G : Geometry A q h)
    (ha : q-h ≤ a) (hb : a ≤ 1/2-(q-h)) :
    Window A q a ↔
      2*(q+a)-1 ≤ 0 ∨
        (0 < 2*(q+a)-1 ∧ 2*(q+a)-1 ≤ h ∧
          Admissible A (2*(q+a)-1)) := by
  have hq := G.qh
  have hh := G.hp
  have hshort := G.short
  let m := 2*(q+a)-1
  have hm2 : m ≤ 2*h := by dsimp [m]; grind
  have ha0 : 0 ≤ a := by grind
  change Window A q a ↔ m ≤ 0 ∨ (0 < m ∧ m ≤ h ∧ Admissible A m)
  constructor
  · intro H
    by_cases hm : m ≤ 0
    · exact Or.inl hm
    · right
      have hm0 : 0 < m := by grind
      have hm1 : m ≤ h := by
        apply Classical.byContradiction
        intro hn
        have ht : 0 < m-h := by grind
        obtain ⟨s,hs0,hst,hsn⟩ := G.tinyGap (m-h) ht (by grind)
        let u := m-s
        let x := q+a-u
        have hu : h < u ∧ u < q-h := by dsimp [u]; grind
        have hxs : q ≤ x ∧ x ≤ 1-q := by dsimp [x,u,m] at *; grind
        rcases H x hxs.1 hxs.2 with hm' | hp'
        · exact G.gap _ (by dsimp [x]; grind) (by dsimp [x]; grind) hm'
        · have hs' := (G.symmetric (x+a)).2 hp'
          have he : 1-(x+a) = q-s := by dsimp [x,u,m]; grind
          rw [he] at hs'
          have hs'' := (G.second (q-s) (by grind) (by grind)).1 hs'
          have he' : q-(q-s)=s := by grind
          rw [he'] at hs''
          exact hsn hs''
      refine ⟨hm0,hm1,?_⟩
      intro u hu0 hum
      let x := q+a-u
      have hxs : q ≤ x ∧ x ≤ 1-q := by dsimp [x,m] at *; grind
      rcases H x hxs.1 hxs.2 with hm' | hp'
      · left
        have he : x-a = q-u := by dsimp [x]; grind
        rw [he] at hm'
        have hs := (G.second (q-u) (by grind) (by grind)).1 hm'
        have he' : q-(q-u)=u := by grind
        rwa [he'] at hs
      · right
        have hs := (G.symmetric (x+a)).2 hp'
        have he : 1-(x+a)=q-(m-u) := by dsimp [x,m]; grind
        rw [he] at hs
        have hs' := (G.second (q-(m-u)) (by grind) (by grind)).1 hs
        have he' : q-(q-(m-u))=m-u := by grind
        rwa [he'] at hs'
  · intro H x hx0 hx1
    by_cases hp : x+a ≤ 1-q
    · exact Or.inr (G.central _ (by grind) hp)
    by_cases hm : q ≤ x-a
    · exact Or.inl (G.central _ hm (by grind))
    have hmpos : 0 < m := by dsimp [m]; grind
    have H' : m ≤ h ∧ Admissible A m := by
      rcases H with H | H
      · grind
      · exact ⟨H.2.1,H.2.2⟩
    let u := q+a-x
    have hu : 0 ≤ u ∧ u ≤ m := by dsimp [u,m]; grind
    rcases H'.2 u hu.1 hu.2 with hl | hr
    · left
      have hs : A (q-u) := (G.second (q-u) (by grind) (by grind)).2 (by
        have he : q-(q-u)=u := by grind
        rwa [he])
      have he : x-a = q-u := by dsimp [u]; grind
      rwa [he]
    · right
      apply (G.symmetric (x+a)).1
      have hs : A (q-(m-u)) := (G.second (q-(m-u)) (by grind) (by grind)).2 (by
        have he : q-(q-(m-u))=m-u := by grind
        rwa [he])
      have he : 1-(x+a)=q-(m-u) := by dsimp [m,u]; grind
      rwa [he]

/-- The fundamental criterion checks the entire set, not just the central
window: reflection deals with the two right blocks. -/
theorem fundamental_iff (A : Rat → Prop) (q h a : Rat) (G : Geometry A q h)
    (ha : q-h ≤ a) (hb : a ≤ 1/2-(q-h)) :
    Center A a ↔
      (q ≤ a ∨ Prefix A (q-a)) ∧
      (2*(q+a)-1 ≤ 0 ∨
        (0 < 2*(q+a)-1 ∧ 2*(q+a)-1 ≤ h ∧
          Admissible A (2*(q+a)-1))) := by
  have hq := G.qh
  have hh := G.hp
  have hshort := G.short
  constructor
  · intro H
    exact ⟨(first_copy_iff A q h a G ha hb).1 (fun x _ _ hx => H.2 x hx),
      (central_iff A q h a G ha hb).1 (fun x hx hy => H.2 x (G.central x hx hy))⟩
  · intro H
    have H1 := (first_copy_iff A q h a G ha hb).2 H.1
    have H2 := (central_iff A q h a G ha hb).2 H.2
    have leftHalf : ∀ x, A x → x ≤ 1/2 → A (x-a) ∨ A (x+a) := by
      intro x hx hxhalf
      have hxb := G.bounded x hx
      by_cases hsmall : x ≤ h
      · exact H1 x hxb.1 hsmall hx
      by_cases hcentral : q ≤ x
      · exact H2 x hcentral (by grind)
      have hp : q-h ≤ x := by
        apply Classical.byContradiction
        intro hneg
        exact G.gap x (by grind) (by grind) hx
      exact Or.inr (G.central (x+a) (by grind) (by grind))
    refine ⟨by grind,?_⟩
    intro x hx
    by_cases hleft : x ≤ 1/2
    · exact leftHalf x hx hleft
    · have hr := (G.symmetric x).2 hx
      rcases leftHalf (1-x) hr (by grind) with hl | hr'
      · right
        apply (G.symmetric (x+a)).1
        have he : 1-(x+a) = (1-x)-a := by grind
        rwa [he]
      · left
        apply (G.symmetric (x-a)).1
        have he : 1-(x-a) = (1-x)+a := by grind
        rwa [he]

/-- q^2 satisfies the geometry bounds all the way up to q<1/3. -/
theorem full_small_range (q : Rat) (hq : 0 < q) (hu : q < 1/3) :
    0 < q*q ∧ 3*(q*q) < q ∧ q+q*q < 1/2 := by
  have hp := Rat.mul_pos hq hq
  have hb := Rat.mul_lt_mul_of_pos_right hu hq
  grind

#print axioms lower_bound
#print axioms half_bound
#print axioms upper_bound
#print axioms first_copy_iff
#print axioms central_iff
#print axioms fundamental_iff
#print axioms full_small_range

end CantorvalWindow56
