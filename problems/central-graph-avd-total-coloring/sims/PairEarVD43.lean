import Std

/-! Finite combinatorial lemmas for paired-ear extensions. Q is the graph
of color pairs unused by subdivision vertices. Even nonzero degrees imply
the two-neighbor hypothesis. Donor selection and triple-edge allocation
are proved on arbitrary types; the finite row-permutation construction
is verified separately below. -/
namespace PairEarVD

variable {V : Type}

def PairEq (a b c d : V) : Prop :=
  (a = c ∧ b = d) ∨ (a = d ∧ b = c)

def Avoid (a b x : V) : Prop := x ≠ a ∧ x ≠ b

def Three (A : V → Prop) : Prop :=
  ∃ a b c, A a ∧ A b ∧ A c ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c

def Four (A : V → Prop) : Prop :=
  ∃ a b c d, A a ∧ A b ∧ A c ∧ A d ∧
    a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d

theorem outside_pair (A : V → Prop) (h : Three A) (r s : V) :
    ∃ a, A a ∧ Avoid r s a := by
  classical
  rcases h with ⟨a,b,c,ha,hb,hc,hab,hac,hbc⟩
  by_cases h₁ : Avoid r s a
  · exact ⟨a,ha,h₁⟩
  by_cases h₂ : Avoid r s b
  · exact ⟨b,hb,h₂⟩
  exact ⟨c,hc,by grind [Avoid]⟩

theorem distinct_donors (A : V → Prop) (h : Three A)
    (r s t u : V) (_hrs : r ≠ s) (_htu : t ≠ u)
    (hmore : ¬ PairEq r s t u ∨ Four A) :
    ∃ a b, A a ∧ A b ∧ a ≠ b ∧ Avoid r s a ∧ Avoid t u b := by
  classical
  obtain ⟨a,ha,hax⟩ := outside_pair A h r s
  obtain ⟨b,hb,hby⟩ := outside_pair A h t u
  by_cases hab : a ≠ b
  · exact ⟨a,b,ha,hb,hab,hax,hby⟩
  have he : a = b := by exact Classical.byContradiction hab
  subst b
  by_cases Hx : ∃ c, A c ∧ Avoid r s c ∧ c ≠ a
  · obtain ⟨c,hc,hcx,hca⟩ := Hx
    exact ⟨c,a,hc,ha,hca,hcx,hby⟩
  by_cases Hy : ∃ c, A c ∧ Avoid t u c ∧ c ≠ a
  · obtain ⟨c,hc,hcy,hca⟩ := Hy
    exact ⟨a,c,ha,hc,Ne.symm hca,hax,hcy⟩
  have hall (z : V) (hz : A z) (hne : z ≠ a) :
      (z = r ∨ z = s) ∧ (z = t ∨ z = u) := by
    constructor
    · by_cases hr : z = r
      · exact Or.inl hr
      by_cases hs : z = s
      · exact Or.inr hs
      exact False.elim (Hx ⟨z,hz,⟨hr,hs⟩,hne⟩)
    · by_cases ht : z = t
      · exact Or.inl ht
      by_cases hu : z = u
      · exact Or.inr hu
      exact False.elim (Hy ⟨z,hz,⟨ht,hu⟩,hne⟩)
  rcases hmore with hdiff | hfour
  · rcases h with ⟨i,j,k,hi,hj,hk,hij,hik,hjk⟩
    exfalso
    by_cases hia : i = a
    · have hJ := hall j hj (by grind)
      have hK := hall k hk (by grind)
      exact hdiff (by grind [PairEq])
    · have hI := hall i hi hia
      by_cases hja : j = a
      · have hK := hall k hk (by grind)
        exact hdiff (by grind [PairEq])
      · have hJ := hall j hj hja
        exact hdiff (by grind [PairEq])
  · rcases hfour with ⟨i,j,k,l,hi,hj,hk,hl,hij,hik,hil,hjk,hjl,hkl⟩
    exfalso
    by_cases hia : i = a
    · have hJ := hall j hj (by grind)
      have hK := hall k hk (by grind)
      have hL := hall l hl (by grind)
      grind
    · have hI := hall i hi hia
      by_cases hja : j = a
      · have hK := hall k hk (by grind)
        have hL := hall l hl (by grind)
        grind
      · have hJ := hall j hj hja
        by_cases hka : k = a
        · have hL := hall l hl (by grind)
          grind
        · have hK := hall k hk hka
          grind

structure TwoNeighbors (Q : V → V → Prop) : Prop where
  symm : ∀ a b, Q a b → Q b a
  noLoop : ∀ a b, Q a b → a ≠ b
  another : ∀ a b, Q a b → ∃ c, Q a c ∧ c ≠ b

