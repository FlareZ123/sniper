import Std

namespace PairCorona75

inductive Reach {V : Type} (adj : V → V → Prop) : Nat → V → V → Prop
| zero (u : V) : Reach adj 0 u u
| succ {r u v w} : Reach adj r u v → (v=w ∨ adj v w) → Reach adj (r+1) u w

def BurnsIn {V : Type} (adj : V → V → Prop) (k : Nat) : Prop :=
  ∃ ign : Fin k → V, ∀ v, ∃ i : Fin k, Reach adj i.val (ign i) v

abbrev V (W : Type) := W × Fin 3

-- The two private vertices are joined to their hub, and their mutual
-- edge is independently optional; only hubs have inter-fiber edges.
def Adj {W : Type} (E : W → W → Prop) (decor : W → Prop) (u v : V W) : Prop :=
  u ≠ v ∧ ((u.1=v.1 ∧ (u.2=0 ∨ v.2=0 ∨ decor u.1)) ∨
    (u.2=0 ∧ v.2=0 ∧ E u.1 v.1))

theorem reach0 {W : Type} {E : W → W → Prop} {u v : W} (h : Reach E 0 u v) : u=v := by
  cases h
  rfl

theorem project_step {W : Type} {E : W → W → Prop} {decor : W → Prop} {u v : V W}
    (h : u=v ∨ Adj E decor u v) : u.1=v.1 ∨ E u.1 v.1 := by
  rcases h with he | ha
  · exact Or.inl (congrArg Prod.fst he)
  · rcases ha.2 with hs | he
    · exact Or.inl hs.1
    · exact Or.inr he.2.2

theorem project {W : Type} {E : W → W → Prop} {decor : W → Prop} {r : Nat} {u v : V W}
    (h : Reach (Adj E decor) r u v) : Reach E r u.1 v.1 := by
  induction h with
  | zero u => exact Reach.zero u.1
  | succ h hs ih => exact Reach.succ ih (project_step hs)

-- The final step into either private vertex stays within its fiber,
-- including if the optional edge is present or the step is a wait.
theorem private_step {W : Type} {E : W → W → Prop} {decor : W → Prop} {u v : V W}
    (hv : v.2≠0) (h : u=v ∨ Adj E decor u v) : u.1=v.1 := by
  rcases h with he | ha
  · exact congrArg Prod.fst he
  · rcases ha.2 with hs | he
    · exact hs.1
    · exact False.elim (hv he.2.1)

theorem trim_private {W : Type} {E : W → W → Prop} {decor : W → Prop} {r : Nat} {u v : V W}
    (hv : v.2≠0) (h : Reach (Adj E decor) (r+1) u v) : Reach E r u.1 v.1 := by
  cases h with
  | succ h hs =>
    have he := private_step hv hs
    exact he ▸ project h

theorem hub_lift {W : Type} {E : W → W → Prop} {decor : W → Prop} {r : Nat} {u v : W}
    (h : Reach E r u v) : Reach (Adj E decor) r (u,0) (v,0) := by
  classical
  induction h with
  | zero u => exact Reach.zero (u,0)
  | @succ r u v w h hs ih =>
    apply Reach.succ ih
    rcases hs with he | ha
    · exact Or.inl (congrArg (fun z : W => (z,(0 : Fin 3))) he)
    · by_cases he : v=w
      · exact Or.inl (congrArg (fun z : W => (z,(0 : Fin 3))) he)
      · exact Or.inr ⟨fun h => he (congrArg Prod.fst h),Or.inr ⟨rfl,rfl,ha⟩⟩

theorem hub_fiber {W : Type} {E : W → W → Prop} {decor : W → Prop} (v : V W) :
    ((v.1,0) : V W)=v ∨ Adj E decor (v.1,0) v := by
  classical
  by_cases he : ((v.1,0) : V W)=v
  · exact Or.inl he
  · exact Or.inr ⟨he,Or.inl ⟨rfl,Or.inl rfl⟩⟩

theorem choose_private {W : Type} (x : W) (u : V W) : ∃ v : V W, v.1=x ∧ v.2≠0 ∧ v≠u := by
  by_cases he : u.2=1
  · refine ⟨(x,2),rfl,by change (2 : Fin 3)≠0; decide,?_⟩
    intro h
    have h2 := congrArg Prod.snd h
    rw [he] at h2
    exact (by decide : (2 : Fin 3)≠1) h2
  · refine ⟨(x,1),rfl,by change (1 : Fin 3)≠0; decide,?_⟩
    intro h
    exact he (congrArg Prod.snd h).symm

