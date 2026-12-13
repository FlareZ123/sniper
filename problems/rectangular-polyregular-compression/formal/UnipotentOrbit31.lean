import Std

/-! Supporting identities for the finite unipotent-orbit quotient theorem.
This checks action-on-image equality, local commuting inventories, and the
abstract gauge telescope. The rational linear-algebra, polynomial
interchange argument, finiteness decision, and transducer synthesis are proved
in the manuscript. -/
namespace UnipotentOrbit31

variable {V : Type}

def onImage (M : V → V) (x : V) : Prop := ∃ y, M y = x

theorem image_eq_iff (M f g : V → V) :
    (∀ x, f (M x) = g (M x)) ↔
    (∀ y, onImage M y → f y = g y) := by
  constructor
  · intro h y hy
    obtain ⟨x, rfl⟩ := hy
    exact h x
  · intro h x
    exact h (M x) ⟨x, rfl⟩

-- An edge identity gives an inclusion of the transported target image.
theorem edge_image_subset (M N C W : V → V)
    (edge : ∀ x, M (C x) = W (N x)) :
    ∀ x, onImage N x → onImage M (W x) := by
  intro x hx
  obtain ⟨y, rfl⟩ := hx
  exact ⟨C y, edge y⟩

-- Local commutation suffices on an invariant image, not the ambient space.
def eval (fs : List (V → V)) (x : V) : V :=
  match fs with
  | [] => x
  | f :: rest => f (eval rest x)

variable (E : V → Prop) (ok : (V → V) → Prop)
variable (stable : ∀ f, ok f → ∀ x, E x → E (f x))
variable (comm : ∀ f g, ok f → ok g → ∀ x, E x → f (g x) = g (f x))

include stable in
theorem eval_stable (fs : List (V → V))
    (hs : ∀ f, f ∈ fs → ok f) (x : V) (hx : E x) : E (eval fs x) := by
  induction fs with
  | nil => exact hx
  | cons f rest ih =>
    exact stable f (hs f (by simp)) _
      (ih (fun g hg => hs g (by simp [hg])))

include stable comm in
theorem perm_eval (fs gs : List (V → V)) (h : fs.Perm gs)
    (hs : ∀ f, f ∈ fs → ok f) (x : V) (hx : E x) :
    eval fs x = eval gs x := by
  induction h with
  | nil => rfl
  | cons f h ih =>
    simp only [eval]
    rw [ih (fun g hg => hs g (by simp [hg]))]
  | swap f g rest =>
    simp only [eval]
    exact comm g f (hs g (by simp)) (hs f (by simp)) _
      (eval_stable E ok stable rest
        (fun h hh => hs h (by simp [hh])) x hx)
  | trans h1 h2 ih1 ih2 =>
    rw [ih1 hs]
    exact ih2 (fun f hf => hs f (h1.mem_iff.mpr hf))

-- Gauge telescope in an abstract group; no global commutation assumption.
variable {M S A : Type} (mul : M → M → M) (one : M) (inv : M → M)
variable (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
variable (leftId : ∀ a, mul one a = a) (rightId : ∀ a, mul a one = a)
variable (leftInv : ∀ a, mul (inv a) a = one)
variable (rightInv : ∀ a, mul a (inv a) = one)
variable (step : S → A → S) (W : S → A → M) (G : S → M)

def walk (s : S) : List A → S
  | [] => s
  | a :: w => walk (step s a) w

def prodWalk (s : S) : List A → M
  | [] => one
  | a :: w => mul (W s a) (prodWalk (step s a) w)

def gauge (s : S) (a : A) : M :=
  mul (mul (G s) (W s a)) (inv (G (step s a)))

include assoc leftId rightId leftInv rightInv in
theorem gauge_telescope (s : S) (w : List A) :
    prodWalk mul one step (gauge mul inv step W G) s w =
    mul (mul (G s) (prodWalk mul one step W s w)) (inv (G (walk step s w))) := by
  induction w generalizing s with
  | nil => simp [prodWalk, walk, rightId, rightInv]
  | cons a w ih =>
    simp only [prodWalk, walk, gauge]
    rw [ih]
    simp only [assoc]
    rw [← assoc (inv (G (step s a))) (G (step s a))
      (mul (prodWalk mul one step W (step s a) w)
        (inv (G (walk step (step s a) w)))), leftInv, leftId]

#print axioms image_eq_iff
#print axioms edge_image_subset
#print axioms eval_stable
#print axioms perm_eval
#print axioms gauge_telescope
end UnipotentOrbit31
