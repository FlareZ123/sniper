import Std
namespace Height4Direct106

abbrev Mark := Int × Fin 4

def iabs (x : Int) : Int := max x (-x)
def dist (x : Int) (y : Fin 4) (m : Mark) : Int :=
  max (iabs (x - m.1)) (iabs ((y.val : Int) - (m.2.val : Int)))
def profile (S : List Mark) (x : Int) (y : Fin 4) : List Int :=
  S.map (dist x y)
def Collides (S : List Mark) (x : Int) : Prop :=
  ∃ y z : Fin 4, y ≠ z ∧ (profile S x y).Perm (profile S x z)
def GoodOn (S : List Mark) (lo hi : Int) : Prop :=
  ∀ x : Int, lo ≤ x → x ≤ hi → ¬ Collides S x

def LocallyGood (S : List Mark) (B : Int) : Prop := GoodOn S 0 B

def WindowBad (S : List Mark) (n : Nat) : Prop :=
  ∃ t : Fin n, Collides S (t.val : Int)

instance collisionDecidable (S : List Mark) (x : Int) : Decidable (Collides S x) :=
  inferInstanceAs (Decidable (∃ y z : Fin 4, y ≠ z ∧ (profile S x y).Perm (profile S x z)))
instance windowDecidable (S : List Mark) (n : Nat) : Decidable (WindowBad S n) :=
  inferInstanceAs (Decidable (∃ t : Fin n, Collides S (t.val : Int)))

-- Four tiny, exhaustive certificates for the possible defect-three blocks.
theorem triple013 : ∀ a b c : Fin 4, WindowBad [(0,a),(1,b),(3,c)] 4 := by decide
theorem triple023 : ∀ a b c : Fin 4, WindowBad [(0,a),(2,b),(3,c)] 4 := by decide
theorem triple113 : ∀ a b c : Fin 4, WindowBad [(1,a),(1,b),(3,c)] 4 := by decide
theorem triple123 : ∀ a b c : Fin 4, WindowBad [(1,a),(2,b),(3,c)] 4 := by decide

theorem gap2 : ∀ a b : Fin 4, Collides [(0,a),(2,b)] 1 := by decide
theorem gap0 : ∀ a b : Fin 4, a ≠ b → Collides [(0,a),(0,b)] 0 := by decide
theorem margin11 : ∀ a b : Fin 4, WindowBad [(1,a),(1,b)] 2 := by decide
theorem margin12 : ∀ a b : Fin 4, WindowBad [(1,a),(2,b)] 2 := by decide
theorem marginOne : ∀ a : Fin 4, Collides [(1,a)] 0 := by decide

theorem blind (x : Int) (y z : Fin 4) (m : Mark) (h : 3 ≤ iabs (x-m.1)) :
    dist x y m = dist x z m := by
  have hy := y.isLt
  have hz := z.isLt
  have hb := m.2.isLt
  unfold dist iabs at *
  omega

theorem centralBlind (x : Int) (m : Mark) (h : 2 ≤ iabs (x-m.1)) :
    dist x 1 m = dist x 2 m := by
  have hb := m.2.isLt
  unfold dist iabs at *
  omega

theorem coverage (S : List Mark) (lo hi x : Int) (hgood : GoodOn S lo hi)
    (hx : lo ≤ x) (hxb : x ≤ hi) : ∃ m ∈ S, iabs (x-m.1) ≤ 1 := by
  classical
  apply Classical.byContradiction
  intro hn
  apply hgood x hx hxb
  refine ⟨1,2,by decide, List.Perm.of_eq ?_⟩
  apply List.map_eq_map_iff.mpr
  intro m hm
  apply centralBlind
  have hnot : ¬ iabs (x-m.1) ≤ 1 := fun hc => hn ⟨m,hm,hc⟩
  omega

theorem blindProfile (S : List Mark) (x : Int) (y z : Fin 4)
    (h : ∀ m ∈ S, 3 ≤ iabs (x-m.1)) : profile S x y = profile S x z := by
  apply List.map_eq_map_iff.mpr
  intro m hm
  exact blind x y z m (h m hm)

theorem extendCollision (A S C : List Mark) (x : Int)
    (h : Collides S x) (hA : ∀ m ∈ A, 3 ≤ iabs (x-m.1))
    (hC : ∀ m ∈ C, 3 ≤ iabs (x-m.1)) : Collides (A ++ S ++ C) x := by
  obtain ⟨y,z,hyz,hp⟩ := h
  refine ⟨y,z,hyz,?_⟩
  simp only [profile, List.map_append]
  change (profile A x y ++ profile S x y ++ profile C x y).Perm
    (profile A x z ++ profile S x z ++ profile C x z)
  rw [blindProfile A x y z hA, blindProfile C x y z hC]
  exact ((hp.append_left _).append_right _)

def translate (t : Int) (m : Mark) : Mark := (m.1+t,m.2)

theorem translation (S : List Mark) (t x : Int) (y : Fin 4) :
    profile (S.map (translate t)) (x+t) y = profile S x y := by
  unfold profile
  rw [List.map_map]
  apply List.map_eq_map_iff.mpr
  intro m _
  simp only [Function.comp_apply, translate, dist, iabs]
  congr 1 <;> omega

theorem translateCollision (S : List Mark) (t x : Int) (h : Collides S x) :
    Collides (S.map (translate t)) (x+t) := by
  obtain ⟨y,z,hyz,hp⟩ := h
  refine ⟨y,z,hyz,?_⟩
  simpa only [translation] using hp


def Sorted (S : List Mark) : Prop := S.Pairwise (fun a b => a.1 ≤ b.1)
def InBounds (S : List Mark) (lo hi : Int) : Prop := ∀ m ∈ S, lo ≤ m.1 ∧ m.1 ≤ hi

def Spaced : List Mark → Prop
  | [] => True
  | [_] => True
  | u :: v :: rs => 0 ≤ v.1 - u.1 ∧ v.1 - u.1 ≤ 3 ∧ Spaced (v :: rs)

