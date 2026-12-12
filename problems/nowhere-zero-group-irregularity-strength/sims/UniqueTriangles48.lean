import BalancedPackets48

/- Agent 48: exact unique-involution triangle repair. The abstract group laws
   are from BalancedPackets48. The parity map models A/2A = C2; the actual
   finite-group quotient fact and the global cover assembly are in the proof. -/
namespace UniqueTriangles48
open BalancedPackets48
universe u
variable {G : Type u} (g : AddGroup G)
local infixl:65 " +g " => g.add
local prefix:75 "-g" => g.neg

local instance : Std.Associative g.add := ⟨g.assoc⟩
local instance : Std.Commutative g.add := ⟨g.comm⟩

def sum3 (a b c : G) := (a +g b) +g c
def twice (a : G) := a +g a
def InDouble (a : G) : Prop := exists t, twice g t = a

theorem sum3_perm1 (a b c : G) : sum3 g a b c = sum3 g b a c := by
  unfold sum3; ac_rfl

theorem sum3_perm2 (a b c : G) : sum3 g a b c = sum3 g c a b := by
  unfold sum3; ac_rfl

theorem sum3_perm3 (a b c : G) : sum3 g a b c = sum3 g a c b := by
  unfold sum3; ac_rfl

theorem dbl_add (a b : G) : twice g (a +g b) = twice g a +g twice g b := by
  unfold twice; ac_rfl

theorem shift_three (a b c h : G) (hh : twice g h = g.zero) :
    sum3 g (a +g h) (b +g h) (c +g h) = sum3 g a b c +g h := by
  calc
    sum3 g (a +g h) (b +g h) (c +g h) = (sum3 g a b c +g h) +g twice g h := by
      unfold sum3 twice; ac_rfl
    _ = _ := by rw [hh,g.zeroRight]

theorem shifted_double {a h : G} (ha : InDouble g a) (hh : InDouble g h) :
    InDouble g (a +g h) := by
  obtain ⟨x,hx⟩ := ha
  obtain ⟨y,hy⟩ := hh
  exact ⟨x +g y, by rw [dbl_add g,hx,hy]⟩

theorem translation_involutive (a h : G) (hh : twice g h = g.zero) :
    (a +g h) +g h = a := by
  rw [g.assoc, show h +g h = g.zero from hh, g.zeroRight]

theorem translation_nonzero {a h : G} (hh : twice g h = g.zero) (ha : a ≠ h) :
    a +g h ≠ g.zero := by
  intro h0
  apply ha
  apply cancel_right g (z:=h)
  exact h0.trans hh.symm

theorem translated_pair (a h : G) (hh : twice g h = g.zero) :
    (a +g h) +g ((-g a) +g h) = g.zero := by
  rw [swap_middle g, g.negRight, show h +g h = g.zero from hh, g.zeroRight]

theorem translated_E {c x y z h : G} (hc : c = sum3 g x y z)
    (hh : twice g h = g.zero) : c +g h = sum3 g (x +g h) (y +g h) (z +g h) := by
  rw [shift_three g _ _ _ _ hh,hc]

-- If the two doubling roots t and t+tau both occur in a triple of sum 2t,
-- its remaining member must be tau. No finite-group search is involved.
theorem third_tau {t tau w : G} (htau : twice g tau = g.zero)
    (hs : sum3 g t (t +g tau) w = twice g t) : w = tau := by
  have hsum : twice g t +g (tau +g w) = twice g t := by
    calc
      twice g t +g (tau +g w) = sum3 g t (t +g tau) w := by unfold twice sum3; ac_rfl
      _ = _ := hs
  have hc : tau +g w = g.zero := by
    apply cancel_left g (z:=twice g t)
    rw [hsum,g.zeroRight]
  apply cancel_left g (z:=tau)
  exact hc.trans htau.symm

def GoodRoot (a b c : G) : Prop := exists t,
  twice g t = sum3 g a b c /\ t ≠ a /\ t ≠ b /\ t ≠ c

def BadPattern (tau a b c : G) : Prop :=
  (a = tau /\ b +g tau = c) \/
  (a = tau /\ c +g tau = b) \/
  (b = tau /\ a +g tau = c) \/
  (b = tau /\ c +g tau = a) \/
  (c = tau /\ a +g tau = b) \/
  (c = tau /\ b +g tau = a)

