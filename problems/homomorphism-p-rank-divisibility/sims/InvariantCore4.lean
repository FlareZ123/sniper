import Std

namespace InvariantCore4

set_option linter.unusedSectionVars false

-- A small self-contained group interface; no imported unproved theorem.
class Laws (H : Type) extends Mul H, One H, Inv H where
  assoc : ∀ a b c : H, (a*b)*c = a*(b*c)
  left_one : ∀ a : H, 1*a = a
  right_one : ∀ a : H, a*1 = a
  left_inv : ∀ a : H, a⁻¹*a = 1
  right_inv : ∀ a : H, a*a⁻¹ = 1

variable {H G : Type} [Laws H] [Laws G]

@[simp] theorem one_mul (a : H) : 1*a = a := Laws.left_one a
@[simp] theorem mul_one (a : H) : a*1 = a := Laws.right_one a
@[simp] theorem inv_mul (a : H) : a⁻¹*a = 1 := Laws.left_inv a
@[simp] theorem mul_inv (a : H) : a*a⁻¹ = 1 := Laws.right_inv a

theorem assoc (a b c : H) : (a*b)*c = a*(b*c) := Laws.assoc a b c

theorem mul_left_cancel {a b c : H} (h : a*b = a*c) : b=c := by
  have t := congrArg (fun x => a⁻¹*x) h
  simpa [← assoc] using t

theorem mul_right_cancel {a b c : H} (h : a*c = b*c) : a=b := by
  have t := congrArg (fun x => x*c⁻¹) h
  simpa [assoc] using t

@[simp] theorem inv_one : (1 : H)⁻¹ = 1 := by
  simpa using inv_mul (1 : H)

@[simp] theorem inv_inv (a : H) : (a⁻¹)⁻¹ = a := by
  apply mul_right_cancel (c := a⁻¹)
  simp

@[simp] theorem inv_prod (a b : H) : (a*b)⁻¹ = b⁻¹*a⁻¹ := by
  apply mul_right_cancel (c := a*b)
  simp [assoc, ← assoc a⁻¹ a b]

def conj (a x : H) : H := (a*x)*a⁻¹

@[simp] theorem conj_one (a : H) : conj a 1 = 1 := by simp [conj]
@[simp] theorem one_conj (a : H) : conj 1 a = a := by simp [conj]

theorem conj_comp (a b x : H) : conj (a*b) x = conj a (conj b x) := by
  simp [conj, assoc]

theorem conj_prod (a x y : H) : conj a (x*y) = conj a x * conj a y := by
  unfold conj
  simp only [assoc]
  rw [← assoc a⁻¹ a (y*a⁻¹), inv_mul, one_mul]

theorem conj_inv (a x : H) : conj a x⁻¹ = (conj a x)⁻¹ := by
  apply mul_right_cancel (c := conj a x)
  rw [← conj_prod, inv_mul, conj_one, inv_mul]

theorem conj_of_commute {a x : H} (h : a*x=x*a) : conj a x=x := by
  simp [conj, h, assoc]

def Sub (E : H → Prop) : Prop := E 1 ∧ (∀ x y, E x → E y → E (x*y)) ∧ (∀ x, E x → E x⁻¹)
def Abelian (E : H → Prop) : Prop := ∀ x y, E x → E y → x*y=y*x

theorem sub_conj_iff {E : H → Prop} (hE : Sub E) {a x : H} (ha : E a) : E (conj a x) ↔ E x := by
  have hforward : ∀ y, E y → E (conj a⁻¹ y) := by
    intro y hy
    exact hE.2.1 _ _ (hE.2.1 _ _ (hE.2.2 _ ha) hy) (by simpa using ha)
  constructor
  · intro hx
    have hh := hforward _ hx
    rw [← conj_comp, inv_mul, one_conj] at hh
    exact hh
  · intro hx
    exact hE.2.1 _ _ (hE.2.1 _ _ ha hx) (hE.2.2 _ ha)

def IsHom (f : G → H) : Prop := f 1 = 1 ∧ ∀ g h, f (g*h)=f g*f h

def Core (E : H → Prop) (f : G → H) (x : H) : Prop := ∀ g : G, E (conj (f g) x)

theorem core_in_E {E : H → Prop} {f : G → H} (hf : IsHom f) {x : H} (hx : Core E f x) : E x := by
  simpa [hf.1] using hx 1

theorem core_sub {E : H → Prop} (hE : Sub E) (f : G → H) : Sub (Core E f) := by
  refine ⟨?_, ?_, ?_⟩
  · intro g; simpa using hE.1
  · intro x y hx hy g
    rw [conj_prod]
    exact hE.2.1 _ _ (hx g) (hy g)
  · intro x hx g
    rw [conj_inv]
    exact hE.2.2 _ (hx g)

