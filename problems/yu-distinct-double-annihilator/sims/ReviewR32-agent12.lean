import Std
open Lean.Grind

namespace Agent12
attribute [local instance] Semiring.natCast
set_option linter.unusedSimpArgs false

def Mask : Nat → Type
  | 0 => Unit
  | n+1 => Bool × Mask n

def wt : {n : Nat} → Mask n → Nat
  | 0, _ => 0
  | _+1, (b,s) => wt s + (if b then 1 else 0)

abbrev Vec (R : Type) (n : Nat) := Mask n → R

def E {R : Type} [CommRing R] : {n : Nat} → Vec R n → Vec R n
  | 0, _, _ => 0
  | _+1, f, (b,s) => E (fun s => f (b,s)) s + (if b then f (false,s) else 0)

def F {R : Type} [CommRing R] : {n : Nat} → Vec R n → Vec R n
  | 0, _, _ => 0
  | _+1, f, (b,s) => F (fun s => f (b,s)) s + (if b then 0 else f (true,s))

def Ew {R : Type} [CommRing R] (w : Nat → R) : {n : Nat} → Vec R n → Vec R n
  | 0, _, _ => 0
  | _+1, f, (b,s) => Ew (fun i => w (i+1)) (fun s => f (b,s)) s + (if b then w 0 * f (false,s) else 0)

def Fw {R : Type} [CommRing R] (w : Nat → R) : {n : Nat} → Vec R n → Vec R n
  | 0, _, _ => 0
  | _+1, f, (b,s) => Fw (fun i => w (i+1)) (fun s => f (b,s)) s + (if b then 0 else w 0 * f (true,s))

def comp : {n : Nat} → Mask n → Mask n
  | 0, _ => ()
  | _+1, (b,s) => (!b, comp s)

def D {R : Type} {n : Nat} (f : Vec R n) : Vec R n := fun s => f (comp s)

theorem E_add {R : Type} [CommRing R] (n : Nat) (f g : Vec R n) (s : Mask n) : E (fun s => f s + g s) s = E f s + E g s := by
  induction n with
  | zero => simp [E]; grind
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [E,ih] <;> grind

theorem F_add {R : Type} [CommRing R] (n : Nat) (f g : Vec R n) (s : Mask n) : F (fun s => f s + g s) s = F f s + F g s := by
  induction n with
  | zero => simp [F]; grind
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [F,ih] <;> grind

theorem E_zero {R : Type} [CommRing R] (n : Nat) (s : Mask n) : E (fun _ => (0:R)) s = 0 := by
  induction n with
  | zero => simp [E]
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [E,ih] <;> grind

theorem F_zero {R : Type} [CommRing R] (n : Nat) (s : Mask n) : F (fun _ => (0:R)) s = 0 := by
  induction n with
  | zero => simp [F]
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [F,ih] <;> grind

theorem FE_comm {R : Type} [CommRing R] (n : Nat) (f : Vec R n) (s : Mask n) :
  F (E f) s - E (F f) s = ((n:R) - 2 * (wt s : R)) * f s := by
  induction n with
  | zero => simp [E,F,wt]; grind
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp only [E,F,wt, Bool.false_eq_true, ite_false, ite_true, E_add, F_add, E_zero, F_zero] <;> simp [Semiring.natCast_succ, ih] <;> grind

theorem Ew_add {R : Type} [CommRing R] (w : Nat → R) (n : Nat) (f g : Vec R n) (s : Mask n) :
  Ew w (fun s => f s + g s) s = Ew w f s + Ew w g s := by
  induction n generalizing w with
  | zero => simp [Ew]; grind
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [Ew,ih] <;> grind

theorem Fw_add {R : Type} [CommRing R] (w : Nat → R) (n : Nat) (f g : Vec R n) (s : Mask n) :
  Fw w (fun s => f s + g s) s = Fw w f s + Fw w g s := by
  induction n generalizing w with
  | zero => simp [Fw]; grind
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [Fw,ih] <;> grind

theorem Ew_smul {R : Type} [CommRing R] (w : Nat → R) (n : Nat) (a : R) (f : Vec R n) (s : Mask n) :
  Ew w (fun s => a * f s) s = a * Ew w f s := by
  induction n generalizing w with
  | zero => simp [Ew]; grind
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [Ew,ih] <;> grind

theorem E_smul {R : Type} [CommRing R] (n : Nat) (a : R) (f : Vec R n) (s : Mask n) :
  E (fun s => a * f s) s = a * E f s := by
  induction n with
  | zero => simp [E]; grind
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [E,ih] <;> grind

theorem F_smul {R : Type} [CommRing R] (n : Nat) (a : R) (f : Vec R n) (s : Mask n) :
  F (fun s => a * f s) s = a * F f s := by
  induction n with
  | zero => simp [F]; grind
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [F,ih] <;> grind

theorem Ew_zero {R : Type} [CommRing R] (w : Nat → R) (n : Nat) (s : Mask n) : Ew w (fun _ => (0:R)) s = 0 := by
  induction n generalizing w with
  | zero => simp [Ew]
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [Ew,ih] <;> grind

theorem E_Ew_comm {R : Type} [CommRing R] (w : Nat → R) (n : Nat) (f : Vec R n) (s : Mask n) :
  E (Ew w f) s = Ew w (E f) s := by
  induction n generalizing w with
  | zero => simp [E,Ew]
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [E,Ew,E_add,Ew_add,E_smul,Ew_zero,E_zero,ih] <;> grind

theorem D_Ew {R : Type} [CommRing R] (w : Nat → R) (n : Nat) (f : Vec R n) (s : Mask n) :
  D (Ew w f) s = Fw w (D f) s := by
  induction n generalizing w with
  | zero => simp [Ew,Fw,D]
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b with
    | false =>
      have h := ih (fun i => w (i+1)) (fun s => f (true,s)) s
      change Ew (fun i => w (i+1)) (fun s => f (true,s)) (comp s) = Fw (fun i => w (i+1)) (fun s => f (true,comp s)) s at h
      simp [D,comp,Ew,Fw,h]
    | true =>
      have h := ih (fun i => w (i+1)) (fun s => f (false,s)) s
      change Ew (fun i => w (i+1)) (fun s => f (false,s)) (comp s) = Fw (fun i => w (i+1)) (fun s => f (false,comp s)) s at h
      simp [D,comp,Ew,Fw,h]

def homogeneous {R : Type} [CommRing R] {n : Nat} (d : Nat) (f : Vec R n) :=
  ∀ s, wt s ≠ d → f s = 0

theorem Ew_grade {R : Type} [CommRing R] (w : Nat → R) (n d : Nat) (f : Vec R n)
    (hf : homogeneous d f) : homogeneous (d+1) (Ew w f) := by
  induction n generalizing d w with
  | zero => intro s _; simp [Ew]
  | succ n ih =>
    intro s hs
    rcases s with ⟨b,s⟩
    cases b with
    | false =>
      have h : homogeneous d (fun s : Mask n => f (false,s)) := by
        intro s hs; apply hf; simpa [wt] using hs
      have hh := ih (fun i => w (i+1)) d (fun s => f (false,s)) h s
      simp [wt] at hs
      simp [Ew,hh hs]; grind
    | true =>
      cases d with
      | zero =>
        have h : (fun s : Mask n => f (true,s)) = fun _ => 0 := by
          funext s; apply hf; simp [wt]
        have hf0 : f (false,s) = 0 := by
          apply hf; simp [wt]; simpa [wt] using hs
        simp [Ew,h,Ew_zero,hf0]; grind
      | succ d =>
        have h : homogeneous d (fun s : Mask n => f (true,s)) := by
          intro s hs; apply hf; simpa [wt] using hs
        have hh := ih (fun i => w (i+1)) d (fun s => f (true,s)) h s
        simp [wt] at hs
        have hf0 : f (false,s) = 0 := by apply hf; simpa [wt] using hs
        simp [Ew,hh hs,hf0]; grind

