import Std

namespace AdjointFamily91

-- All numbers are normalized by the first central term. d is its scaled
-- copy, r the tail mass after the two initial terms, t the second term.
structure Good (t d r : Rat) : Prop where
  dt : 0 < d
  dr : d < r
  rt : r < t
  mid : t+r < 1
  g1 : r-d ≤ 2*d-r
  g2lo : 0 ≤ 1-(t+d)-2*(t+r)
  g2hi : 1-(t+d)-2*(t+r) ≤ 2*d-r
  g3lo : 0 ≤ 2*(t+d)+(t+r)+t-1
  g3hi : 2*(t+d)+(t+r)+t-1 ≤ 2*d-r
  g4lo : 0 ≤ 2*((t+d)+(t+r))-1-t
  g4hi : 2*((t+d)+(t+r))-1-t ≤ 2*d-r

def x (t d : Rat) : Rat := t+d
def y (t r : Rat) : Rat := t+r
def z (t d r : Rat) : Rat := 1-x t d-y t r

def subsums : List Rat → List Rat
  | [] => [0]
  | a :: as => let s := subsums as; s ++ s.map (a + ·)

def digits (t d r : Rat) : List Rat :=
  let a := x t d; let b := y t r; let c := z t d r
  [0,t,a,b,c,a+t,b+t,c+t,a+b,a+c,b+c,a+b+t,a+c+t,b+c+t,1,1+t]

def central (t d r : Rat) : List Rat :=
  let a := x t d; let b := y t r; let c := z t d r
  [a,b,c,a+t,b+t,c+t,a+b,a+c,b+c,a+b+t,a+c+t,b+c+t]

-- Ordered finite digit identity, as membership, allowing endpoint ties.
theorem digit_eq (t d r v : Rat) :
  v ∈ subsums [t,x t d,y t r,z t d r] ↔ v ∈ digits t d r := by
  simp [subsums,digits,z,y,x]
  grind (splits := 40)

theorem central_mem (t d r v : Rat) (h : v ∈ central t d r) :
    v ∈ digits t d r := by
  simp [central] at h
  simp [digits]
  grind (splits := 30)

-- For every real parameter in the proposed interval the same linear
-- inequalities hold; rationals here are exact, not sampled.
theorem fixed_ninth (t : Rat) (lo : 13/75 ≤ t) (hi : t ≤ 3/17) :
    Good t (1/9) ((1+t)/8) := by
  constructor <;> grind

theorem fixed_ninth_iff (t : Rat) :
    Good t (1/9) ((1+t)/8) ↔ 13/75 ≤ t ∧ t ≤ 3/17 := by
  constructor
  · intro h
    cases h
    grind
  · intro h
    exact fixed_ninth t h.1 h.2

-- A second parameter is permitted independently at the level of the
-- finite set identity. The real application imposes r=d*(1+t)/(1-d).
theorem interior_point : Good (7/40) (1/9) (47/320) := by
  constructor <;> grind

theorem strict_point :
    let t : Rat := 7/40; let d : Rat := 1/9; let r : Rat := 47/320
    0 < d ∧ d < r ∧ r < t ∧ t+r < 1 ∧
    r-d < 2*d-r ∧
    0 < 1-(t+d)-2*(t+r) ∧ 1-(t+d)-2*(t+r) < 2*d-r ∧
    0 < 2*(t+d)+(t+r)+t-1 ∧ 2*(t+d)+(t+r)+t-1 < 2*d-r ∧
    0 < 2*((t+d)+(t+r))-1-t ∧ 2*((t+d)+(t+r))-1-t < 2*d-r ∧
    r*(1-d) = d*(1+t) := by dsimp; grind (splits := 20)

theorem positive_weights (t d r : Rat) (h : Good t d r) :
    0 < t ∧ t < x t d ∧ x t d < y t r ∧ y t r ≤ z t d r ∧
    x t d + y t r + z t d r = 1 := by
  cases h
  unfold z x y
  grind

def bounded (P : Rat → Prop) (r : Rat) : Prop := ∀ v, P v → 0 ≤ v ∧ v ≤ r

def middle (P : Rat → Prop) (d r : Rat) : Prop := ∀ v, r-d ≤ v → v ≤ d → P v

def sides (P : Rat → Prop) (d r : Rat) : Prop := ∀ v, 0 ≤ v → v ≤ r-d → (P v ↔ P (v+d))

def shape (P : Rat → Prop) (t r v : Rat) : Prop :=
  P v ∨ P (v-t) ∨ (t+r ≤ v ∧ v ≤ 1) ∨ P (v-1) ∨ P (v-(1+t))