theorem good_root_of_not_bad {tau a b c : G}
    (htau : twice g tau = g.zero) (hnt : tau ≠ g.zero)
    (hd : InDouble g (sum3 g a b c))
    (hbad : Not (BadPattern g tau a b c)) : GoodRoot g a b c := by
  classical
  obtain ⟨t,ht⟩ := hd
  have ht2 : twice g (t +g tau) = sum3 g a b c := by
    rw [dbl_add g, ht, htau, g.zeroRight]
  have hne : t ≠ t +g tau := by
    intro h
    apply hnt
    apply cancel_left g (z:=t)
    rw [g.zeroRight]
    exact h.symm
  by_cases h1 : t ≠ a /\ t ≠ b /\ t ≠ c
  . exact ⟨t,ht,h1⟩
  by_cases h2 : t +g tau ≠ a /\ t +g tau ≠ b /\ t +g tau ≠ c
  . exact ⟨t +g tau,ht2,h2⟩
  have h1' : t=a \/ t=b \/ t=c := by grind
  have h2' : t+g tau=a \/ t+g tau=b \/ t+g tau=c := by grind
  exfalso
  apply hbad
  have hit (x y z : G) (hx : t=x) (hy : t+g tau=y)
      (hs : sum3 g x y z = sum3 g a b c) : z=tau := by
    apply third_tau g htau (t:=t)
    calc
      sum3 g t (t+g tau) z = sum3 g x y z := by rw [hy,hx]
      _ = sum3 g a b c := hs
      _ = twice g t := ht.symm
  rcases h1' with hta | htb | htc <;> rcases h2' with hsa | hsb | hsc
  . exact False.elim (hne (hta.trans hsa.symm))
  . have hh := hit a b c hta hsb rfl
    have hp : a+g tau=b := by rw [<- hta,hsb]
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨hh,hp⟩))))
  . have hh := hit a c b hta hsc (sum3_perm3 g a c b)
    have hp : a+g tau=c := by rw [<- hta,hsc]
    exact Or.inr (Or.inr (Or.inl ⟨hh,hp⟩))
  . have hh := hit b a c htb hsa (sum3_perm1 g b a c)
    have hp : b+g tau=a := by rw [<- htb,hsa]
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨hh,hp⟩))))
  . exact False.elim (hne (htb.trans hsb.symm))
  . have hh := hit b c a htb hsc (sum3_perm2 g b c a)
    have hp : b+g tau=c := by rw [<- htb,hsc]
    exact Or.inl ⟨hh,hp⟩
  . have hh := hit c a b htc hsa (by unfold sum3; ac_rfl)
    have hp : c+g tau=a := by rw [<- htc,hsa]
    exact Or.inr (Or.inr (Or.inr (Or.inl ⟨hh,hp⟩)))
  . have hh := hit c b a htc hsb (by unfold sum3; ac_rfl)
    have hp : c+g tau=b := by rw [<- htc,hsb]
    exact Or.inr (Or.inl ⟨hh,hp⟩)
  . exact False.elim (hne (htc.trans hsc.symm))

theorem triangle_no_tau {tau a b c : G}
    (htau : twice g tau = g.zero) (hnt : tau ≠ g.zero)
    (hd : InDouble g (sum3 g a b c))
    (ha : a ≠ tau) (hb : b ≠ tau) (hc : c ≠ tau) : GoodRoot g a b c := by
  apply good_root_of_not_bad g htau hnt hd
  simp [BadPattern,ha,hb,hc]

theorem triangle_with_tau {tau x y : G}
    (htau : twice g tau = g.zero) (hnt : tau ≠ g.zero)
    (hd : InDouble g (sum3 g tau x y))
    (hx : x ≠ tau) (hy : y ≠ tau) (hxy : x +g tau ≠ y) :
    GoodRoot g tau x y := by
  apply good_root_of_not_bad g htau hnt hd
  have hyx : y +g tau ≠ x := by
    intro h
    apply hxy
    rw [<- h, translation_involutive g _ _ htau]
  simp [BadPattern,hx,hy,hxy,hyx]

-- The non-order-four zero triple repair has exactly these two sums.
theorem swap_zero_tau {tau x y : G} (hdiv : InDouble g tau) :
    InDouble g (sum3 g g.zero x (x +g tau)) /\
    InDouble g (sum3 g tau y (-g y)) := by
  constructor
  . have hh : sum3 g g.zero x (x +g tau) = twice g x +g tau := by
      unfold sum3 twice; rw [zero_left g,g.assoc]
    rw [hh]
    exact shifted_double g ⟨x,rfl⟩ hdiv
  . have hh : sum3 g tau y (-g y) = tau := by
      unfold sum3; rw [g.assoc,g.negRight,g.zeroRight]
    exact hh.symm ▸ hdiv

