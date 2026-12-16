import Std

namespace HalfStrong70

set_option linter.unusedSectionVars false
set_option maxHeartbeats 1000000

variable {V : Type} [DecidableEq V]

def endpoints : List (V × V) → List V
  | [] => []
  | (u,v)::P => u :: v :: endpoints P

def separates (a : V → V → Bool) (C R : List V) : Prop :=
  ∀ u v, u ∈ R → v ∈ R → u ≠ v → ∃ w, w ∈ C ∧ a w u ≠ a w v

def dominates (a : V → V → Bool) (C : List V) : Prop :=
  ∀ v, v ∉ C → ∃ w, w ∈ C ∧ a w v = true

def independent (a : V → V → Bool) (I : List V) : Prop :=
  ∀ u v, u ∈ I → v ∈ I → a u v = false

def LD (a : V → V → Bool) (C : List V) : Prop :=
  dominates a C ∧ ∀ u v, u ∉ C → v ∉ C → u ≠ v →
    ∃ w, w ∈ C ∧ a w u ≠ a w v

theorem endpoints_length (P : List (V × V)) : (endpoints P).length = 2 * P.length := by
  induction P with
  | nil => rfl
  | cons p P ih =>
    rcases p with ⟨u,v⟩
    simp [endpoints,ih]
    omega

theorem endpoints_mem {P : List (V × V)} {p : V × V} (hp : p ∈ P) :
    p.1 ∈ endpoints P ∧ p.2 ∈ endpoints P := by
  induction P with
  | nil => simp at hp
  | cons q P ih =>
    rcases q with ⟨u,v⟩
    rcases List.mem_cons.mp hp with he | hm
    · subst p
      simp [endpoints]
    · obtain ⟨h1,h2⟩ := ih hm
      exact ⟨by simp [endpoints,h1], by simp [endpoints,h2]⟩

-- A certificate for the greedy extension of any already chosen prefix C.
structure Plan (a : V → V → Bool) (C R : List V) where
  P : List (V × V)
  U : List V
  rank : V → Nat
  perm : R.Perm (endpoints P ++ U)
  sep : separates a (C ++ endpoints P) U
  uniform : ∀ p, p ∈ P → ∀ w, w ∈ C → a w p.1 = a w p.2
  cert : ∀ p, p ∈ P → p.1 ≠ p.2 ∧ rank p.1 = rank p.2 ∧
    ∀ w, w ∈ R → w ≠ p.1 → w ≠ p.2 →
      rank w ≠ rank p.1 ∧ (rank w < rank p.1 → a w p.1 = a w p.2)

theorem plan_pair_mem {a : V → V → Bool} {C R : List V} (T : Plan a C R)
    {p : V × V} (hp : p ∈ T.P) : p.1 ∈ R ∧ p.2 ∈ R := by
  obtain ⟨h1,h2⟩ := endpoints_mem hp
  exact ⟨T.perm.mem_iff.mpr (List.mem_append_left T.U h1),
    T.perm.mem_iff.mpr (List.mem_append_left T.U h2)⟩

