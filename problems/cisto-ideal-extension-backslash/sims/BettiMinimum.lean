import Std

/-
Finite-coordinate kernel verification of the Betti minimum-length theorem.
All definitions are local; no Mathlib or external axioms are required.
Gap absorption is first isolated as a hypothesis, then established in
upper_gap_absorption using the mixed-splitting argument of
Geroldinger--Yan--Zhong (2025), Thm 3.9. The final theorem betti_minimum_two
is unconditional for upper ideals. Arbitrary finitely supported vectors
reduce to the finite coordinate support of the given degree.
-/
namespace BettiMinimum

abbrev Vec (n : Nat) := Fin n → Nat

def vle {n : Nat} (a b : Vec n) : Prop := ∀ i, a i ≤ b i
infix:50 " ≼ " => vle

def vz {n : Nat} : Vec n := fun _ => 0
def va {n : Nat} (a b : Vec n) : Vec n := fun i => a i + b i
infixl:65 " +ᵥ " => va

def vs {n : Nat} (a b : Vec n) : Vec n := fun i => a i - b i
infixl:65 " -ᵥ " => vs

def vjoin {n : Nat} (a b : Vec n) : Vec n := fun i => max (a i) (b i)
def ve {n : Nat} (i : Fin n) : Vec n := fun j => if i = j then 1 else 0

def vnorm : {n : Nat} → Vec n → Nat
  | 0, _ => 0
  | n+1, a => a 0 + vnorm (fun i : Fin n => a i.succ)

theorem vle_refl {n} (a : Vec n) : a ≼ a := fun _ => Nat.le_refl _
theorem vle_trans {n} {a b c : Vec n} (h : a ≼ b) (k : b ≼ c) : a ≼ c :=
  fun i => Nat.le_trans (h i) (k i)

theorem vle_antisymm {n} {a b : Vec n} (h : a ≼ b) (k : b ≼ a) : a = b := by
  funext i
  exact Nat.le_antisymm (h i) (k i)

theorem vnorm_mono {n} {a b : Vec n} (h : a ≼ b) : vnorm a ≤ vnorm b := by
  induction n with
  | zero => exact Nat.le_refl _
  | succ n ih =>
    have ht : (fun i : Fin n => a i.succ) ≼ (fun i : Fin n => b i.succ) := fun i => h i.succ
    have hl := ih ht
    have hz := h 0
    change a 0 + vnorm (fun i : Fin n => a i.succ) ≤ b 0 + vnorm (fun i : Fin n => b i.succ)
    omega

theorem eq_of_vnorm_eq {n} {a b : Vec n} (h : a ≼ b) (e : vnorm a = vnorm b) : a = b := by
  induction n with
  | zero => funext i; exact Fin.elim0 i
  | succ n ih =>
    have ht : (fun i : Fin n => a i.succ) ≼ (fun i : Fin n => b i.succ) := fun i => h i.succ
    have hl := vnorm_mono ht
    have hz := h 0
    change a 0 + vnorm (fun i : Fin n => a i.succ) = b 0 + vnorm (fun i : Fin n => b i.succ) at e
    have hz' : a 0 = b 0 := by omega
    have ht' : vnorm (fun i : Fin n => a i.succ) = vnorm (fun i : Fin n => b i.succ) := by omega
    have he := ih ht ht'
    funext i
    refine Fin.cases hz' (fun j => ?_) i
    exact congrFun he j

theorem vnorm_strict {n} {a b : Vec n} (h : a ≼ b) (hne : a ≠ b) : vnorm a < vnorm b := by
  have hl := vnorm_mono h
  have hh : vnorm a ≠ vnorm b := fun he => hne (eq_of_vnorm_eq h he)
  omega

theorem least_nat (P : Nat → Prop) (h : ∃ k, P k) : ∃ k, P k ∧ ∀ j, P j → k ≤ j := by
  classical
  have aux : ∀ k, P k → ∃ j, P j ∧ ∀ t, P t → j ≤ t := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro hk
      by_cases hh : ∃ j, j < k ∧ P j
      · obtain ⟨j,hj,hP⟩ := hh
        exact ih j hj hP
      · refine ⟨k,hk,?_⟩
        intro j hj
        apply Classical.byContradiction
        intro hn
        exact hh ⟨j,by omega,hj⟩
  obtain ⟨k,hk⟩ := h
  exact aux k hk

theorem least_norm {n} (P : Vec n → Prop) (h : ∃ a, P a) :
    ∃ a, P a ∧ ∀ b, P b → vnorm a ≤ vnorm b := by
  have hh : ∃ k, ∃ a, P a ∧ vnorm a = k := by
    obtain ⟨a,ha⟩ := h
    exact ⟨vnorm a,a,ha,rfl⟩
  obtain ⟨k,⟨a,ha,hk⟩,hl⟩ := least_nat _ hh
  exact ⟨a,ha,fun b hb => hk ▸ hl (vnorm b) ⟨b,hb,rfl⟩⟩

def Upper {n} (P : Vec n → Prop) : Prop := ∀ a b, P a → a ≼ b → P b

def Reducible {n} (P : Vec n → Prop) (a : Vec n) : Prop :=
  ∃ x y, P x ∧ P y ∧ x +ᵥ y ≼ a

