import Std

/-! Independent logical kernels for LMP 5.1 and the single-flow
    Horn presentation of all critical independent sets. No graph finiteness
    is required for these kernels. Finite maximum-flow existence and the
    mathematical capacity identities are supplied separately. -/
namespace LarsonClosure101

variable {V : Type}

abbrev SetV (V : Type) := V → Prop

def Sub (a b : SetV V) : Prop := ∀ v, a v → b v

def Independent (edge : V → V → Prop) (s : SetV V) : Prop :=
  ∀ u v, s u → s v → ¬ edge u v

def Closed (imp : V → V → Prop) (s : SetV V) : Prop :=
  ∀ u v, s u → imp u v → s v

inductive Reach (imp : V → V → Prop) : V → V → Prop
  | refl (x : V) : Reach imp x x
  | step {x y z : V} : Reach imp x y → imp y z → Reach imp x z

theorem Reach.trans {imp : V → V → Prop} {x y z : V}
    (h : Reach imp x y) (k : Reach imp y z) : Reach imp x z := by
  induction k with
  | refl => exact h
  | step _ e ih => exact Reach.step ih e

theorem closed_reach {imp : V → V → Prop} {s : SetV V}
    (h : Closed imp s) {x y : V} (hx : s x) (r : Reach imp x y) : s y := by
  induction r with
  | refl => exact hx
  | step _ e ih => exact h _ _ ih e

def Closure (imp : V → V → Prop) (p : SetV V) : SetV V :=
  fun y => ∃ x, p x ∧ Reach imp x y

theorem seed_sub_closure (imp : V → V → Prop) (p : SetV V) : Sub p (Closure imp p) := by
  intro v hv
  exact ⟨v, hv, Reach.refl v⟩

theorem closure_closed (imp : V → V → Prop) (p : SetV V) : Closed imp (Closure imp p) := by
  intro u v hu e
  obtain ⟨x, hx, r⟩ := hu
  exact ⟨x, hx, Reach.step r e⟩

theorem closure_least {imp : V → V → Prop} {p s : SetV V}
    (h₁ : Sub p s) (h₂ : Closed imp s) : Sub (Closure imp p) s := by
  intro v hv
  obtain ⟨x,hx,r⟩ := hv
  exact closed_reach h₂ (h₁ x hx) r

def Valid (edge imp : V → V → Prop) (pin s : SetV V) : Prop :=
  Sub pin s ∧ Closed imp s ∧ Independent edge s

def Feasible (edge imp : V → V → Prop) (pin : SetV V) (x : V) : Prop :=
  ∃ s, Valid edge imp pin s ∧ s x

def Maximal (edge imp : V → V → Prop) (pin s : SetV V) : Prop :=
  Valid edge imp pin s ∧ ∀ t, Valid edge imp pin t → Sub s t → Sub t s

theorem kernel_closure {edge imp : V → V → Prop} {pin : SetV V}
    (existsValid : ∃ s, Valid edge imp pin s) (x : V) :
    (∀ s, Valid edge imp pin s → s x) ↔ Closure imp pin x := by
  constructor
  · intro h
    obtain ⟨s, hs⟩ := existsValid
    have hl := closure_least hs.1 hs.2.1
    have hc : Valid edge imp pin (Closure imp pin) :=
      ⟨seed_sub_closure imp pin, closure_closed imp pin,
       fun u v hu hv => hs.2.2 u v (hl u hu) (hl v hv)⟩
    exact h _ hc
  · intro hx s hs
    exact closure_least hs.1 hs.2.1 x hx

theorem diadem_closure {edge imp : V → V → Prop} {pin : SetV V} (x : V) :
    Feasible edge imp pin x ↔ Independent edge (Closure imp (fun u => pin u ∨ u = x)) := by
  constructor
  · rintro ⟨s,hs,hx⟩
    have hp : Sub (fun u => pin u ∨ u = x) s := by
      intro u hu
      rcases hu with hu | rfl
      · exact hs.1 _ hu
      · exact hx
    have hl := closure_least hp hs.2.1
    exact fun u v hu hv => hs.2.2 u v (hl u hu) (hl v hv)
  · intro h
    refine ⟨Closure imp (fun u => pin u ∨ u = x), ⟨?_, closure_closed _ _, h⟩, ?_⟩
    · intro u hu
      exact ⟨u, Or.inl hu, Reach.refl u⟩
    · exact ⟨x, Or.inr rfl, Reach.refl x⟩

