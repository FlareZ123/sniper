import Std

namespace CoarseClamp54

-- Only the lattice laws used by the reset/propagation argument.
structure Ops (A : Type) where
  meet : A → A → A
  join : A → A → A
  meet_idem : ∀ a, meet a a = a
  join_idem : ∀ a, join a a = a
  join_absorb : ∀ a b, join a (meet a b) = a
  join_absorb_right : ∀ a b, join (meet a b) b = b

-- Adjacent omitted labels: two endpoint masks transfer forward, and a
-- root with the opposite omitted bit transfers backward.
theorem transfer_gap {A : Type} (o : Ops A)
    (F G : A → Prop) (l u z : A)
    (hlu : F l ∧ F u) (hz : ¬ F z)
    (hm : o.meet u z = z) (hj : o.join l z = z)
    (nonempty : ∃ y, G y)
    (fm : ∀ x y, F x → G y → G (o.meet x y))
    (fj : ∀ x y, F x → G y → G (o.join x y))
    (back : (∀ x y, F x → G y → F (o.meet x y)) ∨
            (∀ x y, F x → G y → F (o.join x y))) :
    (∀ x, F x → G x) ∧ G l ∧ G u ∧ ¬ G z := by
  obtain ⟨y, hy⟩ := nonempty
  have sub : ∀ x, F x → G x := by
    intro x hx
    have h := fj x (o.meet x y) hx (fm x y hx hy)
    rwa [o.join_absorb] at h
  refine ⟨sub, sub l hlu.1, sub u hlu.2, ?_⟩
  intro hgz
  rcases back with h | h
  · have hh := h u z hlu.2 hgz
    exact hz (hm ▸ hh)
  · have hh := h l z hlu.1 hgz
    exact hz (hj ▸ hh)

