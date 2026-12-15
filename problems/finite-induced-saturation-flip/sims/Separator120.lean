import Std

namespace Separator120

/-- Cardinality version of directed separation: if the private part of either
neighborhood has size at least b in a universe of size s, s<2b separates high
and low degrees. c denotes the intersection size. -/
theorem privateHighLow (b s p q c : Nat)
    (_hs : s < 2*b) (hc1 : c <= p) (_hc2 : c <= q)
    (hu : p + q <= s + c)
    (hpriv : b + c <= p \/ b + c <= q) :
    (b <= p /\ q <= s-b) \/ (b <= q /\ p <= s-b) := by
  omega

/-- Across every pair of distinct components the two degree classes must
be opposite. A component with an exterior vertex is uniform. -/
theorem componentUniform {V C : Type} (comp : V -> C) (deg : V -> Nat)
    (b k : Nat) (hk : k < b)
    (cross : forall u v, comp u ≠ comp v ->
      (b <= deg u /\ deg v <= k) \/ (b <= deg v /\ deg u <= k))
    (u v w : V) (huv : comp u = comp v) (huw : comp u ≠ comp w) :
    b <= deg u <-> b <= deg v := by
  have hvw : comp v ≠ comp w := by simpa [huv] using huw
  have h1 := cross u w huw
  have h2 := cross v w hvw
  omega

/-- No three components can carry the cross-pair separation. -/
theorem noThreeComponents {V C : Type} (comp : V -> C) (deg : V -> Nat)
    (b k : Nat) (hk : k < b)
    (cross : forall u v, comp u ≠ comp v ->
      (b <= deg u /\ deg v <= k) \/ (b <= deg v /\ deg u <= k))
    (u v w : V) (huv : comp u ≠ comp v) (huw : comp u ≠ comp w)
    (hvw : comp v ≠ comp w) : False := by
  have h1 := cross u v huv
  have h2 := cross u w huw
  have h3 := cross v w hvw
  omega

/-- Number of weight-two differences conditioned on one mask agreeing. -/
theorem conditionedNearCount (t : Nat) (ht : 1 <= t) :
    3*(2*t-1)+1 = 6*t-2 := by omega

/-- At the first separator boundary, a low vertex whose entire S-neighborhood
is contained in T forces a high vertex containing T to be complete to S. -/
theorem boundaryComplete (b s p q c : Nat)
    (hb : 2 <= b) (hs : s = 2*b-2)
    (hq : q = b-2) (hc : c = q) (hp : p <= s)
    (hpriv : b+c <= p) : p = s := by omega

/-- If s=2b-1, a high vertex missing at least two separator vertices cannot
privately separate itself from a low near row meeting T in b-2 places. -/
theorem nearRowBoundary (b s p c : Nat)
    (hb : 2 <= b) (hs : s = 2*b-1) (hp : p+2 <= s)
    (hc : b-2 <= c) (hpriv : b+c <= p) : False := by omega

/-- The deletion witness has b+1 near rows, too many for the residual cut. -/
theorem deletionCapacity (b s a : Nat) (hb : 3 <= b)
    (hs : s = 2*b-2) (ha : b+1 <= a) (hcap : a+(b+1) <= s) : False := by omega

/-- For a cut of m edges, if the larger side has B vertices and at most
m/b of them are high, there are more than m low vertices. -/
theorem manyLow (m b B high : Nat) (hb : 1 <= b)
    (hhigh : high*b <= m) (hB : 2*m < B) : m < B-high := by
  have hmul : high <= high*b := by
    simpa using Nat.mul_le_mul_left high hb
  omega

/-- The universal lower bound on restricted edge connectivity. -/
theorem restrictedCut (b a m C : Nat) (hb : 3 <= b) (ha : 2 <= a)
    (hC : 4*b-4 <= C) (hexp : b*a <= m \/ C <= m)
    (hdeg : a*(2*b-1) <= m+a*(a-1)) : 4*b-4 <= m := by
  rcases hexp with h | h
  · by_cases ha4 : 4 <= a
    · have h4 : b*4 <= b*a := Nat.mul_le_mul_left b ha4
      omega
    · have h23 : a = 2 \/ a = 3 := by omega
      rcases h23 with h2 | h3 <;> subst a <;> omega
  · omega