theorem E_eq_Ew {R : Type} [CommRing R] (n : Nat) (f : Vec R n) (s : Mask n) :
  E f s = Ew (fun _ => (1:R)) f s := by
  induction n with
  | zero => simp [E,Ew]
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [E,Ew,ih] <;> grind

theorem E_grade {R : Type} [CommRing R] (n d : Nat) (f : Vec R n) (hf : homogeneous d f) :
    homogeneous (d+1) (E f) := by
  intro s hs; rw [E_eq_Ew]; exact Ew_grade (fun _ => 1) n d f hf s hs

theorem F_grade_zero {R : Type} [CommRing R] (n : Nat) (f : Vec R n) (hf : homogeneous 0 f) :
  ∀ s, F f s = 0 := by
  induction n with
  | zero => intro s; simp [F]
  | succ n ih =>
    intro s
    rcases s with ⟨b,s⟩
    have hfalse : homogeneous 0 (fun s : Mask n => f (false,s)) := by
      intro s hs; apply hf; simpa [wt] using hs
    have htrue : (fun s : Mask n => f (true,s)) = fun _ => 0 := by
      funext s; apply hf; simp [wt]
    have hval : f (true,s) = 0 := congrFun htrue s
    cases b <;> simp [F,ih _ hfalse,htrue,F_zero,hval] <;> grind

theorem F_grade {R : Type} [CommRing R] (n d : Nat) (f : Vec R n) (hf : homogeneous (d+1) f) :
    homogeneous d (F f) := by
  induction n generalizing d with
  | zero => intro s _; simp [F]
  | succ n ih =>
    intro s hs
    rcases s with ⟨b,s⟩
    cases b with
    | false =>
      have h : homogeneous (d+1) (fun s : Mask n => f (false,s)) := by
        intro s hs; apply hf; simpa [wt] using hs
      have hh := ih d (fun s => f (false,s)) h s
      simp [wt] at hs
      have hf1 : f (true,s) = 0 := by apply hf; simpa [wt] using hs
      simp [F,hh hs,hf1]; grind
    | true =>
      cases d with
      | zero =>
        have h : homogeneous 0 (fun s : Mask n => f (true,s)) := by
          intro s hs; apply hf; simpa [wt] using hs
        have h0 := F_grade_zero n (fun s => f (true,s)) h
        simp [F,h0]; grind
      | succ d =>
        have h : homogeneous (d+1) (fun s : Mask n => f (true,s)) := by
          intro s hs; apply hf; simpa [wt] using hs
        have hh := ih d (fun s => f (true,s)) h s
        simp [wt] at hs
        simp [F,hh hs]; grind

theorem FE_grade {R : Type} [CommRing R] (n d : Nat) (f : Vec R n) (hf : homogeneous d f) (s : Mask n) :
  F (E f) s = E (F f) s + ((n:R) - 2 * (d:R)) * f s := by
  have h := FE_comm n f s
  by_cases hs : wt s = d
  · rw [hs] at h; grind
  · have hz := hf s hs; grind

theorem negative_eigen_no {R : Type} [Field R] [IsCharP R 0] (n d c : Nat)
    (hc : 0 < c) (hd : 2*d ≤ n) (f : Vec R n) (hf : homogeneous d f)
    (he : ∀ s, E (F f) s = -(c:R) * f s) : f = fun _ => 0 := by
  have hc0 : (c:R) ≠ 0 := by
    intro h
    have hz := (IsCharP.natCast_eq_zero_iff (α:=R) 0 c).mp h
    omega
  induction d generalizing c f with
  | zero =>
    have hF : F f = fun _ => 0 := funext (F_grade_zero n f hf)
    funext s
    have hh := he s
    rw [hF, E_zero] at hh
    grind
  | succ d ih =>
    have hF := F_grade n d f hf
    have hfun : E (F f) = fun s => -(c:R) * f s := funext he
    have hEF (s : Mask n) := FE_grade n d (F f) hF s
    have hsc (s : Mask n) := F_smul n (-(c:R)) f s
    have hd' : 2*d ≤ n := by omega
    have hsplit : n = (n-2*d)+2*d := by omega
    have hcast : ((n-2*d : Nat):R) = (n:R) - 2*(d:R) := by
      have hh := congrArg (fun x : Nat => (x:R)) hsplit
      rw [Semiring.natCast_add, Semiring.natCast_mul] at hh
      grind
    have hh (s : Mask n) : E (F (F f)) s = -((c+(n-2*d) : Nat):R) * F f s := by
      have h := hEF s
      rw [hfun, F_smul] at h
      rw [Semiring.natCast_add, hcast]
      grind
    have hc' : 0 < c+(n-2*d) := by omega
    have hc'0 : ((c+(n-2*d):Nat):R) ≠ 0 := by
      intro h
      have h' := (IsCharP.natCast_eq_zero_iff (α:=R) 0 (c+(n-2*d))).mp h
      omega
    have hz : F f = fun _ => 0 := ih (c+(n-2*d)) hc' hd' (F f) hF hh hc'0
    funext s
    have h := he s
    rw [hz, E_zero] at h
    grind

theorem E_injective_below_middle {R : Type} [Field R] [IsCharP R 0] (n d : Nat)
    (hd : 2*d < n) (f : Vec R n) (hf : homogeneous d f) (he : E f = fun _ => 0) :
    f = fun _ => 0 := by
  have hsplit : n = (n-2*d)+2*d := by omega
  have hcast : ((n-2*d : Nat):R) = (n:R) - 2*(d:R) := by
    have hh := congrArg (fun x : Nat => (x:R)) hsplit
    rw [Semiring.natCast_add, Semiring.natCast_mul] at hh
    grind
  apply negative_eigen_no n d (n-2*d) (by omega) (by omega) f hf
  intro s
  have h := FE_grade n d f hf s
  rw [he,F_zero] at h
  rw [hcast]
  grind

theorem middle_E2_primitive {R : Type} [Field R] [IsCharP R 0] (m : Nat) (hm : 1 ≤ m)
    (p : Vec R (2*m+1)) (hp : homogeneous m p) (hE : E (E p) = fun _ => 0) :
    F p = fun _ => 0 := by
  have h1 (s : Mask (2*m+1)) : F (E p) s = E (F p) s + p s := by
    have h := FE_grade (2*m+1) m p hp s
    rw [Semiring.natCast_add, Semiring.natCast_mul] at h
    grind
  have h2 (s : Mask (2*m+1)) : F (E (E p)) s = E (F (E p)) s - E p s := by
    have h := FE_grade (2*m+1) (m+1) (E p) (E_grade _ _ p hp) s
    rw [Semiring.natCast_add, Semiring.natCast_mul, Semiring.natCast_succ] at h
    grind
  have h1f : F (E p) = fun s => E (F p) s + p s := funext h1
  have hEE : E (E (F p)) = fun _ => 0 := by
    funext s
    have h := h2 s
    rw [hE,F_zero,h1f,E_add] at h
    grind
  obtain ⟨d,rfl⟩ : ∃ d, m = d+1 := ⟨m-1, by omega⟩
  have hFp : homogeneous d (F p) := F_grade _ _ p hp
  have hEp : homogeneous (d+1) (E (F p)) := E_grade _ _ _ hFp
  have hz : E (F p) = fun _ => 0 := E_injective_below_middle _ _ (by omega) _ hEp hEE
  exact E_injective_below_middle _ _ (by omega) _ hFp hz

