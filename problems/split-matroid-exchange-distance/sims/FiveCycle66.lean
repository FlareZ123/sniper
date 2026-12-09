import Std
namespace FiveCycle66

abbrev Row := Nat
abbrev State := List Row
abbrev Move := Nat × Nat × Nat × Nat

def bit (i : Nat) : Nat := 2^i
def bits (m : Nat) : List Nat := (List.range 10).filter (fun i => (m &&& bit i) != 0)
def count (m : Nat) : Nat := (bits m).length
def mask (xs : List Nat) : Nat := xs.foldl (fun m i => m ||| bit i) 0
def has (m i : Nat) : Bool := (m &&& bit i) != 0

def choose {α : Type} : Nat → List α → List (List α)
  | 0, _ => [[]]
  | _+1, [] => []
  | n+1, a::as => (choose n as).map (a::·) ++ choose (n+1) as

def prod {α : Type} : List (List α) → List (List α)
  | [] => [[]]
  | a::as => a.flatMap (fun x => (prod as).map (x::·))

def reject (b p : Nat) : Nat :=
  bit ((p+1)%5) ||| (if has b p then bit ((p+2)%5) else 0) |||
    (if has b ((p+3)%5) then 0 else bit ((p+3)%5))

def fixedOnce (fs : List Nat) : Bool := (List.range 5).all fun i =>
  (fs.filter (fun f => has f i)).length == 1

/-- Canonical equality patterns of the outside labels, in order of first use. -/
def outside : List Nat → Nat → List (List Nat)
  | [], _ => [[]]
  | f::fs, n =>
    let need := 2-count f
    (List.range (need+1)).flatMap fun k =>
      (choose k ((List.range (n-5)).map (·+5))).flatMap fun old =>
        let new := (List.range (need-k)).map (·+n)
        (outside fs (n+need-k)).map ((f ||| mask (old++new))::·)

structure Profile where
  start : State
  goal : State
  known : List Row
  bad : List Row
  deriving Repr

def packingOK (K F : List Row) : Bool :=
  F.all (fun f => !(K.contains f) && F.all (fun g => f == g || count (f &&& g) ≤ 1))

def mkProfile (rs bs ps : List Nat) : Profile :=
  let is := List.range 5
  let S := is.map (fun p => ps[p]! ||| bit p)
  let T := is.map (fun p => ps[p]! ||| bit ((p+4)%5))
  let K := is.flatMap (fun p => ((List.range 5).filter (fun j => !has rs[p]! j)).map (fun j => ps[p]! ||| bit j))
  let F := is.map (fun p => ps[p]! ||| bit bs[p]!)
  ⟨S,T,K,F⟩

def profileGroup (b : Nat) : List Profile :=
  let rs := (List.range 5).map (reject b)
  (prod (rs.map bits)).flatMap fun bs =>
    let fs := (rs.zip bs).map (fun (r,z) => r ^^^ bit z)
    if fixedOnce fs then
      ((outside fs 5).map (mkProfile rs bs)).filter (fun p => packingOK p.known p.bad)
    else []

def profiles : List Profile := (List.range 32).flatMap profileGroup

def good (p : Profile) (r : Row) : Bool := p.known.contains r ||
  p.bad.any (fun f => f != r && 2 ≤ count (r &&& f))

def step (p : Profile) (s : State) (m : Move) : Option State :=
  let (i,j,x,y) := m
  if i < s.length && j < s.length && i != j && x < 5 && y < 5 &&
      has s[i]! x && !has s[j]! x && has s[j]! y && !has s[i]! y then
    let a := s[i]! ^^^ bit x ^^^ bit y
    let b := s[j]! ^^^ bit x ^^^ bit y
    if good p a && good p b then some ((s.set i a).set j b) else none
  else none

def replay (p : Profile) (s : State) : List Move → Option State
  | [] => some s
  | m::ms => (step p s m).bind (fun t => replay p t ms)

def check (p : Profile) (ms : List Move) : Bool := ms.length ≤ 5 && replay p p.start ms == some p.goal

def witnesses : List (List Move) := [
[(0,1,3,1),(0,1,0,4),(0,2,1,2),(0,3,2,3),(1,4,3,4)],
[(0,1,0,4),(1,4,1,4),(3,4,3,2),(2,4,2,1)],
[(0,4,3,4),(0,1,0,1),(0,2,1,2),(0,3,2,3)],
[(0,2,1,2),(0,1,0,1),(0,4,1,4),(0,3,2,3),(0,4,3,1)],
[(1,3,2,3),(1,2,1,2),(1,4,3,0),(0,4,0,4)],
[(0,2,1,2),(0,3,2,3),(0,4,3,4),(0,1,0,1)],
[(1,2,1,0),(0,2,0,2),(3,4,3,2),(0,4,2,4)],
[(0,2,1,2),(0,1,0,1),(3,4,3,2),(0,4,2,4)],
[(0,1,0,4),(1,4,1,4),(2,3,2,1),(3,4,3,1)],
[(0,1,0,2),(0,3,2,3),(0,4,3,4),(1,2,1,2)],
[(0,4,3,4),(0,3,0,3),(1,2,1,0),(2,3,2,0)],
[(0,3,0,4),(1,2,1,0),(3,4,3,4),(2,3,2,0)],
[(0,1,0,4),(1,2,1,2),(1,4,3,4),(1,3,2,3)],
[(0,1,0,4),(1,3,1,3),(1,4,3,4),(2,3,2,1)],
[(0,1,0,3),(0,4,3,4),(1,2,1,2),(1,3,2,3)],
[(0,4,3,4),(0,1,0,1),(0,3,1,3),(2,3,2,1)],
[(0,2,0,4),(1,2,1,0),(2,4,2,4),(3,4,3,2)],
[(0,4,3,4),(0,1,0,1),(0,3,2,3),(0,2,1,2)],
[(0,2,1,2),(0,4,3,4),(0,1,0,1),(0,3,2,3)],
[(0,4,2,4),(0,1,0,1),(0,2,1,2),(3,4,3,2)],
[(0,3,2,3),(0,4,3,4),(0,2,0,2),(1,2,1,0)],
[(0,1,0,4),(1,2,1,2),(1,4,2,4),(3,4,3,2)],
[(0,2,1,2),(0,4,2,4),(0,1,0,1),(3,4,3,2)],
[(0,1,0,3),(0,4,3,4),(1,3,1,3),(2,3,2,1)],
[(0,3,2,3),(0,1,0,1),(0,2,1,2),(0,4,3,4)],
[(0,2,1,2),(0,3,2,3),(0,1,0,1),(0,4,3,4)]
]

