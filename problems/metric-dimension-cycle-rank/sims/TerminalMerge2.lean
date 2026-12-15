import Std

namespace TerminalMerge2

-- Combinatorial root propagation: good is a sink with just one omitted parent;
-- link joins the two omitted parents of a sink. rank is distance to the chosen
-- root(s) of the quotient spanning forest.
theorem closed_reaches_root {V : Type} (root good closed : V → Prop)
    (rank : V → Nat) (link : V → V → Prop)
    (step : ∀ v, ¬ root v → ∃ w, rank w < rank v ∧ (good v ∨ link v w))
    (notPrivate : ∀ v, closed v → ¬ good v)
    (closedLink : ∀ v w, closed v → link v w → closed w)
    (v : V) (hv : closed v) : ∃ w, root w ∧ closed w := by
  by_cases hr : root v
  · exact ⟨v, hr, hv⟩
  · obtain ⟨w, hw, hp | hl⟩ := step v hr
    · exact False.elim (notPrivate v hv hp)
    · exact closed_reaches_root root good closed rank link step notPrivate closedLink w
        (closedLink v w hv hl)
termination_by rank v

theorem no_closed_with_private_roots {V : Type} (root good closed : V → Prop)
    (rank : V → Nat) (link : V → V → Prop)
    (step : ∀ v, ¬ root v → ∃ w, rank w < rank v ∧ (good v ∨ link v w))
    (notPrivate : ∀ v, closed v → ¬ good v)
    (closedLink : ∀ v w, closed v → link v w → closed w)
    (rootPrivate : ∀ v, root v → good v) (v : V) : ¬ closed v := by
  intro hv
  obtain ⟨w, hr, hc⟩ := closed_reaches_root root good closed rank link step notPrivate closedLink v hv
  exact notPrivate w hc (rootPrivate w hr)

theorem two_anchor_closed {V : Type} (root good closed : V → Prop)
    (rank : V → Nat) (link : V → V → Prop)
    (step : ∀ v, ¬ root v → ∃ w, rank w < rank v ∧ (good v ∨ link v w))
    (notPrivate : ∀ v, closed v → ¬ good v)
    (closedLink : ∀ v w, closed v → link v w → closed w)
    (a b : V) (roots : ∀ v, root v → v = a ∨ v = b)
    (ab : link a b) (ba : link b a) (v : V) (hv : closed v) : closed a ∧ closed b := by
  obtain ⟨w, hr, hc⟩ := closed_reaches_root root good closed rank link step notPrivate closedLink v hv
  rcases roots w hr with h | h
  · subst w; exact ⟨hc, closedLink a b hc ab⟩
  · subst w; exact ⟨closedLink b a hc ba, hc⟩

-- A region of omitted parents touched in both disjoint descendant subtrees is
-- closed under links and cannot have a good sink.
def Private {V Z : Type} (omitted : V → Prop) (inc : Z → V → Prop) (v : V) : Prop :=
  ∃ z, inc z v ∧ ∀ w, omitted w → inc z w → w = v

def Link {V Z : Type} (inc : Z → V → Prop) (v w : V) : Prop :=
  v ≠ w ∧ ∃ z, inc z v ∧ inc z w

theorem collision_region_closed {V Z : Type} (omitted region : V → Prop) (inc : Z → V → Prop)
    (sub : ∀ v, region v → omitted v)
    (cross : ∀ v z, region v → inc z v → ∃ t, region t ∧ t ≠ v ∧ inc z t)
    (two : ∀ z u v w, omitted u → omitted v → omitted w → inc z u → inc z v → inc z w →
        u ≠ v → w = u ∨ w = v)
    (v : V) (hv : region v) : ¬ Private omitted inc v ∧
      ∀ w, omitted w → Link inc v w → region w := by
  constructor
  · rintro ⟨z, hz, only⟩
    obtain ⟨t, ht, hne, hi⟩ := cross v z hv hz
    exact hne (only t (sub t ht) hi)
  · intro w hw ⟨hne, z, hzv, hzw⟩
    obtain ⟨t, ht, htv, hzt⟩ := cross v z hv hzv
    rcases two z v t w (sub v hv) (sub t ht) hw hzv hzt hzw (Ne.symm htv) with he | he
    · exact False.elim (hne he.symm)
    · simpa [he] using ht

-- Actual walks, rather than a pre-assumed distance code table.
inductive Walk {V : Type} (adj : V → V → Prop) : V → V → Nat → Prop where
  | nil (x : V) : Walk adj x x 0
  | cons {x y z : V} {n : Nat} : adj x y → Walk adj y z n → Walk adj x z (n+1)

def Rising {V : Type} (adj : V → V → Prop) (h : V → Int) (u v : V) : Prop :=
  adj u v ∧ h v = h u + 1

theorem walk_height_bound {V : Type} (adj : V → V → Prop) (h : V → Int)
    (edge : ∀ u v, adj u v → h v ≤ h u + 1) {x y : V} {n : Nat}
    (p : Walk adj x y n) : h y - h x ≤ (n : Int) := by
  induction p with
  | nil => simp
  | @cons u v w k e _ ih => have he := edge u v e; omega

