import Threshold120
namespace Defense120
set_option linter.unusedSimpArgs false

def MatchFree (s : Board) (mate : Point → Point) : Prop :=
  ∀ p, Free s p → Free s (mate p) ∧ mate p ≠ p ∧ mate (mate p) = p

def PairCover (s : Board) (mate : Point → Point) (r : Nat) : Prop :=
  ∀ f, Flat f → Blocked s f ∨ r < missing s f ∨
    ∃ p ∈ f, Free s p ∧ mate p ∈ f

theorem pair_cover_safe {s : Board} {mate : Point → Point} {r : Nat}
    (hd : Disjoint s) (hc : PairCover s mate r) : Safe s := by
  intro f hf
  rcases hc f hf with hb | hm | ⟨p,hp,hfree,_⟩
  · obtain ⟨p,hp,hb⟩ := hb
    exact ⟨p,hp,hd p hb⟩
  · apply Classical.byContradiction
    intro hn
    have hz : missing s f = 0 := by
      apply List.countP_eq_zero.mpr
      intro p hp hnot
      have ha : s.a p = false := by simpa using hnot
      exact hn ⟨p,hp,ha⟩
    omega
  · exact ⟨p,hp,hfree.1⟩

theorem pair_mate_free_after {s : Board} {p q : Point} (hq : Free s q) (hne : q ≠ p) :
    Free (maker s p) q := by
  exact ⟨by simpa [maker,hne] using hq.1,hq.2⟩

theorem pair_free_after_iff (s : Board) (p q x : Point) :
    Free (breaker (maker s p) q) x ↔ Free s x ∧ x ≠ p ∧ x ≠ q := by
  simp only [Free,breaker,maker]
  by_cases hp : x = p <;> by_cases hq : x = q <;> simp [hp,hq]

theorem pair_match_after {s : Board} {mate : Point → Point} {p : Point}
    (hm : MatchFree s mate) (hp : Free s p) : MatchFree (breaker (maker s p) (mate p)) mate := by
  intro x hx
  obtain ⟨hxf,hxp,hxq⟩ := (pair_free_after_iff s p (mate p) x).mp hx
  obtain ⟨hmf,hmx,hmm⟩ := hm x hxf
  obtain ⟨_,_,hmp⟩ := hm p hp
  refine ⟨(pair_free_after_iff s p (mate p) (mate x)).mpr ⟨hmf,?_,?_⟩,hmx,hmm⟩
  · intro he
    apply hxq
    have hh := congrArg mate he
    simpa [hmm] using hh
  · intro he
    apply hxp
    have hh := congrArg mate he
    simpa [hmm,hmp] using hh

theorem pair_safe_after_maker {s : Board} {mate : Point → Point} {p : Point} {r : Nat}
    (hd : Disjoint s) (hm : MatchFree s mate) (hp : Free s p)
    (hc : PairCover s mate (r+1)) : Safe (maker s p) := by
  intro f hf
  rcases hc f hf with hb | hx | ⟨x,hx,hxf,hmx⟩
  · obtain ⟨x,hx,hb⟩ := hb
    exact ⟨x,hx,maker_disjoint hd hp x hb⟩
  · have hh := missing_maker_bound s p f hf.2.1
    have hz : 0 < missing (maker s p) f := by omega
    apply Classical.byContradiction
    intro hn
    have he : missing (maker s p) f = 0 := by
      apply List.countP_eq_zero.mpr
      intro x hx hbad
      exact hn ⟨x,hx,by simpa using hbad⟩
    omega
  · by_cases he : x = p
    · obtain ⟨hmf,hmne,_⟩ := hm x hxf
      subst x
      exact ⟨mate p,hmx,(pair_mate_free_after hmf hmne).1⟩
    · exact ⟨x,hx,(pair_mate_free_after hxf he).1⟩

theorem pair_cover_after {s : Board} {mate : Point → Point} {p : Point} {r : Nat}
    (_hm : MatchFree s mate) (_hp : Free s p) (hc : PairCover s mate (r+1)) :
    PairCover (breaker (maker s p) (mate p)) mate r := by
  intro f hf
  rcases hc f hf with hb | hx | ⟨x,hx,hxf,hmx⟩
  · obtain ⟨x,hx,hb⟩ := hb
    exact Or.inl ⟨x,hx,by simp [breaker,maker,hb]⟩
  · apply Or.inr; apply Or.inl
    have hh := missing_maker_bound s p f hf.2.1
    change r < missing (maker s p) f
    omega
  · by_cases hxp : x = p
    · exact Or.inl ⟨mate p,by simpa [hxp] using hmx,by simp [breaker]⟩
    · by_cases hxq : x = mate p
      · exact Or.inl ⟨mate p,by simpa [hxq] using hx,by simp [breaker]⟩
      · exact Or.inr (Or.inr ⟨x,hx,(pair_free_after_iff s p (mate p) x).mpr ⟨hxf,hxp,hxq⟩,hmx⟩)

theorem pairing_defense (r : Nat) (s : Board) (mate : Point → Point)
    (hd : Disjoint s) (hm : MatchFree s mate) (hc : PairCover s mate r) :
    Defense (2*r) true s := by
  induction r generalizing s with
  | zero => exact pair_cover_safe hd hc
  | succ r ih =>
    have he : 2*(r+1) = (2*r+1)+1 := by omega
    rw [he]
    refine ⟨pair_cover_safe hd hc,?_⟩
    intro p hp
    obtain ⟨hq,hne,_⟩ := hm p hp
    have hq' := pair_mate_free_after hq hne
    refine ⟨pair_safe_after_maker hd hm hp hc,Or.inr ⟨mate p,hq',?_⟩⟩
    exact ih _ (breaker_disjoint (maker_disjoint hd hp) hq') (pair_match_after hm hp) (pair_cover_after hm hp hc)

#print axioms pairing_defense
end Defense120