theorem nucleus_conflicts {edge imp : V → V → Prop} {pin : SetV V}
    (sym : ∀ u v, edge u v → edge v u)
    (existsValid : ∃ s, Valid edge imp pin s)
    (extend : ∀ s, Valid edge imp pin s → ∃ t, Maximal edge imp pin t ∧ Sub s t)
    (x : V) :
    (∀ s, Maximal edge imp pin s → s x) ↔
    Feasible edge imp pin x ∧
      (∀ y z, Feasible edge imp pin y → Reach imp x z → ¬ edge y z) := by
  constructor
  · intro h
    constructor
    · obtain ⟨s,hs⟩ := existsValid
      obtain ⟨t,ht,_⟩ := extend s hs
      exact ⟨t,ht.1,h t ht⟩
    · intro y z hy hz e
      obtain ⟨s,hs,hy⟩ := hy
      obtain ⟨t,ht,hst⟩ := extend s hs
      exact ht.1.2.2 y z (hst y hy) (closed_reach ht.1.2.1 (h t ht) hz) e
  · rintro ⟨⟨a,ha,hax⟩,hno⟩ s hs
    let t : SetV V := fun y => s y ∨ Reach imp x y
    have ht : Valid edge imp pin t := by
      refine ⟨?_, ?_, ?_⟩
      · intro u hu
        exact Or.inl (hs.1.1 u hu)
      · intro u v hu e
        rcases hu with hu | hu
        · exact Or.inl (hs.1.2.1 u v hu e)
        · exact Or.inr (Reach.step hu e)
      · intro u v hu hv e
        rcases hu with hu | hu <;> rcases hv with hv | hv
        · exact hs.1.2.2 u v hu hv e
        · exact hno u v ⟨s,hs.1,hu⟩ hv e
        · exact hno v u ⟨s,hs.1,hv⟩ hu (sym _ _ e)
        · exact ha.2.2 u v (closed_reach ha.2.1 hax hu) (closed_reach ha.2.1 hax hv) e
    exact hs.2 t ht (fun _ hv => Or.inl hv) x (Or.inr (Reach.refl x))

/-! Finite maximal extension, proved without an assumed maximality oracle. -/
noncomputable def cardOn (verts : List V) (s : SetV V) : Nat := by
  classical
  exact verts.countP (fun v => decide (s v))

theorem cardOn_bound (verts : List V) (s : SetV V) : cardOn verts s ≤ verts.length := by
  unfold cardOn
  exact List.countP_le_length

noncomputable def bit (p : Prop) : Nat := by
  classical
  exact if p then 1 else 0
@[simp] theorem bit_true (p : Prop) (h : p) : bit p = 1 := by simp [bit,h]
@[simp] theorem bit_false (p : Prop) (h : ¬ p) : bit p = 0 := by simp [bit,h]

theorem cardOn_cons (v : V) (verts : List V) (s : SetV V) :
    cardOn (v :: verts) s = cardOn verts s + bit (s v) := by
  classical
  simp [cardOn,List.countP_cons,bit]

theorem cardOn_mono (verts : List V) {s t : SetV V} (h : Sub s t) :
    cardOn verts s ≤ cardOn verts t := by
  classical
  induction verts with
  | nil => simp [cardOn]
  | cons v l ih =>
    rw [cardOn_cons,cardOn_cons]
    by_cases hs : s v
    · have ht := h v hs
      simp [hs,ht]; omega
    · by_cases ht : t v <;> simp [hs,ht] <;> omega

theorem cardOn_strict (verts : List V) {s t : SetV V} (h : Sub s t)
    (witness : ∃ v ∈ verts, t v ∧ ¬ s v) : cardOn verts s < cardOn verts t := by
  classical
  induction verts with
  | nil => simp at witness
  | cons v l ih =>
    rw [cardOn_cons,cardOn_cons]
    obtain ⟨x,hx,htx,hsx⟩ := witness
    rcases List.mem_cons.mp hx with rfl | hx
    · have hh := cardOn_mono l h
      simp [htx,hsx]; omega
    · have hh := ih ⟨x,hx,htx,hsx⟩
      by_cases hs : s v
      · have ht := h v hs
        simp [hs,ht]; omega
      · by_cases ht : t v <;> simp [hs,ht] <;> omega

