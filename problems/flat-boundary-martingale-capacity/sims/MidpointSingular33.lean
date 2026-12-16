import Std

namespace MidpointSingular33

-- A simplex point has three labelled permitted coordinates and an arbitrary
-- finite list of remaining (forbidden-facet) coordinates.
structure Point where
  a : Rat
  b : Rat
  c : Rat
  f : List Rat
  deriving Repr

def total (p : Point) : Rat := p.a + p.b + p.c + p.f.sum

def Positive (p : Point) : Prop :=
  0 < p.a ∧ 0 < p.b ∧ 0 < p.c ∧ ∀ x ∈ p.f, 0 < x

def Midpoint (x y z : Point) : Prop :=
  y.a + z.a = 2*x.a ∧ y.b + z.b = 2*x.b ∧
  y.c + z.c = 2*x.c ∧
  y.f.zipWith (· + ·) z.f = x.f.map (2*·)

theorem sum_scale (s : Rat) (l : List Rat) :
    (l.map (s*·)).sum = s*l.sum := by
  induction l with
  | nil => simp
  | cons h t ih => simp only [List.map_cons, List.sum_cons, ih]; grind

theorem sum_nonneg (l : List Rat) (h : ∀ a ∈ l, 0 ≤ a) : 0 ≤ l.sum := by
  induction l with
  | nil => decide
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.sum_cons]
    exact Rat.add_nonneg ha ht

theorem zip_scale (s : Rat) (l : List Rat) :
    (l.map ((1-s)*·)).zipWith (· + ·) (l.map (s*·)) = l := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    simp only [List.map_cons, List.zipWith_cons_cons, ih]
    congr 1
    grind

-- With a in its large corner, no endpoint can lie on facet a.
theorem forced_corner (x y z : Rat) (h : y+z = 2*x)
    (hx : 1/2 < x) (hy : y ≤ 1) (hz : z ≤ 1) : 0 < y ∧ 0 < z := by
  constructor <;> grind

-- Coordinates for a corner point: x = (e_a + u)/2.
def source (u : Point) : Point :=
  ⟨(1+u.a)/2, u.b/2, u.c/2, u.f.map (·/2)⟩

-- The endpoint on tiny facet c receives fraction 1-s of the forbidden
-- coordinates. The other endpoint lies on large facet b.
def tiny (u : Point) (s : Rat) : Point :=
  ⟨u.a+u.c+s*u.f.sum, u.b, 0, u.f.map ((1-s)*·)⟩

def large (u : Point) (s : Rat) : Point :=
  ⟨u.a+u.b+(1-s)*u.f.sum, 0, u.c, u.f.map (s*·)⟩

theorem twice_half (l : List Rat) : (l.map (·/2)).map (2*·) = l := by
  induction l with
  | nil => rfl
  | cons a t ih => simp only [List.map_cons, ih]; congr 1; grind

theorem corner_midpoint (u : Point) (s : Rat) (hu : total u = 1) :
    total (tiny u s) = 1 ∧ total (large u s) = 1 ∧
    Midpoint (source u) (tiny u s) (large u s) := by
  have h := hu
  unfold total at h
  simp only [total, tiny, large, sum_scale, Midpoint, source, zip_scale, twice_half]
  constructor
  · grind
  constructor
  · grind
  constructor
  · grind
  constructor
  · grind
  constructor
  · grind
  · trivial

theorem corner_regular (u : Point) (s : Rat) (hu : Positive u)
    (hs : 0 < s) (hs1 : s < 1) :
    (tiny u s).c = 0 ∧ 0 < (tiny u s).a ∧ 0 < (tiny u s).b ∧
    (∀ v ∈ (tiny u s).f, 0 < v) ∧
    (large u s).b = 0 ∧ 0 < (large u s).a ∧ 0 < (large u s).c ∧
    (∀ v ∈ (large u s).f, 0 < v) := by
  rcases hu with ⟨ha,hb,hc,hf⟩
  have hf0 : 0 ≤ u.f.sum := sum_nonneg _ (fun x hx => by have := hf x hx; grind)
  have h1s : 0 < 1-s := by grind
  have hP := Rat.mul_nonneg (show 0 ≤ s by grind) hf0
  have hQ := Rat.mul_nonneg (show 0 ≤ 1-s by grind) hf0
  simp only [tiny,large]
  refine ⟨True.intro, ?_, hb, ?_, True.intro, ?_, hc, ?_⟩
  · grind
  · intro v hv
    obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hv
    exact Rat.mul_pos h1s (hf w hw)
  · grind
  · intro v hv
    obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hv
    exact Rat.mul_pos hs (hf w hw)

