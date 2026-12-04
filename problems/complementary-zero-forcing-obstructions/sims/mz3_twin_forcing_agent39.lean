import Std

namespace TwinForcing

universe u
variable {V : Type u}

-- Adjacency predicates are arbitrary; the theorem assumes a simple undirected graph.
def Twin (E : V → V → Prop) (a b : V) : Prop :=
  ∀ c, c ≠ a → c ≠ b → (E a c ↔ E b c)

def Comp (E : V → V → Prop) (a b : V) : Prop := a ≠ b ∧ ¬ E a b

def Distinct4 (a b c d : V) : Prop :=
  a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d

def Force (E : V → V → Prop) (W : V → Prop) (a b : V) : Prop :=
  ¬ W a ∧ W b ∧ E a b ∧ ∀ c, W c → E a c → c = b

-- Exactly the four-target compressed chronology for mz >= 4.
def Four (E : V → V → Prop) : Prop :=
  ∃ x z a b y w u v : V,
    Distinct4 y w u v ∧
    Force E (fun c => c = y ∨ c = w ∨ c = u ∨ c = v) x y ∧
    Force E (fun c => c = w ∨ c = u ∨ c = v) z w ∧
    Force E (fun c => c = u ∨ c = v) a u ∧
    Force E (fun c => c = v) b v

-- A K2,2 in the complement whose two opposite pairs are non-twins.
def Bad (E : V → V → Prop) : Prop :=
  ∃ u v x z : V,
    u ≠ v ∧ x ≠ z ∧ ¬ Twin E u v ∧ ¬ Twin E x z ∧
    Comp E x u ∧ Comp E x v ∧ Comp E z u ∧ Comp E z v

theorem notTwin_cases (E : V → V → Prop) {a b : V} (h : ¬ Twin E a b) :
    ∃ c, c ≠ a ∧ c ≠ b ∧ ((E a c ∧ ¬ E b c) ∨ (¬ E a c ∧ E b c)) := by
  classical
  apply Classical.byContradiction
  intro hno
  apply h
  intro c hca hcb
  constructor
  · intro hac
    apply Classical.byContradiction
    intro hbc
    exact hno ⟨c, hca, hcb, Or.inl ⟨hac, hbc⟩⟩
  · intro hbc
    apply Classical.byContradiction
    intro hac
    exact hno ⟨c, hca, hcb, Or.inr ⟨hac, hbc⟩⟩

theorem notTwin_swap (E : V → V → Prop) {a b : V} (h : ¬ Twin E a b) : ¬ Twin E b a := by
  intro hba
  apply h
  intro c hca hcb
  exact (hba c hcb hca).symm

theorem four_imp_bad (E : V → V → Prop) (hs : ∀ a b, E a b → E b a) : Four E → Bad E := by
  rintro ⟨x,z,a,b,y,w,u,v,hd,h1,h2,h3,h4⟩
  rcases hd with ⟨hyw,hyu,hyv,hwu,hwv,huv⟩
  rcases h1 with ⟨hx,hy,hxy,huniq1⟩
  rcases h2 with ⟨hz,hw,hzw,huniq2⟩
  rcases h3 with ⟨ha,hu,hau,huniq3⟩
  have nxw : ¬ E x w := by
    intro h
    exact hyw (huniq1 w (Or.inr (Or.inl rfl)) h).symm
  have nxu : ¬ E x u := by
    intro h
    exact hyu (huniq1 u (Or.inr (Or.inr (Or.inl rfl))) h).symm
  have nxv : ¬ E x v := by
    intro h
    exact hyv (huniq1 v (Or.inr (Or.inr (Or.inr rfl))) h).symm
  have nzu : ¬ E z u := by
    intro h
    exact hwu (huniq2 u (Or.inr (Or.inl rfl)) h).symm
  have nzv : ¬ E z v := by
    intro h
    exact hwv (huniq2 v (Or.inr (Or.inr rfl)) h).symm
  have nav : ¬ E a v := by
    intro h
    exact huv (huniq3 v (Or.inr rfl) h).symm
  have hxz : x ≠ z := by intro h; exact nxw (h ▸ hzw)
  have htu : ¬ Twin E u v := by
    intro h
    exact nav (hs v a ((h a (fun e => ha (Or.inl e)) (fun e => ha (Or.inr e))).mp (hs a u hau)))
  have htx : ¬ Twin E x z := by
    intro h
    exact nxw ((h w (fun e => hx (Or.inr (Or.inl e.symm))) (fun e => hz (Or.inl e.symm))).mpr hzw)
  exact ⟨u,v,x,z,huv,hxz,htu,htx,
    ⟨fun e => hx (Or.inr (Or.inr (Or.inl e))), nxu⟩,
    ⟨fun e => hx (Or.inr (Or.inr (Or.inr e))), nxv⟩,
    ⟨fun e => hz (Or.inr (Or.inl e)), nzu⟩,
    ⟨fun e => hz (Or.inr (Or.inr e)), nzv⟩⟩