def Atom {n} (P : Vec n → Prop) (a : Vec n) : Prop := P a ∧ ¬ Reducible P a

def Minimal {n} (P : Vec n → Prop) (a : Vec n) : Prop :=
  P a ∧ ∀ b, P b → b ≼ a → b = a

def TwoAtoms {n} (P : Vec n → Prop) (s : Vec n) : Prop :=
  ∃ a b, Atom P a ∧ Atom P b ∧ a +ᵥ b = s

def GapAbsorption {n} (P : Vec n → Prop) : Prop :=
  ∀ a h, Atom P a → ¬ P h → h ≠ vz → Atom P (a +ᵥ h) ∨ TwoAtoms P (a +ᵥ h)

theorem minimal_below {n} {P : Vec n → Prop} {a} (ha : P a) :
    ∃ m, Minimal P m ∧ m ≼ a := by
  classical
  obtain ⟨m,⟨hm,hma⟩,hl⟩ := least_norm (fun m => P m ∧ m ≼ a) ⟨a,ha,vle_refl a⟩
  refine ⟨m,⟨hm,?_⟩,hma⟩
  intro b hb hbm
  have h := hl b ⟨hb,vle_trans hbm hma⟩
  have hm' := vnorm_mono hbm
  exact eq_of_vnorm_eq hbm (by omega)

theorem minimum_atom {n} {P : Vec n → Prop} (hnz : ¬ P vz) {m} (hm : Minimal P m) : Atom P m := by
  refine ⟨hm.1,?_⟩
  rintro ⟨p,q,hp,hq,hpq⟩
  have hpm : p ≼ m := fun i => by have h := hpq i; unfold va at h; omega
  have he := hm.2 p hp hpm
  subst p
  have hqz : q = vz := by
    funext i
    have h := hpq i
    unfold va at h
    unfold vz
    omega
  exact hnz (hqz ▸ hq)

theorem reducible_minima {n} {P : Vec n → Prop} {a} (ha : Reducible P a) :
    ∃ p q, Minimal P p ∧ Minimal P q ∧ p +ᵥ q ≼ a := by
  obtain ⟨x,y,hx,hy,hxy⟩ := ha
  obtain ⟨p,hp,hpx⟩ := minimal_below hx
  obtain ⟨q,hq,hqy⟩ := minimal_below hy
  refine ⟨p,q,hp,hq,?_⟩
  intro i
  have h1 := hpx i
  have h2 := hqy i
  have h3 := hxy i
  unfold va at h3 ⊢
  omega

theorem add_sub_cancel {n} {a b : Vec n} (h : a ≼ b) : a +ᵥ (b -ᵥ a) = b := by
  funext i
  have hi := h i
  unfold va vs
  omega

theorem atom_complement {n} {P : Vec n → Prop} (gap : GapAbsorption P)
    {s a : Vec n} (h1 : ¬ Atom P s) (h2 : ¬ TwoAtoms P s)
    (ha : Atom P a) (hle : a ≼ s) : P (s -ᵥ a) ∧ Reducible P (s -ᵥ a) := by
  classical
  have he := add_sub_cancel hle
  have hnz : s -ᵥ a ≠ vz := by
    intro hz
    have hh : a +ᵥ (s -ᵥ a) = a := by rw [hz]; funext i; simp [va,vz]
    have e : s = a := he.symm.trans hh
    exact h1 (e.symm ▸ ha)
  have hp : P (s -ᵥ a) := by
    apply Classical.byContradiction
    intro hn
    have h := gap a (s -ᵥ a) ha hn hnz
    rw [he] at h
    exact h.elim h1 h2
  refine ⟨hp,?_⟩
  apply Classical.byContradiction
  intro hn
  exact h2 ⟨a,s -ᵥ a,ha,⟨hp,hn⟩,he⟩


/-- Edge-color compatibility in the no-short-factorization case.
The third atom certifies a nonzero complement in the ideal, hence an edge
if the first two atoms are distinct; equality handles repeated atoms. -/
def CompatibleColor {n} (P : Vec n → Prop) (s : Vec n) (color : Vec n → Bool) : Prop :=
  ∀ a b c, Atom P a → Atom P b → Atom P c → (a +ᵥ b) +ᵥ c ≼ s → color a = color b

theorem minimum_color {n} {P : Vec n → Prop} (hnz : ¬ P vz) (gap : GapAbsorption P)
    {s : Vec n} (h1 : ¬ Atom P s) (h2 : ¬ TwoAtoms P s)
    {color : Vec n → Bool} (hc : CompatibleColor P s color) {a}
    (ha : Atom P a) (hle : a ≼ s) : ∃ m, Minimal P m ∧ m ≼ s ∧ color m = color a := by
  obtain ⟨p,q,hp,hq,hpq⟩ := reducible_minima (atom_complement gap h1 h2 ha hle).2
  have hsum : (a +ᵥ p) +ᵥ q ≼ s := by
    intro i
    have hl := hle i
    have hs := hpq i
    unfold va vs at hs
    unfold va
    omega
  have hps : p ≼ s := by intro i; have h := hsum i; unfold va at h; omega
  exact ⟨p,hp,hps,(hc a p q ha (minimum_atom hnz hp) (minimum_atom hnz hq) hsum).symm⟩