theorem inverse_pair_safe {tau y : G} (htau : twice g tau = g.zero) (h : twice g y ≠ tau) :
    y +g tau ≠ -g y := by
  intro hbad
  apply h
  have hsum : twice g y +g tau = g.zero := by
    unfold twice
    rw [g.assoc,hbad,g.negRight]
  apply cancel_right g (z:=tau)
  exact hsum.trans htau.symm

-- An admissible centered triple can be bad only if a leaf is tau.
-- Conversely, when a leaf is tau, the other two differ by tau.
theorem centered_leaf_tau {tau x y c : G}
    (hc : c = x +g y) (hx : x = tau) : BadPattern g tau c x y := by
  right; right; right; left
  exact ⟨hx, by rw [<- hx, g.comm y x, <- hc]⟩

-- Group parity is the quotient homomorphism A -> A/2A = C2.
-- Only its kernel property and additivity enter the repair.
theorem order_four_repair {tau c x : G} (q : G → Bool)
    (qadd : ∀ a b, q (a +g b) = Bool.xor (q a) (q b))
    (qzero : q g.zero = false) (qtau : q tau = false)
    (qneg : q (-g c) = q c) (qker : ∀ a, q a = false → InDouble g a)
    (htau : twice g tau = g.zero) (hnt : tau ≠ g.zero)
    (hc : c ≠ tau) (hnc : -g c ≠ tau) (hx : x ≠ tau)
    (hxt : x +g tau ≠ tau) (h0x : g.zero +g tau ≠ x)
    (h0c : g.zero +g tau ≠ c) (hcx : c +g tau ≠ x) :
    (GoodRoot g tau g.zero x ∧ GoodRoot g c (-g c) (x +g tau)) ∨
    (GoodRoot g tau c x ∧ GoodRoot g g.zero (-g c) (x +g tau)) ∨
    (GoodRoot g tau g.zero c ∧ GoodRoot g (-g c) x (x +g tau)) := by
  have hz : g.zero ≠ tau := Ne.symm hnt
  cases hqx : q x
  . left
    constructor
    . apply triangle_with_tau g htau hnt _ hz hx h0x
      apply qker
      simp [sum3,qadd,qtau,qzero,hqx]
    . apply triangle_no_tau g htau hnt _ hc hnc hxt
      apply qker
      cases hqc : q c <;> simp [sum3,qadd,qtau,qneg,hqc,hqx]
  . cases hqc : q c
    . right; right
      constructor
      . apply triangle_with_tau g htau hnt _ hz hc h0c
        apply qker
        simp [sum3,qadd,qtau,qzero,hqc]
      . apply triangle_no_tau g htau hnt _ hnc hx hxt
        apply qker
        simp [sum3,qadd,qtau,qneg,hqc,hqx]
    . right; left
      constructor
      . apply triangle_with_tau g htau hnt _ hc hx hcx
        apply qker
        simp [sum3,qadd,qtau,hqc,hqx]
      . apply triangle_no_tau g htau hnt _ hz hnc hxt
        apply qker
        simp [sum3,qadd,qtau,qzero,qneg,hqc,hqx]

-- One centered four-packet and one balanced four-packet share exactly an
-- inverse-closed eight-set. The global proof chooses three distinct pairs
-- {a,-a}, {b,-b}, {a-b,b-a} outside {0,tau}; here the algebra is literal.
theorem eight_reserve {tau a b : G} (h : twice g a = tau) :
    sum3 g a b (a +g (-g b)) = tau ∧
    g.zero +g (-g a) = (-g b) +g (b +g (-g a)) := by
  constructor
  . calc
      sum3 g a b (a +g (-g b)) = twice g a +g (b +g (-g b)) := by
        unfold sum3 twice; ac_rfl
      _ = _ := by rw [g.negRight,g.zeroRight,h]
  . rw [zero_left g,<- g.assoc,neg_left g,zero_left g]

theorem four_reserve {tau a : G} (h : twice g a = tau) :
    g.zero +g a = tau +g (-g a) := by
  rw [zero_left g,<- h,twice,g.assoc,g.negRight,g.zeroRight]

#print axioms shift_three
#print axioms shifted_double
#print axioms translation_involutive
#print axioms translation_nonzero
#print axioms translated_pair
#print axioms translated_E
#print axioms third_tau
#print axioms good_root_of_not_bad
#print axioms triangle_no_tau
#print axioms triangle_with_tau
#print axioms swap_zero_tau
#print axioms inverse_pair_safe
#print axioms centered_leaf_tau
#print axioms order_four_repair
#print axioms eight_reserve
#print axioms four_reserve
end UniqueTriangles48
