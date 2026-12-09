import ShadowGap59Bip

/-! Finite Hall matching proved by induction on the literal source cardinality.
This closes the perfect-matching existence bridge for half domination. -/
namespace ShadowGap59
open Classical
noncomputable section
local instance (p : Prop) : Decidable p := Classical.propDecidable p

namespace Hall
variable {n : Nat}
abbrev Rel (n : Nat) := Fin n → Fin n → Prop

def nbr (Q S : VSet n) (R : Rel n) : VSet n :=
  fun y => Q y ∧ ∃ x, S x ∧ R x y
def condition (P Q : VSet n) (R : Rel n) : Prop :=
  ∀ S : VSet n, (∀ x, S x → P x) → card S ≤ card (nbr Q S R)
def Matching (P Q : VSet n) (R M : Rel n) : Prop :=
  (∀ x y, M x y → P x ∧ Q y ∧ R x y) ∧
  (∀ x, P x → ∃ y, M x y) ∧
  (∀ x y z, M x y → M x z → y = z) ∧
  (∀ x z y, M x y → M z y → x = z)

def diff (P S : VSet n) : VSet n := fun x => P x ∧ ¬ S x
def unite (S T : VSet n) : VSet n := fun x => S x ∨ T x
def one (x : Fin n) : VSet n := fun y => y = x

theorem nonempty_of_card_pos {P : VSet n} (h : 0 < card P) : ∃ x, P x := by
  apply Classical.byContradiction
  intro hn
  have he := card_zero (P := P) (fun x hx => hn ⟨x,hx⟩)
  omega

theorem empty_of_card_zero {P : VSet n} (h : card P = 0) : ∀ x, ¬ P x := by
  intro x hx
  have hp := card_pos hx
  omega

-- Matching unions on disjoint source and destination parts.
theorem unite_matches {P Q S T : VSet n} {R M N : Rel n}
    (hM : Matching P Q R M) (hN : Matching S T R N)
    (hdP : ∀ x, ¬ (P x ∧ S x)) (hdQ : ∀ y, ¬ (Q y ∧ T y)) :
    Matching (unite P S) (unite Q T) R (fun x y => M x y ∨ N x y) := by
  refine ⟨?_,?_,?_,?_⟩
  · intro x y h
    obtain h | h := h
    · obtain ⟨hx,hy,hr⟩ := hM.1 x y h
      exact ⟨Or.inl hx,Or.inl hy,hr⟩
    · obtain ⟨hx,hy,hr⟩ := hN.1 x y h
      exact ⟨Or.inr hx,Or.inr hy,hr⟩
  · intro x h
    obtain h | h := h
    · obtain ⟨y,hy⟩ := hM.2.1 x h
      exact ⟨y,Or.inl hy⟩
    · obtain ⟨y,hy⟩ := hN.2.1 x h
      exact ⟨y,Or.inr hy⟩
  · intro x y z hxy hxz
    obtain hxy | hxy := hxy <;> obtain hxz | hxz := hxz
    · exact hM.2.2.1 x y z hxy hxz
    · exact False.elim (hdP x ⟨(hM.1 x y hxy).1,(hN.1 x z hxz).1⟩)
    · exact False.elim (hdP x ⟨(hM.1 x z hxz).1,(hN.1 x y hxy).1⟩)
    · exact hN.2.2.1 x y z hxy hxz
  · intro x z y hxy hzy
    obtain hxy | hxy := hxy <;> obtain hzy | hzy := hzy
    · exact hM.2.2.2 x z y hxy hzy
    · exact False.elim (hdQ y ⟨(hM.1 x y hxy).2.1,(hN.1 z y hzy).2.1⟩)
    · exact False.elim (hdQ y ⟨(hM.1 z y hzy).2.1,(hN.1 x y hxy).2.1⟩)
    · exact hN.2.2.2 x z y hxy hzy

theorem matches_congr {P Q P' Q' : VSet n} {R M : Rel n}
    (hP : ∀ x, P x ↔ P' x) (hQ : ∀ x, Q x ↔ Q' x)
    (h : Matching P Q R M) : Matching P' Q' R M := by
  refine ⟨?_,?_,h.2.2⟩
  · intro x y hm
    obtain ⟨hx,hy,hr⟩ := h.1 x y hm
    exact ⟨(hP x).mp hx,(hQ y).mp hy,hr⟩
  · intro x hx
    exact h.2.1 x ((hP x).mpr hx)

