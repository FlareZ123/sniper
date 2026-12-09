import Std

/-! Nonabelian cocycle identities used in the filtered wreath construction.
We use explicit group-operation structures rather than Mathlib.  All
group axioms below are local structure fields, not global axioms. -/
namespace WreathGroupBridge39

universe u v w

structure GroupOps (α : Type u) where
  one : α
  mul : α → α → α
  inv : α → α
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  one_mul : ∀ a, mul one a = a
  mul_one : ∀ a, mul a one = a
  inv_mul : ∀ a, mul (inv a) a = one
  mul_inv : ∀ a, mul a (inv a) = one

namespace GroupOps

variable {α : Type u} (G : GroupOps α)

theorem left_cancel {a b c : α} (h : G.mul a b = G.mul a c) :
    b = c := by
  have hh := congrArg (G.mul (G.inv a)) h
  simpa only [← G.assoc, G.inv_mul, G.one_mul] using hh

theorem right_cancel {a b c : α} (h : G.mul b a = G.mul c a) :
    b = c := by
  have hh := congrArg (fun x => G.mul x (G.inv a)) h
  simpa only [G.assoc, G.mul_inv, G.mul_one] using hh

theorem solve_right {a b c : α} (h : G.mul a b = c) :
    a = G.mul c (G.inv b) := by
  have hh := congrArg (fun x => G.mul x (G.inv b)) h
  simpa only [G.assoc, G.mul_inv, G.mul_one] using hh

theorem inv_one : G.inv G.one = G.one := by
  simpa only [G.mul_one] using G.inv_mul G.one

theorem inv_unique {a b : α} (h : G.mul a b = G.one) :
    b = G.inv a := by
  apply G.left_cancel (a := a)
  rw [h, G.mul_inv]

theorem inv_inv (a : α) : G.inv (G.inv a) = a := by
  exact (G.inv_unique (G.inv_mul a)).symm

theorem inv_prod (a b : α) :
    G.inv (G.mul a b) = G.mul (G.inv b) (G.inv a) := by
  apply Eq.symm
  apply G.inv_unique
  rw [G.assoc, ← G.assoc b (G.inv b), G.mul_inv, G.one_mul, G.mul_inv]

theorem cancel_mid (a b c : α) :
    G.mul (G.mul a (G.inv b)) (G.mul b c) = G.mul a c := by
  rw [G.assoc, ← G.assoc (G.inv b) b, G.inv_mul, G.one_mul]

theorem left_inv_mul (a b : α) :
    G.mul (G.inv a) (G.mul a b) = b := by
  rw [← G.assoc, G.inv_mul, G.one_mul]

theorem mul_left_inv (a b : α) :
    G.mul a (G.mul (G.inv a) b) = b := by
  rw [← G.assoc, G.mul_inv, G.one_mul]

end GroupOps

section Regular

variable {J : Type u} {A : Type v} (G : GroupOps J) (K : GroupOps A)

def Cocycle (z : J → J → A) : Prop :=
  ∀ g h w, z (G.mul g h) w =
    K.mul (z g w) (z h (G.mul (G.inv g) w))

def principal (d : J → A) (g w : J) : A :=
  K.mul (d w) (K.inv (d (G.mul (G.inv g) w)))

def labels (z : J → J → A) (w : J) : A := z w w

theorem cocycle_one (z : J → J → A) (hz : Cocycle G K z) (w : J) :
    z G.one w = K.one := by
  have h := hz G.one G.one w
  rw [G.one_mul, G.inv_one, G.one_mul] at h
  apply K.left_cancel (a := z G.one w)
  rw [← h, K.mul_one]

theorem principal_cocycle (d : J → A) : Cocycle G K (principal G K d) := by
  intro g h w
  unfold principal
  rw [G.inv_prod, G.assoc]
  exact (K.cancel_mid _ _ _).symm

theorem reconstruct (z : J → J → A) (hz : Cocycle G K z) :
    principal G K (labels z) = z := by
  funext g w
  unfold principal labels
  have h := hz g (G.mul (G.inv g) w) w
  rw [G.mul_left_inv] at h
  exact (K.solve_right h.symm).symm

