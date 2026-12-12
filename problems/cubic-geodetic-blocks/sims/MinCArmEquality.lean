import Std
namespace MixedArmEq
structure Grid where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  deriving DecidableEq, Repr
def words (h : Nat) : List Nat := List.range (2^(h-3))
def edge (h w t : Nat) : Bool :=
  if 2 <= t && t <= h-2 then w.testBit (t-2) else false
def wordOK (h w : Nat) : Bool :=
  w < 2^(h-3) &&
  (List.range (h-3)).all fun k =>
    let t := k+2
    !(edge h w t && edge h w (t+1) && edge h w (t+2))
def ordinary (h w : Nat) : Nat :=
  (List.range (h-2)).countP fun k =>
    !(edge h w (k+1)) && !(edge h w (k+2))
def vOne (h a b : Nat) : Bool :=
  (List.range (h-3)).all fun k =>
    let t := k+2
    if edge h a t then
      !(edge h b (h-2-t)) && !(edge h b (h-1-t))
    else true
def uOne (h a b : Nat) : Bool :=
  (List.range (h-3)).all fun k =>
    let t := k+2
    if edge h a t then
      !(edge h b (h-t+1)) && !(edge h b (h-t+2))
    else true
def vCompat (h a b : Nat) : Bool := vOne h a b && vOne h b a
def uCompat (h a b : Nat) : Bool := uOne h a b && uOne h b a
def validGrid (h : Nat) (g : Grid) : Bool :=
  wordOK h g.a && wordOK h g.b && wordOK h g.c && wordOK h g.d &&
  uCompat h g.a g.b && uCompat h g.c g.d &&
  vCompat h g.a g.c && vCompat h g.b g.d
def ordinarySum (h : Nat) (g : Grid) : Nat :=
  ordinary h g.a + ordinary h g.b + ordinary h g.c + ordinary h g.d
def grids (h : Nat) : List Grid :=
  words h |>.flatMap fun a =>
  words h |>.flatMap fun b =>
  words h |>.flatMap fun c =>
  (words h).map fun d => {a := a, b := b, c := c, d := d}
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c6_no_budget4 : (grids 6).all (fun g => !(validGrid 6 g) || ordinarySum 6 g > 4) = true := by decide
#print axioms c6_no_budget4
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c5_classification : (grids 5).all (fun g =>
  if validGrid 5 g && ordinarySum 5 g == 4 then
    g == {a := 1, b := 2, c := 2, d := 1} || g == {a := 2, b := 1, c := 1, d := 2}
  else true) = true := by decide
#print axioms c5_classification
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c7_classification : (grids 7).all (fun g =>
  if validGrid 7 g && ordinarySum 7 g <= 4 then
    g == {a := 9, b := 9, c := 9, d := 9}
  else true) = true := by decide
#print axioms c7_classification
end MixedArmEq