def defect : List Mark → Int
  | [] => 0
  | [_] => 0
  | u :: v :: rs => 3 - (v.1 - u.1) + defect (v :: rs)

theorem defectNonneg (S : List Mark) (hs : Spaced S) : 0 ≤ defect S := by
  cases S with
  | nil => simp [defect]
  | cons u S =>
    cases S with
    | nil => simp [defect]
    | cons v rs =>
      have h := defectNonneg (v::rs) hs.2.2
      have hd := hs.2.1
      simp only [defect]
      omega
termination_by S.length

theorem spacedHead (u : Mark) (S : List Mark) (hs : Spaced (u::S)) : ∀ m ∈ u::S, u.1 ≤ m.1 := by
  intro m hm
  cases S with
  | nil =>
    simp at hm
    rw [hm]
    omega
  | cons v rs =>
    rw [List.mem_cons] at hm
    rcases hm with he | hm
    · rw [he]
      omega
    · have h := spacedHead v rs hs.2.2 m hm
      have hd := hs.1
      omega
termination_by S.length

theorem spacedSorted (S : List Mark) (hs : Spaced S) : Sorted S := by
  cases S with
  | nil => simp [Sorted]
  | cons u S =>
    unfold Sorted
    apply List.pairwise_cons.mpr
    constructor
    · intro m hm
      exact spacedHead u S hs m (List.mem_cons_of_mem u hm)
    · cases S with
      | nil => simp
      | cons v rs => exact spacedSorted (v::rs) hs.2.2
termination_by S.length

theorem boundsSuffix (A S : List Mark) (lo hi : Int) (hb : InBounds (A++S) lo hi) : InBounds S lo hi := by
  intro m hm
  exact hb m (List.mem_append.mpr (Or.inr hm))

theorem sortedSuffix (A S : List Mark) (hs : Sorted (A++S)) : Sorted S :=
  (List.pairwise_append.mp hs).2.1

theorem gapBound (A C : List Mark) (u v : Mark) (lo hi : Int)
    (hs : Sorted (A ++ u::v::C)) (hb : InBounds (A ++ u::v::C) lo hi)
    (hg : GoodOn (A ++ u::v::C) lo hi) : 0 ≤ v.1-u.1 ∧ v.1-u.1 ≤ 3 := by
  have hsuf := sortedSuffix A (u::v::C) hs
  have huv := (List.pairwise_cons.mp hsuf).1 v (by simp)
  constructor
  · omega
  · apply Classical.byContradiction
    intro hlarge
    have hub := hb u (by simp)
    have hvb := hb v (by simp)
    have hc := coverage (A ++ u::v::C) lo hi (u.1+2) hg (by omega) (by omega)
    obtain ⟨m,hm,hd⟩ := hc
    unfold iabs at hd
    rw [List.mem_append] at hm
    rcases hm with hma | hms
    · have hmu := (List.pairwise_append.mp hs).2.2 m hma u (by simp)
      omega
    · rw [List.mem_cons] at hms
      rcases hms with he | hmrest
      · rw [he] at hd
        omega
      · rw [List.mem_cons] at hmrest
        rcases hmrest with he | hmc
        · rw [he] at hd
          omega
        · have hvm := (List.pairwise_cons.mp (List.pairwise_cons.mp hsuf).2).1 m hmc
          omega

theorem spacedFromGood (A S : List Mark) (lo hi : Int)
    (hs : Sorted (A++S)) (hb : InBounds (A++S) lo hi) (hg : GoodOn (A++S) lo hi) : Spaced S := by
  cases S with
  | nil => simp [Spaced]
  | cons u S =>
    cases S with
    | nil => simp [Spaced]
    | cons v C =>
      have h := gapBound A C u v lo hi hs hb hg
      refine ⟨h.1,h.2,?_⟩
      exact spacedFromGood (A++[u]) (v::C) lo hi
        (by simpa [List.append_assoc] using hs)
        (by simpa [List.append_assoc] using hb)
        (by simpa [List.append_assoc] using hg)
termination_by S.length

-- A separated left block does not affect local comparisons in the suffix.
theorem goodSuffix (A S : List Mark) (lo hi next : Int)
    (hg : GoodOn (A++S) lo hi) (hn : lo ≤ next)
    (hA : ∀ m ∈ A, m.1+3 ≤ next) : GoodOn S next hi := by
  intro x hx hxb hc
  apply hg x (by omega) hxb
  have h := extendCollision A S [] x hc (by
    intro m hm
    have := hA m hm
    unfold iabs
    omega) (by simp)
  simpa using h

-- A window inside a separated block produces a genuine collision in the full list.
theorem isolatedBlock (A S C : List Mark) (lo hi l r : Int)
    (hg : GoodOn (A++S++C) lo hi)
    (hl : lo ≤ l) (hr : r ≤ hi)
    (hA : ∀ m ∈ A, m.1+3 ≤ l) (hC : ∀ m ∈ C, r+3 ≤ m.1)
    (hb : ∃ x : Int, l ≤ x ∧ x ≤ r ∧ Collides S x) : False := by
  obtain ⟨x,hxl,hxr,hc⟩ := hb
  apply hg x (by omega) (by omega)
  exact extendCollision A S C x hc (by intro m hm; have := hA m hm; unfold iabs; omega)
    (by intro m hm; have := hC m hm; unfold iabs; omega)

theorem windowTranslate (S : List Mark) (t : Int) (n : Nat) (hw : WindowBad S n) :
    ∃ x : Int, t ≤ x ∧ x ≤ t+(n : Int)-1 ∧ Collides (S.map (translate t)) x := by
  obtain ⟨i,hi⟩ := hw
  refine ⟨(i.val : Int)+t,by omega,by omega,?_⟩
  exact translateCollision S t i.val hi

theorem firstDefectZero (u v : Mark) (C : List Mark) (hs : Spaced (u::v::C))
    (hd : defect (u::v::C) = 0) : v.1-u.1=3 ∧ defect (v::C)=0 := by
  have hnon := defectNonneg (v::C) hs.2.2
  have hgap := hs.2.1
  simp only [defect] at hd
  omega

