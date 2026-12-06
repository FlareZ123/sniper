import Std

namespace ClosureFast84

abbrev PS := Nat → Prop
abbrev Fam := PS → Prop

def sub (A B : PS) : Prop := ∀ x, A x → B x
def meet (A B : PS) : PS := fun x => A x ∧ B x
def join (A B : PS) : PS := fun x => A x ∨ B x
def empty : PS := fun _ => False
def seg (n : Nat) : PS := fun x => x < n
def image (f : Nat → Nat) (A : PS) : PS := fun y => ∃ x, A x ∧ f x = y

infix:50 " ⊑ " => sub
infixl:65 " ⊓ₛ " => meet
infixl:60 " ⊔ₛ " => join

theorem ext {A B : PS} (h : ∀ x, A x ↔ B x) : A = B := funext (fun x => propext (h x))
theorem refl (A : PS) : A ⊑ A := fun _ h => h
theorem trans {A B C : PS} (h : A ⊑ B) (k : B ⊑ C) : A ⊑ C := fun x hx => k x (h x hx)
theorem antisymm {A B : PS} (h : A ⊑ B) (k : B ⊑ A) : A = B := ext fun x => ⟨h x,k x⟩
theorem meet_left (A B : PS) : A ⊓ₛ B ⊑ A := fun _ h => h.1
theorem meet_right (A B : PS) : A ⊓ₛ B ⊑ B := fun _ h => h.2
theorem meet_eq_left {A B : PS} (h : A ⊑ B) : A ⊓ₛ B = A :=
  antisymm (meet_left A B) (fun x hx => ⟨hx,h x hx⟩)
theorem meet_eq_right {A B : PS} (h : B ⊑ A) : A ⊓ₛ B = B :=
  antisymm (meet_right A B) (fun x hx => ⟨h x hx,hx⟩)
theorem meet_trace (A B T : PS) : (A ⊓ₛ B) ⊓ₛ T = (A ⊓ₛ T) ⊓ₛ (B ⊓ₛ T) := by
  apply ext; intro x; constructor
  · intro h; exact ⟨⟨h.1.1,h.2⟩,⟨h.1.2,h.2⟩⟩
  · intro h; exact ⟨⟨h.1.1,h.2.1⟩,h.1.2⟩

inductive Hull (top : PS) (gens : List PS) : Fam where
  | top : Hull top gens top
  | gen {A} : A ∈ gens → Hull top gens A
  | inter {A B} : Hull top gens A → Hull top gens B → Hull top gens (A ⊓ₛ B)

-- Intersect only the generators containing the query. No enumeration of the hull.
noncomputable def close (top S : PS) : List PS → PS
  | [] => top
  | A :: L => by
    classical
    exact if S ⊑ A then A ⊓ₛ close top S L else close top S L

theorem close_spec (top S : PS) (L : List PS) (x : Nat) :
    close top S L x ↔ top x ∧ ∀ A ∈ L, S ⊑ A → A x := by
  classical
  induction L with
  | nil => simp [close]
  | cons A L ih =>
    by_cases h : S ⊑ A
    · simp only [close, ite_eq_left h, meet, ih]
      constructor
      · intro ⟨ha,ht,hl⟩
        refine ⟨ht,?_⟩
        intro B hb hs
        rcases List.mem_cons.mp hb with rfl | hb
        · exact ha
        · exact hl B hb hs
      · intro ⟨ht,hl⟩
        exact ⟨hl A (by simp) h, ht, fun B hb hs => hl B (by simp [hb]) hs⟩
    · simp only [close, ite_eq_right h, ih]
      constructor
      · intro ⟨ht,hl⟩
        refine ⟨ht,?_⟩
        intro B hb hs
        rcases List.mem_cons.mp hb with rfl | hb
        · exact False.elim (h hs)
        · exact hl B hb hs
      · intro ⟨ht,hl⟩
        exact ⟨ht, fun B hb hs => hl B (by simp [hb]) hs⟩

theorem Hull.mono {T : PS} {G H : List PS} {A : PS}
    (h : Hull T G A) (inc : ∀ S ∈ G, S ∈ H) : Hull T H A := by
  induction h with
  | top => exact Hull.top
  | gen h => exact Hull.gen (inc _ h)
  | inter _ _ ih ih' => exact Hull.inter ih ih'