theorem central_cover (t d r v : Rat) (h : Good t d r) (hv : t+r ≤ v ∧ v ≤ 1) :
    ∃ c ∈ central t d r, r-d ≤ v-c ∧ v-c ≤ d := by
  have h1 := h.g1
  have h2 := h.g2lo
  have h3 := h.g2hi
  have h4 := h.g3lo
  have h5 := h.g3hi
  have h6 := h.g4lo
  have h7 := h.g4hi
  let a := x t d; let b := y t r; let c := z t d r
  have ha : a = t+d := rfl
  have hb : b = t+r := rfl
  have hc : c = 1-a-b := rfl
  have ha' : x t d = a := rfl
  have hb' : y t r = b := rfl
  have hc' : z t d r = c := rfl
  unfold central
  simp only [ha',hb',hc']
  by_cases h0 : v ≤ a+d
  · exact ⟨a, by simp, by grind⟩
  by_cases h0' : v ≤ b+d
  · exact ⟨b, by simp, by grind⟩
  by_cases h0'' : v ≤ c+d
  · exact ⟨c, by simp, by grind⟩
  by_cases h0''' : v ≤ a+t+d
  · exact ⟨a+t, by simp, by grind⟩
  by_cases h0'''' : v ≤ b+t+d
  · exact ⟨b+t, by simp, by grind⟩
  by_cases h8 : v ≤ c+t+d
  · exact ⟨c+t, by simp, by grind⟩
  by_cases h9 : v ≤ a+b+d
  · exact ⟨a+b, by simp, by grind⟩
  by_cases h10 : v ≤ a+c+d
  · exact ⟨a+c, by simp, by grind⟩
  by_cases h11 : v ≤ b+c+d
  · exact ⟨b+c, by simp, by grind⟩
  by_cases h12 : v ≤ a+b+t+d
  · exact ⟨a+b+t, by simp, by grind⟩
  by_cases h13 : v ≤ a+c+t+d
  · exact ⟨a+c+t, by simp, by grind⟩
  exact ⟨b+c+t, by simp, by grind⟩

-- Classify every finite digit as an outer digit, one of two exceptional
-- overlaps, or one wholly contained in the filled middle.
theorem digit_class (t d r v : Rat) (h : Good t d r) (hv : v ∈ digits t d r) :
    v = 0 ∨ v = t ∨ v = t+d ∨ (t+r ≤ v ∧ v ≤ 1-r) ∨ v = 1-d ∨ v = 1 ∨ v = 1+t := by
  cases h
  simp [digits,z,y,x] at hv
  grind (splits := 30)

theorem left_overlap (t d r v : Rat) (h : Good t d r) (P : Rat → Prop)
    (hb : bounded P r) (hs : sides P d r) (hp : P (v-(t+d))) : shape P t r v := by
  have b := hb _ hp
  cases h
  by_cases h' : v ≤ t+r
  · have hh := (hs (v-(t+d)) (by grind) (by grind)).mp hp
    have he : v-(t+d)+d = v-t := by grind
    rw [he] at hh
    exact Or.inr (Or.inl hh)
  · exact Or.inr (Or.inr (Or.inl (by grind)))

theorem right_overlap (t d r v : Rat) (h : Good t d r) (P : Rat → Prop)
    (hb : bounded P r) (hs : sides P d r) (hp : P (v-(1-d))) : shape P t r v := by
  have b := hb _ hp
  cases h
  by_cases h' : 1 ≤ v
  · have he : v-1+d = v-(1-d) := by grind
    have hh := (hs (v-1) (by grind) (by grind)).mpr (by rwa [he])
    exact Or.inr (Or.inr (Or.inr (Or.inl hh)))
  · exact Or.inr (Or.inr (Or.inl (by grind)))

theorem finite_identity (t d r v : Rat) (h : Good t d r) (P : Rat → Prop)
    (hb : bounded P r) (hm : middle P d r) (hs : sides P d r) :
    (∃ c ∈ subsums [t,x t d,y t r,z t d r], P (v-c)) ↔ shape P t r v := by
  constructor
  · rintro ⟨c,hc,hp⟩
    rcases digit_class t d r c h ((digit_eq t d r c).mp hc) with hc|hc|hc|hc|hc|hc|hc
    · subst c
      have he : v-0 = v := by grind
      exact Or.inl (he ▸ hp)
    · subst c
      exact Or.inr (Or.inl hp)
    · subst c
      exact left_overlap t d r v h P hb hs hp
    · have hh := hb _ hp
      exact Or.inr (Or.inr (Or.inl (by grind)))
    · subst c
      exact right_overlap t d r v h P hb hs hp
    · subst c
      exact Or.inr (Or.inr (Or.inr (Or.inl hp)))
    · subst c
      exact Or.inr (Or.inr (Or.inr (Or.inr hp)))
  · intro hv
    rcases hv with hv|hv|hv|hv|hv
    · have he : v-0 = v := by grind
      exact ⟨0,(digit_eq t d r 0).mpr (by simp [digits]),he.symm ▸ hv⟩
    · exact ⟨t,(digit_eq t d r t).mpr (by simp [digits]),hv⟩
    · obtain ⟨c,hc,hl,hr⟩ := central_cover t d r v h hv
      exact ⟨c,(digit_eq t d r c).mpr (central_mem t d r c hc),hm _ hl hr⟩
    · exact ⟨1,(digit_eq t d r 1).mpr (by simp [digits]),hv⟩
    · exact ⟨1+t,(digit_eq t d r (1+t)).mpr (by simp [digits]),hv⟩

end AdjointFamily91

#print axioms AdjointFamily91.digit_eq
#print axioms AdjointFamily91.central_mem
#print axioms AdjointFamily91.fixed_ninth
#print axioms AdjointFamily91.interior_point
#print axioms AdjointFamily91.positive_weights
#print axioms AdjointFamily91.central_cover
#print axioms AdjointFamily91.digit_class
#print axioms AdjointFamily91.left_overlap
#print axioms AdjointFamily91.right_overlap
#print axioms AdjointFamily91.finite_identity
#print axioms AdjointFamily91.fixed_ninth_iff
#print axioms AdjointFamily91.strict_point