theorem defectTelescopes (u : Mark) (S : List Mark) :
    defect (u::S) = 3*(S.length : Int) - ((u::S).getLast (by simp)).1 + u.1 := by
  cases S with
  | nil => simp [defect] <;> omega
  | cons v rs =>
    have h := defectTelescopes v rs
    simp only [defect, List.getLast_cons_cons, List.length_cons]
    omega
termination_by S.length

theorem zeroTailSeparated (u : Mark) (C : List Mark) (hs : Spaced (u::C))
    (hd : defect (u::C)=0) : ∀ m ∈ C, u.1+3 ≤ m.1 := by
  intro m hm
  cases C with
  | nil => simp at hm
  | cons v rs =>
    have h := firstDefectZero u v rs hs hd
    have hv := spacedHead v rs hs.2.2 m hm
    omega

theorem prefixPairZero (u v : Mark) (C : List Mark) (lo hi : Int)
    (hgood : GoodOn (u::v::C) lo hi) (hb : InBounds (u::v::C) lo hi)
    (hn : (u::v::C).Nodup) (hgap : v.1=u.1)
    (hC : ∀ m ∈ C, u.1+3 ≤ m.1) : False := by
  rcases u with ⟨x,a⟩
  rcases v with ⟨z,b⟩
  change z=x at hgap
  subst z
  have hab : a ≠ b := by
    intro he
    subst b
    exact (List.nodup_cons.mp hn).1 (by simp)
  have hc := translateCollision [(0,a),(0,b)] x 0 (gap0 a b hab)
  have hc' : Collides [(x,a),(x,b)] x := by simpa [translate] using hc
  have hx := hb (x,a) (by simp)
  exact isolatedBlock [] [(x,a),(x,b)] C lo hi x x (by simpa using hgood)
    hx.1 hx.2 (by simp) hC ⟨x,by omega,by omega,hc'⟩

theorem prefixPairTwo (u v : Mark) (C : List Mark) (lo hi : Int)
    (hgood : GoodOn (u::v::C) lo hi) (hb : InBounds (u::v::C) lo hi)
    (hgap : v.1=u.1+2) (hC : ∀ m ∈ C, u.1+4 ≤ m.1) : False := by
  rcases u with ⟨x,a⟩
  rcases v with ⟨z,b⟩
  change z=x+2 at hgap
  subst z
  have hc := translateCollision [(0,a),(2,b)] x 1 (gap2 a b)
  have hc' : Collides [(x,a),(x+2,b)] (x+1) := by simpa [translate, Int.add_comm] using hc
  have hx := hb (x,a) (by simp)
  have hz := hb (x+2,b) (by simp)
  exact isolatedBlock [] [(x,a),(x+2,b)] C lo hi (x+1) (x+1) (by simpa using hgood)
    (by omega) (by omega) (by simp) (by intro m hm; have := hC m hm; omega) ⟨x+1,by omega,by omega,hc'⟩

theorem prefixTriple (u v w : Mark) (C : List Mark) (lo hi : Int)
    (hgood : GoodOn (u::v::w::C) lo hi) (hb : InBounds (u::v::w::C) lo hi)
    (hgap : (v.1=u.1+1 ∨ v.1=u.1+2)) (hspan : w.1=u.1+3)
    (hC : ∀ m ∈ C, w.1+3 ≤ m.1) : False := by
  rcases u with ⟨x,a⟩
  rcases v with ⟨z,b⟩
  rcases w with ⟨t,c⟩
  change t=x+3 at hspan
  subst t
  have hx := hb (x,a) (by simp)
  have ht := hb (x+3,c) (by simp)
  have hbad : ∃ X : Int, x ≤ X ∧ X ≤ x+3 ∧ Collides [(x,a),(z,b),(x+3,c)] X := by
    change z=x+1 ∨ z=x+2 at hgap
    rcases hgap with h | h <;> subst z
    · have h := windowTranslate [(0,a),(1,b),(3,c)] x 4 (triple013 a b c)
      obtain ⟨X,hlo,hhi,hc⟩ := h
      exact ⟨X,hlo,by omega,by simpa [translate, Int.add_comm] using hc⟩
    · have h := windowTranslate [(0,a),(2,b),(3,c)] x 4 (triple023 a b c)
      obtain ⟨X,hlo,hhi,hc⟩ := h
      exact ⟨X,hlo,by omega,by simpa [translate, Int.add_comm] using hc⟩
  exact isolatedBlock [] [(x,a),(z,b),(x+3,c)] C lo hi x (x+3) (by simpa using hgood)
    hx.1 ht.2 (by simp) hC hbad