theorem tight_walk_rising {V : Type} (adj : V → V → Prop) (h : V → Int)
    (edge : ∀ u v, adj u v → h v ≤ h u + 1) {x y : V} {n : Nat}
    (p : Walk adj x y n) (tight : h y - h x = (n : Int)) : Walk (Rising adj h) x y n := by
  induction p with
  | nil => exact Walk.nil _
  | @cons u v w k e path ih =>
    have he := edge u v e
    have hb := walk_height_bound adj h edge path
    have hstep : h v = h u + 1 := by omega
    have ht : h w - h v = (k : Int) := by omega
    exact Walk.cons ⟨e, hstep⟩ (ih ht)

theorem rising_walk_exact {V : Type} (adj : V → V → Prop) (h : V → Int)
    {x y : V} {n : Nat} (p : Walk (Rising adj h) x y n) : h y - h x = (n : Int) := by
  induction p with
  | nil => simp
  | @cons u v w k e _ ih => have he := e.2; omega

theorem rising_is_walk {V : Type} (adj : V → V → Prop) (h : V → Int)
    {x y : V} {n : Nat} (p : Walk (Rising adj h) x y n) : Walk adj x y n := by
  induction p with
  | nil => exact Walk.nil _
  | cons e _ ih => exact Walk.cons e.1 ih

theorem tight_distance_iff_rising {V : Type} (adj : V → V → Prop) (h : V → Int)
    (d : V → V → Nat) (edge : ∀ u v, adj u v → h v ≤ h u + 1)
    (shortest : ∀ x y, Walk adj x y (d x y))
    (minimal : ∀ x y n, Walk adj x y n → d x y ≤ n) (x y : V) :
    h y - h x = (d x y : Int) ↔ ∃ n, Walk (Rising adj h) x y n := by
  constructor
  · intro he; exact ⟨d x y, tight_walk_rising adj h edge (shortest x y) he⟩
  · rintro ⟨n, p⟩
    have he := rising_walk_exact adj h p
    have hl := walk_height_bound adj h edge (shortest x y)
    have hu := minimal x y n (rising_is_walk adj h p)
    omega

-- A unit-excess shortest walk has exactly one horizontal edge, with rising
-- prefix and suffix. This is the horizontal-only terminal-cone case.
theorem one_horizontal_walk {V : Type} (adj : V → V → Prop) (h : V → Int)
    (edge : ∀ u v, adj u v → h v ≤ h u + 1 ∧ h u ≤ h v + 1)
    {x y : V} {n : Nat} (p : Walk adj x y n) (excess : h y - h x + 1 = (n : Int)) :
    ∃ u v a b, Walk (Rising adj h) x u a ∧ adj u v ∧ h u = h v ∧
      Walk (Rising adj h) v y b ∧ a + 1 + b = n := by
  induction p with
  | nil => omega
  | @cons u v w k e path ih =>
    have he := edge u v e
    have hb := walk_height_bound adj h (fun a b e => (edge a b e).1) path
    by_cases hr : h v = h u + 1
    · have htail : h w - h v + 1 = (k : Int) := by omega
      obtain ⟨a,b,i,j, hp, hab, hh, hq, hn⟩ := ih htail
      exact ⟨a,b,i+1,j,Walk.cons ⟨e,hr⟩ hp,hab,hh,hq,by omega⟩
    · have hh : h u = h v := by omega
      have ht : h w - h v = (k : Int) := by omega
      exact ⟨u,v,0,k,Walk.nil _,e,hh,
        tight_walk_rising adj h (fun a b e => (edge a b e).1) path ht, by omega⟩

def CodeEqual {V : Type} (h : V → Int) (d : V → V → Int) (marked : V → Prop) (x y : V) : Prop :=
  ∀ s, marked s → d x s - h x = d y s - h y

theorem slack_one_equal_height {V : Type} (h : V → Int) (d : V → V → Int) (marked : V → Prop)
    (lower : ∀ x s, h s - h x ≤ d x s)
    (support : ∀ x, ∃ s, marked s ∧ d x s + h x ≤ h s + 1)
    {x y : V} (same : CodeEqual h d marked x y) : h x = h y := by
  obtain ⟨a, ha, hax⟩ := support x
  obtain ⟨b, hb, hby⟩ := support y
  have la := lower y a
  have lb := lower x b
  have ea := same a ha
  have eb := same b hb
  omega

theorem tight_mark_separates {V : Type} (h : V → Int) (d : V → V → Int) (marked : V → Prop)
    {x y s : V} (he : h x = h y) (hs : marked s)
    (tx : d x s = h s - h x) (ny : h s - h y < d y s) : ¬ CodeEqual h d marked x y := by
  intro hc
  have eq := hc s hs
  omega

#print axioms closed_reaches_root
#print axioms no_closed_with_private_roots
#print axioms two_anchor_closed
#print axioms collision_region_closed
#print axioms walk_height_bound
#print axioms tight_walk_rising
#print axioms rising_walk_exact
#print axioms rising_is_walk
#print axioms tight_distance_iff_rising
#print axioms one_horizontal_walk
#print axioms slack_one_equal_height
#print axioms tight_mark_separates

end TerminalMerge2