theorem labels_normalized (z : J → J → A) (hz : Cocycle G K z) :
    labels z G.one = K.one := cocycle_one G K z hz G.one

theorem labels_principal (d : J → A) (hd : d G.one = K.one) :
    labels (principal G K d) = d := by
  funext w
  unfold labels principal
  rw [G.inv_mul, hd, K.inv_one, K.mul_one]

/- Actual inverse parameterizations of the full cocycle set, with no
commutativity assumption on the coefficient group A. -/
def cocycleToLabels (z : {z : J → J → A // Cocycle G K z}) :
    {d : J → A // d G.one = K.one} :=
  ⟨labels z.val, labels_normalized G K z.val z.property⟩

def labelsToCocycle (d : {d : J → A // d G.one = K.one}) :
    {z : J → J → A // Cocycle G K z} :=
  ⟨principal G K d.val, principal_cocycle G K d.val⟩

theorem inverse_left : Function.LeftInverse (labelsToCocycle G K)
    (cocycleToLabels G K) := by
  intro z
  apply Subtype.ext
  exact reconstruct G K z.val z.property

theorem inverse_right : Function.RightInverse (labelsToCocycle G K)
    (cocycleToLabels G K) := by
  intro d
  apply Subtype.ext
  exact labels_principal G K d.val d.property

end Regular

section Induced

variable {N : Type u} {D : Type v} {Ω : Type w}
  (G : GroupOps N) (K : GroupOps D)

structure Action (G : GroupOps N) (Ω : Type w) where
  act : N → Ω → Ω
  one_act : ∀ w, act G.one w = w
  mul_act : ∀ g h w, act (G.mul g h) w = act g (act h w)

variable (X : Action G Ω)

def stepBack (g : N) (w : Ω) : Ω := X.act (G.inv g) w

theorem back_mul (g h : N) (w : Ω) :
    stepBack G X (G.mul g h) w =
      stepBack G X h (stepBack G X g w) := by
  unfold stepBack
  rw [G.inv_prod, X.mul_act]

theorem forward_back (g : N) (w : Ω) :
    X.act g (stepBack G X g w) = w := by
  unfold stepBack
  rw [← X.mul_act, G.mul_inv, X.one_act]

def stabilizer (w0 : Ω) (g : N) : Prop := X.act g w0 = w0

def middle (d : Ω → N) (g : N) (w : Ω) : N :=
  G.mul (G.mul (G.inv (d w)) g) (d (stepBack G X g w))

theorem middle_stabilizes (w0 : Ω) (d : Ω → N)
    (hd : ∀ w, X.act (d w) w0 = w) (g : N) (w : Ω) :
    stabilizer G X w0 (middle G X d g w) := by
  unfold stabilizer middle
  rw [X.mul_act, X.mul_act, hd, forward_back]
  calc
    X.act (G.inv (d w)) w = X.act (G.inv (d w)) (X.act (d w) w0) :=
      congrArg (X.act (G.inv (d w))) (hd w).symm
    _ = w0 := by rw [← X.mul_act, G.inv_mul, X.one_act]

theorem middle_product (d : Ω → N) (g h : N) (w : Ω) :
    middle G X d (G.mul g h) w =
      G.mul (middle G X d g w)
        (middle G X d h (stepBack G X g w)) := by
  unfold middle
  rw [back_mul]
  simp only [G.assoc]
  rw [← G.assoc (d (stepBack G X g w))
      (G.inv (d (stepBack G X g w))), G.mul_inv, G.one_mul]

def lift (d : Ω → N) (b : Ω → D) (eta : N → D) (g : N) (w : Ω) : D :=
  K.mul (K.mul (b w) (eta (middle G X d g w)))
    (K.inv (b (stepBack G X g w)))

theorem lift_cocycle (w0 : Ω) (d : Ω → N)
    (hd : ∀ w, X.act (d w) w0 = w)
    (b : Ω → D) (eta : N → D)
    (hη : ∀ x y, stabilizer G X w0 x → stabilizer G X w0 y →
      eta (G.mul x y) = K.mul (eta x) (eta y))
    (g h : N) (w : Ω) :
    lift G K X d b eta (G.mul g h) w =
      K.mul (lift G K X d b eta g w)
        (lift G K X d b eta h (stepBack G X g w)) := by
  unfold lift
  rw [back_mul, middle_product,
    hη _ _ (middle_stabilizes G X w0 d hd g w)
      (middle_stabilizes G X w0 d hd h (stepBack G X g w))]
  simp only [K.assoc]
  rw [← K.assoc (K.inv (b (stepBack G X g w)))
    (b (stepBack G X g w)), K.inv_mul, K.one_mul]


theorem back_of_stabilizes (w0 : Ω) (g : N)
    (hg : stabilizer G X w0 g) :
    stepBack G X g w0 = w0 := by
  unfold stabilizer at hg
  unfold stepBack
  calc
    X.act (G.inv g) w0 = X.act (G.inv g) (X.act g w0) :=
      congrArg (X.act (G.inv g)) hg.symm
    _ = w0 := by rw [← X.mul_act, G.inv_mul, X.one_act]

theorem back_of_rep (w0 : Ω) (d : Ω → N)
    (hd : ∀ w, X.act (d w) w0 = w) (w : Ω) :
    stepBack G X (d w) w = w0 := by
  unfold stepBack
  calc
    X.act (G.inv (d w)) w = X.act (G.inv (d w)) (X.act (d w) w0) :=
      congrArg (X.act (G.inv (d w))) (hd w).symm
    _ = w0 := by rw [← X.mul_act, G.inv_mul, X.one_act]

theorem middle_rearrange (d : Ω → N) (g : N) (w : Ω) :
    G.mul (d w) (middle G X d g w) =
      G.mul g (d (stepBack G X g w)) := by
  unfold middle
  rw [← G.assoc, ← G.assoc, G.mul_inv, G.one_mul]

def ActionCocycle (z : N → Ω → D) : Prop :=
  ∀ g h w, z (G.mul g h) w =
    K.mul (z g w) (z h (stepBack G X g w))

theorem restrict_stabilizer (z : N → Ω → D)
    (hz : ActionCocycle G K X z) (w0 : Ω) (g h : N)
    (hg : stabilizer G X w0 g) :
    z (G.mul g h) w0 = K.mul (z g w0) (z h w0) := by
  rw [hz, back_of_stabilizes G X w0 g hg]

theorem orbit_reconstruction (z : N → Ω → D)
    (hz : ActionCocycle G K X z) (w0 : Ω) (d : Ω → N)
    (hd : ∀ w, X.act (d w) w0 = w) (g : N) (w : Ω) :
    z g w = K.mul
      (K.mul (z (d w) w) (z (middle G X d g w) w0))
      (K.inv (z (d (stepBack G X g w)) (stepBack G X g w))) := by
  have hh := congrArg (fun n => z n w) (middle_rearrange G X d g w)
  rw [hz, hz, back_of_rep G X w0 d hd w] at hh
  exact K.solve_right hh.symm

section Projection

variable {C : Type} (L : GroupOps C) (π : D → C)
  (hπmul : ∀ a b, π (K.mul a b) = L.mul (π a) (π b))
  (hπone : π K.one = L.one)

include hπmul hπone

theorem projection_inv (a : D) : π (K.inv a) = L.inv (π a) := by
  apply L.inv_unique
  rw [← hπmul, K.mul_inv, hπone]

theorem lift_projection (w0 : Ω) (d : Ω → N)
    (hd : ∀ w, X.act (d w) w0 = w)
    (z : N → Ω → C) (hz : ActionCocycle G L X z)
    (b : Ω → D) (eta : N → D)
    (hb : ∀ w, π (b w) = z (d w) w)
    (he : ∀ n, stabilizer G X w0 n → π (eta n) = z n w0)
    (g : N) (w : Ω) :
    π (lift G K X d b eta g w) = z g w := by
  unfold lift
  rw [hπmul, hπmul, projection_inv K L π hπmul hπone,
    hb, hb, he _ (middle_stabilizes G X w0 d hd g w)]
  exact (orbit_reconstruction G L X z hz w0 d hd g w).symm

end Projection

end Induced


section Supports

variable {I : Type u} {A : Type v} (K : GroupOps A)

def singleSupport (f : I → A) : Prop :=
  ∀ i j, f i≠K.one → f j≠K.one → i=j

def carries (X : (I → A) → Prop) (i : I) : Prop :=
  ∃ f, X f ∧ f i≠K.one

/- A subgroup of a coordinate product in which every element has at
most one nonidentity coordinate is carried by at most one coordinate.
Only multiplication closure is needed, hence applies to every
q-subgroup in the wreath filter. -/
theorem one_coordinate (X : (I → A) → Prop)
    (hclosed : ∀ f g, X f → X g → X (fun i => K.mul (f i) (g i)))
    (hsingle : ∀ f, X f → singleSupport K f)
    (i j : I) (hi : carries K X i) (hj : carries K X j) :
    i=j := by
  rcases hi with ⟨f,hf,hfi⟩
  rcases hj with ⟨g,hg,hgj⟩
  classical
  by_cases he : i=j
  · exact he
  exfalso
  have hne : i≠j := he
  have hfj : f j=K.one := by
    by_cases hh : f j=K.one
    · exact hh
    exact False.elim (hne (hsingle f hf i j hfi hh))
  have hgi : g i=K.one := by
    by_cases hh : g i=K.one
    · exact hh
    exact False.elim (hne (hsingle g hg i j hh hgj))
  have hprod := hclosed f g hf hg
  have hpi : K.mul (f i) (g i) ≠ K.one := by
    simpa [hgi,K.mul_one] using hfi
  have hpj : K.mul (f j) (g j) ≠ K.one := by
    simpa [hfj,K.one_mul] using hgj
  exact hne (hsingle _ hprod i j hpi hpj)

/- If a collection of elements has this closure and its occupied
coordinates are invariant under a fixed-point-free translation,
then all elements are the identity tuple. -/
theorem regular_support_trivial (X : (I → A) → Prop)
    (hclosed : ∀ f g, X f → X g → X (fun i => K.mul (f i) (g i)))
    (hsingle : ∀ f, X f → singleSupport K f)
    (σ : I → I) (hfree : ∀ i, σ i≠i)
    (hinv : ∀ i, carries K X i → carries K X (σ i))
    (f : I → A) (hf : X f) :
    ∀ i, f i=K.one := by
  intro i
  classical
  by_cases hfi : f i=K.one
  · exact hfi
  have hi : carries K X i := ⟨f,hf,hfi⟩
  exact False.elim (hfree i (one_coordinate K X hclosed hsingle (σ i) i (hinv i hi) hi))

end Supports

#print axioms GroupOps.left_cancel
#print axioms GroupOps.right_cancel
#print axioms GroupOps.solve_right
#print axioms GroupOps.inv_one
#print axioms GroupOps.inv_unique
#print axioms GroupOps.inv_inv
#print axioms GroupOps.inv_prod
#print axioms GroupOps.cancel_mid
#print axioms GroupOps.left_inv_mul
#print axioms GroupOps.mul_left_inv
#print axioms cocycle_one
#print axioms principal_cocycle
#print axioms reconstruct
#print axioms labels_normalized
#print axioms labels_principal
#print axioms inverse_left
#print axioms inverse_right
#print axioms back_mul
#print axioms forward_back
#print axioms middle_stabilizes
#print axioms middle_product
#print axioms lift_cocycle
#print axioms back_of_stabilizes
#print axioms back_of_rep
#print axioms middle_rearrange
#print axioms restrict_stabilizer
#print axioms orbit_reconstruction
#print axioms projection_inv
#print axioms lift_projection
#print axioms one_coordinate
#print axioms regular_support_trivial
end WreathGroupBridge39
