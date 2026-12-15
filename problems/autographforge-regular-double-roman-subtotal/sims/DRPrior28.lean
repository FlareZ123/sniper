import Std

/-! Core-only formal proof of the elementary reduction from ordinary domination
    to double Roman domination and bipartite double covers. The external Paley
    existential-closure theorem supplies the avoidance hypothesis; it is not an
    axiom or theorem declared in this file. -/
namespace DRPrior28

variable {V : Type}

/-- The literal double Roman condition, including labels 0 and 1 and distinct
    2-neighbours. Nonnegative labels are naturals, bounded above by 3. -/
def DoubleRoman (adj : V → V → Prop) (f : V → Nat) : Prop :=
  ∀ v, f v ≤ 3 ∧
    (f v = 0 → (∃ u, adj v u ∧ f u = 3) ∨
      (∃ u w, u ≠ w ∧ adj v u ∧ adj v w ∧ f u = 2 ∧ f w = 2)) ∧
    (f v = 1 → ∃ u, adj v u ∧ 2 ≤ f u)

/-- A list represents its underlying vertex set; duplicates are allowed here.
    Requiring a lower bound for all such lists is equivalent to the usual
    cardinality bound, since duplicates can only increase length. -/
def Dominates (adj : V → V → Prop) (s : List V) : Prop :=
  ∀ v, v ∈ s ∨ ∃ u, u ∈ s ∧ adj v u

def high (verts : List V) (f : V → Nat) : List V :=
  verts.filter (fun v => decide (2 ≤ f v))

def weight (verts : List V) (f : V → Nat) : Nat := (verts.map f).sum

theorem high_dominates (adj : V → V → Prop) (verts : List V)
    (complete : ∀ v, v ∈ verts) (f : V → Nat) (hf : DoubleRoman adj f) :
    Dominates adj (high verts f) := by
  intro v
  have hm (u : V) (hu : 2 ≤ f u) : u ∈ high verts f := by
    simp [high, complete u, hu]
  by_cases hv : 2 ≤ f v
  · exact Or.inl (hm v hv)
  · right
    have hl := hf v
    rcases (show f v = 0 ∨ f v = 1 by omega) with hz | ho
    · rcases hl.2.1 hz with ⟨u, huv, h3⟩ | ⟨u, w, _, huv, _, h2, _⟩
      · exact ⟨u, hm u (by omega), huv⟩
      · exact ⟨u, hm u (by omega), huv⟩
    · obtain ⟨u, huv, h2⟩ := hl.2.2 ho
      exact ⟨u, hm u h2, huv⟩

theorem high_weight (verts : List V) (f : V → Nat) :
    2 * (high verts f).length ≤ weight verts f := by
  induction verts with
  | nil => simp [high, weight]
  | cons v vs ih =>
    by_cases h : 2 ≤ f v
    · simp [high, weight, h] at ih ⊢
      omega
    · simp [high, weight, h] at ih ⊢
      omega

/-- The familiar inequality gamma_dR >= 2 gamma, without first eliminating 1s. -/
theorem weight_of_dom_lower (adj : V → V → Prop) (verts : List V)
    (complete : ∀ v, v ∈ verts) (m : Nat)
    (lower : ∀ s, Dominates adj s → m ≤ s.length)
    (f : V → Nat) (hf : DoubleRoman adj f) : 2*m ≤ weight verts f := by
  have h := lower (high verts f) (high_dominates adj verts complete f hf)
  have w := high_weight verts f
  omega

/-- The non-neighbour consequence of k-existential closure. -/
def Avoids (adj : V → V → Prop) (k : Nat) : Prop :=
  ∀ s : List V, s.length ≤ k → ∃ v, v ∉ s ∧ ∀ u, u ∈ s → ¬ adj v u

theorem dom_lower_of_avoids (adj : V → V → Prop) (k : Nat)
    (ha : Avoids adj k) (s : List V) (hd : Dominates adj s) : k+1 ≤ s.length := by
  by_cases h : k+1 ≤ s.length
  · exact h
  · exfalso
    obtain ⟨v, hv, hn⟩ := ha s (by omega)
    rcases hd v with hm | ⟨u, hu, hab⟩
    · exact hv hm
    · exact hn u hu hab

/-- The usual bipartite double cover, with the two vertex parts indexed by Bool. -/
def coverAdj (adj : V → V → Prop) (x y : V × Bool) : Prop :=
  x.2 ≠ y.2 ∧ adj x.1 y.1

def coverVerts (verts : List V) : List (V × Bool) :=
  verts.flatMap (fun v => [(v, false), (v, true)])

theorem cover_complete (verts : List V) (complete : ∀ v, v ∈ verts) :
    ∀ x, x ∈ coverVerts verts := by
  rintro ⟨v, b⟩
  cases b <;> simp [coverVerts, complete v]

theorem cover_order (verts : List V) : (coverVerts verts).length = 2 * verts.length := by
  induction verts with
  | nil => simp [coverVerts]
  | cons v vs ih => simp [coverVerts] at ih ⊢; omega

theorem cover_bipartite (adj : V → V → Prop) (x y : V × Bool)
    (h : coverAdj adj x y) : x.2 ≠ y.2 := h.1

theorem cover_loopless (adj : V → V → Prop) (x : V × Bool) : ¬ coverAdj adj x x := by
  simp [coverAdj]

theorem cover_symmetric (adj : V → V → Prop) (sym : ∀ x y, adj x y → adj y x)
    (x y : V × Bool) (h : coverAdj adj x y) : coverAdj adj y x :=
  ⟨Ne.symm h.1, sym x.1 y.1 h.2⟩

/-- A dominating list in the cover projects to a dominating list in the base,
    of the same length (before optional duplicate removal). -/
