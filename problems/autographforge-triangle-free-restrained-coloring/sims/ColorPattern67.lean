import Lean

namespace Pattern67

abbrev Graph (V : Type) := V → V → Prop

def Outside {V : Type} {k : Nat} (d : Fin k → V) (v : V) : Prop := ∀ i, d i ≠ v

def Proper {V : Type} {k : Nat} (adj : Graph V) (f : V → Fin k) : Prop :=
  ∀ u v, adj u v → f u ≠ f v

def cycleTo {m k : Nat} (hm : 0 < m) (hmk : m ≤ k) (i : Fin k) : Fin k :=
  ⟨if i.val + 1 < m then i.val + 1 else 0, by split <;> omega⟩

theorem cycleTo_range {m k : Nat} (hm : 0 < m) (hmk : m ≤ k) (i : Fin k) :
    (cycleTo hm hmk i).val < m := by
  simp only [cycleTo]
  split <;> omega

theorem cycleTo_inj_full {k : Nat} (hk : 0 < k) {i j : Fin k}
    (h : cycleTo hk (Nat.le_refl k) i = cycleTo hk (Nat.le_refl k) j) : i = j := by
  have hi := i.isLt
  have hj := j.isLt
  have hv := congrArg Fin.val h
  simp only [cycleTo] at hv
  apply Fin.ext
  split at hv <;> split at hv <;> omega

-- A nonempty set covered by its own image must be exactly the unique cycle.
theorem escapePrefix {m k : Nat} (hm : 0 < m) (hmk : m ≤ k)
    (p : Fin k → Prop) (hne : ∃ i, p i)
    (hnot : ¬ ∀ i, p i ↔ i.val < m) :
    ∃ i, p i ∧ ∀ j, p j → cycleTo hm hmk j ≠ i := by
  classical
  apply Classical.byContradiction
  intro h
  have back : ∀ i, p i → ∃ j, p j ∧ cycleTo hm hmk j = i := by
    intro i hi
    apply Classical.byContradiction
    intro hno
    apply h
    exact ⟨i, hi, fun j hj he => hno ⟨j,hj,he⟩⟩
  have inside : ∀ i, p i → i.val < m := by
    intro i hi
    obtain ⟨j,_,hj⟩ := back i hi
    rw [← hj]
    exact cycleTo_range hm hmk j
  have down : ∀ n : Nat, ∀ i : Fin k, i.val = n → p i → ∀ j : Fin k, j.val ≤ n → p j := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro i hi hpi j hj
      by_cases he : j.val = n
      · have e : i = j := Fin.ext (hi.trans he.symm)
        exact e ▸ hpi
      · obtain ⟨a,ha,hea⟩ := back i hpi
        have hv := congrArg Fin.val hea
        simp only [cycleTo] at hv
        have av : a.val + 1 = n := by split at hv <;> omega
        exact ih a.val (by omega) a rfl ha j (by omega)
  obtain ⟨i,hi⟩ := hne
  let z : Fin k := ⟨0, by omega⟩
  have hz : p z := down i.val i rfl hi z (Nat.zero_le _)
  obtain ⟨a,ha,hea⟩ := back z hz
  have hal := inside a ha
  have hv := congrArg Fin.val hea
  simp only [cycleTo, z] at hv
  have av : a.val + 1 = m := by split at hv <;> omega
  apply hnot
  intro j
  exact ⟨inside j, fun hj => down a.val a rfl ha j (by omega)⟩

