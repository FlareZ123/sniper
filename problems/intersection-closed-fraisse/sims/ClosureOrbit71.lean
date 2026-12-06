import Std

namespace ClosureOrbit71

abbrev S := Nat → Prop
abbrev Fam := S → Prop

def sub (A B : S) : Prop := ∀ x, A x → B x
infix:50 " ⊆ₛ " => sub

def inter (A B : S) : S := fun x => A x ∧ B x
infixl:70 " ∩ₛ " => inter

def union (A B : S) : S := fun x => A x ∨ B x
infixl:65 " ∪ₛ " => union

def seg (n : Nat) : S := fun x => x < n

def empty : S := fun _ => False

def meetClosed (U : Fam) : Prop := ∀ A B, U A → U B → U (A ∩ₛ B)

theorem ext {A B : S} (h : ∀ x, A x ↔ B x) : A = B := funext (fun x => propext (h x))

theorem sub_refl (A : S) : A ⊆ₛ A := fun _ h => h

theorem sub_trans {A B C : S} (h : A ⊆ₛ B) (k : B ⊆ₛ C) : A ⊆ₛ C := fun x hx => k x (h x hx)

theorem cap_eq_left {A B : S} (h : A ⊆ₛ B) : A ∩ₛ B = A :=
  ext (fun x => ⟨And.left,fun hx => ⟨hx,h x hx⟩⟩)

theorem cap_eq_right {A B : S} (h : B ⊆ₛ A) : A ∩ₛ B = B :=
  ext (fun x => ⟨And.right,fun hx => ⟨h x hx,hx⟩⟩)

def hull (U : Fam) (A : S) : S := fun x => ∀ E, U E → A ⊆ₛ E → E x

theorem hull_contains (U : Fam) (A : S) : A ⊆ₛ hull U A := fun x hx _E _ h => h x hx

theorem hull_least {U : Fam} {A E : S} (hE : U E) (hA : A ⊆ₛ E) : hull U A ⊆ₛ E :=
  fun _x hx => hx E hE hA

-- By finitely many intersections, eliminate every point of the bounded cap
-- that can be omitted from some closed superset of A.
theorem refine_cap {U : Fam} (hc : meetClosed U) {A C : S} (hC : U C) (hA : A ⊆ₛ C) (n : Nat) :
    ∃ D, U D ∧ A ⊆ₛ D ∧ D ⊆ₛ C ∧ ∀ x, x < n → D x → hull U A x := by
  classical
  induction n with
  | zero => exact ⟨C,hC,hA,sub_refl C,fun x hx => False.elim (Nat.not_lt_zero x hx)⟩
  | succ n ih =>
    obtain ⟨D,hD,hAD,hDC,hgood⟩ := ih
    by_cases h : hull U A n
    · refine ⟨D,hD,hAD,hDC,?_⟩
      intro x hx hDx
      by_cases e : x = n
      · simpa [e] using h
      · exact hgood x (by omega) hDx
    · have hbad : ∃ E, U E ∧ A ⊆ₛ E ∧ ¬ E n := by
        by_cases hn : ∃ E, U E ∧ A ⊆ₛ E ∧ ¬ E n
        · exact hn
        · exfalso
          apply h
          intro E hE hAE
          by_cases hEn : E n
          · exact hEn
          · exact False.elim (hn ⟨E,hE,hAE,hEn⟩)
      obtain ⟨E,hE,hAE,hEn⟩ := hbad
      refine ⟨D ∩ₛ E,hc D E hD hE,fun x hx => ⟨hAD x hx,hAE x hx⟩,fun x hx => hDC x hx.1,?_⟩
      intro x hx hDx
      by_cases e : x = n
      · subst x; exact False.elim (hEn hDx.2)
      · exact hgood x (by omega) hDx.1

