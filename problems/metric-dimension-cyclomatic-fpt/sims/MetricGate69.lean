import Std

namespace MetricGate69

universe u
variable {V : Type u}

/-- An undirected unit graph; no metric assumed. -/
structure Graph (V : Type u) where
  adj : V → V → Prop
  symm : ∀ {x y}, adj x y → adj y x

/-- Literal unit-edge walks, indexed by their actual length. -/
inductive Walk (G : Graph V) : V → V → Nat → Prop
  | nil (x) : Walk G x x 0
  | cons {x y z n} : G.adj x y → Walk G y z n → Walk G x z (n+1)

namespace Walk
variable {G : Graph V}

theorem append {x y z m n} (p : Walk G x y m) (q : Walk G y z n) :
    Walk G x z (m+n) := by
  induction p with
  | nil x => simpa using q
  | cons e _ ih =>
    simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using Walk.cons e (ih q)

theorem reverse {x y n} (p : Walk G x y n) : Walk G y x n := by
  induction p with
  | nil x => exact Walk.nil x
  | cons e _ ih =>
    simpa using append ih (Walk.cons (G.symm e) (Walk.nil _))

/-- The actual graph-path distance is bounded below by every edge-Lipschitz height. -/
theorem potential {x y n} (p : Walk G x y n) (h : V → Int)
    (hl : ∀ {v w}, G.adj v w → h v - h w ≤ 1) : h x - h y ≤ (n:Int) := by
  induction p with
  | nil => simp
  | cons e _ ih =>
    have he := hl e
    omega

end Walk

/-- A graph-distance function specified by a shortest literal walk and minimality.
    These two conditions characterize the ordinary unweighted shortest-path metric. -/
structure Shortest (G : Graph V) where
  d : V → V → Nat
  attained : ∀ x y, Walk G x y (d x y)
  minimal : ∀ {x y n}, Walk G x y n → d x y ≤ n

namespace Shortest
variable {G : Graph V} (D : Shortest G)

theorem triangle (x y z : V) : D.d x z ≤ D.d x y + D.d y z :=
  D.minimal (Walk.append (D.attained x y) (D.attained y z))

theorem symm (x y : V) : D.d x y = D.d y x := by
  apply Nat.le_antisymm
  · exact D.minimal (Walk.reverse (D.attained y x))
  · exact D.minimal (Walk.reverse (D.attained x y))

theorem self (x : V) : D.d x x = 0 := by
  have := D.minimal (Walk.nil (G := G) x)
  omega

theorem potential (h : V → Int) (hl : ∀ {v w}, G.adj v w → h v-h w ≤ 1)
    (x y : V) : h x-h y ≤ (D.d x y : Int) :=
  Walk.potential (D.attained x y) h hl

end Shortest

/-- A walk which stays in the indicated region (including its endpoints). -/
inductive InWalk (G : Graph V) (R : V → Prop) : V → V → Nat → Prop
  | nil {x} : R x → InWalk G R x x 0
  | cons {x y z n} : R x → G.adj x y → InWalk G R y z n → InWalk G R x z (n+1)

namespace InWalk
variable {G : Graph V} {R : V → Prop}

theorem plain {x y n} (p : InWalk G R x y n) : Walk G x y n := by
  induction p with
  | nil _ => exact Walk.nil _
  | cons _ e _ ih => exact Walk.cons e ih

theorem potential {x y n} (p : InWalk G R x y n) (f : V → Int)
    (hl : ∀ {v w}, R v → R w → G.adj v w → f v - f w ≤ 1) :
    f x-f y ≤ (n:Int) := by
  induction p with
  | nil => simp
  | @cons x y z n hv e q ih =>
    have hw : R y := by cases q <;> assumption
    have he := hl hv hw e
    omega

end InWalk

/-- The first exit from an interior region has a boundary endpoint.  The prefix
    remains in interior ∪ gates; the suffix is an unrestricted literal walk.
    In particular this lemma is not a distance formula assumed as an axiom. -/
