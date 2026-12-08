import Std

namespace ConvexCubeCritic

abbrev Bits (A : Type) := A → Prop

def zero {A : Type} : Bits A := fun _ => False
def one {A : Type} : Bits A := fun _ => True
def sub {A : Type} (x y : Bits A) : Prop := ∀ i, x i → y i
def singleton {A : Type} (a : A) : Bits A := fun i => i = a
def ins {A : Type} (a : A) (x : Bits A) : Bits A := fun i => i = a ∨ x i
def del {A : Type} (a : A) (x : Bits A) : Bits A := fun i => i ≠ a ∧ x i
def meet {A : Type} (x y : Bits A) : Bits A := fun i => x i ∧ y i
def maj {A : Type} (x y z : Bits A) : Bits A := fun i => (x i ∧ y i) ∨ (x i ∧ z i) ∨ (y i ∧ z i)
def face {A : Type} (lo hi x : Bits A) := sub lo x ∧ sub x hi

theorem ext {A : Type} {x y : Bits A} (h : ∀ i, x i ↔ y i) : x = y := by
  funext i; exact propext (h i)

theorem sub_trans {A : Type} {x y z : Bits A} (h : sub x y) (g : sub y z) : sub x z :=
  fun i hi => g i (h i hi)

theorem least_rank {A : Type} (rank : A → Nat) (Q : A → Prop) (h : ∃ x, Q x) :
    ∃ x, Q x ∧ ∀ y, Q y → rank x ≤ rank y := by
  have aux : ∀ n : Nat, (∃ x, Q x ∧ rank x = n) → ∃ x, Q x ∧ ∀ y, Q y → rank x ≤ rank y := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro hn
      by_cases hl : ∃ y, Q y ∧ rank y < n
      · obtain ⟨y, hy, hlt⟩ := hl
        exact ih (rank y) hlt ⟨y, hy, rfl⟩
      · obtain ⟨x, hx, hr⟩ := hn
        refine ⟨x, hx, ?_⟩
        intro y hy
        apply Classical.byContradiction; intro hlt
        exact hl ⟨y, hy, by omega⟩
  obtain ⟨x, hx⟩ := h
  exact aux (rank x) ⟨x, hx, rfl⟩

def FaceMedian {A : Type} (F : Bits A → Prop) (lo hi : Bits A) : Prop :=
  ∀ x y z, F x → F y → F z → face lo hi x → face lo hi y → face lo hi z → F (maj x y z)

def Punctured {A : Type} (F : Bits A → Prop) : Prop :=
  ∃ (a b c : A) (P : Bits A), a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ ¬ P a ∧ ¬ P b ∧ ¬ P c ∧
    F P ∧ F (ins a P) ∧ F (ins b P) ∧ F (ins c P) ∧ F (ins a (ins c P)) ∧
    F (ins b (ins c P)) ∧ F (ins a (ins b (ins c P))) ∧ ¬ F (ins a (ins b P))

-- A monotone one-coordinate last step is the only geodesic property used.
def DownStep {A : Type} (F : Bits A → Prop) :=
  ∀ x y, F x → F y → sub x y → x ≠ y → ∃ i, ¬ x i ∧ y i ∧ F (del i y)

def Missing {A : Type} (F : Bits A → Prop) (a : A) (X : Bits A) : Prop :=
  F X ∧ ¬ X a ∧ ¬ F (ins a X) ∧ ∃ C, F C ∧ sub (ins a X) C

