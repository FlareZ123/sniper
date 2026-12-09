import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

/-
Terai ideal (abd, abf, ace, acd, aef, bde, bcf, bce, cdf, def).
Fin 729 encodes six exponents in base three. For generators g and
witness f, colon exponents are max(g_i-f_i,0). A bit mask is a
candidate variable prime: each colon generator hits the mask and
each selected variable itself occurs as a colon generator.
-/
abbrev Mon := Fin 729
def coord (m : Mon) (i : Fin 6) : Nat := (m.val / 3 ^ i.val) % 3
def unitCoord (i j : Fin 6) : Nat := if i = j then 1 else 0
def encode (a b c d e f : Fin 3) : Mon :=
  ⟨a.val + 3*b.val + 9*c.val + 27*d.val + 81*e.val + 243*f.val, by omega⟩

theorem encode_decodes :
    ∀ a b c d e f : Fin 3,
      coord (encode a b c d e f) 0 = a.val ∧
      coord (encode a b c d e f) 1 = b.val ∧
      coord (encode a b c d e f) 2 = c.val ∧
      coord (encode a b c d e f) 3 = d.val ∧
      coord (encode a b c d e f) 4 = e.val ∧
      coord (encode a b c d e f) 5 = f.val := by decide

def totalDegree (m : Mon) : Nat :=
  coord m 0 + coord m 1 + coord m 2 + coord m 3 + coord m 4 + coord m 5
def colonCoord (g f : Mon) (i : Fin 6) : Nat := coord g i - coord f i
def teraiGens : List Mon :=
  [⟨31, by decide⟩, ⟨247, by decide⟩, ⟨91, by decide⟩,
   ⟨37, by decide⟩, ⟨325, by decide⟩, ⟨111, by decide⟩,
   ⟨255, by decide⟩, ⟨93, by decide⟩, ⟨279, by decide⟩,
   ⟨351, by decide⟩]

def colonIsVariable (f : Mon) (i : Fin 6) : Bool :=
  teraiGens.any fun g =>
    (List.finRange 6).all fun j => colonCoord g f j == unitCoord i j

def colonCoveredByMask (f : Mon) (mask : Nat) : Bool :=
  let allHits := teraiGens.all fun g =>
    (List.finRange 6).any fun i =>
      Nat.testBit mask i.val && (colonCoord g f i != 0)
  let allVariablesOccur := (List.finRange 6).all fun i =>
    if Nat.testBit mask i.val then colonIsVariable f i else true
  allHits && allVariablesOccur

def primeColonBool (f : Mon) : Bool :=
  (List.range 64).any fun mask => colonCoveredByMask f mask
def abc : Mon := ⟨13, by decide⟩

theorem abc_mask_works : colonCoveredByMask abc 56 = true := by decide
theorem no_prime_colon_degree_le_two :
    ∀ f : Mon, totalDegree f ≤ 2 → primeColonBool f = false := by decide
theorem abc_is_prime_colon : primeColonBool abc = true := by decide
theorem abc_degree : totalDegree abc = 3 := by decide
theorem terai_v_number_certificate :
    (∀ f : Mon, totalDegree f ≤ 2 → primeColonBool f = false) ∧
    primeColonBool abc = true ∧ totalDegree abc = 3 := by
  exact ⟨no_prime_colon_degree_le_two, abc_is_prime_colon, abc_degree⟩

/-- Bit-mask presentation of the ten 3-edges of the Terai clutter. -/
def edgeMasks : List Nat := [11, 35, 21, 13, 49, 26, 38, 22, 44, 56]
def pairMasks : List Nat := [3, 5, 9, 17, 33, 6, 10, 18, 34, 12, 20, 36, 24, 40, 48]

def intersects (a b : Nat) : Bool :=
  (List.range 6).any fun i => Nat.testBit a i && Nat.testBit b i

def completionMask (f : Nat) : Nat :=
  (List.range 6).foldl (fun acc i =>
    if Nat.testBit f i then acc
    else if edgeMasks.contains (f + 2 ^ i) then acc + 2 ^ i else acc) 0

def linkCoverBool (f : Nat) : Bool :=
  edgeMasks.all fun e => intersects e (completionMask f)

def badEdgeMasks : List Nat := [21, 38, 56, 26, 44, 11, 44, 35, 56, 26, 56, 49, 21, 35, 38]

def badEdgesDisjoint : Bool :=
  (List.zip pairMasks badEdgeMasks).all fun p =>
    !(intersects p.2 (completionMask p.1))

theorem completion_masks :
    pairMasks.map completionMask = [40, 24, 6, 36, 18, 48, 17, 12, 5, 33, 3, 10, 34, 20, 9] := by
  decide

theorem link_cover_fails_for_every_pair :
    ∀ f ∈ pairMasks, linkCoverBool f = false := by
  decide

theorem disjoint_edge_certificate : badEdgesDisjoint = true := by
  decide

#print axioms terai_v_number_certificate