-- Color the palette using phi, and every outside vertex by an anchor that
-- is not a phi-image of any of its adjacent anchors.
theorem palette_of_escape {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V)
    (phi : Fin k → Fin k)
    (symm : ∀ u v, adj u v → adj v u)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (dinj : ∀ i j, d i = d j → i = j)
    (dproper : ∀ i j, adj (d i) (d j) → phi i ≠ phi j)
    (escape : ∀ v, Outside d v → ∃ i, adj v (d i) ∧ ∀ j, adj v (d j) → phi j ≠ i) :
    ∃ f : V → Fin k, Proper adj f ∧ ∀ i, f (d i) = phi i := by
  classical
  let valid := fun v c => (∃ i, d i = v ∧ c = phi i) ∨
    (Outside d v ∧ adj v (d c) ∧ ∀ j, adj v (d j) → phi j ≠ c)
  have ex : ∀ v, ∃ c, valid v c := by
    intro v
    by_cases h : ∃ i, d i = v
    · obtain ⟨i,hi⟩ := h
      exact ⟨phi i, Or.inl ⟨i,hi,rfl⟩⟩
    · have ho : Outside d v := fun i hi => h ⟨i,hi⟩
      obtain ⟨i,hi,he⟩ := escape v ho
      exact ⟨i,Or.inr ⟨ho,hi,he⟩⟩
  let f : V → Fin k := fun v => Classical.choose (ex v)
  have hf : ∀ v, valid v (f v) := fun v => Classical.choose_spec (ex v)
  refine ⟨f, ?_, ?_⟩
  · intro u v huv heq
    rcases hf u with ⟨i,hi,hei⟩ | ⟨_,hu,heu⟩
    · rcases hf v with ⟨j,hj,hej⟩ | ⟨_,hv,hev⟩
      · exact dproper i j (hi.symm ▸ hj.symm ▸ huv) (hei.symm.trans (heq.trans hej))
      · exact hev i (hi.symm ▸ symm u v huv) (hei.symm.trans heq)
    · rcases hf v with ⟨j,hj,hej⟩ | ⟨_,hv,hev⟩
      · exact heu j (hj.symm ▸ huv) (hej.symm.trans heq.symm)
      · exact tri u v (d (f u)) huv hu (heq.symm ▸ hv)
  · intro i
    rcases hf (d i) with ⟨j,hj,he⟩ | ⟨ho,_,_⟩
    · rw [dinj j i hj] at he
      exact he
    · exact False.elim (ho i rfl)

-- More general than restrained domination: missing a nonempty prefix type.
theorem missing_prefix_coloring {V : Type} {m k : Nat} (hm : 0 < m) (hmk : m ≤ k)
    (adj : Graph V) (d : Fin k → V)
    (symm : ∀ u v, adj u v → adj v u)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (dinj : ∀ i j, d i = d j → i = j)
    (dproper : ∀ i j, adj (d i) (d j) → cycleTo hm hmk i ≠ cycleTo hm hmk j)
    (dom : ∀ v, Outside d v → ∃ i, adj v (d i))
    (missing : ∀ v, Outside d v → ¬ ∀ i, adj v (d i) ↔ i.val < m) :
    ∃ f : V → Fin k, Proper adj f ∧ ∀ i, f (d i) = cycleTo hm hmk i := by
  apply palette_of_escape adj d (cycleTo hm hmk) symm tri dinj dproper
  intro v hv
  exact escapePrefix hm hmk (fun i => adj v (d i)) (dom v hv) (missing v hv)

theorem independent_missing_prefix {V : Type} {m k : Nat} (hm : 0 < m) (hmk : m ≤ k)
    (adj : Graph V) (d : Fin k → V)
    (symm : ∀ u v, adj u v → adj v u)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (dinj : ∀ i j, d i = d j → i = j)
    (indep : ∀ i j, ¬ adj (d i) (d j))
    (dom : ∀ v, Outside d v → ∃ i, adj v (d i))
    (missing : ∀ v, Outside d v → ¬ ∀ i, adj v (d i) ↔ i.val < m) :
    ∃ f : V → Fin k, Proper adj f := by
  obtain ⟨f,hf,_⟩ := missing_prefix_coloring hm hmk adj d symm tri dinj
    (fun i j h => False.elim (indep i j h)) dom missing
  exact ⟨f,hf⟩

theorem global_coloring {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V)
    (symm : ∀ u v, adj u v → adj v u)
    (irrefl : ∀ v, ¬ adj v v)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (dinj : ∀ i j, d i = d j → i = j)
    (dom : ∀ v, Outside d v → ∃ i, adj v (d i))
    (codom : ∀ v, Outside d v → ∃ i, ¬ adj v (d i)) :
    ∃ f : V → Fin k, Proper adj f := by
  classical
  by_cases hk : 0 < k
  · obtain ⟨f,hf,_⟩ := missing_prefix_coloring hk (Nat.le_refl k) adj d symm tri dinj
      (fun i j h he => irrefl (d i) (cycleTo_inj_full hk he ▸ h)) dom
      (fun v hv h => let ⟨i,hi⟩ := codom v hv; hi ((h i).mpr i.isLt))
    exact ⟨f,hf⟩
  · have empty : ∀ v : V, False := by
      intro v
      obtain ⟨i,_⟩ := dom v (fun i _ => by have := i.isLt; omega)
      have := i.isLt
      omega
    exact ⟨fun v => False.elim (empty v), fun u _ _ => False.elim (empty u)⟩