-- All interior defect budgets <=3 have even parity: separated blocks cost 0 or 2.
-- The proof scans blocks, not strip lengths or transfer states.
theorem smallDefectEven (S : List Mark) (lo hi : Int)
    (hg : GoodOn S lo hi) (hb : InBounds S lo hi) (hn : S.Nodup)
    (hs : Spaced S) (hd : defect S ≤ 3) : defect S % 2 = 0 := by
  cases S with
  | nil => simp [defect]
  | cons u S =>
    cases S with
    | nil => simp [defect]
    | cons v C =>
      have hgap := hs.1
      have hgap' := hs.2.1
      have htail := hs.2.2
      have hnon := defectNonneg (v::C) htail
      have heq : defect (u::v::C) = 3-(v.1-u.1)+defect (v::C) := by rfl
      by_cases h3 : v.1-u.1=3
      · have hv := hb v (by simp)
        have hg' := goodSuffix [u] (v::C) lo hi v.1 (by simpa using hg) hv.1 (by
          intro m hm; simp at hm; subst m; omega)
        have hb' : InBounds (v::C) v.1 hi := by
          intro m hm
          exact ⟨spacedHead v C htail m hm,(hb m (by simp [hm])).2⟩
        have hr := smallDefectEven (v::C) v.1 hi hg' hb' (List.nodup_cons.mp hn).2 htail (by omega)
        omega
      by_cases h0 : v.1-u.1=0
      · have hz : defect (v::C)=0 := by omega
        have hsep := zeroTailSeparated v C htail hz
        exfalso
        exact prefixPairZero u v C lo hi hg hb hn (by omega) (by intro m hm; have := hsep m hm; omega)
      by_cases h1 : v.1-u.1=1
      · cases C with
        | nil => simp [defect] <;> omega
        | cons w rs =>
          have hwgap := htail.1
          have hwgap' := htail.2.1
          have hspace := htail.2.2
          have hwnon := defectNonneg (w::rs) hspace
          have hteq : defect (v::w::rs) = 3-(w.1-v.1)+defect (w::rs) := by rfl
          by_cases hsep : w.1-v.1=3
          · have hw := hb w (by simp)
            have hg' := goodSuffix [u,v] (w::rs) lo hi w.1 (by simpa using hg) hw.1 (by
              intro m hm; simp at hm; rcases hm with he | he <;> subst m <;> omega)
            have hb' : InBounds (w::rs) w.1 hi := by
              intro m hm
              exact ⟨spacedHead w rs hspace m hm,(hb m (by simp [hm])).2⟩
            have hnd := (List.nodup_cons.mp (List.nodup_cons.mp hn).2).2
            have hr := smallDefectEven (w::rs) w.1 hi hg' hb' hnd hspace (by omega)
            omega
          · have hw2 : w.1-v.1=2 := by omega
            have hz : defect (w::rs)=0 := by omega
            exfalso
            exact prefixTriple u v w rs lo hi hg hb (Or.inl (by omega)) (by omega)
              (zeroTailSeparated w rs hspace hz)
      · have h2 : v.1-u.1=2 := by omega
        cases C with
        | nil =>
          exfalso
          exact prefixPairTwo u v [] lo hi hg hb (by omega) (by simp)
        | cons w rs =>
          have hwgap := htail.1
          have hwgap' := htail.2.1
          have hspace := htail.2.2
          have hwnon := defectNonneg (w::rs) hspace
          have hteq : defect (v::w::rs) = 3-(w.1-v.1)+defect (w::rs) := by rfl
          by_cases hsep : 2 ≤ w.1-v.1
          · exfalso
            exact prefixPairTwo u v (w::rs) lo hi hg hb (by omega) (by
              intro m hm; have := spacedHead w rs hspace m hm; omega)
          · have hw1 : w.1-v.1=1 := by omega
            have hz : defect (w::rs)=0 := by omega
            exfalso
            exact prefixTriple u v w rs lo hi hg hb (Or.inr (by omega)) (by omega)
              (zeroTailSeparated w rs hspace hz)
termination_by S.length

theorem leftMarginBound (u : Mark) (S : List Mark) (lo hi : Int)
    (hg : GoodOn (u::S) lo hi) (hb : InBounds (u::S) lo hi)
    (hs : Spaced (u::S)) : lo ≤ u.1 ∧ u.1 ≤ lo+1 := by
  have hu := hb u (by simp)
  obtain ⟨m,hm,hd⟩ := coverage (u::S) lo hi lo hg (by omega) (by omega)
  have hmu := spacedHead u S hs m hm
  unfold iabs at hd
  omega

theorem leftSecondBound (u v : Mark) (C : List Mark) (lo hi : Int)
    (hg : GoodOn (u::v::C) lo hi) (hb : InBounds (u::v::C) lo hi)
    (hs : Spaced (u::v::C)) (hu : u.1=lo+1) : v.1 ≤ lo+2 := by
  apply Classical.byContradiction
  intro hneg
  have hsep : ∀ m ∈ v::C, lo+3 ≤ m.1 := by
    intro m hm
    have := spacedHead v C hs.2.2 m hm
    omega
  have hbad : Collides [u] lo := by
    rcases u with ⟨x,a⟩
    change x=lo+1 at hu
    subst x
    have h := translateCollision [(1,a)] lo 0 (marginOne a)
    simpa [translate, Int.add_comm] using h
  have hub := hb u (by simp)
  exact isolatedBlock [] [u] (v::C) lo hi lo lo (by simpa using hg)
    (by omega) (by omega) (by simp) hsep ⟨lo,by omega,by omega,hbad⟩

theorem leftThirdBound (u v w : Mark) (C : List Mark) (lo hi : Int)
    (hg : GoodOn (u::v::w::C) lo hi) (hb : InBounds (u::v::w::C) lo hi)
    (hs : Spaced (u::v::w::C)) (hu : u.1=lo+1) : w.1 ≤ lo+3 := by
  have hv := leftSecondBound u v (w::C) lo hi hg hb hs hu
  have hgap := hs.1
  apply Classical.byContradiction
  intro hneg
  have hsep : ∀ m ∈ w::C, lo+1+3 ≤ m.1 := by
    intro m hm
    have := spacedHead w C hs.2.2.2.2 m hm
    omega
  have hbad : ∃ X : Int, lo ≤ X ∧ X ≤ lo+1 ∧ Collides [u,v] X := by
    rcases u with ⟨x,a⟩
    rcases v with ⟨z,b⟩
    change x=lo+1 at hu
    subst x
    have hv' : z=lo+1 ∨ z=lo+2 := by simp at hgap hv; omega
    rcases hv' with h | h <;> subst z
    · obtain ⟨X,hlo,hhi,hc⟩ := windowTranslate [(1,a),(1,b)] lo 2 (margin11 a b)
      exact ⟨X,hlo,by omega,by simpa [translate, Int.add_comm] using hc⟩
    · obtain ⟨X,hlo,hhi,hc⟩ := windowTranslate [(1,a),(2,b)] lo 2 (margin12 a b)
      exact ⟨X,hlo,by omega,by simpa [translate, Int.add_comm] using hc⟩
  have hub := hb u (by simp)
  exact isolatedBlock [] [u,v] (w::C) lo hi lo (lo+1) (by simpa using hg)
    (by omega) (by omega) (by simp) hsep hbad