-- A missing majority with a nonmedico singleton gives exactly a missing bounded addition.
theorem singleton_missing {A : Type} (F : Bits A → Prop) (a : A)
    (hm : ∀ x y, F x → F y → F (meet x y))
    (hbad : ∃ x y, F x ∧ F y ∧ ¬ F (maj (singleton a) x y)) :
    ∃ X, Missing F a X := by
  classical
  obtain ⟨x,y,hx,hy,hbad⟩ := hbad
  have hxy := hm x y hx hy
  have hdiff : (x a ∧ ¬ y a) ∨ (y a ∧ ¬ x a) := by
    apply Classical.byContradiction; intro h
    apply hbad
    have heq : maj (singleton a) x y = meet x y := by
      apply ext; intro i
      by_cases hi : i = a
      · subst i; simp [maj, singleton, meet]; grind
      · simp [maj, singleton, meet, hi]
    rw [heq]; exact hxy
  refine ⟨meet x y, hxy, ?_, ?_, ?_⟩
  · simp [meet]; grind
  · intro h
    apply hbad
    have heq : maj (singleton a) x y = ins a (meet x y) := by
      apply ext; intro i
      by_cases hi : i = a
      · subst i; simp [maj, singleton, meet, ins]; grind
      · simp [maj, singleton, meet, ins, hi]
    rw [heq]; exact h
  · rcases hdiff with h | h
    · refine ⟨x, hx, ?_⟩; intro i hi; simp [ins, meet] at hi; grind
    · refine ⟨y, hy, ?_⟩; intro i hi; simp [ins, meet] at hi; grind

