import Std

namespace SimplexIndependence40

-- A coordinate monomial is nonzero exactly when all its positive-exponent
-- barycentric coordinates are nonzero. We first prove the support argument
-- with no assumptions about a scalar field or exponent magnitudes.
def Alive (e : Fin 4 → Fin 3 → Nat) (s : Fin 3 → Prop) (i : Fin 4) : Prop :=
  ∀ j, e i j ≠ 0 → s j

def Pure (e : Fin 4 → Fin 3 → Nat) (s : Fin 3 → Prop) (i : Fin 4) : Prop :=
  Alive e s i ∧ ∀ k, Alive e s k → k = i

theorem alive_mono {e : Fin 4 → Fin 3 → Nat} {s t : Fin 3 → Prop} {i : Fin 4}
    (h : ∀ j, s j → t j) (ha : Alive e s i) : Alive e t i :=
  fun j hj => h j (ha j hj)

theorem pure_to_vertex (e : Fin 4 → Fin 3 → Nat)
    (hv : ∀ j : Fin 3, ∃ k, Alive e (fun l => l = j) k)
    (s : Fin 3 → Prop) (hs : ∃ j, s j) (i : Fin 4) (hp : Pure e s i) :
    ∃ j : Fin 3, Pure e (fun l => l = j) i := by
  obtain ⟨j, hj⟩ := hs
  obtain ⟨k, hk⟩ := hv j
  have sub : ∀ l : Fin 3, l = j → s l := by
    intro l hl
    simpa [hl] using hj
  have eq : k = i := hp.2 k (alive_mono sub hk)
  subst k
  exact ⟨j, hk, fun k' hk' => hp.2 k' (alive_mono sub hk')⟩

theorem pure_unique (e : Fin 4 → Fin 3 → Nat) (s : Fin 3 → Prop)
    {i k : Fin 4} (hi : Pure e s i) (hk : Pure e s k) : i = k := hk.2 i hi.1

theorem four_not_three (a b c d : Fin 3)
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) : False := by
  have ab : a.val ≠ b.val := fun h => hab (Fin.ext h)
  have ac : a.val ≠ c.val := fun h => hac (Fin.ext h)
  have ad : a.val ≠ d.val := fun h => had (Fin.ext h)
  have bc : b.val ≠ c.val := fun h => hbc (Fin.ext h)
  have bd : b.val ≠ d.val := fun h => hbd (Fin.ext h)
  have cd : c.val ≠ d.val := fun h => hcd (Fin.ext h)
  omega

theorem no_four_pure (e : Fin 4 → Fin 3 → Nat)
    (hv : ∀ j : Fin 3, ∃ k, Alive e (fun l => l = j) k)
    (h : ∀ i : Fin 4, ∃ s : Fin 3 → Prop, (∃ j, s j) ∧ Pure e s i) : False := by
  have h' (i : Fin 4) : ∃ j : Fin 3, Pure e (fun l => l = j) i := by
    obtain ⟨s, hs, hp⟩ := h i
    exact pure_to_vertex e hv s hs i hp
  obtain ⟨a, ha⟩ := h' 0
  obtain ⟨b, hb⟩ := h' 1
  obtain ⟨c, hc⟩ := h' 2
  obtain ⟨d, hd⟩ := h' 3
  have diff {i k : Fin 4} {x y : Fin 3}
      (hi : Pure e (fun l => l = x) i) (hk : Pure e (fun l => l = y) k)
      (hn : i ≠ k) : x ≠ y := by
    intro he
    subst y
    exact hn (pure_unique e _ hi hk)
  exact four_not_three a b c d (diff ha hb (by decide)) (diff ha hc (by decide))
    (diff ha hd (by decide)) (diff hb hc (by decide)) (diff hb hd (by decide))
    (diff hc hd (by decide))

-- Exact rational-valued specialization of the monomial map. The proof uses
-- only field identities and zero/nonzero tests, not floating-point arithmetic.
def mono (c : Fin 4 → Rat) (e : Fin 4 → Fin 3 → Nat) (t : Fin 3 → Rat) (i : Fin 4) : Rat :=
  c i * t 0 ^ e i 0 * t 1 ^ e i 1 * t 2 ^ e i 2

def simplex (t : Fin 3 → Rat) : Prop :=
  (∀ j, 0 ≤ t j) ∧ t 0 + t 1 + t 2 = 1

def normalized (p : Fin 4 → Rat) : Prop := p 0 + p 1 + p 2 + p 3 = 1

def vertex (j l : Fin 3) : Rat := if l = j then 1 else 0