def Restrained {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V) : Prop :=
  (∀ i j, d i = d j → i = j) ∧
  (∀ v, Outside d v → ∃ i, adj v (d i)) ∧
  (∀ v, Outside d v → ∃ w, adj v w ∧ Outside d w)

theorem restrained_coloring {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V)
    (symm : ∀ u v, adj u v → adj v u)
    (irrefl : ∀ v, ¬ adj v v)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (hr : Restrained adj d) : ∃ f : V → Fin k, Proper adj f := by
  obtain ⟨di,dom,rest⟩ := hr
  apply global_coloring adj d symm irrefl tri di dom
  intro v hv
  obtain ⟨w,hw,hwo⟩ := rest v hv
  obtain ⟨i,hi⟩ := dom w hwo
  exact ⟨i,fun h => tri v w (d i) hw h hi⟩

-- Induced part supported on the first m anchors.
def Small {V : Type} {k : Nat} (adj : Graph V) (d : Fin k → V) (m : Nat) (v : V) : Prop :=
  (∃ i, i.val < m ∧ d i = v) ∨ (Outside d v ∧ ∀ i, adj v (d i) → i.val < m)

-- A proper m-coloring on this part extends to a k-coloring of the whole graph.
theorem hereditary_extension {V : Type} {m k : Nat} (hm : 0 < m) (hmk : m ≤ k)
    (adj : Graph V) (d : Fin k → V)
    (symm : ∀ u v, adj u v → adj v u)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False)
    (indep : ∀ i j, ¬ adj (d i) (d j))
    (g : V → Fin m)
    (gproper : ∀ u v, Small adj d m u → Small adj d m v → adj u v → g u ≠ g v) :
    ∃ f : V → Fin k, Proper adj f := by
  classical
  let valid := fun v (c : Fin k) =>
    (Small adj d m v ∧ c = Fin.castLE hmk (g v)) ∨
    ((∃ i, m ≤ i.val ∧ d i = v) ∧ c.val = 0) ∨
    (Outside d v ∧ m ≤ c.val ∧ adj v (d c))
  have ex : ∀ v, ∃ c, valid v c := by
    intro v
    by_cases hs : Small adj d m v
    · exact ⟨Fin.castLE hmk (g v), Or.inl ⟨hs,rfl⟩⟩
    · by_cases hd : ∃ i, d i = v
      · obtain ⟨i,hi⟩ := hd
        have hi' : m ≤ i.val := by
          apply Nat.le_of_not_gt
          intro h
          exact hs (Or.inl ⟨i,h,hi⟩)
        exact ⟨⟨0,by omega⟩, Or.inr (Or.inl ⟨⟨i,hi',hi⟩,rfl⟩)⟩
      · have ho : Outside d v := fun i hi => hd ⟨i,hi⟩
        have hbad : ∃ i, m ≤ i.val ∧ adj v (d i) := by
          apply Classical.byContradiction
          intro hn
          apply hs
          exact Or.inr ⟨ho,fun i hi => Nat.lt_of_not_ge (fun h => hn ⟨i,h,hi⟩)⟩
        obtain ⟨i,hi,ha⟩ := hbad
        exact ⟨i,Or.inr (Or.inr ⟨ho,hi,ha⟩)⟩
  have noSmallTail : ∀ u i, Small adj d m u → m ≤ i.val → ¬ adj u (d i) := by
    intro u i hs hi ha
    rcases hs with ⟨j,_,hj⟩ | ⟨_,hs⟩
    · exact indep j i (hj.symm ▸ ha)
    · have hlt := hs i ha
      omega
  let f : V → Fin k := fun v => Classical.choose (ex v)
  have hf : ∀ v, valid v (f v) := fun v => Classical.choose_spec (ex v)
  refine ⟨f, ?_⟩
  intro u v huv heq
  rcases hf u with ⟨hsu,hcu⟩ | ⟨⟨i,hi,hd⟩,hcu⟩ | ⟨_,hcu,ha⟩
  · rcases hf v with ⟨hsv,hcv⟩ | ⟨⟨j,hj,he⟩,_⟩ | ⟨_,hcv,_⟩
    · apply gproper u v hsu hsv huv
      apply Fin.ext
      have hh := congrArg Fin.val (hcu.symm.trans (heq.trans hcv))
      exact hh
    · exact noSmallTail u j hsu hj (he.symm ▸ huv)
    · have hh := congrArg Fin.val (hcu.symm.trans heq)
      have hlt := (g u).isLt
      change (g u).val = (f v).val at hh
      omega
  · rcases hf v with ⟨hsv,_⟩ | ⟨⟨j,_,he⟩,_⟩ | ⟨_,hcv,_⟩
    · exact noSmallTail v i hsv hi (hd.symm ▸ symm u v huv)
    · exact indep i j (hd.symm ▸ he.symm ▸ huv)
    · have hh := congrArg Fin.val heq
      omega
  · rcases hf v with ⟨_,hcv⟩ | ⟨_,hcv⟩ | ⟨_,_,hb⟩
    · have hh := congrArg Fin.val (heq.trans hcv)
      have hlt := (g v).isLt
      change (f u).val = (g v).val at hh
      omega
    · have hh := congrArg Fin.val heq
      omega
    · exact tri u v (d (f u)) huv ha (heq.symm ▸ hb)

def Colorable {V : Type} (adj : Graph V) (k : Nat) : Prop := ∃ f : V → Fin k, Proper adj f

def RestrainedSize {V : Type} (adj : Graph V) (k : Nat) : Prop :=
  ∃ d : Fin k → V, Restrained adj d

def IsMin (p : Nat → Prop) (k : Nat) : Prop := p k ∧ ∀ j, p j → k ≤ j

theorem min_exists (p : Nat → Prop) (n : Nat) (hn : p n) : ∃ k, IsMin p k := by
  classical
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : ∃ j, j < n ∧ p j
    · obtain ⟨j,hj,hpj⟩ := h
      exact ih j hj hpj
    · exact ⟨n,hn,fun j hpj => Nat.le_of_not_gt (fun hj => h ⟨j,hj,hpj⟩)⟩

theorem colorable_min {n : Nat} (adj : Graph (Fin n)) (irrefl : ∀ v, ¬ adj v v) :
    ∃ k, IsMin (Colorable adj) k := by
  apply min_exists (Colorable adj) n
  refine ⟨id, ?_⟩
  intro u v h he
  change u = v at he
  exact irrefl u (he.symm ▸ h)

theorem restrained_min {n : Nat} (adj : Graph (Fin n)) :
    ∃ k, IsMin (RestrainedSize adj) k := by
  apply min_exists (RestrainedSize adj) n
  refine ⟨id, (fun _ _ h => h), ?_, ?_⟩
  · intro v hv
    exact False.elim (hv v rfl)
  · intro v hv
    exact False.elim (hv v rfl)

-- Exact numeric inequality, with both invariants defined as minima.
theorem touch277 {n : Nat} (adj : Graph (Fin n))
    (symm : ∀ u v, adj u v → adj v u)
    (irrefl : ∀ v, ¬ adj v v)
    (tri : ∀ u v w, adj u v → adj u w → adj v w → False) :
    ∃ chi gamma : Nat, IsMin (Colorable adj) chi ∧ IsMin (RestrainedSize adj) gamma ∧ chi ≤ gamma := by
  obtain ⟨chi,hchi⟩ := colorable_min adj irrefl
  obtain ⟨gamma,hgamma⟩ := restrained_min adj
  obtain ⟨d,hd⟩ := hgamma.1
  exact ⟨chi,gamma,hchi,hgamma,hchi.2 gamma (restrained_coloring adj d symm irrefl tri hd)⟩

#print axioms escapePrefix
#print axioms palette_of_escape
#print axioms independent_missing_prefix
#print axioms restrained_coloring
#print axioms hereditary_extension
#print axioms touch277
end Pattern67