theorem middle_image_primitive {R : Type} [Field R] [IsCharP R 0] (m : Nat) (hm : 2 ≤ m)
    (g : Vec R (2*m+1)) (hg : homogeneous (m-1) g) (hq : F (F (E g)) = fun _ => 0) :
    F g = fun _ => 0 := by
  obtain ⟨d,rfl⟩ : ∃ d, m = d+2 := ⟨m-2, by omega⟩
  have hg1 : homogeneous (d+1) g := by
    have heq : d+2-1 = d+1 := by omega
    simpa [heq] using hg
  have hFg : homogeneous d (F g) := F_grade _ _ g hg1
  have h1 (s : Mask (2*(d+2)+1)) : F (E g) s = E (F g) s + 3*g s := by
    have h := FE_grade _ _ g hg1 s
    simp only [Semiring.natCast_succ, Semiring.natCast_add, Semiring.natCast_mul] at h
    grind
  have h1f : F (E g) = fun s => E (F g) s + 3*g s := funext h1
  apply negative_eigen_no _ d 8 (by decide) (by omega) _ hFg
  intro s
  have h := FE_grade _ _ (F g) hFg s
  have hh : F (F (E g)) s = 0 := congrFun hq s
  rw [h1f,F_add,F_smul] at hh
  simp only [Semiring.natCast_succ, Semiring.natCast_add, Semiring.natCast_mul] at h
  grind

theorem middle_image_ratio {R : Type} [Field R] [IsCharP R 0] (m : Nat) (hm : 2 ≤ m)
    (g : Vec R (2*m+1)) (hg : homogeneous (m-1) g) (hq : F (F (E g)) = fun _ => 0) :
    ∀ s, E (F (E g)) s = 3 * E g s := by
  have hF := middle_image_primitive m hm g hg hq
  have h1 (s : Mask (2*m+1)) : F (E g) s = 3*g s := by
    have h := FE_grade _ _ g hg s
    have heq : m = (m-1)+1 := by omega
    have hc := congrArg (fun x : Nat => (x:R)) heq
    rw [Semiring.natCast_add] at hc
    simp only [Semiring.natCast_add, Semiring.natCast_mul] at h
    rw [hF,E_zero] at h
    grind
  rw [funext h1]
  intro s
  exact E_smul _ _ _ _

def prodW {R : Type} [CommRing R] (w : Nat → R) : {n : Nat} → Mask n → R
  | 0, _ => 1
  | _+1, (b,s) => (if b then w 0 else 1) * prodW (fun i => w (i+1)) s

def scale {R : Type} [CommRing R] (w : Nat → R) {n : Nat} (f : Vec R n) : Vec R n :=
  fun s => prodW w s * f s

theorem Ew_scale {R : Type} [CommRing R] (w : Nat → R) (n : Nat) (f : Vec R n) (s : Mask n) :
  Ew w (scale w f) s = scale w (E f) s := by
  induction n generalizing w with
  | zero => simp [Ew,E,scale]; grind
  | succ n ih =>
    rcases s with ⟨b,s⟩
    let v := fun i => w (i+1)
    have hf0 : (fun s : Mask n => scale w f (false,s)) = scale v (fun s => f (false,s)) := by
      funext s; simp [scale,prodW,v]; grind
    have hf1 : (fun s : Mask n => scale w f (true,s)) = fun s => w 0 * scale v (fun s => f (true,s)) s := by
      funext s; simp [scale,prodW,v]; grind
    cases b with
    | false =>
      change Ew v (fun s => scale w f (false,s)) s + 0 = scale w (E f) (false,s)
      rw [hf0,ih]
      simp [scale,prodW,E,v]; grind
    | true =>
      change Ew v (fun s => scale w f (true,s)) s + w 0 * scale w f (false,s) = scale w (E f) (true,s)
      rw [hf1,Ew_smul,ih]
      simp [scale,prodW,E,v]; grind

theorem prodW_nonzero {R : Type} [Field R] (w : Nat → R) (n : Nat) (hw : ∀ i, i<n → w i ≠ 0) (s : Mask n) : prodW w s ≠ 0 := by
  induction n generalizing w with
  | zero => simp [prodW]; exact Ne.symm Field.zero_ne_one
  | succ n ih =>
    rcases s with ⟨b,s⟩
    have hp := ih (fun i => w (i+1)) (by intro i hi; exact hw _ (by omega)) s
    have h0 := hw 0 (by omega)
    cases b <;> simp [prodW] <;> grind

theorem scale_inverse {R : Type} [Field R] (w : Nat → R) (n : Nat) (hw : ∀ i, i<n → w i ≠ 0) (f : Vec R n) :
  scale w (fun s => f s / prodW w s) = f := by
  funext s
  unfold scale
  have h := prodW_nonzero w n hw s
  grind

theorem Ew_injective_nonzero {R : Type} [Field R] [IsCharP R 0] (w : Nat → R) (n d : Nat)
    (hw : ∀ i, i<n → w i ≠ 0) (hd : 2*d<n) (f : Vec R n) (hf : homogeneous d f)
    (he : Ew w f = fun _ => 0) : f = fun _ => 0 := by
  let g : Vec R n := fun s => f s / prodW w s
  have hg : homogeneous d g := by
    intro s hs; have h := hf s hs; unfold g; grind
  have hscale : scale w g = f := scale_inverse w n hw f
  have hE : E g = fun _ => 0 := by
    funext s
    have h := Ew_scale w n g s
    rw [hscale,he] at h
    unfold scale at h
    have hne := prodW_nonzero w n hw s
    grind
  have hz := E_injective_below_middle n d hd g hg hE
  funext s
  have h := congrFun hscale s
  rw [hz] at h
  unfold scale at h
  grind

-- Ordinary translation on multiaffine coefficient vectors (not squarefree
-- multiplication). The two constructions have different recursive rules.
def shift {R : Type} [CommRing R] (w : Nat → R) : {n : Nat} → Vec R n → Vec R n
  | 0, f, s => f s
  | _+1, f, (b,s) => shift (fun i => w (i+1)) (fun s => f (b,s)) s +
                    (if b then 0 else w 0 * shift (fun i => w (i+1)) (fun s => f (true,s)) s)

theorem shift_add {R : Type} [CommRing R] (w : Nat → R) (n : Nat) (f g : Vec R n) (s : Mask n) :
  shift w (fun s => f s + g s) s = shift w f s + shift w g s := by
  induction n generalizing w with
  | zero => rfl
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [shift,ih] <;> grind

theorem shift_smul {R : Type} [CommRing R] (w : Nat → R) (n : Nat) (a : R) (f : Vec R n) (s : Mask n) :
  shift w (fun s => a * f s) s = a * shift w f s := by
  induction n generalizing w with
  | zero => rfl
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [shift,ih] <;> grind