/-- Actual packing model on the ten normalized label bits. -/
structure Model where
  bad : Nat → Bool
  pack : ∀ a b, bad a = true → bad b = true → a ≠ b → count (a &&& b) ≤ 1

theorem good_sound (M : Model) (p : Profile)
    (hk : ∀ r ∈ p.known, M.bad r = false)
    (hf : ∀ r ∈ p.bad, M.bad r = true)
    (r : Nat) (h : good p r = true) : M.bad r = false := by
  simp only [good, Bool.or_eq_true, List.contains_iff_mem, List.any_eq_true, Bool.and_eq_true,
    bne_iff_ne, decide_eq_true_eq] at h
  rcases h with hk' | ⟨f,hm,hne,hc⟩
  · exact hk r hk'
  · by_cases hb : M.bad r = true
    · have hp := M.pack r f hb (hf f hm) (Ne.symm hne)
      omega
    · simpa using hb

#print axioms good_sound

set_option maxHeartbeats 0
set_option maxRecDepth 20000
theorem c0 : (profileGroup 0).all (fun p => witnesses.any (check p)) = true := by decide
theorem c1 : (profileGroup 1).all (fun p => witnesses.any (check p)) = true := by decide
theorem c2 : (profileGroup 2).all (fun p => witnesses.any (check p)) = true := by decide
theorem c3 : (profileGroup 3).all (fun p => witnesses.any (check p)) = true := by decide
theorem c4 : (profileGroup 4).all (fun p => witnesses.any (check p)) = true := by decide
theorem c5 : (profileGroup 5).all (fun p => witnesses.any (check p)) = true := by decide
theorem c6 : (profileGroup 6).all (fun p => witnesses.any (check p)) = true := by decide
theorem c7 : (profileGroup 7).all (fun p => witnesses.any (check p)) = true := by decide
theorem c8 : (profileGroup 8).all (fun p => witnesses.any (check p)) = true := by decide
theorem c9 : (profileGroup 9).all (fun p => witnesses.any (check p)) = true := by decide
theorem c10 : (profileGroup 10).all (fun p => witnesses.any (check p)) = true := by decide
theorem c11 : (profileGroup 11).all (fun p => witnesses.any (check p)) = true := by decide
theorem c12 : (profileGroup 12).all (fun p => witnesses.any (check p)) = true := by decide
theorem c13 : (profileGroup 13).all (fun p => witnesses.any (check p)) = true := by decide
theorem c14 : (profileGroup 14).all (fun p => witnesses.any (check p)) = true := by decide
theorem c15 : (profileGroup 15).all (fun p => witnesses.any (check p)) = true := by decide
theorem c16 : (profileGroup 16).all (fun p => witnesses.any (check p)) = true := by decide
theorem c17 : (profileGroup 17).all (fun p => witnesses.any (check p)) = true := by decide
theorem c18 : (profileGroup 18).all (fun p => witnesses.any (check p)) = true := by decide
theorem c19 : (profileGroup 19).all (fun p => witnesses.any (check p)) = true := by decide
theorem c20 : (profileGroup 20).all (fun p => witnesses.any (check p)) = true := by decide
theorem c21 : (profileGroup 21).all (fun p => witnesses.any (check p)) = true := by decide
theorem c22 : (profileGroup 22).all (fun p => witnesses.any (check p)) = true := by decide
theorem c23 : (profileGroup 23).all (fun p => witnesses.any (check p)) = true := by decide
theorem c24 : (profileGroup 24).all (fun p => witnesses.any (check p)) = true := by decide
theorem c25 : (profileGroup 25).all (fun p => witnesses.any (check p)) = true := by decide
theorem c26 : (profileGroup 26).all (fun p => witnesses.any (check p)) = true := by decide
theorem c27 : (profileGroup 27).all (fun p => witnesses.any (check p)) = true := by decide
theorem c28 : (profileGroup 28).all (fun p => witnesses.any (check p)) = true := by decide
theorem c29 : (profileGroup 29).all (fun p => witnesses.any (check p)) = true := by decide
theorem c30 : (profileGroup 30).all (fun p => witnesses.any (check p)) = true := by decide
theorem c31 : (profileGroup 31).all (fun p => witnesses.any (check p)) = true := by decide
theorem witnessesChecked : profiles.all (fun p => witnesses.any (check p)) = true := by
  simp [profiles, List.range_succ, c0, c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13, c14, c15, c16, c17, c18, c19, c20, c21, c22, c23, c24, c25, c26, c27, c28, c29, c30, c31]
#print axioms witnessesChecked
end FiveCycle66