theorem bounded_hull_closed {U : Fam} (hc : meetClosed U) {A C : S} (hC : U C)
    (hA : A ⊆ₛ C) {n : Nat} (hbound : C ⊆ₛ seg n) : U (hull U A) := by
  obtain ⟨D,hD,hAD,hDC,hgood⟩ := refine_cap hc hC hA n
  have he : D = hull U A := ext (fun x =>
    ⟨fun hx => hgood x (hbound x (hDC x hx)) hx,fun hx => hx D hD hAD⟩)
  exact he ▸ hD

theorem cofinal_hull_closed {U : Fam} (hc : meetClosed U)
    (hco : ∀ n, ∃ C, U C ∧ seg n ⊆ₛ C)
    (hfin : ∀ C, U C → ∃ n, C ⊆ₛ seg n) {A : S} {n : Nat} (hA : A ⊆ₛ seg n) :
    U (hull U A) := by
  obtain ⟨C,hC,hseg⟩ := hco n
  obtain ⟨m,hm⟩ := hfin C hC
  exact bounded_hull_closed hc hC (sub_trans hA hseg) hm

theorem hull_idempotent {U : Fam} {A : S} (h : U (hull U A)) : hull U (hull U A) = hull U A :=
  ext (fun x => ⟨fun hx => hx _ h (sub_refl _),fun hx => hull_contains U _ x hx⟩)

-- Free amalgamation on overlapping finite grounds: both old principal
-- ideals survive, and only the global union needs to be added.
def amalgam (C D : Fam) (X Y : S) : Fam := fun T => C T ∨ D T ∨ T = X ∪ₛ Y

theorem amalgam_exact_left {C D : Fam} {X Y : S}
    (hX : C X) (hD : ∀ T, D T → T ⊆ₛ Y)
    (hagree : ∀ T, T ⊆ₛ X ∩ₛ Y → (C T ↔ D T)) {T : S} (hTX : T ⊆ₛ X) :
    amalgam C D X Y T ↔ C T := by
  constructor
  · intro h
    rcases h with h | h | h
    · exact h
    · exact (hagree T (fun x hx => ⟨hTX x hx,hD T h x hx⟩)).mpr h
    · have he : T = X := ext (fun x => ⟨hTX x,fun hx => h.symm ▸ (Or.inl hx : (X ∪ₛ Y) x)⟩)
      exact he.symm ▸ hX
  · intro h; exact Or.inl h

theorem amalgam_exact_right {C D : Fam} {X Y : S}
    (hY : D Y) (hC : ∀ T, C T → T ⊆ₛ X)
    (hagree : ∀ T, T ⊆ₛ X ∩ₛ Y → (C T ↔ D T)) {T : S} (hTY : T ⊆ₛ Y) :
    amalgam C D X Y T ↔ D T := by
  constructor
  · intro h
    rcases h with h | h | h
    · exact (hagree T (fun x hx => ⟨hC T h x hx,hTY x hx⟩)).mp h
    · exact h
    · have he : T = Y := ext (fun x => ⟨hTY x,fun hx => h.symm ▸ (Or.inr hx : (X ∪ₛ Y) x)⟩)
      exact he.symm ▸ hY
  · intro h; exact Or.inr (Or.inl h)