-- A fixed missing interval point cannot survive finite descent toward
-- the representative edge's omitted coordinates.
theorem no_gap_descent {T : Type} (d : T → Nat) (Gap : T → Prop)
    (next : ∀ t, Gap t → ∃ t', d t' < d t ∧ Gap t') :
    ∀ t, ¬ Gap t := by
  have H : ∀ k : Nat, ∀ t, d t = k → ¬ Gap t := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro t ht hg
      obtain ⟨t', hlt, hg'⟩ := next t hg
      exact ih (d t') (by omega) t' rfl hg'
  intro t
  exact H (d t) t rfl

-- The other retained coordinates may use arbitrary, not necessarily
-- distributive, lattices. The two fixed median lifts agree off e.
def Mask {n : Nat} := Fin n → Bool

def masked {n : Nat} {A : Fin n → Type}
    (o : ∀ j, Ops (A j)) (r : @Mask n)
    (x y : ∀ j, A j) : ∀ j, A j :=
  fun j => if r j then (o j).join (x j) (y j)
           else (o j).meet (x j) (y j)

def partner {n : Nat} {A : Fin n → Type}
    (e : Fin n) (r : @Mask n) (lo hi : ∀ j, A j) : ∀ j, A j :=
  if r e then lo else hi

def resetStep {n : Nat} {A : Fin n → Type}
    (o : ∀ j, Ops (A j)) (e : Fin n) (r : @Mask n)
    (lo hi z : ∀ j, A j) : ∀ j, A j :=
  masked o r z (partner e r lo hi)

theorem partner_off {n : Nat} {A : Fin n → Type}
    (e j : Fin n) (r : @Mask n) (lo hi : ∀ j, A j)
    (h : ∀ i, i ≠ e → hi i = lo i) (hj : j ≠ e) :
    partner e r lo hi j = lo j := by
  unfold partner
  split
  · rfl
  · exact h j hj

theorem reset_preserves_e {n : Nat} {A : Fin n → Type}
    (o : ∀ j, Ops (A j)) (e : Fin n) (r : @Mask n)
    (lo hi z : ∀ j, A j) (p : A e) (hz : z e = p)
    (hle : (o e).join p (lo e) = p)
    (hhe : (o e).meet p (hi e) = p) :
    resetStep o e r lo hi z e = p := by
  unfold resetStep masked partner
  cases h : r e <;> simp [hz, hle, hhe]

theorem reset_preserves_matched {n : Nat} {A : Fin n → Type}
    (o : ∀ j, Ops (A j)) (e j : Fin n) (r : @Mask n)
    (lo hi z : ∀ j, A j) (hj : j ≠ e)
    (h : ∀ i, i ≠ e → hi i = lo i) (hz : z j = lo j) :
    resetStep o e r lo hi z j = lo j := by
  unfold resetStep masked
  rw [partner_off e j r lo hi h hj, hz]
  split
  · exact (o j).join_idem _
  · exact (o j).meet_idem _

theorem reset_pair_matches {n : Nat} {A : Fin n → Type}
    (o : ∀ j, Ops (A j)) (e j : Fin n) (r0 r1 : @Mask n)
    (lo hi z : ∀ j, A j) (hj : j ≠ e)
    (h : ∀ i, i ≠ e → hi i = lo i)
    (hr0 : r0 j = false) (hr1 : r1 j = true) :
    resetStep o e r1 lo hi (resetStep o e r0 lo hi z) j = lo j := by
  unfold resetStep masked
  rw [partner_off e j r1 lo hi h hj, partner_off e j r0 lo hi h hj]
  simp [hr0, hr1, (o j).join_absorb_right]

-- Full finite splicing into the desired median lift.
theorem reset_all {n : Nat} {A : Fin n → Type}
    (o : ∀ j, Ops (A j)) (e : Fin n)
    (Root : @Mask n → Prop) (F : (∀ j, A j) → Prop)
    (lo hi z : ∀ j, A j) (p : A e)
    (hlo : F lo) (hhi : F hi) (hz : F z) (hze : z e = p)
    (h : ∀ i, i ≠ e → hi i = lo i)
    (hle : (o e).join p (lo e) = p)
    (hhe : (o e).meet p (hi e) = p)
    (masks : ∀ j, (∃ r, Root r ∧ r j = false) ∧
                  (∃ r, Root r ∧ r j = true))
    (closed : ∀ r x y, Root r → F x → F y → F (masked o r x y)) :
    ∃ v, F v ∧ v e = p ∧ ∀ j, j ≠ e → v j = lo j := by
  have step_mem : ∀ r x, Root r → F x → F (resetStep o e r lo hi x) := by
    intro r x hr hx
    unfold resetStep
    apply closed r x _ hr hx
    unfold partner
    split <;> assumption
  have H : ∀ L : List (Fin n), ∃ v, F v ∧ v e = p ∧
      ∀ j, j ∈ L → j ≠ e → v j = lo j := by
    intro L
    induction L with
    | nil => exact ⟨z, hz, hze, by simp⟩
    | cons j L ih =>
      obtain ⟨v,hv,hve,hvL⟩ := ih
      by_cases hj : j = e
      · refine ⟨v,hv,hve,?_⟩
        intro i hi hine
        simp only [List.mem_cons] at hi
        rcases hi with rfl | hi
        · contradiction
        · exact hvL i hi hine
      · obtain ⟨⟨r0,hr0,h0⟩,⟨r1,hr1,h1⟩⟩ := masks j
        let v0 := resetStep o e r0 lo hi v
        let v1 := resetStep o e r1 lo hi v0
        have hv0 : F v0 := step_mem r0 v hr0 hv
        have hv1 : F v1 := step_mem r1 v0 hr1 hv0
        have he0 : v0 e = p := reset_preserves_e o e r0 lo hi v p hve hle hhe
        have he1 : v1 e = p := reset_preserves_e o e r1 lo hi v0 p he0 hle hhe
        refine ⟨v1,hv1,he1,?_⟩
        intro i hiL hine
        simp only [List.mem_cons] at hiL
        rcases hiL with rfl | hiL
        · exact reset_pair_matches o e i r0 r1 lo hi v hine h h0 h1
        · have heq0 : v0 i = lo i := reset_preserves_matched o e i r0 lo hi v hine h (hvL i hiL hine)
          exact reset_preserves_matched o e i r1 lo hi v0 hine h heq0
  obtain ⟨v,hv,hve,hall⟩ := H (List.finRange n)
  exact ⟨v,hv,hve,fun j hj => hall j (by simp) hj⟩

-- Cardinal accounting: the absent-incidence cost pays for singleton
-- covers; splitting crossing pairs is never more expensive than the
-- extra projection cardinality they force.
theorem cover_accounting (D n extra absent tau : Nat)
    (habs : absent ≤ extra) (htau : tau ≤ n + absent) :
    2*D + tau ≤ 2*D + n + extra := by omega

theorem crossing_pair_budget (k m colors : Nat)
    (hcolors : colors ≤ 2*m+1) :
    2*k + colors ≤ 2*k+4*m+1 := by omega

theorem matching_bound (D tau : Nat) (h : D ≤ tau) :
    3*D ≤ 2*D+tau := by omega

#print axioms transfer_gap
#print axioms no_gap_descent
#print axioms partner_off
#print axioms reset_preserves_e
#print axioms reset_preserves_matched
#print axioms reset_pair_matches
#print axioms reset_all
#print axioms cover_accounting
#print axioms crossing_pair_budget
#print axioms matching_bound

end CoarseClamp54
