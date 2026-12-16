import Lean

private def bitsParity (n x y : Nat) : Bool :=
  (List.range n).foldl (fun a i => Bool.xor a (Nat.testBit (Nat.land x y) i)) false

private def aRow (i : Nat) : Nat := [0,4,2,0][i]!

private def glueForm (x y : Nat) : Bool := Id.run do
  let w := x % 16
  let d := x / 16 % 16
  let w' := y % 16
  let d' := y / 16 % 16
  let base := Bool.xor (bitsParity 4 w d') (bitsParity 4 d w')
  let cross := (List.range 4).foldl (fun a i =>
    Bool.xor a (if Nat.testBit w i then bitsParity 4 (aRow i) w' else false)) false
  return Bool.xor base cross

private def lVals : Array Nat := #[49,196,16,82,17,16,32,98,33,96,72,100,64,128,136,164,128]
private def xVals : Array Nat := #[52,46,61,49,66,15,9,5,68,72,30,72,65,111,48,102,111]
private def L (i : Fin 17) : Nat := lVals[i.val]!
private def X (i : Fin 17) : Nat := xVals[i.val]!
private def twL (i : Fin 17) (a b : Bool) : Nat :=
  Nat.xor (Nat.xor (L i) (if a then 8 else 0)) (if b then 1 else 0)
private def twX (i : Fin 17) (a b : Bool) : Nat :=
  Nat.xor (Nat.xor (X i) (if a then 95 else 0)) (if b then 77 else 0)

set_option maxRecDepth 2000
set_option maxHeartbeats 1500000

/- Kernel finite proof of every one of the 17^2*2^4 twist pairing cases.
   The source-tournament base-order verification remains in the companion
   Python certificate, as does the abstract A19 bound on savings. -/
theorem glue_pair_conservation :
  ∀ (i j : Fin 17) (a b c d : Bool),
    Bool.xor (glueForm (twL i a b) (twL j c d))
             (bitsParity 7 (twX i a b) (twX j c d)) =
    Bool.xor (glueForm (L i) (L j)) (bitsParity 7 (X i) (X j)) := by
  decide

#print axioms glue_pair_conservation

theorem glue_isotropic_twists :
  bitsParity 7 95 95 = false ∧
  bitsParity 7 77 77 = false ∧
  bitsParity 7 95 77 = false ∧
  glueForm 8 8 = false ∧
  glueForm 1 1 = false ∧
  glueForm 8 1 = false := by
  decide

#print axioms glue_isotropic_twists