-- A positive first margin necessarily costs at least five RAW gap defects.
theorem positiveLeftLarge (u v w : Mark) (C : List Mark) (lo hi : Int)
    (hg : GoodOn (u::v::w::C) lo hi) (hb : InBounds (u::v::w::C) lo hi)
    (hs : Spaced (u::v::w::C)) (hu : u.1=lo+1) : 5 ≤ defect (u::v::w::C) := by
  have hv := leftSecondBound u v (w::C) lo hi hg hb hs hu
  have hw := leftThirdBound u v w C lo hi hg hb hs hu
  have hgap := hs.1
  have hgap2 := hs.2.2.1
  have hsuf := hs.2.2.2.2
  have hnon := defectNonneg (w::C) hsuf
  have heq : defect (u::v::w::C) = 6-(w.1-u.1)+defect (w::C) := by
    simp only [defect]; omega
  apply Classical.byContradiction
  intro hneg
  have hweq : w.1=lo+3 := by omega
  have hz : defect (w::C)=0 := by omega
  have hsep := zeroTailSeparated w C hsuf hz
  have hbad : ∃ X : Int, lo ≤ X ∧ X ≤ lo+3 ∧ Collides [u,v,w] X := by
    rcases u with ⟨x,a⟩
    rcases v with ⟨z,b⟩
    rcases w with ⟨t,c⟩
    change x=lo+1 at hu
    change t=lo+3 at hweq
    subst x; subst t
    have hv' : z=lo+1 ∨ z=lo+2 := by simp at hgap hv; omega
    rcases hv' with h | h <;> subst z
    · obtain ⟨X,hlo,hhi,hc⟩ := windowTranslate [(1,a),(1,b),(3,c)] lo 4 (triple113 a b c)
      exact ⟨X,hlo,by omega,by simpa [translate, Int.add_comm] using hc⟩
    · obtain ⟨X,hlo,hhi,hc⟩ := windowTranslate [(1,a),(2,b),(3,c)] lo 4 (triple123 a b c)
      exact ⟨X,hlo,by omega,by simpa [translate, Int.add_comm] using hc⟩
  have hwb := hb w (by simp)
  exact isolatedBlock [] [u,v,w] C lo hi lo (lo+3) (by simpa using hg)
    (by omega) (by omega) (by simp) (by intro m hm; have := hsep m hm; omega) hbad

theorem smallDefectSeparated (S : List Mark) (hs : Spaced S) (hd : defect S≤1) :
    S.Pairwise (fun a b => a.1+2 ≤ b.1) := by
  cases S with
  | nil => simp
  | cons u S =>
    cases S with
    | nil => simp
    | cons v C =>
      have hgap := hs.2.1
      have hnon := defectNonneg (v::C) hs.2.2
      have heq : defect (u::v::C) = 3-(v.1-u.1)+defect (v::C) := by rfl
      apply List.pairwise_cons.mpr
      constructor
      · intro m hm
        have := spacedHead v C hs.2.2 m hm
        omega
      · exact smallDefectSeparated (v::C) hs.2.2 (by omega)
termination_by S.length

def reflectMark (B : Int) (m : Mark) : Mark := (B-m.1,m.2)
def reflected (S : List Mark) (B : Int) : List Mark := S.reverse.map (reflectMark B)

theorem profileReflectMap (S : List Mark) (B x : Int) (y : Fin 4) :
    profile (S.map (reflectMark B)) (B-x) y = profile S x y := by
  unfold profile
  rw [List.map_map]
  apply List.map_eq_map_iff.mpr
  intro m _
  simp only [Function.comp_apply, reflectMark, dist, iabs]
  omega

theorem profileReflect (S : List Mark) (B x : Int) (y : Fin 4) :
    profile (reflected S B) (B-x) y = (profile S x y).reverse := by
  unfold reflected
  rw [profileReflectMap]
  simp [profile, List.map_reverse]

theorem reflectedGood (S : List Mark) (B : Int) (hg : LocallyGood S B) :
    LocallyGood (reflected S B) B := by
  intro x hx hxb hc
  obtain ⟨y,z,hyz,hp⟩ := hc
  have hy : profile (reflected S B) x y = (profile S (B-x) y).reverse := by
    have := profileReflect S B (B-x) y
    have he : B-(B-x)=x := by omega
    simpa [he] using this
  have hz : profile (reflected S B) x z = (profile S (B-x) z).reverse := by
    have := profileReflect S B (B-x) z
    have he : B-(B-x)=x := by omega
    simpa [he] using this
  rw [hy,hz] at hp
  apply hg (B-x) (by omega) (by omega)
  exact ⟨y,z,hyz, (List.reverse_perm (profile S (B-x) y)).symm.trans
    (hp.trans (List.reverse_perm (profile S (B-x) z)))⟩

theorem reflectedBounds (S : List Mark) (B : Int) (hb : InBounds S 0 B) : InBounds (reflected S B) 0 B := by
  intro m hm
  unfold reflected at hm
  obtain ⟨u,hu,he⟩ := List.mem_map.mp hm
  have h := hb u (List.mem_reverse.mp hu)
  rw [←he]
  simp only [reflectMark]
  omega

theorem reflectedSorted (S : List Mark) (B : Int) (hs : Sorted S) : Sorted (reflected S B) := by
  unfold Sorted reflected
  rw [List.pairwise_map, List.pairwise_reverse]
  unfold Sorted at hs
  apply hs.imp
  intro a b hab
  simp only [reflectMark]
  omega

theorem reflectedLength (S : List Mark) (B : Int) : (reflected S B).length = S.length := by simp [reflected]

theorem reflectedHead (S : List Mark) (B : Int) (h : S ≠ []) :
    (reflected S B).head (by intro hn; have := reflectedLength S B; rw [hn] at this; simp at this; exact h (List.length_eq_zero_iff.mp this.symm)) = reflectMark B (S.getLast h) := by
  unfold reflected
  rw [List.head_map, List.head_reverse]