def dirac (i k : Fin 4) : Rat := if k = i then 1 else 0

theorem fin3_cases (j : Fin 3) : j = 0 ∨ j = 1 ∨ j = 2 := by omega

theorem fin4_cases (j : Fin 4) : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega

theorem vertex_simplex (j : Fin 3) : simplex (vertex j) := by
  rcases fin3_cases j with h|h|h <;> subst j <;> constructor
  all_goals first | (intro k; rcases fin3_cases k with h|h|h <;> subst k <;> decide) | (simp [vertex]; grind)

theorem vertex_nonzero (j l : Fin 3) : vertex j l ≠ 0 ↔ l = j := by
  by_cases h : l = j <;> simp [vertex, h]

theorem rat_mul_nonzero (a b : Rat) : a*b ≠ 0 ↔ a ≠ 0 ∧ b ≠ 0 := by
  constructor
  · intro h
    exact ⟨fun ha => h (Rat.mul_eq_zero.mpr (Or.inl ha)), fun hb => h (Rat.mul_eq_zero.mpr (Or.inr hb))⟩
  · intro h hz
    exact (Rat.mul_eq_zero.mp hz).elim h.1 h.2

theorem rat_pow_nonzero (x : Rat) (n : Nat) : x ^ n ≠ 0 ↔ (n ≠ 0 → x ≠ 0) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Rat.pow_succ, rat_mul_nonzero, ih]
    constructor
    · intro h _; exact h.2
    · intro h; exact ⟨fun _ => h (by omega), h (by omega)⟩

theorem mono_nonzero (c : Fin 4 → Rat) (e : Fin 4 → Fin 3 → Nat)
    (t : Fin 3 → Rat) (i : Fin 4) (hc : c i ≠ 0) :
    mono c e t i ≠ 0 ↔ Alive e (fun j => t j ≠ 0) i := by
  unfold mono Alive
  simp only [rat_mul_nonzero, rat_pow_nonzero]
  constructor
  · intro h j hj
    rcases fin3_cases j with h0|h1|h2
    · subst j; exact h.1.1.2 hj
    · subst j; exact h.1.2 hj
    · subst j; exact h.2 hj
  · intro h; exact ⟨⟨⟨hc, h 0⟩, h 1⟩, h 2⟩

theorem simplex_nonempty (t : Fin 3 → Rat) (ht : simplex t) : ∃ j, t j ≠ 0 := by
  by_cases h0 : t 0 = 0
  · by_cases h1 : t 1 = 0
    · exact ⟨2, by intro h2; have := ht.2; simp [h0, h1, h2] at this; grind⟩
    · exact ⟨1, h1⟩
  · exact ⟨0, h0⟩

theorem normalized_nonempty (p : Fin 4 → Rat) (hp : normalized p) : ∃ i, p i ≠ 0 := by
  by_cases h0 : p 0 = 0
  · by_cases h1 : p 1 = 0
    · by_cases h2 : p 2 = 0
      · exact ⟨3, by intro h3; unfold normalized at hp; simp [h0,h1,h2,h3] at hp; grind⟩
      · exact ⟨2,h2⟩
    · exact ⟨1,h1⟩
  · exact ⟨0,h0⟩

theorem no_dirac_surjection (c : Fin 4 → Rat) (e : Fin 4 → Fin 3 → Nat)
    (hc : ∀ i, c i ≠ 0)
    (hn : ∀ t, simplex t → normalized (mono c e t)) :
    ¬ (∀ i : Fin 4, ∃ t : Fin 3 → Rat, simplex t ∧ ∀ k, mono c e t k = dirac i k) := by
  intro h
  apply no_four_pure e
  · intro j
    obtain ⟨k,hk⟩ := normalized_nonempty _ (hn _ (vertex_simplex j))
    have a := (mono_nonzero c e (vertex j) k (hc k)).mp hk
    exact ⟨k, fun l hl => (vertex_nonzero j l).mp (a l hl)⟩
  · intro i
    obtain ⟨t,ht,he⟩ := h i
    refine ⟨(fun j => t j ≠ 0), simplex_nonempty t ht, ?_, ?_⟩
    · apply (mono_nonzero c e t i (hc i)).mp
      rw [he i]; simp [dirac]
    · intro k hk
      have hnz := (mono_nonzero c e t k (hc k)).mpr hk
      rw [he k] at hnz
      by_cases eq : k = i
      · exact eq
      · simp [dirac,eq] at hnz