theorem amalgam_closed {C D : Fam} {X Y : S}
    (hc : meetClosed C) (hd : meetClosed D)
    (hC : ∀ T, C T → T ⊆ₛ X) (hD : ∀ T, D T → T ⊆ₛ Y)
    (_hA : C (X ∩ₛ Y)) (hB : D (X ∩ₛ Y))
    (hagree : ∀ T, T ⊆ₛ X ∩ₛ Y → (C T ↔ D T)) : meetClosed (amalgam C D X Y) := by
  have cross : ∀ T R, C T → D R → C (T ∩ₛ R) := by
    intro T R ht hr
    have htrace : D (R ∩ₛ (X ∩ₛ Y)) := hd R _ hr hB
    have htraceC := (hagree _ (fun x hx => hx.2)).mpr htrace
    have hm := hc T _ ht htraceC
    have he : T ∩ₛ (R ∩ₛ (X ∩ₛ Y)) = T ∩ₛ R := ext (fun x =>
      ⟨fun hx => ⟨hx.1,hx.2.1⟩,fun hx => ⟨hx.1,hx.2, hC T ht x hx.1,hD R hr x hx.2⟩⟩)
    exact he ▸ hm
  have bound : ∀ T, amalgam C D X Y T → T ⊆ₛ X ∪ₛ Y := by
    intro T h x hx
    rcases h with h | h | h
    · exact Or.inl (hC T h x hx)
    · exact Or.inr (hD T h x hx)
    · exact h ▸ hx
  intro T R ht hr
  rcases ht with ht | ht | ht <;> rcases hr with hr | hr | hr
  · exact Or.inl (hc T R ht hr)
  · exact Or.inl (cross T R ht hr)
  · rw [hr,cap_eq_left (bound T (Or.inl ht))]; exact Or.inl ht
  · have he : T ∩ₛ R = R ∩ₛ T := ext (fun _ => and_comm)
    rw [he]; exact Or.inl (cross R T hr ht)
  · exact Or.inr (Or.inl (hd T R ht hr))
  · rw [hr,cap_eq_left (bound T (Or.inr (Or.inl ht)))]; exact Or.inr (Or.inl ht)
  · rw [ht,cap_eq_right (bound R (Or.inl hr))]; exact Or.inl hr
  · rw [ht,cap_eq_right (bound R (Or.inr (Or.inl hr)))]; exact Or.inr (Or.inl hr)
  · rw [ht,hr,cap_eq_left (sub_refl _)]; exact Or.inr (Or.inr rfl)

structure Perm where
  f : Nat → Nat
  g : Nat → Nat
  gf : ∀ x, g (f x) = x
  fg : ∀ y, f (g y) = y

def image (p : Nat → Nat) (A : S) : S := fun y => ∃ x, A x ∧ p x = y

theorem image_sub {p : Nat → Nat} {A B : S} (h : A ⊆ₛ B) : image p A ⊆ₛ image p B :=
  fun _ ⟨x,hx,e⟩ => ⟨x,h x hx,e⟩

theorem perm_image_inv (p : Perm) (A : S) : image p.g (image p.f A) = A := by
  apply ext; intro x; constructor
  · intro ⟨y,⟨z,hz,ez⟩,ey⟩
    subst y
    rw [p.gf] at ey
    exact ey ▸ hz
  · intro hx; exact ⟨p.f x,⟨x,hx,rfl⟩,p.gf x⟩

theorem perm_inv_image (p : Perm) (A : S) : image p.f (image p.g A) = A :=
  perm_image_inv ⟨p.g,p.f,p.fg,p.gf⟩ A

theorem hull_equivariant {U : Fam} (p : Perm) (h : ∀ E, U E ↔ U (image p.f E)) (A : S) :
    image p.f (hull U A) = hull U (image p.f A) := by
  apply ext; intro y; constructor
  · intro ⟨x,hx,e⟩ E hE hAE
    have hpre : U (image p.g E) := by
      apply (h _).mpr
      rw [perm_inv_image]; exact hE
    have hApre : A ⊆ₛ image p.g E := by
      intro z hz
      exact ⟨p.f z,hAE _ ⟨z,hz,rfl⟩,p.gf z⟩
    obtain ⟨z,hz,ez⟩ := hx _ hpre hApre
    have he : z = y := by
      have := congrArg p.f ez
      rw [p.fg,e] at this
      exact this
    exact he ▸ hz
  · intro hy
    refine ⟨p.g y,?_ ,p.fg y⟩
    intro E hE hAE
    obtain ⟨x,hx,ex⟩ := hy _ ((h _).mp hE) (image_sub hAE)
    have he : x = p.g y := by
      have := congrArg p.g ex
      rw [p.gf] at this
      exact this
    exact he ▸ hx