theorem finite_maximal_extend {edge imp : V → V → Prop} {pin : SetV V}
    (verts : List V) (all : ∀ v, v ∈ verts) (s : SetV V)
    (hs : Valid edge imp pin s) : ∃ t, Maximal edge imp pin t ∧ Sub s t := by
  classical
  let rank := fun t : SetV V => verts.length - cardOn verts t
  have loop : ∀ n : Nat, ∀ a : SetV V, rank a = n → Valid edge imp pin a →
      ∃ t, Maximal edge imp pin t ∧ Sub a t := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro a hn ha
      by_cases hm : Maximal edge imp pin a
      · exact ⟨a,hm,fun _ h => h⟩
      · have he : ∃ b, Valid edge imp pin b ∧ Sub a b ∧ ¬ Sub b a := by
          apply Classical.byContradiction
          intro h
          apply hm
          refine ⟨ha,?_⟩
          intro b hb hab
          apply Classical.byContradiction
          intro hba
          exact h ⟨b,hb,hab,hba⟩
        obtain ⟨b,hb,hab,hba⟩ := he
        have hw : ∃ v ∈ verts, b v ∧ ¬ a v := by
          apply Classical.byContradiction
          intro h
          apply hba
          intro v hv
          apply Classical.byContradiction
          intro hnv
          exact h ⟨v,all v,hv,hnv⟩
        have hlt := cardOn_strict verts hab hw
        have hbound := cardOn_bound verts b
        have hr : rank b < n := by
          unfold rank at hn ⊢
          omega
        obtain ⟨t,ht,hbt⟩ := ih (rank b) hr b rfl hb
        exact ⟨t,ht,fun v hv => hbt v (hab v hv)⟩
  exact loop (rank s) s rfl hs

/-! Structural exchange and canonical-neighborhood lemmas for the specific
    implication relation edge ∘ support. These are valid for any symmetric
    support subgraph; coverage by pins or support is the positivity premise. -/

def Neighborhood (edge : V → V → Prop) (s : SetV V) : SetV V :=
  fun v => ∃ u, s u ∧ edge u v

def FromSupport (edge support : V → V → Prop) (u v : V) : Prop :=
  ∃ y, edge u y ∧ support y v

def Merge (edge : V → V → Prop) (s t : SetV V) : SetV V :=
  fun v => s v ∨ (t v ∧ ¬ Neighborhood edge s v)

theorem critical_merge {edge support : V → V → Prop} {pin s t : SetV V}
    (symE : ∀ u v, edge u v → edge v u)
    (symF : ∀ u v, support u v → support v u)
    (hs : Valid edge (FromSupport edge support) pin s)
    (ht : Valid edge (FromSupport edge support) pin t) :
    Valid edge (FromSupport edge support) pin (Merge edge s t) := by
  refine ⟨?_, ?_, ?_⟩
  · intro v hv
    exact Or.inl (hs.1 v hv)
  · intro u v hu h
    rcases hu with hu | ⟨hu,hn⟩
    · exact Or.inl (hs.2.1 u v hu h)
    · have hvt := ht.2.1 u v hu h
      obtain ⟨y,ey,fy⟩ := h
      right
      refine ⟨hvt,?_⟩
      rintro ⟨z,hzs,ez⟩
      have hys := hs.2.1 z y hzs ⟨v,ez,symF y v fy⟩
      exact hn ⟨y,hys,symE u y ey⟩
  · intro u v hu hv e
    rcases hu with hu | ⟨hu,hnu⟩ <;> rcases hv with hv | ⟨hv,hnv⟩
    · exact hs.2.2 u v hu hv e
    · exact hnv ⟨u,hu,e⟩
    · exact hnu ⟨v,hv,symE u v e⟩
    · exact ht.2.2 u v hu hv e

def ClosedN (edge : V → V → Prop) (s : SetV V) : SetV V :=
  fun v => s v ∨ Neighborhood edge s v

theorem maximal_dominates {edge support : V → V → Prop} {pin s t : SetV V}
    (symE : ∀ u v, edge u v → edge v u)
    (symF : ∀ u v, support u v → support v u)
    (hs : Maximal edge (FromSupport edge support) pin s)
    (ht : Valid edge (FromSupport edge support) pin t) : Sub t (ClosedN edge s) := by
  classical
  intro x hx
  by_cases hn : Neighborhood edge s x
  · exact Or.inr hn
  · have hm := critical_merge symE symF hs.1 ht
    exact Or.inl (hs.2 _ hm (fun _ h => Or.inl h) x (Or.inr ⟨hx,hn⟩))

