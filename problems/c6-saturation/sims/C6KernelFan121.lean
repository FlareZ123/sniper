import Std

namespace C6KernelFan121

-- A bipartite relation with no disjoint pair of edges is a star.
theorem edgeStar {A B : Type} (R : A → B → Prop)
    (hne : ∃ a b, R a b)
    (hmatch : ∀ a b c d, R a b → R c d → a = c ∨ b = d) :
    (∃ a, ∀ c d, R c d → c = a) ∨ (∃ b, ∀ c d, R c d → d = b) := by
  classical
  rcases hne with ⟨a,b,hab⟩
  by_cases h : ∀ c d, R c d → c = a
  · exact Or.inl ⟨a,h⟩
  · have hh : ∃ c d, R c d ∧ c ≠ a := by
      apply Classical.byContradiction
      intro hn
      apply h
      intro c d hcd
      apply Classical.byContradiction
      intro hca
      exact hn ⟨c,d,hcd,hca⟩
    rcases hh with ⟨c,d,hcd,hca⟩
    have hdb : d = b := by
      rcases hmatch c d a b hcd hab with he | he
      · exact False.elim (hca he)
      · exact he
    subst d
    right
    refine ⟨b, ?_⟩
    intro u v huv
    rcases hmatch u v a b huv hab with hua | hvb
    · rcases hmatch u v c b huv hcd with huc | hvb
      · exact False.elim (hca (huc.symm.trans hua))
      · exact hvb
    · exact hvb

-- A C6-free incidence relation has a common neighbor for a pairwise
-- intersecting family, provided a nonempty inclusion-maximal neighborhood
-- exists. A finite relation always has one (choose maximum cardinality).
theorem commonHub {A B : Type} (R : A → B → Prop) (p : B)
    (hne : ∃ u, R u p)
    (hmax : ∀ q, (∀ u, R u p → R u q) → (∀ u, R u q → R u p))
    (hpair : ∀ u v, u ≠ v → ∃ q, R u q ∧ R v q)
    (hno6 : ∀ u v w : A, ∀ i j k : B,
      u ≠ v → u ≠ w → v ≠ w → i ≠ j → i ≠ k → j ≠ k →
      R u i → R v i → R v j → R w j → R w k → R u k → False) :
    ∀ v, R v p := by
  classical
  intro v
  apply Classical.byContradiction
  intro hv
  rcases hne with ⟨u,hu⟩
  have huv : u ≠ v := by intro h; exact hv (h ▸ hu)
  rcases hpair u v huv with ⟨q,huq,hvq⟩
  have hqp : q ≠ p := by intro h; exact hv (h ▸ hvq)
  have hsub : ∀ w, R w p → R w q := by
    intro w hw
    by_cases hwu : w = u
    · exact hwu.symm ▸ huq
    have hwv : w ≠ v := by intro h; exact hv (h ▸ hw)
    rcases hpair w v hwv with ⟨r,hwr,hvr⟩
    have hrp : r ≠ p := by intro h; exact hv (h ▸ hvr)
    by_cases hrq : r = q
    · exact hrq ▸ hwr
    exact False.elim (hno6 u w v p r q (Ne.symm hwu) huv hwv
      (Ne.symm hrp) (Ne.symm hqp) hrq hu hw hwr hvr hvq huq)
  exact hv (hmax q hsub v hvq)

-- If all far endpoints share p, and each has a neighbor of the root,
-- then either p is itself a root neighbor or the chosen root neighbors
-- must all coincide. Abstract form of the alternating six-cycle argument.
theorem rootHub {A B : Type} (R : A → B → Prop) (N : B → Prop)
    (p : B) (a0 : A) (hall : ∀ a, R a p)
    (hpair : ∀ a, ∃ q, N q ∧ R a q)
    (hno : ∀ a b : A, ∀ q r : B, a ≠ b → q ≠ r → q ≠ p → r ≠ p →
        N q → N r → R a q → R b r → R a p → R b p → False) :
    ∃ q, N q ∧ ∀ a, R a q := by
  classical
  by_cases hp : N p
  · exact ⟨p,hp,hall⟩
  rcases hpair a0 with ⟨q,hq,ha0⟩
  refine ⟨q,hq,?_⟩
  intro a
  by_cases ha : a = a0
  · exact ha.symm ▸ ha0
  rcases hpair a with ⟨r,hr,har⟩
  by_cases h : r = q
  · exact h ▸ har
  have hrp : r ≠ p := by intro he; exact hp (he ▸ hr)
  have hqp : q ≠ p := by intro he; exact hp (he ▸ hq)
  exact False.elim (hno a a0 r q ha h hrp hqp hr hq har ha0 (hall a) (hall a0))

-- Arithmetic on graph order and cycle rank after a valid deletion.
theorem fourEarDefect (n e : Int) :
    3*((e-4)-(n-3)+1)-(n-3) = 3*(e-n+1)-n := by omega

theorem twoEarDefect (n e s : Int) (hs : 0 ≤ s) (hs' : s ≤ 2) :
    3*((e-2-s)-(n-1-s)+1)-(n-1-s) ≤ 3*(e-n+1)-n := by omega

-- The only possible 5-path using an internal deleted two-ear and both
-- other parallel interiors at its ends has exactly one leaf endpoint.
theorem twinPathLeafParity (a b : Nat) (ha : a ≤ 1) (_hb : b ≤ 1)
    (h : (1+a)+2+(1+b)=5) : (a=1 ∧ b=0) ∨ (a=0 ∧ b=1) := by omega

-- The mixed length-3/length-4 parallel chain obstruction: choose the
-- position-1 vertex on the 3-ear and the position-3 vertex on the 4-ear.
-- Same-end routes have lengths 4 or 3. The near-near route requires a
-- forbidden external 3-path, and the far-far route has length >=6.
theorem mixedParallel (t : Nat) (hp : 0 < t) (h3 : t ≠ 3) :
    1+1+t ≠ 5 ∧ 2+3+t ≠ 5 ∧ 1+3 ≠ 5 ∧ 2+1 ≠ 5 := by omega

#print axioms edgeStar
#print axioms commonHub
#print axioms rootHub
#print axioms fourEarDefect
#print axioms twoEarDefect
#print axioms twinPathLeafParity
#print axioms mixedParallel

end C6KernelFan121
