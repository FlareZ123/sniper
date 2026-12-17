import Std

namespace Quarter91

/-- A finite universe splits into the allowed and forbidden colors. -/
theorem filterPartition {α : Type} (p : α → Bool) (xs : List α) :
    (xs.filter p).length + (xs.filter (fun x => !p x)).length = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases h : p x <;> simp [h] <;> omega

/-- The forbidden-color injection gives a bound for one occupied phase row. -/
theorem rowBound {α β : Type} (phases : List α) (colors : List β)
    (hu : phases.Nodup) (f : α → β) (allow : β → Bool)
    (hinj : ∀ x y, f x = f y → x = y)
    (hforbid : ∀ x, x ∈ phases → f x ∈ colors ∧ allow (f x) = false) :
    (colors.filter allow).length ≤ colors.length - phases.length := by
  have hnd : (phases.map f).Nodup := by
    change List.Pairwise (fun a b => a ≠ b) (phases.map f)
    rw [List.pairwise_map]
    exact List.Pairwise.imp (fun hne he => hne (hinj _ _ he)) hu
  have hsub : phases.map f ⊆ colors.filter (fun c => !allow c) := by
    intro c hc
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hc
    obtain ⟨hm,hf⟩ := hforbid x hx
    exact List.mem_filter.mpr ⟨hm, by simp [hf]⟩
  have h := hnd.length_le_of_subset hsub
  rw [List.length_map] at h
  have hp := filterPartition allow colors
  omega

/-- Summing a uniform row bound over a list. -/
theorem sumRowsBound {α : Type} (rows : List α) (count : α → Nat) (cap : Nat)
    (h : ∀ x, x ∈ rows → count x ≤ cap) :
    (rows.map count).sum ≤ rows.length * cap := by
  induction rows with
  | nil => simp
  | cons x xs ih =>
    have hx : count x ≤ cap := h x (by simp)
    have hs : ∀ y, y ∈ xs → count y ≤ cap := fun y hy => h y (by simp [hy])
    have ht := ih hs
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

/-- Exact arithmetic quarter bound, including odd q without division. -/
theorem quarterArithmetic (q k : Nat) (hk : k ≤ q) :
    4 * (k * (q-k)) ≤ q*q := by
  have hn : (0 : Int) ≤ ((q : Int)-2*(k : Int))*((q : Int)-2*(k : Int)) := by
    by_cases h : 0 ≤ (q : Int)-2*(k : Int)
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have hh : (4 : Int)*((k : Int)*((q : Int)-(k : Int))) ≤ (q : Int)*(q : Int) := by
    grind
  exact_mod_cast hh

/-- Count allowed phase/color cells, with no density or spectral assumptions.
    `phases` lists the occupied phase positions, `colors` all colors in the orbit. -/
def allowedCells {α β : Type} (phases : List α) (colors : List β)
    (allow : α → β → Bool) : Nat :=
  (phases.map (fun u => (colors.filter (allow u)).length)).sum

/-- Local injectivity of forbidden colors is enough for the universal quarter cap.
    In a free finite-group phase orbit, take f(u,v)=u-v in group coordinates;
    it is forbidden because the two hypothetical factor colors are u-v and 0. -/
theorem finiteOrbitCap {α β : Type} (phases : List α) (colors : List β)
    (allow : α → β → Bool) (f : α → α → β)
    (hnd : phases.Nodup) (hk : phases.length ≤ colors.length)
    (hinj : ∀ u v w, f u v = f u w → v = w)
    (hforbid : ∀ u v, u ∈ phases → v ∈ phases → f u v ∈ colors ∧ allow u (f u v) = false) :
    4 * allowedCells phases colors allow ≤ colors.length * colors.length := by
  have hrow : ∀ u, u ∈ phases → (colors.filter (allow u)).length ≤ colors.length-phases.length := by
    intro u hu
    exact rowBound phases colors hnd (f u) (allow u) (hinj u) (fun v hv => hforbid u v hu hv)
  have hs : allowedCells phases colors allow ≤ phases.length*(colors.length-phases.length) :=
    sumRowsBound phases _ _ hrow
  exact Nat.le_trans (Nat.mul_le_mul_left 4 hs) (quarterArithmetic _ _ hk)