theorem first_exit {G : Graph V} (I B : V → Prop)
    (border : ∀ {v w}, I v → G.adj v w → ¬ I w → B w)
    {x y n} (p : Walk G x y n) (hx : I x) (hy : ¬ I y) :
    ∃ b m l, B b ∧ InWalk G (fun v => I v ∨ B v) x b m ∧
      Walk G b y l ∧ n = m+l := by
  induction p with
  | nil x => exact False.elim (hy hx)
  | @cons x w y n e q ih =>
    by_cases hw : I w
    · obtain ⟨b,m,l,hb,pre,suf,hn⟩ := ih hw hy
      exact ⟨b,m+1,l,hb,InWalk.cons (Or.inl hx) e pre,suf,by omega⟩
    · have hb := border hx e hw
      exact ⟨w,1,n,hb,InWalk.cons (Or.inl hx) e (InWalk.nil (Or.inr hb)),q,by omega⟩

/-- A certified gate formula: lower bounds on the restricted prefix, plus one
    explicit attaining route, prove the exact full-graph distance. -/
theorem gate_exact {G : Graph V} (D : Shortest G) (I B : V → Prop)
    (border : ∀ {v w}, I v → G.adj v w → ¬ I w → B w)
    {x y : V} (hx : I x) (hy : ¬ I y) (v : Nat)
    (lower : ∀ b m, B b → InWalk G (fun w => I w ∨ B w) x b m →
       v ≤ m + D.d b y)
    (upper : Walk G x y v) : D.d x y = v := by
  apply Nat.le_antisymm (D.minimal upper)
  obtain ⟨b,m,l,hb,pre,suf,he⟩ := first_exit I B border (D.attained x y) hx hy
  have hl := lower b m hb pre
  have hs := D.minimal suf
  omega

/-- Same-height guards in a radial graph: equality with the height lower bound
    means every step rises by exactly one. This is an actual walk statement. -/
theorem height_tight_first {G : Graph V} (h : V → Int)
    (lip : ∀ {v w}, G.adj v w → h w - h v ≤ 1)
    {x y z n} (e : G.adj x y) (q : Walk G y z n)
    (tight : h z - h x = (n:Int)+1) : h y - h x = 1 := by
  have he := lip e
  have hq := Walk.potential q (fun v => -h v) (by intro a b hab; have := lip hab; omega)
  omega

/-- At a collision between different attachment roots, every penalty vanishes.
    All arithmetic is on the signed integer distance expression, never Nat subtraction.
    This form is independent of the number of marks. -/
theorem no_penalties {Mark : Type} (P Q : V) (hpq : P ≠ Q)
    (D : V → V → Int) (tri : ∀ a b c, D a c ≤ D a b + D b c)
    (sym : ∀ a b, D a b = D b a) (zero : ∀ a, D a a = 0)
    (r : Mark → V) (i j : Int) (ep eq : Mark → Int)
    (nonnegp : ∀ s, 0 ≤ ep s) (nonnegq : ∀ s, 0 ≤ eq s)
    (localp : ∀ s, r s ≠ P → ep s = 0)
    (localq : ∀ s, r s ≠ Q → eq s = 0)
    (outsidep : ∃ t, r t ≠ P) (outsideq : ∃ t, r t ≠ Q)
    (tie : ∀ s, i + D P (r s) - ep s = j + D Q (r s) - eq s) :
    (∀ s, ep s = 0) ∧ (∀ s, eq s = 0) := by
  constructor
  · intro s
    by_cases h : r s = P
    · have hq : r s ≠ Q := by intro hh; exact hpq (h.symm.trans hh)
      have hqs := localq s hq
      have hs := tie s
      rw [h, zero, sym Q P, hqs] at hs
      obtain ⟨t,ht⟩ := outsidep
      have ht1 := tie t
      have ht2 := localp t ht
      have ht3 := nonnegq t
      have ht4 := tri Q P (r t)
      rw [sym Q P] at ht4
      have hs0 := nonnegp s
      omega
    · exact localp s h
  · intro s
    by_cases h : r s = Q
    · have hp : r s ≠ P := by intro hh; exact hpq (hh.symm.trans h)
      have hps := localp s hp
      have hs := tie s
      rw [h, zero, hps] at hs
      obtain ⟨t,ht⟩ := outsideq
      have ht1 := tie t
      have ht2 := localq t ht
      have ht3 := nonnegp t
      have ht4 := tri P Q (r t)
      have hs0 := nonnegq s
      omega
    · exact localq s h

