import Std

namespace DigitTileSpectrum

/-- The arithmetic carry graph for a positive integer digit block. -/
def subsums : List Nat → List Nat
  | [] => [0]
  | a :: as => let ss := subsums as; ss ++ ss.map (· + a)

def digitsA := subsums [3,4,10]
def digitsB := subsums [6,7,28]

def carries (D : List Nat) (c t : Nat) : Nat :=
  let d := (D.find? (fun d => d % 8 == (c + 8 - t) % 8)).getD 0
  (t + d - c) / 8

def table (D : List Nat) (S : Nat) : List (List Nat) :=
  (List.range 8).map (fun c => (List.range S).map (carries D c))

def PA := table digitsA 3
def PB := table digitsB 6

theorem residueA : (digitsA.map (· % 8)).eraseDups.length = 8 := by decide
theorem residueB : (digitsB.map (· % 8)).eraseDups.length = 8 := by decide

theorem strict_gapA : 17 < 3 * 7 := by decide
theorem strict_gapB : 41 < 6 * 7 := by decide

/-- All entries obey the actual carry equation and bounds, so no truncation
    of the natural-number subtraction conceals an invalid transition. -/
def legal (D : List Nat) (S : Nat) : Bool :=
  (List.range 8).all fun c => (List.range S).all fun t =>
    let p := carries D c t
    p < S && D.any (fun d => 8*p + c == t + d)

theorem legalA : legal digitsA 3 = true := by decide
theorem legalB : legal digitsB 6 = true := by decide

theorem PA_exact : PA =
  [[0,1,2],[2,0,1],[1,2,0],[0,1,2],[0,0,1],[1,0,0],[1,1,0],[0,1,1]] := by decide

theorem PB_exact : PB =
  [[0,1,1,2,4,5],[5,0,1,1,2,4],[4,5,0,1,1,2],[4,4,5,0,1,1],
   [3,4,4,5,0,1],[1,3,4,4,5,0],[0,1,3,4,4,5],[0,0,1,3,4,4]] := by decide

theorem PB_noninjective : PB.all (fun r => r.eraseDups.length < 6) = true := by decide

def compose (P : List (List Nat)) (w : List Nat) (t : Nat) : Nat :=
  w.foldr (fun c u => (P[c]?.getD [])[u]?.getD 0) t

def iter (P : List (List Nat)) (c n t : Nat) : Nat :=
  compose P (List.replicate n c) t

def cycleImage (P : List (List Nat)) (S c : Nat) : List Nat :=
  (List.range S).filter (fun t => ((List.range S).map (iter P c S)).contains t)

theorem cyclesA : cycleImage PA 3 1 = [0,1,2] := by decide
theorem cyclesB : cycleImage PB 6 1 = [0,1,2,4,5] := by decide

def countAt (P : List (List Nat)) (T w : List Nat) (s : Nat) : Nat :=
  (T.filter fun t => compose P w t == s).length

theorem witnessesA : ([[],[4],[4,4]].map (fun w => countAt PA [0,1,2] w 0))
  = [1,2,3] := by decide

theorem witnessesB :
  ([(0,[]),(1,[0]),(1,[2,4]),(1,[0,2,5,3]),(1,[0,2,5,3,0])].map
      (fun (s,w) => countAt PB [0,1,2,4,5] w s)) = [1,2,3,4,5] := by decide

/-- Backward determinism: agreement at a later state forces agreement of
    the two prefixes. The real expansion argument is in the manuscript. -/
theorem no_merge {α : Type} (P : Nat → α → α) (a b : Nat → α)
    (ha : ∀ n, a n = P n (a (n+1)))
    (hb : ∀ n, b n = P n (b (n+1)))
    (n : Nat) (he : a n = b n) : ∀ i ≤ n, a i = b i := by
  induction n with
  | zero =>
    intro i hi
    have h : i = 0 := by omega
    simpa [h] using he
  | succ n ih =>
    intro i hi
    by_cases h : i = n+1
    · simpa [h] using he
    · have h' : a n = b n := by rw [ha n, hb n, he]
      exact ih h' i (by omega)

/-- If all S states are occupied by separated persistent paths, the
    predecessor map at that step must be injective. -/
theorem saturated_injective {α ι : Type} (P : α → α) (a b : ι → α)
    (ha : Function.Injective a) (hb : Function.Surjective b)
    (h : ∀ i, P (b i) = a i) : Function.Injective P := by
  intro x y he
  obtain ⟨i,hi⟩ := hb x
  obtain ⟨j,hj⟩ := hb y
  have hij : a i = a j := by rw [← h i, ← h j, hi, hj, he]
  exact hi.symm.trans ((congrArg b (ha hij)).trans hj)

#print axioms legalA
#print axioms legalB
#print axioms PB_noninjective
#print axioms cyclesA
#print axioms cyclesB
#print axioms witnessesA
#print axioms witnessesB
#print axioms no_merge
#print axioms saturated_injective
end DigitTileSpectrum