theorem close_hull (top S : PS) (G : List PS) : Hull top G (close top S G) := by
  classical
  induction G with
  | nil => exact Hull.top
  | cons A G ih =>
    have h : Hull top (A::G) (close top S G) := ih.mono (by intro B hb; simp [hb])
    by_cases hs : S ⊑ A
    · simp only [close,ite_eq_left hs]
      exact Hull.inter (Hull.gen (by simp)) h
    · simpa only [close,ite_eq_right hs] using h

theorem close_contains {T S : PS} {G : List PS} (h : S ⊑ T) : S ⊑ close T S G := by
  intro x hx
  exact (close_spec T S G x).mpr ⟨h x hx,fun _ _ h' => h' x hx⟩

theorem close_least {T S A : PS} {G : List PS} (h : Hull T G A) :
    S ⊑ A → close T S G ⊑ A := by
  induction h with
  | top => exact fun _ x hx => ((close_spec T S G x).mp hx).1
  | gen h => exact fun hs x hx => ((close_spec T S G x).mp hx).2 _ h hs
  | inter _ _ ih ih' =>
    intro hs x hx
    exact ⟨ih (trans hs (meet_left _ _)) x hx, ih' (trans hs (meet_right _ _)) x hx⟩

theorem close_fix {T S : PS} {G : List PS} (h : S ⊑ T) :
    Hull T G S ↔ close T S G = S := by
  constructor
  · intro hs
    exact antisymm (close_least hs (refl S)) (close_contains h)
  · intro he
    rw [← he]; exact close_hull T S G

theorem hull_bounded {T A : PS} {G : List PS}
    (hG : ∀ S ∈ G, S ⊑ T) (h : Hull T G A) : A ⊑ T := by
  induction h with
  | top => exact refl T
  | gen h => exact hG _ h
  | inter _ _ ih _ => exact trans (meet_left _ _) ih

def combined (old : PS) (G N : List PS) : List PS := old :: (G ++ N)

theorem graft_old_in_new {old new A : PS} {G N : List PS}
    (h : Hull old G A) : Hull new (combined old G N) A := by
  induction h with
  | top => exact Hull.gen (by simp [combined])
  | gen h => exact Hull.gen (by simp [combined,h])
  | inter _ _ ih ih' => exact Hull.inter ih ih'

theorem graft_trace {old new : PS} {G N : List PS}
    (hn : old ⊑ new) (hG : ∀ A ∈ G, A ⊑ old)
    (hN : ∀ A ∈ N, Hull old G (A ⊓ₛ old)) {S : PS}
    (h : Hull new (combined old G N) S) : Hull old G (S ⊓ₛ old) := by
  induction h with
  | top => rw [meet_eq_right hn]; exact Hull.top
  | @gen A h =>
    simp only [combined,List.mem_cons,List.mem_append] at h
    rcases h with rfl | h | h
    · rw [meet_eq_left (refl _)]; exact Hull.top
    · rw [meet_eq_left (hG A h)]; exact Hull.gen h
    · exact hN A h
  | @inter A B _ _ ih ih' =>
    rw [meet_trace]; exact Hull.inter ih ih'

theorem graft_exact {old new : PS} {G N : List PS}
    (hn : old ⊑ new) (hG : ∀ A ∈ G, A ⊑ old)
    (hN : ∀ A ∈ N, Hull old G (A ⊓ₛ old)) {S : PS} (hs : S ⊑ old) :
    Hull old G S ↔ Hull new (combined old G N) S := by
  constructor
  · exact graft_old_in_new
  · intro h
    have ht := graft_trace hn hG hN h
    rwa [meet_eq_left hs] at ht

-- At the first stage containing a query, no old generator can contain it.
theorem local_close {old new S : PS} {G N : List PS}
    (hG : ∀ A ∈ G, A ⊑ old) (hs : ¬ S ⊑ old) :
    close new S (combined old G N) = close new S N := by
  apply ext; intro x
  rw [close_spec,close_spec]
  constructor
  · intro h
    exact ⟨h.1,fun A ha hS => h.2 A (by simp [combined,ha]) hS⟩
  · intro h
    refine ⟨h.1,?_⟩
    intro A ha hS
    simp only [combined,List.mem_cons,List.mem_append] at ha
    rcases ha with rfl | ha | ha
    · exact False.elim (hs hS)
    · exact False.elim (hs (trans hS (hG A ha)))
    · exact h.2 A ha hS

