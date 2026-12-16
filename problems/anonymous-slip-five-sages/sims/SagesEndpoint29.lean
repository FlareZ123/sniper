import Std

/-! Local finite lemmas for the endpoint/interior coupling theorem. A cyclic
    word consists of five colors in {0,1,2}, encoded in base 3. Rotation `s`
    uses interior triples at `s,s+1,s+2` (indices modulo five). -/
namespace SagesEndpoint29
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def digit (w i : Nat) : Nat := (w / 3^i) % 3

def pairCode (a b : Nat) : Nat := 3 * min a b + max a b

def pairPath (p a b r : Nat) : List Nat :=
  [pairCode p a, pairCode a b, pairCode b r]

def token (p a b r : Nat) : Nat × Nat :=
  if p == a && b == r && a != b then (1, 3-a-b)
  else if a == b && p != a && p != r && a != r then (2, a)
  else (0,0)

def twoPaths (w : Nat) : Bool :=
  ((pairPath (digit w 0) (digit w 1) (digit w 2) (digit w 3)) ++
   (pairPath (digit w 4) (digit w 5) (digit w 6) (digit w 7))).eraseDups.length == 6

def complementary (w : Nat) : Bool :=
  let (t,k) := token (digit w 0) (digit w 1) (digit w 2) (digit w 3)
  let (u,l) := token (digit w 4) (digit w 5) (digit w 6) (digit w 7)
  ((t == 1 && u == 2) || (t == 2 && u == 1)) && k == l

def cycleToken (w i : Nat) : Nat × Nat :=
  token (digit w ((i+2)%5)) (digit w ((i+1)%5))
        (digit w ((i+4)%5)) (digit w ((i+3)%5))

def marked (w i : Nat) : Bool := (cycleToken w i).1 != 0

def starts (i : Nat) : List Nat := [i, (i+4)%5, (i+3)%5]

def rotationHist (w s : Nat) : Nat × Nat × Nat :=
  let xs := [digit w s, digit w ((s+1)%5), digit w ((s+2)%5)]
  (xs.count 0, xs.count 1, xs.count 2)

def rotationUnion (i j : Nat) : List Nat := (starts i ++ starts j).eraseDups

def hasCollision (w i j : Nat) : Bool :=
  let ss := rotationUnion i j
  (ss.map (rotationHist w)).eraseDups.length < ss.length

def pairTest (w i j : Nat) : Bool :=
  !(i != j && marked w i && marked w j) || hasCollision w i j

-- Rotation of the cyclic word and swapping the marked ports reduce the
-- unordered pair to (0,1) or (0,2). The proof manuscript supplies that symmetry.
theorem normalized_marked_pair_collision_enum :
    (List.range 243).all (fun w => pairTest w 0 1 && pairTest w 0 2) = true := by decide

theorem normalized_marked_pair_collision (w : Nat) (hw : w < 243)
    (j : Nat) (hj : j = 1 ∨ j = 2)
    (hm : marked w 0 = true) (hn : marked w j = true) :
    hasCollision w 0 j = true := by
  have h := List.all_eq_true.mp normalized_marked_pair_collision_enum w (List.mem_range.mpr hw)
  rcases Bool.and_eq_true_iff.mp h with ⟨h1,h2⟩
  rcases hj with rfl | rfl
  · simpa [pairTest, hm, hn] using h1
  · simpa [pairTest, hm, hn] using h2

-- The three possible rotation starts containing one cyclic triple always
-- intersect the starts containing any second cyclic triple.
theorem starts_intersect_enum :
    (List.range 5).all (fun i => (List.range 5).all (fun j =>
      (starts i).any (fun s => s ∈ starts j))) = true := by decide

theorem starts_intersect (i j : Nat) (hi : i < 5) (hj : j < 5) :
    ∃ s, s ∈ starts i ∧ s ∈ starts j := by
  have h := List.all_eq_true.mp (List.all_eq_true.mp starts_intersect_enum i (List.mem_range.mpr hi)) j (List.mem_range.mpr hj)
  rcases List.any_eq_true.mp h with ⟨s, hs, ht⟩
  exact ⟨s, hs, of_decide_eq_true ht⟩

-- Endpoint histogram constancy on the two start sets forces one common
-- value on their union, since the sets intersect.
theorem common_endpoint_hist {α : Type} (e : Nat → α) (i j : Nat)
    (hi : i < 5) (hj : j < 5)
    (h₁ : ∀ s ∈ starts i, e s = e i)
    (h₂ : ∀ s ∈ starts j, e s = e j) :
    ∀ s ∈ starts i ++ starts j, e s = e i := by
  obtain ⟨t, ht₁, ht₂⟩ := starts_intersect i j hi hj
  have h := (h₂ t ht₂).symm.trans (h₁ t ht₁)
  intro s hs
  rcases List.mem_append.mp hs with hs | hs
  · exact h₁ s hs
  · exact (h₂ s hs).trans h

end SagesEndpoint29
#print axioms SagesEndpoint29.normalized_marked_pair_collision
#print axioms SagesEndpoint29.starts_intersect
#print axioms SagesEndpoint29.common_endpoint_hist
