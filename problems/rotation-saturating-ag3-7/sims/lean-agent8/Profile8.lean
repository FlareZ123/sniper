import Std

namespace RotationSaturating8
abbrev F := Fin 7
abbrev V := F × F
abbrev Pt := F × V
abbrev O := Fin 16
abbrev D := Fin 8

def zero : V := (0,0)
def rot (p : V) : V := (2*p.1,4*p.2)
def rot3 (p : V) : List V := [p,rot p,rot (rot p)]
def reprs : Array V := #[(0,1),(0,3),(1,0),(1,1),(1,2),(1,3),(1,4),(1,5),(1,6),(3,0),(3,1),(3,2),(3,3),(3,4),(3,5),(3,6)]
def rep (i : O) : V := reprs[i.val]!
def orb (i : O) : List V := rot3 (rep i)
def dirs : Array V := #[(0,1),(1,0),(1,1),(1,2),(1,3),(1,4),(1,5),(1,6)]
def dir (i : D) : V := dirs[i.val]!
def det0 (p q : V) : Bool := p.1*q.2 == p.2*q.1
def sub (p q : V) : V := (p.1-q.1,p.2-q.2)
def axisHit (p q : V) : Bool := p != q && det0 p q
def crossHit (d : V) (p q : V) : Bool := !det0 p q && !det0 (sub p q) d

def pairs {α : Type} : List α → List (α × α)
  | [] => []
  | p::ps => ps.map (p, ·) ++ pairs ps

def countPairs (f : V → V → Bool) (ps : List (V × V)) : Nat := ps.countP (fun p => f p.1 p.2)
def internal (i : O) := pairs (orb i)
def between (i j : O) := (orb i).flatMap (fun p => (orb j).map (p, ·))
def occupied (i : O) (d : D) := (orb i).any (fun p => det0 p (dir d))

def allOrbs := List.finRange 16
def allDirs := List.finRange 8

def proj (is : List O) := is.flatMap orb
def profilePairs (is : List O) := pairs (proj is)
def axisPairs : List O → List (V × V)
  | [] => []
  | i::is => [(rep i,rot (rep i))] ++ is.flatMap (fun j => (orb j).map (rep i, ·)) ++ axisPairs is

def axisCap (is : List O) := countPairs axisHit (axisPairs is)
def missCap (is : List O) (d : D) := countPairs (crossHit (dir d)) (profilePairs is)
def missing (is : List O) (d : D) := !(is.any (fun i => occupied i d))
def blocked (is : List O) : Bool :=
  (is.length == 4 && axisCap is < 6) || allDirs.any (fun d => missing is d && missCap is d < 42)

def profiles (n : Nat) (lo : Nat := 0) : List (List O) :=
  match n with
  | 0 => [[]]
  | n+1 => (allOrbs.filter (fun i => lo ≤ i.val)).flatMap (fun i => (profiles n i.val).map (i::·))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem block2 : (profiles 2).all blocked = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem block3 : (profiles 3).all blocked = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem block4 : (profiles 4).all blocked = true := by decide +kernel


-- Completeness of the sorted multiset census.
theorem profile_complete (is : List O) (lo : Nat)
    (hs : is.Pairwise (fun i j => i.val ≤ j.val))
    (hl : ∀ i ∈ is, lo ≤ i.val) : is ∈ profiles is.length lo := by
  induction is generalizing lo with
  | nil => simp [profiles]
  | cons i is ih =>
    rw [List.pairwise_cons] at hs
    simp only [List.length_cons, profiles, List.mem_flatMap, List.mem_filter, List.mem_map]
    refine ⟨i, ⟨List.mem_finRange i, decide_eq_true (hl i (by simp))⟩, ?_⟩
    exact ⟨is, ih i.val hs.2 hs.1, rfl⟩

theorem blocked_of_sorted (is : List O) (hs : is.Pairwise (fun i j => i.val ≤ j.val))
    (hn : is.length = 2 ∨ is.length = 3 ∨ is.length = 4) : blocked is = true := by
  have h := profile_complete is 0 hs (fun _ _ => Nat.zero_le _)
  rcases hn with h2 | h3 | h4
  · rw [h2] at h; exact List.all_eq_true.mp block2 is h
  · rw [h3] at h; exact List.all_eq_true.mp block3 is h
  · rw [h4] at h; exact List.all_eq_true.mp block4 is h

end RotationSaturating8