theorem hull_fixed_set {U : Fam} (p : Perm) (h : ∀ E, U E ↔ U (image p.f E)) {A : S}
    (hfix : ∀ x, A x → p.f x = x) : image p.f (hull U A) = hull U A := by
  have hA : image p.f A = A := ext (fun x =>
    ⟨fun ⟨y,hy,ey⟩ => by rw [hfix y hy] at ey; exact ey ▸ hy,
     fun hx => ⟨x,hx,hfix x hx⟩⟩)
  rw [hull_equivariant p h A,hA]

structure LocalIso (C D : Fam) (X Y : S) where
  f : Nat → Nat
  maps : ∀ x, X x → Y (f x)
  inj : ∀ x, X x → ∀ y, X y → f x = f y → x = y
  surj : ∀ y, Y y → ∃ x, X x ∧ f x = y
  exact : ∀ T, T ⊆ₛ X → (C T ↔ D (image f T))

structure FiniteObject where
  P : S
  b : Nat
  bounded : P ⊆ₛ seg b
  has : Fam
  hasEmpty : has empty
  hasTop : has P
  subset : ∀ T, has T → T ⊆ₛ P
  closed : meetClosed has

def Extension (U : Fam) : Prop := ∀ (F : FiniteObject) (A B : S), F.has A → U B →
  ∀ i : LocalIso F.has U A B, ∃ Q, U Q ∧ ∃ j : LocalIso F.has U F.P Q,
    ∀ x, A x → j.f x = i.f x

def Homog (U : Fam) : Prop := ∀ A B, U A → U B → ∀ i : LocalIso U U A B,
  ∃ p : Perm, (∀ T, U T ↔ U (image p.f T)) ∧ ∀ x, A x → p.f x = i.f x

def restrict (U : Fam) (P : S) : Fam := fun T => U T ∧ T ⊆ₛ P

theorem restrict_closed {U : Fam} (h : meetClosed U) (P : S) : meetClosed (restrict U P) :=
  fun T R hT hR => ⟨h T R hT.1 hR.1,fun x hx => hT.2 x hx.1⟩

theorem image_id (T : S) : image id T = T := ext (fun x =>
  ⟨fun ⟨y,hy,he⟩ => he ▸ hy,fun hx => ⟨x,hx,rfl⟩⟩)

theorem image_comp (f g : Nat → Nat) (T : S) : image g (image f T) = image (g ∘ f) T := by
  apply ext; intro y; constructor
  · intro ⟨z,⟨x,hx,he⟩,he'⟩; subst z; exact ⟨x,hx,he'⟩
  · intro ⟨x,hx,he⟩; exact ⟨f x,⟨x,hx,rfl⟩,he⟩

