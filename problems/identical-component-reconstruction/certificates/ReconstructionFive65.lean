import Std

/- Literal small-order residual-deck certificate for Asciak et al. Problem 2.2.
   No axioms beyond Lean's standard foundations; no native_decide. -/
namespace ReconstructionFive65

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 2048

def insertions (a : Nat) : List Nat → List (List Nat)
  | [] => [[a]]
  | b :: bs => (a :: b :: bs) :: (insertions a bs).map (b :: ·)

def permutations : List Nat → List (List Nat)
  | [] => [[]]
  | a :: xs => (permutations xs).flatMap (insertions a)

def edges (n : Nat) : List (Nat × Nat) :=
  (List.range n).flatMap fun i => ((List.range n).filter (i < ·)).map (i, ·)

def edgeIndex (n u v : Nat) : Nat :=
  let i := min u v
  let j := max u v
  i * (2*n - i - 1) / 2 + (j-i-1)

def relabel (n g : Nat) (p : List Nat) : Nat :=
  (edges n).zipIdx.foldl (fun acc ((u,v),i) =>
    if g.testBit i then acc ||| (2 ^ edgeIndex n (p[u]!) (p[v]!)) else acc) 0

def orbit (n g : Nat) : List Nat :=
  (permutations (List.range n)).map (relabel n g)

def canonical4Direct (g : Nat) : Nat := (orbit 4 g).foldl min g

def canonical4Table : Array Nat :=
  #[0,1,1,3,1,3,3,7,1,3,3,11,12,13,13,15,1,3,12,13,3,11,13,15,3,7,13,15,13,15,30,31,
    1,12,3,13,3,13,11,15,3,13,7,15,13,30,15,31,3,13,13,30,7,15,15,31,11,15,15,31,15,31,31,63]

def canonical4 (g : Nat) : Nat := canonical4Table.getD g 0

theorem canonical4_table_check :
  (List.range 64).all (fun g => canonical4 g == canonical4Direct g) = true := by decide

theorem canonical4_exact (g : Nat) (hg : g < 64) : canonical4 g = canonical4Direct g := by
  exact beq_iff_eq.mp (List.all_eq_true.mp canonical4_table_check g (List.mem_range.mpr hg))

def delete (n g v : Nat) : Nat :=
  let old := fun i : Nat => if i < v then i else i+1
  (edges (n-1)).zipIdx.foldl (fun acc ((a,b),i) =>
    if g.testBit (edgeIndex n (old a) (old b)) then acc ||| (2^i) else acc) 0

def extend5 (g s : Nat) : Nat :=
  (edges 6).zipIdx.foldl (fun acc ((a,b),i) =>
    let present := if b == 5 then s.testBit a else g.testBit (edgeIndex 5 a b)
    if present then acc ||| (2^i) else acc) 0

def spread (n g seen : Nat) : Nat :=
  (edges n).zipIdx.foldl (fun acc ((a,b),i) =>
    if g.testBit i && (acc.testBit a || acc.testBit b) then acc ||| (2^a) ||| (2^b)
    else acc) seen

def connected (n g : Nat) : Bool :=
  ((List.range n).foldl (fun seen _ => spread n g seen) 1) == 2^n-1

def deck5 (g : Nat) : List Nat := (List.range 5).map fun v => canonical4 (delete 5 g v)

def reps5 : List Nat :=
  [0,1,3,7,15,19,20,21,23,28,29,31,54,55,58,59,62,63,126,127,183,184,185,187,191,207,220,221,223,254,255,495,511,1023]

def certs : List (Nat × List Nat) :=
  [(15,[0,7,7]),(29,[1,7,13]),(31,[1,7,15]),(58,[3,12,13]),(59,[3,13,15]),
   (62,[7,13,30]),(63,[7,15,31]),(126,[7,30,30]),(127,[7,31,31]),(185,[12,13,15]),
   (187,[11,15,31]),(191,[11,15,63]),(207,[12,15,15]),(220,[13,13,13]),
   (221,[13,15,30]),(223,[13,31,31]),(254,[15,30,31]),(255,[15,31,63]),
   (495,[30,31,31]),(511,[31,63,63])]

def maskOf : List Nat → Nat
  | [] => 0
  | x :: xs => (2^x) ||| maskOf xs

theorem maskOf_bit (xs : List Nat) (g : Nat) :
    (maskOf xs).testBit g = true ↔ g ∈ xs := by
  induction xs with
  | nil => simp [maskOf]
  | cons x xs ih =>
    rw [maskOf, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, ih, List.mem_cons]
    rw [decide_eq_true_eq]
    exact or_congr (eq_comm) Iff.rfl

def orbitUnion5 : List Nat := reps5.flatMap (orbit 5)

-- Every labelled simple five-vertex graph is actually a relabel of a listed graph.
-- The bitset is a compact exact certificate, not a hash.
theorem orbitUnion5_full : maskOf orbitUnion5 = 2^1024 - 1 := by decide

theorem representative5 (g : Nat) (hg : g < 1024) :
    ∃ h ∈ reps5, g ∈ orbit 5 h := by
  have hb : (maskOf orbitUnion5).testBit g = true := by
    rw [orbitUnion5_full, Nat.testBit_two_pow_sub_one]
    exact decide_eq_true hg
  exact List.mem_flatMap.mp ((maskOf_bit _ _).mp hb)

