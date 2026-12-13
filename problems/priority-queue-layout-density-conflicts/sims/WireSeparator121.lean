import Std

namespace WireSeparator121
abbrev Color := Fin 3

def Proper {V : Type} (adj : V -> V -> Prop) (allowed : V -> Color -> Prop)
    (c : V -> Color) : Prop :=
  (forall v, allowed v (c v)) /\ (forall u v, adj u v -> c u != c v)

def mix {V : Type} (p : V -> Bool) (f g : V -> Color) (v : V) : Color :=
  if p v then f v else g v

-- A fixed endpoint on each cross edge suffices for arbitrary color mixing.
theorem mix_proper {V : Type} (adj : V -> V -> Prop)
    (allowed : V -> Color -> Prop) (p : V -> Bool) (f g : V -> Color)
    (hf : Proper adj allowed f) (hg : Proper adj allowed g)
    (sep : forall u v, adj u v -> p u != p v -> f u = g u \/ f v = g v) :
    Proper adj allowed (mix p f g) := by
  constructor
  · intro v
    cases hp : p v <;> simp [mix, hp, hf.1 v, hg.1 v]
  · intro u v e
    cases hu : p u <;> cases hv : p v
    · simpa [mix, hu, hv] using hg.2 u v e
    · have h := sep u v e (by simp [hu, hv])
      simp only [mix, hu, hv, Bool.false_eq_true, ite_false, ite_true]
      rcases h with h | h
      · rw [<- h]; exact hf.2 u v e
      · rw [h]; exact hg.2 u v e
    · have h := sep u v e (by simp [hu, hv])
      simp only [mix, hu, hv, Bool.false_eq_true, ite_false, ite_true]
      rcases h with h | h
      · rw [h]; exact hg.2 u v e
      · rw [<- h]; exact hf.2 u v e
    · simpa [mix, hu, hv] using hf.2 u v e

-- Exact equality across different components cannot transmit a varying signal.
theorem separated_wire_fixed {V : Type} (adj : V -> V -> Prop)
    (allowed : V -> Color -> Prop) (p : V -> Bool) (f g : V -> Color)
    (hf : Proper adj allowed f) (hg : Proper adj allowed g)
    (sep : forall u v, adj u v -> p u != p v -> f u = g u \/ f v = g v)
    (a b : V) (ha : p a = true) (hb : p b = false)
    (forced : forall c, Proper adj allowed c -> c a = c b) : f a = g a := by
  have h := forced (mix p f g) (mix_proper adj allowed p f g hf hg sep)
  have he : f a = g b := by simpa [mix, ha, hb] using h
  exact he.trans (forced g hg).symm

-- The same argument applies to arbitrary functions of local color blocks.
theorem separated_encoded_signal_fixed {V A B S : Type}
    (adj : V -> V -> Prop) (allowed : V -> Color -> Prop)
    (p : V -> Bool) (f g : V -> Color)
    (hf : Proper adj allowed f) (hg : Proper adj allowed g)
    (sep : forall u v, adj u v -> p u != p v -> f u = g u \/ f v = g v)
    (a : A -> V) (b : B -> V) (ha : forall i, p (a i) = true)
    (hb : forall j, p (b j) = false)
    (decodeA : (A -> Color) -> S) (decodeB : (B -> Color) -> S)
    (forced : forall c, Proper adj allowed c -> decodeA (c ∘ a) = decodeB (c ∘ b)) :
    decodeA (f ∘ a) = decodeA (g ∘ a) := by
  have h := forced (mix p f g) (mix_proper adj allowed p f g hf hg sep)
  have hA : mix p f g ∘ a = f ∘ a := by
    funext i; simp [mix, ha i]
  have hB : mix p f g ∘ b = g ∘ b := by
    funext j; simp [mix, hb j]
  rw [hA, hB] at h
  exact h.trans (forced g hg).symm

-- In the right-anchor convention, a retained higher port blocks any
-- private adjacency from a buried earlier port to newly appended vertices.
theorem new_neighbor_retained (i j z L : Nat) (hj hz : Int)
    (hij : i < j) (hjz : j < z) (reach : L <= i)
    (higher : hz < hj) : j < z /\ L <= j /\ hz < hj := by
  omega

-- Linearized antipodal terminal pair in an arc of length ell.
theorem antipodal_first_bound (s a k ell : Nat)
    (ha : s <= a) (hb : a+k < s+ell) : s <= a /\ a < s+(ell-k) := by
  omega

-- Two disjoint arcs cannot both contain more than half the terminals.
theorem at_most_one_long_arc (a b c k : Nat) (h : a+b+c <= 2*k) :
    Not (k < a /\ k < b) /\ Not (k < a /\ k < c) /\ Not (k < b /\ k < c) := by
  constructor
  · intro h1; omega
  · constructor <;> intro h1 <;> omega

end WireSeparator121
#print axioms WireSeparator121.mix_proper
#print axioms WireSeparator121.separated_wire_fixed
#print axioms WireSeparator121.separated_encoded_signal_fixed
#print axioms WireSeparator121.new_neighbor_retained
#print axioms WireSeparator121.antipodal_first_bound
#print axioms WireSeparator121.at_most_one_long_arc