theorem reflectedLast (S : List Mark) (B : Int) (h : S ≠ []) :
    (reflected S B).getLast (by intro hn; have := reflectedLength S B; rw [hn] at this; simp at this; exact h (List.length_eq_zero_iff.mp this.symm)) = reflectMark B (S.head h) := by
  unfold reflected
  rw [List.getLast_map, List.getLast_reverse]

theorem defectSpan (S : List Mark) (h : S ≠ []) :
    defect S = 3*((S.length : Int)-1) - (S.getLast h).1 + (S.head h).1 := by
  cases S with
  | nil => contradiction
  | cons u S =>
    have he := defectTelescopes u S
    simp only [List.length_cons, List.head_cons]
    omega

theorem defectReflect (S : List Mark) (B : Int) (h : S ≠ []) : defect (reflected S B) = defect S := by
  have hr : reflected S B ≠ [] := by
    intro hn
    have he := reflectedLength S B
    rw [hn] at he
    simp at he
    exact h (List.length_eq_zero_iff.mp he.symm)
  rw [defectSpan (reflected S B) hr, defectSpan S h, reflectedLength, reflectedHead S B h, reflectedLast S B h]
  simp only [reflectMark]
  omega

theorem rightMarginBound (S : List Mark) (B : Int) (hn : S ≠ [])
    (hg : LocallyGood S B) (hb : InBounds S 0 B) (hs : Sorted S) :
    0 ≤ B-(S.getLast hn).1 ∧ B-(S.getLast hn).1 ≤ 1 := by
  have hrg := reflectedGood S B hg
  have hrb := reflectedBounds S B hb
  have hrs := reflectedSorted S B hs
  have hrsp : Spaced (reflected S B) := spacedFromGood [] (reflected S B) 0 B hrs hrb hrg
  have hhead := reflectedHead S B hn
  cases he : reflected S B with
  | nil =>
    have h := reflectedLength S B
    rw [he] at h
    simp at h
    exact False.elim (hn (List.length_eq_zero_iff.mp h.symm))
  | cons u C =>
    rw [he] at hrg hrb hrsp
    have hm := leftMarginBound u C 0 B hrg hrb hrsp
    have hu : u = reflectMark B (S.getLast hn) := by
      simpa [he] using hhead
    rw [hu] at hm
    exact hm

-- Same positive-margin cost at the right boundary, by a literal isometry.
theorem positiveRightLarge (S : List Mark) (B : Int) (hlen : 3≤S.length)
    (hg : LocallyGood S B) (hb : InBounds S 0 B) (hs : Sorted S)
    (hn : S ≠ []) (hmargin : (S.getLast hn).1 = B-1) : 5 ≤ defect S := by
  have hrg := reflectedGood S B hg
  have hrb := reflectedBounds S B hb
  have hrs := reflectedSorted S B hs
  have hrsp : Spaced (reflected S B) := spacedFromGood [] (reflected S B) 0 B hrs hrb hrg
  have hhead := reflectedHead S B hn
  have hrlen := reflectedLength S B
  have hdef := defectReflect S B hn
  cases he : reflected S B with
  | nil => simp [he] at hrlen; omega
  | cons u C =>
    cases C with
    | nil => simp [he] at hrlen; omega
    | cons v C =>
      cases C with
      | nil => simp [he] at hrlen; omega
      | cons w rs =>
        rw [he] at hrg hrb hrsp hdef
        have hu : u.1=1 := by
          have h : u = reflectMark B (S.getLast hn) := by simpa [he] using hhead
          rw [h]; simp only [reflectMark]; omega
        have h := positiveLeftLarge u v w rs 0 B hrg hrb hrsp (by omega)
        omega

theorem marginOneRight : ∀ a : Fin 4, Collides [(0,a)] 1 := by decide

