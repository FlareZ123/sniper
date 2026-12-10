import Std

namespace EvenCapDescent47

/-- The cut predicate on an edge list. Edge identities must be retained. -/
def crosses {V : Type} (s : V -> Bool) (e : V × V) : Bool :=
  s e.1 != s e.2

/-- The cap has one bridge and a private triangle at one endpoint. -/
def capEdges {V : Type} (atX : Bool) (x y p q : V) : List (V × V) :=
  let r := if atX then x else y
  [(x,y), (r,p), (p,q), (q,r)]

/-- The finite cut identity, with actual edge multiplicities. -/
private theorem capBool : ∀ (atX X Y P Q A B : Bool),
    X = Y → A ≠ B →
    (([(A,B)] ++ capEdges atX X Y P Q).countP (crosses id)) ≤ 2 →
    X = P ∧ X = Q := by decide

/-- A split triangle uses at least two cut edges. A nonbridge two-edge cut
already crossing an outside edge cannot split a cap. -/
theorem cap_unsplit {V : Type} (s : V -> Bool) (atX : Bool)
    (x y p q a b : V) (E : List (V × V))
    (hsub : ((a,b) :: capEdges atX x y p q).Sublist E)
    (hbridge : s x = s y) (hout : s a ≠ s b)
    (hcut : E.countP (crosses s) ≤ 2) :
    s x = s p ∧ s x = s q := by
  have h := List.Sublist.countP_le (p := crosses s) hsub
  have h' : (((a,b) :: capEdges atX x y p q).countP (crosses s)) ≤ 2 :=
    Nat.le_trans h hcut
  apply capBool atX (s x) (s y) (s p) (s q) (s a) (s b) hbridge hout
  cases atX <;> simpa [capEdges, crosses, List.countP_cons] using h'

/-- A literal walk in a relation. Used below with the induced H-component. -/
inductive Walk {V : Type} (adj : V -> V -> Prop) : V -> V -> Prop
  | nil (v : V) : Walk adj v v
  | cons {a b c : V} : adj a b -> Walk adj b c -> Walk adj a c

/-- Distinct same-colour vertices of a connected even-order bipartite
component force at least four vertices, without a graph-order bound. -/
theorem same_shore_even_min_four {V : Type} (K : List V)
    (adj : V -> V -> Prop) (colour : V -> Bool) (a b : V)
    (ha : a ∈ K) (hb : b ∈ K) (hab : a ≠ b)
    (hsame : colour a = colour b)
    (hproper : ∀ u v, adj u v -> colour u ≠ colour v)
    (hwalk : Walk (fun u v => u ∈ K ∧ v ∈ K ∧ adj u v) a b)
    (heven : K.length % 2 = 0) : 4 ≤ K.length := by
  have h3 : 3 ≤ K.length := by
    cases hwalk with
    | nil => exact False.elim (hab rfl)
    | @cons _ w _ hstep _ =>
      have hw : w ∈ K := hstep.2.1
      have hc : colour a ≠ colour w := hproper a w hstep.2.2
      have haw : a ≠ w := fun h => hc (congrArg colour h)
      have hbw : b ≠ w := fun h => hc (hsame.trans (congrArg colour h))
      have hnd : ([a,b,w] : List V).Nodup := by
        simp [List.nodup_cons, hab, haw, hbw]
      have hsub : ([a,b,w] : List V) ⊆ K := by
        intro z hz
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with h | h | h
        · simpa [h] using ha
        · simpa [h] using hb
        · simpa [h] using hw
      exact hnd.length_le_of_subset hsub
  omega

/-- A two-edge side containing an entire four-vertex cap and an outside
terminal has at least six vertices if the side has even order. -/
theorem even_side_with_cap {V : Type} (T cap : List V) (v : V)
    (hlen : cap.length = 4) (hnd : cap.Nodup)
    (hv : v ∉ cap) (hcap : cap ⊆ T) (hvt : v ∈ T)
    (heven : T.length % 2 = 0) : 6 ≤ T.length := by
  have hn : (v :: cap).Nodup := List.nodup_cons.mpr ⟨hv, hnd⟩
  have hs : (v :: cap) ⊆ T := by
    intro z hz
    rcases List.mem_cons.mp hz with h | h
    · simpa [h] using hvt
    · exact hcap h
  have hh := hn.length_le_of_subset hs
  simp only [List.length_cons, hlen] at hh
  omega

/-- On an odd-odd bond no even H-component is split. If the intact cap
has its two distinct same-colour even ports in such a component K, the
side includes four cap vertices, at least four K vertices and an outside
odd terminal. The side cannot be one of the <=8 vertex exceptional cases. -/
theorem odd_bond_large_side {V : Type} (T cap K : List V) (v : V)
    (hlen : cap.length = 4) (hK : 4 ≤ K.length)
    (hcnd : cap.Nodup) (hknd : K.Nodup)
    (hdisj : ∀ a, a ∈ cap -> ∀ b, b ∈ K -> a ≠ b)
    (hvC : v ∉ cap) (hvK : v ∉ K)
    (hcT : cap ⊆ T) (hkT : K ⊆ T) (hvT : v ∈ T)
    (heven : T.length % 2 = 0) : 10 ≤ T.length := by
  have hnd : (cap ++ K).Nodup := List.nodup_append.mpr ⟨hcnd, hknd, hdisj⟩
  have hv : v ∉ cap ++ K := by simp [hvC, hvK]
  have hnd' : (v :: (cap ++ K)).Nodup := List.nodup_cons.mpr ⟨hv, hnd⟩
  have hs : (v :: (cap ++ K)) ⊆ T := by
    intro z hz
    rcases List.mem_cons.mp hz with h | h
    · simpa [h] using hvT
    · rcases List.mem_append.mp h with h | h
      · exact hcT h
      · exact hkT h
  have hh := hnd'.length_le_of_subset hs
  simp only [List.length_cons, List.length_append, hlen] at hh
  omega

/-- The two odd vertices of each cap have degrees (5,1) or (3,3).
Their half-degree sum is even; hence an isolated odd cap pair is never
an exceptional H-component. -/
theorem cap_odd_pair_nonexceptional (d e : Nat)
    (h : (d = 5 ∧ e = 1) ∨ (d = 3 ∧ e = 3)) :
    (d / 2 + e / 2) % 2 = 0 := by
  rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> decide

#print axioms cap_unsplit
#print axioms same_shore_even_min_four
#print axioms even_side_with_cap
#print axioms odd_bond_large_side
#print axioms cap_odd_pair_nonexceptional

end EvenCapDescent47