-- A general pair of permitted facets a,b: the third permitted coordinate
-- and all forbidden ones can be retained in their original proportions.
def centerLeft (p : Point) : Point :=
  let t := (1-2*p.b)/(p.c+p.f.sum)
  ⟨0,2*p.b,t*p.c,p.f.map (t*·)⟩

def centerRight (p : Point) : Point :=
  let t := (1-2*p.a)/(p.c+p.f.sum)
  ⟨2*p.a,0,t*p.c,p.f.map (t*·)⟩

theorem zip_two (s t : Rat) (l : List Rat) :
    (l.map (s*·)).zipWith (· + ·) (l.map (t*·)) = l.map ((s+t)*·) := by
  induction l with
  | nil => rfl
  | cons a t0 ih =>
    simp only [List.map_cons, List.zipWith_cons_cons, ih]
    congr 1
    grind

theorem center_midpoint (p : Point) (hp : total p = 1)
    (hn : p.c+p.f.sum ≠ 0) :
    total (centerLeft p) = 1 ∧ total (centerRight p) = 1 ∧
    Midpoint p (centerLeft p) (centerRight p) := by
  have hp0 := hp
  unfold total at hp0
  let d := p.c+p.f.sum
  let s := (1-2*p.b)/d
  let t := (1-2*p.a)/d
  have hs : s*d = 1-2*p.b := Rat.div_mul_cancel hn
  have ht : t*d = 1-2*p.a := Rat.div_mul_cancel hn
  have hst : s+t = 2 := by
    have h : (s+t)*d = 2*d := by dsimp [d] at hs ht ⊢; grind
    have h' : (s+t)*d/d = 2*d/d := congrArg (· / d) h
    have hd : d ≠ 0 := hn
    rw [Rat.mul_div_cancel hd, Rat.mul_div_cancel hd] at h'
    exact h'
  change total ⟨0, 2*p.b, s*p.c, p.f.map (s*·)⟩ = 1 ∧
    total ⟨2*p.a, 0, t*p.c, p.f.map (t*·)⟩ = 1 ∧ _
  constructor
  · simp only [total, sum_scale]; dsimp [d] at hs; grind
  constructor
  · simp only [total, sum_scale]; dsimp [d] at ht; grind
  change 0+2*p.a = 2*p.a ∧ 2*p.b+0 = 2*p.b ∧
    s*p.c+t*p.c = 2*p.c ∧
    (p.f.map (s*·)).zipWith (· + ·) (p.f.map (t*·)) = p.f.map (2*·)
  refine ⟨by grind, by grind, by grind, ?_⟩
  rw [zip_two, hst]

-- Fixed triple split: the shared forbidden coordinates are unchanged,
-- while the surviving permitted coordinate is twice its source value.
def stripLeft (p : Point) : Point :=
  ⟨0, 2*p.b, p.a+p.c-p.b, p.f⟩

def stripRight (p : Point) : Point :=
  ⟨2*p.a, 0, p.b+p.c-p.a, p.f⟩

theorem zip_self (l : List Rat) : l.zipWith (· + ·) l = l.map (2*·) := by
  induction l with
  | nil => rfl
  | cons a t ih => simp only [List.zipWith_cons_cons, List.map_cons, ih]; congr 1; grind

theorem strip_midpoint (p : Point) (hp : total p = 1)
    (ha : p.a ≤ p.b+p.c) (hb : p.b ≤ p.a+p.c) :
    total (stripLeft p) = 1 ∧ total (stripRight p) = 1 ∧
    0 ≤ (stripLeft p).c ∧ 0 ≤ (stripRight p).c ∧
    Midpoint p (stripLeft p) (stripRight p) := by
  unfold total at hp
  simp only [total, stripLeft, stripRight, Midpoint, zip_self]
  refine ⟨by grind, by grind, by grind, by grind, by grind, by grind, by grind, True.intro⟩

-- Exact antiderivative algebra (layer-cake and beta asymptotics analytic).
theorem moment_factor (m C q : Rat) (r : Nat) (h : C*q^r = m) :
    (r+1 : Rat) * (m*q - C*q^(r+1)/(r+1 : Rat)) = (r : Rat)*m*q := by
  rw [Rat.pow_succ]
  have hn : (r+1 : Rat) ≠ 0 := by grind
  grind

#print axioms forced_corner
#print axioms corner_midpoint
#print axioms corner_regular
#print axioms center_midpoint
#print axioms strip_midpoint
#print axioms moment_factor
end MidpointSingular33
