import Std
namespace VeCycle104b
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def words : Nat → List (List Bool)
| 0 => [[]]
| n+1 => (words n).map (false :: ·) ++ (words n).map (true :: ·)

theorem words_complete (l : List Bool) : l ∈ words l.length := by
  induction l with
  | nil => simp [words]
  | cons h t ih =>
    cases h <;> simp [words, ih]

def sel (l : List Bool) (i : Nat) : Bool := l[i]?.getD false

def closed (l : List Bool) (i : Nat) : Bool := sel l ((i+8)%9) || sel l i || sel l ((i+1)%9)

def independent (l : List Bool) : Bool := (List.range 9).all (fun i => !(sel l i && sel l ((i+1)%9)))

def ve (l : List Bool) : Bool := (List.range 9).all (fun i => closed l i || closed l ((i+1)%9))

def included (a b : List Bool) : Bool := (List.range 9).all (fun i => !sel a i || sel b i)

def proper (a b : List Bool) : Bool := included a b && !(included b a)

def literalMinimal (l : List Bool) : Bool := ve l && (words 9).all (fun a => !(proper a l && ve a))

def card (l : List Bool) : Nat := (l.filter id).length

def candidates := (words 9).filter (fun l => independent l && literalMinimal l)

theorem checked : candidates.all (fun l => card l == 3) = true := by decide

theorem count : candidates.length = 21 := by decide

theorem all_well_covered (l : List Bool) (hl : l.length = 9)
    (hi : independent l = true) (hm : literalMinimal l = true) : card l = 3 := by
  have hw := words_complete l
  rw [hl] at hw
  have hmem : l ∈ candidates := by simp [candidates, hw, hi, hm]
  have h := List.all_eq_true.mp checked l hmem
  simpa using h

#print axioms words_complete
#print axioms checked
#print axioms count
#print axioms all_well_covered
end VeCycle104b
