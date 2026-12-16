import Std

set_option warningAsError true

namespace ConcretePresentable52

/-- Boolean syntax for finite rational interval unions, interpreted on [0,1].
    Endpoints have independent open/closed flags. Boolean operations preserve
    finite rational interval unions (possibly including endpoint singletons).
    Using syntax rather than an extensional quotient gives algorithms at least
    as much information as ordinary presentable-set queries. -/
inductive Query where
  | empty
  | interval (lo hi : Rat) (leftClosed rightClosed : Bool)
  | union (a b : Query)
  | inter (a b : Query)
  | compl (a : Query)
  deriving Repr

def member : Query → Rat → Bool
  | .empty, _ => false
  | .interval l r lc rc, x =>
      (if lc then decide (l ≤ x) else decide (l < x)) &&
      (if rc then decide (x ≤ r) else decide (x < r))
  | .union a b, x => member a x || member b x
  | .inter a b, x => member a x && member b x
  | .compl a, x => !member a x

/-- Ignore nonpositive endpoints; positive endpoints constrain a common
    nonempty interval immediately to the right of zero. -/
def endpointCut (r : Rat) : Rat := if 0 < r then r else 1

def cut : Query → Rat
  | .empty => 1
  | .interval l r _ _ => min 1 (min (endpointCut l) (endpointCut r))
  | .union a b => min (cut a) (cut b)
  | .inter a b => min (cut a) (cut b)
  | .compl a => cut a

theorem endpointCut_pos (r : Rat) : 0 < endpointCut r := by
  unfold endpointCut
  split <;> grind

theorem cut_bounds (q : Query) : 0 < cut q ∧ cut q ≤ 1 := by
  induction q with
  | empty => exact ⟨by decide, by decide⟩
  | interval l r lc rc =>
    have hl := endpointCut_pos l
    have hr := endpointCut_pos r
    simp only [cut]
    grind
  | union a b ha hb => simp only [cut]; grind
  | inter a b ha hb => simp only [cut]; grind
  | compl a ha => exact ha

/-- Every comparison with an endpoint is constant on its small positive cell. -/
theorem endpoint_agreement (r x y : Rat)
    (hx : 0 < x) (hy : 0 < y)
    (hxr : x < endpointCut r) (hyr : y < endpointCut r) :
    (r ≤ x ↔ r ≤ y) ∧ (r < x ↔ r < y) ∧
    (x ≤ r ↔ y ≤ r) ∧ (x < r ↔ y < r) := by
  unfold endpointCut at hxr hyr
  by_cases hr : 0 < r <;> simp [hr] at hxr hyr <;> grind

theorem query_agreement (q : Query) (x y : Rat)
    (hx : 0 < x) (hy : 0 < y) (hxc : x < cut q) (hyc : y < cut q) :
    member q x = member q y := by
  induction q with
  | empty => rfl
  | interval l r lc rc =>
    simp only [cut] at hxc hyc
    have hl := endpoint_agreement l x y hx hy (by grind) (by grind)
    have hr := endpoint_agreement r x y hx hy (by grind) (by grind)
    cases lc <;> cases rc <;> simp [member, hl.1, hl.2.1, hr.2.2.1, hr.2.2.2]
  | union a b ha hb =>
    simp only [cut] at hxc hyc
    simp only [member, ha (by grind) (by grind), hb (by grind) (by grind)]
  | inter a b ha hb =>
    simp only [cut] at hxc hyc
    simp only [member, ha (by grind) (by grind), hb (by grind) (by grind)]
  | compl a ha => simp only [member, ha hxc hyc]

def listCut : List Query → Rat
  | [] => 1
  | q :: qs => min (cut q) (listCut qs)

theorem listCut_bounds (qs : List Query) : 0 < listCut qs ∧ listCut qs ≤ 1 := by
  induction qs with
  | nil => exact ⟨by decide, by decide⟩
  | cons q qs ih =>
    have h := cut_bounds q
    simp only [listCut]
    grind

theorem list_agreement (qs : List Query) (x y : Rat)
    (hx : 0 < x) (hy : 0 < y) (hxc : x < listCut qs) (hyc : y < listCut qs) :
    ∀ q ∈ qs, member q x = member q y := by
  induction qs with
  | nil => simp
  | cons a as ih =>
    simp only [listCut] at hxc hyc
    intro q hq
    simp only [List.mem_cons] at hq
    rcases hq with h | h
    · subst q; exact query_agreement a x y hx hy (by grind) (by grind)
    · exact ih (by grind) (by grind) q h

/-- Concrete twin points strictly inside the domain, obtained using only
    the finitely many rational endpoints of the queried formulas. -/
theorem concrete_twins (qs : List Query) :
    ∃ x y : Rat, 0 < x ∧ x < y ∧ y < 1 ∧ ∀ q ∈ qs, member q x = member q y := by
  obtain ⟨hp, h1⟩ := listCut_bounds qs
  let x := listCut qs / 3
  let y := listCut qs * 2 / 3
  have hx : 0 < x := by dsimp [x]; grind
  have hxy : x < y := by dsimp [x, y]; grind
  have hy : 0 < y := by grind
  have hy1 : y < 1 := by dsimp [y]; grind
  have hxc : x < listCut qs := by dsimp [x]; grind
  have hyc : y < listCut qs := by dsimp [y]; grind
  exact ⟨x, y, hx, hxy, hy1, list_agreement qs x y hx hy hxc hyc⟩

/-- A rational multiple of a difference of two Dirac measures. -/
def bit (b : Bool) : Rat := if b then 1 else 0

