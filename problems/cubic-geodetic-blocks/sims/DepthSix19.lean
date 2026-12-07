import Std.Tactic

/-! Metric bridge for the finite minimum-depth-six obstruction.
The exhaustive finite checker is separate C++; these theorems justify its
optimistic distance compression for arbitrary unexamined vertices. -/
namespace DepthSix19

/-- A finite route represented by its vertices at indices `0,...,n`.
The sequence can be extended arbitrarily beyond n. -/
structure Route (V : Type) (A : V → V → Prop) (n : Nat) where
  v : Nat → V
  adjacent : ∀ i, i < n → A (v i) (v (i+1))

variable {V : Type} {A : V → V → Prop} {n : Nat}

/-- Forward Lipschitz bound along a route, not a bound in its induced core. -/
theorem forward_lip (p : Route V A n) (d : V → Nat)
    (lip : ∀ x y, A x y → d y ≤ d x + 1) :
    ∀ i, i ≤ n → d (p.v i) ≤ d (p.v 0) + i := by
  intro i
  induction i with
  | zero => intro _; simp
  | succ i ih =>
    intro hi
    have h := ih (by omega)
    have he := lip _ _ (p.adjacent i (by omega))
    omega

/-- Backward Lipschitz bound along an undirected route. -/
theorem backward_lip (p : Route V A n) (d : V → Nat)
    (lip : ∀ x y, A x y → d x ≤ d y + 1) :
    ∀ i, i ≤ n → d (p.v i) ≤ d (p.v n) + (n-i) := by
  have aux : ∀ k, k ≤ n → d (p.v (n-k)) ≤ d (p.v n) + k := by
    intro k
    induction k with
    | zero => intro _; simp
    | succ k ih =>
      intro hk
      have h := ih (by omega)
      have hn : n-(k+1)+1 = n-k := by omega
      have he := lip _ _ (p.adjacent (n-(k+1)) (by omega))
      rw [hn] at he
      omega
  intro i hi
  have h := aux (n-i) (by omega)
  have he : n-(n-i) = i := by omega
  rwa [he] at h

/-- If every nonjunction-to-nonjunction edge on a route preserves sector,
endpoints in different sectors force an actual junction somewhere on it. -/
theorem cross_has_junction (p : Route V A n) (s : V → Option (Fin 3))
    (hc : ∀ k, k < n → ∀ i j, s (p.v k) = some i →
       s (p.v (k+1)) = some j → i = j)
    (i j : Fin 3) (hi : s (p.v 0) = some i)
    (hj : s (p.v n) = some j) (hij : i ≠ j) :
    ∃ k, k ≤ n ∧ s (p.v k) = none := by
  classical
  by_cases hex : ∃ k, k ≤ n ∧ s (p.v k) = none
  · exact hex
  · have hn : ∀ k, k ≤ n → s (p.v k) ≠ none := by
      intro k hk he
      exact hex ⟨k, hk, he⟩
    have h : ∀ k, k ≤ n → s (p.v k) = some i := by
      intro k
      induction k with
      | zero => intro _; exact hi
      | succ k ih =>
        intro hk
        have hk0 := ih (by omega)
        cases hs : s (p.v (k+1)) with
        | none => exact False.elim (hn (k+1) hk hs)
        | some a =>
          have he := hc k (by omega) i a hk0 hs
          simpa [he] using hs
    have he := Option.some.inj ((h n (by omega)).symm.trans hj)
    exact False.elim (hij he)

/-- The actual unknown-only route must pay at least twice the higher
junction depth minus its two endpoint depths. The additive form avoids
truncated natural subtraction. -/
theorem unknown_cross_bound (p : Route V A n) (d : V → Nat)
    (fwd : ∀ x y, A x y → d y ≤ d x + 1)
    (bwd : ∀ x y, A x y → d x ≤ d y + 1)
    (s : V → Option (Fin 3))
    (hc : ∀ k, k < n → ∀ i j, s (p.v k) = some i →
       s (p.v (k+1)) = some j → i = j)
    (high : ∀ k, k ≤ n → s (p.v k) = none → 7 ≤ d (p.v k))
    (i j : Fin 3) (hi : s (p.v 0) = some i)
    (hj : s (p.v n) = some j) (hij : i ≠ j) :
    14 ≤ d (p.v 0) + d (p.v n) + n := by
  obtain ⟨k, hk, hs⟩ := cross_has_junction p s hc i j hi hj hij
  have hf := forward_lip p d fwd k hk
  have hb := backward_lip p d bwd k hk
  have hh := high k hk hs
  omega

