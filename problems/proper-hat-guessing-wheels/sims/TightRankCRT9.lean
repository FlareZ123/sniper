import Std
namespace TightRankCRT9
def ceilD (n d : Nat) : Nat := (n + d - 1) / d
def base (q r : Nat) : Nat := max 1 (max (ceilD q r - 1) (ceilD q (q-r) - 1))
def up (q r : Nat) : Nat := q - max (ceilD q (r+1)) (ceilD q (q-1-r))
def advance (q t k : Nat) : Nat :=
  max (base q t) (k + ceilD (if k <= t then t-k else k-t)
    (if k <= t then min t (q-t) else min t (q-t-2)))
def valid (q : Nat) (ws : List Nat) : Bool :=
  ws.all (fun r => 0 < r && r < q-1) &&
  (ws.zip ws.tail).all (fun (r,t) => (r*(q-1-t)) % q == 0)
def ranks (q : Nat) (ws : List Nat) : List Nat :=
  match ws with
  | [] => []
  | r::rs => (rs.foldl (fun (ks : List Nat) t => advance q t (ks.head!) :: ks) [base q r]).reverse
def contradiction (q : Nat) (ws : List Nat) : Bool :=
  let ks := ranks q ws
  ks.any (fun k => q <= k) || (ks.zip ws.tail).any (fun (k,t) => up q t < k)
def budgets (q : Nat) (ws : List Nat) : List Nat :=
  (q-1-ws.head!) :: ((ws.zip ws.tail).map (fun (r,t) => r*(q-1-t)/q)) ++ [ws.getLast!]
def example30Widths : List Nat := [6] ++ List.replicate 5 24 ++ List.replicate 7 9
def example126Widths : List Nat := [14] ++ List.replicate 25 98 ++ List.replicate 23 35 ++ [17]
def example190Widths : List Nat := [10] ++ List.replicate 33 170 ++ List.replicate 18 75 ++ [37]
def example429Widths : List Nat := [33] ++ List.replicate 54 363 ++ List.replicate 54 77 ++ [38]
theorem example30 : valid 30 example30Widths = true ∧ contradiction 30 example30Widths = true ∧ budgets 30 example30Widths = [23,1,4,4,4,4,16,6,6,6,6,6,6,9] := by decide
theorem example126 : valid 126 example126Widths = true ∧ contradiction 126 example126Widths = true ∧ (budgets 126 example126Widths).length = 51 := by decide
theorem example190 : valid 190 example190Widths = true ∧ contradiction 190 example190Widths = true ∧ (budgets 190 example190Widths).length = 54 := by decide
theorem example429 : valid 429 example429Widths = true ∧ contradiction 429 example429Widths = true ∧ (budgets 429 example429Widths).length = 111 := by decide
-- Arithmetic checker, not a formalization of the spectral matrix lemma.
#print axioms example30
#print axioms example126
#print axioms example190
#print axioms example429
end TightRankCRT9