-- Old queries keep their exact closure as well as their membership.
theorem old_close_stable {old new S : PS} {G N : List PS}
    (hn : old ⊑ new) (hG : ∀ A ∈ G, A ⊑ old)
    (hN : ∀ A ∈ N, Hull old G (A ⊓ₛ old)) (hs : S ⊑ old) :
    close new S (combined old G N) = close old S G := by
  have hOld := close_hull old S G
  have hNew := close_hull new S (combined old G N)
  have hL : close new S (combined old G N) ⊑ close old S G :=
    close_least (graft_old_in_new hOld) (close_contains hs)
  have hB : close new S (combined old G N) ⊑ old := trans hL (hull_bounded hG hOld)
  have hIn : Hull old G (close new S (combined old G N)) :=
    (graft_exact hn hG hN hB).mpr hNew
  exact antisymm hL (close_least hIn (close_contains (trans hs hn)))

-- Replacing raw old masks by their closure is safe; for closed masks it is exact.
theorem closure_graft_trace {old D E : PS} {G : List PS} (hG : ∀ A ∈ G, A ⊑ old)
    (he : ∀ x, E x → ¬ old x) :
    Hull old G ((close old D G ⊔ₛ E) ⊓ₛ old) := by
  have hb : close old D G ⊑ old := hull_bounded hG (close_hull old D G)
  have eq : (close old D G ⊔ₛ E) ⊓ₛ old = close old D G := by
    apply ext; intro x; constructor
    · intro ⟨h,hx⟩
      rcases h with h | h
      · exact h
      · exact False.elim (he x h hx)
    · intro h; exact ⟨Or.inl h,hb x h⟩
  rw [eq]; exact close_hull old D G

theorem image_sub {f : Nat → Nat} {A B : PS} (h : A ⊑ B) : image f A ⊑ image f B := by
  intro y ⟨x,hx,e⟩; exact ⟨x,h x hx,e⟩

theorem image_meet {f : Nat → Nat} {P A B : PS} (ha : A ⊑ P) (hb : B ⊑ P)
    (inj : ∀ x y, P x → P y → f x = f y → x = y) :
    image f (A ⊓ₛ B) = image f A ⊓ₛ image f B := by
  apply ext; intro z; constructor
  · intro ⟨x,h,e⟩; exact ⟨⟨x,h.1,e⟩,⟨x,h.2,e⟩⟩
  · intro ⟨⟨x,hx,ex⟩,⟨y,hy,ey⟩⟩
    have e := inj x y (ha x hx) (hb y hy) (ex.trans ey.symm)
    subst y; exact ⟨x,⟨hx,hy⟩,ex⟩

def imageFamily (F : Fam) (f : Nat → Nat) (T : PS) : Prop := ∃ R, F R ∧ T = image f R

theorem imageFamily_closed {F : Fam} {P : PS} {f : Nat → Nat}
    (hP : ∀ R, F R → R ⊑ P) (hF : ∀ R S, F R → F S → F (R ⊓ₛ S))
    (inj : ∀ x y, P x → P y → f x = f y → x = y) {A B : PS}
    (hA : imageFamily F f A) (hB : imageFamily F f B) : imageFamily F f (A ⊓ₛ B) := by
  rcases hA with ⟨R,hr,rfl⟩; rcases hB with ⟨S,hs,rfl⟩
  exact ⟨R ⊓ₛ S,hF R S hr hs,(image_meet (hP R hr) (hP S hs) inj).symm⟩