/-- The distance assumed in Shortest exists for every connected unit graph,
    even without a finiteness hypothesis. -/
theorem least_nat (P : Nat → Prop) {n : Nat} (hn : P n) :
    ∃ m, P m ∧ ∀ l, P l → m ≤ l := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : ∃ l, l < n ∧ P l
    · obtain ⟨l,hlt,hl⟩ := h
      exact ih l hlt hl
    · refine ⟨n,hn,?_⟩
      intro l hl
      apply Nat.le_of_not_gt
      intro hle
      exact h ⟨l,by omega,hl⟩

noncomputable def shortestOfConnected (G : Graph V)
    (conn : ∀ x y, ∃ n, Walk G x y n) : Shortest G := by
  have least (x y : V) : ∃ m, Walk G x y m ∧ ∀ l, Walk G x y l → m ≤ l := by
    obtain ⟨n,hn⟩ := conn x y
    exact least_nat _ hn
  exact {
    d := fun x y => Classical.choose (least x y)
    attained := fun x y => (Classical.choose_spec (least x y)).1
    minimal := fun {x y n} hn => (Classical.choose_spec (least x y)).2 n hn }

/-- Separation by equal-height profiles, with the height anchored at a mark.
    Integer heights and depths keep this valid for doubled geometric distances. -/
theorem exposed_tie_iff {Mark : Type} {G : Graph V} (D : Shortest G)
    (O P Q : V) (r : Mark → V) (i j : Int)
    (anchor : ∃ s, r s = O) :
    (∀ s, i+(D.d P (r s):Int) = j+(D.d Q (r s):Int)) ↔
    (i+(D.d P O:Int) = j+(D.d Q O:Int)) ∧
      (∀ s, (D.d P (r s):Int)-(D.d P O:Int) =
        (D.d Q (r s):Int)-(D.d Q O:Int)) := by
  constructor
  · intro h
    obtain ⟨s,hs⟩ := anchor
    have h₀ := h s
    rw [hs] at h₀
    exact ⟨h₀,fun t => by have ht := h t; omega⟩
  · intro ⟨h₀,h⟩ t
    have ht := h t
    omega

/-- Intersection of closed integer depth intervals is exactly realizability of
    a common global height by vertices of two pendant paths. -/
theorem interval_exposure (h₁ h₂ l₁ l₂ : Int) (hl₁ : 0 ≤ l₁) (hl₂ : 0 ≤ l₂) :
    (∃ i j : Int, 0 ≤ i ∧ i ≤ l₁ ∧ 0 ≤ j ∧ j ≤ l₂ ∧ h₁+i = h₂+j) ↔
      h₁ ≤ h₂+l₂ ∧ h₂ ≤ h₁+l₁ := by
  constructor
  · rintro ⟨i,j,hi,hii,hj,hjj,h⟩
    omega
  · intro ⟨h12,h21⟩
    by_cases h : h₁ ≤ h₂
    · exact ⟨h₂-h₁,0,by omega,by omega,by omega,hl₂,by omega⟩
    · exact ⟨0,h₁-h₂,by omega,hl₁,by omega,by omega,by omega⟩

/-- The lower bound for walks which visit a low separator, including distinct
    endpoints of equal height.  r is the actual length before the visit. -/
theorem low_separator {G : Graph V} (h : V → Int)
    (lip : ∀ {v w}, G.adj v w → h v - h w ≤ 1)
    {x b y : V} {m n : Nat} (p : Walk G x b m) (q : Walk G b y n)
    (k : Int) (hb : h b ≤ k) : h x+h y-2*k ≤ (m:Int)+(n:Int) := by
  have hx := Walk.potential p h lip
  have hy := Walk.potential q.reverse h lip
  omega

#print axioms Walk.append
#print axioms Walk.reverse
#print axioms Walk.potential
#print axioms Shortest.triangle
#print axioms Shortest.symm
#print axioms Shortest.self
#print axioms Shortest.potential
#print axioms InWalk.plain
#print axioms InWalk.potential
#print axioms first_exit
#print axioms gate_exact
#print axioms height_tight_first
#print axioms no_penalties
#print axioms least_nat
#print axioms shortestOfConnected
#print axioms exposed_tie_iff
#print axioms interval_exposure
#print axioms low_separator

end MetricGate69