theorem join_atom_color {n} {P : Vec n → Prop} (hnz : ¬ P vz) (gap : GapAbsorption P)
    {s : Vec n} (h1 : ¬ Atom P s) (h2 : ¬ TwoAtoms P s)
    {color : Vec n → Bool} (hc : CompatibleColor P s color)
    {m k : Vec n} (hm : Minimal P m) (hk : Minimal P k) (hms : m ≼ s) (hks : k ≼ s)
    (hj : Atom P (vjoin m k)) : color m = color k := by
  have hjs : vjoin m k ≼ s := by
    intro i
    unfold vjoin
    exact Nat.max_le.mpr ⟨hms i,hks i⟩
  obtain ⟨p,q,hp,hq,hpq⟩ := reducible_minima (atom_complement gap h1 h2 hj hjs).2
  have hM : (m +ᵥ p) +ᵥ q ≼ s := by
    intro i
    have h := hpq i
    have hjs' := hjs i
    unfold va vs vjoin at h
    unfold vjoin at hjs'
    unfold va
    omega
  have hK : (k +ᵥ p) +ᵥ q ≼ s := by
    intro i
    have h := hpq i
    have hjs' := hjs i
    unfold va vs vjoin at h
    unfold vjoin at hjs'
    unfold va
    omega
  exact (hc m p q (minimum_atom hnz hm) (minimum_atom hnz hp) (minimum_atom hnz hq) hM).trans
    (hc k p q (minimum_atom hnz hk) (minimum_atom hnz hp) (minimum_atom hnz hq) hK).symm

theorem least_cross_pair {n} {P : Vec n → Prop} {s : Vec n} {color : Vec n → Bool}
    (h : ∃ m k, Minimal P m ∧ Minimal P k ∧ m ≼ s ∧ k ≼ s ∧ color m ≠ color k) :
    ∃ m k, Minimal P m ∧ Minimal P k ∧ m ≼ s ∧ k ≼ s ∧ color m ≠ color k ∧
      ∀ p q, Minimal P p → Minimal P q → p ≼ s → q ≼ s → color p ≠ color q →
        vnorm (vjoin m k) ≤ vnorm (vjoin p q) := by
  let pred := fun w => ∃ m k, Minimal P m ∧ Minimal P k ∧ m ≼ s ∧ k ≼ s ∧
    color m ≠ color k ∧ vnorm (vjoin m k) = w
  have hex : ∃ w, pred w := by
    obtain ⟨m,k,hm,hk,hms,hks,hc⟩ := h
    exact ⟨vnorm (vjoin m k),m,k,hm,hk,hms,hks,hc,rfl⟩
  obtain ⟨w,⟨m,k,hm,hk,hms,hks,hc,hw⟩,hl⟩ := least_nat pred hex
  refine ⟨m,k,hm,hk,hms,hks,hc,?_⟩
  intro p q hp hq hps hqs hcpq
  rw [hw]
  exact hl _ ⟨p,q,hp,hq,hps,hqs,hcpq,rfl⟩

/-- The minimum cross-component join is a disjoint sum. -/
theorem least_cross_disjoint {n} {P : Vec n → Prop} (hnz : ¬ P vz) (upper : Upper P)
    (gap : GapAbsorption P) {s : Vec n} (h1 : ¬ Atom P s) (h2 : ¬ TwoAtoms P s)
    {color : Vec n → Bool} (hc : CompatibleColor P s color) {m k : Vec n}
    (hm : Minimal P m) (hk : Minimal P k) (hms : m ≼ s) (hks : k ≼ s) (hmk : color m ≠ color k)
    (least : ∀ p q, Minimal P p → Minimal P q → p ≼ s → q ≼ s → color p ≠ color q →
      vnorm (vjoin m k) ≤ vnorm (vjoin p q)) : m +ᵥ k = vjoin m k := by
  classical
  have hjs : vjoin m k ≼ s := by
    intro i; unfold vjoin; exact Nat.max_le.mpr ⟨hms i,hks i⟩
  have hjP : P (vjoin m k) := upper m _ hm.1 (fun i => Nat.le_max_left _ _)
  have hjr : Reducible P (vjoin m k) := by
    apply Classical.byContradiction
    intro hn
    exact hmk (join_atom_color hnz gap h1 h2 hc hm hk hms hks ⟨hjP,hn⟩)
  obtain ⟨p,q,hp,hq,hpq⟩ := reducible_minima hjr
  have hps : p ≼ s := by
    intro i; have h := hpq i; have hs := hjs i; unfold va at h; omega
  funext i
  unfold va vjoin
  by_cases ho : 0 < m i ∧ 0 < k i
  · exfalso
    have hqm : q ≠ m := by
      intro he
      have hpk : p ≼ k := by
        intro j
        have h := hpq j
        rw [he] at h
        unfold va vjoin at h
        omega
      have hek := hk.2 p hp.1 hpk
      have h := hpq i
      rw [he,hek] at h
      unfold va vjoin at h
      omega
    have hqk : q ≠ k := by
      intro he
      have hpm : p ≼ m := by
        intro j
        have h := hpq j
        rw [he] at h
        unfold va vjoin at h
        omega
      have hem := hm.2 p hp.1 hpm
      have h := hpq i
      rw [he,hem] at h
      unfold va vjoin at h
      omega
    have hex : ∃ v, Minimal P v ∧ v ≼ s ∧ color p ≠ color v ∧ q ≠ v ∧ v ≼ vjoin m k := by
      by_cases he : color p = color m
      · exact ⟨k,hk,hks,fun hh => hmk (he.symm.trans hh),hqk,fun j => Nat.le_max_right _ _⟩
      · exact ⟨m,hm,hms,he,hqm,fun j => Nat.le_max_left _ _⟩
    obtain ⟨v,hv,hvs,hpv,hqv,hvj⟩ := hex
    have hnq : ¬ q ≼ v := fun h => hqv (hv.2 q hq.1 h)
    have hexc : ∃ j, v j < q j := by
      apply Classical.byContradiction
      intro hn
      apply hnq
      intro j
      by_cases h : q j ≤ v j
      · exact h
      · exact False.elim (hn ⟨j,by omega⟩)
    obtain ⟨j,hj⟩ := hexc
    have hle : vjoin p v ≼ vjoin m k := by
      intro r
      have h := hpq r
      have hr := hvj r
      unfold va vjoin at h
      unfold vjoin at hr ⊢
      omega
    have hne : vjoin p v ≠ vjoin m k := by
      intro he
      have h := congrFun he j
      have hsum := hpq j
      unfold va vjoin at hsum
      unfold vjoin at h
      omega
    have hlt := vnorm_strict hle hne
    have hmin := least p v hp hv hps hvs hpv
    omega
  · omega

