import BinaryGate57

namespace BinaryGate57.Model
variable {V : Type} (G : Model V)

/-- An unmarked, unshielded lower neighbor. -/
def BadLower (u v : V) : Prop := G.d u v = 1 ∧ G.h u + 1 = G.h v ∧ ¬ G.M u ∧ ¬ G.Shield u

def UniqueBad : Prop := ∀ u z v, G.BadLower u v → G.BadLower z v → ¬ G.E v → u=z

/-- Parent changes occur at marked heads, and only to unmarked parents. -/
def GoodChange (q : V → V) : Prop := ∀ v, q v ≠ G.p v → G.M v ∧ ¬ G.M (q v)

theorem stable_hole {q : V → V} (chg : G.GoodChange q) {u : V} (nu : ¬ G.M u) : q u=G.p u := by
  apply Classical.byContradiction
  intro h
  exact nu (chg u h).1

theorem switch_cover {q : V → V} (chg : G.GoodChange q) :
    ∀ u v, G.d u v=1 → q u≠v → q v≠u → G.M u ∨ G.M v := by
  intro u v e hu hv
  by_cases mu : G.M u
  · exact Or.inl mu
  by_cases mv : G.M v
  · exact Or.inr mv
  have su := G.stable_hole chg mu
  have sv := G.stable_hole chg mv
  rw [su] at hu
  rw [sv] at hv
  exact G.cover u v e hu hv

theorem switch_shared {q : V → V} (chg : G.GoodChange q)
    (qr : q G.r=G.r) (qp : ∀ v, v≠G.r → G.d v (q v)=1 ∧ G.h (q v)+1=G.h v) :
    ∀ a c z, G.d a c=1 → q a≠c → q c≠a → G.d z c=1 → q z≠c → q c≠z →
       ¬ G.M a → ¬ G.M z → a=z := by
  intro a c z ea pac pca ez pzc pcz na nz
  rw [G.stable_hole chg na] at pac
  rw [G.stable_hole chg nz] at pzc
  by_cases same : q c=G.p c
  · rw [same] at pca pcz
    exact G.shared a c z ea pac pca ez pzc pcz na nz
  have cr : c≠G.r := by
    intro eq
    subst c
    exact same (qr.trans G.root_parent.symm)
  obtain ⟨eqc, hqc⟩ := qp c cr
  rw [G.symm c (q c)] at eqc
  have oldq : G.Cotree (q c) c := by
    refine ⟨eqc,?_,Ne.symm same⟩
    intro pp
    have hl := G.parent_lower eqc pp
    omega
  have nq := (chg c same).2
  have oldparent (w : V) (ew : G.d w c=1) (pwc : G.p w≠c) (qcw : q c≠w) (nw : ¬ G.M w) : G.p c=w := by
    apply Classical.byContradiction
    intro pcw
    have ct : G.Cotree w c := ⟨ew,pwc,pcw⟩
    exact qcw (G.same_hole oldq ct nq nw)
  exact (oldparent a ea pac pca na).symm.trans (oldparent z ez pzc pcz nz)

/-- Same distance model with a different BFS parent function. -/
def reparent (q : V → V) (chg : G.GoodChange q) (qr : q G.r=G.r)
    (qp : ∀ v, v≠G.r → G.d v (q v)=1 ∧ G.h (q v)+1=G.h v) : Model V :=
  { G with
    p := q
    root_parent := qr
    parent := qp
    cover := G.switch_cover chg
    shared := G.switch_shared chg qr qp }

noncomputable def switched (v : V) : V := by
  classical
  exact if h : G.M v ∧ ¬ G.E v ∧ ∃ u, G.BadLower u v then Classical.choose h.2.2 else G.p v

theorem switch_choice {v : V} (h : G.M v ∧ ¬ G.E v ∧ ∃ u, G.BadLower u v) : G.BadLower (G.switched v) v := by
  classical
  unfold switched
  rw [dite_eq_left h]
  exact Classical.choose_spec h.2.2

theorem switch_good : G.GoodChange G.switched := by
  classical
  intro v ch
  by_cases h : G.M v ∧ ¬ G.E v ∧ ∃ u, G.BadLower u v
  · exact ⟨h.1,(G.switch_choice h).2.2.1⟩
  · exact False.elim (ch (by simp [switched,h]))

theorem switch_root : G.switched G.r=G.r := by
  classical
  have no : ¬ ∃ u, G.BadLower u G.r := by
    rintro ⟨u,_,h,_,_⟩
    change G.d G.r u + 1 = G.d G.r G.r at h
    have zr := G.self G.r
    omega
  simp [switched,no,G.root_parent]

theorem switch_parent (v : V) (vr : v≠G.r) :
    G.d v (G.switched v)=1 ∧ G.h (G.switched v)+1=G.h v := by
  classical
  by_cases h : G.M v ∧ ¬ G.E v ∧ ∃ u, G.BadLower u v
  · obtain ⟨d,hv,_,_⟩ := G.switch_choice h
    exact ⟨(G.symm v (G.switched v)).trans d,hv⟩
  · simpa [switched,h] using G.parent v vr

noncomputable def switchedModel : Model V := G.reparent G.switched G.switch_good G.switch_root G.switch_parent

theorem switched_rise (U : G.UniqueBad) : G.switchedModel.RiseRule := by
  intro u v ct nu hr
  change G.Shield u ∨ G.E v
  by_cases sh : G.Shield u
  · exact Or.inl sh
  by_cases ev : G.E v
  · exact Or.inr ev
  have vm : G.M v := G.switchedModel.cover_other ct nu
  have bad : G.BadLower u v := ⟨ct.1,hr,nu,sh⟩
  have choice := G.switch_choice ⟨vm,ev,u,bad⟩
  have same := U (G.switched v) u v choice bad ev
  exact False.elim (ct.2.2 same)

theorem switched_down (D : G.DownRule) : G.switchedModel.DownRule := by
  intro u v ct nu hd
  have su := G.stable_hole G.switch_good nu
  have old : G.Cotree u v := by
    refine ⟨ct.1,?_,?_⟩
    · intro p
      exact ct.2.1 (su.trans p)
    · intro p
      have e : G.d v u=1 := (G.symm v u).trans ct.1
      have hl := G.parent_lower e p
      change G.h v+1=G.h u at hd
      omega
  exact D u v old nu hd

/-- Stronger criterion: each nonexceptional head has at most one bad lower
neighbor. The literal selected marks and original cotree budget are unchanged. -/
theorem resolves_parent_switch (U : G.UniqueBad) (D : G.DownRule) {x y : V} (C : G.Collision x y) : x=y :=
  G.switchedModel.resolves (G.switched_rise U) (G.switched_down D) C

end BinaryGate57.Model

#print axioms BinaryGate57.Model.switch_shared
#print axioms BinaryGate57.Model.resolves_parent_switch