/-- If both sectors change, the unknown excursion visits two different,
nonadjacent higher junctions. Either ordering yields the corresponding
cross-depth sum bound. -/
theorem unknown_double_cross (p : Route V A n)
    (dx dy : V → Nat)
    (xf : ∀ x y, A x y → dx y ≤ dx x + 1)
    (xb : ∀ x y, A x y → dx x ≤ dx y + 1)
    (yf : ∀ x y, A x y → dy y ≤ dy x + 1)
    (yb : ∀ x y, A x y → dy x ≤ dy y + 1)
    (sx sy : V → Option (Fin 3))
    (cx : ∀ k, k < n → ∀ i j, sx (p.v k) = some i →
       sx (p.v (k+1)) = some j → i = j)
    (cy : ∀ k, k < n → ∀ i j, sy (p.v k) = some i →
       sy (p.v (k+1)) = some j → i = j)
    (hx : ∀ k, k ≤ n → sx (p.v k) = none → 7 ≤ dx (p.v k))
    (hy : ∀ k, k ≤ n → sy (p.v k) = none → 7 ≤ dy (p.v k))
    (disj : ∀ x, sx x = none → sy x ≠ none)
    (nonadj : ∀ x y, sx x = none → sy y = none → ¬ A x y ∧ ¬ A y x)
    (i i' j j' : Fin 3)
    (hxi : sx (p.v 0) = some i) (hxi' : sx (p.v n) = some i') (hii : i ≠ i')
    (hyj : sy (p.v 0) = some j) (hyj' : sy (p.v n) = some j') (hjj : j ≠ j') :
    16 ≤ dx (p.v 0) + dy (p.v n) + n ∨
    16 ≤ dy (p.v 0) + dx (p.v n) + n := by
  obtain ⟨a, ha, hxa⟩ := cross_has_junction p sx cx i i' hxi hxi' hii
  obtain ⟨b, hb, hyb⟩ := cross_has_junction p sy cy j j' hyj hyj' hjj
  have hab : a ≠ b := by
    intro he
    subst b
    exact disj _ hxa hyb
  have nab := nonadj (p.v a) (p.v b) hxa hyb
  have hab1 : a+1 ≠ b := by
    intro he
    have had := p.adjacent a (by omega)
    rw [he] at had
    exact nab.1 had
  have hba1 : b+1 ≠ a := by
    intro he
    have had := p.adjacent b (by omega)
    rw [he] at had
    exact nab.2 had
  have hda := hx a ha hxa
  have hdb := hy b hb hyb
  by_cases h : a < b
  · left
    have hf := forward_lip p dx xf a ha
    have hh := backward_lip p dy yb b hb
    omega
  · right
    have hf := forward_lip p dy yf b hb
    have hh := backward_lip p dx xb a ha
    omega

/-- A common unexamined deeper neighbor cannot create a two-edge shortcut
between distinct boundary vertices at the same depth. Both would be its
unique descending neighbor. -/
theorem no_common_child (d : V → Nat)
    (unique : ∀ z x y, A z x → A z y → d x+1=d z → d y+1=d z → x=y)
    (x y z : V) (hne : x ≠ y) (hx : d x+1=d z) (hy : d y+1=d z)
    (hax : A z x) (hay : A z y) : False :=
  hne (unique z x y hax hay hx hy)

/-- Locate the preceding core vertex with no intervening core vertex. -/
theorem previous_core (C : Nat → Prop) (h0 : C 0) :
    ∀ j, 0 < j → ∃ i, i < j ∧ C i ∧ ∀ k, i < k → k < j → ¬ C k := by
  classical
  intro j
  induction j with
  | zero => intro h; omega
  | succ j ih =>
    intro _
    by_cases hj : C j
    · refine ⟨j, by omega, hj, ?_⟩
      intro k h1 h2
      omega
    · have hpos : 0 < j := by
        by_cases he : j=0
        · subst j; exact False.elim (hj h0)
        · omega
      obtain ⟨i, hi, hci, hgap⟩ := ih hpos
      refine ⟨i, by omega, hci, ?_⟩
      intro k hik hkj
      by_cases he : k=j
      · rwa [he]
      · exact hgap k hik (by omega)

/-- Any potential on the examined vertices satisfying the lower-bound
inequality for every possible excursion gives a valid lower bound on every
full-graph route, even when it makes arbitrarily many unknown excursions. -/
theorem compressed_potential (p : Route V A n) (C : V → Prop) (pot : V → Nat)
    (h0 : C (p.v 0)) (hn : C (p.v n))
    (seg : ∀ i j, i < j → j ≤ n → C (p.v i) → C (p.v j) →
      (∀ k, i < k → k < j → ¬ C (p.v k)) → pot (p.v j) ≤ pot (p.v i) + (j-i)) :
    pot (p.v n) ≤ pot (p.v 0) + n := by
  have aux : ∀ j, j ≤ n → C (p.v j) → pot (p.v j) ≤ pot (p.v 0) + j := by
    intro j
    induction j using Nat.strongRecOn with
    | ind j ih =>
      intro hj hcj
      by_cases hzero : j=0
      · subst j; omega
      · obtain ⟨i, hi, hci, hgap⟩ := previous_core (fun k => C (p.v k)) h0 j (by omega)
        have hp := ih i hi (by omega) hci
        have hs := seg i j hi hj hci hcj hgap
        omega
  exact aux n (by omega) hn

/-- Two distinct descending neighbors in a metric with unique geodesics
are impossible. The lower bound from compressed_potential is the decisive
certificate that both examined walks really descend in the full graph. -/
theorem two_shortest_contradiction (dist : V → V → Nat)
    (unique : ∀ x y z w, A x z → A x w → dist z y+1=dist x y → dist w y+1=dist x y → z=w)
    (triangle : ∀ x y z, dist x z ≤ dist x y + dist y z)
    (edge : ∀ x y, A x y → dist x y=1)
    (s t u v : V) (N : Nat) (hu : A s u) (hv : A s v) (hne : u≠v)
    (lb : N ≤ dist s t) (uBound : dist u t + 1 ≤ N) (vBound : dist v t + 1 ≤ N) : False := by
  have h1 := triangle s u t
  have h2 := triangle s v t
  rw [edge s u hu] at h1
  rw [edge s v hv] at h2
  exact hne (unique s t u v hu hv (by omega) (by omega))

#print axioms forward_lip
#print axioms backward_lip
#print axioms cross_has_junction
#print axioms unknown_cross_bound
#print axioms unknown_double_cross
#print axioms no_common_child
#print axioms previous_core
#print axioms compressed_potential
#print axioms two_shortest_contradiction
end DepthSix19