/-- The strict converse: above a quarter, some occupied phase translates
    another occupied phase by an allowed product color. -/
theorem compatibleOfAboveQuarter {α β : Type} (phases : List α) (colors : List β)
    (allow : α → β → Bool) (f : α → α → β)
    (hnd : phases.Nodup) (hk : phases.length ≤ colors.length)
    (hinj : ∀ u v w, f u v = f u w → v = w)
    (hmem : ∀ u v, u ∈ phases → v ∈ phases → f u v ∈ colors)
    (hbig : colors.length * colors.length < 4 * allowedCells phases colors allow) :
    ∃ u v, u ∈ phases ∧ v ∈ phases ∧ allow u (f u v) = true := by
  apply Classical.byContradiction
  intro hnone
  have hf : ∀ u v, u ∈ phases → v ∈ phases → f u v ∈ colors ∧ allow u (f u v) = false := by
    intro u v hu hv
    refine ⟨hmem u v hu hv, ?_⟩
    cases e : allow u (f u v) with
    | false => rfl
    | true => exact False.elim (hnone ⟨u,v,hu,hv,e⟩)
  have h := finiteOrbitCap phases colors allow f hnd hk hinj hf
  omega

/-- Equality in the arithmetic quarter bound requires an even orbit and exactly
    half its phase positions. -/
theorem quarterEquality (q k : Nat) (hk : k ≤ q)
    (he : 4 * (k * (q-k)) = q*q) : 2*k = q := by
  have he' : (4 : Int)*((k : Int)*((q : Int)-(k : Int))) = (q : Int)*(q : Int) := by
    exact_mod_cast he
  have hsq : ((q : Int)-2*(k : Int))*((q : Int)-2*(k : Int)) = 0 := by
    grind
  have hz : (q : Int)-2*(k : Int)=0 := by
    exact (Int.mul_eq_zero.mp hsq).elim id id
  omega

/-- An abstract finite-extension argument, with arbitrary side invariants.
    Good is a relation between a positive left and right factor. A side
    invariant may encode a finite list of forbidden ratios. -/
structure RectangleState (Left Right : List Nat → Prop) (Good : Nat → Nat → Prop) where
  bs : List Nat
  cs : List Nat
  hL : Left bs
  hR : Right cs
  cross : ∀ b c, b ∈ bs → c ∈ cs → Good b c

variable {Left Right : List Nat → Prop} {Good : Nat → Nat → Prop}

/-- A step extends both sides beyond a prescribed lower bound. -/
theorem extendState
    (extendL : ∀ bs cs, Left bs → Right cs → (∀ b c, b ∈ bs → c ∈ cs → Good b c) →
      ∀ M, ∃ b, M ≤ b ∧ Left (b::bs) ∧ (∀ c, c ∈ cs → Good b c))
    (extendR : ∀ bs cs, Left bs → Right cs → (∀ b c, b ∈ bs → c ∈ cs → Good b c) →
      ∀ M, ∃ c, M ≤ c ∧ Right (c::cs) ∧ (∀ b, b ∈ bs → Good b c))
    (s : RectangleState Left Right Good) (M : Nat) :
    ∃ t : RectangleState Left Right Good,
      s.bs ⊆ t.bs ∧ s.cs ⊆ t.cs ∧
      (∃ b, M ≤ b ∧ b ∈ t.bs) ∧ (∃ c, M ≤ c ∧ c ∈ t.cs) := by
  obtain ⟨b,hb,hL,hbGood⟩ := extendL s.bs s.cs s.hL s.hR s.cross M
  have cross' : ∀ x y, x ∈ b::s.bs → y ∈ s.cs → Good x y := by
    intro x y hx hy
    rcases List.mem_cons.mp hx with rfl | hx'
    · exact hbGood y hy
    · exact s.cross x y hx' hy
  obtain ⟨c,hc,hR,hcGood⟩ := extendR (b::s.bs) s.cs hL s.hR cross' M
  have cross'' : ∀ x y, x ∈ b::s.bs → y ∈ c::s.cs → Good x y := by
    intro x y hx hy
    rcases List.mem_cons.mp hy with rfl | hy'
    · exact hcGood x hx
    · exact cross' x y hx hy'
  refine ⟨⟨b::s.bs,c::s.cs,hL,hR,cross''⟩, ?_, ?_, ⟨b,hb,by simp⟩, ⟨c,hc,by simp⟩⟩
  · intro x hx; simp [hx]
  · intro x hx; simp [hx]

