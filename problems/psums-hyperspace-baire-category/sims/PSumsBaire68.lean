import Std

namespace PSumsBaire68

-- The rational algebraic core of a strong Sidon set, including repeated pairs.
def Sidon (K : Rat -> Prop) : Prop :=
  forall x y u v : Rat, K x -> K y -> K u -> K v -> x+y=u+v ->
    (x=u /\ y=v) \/ (x=v /\ y=u)

theorem parallelogram (K : Rat -> Prop) (x d e : Rat)
    (hd : d ≠ 0) (he : e ≠ 0)
    (h0 : K x) (h1 : K (x+d)) (h2 : K (x+e)) (h3 : K (x+d+e)) :
    Not (Sidon K) := by
  intro h
  have hsum : x+(x+d+e)=(x+d)+(x+e) := by grind
  have H := h x (x+d+e) (x+d) (x+e) h0 h3 h1 h2 hsum
  grind

theorem extendSidon (K : Rat -> Prop) (t : Rat)
    (hs : Sidon K) (hn : Not (K t))
    (h1 : forall a b c : Rat, K a -> K b -> K c -> t+a ≠ b+c)
    (h2 : forall a b : Rat, K a -> K b -> 2*t ≠ a+b) :
    Sidon (fun x => K x \/ x=t) := by
  intro x y u v hx hy hu hv hsum
  rcases hx with hx | rfl <;> rcases hy with hy | rfl <;>
    rcases hu with hu | rfl <;> rcases hv with hv | rfl <;> grind [Sidon]

-- A nonzero leading digit cannot be cancelled by two bounded tails.
theorem leadingDominates (a d r s : Rat) (ha : 0 < a)
    (hd : d <= -a \/ a <= d)
    (hr0 : 0 <= r) (hr1 : r <= 2*a/3)
    (hs0 : 0 <= s) (hs1 : s <= 2*a/3) : d+r ≠ s := by grind

-- A one-step interval net: a gap of length at most eps can be filled from below.
theorem shortStep (x p w eps : Rat) (hp : p <= x) (hx : x <= p+w)
    (hw : w <= eps) : 0 <= x-p /\ x-p <= eps := by grind

-- Escape-mass and translated interval lengths, for signed coefficient tails.
theorem escapeMass (U V a b R S : Rat)
    (hR : R=U-a) (hS : S=V-b) : R+S=U+V-(a+b) := by grind

theorem signedNormalization (p u v q r : Rat) :
    u*(p+q) - v*(p+r) = p*u-(p+1)*v+u*q+v*(1-r) := by grind

#print axioms parallelogram
#print axioms extendSidon
#print axioms leadingDominates
#print axioms shortStep
#print axioms escapeMass
#print axioms signedNormalization

end PSumsBaire68