-- Main minimal-face obstruction. All seven membership claims and the missing eighth
-- are conclusions, not assumptions. A rank strictly increasing under proper inclusion
-- is supplied by cardinality on a finite free-coordinate set.
theorem minimal_face {A : Type} (F : Bits A → Prop) (rank : Bits A → Nat)
    (hrank : ∀ x y, sub x y → x ≠ y → rank x < rank y)
    (hz : F zero) (hm : ∀ x y, F x → F y → F (meet x y))
    (hs : DownStep F)
    (hp : ∀ lo hi, lo ≠ zero ∨ hi ≠ one → FaceMedian F lo hi)
    (a : A) (ha : F (singleton a)) (hmiss : ∃ X, Missing F a X) : Punctured F := by
  classical
  obtain ⟨X,hX,hmin⟩ := least_rank rank (Missing F a) hmiss
  obtain ⟨hXF,hXa,hnot, C,hCF,hXC⟩ := hX
  have hXnz : X ≠ zero := by
    intro he; apply hnot
    have e : ins a X = singleton a := by rw [he]; apply ext; intro i; simp [ins, zero, singleton]
    rw [e]; exact ha
  have h0X : sub zero X := by intro i hi; exact False.elim hi
  obtain ⟨b,_,hXb,hPF⟩ := hs zero X hz hXF h0X (Ne.symm hXnz)
  let P := del b X
  have hPsub : sub P X := by intro i hi; exact hi.2
  have hPne : P ≠ X := by intro e; have hh : P b := e ▸ hXb; exact hh.1 rfl
  have hPa : ¬ P a := fun h => hXa h.2
  have hPC : sub (ins a P) C := by
    intro i hi; apply hXC i; exact hi.elim Or.inl (fun h => Or.inr h.2)
  have hPaF : F (ins a P) := by
    apply Classical.byContradiction; intro h
    have hMP : Missing F a P := ⟨hPF,hPa,h,⟨C,hCF,hPC⟩⟩
    have hlt := hrank P X hPsub hPne
    have hle := hmin P hMP
    omega
  have hmEq : maj (ins a P) X C = ins a X := by
    apply ext; intro i
    have h1 : P i → X i := hPsub i
    have h2 : (ins a X) i → C i := hXC i
    change ((i = a ∨ P i) ∧ X i) ∨ ((i = a ∨ P i) ∧ C i) ∨ (X i ∧ C i) ↔ i = a ∨ X i
    change i = a ∨ X i → C i at h2
    grind
  have hfa : face P C (ins a P) := ⟨fun i hi => Or.inr hi,hPC⟩
  have hfX : face P C X := ⟨hPsub,fun i hi => hXC i (Or.inr hi)⟩
  have hfC : face P C C := ⟨fun i hi => hPC i (Or.inr hi),fun _ h => h⟩
  have hwhole : P = zero ∧ C = one := by
    apply Classical.byContradiction; intro hh
    have hor : P ≠ zero ∨ C ≠ one := by grind
    have hh' := hp P C hor (ins a P) X C hPaF hXF hCF hfa hfX hfC
    rw [hmEq] at hh'; exact hnot hh'
  obtain ⟨hPzero,hCone⟩ := hwhole
  have hXsingle : X = singleton b := by
    apply ext; intro i
    constructor
    · intro hi
      apply Classical.byContradiction; intro hne
      have hh : P i := ⟨hne,hi⟩
      rw [hPzero] at hh; exact hh
    · intro hi; subst i; exact hXb
  have hab : a ≠ b := by intro h; exact hXa (h ▸ hXb)
  have hbF : F (singleton b) := hXsingle ▸ hXF
  have htop : F one := hCone ▸ hCF
  have habnot : ¬ F (ins a (singleton b)) := hXsingle ▸ hnot
  -- Every present superset of the missing two-coordinate set is the top.
  have hsup : ∀ Y, F Y → Y a → Y b → Y = one := by
    intro Y hY hYa hYb
    apply Classical.byContradiction; intro hne
    have hma := hp zero Y (Or.inr hne) (singleton a) (singleton b) Y ha hbF hY
    have fa : face zero Y (singleton a) := ⟨fun _ h => False.elim h,by intro i hi; change i = a at hi; subst i; exact hYa⟩
    have fb : face zero Y (singleton b) := ⟨fun _ h => False.elim h,by intro i hi; change i = b at hi; subst i; exact hYb⟩
    have fy : face zero Y Y := ⟨fun _ h => False.elim h,fun _ h => h⟩
    have ee : maj (singleton a) (singleton b) Y = ins a (singleton b) := by
      apply ext; intro i
      by_cases hia : i = a
      · subst i; simp [maj,singleton,ins,hYa]
      · by_cases hib : i = b
        · subst i; simp [maj,singleton,ins,hYb,Ne.symm hab]
        · simp [maj,singleton,ins,hia,hib]
    have hh := hma fa fb fy
    rw [ee] at hh; exact habnot hh
  have hsaNe : singleton a ≠ (one : Bits A) := by
    intro e; have h : singleton a b := e ▸ (show one b from True.intro)
    exact hab (show b = a from h).symm
  have hsbNe : singleton b ≠ (one : Bits A) := by
    intro e; have h : singleton b a := e ▸ (show one a from True.intro)
    exact hab h
  obtain ⟨i,hia,_,hOi⟩ := hs (singleton a) one ha htop (fun _ _ => True.intro) hsaNe
  have hib : i = b := by
    apply Classical.byContradiction; intro hne
    have hh := hsup (del i one) hOi ⟨fun e => hia (e.symm),True.intro⟩ ⟨Ne.symm hne,True.intro⟩
    have hh' : del i one i := by rw [hh]; trivial
    exact hh'.1 rfl
  have hUb : F (del b one) := hib ▸ hOi
  obtain ⟨j,hjb,_,hOj⟩ := hs (singleton b) one hbF htop (fun _ _ => True.intro) hsbNe
  have hja : j = a := by
    apply Classical.byContradiction; intro hne
    have hh := hsup (del j one) hOj ⟨Ne.symm hne,True.intro⟩ ⟨fun e => hjb (e.symm),True.intro⟩
    have hh' : del j one j := by rw [hh]; trivial
    exact hh'.1 rfl
  have hUa : F (del a one) := hja ▸ hOj
  let D := meet (del a one) (del b one)
  have hDF : F D := hm _ _ hUa hUb
  have hDne : D ≠ zero := by
    intro he
    apply habnot
    have ee : ins a (singleton b) = (one : Bits A) := by
      apply ext; intro k; constructor
      · intro _; trivial
      · intro _
        by_cases hka : k = a
        · exact Or.inl hka
        · by_cases hkb : k = b
          · exact Or.inr hkb
          · have hh : D k := ⟨⟨hka,True.intro⟩,⟨hkb,True.intro⟩⟩
            rw [he] at hh; exact False.elim hh
    rw [ee]; exact htop
  obtain ⟨c,_,hDc,hEF⟩ := hs zero D hz hDF (fun _ h => False.elim h) (Ne.symm hDne)
  let E := del c D
  have hca : c ≠ a := hDc.1.1
  have hcb : c ≠ b := hDc.2.1
  have hEa : ¬ E a := fun h => h.2.1.1 rfl
  have hEb : ¬ E b := fun h => h.2.2.1 rfl
  have hEc : ¬ E c := fun h => h.1 rfl
  have hUbne : del b (one : Bits A) ≠ one := by
    intro e; have hh : del b one b := by rw [e]; trivial
    exact hh.1 rfl
  have hUane : del a (one : Bits A) ≠ one := by
    intro e; have hh : del a one a := by rw [e]; trivial
    exact hh.1 rfl
  have hEaF : F (ins a E) := by
    have hmed := hp zero (del b one) (Or.inr hUbne) E (singleton a) (del b one) hEF ha hUb
    have fE : face zero (del b one) E := ⟨fun _ h => False.elim h,fun _ h => h.2.2⟩
    have fS : face zero (del b one) (singleton a) := ⟨fun _ h => False.elim h,by intro i hi; change i = a at hi; subst i; exact ⟨hab,True.intro⟩⟩
    have fU : face zero (del b one) (del b one) := ⟨fun _ h => False.elim h,fun _ h => h⟩
    have ee : maj E (singleton a) (del b one) = ins a E := by
      apply ext; intro i
      have hE : E i → i ≠ b := fun h => h.2.2.1
      simp [maj,singleton,del,one,ins]; grind
    have hh := hmed fE fS fU; rw [ee] at hh; exact hh
  have hEbF : F (ins b E) := by
    have hmed := hp zero (del a one) (Or.inr hUane) E (singleton b) (del a one) hEF hbF hUa
    have fE : face zero (del a one) E := ⟨fun _ h => False.elim h,fun _ h => h.2.1⟩
    have fS : face zero (del a one) (singleton b) := ⟨fun _ h => False.elim h,by intro i hi; change i = b at hi; subst i; exact ⟨Ne.symm hab,True.intro⟩⟩
    have fU : face zero (del a one) (del a one) := ⟨fun _ h => False.elim h,fun _ h => h⟩
    have ee : maj E (singleton b) (del a one) = ins b E := by
      apply ext; intro i
      have hE : E i → i ≠ a := fun h => h.2.1.1
      simp [maj,singleton,del,one,ins]; grind
    have hh := hmed fE fS fU; rw [ee] at hh; exact hh
  have eD : ins c E = D := by
    apply ext; intro i
    by_cases h : i = c
    · subst i; simp [ins,hDc]
    · simp [ins,E,del,h]
  have eUb : ins a (ins c E) = del b one := by
    rw [eD]; apply ext; intro i
    simp [ins,D,meet,del,one]; grind
  have eUa : ins b (ins c E) = del a one := by
    rw [eD]; apply ext; intro i
    simp [ins,D,meet,del,one]; grind
  have eU : ins a (ins b (ins c E)) = one := by
    rw [eUa]; apply ext; intro i
    simp [ins,del,one]; grind
  have hmissE : ¬ F (ins a (ins b E)) := by
    intro h
    have hY := hsup (ins a (ins b E)) h (Or.inl rfl) (Or.inr (Or.inl rfl))
    have hc : ins a (ins b E) c := hY ▸ (show one c from True.intro)
    rcases hc with hca' | hcb' | hEc'
    · exact hca hca'
    · exact hcb hcb'
    · exact hEc hEc'
  exact ⟨a,b,c,E,hab,Ne.symm hca,Ne.symm hcb,hEa,hEb,hEc,hEF,hEaF,hEbF,eD ▸ hDF,eUb ▸ hUb,eUa ▸ hUa,eU ▸ htop,hmissE⟩