theorem core_invariant {E : H → Prop} {f : G → H} (hf : IsHom f) {x : H} (hx : Core E f x) (h : G) : Core E f (conj (f h) x) := by
  intro g
  rw [← conj_comp, ← hf.2]
  exact hx (g*h)

def Twist (f z : G → H) : G → H := fun g => z g*f g

def Cocycle (f z : G → H) : Prop := z 1=1 ∧ ∀ g h, z (g*h)=z g*conj (f g) (z h)

theorem twist_hom {f z : G → H} (hf : IsHom f) (hz : Cocycle f z) : IsHom (Twist f z) := by
  constructor
  · simp [Twist, hf.1, hz.1]
  · intro g h
    unfold Twist
    rw [hf.2, hz.2]
    simp only [conj, assoc]
    rw [← assoc (f g)⁻¹ (f g) (f h), inv_mul, one_mul]

theorem twist_core {E : H → Prop} (hE : Sub E) {f z : G → H} (hz : ∀ g, E (z g)) (x : H) : Core E (Twist f z) x ↔ Core E f x := by
  constructor <;> intro hx g
  · have hh := hx g
    rw [Twist, conj_comp] at hh
    exact (sub_conj_iff hE (hz g)).1 hh
  · rw [Twist, conj_comp]
    exact (sub_conj_iff hE (hz g)).2 (hx g)

theorem twist_action {E : H → Prop} (hcomm : Abelian E) {f z : G → H} (hz : ∀ g, E (z g)) {x : H} (hx : Core E f x) (g : G) : conj (Twist f z g) x = conj (f g) x := by
  rw [Twist, conj_comp]
  exact conj_of_commute (hcomm _ _ (hz g) (hx g))

def ConjHom (e : H) (f : G → H) : G → H := fun g => conj e (f g)

theorem conjugate_hom (e : H) {f : G → H} (hf : IsHom f) : IsHom (ConjHom e f) := by
  constructor
  · simp [ConjHom, hf.1]
  · intro g h
    simp only [ConjHom, hf.2, conj_prod]

theorem conjugate_core {E : H → Prop} (hE : Sub E) (hcomm : Abelian E) {f : G → H} (hf : IsHom f) {e : H} (he : E e) (x : H) : Core E (ConjHom e f) x ↔ Core E f x := by
  have heinv := hE.2.2 _ he
  have key : E x → ∀ g, conj (ConjHom e f g) x = conj e (conj (f g) x) := by
    intro hx g
    change conj ((e*f g)*e⁻¹) x = conj e (conj (f g) x)
    rw [conj_comp, conj_comp, conj_of_commute (hcomm _ _ heinv hx)]
  constructor
  · intro hx
    have hex := core_in_E (conjugate_hom e hf) hx
    intro g
    exact (sub_conj_iff hE he).1 (by simpa only [key hex] using hx g)
  · intro hx g
    rw [key (core_in_E hf hx)]
    exact (sub_conj_iff hE he).2 (hx g)

theorem conjugate_action {E : H → Prop} (hE : Sub E) (hcomm : Abelian E) {f : G → H} (hf : IsHom f) {e x : H} (he : E e) (hx : Core E f x) (g : G) : conj (ConjHom e f g) x = conj (f g) x := by
  have hxe := core_in_E hf hx
  change conj ((e*f g)*e⁻¹) x = conj (f g) x
  rw [conj_comp, conj_comp, conj_of_commute (hcomm _ _ (hE.2.2 _ he) hxe)]
  exact conj_of_commute (hcomm _ _ he (hx g))

-- If a conjugation can be cancelled by a twist in E, then the conjugator belongs to the invariant core.
theorem stabilizer_forward {E : H → Prop} (hE : Sub E) {f z : G → H} {e : H} (he : E e) (hz : ∀ g, E (z g)) (h : ∀ g, z g*ConjHom e f g=f g) : Core E f e := by
  intro g
  have hh := h g
  change z g*((e*f g)*e⁻¹)=f g at hh
  have h1 := congrArg (fun x => x*e) hh
  have h2 : z g*(e*f g)=f g*e := by simpa [assoc, ← assoc (e*f g) e⁻¹ e] using h1
  have h3 := congrArg (fun x => x*(f g)⁻¹) h2
  have h4 : z g*e=conj (f g) e := by simpa [conj, assoc, ← assoc e (f g) (f g)⁻¹] using h3
  rw [← h4]
  exact hE.2.1 _ _ (hz g) he

