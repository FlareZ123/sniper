import Std

namespace MedialEight33

-- Pair count on a finite set of cardinality k.
def pairs : Nat → Nat
  | 0 => 0
  | k+1 => pairs k + k

theorem pairDominates (k : Nat) : k ≤ 1 + pairs k := by
  induction k with
  | zero => simp [pairs]
  | succ k ih =>
    cases k with
    | zero => decide
    | succ j => simp only [pairs] at *; omega

theorem sumPairDominates (ks : List Nat) : ks.sum ≤ ks.length + (ks.map pairs).sum := by
  induction ks with
  | nil => simp
  | cons k ks ih =>
    have h := pairDominates k
    simp only [List.sum_cons, List.length_cons, List.map_cons]
    omega

-- If a block has q>=5 points, every other block has at most one
-- point inside it. Their outside pairs are disjoint.
theorem bigBlockBound (q : Nat) (outside : List Nat)
    (hq : 5 ≤ q) (hq' : q ≤ 8) (hl : outside.length = 7)
    (hp : (outside.map pairs).sum ≤ pairs (8-q)) :
    q + 7 + outside.sum ≤ 22 := by
  have h := sumPairDominates outside
  have cases : q = 5 ∨ q = 6 ∨ q = 7 ∨ q = 8 := by omega
  rcases cases with h5 | h6 | h7 | h8 <;> subst q <;> simp [pairs] at hp <;> omega

-- The three four-sets would have union at least 12-3=9.
theorem threeQuads (union : Nat) (hunion : 9 ≤ union) (hambient : union ≤ 8) : False := by omega

-- Two distinct four-sets intersecting in one point leave one point
-- outside their union; each remaining triple uses that point and
-- two distinct exclusive points. Hence at most three triples.
theorem twoQuads (triples incidence : Nat) (ht : triples ≤ 3)
    (hi : incidence ≤ 8+3*triples+2*(6-triples)) : incidence ≤ 23 := by omega

-- One four-set leaves four outside points, hence six outside pairs.
theorem oneQuad (triples incidence : Nat) (ht : triples ≤ 6)
    (hi : incidence ≤ 4+3*triples+2*(7-triples)) :
    incidence ≤ 24 ∧ (incidence = 24 → triples = 6) := by omega

theorem noQuad (ks : List Nat) (h : ∀ k ∈ ks, k ≤ 3) :
    ks.sum ≤ 3*ks.length ∧ (ks.sum = 3*ks.length → ∀ k ∈ ks, k = 3) := by
  induction ks with
  | nil => simp
  | cons k ks ih =>
    have hk := h k (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    constructor
    · simp only [List.sum_cons, List.length_cons]; omega
    · intro he x hx
      simp only [List.sum_cons, List.length_cons] at he
      rcases List.mem_cons.mp hx with rfl | hx
      · omega
      · exact ht.2 (by omega) x hx

-- The mixed cost bound forces at least thirteen off-heavy cells.
theorem localMixed : ∀ e : Fin 8, 54 ≤ pairs (11-e.val) + 9*e.val := by decide

theorem mixedLower (es : List Nat) (h : ∀ e ∈ es, e ≤ 7) :
    54*es.length ≤ (es.map (fun e => pairs (11-e))).sum + 9*es.sum := by
  induction es with
  | nil => simp
  | cons e es ih =>
    have he := h e (by simp)
    have hb : 54 ≤ pairs (11-e) + 9*e := localMixed ⟨e, by omega⟩
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.length_cons, List.map_cons, List.sum_cons]
    omega

theorem offheavyLower (es : List Nat) (hl : es.length = 8)
    (h : ∀ e ∈ es, e ≤ 7) (hm : (es.map (fun e => pairs (11-e))).sum ≤ 321) :
    13 ≤ es.sum := by
  have hb := mixedLower es h
  omega

-- If two incoming off-heavy degrees sum to >=9, the extra pair
-- charge above their linear contribution is at least sixteen.
theorem localIncoming : ∀ x y : Fin 8,
    9 ≤ x.val+y.val → 16 ≤ pairs x.val+pairs y.val := by decide

theorem incomingTwo (x y rest extra : Nat) (hx : x ≤ 7) (hy : y ≤ 7)
    (he : 13 ≤ x+y+rest) (hc : x+y+rest+pairs x+pairs y+extra ≤ 28) :
    x+y ≤ 8 := by
  by_cases hn : x+y ≤ 8
  · exact hn
  · have h9 : 9 ≤ x+y := by omega
    have hh : 16 ≤ pairs x + pairs y := localIncoming ⟨x, by omega⟩ ⟨y, by omega⟩ h9
    omega

-- For star count seven, at most one nonstar coordinate can be absent.
-- The sum of incoming degrees on present nonstar colors is <=4 from
-- the sum of all eight A-B overlap bounds. Two absent colors carry <=8.
theorem starSeven (E present absent : Nat) (hE : 13 ≤ E)
    (hpart : E = present+absent) (hAB : 68+present ≤ 72) (habs : absent ≤ 8) : False := by omega

theorem splitEight : 9*55 - 3 - 171 = (321 : Nat) := by decide

#print axioms pairDominates
#print axioms sumPairDominates
#print axioms bigBlockBound
#print axioms threeQuads
#print axioms twoQuads
#print axioms oneQuad
#print axioms noQuad
#print axioms localMixed
#print axioms mixedLower
#print axioms offheavyLower
#print axioms localIncoming
#print axioms incomingTwo
#print axioms starSeven
#print axioms splitEight

end MedialEight33