-- Independence model: the affine rank-one variety with total sum one
-- has the two marginals as polynomial inverse coordinates.
def independent (x y : Rat) : Fin 4 → Rat := fun i =>
  if i = 0 then x*y else if i = 1 then x*(1-y)
  else if i = 2 then (1-x)*y else (1-x)*(1-y)

theorem independent_normalized (x y : Rat) : normalized (independent x y) := by
  unfold normalized independent
  simp
  grind

theorem rank_one_marginals (a b c d : Rat) (hs : a+b+c+d=1) (hr : a*d=b*c) :
    (a+b)*(a+c)=a ∧ (a+b)*(1-(a+c))=b ∧ (1-(a+b))*(a+c)=c ∧
      (1-(a+b))*(1-(a+c))=d := by grind

theorem independent_dirac (i : Fin 4) : ∃ x y : Rat,
    0 ≤ x ∧ x ≤ 1 ∧ 0 ≤ y ∧ y ≤ 1 ∧ ∀ k, independent x y k = dirac i k := by
  rcases fin4_cases i with h|h|h|h <;> subst i
  · refine ⟨1,1,by decide,by decide,by decide,by decide,?_⟩
    intro k; rcases fin4_cases k with h|h|h|h <;> subst k <;> simp [independent, dirac] <;> grind
  · refine ⟨1,0,by decide,by decide,by decide,by decide,?_⟩
    intro k; rcases fin4_cases k with h|h|h|h <;> subst k <;> simp [independent, dirac] <;> grind
  · refine ⟨0,1,by decide,by decide,by decide,by decide,?_⟩
    intro k; rcases fin4_cases k with h|h|h|h <;> subst k <;> simp [independent, dirac] <;> grind
  · refine ⟨0,0,by decide,by decide,by decide,by decide,?_⟩
    intro k; rcases fin4_cases k with h|h|h|h <;> subst k <;> simp [independent, dirac] <;> grind

-- Literal inclusion obstruction: even containing the independent model in
-- the image is impossible, not just equality of two rational point sets.
theorem no_simplex_independence (c : Fin 4 → Rat) (e : Fin 4 → Fin 3 → Nat)
    (hc : ∀ i, c i ≠ 0)
    (hn : ∀ t, simplex t → normalized (mono c e t)) :
    ¬ (∀ x y : Rat, 0 ≤ x → x ≤ 1 → 0 ≤ y → y ≤ 1 →
        ∃ t, simplex t ∧ ∀ k, mono c e t k = independent x y k) := by
  intro h
  apply no_dirac_surjection c e hc hn
  intro i
  obtain ⟨x,y,hx,hx',hy,hy',hi⟩ := independent_dirac i
  obtain ⟨t,ht,hm⟩ := h x y hx hx' hy hy'
  exact ⟨t,ht,fun k => (hm k).trans (hi k)⟩

-- Cleared likelihood score equations for four counts. This checks the
-- algebraic MLE step over Q, not differentiation or the complex geometry.
theorem critical_unique (a b c d x y : Rat) (ht : a+b+c+d ≠ 0)
    (hx : (a+b)*(1-x)-(c+d)*x=0) (hy : (a+c)*(1-y)-(b+d)*y=0) :
    x=(a+b)/(a+b+c+d) ∧ y=(a+c)/(a+b+c+d) := by
  constructor
  · have hh : x*(a+b+c+d)=a+b := by grind
    calc
      _ = _ := (Rat.mul_div_cancel ht).symm
      _ = _ := congrArg (fun z : Rat => z / (a+b+c+d)) hh
  · have hh : y*(a+b+c+d)=a+c := by grind
    calc
      _ = _ := (Rat.mul_div_cancel ht).symm
      _ = _ := congrArg (fun z : Rat => z / (a+b+c+d)) hh

theorem critical_exists (a b c d : Rat) (ht : a+b+c+d ≠ 0) :
    let x := (a+b)/(a+b+c+d)
    let y := (a+c)/(a+b+c+d)
    (a+b)*(1-x)-(c+d)*x=0 ∧ (a+c)*(1-y)-(b+d)*y=0 := by
  dsimp
  have hx := Rat.div_mul_cancel (a := a+b) ht
  have hy := Rat.div_mul_cancel (a := a+c) ht
  grind

#print axioms pure_to_vertex
#print axioms no_four_pure
#print axioms rat_pow_nonzero
#print axioms mono_nonzero
#print axioms no_dirac_surjection
#print axioms independent_normalized
#print axioms rank_one_marginals
#print axioms independent_dirac
#print axioms no_simplex_independence
#print axioms critical_unique
#print axioms critical_exists

end SimplexIndependence40