/-- Finite extensions give genuine unbounded sets, not just arbitrarily large
    finite rectangles. The step preserves earlier factors and all cross edges. -/
theorem unboundedRectangle
    (hL0 : Left []) (hR0 : Right [])
    (extendL : ∀ bs cs, Left bs → Right cs → (∀ b c, b ∈ bs → c ∈ cs → Good b c) →
      ∀ M, ∃ b, M ≤ b ∧ Left (b::bs) ∧ (∀ c, c ∈ cs → Good b c))
    (extendR : ∀ bs cs, Left bs → Right cs → (∀ b c, b ∈ bs → c ∈ cs → Good b c) →
      ∀ M, ∃ c, M ≤ c ∧ Right (c::cs) ∧ (∀ b, b ∈ bs → Good b c)) :
    ∃ B C : Nat → Prop,
      (∀ M, ∃ b, M ≤ b ∧ B b) ∧ (∀ M, ∃ c, M ≤ c ∧ C c) ∧
      (∀ b c, B b → C c → Good b c) := by
  classical
  let init : RectangleState Left Right Good := ⟨[],[],hL0,hR0,by simp⟩
  let step (M : Nat) (s : RectangleState Left Right Good) :=
    Classical.choose (extendState extendL extendR s M)
  let states : Nat → RectangleState Left Right Good :=
    Nat.rec init (fun M s => step (M+1) s)
  have hstep (n : Nat) :
      (states n).bs ⊆ (states (n+1)).bs ∧
      (states n).cs ⊆ (states (n+1)).cs ∧
      (∃ b, n+1 ≤ b ∧ b ∈ (states (n+1)).bs) ∧
      (∃ c, n+1 ≤ c ∧ c ∈ (states (n+1)).cs) := by
    exact Classical.choose_spec (extendState extendL extendR (states n) (n+1))
  have monoB : ∀ i j, i ≤ j → (states i).bs ⊆ (states j).bs := by
    intro i j hij
    induction j with
    | zero =>
      have hi : i=0 := by omega
      subst i
      exact fun _ h => h
    | succ j ih =>
      by_cases he : i=j+1
      · subst i; exact fun _ h => h
      · have hle : i≤j := by omega
        exact fun x hx => (hstep j).1 (ih hle hx)
  have monoC : ∀ i j, i ≤ j → (states i).cs ⊆ (states j).cs := by
    intro i j hij
    induction j with
    | zero =>
      have hi : i=0 := by omega
      subst i
      exact fun _ h => h
    | succ j ih =>
      by_cases he : i=j+1
      · subst i; exact fun _ h => h
      · have hle : i≤j := by omega
        exact fun x hx => (hstep j).2.1 (ih hle hx)
  refine ⟨(fun b => ∃ n, b ∈ (states n).bs),(fun c => ∃ n, c ∈ (states n).cs),?_,?_,?_⟩
  · intro M
    obtain ⟨b,hb,hm⟩ := (hstep M).2.2.1
    exact ⟨b,by omega,M+1,hm⟩
  · intro M
    obtain ⟨c,hc,hm⟩ := (hstep M).2.2.2
    exact ⟨c,by omega,M+1,hm⟩
  · intro b c hb hc
    obtain ⟨i,hi⟩ := hb
    obtain ⟨j,hj⟩ := hc
    exact (states (max i j)).cross b c (monoB i (max i j) (Nat.le_max_left _ _) hi)
      (monoC j (max i j) (Nat.le_max_right _ _) hj)