theorem split_congr {P S : VSet n} (h : ∀ x, S x → P x) :
    ∀ x, unite S (diff P S) x ↔ P x := by
  intro x
  constructor
  · rintro (hs | hp)
    · exact h x hs
    · exact hp.1
  · intro hp
    by_cases hs : S x
    · exact Or.inl hs
    · exact Or.inr ⟨hp,hs⟩

-- Splitting at a tight Hall subset. Its restricted neighborhood is
-- unchanged, and the complementary problem satisfies Hall by subtraction.
theorem tight_split {P Q S : VSet n} {R : Rel n}
    (hH : condition P Q R) (hS : ∀ x, S x → P x)
    (ht : card S = card (nbr Q S R)) :
    condition S (nbr Q S R) R ∧
    condition (diff P S) (diff Q (nbr Q S R)) R := by
  constructor
  · intro T hT
    have hEq : card (nbr (nbr Q S R) T R) = card (nbr Q T R) := by
      apply card_congr
      intro y
      constructor
      · rintro ⟨⟨hy,_⟩,hex⟩
        exact ⟨hy,hex⟩
      · rintro ⟨hy,x,hx,hr⟩
        exact ⟨⟨hy,x,hT x hx,hr⟩,x,hx,hr⟩
    rw [hEq]
    exact hH T (fun x hx => hS x (hT x hx))
  · intro T hT
    have hu : ∀ x, unite S T x → P x := by
      intro x hx
      rcases hx with hx | hx
      · exact hS x hx
      · exact (hT x hx).1
    have hdis : ∀ x, ¬ (S x ∧ T x) := fun x h => (hT x h.2).2 h.1
    have hc := card_disjoint hdis
    have heq : card (nbr Q (unite S T) R) =
        card (nbr Q S R) + card (nbr (diff Q (nbr Q S R)) T R) := by
      have hh : card (nbr Q (unite S T) R) =
          card (unite (nbr Q S R) (nbr (diff Q (nbr Q S R)) T R)) := by
        apply card_congr
        intro y
        constructor
        · rintro ⟨hy,x,hx,hr⟩
          rcases hx with hx | hx
          · exact Or.inl ⟨hy,x,hx,hr⟩
          · by_cases hs : nbr Q S R y
            · exact Or.inl hs
            · exact Or.inr ⟨⟨hy,hs⟩,x,hx,hr⟩
        · rintro (hs | ht)
          · obtain ⟨hy,x,hx,hr⟩ := hs
            exact ⟨hy,x,Or.inl hx,hr⟩
          · obtain ⟨⟨hy,_⟩,x,hx,hr⟩ := ht
            exact ⟨hy,x,Or.inr hx,hr⟩
      rw [hh]
      exact card_disjoint (P := nbr Q S R) (Q := nbr (diff Q (nbr Q S R)) T R)
        (fun y hy => hy.2.1.2 hy.1)
    have hle := hH (unite S T) hu
    change card (unite S T) = card S + card T at hc
    omega

-- Removing one matched destination costs at most one neighbor.
theorem remove_nbr {Q T : VSet n} {R : Rel n} (y : Fin n) :
    card (nbr Q T R) ≤ card (nbr (diff Q (one y)) T R) + 1 := by
  have hEq : card (nbr (diff Q (one y)) T R) =
      card (fun z => nbr Q T R z ∧ z ≠ y) := by
    apply card_congr
    intro z
    constructor
    · rintro ⟨⟨hz,hn⟩,hex⟩
      exact ⟨⟨hz,hex⟩,hn⟩
    · rintro ⟨⟨hz,hex⟩,hn⟩
      exact ⟨⟨hz,hn⟩,hex⟩
  rw [hEq]
  by_cases hy : nbr Q T R y
  · rw [card_drop hy]
    omega
  · have hh : card (fun z => nbr Q T R z ∧ z ≠ y) = card (nbr Q T R) := by
      apply card_congr
      intro z
      constructor
      · exact fun hz => hz.1
      · intro hz
        exact ⟨hz,fun he => hy (he ▸ hz)⟩
    rw [hh]
    omega

