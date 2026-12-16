import Std
namespace A62Rational87

def M : Fin 4 → Fin 6 → Int := fun i j =>
  ([#[4,-2,1,-6,5,1], #[-4,-1,2,-5,6,1], #[7,28,4,-60,28,7], #[-7,-4,-28,-28,60,7]] : List (Array Int))[i.val]![j.val]!

def permutations : List (List Nat) := (List.range 4).flatMap fun a =>
  ((List.range 4).filter (· != a)).flatMap fun b =>
  ((List.range 4).filter fun c => c != a && c != b).flatMap fun c =>
  ((List.range 4).filter fun d => d != a && d != b && d != c).map fun d => [a,b,c,d]

def term (cols : Array (Fin 6)) (perm : List Nat) : Int :=
  (List.finRange 4).foldl (fun p i => p * M i cols[perm[i.val]!]!) 1

def inversions (perm : List Nat) : Nat :=
  ((List.range 4).flatMap fun i => (List.range 4).filter fun j =>
    i < j && perm[j]! < perm[i]!).length

def permanent (a b c d : Fin 6) : Int :=
  permutations.foldl (fun s p => s + term #[a,b,c,d] p) 0

def determinant (a b c d : Fin 6) : Int :=
  permutations.foldl (fun s p => s + if inversions p % 2 == 0 then term #[a,b,c,d] p else -term #[a,b,c,d] p) 0

-- All maximal minors, not merely a list of unconnected numerical tests.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem rational_counterexample :
  (∀ i j, M i j ≠ 0) ∧
  (∀ (a b c d : Fin 6), a < b → b < c → c < d →
    determinant a b c d ≠ 0 ∧ permanent a b c d = 0) := by decide

def modM : Fin 4 → Fin 6 → Int := fun i j =>
  ([#[109,44,41,100,72,71], #[25,106,44,12,100,84], #[55,39,127,95,33,114], #[68,67,39,98,95,30]] : List (Array Int))[i.val]![j.val]!

def modTerm (cols : Array (Fin 6)) (perm : List Nat) : Int :=
  (List.finRange 4).foldl (fun p i => p * modM i cols[perm[i.val]!]!) 1

def modPermanent (a b c d : Fin 6) : Int :=
  permutations.foldl (fun s p => s + modTerm #[a,b,c,d] p) 0

def modDeterminant (a b c d : Fin 6) : Int :=
  permutations.foldl (fun s p => s + if inversions p % 2 == 0 then modTerm #[a,b,c,d] p else -modTerm #[a,b,c,d] p) 0

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem review_agent71 : ∀ (a b c d : Fin 6), a < b → b < c → c < d →
  modDeterminant a b c d % 139 ≠ 0 ∧ modPermanent a b c d % 139 = 0 := by decide

theorem permutations_exact : permutations.length = 24 ∧
  (∀ a b c d : Fin 4, [a.val,b.val,c.val,d.val] ∈ permutations ↔
    a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d) := by decide

theorem square_dependence : ∀ j : Fin 6,
    256 * (M 0 j)^2 - 256 * (M 1 j)^2 - (M 2 j)^2 + (M 3 j)^2 = 0 := by decide

#print axioms rational_counterexample
#print axioms review_agent71
#print axioms permutations_exact
#print axioms square_dependence
end A62Rational87