theorem maximal_covers_neighborhood {edge support : V → V → Prop} {pin s t : SetV V}
    (symE : ∀ u v, edge u v → edge v u)
    (symF : ∀ u v, support u v → support v u)
    (subF : ∀ u v, support u v → edge u v)
    (cover : ∀ v, pin v ∨ ∃ u, support v u)
    (hs : Maximal edge (FromSupport edge support) pin s)
    (ht : Valid edge (FromSupport edge support) pin t) : Sub (ClosedN edge t) (ClosedN edge s) := by
  have hd := maximal_dominates symE symF hs ht
  intro x hx
  rcases hx with hx | ⟨z,hzt,ez⟩
  · exact hd x hx
  · rcases cover x with hp | ⟨y,fy⟩
    · exact Or.inl (hs.1.1 x hp)
    · have hyt := ht.2.1 z y hzt ⟨x,ez,fy⟩
      rcases hd y hyt with hys | ⟨v,hvs,ev⟩
      · exact Or.inr ⟨y,hys,subF y x (symF x y fy)⟩
      · exact Or.inl (hs.1.2.1 v x hvs ⟨y,ev,symF x y fy⟩)

theorem maximal_same_neighborhood {edge support : V → V → Prop} {pin s t : SetV V}
    (symE : ∀ u v, edge u v → edge v u)
    (symF : ∀ u v, support u v → support v u)
    (subF : ∀ u v, support u v → edge u v)
    (cover : ∀ v, pin v ∨ ∃ u, support v u)
    (hs : Maximal edge (FromSupport edge support) pin s)
    (ht : Maximal edge (FromSupport edge support) pin t) :
    ∀ x, ClosedN edge s x ↔ ClosedN edge t x := by
  intro x
  exact ⟨maximal_covers_neighborhood symE symF subF cover ht hs.1 x,
    maximal_covers_neighborhood symE symF subF cover hs ht.1 x⟩

theorem nucleus_isolated_feasible {edge support : V → V → Prop} {pin : SetV V}
    (symE : ∀ u v, edge u v → edge v u)
    (symF : ∀ u v, support u v → support v u)
    (existsValid : ∃ s, Valid edge (FromSupport edge support) pin s)
    (extend : ∀ s, Valid edge (FromSupport edge support) pin s →
      ∃ t, Maximal edge (FromSupport edge support) pin t ∧ Sub s t)
    (x : V) :
    (∀ s, Maximal edge (FromSupport edge support) pin s → s x) ↔
    Feasible edge (FromSupport edge support) pin x ∧
      ¬ Neighborhood edge (Feasible edge (FromSupport edge support) pin) x := by
  constructor
  · intro h
    constructor
    · obtain ⟨s,hs⟩ := existsValid
      obtain ⟨t,ht,_⟩ := extend s hs
      exact ⟨t,ht.1,h t ht⟩
    · rintro ⟨y,⟨s,hs,hy⟩,ey⟩
      obtain ⟨t,ht,hst⟩ := extend s hs
      exact ht.1.2.2 y x (hst y hy) (h t ht) ey
  · rintro ⟨⟨t,ht,hxt⟩,hn⟩ s hs
    rcases maximal_dominates symE symF hs ht x hxt with hx | ⟨y,hy,ey⟩
    · exact hx
    · exact False.elim (hn ⟨y,⟨s,hs.1,hy⟩,ey⟩)

/-! Paired-literal characterization used in source Problem 5.1. Unmatched
    vertices are handled by forbidden matched vertices; the exact paired
    universe consists only of matching endpoints. -/

def PairImp (mate : V → V) (edge : V → V → Prop) (u v : V) : Prop :=
  edge u (mate v)

def PairValid (mate : V → V) (edge : V → V → Prop) (forbid s : SetV V) : Prop :=
  (∀ u, s u ↔ ¬ s (mate u)) ∧ Independent edge s ∧ (∀ u, s u → ¬ forbid u)

theorem pair_closed {mate : V → V} {edge : V → V → Prop} {forbid s : SetV V}
    (h : PairValid mate edge forbid s) : Closed (PairImp mate edge) s := by
  intro u v hu e
  exact (h.1 v).mpr (fun hv => h.2.1 u (mate v) hu hv e)