theorem project_dom (adj : V → V → Prop) (s : List (V × Bool))
    (hd : Dominates (coverAdj adj) s) : Dominates adj (s.map Prod.fst) := by
  intro v
  rcases hd (v, false) with hv | ⟨u, hu, hadj⟩
  · left
    exact List.mem_map.mpr ⟨(v, false), hv, rfl⟩
  · right
    exact ⟨u.1, List.mem_map.mpr ⟨u, hu, rfl⟩, hadj.2⟩

theorem cover_dom_lower (adj : V → V → Prop) (m : Nat)
    (lower : ∀ s, Dominates adj s → m ≤ s.length)
    (s : List (V × Bool)) (hd : Dominates (coverAdj adj) s) : m ≤ s.length := by
  simpa using lower (s.map Prod.fst) (project_dom adj s hd)

/-- Number of cover neighbours equals the base count: of the two copies of
    each base neighbour, precisely the opposite-colour copy is adjacent. -/
def coverAdjB (adj : V → V → Bool) (x y : V × Bool) : Bool :=
  (x.2 != y.2) && adj x.1 y.1

theorem cover_degree (adj : V → V → Bool) (verts : List V) (v : V) (b : Bool) :
    (coverVerts verts).countP (coverAdjB adj (v,b)) = verts.countP (adj v) := by
  induction verts with
  | nil => simp [coverVerts]
  | cons x xs ih =>
    cases b <;> cases h : adj v x <;>
      simp [coverVerts, coverAdjB, h] at ih ⊢ <;> omega

/-- A nonempty Paley graph has order 2*d+1 and degree d. Thus the exact
    degree-sum thresholds are 3 (sub-total) and 2 (Slater). Its cover has
    order 4*d+2 and degree d, hence Slater 4 for d >= 2. Expressing the
    least threshold by its two sharp inequalities avoids any ceiling convention. -/
theorem degree_sum_thresholds (d : Nat) (hd : 2 ≤ d) :
    2*d < 2*d+1 ∧ 2*d+1 ≤ 3*d ∧
    d+1 < 2*d+1 ∧ 2*d+1 ≤ 2*(d+1) ∧
    3*(d+1) < 4*d+2 ∧ 4*d+2 ≤ 4*(d+1) := by omega

/-- Conditional only on the classical avoidance hypothesis, every labeling
    in the base and cover has weight >=18. The two AutoGraphForge RHS values
    for a Paley graph and its cover are 12 and 16, respectively. -/
theorem prior_refutations (adj : V → V → Prop) (verts : List V)
    (complete : ∀ v, v ∈ verts) (ha : Avoids adj 8) :
    (∀ f, DoubleRoman adj f → 2*3+6 < weight verts f) ∧
    (∀ f, DoubleRoman adj f → 4*3 < weight verts f) ∧
    (∀ f, DoubleRoman adj f → 3*2+3 < weight verts f) ∧
    (∀ f, DoubleRoman (coverAdj adj) f → 4*4 < weight (coverVerts verts) f) := by
  have lower := dom_lower_of_avoids adj 8 ha
  have base (f : V → Nat) (hf : DoubleRoman adj f) : 18 ≤ weight verts f :=
    weight_of_dom_lower adj verts complete 9 lower f hf
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro f hf; have h := base f hf; omega
  · intro f hf; have h := base f hf; omega
  · intro f hf; have h := base f hf; omega
  · intro f hf
    have h := weight_of_dom_lower (coverAdj adj) (coverVerts verts)
      (cover_complete verts complete) 9 (cover_dom_lower adj 9 lower) f hf
    omega

/-- A sharp degree-sum threshold is the least integer s whose total
    contribution s*d covers n. -/
def DegreeSumThreshold (n d s : Nat) : Prop :=
  n ≤ s*d ∧ ∀ t, t < s → t*d < n

theorem threshold_of_sharp (n d s : Nat) (hs : 0 < s)
    (lo : (s-1)*d < n) (hi : n ≤ s*d) : DegreeSumThreshold n d s := by
  refine ⟨hi, ?_⟩
  intro t ht
  exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right d (by omega)) lo

theorem exact_thresholds (d : Nat) (hd : 2 ≤ d) :
    DegreeSumThreshold (2*d+1) d 3 ∧
    DegreeSumThreshold (2*d+1) (d+1) 2 ∧
    DegreeSumThreshold (4*d+2) (d+1) 4 := by
  obtain ⟨a,b,c,e,g,h⟩ := degree_sum_thresholds d hd
  exact ⟨threshold_of_sharp _ _ _ (by decide) (by omega) b,
    threshold_of_sharp _ _ _ (by decide) (by omega) e,
    threshold_of_sharp _ _ _ (by decide) (by omega) h⟩

/-- The Boolean adjacency used for finite degree counts is exactly the
    proposition used in the domination theorem. -/
theorem coverAdjB_iff (adj : V → V → Bool) (x y : V × Bool) :
    coverAdjB adj x y = true ↔ coverAdj (fun v w => adj v w = true) x y := by
  rcases x with ⟨x,a⟩; rcases y with ⟨y,b⟩
  cases a <;> cases b <;> simp [coverAdjB, coverAdj]

theorem cover_nodup (verts : List V) (hn : verts.Nodup) :
    (coverVerts verts).Nodup := by
  induction verts with
  | nil => simp [coverVerts]
  | cons v vs ih =>
    rw [List.nodup_cons] at hn
    have h := ih hn.2
    simp [coverVerts] at h
    simp [coverVerts, List.nodup_cons, hn.1, h]

#print axioms exact_thresholds
#print axioms cover_nodup
#print axioms high_dominates
#print axioms high_weight
#print axioms cover_degree
#print axioms prior_refutations
end DRPrior28
