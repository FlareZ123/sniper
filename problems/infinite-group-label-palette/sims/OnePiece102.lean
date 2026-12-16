import Std
namespace OnePiece102
def unit (a b : Nat) : Bool := (a+1 == b) || (b+1 == a)
def f (b : Nat) : Nat := (b+1)%3
def g (b : Nat) : Nat := (b+2)%3
def count (xs : List Nat) (c : Nat) : Nat := (xs.filter (· == c)).length
def localOK (b a z : Nat) (xs : List Nat) : Bool :=
  unit a (count xs (f b)) || unit z (count xs (g b))
theorem parity_unit (x y : Nat) (hx : x ≤ 2) (hy : y ≤ 2)
    (h : x%2 ≠ y%2) : x+1=y ∨ y+1=x := by omega
theorem inward_two : ∀ b a z c : Fin 3,
    2 ≤ ((List.range 3).filter (fun l => localOK b.val a.val z.val [c.val,l])).length := by decide
theorem decorated_two : ∀ b a z c d : Fin 3, c ≠ d →
    2 ≤ ((List.range 3).filter (fun l => localOK b.val a.val z.val [c.val,d.val,l])).length := by decide
def swF (h : Nat) := 1-h
def swG (h r : Nat) := (h+r)%2
theorem ear_all : ∀ hf hg r : Fin 2,
    swF hf.val ≤ 1 ∧ swG hg.val r.val ≤ 1 ∧
    hf.val+swF hf.val=1 ∧
    (hg.val+r.val+swG hg.val r.val=0 ∨ hg.val+r.val+swG hg.val r.val=2) := by decide
theorem adaptive_switch : ∀ h : Fin 2, ∀ q : Fin 3, ∃ s : Fin 2,
    unit (h.val+s.val) q.val = true := by decide
theorem direct_unit : ∀ x : Fin 2, unit 1 (2*x.val) = true := by decide
theorem bulk_leaf : ∀ b : Fin 3, ∀ x : Fin 2,
    localOK b.val 1 (2*x.val) [b.val] = true := by decide
def witnesses : List (Nat × Nat) := [(622,63), (212,63), (101,63), (185,63), (145,63), (437,63), (92,63), (462,63), (541,61), (595,62), (622,60), (100,62), (298,61), (460,61), (145,60), (91,62), (595,59), (183,59), (100,59), (210,59), (622,55), (174,59), (91,59), (435,59), (100,56), (586,50), (595,56), (91,54), (91,56), (577,50), (622,52), (172,57), (298,31), (460,31), (587,15), (173,31), (541,31), (145,47), (578,15), (92,47), (433,30), (271,30), (172,30), (586,14), (208,30), (514,30), (91,46), (577,14), (271,27), (433,27), (586,11), (172,27), (514,27), (208,27), (577,11), (91,43), (424,18), (172,24), (91,38), (415,9), (577,8), (91,40), (172,41), (424,9)]
def bit (m i : Nat) : Bool := (m / 2^i)%2 == 1
def ep (w i : Nat) : Nat × Nat :=
  let v := (w/9^i)%9
  (v/3,v%3)
def dc (w i : Nat) : Nat := (w/4^i)%4
def incidences (w d r b : Nat) : List Nat :=
  let prev := g b
  [(ep w b).1,(ep w prev).2] ++
    (if dc d b < 3 then [dc d b] else []) ++
    (if dc d prev < 3 then [dc d prev] else []) ++
    (if bit r b then [b,g b] else [])
def rootValid (m r : Nat) (p : Nat × Nat) : Bool :=
  (List.range 3).all (fun b =>
    let e := ep p.1 b
    let x := incidences p.1 p.2 r b
    (e.1 != e.2) && ((dc p.2 b < 3) == bit m b) &&
    (count x (f b) == 1) &&
    (count x (g b) == 0 || count x (g b) == 2))
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem root_all : ∀ m r : Fin 8,
    rootValid m.val r.val (witnesses.getD (8*m.val+r.val) (0,0)) = true := by decide
#print axioms parity_unit
#print axioms inward_two
#print axioms decorated_two
#print axioms ear_all
#print axioms adaptive_switch
#print axioms direct_unit
#print axioms bulk_leaf
#print axioms root_all
end OnePiece102