theorem orient_pair (a b q e w j : V) (hab : a ≠ b)
    (h₁ : ¬ PairEq a b q e) (h₂ : ¬ PairEq a b w j)
    (ha : ¬ ((a = q ∨ a = e) ∧ (a = w ∨ a = j)))
    (hb : ¬ ((b = q ∨ b = e) ∧ (b = w ∨ b = j))) :
    ∃ f g, PairEq f g a b ∧ Avoid q e f ∧ Avoid w j g := by
  classical
  by_cases h : Avoid q e a ∧ Avoid w j b
  · exact ⟨a,b,Or.inl ⟨rfl,rfl⟩,h.1,h.2⟩
  exact ⟨b,a,Or.inr ⟨rfl,rfl⟩,by grind [Avoid,PairEq],
    by grind [Avoid,PairEq]⟩

theorem third_edge (Q : V → V → Prop) (hQ : TwoNeighbors Q)
    {q e w j : V} (he : Q q e) (hj : Q w j)
    (hne : ¬ PairEq q e w j) :
    ∃ f g, Q f g ∧ Avoid q e f ∧ Avoid w j g := by
  classical
  have hqe := hQ.noLoop q e he
  have hwj := hQ.noLoop w j hj
  have find_away (v : V) : ∃ a b, Q a b ∧ a ≠ v ∧ b ≠ v := by
    by_cases hvq : v = q
    · subst v
      obtain ⟨c,hc,hne⟩ := hQ.another e q (hQ.symm q e he)
      exact ⟨e,c,hc,Ne.symm hqe,hne⟩
    by_cases hve : v = e
    · subst v
      obtain ⟨c,hc,hne⟩ := hQ.another q e he
      exact ⟨q,c,hc,hqe,hne⟩
    exact ⟨q,e,he,Ne.symm hvq,Ne.symm hve⟩
  have orient (a b : V) (hab : Q a b)
      (h₁ : ¬ PairEq a b q e) (h₂ : ¬ PairEq a b w j)
      (ha : ¬ ((a = q ∨ a = e) ∧ (a = w ∨ a = j)))
      (hb : ¬ ((b = q ∨ b = e) ∧ (b = w ∨ b = j))) :
      ∃ f g, Q f g ∧ Avoid q e f ∧ Avoid w j g := by
    obtain ⟨f,g,hfg,hf,hg⟩ := orient_pair a b q e w j (hQ.noLoop a b hab) h₁ h₂ ha hb
    rcases hfg with ⟨hfa,hgb⟩ | ⟨hfb,hga⟩
    · exact ⟨f,g,by simpa [hfa,hgb] using hab,hf,hg⟩
    · exact ⟨f,g,by simpa [hfb,hga] using hQ.symm a b hab,hf,hg⟩
  by_cases hi : ∃ v, (v = q ∨ v = e) ∧ (v = w ∨ v = j)
  · obtain ⟨v,hvA,hvB⟩ := hi
    obtain ⟨a,b,hab,hav,hbv⟩ := find_away v
    exact orient a b hab (by grind [PairEq]) (by grind [PairEq])
      (by grind [PairEq]) (by grind [PairEq])
  · obtain ⟨c,hc,hce⟩ := hQ.another q e he
    have hdis (x : V) : ¬ ((x = q ∨ x = e) ∧ (x = w ∨ x = j)) :=
      fun hx => hi ⟨x,hx⟩
    have hnot : ¬ PairEq q c w j := by
      intro h; exact hdis q ⟨Or.inl rfl,by rcases h with ⟨h₁,_⟩ | ⟨h₁,_⟩; exact Or.inl h₁; exact Or.inr h₁⟩
    exact orient q c hc (by grind [PairEq]) hnot (hdis q) (hdis c)

theorem palette_triple (Q : V → V → Prop) (hQ : TwoNeighbors Q)
    (q w : V) (hq : ∃ e, Q q e) (hw : ∃ j, Q w j)
    (hqw : q ≠ w) :
    ∃ e j f g, Q q e ∧ Q w j ∧ Q f g ∧
      ¬ PairEq q e w j ∧ Avoid q e f ∧ Avoid w j g := by
  classical
  obtain ⟨e,he⟩ := hq
  obtain ⟨j,hj⟩ := hw
  have finish (j : V) (hj : Q w j) (hne : ¬ PairEq q e w j) :
      ∃ e j f g, Q q e ∧ Q w j ∧ Q f g ∧
        ¬ PairEq q e w j ∧ Avoid q e f ∧ Avoid w j g := by
    obtain ⟨f,g,hfg,hf,hg⟩ := third_edge Q hQ he hj hne
    exact ⟨e,j,f,g,he,hj,hfg,hne,hf,hg⟩
  by_cases h : PairEq q e w j
  · obtain ⟨j',hj',hne⟩ := hQ.another w j hj
    exact finish j' hj' (by grind [PairEq])
  · exact finish j hj h