/-- Among two vectors that fit in a box enlarged by one unit, at least one
already fits in the original box. -/
theorem one_unit_fit {n} {r t y : Vec n} {i : Fin n} (h : r +ᵥ t ≼ y +ᵥ ve i) : r ≼ y ∨ t ≼ y := by
  classical
  by_cases hr : r ≼ y
  · exact Or.inl hr
  · right
    have hne : ∃ j, y j < r j := by
      apply Classical.byContradiction
      intro hn
      apply hr
      intro j
      by_cases hle : r j ≤ y j
      · exact hle
      · exact False.elim (hn ⟨j,by omega⟩)
    obtain ⟨j,hj⟩ := hne
    have hji : j = i := by
      apply Classical.byContradiction
      intro hn
      have hs := h j
      unfold va ve at hs
      simp [Ne.symm hn] at hs
      omega
    subst j
    intro k
    have hs := h k
    unfold va ve at hs
    by_cases hk : i = k
    · subst k
      simp at hs
      omega
    · simp [hk] at hs
      omega

/-- Two differently colored minimal elements cannot fit together in the
box of a degree having no one- or two-atom factorization. -/
theorem sum_cross_impossible {n} {P : Vec n → Prop} (hnz : ¬ P vz) (upper : Upper P)
    (gap : GapAbsorption P) {s : Vec n} (h1 : ¬ Atom P s) (h2 : ¬ TwoAtoms P s)
    {color : Vec n → Bool} (hc : CompatibleColor P s color) {m k : Vec n}
    (hm : Minimal P m) (hk : Minimal P k) (hmk : color m ≠ color k)
    (hfit : m +ᵥ k ≼ s) : False := by
  classical
  have hks : k ≼ s := by intro i; have h := hfit i; unfold va at h; omega
  have hmk' : m ≼ s -ᵥ k := by intro i; have h := hfit i; unfold va at h; unfold vs; omega
  have hred := (atom_complement gap h1 h2 (minimum_atom hnz hk) hks).2
  obtain ⟨x,⟨hmx,hxsk,hxr⟩,hmin⟩ := least_norm (fun x => m ≼ x ∧ x ≼ s -ᵥ k ∧ Reducible P x)
    ⟨s -ᵥ k,hmk',vle_refl _,hred⟩
  have hxm : x ≠ m := fun e => (minimum_atom hnz hm).2 (e ▸ hxr)
  have hex : ∃ i, m i < x i := by
    apply Classical.byContradiction
    intro hn
    apply hxm
    apply vle_antisymm _ hmx
    intro i
    by_cases h : x i ≤ m i
    · exact h
    · exact False.elim (hn ⟨i,by omega⟩)
  obtain ⟨i,hi⟩ := hex
  let w := x -ᵥ ve i
  let y := s -ᵥ x
  have hmw : m ≼ w := by
    intro j
    have hl := hmx j
    change m j ≤ x j - ve i j
    unfold ve
    by_cases he : i = j
    · subst j; simp; omega
    · simp [he]; omega
  have hwx : w ≼ x := fun j => Nat.sub_le _ _
  have hwen : w ≠ x := by
    intro he
    have h := congrFun he i
    change x i - ve i i = x i at h
    simp [ve] at h
    omega
  have hwl := vnorm_strict hwx hwen
  have hwa : Atom P w := by
    refine ⟨upper m w hm.1 hmw,?_⟩
    intro hwr
    have hl := hmin w ⟨hmw,vle_trans hwx hxsk,hwr⟩
    omega
  have hxw : x = w +ᵥ ve i := by
    funext j
    change x j = x j - ve i j + ve i j
    unfold ve
    by_cases he : i = j
    · subst j; simp; omega
    · simp [he]
  have hky : k ≼ y := by
    intro j
    have h := hxsk j
    have h' := hks j
    unfold vs at h
    change k j ≤ s j - x j
    omega
  have hxs : x ≼ s := by
    intro j
    have h := hxsk j
    unfold vs at h
    omega
  have hwy : w ≼ s := vle_trans hwx hxs
  have hcomp : s -ᵥ w = y +ᵥ ve i := by
    funext j
    have h := congrFun hxw j
    unfold va at h
    have hx := hxs j
    change s j - w j = s j - x j + ve i j
    omega
  have hright := (atom_complement gap h1 h2 hwa hwy).2
  rw [hcomp] at hright
  obtain ⟨p,q,hp,hq,hpq⟩ := reducible_minima hxr
  obtain ⟨r,t,hr,ht,hrt⟩ := reducible_minima hright
  have hpk : (p +ᵥ k) +ᵥ q ≼ s := by
    intro j
    have h := hpq j
    have hk' := hky j
    have hx := hxs j
    unfold va at h ⊢
    change k j ≤ s j - x j at hk'
    omega
  have hmr : (r +ᵥ m) +ᵥ t ≼ s := by
    intro j
    have h := hrt j
    have hm' := hmw j
    have hx := hxs j
    have hx' := congrFun hxw j
    change r j + t j ≤ s j - x j + ve i j at h
    unfold va at hx' ⊢
    omega
  have hmt : (t +ᵥ m) +ᵥ r ≼ s := by
    intro j
    have h := hmr j
    unfold va at h ⊢
    omega
  have hpc := hc p k q (minimum_atom hnz hp) (minimum_atom hnz hk) (minimum_atom hnz hq) hpk
  have hrc := hc r m t (minimum_atom hnz hr) (minimum_atom hnz hm) (minimum_atom hnz ht) hmr
  have htc := hc t m r (minimum_atom hnz ht) (minimum_atom hnz hm) (minimum_atom hnz hr) hmt
  obtain hy | hy := one_unit_fit hrt
  · have hpr : (p +ᵥ r) +ᵥ q ≼ s := by
      intro j
      have h := hpq j
      have h' := hy j
      have hx := hxs j
      change r j ≤ s j - x j at h'
      unfold va at h ⊢
      omega
    have hprc := hc p r q (minimum_atom hnz hp) (minimum_atom hnz hr) (minimum_atom hnz hq) hpr
    exact hmk (hrc.symm.trans (hprc.symm.trans hpc))
  · have hpt : (p +ᵥ t) +ᵥ q ≼ s := by
      intro j
      have h := hpq j
      have h' := hy j
      have hx := hxs j
      change t j ≤ s j - x j at h'
      unfold va at h ⊢
      omega
    have hptc := hc p t q (minimum_atom hnz hp) (minimum_atom hnz ht) (minimum_atom hnz hq) hpt
    exact hmk (htc.symm.trans (hptc.symm.trans hpc))