/-- Each element of a natural-number label list is at most its sum. -/
theorem labelLeSum (xs : List Nat) (x : Nat) (hx : x ∈ xs) : x ≤ xs.sum := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    rcases List.mem_cons.mp hx with rfl | hy
    · simp [List.sum_cons]
    · have h := ih hy
      simp only [List.sum_cons]
      omega

/-- A list of labels all congruent to g has sum congruent to length*g. -/
theorem sumModConstant (d g : Nat) (xs : List Nat)
    (hc : ∀ x, x ∈ xs → x % d = g) : xs.sum % d = (xs.length*g) % d := by
  induction xs with
  | nil => simp
  | cons x ys ih =>
    have hx := hc x (by simp)
    have hs : ∀ y, y ∈ ys → y % d = g := fun y hy => hc y (by simp [hy])
    have h := ih hs
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    calc
      (x + ys.sum) % d = (x % d + ys.sum % d) % d := Nat.add_mod _ _ _
      _ = (g + (ys.length*g) % d) % d := by rw [hx,h]
      _ = (g + ys.length*g) % d := Nat.add_mod_mod _ _ _
      _ = (ys.length*g + g) % d := by rw [Nat.add_comm]

/-- Cyclic unit-color obstruction: the product's total color is a unit,
    and deleting any single factor leaves identity color. Then the arity
    is 1 modulo d. This is the exact finite consequence of eventual separation. -/
theorem arityUnitCongruence (d : Nat) (labels : List Nat)
    (hn : 0 < labels.length)
    (hunit : Nat.Coprime d (labels.sum % d))
    (hrest : ∀ x, x ∈ labels → (labels.sum-x) % d = 0) :
    d ∣ labels.length-1 := by
  let g := labels.sum % d
  have hx : ∀ x, x ∈ labels → x % d = g := by
    intro x hmem
    have he := Nat.sub_add_cancel (labelLeSum labels x hmem)
    have hm := Nat.add_mod (labels.sum-x) x d
    rw [he, hrest x hmem, Nat.zero_add, Nat.mod_mod] at hm
    exact hm.symm
  have hs : (labels.length*g) % d = g := (sumModConstant d g labels hx).symm
  have he := Nat.mod_add_div (labels.length*g) d
  rw [hs] at he
  have hm : (labels.length-1)*g + g = labels.length*g := by
    have h := congrArg (fun n : Nat => n*g) (show labels.length-1+1=labels.length by omega)
    simpa [Nat.add_mul] using h
  have hdiv : d ∣ (labels.length-1)*g := by
    refine ⟨(labels.length*g)/d, ?_⟩
    omega
  exact Nat.Coprime.dvd_of_dvd_mul_right hunit hdiv

/-- Conversely equal unit labels give the desired identity of every deleted
    factor sum when d divides r-1. The proof does not assert analytic existence. -/
theorem arityIdentityColor (d r g : Nat) (hr : 0 < r) (hd : d ∣ r-1) :
    ((r-1)*g) % d = 0 ∧ (r*g) % d = g % d := by
  have hdiv : d ∣ (r-1)*g := by
    obtain ⟨k,hk⟩ := hd
    refine ⟨k*g, ?_⟩
    rw [hk,Nat.mul_assoc]
  have hm := Nat.mod_eq_zero_of_dvd hdiv
  refine ⟨hm,?_⟩
  have he : (r-1)*g+g = r*g := by
    have h := congrArg (fun n : Nat => n*g) (show r-1+1=r by omega)
    simpa [Nat.add_mul] using h
  rw [← he,Nat.add_mod,hm,Nat.zero_add,Nat.mod_mod]

#print axioms filterPartition
#print axioms rowBound
#print axioms sumRowsBound
#print axioms quarterArithmetic
#print axioms finiteOrbitCap
#print axioms compatibleOfAboveQuarter
#print axioms quarterEquality
#print axioms extendState
#print axioms unboundedRectangle
#print axioms labelLeSum
#print axioms sumModConstant
#print axioms arityUnitCongruence
#print axioms arityIdentityColor

end Quarter91