#print axioms distinct_donors
#print axioms palette_triple


/-- Two nonempty ordinary-label sets can allocate their minority slots so
that either the minority labels agree or neither lies in the other set. -/
theorem minority_labels (X Y : V → Prop)
    (hx : ∃ a, X a) (hy : ∃ b, Y b) :
    ∃ a b, X a ∧ Y b ∧ (a = b ∨ (¬Y a ∧ ¬X b)) := by
  classical
  by_cases h : ∃ c, X c ∧ Y c
  · obtain ⟨c,hxc,hyc⟩ := h
    exact ⟨c,c,hxc,hyc,Or.inl rfl⟩
  · obtain ⟨a,ha⟩ := hx
    obtain ⟨b,hb⟩ := hy
    exact ⟨a,b,ha,hb,Or.inr ⟨fun hya => h ⟨a,ha,hya⟩,
      fun hxb => h ⟨b,hxb,hb⟩⟩⟩

/-- If the two minority labels are allocated as above, a minority in
one new row cannot collide with a majority in the other row. -/
theorem minority_separation (X Y : V → Prop) (a b : V)
    (h : a = b ∨ (¬Y a ∧ ¬X b)) :
    (∀ c, Y c → c ≠ b → a ≠ c) ∧
    (∀ c, X c → c ≠ a → b ≠ c) := by
  constructor
  · intro c hc hcb hac
    rcases h with hab | hnot
    · exact hcb (hac.symm.trans hab)
    · exact hnot.1 (hac.symm ▸ hc)
  · intro c hc hca hbc
    rcases h with hab | hnot
    · exact hca (hbc.symm.trans hab.symm)
    · exact hnot.2 (hbc.symm ▸ hc)

def k23Direct (u v : Fin 5) : Prop :=
  (u.val < 2 ∧ 2 ≤ v.val) ∨ (v.val < 2 ∧ 2 ≤ u.val)

def k23Rows (u v : Fin 5) : Fin 5 :=
  (#[#[0,2,1,4,3], #[3,1,4,0,2], #[1,4,2,0,3],
    #[4,0,1,3,2], #[3,2,0,1,4]] : Array (Array (Fin 5)))[u.val]![v.val]!

def LiteralSeed (D : Fin 5 → Fin 5 → Prop) (R : Fin 5 → Fin 5 → Fin 5) : Prop :=
  (∀ u v, D u v → u ≠ v ∧ D v u) ∧
  (∀ u v, u ≠ v → R u v ≠ u) ∧
  (∀ u v w, u ≠ v → u ≠ w → R u v = R u w → v = w) ∧
  (∀ u c, c ≠ u → ∃ v, u ≠ v ∧ R u v = c) ∧
  (∀ u v, D u v → R u v = R v u) ∧
  (∀ u v, u ≠ v → ¬D u v → R u v ≠ R v u) ∧
  (∀ u v w z, u ≠ v → w ≠ z → ¬D u v → ¬D w z →
    PairEq (R u v) (R v u) (R w z) (R z w) → PairEq u v w z)


def finForallDec : (n : Nat) → (p : Fin n → Prop) →
    (∀ i, Decidable (p i)) → Decidable (∀ i, p i)
  | 0, _p, _ => isTrue (fun i => Fin.elim0 i)
  | n+1, p, d =>
    letI : Decidable (p 0) := d 0
    letI : Decidable (∀ i : Fin n, p i.succ) :=
      finForallDec n (fun i => p i.succ) (fun i => d i.succ)
    decidable_of_iff _ Fin.forall_fin_succ.symm

def finExistsDec : (n : Nat) → (p : Fin n → Prop) →
    (∀ i, Decidable (p i)) → Decidable (∃ i, p i)
  | 0, _p, _ => isFalse (fun h => by obtain ⟨i,_⟩ := h; exact Fin.elim0 i)
  | n+1, p, d =>
    letI : Decidable (p 0) := d 0
    letI : Decidable (∃ i : Fin n, p i.succ) :=
      finExistsDec n (fun i => p i.succ) (fun i => d i.succ)
    decidable_of_iff _ Fin.exists_fin_succ.symm

local instance (n : Nat) (p : Fin n → Prop) [DecidablePred p] :
    Decidable (∀ i, p i) := finForallDec n p inferInstance

local instance (n : Nat) (p : Fin n → Prop) [DecidablePred p] :
    Decidable (∃ i, p i) := finExistsDec n p inferInstance

-- All original rows omit their own label; size four versus size two
-- separates original palettes from subdivision palettes.
theorem k23_certificate : LiteralSeed k23Direct k23Rows := by
  unfold LiteralSeed PairEq k23Direct
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩ <;> decide

#print axioms minority_labels
#print axioms minority_separation
#print axioms k23_certificate

end PairEarVD
