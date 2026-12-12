import Std

namespace OsayeTwins96

-- Directed walks with their exact number of arcs, independent of finiteness.
inductive Walk {V : Type} (E : V -> V -> Prop) : V -> V -> Nat -> Prop where
  | nil (x : V) : Walk E x x 0
  | snoc {x y z : V} {n : Nat} : Walk E x y n -> E y z -> Walk E x z (n+1)

def QEdge {V W : Type} (q : V -> W) (E : V -> V -> Prop) (a b : W) : Prop :=
  exists u v, q u = a /\ q v = b /\ E u v

theorem mapWalk {V W : Type} (q : V -> W) {E : V -> V -> Prop}
    {x y : V} {n : Nat} (h : Walk E x y n) : Walk (QEdge q E) (q x) (q y) n := by
  induction h with
  | nil => exact Walk.nil _
  | @snoc y z n hw he ih => exact Walk.snoc ih ⟨y,z,rfl,rfl,he⟩

-- Outgoing twins: each fiber of q has identical out-neighborhoods.
-- A quotient walk lifts with its exact length, even from a prescribed
-- original root in a contracted fiber.
theorem liftWalk {V W : Type} (q : V -> W) {E : V -> V -> Prop}
    (htwin : forall u v, q u = q v -> forall z, E u z <-> E v z)
    {a b : W} {n : Nat} (h : Walk (QEdge q E) a b n) :
    forall x, q x = a -> exists y, q y = b /\ Walk E x y n := by
  induction h with
  | nil =>
    intro x hx
    exact ⟨x,hx,Walk.nil _⟩
  | @snoc b c n hw he ih =>
    intro x hx
    obtain ⟨y,hy,hxy⟩ := ih x hx
    obtain ⟨u,v,hu,hv,hev⟩ := he
    have hyu : q y = q u := hy.trans hu.symm
    exact ⟨v,hv,Walk.snoc hxy ((htwin y u hyu v).mpr hev)⟩

-- If the target is uncontracted (singleton fiber), existence of a walk of
-- each length is equivalent in original and quotient. Thus shortest path
-- length is unchanged. No balance or simplicity of quotient is assumed.
theorem walkIffSingleton {V W : Type} (q : V -> W) {E : V -> V -> Prop}
    (htwin : forall u v, q u = q v -> forall z, E u z <-> E v z)
    (x y : V) (hsingle : forall v, q v = q y -> v = y) (n : Nat) :
    Walk E x y n <-> Walk (QEdge q E) (q x) (q y) n := by
  constructor
  · exact mapWalk q
  · intro h
    obtain ⟨v,hv,hxv⟩ := liftWalk q htwin h x rfl
    rw [hsingle v hv] at hxv
    exact hxv

-- Incoming twins: replacing the final arc preserves every positive walk
-- length. For roots distinct from both twins, length zero is impossible.
theorem retargetPositive {V : Type} {E : V -> V -> Prop}
    {x s t : V} {n : Nat} (htwin : forall u, E u s <-> E u t)
    (h : Walk E x s n) (hn : 0<n) : Walk E x t n := by
  cases h with
  | nil => omega
  | snoc hw he => exact Walk.snoc hw ((htwin _).mp he)

theorem walkIffIncoming {V : Type} {E : V -> V -> Prop}
    (x s t : V) (hxs : x ≠ s) (hxt : x ≠ t)
    (htwin : forall u, E u s <-> E u t) (n : Nat) :
    Walk E x s n <-> Walk E x t n := by
  constructor
  · intro h
    apply retargetPositive htwin h
    cases h with
    | nil => contradiction
    | snoc => omega
  · intro h
    apply retargetPositive (fun u => (htwin u).symm) h
    cases h with
    | nil => contradiction
    | snoc => omega

-- Label-layer cuts: tightness gives no arcs crossing the two open sides.
-- A common incoming or outgoing neighbor of two boundary twins on
-- opposite sides has to lie in the center layer.
def NoCross {V : Type} (E : V -> V -> Prop) (lab : V -> Nat) (i : Nat) : Prop :=
  forall u v, E u v -> Not ((lab u < i /\ i < lab v) \/ (lab v < i /\ i < lab u))

theorem commonNeighborCenter {V : Type} {E : V -> V -> Prop}
    (lab : V -> Nat) (i : Nat) (l r k : V)
    (hl : lab l < i) (hr : i < lab r) (hc : NoCross E lab i)
    (hk : (E k l /\ E k r) \/ (E l k /\ E r k)) : lab k = i := by
  rcases hk with h | h
  · have h1 := hc k l h.1
    have h2 := hc k r h.2
    omega
  · have h1 := hc l k h.1
    have h2 := hc r k h.2
    omega

theorem splitUnique {V : Type} {E : V -> V -> Prop}
    (lab : V -> Nat) (i j : Nat) (l r l' r' k : V)
    (hli : lab l < i) (hri : i < lab r) (hc : NoCross E lab i)
    (hlj : lab l' < j) (hrj : j < lab r') (hc' : NoCross E lab j)
    (hk : (E k l /\ E k r) \/ (E l k /\ E r k))
    (hk' : (E k l' /\ E k r') \/ (E l' k /\ E r' k)) : i = j := by
  have hi := commonNeighborCenter lab i l r k hli hri hc hk
  have hj := commonNeighborCenter lab j l' r' k hlj hrj hc' hk'
  omega

-- Pure arithmetic in the cut-balance count. A,B,C are adjacent layer
-- sizes, back=arcs from center to earlier, cross=arcs later to earlier,
-- cut=arcs earlier to center, forward=arcs center to next.
theorem bipartiteLayerBound (A B C delta back cross cut forward : Nat)
    (hB : 0<B) (hdeg : delta*B<=back+forward)
    (hbal : back+cross=cut) (hcut : cut<=A*B) (hfwd : forward<=C*B) :
    delta<=A+C := by
  have h : delta*B <= (A+C)*B := by
    rw [Nat.add_mul]
    omega
  exact Nat.le_of_mul_le_mul_right h hB

theorem bipartiteLayerTight (A B C delta back cross cut forward : Nat)
    (hdeg : delta*B<=back+forward)
    (hbal : back+cross=cut) (hcut : cut<=A*B) (hfwd : forward<=C*B)
    (htight : delta=A+C) :
    back=A*B /\ cut=A*B /\ forward=C*B /\ cross=0 /\ back+forward=delta*B := by
  rw [htight,Nat.add_mul] at hdeg
  rw [htight,Nat.add_mul]
  omega

#print axioms mapWalk
#print axioms liftWalk
#print axioms walkIffSingleton
#print axioms retargetPositive
#print axioms walkIffIncoming
#print axioms commonNeighborCenter
#print axioms splitUnique
#print axioms bipartiteLayerBound
#print axioms bipartiteLayerTight
end OsayeTwins96
