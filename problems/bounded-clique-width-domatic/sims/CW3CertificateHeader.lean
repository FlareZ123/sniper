import Std

/-! Exact partition recurrence and inductive rejection certificates.
The graph-theoretic equivalence to clique-width is established in the accompanying
mathematical manuscript. Here the finite recurrence and rejection are checked in Lean. -/
namespace CW3Certificate

abbrev Graph := List Nat
abbrev Part := List Nat

def total (p : Part) : Nat := p.foldl (· + ·) 0

def vertices (g : Graph) (s : Nat) : List Nat :=
  (List.range g.length).filter s.testBit

def size (g : Graph) (p : Part) : Nat := (vertices g (total p)).length

def insertMask (a : Nat) : Part → Part
  | [] => [a]
  | b::bs => if a <= b then a::b::bs else b::insertMask a bs

def canon (p : Part) : Part := (p.filter (· != 0)).foldr insertMask []

def complete (g : Graph) (a b : Nat) : Bool :=
  (vertices g a).all (fun v => Nat.land (g[v]?.getD 0) b == b)

def bad (g : Graph) (p : Part) (v : Nat) : Nat :=
  let a := (p.find? (fun c => c.testBit v)).getD 0
  let targets := total (p.filter (fun b => a == b || !(complete g a b)))
  Nat.land (g[v]?.getD 0) targets

def grow (g : Graph) (p : Part) : Nat → Nat → Nat
  | 0, c => c
  | f+1, c => grow g p f ((vertices g c).foldl (fun u v => Nat.lor u (bad g p v)) c)

def comp (g : Graph) (p : Part) : Nat :=
  let seed := (vertices g (total p)).head?.getD 0
  grow g p g.length (Nat.shiftLeft 1 seed)

def restrict (p : Part) (c : Nat) : Part := canon (p.map (Nat.land c))

def left (g : Graph) (p : Part) : Part := restrict p (comp g p)
def right (g : Graph) (p : Part) : Part := restrict p (Nat.xor (total p) (comp g p))

def splitOne (g : Graph) (a : Nat) : List (Nat × Nat) :=
  let low := (vertices g a).head?.getD 0
  ((List.range a).filter (fun h => h != 0 && Nat.land a h == h && !h.testBit low)).map
    (fun h => (h, Nat.xor a h))

def refinements (g : Graph) : Part → List Part
  | [] => []
  | a::ps => ((splitOne g a).map (fun (b,c) => canon (b::c::ps))) ++
      ((refinements g ps).map (fun p => canon (a::p)))

def externalOK (g : Graph) (p : Part) : Bool :=
  let outside := Nat.xor (Nat.shiftLeft 1 g.length - 1) (total p)
  p.all (fun a => (vertices g a).all (fun v => (vertices g a).all (fun w =>
    Nat.land (g[v]?.getD 0) outside == Nat.land (g[w]?.getD 0) outside)))

def search (g : Graph) (k : Nat) : Nat → Part → Bool
  | 0, _ => false
  | fuel+1, p =>
    if size g p <= 1 then true
    else if externalOK g p then
      if comp g p = total p then
        if k <= p.length then false
        else (refinements g p).any (search g k fuel)
      else search g k fuel (left g p) && search g k fuel (right g p)
    else false

mutual
  inductive Reject (g : Graph) (k : Nat) : Part → Prop where
    | ext (p : Part) (hs : 1 < size g p) (h : externalOK g p = false) : Reject g k p
    | full (p : Part) (hs : 1 < size g p) (hc : comp g p = total p)
        (hk : k <= p.length) : Reject g k p
    | left (p : Part) (hs : 1 < size g p) (hc : comp g p ≠ total p)
        (h : Reject g k (left g p)) : Reject g k p
    | right (p : Part) (hs : 1 < size g p) (hc : comp g p ≠ total p)
        (h : Reject g k (right g p)) : Reject g k p
    | refine (p : Part) (hs : 1 < size g p) (hc : comp g p = total p)
        (hk : p.length < k) (h : RejectAll g k (refinements g p)) : Reject g k p
  inductive RejectAll (g : Graph) (k : Nat) : List Part → Prop where
    | nil : RejectAll g k []
    | cons {p : Part} {ps : List Part} (h : Reject g k p) (hs : RejectAll g k ps) :
        RejectAll g k (p::ps)
end

theorem rejectAll_mem {g k ps} (h : RejectAll g k ps) {p : Part} (hp : p ∈ ps) : Reject g k p := by
  induction ps with
  | nil => simp at hp
  | cons a as ih =>
    cases h with
    | cons h hs =>
      rcases List.mem_cons.mp hp with rfl | hp
      · exact h
      · exact ih hs hp

theorem reject_sound {g k} (fuel : Nat) {p : Part} (h : Reject g k p) : search g k fuel p = false := by
  induction fuel generalizing p with
  | zero => rfl
  | succ f ih =>
    cases h with
    | ext p hs he => simp [search, Nat.not_le.mpr hs, he]
    | full p hs hc hk => simp [search, Nat.not_le.mpr hs, hc, hk]
    | left p hs hc hr => simp [search, Nat.not_le.mpr hs, hc, ih hr]
    | right p hs hc hr => simp [search, Nat.not_le.mpr hs, hc, ih hr]
    | refine p hs hc hk hr =>
      have hn : (refinements g p).any (search g k f) = false := by
        apply List.any_eq_false.mpr
        intro r hm
        rw [ih (rejectAll_mem hr hm)]
        decide
      simp [search, Nat.not_le.mpr hs, hc, Nat.not_le.mpr hk, hn]

def H : Graph := [192,96,160,64,128,6,11,21]

set_option maxRecDepth 100000
set_option maxHeartbeats 0

end CW3Certificate
