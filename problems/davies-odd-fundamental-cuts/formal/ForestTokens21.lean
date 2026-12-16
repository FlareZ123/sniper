import Std

namespace ForestTokens21

abbrev Color := Fin 3

-- A free forest token can always avoid the incoming edge label and
-- the label of its one earlier (or preassigned) matching partner.
theorem avoid_two (a : Color) (b : Option Color) :
    Exists fun t : Color => t ≠ a /\ (forall x, b = some x -> t ≠ x) := by
  cases b with
  | none =>
    revert a
    decide
  | some b =>
    revert a b
    decide

-- The actual labels are the nonzero elements of F_2^2.
theorem third_label : forall a t : Fin 4,
    a.val != 0 -> t.val != 0 -> a != t ->
    a.val ^^^ t.val != 0 /\ a.val ^^^ t.val != a.val /\
    a.val ^^^ t.val != t.val := by decide

-- The incoming colour and already assigned partner colour may depend
-- on the entire previous history. No bound on the number of requests.
structure Request where
  incoming : List Color -> Color
  priorPartner : List Color -> Option Color

def legal (h : List Color) : List Request -> List Color -> Prop
  | [], [] => True
  | r :: rs, t :: ts =>
      t ≠ r.incoming h /\
      (forall x, r.priorPartner h = some x -> t ≠ x) /\
      legal (t :: h) rs ts
  | _, _ => False

theorem sequential_extension (h : List Color) (rs : List Request) :
    Exists fun ts => legal h rs ts := by
  induction rs generalizing h with
  | nil => exact ⟨[], trivial⟩
  | cons r rs ih =>
    obtain ⟨t, ha, hb⟩ := avoid_two (r.incoming h) (r.priorPartner h)
    obtain ⟨ts, ht⟩ := ih (t :: h)
    exact ⟨t :: ts, ha, hb, ht⟩

-- A concrete irreducible seven-port atom with triple groups given by
-- the seven lines of the Fano plane. Port 0 is the parent, and ports
-- 1 and 2 can prefer pairs {line0,line3}, {line0,line5}.
def lines : List (List Nat) :=
  [[0,1,2],[0,3,4],[0,5,6],[1,3,5],[1,4,6],[2,3,6],[2,4,5]]

def ports := List.range 7

def subsets : List Nat -> List (List Nat)
  | [] => [[]]
  | x :: xs => let ss := subsets xs; ss ++ ss.map (x :: ·)

def cutWidth (s : List Nat) : Nat :=
  (lines.filter fun l => l.any s.contains && l.any (fun x => !s.contains x)).length

theorem fano_regular :
    ports.all (fun p => (lines.filter fun l => l.contains p).length == 3) = true := by decide

theorem fano_irreducible :
    (subsets ports).all (fun s => if 2 <= s.length && s.length <= 5 then 4 <= cutWidth s else true) = true := by decide

theorem fano_exact_cuts :
    (subsets ports).all (fun s => if 2 <= s.length && s.length <= 5 then
       cutWidth s == (if s.length == 2 || s.length == 5 then 5 else 6) else true) = true := by decide

-- Incidence-list indices and actual overlap of the two marked children.
def groups (p : Nat) : List Nat :=
  (List.range lines.length).filter fun i => lines[i]!.contains p

theorem fano_marked :
    groups 0 = [0,1,2] /\ groups 1 = [0,3,4] /\ groups 2 = [0,5,6] := by decide

end ForestTokens21

#print axioms ForestTokens21.avoid_two
#print axioms ForestTokens21.third_label
#print axioms ForestTokens21.sequential_extension
#print axioms ForestTokens21.fano_regular
#print axioms ForestTokens21.fano_irreducible
#print axioms ForestTokens21.fano_exact_cuts
#print axioms ForestTokens21.fano_marked