-- On the displayed face there are exactly eight possible labels. The
-- seven present labels and the absent eighth are thus an exact obstruction.
theorem face_vertices {A : Type} (P : Bits A) (a b c : A) (x : Bits A)
    (h : face P (ins a (ins b (ins c P))) x) :
    x = P ∨ x = ins a P ∨ x = ins b P ∨ x = ins c P ∨
    x = ins a (ins b P) ∨ x = ins a (ins c P) ∨ x = ins b (ins c P) ∨
    x = ins a (ins b (ins c P)) := by
  classical
  obtain ⟨hl,hu⟩ := h
  have hu' : ∀ i, x i → i = a ∨ i = b ∨ i = c ∨ P i := hu
  by_cases ha : x a <;> by_cases hb : x b <;> by_cases hc : x c
  · right; right; right; right; right; right; right
    apply ext; intro i; simp [ins]; have h1 := hl i; have h2 := hu' i; grind
  · right; right; right; right; left
    apply ext; intro i; simp [ins]; have h1 := hl i; have h2 := hu' i; grind
  · right; right; right; right; right; left
    apply ext; intro i; simp [ins]; have h1 := hl i; have h2 := hu' i; grind
  · right; left
    apply ext; intro i; simp [ins]; have h1 := hl i; have h2 := hu' i; grind
  · right; right; right; right; right; right; left
    apply ext; intro i; simp [ins]; have h1 := hl i; have h2 := hu' i; grind
  · right; right; left
    apply ext; intro i; simp [ins]; have h1 := hl i; have h2 := hu' i; grind
  · right; right; right; left
    apply ext; intro i; simp [ins]; have h1 := hl i; have h2 := hu' i; grind
  · left
    apply ext; intro i; have h1 := hl i; have h2 := hu' i; grind