-- Verify canonical residual labels respect all permutations of four vertices.
-- The direct permutation orbit is the graph isomorphism relation.
def swapAdjacent (n j : Nat) : List Nat :=
  (List.range n).map fun i => if i == j then j+1 else if i == j+1 then j else i

def canon4SwapOK : Bool :=
  (List.range 64).all fun g => (List.range 3).all fun j =>
    canonical4 (relabel 4 g (swapAdjacent 4 j)) == canonical4 g

theorem canon4_swap_check : canon4SwapOK = true := by decide

def contains (D S : List Nat) : Bool := S.all fun a => S.count a <= D.count a

def available2 (h : Nat) (S : List Nat) : Bool :=
  let D := deck5 h
  S.all fun a => S.count a <= 2 * D.count a

def mixed (S : List Nat) : Bool := S.any fun a => S.any fun b => a != b

def noOther (h : Nat) (S : List Nat) : Bool :=
  reps5.all fun f => f == h || !(contains (deck5 f) S)

def cycleCodes : List Nat := [220,234,316,358,425,453,570,598,665,707,789,803]

theorem cycleOrbitMask : maskOf (orbit 5 220) = maskOf cycleCodes := by decide

theorem cycleCodes_exact (g : Nat) : g ∈ cycleCodes ↔ g ∈ orbit 5 220 := by
  rw [← maskOf_bit, ← maskOf_bit, cycleOrbitMask]

def commonCycleExtensions (s : Nat) : Nat :=
  ((List.range 6).filter fun v => cycleCodes.contains (delete 6 (extend5 220 s) v)).length

def extensionSafe (h : Nat) : Bool :=
  h == 220 && (List.range' 1 31).all (fun s => commonCycleExtensions s <= 2)

def certOK (h : Nat) (S : List Nat) : Bool :=
  (S.length == 3) && (S.any (connected 4)) && available2 h S &&
  noOther h S && (mixed S || extensionSafe h)

theorem connectedRepCoverage :
    (reps5.filter fun h => connected 5 h && h != 1023) == certs.map Prod.fst := by decide

theorem certCheck : certs.all (fun (h,S) => certOK h S) = true := by decide

theorem cert_sound (h : Nat) (S : List Nat) (hs : (h,S) ∈ certs) : certOK h S = true :=
  List.all_eq_true.mp certCheck (h,S) hs

-- Extract a certificate from the exhaustive connected-representative classification.
theorem cert_for_connected_rep (h : Nat) (hm : h ∈ reps5)
    (hc : connected 5 h = true) (hn : h ≠ 1023) :
    ∃ S : List Nat, certOK h S = true := by
  have hmem : h ∈ reps5.filter (fun h => connected 5 h && h != 1023) := by
    apply List.mem_filter.mpr
    exact ⟨hm, by simp [hc, hn]⟩
  rw [beq_iff_eq.mp connectedRepCoverage] at hmem
  obtain ⟨⟨h', S⟩, hs, he⟩ := List.mem_map.mp hmem
  change h' = h at he
  subst h'
  exact ⟨S, cert_sound h S hs⟩

-- Explicit mathematical form of the decisive finite certificate.
theorem reconstructingTriple (h : Nat) (hm : h ∈ reps5)
    (hc : connected 5 h = true) (hn : h ≠ 1023) :
    ∃ S : List Nat, S.length = 3 ∧
      (∃ a ∈ S, connected 4 a = true) ∧
      (∀ a ∈ S, S.count a ≤ 2 * (deck5 h).count a) ∧
      (∀ f ∈ reps5, f ≠ h → contains (deck5 f) S = false) ∧
      (mixed S = true ∨ (h = 220 ∧ ∀ s, 0 < s → s < 32 → commonCycleExtensions s ≤ 2)) := by
  obtain ⟨S, hs⟩ := cert_for_connected_rep h hm hc hn
  simp only [certOK, Bool.and_eq_true, beq_iff_eq] at hs
  rcases hs with ⟨⟨⟨⟨hl, ha⟩, hv⟩, ho⟩, he⟩
  refine ⟨S, hl, List.any_eq_true.mp ha, ?_, ?_, ?_⟩
  · intro a ha
    exact of_decide_eq_true (List.all_eq_true.mp hv a ha)
  · intro f hf hne
    have H := List.all_eq_true.mp ho f hf
    simp [hne] at H
    exact H
  · rw [Bool.or_eq_true] at he
    rcases he with H | H
    · exact Or.inl H
    · simp only [extensionSafe, Bool.and_eq_true, beq_iff_eq] at H
      refine Or.inr ⟨H.1, ?_⟩
      intro s h0 h32
      apply of_decide_eq_true
      apply List.all_eq_true.mp H.2
      exact List.mem_range'_1.mpr (by omega)

#print axioms cert_for_connected_rep
#print axioms reconstructingTriple
#print axioms canonical4_exact
#print axioms cycleCodes_exact
#print axioms maskOf_bit
#print axioms orbitUnion5_full
#print axioms representative5
#print axioms canon4_swap_check
#print axioms connectedRepCoverage
#print axioms certCheck
#print axioms cert_sound
end ReconstructionFive65
