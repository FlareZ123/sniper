import Std

namespace CubeTransversal28

-- A fort cannot receive the first force of a legal process.
def Fort {V : Type} (adj : V → V → Prop) (F : V → Prop) : Prop :=
  ∀ u v, ¬ F u → adj u v → F v → ∃ w, adj u w ∧ F w ∧ w ≠ v

def Force {V : Type} (adj : V → V → Prop) (B : V → Prop) (u v : V) : Prop :=
  B u ∧ adj u v ∧ ¬ B v ∧ ∀ w, adj u w → ¬ B w → w = v

def LegalRound {V : Type} (adj : V → V → Prop) (B C : V → Prop) : Prop :=
  (∀ v, B v → C v) ∧ (∀ v, C v → B v ∨ ∃ u, Force adj B u v)

inductive Reachable {V : Type} (adj : V → V → Prop) (B : V → Prop) :
    Nat → (V → Prop) → Prop where
  | zero : Reachable adj B 0 B
  | succ {k C D} : Reachable adj B k C → LegalRound adj C D → Reachable adj B (k+1) D

theorem fort_round {V : Type} {adj : V → V → Prop} {F B C : V → Prop}
    (hf : Fort adj F) (hb : ∀ v, F v → ¬ B v) (hr : LegalRound adj B C) :
    ∀ v, F v → ¬ C v := by
  intro v hv hcv
  rcases hr.2 v hcv with h | ⟨u, hu, huv, _, huniq⟩
  · exact hb v hv h
  · have hnot : ¬ F u := fun h => hb u h hu
    obtain ⟨w, hw, hfw, hne⟩ := hf u v hnot huv hv
    exact hne (huniq w hw (hb w hfw))

theorem fort_reachable {V : Type} {adj : V → V → Prop} {F B C : V → Prop} {k : Nat}
    (hf : Fort adj F) (hb : ∀ v, F v → ¬ B v) (hr : Reachable adj B k C) :
    ∀ v, F v → ¬ C v := by
  induction hr with
  | zero => exact hb
  | succ _ h ih => exact fort_round hf ih h

-- A Cartesian product with an edge. A transversal has one blue endpoint per fiber.
def productAdj {V : Type} (adj : V → V → Prop) (p q : V × Bool) : Prop :=
  (p.1 = q.1 ∧ p.2 ≠ q.2) ∨ (adj p.1 q.1 ∧ p.2 = q.2)

def Boundary {V : Type} (adj : V → V → Prop) (f : V → Bool) (u : V) : Prop :=
  ∃ v, adj u v ∧ f u ≠ f v

def blue {V : Type} (f : V → Bool) (p : V × Bool) : Prop := p.2 = f p.1

def boundaryFort {V : Type} (adj : V → V → Prop) (f : V → Bool) (p : V × Bool) : Prop :=
  Boundary adj f p.1 ∧ p.2 ≠ f p.1

-- Every proper two-step walk has an alternative middle vertex.
def Diamond {V : Type} (adj : V → V → Prop) : Prop :=
  ∀ u v t, adj u v → adj v t → t ≠ u → ∃ s, adj u s ∧ adj s t ∧ s ≠ v