def diracDiff (M x y : Rat) (q : Query) : Rat :=
  M * (bit (member q x) - bit (member q y))

def SameSet (q r : Query) : Prop :=
  ∀ x : Rat, 0 ≤ x → x ≤ 1 → member q x = member r x

def ValidOracle (M : Rat) (f : Query → Rat) : Prop :=
  f .empty = 0 ∧ f (.compl .empty) = 0 ∧
  (∀ q, -M ≤ f q ∧ f q ≤ M) ∧
  (∀ a b, f (.union a b) + f (.inter a b) = f a + f b) ∧
  (∀ q r, SameSet q r → f q = f r)

theorem dirac_valid (M x y : Rat) (hM : 0 ≤ M)
    (hx0 : 0 ≤ x) (hx1 : x ≤ 1) (hy0 : 0 ≤ y) (hy1 : y ≤ 1) :
    ValidOracle M (diracDiff M x y) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · simp [diracDiff, member, bit, Rat.sub_self, Rat.mul_zero]
  · simp [diracDiff, member, bit, Rat.sub_self, Rat.mul_zero]
  · intro q
    unfold diracDiff bit
    cases member q x <;> cases member q y <;> simp <;> grind
  · intro a b
    simp only [diracDiff, member]
    generalize member a x = ax
    generalize member a y = ay
    generalize member b x = bx
    generalize member b y = byy
    cases ax <;> cases ay <;> cases bx <;> cases byy <;> simp [bit] <;> grind
  · intro q r h
    unfold diracDiff
    rw [h x hx0 hx1, h y hy0 hy1]

theorem dirac_zero (M x y : Rat) (q : Query)
    (h : member q x = member q y) : diracDiff M x y q = 0 := by
  simp [diracDiff, h, Rat.sub_self, Rat.mul_zero]

theorem dirac_attained (M x y : Rat) (hxy : x < y) (hy1 : y < 1) :
    ∃ q : Query, diracDiff M x y q = -M := by
  let c := (x+y)/2
  have hxc : x < c := by dsimp [c]; grind
  have hcy : c ≤ y := by dsimp [c]; grind
  have hn : ¬ c ≤ x := by grind
  refine ⟨.interval c 1 true false, ?_⟩
  simp [diracDiff, member, bit, hn, hcy, hy1]
  grind

/-- Response-dependent adaptive machines; internal state may encode arbitrary
    computation. The only termination assumption is a finite zero run. -/
structure Machine (S : Type) where
  action : S → Sum Query Query
  next : S → Rat → S

inductive Run {S : Type} (m : Machine S) (f : Query → Rat) :
    S → List Query → Query → Prop where
  | stop {s q} : m.action s = .inr q → Run m f s [] q
  | ask {s q qs out} : m.action s = .inl q →
      Run m f (m.next s (f q)) qs out → Run m f s (q :: qs) out

theorem replay {S : Type} {m : Machine S} {f g : Query → Rat}
    {s : S} {qs : List Query} {out : Query} (h : Run m f s qs out)
    (same : ∀ q ∈ qs, f q = g q) : Run m g s qs out := by
  induction h with
  | stop h => exact .stop h
  | @ask s q qs out h _ ih =>
    apply Run.ask h
    rw [← same q (by simp)]
    exact ih (fun q hq => same q (by simp [hq]))

/-- Concrete finite rational-interval theorem. No abstract separation or
    infinitude axiom is assumed: witnesses and separating interval are explicit.
    The adversary is extensional, modular, bounded, and has total zero. -/
theorem concrete_adversary {S : Type} (m : Machine S) (s : S)
    (qs : List Query) (out : Query) (run : Run m (fun _ => 0) s qs out)
    (M : Rat) (hM : 0 ≤ M) :
    ∃ f : Query → Rat, ValidOracle M f ∧ Run m f s qs out ∧ f out = 0 ∧
      (∃ q, f q = -M) := by
  obtain ⟨x,y,hx,hxy,hy,he⟩ := concrete_twins (out :: qs)
  have hz : ∀ q ∈ out :: qs, diracDiff M x y q = 0 :=
    fun q hq => dirac_zero M x y q (he q hq)
  refine ⟨diracDiff M x y, dirac_valid M x y hM (by grind) (by grind) (by grind) (by grind),
    ?_, hz out (by simp), dirac_attained M x y hxy hy⟩
  apply replay run
  intro q hq
  symm
  exact hz q (by simp [hq])

/-- Literal impossibility for every nonnegative rational tolerance, with
    an explicit choice of scale. For a real tolerance choose a rational M
    larger than it; rational-valued oracles form a subclass of real ones. -/
theorem no_finite_approximation {S : Type} (m : Machine S) (s : S) (eps : Rat)
    (he : 0 ≤ eps) (ht : ∃ qs out, Run m (fun _ => 0) s qs out) :
    ¬ (∀ f, ValidOracle (eps+1) f → ∀ qs out, Run m f s qs out →
      ∀ q, f out ≤ f q + eps) := by
  intro h
  obtain ⟨qs,out,hr⟩ := ht
  obtain ⟨f,hf,hr',hz,q,hq⟩ := concrete_adversary m s qs out hr (eps+1) (by grind)
  have hb := h f hf qs out hr' q
  rw [hz, hq] at hb
  grind

#print axioms cut_bounds
#print axioms endpoint_agreement
#print axioms query_agreement
#print axioms concrete_twins
#print axioms dirac_valid
#print axioms dirac_attained
#print axioms replay
#print axioms concrete_adversary
#print axioms no_finite_approximation

end ConcretePresentable52