-- Construct the four forces after choosing the orientations of the two differences.
theorem oriented_bad_imp_four (E : V → V → Prop)
    (hirr : ∀ a, ¬ E a a) (hs : ∀ a b, E a b → E b a)
    (hnoniso : ∀ a, ∃ b, E a b)
    {u v x z w a : V} (huv : u ≠ v) (_hxz : x ≠ z)
    (hxu : Comp E x u) (hxv : Comp E x v)
    (hzu : Comp E z u) (hzv : Comp E z v)
    (hwx : w ≠ x) (hwz : w ≠ z) (hxw : ¬ E x w) (hzw : E z w)
    (hau : a ≠ u) (hav : a ≠ v) (hAu : E u a) (hAv : ¬ E v a) : Four E := by
  obtain ⟨y,hxy⟩ := hnoniso x
  obtain ⟨b,hvb⟩ := hnoniso v
  have hby : E b v := hs v b hvb
  have hyx : y ≠ x := by intro h; exact hirr x (h ▸ hxy)
  have hyu : y ≠ u := by intro h; exact hxu.2 (h ▸ hxy)
  have hyv : y ≠ v := by intro h; exact hxv.2 (h ▸ hxy)
  have hyw : y ≠ w := by intro h; exact hxw (h ▸ hxy)
  have hwu : w ≠ u := by intro h; exact hzu.2 (h ▸ hzw)
  have hwv : w ≠ v := by intro h; exact hzv.2 (h ▸ hzw)
  have hab : E a u := hs u a hAu
  have hanv : ¬ E a v := fun h => hAv (hs a v h)
  have hbv : b ≠ v := by intro h; exact hirr v (h ▸ hvb)
  refine ⟨x,z,a,b,y,w,u,v,⟨hyw,hyu,hyv,hwu,hwv,huv⟩,?_,?_,?_,?_⟩
  · refine ⟨?_,Or.inl rfl,hxy,?_⟩
    · rintro (h|h|h|h)
      · exact hyx h.symm
      · exact hwx h.symm
      · exact hxu.1 h
      · exact hxv.1 h
    · intro c hc hxc
      rcases hc with h|h|h|h
      · exact h
      · exact False.elim (hxw (h ▸ hxc))
      · exact False.elim (hxu.2 (h ▸ hxc))
      · exact False.elim (hxv.2 (h ▸ hxc))
  · refine ⟨?_,Or.inl rfl,hzw,?_⟩
    · rintro (h|h|h)
      · exact hwz h.symm
      · exact hzu.1 h
      · exact hzv.1 h
    · intro c hc hzc
      rcases hc with h|h|h
      · exact h
      · exact False.elim (hzu.2 (h ▸ hzc))
      · exact False.elim (hzv.2 (h ▸ hzc))
  · refine ⟨?_,Or.inl rfl,hab,?_⟩
    · rintro (h|h)
      · exact hau h
      · exact hav h
    · intro c hc hac
      rcases hc with h|h
      · exact h
      · exact False.elim (hanv (h ▸ hac))
  · exact ⟨hbv,rfl,hby,fun _ h _ => h⟩

theorem bad_imp_four (E : V → V → Prop)
    (hirr : ∀ a, ¬ E a a) (hs : ∀ a b, E a b → E b a)
    (hnoniso : ∀ a, ∃ b, E a b) : Bad E → Four E := by
  rintro ⟨u,v,x,z,huv,hxz,htuv,htxz,hxu,hxv,hzu,hzv⟩
  obtain ⟨w,hwx,hwz,hw⟩ := notTwin_cases E htxz
  obtain ⟨a,hau,hav,ha⟩ := notTwin_cases E htuv
  rcases hw with ⟨hxw,hzw⟩ | ⟨hxw,hzw⟩ <;> rcases ha with ⟨hAu,hAv⟩ | ⟨hAu,hAv⟩
  · exact oriented_bad_imp_four E hirr hs hnoniso huv hxz.symm hzu hzv hxu hxv hwz hwx hzw hxw hau hav hAu hAv
  · exact oriented_bad_imp_four E hirr hs hnoniso huv.symm hxz.symm hzv hzu hxv hxu hwz hwx hzw hxw hav hau hAv hAu
  · exact oriented_bad_imp_four E hirr hs hnoniso huv hxz hxu hxv hzu hzv hwx hwz hxw hzw hau hav hAu hAv
  · exact oriented_bad_imp_four E hirr hs hnoniso huv.symm hxz hxv hxu hzv hzu hwx hwz hxw hzw hav hau hAv hAu

-- The central theorem: no four-force chronology iff the complement's
-- common neighbors of every distinct non-twin pair are pairwise twins.
theorem four_iff_bad (E : V → V → Prop)
    (hirr : ∀ a, ¬ E a a) (hs : ∀ a b, E a b → E b a)
    (hnoniso : ∀ a, ∃ b, E a b) : Four E ↔ Bad E :=
  ⟨four_imp_bad E hs, bad_imp_four E hirr hs hnoniso⟩

#print axioms four_iff_bad
end TwinForcing