-- Literal entire-ideal attachment: old traces under Q equal the images of
-- the source ideal under A; every prescribed new image is a generator.
theorem exact_attachment {old new P A : PS} {G N : List PS} {F : Fam} {f : Nat → Nat}
    (hP : ∀ R, F R → R ⊑ P) (ht : F P) (ha : F A)
    (hF : ∀ R S, F R → F S → F (R ⊓ₛ S))
    (inj : ∀ x y, P x → P y → f x = f y → x = y)
    (hQ : image f P ⊑ new) (hAO : image f P ⊓ₛ old = image f A)
    (hG : ∀ T ∈ G, T ⊑ old)
    (hIso : ∀ R, R ⊑ A → (F R ↔ Hull old G (image f R)))
    (hN : ∀ T, T ∈ N ↔ imageFamily F f T)
    {S : PS} (hS : S ⊑ image f P) :
    Hull new (combined old G N) S ↔ imageFamily F f S := by
  let Q := image f P
  let B := image f A
  have hB : Hull old G B := (hIso A (refl A)).mp ha
  have hOld : ∀ T, Hull old G T → imageFamily F f (T ⊓ₛ Q) := by
    intro T hT
    have tb : T ⊑ old := hull_bounded hG hT
    have eq : T ⊓ₛ Q = T ⊓ₛ B := by
      apply ext; intro x; constructor
      · intro ⟨hx,hq⟩
        have hb : image f A x := by
          rw [← hAO]
          exact ⟨hq,tb x hx⟩
        exact ⟨hx,hb⟩
      · intro ⟨hx,hb⟩
        have h : (image f P ⊓ₛ old) x := by
          rw [hAO]; exact hb
        exact ⟨hx,h.1⟩
    let R : PS := fun x => A x ∧ T (f x)
    have hR : R ⊑ A := fun _ h => h.1
    have hImg : image f R = T ⊓ₛ B := by
      apply ext; intro y; constructor
      · intro ⟨x,h,e⟩; exact ⟨e ▸ h.2,⟨x,h.1,e⟩⟩
      · intro ⟨hy,⟨x,hx,e⟩⟩
        exact ⟨x,⟨hx,e.symm ▸ hy⟩,e⟩
    have hi : Hull old G (image f R) := hImg.symm ▸ Hull.inter hT hB
    exact ⟨R,(hIso R hR).mpr hi,eq.trans hImg.symm⟩
  have hTrace : ∀ T, Hull new (combined old G N) T → imageFamily F f (T ⊓ₛ Q) := by
    intro T hT
    induction hT with
    | top => rw [meet_eq_right hQ]; exact ⟨P,ht,rfl⟩
    | @gen T hm =>
      simp only [combined,List.mem_cons,List.mem_append] at hm
      rcases hm with rfl | hm | hm
      · exact hOld _ Hull.top
      · exact hOld T (Hull.gen hm)
      · have h := (hN T).mp hm
        obtain ⟨R,hr,he⟩ := h
        have hs : T ⊑ Q := he ▸ image_sub (hP R hr)
        rw [meet_eq_left hs]
        exact ⟨R,hr,he⟩
    | @inter T V _ _ ih ih' =>
      rw [meet_trace]
      exact imageFamily_closed hP hF inj ih ih'
  constructor
  · intro h; have h' := hTrace S h; rwa [meet_eq_left hS] at h'
  · intro h; exact Hull.gen (by simp [combined,(hN S).mpr h])

-- The valuation schedule is recurrent, using s = (2k+1) * 2^t.
-- This is the exact bit-pattern formulation of trailing-zero count t.
def valuationAt (s t : Nat) : Prop := ∃ k, s = (2*k+1)*2^t

theorem valuation_recurrent (t K : Nat) : ∃ s, K < s ∧ valuationAt s t := by
  refine ⟨(2*K+1)*2^t, ?_, K, rfl⟩
  have h : 0 < 2^t := Nat.pow_pos (by decide)
  have hl : 2*K+1 ≤ (2*K+1)*2^t := by
    exact Nat.le_mul_of_pos_right _ h
  omega

theorem raw_mask_before (s t m : Nat) (h : valuationAt s t) (hd : m ≤ t) : m < s := by
  obtain ⟨k,rfl⟩ := h
  have hp : t < 2^t := Nat.lt_two_pow_self
  have hm : 2^t ≤ (2*k+1)*2^t := by
    exact Nat.le_mul_of_pos_left _ (by omega)
  omega

#print axioms close_fix
#print axioms graft_exact
#print axioms local_close
#print axioms old_close_stable
#print axioms closure_graft_trace
#print axioms exact_attachment
#print axioms valuation_recurrent
#print axioms raw_mask_before

end ClosureFast84