/-- A module of a relation: all exterior points see all members uniformly. -/
def Module {V : Type} (R : V -> V -> Prop) (M : V -> Prop) : Prop :=
  forall u v w, M u -> M v -> Not (M w) -> (R u w <-> R v w)

/-- Primeness after deleting s, expressed on the original type. -/
def DeletePrime {H : Type} (R : H -> H -> Prop) (s : H) : Prop :=
  forall M : H -> Prop,
    (forall u, M u -> u ≠ s) ->
    (forall u v w, M u -> M v -> Not (M w) -> w ≠ s -> (R u w <-> R v w)) ->
    (exists u v, M u /\ M v /\ u ≠ v) -> forall w, w ≠ s -> M w

/-- A copy crossing a module boundary after toggling a-s can contain only
one vertex of the module, provided the target minus s is prime and the
outside vertex is neither a pendant nor a co-pendant in the required status.
The 'status' is its unchanged adjacency to the module (true for deletion
from a complete outside vertex, false for addition from an anticomplete one). -/
theorem externalModuleGate {H V : Type} (R : H -> H -> Prop)
    (G : V -> V -> Prop) (M : V -> Prop) (f : H -> V) (a s : H)
    (ha : M (f a)) (hs : Not (M (f s)))
    (hM : Module G M) (hprime : DeletePrime R s)
    (hunchanged : forall u v, u ≠ s -> v ≠ s -> (R u v <-> G (f u) (f v)))
    (status : Prop)
    (hstatus : forall u, u ≠ a -> u ≠ s -> M (f u) -> (R s u <-> status))
    (hopposite : exists u, u ≠ a /\ u ≠ s /\ Not (R s u <-> status)) :
    forall u, M (f u) -> u = a := by
  classical
  intro u hu
  by_cases heq : u = a
  · exact heq
  · exfalso
    have hne := heq
    have hnos : forall w, M (f w) -> w ≠ s := by
      intro w hw heq
      subst w
      exact hs hw
    have hpull : forall i j w, M (f i) -> M (f j) -> Not (M (f w)) -> w ≠ s ->
        (R i w <-> R j w) := by
      intro i j w hi hj hw hws
      exact (hunchanged i w (hnos i hi) hws).trans
        ((hM (f i) (f j) (f w) hi hj hw).trans (hunchanged j w (hnos j hj) hws).symm)
    have hall := hprime (fun w => M (f w)) hnos hpull ⟨u,a,hu,ha,hne⟩
    obtain ⟨w,hwa,hws,hbad⟩ := hopposite
    exact hbad (hstatus w hwa hws (hall w hws))

/-- The purely relational cut step: a common neighbor of opposite components
lies in the separator. No finiteness or numerical graph hypothesis is used. -/
theorem commonInSeparator {V : Type} (G : V -> V -> Prop)
    (A B S : V -> Prop)
    (cover : forall w, A w \/ B w \/ S w)
    (nocross : forall u v, A u -> B v -> Not (G u v))
    (symm : forall u v, G u v -> G v u)
    (u v w : V) (hu : A u) (hv : B v) (huw : G u w) (hvw : G v w) : S w := by
  rcases cover w with ha | hb | hs
  · exact False.elim (nocross w v ha hv (symm v w hvw))
  · exact False.elim (nocross u w hu hb huw)
  · exact hs

#print axioms privateHighLow
#print axioms componentUniform
#print axioms noThreeComponents
#print axioms conditionedNearCount
#print axioms boundaryComplete
#print axioms nearRowBoundary
#print axioms deletionCapacity
#print axioms manyLow
#print axioms restrictedCut
#print axioms externalModuleGate
#print axioms commonInSeparator

end Separator120