-- The unique cancelling twist of a core element, written as an ordinary coboundary.
def Coboundary (f : G → H) (e : H) : G → H := fun g => e⁻¹*conj (f g) e

theorem coboundary_cocycle {f : G → H} (hf : IsHom f) (e : H) : Cocycle f (Coboundary f e) := by
  constructor
  · simp [Coboundary, hf.1]
  · intro g h
    unfold Coboundary
    rw [hf.2, conj_comp, conj_prod, conj_inv]
    simp only [assoc]
    rw [← assoc (conj (f g) e) (conj (f g) e)⁻¹ (conj (f g) (conj (f h) e)), mul_inv, one_mul]

theorem coboundary_core {E : H → Prop} (hE : Sub E) {f : G → H} (hf : IsHom f) {e : H} (he : Core E f e) (g : G) : Core E f (Coboundary f e g) := by
  exact (core_sub hE f).2.1 _ _ ((core_sub hE f).2.2 _ he) (core_invariant hf he g)

theorem stabilizer_backward {E : H → Prop} (hE : Sub E) (hcomm : Abelian E) {f : G → H} (hf : IsHom f) {e : H} (he : Core E f e) (g : G) : Coboundary f e g * ConjHom e f g = f g := by
  unfold Coboundary ConjHom
  rw [hcomm _ _ (hE.2.2 _ (core_in_E hf he)) (he g)]
  simp only [conj, assoc]
  rw [← assoc e⁻¹ e (f g*e⁻¹), inv_mul, one_mul]
  rw [← assoc (f g)⁻¹ (f g) e⁻¹, inv_mul, one_mul, mul_inv, mul_one]

theorem stabilizer_unique {f z w : G → H} {e : H}
    (hz : ∀ g, z g*ConjHom e f g=f g)
    (hw : ∀ g, w g*ConjHom e f g=f g) : z=w := by
  funext g
  apply mul_right_cancel (c := ConjHom e f g)
  exact (hz g).trans (hw g).symm

-- The numerical dimension bound for an injective-hull embedding.
theorem local_module_bound (n t s h z : Nat)
    (hquot : n*s ≤ t+n*h) (hz : z+s=t+h) : (n-1)*t ≤ n*z := by
  have hh := congrArg (fun x : Nat => n*x) hz
  simp only [Nat.mul_add] at hh
  have hnt : (n-1)*t ≤ n*t := Nat.mul_le_mul_right t (by omega)
  by_cases hn : n=0
  · simp [hn]
  · have hh2 : n*t=(n-1)*t+t := by
      calc
        n*_ = (n-1+1)*_ := by rw [show n-1+1=n by omega]
        _ = _ := by simp [Nat.add_mul]
    rw [hh2] at hh
    omega

theorem inflation_bound (n t u z0 z : Nat) (hu : u≤t)
    (hq : (n-1)*u≤n*z0) (hz : t-u+z0≤z) : (n-1)*t≤n*z := by
  have hh := Nat.mul_le_mul_left n hz
  have h1 : n*(t-u+z0)=n*(t-u)+n*z0 := Nat.mul_add ..
  rw [h1] at hh
  have h2 := Nat.mul_le_mul_right (t-u) (show n-1≤n by omega)
  have heq : (n-1)*t=(n-1)*(t-u)+(n-1)*u := by
    rw [← Nat.mul_add, show t-u+u=t by omega]
  rw [heq]
  omega

theorem orbit_rank_bound (n r t z e : Nat) (htr : t≤r)
    (hmodule : (n-1)*t≤n*z) (he : e+t=r+z) : (n-1)*r≤n*e := by
  by_cases hn : n=0
  · simp [hn]
  · have h1 : n*t=(n-1)*t+t := by
      calc
        n*_ = (n-1+1)*_ := by rw [show n-1+1=n by omega]
        _ = _ := by simp [Nat.add_mul]
    have h2 : n*r=(n-1)*r+r := by
      calc
        n*_ = (n-1+1)*_ := by rw [show n-1+1=n by omega]
        _ = _ := by simp [Nat.add_mul]
    have hh := congrArg (fun x : Nat => n*x) he
    simp only [Nat.mul_add] at hh
    rw [h1,h2] at hh
    omega

#print axioms core_invariant
#print axioms twist_hom
#print axioms twist_core
#print axioms twist_action
#print axioms conjugate_core
#print axioms conjugate_action
#print axioms stabilizer_forward
#print axioms coboundary_cocycle
#print axioms coboundary_core
#print axioms stabilizer_backward
#print axioms stabilizer_unique
#print axioms local_module_bound
#print axioms inflation_bound
#print axioms orbit_rank_bound

end InvariantCore4