theorem reach_contrapose {mate : V → V} {edge : V → V → Prop}
    (inv : ∀ x, mate (mate x) = x) (sym : ∀ u v, edge u v → edge v u)
    {u v : V} (h : Reach (PairImp mate edge) u v) :
    Reach (PairImp mate edge) (mate v) (mate u) := by
  induction h with
  | refl => exact Reach.refl _
  | @step b c r e ih =>
    have ee : PairImp mate edge (mate c) (mate b) := by
      unfold PairImp at *
      rw [inv]
      exact sym _ _ e
    exact Reach.trans (Reach.step (Reach.refl _) ee) ih

theorem pair_feasible_iff {mate : V → V} {edge : V → V → Prop} {forbid : SetV V}
    (inv : ∀ u, mate (mate u) = u) (sym : ∀ u v, edge u v → edge v u)
    (base : ∃ s, PairValid mate edge forbid s) (x : V) :
    (∃ s, PairValid mate edge forbid s ∧ s x) ↔
    (¬ Reach (PairImp mate edge) x (mate x)) ∧
      (∀ u, Reach (PairImp mate edge) x u → ¬ forbid u) := by
  classical
  constructor
  · rintro ⟨s,hs,hx⟩
    have hc := pair_closed hs
    refine ⟨?_, ?_⟩
    · intro r
      exact (hs.1 x).mp hx (closed_reach hc hx r)
    · intro u r
      exact hs.2.2 u (closed_reach hc hx r)
  · rintro ⟨hself,hforb⟩
    obtain ⟨b,hb⟩ := base
    let r : SetV V := Reach (PairImp mate edge) x
    have disj : ∀ u, r u → ¬ r (mate u) := by
      intro u hu hv
      exact hself (Reach.trans hv (reach_contrapose inv sym hu))
    let t : SetV V := fun u => r u ∨ (b u ∧ ¬ r (mate u))
    have hpair : ∀ u, t u ↔ ¬ t (mate u) := by
      intro u
      change (r u ∨ (b u ∧ ¬ r (mate u))) ↔
        ¬ (r (mate u) ∨ (b (mate u) ∧ ¬ r (mate (mate u))))
      rw [inv]
      by_cases h₁ : r u <;> by_cases h₂ : r (mate u)
      · exact False.elim (disj u h₁ h₂)
      · simp [h₁,h₂]
      · simp [h₁,h₂]
      · simpa [h₁,h₂] using hb.1 u
    refine ⟨t,⟨hpair,?_,?_⟩,Or.inl (Reach.refl x)⟩
    · intro u v hu hv e
      rcases hu with hu | hu <;> rcases hv with hv | hv
      · have rr : r (mate v) := by
          apply Reach.step hu
          unfold PairImp
          simpa [inv] using e
        exact disj v hv rr
      · have rr : r (mate v) := by
          apply Reach.step hu
          unfold PairImp
          simpa [inv] using e
        exact hv.2 rr
      · have rr : r (mate u) := by
          apply Reach.step hv
          unfold PairImp
          simpa [inv] using sym u v e
        exact hu.2 rr
      · exact hb.2.1 u v hu.1 hv.1 e
    · intro u hu
      rcases hu with hu | hu
      · exact hforb u hu
      · exact hb.2.2 u hu.1

theorem paired_nucleus {mate : V → V} {edge : V → V → Prop} {forbid : SetV V}
    (base : ∃ s, PairValid mate edge forbid s) (x : V) :
    (∀ s, PairValid mate edge forbid s → s x) ↔
    (∃ s, PairValid mate edge forbid s ∧ s x) ∧
      ¬ (∃ s, PairValid mate edge forbid s ∧ s (mate x)) := by
  classical
  constructor
  · intro h
    refine ⟨?_,?_⟩
    · obtain ⟨s,hs⟩ := base
      exact ⟨s,hs,h s hs⟩
    · rintro ⟨s,hs,hm⟩
      exact (hs.1 x).mp (h s hs) hm
  · rintro ⟨_,hn⟩ s hs
    apply (hs.1 x).mpr
    intro hm
    exact hn ⟨s,hs,hm⟩

#print axioms finite_maximal_extend
#print axioms critical_merge
#print axioms maximal_dominates
#print axioms maximal_covers_neighborhood
#print axioms maximal_same_neighborhood
#print axioms nucleus_isolated_feasible
#print axioms kernel_closure
#print axioms diadem_closure
#print axioms nucleus_conflicts
#print axioms reach_contrapose
#print axioms pair_feasible_iff
#print axioms paired_nucleus
end LarsonClosure101
