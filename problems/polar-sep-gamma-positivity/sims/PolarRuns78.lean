import PolarCore78

namespace Polar78

/-- An edge-compatible extension can be tested using only the actual
    tight edges, not their transitive closure. -/
def NoBack {V : Type} (E : V → V → Prop) (h : V → Int) (a b : V) : Prop :=
  ¬ ((E a b ∨ E b a) ∧ h b = h a + 1)

def Extension {V : Type} (E : V → V → Prop) (h : V → Int) (l : List V) : Prop :=
  l.Pairwise (NoBack E h)

def UniformParity {V : Type} (h : V → Int) (l : List V) : Prop :=
  ∀ a b, a ∈ l → b ∈ l → h a % 2 = h b % 2

theorem no_back_same_parity {V : Type} (E : V → V → Prop) (h : V → Int)
    {a b : V} (hp : h a % 2 = h b % 2) : NoBack E h a b := by
  intro H
  have := H.2
  omega

theorem pairwise_of_all {V : Type} (R : V → V → Prop) (l : List V)
    (H : ∀ a b, a∈l → b∈l → R a b) : l.Pairwise R := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.pairwise_cons]
    exact ⟨fun b hb => H a b (by simp) (by simp [hb]),
      ih (fun b c hb hc => H b c (by simp [hb]) (by simp [hc]))⟩

/-- Any same-parity block has no internal backward tight edges. -/
theorem uniform_parity_extension {V : Type} (E : V → V → Prop) (h : V → Int)
    (l : List V) (H : UniformParity h l) : Extension E h l :=
  pairwise_of_all _ l (fun a b ha hb => no_back_same_parity E h (H a b ha hb))

/-- Reordering a single same-parity block, with arbitrary context on either
    side, preserves every tight-edge extension condition. -/