/-- A graph with these edge-color constraints cannot be split into two
components when its degree has no short factorization. -/
theorem no_short_color_constant {n} {P : Vec n → Prop} (hnz : ¬ P vz) (upper : Upper P)
    (gap : GapAbsorption P) {s : Vec n} (h1 : ¬ Atom P s) (h2 : ¬ TwoAtoms P s)
    {color : Vec n → Bool} (hc : CompatibleColor P s color)
    {a b : Vec n} (ha : Atom P a) (hb : Atom P b) (has : a ≼ s) (hbs : b ≼ s) : color a = color b := by
  classical
  apply Classical.byContradiction
  intro hn
  obtain ⟨m,hm,hms,hma⟩ := minimum_color hnz gap h1 h2 hc ha has
  obtain ⟨k,hk,hks,hkb⟩ := minimum_color hnz gap h1 h2 hc hb hbs
  have hmk : color m ≠ color k := by intro h; exact hn (hma.symm.trans (h.trans hkb))
  obtain ⟨u,v,hu,hv,hus,hvs,huv,hmin⟩ := least_cross_pair ⟨m,k,hm,hk,hms,hks,hmk⟩
  have hd := least_cross_disjoint hnz upper gap h1 h2 hc hu hv hus hvs huv hmin
  have hfit : u +ᵥ v ≼ s := by
    rw [hd]
    intro i; unfold vjoin; exact Nat.max_le.mpr ⟨hus i,hvs i⟩
  exact sum_cross_impossible hnz upper gap h1 h2 hc hu hv huv hfit


/- A self-contained proof of gap absorption for upper ideals. The two
cases below reproduce the mathematical content of Geroldinger--Yan--Zhong,
Thm. 3.9, with explicit coordinatewise splitting and a minimality measure. -/

theorem split_under_sum {n} {a b u : Vec n} (h : u ≼ a +ᵥ b) :
    ∃ c d, c ≼ a ∧ d ≼ b ∧ c +ᵥ d = u := by
  let c : Vec n := fun i => min (u i) (a i)
  let d : Vec n := fun i => u i - c i
  refine ⟨c,d,?_,?_,?_⟩
  · intro i; exact Nat.min_le_right _ _
  · intro i
    have hi := h i
    unfold va at hi
    change u i - min (u i) (a i) ≤ b i
    omega
  · funext i
    change min (u i) (a i) + (u i - min (u i) (a i)) = u i
    omega