theorem image_inter {f : Nat → Nat} (hi : ∀ x y, f x = f y → x = y) (T R : S) :
    image f (T ∩ₛ R) = image f T ∩ₛ image f R := by
  apply ext; intro y; constructor
  · intro ⟨x,hx,e⟩; exact ⟨⟨x,hx.1,e⟩,⟨x,hx.2,e⟩⟩
  · intro ⟨⟨x,hx,e⟩,⟨z,hz,e'⟩⟩
    have he := hi x z (e.trans e'.symm)
    exact ⟨x,⟨hx,he.symm ▸ hz⟩,e⟩

theorem image_cancel {f : Nat → Nat} (hi : ∀ x y, f x = f y → x = y) {T R : S}
    (he : image f T = image f R) : T = R := by
  apply ext; intro x; constructor
  · intro hx
    have h : image f R (f x) := he ▸ (show image f T (f x) from ⟨x,hx,rfl⟩)
    obtain ⟨z,hz,e⟩ := h; exact hi z x e ▸ hz
  · intro hx
    have h : image f T (f x) := he.symm ▸ (show image f R (f x) from ⟨x,hx,rfl⟩)
    obtain ⟨z,hz,e⟩ := h; exact hi z x e ▸ hz

theorem image_fix {f : Nat → Nat} {T : S} (h : ∀ x, T x → f x = x) : image f T = T :=
  ext (fun x => ⟨fun ⟨z,hz,e⟩ => (e ▸ (h z hz).symm) ▸ hz, fun hx => ⟨x,hx,h x hx⟩⟩)

noncomputable def freshMap (H : S) (n : Nat) (x : Nat) : Nat := by
  classical
  exact if H x then x else n+x

theorem fresh_on {H : S} (n : Nat) {x : Nat} (h : H x) : freshMap H n x = x := by
  classical
  simp [freshMap,h]

theorem fresh_off {H : S} (n : Nat) {x : Nat} (h : ¬ H x) : freshMap H n x = n+x := by
  classical
  simp [freshMap,h]

theorem fresh_inj {H : S} {n : Nat} (hH : H ⊆ₛ seg n) :
    ∀ x y, freshMap H n x = freshMap H n y → x = y := by
  intro x y he
  classical
  by_cases hx : H x <;> by_cases hy : H y
  · simpa [fresh_on n hx,fresh_on n hy] using he
  · rw [fresh_on n hx,fresh_off n hy] at he
    have hlt : x < n := hH x hx
    omega
  · rw [fresh_off n hx,fresh_on n hy] at he
    have hlt : y < n := hH y hy
    omega
  · rw [fresh_off n hx,fresh_off n hy] at he
    omega

def transport (C : Fam) (f : Nat → Nat) : Fam := fun T => ∃ R, C R ∧ image f R = T

theorem transport_closed {C : Fam} {f : Nat → Nat} (h : meetClosed C)
    (hi : ∀ x y, f x = f y → x = y) : meetClosed (transport C f) := by
  intro T R ⟨A,hA,eA⟩ ⟨B,hB,eB⟩
  exact ⟨A ∩ₛ B,h _ _ hA hB,by rw [image_inter hi,eA,eB]⟩

theorem transport_exact {C : Fam} {f : Nat → Nat} (hi : ∀ x y, f x = f y → x = y) (T : S) :
    transport C f (image f T) ↔ C T := by
  constructor
  · intro ⟨R,hR,he⟩; exact image_cancel hi he ▸ hR
  · intro h; exact ⟨T,h,rfl⟩

theorem transport_bound {C : Fam} {f : Nat → Nat} {P : S} (h : ∀ T, C T → T ⊆ₛ P) :
    ∀ T, transport C f T → T ⊆ₛ image f P := by
  intro T ⟨R,hR,he⟩
  rw [←he]; exact image_sub (h R hR)

theorem image_empty (f : Nat → Nat) : image f empty = empty :=
  ext (fun _ => ⟨fun ⟨_,h,_⟩ => h,False.elim⟩)

theorem fresh_copy {U : Fam} (hc : meetClosed U) (he : U empty) (hex : Extension U)
    {H P D : S} (hH : U H) (hP : U P) (hD : U D)
    (hHP : H ⊆ₛ P) (hHD : H ⊆ₛ D) {n m : Nat} (hDb : D ⊆ₛ seg n) (hPb : P ⊆ₛ seg m) :
    ∃ B, U B ∧ ∃ i : LocalIso U U P B,
      (∀ x, H x → i.f x = x) ∧ (∀ x, P x → ¬ H x → ¬ D (i.f x)) := by
  classical
  let f := freshMap H n
  have hf := fresh_inj (sub_trans hHD hDb)
  let Q := image f P
  let C := restrict U D
  let J := transport (restrict U P) f
  have hQb : Q ⊆ₛ seg (n+m) := by
    intro y ⟨x,hx,ey⟩
    have hxlt : x < m := hPb x hx
    by_cases h : H x
    · have hlt : x < n := hDb x (hHD x h)
      change freshMap H n x = y at ey
      rw [fresh_on n h] at ey
      change y < n+m
      omega
    · change freshMap H n x = y at ey
      rw [fresh_off n h] at ey
      change y < n+m
      omega
  have hDH : D ∩ₛ Q = H := by
    apply ext; intro y; constructor
    · intro ⟨hyD,x,hxP,ex⟩
      by_cases hxH : H x
      · change freshMap H n x = y at ex
        rw [fresh_on n hxH] at ex
        exact ex ▸ hxH
      · have hylt : y < n := hDb y hyD
        change freshMap H n x = y at ex
        rw [fresh_off n hxH] at ex
        omega
    · intro hy
      exact ⟨hHD y hy,⟨y,hHP y hy,fresh_on n hy⟩⟩
  have hC : C D := ⟨hD,sub_refl _⟩
  have hJ : J Q := ⟨P,⟨hP,sub_refl _⟩,rfl⟩
  have hCH : C (D ∩ₛ Q) := by rw [hDH]; exact ⟨hH,hHD⟩
  have hJH : J (D ∩ₛ Q) := by
    rw [hDH]; exact ⟨H,⟨hH,hHP⟩,image_fix (fun x hx => fresh_on n hx)⟩
  have hagree : ∀ T, T ⊆ₛ D ∩ₛ Q → (C T ↔ J T) := by
    intro T hT
    rw [hDH] at hT
    have hfix : image f T = T := image_fix (fun x hx => fresh_on n (hT x hx))
    have hj : J T ↔ restrict U P T := by
      calc
        J T ↔ J (image f T) := by rw [hfix]
        _ ↔ restrict U P T := transport_exact hf T
    exact ⟨fun h => hj.mpr ⟨h.1,sub_trans hT hHP⟩,fun h => ⟨(hj.mp h).1,sub_trans hT hHD⟩⟩
  let W := amalgam C J D Q
  have hcb : ∀ T, C T → T ⊆ₛ D := fun _ h => h.2
  have hjb : ∀ T, J T → T ⊆ₛ Q := transport_bound (fun _ h => h.2)
  have hWb : ∀ T, W T → T ⊆ₛ D ∪ₛ Q := by
    intro T h x hx
    rcases h with h | h | h
    · exact Or.inl (hcb T h x hx)
    · exact Or.inr (hjb T h x hx)
    · exact h ▸ hx
  have hl : ∀ T, T ⊆ₛ D → (W T ↔ C T) := fun _ h => amalgam_exact_left hC hjb hagree h
  have hr : ∀ T, T ⊆ₛ Q → (W T ↔ J T) := fun _ h => amalgam_exact_right hJ hcb hagree h
  let F : FiniteObject := {
    P := D ∪ₛ Q
    b := n+m
    bounded := by
      intro x hx; rcases hx with hx | hx
      · have hh : x < n := hDb x hx; change x < n+m; omega
      · exact hQb x hx
    has := W
    hasEmpty := Or.inl ⟨he,fun _ h => False.elim h⟩
    hasTop := Or.inr (Or.inr rfl)
    subset := hWb
    closed := amalgam_closed (restrict_closed hc D) (transport_closed (restrict_closed hc P) hf) hcb hjb hCH hJH hagree
  }
  let idIso : LocalIso F.has U D D := {
    f := id
    maps := fun _ h => h
    inj := fun _ _ _ _ h => h
    surj := fun x h => ⟨x,h,rfl⟩
    exact := by
      intro T ht
      rw [image_id]
      exact (hl T ht).trans ⟨And.left,fun h => ⟨h,ht⟩⟩
  }
  obtain ⟨R,hR,g,hg⟩ := hex F D D (Or.inl hC) hD idIso
  let B := image g.f Q
  have hQB : Q ⊆ₛ F.P := fun _ h => Or.inr h
  have hB : U B := (g.exact Q hQB).mp (Or.inr (Or.inl hJ))
  let i : LocalIso U U P B := {
    f := g.f ∘ f
    maps := fun x hx => ⟨f x,⟨x,hx,rfl⟩,rfl⟩
    inj := fun x hx y hy e => hf x y (g.inj _ (hQB _ ⟨x,hx,rfl⟩) _ (hQB _ ⟨y,hy,rfl⟩) e)
    surj := by
      intro y ⟨z,⟨x,hx,ex⟩,ez⟩; subst z; exact ⟨x,hx,ez⟩
    exact := by
      intro T ht
      have hI : image f T ⊆ₛ Q := image_sub ht
      have hJ' : J (image f T) ↔ U T := (transport_exact hf T).trans ⟨And.left,fun h => ⟨h,ht⟩⟩
      rw [←image_comp]
      exact hJ'.symm.trans ((hr _ hI).symm.trans (g.exact _ (sub_trans hI hQB)))
  }
  refine ⟨B,hB,i,?_,?_⟩
  · intro x hx
    change g.f (f x) = x
    rw [show f x = x from fresh_on n hx]
    exact hg x (hHD x hx)
  · intro x hxP hxH hxD
    change D (g.f (f x)) at hxD
    have e : g.f (g.f (f x)) = g.f (f x) := hg _ hxD
    have ef : g.f (f x) = f x := g.inj _ (Or.inl hxD) _ (Or.inr ⟨x,hxP,rfl⟩) e
    have hxlt : f x < n := hDb _ (ef ▸ hxD)
    rw [show f x = n+x from fresh_off n hxH] at hxlt
    omega

-- Finite algebraic closure = intersection hull, with all quantifiers explicit.
theorem bounded_orbit_iff_hull {U : Fam} (hc : meetClosed U) (he : U empty)
    (hco : ∀ n, ∃ C, U C ∧ seg n ⊆ₛ C) (hfin : ∀ C, U C → ∃ n, C ⊆ₛ seg n)
    (hex : Extension U) (hh : Homog U) {A : S} {a : Nat} (ha : A ⊆ₛ seg a) (x : Nat) :
    hull U A x ↔ ∃ n, ∀ p : Perm, (∀ T, U T ↔ U (image p.f T)) →
      (∀ z, A z → p.f z = z) → p.f x < n := by
  have hH : U (hull U A) := cofinal_hull_closed hc hco hfin ha
  obtain ⟨b,hb⟩ := hfin _ hH
  constructor
  · intro hx
    refine ⟨b,?_⟩
    intro p hp hfix
    apply hb
    have h := hull_fixed_set p hp hfix
    exact h ▸ (show image p.f (hull U A) (p.f x) from ⟨x,hx,rfl⟩)
  · intro ⟨n,hn⟩
    classical
    by_cases hx : hull U A x
    · exact hx
    · exfalso
      obtain ⟨P,hP,hPco⟩ := hco (max b (x+1))
      obtain ⟨D,hD,hDco⟩ := hco (max b n)
      obtain ⟨m,hm⟩ := hfin P hP
      obtain ⟨k,hk⟩ := hfin D hD
      have hHP : hull U A ⊆ₛ P := fun y hy => hPco y (Nat.lt_of_lt_of_le (hb y hy) (Nat.le_max_left _ _))
      have hHD : hull U A ⊆ₛ D := fun y hy => hDco y (Nat.lt_of_lt_of_le (hb y hy) (Nat.le_max_left _ _))
      have hxP : P x := hPco x (Nat.lt_of_lt_of_le (by omega) (Nat.le_max_right _ _))
      obtain ⟨B,hB,i,hifix,hfresh⟩ := fresh_copy hc he hex hH hP hD hHP hHD hk hm
      obtain ⟨p,hp,hpi⟩ := hh P B hP hB i
      have hfix : ∀ z, A z → p.f z = z := fun z hz =>
        (hpi z (hHP z (hull_contains U A z hz))).trans (hifix z (hull_contains U A z hz))
      have hlt := hn p hp hfix
      have hIn : D (p.f x) := hDco _ (Nat.lt_of_lt_of_le hlt (Nat.le_max_right _ _))
      exact hfresh x hxP hx (hpi x hxP ▸ hIn)

#print axioms fresh_copy
#print axioms bounded_orbit_iff_hull
#print axioms refine_cap
#print axioms bounded_hull_closed
#print axioms cofinal_hull_closed
#print axioms hull_idempotent
#print axioms amalgam_exact_left
#print axioms amalgam_exact_right
#print axioms amalgam_closed
#print axioms hull_equivariant
#print axioms hull_fixed_set

end ClosureOrbit71