theorem permute_block {V : Type} (E : V → V → Prop) (h : V → Int)
    (a b c c' : List V) (hp : UniformParity h c) (hc : c'.Perm c) :
    Extension E h (a ++ c ++ b) ↔ Extension E h (a ++ c' ++ b) := by
  have H (l l' : List V) (Hpar : UniformParity h l) (Hperm : l'.Perm l) :
      Extension E h (a ++ l ++ b) → Extension E h (a ++ l' ++ b) := by
    intro Hext
    unfold Extension at *
    rw [List.pairwise_append, List.pairwise_append] at Hext ⊢
    refine ⟨⟨Hext.1.1,uniform_parity_extension E h l' ?_,?_⟩,Hext.2.1,?_⟩
    · intro x y hx hy
      exact Hpar x y (Hperm.mem_iff.mp hx) (Hperm.mem_iff.mp hy)
    · intro x hx y hy
      exact Hext.1.2.2 x hx y (Hperm.mem_iff.mp hy)
    · intro x hx y hy
      apply Hext.2.2 x _ y hy
      simp only [List.mem_append] at hx ⊢
      exact hx.elim Or.inl (fun hx => Or.inr (Hperm.mem_iff.mp hx))
  constructor
  · exact H c c' hp hc
  · exact H c' c (fun x y hx hy => hp x y (hc.mem_iff.mp hx) (hc.mem_iff.mp hy)) hc.symm

/-- Pointwise permutation of the ordered run lists. -/
inductive RunPerm {V : Type} : List (List V) → List (List V) → Prop
  | nil : RunPerm [] []
  | cons {c b : List V} {cs bs : List (List V)} :
      c.Perm b → RunPerm cs bs → RunPerm (c::cs) (b::bs)

theorem RunPerm.symm {V : Type} {bs cs : List (List V)} (H : RunPerm cs bs) : RunPerm bs cs := by
  induction H with
  | nil => exact .nil
  | cons h ht ih => exact .cons h.symm ih

theorem RunPerm.flatten_perm {V : Type} {bs cs : List (List V)} (H : RunPerm cs bs) :
    cs.flatten.Perm bs.flatten := by
  induction H with
  | nil => exact .refl _
  | cons h ht ih => simpa only [List.flatten_cons] using h.append ih

theorem RunPerm.parity {V : Type} (h : V → Int) {bs cs : List (List V)} (H : RunPerm cs bs)
    (hp : ∀ b, b∈bs → UniformParity h b) : ∀ c, c∈cs → UniformParity h c := by
  induction H with
  | nil => simp
  | @cons c b cs bs hp' ht ih =>
    intro d hd
    simp only [List.mem_cons] at hd
    rcases hd with hd|hd
    · subst d
      exact fun x y hx hy => hp b (by simp) x y (hp'.mem_iff.mp hx) (hp'.mem_iff.mp hy)
    · exact ih (fun b hb => hp b (by simp [hb])) d hd

theorem RunPerm.preserves {V : Type} (E : V → V → Prop) (h : V → Int)
    {bs cs : List (List V)} (H : RunPerm cs bs)
    (hp : ∀ b, b∈bs → UniformParity h b) :
    Extension E h bs.flatten → Extension E h cs.flatten := by
  induction H with
  | nil => exact id
  | @cons c b cs bs hp' ht ih =>
    intro H
    simp only [List.flatten_cons] at H ⊢
    have Htail := (List.pairwise_append.mp H).2.1
    have Htail' := ih (fun b hb => hp b (by simp [hb])) Htail
    have Hhead := uniform_parity_extension E h c
      (fun x y hx hy => hp b (by simp) x y (hp'.mem_iff.mp hx) (hp'.mem_iff.mp hy))
    apply List.pairwise_append.mpr
    exact ⟨Hhead,Htail',fun x hx y hy =>
      (List.pairwise_append.mp H).2.2 x (hp'.mem_iff.mp hx) y (ht.flatten_perm.mem_iff.mp hy)⟩

/-- All independent reorderings of all run sets are valid extensions.
    `RunPerm` requires equality of each run's multiset and order of the
    run sets, which is exactly the author's equivalence relation. -/
theorem permute_runs {V : Type} (E : V → V → Prop) (h : V → Int)
    (bs cs : List (List V)) (hp : ∀ b, b∈bs → UniformParity h b)
    (hc : RunPerm cs bs) :
    Extension E h bs.flatten ↔ Extension E h cs.flatten :=
  ⟨hc.preserves E h hp, hc.symm.preserves E h (hc.parity h hp)⟩

/-- Complement all nonroot heights. The root is fixed. -/
def flipHeight {V : Type} [DecidableEq V] (r : V) (h : V → Int) (a : V) : Int :=
  if a=r then 0 else -1-h a

theorem flip_heights {V : Type} [DecidableEq V] (E : V → V → Prop) (r : V) (h : V → Int)
    (H : Heights E r h) : Heights E r (flipHeight r h) := by
  refine ⟨by simp [flipHeight],?_,?_⟩
  · intro a b he
    by_cases ha : a=r <;> by_cases hb : b=r
    · simp [flipHeight,ha,hb,EdgeBound]
    · subst a
      have Hn := H.2.2 b (Or.inr he)
      simp [flipHeight,hb,EdgeBound]
      omega
    · subst b
      have Hn := H.2.2 a (Or.inl he)
      simp [flipHeight,ha,EdgeBound]
      omega
    · have Hn := H.2.1 a b he
      simp [flipHeight,ha,hb,EdgeBound] at *
      omega
  · intro a ha
    by_cases ha' : a=r
    · simp [flipHeight,ha']
    · have hn := H.2.2 a ha
      simp [flipHeight,ha']
      omega

theorem flip_involution {V : Type} [DecidableEq V] (r : V) (h : V → Int) (hr : h r=0) :
    flipHeight r (flipHeight r h)=h := by
  funext a
  by_cases ha : a=r
  · simp [flipHeight,ha,hr]
  · simp [flipHeight,ha]
    omega

theorem flip_parity {V : Type} [DecidableEq V] (r : V) (h : V → Int)
    (a : V) (ha : a≠r) : (flipHeight r h a)%2=1-h a%2 := by
  simp [flipHeight,ha]
  omega

theorem flip_no_back {V : Type} [DecidableEq V] (E : V → V → Prop) (r : V) (h : V → Int)
    (a b : V) (ha : a≠r) (hb : b≠r) :
    NoBack E (flipHeight r h) b a ↔ NoBack E h a b := by
  simp only [NoBack,flipHeight,ha,hb,ite_false]
  have hEq : -1-h a = -1-h b+1 ↔ h b=h a+1 := by omega
  rw [hEq,or_comm]

/-- Complement plus reversal is a genuine bijection on extensions, and
    the two moves are compatible with all nonroot edge constraints. -/
theorem flip_reverse_extension {V : Type} [DecidableEq V] (E : V → V → Prop) (r : V) (h : V → Int)
    (l : List V) (hr : ∀ a, a∈l → a≠r) :
    Extension E (flipHeight r h) l.reverse ↔ Extension E h l := by
  unfold Extension
  rw [List.pairwise_reverse]
  constructor <;> intro H
  · exact H.imp_of_mem (fun {a b} ha hb hh => (flip_no_back E r h a b (hr a ha) (hr b hb)).mp hh)
  · exact H.imp_of_mem (fun {a b} ha hb hh => (flip_no_back E r h a b (hr a ha) (hr b hb)).mpr hh)


/-- The order on the signed labels is the ordinary integer order, with all
    even heights assigned negative labels and odd heights positive ones. -/
def SignedLabels {V : Type} (h label : V → Int) (l : List V) : Prop :=
  ∀ a, a∈l → (h a%2=0 → label a<0) ∧ (h a%2=1 → 0<label a)

def KeyOrder {V : Type} (u label : V → Int) (a b : V) : Prop :=
  u a<=u b ∧ (u a=u b → label a<label b)

theorem key_trans {V : Type} (u label : V → Int) (a b c : V)
    (H : KeyOrder u label a b) (K : KeyOrder u label b c) : KeyOrder u label a c := by
  refine ⟨by have := H.1; have := K.1; omega,?_⟩
  intro he
  have hab : u a=u b := by have := H.1; have := K.1; omega
  have hbc : u b=u c := by have := H.1; have := K.1; omega
  have := H.2 hab
  have := K.2 hbc
  omega

theorem pairwise_orient {V : Type} (R : V → V → Prop) (l : List V)
    (H : l.Pairwise R) (a b : V) (ha : a∈l) (hb : b∈l) (hne : a≠b) : R a b ∨ R b a := by
  induction l with
  | nil => simp at ha
  | cons c l ih =>
    rw [List.pairwise_cons] at H
    simp only [List.mem_cons] at ha hb
    rcases ha with ha|ha
    · rcases hb with hb|hb
      · exact False.elim (hne (ha.trans hb.symm))
      · rw [ha]
        exact Or.inl (H.1 b hb)
    · rcases hb with hb|hb
      · rw [hb]
        exact Or.inr (H.1 a ha)
      · exact ih H.2 ha hb

/-- Given legal half residues, sorting by the lexicographic value/label
    key cannot put any actual oriented tight edge backwards. -/
theorem sorted_gives_extension {V : Type} (E : V → V → Prop) (r : V) (t : Int)
    (h u label : V → Int) (l : List V) (H : HalfResidues E r t h u)
    (Hl : SignedLabels h label l) (Hsort : l.Pairwise (KeyOrder u label)) :
    Extension E h l := by
  apply Hsort.imp_of_mem
  intro a b ha hb hk hn
  have hs := H.2.2.2 b a (hn.1.elim Or.inr Or.inl) hn.2
  have hp : h a%2=1-h b%2 := by have := hn.2; omega
  have hzero : h b%2=0 := by have := hk.1; omega
  have heq : u a=u b := by have := hk.1; omega
  have hlt := hk.2 heq
  have hna := (Hl a ha).2 (by omega)
  have hnb := (Hl b hb).1 hzero
  omega

/-- Conversely an extension sorted by the key satisfies all directed
    half-residue inequalities, with the original root constraints. -/
theorem extension_gives_constraints {V : Type} (E : V → V → Prop) (r : V) (t : Int)
    (h u label : V → Int) (l : List V) (H : Heights E r h)
    (hr : u r=0) (Hbounds : ∀ a, 0<=u a ∧ u a+h a%2<=t)
    (Hcover : ∀ a, a≠r → a∈l) (Hl : SignedLabels h label l)
    (Hext : Extension E h l) (Hsort : l.Pairwise (KeyOrder u label)) :
    HalfResidues E r t h u := by
  refine ⟨H,hr,Hbounds,?_⟩
  intro a b he hstep
  by_cases ha : a=r
  · subst a
    have hb := (Hbounds b).1
    rw [hr,H.1]
    omega
  by_cases hb : b=r
  · subst b
    have hn := H.2.2 a he
    rw [H.1] at hstep
    omega
  have hp : h b%2=1-h a%2 := by omega
  have hne : a≠b := by intro hh; subst b; omega
  have both : l.Pairwise (fun a b => NoBack E h a b ∧ KeyOrder u label a b) := by
    induction l with
    | nil => simp
    | cons c l ih =>
      unfold Extension at Hext
      rw [List.pairwise_cons] at Hext Hsort ⊢
      exact ⟨fun d hd => ⟨Hext.1 d hd,Hsort.1 d hd⟩,
        List.Pairwise.and Hext.2 Hsort.2⟩
  have ho := pairwise_orient _ l both a b (Hcover a ha) (Hcover b hb) hne
  rcases ho with ho|ho
  · have hu := ho.2.1
    by_cases hz : h a%2=0
    · omega
    · have hpos := (Hl a (Hcover a ha)).2 (by omega)
      have hneg := (Hl b (Hcover b hb)).1 (by omega)
      have hneq : u a≠u b := by
        intro hEq
        have := ho.2.2 hEq
        omega
      omega
  · exact False.elim (ho.1 ⟨he.elim Or.inr Or.inl,hstep⟩)

/-- If the sequence is sorted, the single last-position cap is equivalent
    to all parity-dependent upper bounds. The odd-at-t case cannot occur
    before a last even vertex with the same value. -/
theorem terminal_cap {V : Type} (h u label : V → Int) (t : Int)
    (xs : List V) (z : V) (Hl : SignedLabels h label (xs++[z]))
    (Hsort : (xs++[z]).Pairwise (KeyOrder u label)) :
    (∀ a, a∈xs++[z] → u a+h a%2<=t) ↔ u z+h z%2<=t := by
  constructor
  · intro H
    exact H z (by simp)
  · intro H a ha
    simp only [List.mem_append,List.mem_singleton] at ha
    rcases ha with ha|ha
    · have hs := (List.pairwise_append.mp Hsort).2.2 a ha z (by simp)
      have hu := hs.1
      by_cases he : u a=u z
      · have hk := hs.2 he
        by_cases hp : h a%2=1 ∧ h z%2=0
        · have hpos := (Hl a (by simp [ha])).2 hp.1
          have hneg := (Hl z (by simp)).1 hp.2
          omega
        · omega
      · omega
    · subst a
      exact H

/-- Strict key ties and adjacent descents have the same local meaning. -/
def descent {V : Type} (label : V → Int) (a b : V) : Int := if label b<label a then 1 else 0

theorem key_gap {V : Type} (u label : V → Int) (a b : V) (hne : label a≠label b) :
    KeyOrder u label a b ↔ u a+descent label a b<=u b := by
  unfold KeyOrder descent
  by_cases h : label b<label a <;> simp [h] <;> omega

/-- Adjacent relations suffice for a transitive key order. -/
def Adjacent {V : Type} (R : V → V → Prop) : List V → Prop
  | [] => True
  | [_] => True
  | a::b::xs => R a b ∧ Adjacent R (b::xs)

theorem adjacent_of_pairwise {V : Type} (R : V → V → Prop) (l : List V)
    (H : l.Pairwise R) : Adjacent R l := by
  induction l with
  | nil => trivial
  | cons a xs ih =>
    cases xs with
    | nil => trivial
    | cons b ys =>
      rw [Adjacent]
      exact ⟨(List.pairwise_cons.mp H).1 b (by simp),ih (List.pairwise_cons.mp H).2⟩

theorem pairwise_of_adjacent {V : Type} (R : V → V → Prop)
    (Htrans : ∀ a b c, R a b → R b c → R a c) (l : List V)
    (H : Adjacent R l) : l.Pairwise R := by
  induction l with
  | nil => simp
  | cons a xs ih =>
    cases xs with
    | nil => simp
    | cons b ys =>
      rw [Adjacent] at H
      have Htail := ih H.2
      rw [List.pairwise_cons]
      refine ⟨?_,Htail⟩
      intro c hc
      simp only [List.mem_cons] at hc
      rcases hc with hc|hc
      · subst c
        exact H.1
      · exact Htrans a b c H.1 ((List.pairwise_cons.mp Htail).1 c hc)

theorem adjacent_change {V : Type} (R S : V → V → Prop) (l : List V)
    (H : l.Pairwise (fun a b => R a b ↔ S a b)) : Adjacent R l ↔ Adjacent S l := by
  induction l with
  | nil => rfl
  | cons a xs ih =>
    cases xs with
    | nil => rfl
    | cons b ys =>
      rw [Adjacent,Adjacent, (List.pairwise_cons.mp H).1 b (by simp), ih (List.pairwise_cons.mp H).2]

theorem sorted_iff_adjacent_gaps {V : Type} (u label : V → Int) (l : List V)
    (H : l.Pairwise (fun a b => label a≠label b)) :
    l.Pairwise (KeyOrder u label) ↔ Adjacent (fun a b => u a+descent label a b<=u b) l := by
  have He := H.imp (fun {a b} H => key_gap u label a b H)
  rw [← adjacent_change _ _ l He]
  exact ⟨adjacent_of_pairwise _ l, pairwise_of_adjacent _ (key_trans u label) l⟩

end Polar78