theorem burning_upper {W : Type} (d : W) (E : W → W → Prop) (decor : W → Prop)
    {k : Nat} (h : BurnsIn E k) : BurnsIn (Adj E decor) (k+1) := by
  obtain ⟨ign,hi⟩ := h
  let lift : Fin (k+1) → V W := fun i => if h : i.val-1<k ∧ 0<i.val then (ign ⟨i.val-1,h.1⟩,0) else (d,0)
  refine ⟨lift,?_⟩
  intro v
  obtain ⟨i,hv⟩ := hi v.1
  refine ⟨⟨i.val+1,by omega⟩,?_⟩
  have he : lift ⟨i.val+1,by omega⟩ = (ign i,0) := by
    simp [lift,i.isLt]
  rw [he]
  exact Reach.succ (hub_lift hv) (hub_fiber v)

theorem burning_lower {W : Type} (E : W → W → Prop) (decor : W → Prop)
    {k : Nat} (h : BurnsIn (Adj E decor) (k+1)) : BurnsIn E k := by
  obtain ⟨ign,hi⟩ := h
  let lower : Fin k → W := fun i => (ign ⟨i.val+1,by omega⟩).1
  refine ⟨lower,?_⟩
  intro x
  obtain ⟨v,hx,hprivate,hne⟩ := choose_private x (ign 0)
  obtain ⟨i,hv⟩ := hi v
  have hpos : i.val>0 := by
    by_cases hz : i.val=0
    · have h0 : i=0 := Fin.ext hz
      subst i
      exact False.elim (hne (reach0 hv).symm)
    · omega
  let j : Fin k := ⟨i.val-1,by omega⟩
  refine ⟨j,?_⟩
  have he : j.val+1=i.val := by dsimp [j]; omega
  have hs : Reach (Adj E decor) (j.val+1) (ign i) v := he.symm ▸ hv
  have ht := trim_private hprivate hs
  have hign : lower j=(ign i).1 := by
    unfold lower
    have ee : (⟨j.val+1,by omega⟩ : Fin (k+1))=i := Fin.ext he
    rw [ee]
  rw [hign,←hx]
  exact ht

theorem burning_shift {W : Type} (d : W) (E : W → W → Prop) (decor : W → Prop) (k : Nat) :
    BurnsIn (Adj E decor) (k+1) ↔ BurnsIn E k :=
  ⟨burning_lower E decor,burning_upper d E decor⟩

-- Connected core on five vertices: a two-round burning iff some closed
-- one-ball misses at most one vertex. This is the exact cover criterion.
theorem two_round_iff {W : Type} (E : W → W → Prop) :
    BurnsIn E 2 ↔ ∃ u v : W, ∀ w, w=v ∨ w=u ∨ E u w := by
  constructor
  · rintro ⟨ign,h⟩
    refine ⟨ign 1,ign 0,?_⟩
    intro w
    obtain ⟨i,hi⟩ := h w
    have hc : i=0 ∨ i=1 := (by decide : ∀ j : Fin 2, j=0 ∨ j=1) i
    rcases hc with rfl | rfl
    · exact Or.inl (reach0 hi).symm
    · cases hi with
      | succ h0 hs =>
        have he := reach0 h0
        subst_vars
        rcases hs with he | ha
        · exact Or.inr (Or.inl he.symm)
        · exact Or.inr (Or.inr ha)
  · rintro ⟨u,v,h⟩
    refine ⟨fun i => if i=0 then v else u,?_⟩
    intro w
    rcases h w with he | he | ha
    · refine ⟨0,?_⟩
      subst w
      simpa using Reach.zero (adj := E) v
    · refine ⟨1,?_⟩
      subst w
      simpa using Reach.succ (Reach.zero (adj := E) u) (Or.inl rfl)
    · refine ⟨1,?_⟩
      simpa using Reach.succ (Reach.zero u) (Or.inr ha)

#print axioms trim_private
#print axioms burning_upper
#print axioms burning_lower
#print axioms burning_shift
#print axioms two_round_iff
end PairCorona75