theorem rightSuffixCost (A S : List Mark) (B : Int) (hlen : 2≤S.length)
    (hg : LocallyGood (A++S) B) (hb : InBounds (A++S) 0 B) (hord : Sorted (A++S))
    (hsp : Spaced S) (hn : S≠[]) (hmarg : (S.getLast hn).1=B-1) : 2≤defect S := by
  apply Classical.byContradiction
  intro hneg
  have hpair := smallDefectSeparated S hsp (by omega)
  let last := S.getLast hn
  let rest := S.dropLast
  have he : rest ++ [last] = S := List.dropLast_concat_getLast hn
  have hslen : 1≤rest.length := by
    have h := congrArg List.length he
    simp at h
    omega
  have hsep : ∀ m ∈ rest, m.1+2≤last.1 := by
    rw [←he] at hpair
    intro m hm
    exact (List.pairwise_append.mp hpair).2.2 m hm last (by simp)
  have hsepA : ∀ m ∈ A, m.1+2≤last.1 := by
    intro m hm
    have hrest : rest ≠ [] := by intro h; rw [h] at hslen; simp at hslen
    let r := rest.head hrest
    have hr : r ∈ rest := List.head_mem hrest
    have hrS : r∈S := by rw [←he]; exact List.mem_append.mpr (Or.inl hr)
    have hmr := (List.pairwise_append.mp hord).2.2 m hm r hrS
    have hrl := hsep r hr
    omega
  have hbad : Collides [last] B := by
    have hl : last.1=B-1 := hmarg
    rcases heL : last with ⟨x,a⟩
    rw [heL] at hl
    change x=B-1 at hl
    subst x
    have h := translateCollision [(0,a)] (B-1) 1 (marginOneRight a)
    have he' : 1+(B-1)=B := by omega
    simpa [translate,he'] using h
  have hB : 0≤B := by
    have hm := hb last (by rw [List.mem_append]; exact Or.inr (List.getLast_mem hn))
    omega
  apply hg B hB (by omega)
  have hfull := extendCollision (A++rest) [last] [] B hbad (by
    intro m hm
    rw [List.mem_append] at hm
    unfold iabs
    change last.1=B-1 at hmarg
    rcases hm with hm | hm
    · have := hsepA m hm; omega
    · have := hsep m hm; omega) (by simp)
  simpa [List.append_assoc, he] using hfull

def effectiveDefect (S : List Mark) (B : Int) : Int := 3*((S.length : Int)-1)-B

theorem capacity (S : List Mark) (B : Int) (hB : 8≤B) (hg : LocallyGood S B)
    (hb : InBounds S 0 B) (ho : Sorted S) : 0 ≤ effectiveDefect S B := by
  have hs : Spaced S := spacedFromGood [] S 0 B ho hb hg
  cases S with
  | nil =>
    obtain ⟨m,hm,_⟩ := coverage [] 0 B 0 hg (by omega) (by omega)
    simp at hm
  | cons u C =>
    have hl := leftMarginBound u C 0 B hg hb hs
    have hr := rightMarginBound (u::C) B (by simp) hg hb ho
    have he : defect (u::C) = effectiveDefect (u::C) B + u.1 + (B-((u::C).getLast (by simp)).1) := by
      have h := defectSpan (u::C) (by simp)
      simp only [effectiveDefect,List.head_cons] at *
      omega
    cases C with
    | nil =>
      simp at hr
      omega
    | cons v rs =>
      have hn := defectNonneg (u::v::rs) hs
      by_cases hl0 : u.1=0
      · by_cases hr0 : ((u::v::rs).getLast (by simp)).1=B
        · omega
        · have hm : ((u::v::rs).getLast (by simp)).1=B-1 := by omega
          have hc := rightSuffixCost [] (u::v::rs) B (by simp) hg hb ho hs (by simp) hm
          omega
      · have hm : u.1=1 := by omega
        have hv := leftSecondBound u v rs 0 B hg hb hs (by omega)
        have hnon := defectNonneg (v::rs) hs.2.2
        have heq : defect (u::v::rs)=3-(v.1-u.1)+defect (v::rs) := by rfl
        omega

-- The all-size exceptional residue is forced by small effective defects.
theorem lowEffectiveDefect (S : List Mark) (B : Int) (hB : 8≤B) (hg : LocallyGood S B)
    (hb : InBounds S 0 B) (ho : Sorted S) (hn : S.Nodup)
    (hd : effectiveDefect S B≤3) :
    defect S = effectiveDefect S B ∧ effectiveDefect S B % 2 = 0 := by
  have hc := capacity S B hB hg hb ho
  have hlen : 4≤S.length := by unfold effectiveDefect at hc; omega
  have hs : Spaced S := spacedFromGood [] S 0 B ho hb hg
  cases S with
  | nil => simp at hlen
  | cons u C =>
    cases C with
    | nil => simp at hlen
    | cons v C =>
      cases C with
      | nil => simp at hlen
      | cons w C =>
        cases C with
        | nil => simp at hlen
        | cons z rs =>
          let S := u::v::w::z::rs
          have hl := leftMarginBound u (v::w::z::rs) 0 B hg hb hs
          have hr := rightMarginBound S B (by simp [S]) hg hb ho
          have he : defect S = effectiveDefect S B + u.1 + (B-(S.getLast (by simp [S])).1) := by
            have h := defectSpan S (by simp [S])
            simp only [effectiveDefect, S, List.head_cons] at *
            omega
          have hmargin : u.1=0 ∧ (S.getLast (by simp [S])).1=B := by
            by_cases hleft : u.1=0
            · by_cases hright : (S.getLast (by simp [S])).1=B
              · exact ⟨hleft,hright⟩
              · have hm : (S.getLast (by simp [S])).1=B-1 := by omega
                have hp := positiveRightLarge S B (by simp [S]) hg hb ho (by simp [S]) hm
                change effectiveDefect S B≤3 at hd
                omega
            · have hm : u.1=1 := by omega
              by_cases hright : (S.getLast (by simp [S])).1=B
              · have hp := positiveLeftLarge u v w (z::rs) 0 B hg hb hs (by omega)
                change 5≤defect S at hp
                change effectiveDefect S B≤3 at hd
                omega
              · have hw := leftThirdBound u v w (z::rs) 0 B hg hb hs (by omega)
                have hmr : ((w::z::rs).getLast (by simp)).1=B-1 := by
                  have hm' : (S.getLast (by simp [S])).1=B-1 := by omega
                  simpa [S, List.getLast_cons_cons] using hm'
                have hp := rightSuffixCost [u,v] (w::z::rs) B (by simp) hg hb ho hs.2.2.2.2 (by simp) hmr
                have hsum : defect S = 6-(w.1-u.1)+defect (w::z::rs) := by simp only [S, defect]; omega
                change effectiveDefect S B≤3 at hd
                omega
          have heq : defect S = effectiveDefect S B := by omega
          change effectiveDefect S B≤3 at hd
          have hp := smallDefectEven S 0 B hg hb hn hs (by omega)
          exact ⟨heq, by change effectiveDefect S B % 2 = 0; rw [←heq]; exact hp⟩

theorem zeroDefectIndex (u : Mark) (C : List Mark) (hs : Spaced (u::C))
    (hd : defect (u::C)=0) (i : Nat) (hi : i < (u::C).length) :
    ((u::C)[i]).1 = u.1+3*(i : Int) := by
  cases i with
  | zero => simp
  | succ j =>
    cases C with
    | nil => simp at hi
    | cons v rs =>
      have h := firstDefectZero u v rs hs hd
      have hj : j<(v::rs).length := by simp at hi ⊢; omega
      have he := zeroDefectIndex v rs hs.2.2 h.2 j hj
      simp only [List.getElem_cons_succ]
      omega
termination_by C.length

theorem zeroDefectIndexGen (S : List Mark) (hn : S≠[]) (hs : Spaced S)
    (hd : defect S=0) (i : Nat) (hi : i<S.length) : S[i].1 = (S.head hn).1+3*(i:Int) := by
  cases S with
  | nil => contradiction
  | cons u C => exact zeroDefectIndex u C hs hd i hi

def Resolving (S : List Mark) (B : Int) : Prop :=
  ∀ x X : Int, 0≤x → x≤B → 0≤X → X≤B → ∀ y z : Fin 4,
    (profile S x y).Perm (profile S X z) → x=X ∧ y=z

theorem resolvingLocal (S : List Mark) (B : Int) (h : Resolving S B) : LocallyGood S B := by
  intro x hx hxb hc
  obtain ⟨y,z,hyz,hp⟩ := hc
  exact hyz (h x x hx hxb hx hxb y z hp).2

theorem endpointsCollide (S : List Mark) (B : Int) (hn : S≠[]) (hs : Spaced S)
    (hd : defect S=0) (hh : (S.head hn).1=0) (hl : (S.getLast hn).1=B) :
    (profile S 0 (S.head hn).2).Perm (profile S B (S.getLast hn).2) := by
  have hlen : 0<S.length := List.length_pos_iff.mpr hn
  have hB := defectSpan S hn
  have he : profile S 0 (S.head hn).2 = (profile S B (S.getLast hn).2).reverse := by
    apply List.ext_getElem (by simp [profile])
    intro i hi hj
    simp only [profile, List.getElem_reverse, List.length_map, List.getElem_map]
    have hi' : i<S.length := by simpa [profile] using hi
    let j := S.length-1-i
    have hj' : j<S.length := by omega
    have hx := zeroDefectIndexGen S hn hs hd i hi'
    have hX := zeroDefectIndexGen S hn hs hd j hj'
    change dist 0 (S.head hn).2 S[i] = dist B (S.getLast hn).2 S[j]
    by_cases h0 : i=0
    · subst i
      have hj0 : j=S.length-1 := by omega
      have hhead : S[0] = S.head hn := (List.head_eq_getElem hn).symm
      have hlast : S[j] = S.getLast hn := by
        simp only [List.getLast_eq_getElem hn, hj0]
      rw [hhead,hlast]
      unfold dist iabs
      omega
    · have hrow := (S[i]).2.isLt
      have hrow' := (S[j]).2.isLt
      have hy := (S.head hn).2.isLt
      have hz := (S.getLast hn).2.isLt
      unfold dist iabs
      omega
  rw [he]
  exact List.reverse_perm _

-- Fully quantified lower bound for all height-four strips with n=B+1>=9.
-- The sorted distinct list represents an arbitrary landmark set; order is immaterial.
theorem heightFourLower (S : List Mark) (B : Int) (hB : 8≤B)
    (hresolve : Resolving S B) (hb : InBounds S 0 B) (ho : Sorted S) (hn : S.Nodup) :
    (S.length : Int) ≥ (B+1)/3+2+(if (B+1)%3=1 then 1 else 0) := by
  have hg := resolvingLocal S B hresolve
  have hc := capacity S B hB hg hb ho
  have hDpos : 0<effectiveDefect S B := by
    apply Classical.byContradiction
    intro hneg
    have hz : effectiveDefect S B=0 := by omega
    have hlow := lowEffectiveDefect S B hB hg hb ho hn (by omega)
    have hd : defect S=0 := by omega
    have hlen : 4≤S.length := by unfold effectiveDefect at hc; omega
    have hne : S≠[] := by intro he; simp [he] at hlen
    have hs : Spaced S := spacedFromGood [] S 0 B ho hb hg
    have hr := rightMarginBound S B hne hg hb ho
    have hhead : 0≤(S.head hne).1 := (hb _ (List.head_mem hne)).1
    have he := defectSpan S hne
    unfold effectiveDefect at hz
    have hh : (S.head hne).1=0 := by omega
    have hl : (S.getLast hne).1=B := by omega
    have hp := endpointsCollide S B hne hs hd hh hl
    have heq := (hresolve 0 B (by omega) (by omega) (by omega) (by omega) _ _ hp).1
    omega
  have hnot1 : effectiveDefect S B≠1 := by
    intro he
    have hp := (lowEffectiveDefect S B hB hg hb ho hn (by omega)).2
    omega
  have hnot3 : effectiveDefect S B≠3 := by
    intro he
    have hp := (lowEffectiveDefect S B hB hg hb ho hn (by omega)).2
    omega
  unfold effectiveDefect at *
  split <;> omega

theorem permResolving (S T : List Mark) (B : Int) (hp : T.Perm S)
    (hr : Resolving S B) : Resolving T B := by
  intro x X hx hxb hX hXb y z h
  have hy : (profile T x y).Perm (profile S x y) := hp.map (dist x y)
  have hz : (profile T X z).Perm (profile S X z) := hp.map (dist X z)
  exact hr x X hx hxb hX hXb y z (hy.symm.trans (h.trans hz))

-- No ordering assumption on the actual landmark set (represented by a nodup list).
theorem heightFourLowerAny (S : List Mark) (B : Int) (hB : 8≤B)
    (hresolve : Resolving S B) (hb : InBounds S 0 B) (hn : S.Nodup) :
    (S.length : Int) ≥ (B+1)/3+2+(if (B+1)%3=1 then 1 else 0) := by
  let cmp : Mark → Mark → Bool := fun a b => decide (a.1≤b.1)
  let T := S.mergeSort cmp
  have hp : T.Perm S := List.mergeSort_perm S cmp
  have hsorted : Sorted T := by
    have h := List.pairwise_mergeSort (le := cmp) (by intro a b c hab hbc; simp [cmp] at *; omega)
      (by intro a b; simp [cmp]; omega) S
    exact h.imp (by intro a b he; simpa [cmp] using he)
  have htb : InBounds T 0 B := by intro m hm; exact hb m (hp.mem_iff.mp hm)
  have htn := hp.nodup_iff.mpr hn
  have ht := heightFourLower T B hB (permResolving S T B hp hresolve) htb hsorted htn
  simpa [hp.length_eq] using ht

#print axioms triple013
#print axioms heightFourLowerAny
#print axioms heightFourLower
#print axioms positiveRightLarge
#print axioms rightSuffixCost
#print axioms positiveLeftLarge
#print axioms smallDefectEven
#print axioms triple023
#print axioms triple113
#print axioms triple123
#print axioms gap2
#print axioms gap0
#print axioms margin11
#print axioms margin12
#print axioms marginOne
#print axioms coverage
#print axioms extendCollision
#print axioms translateCollision
end Height4Direct106
