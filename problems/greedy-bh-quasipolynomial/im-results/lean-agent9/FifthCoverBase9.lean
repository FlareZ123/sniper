import Lean
import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedVariables false

namespace GreedyBh9

-- Exactly the signed subset inequalities for a nonnegative leading digit.
def Good (h d A B C a b c s u v : Int) : Prop :=
  let e := a-A*s+u
  let f := b+B*s-h*u+v
  let g := c-C*s-u-(h+1)*v
  let p := h-d-s
  let m := h-1
  0 ≤ s ∧ 0 ≤ d+s ∧ d+s ≤ h ∧
  e ≤ p ∧ f ≤ p ∧ g ≤ p ∧ e+f ≤ p ∧ e+g ≤ p ∧ f+g ≤ p ∧ e+f+g ≤ p ∧
  -e ≤ m ∧ -f ≤ m ∧ -g ≤ m ∧ -(e+f) ≤ m ∧ -(e+g) ≤ m ∧ -(f+g) ≤ m ∧ -(e+f+g) ≤ m

-- A compact decision tree is a proof-search hint, not a trusted certificate.
-- At every leaf Lean's omega tactic proves the literal goal from the actual hypotheses.
-- The resulting proof term is checked by the kernel.
open Lean Elab Tactic in
private partial def renderTree (xs : List String) (indent depth : Nat) : Except String (String × List String) := do
  let pad := String.ofList (List.replicate indent ' ')
  match xs with
  | [] => throw "short cover tree"
  | token :: rest =>
    let fields := token.splitOn ","
    match fields with
    | ["f"] => return (pad ++ "exfalso\n" ++ pad ++ "omega\n", rest)
    | ["h",s,u,v] =>
      return (pad ++ s!"refine ⟨({s}), ({u}), ({v}), ?_⟩\n" ++ pad ++ "simp only [Good]\n" ++ pad ++ "omega\n", rest)
    | ["s",k0,k1,k2,k3,k4] =>
      let (yes, rest) ← renderTree rest (indent+2) (depth+1)
      let (no, rest) ← renderTree rest (indent+2) (depth+1)
      let first := fun (t : String) => String.ofList (t.toList.drop (indent+2))
      let expr := s!"({k0})+({k1})*n+({k2})*a+({k3})*b+({k4})*c"
      return (pad ++ s!"by_cases hs{depth} : ({expr}) ≤ 0\n" ++ pad ++ "· " ++ first yes ++ pad ++ "· " ++ first no, rest)
    | _ => throw "invalid cover tree node"

open Lean Elab Tactic in
elab "cover_replay " data:str : tactic => do
  let (tac, rest) ← ofExcept (renderTree (data.getString.splitOn ";") 2 0)
  unless rest.isEmpty do throwError "trailing cover tree nodes"
  let stx ← ofExcept (Parser.runParserCategory (← getEnv) `tactic ("exact (by\n" ++ tac ++ ")"))
  evalTactic stx

end GreedyBh9