-- Hall's theorem for arbitrary finite subsets of Fin n and a relation,
-- with an explicit functional injective matching relation as output.
theorem finite_hall (P Q : VSet n) (R : Rel n) (hH : condition P Q R) :
    ∃ M, Matching P Q R M := by
  generalize he : card P = m
  induction m using Nat.strongRecOn generalizing P Q with
  | ind m ih =>
    by_cases hm : m = 0
    · have h0 := empty_of_card_zero (he.trans hm)
      refine ⟨fun _ _ => False,?_,?_,?_,?_⟩
      · intro x y h; exact False.elim h
      · intro x hx; exact False.elim (h0 x hx)
      · intro x y z h; exact False.elim h
      · intro x z y h; exact False.elim h
    by_cases hT : ∃ S : VSet n, (∀ x, S x → P x) ∧ 0 < card S ∧
        card S < m ∧ card S = card (nbr Q S R)
    · obtain ⟨S,hs,hsp,hsm,hst⟩ := hT
      obtain ⟨h1,h2⟩ := tight_split hH hs hst
      have hp := card_diff hs
      change card P = card S + card (diff P S) at hp
      have hlt : card (diff P S) < m := by omega
      obtain ⟨M,hM⟩ := ih _ hsm S (nbr Q S R) h1 rfl
      obtain ⟨N,hN⟩ := ih _ hlt (diff P S) (diff Q (nbr Q S R)) h2 rfl
      have hu := unite_matches hM hN
        (fun x hx => hx.2.2 hx.1) (fun y hy => hy.2.2 hy.1)
      refine ⟨_,matches_congr (split_congr hs)
        (split_congr (fun _ hy => hy.1)) hu⟩
    · have hp : 0 < card P := by omega
      obtain ⟨x,hx⟩ := nonempty_of_card_pos hp
      have hone : ∀ z, one x z → P z := fun z h => h.symm ▸ hx
      have hh := hH (one x) hone
      have hc : card (one x) = 1 := card_singleton x
      obtain ⟨y,hy,z,hz,hzy⟩ := nonempty_of_card_pos (P := nbr Q (one x) R) (by omega)
      have hr : R x y := hz ▸ hzy
      let P' := diff P (one x)
      let Q' := diff Q (one y)
      have hp' : card P = card P' + 1 := card_drop hx
      have hlt : card P' < m := by omega
      have hHall' : condition P' Q' R := by
        intro S hs
        by_cases h0 : card S = 0
        · omega
        · have hsP : ∀ z, S z → P z := fun z hz => (hs z hz).1
          have hmono := card_mono hs
          have hsm : card S < m := by omega
          have hle := hH S hsP
          have hstrict : card S < card (nbr Q S R) := by
            apply Classical.byContradiction
            intro hn
            have heq : card S = card (nbr Q S R) := by omega
            exact hT ⟨S,hsP,by omega,hsm,heq⟩
          have hrem := remove_nbr (Q := Q) (T := S) (R := R) y
          change card (nbr Q S R) ≤ card (nbr Q' S R) + 1 at hrem
          omega
      obtain ⟨M,hM⟩ := ih _ hlt P' Q' hHall' rfl
      have hSingle : Matching (one x) (one y) R (fun a b => a = x ∧ b = y) := by
        refine ⟨?_,?_,?_,?_⟩
        · rintro a b ⟨ha,hb⟩
          exact ⟨ha,hb,ha.symm ▸ hb.symm ▸ hr⟩
        · intro a ha; exact ⟨y,ha,rfl⟩
        · intro a b c hb hc; exact hb.2.trans hc.2.symm
        · intro a c b ha hc; exact ha.1.trans hc.1.symm
      have hu := unite_matches hSingle hM
        (fun a ha => ha.2.2 ha.1) (fun b hb => hb.2.2 hb.1)
      exact ⟨_,matches_congr (split_congr hone)
        (split_congr (S := one y) (P := Q) (fun z (h : one y z) => h.symm ▸ hy)) hu⟩

-- Equal cardinalities force surjectivity of an injective total matching.
theorem surjective {P Q : VSet n} {R M : Rel n}
    (h : Matching P Q R M) (he : card P = card Q) :
    ∀ y, Q y → ∃ x, M x y := by
  let V : VSet n := fun y => ∃ x, M x y
  have hvQ : ∀ y, V y → Q y := by
    rintro y ⟨x,hx⟩
    exact (h.1 x y hx).2.1
  have hle : card P ≤ card V := by
    apply card_rel_le P V M
    · intro x hx
      obtain ⟨y,hy⟩ := h.2.1 x hx
      exact ⟨y,⟨x,hy⟩,hy⟩
    · intro x x' y _ _ _ h1 h2
      exact h.2.2.2 x x' y h1 h2
  have hdiff := card_diff hvQ
  intro y hy
  apply Classical.byContradiction
  intro hn
  have hp := card_pos (P := fun y => Q y ∧ ¬ V y) (x := y) ⟨hy,hn⟩
  omega

#print axioms finite_hall
#print axioms surjective
end Hall

namespace Graph
variable {n : Nat} (G : Graph n)

-- Build the actual graph perfect matching from the Hall theorem and
-- balanced color classes, with no supplied matching hypothesis.
theorem pairing_of_half {D : VSet n} {col : Fin n → Bool}
    (hD : G.minDom D) (hh : 2 * card D = n) (hb : G.bipartite col)
    (hn : ∀ v, ∃ w, G.adj v w) : Nonempty (Pairing G) := by
  obtain ⟨ht,hf,he⟩ := G.half_sides hD hh hb hn
  let A := side col true
  let B := side col false
  have hH : Hall.condition A B G.adj := by
    intro T hT
    have hle := G.hall_of_min_side hb hn ht hT
    have heq : card (Hall.nbr B T G.adj) = card (G.neighbors T) := by
      apply card_congr
      intro y
      constructor
      · exact fun h => h.2
      · rintro ⟨x,hx,ha⟩
        have hc : col y = false := by
          have hne : col y ≠ true := fun h => hb ha ((hT x hx).trans h.symm)
          cases hy : col y
          · rfl
          · exact False.elim (hne hy)
        exact ⟨hc,x,hx,ha⟩
    rw [heq]
    exact hle
  obtain ⟨M,hM⟩ := Hall.finite_hall A B G.adj hH
  have hs := Hall.surjective hM he
  have hB (x : Fin n) (hx : ¬ A x) : B x := by
    unfold A B side at *
    cases h : col x
    · rfl
    · exact False.elim (hx h)
  let mate (x : Fin n) : Fin n := if hx : A x then Classical.choose (hM.2.1 x hx)
    else Classical.choose (hs x (hB x hx))
  have hA (x : Fin n) (hx : A x) : M x (mate x) := by
    unfold mate
    rw [dite_eq_left hx]
    exact Classical.choose_spec (hM.2.1 x hx)
  have hB' (x : Fin n) (hx : ¬ A x) : M (mate x) x := by
    unfold mate
    rw [dite_eq_right hx]
    exact Classical.choose_spec (hs x (hB x hx))
  have hdis : ∀ x, B x → ¬ A x := by
    intro x hx ha
    have hf' : col x = false := hx
    have ht' : col x = true := ha
    rw [hf'] at ht'
    contradiction
  refine ⟨⟨mate,?_,?_⟩⟩
  · intro x
    by_cases hx : A x
    · have hm := hA x hx
      have hmx : ¬ A (mate x) := hdis _ (hM.1 _ _ hm).2.1
      have hm' := hB' (mate x) hmx
      exact hM.2.2.2 _ _ _ hm' hm
    · have hm := hB' x hx
      have hmx : A (mate x) := (hM.1 _ _ hm).1
      have hm' := hA (mate x) hmx
      exact hM.2.2.1 _ _ _ hm' hm
  · intro x
    by_cases hx : A x
    · exact (hM.1 _ _ (hA x hx)).2.2
    · exact G.symm (hM.1 _ _ (hB' x hx)).2.2

-- Full local structural conclusion on every half-domination bipartite
-- graph. The matching is existentially constructed in the kernel.
theorem half_bip_structure {D : VSet n} {col : Fin n → Bool}
    (hD : G.minDom D) (hh : 2 * card D = n) (hb : G.bipartite col)
    (hn : ∀ v, ∃ w, G.adj v w) :
    ∃ M : Pairing G, ∀ i, side col true i →
      G.leaf i ∨ G.leaf (M.mate i) ∨ ∃ j, side col true j ∧ G.fourBlock M i j := by
  obtain ⟨M⟩ := G.pairing_of_half hD hh hb hn
  obtain ⟨ht,_,_⟩ := G.half_sides hD hh hb hn
  exact ⟨M,fun i hi => G.matched_pair_dichotomy hb ht M hi⟩

#print axioms pairing_of_half
#print axioms half_bip_structure
end Graph
end
end ShadowGap59
