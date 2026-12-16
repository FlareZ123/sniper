import Std.Tactic.BVDecide

namespace P3Transitive85
abbrev C := BitVec 3
structure Rules where
  L : C → C → C
  M : C → C → C → C
  R : C → C → C

def shore (h : C) : Bool := decide (h < 4#3)
def Legal (T : Rules) : Prop := ∀ h c : C, h ≠ c →
  T.L h c ≠ h ∧ T.L h c ≠ c ∧ T.R h c ≠ h ∧ T.R h c ≠ c

def Proper (h k a c b : C) : Prop :=
  a ≠ c ∧ c ≠ b ∧ a ≠ h ∧ a ≠ k ∧ c ≠ h ∧ c ≠ k ∧ b ≠ h ∧ b ≠ k

def Hit (T : Rules) (h a c b : C) : Prop :=
  T.L h c = a ∨ T.M h a b = c ∨ T.R h c = b

def Separates (T : Rules) : Prop := ∀ h k a c b : C,
  shore h = true → shore k = false → Proper h k a c b → Hit T h a c b ∨ Hit T k a c b

def Active (T : Rules) (h b c : C) : Prop :=
  h ≠ 0#3 ∧ h ≠ b ∧ h ≠ c ∧ c ≠ 0#3 ∧ c ≠ b ∧ T.L h c ≠ 0#3 ∧ T.R h c ≠ b

def CoverA (T : Rules) (b c : C) : Prop :=
  ∀ h : C, shore h = true → Active T h b c → T.M h 0#3 b = c

noncomputable def selector (T : Rules) (b c : C) : Bool := by
  classical
  exact if CoverA T b c then true else false

theorem selected_hit (T : Rules) (sep : Separates T) (h b c : C)
    (hs : selector T b c = shore h) (act : Active T h b c) : T.M h 0#3 b = c := by
  classical
  by_cases cov : CoverA T b c
  · have hh : shore h = true := by simpa [selector, cov] using hs.symm
    exact cov h hh act
  · have hh : shore h = false := by simpa [selector, cov] using hs.symm
    have ex : ∃ k : C, shore k = true ∧ Active T k b c ∧ T.M k 0#3 b ≠ c := by
      apply Classical.byContradiction
      intro nex
      apply cov
      intro k hk ak
      apply Classical.byContradiction
      intro nk
      exact nex ⟨k, hk, ak, nk⟩
    obtain ⟨k, hk, ak, nk⟩ := ex
    rcases act with ⟨h0,hb,hc,c0,cb,hl,hr⟩
    rcases ak with ⟨k0,kb,kc,_,_,kl,kr⟩
    have hp : Proper k h 0#3 c b := ⟨Ne.symm c0,cb,Ne.symm k0,Ne.symm h0,Ne.symm kc,Ne.symm hc,Ne.symm kb,Ne.symm hb⟩
    rcases sep k h 0#3 c b hk hh hp with hitk | hith
    · rcases hitk with l | m | r
      · exact False.elim (kl l)
      · exact False.elim (nk m)
      · exact False.elim (kr r)
    · rcases hith with l | m | r
      · exact False.elim (hl l)
      · exact m
      · exact False.elim (hr r)

/-- `p h` is the inverse colour transport from hub h to hub 0.
Only the endpoint transport is assumed: the middle rule is arbitrary. -/
def Normalized (T : Rules) (p : C → C → C) : Prop := ∀ h c : C, h ≠ c →
  p h (T.L h c) = T.L 0#3 (p h c) ∧ p h (T.R h c) = T.R 0#3 (p h c)

theorem norm_clause (T : Rules) (p : C → C → C) (norm : Normalized T p)
    (sep : Separates T) (h b c d : C)
    (h0 : h ≠ 0#3) (hb : h ≠ b) (hc : h ≠ c) (hd : h ≠ d)
    (c0 : c ≠ 0#3) (d0 : d ≠ 0#3) (cb : c ≠ b) (db : d ≠ b) (cd : c ≠ d) :
    selector T b c = shore h → selector T b d = shore h →
    T.L 0#3 (p h c) ≠ p h 0#3 → T.R 0#3 (p h c) ≠ p h b →
    T.L 0#3 (p h d) ≠ p h 0#3 → T.R 0#3 (p h d) ≠ p h b → False := by
  intro sc sd lc rc ld rd
  have lc' : T.L h c ≠ 0#3 := by
    intro eq
    apply lc
    rw [← (norm h c hc).1, eq]
  have rc' : T.R h c ≠ b := by
    intro eq
    apply rc
    rw [← (norm h c hc).2, eq]
  have ld' : T.L h d ≠ 0#3 := by
    intro eq
    apply ld
    rw [← (norm h d hd).1, eq]
  have rd' : T.R h d ≠ b := by
    intro eq
    apply rd
    rw [← (norm h d hd).2, eq]
  have mc := selected_hit T sep h b c sc ⟨h0,hb,hc,c0,cb,lc',rc'⟩
  have md := selected_hit T sep h b d sd ⟨h0,hb,hd,d0,db,ld',rd'⟩
  exact cd (mc.symm.trans md)

#print axioms selected_hit
#print axioms norm_clause
end P3Transitive85
