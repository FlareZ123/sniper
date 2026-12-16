import Std

namespace OneHeavy54

def maj (a b c : Bool) : Bool := (a && b) || (a && c) || (b && c)

def BMaj {I : Type} (a b c : I → Bool) : I → Bool := fun i => maj (a i) (b i) (c i)

/-- An interior point permits either endpoint completion, but endpoints
    permit only their own bits. -/
def allowed {P : Type} (bot top p : P) (b : Bool) : Prop :=
  if b then p ≠ bot else p ≠ top

/-- A bottom-rooted lattice median can be completed by endpoint bits
    to give either allowed completion of the meet. -/
theorem meet_complete {P : Type} (bot top : P) (m : P → P → P)
    (hne : bot ≠ top)
    (mb : ∀ a b, a = bot ∨ b = bot → m a b = bot)
    (mt : ∀ a b, m a b = top ↔ a = top ∧ b = top)
    (a b : P) (z : Bool) (hz : allowed bot top (m a b) z) :
    ∃ x y : Bool, allowed bot top a x ∧ allowed bot top b y ∧ maj false x y = z := by
  cases z with
  | false =>
    have h : ¬ (a = top ∧ b = top) := fun h => hz ((mt a b).2 h)
    by_cases ha : a = top
    · have hb : b ≠ top := fun hb => h ⟨ha,hb⟩
      exact ⟨true,false,by simp [allowed,ha,Ne.symm hne],hb,rfl⟩
    · by_cases hb : b = top
      · exact ⟨false,true,ha,by simp [allowed,hb,Ne.symm hne],rfl⟩
      · exact ⟨false,false,ha,hb,rfl⟩
  | true =>
    have ha : a ≠ bot := fun h => hz (mb a b (Or.inl h))
    have hb : b ≠ bot := fun h => hz (mb a b (Or.inr h))
    exact ⟨true,true,ha,hb,rfl⟩

/-- The dual top-rooted completion. -/
theorem join_complete {P : Type} (bot top : P) (j : P → P → P)
    (hne : bot ≠ top)
    (jt : ∀ a b, a = top ∨ b = top → j a b = top)
    (jb : ∀ a b, j a b = bot ↔ a = bot ∧ b = bot)
    (a b : P) (z : Bool) (hz : allowed bot top (j a b) z) :
    ∃ x y : Bool, allowed bot top a x ∧ allowed bot top b y ∧ maj true x y = z := by
  cases z with
  | false =>
    have ha : a ≠ top := fun h => hz (jt a b (Or.inl h))
    have hb : b ≠ top := fun h => hz (jt a b (Or.inr h))
    exact ⟨false,false,ha,hb,rfl⟩
  | true =>
    have h : ¬ (a = bot ∧ b = bot) := fun h => hz ((jb a b).2 h)
    by_cases ha : a = bot
    · have hb : b ≠ bot := fun hb => h ⟨ha,hb⟩
      exact ⟨false,true,by simp [allowed,ha,hne],hb,rfl⟩
    · by_cases hb : b = bot
      · exact ⟨true,false,ha,by simp [allowed,hb,hne],rfl⟩
      · exact ⟨true,true,ha,hb,rfl⟩

/-- Inflation replaces a heavy edge by a lattice only where both endpoints
    exist. The allowed-bit formulation makes the whole inflated hull
    closed under all root-selected meets and joins. -/
def inflated {P T : Type} (S : Bool → T → Prop) (bot top p : P) (t : T) : Prop :=
  ∀ b : Bool, allowed bot top p b → S b t

theorem inflated_closed {P I : Type} (S : Bool → (I → Bool) → Prop)
    (bot top : P) (m j : P → P → P) (hne : bot ≠ top)
    (mb : ∀ a b, a = bot ∨ b = bot → m a b = bot)
    (mt : ∀ a b, m a b = top ↔ a = top ∧ b = top)
    (jt : ∀ a b, a = top ∨ b = top → j a b = top)
    (jb : ∀ a b, j a b = bot ↔ a = bot ∧ b = bot)
    (med : ∀ x y z u v w, S x u → S y v → S z w → S (maj x y z) (BMaj u v w))
    (b : Bool) (a c : P) (t u v : I → Bool)
    (hr : S b t) (ha : inflated S bot top a u) (hc : inflated S bot top c v) :
    inflated S bot top (if b then j a c else m a c) (BMaj t u v) := by
  intro z hz
  cases b with
  | false =>
    obtain ⟨x,y,hx,hy,hxy⟩ := meet_complete bot top m hne mb mt a c z hz
    rw [← hxy]
    exact med false x y t u v hr (ha x hx) (hc y hy)
  | true =>
    obtain ⟨x,y,hx,hy,hxy⟩ := join_complete bot top j hne jt jb a c z hz
    rw [← hxy]
    exact med true x y t u v hr (ha x hx) (hc y hy)

/-- Boundary labels are geodesically convex inside each light layer. -/
theorem common_layer_interval {I : Type} (S : Bool → (I → Bool) → Prop)
    (med : ∀ x y z u v w, S x u → S y v → S z w → S (maj x y z) (BMaj u v w))
    (b : Bool) (u v t : I → Bool)
    (hu : S (!b) u) (hv : S (!b) v) (ht : S b t)
    (hb : BMaj u v t = t) : S (!b) t := by
  have h := med (!b) (!b) b u v t hu hv ht
  rw [hb] at h
  cases b <;> exact h