theorem reducible_split {n} {P : Vec n → Prop} (upper : Upper P) {s}
    (h : Reducible P s) : ∃ u v, P u ∧ P v ∧ u +ᵥ v = s := by
  obtain ⟨u,v,hu,hv,hle⟩ := h
  have hu' : u ≼ s := by intro i; have hi := hle i; unfold va at hi; omega
  have hv' : v ≼ s -ᵥ u := by intro i; have hi := hle i; unfold va at hi; unfold vs; omega
  exact ⟨u,s -ᵥ u,hu,upper v _ hv hv',add_sub_cancel hu'⟩

theorem atom_down {n} {P : Vec n → Prop} {a b} (ha : Atom P a) (hb : P b) (h : b ≼ a) : Atom P b := by
  refine ⟨hb,?_⟩
  rintro ⟨x,y,hx,hy,hxy⟩
  exact ha.2 ⟨x,y,hx,hy,vle_trans hxy h⟩

/-- Minimal element plus gap: a minimum mixed splitting has two atoms. -/
theorem minimal_gap_two {n} {P : Vec n → Prop} (_hnz : ¬ P vz) (upper : Upper P)
    {m g : Vec n} (hm : Minimal P m) (hg : ¬ P g) (hred : Reducible P (m +ᵥ g)) : TwoAtoms P (m +ᵥ g) := by
  classical
  let feasible := fun (c d : Vec n) => c ≼ m ∧ d ≼ g ∧ P (c +ᵥ d) ∧ P ((m -ᵥ c) +ᵥ (g -ᵥ d))
  let measure := fun (c d : Vec n) => vnorm c + vnorm (g -ᵥ d)
  let pred := fun w => ∃ c d, feasible c d ∧ measure c d = w
  have hex : ∃ w, pred w := by
    obtain ⟨u,v,hu,hv,he⟩ := reducible_split upper hred
    have hule : u ≼ m +ᵥ g := by
      intro i
      have h := congrFun he i
      unfold va at h ⊢
      omega
    obtain ⟨c,d,hc,hd,hcd⟩ := split_under_sum hule
    have hv' : (m -ᵥ c) +ᵥ (g -ᵥ d) = v := by
      funext i
      have h := congrFun he i
      have h' := congrFun hcd i
      have hc' := hc i
      have hd' := hd i
      simp only [va, vs] at h h' ⊢
      omega
    exact ⟨measure c d,c,d,⟨hc,hd,hcd.symm ▸ hu,hv'.symm ▸ hv⟩,rfl⟩
  obtain ⟨w,⟨c,d,hfeas,hmeasure⟩,hmin⟩ := least_nat pred hex
  have hleast : ∀ a b, feasible a b → measure c d ≤ measure a b := by
    intro a b hab
    rw [hmeasure]
    exact hmin _ ⟨a,b,hab,rfl⟩
  have hc : c ≼ m := hfeas.1
  have hd : d ≼ g := hfeas.2.1
  have hp : P (c +ᵥ d) := hfeas.2.2.1
  have hq : P ((m -ᵥ c) +ᵥ (g -ᵥ d)) := hfeas.2.2.2
  have hcnz : c ≠ vz := by
    intro he
    apply hg
    apply upper _ g hp
    intro i
    have h := hd i
    rw [he]
    unfold va vz
    omega
  have hpAtom : Atom P (c +ᵥ d) := by
    refine ⟨hp,?_⟩
    intro hpr
    obtain ⟨u,v,hu,hv,huv⟩ := reducible_split upper hpr
    have hule : u ≼ c +ᵥ d := by
      intro i; have hi := congrFun huv i; unfold va at hi ⊢; omega
    obtain ⟨c1,d1,hc1,hd1,hc1d1⟩ := split_under_sum hule
    have hcne : c1 ≠ c := by
      intro he
      have hvd : v ≼ g := by
        intro i
        have h := congrFun huv i
        have h' := congrFun hc1d1 i
        have h'' := hd i
        rw [he] at h'
        unfold va at h h'
        omega
      exact hg (upper v g hv hvd)
    have hp' : P (c1 +ᵥ d) := by
      apply upper u _ hu
      intro i
      have h := congrFun hc1d1 i
      have h' := hd1 i
      unfold va at h ⊢
      omega
    have hq' : P ((m -ᵥ c1) +ᵥ (g -ᵥ d)) := by
      apply upper _ _ hq
      intro i
      have h := hc1 i
      unfold va vs
      omega
    have hlt := vnorm_strict hc1 hcne
    have hleast' := hleast c1 d ⟨vle_trans hc1 hc,hd,hp',hq'⟩
    unfold measure at hleast'
    omega
  have hqAtom : Atom P ((m -ᵥ c) +ᵥ (g -ᵥ d)) := by
    refine ⟨hq,?_⟩
    intro hqr
    obtain ⟨u,v,hu,hv,huv⟩ := reducible_split upper hqr
    have hule : u ≼ (m -ᵥ c) +ᵥ (g -ᵥ d) := by
      intro i; have hi := congrFun huv i; unfold va at hi ⊢; omega
    obtain ⟨c1,d1,hc1,hd1,hc1d1⟩ := split_under_sum hule
    have hdne : d1 ≠ g -ᵥ d := by
      intro he
      have hvm : v ≼ m -ᵥ c := by
        intro i
        have h := congrFun huv i
        have h' := congrFun hc1d1 i
        rw [he] at h'
        simp only [va, vs] at h h' ⊢
        omega
      have hvm' : v ≼ m := vle_trans hvm (fun i => Nat.sub_le _ _)
      have hve := hm.2 v hv hvm'
      have hcz : c = vz := by
        funext i
        have h := hvm i
        rw [hve] at h
        have h' := hc i
        unfold vs at h
        unfold vz
        omega
      exact hcnz hcz
    let dnew := g -ᵥ d1
    have hdnew : dnew ≼ g := fun i => Nat.sub_le _ _
    have hddnew : d ≼ dnew := by
      intro i
      have h := hd1 i
      have h' := hd i
      change d i ≤ g i - d1 i
      unfold vs at h
      omega
    have he : g -ᵥ dnew = d1 := by
      funext i
      have h := hd1 i
      unfold vs at h
      change g i - (g i - d1 i) = d1 i
      omega
    have hp' : P (c +ᵥ dnew) := by
      apply upper _ _ hp
      intro i; have h := hddnew i; unfold va; omega
    have hq' : P ((m -ᵥ c) +ᵥ (g -ᵥ dnew)) := by
      rw [he]
      apply upper u _ hu
      intro i
      have h := congrFun hc1d1 i
      have h' := hc1 i
      unfold va at h ⊢
      omega
    have hlt := vnorm_strict hd1 hdne
    have hleast' := hleast c dnew ⟨hc,hdnew,hp',hq'⟩
    unfold measure at hleast'
    rw [he] at hleast'
    omega
  refine ⟨c +ᵥ d,(m -ᵥ c) +ᵥ (g -ᵥ d),hpAtom,hqAtom,?_⟩
  funext i
  have hc' := hc i
  have hd' := hd i
  unfold va vs
  omega