theorem shift_zero {R : Type} [CommRing R] (w : Nat → R) (n : Nat) (s : Mask n) : shift w (fun _ => (0:R)) s = 0 := by
  induction n generalizing w with
  | zero => rfl
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [shift,ih] <;> grind

theorem Fw_zero {R : Type} [CommRing R] (w : Nat → R) (n : Nat) (s : Mask n) : Fw w (fun _ => (0:R)) s = 0 := by
  induction n generalizing w with
  | zero => simp [Fw]
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [Fw,ih] <;> grind

theorem shift_high_grade {R : Type} [CommRing R] (w : Nat → R) (n d : Nat) (f : Vec R n)
    (hf : homogeneous d f) (s : Mask n) (hs : d ≤ wt s) : shift w f s = f s := by
  induction n generalizing w d with
  | zero => rfl
  | succ n ih =>
    rcases s with ⟨b,s⟩
    have hf0 : homogeneous d (fun s : Mask n => f (false,s)) := by
      intro s hs; apply hf; simpa [wt] using hs
    cases d with
    | zero =>
      have hf1 : (fun s : Mask n => f (true,s)) = fun _ => 0 := by
        funext s; apply hf; simp [wt]
      have hv : f (true,s)=0 := congrFun hf1 s
      cases b with
      | false => simp [shift,hf1,shift_zero,ih _ 0 _ hf0 s (by omega)]; grind
      | true => simp [shift,hf1,shift_zero,hv]; grind
    | succ d =>
      have hf1 : homogeneous d (fun s : Mask n => f (true,s)) := by
        intro s hs; apply hf; simpa [wt] using hs
      cases b with
      | false =>
        simp [wt] at hs
        have hs' : d ≤ wt s := by omega
        have hv : f (true,s)=0 := hf1 s (by omega)
        simp [shift,ih _ _ _ hf0 s hs,ih _ _ _ hf1 s hs',hv]; grind
      | true =>
        simp [wt] at hs
        have hs' : d ≤ wt s := by omega
        simp [shift,ih _ _ _ hf1 s hs']; grind

theorem Fw_shift_grade {R : Type} [CommRing R] (w : Nat → R) (n d : Nat) (f : Vec R n)
    (hf : homogeneous d f) (s : Mask n) : shift w (Fw w f) s = ((d:R)-(wt s:R))*shift w f s := by
  induction n generalizing w d with
  | zero =>
    cases d with
    | zero => simp [Fw,shift,wt]; grind
    | succ d =>
      have h := hf s (by simp [wt])
      simp [Fw,shift,wt,h]; grind
  | succ n ih =>
    rcases s with ⟨b,s⟩
    let v := fun i => w (i+1)
    have hf0 : homogeneous d (fun s : Mask n => f (false,s)) := by
      intro s hs; apply hf; simpa [wt] using hs
    have hs0 := ih v d _ hf0 s
    cases d with
    | zero =>
      have hf1 : (fun s : Mask n => f (true,s)) = fun _ => 0 := by
        funext s; apply hf; simp [wt]
      have hF1 : Fw v (fun _ : Mask n => (0:R)) = fun _ => 0 := funext (Fw_zero v n)
      cases b with
      | false =>
        simp only [shift,Fw,wt, Bool.false_eq_true,ite_false,ite_true,Nat.add_zero,Semiring.natCast_zero]
        rw [hf1,hF1,shift_add,shift_smul,shift_zero,shift_add,shift_zero]
        have h1 : (fun s : Mask n => (0:R)+0) = fun _ => 0 := by funext s; grind
        simp [h1,shift_zero] at *
        rw [hf1,shift_zero]
        change shift v (Fw v (fun z => f (false,z))) s + w 0 * 0 + w 0 * (0+0) = _
        rw [hs0]
        grind
      | true =>
        simp only [shift,Fw,wt,ite_true,Semiring.natCast_zero]
        rw [hf1,hF1,shift_add,shift_zero]
        grind
    | succ d =>
      have hf1 : homogeneous d (fun s : Mask n => f (true,s)) := by
        intro s hs; apply hf; simpa [wt] using hs
      have hs1 := ih v d _ hf1 s
      cases b with
      | false =>
        simp only [shift,Fw,wt, Bool.false_eq_true,ite_false,ite_true,Nat.add_zero,Semiring.natCast_succ]
        rw [shift_add,shift_smul,shift_add,shift_zero]
        change shift v (Fw v (fun z => f (false,z))) s + w 0 * shift v (fun z => f (true,z)) s +
          w 0 * (shift v (Fw v (fun z => f (true,z))) s + 0) = _
        rw [hs0,hs1]
        rw [Semiring.natCast_succ]
        grind
      | true =>
        simp only [shift,Fw,wt,ite_true,Semiring.natCast_succ]
        rw [shift_add,shift_zero]
        change shift v (Fw v (fun z => f (true,z))) s + 0 + 0 = _
        rw [hs1]
        grind

-- This is valid in characteristic zero and in characteristic p>d, including
-- both boundary primes in the manuscript. No division by a weight is used.
theorem shift_fixed {R : Type} [Field R] (w : Nat → R) (n d : Nat) (f : Vec R n)
    (hf : homogeneous d f) (hc : ∀ a : Nat, 0<a → a≤d → (a:R) ≠ 0)
    (hF : Fw w f = fun _ => 0) : shift w f = f := by
  funext s
  by_cases hs : d ≤ wt s
  · exact shift_high_grade w n d f hf s hs
  · have hs' : wt s < d := by omega
    have hz := hf s (by omega)
    have heq : d = (d-wt s)+wt s := by omega
    have hcast : ((d-wt s:Nat):R) = (d:R)-(wt s:R) := by
      have h := congrArg (fun x : Nat => (x:R)) heq
      rw [Semiring.natCast_add] at h
      grind
    have hne := hc (d-wt s) (by omega) (by omega)
    have h := Fw_shift_grade w n d f hf s
    rw [hF,shift_zero,←hcast] at h
    grind

theorem F_eq_Fw {R : Type} [CommRing R] (n : Nat) (f : Vec R n) (s : Mask n) :
  F f s = Fw (fun _ => (1:R)) f s := by
  induction n with
  | zero => simp [F,Fw]
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [F,Fw,ih] <;> grind

def lowerSum {R : Type} [CommRing R] : {n : Nat} → Vec R n → Vec R n
  | 0, f, s => f s
  | _+1, f, (b,s) => lowerSum (fun s => f (false,s)) s +
                    (if b then lowerSum (fun s => f (true,s)) s else 0)

def altLower {R : Type} [CommRing R] : {n : Nat} → Vec R n → Vec R n
  | 0, f, s => f s
  | _+1, f, (b,s) => altLower (fun s => f (false,s)) s -
                    (if b then altLower (fun s => f (true,s)) s else 0)

theorem lowerSum_add {R : Type} [CommRing R] (n : Nat) (f g : Vec R n) (s : Mask n) :
  lowerSum (fun s => f s + g s) s = lowerSum f s + lowerSum g s := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [lowerSum,ih] <;> grind

theorem altLower_add {R : Type} [CommRing R] (n : Nat) (f g : Vec R n) (s : Mask n) :
  altLower (fun s => f s + g s) s = altLower f s + altLower g s := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [altLower,ih] <;> grind

theorem lowerSum_zero {R : Type} [CommRing R] (n : Nat) (s : Mask n) : lowerSum (fun _ => (0:R)) s = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [lowerSum,ih] <;> grind

theorem altLower_zero {R : Type} [CommRing R] (n : Nat) (s : Mask n) : altLower (fun _ => (0:R)) s = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [altLower,ih] <;> grind

theorem lowerSum_low_grade {R : Type} [CommRing R] (n d : Nat) (f : Vec R n)
    (hf : homogeneous d f) (s : Mask n) (hs : wt s≤d) : lowerSum f s = f s := by
  induction n generalizing d with
  | zero => rfl
  | succ n ih =>
    rcases s with ⟨b,s⟩
    have hf0 : homogeneous d (fun s : Mask n => f (false,s)) := by intro s hs; apply hf; simpa [wt] using hs
    cases b with
    | false =>
      simp [wt] at hs
      simp [lowerSum,ih d _ hf0 s hs]; grind
    | true =>
      simp [wt] at hs
      obtain ⟨e,rfl⟩ : ∃ e, d=e+1 := ⟨d-1, by omega⟩
      have hf1 : homogeneous e (fun s : Mask n => f (true,s)) := by intro s hs; apply hf; simpa [wt] using hs
      have hs' : wt s ≤ e := by omega
      have hz := hf0 s (by omega)
      simp [lowerSum,ih _ _ hf0 s (by omega),ih _ _ hf1 s hs',hz]; grind

theorem altLower_low_grade {R : Type} [CommRing R] (n d : Nat) (f : Vec R n)
    (hf : homogeneous d f) (s : Mask n) (hs : wt s≤d) : altLower f s = (-1:R)^(wt s)*f s := by
  induction n generalizing d with
  | zero => simp [altLower,wt,Semiring.pow_zero]; grind
  | succ n ih =>
    rcases s with ⟨b,s⟩
    have hf0 : homogeneous d (fun s : Mask n => f (false,s)) := by intro s hs; apply hf; simpa [wt] using hs
    cases b with
    | false =>
      simp [wt] at hs
      simp [altLower,wt,ih d _ hf0 s hs]; grind
    | true =>
      simp [wt] at hs
      obtain ⟨e,rfl⟩ : ∃ e, d=e+1 := ⟨d-1, by omega⟩
      have hf1 : homogeneous e (fun s : Mask n => f (true,s)) := by intro s hs; apply hf; simpa [wt] using hs
      have hs' : wt s ≤ e := by omega
      have hz := hf0 s (by omega)
      simp [altLower,wt,ih _ _ hf0 s (by omega),ih _ _ hf1 s hs',hz,Semiring.pow_succ]; grind

theorem lowerSum_one_above {R : Type} [CommRing R] (n d : Nat) (f : Vec R n)
    (hf : homogeneous d f) (s : Mask n) (hs : wt s=d+1) : lowerSum f s = E f s := by
  induction n generalizing d with
  | zero => simp [wt] at hs
  | succ n ih =>
    rcases s with ⟨b,s⟩
    have hf0 : homogeneous d (fun s : Mask n => f (false,s)) := by intro s hs; apply hf; simpa [wt] using hs
    cases b with
    | false =>
      simp [wt] at hs
      simp [lowerSum,E,ih _ _ hf0 s hs]
    | true =>
      simp [wt] at hs
      have hlow := lowerSum_low_grade n d _ hf0 s (by omega)
      cases d with
      | zero =>
        have hf1 : (fun s : Mask n => f (true,s)) = fun _ => 0 := by funext s; apply hf; simp [wt]
        simp [lowerSum,E,hlow,hf1,lowerSum_zero,E_zero]; grind
      | succ d =>
        have hf1 : homogeneous d (fun s : Mask n => f (true,s)) := by intro s hs; apply hf; simpa [wt] using hs
        simp [lowerSum,E,hlow,ih _ _ hf1 s hs]; grind

theorem comp_weight {n : Nat} (s : Mask n) : wt (comp s)+wt s=n := by
  induction n with
  | zero => rfl
  | succ n ih => rcases s with ⟨b,s⟩; have h := ih s; cases b <;> simp [wt,comp] <;> omega

theorem altLower_upper {R : Type} [CommRing R] (n : Nat) (f : Vec R n) (s : Mask n) :
  altLower (shift (fun _ => 1) f) s = lowerSum f (comp s) := by
  induction n with
  | zero => cases s; rfl
  | succ n ih =>
    rcases s with ⟨b,s⟩
    have h0 := ih (fun s => f (false,s)) s
    have h1 := ih (fun s => f (true,s)) s
    have eq0 : (fun s : Mask n => shift (fun _ => 1) f (false,s)) =
      fun s => shift (fun _ => 1) (fun z => f (false,z)) s + shift (fun _ => 1) (fun z => f (true,z)) s := by
      funext s; simp [shift]; grind
    have eq1 : (fun s : Mask n => shift (fun _ => 1) f (true,s)) = shift (fun _ => 1) (fun z => f (true,z)) := by
      funext s; simp [shift]; grind
    cases b with
    | false =>
      simp only [altLower,comp,lowerSum,Bool.not_false,Bool.false_eq_true,ite_false,ite_true]
      rw [eq0,altLower_add,h0,h1]; grind
    | true =>
      simp only [altLower,comp,lowerSum,Bool.not_true,Bool.false_eq_true,ite_false,ite_true]
      rw [eq0,eq1,altLower_add,h0,h1]; grind

theorem primitive_complement {R : Type} [Field R] (m : Nat) (p : Vec R (2*m+1))
    (hp : homogeneous m p) (hc : ∀ a : Nat, 0<a → a≤m → (a:R) ≠ 0)
    (hF : F p = fun _ => 0) : D (E p) = fun s => (-1:R)^m * p s := by
  have hw : Fw (fun _ => (1:R)) p = fun _ => 0 := by
    funext s; rw [←F_eq_Fw]; exact congrFun hF s
  have hshift := shift_fixed (fun _ => 1) (2*m+1) m p hp hc hw
  funext s
  by_cases hs : wt s = m
  · have hc' : wt (comp s)=m+1 := by have h := comp_weight s; omega
    have h1 := altLower_upper (2*m+1) p s
    rw [hshift,lowerSum_one_above _ _ p hp _ hc'] at h1
    have h2 := altLower_low_grade (2*m+1) m p hp s (by omega)
    rw [hs] at h2
    unfold D
    grind
  · have h1 : p s=0 := hp s hs
    have hc' : wt (comp s)≠m+1 := by have h := comp_weight s; omega
    have h2 := E_grade (2*m+1) m p hp (comp s) hc'
    unfold D
    grind

theorem Fw_smul {R : Type} [CommRing R] (w : Nat → R) (n : Nat) (a : R) (f : Vec R n) (s : Mask n) :
  Fw w (fun s => a * f s) s = a * Fw w f s := by
  induction n generalizing w with
  | zero => simp [Fw]; grind
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [Fw,ih] <;> grind

theorem F_Fw_comm {R : Type} [CommRing R] (w : Nat → R) (n : Nat) (f : Vec R n) (s : Mask n) :
  F (Fw w f) s = Fw w (F f) s := by
  induction n generalizing w with
  | zero => simp [F,Fw]
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b <;> simp [F,Fw,F_add,Fw_add,F_smul,Fw_smul,F_zero,Fw_zero,ih] <;> grind

def totalW {R : Type} [CommRing R] (w : Nat → R) : Nat → R
  | 0 => 0
  | n+1 => w 0 + totalW (fun i => w (i+1)) n

def maskSum {R : Type} [CommRing R] (w : Nat → R) : {n : Nat} → Mask n → R
  | 0, _ => 0
  | _+1, (b,s) => (if b then w 0 else 0)+maskSum (fun i => w (i+1)) s

def H {R : Type} [CommRing R] (w : Nat → R) {n : Nat} (f : Vec R n) : Vec R n :=
  fun s => (totalW w n - 2*maskSum w s)*f s

theorem Fw_E_comm {R : Type} [CommRing R] (w : Nat → R) (n : Nat) (f : Vec R n) (s : Mask n) :
  Fw w (E f) s - E (Fw w f) s = H w f s := by
  induction n generalizing w with
  | zero => simp [Fw,E,H,totalW,maskSum]; grind
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b with
    | false =>
      have h := ih (fun i => w (i+1)) (fun s => f (false,s)) s
      simp [Fw,E,H,totalW,maskSum,Fw_add,E_add,E_smul,E_zero,Fw_zero] at h ⊢
      grind
    | true =>
      have h := ih (fun i => w (i+1)) (fun s => f (true,s)) s
      simp [Fw,E,H,totalW,maskSum,Fw_add,E_add,E_smul,E_zero,Fw_zero] at h ⊢
      grind

theorem F_H_comm {R : Type} [CommRing R] (w : Nat → R) (n : Nat) (f : Vec R n) (s : Mask n) :
  F (H w f) s - H w (F f) s = -2 * Fw w f s := by
  induction n generalizing w with
  | zero => simp [F,Fw,H,totalW,maskSum]; grind
  | succ n ih =>
    rcases s with ⟨b,s⟩
    let v := fun i => w (i+1)
    let a := totalW v n - 2*maskSum v s
    have eq0 : (fun s : Mask n => H w f (false,s)) = fun s => H v (fun z => f (false,z)) s + w 0 * f (false,s) := by
      funext s; simp [H,totalW,maskSum,v]; grind
    have eq1 : (fun s : Mask n => H w f (true,s)) = fun s => H v (fun z => f (true,z)) s + (-w 0) * f (true,s) := by
      funext s; simp [H,totalW,maskSum,v]; grind
    cases b with
    | false =>
      simp only [F,Fw,Bool.false_eq_true,ite_false,ite_true]
      rw [eq0,F_add,F_smul]
      have h : F (H v (fun z => f (false,z))) s - a*F (fun z => f (false,z)) s = -2*Fw v (fun z => f (false,z)) s := ih v _ s
      have hval : H w f (true,s)=(a-w 0)*f (true,s) := by simp [H,totalW,maskSum,a,v]; grind
      have hval2 : H w (F f) (false,s)=(a+w 0)*(F (fun z => f (false,z)) s+f (true,s)) := by simp [H,F,totalW,maskSum,a,v]; grind
      rw [hval,hval2]
      change F (H v (fun z => f (false,z))) s + w 0*F (fun z => f (false,z)) s +
        (a-w 0)*f (true,s) - (a+w 0)*(F (fun z => f (false,z)) s+f (true,s)) =
        -2*(Fw v (fun z => f (false,z)) s+w 0*f (true,s))
      grind
    | true =>
      simp only [F,Fw,ite_true]
      rw [eq1,F_add,F_smul]
      have h : F (H v (fun z => f (true,z))) s - a*F (fun z => f (true,z)) s = -2*Fw v (fun z => f (true,z)) s := ih v _ s
      have hval : H w (F f) (true,s)=(a-w 0)*F (fun z => f (true,z)) s := by simp [H,F,totalW,maskSum,a,v]; grind
      rw [hval]
      change F (H v (fun z => f (true,z))) s + -w 0*F (fun z => f (true,z)) s +0 - (a-w 0)*F (fun z => f (true,z)) s = -2*(Fw v (fun z => f (true,z)) s+0)
      grind

theorem maskSum_zero_weight {R : Type} [CommRing R] (w : Nat → R) (n : Nat) (s : Mask n) (h : wt s=0) : maskSum w s=0 := by
  induction n generalizing w with
  | zero => rfl
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b with
    | false => simp [wt] at h; simp [maskSum,ih _ _ h]; grind
    | true => simp [wt] at h

theorem maskSum_singleton {R : Type} [CommRing R] (w : Nat → R) (n : Nat) (s : Mask n) (h : wt s=1) : ∃ i<n, maskSum w s=w i := by
  induction n generalizing w with
  | zero => simp [wt] at h
  | succ n ih =>
    rcases s with ⟨b,s⟩
    cases b with
    | false =>
      simp [wt] at h
      obtain ⟨i,hi,he⟩ := ih (fun i => w (i+1)) s h
      refine ⟨i+1,by omega,?_⟩
      simp [maskSum,he]; grind
    | true =>
      simp [wt] at h
      have hz := maskSum_zero_weight (fun i => w (i+1)) n s (by omega)
      exact ⟨0,by omega,by simp [maskSum,hz] <;> grind⟩

theorem weight_slice_no_primitive {R : Type} [Field R] (w : Nat → R) (n d : Nat) (c : R)
    (hw : ∀ i j, i<n → j<n → i≠j → w i≠w j)
    (f : Vec R n) (hf : homogeneous (d+1) f)
    (hs : ∀ s, maskSum w s ≠ c → f s=0)
    (hF : F f = fun _ => 0) : f = fun _ => 0 := by
  induction n generalizing d w c with
  | zero => funext s; apply hf; simp [wt]
  | succ n ih =>
    let v := fun i => w (i+1)
    have hv : ∀ i j, i<n → j<n → i≠j → v i≠v j := by
      intro i j hi hj hij; exact hw _ _ (by omega) (by omega) (by omega)
    have hf0 : homogeneous (d+1) (fun s : Mask n => f (false,s)) := by intro s hs; apply hf; simpa [wt] using hs
    have hf1 : homogeneous d (fun s : Mask n => f (true,s)) := by intro s hs; apply hf; simpa [wt] using hs
    have hs0 : ∀ s : Mask n, maskSum v s≠c → f (false,s)=0 := by
      intro s h; apply hs; simp [maskSum,v]; grind
    have hs1 : ∀ s : Mask n, maskSum v s≠c-w 0 → f (true,s)=0 := by
      intro s h; apply hs; simp [maskSum,v]; grind
    have hF0 (s : Mask n) : F (fun z => f (false,z)) s+f (true,s)=0 := by
      have h := congrFun hF (false,s); simpa [F] using h
    have hF1 : F (fun z : Mask n => f (true,z)) = fun _ => 0 := by
      funext s; have h := congrFun hF (true,s); simp [F] at h; grind
    have hz1 : (fun s : Mask n => f (true,s))=fun _ => 0 := by
      cases d with
      | zero =>
        by_cases hc : c=w 0
        · have hz0 : (fun s : Mask n => f (false,s))=fun _ => 0 := by
            funext s
            by_cases hwt : wt s=1
            · obtain ⟨i,hi,he⟩ := maskSum_singleton v n s hwt
              apply hs0
              rw [he,hc]
              exact hw _ _ (by omega) (by omega) (by omega)
            · exact hf0 s hwt
          funext s
          have h := hF0 s
          rw [hz0,F_zero] at h
          grind
        · funext s
          by_cases hwt : wt s=0
          · have h := maskSum_zero_weight v n s hwt
            apply hs1; rw [h]; grind
          · exact hf1 s hwt
      | succ d => exact ih v d (c-w 0) hv _ hf1 hs1 hF1
    have hF0' : F (fun z : Mask n => f (false,z)) = fun _ => 0 := by
      funext s; have h := hF0 s; have h' := congrFun hz1 s; grind
    have hz0 := ih v d c hv _ hf0 hs0 hF0'
    funext s
    rcases s with ⟨b,s⟩
    cases b with
    | false => exact congrFun hz0 s
    | true => exact congrFun hz1 s

theorem Fw_grade_zero {R : Type} [CommRing R] (w : Nat → R) (n : Nat) (f : Vec R n) (hf : homogeneous 0 f) :
  ∀ s, Fw w f s = 0 := by
  induction n generalizing w with
  | zero => intro s; simp [Fw]
  | succ n ih =>
    intro s
    rcases s with ⟨b,s⟩
    have hfalse : homogeneous 0 (fun s : Mask n => f (false,s)) := by
      intro s hs; apply hf; simpa [wt] using hs
    have htrue : (fun s : Mask n => f (true,s)) = fun _ => 0 := by
      funext s; apply hf; simp [wt]
    have hval : f (true,s) = 0 := congrFun htrue s
    cases b <;> simp [Fw,ih (fun i => w (i+1)) _ hfalse,htrue,Fw_zero,hval] <;> grind

theorem Fw_grade {R : Type} [CommRing R] (w : Nat → R) (n d : Nat) (f : Vec R n) (hf : homogeneous (d+1) f) :
    homogeneous d (Fw w f) := by
  induction n generalizing d w with
  | zero => intro s _; simp [Fw]
  | succ n ih =>
    intro s hs
    rcases s with ⟨b,s⟩
    cases b with
    | false =>
      have h : homogeneous (d+1) (fun s : Mask n => f (false,s)) := by
        intro s hs; apply hf; simpa [wt] using hs
      have hh := ih (fun i => w (i+1)) d (fun s => f (false,s)) h s
      simp [wt] at hs
      have hf1 : f (true,s) = 0 := by apply hf; simpa [wt] using hs
      simp [Fw,hh hs,hf1]; grind
    | true =>
      cases d with
      | zero =>
        have h : homogeneous 0 (fun s : Mask n => f (true,s)) := by
          intro s hs; apply hf; simpa [wt] using hs
        have h0 := Fw_grade_zero (fun i => w (i+1)) n (fun s => f (true,s)) h
        simp [Fw,h0]; grind
      | succ d =>
        have h : homogeneous (d+1) (fun s : Mask n => f (true,s)) := by
          intro s hs; apply hf; simpa [wt] using hs
        have hh := ih (fun i => w (i+1)) d (fun s => f (true,s)) h s
        simp [wt] at hs
        simp [Fw,hh hs]; grind

theorem weighted_obstruction {R : Type} [Field R] (w : Nat → R) (m : Nat) (hm : 2≤m)
    (h2 : (2:R)≠0) (h3 : (3:R)≠0)
    (hw : ∀ i j, i<2*m+1 → j<2*m+1 → i≠j → w i≠w j)
    (g : Vec R (2*m+1)) (hg : homogeneous (m-1) g)
    (hF : F g = fun _ => 0) (ht : Fw w (E g) = fun _ => 0) : g = fun _ => 0 := by
  obtain ⟨d,rfl⟩ : ∃ d, m=d+2 := ⟨m-2,by omega⟩
  have hg1 : homogeneous (d+1) g := by simpa [show d+2-1=d+1 by omega] using hg
  have hFwgrade : homogeneous d (Fw w g) := Fw_grade w _ d g hg1
  have h1 (s : Mask (2*(d+2)+1)) : E (Fw w g) s + H w g s=0 := by
    have h := Fw_E_comm w _ g s
    rw [ht] at h
    grind
  have h1f : (fun s => E (Fw w g) s + H w g s) = fun _ => 0 := funext h1
  have hFg : F (Fw w g) = fun _ => 0 := by
    funext s; rw [F_Fw_comm,hF,Fw_zero]
  have h2f : Fw w g = fun _ => 0 := by
    funext s
    have hh : F (fun s => E (Fw w g) s + H w g s) s=0 := by rw [h1f,F_zero]
    rw [F_add] at hh
    have hFE := FE_grade _ _ (Fw w g) hFwgrade s
    rw [hFg,E_zero] at hFE
    simp only [Semiring.natCast_add,Semiring.natCast_mul] at hFE
    have hFH := F_H_comm w _ g s
    rw [hF] at hFH
    have hh0 : H w (fun _ : Mask (2*(d+2)+1) => (0:R)) s=0 := by unfold H; grind
    rw [hh0] at hFH
    grind
  apply weight_slice_no_primitive w _ d (totalW w (2*(d+2)+1)/2) hw g hg1 _ hF
  intro s hs
  have h := h1 s
  rw [h2f,E_zero] at h
  unfold H at h
  grind

theorem F_scale {R : Type} [CommRing R] (w : Nat → R) (n : Nat) (f : Vec R n) (s : Mask n) :
  F (scale w f) s = scale w (Fw w f) s := by
  induction n generalizing w with
  | zero => simp [F,Fw,scale]; grind
  | succ n ih =>
    rcases s with ⟨b,s⟩
    let v := fun i => w (i+1)
    have hf0 : (fun s : Mask n => scale w f (false,s)) = scale v (fun s => f (false,s)) := by
      funext s; simp [scale,prodW,v]; grind
    have hf1 : (fun s : Mask n => scale w f (true,s)) = fun s => w 0 * scale v (fun s => f (true,s)) s := by
      funext s; simp [scale,prodW,v]; grind
    cases b with
    | false =>
      change F (fun s => scale w f (false,s)) s + scale w f (true,s) = scale w (Fw w f) (false,s)
      rw [hf0,ih]
      simp [scale,prodW,Fw,v]; grind
    | true =>
      change F (fun s => scale w f (true,s)) s + 0 = scale w (Fw w f) (true,s)
      rw [hf1,F_smul,ih]
      simp [scale,prodW,Fw,v]; grind

def stretch {R : Type} [Field R] (w : Nat → R) {n : Nat} (f : Vec R n) : Vec R n := fun s => f s / prodW w s

theorem stretch_grade {R : Type} [Field R] (w : Nat → R) (n d : Nat) (f : Vec R n) (hf : homogeneous d f) :
  homogeneous d (stretch w f) := by
  intro s hs; have h := hf s hs; unfold stretch; grind

theorem scale_inj {R : Type} [Field R] (w : Nat → R) (n : Nat) (hw : ∀ i, i<n → w i≠0)
    (f g : Vec R n) (h : scale w f=scale w g) : f=g := by
  funext s; have hh := congrFun h s; have hn := prodW_nonzero w n hw s
  unfold scale at hh
  grind

theorem stretch_Ew {R : Type} [Field R] (w : Nat → R) (n : Nat) (hw : ∀ i, i<n → w i≠0) (f : Vec R n) :
  E (stretch w f)=stretch w (Ew w f) := by
  apply scale_inj w n hw
  have hr : scale w (stretch w (Ew w f)) = Ew w f := scale_inverse w n hw (Ew w f)
  rw [hr]
  funext s
  have h := Ew_scale w n (stretch w f) s
  have hscale : scale w (stretch w f) = f := scale_inverse w n hw f
  rw [hscale] at h
  exact h.symm

theorem stretch_F {R : Type} [Field R] (w : Nat → R) (n : Nat) (hw : ∀ i, i<n → w i≠0) (f : Vec R n) :
  Fw w (stretch w f)=stretch w (F f) := by
  apply scale_inj w n hw
  have hr : scale w (stretch w (F f)) = F f := scale_inverse w n hw (F f)
  rw [hr]
  funext s
  have h := F_scale w n (stretch w f) s
  have hscale : scale w (stretch w f) = f := scale_inverse w n hw f
  rw [hscale] at h
  exact h.symm

theorem stretch_zero {R : Type} [Field R] (w : Nat → R) (n : Nat) : stretch w (fun _ : Mask n => (0:R)) = fun _ => 0 := by
  funext s; unfold stretch; grind

theorem stretch_inj_zero {R : Type} [Field R] (w : Nat → R) (n : Nat) (hw : ∀ i, i<n → w i≠0)
    (f : Vec R n) (h : stretch w f=fun _ => 0) : f=fun _ => 0 := by
  have hh : scale w (stretch w f)=f := scale_inverse w n hw f
  rw [h] at hh
  funext s; have hv := congrFun hh s; unfold scale at hv; grind

-- Exact degree-k statement in the monomial coefficient basis of the
-- squarefree algebra, with m=k+1. Ew w is multiplication by u, E by e.
def R32Witness {R : Type} [CommRing R] (w : Nat → R) (m : Nat) (f : Vec R (2*m+1)) : Prop :=
  homogeneous (m-1) f ∧
  Ew w (Ew w (E f)) = (fun _ => 0) ∧
  Ew w (E (E f)) = (fun _ => 0)

theorem R32_complement_reduction {R : Type} [CommRing R] (w : Nat → R) (m : Nat) (f : Vec R (2*m+1))
    (hf : R32Witness w m f) :
  F (D (E (Ew w f))) = (fun _ => 0) ∧ Fw w (D (E (Ew w f))) = (fun _ => 0) := by
  obtain ⟨_,hu,he⟩ := hf
  have hc (z : Vec R (2*m+1)) : E (Ew w z)=Ew w (E z) := funext (E_Ew_comm w _ z)
  have hd (z : Vec R (2*m+1)) : D (E z)=F (D z) := by
    funext s
    have h := D_Ew (fun _ => (1:R)) _ z s
    have hE : E z=Ew (fun _ => (1:R)) z := funext (E_eq_Ew _ z)
    rw [hE,F_eq_Fw]
    exact h
  have hdw (z : Vec R (2*m+1)) : D (Ew w z)=Fw w (D z) := funext (D_Ew w _ z)
  constructor
  · rw [←hd,hc,hc,he]; rfl
  · rw [←hdw,hc,hu]; rfl

theorem R32_primitive_reduction_char0 {R : Type} [Field R] [IsCharP R 0] (w : Nat → R) (m : Nat) (hm : 1≤m)
    (f : Vec R (2*m+1)) (hf : R32Witness w m f) :
    homogeneous m (Ew w f) ∧ F (Ew w f) = (fun _ => 0) ∧ Fw w (Ew w f) = (fun _ => 0) := by
  obtain ⟨hg,hu,he⟩ := hf
  have hc (z : Vec R (2*m+1)) : E (Ew w z)=Ew w (E z) := funext (E_Ew_comm w _ z)
  have hgrade : homogeneous m (Ew w f) := by
    have h := Ew_grade w _ (m-1) f hg
    simpa [show m-1+1=m by omega] using h
  have hEE : E (E (Ew w f))=fun _ => 0 := by rw [hc,hc,he]
  have hF := middle_E2_primitive m hm _ hgrade hEE
  have hU : Ew w (E (Ew w f))=fun _ => 0 := by rw [hc,hu]
  have hcNat : ∀ a : Nat, 0<a → a≤m → (a:R)≠0 := by
    intro a ha _ hz
    have h := (IsCharP.natCast_eq_zero_iff (α:=R) 0 a).mp hz
    omega
  have hD := primitive_complement m (Ew w f) hgrade hcNat hF
  have hFw : Fw w (D (E (Ew w f)))=fun _ => 0 := by
    have hdw (z : Vec R (2*m+1)) : D (Ew w z)=Fw w (D z) := funext (D_Ew w _ z)
    rw [←hdw,hU]; rfl
  have hsign : (-1:R)^m≠0 := by
    intro h
    have h' := Field.of_pow_eq_zero (-1:R) m h
    have hz := Field.zero_ne_one (α:=R)
    grind
  refine ⟨hgrade,hF,?_⟩
  rw [hD] at hFw
  funext s
  have h := congrFun hFw s
  rw [Fw_smul] at h
  grind

-- Exact residual analytic obligation isolated: the primitive reciprocal
-- second-moment identity. Everything else in the full-support char-zero
-- theorem is proved in the actual arbitrary-dimensional squarefree model.
theorem R32_full_support_from_primitive_moment {R : Type} [Field R] [IsCharP R 0] (w : Nat → R) (m : Nat)
    (hm : 2≤m) (hw : ∀ i, i<2*m+1 → w i≠0)
    (hwd : ∀ i j, i<2*m+1 → j<2*m+1 → i≠j → w i≠w j)
    (moment : ∀ p : Vec R (2*m+1), homogeneous m p → F p=(fun _ => 0) → Fw w p=(fun _ => 0) →
       F (F (stretch w p))=(fun _ => 0))
    (f : Vec R (2*m+1)) (hf : R32Witness w m f) : f=fun _ => 0 := by
  obtain ⟨hp,hFp,hFtp⟩ := R32_primitive_reduction_char0 w m (by omega) f hf
  have hq := moment (Ew w f) hp hFp hFtp
  let g := stretch w f
  have hEg : E g=stretch w (Ew w f) := stretch_Ew w _ hw f
  have hFg : F g=fun _ => 0 := by
    apply middle_image_primitive m hm g (stretch_grade w _ _ f hf.1)
    rw [hEg]; exact hq
  have hFtg : Fw w (E g)=fun _ => 0 := by
    rw [hEg,stretch_F w _ hw,hFp,stretch_zero]
  have h2 : (2:R)≠0 := by
    intro h; have h' := (IsCharP.natCast_eq_zero_iff (α:=R) 0 2).mp (by simpa [Semiring.natCast_eq_ofNat] using h); omega
  have h3 : (3:R)≠0 := by
    intro h; have h' := (IsCharP.natCast_eq_zero_iff (α:=R) 0 3).mp (by simpa [Semiring.natCast_eq_ofNat] using h); omega
  have hz := weighted_obstruction w m hm h2 h3 hwd g (stretch_grade w _ _ f hf.1) hFg hFtg
  exact stretch_inj_zero w _ hw f hz

#print axioms FE_comm
#print axioms E_injective_below_middle
#print axioms primitive_complement
#print axioms shift_fixed
#print axioms weighted_obstruction
#print axioms R32_complement_reduction
#print axioms R32_primitive_reduction_char0
#print axioms R32_full_support_from_primitive_moment

end Agent12