theorem boundary_fort {V : Type} (adj : V → V → Prop) (f : V → Bool)
    (hirr : ∀ u, ¬ adj u u) (hsym : ∀ {u v}, adj u v → adj v u) (hd : Diamond adj) :
    Fort (productAdj adj) (boundaryFort adj f) := by
  intro p q hp hpq hq
  rcases p with ⟨u,z⟩
  rcases q with ⟨v,w⟩
  change Boundary adj f v ∧ w ≠ f v at hq
  change ¬ (Boundary adj f u ∧ z ≠ f u) at hp
  change (u = v ∧ z ≠ w) ∨ (adj u v ∧ z = w) at hpq
  rcases hpq with ⟨huv,hzw⟩ | ⟨huv,hzw⟩
  · subst v
    obtain ⟨t,hut,hft⟩ := hq.1
    have hz : z = f u := by
      cases z <;> cases w <;> cases h : f u <;> simp_all
    have htne : t ≠ u := fun e => hirr u (e ▸ hut)
    refine ⟨(t,z), Or.inr ⟨hut,rfl⟩, ?_, ?_⟩
    · exact ⟨⟨u, hsym hut, Ne.symm hft⟩, by simpa [hz] using hft⟩
    · intro he
      exact htne (congrArg Prod.fst he)
  · subst w
    by_cases hz : z = f u
    · have hdiff : f u ≠ f v := hz ▸ hq.2
      refine ⟨(u,!z), Or.inl ⟨rfl, ?_⟩, ⟨⟨v,huv,hdiff⟩, ?_⟩, ?_⟩
      · change z ≠ !z; cases z <;> decide
      · change (!z) ≠ f u; rw [← hz]; cases z <;> decide
      · intro he
        have e := congrArg Prod.snd he
        change (!z) = z at e
        cases z <;> simp at e
    · have hn : ¬ Boundary adj f u := fun h => hp ⟨h,hz⟩
      have huvf : f u = f v := by
        by_cases he : f u = f v
        · exact he
        · exact False.elim (hn ⟨v,huv,he⟩)
      obtain ⟨t,hvt,hvft⟩ := hq.1
      have htu : t ≠ u := by
        intro e
        subst t
        exact hvft huvf.symm
      obtain ⟨s,hus,hst,hsv⟩ := hd u v t huv hvt htu
      have husf : f u = f s := by
        by_cases he : f u = f s
        · exact he
        · exact False.elim (hn ⟨s,hus,he⟩)
      have hsft : f s ≠ f t := by
        rw [← husf,huvf]
        exact hvft
      refine ⟨(s,z), Or.inr ⟨hus,rfl⟩, ⟨⟨t,hst,hsft⟩, ?_⟩, ?_⟩
      · rwa [← husf]
      · intro he
        exact hsv (congrArg Prod.fst he)

theorem transversal_no_boundary {V : Type} (adj : V → V → Prop) (f : V → Bool)
    (hirr : ∀ u, ¬ adj u u) (hsym : ∀ {u v}, adj u v → adj v u) (hd : Diamond adj)
    {k : Nat} {C : V × Bool → Prop}
    (hr : Reachable (productAdj adj) (blue f) k C) (hc : ∀ p, C p) :
    ∀ u, ¬ Boundary adj f u := by
  intro u hu
  have hf : boundaryFort adj f (u, !(f u)) := by
    refine ⟨hu, ?_⟩
    change (!(f u)) ≠ f u
    cases f u <;> decide
  have hdis : ∀ p, boundaryFort adj f p → ¬ blue f p := fun p hp => hp.2
  exact fort_reachable (boundary_fort adj f hirr hsym hd) hdis hr _ hf (hc _)

abbrev Cube (d : Nat) := Fin d → Bool

def flip {d : Nat} (u : Cube d) (i : Fin d) : Cube d := fun j =>
  if j = i then !(u j) else u j

def cubeAdj {d : Nat} (u v : Cube d) : Prop := ∃ i, v = flip u i

theorem flip_ne {d : Nat} (u : Cube d) (i : Fin d) : flip u i ≠ u := by
  intro h
  have he := congrFun h i
  simp [flip] at he

theorem flip_flip {d : Nat} (u : Cube d) (i : Fin d) : flip (flip u i) i = u := by
  funext j
  by_cases h : j = i <;> simp [flip,h]

theorem flip_comm {d : Nat} (u : Cube d) (i j : Fin d) :
    flip (flip u i) j = flip (flip u j) i := by
  funext l
  simp only [flip]
  split <;> split <;> simp_all

