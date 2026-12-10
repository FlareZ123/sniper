import Lean

namespace Rest77
variable {V : Type} (adj : V → V → Prop)
def N (A : V → Prop) (v : V) : Prop := ∃ u, A u ∧ adj v u
def Indep (A : V → Prop) : Prop := ∀ u v, A u → A v → ¬adj u v
def ClawFree : Prop := ∀ v a b c, adj v a → adj v b → adj v c →
  a ≠ b → a ≠ c → b ≠ c → adj a b ∨ adj a c ∨ adj b c
def Restrained (A : V → Prop) : Prop := ∀ v, ¬A v → N adj A v ∧ N adj (fun u => ¬A u) v

-- A finite greedy maximal independent set, with eligible vertices prescribed.
theorem greedy (hsym : ∀ {u v}, adj u v → adj v u) (hirr : ∀ v, ¬adj v v)
    (E : V → Prop) (L : List V) :
    ∃ J : V → Prop, (∀ v, J v → E v ∧ v ∈ L) ∧ Indep adj J ∧
      (∀ v, E v → v ∈ L → ¬J v → N adj J v) := by
  classical
  induction L with
  | nil =>
    refine ⟨fun _ => False, ?_, ?_, ?_⟩
    · intro v h; exact False.elim h
    · intro u v h; exact False.elim h
    · intro v _ h; simp at h
  | cons a L ih =>
    obtain ⟨J,hJ,hind,hmax⟩ := ih
    by_cases h : E a ∧ ¬J a ∧ ¬N adj J a
    · let K : V → Prop := fun v => J v ∨ v = a
      refine ⟨K, ?_, ?_, ?_⟩
      · intro v hv
        rcases hv with hv | rfl
        · exact ⟨(hJ v hv).1,List.mem_cons_of_mem _ (hJ v hv).2⟩
        · exact ⟨h.1,List.mem_cons_self⟩
      · intro u v hu hv huv
        rcases hu with hu | rfl <;> rcases hv with hv | rfl
        · exact hind u v hu hv huv
        · exact h.2.2 ⟨u,hu,hsym huv⟩
        · exact h.2.2 ⟨v,hv,huv⟩
        · exact hirr _ huv
      · intro v hv hm hn
        rcases List.mem_cons.mp hm with he | hm
        · exact False.elim (hn (Or.inr he))
        · obtain ⟨w,hw,hvw⟩ := hmax v hv hm (fun hj => hn (Or.inl hj))
          exact ⟨w,Or.inl hw,hvw⟩
    · refine ⟨J, ?_, hind, ?_⟩
      · intro v hv; exact ⟨(hJ v hv).1,List.mem_cons_of_mem _ (hJ v hv).2⟩
      · intro v hv hm hn
        rcases List.mem_cons.mp hm with rfl | hm
        · apply Classical.byContradiction; intro hneg; exact h ⟨hv,hn,hneg⟩
        · exact hmax v hv hm hn

-- General construction: retain one color and greedily retain independent
-- eligible vertices from the other colors, then restore isolated vertices.
theorem rainbowRestrained
    (hsym : ∀ {u v}, adj u v → adj v u) (hirr : ∀ v, ¬adj v v)
    (hcf : ClawFree adj) (L : List V) (hL : ∀ v, v ∈ L)
    (A B C : V → Prop)
    (hab : ∀ v, A v → ¬B v) (hac : ∀ v, A v → ¬C v)
    (hbc : ∀ v, B v → ¬C v)
    (hdom : ∀ v, ¬(A v ∨ B v ∨ C v) → N adj A v ∧ N adj B v ∧ N adj C v) :
    ∃ S : V → Prop, (∀ v, S v → A v ∨ B v ∨ C v) ∧ Restrained adj S := by
  classical
  let D : V → Prop := fun v => A v ∨ B v ∨ C v
  let E : V → Prop := fun v => D v ∧ ¬A v ∧ ¬N adj A v
  obtain ⟨J,hJ,hind,hmax⟩ := greedy adj hsym hirr E L
  let T : V → Prop := fun v => A v ∨ J v
  have sub : ∀ v, T v → D v := by
    intro v h
    rcases h with ha | hj
    · exact Or.inl ha
    · exact (hJ v hj).1.1
  have dom : ∀ v, ¬T v → N adj T v := by
    intro v ht
    by_cases hd : D v
    · by_cases ha : N adj A v
      · obtain ⟨w,hw,hvw⟩ := ha; exact ⟨w,Or.inl hw,hvw⟩
      · have he : E v := ⟨hd,fun hv => ht (Or.inl hv),ha⟩
        obtain ⟨w,hw,hvw⟩ := hmax v he (hL v) (fun hv => ht (Or.inr hv))
        exact ⟨w,Or.inr hw,hvw⟩
    · obtain ⟨w,hw,hvw⟩ := (hdom v hd).1
      exact ⟨w,Or.inl hw,hvw⟩
  have outside : ∀ v, ¬D v → N adj (fun u => ¬T u) v := by
    intro v hd
    apply Classical.byContradiction
    intro hn
    obtain ⟨⟨a,ha,hva⟩,⟨b,hb,hvb⟩,⟨c,hc,hvc⟩⟩ := hdom v hd
    have hbT : T b := Classical.byContradiction (fun h => hn ⟨b,h,hvb⟩)
    have hcT : T c := Classical.byContradiction (fun h => hn ⟨c,h,hvc⟩)
    have hbJ : J b := hbT.resolve_left (fun h => hab b h hb)
    have hcJ : J c := hcT.resolve_left (fun h => hac c h hc)
    have hna := (hJ b hbJ).1.2.2
    have hnc := (hJ c hcJ).1.2.2
    have hab' : a ≠ b := fun h => hab b (h ▸ ha) hb
    have hac' : a ≠ c := fun h => hac c (h ▸ ha) hc
    have hbc' : b ≠ c := fun h => hbc c (h ▸ hb) hc
    rcases hcf v a b c hva hvb hvc hab' hac' hbc' with h | h | h
    · exact hna ⟨a,ha,hsym h⟩
    · exact hnc ⟨a,ha,hsym h⟩
    · exact hind b c hbJ hcJ h
  let S : V → Prop := fun v => T v ∨ ¬N adj (fun u => ¬T u) v
  refine ⟨S, ?_, ?_⟩
  · intro v hv
    rcases hv with ht | hN
    · exact sub v ht
    · exact Classical.byContradiction (fun hd => hN (outside v hd))
  · intro v hv
    have ht : ¬T v := fun h => hv (Or.inl h)
    have hn : N adj (fun u => ¬T u) v := Classical.byContradiction (fun h => hv (Or.inr h))
    obtain ⟨w,hw,hvw⟩ := dom v ht
    obtain ⟨z,hz,hvz⟩ := hn
    refine ⟨⟨w,Or.inl hw,hvw⟩, ⟨z,?_,hvz⟩⟩
    intro hs
    rcases hs with hs | hs
    · exact hz hs
    · exact hs ⟨v,ht,hsym hvz⟩

#print axioms greedy
#print axioms rainbowRestrained
end Rest77