-- Construct the entire certificate by induction on the remaining list length.
theorem plan_exists (a : V → V → Bool) (C R : List V) (hnd : R.Nodup) :
    Nonempty (Plan a C R) := by
  classical
  suffices h : ∀ k : Nat, ∀ C R : List V, R.Nodup → R.length ≤ k →
      Nonempty (Plan a C R) from h R.length C R hnd (Nat.le_refl _)
  intro k
  induction k with
  | zero =>
    intro C R hnd hk
    have he : R = [] := List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero hk)
    subst R
    exact ⟨⟨[],[],fun _ => 0, by simp [endpoints], by simp [separates,endpoints],
      by simp, by simp⟩⟩
  | succ k ih =>
    intro C R hnd hk
    by_cases h : separates a C R
    · exact ⟨⟨[],R,fun _ => 0,by simp [endpoints],by simpa [endpoints] using h,
        by simp,by simp⟩⟩
    · have hpair : ∃ u v, u ∈ R ∧ v ∈ R ∧ u ≠ v ∧
          ∀ w, w ∈ C → a w u = a w v := by
        apply Classical.byContradiction
        intro hn
        apply h
        intro u v hu hv huv
        apply Classical.byContradiction
        intro hn'
        exact hn ⟨u,v,hu,hv,huv,by
          intro w hw
          apply Classical.byContradiction
          intro hne
          exact hn' ⟨w,hw,hne⟩⟩
      obtain ⟨u,v,hu,hv,huv,ht⟩ := hpair
      let R' := (R.erase u).erase v
      have hp : R.Perm (u::v::R') :=
        (List.perm_cons_erase hu).trans
          (List.Perm.cons u (List.perm_cons_erase ((List.mem_erase_of_ne huv.symm).mpr hv)))
      have hn := hp.nodup hnd
      obtain ⟨hnu,hn⟩ := List.nodup_cons.mp hn
      obtain ⟨hnv,hnR⟩ := List.nodup_cons.mp hn
      have hnuR : u ∉ R' := fun hm => hnu (List.mem_cons.mpr (Or.inr hm))
      have hl := hp.length_eq
      simp only [List.length_cons] at hl
      obtain ⟨T⟩ := ih (C ++ [u,v]) R' hnR (by omega)
      let r := fun w => if w = u ∨ w = v then 0 else T.rank w + 1
      refine ⟨⟨(u,v)::T.P,T.U,r,?_,?_,?_,?_⟩⟩
      · exact hp.trans (List.Perm.cons u (List.Perm.cons v T.perm))
      · simpa [endpoints,List.append_assoc] using T.sep
      · intro p hm w hw
        rcases List.mem_cons.mp hm with he | hm
        · subst p
          exact ht w hw
        · exact T.uniform p hm w (List.mem_append_left [u,v] hw)
      · intro p hm
        rcases List.mem_cons.mp hm with he | hm
        · subst p
          refine ⟨huv,by simp [r],?_⟩
          intro w hw hwu hwv
          simp [r,hwu,hwv]
        · obtain ⟨h1,h2⟩ := plan_pair_mem T hm
          have h1u : p.1 ≠ u := fun h => hnuR (h ▸ h1)
          have h1v : p.1 ≠ v := fun h => hnv (h ▸ h1)
          have h2u : p.2 ≠ u := fun h => hnuR (h ▸ h2)
          have h2v : p.2 ≠ v := fun h => hnv (h ▸ h2)
          obtain ⟨hne,hr,hrest⟩ := T.cert p hm
          refine ⟨hne,by simp [r,h1u,h1v,h2u,h2v,hr],?_⟩
          intro w hw hw1 hw2
          rcases List.mem_cons.mp (hp.mem_iff.mp hw) with hew | hw'
          · subst w
            exact ⟨by simp [r,h1u,h1v],fun _ => T.uniform p hm u (by simp)⟩
          · rcases List.mem_cons.mp hw' with hew | hwR
            · subst w
              exact ⟨by simp [r,h1u,h1v],fun _ => T.uniform p hm v (by simp)⟩
            · have hwu : w ≠ u := fun h => hnuR (h ▸ hwR)
              have hwv : w ≠ v := fun h => hnv (h ▸ hwR)
              obtain ⟨hnr,hlt⟩ := hrest w hwR hw1 hw2
              exact ⟨by simpa [r,hwu,hwv,h1u,h1v] using hnr,
                fun hl => hlt (by simpa [r,hwu,hwv,h1u,h1v] using hl)⟩

-- Pack a source set plus one representative from every disjoint pair.
def representatives (S : List V) (P : List (V × V)) : List V :=
  P.map (fun p => if p.1 ∈ S then p.1 else p.2)

theorem reps_sublist (S : List V) (P : List (V × V)) :
    (representatives S P).Sublist (endpoints P) := by
  induction P with
  | nil => simp [representatives,endpoints]
  | cons p P ih =>
    rcases p with ⟨u,v⟩
    by_cases hu : u ∈ S
    · simpa [representatives,endpoints,hu] using (List.Sublist.cons v ih).cons_cons u
    · simpa [representatives,endpoints,hu] using (List.Sublist.cons_cons v ih).cons u

theorem packed_count (I S : List V) (P : List (V × V))
    (hn : (I ++ endpoints P).Nodup) (hI : ∀ w, w ∈ I → w ∈ S)
    (hh : ∀ p, p ∈ P → p.1 ∈ S ∨ p.2 ∈ S) : I.length + P.length ≤ S.length := by
  have hsub : (I ++ representatives S P).Sublist (I ++ endpoints P) :=
    List.Sublist.append (List.Sublist.refl I) (reps_sublist S P)
  have hnd := hsub.nodup hn
  have hsubset : ∀ w, w ∈ I ++ representatives S P → w ∈ S := by
    intro w hw
    rcases List.mem_append.mp hw with h | h
    · exact hI w h
    · obtain ⟨p,hp,he⟩ := List.mem_map.mp h
      rw [← he]
      by_cases h1 : p.1 ∈ S
      · simp [h1]
      · have h2 := (hh p hp).resolve_left h1
        simp [h1,h2]
  have hl := hnd.length_le_of_subset hsubset
  simpa [representatives] using hl

-- Strict total order via lexicographic rank and vertex label.
def before {n : Nat} (r : Fin n → Nat) (u v : Fin n) : Prop :=
  r u < r v ∨ (r u = r v ∧ u.val < v.val)

instance {n : Nat} (r : Fin n → Nat) (u v : Fin n) : Decidable (before r u v) :=
  inferInstanceAs (Decidable (r u < r v ∨ (r u = r v ∧ u.val < v.val)))

def orient {n : Nat} (a : Fin n → Fin n → Bool) (r : Fin n → Nat) (u v : Fin n) : Bool :=
  a u v && decide (before r u v)

def IsOrientation {n : Nat} (a d : Fin n → Fin n → Bool) : Prop :=
  ∀ u v, (d u v || d v u) = a u v ∧ (d u v && d v u) = false

theorem rank_orientation {n : Nat} (a : Fin n → Fin n → Bool) (r : Fin n → Nat)
    (hs : ∀ u v, a u v = a v u) (hi : ∀ u, a u u = false) :
    IsOrientation a (orient a r) := by
  intro u v
  by_cases huv : u = v
  · subst v
    simp [orient,hi]
  · have hval : u.val ≠ v.val := fun h => huv (Fin.ext h)
    by_cases h : before r u v
    · have h' : ¬ before r v u := by unfold before at *; omega
      simp [orient,h,h']
    · have h' : before r v u := by unfold before at *; omega
      simp [orient,h,h',hs v u]

theorem before_irreflexive {n : Nat} (r : Fin n → Nat) (u : Fin n) :
    ¬ before r u u := by simp [before]

theorem before_transitive {n : Nat} (r : Fin n → Nat) (u v w : Fin n)
    (h1 : before r u v) (h2 : before r v w) : before r u w := by
  unfold before at *
  omega

theorem arcs_increase {n : Nat} (a : Fin n → Fin n → Bool) (r : Fin n → Nat)
    (u v : Fin n) (h : orient a r u v = true) : before r u v := by
  unfold orient at h
  rw [Bool.and_eq_true] at h
  exact of_decide_eq_true h.2

theorem force_pair {n : Nat} (d : Fin n → Fin n → Bool) (S : List (Fin n))
    (u v : Fin n) (hne : u ≠ v) (h : LD d S)
    (ht : ∀ w, w ≠ u → w ≠ v → d w u = d w v) : u ∈ S ∨ v ∈ S := by
  by_cases hu : u ∈ S
  · exact Or.inl hu
  by_cases hv : v ∈ S
  · exact Or.inr hv
  obtain ⟨w,hw,hdiff⟩ := h.2 u v hu hv hne
  exact False.elim (hdiff (ht w (fun he => hu (he ▸ hw)) (fun he => hv (he ▸ hw))))

-- Maximum independent sets dominate, but the following kernel proof also
-- extends every independent set to an independent dominating set.
theorem independent_extension {n : Nat} (a : Fin n → Fin n → Bool)
    (hs : ∀ u v, a u v = a v u) (hi : ∀ u, a u u = false)
    (I : List (Fin n)) (hnd : I.Nodup) (hind : independent a I) :
    ∃ J : List (Fin n), J.Nodup ∧ independent a J ∧ dominates a J ∧ I.length ≤ J.length := by
  classical
  suffices h : ∀ k : Nat, ∀ I : List (Fin n), I.Nodup → independent a I →
      n - I.length ≤ k → ∃ J : List (Fin n), J.Nodup ∧ independent a J ∧ dominates a J ∧ I.length ≤ J.length
    from h (n-I.length) I hnd hind (Nat.le_refl _)
  intro k
  induction k with
  | zero =>
    intro I hnd hind hk
    refine ⟨I,hnd,hind,?_,Nat.le_refl _⟩
    intro v hv
    have hnd' : (v::I).Nodup := List.nodup_cons.mpr ⟨hv,hnd⟩
    have hl := hnd'.length_le_of_subset (fun x _ => List.mem_finRange x)
    simp only [List.length_cons,List.length_finRange] at hl
    omega
  | succ k ih =>
    intro I hnd hind hk
    by_cases hdom : dominates a I
    · exact ⟨I,hnd,hind,hdom,Nat.le_refl _⟩
    · have hz : ∃ z, z ∉ I ∧ ∀ w, w ∈ I → a w z = false := by
        apply Classical.byContradiction
        intro hn
        apply hdom
        intro v hv
        apply Classical.byContradiction
        intro hn'
        apply hn
        refine ⟨v,hv,?_⟩
        intro w hw
        cases h : a w v
        · rfl
        · exact False.elim (hn' ⟨w,hw,h⟩)
      obtain ⟨z,hz,hzero⟩ := hz
      have hind' : independent a (z::I) := by
        intro u v hu hv
        rcases List.mem_cons.mp hu with he | hu
        · subst u
          rcases List.mem_cons.mp hv with he | hv
          · subst v; exact hi z
          · rw [hs z v]; exact hzero v hv
        · rcases List.mem_cons.mp hv with he | hv
          · subst v; exact hzero u hu
          · exact hind u v hu hv
      obtain ⟨J,hJ,hJi,hJd,hJl⟩ := ih (z::I) (List.nodup_cons.mpr ⟨hz,hnd⟩) hind' (by simp; omega)
      exact ⟨J,hJ,hJi,hJd,by simp at hJl; omega⟩

-- The actual new bound, with any independent dominating seed I.
theorem seeded_half_bound {n : Nat} (a : Fin n → Fin n → Bool)
    (hs : ∀ u v, a u v = a v u) (hi : ∀ u, a u u = false)
    (I : List (Fin n)) (hI : I.Nodup) (hind : independent a I) (hdom : dominates a I) :
    ∃ r : Fin n → Nat, ∃ C : List (Fin n), C.Nodup ∧ LD a C ∧
      IsOrientation a (orient a r) ∧
      (∀ w v, orient a r w v = true → before r w v) ∧
      ∀ S : List (Fin n), LD (orient a r) S → C.length + I.length ≤ 2 * S.length := by
  classical
  let R := (List.finRange n).filter (fun v => !decide (v ∈ I))
  have hR : ∀ v, v ∈ R ↔ v ∉ I := by intro v; simp [R]
  have hRn : R.Nodup := (List.nodup_finRange n).sublist (List.filter_sublist)
  obtain ⟨T⟩ := plan_exists a I R hRn
  let C := I ++ endpoints T.P
  let r := fun v => if v ∈ I then 0 else T.rank v + 1
  have hE : ∀ v, v ∈ endpoints T.P → v ∉ I := by
    intro v hv
    exact (hR v).mp (T.perm.mem_iff.mpr (List.mem_append_left T.U hv))
  have hCn : C.Nodup := by
    apply List.nodup_append.mpr
    refine ⟨hI,(List.nodup_append.mp (T.perm.nodup hRn)).1,?_⟩
    intro x hx y hy he
    exact hE y hy (he ▸ hx)
  have hLD : LD a C := by
    constructor
    · intro v hv
      obtain ⟨w,hw,ha⟩ := hdom v (fun h => hv (List.mem_append_left _ h))
      exact ⟨w,List.mem_append_left _ hw,ha⟩
    · intro u v hu hv huv
      have hU : ∀ w, w ∉ C → w ∈ T.U := by
        intro w hw
        have hr := (hR w).mpr (fun h => hw (List.mem_append_left _ h))
        exact (List.mem_append.mp (T.perm.mem_iff.mp hr)).resolve_left (fun h => hw (List.mem_append_right _ h))
      exact T.sep u v (hU u hu) (hU v hv) huv
  refine ⟨r,C,hCn,hLD,rank_orientation a r hs hi,arcs_increase a r,?_⟩
  intro S hS
  have hforced : ∀ v, v ∈ I → v ∈ S := by
    intro v hv
    apply Classical.byContradiction
    intro h
    obtain ⟨w,hw,ha⟩ := hS.1 v h
    by_cases hwI : w ∈ I
    · simp [orient,hind w v hwI hv] at ha
    · have hn : ¬ before r w v := by simp [before,r,hwI,hv]
      simp [orient,hn] at ha
  have hhit : ∀ p, p ∈ T.P → p.1 ∈ S ∨ p.2 ∈ S := by
    intro p hp
    obtain ⟨h1,h2⟩ := plan_pair_mem T hp
    have h1I := (hR p.1).mp h1
    have h2I := (hR p.2).mp h2
    obtain ⟨hne,hr,hcert⟩ := T.cert p hp
    apply force_pair (orient a r) S p.1 p.2 hne hS
    intro w hw1 hw2
    by_cases hwI : w ∈ I
    · have hb1 : before r w p.1 := by simp [before,r,hwI,h1I]
      have hb2 : before r w p.2 := by simp [before,r,hwI,h2I]
      simp [orient,hb1,hb2,T.uniform p hp w hwI]
    · obtain ⟨hn,ht⟩ := hcert w ((hR w).mpr hwI) hw1 hw2
      by_cases hlt : T.rank w < T.rank p.1
      · have hb1 : before r w p.1 := Or.inl (by simp [r,hwI,h1I,hlt])
        have hb2 : before r w p.2 := Or.inl (by simp [r,hwI,h2I,← hr,hlt])
        simp [orient,hb1,hb2,ht hlt]
      · have hb1 : ¬ before r w p.1 := by simp [before,r,hwI,h1I,hn,hlt]
        have hb2 : ¬ before r w p.2 := by simp [before,r,hwI,h2I,← hr,hn,hlt]
        simp [orient,hb1,hb2]
  have hcost := packed_count I S T.P hCn hforced hhit
  change (I ++ endpoints T.P).length + I.length ≤ 2*S.length
  rw [List.length_append,endpoints_length]
  omega

-- Stronger than Q38: for every independent set I, an acyclic orientation
-- forces twice the directed code size to dominate undirected code size + |I|.
theorem full_independence_half_bound {n : Nat} (a : Fin n → Fin n → Bool)
    (hs : ∀ u v, a u v = a v u) (hi : ∀ u, a u u = false)
    (I : List (Fin n)) (hI : I.Nodup) (hind : independent a I) :
    ∃ r : Fin n → Nat, ∃ C : List (Fin n), C.Nodup ∧ LD a C ∧
      IsOrientation a (orient a r) ∧
      (∀ w v, orient a r w v = true → before r w v) ∧
      ∀ S : List (Fin n), LD (orient a r) S → C.length + I.length ≤ 2*S.length := by
  obtain ⟨J,hJ,hJi,hJd,hIJ⟩ := independent_extension a hs hi I hI hind
  obtain ⟨r,C,hC,hLD,hO,hA,h⟩ := seeded_half_bound a hs hi J hJ hJi hJd
  exact ⟨r,C,hC,hLD,hO,hA,fun S hS => by have hl := h S hS; omega⟩

-- Source Q38 itself, as a corollary over all finite orders.
theorem original_q38 {n : Nat} (a : Fin n → Fin n → Bool)
    (hs : ∀ u v, a u v = a v u) (hi : ∀ u, a u u = false) :
    ∃ r : Fin n → Nat, ∃ C : List (Fin n), C.Nodup ∧ LD a C ∧
      IsOrientation a (orient a r) ∧
      (∀ w v, orient a r w v = true → before r w v) ∧
      ∀ S : List (Fin n), LD (orient a r) S → C.length ≤ 2*S.length := by
  obtain ⟨r,C,hC,hLD,hO,hA,h⟩ := full_independence_half_bound a hs hi [] (by simp) (by simp [independent])
  exact ⟨r,C,hC,hLD,hO,hA,fun S hS => by simpa using h S hS⟩

end HalfStrong70

#print axioms HalfStrong70.plan_exists
#print axioms HalfStrong70.packed_count
#print axioms HalfStrong70.rank_orientation
#print axioms HalfStrong70.before_transitive
#print axioms HalfStrong70.independent_extension
#print axioms HalfStrong70.seeded_half_bound
#print axioms HalfStrong70.full_independence_half_bound
#print axioms HalfStrong70.original_q38