/-- If t is adjacent to a common-layer label c, a root agreeing with t
    on the differing coordinate selects precisely t from (t,c). -/
theorem adjacent_select {I : Type} (i : I) (r t c : I → Bool)
    (he : ∀ k, k ≠ i → t k = c k) (hi : r i = t i) : BMaj r t c = t := by
  funext k
  by_cases hk : k = i
  · subst k
    simp only [BMaj,hi]
    cases t i <;> cases c i <;> rfl
  · simp only [BMaj,← he k hk]
    cases r k <;> cases t k <;> rfl

/-- A fiber over a light label chosen by a bottom root is a down-set
    whenever it can be combined with a full common-layer slice. -/
theorem selected_lower_slice {P I : Type} (K : (I → Bool) → P → Prop)
    (m : P → P → P) (le : P → P → Prop)
    (absorb : ∀ a b, le b a → m a b = b)
    (r t c : I → Bool) (i : I)
    (he : ∀ k, k ≠ i → t k = c k) (hi : r i = t i)
    (full : ∀ p, K c p)
    (closed : ∀ a b, K t a → K c b → K (BMaj r t c) (m a b)) :
    ∀ a b, K t a → le b a → K t b := by
  intro a b ha hab
  have h := closed a b ha (full b)
  rw [adjacent_select i r t c he hi,absorb a b hab] at h
  exact h

/-- Dual fiber statement. -/
theorem selected_upper_slice {P I : Type} (K : (I → Bool) → P → Prop)
    (j : P → P → P) (le : P → P → Prop)
    (absorb : ∀ a b, le a b → j a b = b)
    (r t c : I → Bool) (i : I)
    (he : ∀ k, k ≠ i → t k = c k) (hi : r i = t i)
    (full : ∀ p, K c p)
    (closed : ∀ a b, K t a → K c b → K (BMaj r t c) (j a b)) :
    ∀ a b, K t a → le a b → K t b := by
  intro a b ha hab
  have h := closed a b ha (full b)
  rw [adjacent_select i r t c he hi,absorb a b hab] at h
  exact h

/-- At one residual level, two common-layer slices must coincide:
    the two endpoint roots at the destination label supply absorption. -/
theorem slices_equal {P : Type} (A B : P → Prop) (m j : P → P → P)
    (a0 b0 : P) (ha0 : A a0) (hb0 : B b0)
    (absorb : ∀ a b, j a (m a b) = a)
    (abm : ∀ a b, A a → B b → B (m a b))
    (abj : ∀ a b, A a → B b → B (j a b))
    (bam : ∀ a b, B a → A b → A (m a b))
    (baj : ∀ a b, B a → A b → A (j a b)) : ∀ p, A p ↔ B p := by
  intro p
  constructor
  · intro hp
    have h := abj p (m p b0) hp (abm p b0 hp hb0)
    rwa [absorb] at h
  · intro hp
    have h := baj p (m p a0) hp (bam p a0 hp ha0)
    rwa [absorb] at h

/-- The exact one-heavy scalar optimization, after subtracting the
    obligatory thin inflated hull size. -/
theorem two_weight_threshold (c : Nat) :
    (c < 6 → c < 6 ∧ min 6 c = c) ∧
    (c = 6 → min 6 c = 6) ∧
    (6 < c → 6 < c ∧ min 6 c = 6) := by omega

theorem higher_weight_threshold (c : Nat) :
    (c < 3 → 2*c < c+3 ∧ 2*c < 6 ∧ min 6 (min (c+3) (2*c)) = 2*c) ∧
    (c = 3 → 2*c = c+3 ∧ c+3 = 6 ∧ min 6 (min (c+3) (2*c)) = 6) ∧
    (3 < c → 6 < c+3 ∧ 6 < 2*c ∧ min 6 (min (c+3) (2*c)) = 6) := by omega

/-- A strictly larger base cannot attain equality (positive multiplicity). -/
theorem surplus_strict (c d x : Nat) (hc : 0 < c) (hd : 0 < d) : x < x+c*d := by
  have hp := Nat.mul_pos hc hd
  omega

/-- Lower bound using the complete local rank-layer tradeoff, expressed
    as surplus d above the thin hull and extras L outside it. -/
theorem rank_two_cost (c d L : Nat) (hc : 0 < c)
    (h0 : d = 0 → 6 ≤ L) :
    min 6 c ≤ c*d+L := by
  by_cases h : d=0
  · simp [h]; omega
  · have hm : c*1 ≤ c*d := Nat.mul_le_mul_left c (by omega)
    simp at hm
    omega

theorem higher_rank_cost (c d L : Nat) (hc : 0 < c)
    (h0 : d = 0 → 6 ≤ L) (h1 : d = 1 → 3 ≤ L) :
    min 6 (min (c+3) (2*c)) ≤ c*d+L := by
  by_cases h : d=0
  · simp [h]; omega
  by_cases h' : d=1
  · simp [h']; omega
  have hm : c*2 ≤ c*d := Nat.mul_le_mul_left c (by omega)
  rw [Nat.mul_comm c 2] at hm
  omega

#print axioms meet_complete
#print axioms join_complete
#print axioms inflated_closed
#print axioms common_layer_interval
#print axioms adjacent_select
#print axioms selected_lower_slice
#print axioms selected_upper_slice
#print axioms slices_equal
#print axioms two_weight_threshold
#print axioms higher_weight_threshold
#print axioms surplus_strict
#print axioms rank_two_cost
#print axioms higher_rank_cost

end OneHeavy54