theorem flip_distinct {d : Nat} (u : Cube d) {i j : Fin d} (h : i ≠ j) :
    flip u i ≠ flip u j := by
  intro he
  have he' := congrFun he i
  simp [flip,h] at he'

theorem cube_irrefl {d : Nat} (u : Cube d) : ¬ cubeAdj u u := by
  rintro ⟨i,hi⟩
  exact flip_ne u i hi.symm

theorem cube_symm {d : Nat} {u v : Cube d} : cubeAdj u v → cubeAdj v u := by
  rintro ⟨i,rfl⟩
  exact ⟨i,(flip_flip u i).symm⟩

theorem cube_diamond (d : Nat) : Diamond (@cubeAdj d) := by
  intro u v t huv hvt htu
  obtain ⟨i,rfl⟩ := huv
  obtain ⟨j,rfl⟩ := hvt
  have hij : i ≠ j := by
    intro h
    subst j
    exact htu (flip_flip u i)
  exact ⟨flip u j, ⟨j,rfl⟩, ⟨i,flip_comm u i j⟩, fun h => flip_distinct u hij h.symm⟩

def mix {d : Nat} (u v : Cube d) (k : Nat) : Cube d :=
  fun i => if i.val < k then v i else u i

theorem mix_step {d : Nat} (u v : Cube d) (k : Nat) (hk : k < d) :
    mix u v (k+1) = mix u v k ∨ mix u v (k+1) = flip (mix u v k) ⟨k,hk⟩ := by
  let j : Fin d := ⟨k,hk⟩
  by_cases h : u j = v j
  · left
    funext i
    by_cases hi : i.val = k
    · have he : i = j := Fin.ext hi
      subst i
      simp [mix,j,h]
    · have hh : i.val < k+1 ↔ i.val < k := by omega
      simp [mix,hh]
  · right
    funext i
    by_cases hi : i = j
    · subst i
      have hj : j = (⟨k,hk⟩ : Fin d) := rfl
      simp only [mix,flip,hj,ite_true]
      simp
      cases hu : u j <;> cases hv : v j <;> simp_all
    · have hv : i.val ≠ k := fun he => hi (Fin.ext he)
      have hh : i.val < k+1 ↔ i.val < k := by omega
      simp [flip,mix,show i ≠ (⟨k,hk⟩ : Fin d) from hi,hh]

theorem cube_constant_of_no_boundary {d : Nat} (f : Cube d → Bool)
    (h : ∀ u, ¬ Boundary cubeAdj f u) : ∀ u v, f u = f v := by
  intro u v
  have he : ∀ a b, cubeAdj a b → f a = f b := by
    intro a b hab
    by_cases hh : f a = f b
    · exact hh
    · exact False.elim (h a ⟨b,hab,hh⟩)
  have hmix : ∀ k, k ≤ d → f (mix u v k) = f u := by
    intro k
    induction k with
    | zero => intro _; congr 1
    | succ k ih =>
      intro hk
      have hkd : k < d := by omega
      rcases mix_step u v k hkd with e | e
      · rw [e]; exact ih (by omega)
      · rw [e, ← he (mix u v k) (flip (mix u v k) ⟨k,hkd⟩) ⟨⟨k,hkd⟩,rfl⟩]
        exact ih (by omega)
  have hv : mix u v d = v := by
    funext i
    simp [mix,i.isLt]
  rw [← hv]
  exact (hmix d (Nat.le_refl d)).symm

theorem cube_transversal_forcing {d : Nat} (f : Cube d → Bool)
    {k : Nat} {C : Cube d × Bool → Prop}
    (hr : Reachable (productAdj cubeAdj) (blue f) k C) (hc : ∀ p, C p) :
    ∀ u v, f u = f v :=
  cube_constant_of_no_boundary f
    (transversal_no_boundary cubeAdj f cube_irrefl cube_symm (cube_diamond d) hr hc)

#print axioms cube_transversal_forcing

end CubeTransversal28