-- A finite list of all coordinates gives an actual strict inclusion rank.
noncomputable def card {A : Type} (L : List A) (x : Bits A) : Nat := by
  classical exact L.countP (fun i => decide (x i))

theorem card_mono {A : Type} (L : List A) {x y : Bits A} (h : sub x y) :
    card L x ≤ card L y := by
  classical
  induction L with
  | nil => simp [card]
  | cons i l ih =>
    simp [card, List.countP_cons] at *
    by_cases hx : x i <;> by_cases hy : y i <;> simp [hx,hy]
    all_goals first | omega | exact False.elim (hy (h i hx))

theorem card_strict {A : Type} (L : List A) (hL : ∀ i, i ∈ L) :
    ∀ x y, sub x y → x ≠ y → card L x < card L y := by
  classical
  intro x y h hn
  have hex : ∃ i, y i ∧ ¬ x i := by
    apply Classical.byContradiction; intro hneg
    apply hn; apply ext; intro i
    constructor
    · exact h i
    · intro hy
      apply Classical.byContradiction; intro hx
      exact hneg ⟨i,hy,hx⟩
  obtain ⟨i,hy,hx⟩ := hex
  have aux : ∀ l : List A, i ∈ l → card l x < card l y := by
    intro l
    induction l with
    | nil => simp
    | cons j l ih =>
      intro hj
      have hm := card_mono l h
      simp only [List.mem_cons] at hj
      rcases hj with he | ht
      · subst j; simp [card,hx,hy] at *; omega
      · have ht' := ih ht
        simp [card,List.countP_cons] at *
        by_cases hxj : x j <;> by_cases hyj : y j <;> simp [hxj,hyj]
        all_goals first | omega | exact False.elim (hyj (h j hxj))
  exact aux L (hL i)

theorem finite_minimal_face {A : Type} (F : Bits A → Prop) (L : List A) (hL : ∀ i, i ∈ L)
    (hz : F zero) (hm : ∀ x y, F x → F y → F (meet x y))
    (hs : DownStep F) (hp : ∀ lo hi, lo ≠ zero ∨ hi ≠ one → FaceMedian F lo hi)
    (a : A) (ha : F (singleton a))
    (hbad : ∃ x y, F x ∧ F y ∧ ¬ F (maj (singleton a) x y)) : Punctured F :=
  minimal_face F (card L) (card_strict L hL) hz hm hs hp a ha (singleton_missing F a hm hbad)

#print axioms face_vertices
#print axioms card_strict
#print axioms finite_minimal_face
#print axioms least_rank
#print axioms singleton_missing
#print axioms minimal_face
end ConvexCubeCritic