/-- The gap absorption property follows from upward closure, with no
unformalized mathematical theorem needed. -/
theorem upper_gap_absorption {n} {P : Vec n → Prop} (hnz : ¬ P vz) (upper : Upper P) : GapAbsorption P := by
  classical
  intro a h ha hh _
  have hap : P (a +ᵥ h) := upper a _ ha.1 (fun i => Nat.le_add_right _ _)
  by_cases hr : Reducible P (a +ᵥ h)
  · right
    obtain ⟨m,hm,hma⟩ := minimal_below ha.1
    let g := a -ᵥ m
    have ham : m +ᵥ g = a := add_sub_cancel hma
    by_cases hPg : P (h +ᵥ g)
    · obtain ⟨d,⟨hdg,hhd⟩,hmin⟩ := least_norm (fun d => d ≼ g ∧ P (h +ᵥ d))
        ⟨g,vle_refl _,hPg⟩
      have hdne : d ≠ vz := by
        intro he
        have he' : h +ᵥ d = h := by rw [he]; funext i; simp [va,vz]
        exact hh (he' ▸ hhd)
      have hex : ∃ i, 0 < d i := by
        apply Classical.byContradiction
        intro hn
        apply hdne
        funext i
        unfold vz
        by_cases he : d i = 0
        · exact he
        · exact False.elim (hn ⟨i,by omega⟩)
      obtain ⟨i,hi⟩ := hex
      let d0 := d -ᵥ ve i
      have hd0d : d0 ≼ d := fun j => Nat.sub_le _ _
      have hd0ne : d0 ≠ d := by
        intro he
        have h := congrFun he i
        change d i - ve i i = d i at h
        simp [ve] at h
        omega
      have hd0lt := vnorm_strict hd0d hd0ne
      have hgap : ¬ P (h +ᵥ d0) := by
        intro hp
        have h := hmin d0 ⟨vle_trans hd0d hdg,hp⟩
        omega
      have hd0e : (h +ᵥ d0) +ᵥ ve i = h +ᵥ d := by
        funext j
        change h j + (d j - ve i j) + ve i j = h j + d j
        unfold ve
        by_cases he : i = j
        · subst j; simp; omega
        · simp [he]
      have hhdAtom : Atom P (h +ᵥ d) := by
        refine ⟨hhd,?_⟩
        rintro ⟨u,v,hu,hv,hle⟩
        rw [← hd0e] at hle
        obtain hfit | hfit := one_unit_fit hle
        · exact hgap (upper u _ hu hfit)
        · exact hgap (upper v _ hv hfit)
      have hdm : m ≼ a -ᵥ d := by
        intro j
        have h := hdg j
        have hm' := hma j
        change d j ≤ a j - m j at h
        unfold vs
        omega
      have had : a -ᵥ d ≼ a := fun j => Nat.sub_le _ _
      have hdA : Atom P (a -ᵥ d) := atom_down ha (upper m _ hm.1 hdm) had
      refine ⟨h +ᵥ d,a -ᵥ d,hhdAtom,hdA,?_⟩
      funext j
      have h := hdg j
      change d j ≤ a j - m j at h
      unfold va vs
      omega
    · have he : m +ᵥ (h +ᵥ g) = a +ᵥ h := by
        funext j
        have h := congrFun ham j
        unfold va at h ⊢
        omega
      rw [← he] at hr ⊢
      exact minimal_gap_two hnz upper hm hPg hr
  · exact Or.inl ⟨hap,hr⟩

/-- Unconditional finite-rank statement. With no atom or two-atom sum,
any two atoms under s must have equal color in every graph coloring constant
on compatible pairs. -/
theorem upper_no_short_color_constant {n} {P : Vec n → Prop} (hnz : ¬ P vz) (upper : Upper P)
    {s : Vec n} (h1 : ¬ Atom P s) (h2 : ¬ TwoAtoms P s)
    {color : Vec n → Bool} (hc : CompatibleColor P s color)
    {a b : Vec n} (ha : Atom P a) (hb : Atom P b) (has : a ≼ s) (hbs : b ≼ s) : color a = color b :=
  no_short_color_constant hnz upper (upper_gap_absorption hnz upper) h1 h2 hc ha hb has hbs


/-- The atom graph uses divisibility in the monoid {0} union P. -/
def Vertex {n} (P : Vec n → Prop) (s a : Vec n) : Prop :=
  Atom P a ∧ a ≼ s ∧ (s -ᵥ a = vz ∨ P (s -ᵥ a))

def Edge {n} (P : Vec n → Prop) (s a b : Vec n) : Prop :=
  Vertex P s a ∧ Vertex P s b ∧ a ≠ b ∧ a +ᵥ b ≼ s ∧
    (s -ᵥ (a +ᵥ b) = vz ∨ P (s -ᵥ (a +ᵥ b)))

inductive Reach {n} (P : Vec n → Prop) (s : Vec n) : Vec n → Vec n → Prop where
  | refl (a) : Reach P s a a
  | edge {a b} : Edge P s a b → Reach P s a b
  | symm {a b} : Reach P s a b → Reach P s b a
  | trans {a b c} : Reach P s a b → Reach P s b c → Reach P s a c

def Connected {n} (P : Vec n → Prop) (s : Vec n) : Prop :=
  ∀ a b, Vertex P s a → Vertex P s b → Reach P s a b

theorem triple_reach {n} {P : Vec n → Prop} (upper : Upper P) {s a b c : Vec n}
    (ha : Atom P a) (hb : Atom P b) (hc : Atom P c) (hle : (a +ᵥ b) +ᵥ c ≼ s) : Reach P s a b := by
  classical
  by_cases hab : a = b
  · subst b; exact Reach.refl a
  have has : a ≼ s := by intro i; have h := hle i; unfold va at h; omega
  have hbs : b ≼ s := by intro i; have h := hle i; unfold va at h; omega
  have habs : a +ᵥ b ≼ s := by intro i; have h := hle i; unfold va at h ⊢; omega
  have hap : P (s -ᵥ a) := by
    apply upper c _ hc.1
    intro i; have h := hle i; unfold va at h; unfold vs; omega
  have hbp : P (s -ᵥ b) := by
    apply upper c _ hc.1
    intro i; have h := hle i; unfold va at h; unfold vs; omega
  have habp : P (s -ᵥ (a +ᵥ b)) := by
    apply upper c _ hc.1
    intro i; have h := hle i; simp only [va] at h; simp only [va,vs]; omega
  exact Reach.edge ⟨⟨ha,has,Or.inr hap⟩,⟨hb,hbs,Or.inr hbp⟩,hab,habs,Or.inr habp⟩

/-- The source's Betti graph is connected whenever a nonzero degree has no
factorization into two atoms. This is the exact minimum-length assertion
for every finite-dimensional upper ideal. -/
theorem betti_minimum_two {n} {P : Vec n → Prop} (hnz : ¬ P vz) (upper : Upper P)
    {s : Vec n} (_hs : P s) (hBetti : ¬ Connected P s) : TwoAtoms P s := by
  classical
  apply Classical.byContradiction
  intro h2
  apply hBetti
  intro a b ha hb
  by_cases h1 : Atom P s
  · have eq_s : ∀ t, Vertex P s t → t = s := by
      intro t ht
      obtain he | hp := ht.2.2
      · have h := add_sub_cancel ht.2.1
        rw [he] at h
        have hz : t +ᵥ vz = t := by funext i; simp [va,vz]
        exact hz.symm.trans h
      · have h := add_sub_cancel ht.2.1
        have hle : t +ᵥ (s -ᵥ t) ≼ s := by rw [h]; exact vle_refl _
        exact False.elim (h1.2 ⟨t,s -ᵥ t,ht.1.1,hp,hle⟩)
    rw [eq_s a ha,eq_s b hb]
    exact Reach.refl s
  · let color : Vec n → Bool := fun x => if Reach P s a x then true else false
    have hc : CompatibleColor P s color := by
      intro x y z hx hy hz hle
      have hxy := triple_reach upper hx hy hz hle
      have he : Reach P s a x ↔ Reach P s a y :=
        ⟨fun h => Reach.trans h hxy,fun h => Reach.trans h (Reach.symm hxy)⟩
      change (if Reach P s a x then true else false) = (if Reach P s a y then true else false)
      simp [he]
    have he := upper_no_short_color_constant hnz upper h1 h2 hc ha.1 hb.1 ha.2.1 hb.2.1
    have haa : Reach P s a a := Reach.refl a
    unfold color at he
    simp [haa] at he
    by_cases hab : Reach P s a b
    · exact hab
    · simp [hab] at he

end BettiMinimum

#print axioms BettiMinimum.upper_gap_absorption
#print axioms BettiMinimum.upper_no_short_color_constant
#print axioms BettiMinimum.betti_minimum_two
