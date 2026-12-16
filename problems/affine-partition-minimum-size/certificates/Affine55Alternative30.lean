import Std.Tactic

namespace Affine55Alternative30

set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Base-five encoding t + 5*x + 25*y + 125*z + 625*w.
def digit (p i : Nat) : Nat := p / 5^i % 5

def midpoint (a b : Nat) : Nat :=
  (List.range 5).foldl (fun s i => s + (3*(digit a i + digit b i)%5)*5^i) 0

def translate (p v : Nat) : Nat :=
  (List.range 5).foldl (fun s i => s + ((digit p i + digit v i)%5)*5^i) 0

-- Equations of the alternative W-type construction. Its 16 large flats
-- share a one-dimensional direction, not a common two-space.
def inBlock (i p : Nat) : Bool :=
  let t := digit p 0; let x := digit p 1; let y := digit p 2
  let z := digit p 3; let w := digit p 4
  let r := (x+5-(t*z)%5+5-(t*t*((y+4)%5))%5)%5
  if i<16 then t == i/4+1 && r == i%4+1
  else if i<32 then
    let j := i-16; let a := if j%4==0 then 0 else j%4+1
    t == j/4+1 && y == a && r == 0
  else if i<37 then y == 1 && z == i-32 && x == t*z%5
  else if i<40 then t == 0 && x == 0 && y == i-35
  else if i<45 then t == 0 && y == (i-40)*x%5 && w == i-40
  else if i<61 then
    let j := i-45; let a := j/4+1; let h := j%4+1
    t == 0 && x == a && a*w%5 == (y+a*h)%5
  else false

def block (i : Nat) := (List.range 3125).filter (inBlock i)

def sizeOK (i : Nat) : Bool := (block i).length == if i<16 then 125 else 25

def coverOK (p : Nat) : Bool := ((List.range 61).filter fun i => inBlock i p).length == 1

-- Three large-block witnesses force every common direction to be pure w.
-- One empty-slice ray plane forces w=0.
def largeDirOK (v : Nat) : Bool :=
  v%625 == 0 || !([(0,31),(4,32),(8,33)].all fun ip => inBlock ip.1 (translate ip.2 v))

def tightOK (v : Nat) : Bool :=
  v == 0 || !([(0,31),(4,32),(8,33),(40,0)].all fun ip => inBlock ip.1 (translate ip.2 v))

-- Keep literal reductions bounded to avoid memory-intensive monolithic checks.
def chunkOK (f : Nat → Bool) (k : Nat) : Bool :=
  (List.range 125).all fun p => f (125*k+p)

theorem sizes_0 : sizeOK 0 = true := by decide
theorem sizes_1 : sizeOK 1 = true := by decide
theorem sizes_2 : sizeOK 2 = true := by decide
theorem sizes_3 : sizeOK 3 = true := by decide
theorem sizes_4 : sizeOK 4 = true := by decide
theorem sizes_5 : sizeOK 5 = true := by decide
theorem sizes_6 : sizeOK 6 = true := by decide
theorem sizes_7 : sizeOK 7 = true := by decide
theorem sizes_8 : sizeOK 8 = true := by decide
theorem sizes_9 : sizeOK 9 = true := by decide
theorem sizes_10 : sizeOK 10 = true := by decide
theorem sizes_11 : sizeOK 11 = true := by decide
theorem sizes_12 : sizeOK 12 = true := by decide
theorem sizes_13 : sizeOK 13 = true := by decide
theorem sizes_14 : sizeOK 14 = true := by decide
theorem sizes_15 : sizeOK 15 = true := by decide
theorem sizes_16 : sizeOK 16 = true := by decide
theorem sizes_17 : sizeOK 17 = true := by decide
theorem sizes_18 : sizeOK 18 = true := by decide
theorem sizes_19 : sizeOK 19 = true := by decide
theorem sizes_20 : sizeOK 20 = true := by decide
theorem sizes_21 : sizeOK 21 = true := by decide
theorem sizes_22 : sizeOK 22 = true := by decide
theorem sizes_23 : sizeOK 23 = true := by decide
theorem sizes_24 : sizeOK 24 = true := by decide
theorem sizes_25 : sizeOK 25 = true := by decide
theorem sizes_26 : sizeOK 26 = true := by decide
theorem sizes_27 : sizeOK 27 = true := by decide
theorem sizes_28 : sizeOK 28 = true := by decide
theorem sizes_29 : sizeOK 29 = true := by decide
theorem sizes_30 : sizeOK 30 = true := by decide
theorem sizes_31 : sizeOK 31 = true := by decide
theorem sizes_32 : sizeOK 32 = true := by decide
theorem sizes_33 : sizeOK 33 = true := by decide
theorem sizes_34 : sizeOK 34 = true := by decide
theorem sizes_35 : sizeOK 35 = true := by decide
theorem sizes_36 : sizeOK 36 = true := by decide
theorem sizes_37 : sizeOK 37 = true := by decide
theorem sizes_38 : sizeOK 38 = true := by decide
theorem sizes_39 : sizeOK 39 = true := by decide
theorem sizes_40 : sizeOK 40 = true := by decide
theorem sizes_41 : sizeOK 41 = true := by decide
theorem sizes_42 : sizeOK 42 = true := by decide
theorem sizes_43 : sizeOK 43 = true := by decide
theorem sizes_44 : sizeOK 44 = true := by decide
theorem sizes_45 : sizeOK 45 = true := by decide
theorem sizes_46 : sizeOK 46 = true := by decide
theorem sizes_47 : sizeOK 47 = true := by decide
theorem sizes_48 : sizeOK 48 = true := by decide
theorem sizes_49 : sizeOK 49 = true := by decide
theorem sizes_50 : sizeOK 50 = true := by decide
theorem sizes_51 : sizeOK 51 = true := by decide
theorem sizes_52 : sizeOK 52 = true := by decide
theorem sizes_53 : sizeOK 53 = true := by decide
theorem sizes_54 : sizeOK 54 = true := by decide
theorem sizes_55 : sizeOK 55 = true := by decide
theorem sizes_56 : sizeOK 56 = true := by decide
theorem sizes_57 : sizeOK 57 = true := by decide
theorem sizes_58 : sizeOK 58 = true := by decide
theorem sizes_59 : sizeOK 59 = true := by decide
theorem sizes_60 : sizeOK 60 = true := by decide

theorem sizes (i : Nat) (h : i<61) : sizeOK i = true := by
  have hcases : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 ∨ i=8 ∨ i=9 ∨ i=10 ∨ i=11 ∨ i=12 ∨ i=13 ∨ i=14 ∨ i=15 ∨ i=16 ∨ i=17 ∨ i=18 ∨ i=19 ∨ i=20 ∨ i=21 ∨ i=22 ∨ i=23 ∨ i=24 ∨ i=25 ∨ i=26 ∨ i=27 ∨ i=28 ∨ i=29 ∨ i=30 ∨ i=31 ∨ i=32 ∨ i=33 ∨ i=34 ∨ i=35 ∨ i=36 ∨ i=37 ∨ i=38 ∨ i=39 ∨ i=40 ∨ i=41 ∨ i=42 ∨ i=43 ∨ i=44 ∨ i=45 ∨ i=46 ∨ i=47 ∨ i=48 ∨ i=49 ∨ i=50 ∨ i=51 ∨ i=52 ∨ i=53 ∨ i=54 ∨ i=55 ∨ i=56 ∨ i=57 ∨ i=58 ∨ i=59 ∨ i=60 := by omega
  rcases hcases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact sizes_0
  · exact sizes_1
  · exact sizes_2
  · exact sizes_3
  · exact sizes_4
  · exact sizes_5
  · exact sizes_6
  · exact sizes_7
  · exact sizes_8
  · exact sizes_9
  · exact sizes_10
  · exact sizes_11
  · exact sizes_12
  · exact sizes_13
  · exact sizes_14
  · exact sizes_15
  · exact sizes_16
  · exact sizes_17
  · exact sizes_18
  · exact sizes_19
  · exact sizes_20
  · exact sizes_21
  · exact sizes_22
  · exact sizes_23
  · exact sizes_24
  · exact sizes_25
  · exact sizes_26
  · exact sizes_27
  · exact sizes_28
  · exact sizes_29
  · exact sizes_30
  · exact sizes_31
  · exact sizes_32
  · exact sizes_33
  · exact sizes_34
  · exact sizes_35
  · exact sizes_36
  · exact sizes_37
  · exact sizes_38
  · exact sizes_39
  · exact sizes_40
  · exact sizes_41
  · exact sizes_42
  · exact sizes_43
  · exact sizes_44
  · exact sizes_45
  · exact sizes_46
  · exact sizes_47
  · exact sizes_48
  · exact sizes_49
  · exact sizes_50
  · exact sizes_51
  · exact sizes_52
  · exact sizes_53
  · exact sizes_54
  · exact sizes_55
  · exact sizes_56
  · exact sizes_57
  · exact sizes_58
  · exact sizes_59
  · exact sizes_60

theorem coverChunks_0 : chunkOK coverOK 0 = true := by decide
theorem coverChunks_1 : chunkOK coverOK 1 = true := by decide
theorem coverChunks_2 : chunkOK coverOK 2 = true := by decide
theorem coverChunks_3 : chunkOK coverOK 3 = true := by decide
theorem coverChunks_4 : chunkOK coverOK 4 = true := by decide
theorem coverChunks_5 : chunkOK coverOK 5 = true := by decide
theorem coverChunks_6 : chunkOK coverOK 6 = true := by decide
theorem coverChunks_7 : chunkOK coverOK 7 = true := by decide
theorem coverChunks_8 : chunkOK coverOK 8 = true := by decide
theorem coverChunks_9 : chunkOK coverOK 9 = true := by decide
theorem coverChunks_10 : chunkOK coverOK 10 = true := by decide
theorem coverChunks_11 : chunkOK coverOK 11 = true := by decide
theorem coverChunks_12 : chunkOK coverOK 12 = true := by decide
theorem coverChunks_13 : chunkOK coverOK 13 = true := by decide
theorem coverChunks_14 : chunkOK coverOK 14 = true := by decide
theorem coverChunks_15 : chunkOK coverOK 15 = true := by decide
theorem coverChunks_16 : chunkOK coverOK 16 = true := by decide
theorem coverChunks_17 : chunkOK coverOK 17 = true := by decide
theorem coverChunks_18 : chunkOK coverOK 18 = true := by decide
theorem coverChunks_19 : chunkOK coverOK 19 = true := by decide
theorem coverChunks_20 : chunkOK coverOK 20 = true := by decide
theorem coverChunks_21 : chunkOK coverOK 21 = true := by decide
theorem coverChunks_22 : chunkOK coverOK 22 = true := by decide
theorem coverChunks_23 : chunkOK coverOK 23 = true := by decide
theorem coverChunks_24 : chunkOK coverOK 24 = true := by decide

theorem coverChunks (i : Nat) (h : i<25) : chunkOK coverOK i = true := by
  have hcases : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 ∨ i=8 ∨ i=9 ∨ i=10 ∨ i=11 ∨ i=12 ∨ i=13 ∨ i=14 ∨ i=15 ∨ i=16 ∨ i=17 ∨ i=18 ∨ i=19 ∨ i=20 ∨ i=21 ∨ i=22 ∨ i=23 ∨ i=24 := by omega
  rcases hcases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact coverChunks_0
  · exact coverChunks_1
  · exact coverChunks_2
  · exact coverChunks_3
  · exact coverChunks_4
  · exact coverChunks_5
  · exact coverChunks_6
  · exact coverChunks_7
  · exact coverChunks_8
  · exact coverChunks_9
  · exact coverChunks_10
  · exact coverChunks_11
  · exact coverChunks_12
  · exact coverChunks_13
  · exact coverChunks_14
  · exact coverChunks_15
  · exact coverChunks_16
  · exact coverChunks_17
  · exact coverChunks_18
  · exact coverChunks_19
  · exact coverChunks_20
  · exact coverChunks_21
  · exact coverChunks_22
  · exact coverChunks_23
  · exact coverChunks_24

theorem largeDirChunks_0 : chunkOK largeDirOK 0 = true := by decide
theorem largeDirChunks_1 : chunkOK largeDirOK 1 = true := by decide
theorem largeDirChunks_2 : chunkOK largeDirOK 2 = true := by decide
theorem largeDirChunks_3 : chunkOK largeDirOK 3 = true := by decide
theorem largeDirChunks_4 : chunkOK largeDirOK 4 = true := by decide
theorem largeDirChunks_5 : chunkOK largeDirOK 5 = true := by decide
theorem largeDirChunks_6 : chunkOK largeDirOK 6 = true := by decide
theorem largeDirChunks_7 : chunkOK largeDirOK 7 = true := by decide
theorem largeDirChunks_8 : chunkOK largeDirOK 8 = true := by decide
theorem largeDirChunks_9 : chunkOK largeDirOK 9 = true := by decide
theorem largeDirChunks_10 : chunkOK largeDirOK 10 = true := by decide
theorem largeDirChunks_11 : chunkOK largeDirOK 11 = true := by decide
theorem largeDirChunks_12 : chunkOK largeDirOK 12 = true := by decide
theorem largeDirChunks_13 : chunkOK largeDirOK 13 = true := by decide
theorem largeDirChunks_14 : chunkOK largeDirOK 14 = true := by decide
theorem largeDirChunks_15 : chunkOK largeDirOK 15 = true := by decide
theorem largeDirChunks_16 : chunkOK largeDirOK 16 = true := by decide
theorem largeDirChunks_17 : chunkOK largeDirOK 17 = true := by decide
theorem largeDirChunks_18 : chunkOK largeDirOK 18 = true := by decide
theorem largeDirChunks_19 : chunkOK largeDirOK 19 = true := by decide
theorem largeDirChunks_20 : chunkOK largeDirOK 20 = true := by decide
theorem largeDirChunks_21 : chunkOK largeDirOK 21 = true := by decide
theorem largeDirChunks_22 : chunkOK largeDirOK 22 = true := by decide
theorem largeDirChunks_23 : chunkOK largeDirOK 23 = true := by decide
theorem largeDirChunks_24 : chunkOK largeDirOK 24 = true := by decide

theorem largeDirChunks (i : Nat) (h : i<25) : chunkOK largeDirOK i = true := by
  have hcases : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 ∨ i=8 ∨ i=9 ∨ i=10 ∨ i=11 ∨ i=12 ∨ i=13 ∨ i=14 ∨ i=15 ∨ i=16 ∨ i=17 ∨ i=18 ∨ i=19 ∨ i=20 ∨ i=21 ∨ i=22 ∨ i=23 ∨ i=24 := by omega
  rcases hcases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact largeDirChunks_0
  · exact largeDirChunks_1
  · exact largeDirChunks_2
  · exact largeDirChunks_3
  · exact largeDirChunks_4
  · exact largeDirChunks_5
  · exact largeDirChunks_6
  · exact largeDirChunks_7
  · exact largeDirChunks_8
  · exact largeDirChunks_9
  · exact largeDirChunks_10
  · exact largeDirChunks_11
  · exact largeDirChunks_12
  · exact largeDirChunks_13
  · exact largeDirChunks_14
  · exact largeDirChunks_15
  · exact largeDirChunks_16
  · exact largeDirChunks_17
  · exact largeDirChunks_18
  · exact largeDirChunks_19
  · exact largeDirChunks_20
  · exact largeDirChunks_21
  · exact largeDirChunks_22
  · exact largeDirChunks_23
  · exact largeDirChunks_24

theorem tightChunks_0 : chunkOK tightOK 0 = true := by decide
theorem tightChunks_1 : chunkOK tightOK 1 = true := by decide
theorem tightChunks_2 : chunkOK tightOK 2 = true := by decide
theorem tightChunks_3 : chunkOK tightOK 3 = true := by decide
theorem tightChunks_4 : chunkOK tightOK 4 = true := by decide
theorem tightChunks_5 : chunkOK tightOK 5 = true := by decide
theorem tightChunks_6 : chunkOK tightOK 6 = true := by decide
theorem tightChunks_7 : chunkOK tightOK 7 = true := by decide
theorem tightChunks_8 : chunkOK tightOK 8 = true := by decide
theorem tightChunks_9 : chunkOK tightOK 9 = true := by decide
theorem tightChunks_10 : chunkOK tightOK 10 = true := by decide
theorem tightChunks_11 : chunkOK tightOK 11 = true := by decide
theorem tightChunks_12 : chunkOK tightOK 12 = true := by decide
theorem tightChunks_13 : chunkOK tightOK 13 = true := by decide
theorem tightChunks_14 : chunkOK tightOK 14 = true := by decide
theorem tightChunks_15 : chunkOK tightOK 15 = true := by decide
theorem tightChunks_16 : chunkOK tightOK 16 = true := by decide
theorem tightChunks_17 : chunkOK tightOK 17 = true := by decide
theorem tightChunks_18 : chunkOK tightOK 18 = true := by decide
theorem tightChunks_19 : chunkOK tightOK 19 = true := by decide
theorem tightChunks_20 : chunkOK tightOK 20 = true := by decide
theorem tightChunks_21 : chunkOK tightOK 21 = true := by decide
theorem tightChunks_22 : chunkOK tightOK 22 = true := by decide
theorem tightChunks_23 : chunkOK tightOK 23 = true := by decide
theorem tightChunks_24 : chunkOK tightOK 24 = true := by decide

theorem tightChunks (i : Nat) (h : i<25) : chunkOK tightOK i = true := by
  have hcases : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 ∨ i=6 ∨ i=7 ∨ i=8 ∨ i=9 ∨ i=10 ∨ i=11 ∨ i=12 ∨ i=13 ∨ i=14 ∨ i=15 ∨ i=16 ∨ i=17 ∨ i=18 ∨ i=19 ∨ i=20 ∨ i=21 ∨ i=22 ∨ i=23 ∨ i=24 := by omega
  rcases hcases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact tightChunks_0
  · exact tightChunks_1
  · exact tightChunks_2
  · exact tightChunks_3
  · exact tightChunks_4
  · exact tightChunks_5
  · exact tightChunks_6
  · exact tightChunks_7
  · exact tightChunks_8
  · exact tightChunks_9
  · exact tightChunks_10
  · exact tightChunks_11
  · exact tightChunks_12
  · exact tightChunks_13
  · exact tightChunks_14
  · exact tightChunks_15
  · exact tightChunks_16
  · exact tightChunks_17
  · exact tightChunks_18
  · exact tightChunks_19
  · exact tightChunks_20
  · exact tightChunks_21
  · exact tightChunks_22
  · exact tightChunks_23
  · exact tightChunks_24

theorem chunkSound (f : Nat → Bool) (h : ∀ k, k<25 → chunkOK f k = true)
    (v : Nat) (hv : v<3125) : f v = true := by
  have hc : (List.range 125).all (fun p => f (125*(v/125)+p)) = true := h (v/125) (by omega)
  have he := List.all_eq_true.mp hc (v%125) (List.mem_range.mpr (by omega))
  have hval : 125*(v/125)+v%125=v := by omega
  rw [hval] at he
  exact he

theorem coverage (p : Nat) (hp : p<3125) : coverOK p = true :=
  chunkSound coverOK coverChunks p hp

theorem largeDir (v : Nat) (hv : v<3125) : largeDirOK v = true :=
  chunkSound largeDirOK largeDirChunks v hv

theorem tight (v : Nat) (hv : v<3125) : tightOK v = true :=
  chunkSound tightOK tightChunks v hv

structure Edge where
  i : Nat
  j : Nat
  k : Nat
  a : Nat
  b : Nat
  deriving DecidableEq, Repr

def revChunk0 : List Edge := [
  ⟨0, 2, 1, 1, 11⟩,
  ⟨0, 16, 2, 1, 21⟩,
  ⟨0, 17, 2, 1, 56⟩,
  ⟨0, 18, 2, 1, 86⟩,
  ⟨0, 19, 2, 1, 116⟩,
  ⟨0, 32, 2, 1, 26⟩,
  ⟨0, 33, 2, 1, 156⟩,
  ⟨0, 34, 2, 1, 286⟩,
  ⟨0, 35, 2, 1, 416⟩,
  ⟨0, 36, 2, 1, 546⟩,
  ⟨0, 37, 32, 1, 50⟩,
  ⟨0, 38, 36, 121, 450⟩,
  ⟨0, 39, 35, 91, 225⟩,
  ⟨0, 40, 32, 61, 15⟩,
  ⟨0, 41, 34, 1, 1185⟩,
  ⟨0, 42, 33, 1, 1555⟩,
  ⟨0, 43, 36, 1, 2320⟩,
  ⟨0, 44, 35, 1, 2690⟩,
  ⟨0, 45, 33, 1, 2180⟩,
  ⟨0, 46, 33, 1, 2805⟩,
  ⟨0, 47, 33, 1, 305⟩,
  ⟨0, 48, 33, 1, 930⟩,
  ⟨0, 49, 34, 1, 1810⟩,
  ⟨0, 50, 34, 1, 2435⟩,
  ⟨0, 51, 34, 1, 3060⟩,
  ⟨0, 52, 34, 1, 560⟩,
  ⟨0, 53, 35, 1, 190⟩,
  ⟨0, 54, 35, 1, 815⟩,
  ⟨0, 55, 35, 1, 1440⟩,
  ⟨0, 56, 35, 1, 2065⟩,
  ⟨0, 57, 36, 1, 2945⟩,
  ⟨0, 58, 36, 1, 445⟩,
  ⟨0, 59, 36, 1, 1070⟩,
  ⟨0, 60, 36, 1, 1695⟩,
  ⟨1, 16, 0, 6, 21⟩,
  ⟨1, 17, 0, 6, 56⟩,
  ⟨1, 18, 0, 6, 86⟩,
  ⟨1, 19, 0, 6, 116⟩,
  ⟨1, 32, 0, 6, 26⟩,
  ⟨1, 33, 0, 6, 156⟩,
  ⟨1, 34, 0, 6, 286⟩,
  ⟨1, 35, 0, 6, 416⟩,
  ⟨1, 36, 0, 6, 546⟩,
  ⟨1, 37, 33, 6, 300⟩,
  ⟨1, 38, 32, 101, 75⟩,
  ⟨1, 39, 36, 96, 475⟩,
  ⟨1, 40, 32, 66, 10⟩,
  ⟨1, 41, 35, 6, 810⟩,
  ⟨1, 42, 34, 6, 1805⟩,
  ⟨1, 43, 32, 6, 1945⟩,
  ⟨1, 44, 36, 6, 2940⟩,
  ⟨1, 45, 34, 6, 2430⟩,
  ⟨1, 46, 34, 6, 3055⟩,
  ⟨1, 47, 34, 6, 555⟩,
  ⟨1, 48, 34, 6, 1180⟩,
  ⟨1, 49, 35, 6, 1435⟩,
  ⟨1, 50, 35, 6, 2060⟩,
  ⟨1, 51, 35, 6, 2685⟩,
  ⟨1, 52, 35, 6, 185⟩,
  ⟨1, 53, 36, 6, 440⟩,
  ⟨1, 54, 36, 6, 1065⟩,
  ⟨1, 55, 36, 6, 1690⟩,
  ⟨1, 56, 36, 6, 2315⟩,
  ⟨1, 57, 32, 6, 2570⟩
]

def revChunk1 : List Edge := [
  ⟨1, 58, 32, 6, 70⟩,
  ⟨1, 59, 32, 6, 695⟩,
  ⟨1, 60, 32, 6, 1320⟩,
  ⟨2, 3, 0, 11, 16⟩,
  ⟨2, 16, 3, 11, 21⟩,
  ⟨2, 17, 3, 11, 56⟩,
  ⟨2, 18, 3, 11, 86⟩,
  ⟨2, 19, 3, 11, 116⟩,
  ⟨2, 32, 3, 11, 26⟩,
  ⟨2, 33, 3, 11, 156⟩,
  ⟨2, 34, 3, 11, 286⟩,
  ⟨2, 35, 3, 11, 416⟩,
  ⟨2, 36, 3, 11, 546⟩,
  ⟨2, 37, 34, 11, 550⟩,
  ⟨2, 38, 33, 106, 325⟩,
  ⟨2, 39, 32, 76, 100⟩,
  ⟨2, 40, 32, 71, 5⟩,
  ⟨2, 41, 36, 11, 1060⟩,
  ⟨2, 42, 35, 11, 1430⟩,
  ⟨2, 43, 33, 11, 2195⟩,
  ⟨2, 44, 32, 11, 2565⟩,
  ⟨2, 45, 35, 11, 2055⟩,
  ⟨2, 46, 35, 11, 2680⟩,
  ⟨2, 47, 35, 11, 180⟩,
  ⟨2, 48, 35, 11, 805⟩,
  ⟨2, 49, 36, 11, 1685⟩,
  ⟨2, 50, 36, 11, 2310⟩,
  ⟨2, 51, 36, 11, 2935⟩,
  ⟨2, 52, 36, 11, 435⟩,
  ⟨2, 53, 32, 11, 65⟩,
  ⟨2, 54, 32, 11, 690⟩,
  ⟨2, 55, 32, 11, 1315⟩,
  ⟨2, 56, 32, 11, 1940⟩,
  ⟨2, 57, 33, 11, 2820⟩,
  ⟨2, 58, 33, 11, 320⟩,
  ⟨2, 59, 33, 11, 945⟩,
  ⟨2, 60, 33, 11, 1570⟩,
  ⟨3, 16, 1, 16, 21⟩,
  ⟨3, 17, 1, 16, 56⟩,
  ⟨3, 18, 1, 16, 86⟩,
  ⟨3, 19, 1, 16, 116⟩,
  ⟨3, 32, 1, 16, 26⟩,
  ⟨3, 33, 1, 16, 156⟩,
  ⟨3, 34, 1, 16, 286⟩,
  ⟨3, 35, 1, 16, 416⟩,
  ⟨3, 36, 1, 16, 546⟩,
  ⟨3, 37, 35, 16, 175⟩,
  ⟨3, 38, 34, 111, 575⟩,
  ⟨3, 39, 33, 81, 350⟩,
  ⟨3, 40, 32, 51, 0⟩,
  ⟨3, 41, 32, 16, 685⟩,
  ⟨3, 42, 36, 16, 1680⟩,
  ⟨3, 43, 34, 16, 2445⟩,
  ⟨3, 44, 33, 16, 2815⟩,
  ⟨3, 45, 36, 16, 2305⟩,
  ⟨3, 46, 36, 16, 2930⟩,
  ⟨3, 47, 36, 16, 430⟩,
  ⟨3, 48, 36, 16, 1055⟩,
  ⟨3, 49, 32, 16, 1310⟩,
  ⟨3, 50, 32, 16, 1935⟩,
  ⟨3, 51, 32, 16, 2560⟩,
  ⟨3, 52, 32, 16, 60⟩,
  ⟨3, 53, 33, 16, 315⟩,
  ⟨3, 54, 33, 16, 940⟩
]

def revChunk2 : List Edge := [
  ⟨3, 55, 33, 16, 1565⟩,
  ⟨3, 56, 33, 16, 2190⟩,
  ⟨3, 57, 34, 16, 3070⟩,
  ⟨3, 58, 34, 16, 570⟩,
  ⟨3, 59, 34, 16, 1195⟩,
  ⟨3, 60, 34, 16, 1820⟩,
  ⟨4, 32, 3, 12, 25⟩,
  ⟨4, 33, 0, 12, 150⟩,
  ⟨4, 34, 2, 12, 275⟩,
  ⟨4, 35, 3, 32, 400⟩,
  ⟨4, 36, 1, 12, 525⟩,
  ⟨4, 37, 0, 12, 50⟩,
  ⟨4, 38, 2, 12, 75⟩,
  ⟨4, 39, 1, 12, 225⟩,
  ⟨4, 40, 1, 12, 0⟩,
  ⟨4, 41, 1, 12, 625⟩,
  ⟨4, 42, 1, 12, 1250⟩,
  ⟨4, 43, 1, 12, 1875⟩,
  ⟨4, 44, 1, 12, 2500⟩,
  ⟨4, 45, 2, 12, 105⟩,
  ⟨4, 46, 0, 12, 80⟩,
  ⟨4, 47, 3, 12, 55⟩,
  ⟨4, 48, 1, 12, 30⟩,
  ⟨4, 49, 3, 12, 85⟩,
  ⟨4, 50, 1, 12, 160⟩,
  ⟨4, 51, 0, 12, 110⟩,
  ⟨4, 52, 1, 12, 60⟩,
  ⟨4, 53, 32, 12, 65⟩,
  ⟨4, 54, 3, 12, 115⟩,
  ⟨4, 55, 2, 12, 40⟩,
  ⟨4, 56, 1, 12, 90⟩,
  ⟨4, 57, 0, 12, 45⟩,
  ⟨4, 58, 2, 12, 70⟩,
  ⟨4, 59, 1, 12, 220⟩,
  ⟨4, 60, 1, 12, 120⟩,
  ⟨5, 32, 1, 17, 25⟩,
  ⟨5, 33, 3, 17, 150⟩,
  ⟨5, 34, 0, 17, 275⟩,
  ⟨5, 35, 2, 17, 400⟩,
  ⟨5, 36, 4, 17, 542⟩,
  ⟨5, 37, 3, 17, 50⟩,
  ⟨5, 38, 0, 17, 75⟩,
  ⟨5, 39, 2, 17, 100⟩,
  ⟨5, 40, 2, 17, 5⟩,
  ⟨5, 41, 32, 17, 685⟩,
  ⟨5, 42, 0, 17, 1290⟩,
  ⟨5, 43, 2, 17, 1910⟩,
  ⟨5, 44, 3, 17, 2545⟩,
  ⟨5, 45, 0, 17, 105⟩,
  ⟨5, 46, 3, 17, 80⟩,
  ⟨5, 47, 1, 17, 55⟩,
  ⟨5, 48, 1, 17, 155⟩,
  ⟨5, 49, 1, 17, 85⟩,
  ⟨5, 50, 2, 17, 35⟩,
  ⟨5, 51, 3, 17, 110⟩,
  ⟨5, 52, 32, 17, 60⟩,
  ⟨5, 53, 2, 17, 65⟩,
  ⟨5, 54, 1, 17, 115⟩,
  ⟨5, 55, 0, 17, 40⟩,
  ⟨5, 56, 1, 17, 215⟩,
  ⟨5, 57, 3, 17, 45⟩,
  ⟨5, 58, 0, 17, 70⟩,
  ⟨5, 59, 2, 17, 95⟩,
  ⟨5, 60, 1, 17, 245⟩
]

def revChunk3 : List Edge := [
  ⟨6, 32, 3, 42, 25⟩,
  ⟨6, 33, 1, 22, 150⟩,
  ⟨6, 34, 3, 22, 275⟩,
  ⟨6, 35, 0, 22, 400⟩,
  ⟨6, 36, 2, 22, 525⟩,
  ⟨6, 37, 1, 22, 50⟩,
  ⟨6, 38, 3, 22, 75⟩,
  ⟨6, 39, 0, 22, 100⟩,
  ⟨6, 40, 2, 22, 0⟩,
  ⟨6, 41, 2, 22, 625⟩,
  ⟨6, 42, 2, 22, 1250⟩,
  ⟨6, 43, 2, 22, 1875⟩,
  ⟨6, 44, 2, 22, 2500⟩,
  ⟨6, 45, 3, 22, 105⟩,
  ⟨6, 46, 1, 22, 80⟩,
  ⟨6, 47, 32, 22, 55⟩,
  ⟨6, 48, 2, 22, 30⟩,
  ⟨6, 49, 1, 22, 210⟩,
  ⟨6, 50, 0, 22, 35⟩,
  ⟨6, 51, 1, 22, 110⟩,
  ⟨6, 52, 2, 22, 60⟩,
  ⟨6, 53, 0, 22, 65⟩,
  ⟨6, 54, 1, 22, 240⟩,
  ⟨6, 55, 3, 22, 40⟩,
  ⟨6, 56, 2, 22, 90⟩,
  ⟨6, 57, 1, 22, 45⟩,
  ⟨6, 58, 3, 22, 70⟩,
  ⟨6, 59, 0, 22, 95⟩,
  ⟨6, 60, 2, 22, 120⟩,
  ⟨7, 32, 2, 2, 25⟩,
  ⟨7, 33, 5, 2, 162⟩,
  ⟨7, 34, 1, 2, 275⟩,
  ⟨7, 35, 3, 2, 400⟩,
  ⟨7, 36, 0, 2, 525⟩,
  ⟨7, 37, 32, 2, 50⟩,
  ⟨7, 38, 1, 2, 75⟩,
  ⟨7, 39, 3, 2, 100⟩,
  ⟨7, 40, 0, 2, 0⟩,
  ⟨7, 41, 0, 2, 625⟩,
  ⟨7, 42, 0, 2, 1250⟩,
  ⟨7, 43, 0, 2, 1875⟩,
  ⟨7, 44, 0, 2, 2500⟩,
  ⟨7, 45, 1, 2, 105⟩,
  ⟨7, 46, 1, 2, 205⟩,
  ⟨7, 47, 2, 2, 55⟩,
  ⟨7, 48, 0, 2, 30⟩,
  ⟨7, 49, 2, 2, 85⟩,
  ⟨7, 50, 3, 2, 35⟩,
  ⟨7, 51, 1, 2, 235⟩,
  ⟨7, 52, 0, 2, 60⟩,
  ⟨7, 53, 3, 2, 65⟩,
  ⟨7, 54, 2, 2, 115⟩,
  ⟨7, 55, 1, 2, 40⟩,
  ⟨7, 56, 0, 2, 90⟩,
  ⟨7, 57, 1, 2, 170⟩,
  ⟨7, 58, 1, 2, 70⟩,
  ⟨7, 59, 3, 2, 95⟩,
  ⟨7, 60, 0, 2, 120⟩,
  ⟨8, 32, 6, 13, 26⟩,
  ⟨8, 33, 2, 13, 174⟩,
  ⟨8, 34, 5, 13, 286⟩,
  ⟨8, 35, 0, 13, 414⟩,
  ⟨8, 36, 4, 13, 546⟩,
  ⟨8, 37, 36, 13, 425⟩
]

def revChunk4 : List Edge := [
  ⟨8, 38, 33, 118, 325⟩,
  ⟨8, 39, 35, 98, 225⟩,
  ⟨8, 40, 32, 53, 0⟩,
  ⟨8, 41, 35, 13, 810⟩,
  ⟨8, 42, 33, 13, 1555⟩,
  ⟨8, 43, 34, 13, 2445⟩,
  ⟨8, 44, 32, 13, 2565⟩,
  ⟨8, 45, 33, 13, 2180⟩,
  ⟨8, 46, 33, 13, 2805⟩,
  ⟨8, 47, 33, 13, 305⟩,
  ⟨8, 48, 33, 13, 930⟩,
  ⟨8, 49, 35, 13, 1435⟩,
  ⟨8, 50, 35, 13, 2060⟩,
  ⟨8, 51, 35, 13, 2685⟩,
  ⟨8, 52, 35, 13, 185⟩,
  ⟨8, 53, 32, 13, 65⟩,
  ⟨8, 54, 32, 13, 690⟩,
  ⟨8, 55, 32, 13, 1315⟩,
  ⟨8, 56, 32, 13, 1940⟩,
  ⟨8, 57, 34, 13, 3070⟩,
  ⟨8, 58, 34, 13, 570⟩,
  ⟨8, 59, 34, 13, 1195⟩,
  ⟨8, 60, 34, 13, 1820⟩,
  ⟨9, 32, 4, 18, 26⟩,
  ⟨9, 33, 6, 18, 156⟩,
  ⟨9, 34, 8, 18, 283⟩,
  ⟨9, 35, 3, 18, 414⟩,
  ⟨9, 36, 2, 18, 534⟩,
  ⟨9, 37, 33, 18, 300⟩,
  ⟨9, 38, 35, 123, 200⟩,
  ⟨9, 39, 32, 78, 100⟩,
  ⟨9, 40, 32, 58, 20⟩,
  ⟨9, 41, 32, 18, 685⟩,
  ⟨9, 42, 35, 18, 1430⟩,
  ⟨9, 43, 36, 18, 2320⟩,
  ⟨9, 44, 34, 18, 3065⟩,
  ⟨9, 45, 35, 18, 2055⟩,
  ⟨9, 46, 35, 18, 2680⟩,
  ⟨9, 47, 35, 18, 180⟩,
  ⟨9, 48, 35, 18, 805⟩,
  ⟨9, 49, 32, 18, 1310⟩,
  ⟨9, 50, 32, 18, 1935⟩,
  ⟨9, 51, 32, 18, 2560⟩,
  ⟨9, 52, 32, 18, 60⟩,
  ⟨9, 53, 34, 18, 565⟩,
  ⟨9, 54, 34, 18, 1190⟩,
  ⟨9, 55, 34, 18, 1815⟩,
  ⟨9, 56, 34, 18, 2440⟩,
  ⟨9, 57, 36, 18, 2945⟩,
  ⟨9, 58, 36, 18, 445⟩,
  ⟨9, 59, 36, 18, 1070⟩,
  ⟨9, 60, 36, 18, 1695⟩,
  ⟨10, 32, 7, 23, 26⟩,
  ⟨10, 33, 4, 23, 156⟩,
  ⟨10, 34, 6, 23, 286⟩,
  ⟨10, 35, 1, 23, 414⟩,
  ⟨10, 36, 0, 23, 534⟩,
  ⟨10, 37, 35, 23, 175⟩,
  ⟨10, 38, 32, 103, 75⟩,
  ⟨10, 39, 34, 83, 600⟩,
  ⟨10, 40, 32, 63, 15⟩,
  ⟨10, 41, 34, 23, 1185⟩,
  ⟨10, 42, 32, 23, 1305⟩,
  ⟨10, 43, 33, 23, 2195⟩
]

def revChunk5 : List Edge := [
  ⟨10, 44, 36, 23, 2940⟩,
  ⟨10, 45, 32, 23, 1930⟩,
  ⟨10, 46, 32, 23, 2555⟩,
  ⟨10, 47, 32, 23, 55⟩,
  ⟨10, 48, 32, 23, 680⟩,
  ⟨10, 49, 34, 23, 1810⟩,
  ⟨10, 50, 34, 23, 2435⟩,
  ⟨10, 51, 34, 23, 3060⟩,
  ⟨10, 52, 34, 23, 560⟩,
  ⟨10, 53, 36, 23, 440⟩,
  ⟨10, 54, 36, 23, 1065⟩,
  ⟨10, 55, 36, 23, 1690⟩,
  ⟨10, 56, 36, 23, 2315⟩,
  ⟨10, 57, 33, 23, 2820⟩,
  ⟨10, 58, 33, 23, 320⟩,
  ⟨10, 59, 33, 23, 945⟩,
  ⟨10, 60, 33, 23, 1570⟩,
  ⟨11, 32, 5, 3, 26⟩,
  ⟨11, 33, 7, 3, 156⟩,
  ⟨11, 34, 9, 3, 283⟩,
  ⟨11, 35, 6, 3, 416⟩,
  ⟨11, 36, 3, 3, 534⟩,
  ⟨11, 37, 32, 3, 50⟩,
  ⟨11, 38, 34, 108, 575⟩,
  ⟨11, 39, 36, 88, 475⟩,
  ⟨11, 40, 32, 68, 10⟩,
  ⟨11, 41, 36, 3, 1060⟩,
  ⟨11, 42, 34, 3, 1805⟩,
  ⟨11, 43, 35, 3, 2070⟩,
  ⟨11, 44, 33, 3, 2815⟩,
  ⟨11, 45, 34, 3, 2430⟩,
  ⟨11, 46, 34, 3, 3055⟩,
  ⟨11, 47, 34, 3, 555⟩,
  ⟨11, 48, 34, 3, 1180⟩,
  ⟨11, 49, 36, 3, 1685⟩,
  ⟨11, 50, 36, 3, 2310⟩,
  ⟨11, 51, 36, 3, 2935⟩,
  ⟨11, 52, 36, 3, 435⟩,
  ⟨11, 53, 33, 3, 315⟩,
  ⟨11, 54, 33, 3, 940⟩,
  ⟨11, 55, 33, 3, 1565⟩,
  ⟨11, 56, 33, 3, 2190⟩,
  ⟨11, 57, 35, 3, 2695⟩,
  ⟨11, 58, 35, 3, 195⟩,
  ⟨11, 59, 35, 3, 820⟩,
  ⟨11, 60, 35, 3, 1445⟩,
  ⟨12, 32, 5, 4, 25⟩,
  ⟨12, 33, 4, 4, 150⟩,
  ⟨12, 34, 8, 4, 297⟩,
  ⟨12, 35, 7, 4, 400⟩,
  ⟨12, 36, 6, 4, 525⟩,
  ⟨12, 37, 32, 4, 50⟩,
  ⟨12, 38, 6, 4, 75⟩,
  ⟨12, 39, 4, 4, 100⟩,
  ⟨12, 40, 7, 4, 0⟩,
  ⟨12, 41, 7, 4, 625⟩,
  ⟨12, 42, 7, 4, 1250⟩,
  ⟨12, 43, 7, 4, 1875⟩,
  ⟨12, 44, 7, 4, 2500⟩,
  ⟨12, 45, 7, 4, 105⟩,
  ⟨12, 46, 4, 4, 80⟩,
  ⟨12, 47, 6, 4, 55⟩,
  ⟨12, 48, 7, 4, 155⟩,
  ⟨12, 49, 7, 4, 85⟩
]

def revChunk6 : List Edge := [
  ⟨12, 50, 6, 4, 35⟩,
  ⟨12, 51, 5, 4, 110⟩,
  ⟨12, 52, 4, 4, 60⟩,
  ⟨12, 53, 7, 4, 65⟩,
  ⟨12, 54, 7, 4, 240⟩,
  ⟨12, 55, 4, 4, 40⟩,
  ⟨12, 56, 5, 4, 90⟩,
  ⟨12, 57, 7, 4, 45⟩,
  ⟨12, 58, 5, 4, 70⟩,
  ⟨12, 59, 7, 4, 220⟩,
  ⟨12, 60, 6, 4, 120⟩,
  ⟨13, 32, 0, 9, 28⟩,
  ⟨13, 33, 7, 9, 150⟩,
  ⟨13, 34, 6, 9, 275⟩,
  ⟨13, 35, 5, 9, 400⟩,
  ⟨13, 36, 4, 9, 525⟩,
  ⟨13, 37, 6, 9, 50⟩,
  ⟨13, 38, 4, 9, 75⟩,
  ⟨13, 39, 7, 9, 100⟩,
  ⟨13, 40, 5, 9, 0⟩,
  ⟨13, 41, 5, 9, 625⟩,
  ⟨13, 42, 5, 9, 1250⟩,
  ⟨13, 43, 5, 9, 1875⟩,
  ⟨13, 44, 5, 9, 2500⟩,
  ⟨13, 45, 5, 9, 105⟩,
  ⟨13, 46, 7, 9, 80⟩,
  ⟨13, 47, 4, 9, 55⟩,
  ⟨13, 48, 6, 9, 30⟩,
  ⟨13, 49, 5, 9, 85⟩,
  ⟨13, 50, 4, 9, 35⟩,
  ⟨13, 51, 7, 9, 235⟩,
  ⟨13, 52, 7, 9, 60⟩,
  ⟨13, 53, 5, 9, 65⟩,
  ⟨13, 54, 6, 9, 115⟩,
  ⟨13, 55, 7, 9, 40⟩,
  ⟨13, 56, 7, 9, 215⟩,
  ⟨13, 57, 5, 9, 45⟩,
  ⟨13, 58, 32, 9, 70⟩,
  ⟨13, 59, 6, 9, 95⟩,
  ⟨13, 60, 4, 9, 120⟩,
  ⟨14, 32, 6, 14, 25⟩,
  ⟨14, 33, 5, 14, 150⟩,
  ⟨14, 34, 4, 14, 275⟩,
  ⟨14, 35, 11, 14, 407⟩,
  ⟨14, 36, 7, 14, 525⟩,
  ⟨14, 37, 4, 14, 50⟩,
  ⟨14, 38, 7, 14, 75⟩,
  ⟨14, 39, 5, 14, 100⟩,
  ⟨14, 40, 6, 14, 5⟩,
  ⟨14, 41, 4, 14, 655⟩,
  ⟨14, 42, 5, 14, 1290⟩,
  ⟨14, 43, 7, 14, 1910⟩,
  ⟨14, 44, 32, 14, 2565⟩,
  ⟨14, 45, 7, 14, 230⟩,
  ⟨14, 46, 5, 14, 80⟩,
  ⟨14, 47, 7, 14, 55⟩,
  ⟨14, 48, 4, 14, 30⟩,
  ⟨14, 49, 7, 14, 210⟩,
  ⟨14, 50, 7, 14, 35⟩,
  ⟨14, 51, 6, 14, 110⟩,
  ⟨14, 52, 5, 14, 60⟩,
  ⟨14, 53, 32, 14, 65⟩,
  ⟨14, 54, 4, 14, 115⟩,
  ⟨14, 55, 5, 14, 40⟩
]

def revChunk7 : List Edge := [
  ⟨14, 56, 6, 14, 90⟩,
  ⟨14, 57, 7, 14, 170⟩,
  ⟨14, 58, 6, 14, 70⟩,
  ⟨14, 59, 4, 14, 95⟩,
  ⟨14, 60, 7, 14, 120⟩,
  ⟨15, 32, 4, 19, 25⟩,
  ⟨15, 33, 10, 19, 162⟩,
  ⟨15, 34, 7, 19, 275⟩,
  ⟨15, 35, 6, 19, 400⟩,
  ⟨15, 36, 5, 19, 525⟩,
  ⟨15, 37, 7, 19, 50⟩,
  ⟨15, 38, 5, 19, 75⟩,
  ⟨15, 39, 7, 19, 225⟩,
  ⟨15, 40, 6, 19, 0⟩,
  ⟨15, 41, 6, 19, 625⟩,
  ⟨15, 42, 6, 19, 1250⟩,
  ⟨15, 43, 6, 19, 1875⟩,
  ⟨15, 44, 6, 19, 2500⟩,
  ⟨15, 45, 6, 19, 105⟩,
  ⟨15, 46, 7, 19, 205⟩,
  ⟨15, 47, 5, 19, 55⟩,
  ⟨15, 48, 7, 19, 30⟩,
  ⟨15, 49, 6, 19, 85⟩,
  ⟨15, 50, 5, 19, 35⟩,
  ⟨15, 51, 4, 19, 110⟩,
  ⟨15, 52, 32, 19, 60⟩,
  ⟨15, 53, 6, 19, 65⟩,
  ⟨15, 54, 7, 19, 115⟩,
  ⟨15, 55, 7, 19, 165⟩,
  ⟨15, 56, 4, 19, 90⟩,
  ⟨15, 57, 6, 19, 45⟩,
  ⟨15, 58, 4, 19, 70⟩,
  ⟨15, 59, 7, 19, 95⟩,
  ⟨15, 60, 5, 19, 120⟩,
  ⟨16, 32, 11, 21, 25⟩,
  ⟨16, 33, 15, 21, 162⟩,
  ⟨16, 34, 8, 21, 275⟩,
  ⟨16, 35, 9, 21, 400⟩,
  ⟨16, 36, 10, 21, 525⟩,
  ⟨16, 37, 9, 21, 50⟩,
  ⟨16, 38, 8, 21, 200⟩,
  ⟨16, 39, 10, 21, 100⟩,
  ⟨16, 40, 8, 21, 0⟩,
  ⟨16, 41, 8, 21, 625⟩,
  ⟨16, 42, 8, 21, 1250⟩,
  ⟨16, 43, 8, 21, 1875⟩,
  ⟨16, 44, 8, 21, 2500⟩,
  ⟨16, 45, 8, 21, 105⟩,
  ⟨16, 46, 10, 21, 80⟩,
  ⟨16, 47, 32, 21, 55⟩,
  ⟨16, 48, 9, 21, 30⟩,
  ⟨16, 49, 8, 21, 85⟩,
  ⟨16, 50, 8, 21, 160⟩,
  ⟨16, 51, 11, 21, 110⟩,
  ⟨16, 52, 10, 21, 60⟩,
  ⟨16, 53, 8, 21, 65⟩,
  ⟨16, 54, 9, 21, 115⟩,
  ⟨16, 55, 10, 21, 40⟩,
  ⟨16, 56, 11, 21, 90⟩,
  ⟨16, 57, 8, 21, 45⟩,
  ⟨16, 58, 11, 21, 70⟩,
  ⟨16, 59, 9, 21, 95⟩,
  ⟨16, 60, 8, 21, 245⟩,
  ⟨17, 32, 8, 56, 25⟩
]

def revChunk8 : List Edge := [
  ⟨17, 33, 9, 56, 150⟩,
  ⟨17, 34, 10, 56, 275⟩,
  ⟨17, 35, 11, 56, 400⟩,
  ⟨17, 36, 6, 56, 538⟩,
  ⟨17, 37, 11, 56, 50⟩,
  ⟨17, 38, 9, 56, 75⟩,
  ⟨17, 39, 8, 56, 225⟩,
  ⟨17, 40, 10, 56, 0⟩,
  ⟨17, 41, 10, 56, 625⟩,
  ⟨17, 42, 10, 56, 1250⟩,
  ⟨17, 43, 10, 56, 1875⟩,
  ⟨17, 44, 10, 56, 2500⟩,
  ⟨17, 45, 10, 56, 105⟩,
  ⟨17, 46, 8, 56, 205⟩,
  ⟨17, 47, 9, 56, 55⟩,
  ⟨17, 48, 11, 56, 30⟩,
  ⟨17, 49, 10, 56, 85⟩,
  ⟨17, 50, 9, 56, 35⟩,
  ⟨17, 51, 8, 56, 110⟩,
  ⟨17, 52, 8, 56, 185⟩,
  ⟨17, 53, 10, 56, 65⟩,
  ⟨17, 54, 11, 56, 115⟩,
  ⟨17, 55, 8, 56, 165⟩,
  ⟨17, 56, 8, 56, 90⟩,
  ⟨17, 57, 10, 56, 45⟩,
  ⟨17, 58, 8, 56, 70⟩,
  ⟨17, 59, 11, 56, 95⟩,
  ⟨17, 60, 9, 56, 120⟩,
  ⟨18, 32, 9, 86, 25⟩,
  ⟨18, 33, 10, 86, 150⟩,
  ⟨18, 34, 11, 86, 275⟩,
  ⟨18, 35, 13, 86, 407⟩,
  ⟨18, 36, 8, 86, 525⟩,
  ⟨18, 37, 8, 86, 175⟩,
  ⟨18, 38, 10, 86, 75⟩,
  ⟨18, 39, 8, 86, 100⟩,
  ⟨18, 40, 11, 86, 0⟩,
  ⟨18, 41, 11, 86, 625⟩,
  ⟨18, 42, 11, 86, 1250⟩,
  ⟨18, 43, 11, 86, 1875⟩,
  ⟨18, 44, 11, 86, 2500⟩,
  ⟨18, 45, 11, 86, 105⟩,
  ⟨18, 46, 8, 86, 80⟩,
  ⟨18, 47, 10, 86, 55⟩,
  ⟨18, 48, 8, 86, 155⟩,
  ⟨18, 49, 11, 86, 85⟩,
  ⟨18, 50, 10, 86, 35⟩,
  ⟨18, 51, 9, 86, 110⟩,
  ⟨18, 52, 8, 86, 60⟩,
  ⟨18, 53, 11, 86, 65⟩,
  ⟨18, 54, 32, 86, 115⟩,
  ⟨18, 55, 8, 86, 40⟩,
  ⟨18, 56, 9, 86, 90⟩,
  ⟨18, 57, 11, 86, 45⟩,
  ⟨18, 58, 9, 86, 70⟩,
  ⟨18, 59, 8, 86, 220⟩,
  ⟨18, 60, 10, 86, 120⟩,
  ⟨19, 32, 10, 116, 25⟩,
  ⟨19, 33, 11, 116, 150⟩,
  ⟨19, 34, 7, 116, 283⟩,
  ⟨19, 35, 8, 116, 400⟩,
  ⟨19, 36, 9, 116, 525⟩,
  ⟨19, 37, 8, 116, 50⟩,
  ⟨19, 38, 11, 116, 75⟩
]

def revChunk9 : List Edge := [
  ⟨19, 39, 9, 116, 100⟩,
  ⟨19, 40, 10, 116, 5⟩,
  ⟨19, 41, 8, 116, 655⟩,
  ⟨19, 42, 9, 116, 1290⟩,
  ⟨19, 43, 11, 116, 1910⟩,
  ⟨19, 44, 32, 116, 2585⟩,
  ⟨19, 45, 8, 116, 230⟩,
  ⟨19, 46, 9, 116, 80⟩,
  ⟨19, 47, 11, 116, 55⟩,
  ⟨19, 48, 8, 116, 30⟩,
  ⟨19, 49, 32, 116, 85⟩,
  ⟨19, 50, 11, 116, 35⟩,
  ⟨19, 51, 10, 116, 110⟩,
  ⟨19, 52, 9, 116, 60⟩,
  ⟨19, 53, 8, 116, 190⟩,
  ⟨19, 54, 8, 116, 115⟩,
  ⟨19, 55, 9, 116, 40⟩,
  ⟨19, 56, 10, 116, 90⟩,
  ⟨19, 57, 8, 116, 170⟩,
  ⟨19, 58, 10, 116, 70⟩,
  ⟨19, 59, 8, 116, 95⟩,
  ⟨19, 60, 11, 116, 120⟩,
  ⟨20, 32, 0, 7, 25⟩,
  ⟨20, 33, 2, 7, 150⟩,
  ⟨20, 34, 18, 7, 275⟩,
  ⟨20, 35, 1, 7, 400⟩,
  ⟨20, 36, 3, 7, 525⟩,
  ⟨20, 37, 2, 7, 50⟩,
  ⟨20, 38, 19, 7, 75⟩,
  ⟨20, 39, 1, 7, 100⟩,
  ⟨20, 40, 3, 7, 0⟩,
  ⟨20, 41, 3, 7, 625⟩,
  ⟨20, 42, 3, 7, 1250⟩,
  ⟨20, 43, 3, 7, 1875⟩,
  ⟨20, 44, 3, 7, 2500⟩,
  ⟨20, 45, 17, 7, 105⟩,
  ⟨20, 46, 2, 7, 80⟩,
  ⟨20, 47, 0, 7, 55⟩,
  ⟨20, 48, 3, 7, 30⟩,
  ⟨20, 49, 0, 7, 85⟩,
  ⟨20, 50, 1, 7, 35⟩,
  ⟨20, 51, 2, 7, 110⟩,
  ⟨20, 52, 3, 7, 60⟩,
  ⟨20, 53, 1, 7, 65⟩,
  ⟨20, 54, 0, 7, 115⟩,
  ⟨20, 55, 18, 7, 40⟩,
  ⟨20, 56, 3, 7, 90⟩,
  ⟨20, 57, 2, 7, 45⟩,
  ⟨20, 58, 32, 7, 70⟩,
  ⟨20, 59, 1, 7, 95⟩,
  ⟨20, 60, 3, 7, 120⟩,
  ⟨21, 32, 3, 72, 25⟩,
  ⟨21, 33, 0, 72, 150⟩,
  ⟨21, 34, 2, 72, 275⟩,
  ⟨21, 35, 19, 72, 400⟩,
  ⟨21, 36, 1, 72, 525⟩,
  ⟨21, 37, 0, 72, 50⟩,
  ⟨21, 38, 2, 72, 75⟩,
  ⟨21, 39, 18, 72, 100⟩,
  ⟨21, 40, 1, 72, 0⟩,
  ⟨21, 41, 1, 72, 625⟩,
  ⟨21, 42, 1, 72, 1250⟩,
  ⟨21, 43, 1, 72, 1875⟩,
  ⟨21, 44, 1, 72, 2500⟩
]

def revChunk10 : List Edge := [
  ⟨21, 45, 2, 72, 105⟩,
  ⟨21, 46, 0, 72, 80⟩,
  ⟨21, 47, 3, 72, 55⟩,
  ⟨21, 48, 1, 72, 30⟩,
  ⟨21, 49, 3, 72, 85⟩,
  ⟨21, 50, 19, 72, 35⟩,
  ⟨21, 51, 0, 72, 110⟩,
  ⟨21, 52, 1, 72, 60⟩,
  ⟨21, 53, 17, 72, 65⟩,
  ⟨21, 54, 3, 72, 115⟩,
  ⟨21, 55, 2, 72, 40⟩,
  ⟨21, 56, 1, 72, 90⟩,
  ⟨21, 57, 0, 72, 45⟩,
  ⟨21, 58, 2, 72, 70⟩,
  ⟨21, 59, 16, 72, 95⟩,
  ⟨21, 60, 1, 72, 120⟩,
  ⟨22, 32, 2, 92, 25⟩,
  ⟨22, 33, 17, 92, 150⟩,
  ⟨22, 34, 1, 92, 275⟩,
  ⟨22, 35, 3, 92, 400⟩,
  ⟨22, 36, 0, 92, 525⟩,
  ⟨22, 37, 16, 92, 50⟩,
  ⟨22, 38, 1, 92, 75⟩,
  ⟨22, 39, 3, 92, 100⟩,
  ⟨22, 40, 0, 92, 0⟩,
  ⟨22, 41, 0, 92, 625⟩,
  ⟨22, 42, 0, 92, 1250⟩,
  ⟨22, 43, 0, 92, 1875⟩,
  ⟨22, 44, 0, 92, 2500⟩,
  ⟨22, 45, 1, 92, 105⟩,
  ⟨22, 46, 18, 92, 80⟩,
  ⟨22, 47, 2, 92, 55⟩,
  ⟨22, 48, 0, 92, 30⟩,
  ⟨22, 49, 2, 92, 85⟩,
  ⟨22, 50, 3, 92, 35⟩,
  ⟨22, 51, 32, 92, 110⟩,
  ⟨22, 52, 0, 92, 60⟩,
  ⟨22, 53, 3, 92, 65⟩,
  ⟨22, 54, 2, 92, 115⟩,
  ⟨22, 55, 1, 92, 40⟩,
  ⟨22, 56, 0, 92, 90⟩,
  ⟨22, 57, 17, 92, 45⟩,
  ⟨22, 58, 1, 92, 70⟩,
  ⟨22, 59, 3, 92, 95⟩,
  ⟨22, 60, 0, 92, 120⟩,
  ⟨23, 32, 1, 112, 25⟩,
  ⟨23, 33, 3, 112, 150⟩,
  ⟨23, 34, 0, 112, 275⟩,
  ⟨23, 35, 2, 112, 400⟩,
  ⟨23, 36, 16, 112, 525⟩,
  ⟨23, 37, 3, 112, 50⟩,
  ⟨23, 38, 0, 112, 75⟩,
  ⟨23, 39, 2, 112, 100⟩,
  ⟨23, 40, 17, 112, 0⟩,
  ⟨23, 41, 17, 112, 625⟩,
  ⟨23, 42, 17, 112, 1250⟩,
  ⟨23, 43, 17, 112, 1875⟩,
  ⟨23, 44, 17, 112, 2500⟩,
  ⟨23, 45, 0, 112, 105⟩,
  ⟨23, 46, 3, 112, 80⟩,
  ⟨23, 47, 1, 112, 55⟩,
  ⟨23, 48, 16, 112, 30⟩,
  ⟨23, 49, 1, 112, 85⟩,
  ⟨23, 50, 2, 112, 35⟩
]

def revChunk11 : List Edge := [
  ⟨23, 51, 3, 112, 110⟩,
  ⟨23, 52, 18, 112, 60⟩,
  ⟨23, 53, 2, 112, 65⟩,
  ⟨23, 54, 1, 112, 115⟩,
  ⟨23, 55, 0, 112, 40⟩,
  ⟨23, 56, 32, 112, 90⟩,
  ⟨23, 57, 3, 112, 45⟩,
  ⟨23, 58, 0, 112, 70⟩,
  ⟨23, 59, 2, 112, 95⟩,
  ⟨23, 60, 19, 112, 120⟩,
  ⟨24, 32, 12, 8, 25⟩,
  ⟨24, 33, 15, 8, 150⟩,
  ⟨24, 34, 13, 8, 275⟩,
  ⟨24, 35, 2, 8, 414⟩,
  ⟨24, 36, 14, 8, 525⟩,
  ⟨24, 37, 14, 8, 50⟩,
  ⟨24, 38, 14, 8, 200⟩,
  ⟨24, 39, 13, 8, 100⟩,
  ⟨24, 40, 15, 8, 0⟩,
  ⟨24, 41, 15, 8, 625⟩,
  ⟨24, 42, 15, 8, 1250⟩,
  ⟨24, 43, 15, 8, 1875⟩,
  ⟨24, 44, 15, 8, 2500⟩,
  ⟨24, 45, 14, 8, 230⟩,
  ⟨24, 46, 14, 8, 80⟩,
  ⟨24, 47, 12, 8, 55⟩,
  ⟨24, 48, 15, 8, 30⟩,
  ⟨24, 49, 12, 8, 85⟩,
  ⟨24, 50, 13, 8, 35⟩,
  ⟨24, 51, 14, 8, 110⟩,
  ⟨24, 52, 15, 8, 60⟩,
  ⟨24, 53, 13, 8, 65⟩,
  ⟨24, 54, 12, 8, 115⟩,
  ⟨24, 55, 14, 8, 165⟩,
  ⟨24, 56, 15, 8, 90⟩,
  ⟨24, 57, 14, 8, 45⟩,
  ⟨24, 58, 32, 8, 70⟩,
  ⟨24, 59, 13, 8, 95⟩,
  ⟨24, 60, 15, 8, 120⟩,
  ⟨25, 32, 15, 73, 25⟩,
  ⟨25, 33, 13, 73, 150⟩,
  ⟨25, 34, 7, 73, 286⟩,
  ⟨25, 35, 14, 73, 400⟩,
  ⟨25, 36, 12, 73, 525⟩,
  ⟨25, 37, 12, 73, 50⟩,
  ⟨25, 38, 14, 73, 75⟩,
  ⟨25, 39, 14, 73, 225⟩,
  ⟨25, 40, 13, 73, 0⟩,
  ⟨25, 41, 13, 73, 625⟩,
  ⟨25, 42, 13, 73, 1250⟩,
  ⟨25, 43, 13, 73, 1875⟩,
  ⟨25, 44, 13, 73, 2500⟩,
  ⟨25, 45, 14, 73, 105⟩,
  ⟨25, 46, 12, 73, 80⟩,
  ⟨25, 47, 15, 73, 55⟩,
  ⟨25, 48, 13, 73, 30⟩,
  ⟨25, 49, 15, 73, 85⟩,
  ⟨25, 50, 14, 73, 160⟩,
  ⟨25, 51, 12, 73, 110⟩,
  ⟨25, 52, 13, 73, 60⟩,
  ⟨25, 53, 14, 73, 190⟩,
  ⟨25, 54, 15, 73, 115⟩,
  ⟨25, 55, 14, 73, 40⟩,
  ⟨25, 56, 13, 73, 90⟩
]

def revChunk12 : List Edge := [
  ⟨25, 57, 12, 73, 45⟩,
  ⟨25, 58, 14, 73, 70⟩,
  ⟨25, 59, 14, 73, 220⟩,
  ⟨25, 60, 13, 73, 120⟩,
  ⟨26, 32, 14, 93, 25⟩,
  ⟨26, 33, 12, 93, 150⟩,
  ⟨26, 34, 15, 93, 275⟩,
  ⟨26, 35, 13, 93, 400⟩,
  ⟨26, 36, 3, 93, 534⟩,
  ⟨26, 37, 14, 93, 175⟩,
  ⟨26, 38, 13, 93, 75⟩,
  ⟨26, 39, 15, 93, 100⟩,
  ⟨26, 40, 12, 93, 0⟩,
  ⟨26, 41, 12, 93, 625⟩,
  ⟨26, 42, 12, 93, 1250⟩,
  ⟨26, 43, 12, 93, 1875⟩,
  ⟨26, 44, 12, 93, 2500⟩,
  ⟨26, 45, 13, 93, 105⟩,
  ⟨26, 46, 14, 93, 205⟩,
  ⟨26, 47, 14, 93, 55⟩,
  ⟨26, 48, 12, 93, 30⟩,
  ⟨26, 49, 14, 93, 85⟩,
  ⟨26, 50, 15, 93, 35⟩,
  ⟨26, 51, 32, 93, 110⟩,
  ⟨26, 52, 12, 93, 60⟩,
  ⟨26, 53, 15, 93, 65⟩,
  ⟨26, 54, 14, 93, 115⟩,
  ⟨26, 55, 13, 93, 40⟩,
  ⟨26, 56, 12, 93, 90⟩,
  ⟨26, 57, 14, 93, 170⟩,
  ⟨26, 58, 13, 93, 70⟩,
  ⟨26, 59, 15, 93, 95⟩,
  ⟨26, 60, 12, 93, 120⟩,
  ⟨27, 32, 13, 113, 25⟩,
  ⟨27, 33, 5, 113, 156⟩,
  ⟨27, 34, 14, 113, 275⟩,
  ⟨27, 35, 12, 113, 400⟩,
  ⟨27, 36, 15, 113, 525⟩,
  ⟨27, 37, 15, 113, 50⟩,
  ⟨27, 38, 12, 113, 75⟩,
  ⟨27, 39, 14, 113, 100⟩,
  ⟨27, 40, 14, 113, 5⟩,
  ⟨27, 41, 32, 113, 715⟩,
  ⟨27, 42, 12, 113, 1290⟩,
  ⟨27, 43, 14, 113, 1910⟩,
  ⟨27, 44, 15, 113, 2545⟩,
  ⟨27, 45, 12, 113, 105⟩,
  ⟨27, 46, 15, 113, 80⟩,
  ⟨27, 47, 13, 113, 55⟩,
  ⟨27, 48, 14, 113, 155⟩,
  ⟨27, 49, 13, 113, 85⟩,
  ⟨27, 50, 14, 113, 35⟩,
  ⟨27, 51, 15, 113, 110⟩,
  ⟨27, 52, 14, 113, 185⟩,
  ⟨27, 53, 14, 113, 65⟩,
  ⟨27, 54, 13, 113, 115⟩,
  ⟨27, 55, 12, 113, 40⟩,
  ⟨27, 56, 32, 113, 90⟩,
  ⟨27, 57, 15, 113, 45⟩,
  ⟨27, 58, 12, 113, 70⟩,
  ⟨27, 59, 14, 113, 95⟩,
  ⟨27, 60, 14, 113, 245⟩,
  ⟨28, 32, 7, 24, 25⟩,
  ⟨28, 33, 6, 24, 150⟩
]

def revChunk13 : List Edge := [
  ⟨28, 34, 5, 24, 275⟩,
  ⟨28, 35, 4, 24, 400⟩,
  ⟨28, 36, 22, 24, 525⟩,
  ⟨28, 37, 5, 24, 50⟩,
  ⟨28, 38, 23, 24, 75⟩,
  ⟨28, 39, 6, 24, 100⟩,
  ⟨28, 40, 4, 24, 0⟩,
  ⟨28, 41, 4, 24, 625⟩,
  ⟨28, 42, 4, 24, 1250⟩,
  ⟨28, 43, 4, 24, 1875⟩,
  ⟨28, 44, 4, 24, 2500⟩,
  ⟨28, 45, 4, 24, 105⟩,
  ⟨28, 46, 6, 24, 80⟩,
  ⟨28, 47, 32, 24, 55⟩,
  ⟨28, 48, 5, 24, 30⟩,
  ⟨28, 49, 4, 24, 85⟩,
  ⟨28, 50, 22, 24, 35⟩,
  ⟨28, 51, 7, 24, 110⟩,
  ⟨28, 52, 6, 24, 60⟩,
  ⟨28, 53, 4, 24, 65⟩,
  ⟨28, 54, 5, 24, 115⟩,
  ⟨28, 55, 6, 24, 40⟩,
  ⟨28, 56, 7, 24, 90⟩,
  ⟨28, 57, 4, 24, 45⟩,
  ⟨28, 58, 7, 24, 70⟩,
  ⟨28, 59, 5, 24, 95⟩,
  ⟨28, 60, 21, 24, 120⟩,
  ⟨29, 32, 4, 59, 25⟩,
  ⟨29, 33, 23, 59, 150⟩,
  ⟨29, 34, 7, 59, 275⟩,
  ⟨29, 35, 6, 59, 400⟩,
  ⟨29, 36, 5, 59, 525⟩,
  ⟨29, 37, 7, 59, 50⟩,
  ⟨29, 38, 5, 59, 75⟩,
  ⟨29, 39, 22, 59, 100⟩,
  ⟨29, 40, 6, 59, 0⟩,
  ⟨29, 41, 6, 59, 625⟩,
  ⟨29, 42, 6, 59, 1250⟩,
  ⟨29, 43, 6, 59, 1875⟩,
  ⟨29, 44, 6, 59, 2500⟩,
  ⟨29, 45, 6, 59, 105⟩,
  ⟨29, 46, 20, 59, 80⟩,
  ⟨29, 47, 5, 59, 55⟩,
  ⟨29, 48, 7, 59, 30⟩,
  ⟨29, 49, 6, 59, 85⟩,
  ⟨29, 50, 5, 59, 35⟩,
  ⟨29, 51, 4, 59, 110⟩,
  ⟨29, 52, 21, 59, 60⟩,
  ⟨29, 53, 6, 59, 65⟩,
  ⟨29, 54, 7, 59, 115⟩,
  ⟨29, 55, 23, 59, 40⟩,
  ⟨29, 56, 4, 59, 90⟩,
  ⟨29, 57, 6, 59, 45⟩,
  ⟨29, 58, 4, 59, 70⟩,
  ⟨29, 59, 7, 59, 95⟩,
  ⟨29, 60, 5, 59, 120⟩,
  ⟨30, 32, 5, 89, 25⟩,
  ⟨30, 33, 4, 89, 150⟩,
  ⟨30, 34, 21, 89, 275⟩,
  ⟨30, 35, 7, 89, 400⟩,
  ⟨30, 36, 6, 89, 525⟩,
  ⟨30, 37, 20, 89, 50⟩,
  ⟨30, 38, 6, 89, 75⟩,
  ⟨30, 39, 4, 89, 100⟩
]

def revChunk14 : List Edge := [
  ⟨30, 40, 7, 89, 0⟩,
  ⟨30, 41, 7, 89, 625⟩,
  ⟨30, 42, 7, 89, 1250⟩,
  ⟨30, 43, 7, 89, 1875⟩,
  ⟨30, 44, 7, 89, 2500⟩,
  ⟨30, 45, 7, 89, 105⟩,
  ⟨30, 46, 4, 89, 80⟩,
  ⟨30, 47, 6, 89, 55⟩,
  ⟨30, 48, 21, 89, 30⟩,
  ⟨30, 49, 7, 89, 85⟩,
  ⟨30, 50, 6, 89, 35⟩,
  ⟨30, 51, 5, 89, 110⟩,
  ⟨30, 52, 4, 89, 60⟩,
  ⟨30, 53, 7, 89, 65⟩,
  ⟨30, 54, 32, 89, 115⟩,
  ⟨30, 55, 4, 89, 40⟩,
  ⟨30, 56, 5, 89, 90⟩,
  ⟨30, 57, 7, 89, 45⟩,
  ⟨30, 58, 5, 89, 70⟩,
  ⟨30, 59, 22, 89, 95⟩,
  ⟨30, 60, 6, 89, 120⟩,
  ⟨31, 32, 6, 119, 25⟩,
  ⟨31, 33, 5, 119, 150⟩,
  ⟨31, 34, 4, 119, 275⟩,
  ⟨31, 35, 20, 119, 400⟩,
  ⟨31, 36, 7, 119, 525⟩,
  ⟨31, 37, 4, 119, 50⟩,
  ⟨31, 38, 7, 119, 75⟩,
  ⟨31, 39, 5, 119, 100⟩,
  ⟨31, 40, 21, 119, 0⟩,
  ⟨31, 41, 21, 119, 625⟩,
  ⟨31, 42, 21, 119, 1250⟩,
  ⟨31, 43, 21, 119, 1875⟩,
  ⟨31, 44, 21, 119, 2500⟩,
  ⟨31, 45, 23, 119, 105⟩,
  ⟨31, 46, 5, 119, 80⟩,
  ⟨31, 47, 7, 119, 55⟩,
  ⟨31, 48, 4, 119, 30⟩,
  ⟨31, 49, 32, 119, 85⟩,
  ⟨31, 50, 7, 119, 35⟩,
  ⟨31, 51, 6, 119, 110⟩,
  ⟨31, 52, 5, 119, 60⟩,
  ⟨31, 53, 22, 119, 65⟩,
  ⟨31, 54, 4, 119, 115⟩,
  ⟨31, 55, 5, 119, 40⟩,
  ⟨31, 56, 6, 119, 90⟩,
  ⟨31, 57, 20, 119, 45⟩,
  ⟨31, 58, 6, 119, 70⟩,
  ⟨31, 59, 4, 119, 95⟩,
  ⟨31, 60, 7, 119, 120⟩,
  ⟨32, 33, 11, 25, 156⟩,
  ⟨32, 34, 33, 25, 275⟩,
  ⟨32, 35, 3, 25, 407⟩,
  ⟨32, 36, 34, 25, 525⟩,
  ⟨32, 37, 10, 26, 50⟩,
  ⟨32, 38, 37, 25, 75⟩,
  ⟨32, 39, 11, 26, 100⟩,
  ⟨32, 40, 38, 25, 0⟩,
  ⟨32, 41, 38, 25, 625⟩,
  ⟨32, 42, 38, 25, 1250⟩,
  ⟨32, 43, 38, 25, 1875⟩,
  ⟨32, 44, 38, 25, 2500⟩,
  ⟨32, 45, 40, 25, 105⟩,
  ⟨32, 46, 41, 25, 1255⟩
]

def revChunk15 : List Edge := [
  ⟨32, 47, 42, 25, 2530⟩,
  ⟨32, 48, 43, 25, 680⟩,
  ⟨32, 49, 47, 25, 85⟩,
  ⟨32, 50, 48, 25, 35⟩,
  ⟨32, 51, 40, 25, 110⟩,
  ⟨32, 52, 45, 25, 60⟩,
  ⟨32, 53, 44, 25, 1915⟩,
  ⟨32, 54, 40, 25, 115⟩,
  ⟨32, 55, 41, 25, 1315⟩,
  ⟨32, 56, 42, 25, 2515⟩,
  ⟨32, 57, 50, 25, 45⟩,
  ⟨32, 58, 51, 25, 70⟩,
  ⟨32, 59, 52, 25, 95⟩,
  ⟨32, 60, 40, 25, 120⟩,
  ⟨33, 34, 13, 150, 283⟩,
  ⟨33, 35, 34, 150, 400⟩,
  ⟨33, 36, 32, 150, 525⟩,
  ⟨33, 37, 9, 156, 50⟩,
  ⟨33, 38, 37, 150, 75⟩,
  ⟨33, 39, 10, 156, 100⟩,
  ⟨33, 40, 38, 150, 0⟩,
  ⟨33, 41, 38, 150, 625⟩,
  ⟨33, 42, 38, 150, 1250⟩,
  ⟨33, 43, 38, 150, 1875⟩,
  ⟨33, 44, 38, 150, 2500⟩,
  ⟨33, 45, 40, 150, 105⟩,
  ⟨33, 46, 41, 150, 1255⟩,
  ⟨33, 47, 42, 150, 2530⟩,
  ⟨33, 48, 43, 150, 680⟩,
  ⟨33, 49, 47, 150, 85⟩,
  ⟨33, 50, 48, 150, 35⟩,
  ⟨33, 51, 40, 150, 110⟩,
  ⟨33, 52, 45, 150, 60⟩,
  ⟨33, 53, 44, 150, 1915⟩,
  ⟨33, 54, 40, 150, 115⟩,
  ⟨33, 55, 41, 150, 1315⟩,
  ⟨33, 56, 42, 150, 2515⟩,
  ⟨33, 57, 50, 150, 45⟩,
  ⟨33, 58, 51, 150, 70⟩,
  ⟨33, 59, 52, 150, 95⟩,
  ⟨33, 60, 40, 150, 120⟩,
  ⟨34, 35, 32, 275, 400⟩,
  ⟨34, 36, 35, 275, 525⟩,
  ⟨34, 37, 12, 283, 50⟩,
  ⟨34, 38, 37, 275, 75⟩,
  ⟨34, 39, 28, 283, 100⟩,
  ⟨34, 40, 38, 275, 0⟩,
  ⟨34, 41, 38, 275, 625⟩,
  ⟨34, 42, 38, 275, 1250⟩,
  ⟨34, 43, 38, 275, 1875⟩,
  ⟨34, 44, 38, 275, 2500⟩,
  ⟨34, 45, 40, 275, 105⟩,
  ⟨34, 46, 41, 275, 1255⟩,
  ⟨34, 47, 42, 275, 2530⟩,
  ⟨34, 48, 43, 275, 680⟩,
  ⟨34, 49, 47, 275, 85⟩,
  ⟨34, 50, 48, 275, 35⟩,
  ⟨34, 51, 40, 275, 110⟩,
  ⟨34, 52, 45, 275, 60⟩,
  ⟨34, 53, 44, 275, 1915⟩,
  ⟨34, 54, 40, 275, 115⟩,
  ⟨34, 55, 41, 275, 1315⟩,
  ⟨34, 56, 42, 275, 2515⟩,
  ⟨34, 57, 50, 275, 45⟩
]

def revChunk16 : List Edge := [
  ⟨34, 58, 51, 275, 70⟩,
  ⟨34, 59, 52, 275, 95⟩,
  ⟨34, 60, 40, 275, 120⟩,
  ⟨35, 36, 33, 400, 525⟩,
  ⟨35, 37, 0, 407, 50⟩,
  ⟨35, 38, 37, 400, 75⟩,
  ⟨35, 39, 16, 407, 100⟩,
  ⟨35, 40, 38, 400, 0⟩,
  ⟨35, 41, 38, 400, 625⟩,
  ⟨35, 42, 38, 400, 1250⟩,
  ⟨35, 43, 38, 400, 1875⟩,
  ⟨35, 44, 38, 400, 2500⟩,
  ⟨35, 45, 40, 400, 105⟩,
  ⟨35, 46, 41, 400, 1255⟩,
  ⟨35, 47, 42, 400, 2530⟩,
  ⟨35, 48, 43, 400, 680⟩,
  ⟨35, 49, 47, 400, 85⟩,
  ⟨35, 50, 48, 400, 35⟩,
  ⟨35, 51, 40, 400, 110⟩,
  ⟨35, 52, 45, 400, 60⟩,
  ⟨35, 53, 44, 400, 1915⟩,
  ⟨35, 54, 40, 400, 115⟩,
  ⟨35, 55, 41, 400, 1315⟩,
  ⟨35, 56, 42, 400, 2515⟩,
  ⟨35, 57, 50, 400, 45⟩,
  ⟨35, 58, 51, 400, 70⟩,
  ⟨35, 59, 52, 400, 95⟩,
  ⟨35, 60, 40, 400, 120⟩,
  ⟨36, 37, 5, 534, 50⟩,
  ⟨36, 38, 37, 525, 75⟩,
  ⟨36, 39, 6, 534, 100⟩,
  ⟨36, 40, 38, 525, 0⟩,
  ⟨36, 41, 38, 525, 625⟩,
  ⟨36, 42, 38, 525, 1250⟩,
  ⟨36, 43, 38, 525, 1875⟩,
  ⟨36, 44, 38, 525, 2500⟩,
  ⟨36, 45, 40, 525, 105⟩,
  ⟨36, 46, 41, 525, 1255⟩,
  ⟨36, 47, 42, 525, 2530⟩,
  ⟨36, 48, 43, 525, 680⟩,
  ⟨36, 49, 47, 525, 85⟩,
  ⟨36, 50, 48, 525, 35⟩,
  ⟨36, 51, 40, 525, 110⟩,
  ⟨36, 52, 45, 525, 60⟩,
  ⟨36, 53, 44, 525, 1915⟩,
  ⟨36, 54, 40, 525, 115⟩,
  ⟨36, 55, 41, 525, 1315⟩,
  ⟨36, 56, 42, 525, 2515⟩,
  ⟨36, 57, 50, 525, 45⟩,
  ⟨36, 58, 51, 525, 70⟩,
  ⟨36, 59, 52, 525, 95⟩,
  ⟨36, 60, 40, 525, 120⟩,
  ⟨37, 40, 32, 50, 0⟩,
  ⟨37, 41, 32, 50, 625⟩,
  ⟨37, 42, 32, 50, 1250⟩,
  ⟨37, 43, 32, 50, 1875⟩,
  ⟨37, 44, 32, 50, 2500⟩,
  ⟨37, 45, 44, 50, 1930⟩,
  ⟨37, 46, 40, 50, 80⟩,
  ⟨37, 47, 41, 50, 1355⟩,
  ⟨37, 48, 42, 50, 2505⟩,
  ⟨37, 49, 40, 50, 85⟩,
  ⟨37, 50, 45, 50, 35⟩,
  ⟨37, 51, 46, 50, 110⟩
]

def revChunk17 : List Edge := [
  ⟨37, 52, 47, 50, 60⟩,
  ⟨37, 53, 42, 50, 2615⟩,
  ⟨37, 54, 43, 50, 690⟩,
  ⟨37, 55, 44, 50, 1890⟩,
  ⟨37, 56, 40, 50, 90⟩,
  ⟨37, 57, 51, 50, 45⟩,
  ⟨37, 58, 52, 50, 70⟩,
  ⟨37, 59, 40, 50, 95⟩,
  ⟨37, 60, 49, 50, 120⟩,
  ⟨38, 39, 32, 75, 100⟩,
  ⟨38, 40, 39, 75, 0⟩,
  ⟨38, 41, 39, 75, 625⟩,
  ⟨38, 42, 39, 75, 1250⟩,
  ⟨38, 43, 39, 75, 1875⟩,
  ⟨38, 44, 39, 75, 2500⟩,
  ⟨38, 45, 43, 75, 630⟩,
  ⟨38, 46, 44, 75, 1905⟩,
  ⟨38, 47, 40, 75, 55⟩,
  ⟨38, 48, 41, 75, 1330⟩,
  ⟨38, 49, 46, 75, 85⟩,
  ⟨38, 50, 47, 75, 35⟩,
  ⟨38, 51, 48, 75, 110⟩,
  ⟨38, 52, 40, 75, 60⟩,
  ⟨38, 53, 40, 75, 65⟩,
  ⟨38, 54, 41, 75, 1265⟩,
  ⟨38, 55, 42, 75, 2590⟩,
  ⟨38, 56, 43, 75, 665⟩,
  ⟨38, 57, 52, 75, 45⟩,
  ⟨38, 58, 40, 75, 70⟩,
  ⟨38, 59, 49, 75, 95⟩,
  ⟨38, 60, 50, 75, 120⟩,
  ⟨39, 40, 37, 100, 0⟩,
  ⟨39, 41, 37, 100, 625⟩,
  ⟨39, 42, 37, 100, 1250⟩,
  ⟨39, 43, 37, 100, 1875⟩,
  ⟨39, 44, 37, 100, 2500⟩,
  ⟨39, 45, 42, 100, 2580⟩,
  ⟨39, 46, 43, 100, 730⟩,
  ⟨39, 47, 44, 100, 1880⟩,
  ⟨39, 48, 40, 100, 30⟩,
  ⟨39, 49, 48, 100, 85⟩,
  ⟨39, 50, 40, 100, 35⟩,
  ⟨39, 51, 45, 100, 110⟩,
  ⟨39, 52, 46, 100, 60⟩,
  ⟨39, 53, 43, 100, 640⟩,
  ⟨39, 54, 44, 100, 1965⟩,
  ⟨39, 55, 40, 100, 40⟩,
  ⟨39, 56, 41, 100, 1365⟩,
  ⟨39, 57, 40, 100, 45⟩,
  ⟨39, 58, 49, 100, 70⟩,
  ⟨39, 59, 50, 100, 95⟩,
  ⟨39, 60, 51, 100, 120⟩,
  ⟨40, 41, 37, 5, 745⟩,
  ⟨40, 42, 41, 0, 1250⟩,
  ⟨40, 43, 32, 5, 1945⟩,
  ⟨40, 44, 42, 0, 2500⟩,
  ⟨40, 45, 41, 0, 1280⟩,
  ⟨40, 46, 42, 0, 2555⟩,
  ⟨40, 47, 43, 0, 705⟩,
  ⟨40, 48, 44, 0, 1980⟩,
  ⟨40, 49, 45, 0, 85⟩,
  ⟨40, 50, 46, 0, 35⟩,
  ⟨40, 51, 47, 0, 110⟩,
  ⟨40, 52, 48, 0, 60⟩
]

def revChunk18 : List Edge := [
  ⟨40, 53, 41, 0, 1340⟩,
  ⟨40, 54, 42, 0, 2540⟩,
  ⟨40, 55, 43, 0, 740⟩,
  ⟨40, 56, 44, 0, 1940⟩,
  ⟨40, 57, 49, 0, 45⟩,
  ⟨40, 58, 50, 0, 70⟩,
  ⟨40, 59, 51, 0, 95⟩,
  ⟨40, 60, 52, 0, 120⟩,
  ⟨41, 42, 37, 655, 1345⟩,
  ⟨41, 43, 42, 625, 1875⟩,
  ⟨41, 44, 40, 625, 2500⟩,
  ⟨41, 45, 42, 625, 1930⟩,
  ⟨41, 46, 43, 625, 80⟩,
  ⟨41, 47, 44, 625, 1355⟩,
  ⟨41, 48, 40, 625, 2505⟩,
  ⟨41, 49, 48, 625, 85⟩,
  ⟨41, 50, 43, 625, 35⟩,
  ⟨41, 51, 45, 625, 110⟩,
  ⟨41, 52, 46, 625, 60⟩,
  ⟨41, 53, 42, 625, 1915⟩,
  ⟨41, 54, 43, 625, 115⟩,
  ⟨41, 55, 44, 625, 1315⟩,
  ⟨41, 56, 40, 625, 2515⟩,
  ⟨41, 57, 52, 625, 45⟩,
  ⟨41, 58, 43, 625, 70⟩,
  ⟨41, 59, 49, 625, 95⟩,
  ⟨41, 60, 50, 625, 120⟩,
  ⟨42, 43, 40, 1250, 1875⟩,
  ⟨42, 44, 43, 1250, 2500⟩,
  ⟨42, 45, 43, 1250, 2580⟩,
  ⟨42, 46, 44, 1250, 730⟩,
  ⟨42, 47, 40, 1250, 1880⟩,
  ⟨42, 48, 41, 1250, 30⟩,
  ⟨42, 49, 46, 1250, 85⟩,
  ⟨42, 50, 47, 1250, 35⟩,
  ⟨42, 51, 48, 1250, 110⟩,
  ⟨42, 52, 41, 1250, 60⟩,
  ⟨42, 53, 43, 1250, 2615⟩,
  ⟨42, 54, 44, 1250, 690⟩,
  ⟨42, 55, 40, 1250, 1890⟩,
  ⟨42, 56, 41, 1250, 90⟩,
  ⟨42, 57, 50, 1250, 45⟩,
  ⟨42, 58, 51, 1250, 70⟩,
  ⟨42, 59, 52, 1250, 95⟩,
  ⟨42, 60, 41, 1250, 120⟩,
  ⟨43, 44, 41, 1875, 2500⟩,
  ⟨43, 45, 44, 1875, 105⟩,
  ⟨43, 46, 40, 1875, 1255⟩,
  ⟨43, 47, 41, 1875, 2530⟩,
  ⟨43, 48, 42, 1875, 680⟩,
  ⟨43, 49, 44, 1875, 85⟩,
  ⟨43, 50, 45, 1875, 35⟩,
  ⟨43, 51, 46, 1875, 110⟩,
  ⟨43, 52, 47, 1875, 60⟩,
  ⟨43, 53, 44, 1875, 65⟩,
  ⟨43, 54, 40, 1875, 1265⟩,
  ⟨43, 55, 41, 1875, 2590⟩,
  ⟨43, 56, 42, 1875, 665⟩,
  ⟨43, 57, 44, 1875, 45⟩,
  ⟨43, 58, 49, 1875, 70⟩,
  ⟨43, 59, 50, 1875, 95⟩,
  ⟨43, 60, 51, 1875, 120⟩,
  ⟨44, 45, 40, 2500, 630⟩,
  ⟨44, 46, 41, 2500, 1905⟩
]

def revChunk19 : List Edge := [
  ⟨44, 47, 42, 2500, 55⟩,
  ⟨44, 48, 43, 2500, 1330⟩,
  ⟨44, 49, 47, 2500, 85⟩,
  ⟨44, 50, 48, 2500, 35⟩,
  ⟨44, 51, 42, 2500, 110⟩,
  ⟨44, 52, 45, 2500, 60⟩,
  ⟨44, 53, 40, 2500, 640⟩,
  ⟨44, 54, 41, 2500, 1965⟩,
  ⟨44, 55, 42, 2500, 40⟩,
  ⟨44, 56, 43, 2500, 1365⟩,
  ⟨44, 57, 51, 2500, 45⟩,
  ⟨44, 58, 52, 2500, 70⟩,
  ⟨44, 59, 42, 2500, 95⟩,
  ⟨44, 60, 49, 2500, 120⟩,
  ⟨45, 48, 40, 105, 30⟩,
  ⟨45, 49, 43, 105, 635⟩,
  ⟨45, 50, 40, 105, 35⟩,
  ⟨45, 51, 42, 105, 2560⟩,
  ⟨45, 52, 44, 105, 1960⟩,
  ⟨45, 53, 49, 105, 65⟩,
  ⟨45, 54, 51, 105, 115⟩,
  ⟨45, 55, 40, 105, 40⟩,
  ⟨45, 56, 50, 105, 90⟩,
  ⟨45, 57, 40, 105, 45⟩,
  ⟨45, 58, 38, 105, 70⟩,
  ⟨45, 59, 32, 105, 95⟩,
  ⟨45, 60, 39, 105, 120⟩,
  ⟨46, 47, 40, 80, 55⟩,
  ⟨46, 48, 47, 80, 30⟩,
  ⟨46, 49, 44, 80, 1985⟩,
  ⟨46, 50, 41, 80, 1260⟩,
  ⟨46, 51, 43, 80, 660⟩,
  ⟨46, 52, 40, 80, 60⟩,
  ⟨46, 53, 40, 80, 65⟩,
  ⟨46, 54, 50, 80, 115⟩,
  ⟨46, 55, 52, 80, 40⟩,
  ⟨46, 56, 49, 80, 90⟩,
  ⟨46, 57, 37, 80, 45⟩,
  ⟨46, 58, 40, 80, 70⟩,
  ⟨46, 59, 38, 80, 95⟩,
  ⟨46, 60, 32, 80, 120⟩,
  ⟨47, 48, 45, 55, 30⟩,
  ⟨47, 49, 40, 55, 85⟩,
  ⟨47, 50, 42, 55, 2610⟩,
  ⟨47, 51, 44, 55, 1885⟩,
  ⟨47, 52, 41, 55, 1285⟩,
  ⟨47, 53, 52, 55, 65⟩,
  ⟨47, 54, 49, 55, 115⟩,
  ⟨47, 55, 51, 55, 40⟩,
  ⟨47, 56, 40, 55, 90⟩,
  ⟨47, 57, 39, 55, 45⟩,
  ⟨47, 58, 37, 55, 70⟩,
  ⟨47, 59, 40, 55, 95⟩,
  ⟨47, 60, 38, 55, 120⟩,
  ⟨48, 49, 41, 30, 1310⟩,
  ⟨48, 50, 43, 30, 710⟩,
  ⟨48, 51, 40, 30, 110⟩,
  ⟨48, 52, 42, 30, 2510⟩,
  ⟨48, 53, 51, 30, 65⟩,
  ⟨48, 54, 40, 30, 115⟩,
  ⟨48, 55, 50, 30, 40⟩,
  ⟨48, 56, 52, 30, 90⟩,
  ⟨48, 57, 32, 30, 45⟩,
  ⟨48, 58, 39, 30, 70⟩
]

def revChunk20 : List Edge := [
  ⟨48, 59, 37, 30, 95⟩,
  ⟨48, 60, 40, 30, 120⟩,
  ⟨49, 52, 40, 85, 60⟩,
  ⟨49, 53, 40, 85, 65⟩,
  ⟨49, 54, 32, 85, 115⟩,
  ⟨49, 55, 37, 85, 40⟩,
  ⟨49, 56, 38, 85, 90⟩,
  ⟨49, 57, 53, 85, 45⟩,
  ⟨49, 58, 40, 85, 70⟩,
  ⟨49, 59, 56, 85, 95⟩,
  ⟨49, 60, 55, 85, 120⟩,
  ⟨50, 51, 40, 35, 110⟩,
  ⟨50, 52, 51, 35, 60⟩,
  ⟨50, 53, 39, 35, 65⟩,
  ⟨50, 54, 40, 35, 115⟩,
  ⟨50, 55, 32, 35, 40⟩,
  ⟨50, 56, 37, 35, 90⟩,
  ⟨50, 57, 55, 35, 45⟩,
  ⟨50, 58, 54, 35, 70⟩,
  ⟨50, 59, 53, 35, 95⟩,
  ⟨50, 60, 40, 35, 120⟩,
  ⟨51, 52, 49, 110, 60⟩,
  ⟨51, 53, 38, 110, 65⟩,
  ⟨51, 54, 39, 110, 115⟩,
  ⟨51, 55, 40, 110, 40⟩,
  ⟨51, 56, 32, 110, 90⟩,
  ⟨51, 57, 40, 110, 45⟩,
  ⟨51, 58, 56, 110, 70⟩,
  ⟨51, 59, 55, 110, 95⟩,
  ⟨51, 60, 54, 110, 120⟩,
  ⟨52, 53, 37, 60, 65⟩,
  ⟨52, 54, 38, 60, 115⟩,
  ⟨52, 55, 39, 60, 40⟩,
  ⟨52, 56, 40, 60, 90⟩,
  ⟨52, 57, 54, 60, 45⟩,
  ⟨52, 58, 53, 60, 70⟩,
  ⟨52, 59, 40, 60, 95⟩,
  ⟨52, 60, 56, 60, 120⟩,
  ⟨53, 56, 40, 65, 90⟩,
  ⟨53, 57, 45, 65, 45⟩,
  ⟨53, 58, 47, 65, 70⟩,
  ⟨53, 59, 40, 65, 95⟩,
  ⟨53, 60, 46, 65, 120⟩,
  ⟨54, 55, 40, 115, 40⟩,
  ⟨54, 56, 55, 115, 90⟩,
  ⟨54, 57, 40, 115, 45⟩,
  ⟨54, 58, 46, 115, 70⟩,
  ⟨54, 59, 48, 115, 95⟩,
  ⟨54, 60, 45, 115, 120⟩,
  ⟨55, 56, 53, 40, 90⟩,
  ⟨55, 57, 48, 40, 45⟩,
  ⟨55, 58, 45, 40, 70⟩,
  ⟨55, 59, 47, 40, 95⟩,
  ⟨55, 60, 40, 40, 120⟩,
  ⟨56, 57, 47, 90, 45⟩,
  ⟨56, 58, 40, 90, 70⟩,
  ⟨56, 59, 46, 90, 95⟩,
  ⟨56, 60, 48, 90, 120⟩,
  ⟨57, 60, 40, 45, 120⟩,
  ⟨58, 59, 40, 70, 95⟩,
  ⟨58, 60, 59, 70, 120⟩,
  ⟨59, 60, 57, 95, 120⟩,
  ⟨0, 3, 16, 1, 16⟩,
  ⟨0, 4, 32, 1, 52⟩
]

def revChunk21 : List Edge := [
  ⟨0, 5, 36, 1, 437⟩,
  ⟨0, 6, 35, 1, 197⟩,
  ⟨0, 7, 34, 1, 557⟩,
  ⟨0, 8, 32, 1, 53⟩,
  ⟨0, 9, 6, 1, 18⟩,
  ⟨0, 10, 4, 1, 23⟩,
  ⟨0, 11, 7, 1, 3⟩,
  ⟨0, 12, 40, 1, 4⟩,
  ⟨0, 13, 40, 1, 9⟩,
  ⟨0, 14, 40, 1, 14⟩,
  ⟨0, 15, 40, 1, 19⟩,
  ⟨0, 20, 15, 1, 7⟩,
  ⟨0, 21, 13, 1, 72⟩,
  ⟨0, 22, 12, 1, 92⟩,
  ⟨0, 23, 15, 1, 247⟩,
  ⟨0, 24, 5, 1, 8⟩,
  ⟨0, 25, 5, 1, 73⟩,
  ⟨0, 26, 5, 1, 93⟩,
  ⟨0, 27, 5, 1, 113⟩,
  ⟨0, 28, 40, 1, 24⟩,
  ⟨0, 29, 55, 1, 59⟩,
  ⟨0, 30, 45, 1, 89⟩,
  ⟨0, 31, 58, 1, 119⟩,
  ⟨1, 2, 16, 6, 11⟩,
  ⟨1, 3, 2, 6, 16⟩,
  ⟨1, 4, 36, 6, 432⟩,
  ⟨1, 5, 35, 6, 192⟩,
  ⟨1, 6, 34, 6, 552⟩,
  ⟨1, 7, 33, 6, 312⟩,
  ⟨1, 8, 6, 6, 13⟩,
  ⟨1, 9, 4, 6, 18⟩,
  ⟨1, 10, 7, 6, 23⟩,
  ⟨1, 11, 5, 6, 3⟩,
  ⟨1, 12, 40, 6, 4⟩,
  ⟨1, 13, 40, 6, 9⟩,
  ⟨1, 14, 40, 6, 14⟩,
  ⟨1, 15, 40, 6, 19⟩,
  ⟨1, 20, 13, 6, 7⟩,
  ⟨1, 21, 32, 6, 72⟩,
  ⟨1, 22, 15, 6, 92⟩,
  ⟨1, 23, 14, 6, 112⟩,
  ⟨1, 24, 20, 6, 8⟩,
  ⟨1, 25, 32, 6, 73⟩,
  ⟨1, 26, 23, 6, 93⟩,
  ⟨1, 27, 21, 6, 113⟩,
  ⟨1, 28, 40, 6, 24⟩,
  ⟨1, 29, 48, 6, 59⟩,
  ⟨1, 30, 60, 6, 89⟩,
  ⟨1, 31, 52, 6, 119⟩,
  ⟨2, 4, 35, 11, 187⟩,
  ⟨2, 5, 34, 11, 572⟩,
  ⟨2, 6, 33, 11, 307⟩,
  ⟨2, 7, 32, 11, 67⟩,
  ⟨2, 8, 4, 11, 13⟩,
  ⟨2, 9, 7, 11, 18⟩,
  ⟨2, 10, 5, 11, 23⟩,
  ⟨2, 11, 32, 11, 68⟩,
  ⟨2, 12, 40, 11, 4⟩,
  ⟨2, 13, 40, 11, 9⟩,
  ⟨2, 14, 40, 11, 14⟩,
  ⟨2, 15, 40, 11, 19⟩,
  ⟨2, 20, 15, 11, 142⟩,
  ⟨2, 21, 14, 11, 72⟩,
  ⟨2, 22, 13, 11, 92⟩
]

def revChunk22 : List Edge := [
  ⟨2, 23, 12, 11, 112⟩,
  ⟨2, 24, 6, 11, 8⟩,
  ⟨2, 25, 6, 11, 73⟩,
  ⟨2, 26, 6, 11, 93⟩,
  ⟨2, 27, 6, 11, 113⟩,
  ⟨2, 28, 40, 11, 24⟩,
  ⟨2, 29, 57, 11, 59⟩,
  ⟨2, 30, 51, 11, 89⟩,
  ⟨2, 31, 37, 11, 119⟩,
  ⟨3, 4, 34, 16, 567⟩,
  ⟨3, 5, 33, 16, 302⟩,
  ⟨3, 6, 32, 16, 62⟩,
  ⟨3, 7, 36, 16, 447⟩,
  ⟨3, 8, 7, 16, 13⟩,
  ⟨3, 9, 5, 16, 18⟩,
  ⟨3, 10, 32, 16, 63⟩,
  ⟨3, 11, 6, 16, 3⟩,
  ⟨3, 12, 40, 16, 4⟩,
  ⟨3, 13, 40, 16, 9⟩,
  ⟨3, 14, 40, 16, 14⟩,
  ⟨3, 15, 40, 16, 19⟩,
  ⟨3, 20, 14, 16, 7⟩,
  ⟨3, 21, 12, 16, 72⟩,
  ⟨3, 22, 15, 16, 202⟩,
  ⟨3, 23, 15, 16, 112⟩,
  ⟨3, 24, 4, 16, 8⟩,
  ⟨3, 25, 4, 16, 73⟩,
  ⟨3, 26, 4, 16, 93⟩,
  ⟨3, 27, 4, 16, 113⟩,
  ⟨3, 28, 40, 16, 24⟩,
  ⟨3, 29, 50, 16, 59⟩,
  ⟨3, 30, 39, 16, 89⟩,
  ⟨3, 31, 53, 16, 119⟩,
  ⟨4, 7, 32, 12, 67⟩,
  ⟨4, 8, 40, 12, 13⟩,
  ⟨4, 9, 40, 12, 18⟩,
  ⟨4, 10, 40, 12, 23⟩,
  ⟨4, 11, 40, 12, 3⟩,
  ⟨4, 12, 8, 12, 34⟩,
  ⟨4, 13, 10, 12, 9⟩,
  ⟨4, 14, 8, 12, 14⟩,
  ⟨4, 15, 11, 12, 19⟩,
  ⟨4, 16, 15, 12, 21⟩,
  ⟨4, 17, 15, 12, 56⟩,
  ⟨4, 18, 15, 12, 86⟩,
  ⟨4, 19, 15, 12, 116⟩,
  ⟨4, 24, 40, 12, 8⟩,
  ⟨4, 25, 55, 12, 73⟩,
  ⟨4, 26, 39, 12, 93⟩,
  ⟨4, 27, 52, 12, 113⟩,
  ⟨4, 28, 9, 12, 24⟩,
  ⟨4, 29, 11, 12, 59⟩,
  ⟨4, 30, 27, 12, 89⟩,
  ⟨4, 31, 8, 12, 119⟩,
  ⟨5, 6, 32, 17, 62⟩,
  ⟨5, 7, 6, 17, 2⟩,
  ⟨5, 8, 40, 17, 13⟩,
  ⟨5, 9, 40, 17, 18⟩,
  ⟨5, 10, 40, 17, 23⟩,
  ⟨5, 11, 40, 17, 3⟩,
  ⟨5, 12, 10, 17, 4⟩,
  ⟨5, 13, 8, 17, 9⟩,
  ⟨5, 14, 11, 17, 14⟩,
  ⟨5, 15, 9, 17, 19⟩
]

def revChunk23 : List Edge := [
  ⟨5, 16, 13, 17, 21⟩,
  ⟨5, 17, 13, 17, 56⟩,
  ⟨5, 18, 13, 17, 86⟩,
  ⟨5, 19, 13, 17, 116⟩,
  ⟨5, 24, 40, 17, 8⟩,
  ⟨5, 25, 48, 17, 73⟩,
  ⟨5, 26, 54, 17, 93⟩,
  ⟨5, 27, 37, 17, 113⟩,
  ⟨5, 28, 24, 17, 24⟩,
  ⟨5, 29, 9, 17, 59⟩,
  ⟨5, 30, 10, 17, 89⟩,
  ⟨5, 31, 11, 17, 119⟩,
  ⟨6, 7, 4, 22, 2⟩,
  ⟨6, 8, 40, 22, 13⟩,
  ⟨6, 9, 40, 22, 18⟩,
  ⟨6, 10, 40, 22, 23⟩,
  ⟨6, 11, 40, 22, 3⟩,
  ⟨6, 12, 8, 22, 4⟩,
  ⟨6, 13, 11, 22, 9⟩,
  ⟨6, 14, 9, 22, 14⟩,
  ⟨6, 15, 8, 22, 49⟩,
  ⟨6, 16, 12, 22, 126⟩,
  ⟨6, 17, 32, 22, 56⟩,
  ⟨6, 18, 12, 22, 216⟩,
  ⟨6, 19, 12, 22, 246⟩,
  ⟨6, 20, 7, 22, 7⟩,
  ⟨6, 21, 7, 22, 72⟩,
  ⟨6, 22, 7, 22, 92⟩,
  ⟨6, 23, 7, 22, 112⟩,
  ⟨6, 24, 40, 22, 8⟩,
  ⟨6, 25, 57, 22, 73⟩,
  ⟨6, 26, 45, 22, 93⟩,
  ⟨6, 27, 53, 22, 113⟩,
  ⟨6, 28, 10, 22, 24⟩,
  ⟨6, 29, 32, 22, 59⟩,
  ⟨6, 30, 8, 22, 89⟩,
  ⟨6, 31, 9, 22, 119⟩,
  ⟨7, 8, 40, 2, 13⟩,
  ⟨7, 9, 40, 2, 18⟩,
  ⟨7, 10, 40, 2, 23⟩,
  ⟨7, 11, 40, 2, 3⟩,
  ⟨7, 12, 11, 2, 4⟩,
  ⟨7, 13, 9, 2, 9⟩,
  ⟨7, 14, 8, 2, 44⟩,
  ⟨7, 15, 10, 2, 19⟩,
  ⟨7, 16, 14, 2, 21⟩,
  ⟨7, 17, 14, 2, 56⟩,
  ⟨7, 18, 14, 2, 86⟩,
  ⟨7, 19, 14, 2, 116⟩,
  ⟨7, 20, 5, 2, 7⟩,
  ⟨7, 21, 5, 2, 72⟩,
  ⟨7, 22, 5, 2, 92⟩,
  ⟨7, 23, 5, 2, 112⟩,
  ⟨7, 24, 40, 2, 8⟩,
  ⟨7, 25, 50, 2, 73⟩,
  ⟨7, 26, 60, 2, 93⟩,
  ⟨7, 27, 47, 2, 113⟩,
  ⟨7, 28, 8, 2, 24⟩,
  ⟨7, 29, 10, 2, 59⟩,
  ⟨7, 30, 11, 2, 89⟩,
  ⟨7, 31, 25, 2, 119⟩,
  ⟨8, 11, 32, 13, 68⟩,
  ⟨8, 12, 1, 13, 4⟩,
  ⟨8, 13, 32, 13, 69⟩
]

def revChunk24 : List Edge := [
  ⟨8, 14, 2, 13, 14⟩,
  ⟨8, 15, 0, 13, 19⟩,
  ⟨8, 16, 5, 13, 21⟩,
  ⟨8, 17, 7, 13, 56⟩,
  ⟨8, 18, 5, 13, 216⟩,
  ⟨8, 19, 4, 13, 116⟩,
  ⟨8, 20, 40, 13, 7⟩,
  ⟨8, 21, 55, 13, 72⟩,
  ⟨8, 22, 39, 13, 92⟩,
  ⟨8, 23, 52, 13, 112⟩,
  ⟨8, 28, 3, 13, 24⟩,
  ⟨8, 29, 3, 13, 59⟩,
  ⟨8, 30, 3, 13, 89⟩,
  ⟨8, 31, 3, 13, 119⟩,
  ⟨9, 10, 32, 18, 63⟩,
  ⟨9, 11, 10, 18, 3⟩,
  ⟨9, 12, 32, 18, 64⟩,
  ⟨9, 13, 2, 18, 9⟩,
  ⟨9, 14, 0, 18, 14⟩,
  ⟨9, 15, 3, 18, 19⟩,
  ⟨9, 16, 5, 18, 126⟩,
  ⟨9, 17, 5, 18, 56⟩,
  ⟨9, 18, 6, 18, 86⟩,
  ⟨9, 19, 7, 18, 116⟩,
  ⟨9, 20, 40, 18, 7⟩,
  ⟨9, 21, 48, 18, 72⟩,
  ⟨9, 22, 54, 18, 92⟩,
  ⟨9, 23, 37, 18, 112⟩,
  ⟨9, 28, 1, 18, 24⟩,
  ⟨9, 29, 1, 18, 59⟩,
  ⟨9, 30, 1, 18, 89⟩,
  ⟨9, 31, 1, 18, 119⟩,
  ⟨10, 11, 8, 23, 3⟩,
  ⟨10, 12, 2, 23, 4⟩,
  ⟨10, 13, 0, 23, 9⟩,
  ⟨10, 14, 3, 23, 14⟩,
  ⟨10, 15, 1, 23, 19⟩,
  ⟨10, 16, 6, 23, 21⟩,
  ⟨10, 17, 32, 23, 56⟩,
  ⟨10, 18, 4, 23, 86⟩,
  ⟨10, 19, 5, 23, 116⟩,
  ⟨10, 20, 40, 23, 7⟩,
  ⟨10, 21, 57, 23, 72⟩,
  ⟨10, 22, 45, 23, 92⟩,
  ⟨10, 23, 53, 23, 112⟩,
  ⟨10, 24, 11, 23, 8⟩,
  ⟨10, 25, 11, 23, 73⟩,
  ⟨10, 26, 11, 23, 93⟩,
  ⟨10, 27, 11, 23, 113⟩,
  ⟨10, 28, 16, 23, 24⟩,
  ⟨10, 29, 32, 23, 59⟩,
  ⟨10, 30, 19, 23, 89⟩,
  ⟨10, 31, 17, 23, 119⟩,
  ⟨11, 12, 0, 3, 4⟩,
  ⟨11, 13, 3, 3, 9⟩,
  ⟨11, 14, 1, 3, 14⟩,
  ⟨11, 15, 32, 3, 54⟩,
  ⟨11, 16, 4, 3, 21⟩,
  ⟨11, 17, 6, 3, 56⟩,
  ⟨11, 18, 7, 3, 86⟩,
  ⟨11, 19, 5, 3, 246⟩,
  ⟨11, 20, 40, 3, 7⟩,
  ⟨11, 21, 50, 3, 72⟩,
  ⟨11, 22, 60, 3, 92⟩
]

def revChunk25 : List Edge := [
  ⟨11, 23, 47, 3, 112⟩,
  ⟨11, 24, 9, 3, 8⟩,
  ⟨11, 25, 9, 3, 73⟩,
  ⟨11, 26, 9, 3, 93⟩,
  ⟨11, 27, 9, 3, 113⟩,
  ⟨11, 28, 2, 3, 24⟩,
  ⟨11, 29, 2, 3, 59⟩,
  ⟨11, 30, 2, 3, 89⟩,
  ⟨11, 31, 2, 3, 119⟩,
  ⟨12, 15, 32, 4, 54⟩,
  ⟨12, 16, 40, 4, 21⟩,
  ⟨12, 17, 55, 4, 56⟩,
  ⟨12, 18, 45, 4, 86⟩,
  ⟨12, 19, 58, 4, 116⟩,
  ⟨12, 20, 9, 4, 7⟩,
  ⟨12, 21, 9, 4, 72⟩,
  ⟨12, 22, 9, 4, 92⟩,
  ⟨12, 23, 9, 4, 112⟩,
  ⟨12, 24, 3, 4, 8⟩,
  ⟨12, 25, 1, 4, 73⟩,
  ⟨12, 26, 0, 4, 93⟩,
  ⟨12, 27, 17, 4, 113⟩,
  ⟨13, 14, 32, 9, 74⟩,
  ⟨13, 15, 14, 9, 19⟩,
  ⟨13, 16, 40, 9, 21⟩,
  ⟨13, 17, 48, 9, 56⟩,
  ⟨13, 18, 60, 9, 86⟩,
  ⟨13, 19, 52, 9, 116⟩,
  ⟨13, 20, 9, 9, 142⟩,
  ⟨13, 21, 32, 9, 72⟩,
  ⟨13, 22, 9, 9, 202⟩,
  ⟨13, 23, 9, 9, 247⟩,
  ⟨13, 24, 1, 9, 8⟩,
  ⟨13, 25, 32, 9, 73⟩,
  ⟨13, 26, 3, 9, 93⟩,
  ⟨13, 27, 2, 9, 113⟩,
  ⟨14, 15, 12, 14, 19⟩,
  ⟨14, 16, 40, 14, 21⟩,
  ⟨14, 17, 57, 14, 56⟩,
  ⟨14, 18, 51, 14, 86⟩,
  ⟨14, 19, 37, 14, 116⟩,
  ⟨14, 20, 10, 14, 7⟩,
  ⟨14, 21, 10, 14, 72⟩,
  ⟨14, 22, 10, 14, 92⟩,
  ⟨14, 23, 10, 14, 112⟩,
  ⟨14, 24, 16, 14, 8⟩,
  ⟨14, 25, 2, 14, 73⟩,
  ⟨14, 26, 1, 14, 93⟩,
  ⟨14, 27, 0, 14, 113⟩,
  ⟨14, 28, 15, 14, 24⟩,
  ⟨14, 29, 15, 14, 59⟩,
  ⟨14, 30, 15, 14, 89⟩,
  ⟨14, 31, 15, 14, 119⟩,
  ⟨15, 16, 40, 19, 21⟩,
  ⟨15, 17, 50, 19, 56⟩,
  ⟨15, 18, 39, 19, 86⟩,
  ⟨15, 19, 53, 19, 116⟩,
  ⟨15, 20, 8, 19, 7⟩,
  ⟨15, 21, 8, 19, 72⟩,
  ⟨15, 22, 8, 19, 92⟩,
  ⟨15, 23, 8, 19, 112⟩,
  ⟨15, 24, 2, 19, 8⟩,
  ⟨15, 25, 0, 19, 73⟩,
  ⟨15, 26, 19, 19, 93⟩
]

def revChunk26 : List Edge := [
  ⟨15, 27, 3, 19, 113⟩,
  ⟨15, 28, 13, 19, 24⟩,
  ⟨15, 29, 13, 19, 59⟩,
  ⟨15, 30, 13, 19, 89⟩,
  ⟨15, 31, 13, 19, 119⟩,
  ⟨16, 17, 32, 21, 56⟩,
  ⟨16, 19, 17, 21, 116⟩,
  ⟨16, 20, 12, 21, 7⟩,
  ⟨16, 21, 15, 21, 72⟩,
  ⟨16, 22, 14, 21, 92⟩,
  ⟨16, 23, 13, 21, 112⟩,
  ⟨16, 24, 7, 21, 8⟩,
  ⟨16, 25, 7, 21, 73⟩,
  ⟨16, 26, 7, 21, 93⟩,
  ⟨16, 27, 7, 21, 113⟩,
  ⟨16, 28, 40, 21, 24⟩,
  ⟨16, 29, 32, 21, 59⟩,
  ⟨16, 30, 54, 21, 89⟩,
  ⟨16, 31, 47, 21, 119⟩,
  ⟨17, 18, 16, 56, 86⟩,
  ⟨17, 19, 18, 56, 116⟩,
  ⟨17, 20, 12, 56, 7⟩,
  ⟨17, 21, 15, 56, 72⟩,
  ⟨17, 22, 14, 56, 92⟩,
  ⟨17, 23, 13, 56, 112⟩,
  ⟨17, 24, 4, 56, 8⟩,
  ⟨17, 25, 4, 56, 73⟩,
  ⟨17, 26, 4, 56, 93⟩,
  ⟨17, 27, 4, 56, 113⟩,
  ⟨17, 28, 32, 56, 24⟩,
  ⟨17, 29, 47, 56, 59⟩,
  ⟨17, 30, 40, 56, 89⟩,
  ⟨17, 31, 49, 56, 119⟩,
  ⟨18, 19, 32, 86, 116⟩,
  ⟨18, 20, 12, 86, 7⟩,
  ⟨18, 21, 15, 86, 72⟩,
  ⟨18, 22, 14, 86, 92⟩,
  ⟨18, 23, 13, 86, 112⟩,
  ⟨18, 24, 5, 86, 8⟩,
  ⟨18, 25, 5, 86, 73⟩,
  ⟨18, 26, 5, 86, 93⟩,
  ⟨18, 27, 5, 86, 113⟩,
  ⟨18, 28, 54, 86, 24⟩,
  ⟨18, 29, 40, 86, 59⟩,
  ⟨18, 30, 49, 86, 89⟩,
  ⟨18, 31, 32, 86, 119⟩,
  ⟨19, 20, 12, 116, 7⟩,
  ⟨19, 21, 15, 116, 72⟩,
  ⟨19, 22, 14, 116, 92⟩,
  ⟨19, 23, 13, 116, 112⟩,
  ⟨19, 24, 6, 116, 8⟩,
  ⟨19, 25, 6, 116, 73⟩,
  ⟨19, 26, 6, 116, 93⟩,
  ⟨19, 27, 6, 116, 113⟩,
  ⟨19, 28, 47, 116, 24⟩,
  ⟨19, 29, 49, 116, 59⟩,
  ⟨19, 30, 32, 116, 89⟩,
  ⟨19, 31, 54, 116, 119⟩,
  ⟨20, 21, 32, 7, 72⟩,
  ⟨20, 23, 21, 7, 112⟩,
  ⟨20, 24, 40, 7, 8⟩,
  ⟨20, 25, 32, 7, 73⟩,
  ⟨20, 26, 51, 7, 93⟩,
  ⟨20, 27, 58, 7, 113⟩
]

def revChunk27 : List Edge := [
  ⟨20, 28, 11, 7, 24⟩,
  ⟨20, 29, 8, 7, 59⟩,
  ⟨20, 30, 9, 7, 89⟩,
  ⟨20, 31, 10, 7, 119⟩,
  ⟨21, 22, 20, 72, 92⟩,
  ⟨21, 23, 22, 72, 112⟩,
  ⟨21, 24, 32, 72, 8⟩,
  ⟨21, 25, 58, 72, 73⟩,
  ⟨21, 26, 40, 72, 93⟩,
  ⟨21, 27, 56, 72, 113⟩,
  ⟨21, 28, 11, 72, 24⟩,
  ⟨21, 29, 8, 72, 59⟩,
  ⟨21, 30, 9, 72, 89⟩,
  ⟨21, 31, 10, 72, 119⟩,
  ⟨22, 23, 32, 92, 112⟩,
  ⟨22, 24, 51, 92, 8⟩,
  ⟨22, 25, 40, 92, 73⟩,
  ⟨22, 26, 56, 92, 93⟩,
  ⟨22, 27, 32, 92, 113⟩,
  ⟨22, 28, 11, 92, 24⟩,
  ⟨22, 29, 8, 92, 59⟩,
  ⟨22, 30, 9, 92, 89⟩,
  ⟨22, 31, 10, 92, 119⟩,
  ⟨23, 24, 58, 112, 8⟩,
  ⟨23, 25, 56, 112, 73⟩,
  ⟨23, 26, 32, 112, 93⟩,
  ⟨23, 27, 51, 112, 113⟩,
  ⟨23, 28, 11, 112, 24⟩,
  ⟨23, 29, 8, 112, 59⟩,
  ⟨23, 30, 9, 112, 89⟩,
  ⟨23, 31, 10, 112, 119⟩,
  ⟨24, 25, 32, 8, 73⟩,
  ⟨24, 27, 25, 8, 113⟩,
  ⟨24, 28, 0, 8, 24⟩,
  ⟨24, 29, 0, 8, 59⟩,
  ⟨24, 30, 0, 8, 89⟩,
  ⟨24, 31, 0, 8, 119⟩,
  ⟨25, 26, 24, 73, 93⟩,
  ⟨25, 27, 26, 73, 113⟩,
  ⟨25, 28, 3, 73, 24⟩,
  ⟨25, 29, 3, 73, 59⟩,
  ⟨25, 30, 3, 73, 89⟩,
  ⟨25, 31, 3, 73, 119⟩,
  ⟨26, 27, 32, 93, 113⟩,
  ⟨26, 28, 2, 93, 24⟩,
  ⟨26, 29, 2, 93, 59⟩,
  ⟨26, 30, 2, 93, 89⟩,
  ⟨26, 31, 2, 93, 119⟩,
  ⟨27, 28, 1, 113, 24⟩,
  ⟨27, 29, 1, 113, 59⟩,
  ⟨27, 30, 1, 113, 89⟩,
  ⟨27, 31, 1, 113, 119⟩,
  ⟨28, 29, 32, 24, 59⟩,
  ⟨28, 31, 29, 24, 119⟩,
  ⟨29, 30, 28, 59, 89⟩,
  ⟨29, 31, 30, 59, 119⟩,
  ⟨30, 31, 32, 89, 119⟩,
  ⟨37, 38, 40, 50, 75⟩,
  ⟨37, 39, 38, 50, 100⟩,
  ⟨45, 46, 48, 105, 80⟩,
  ⟨45, 47, 46, 105, 55⟩,
  ⟨49, 50, 52, 85, 35⟩,
  ⟨49, 51, 50, 85, 110⟩,
  ⟨53, 54, 56, 65, 115⟩
]

def revChunk28 : List Edge := [
  ⟨53, 55, 54, 65, 40⟩,
  ⟨57, 58, 60, 45, 70⟩,
  ⟨57, 59, 58, 45, 95⟩,
  ⟨4, 5, 7, 12, 17⟩,
  ⟨4, 6, 5, 12, 22⟩,
  ⟨4, 20, 6, 12, 7⟩,
  ⟨4, 21, 6, 12, 72⟩,
  ⟨4, 22, 6, 12, 92⟩,
  ⟨4, 23, 6, 12, 112⟩,
  ⟨5, 20, 4, 17, 7⟩,
  ⟨5, 21, 4, 17, 72⟩,
  ⟨5, 22, 4, 17, 92⟩,
  ⟨5, 23, 4, 17, 112⟩,
  ⟨8, 9, 11, 13, 18⟩,
  ⟨8, 10, 9, 13, 23⟩,
  ⟨8, 24, 10, 13, 8⟩,
  ⟨8, 25, 10, 13, 73⟩,
  ⟨8, 26, 10, 13, 93⟩,
  ⟨8, 27, 10, 13, 113⟩,
  ⟨9, 24, 8, 18, 8⟩,
  ⟨9, 25, 8, 18, 73⟩,
  ⟨9, 26, 8, 18, 93⟩,
  ⟨9, 27, 8, 18, 113⟩,
  ⟨12, 13, 15, 4, 9⟩,
  ⟨12, 14, 13, 4, 14⟩,
  ⟨12, 28, 14, 4, 24⟩,
  ⟨12, 29, 14, 4, 59⟩,
  ⟨12, 30, 14, 4, 89⟩,
  ⟨12, 31, 14, 4, 119⟩,
  ⟨13, 28, 12, 9, 24⟩,
  ⟨13, 29, 12, 9, 59⟩,
  ⟨13, 30, 12, 9, 89⟩,
  ⟨13, 31, 12, 9, 119⟩,
  ⟨16, 18, 19, 21, 86⟩,
  ⟨20, 22, 23, 7, 92⟩,
  ⟨24, 26, 27, 8, 93⟩,
  ⟨28, 30, 31, 24, 89⟩
]

def fwdEdges : List Edge := [
  ⟨0, 1, 3, 1, 6⟩,
  ⟨0, 3, 16, 1, 16⟩,
  ⟨0, 3, 18, 1, 46⟩,
  ⟨0, 3, 32, 1, 51⟩,
  ⟨0, 3, 19, 1, 81⟩,
  ⟨0, 3, 17, 1, 111⟩,
  ⟨0, 3, 35, 1, 181⟩,
  ⟨0, 3, 33, 1, 311⟩,
  ⟨0, 3, 36, 1, 441⟩,
  ⟨0, 3, 34, 1, 571⟩,
  ⟨0, 16, 2, 1, 21⟩,
  ⟨0, 32, 9, 1, 25⟩,
  ⟨0, 32, 14, 1, 27⟩,
  ⟨0, 32, 5, 1, 28⟩,
  ⟨0, 32, 38, 1, 29⟩,
  ⟨0, 32, 10, 31, 25⟩,
  ⟨0, 32, 6, 31, 28⟩,
  ⟨0, 32, 55, 31, 29⟩,
  ⟨0, 32, 53, 31, 654⟩,
  ⟨0, 32, 56, 31, 1279⟩,
  ⟨0, 32, 54, 31, 1904⟩,
  ⟨0, 32, 42, 31, 2529⟩,
  ⟨0, 32, 11, 61, 25⟩,
  ⟨0, 32, 7, 61, 28⟩,
  ⟨0, 32, 45, 61, 29⟩,
  ⟨0, 32, 48, 61, 654⟩,
  ⟨0, 32, 46, 61, 1279⟩,
  ⟨0, 32, 44, 61, 1904⟩,
  ⟨0, 32, 47, 61, 2529⟩,
  ⟨0, 32, 25, 91, 25⟩,
  ⟨0, 32, 21, 91, 28⟩,
  ⟨0, 32, 58, 91, 29⟩,
  ⟨0, 32, 43, 91, 654⟩,
  ⟨0, 32, 59, 91, 1279⟩,
  ⟨0, 32, 57, 91, 1904⟩,
  ⟨0, 32, 60, 91, 2529⟩,
  ⟨0, 32, 8, 121, 25⟩,
  ⟨0, 32, 4, 121, 28⟩,
  ⟨0, 32, 40, 121, 29⟩,
  ⟨0, 32, 51, 121, 654⟩,
  ⟨0, 32, 49, 121, 1279⟩,
  ⟨0, 32, 52, 121, 1904⟩,
  ⟨0, 32, 50, 121, 2529⟩,
  ⟨0, 32, 15, 131, 27⟩,
  ⟨0, 32, 41, 131, 1279⟩,
  ⟨0, 32, 24, 226, 25⟩,
  ⟨0, 32, 26, 261, 25⟩,
  ⟨0, 32, 30, 261, 27⟩,
  ⟨0, 32, 31, 321, 27⟩,
  ⟨0, 32, 29, 326, 27⟩,
  ⟨0, 32, 37, 326, 29⟩,
  ⟨0, 32, 28, 356, 27⟩,
  ⟨0, 32, 20, 356, 28⟩,
  ⟨0, 32, 12, 391, 27⟩,
  ⟨0, 32, 23, 426, 28⟩,
  ⟨0, 32, 39, 426, 29⟩,
  ⟨0, 32, 13, 521, 27⟩,
  ⟨0, 32, 22, 521, 28⟩,
  ⟨0, 32, 27, 556, 25⟩
]

def revEdges := revChunk0 ++ revChunk1 ++ revChunk2 ++ revChunk3 ++ revChunk4 ++ revChunk5 ++ revChunk6 ++ revChunk7 ++ revChunk8 ++ revChunk9 ++ revChunk10 ++ revChunk11 ++ revChunk12 ++ revChunk13 ++ revChunk14 ++ revChunk15 ++ revChunk16 ++ revChunk17 ++ revChunk18 ++ revChunk19 ++ revChunk20 ++ revChunk21 ++ revChunk22 ++ revChunk23 ++ revChunk24 ++ revChunk25 ++ revChunk26 ++ revChunk27 ++ revChunk28

def edges := revEdges ++ fwdEdges

def validEdge (e : Edge) : Bool := decide
  (e.i < 61 ∧ e.j < 61 ∧ e.k < 61 ∧ e.a < 3125 ∧ e.b < 3125 ∧
   midpoint e.a e.b < 3125 ∧ inBlock e.i e.a = true ∧ inBlock e.j e.b = true ∧
   inBlock e.k (midpoint e.a e.b) = true)

theorem valid_0 : revChunk0.all validEdge = true := by decide
theorem valid_1 : revChunk1.all validEdge = true := by decide
theorem valid_2 : revChunk2.all validEdge = true := by decide
theorem valid_3 : revChunk3.all validEdge = true := by decide
theorem valid_4 : revChunk4.all validEdge = true := by decide
theorem valid_5 : revChunk5.all validEdge = true := by decide
theorem valid_6 : revChunk6.all validEdge = true := by decide
theorem valid_7 : revChunk7.all validEdge = true := by decide
theorem valid_8 : revChunk8.all validEdge = true := by decide
theorem valid_9 : revChunk9.all validEdge = true := by decide
theorem valid_10 : revChunk10.all validEdge = true := by decide
theorem valid_11 : revChunk11.all validEdge = true := by decide
theorem valid_12 : revChunk12.all validEdge = true := by decide
theorem valid_13 : revChunk13.all validEdge = true := by decide
theorem valid_14 : revChunk14.all validEdge = true := by decide
theorem valid_15 : revChunk15.all validEdge = true := by decide
theorem valid_16 : revChunk16.all validEdge = true := by decide
theorem valid_17 : revChunk17.all validEdge = true := by decide
theorem valid_18 : revChunk18.all validEdge = true := by decide
theorem valid_19 : revChunk19.all validEdge = true := by decide
theorem valid_20 : revChunk20.all validEdge = true := by decide
theorem valid_21 : revChunk21.all validEdge = true := by decide
theorem valid_22 : revChunk22.all validEdge = true := by decide
theorem valid_23 : revChunk23.all validEdge = true := by decide
theorem valid_24 : revChunk24.all validEdge = true := by decide
theorem valid_25 : revChunk25.all validEdge = true := by decide
theorem valid_26 : revChunk26.all validEdge = true := by decide
theorem valid_27 : revChunk27.all validEdge = true := by decide
theorem valid_28 : revChunk28.all validEdge = true := by decide
theorem valid_fwd : fwdEdges.all validEdge = true := by decide

theorem edgeChecks : edges.all validEdge = true := by
  simp only [edges, revEdges, List.all_append, valid_0, valid_1, valid_2, valid_3, valid_4, valid_5, valid_6, valid_7, valid_8, valid_9, valid_10, valid_11, valid_12, valid_13, valid_14, valid_15, valid_16, valid_17, valid_18, valid_19, valid_20, valid_21, valid_22, valid_23, valid_24, valid_25, valid_26, valid_27, valid_28, valid_fwd, Bool.and_self]

-- Bit set of certified pairs: code i j = 61*i+j, for i,j<61.
def pairCode (i j : Nat) : Nat := 61*i+j

def hasPair (s i j : Nat) : Bool := s.testBit (pairCode i j)

def reduces (s : Nat) (e : Edge) : Bool :=
  hasPair s e.i e.k || hasPair s e.k e.i || hasPair s e.j e.k || hasPair s e.k e.j

def insertPair (s : Nat) (e : Edge) : Nat :=
  if reduces s e then s ||| 2^(pairCode e.i e.j) else s

def mask0 : Nat := 2^(pairCode 0 1)
def mask1 : Nat := 664613987991204360386481765569462278
def mask2 : Nat := 441711713550502295709137757389655071393745107714686801908992030026956806
def mask3 : Nat := 150306725017557233877886382996124033705739896445370572034758560641812894262135347268764229100085056808021852166
def mask4 : Nat := 216241126294913373649322203475286756034088786758307009584713036976083615120069443536471283383344911293572348339604374336635722529413579502073385538366588518406
def mask5 : Nat := 74732777316655806785277010465314992017400379111486552757090515051478559214127612123857405262083679823598022014949894857878881358435886903726514926927586781509902993366448694739039930002208835174406
def mask6 : Nat := 25436359391874068991284060712404385962568399723090138909189865668324947525867541889373783123764339232159659594741384349840116099653125371688961156980728009297047957996170331593744281677567482147615950692546131096517923942406655942000646
def mask7 : Nat := 8655577082214111454183911932249153742215797414681814255594707387418125899181978470329693627308345490498969215744134204239016521439799389165518018357714528226336659745072932760192704266382371818256752498013379867937735060818526103470344993289643936488679255820795144831959046
def mask8 : Nat := 6325070417326127036851626742819837213826543054540474605322990040134157954572825532557191169806243910892961307244499906153057149008799414145718379085109635481555624340181225011288772545866579543762281779306923988418237469545002881308140974811453129911864346604757915664106234158616520603489401213717188539178100529279467526
def mask9 : Nat := 4270990021416014293245431382445191914449642349038345139668200036181201045214000863058303888232297088854959134941488543559522822604417232196585025606871247891572296744833393150147337393679720779576162874970462964757814502592770944155515076663552360266275495473872053543347199211805587586661535623946836649884735960655308490170474810590634067287638217688309760006
def mask10 : Nat := 1464607429136085616015067791582841069276945566308321234331460044747467929521577790071157340657570648764751024474223635094966673059045352008508895781668087529155053029538454598353610358616360452207485928951704638897406048925471961196860212102055788194738442182970499020763593742558656912656664424061476267242438550226293538481421377470928085940411698349323259973997785517116663456716535141654825205766
def mask11 : Nat := 498439976735557360529282463483762912872530450004582218684644269076979266270618174879253295895356834873232702126683202524996823715030498874498332220396259999720252613639805157311989391913599495856501939004920839479673941102372491071489119162256889167335397067311342047698420008021977770664323487116049371489232992447388772018927629161158907123531156957862323206991411985516120104963529207084974086227103192550097206187613905116067582115846
def mask12 : Nat := 169610653503459071892562910066653490941932732857895458378715808581772880610944097529325408564014151081434389246818633362945417879340858410353669057402291617580954582749726557566049511802016423711244148272658770522592218179337348413501817045707604756451862383812595532837339938844437945225259032371774403636419780360384297240753055788478287846366565651412367524175714135016415786169835615259783168175752253370018488392650955166073610303628123784244544573637541914515600688742406
def mask13 : Nat := 185914691408170856497726058668660152380611111224675424821943233768966515446507146654147081430772769804423217922781993647743536502055940846653011423094386209211401639914495530318388091948478593175086398439542089450824553428405075172120957355894444019608386000309248771421240911211072078705625644396140935931130315427297017002128479439511992372611205502797509659655295605150368371027351120784040228316626252662254951061665247367621636911476136686968358989621678499044224900652997163322840634620720311347340063588183994637680646
def mask14 : Nat := 84021824293690147889052872679594900464210464848722033679915674844534846666278798086263985229789771440234177402693091059866929944579018348593031537444746204586414882118955994736864836866199205775403070405602690647123533651365031394774499226081601663712152571243834933917647123024559551901068985621653361036861180629400859653086555980409874528458243627216656232523108533789061152762320578256749702207452034401179839601957232230845546443100986076032660206162798337485497402490861968213203480407350000916469756587314073609645366994403294110961786174127788836835491846
def mask15 : Nat := 57403030946894059846529074427801934822871906549465256511868285193529764021779010234564800960529629430792577326638450222168204279549903115098145436169831654601889610276466735941700367986067442720767163269053204578361589658388408040111828845021413871242891021691789751960353520011021675325243730217246575221012970910379858290203536221542725501595697935896778363646274574566595012622225131569839940528997253716344544466443502759667240778323345870689374440837312241212594409200329884376983683112450145745551291603062341229914314893617666308834116696718533323660004049710808997520643234486583618314613751814
def mask16 : Nat := 625101734318067180724824358761996463550101935694046108302265243309556948524118793586796977604692951258144482927950608745981437110162416409870231527910906929726383872294212398068814136251625304574300996492223024660689013407837608991839660040859998325945196202967979705544103767222708682029933262593293912671444714401029063504360579512455187597206150581169058576702629378012347149823768613514729417475045842290359746669710014834505990432909517690829594870786552881314408592103469772645407898910038306629899243304738459631029495805007559221736405480835257575219029167109362938311953832236450903732302969656217007984753621756215283965327691415558
def mask17 : Nat := 119716482034400701632224417593302758668132163217138824573942788154666233198362680543871553447059393114622251755855568203557627173398971914989920782908995541417508241853731161768025789329912251597827579988131918456902255093138555456177588181969866158179671627712140492811214398093408925279967278305681140695710900170180806794507013487084125096180549877699946695942732782988593201891707275562435904314267386540322666249978911403749077008916340170670716392842319223420320354659421723523820534045780403612235117896761149437827584069552795594101132792695457186126138694860466206973719483495239154672201732880122495366195807877622559132696799235228285223047531158164672174876925071073580728109019103238
def mask18 : Nat := 2935439598173925590496226627248326357005827721920120541191009688783919689038416906751189827743121960135096665562157899868408363445915155268270672854368105084031105431152543065334686331477076965254579074389100472247742667474701138279700733038792671068589097998953356849756624957381248885737774493847392612760065827983847830645382861525462284482349529908059759845489919917856090333676349529420278212952382817599944914032658576621271786742486113697807864314047317679445324659916616054374923997184671008907735915453902902850003750302879242526640416435341113899133696061096931048257942396901024991760197830158402771453512760877938312636805818890242936453639330518685873798768620790593869614481857275373262629669951334826258403027340842015316540794464043014
def mask19 : Nat := 972701132962768913702737082803934645358178767022400038508604657236103790138584798073851697114481500300660023052398989321302944275924333325088365391537750794865221205334953631419490705848415885783446974554521036024443241363708476147015605798570142370175716331170896302459223653608700078643460736180623667480798290288832978804625180294988065161516504608093701820642127075953817626135352173527132345309590139848877559937979515654414430776177971960419463468525757683153957299691393900465297209711041129740531757090602528074056403647391400133696351646892575700011481562217414984996325107911880890245636898662342741752369847602744833860416847279120125181865873271181984608775388197353655231380291745352089847097056394681719363548743153344371358290893358966587238724688814182549579000043854594769488359424638798152625590134308870
def mask20 : Nat := 150028140112259730599647616259694249487911590250142264060117462612717294634381304788393358851619938023770658407262551043424758141622606296942964951102079872967459060285728275567652612453352321991772537512408912773776978262121627641154902142999646938938921566277620273921408889010587949851897174158490576518081307954002373091746679211341198457587520770136465355021356515052901870315968777644426254684120251589256103613204016660817637147968133651091101909413163664587976046222775424017012948074437017303074629713705898333751632965702922991695057747306041714093350659645521541757025355315979577448590397338613920839648956164732570188433649307477017485585417192563805029773226712460271952634868402529033461589658170091346260175130343234568085845699796299684872620248968976421338521188114876525548680432407466867355841625440757213935375414153849066002168678309604967064268461651730242551743576593830707206
def mask21 : Nat := 2942755191266113145834616668194659648837866661542087381198572338242504625201700714080568083285184284352171172674076595277765983611773848605139375261756810980736820309282843031484594986094114732231864337809016861837575014096789614446531726755502876999256362306267520976088532122850402344142239912683432457513057520644032059837241157252929208682607217075656997803350453080061318397194967781719836107100425996619665287616588818252538706579092051905528310713012392266724463610269723365474162544354524990273201876823382823920834796633820653543927424159817081660206391437046468615102130682960583473688290038490739542616303435729786983909617685642690780954851878383045195856835164647679374966121646484456363999887483098316160370084959108145144178312318056839478619862296073297304294123486645881387767469481478835019954506666472000117691918423827839820412126708264629177945849689076194756684296780542077782441150676782940088765702473739487879313684614067834676739976567094913285183946360099637761411598800766859402549943244135115221313968559187087470195665290635950458630944887561151207534814184469412690460702
def mask22 : Nat := 2942755191266113145834616668194659648837866661542087381198572338242504625201700714080568083285184284352171172674076595277765983611773848605139375261756810980736820309282843031484594986094114732231864337809016861837575014096789614446531726755502876999256362306267520976088532122850402344142239912683432457513057520644032059837241157252929208682607217075656997803350453080061318397194967781719836107100425996619665287616588818252538706579092051905528310713012392266724463610269723365474162544354524990273201876823382823920834796633820653543927424159817081660206391437046468615102130682960583473688290038490739542616303435729786983909617685642690780954851878383045195856835164647679374966121646484456363999887483098316160370084959108145144178312318056839478619862296073297304294123486645881387767469481478835019954506666472000117691918423827839820412126708264629177945849689076194756684296780542077782441150676782940088765702473739487879313684614067834676739976567094913285183946360099637761411598800766859402549943244135115221313968559187087470195665290635950498005613058125062358446520063855054962032638
def mask23 : Nat := 2942755191266113145834616668194659648837866661542087381198572338242504625201700714080568083285184284352171172674076595277765983611773848605139375261756810980736820309282843031484594986094114732231864337809016861837575014096789614446531726755502876999256362306267520976088532122850402344142239912683432457513057520644032059837241157252929208682607217075656997803350453080061318397194967781719836107100425996619665287616588818252538706579092051905528310713012392266724463610269723365474162544354524990273201876823382823920834796633820653543927424159817081660206391437046468615102130682960583473688290038490739542616303435729786983909617685642690780954851878383045195856835164647679374966121646484456363999887483098316160370084959108145144178312318056839478619862296073297304294123486645881387767469481478835019954506666472000117691918423827839820412126708264629177945849689076194756684296780542077782441150676782940088765702473739487879313684614067834676739976567094913285183946360099637761411598800766859406817745466297523330759857128740457845770451158589319547245527586303550434797888161160376262590462
def mask24 : Nat := 2942755191266113145834616668194659648837866661542087381198572338242504625201700714080568083285184284352171172674076595277765983611773848605139375261756810980736820309282843031484594986094114732231864337809016861837575014096789614446531726755502876999256362306267520976088532122850402344142239912683432457513057520644032059837241157252929208682607217075656997803350453080061318397194967781719836107100425996619665287616588818252538706579092051905528310713012392266724463610269723365474162544354524990273201876823382823920834796633820653543927424159817081660206391437046468615102130682960583473688290038490739542616303435729786983909617685642690780954851878383045195856835164647679374966121646484456363999887483098316160370084959108145144178312318056839478619862296073297304294123486645881387767469481478835019954506666472000117691918423827839820412126708264629177945849689076194756684296780542077782441150676782940088765702473739487879313684614067834688196843694732898395848742271696859296272173807620973425543137935176766123103239069762488201650183317503945286607407852624399053202648450609322961928190
def mask25 : Nat := 2942755191266113145834616668194659648837866661542087381198572338242504625201700714080568083285184284352171172674076595277765983611773848605139375261756810980736820309282843031484594986094114732231864337809016861837575014096789614446531726755502876999256362306267520976088532122850402344142239912683432457513057520644032059837241157252929208682607217075656997803350453080061318397194967781719836107100425996619665287616588818252538706579092051905528310713012392266724463610269723365474162544354524990273201876823382823920834796633820653543927424159817081660206391437046468615102130682960583473688290038490739542616303435729786983909617685642690780954851878383045195856835164647679374966121646484456363999887483098316160370084959108145144178312318056839478619862296073297304294123486645881387767469481478835019954506666472000117691918423827839820412126708264629177945849689076194756684296780542159931932960289232291239524155894039758831076965013746023549215247867328642333648334744132166734288071635122686048462375320235143420561415596571123568543410927030982881423371383100363276895665339213456066215934
def mask26 : Nat := 2942755191266113145834616668194659648837866661542087381198572338242504625201700714080568083285184284352171172674076595277765983611773848605139375261756810980736820309282843031484594986094114732231864337809016861837575014096789614446531726755502876999256362306267520976088532122850402344142239912683432457513057520644032059837241157252929208682607217075656997803350453080061318397194967781719836107100425996619665287616588818252538706579092051905528310713012392266724463610269723365474162544354524990273201876823382823920834796633820653543927424159817081660206391437046468615102130682960583473688290038490739542616303435729786983909617685642690780954851878383045195856835164647679374966121646484456363999887483098316160370084959108145144178312318056839478619862296073297304294123486645881387767469481478835019954506666509157388341991934225921778165709805160854404577256341954183631548271805374678098970124252791298183313676155082477235525914718692078178473609586246026637199687758415136465584420872554999742567877311695469183238312254753385745221295528020761123801798624848694252210891811926305711063038
def mask27 : Nat := 2942755191266113145834616668194659648837866661542087381198572338242504625201700714080568083285184284352171172674076595277765983611773848605139375261756810980736820309282843031484594986094114732231864337809016861837575014096789614446531726755502876999256362306267520976088532122850402344142239912683432457513057520644032059837241157252929208682607217075656997803350453080061318397194967781719836107100425996619665287616588818252538706579092051905528310713012392266724463610269723365474162544354524990273201876823382823920834796633820653543927424159817081660206391437046468615102130682960583473688290038490739542616303435729786983909617685642690780954851878383045195856835164647679374966121646484456363999887483098316160370084963841124737907890416639186887518377069234424065767551652861753920351382080147974157826109563222571700846814222719935364496452845571932359061297431331790211543872255586782068784979008067536168567808191668007085962756281822083384761299625939891250523027085514322431170149566946590643435895418698483469886260916623492588720697448224883218967871399879091544772868669821060907007998
def mask28 : Nat := 2942755191266113145834616668194659648837866661542087381198572338242504625201700714080568083285184284352171172674382506738297883369904625191266273643528599078193162807995664421306748964619764406276558664866153825365067467527828084652513846603050819575113443692562369916940728723887006075561247065010207711977683922181106045090841585672126390744361789867985555514887707844030945058273251193051009473322985088138195630627976410850296725340069271088101948079012255029919617566897490491191472835584393960653429964763679367279181423012572229113755090412349918817740712607743918080800549200408359607440871845062139861387277568224563282725455135819435337362380562982110995211193676654043715521161229980898729041490462546613766575561970693535043441505459428561659716157977223263595998881356419382252840322113622975595983678437877384105748334006019000783567315972519348504718339912941664895259201075431635757985273466700013298705555613201621343999796411007337570581066362595152920819246265033230804499344752387268525981902550903196279299702068778599695812293308338958053808852808528173795796862453184343444553726
def mask29 : Nat := 2942755191266113145834616668194659649252969713924440522789850090006738956262740047517815417088337287221080324879374060744481519281444392041326422329441356279610488839528380656605158722762111046165240181886482861350552739686830008820111677747818207888066420488632923855989177347003736306628360435038040025720089601324583803074378520379320669852525379426729176662608075876245196636408971388414315855972780594912735751689634072266758609460479643110727296991517379507722032018530165717629637397172247660515623556449304689705081947156851050855318872097667642573158986462913283663518562758442444232187421207207654418463118352120864831319650528925489609077799434605033110359289775063900780718629164196990683967308773797864829457776164192890332059774224728033129105272681779145568208172155098574934546896542774101415047801789947224305577280494160000093997433618881140628323362712890318074416299214170223966520971105193811933344825945306619219714758999263474876355809576932753901210311516122015503559432057162554304720494181606192770262389649680055748837640281406476921030022582384997355155275312860534409265150
theorem rev_step_0 : revChunk0.foldl insertPair mask0 = mask1 := by decide
theorem rev_step_1 : revChunk1.foldl insertPair mask1 = mask2 := by decide
theorem rev_step_2 : revChunk2.foldl insertPair mask2 = mask3 := by decide
theorem rev_step_3 : revChunk3.foldl insertPair mask3 = mask4 := by decide
theorem rev_step_4 : revChunk4.foldl insertPair mask4 = mask5 := by decide
theorem rev_step_5 : revChunk5.foldl insertPair mask5 = mask6 := by decide
theorem rev_step_6 : revChunk6.foldl insertPair mask6 = mask7 := by decide
theorem rev_step_7 : revChunk7.foldl insertPair mask7 = mask8 := by decide
theorem rev_step_8 : revChunk8.foldl insertPair mask8 = mask9 := by decide
theorem rev_step_9 : revChunk9.foldl insertPair mask9 = mask10 := by decide
theorem rev_step_10 : revChunk10.foldl insertPair mask10 = mask11 := by decide
theorem rev_step_11 : revChunk11.foldl insertPair mask11 = mask12 := by decide
theorem rev_step_12 : revChunk12.foldl insertPair mask12 = mask13 := by decide
theorem rev_step_13 : revChunk13.foldl insertPair mask13 = mask14 := by decide
theorem rev_step_14 : revChunk14.foldl insertPair mask14 = mask15 := by decide
theorem rev_step_15 : revChunk15.foldl insertPair mask15 = mask16 := by decide
theorem rev_step_16 : revChunk16.foldl insertPair mask16 = mask17 := by decide
theorem rev_step_17 : revChunk17.foldl insertPair mask17 = mask18 := by decide
theorem rev_step_18 : revChunk18.foldl insertPair mask18 = mask19 := by decide
theorem rev_step_19 : revChunk19.foldl insertPair mask19 = mask20 := by decide
theorem rev_step_20 : revChunk20.foldl insertPair mask20 = mask21 := by decide
theorem rev_step_21 : revChunk21.foldl insertPair mask21 = mask22 := by decide
theorem rev_step_22 : revChunk22.foldl insertPair mask22 = mask23 := by decide
theorem rev_step_23 : revChunk23.foldl insertPair mask23 = mask24 := by decide
theorem rev_step_24 : revChunk24.foldl insertPair mask24 = mask25 := by decide
theorem rev_step_25 : revChunk25.foldl insertPair mask25 = mask26 := by decide
theorem rev_step_26 : revChunk26.foldl insertPair mask26 = mask27 := by decide
theorem rev_step_27 : revChunk27.foldl insertPair mask27 = mask28 := by decide
theorem rev_step_28 : revChunk28.foldl insertPair mask28 = mask29 := by decide

def certified := revEdges.foldl insertPair mask0

theorem certifiedEq : certified = mask29 := by
  simp only [certified, revEdges, List.foldl_append, rev_step_0, rev_step_1, rev_step_2, rev_step_3, rev_step_4, rev_step_5, rev_step_6, rev_step_7, rev_step_8, rev_step_9, rev_step_10, rev_step_11, rev_step_12, rev_step_13, rev_step_14, rev_step_15, rev_step_16, rev_step_17, rev_step_18, rev_step_19, rev_step_20, rev_step_21, rev_step_22, rev_step_23, rev_step_24, rev_step_25, rev_step_26, rev_step_27, rev_step_28]

def revCheck : Bool := (List.range 61).all fun i => (List.range 61).all fun j =>
  !(i < j) || hasPair certified i j

theorem revMaskOK : (List.range 61).all (fun i => (List.range 61).all fun j => !(i<j) || hasPair mask29 i j) = true := by decide
theorem revOK : revCheck = true := by
  rw [revCheck, certifiedEq]
  exact revMaskOK

def fire (s : List Nat) (e : Edge) : List Nat :=
  if s.contains e.i && s.contains e.j && !s.contains e.k then e.k :: s else s

def expanded := fwdEdges.foldl fire [0,1]

def fwdCheck : Bool := (List.range 61).all expanded.contains

theorem fwdOK : fwdCheck = true := by decide

def Good (C : Nat → Prop) (s : Nat) : Prop :=
  ∀ i j, i<61 → j<61 → hasPair s i j = true → C i → C j → C 0 ∧ C 1

theorem insertSound (C : Nat → Prop) (s : Nat) (e : Edge)
    (hs : Good C s) (h : C e.i → C e.j → C e.k)
    (hi : e.i<61) (hj : e.j<61) (hk : e.k<61) : Good C (insertPair s e) := by
  intro i j hii hjj hp
  unfold insertPair at hp
  split at hp
  · rename_i hred
    simp only [hasPair, Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq] at hp
    rcases hp with hold | hnew
    · exact hs i j hii hjj hold
    · have ei : e.i=i := by unfold pairCode at hnew; omega
      have ej : e.j=j := by unfold pairCode at hnew; omega
      subst i; subst j
      intro hci hcj
      have hck := h hci hcj
      simp only [reduces, Bool.or_eq_true] at hred
      rcases hred with ((h1 | h2) | h3) | h4
      · exact hs e.i e.k hi hk h1 hci hck
      · exact hs e.k e.i hk hi h2 hck hci
      · exact hs e.j e.k hj hk h3 hcj hck
      · exact hs e.k e.j hk hj h4 hck hcj
  · exact hs i j hii hjj hp

theorem certifySound (C : Nat → Prop)
    (hf : ∀ e ∈ revEdges, C e.i → C e.j → C e.k)
    (hb : ∀ e ∈ revEdges, e.i<61 ∧ e.j<61 ∧ e.k<61) : Good C certified := by
  have aux (es : List Edge) (s : Nat) (h : Good C s)
      (he : ∀ e ∈ es, C e.i → C e.j → C e.k)
      (hb : ∀ e ∈ es, e.i<61 ∧ e.j<61 ∧ e.k<61) : Good C (es.foldl insertPair s) := by
    induction es generalizing s with
    | nil => exact h
    | cons e es ih =>
      have hbe := hb e (by simp)
      exact ih (insertPair s e) (insertSound C s e h (he e (by simp)) hbe.1 hbe.2.1 hbe.2.2)
        (fun a ha => he a (by simp [ha])) (fun a ha => hb a (by simp [ha]))
  apply aux revEdges mask0 _ hf hb
  intro i j hi hj hp
  simp only [mask0, hasPair, Nat.testBit_two_pow, decide_eq_true_eq, pairCode] at hp
  have ei : i=0 := by omega
  have ej : j=1 := by omega
  subst i; subst j
  exact fun h0 h1 => ⟨h0,h1⟩

theorem fireSound (C : Nat → Prop) (s : List Nat) (e : Edge)
    (hs : ∀ i ∈ s, C i) (h : C e.i → C e.j → C e.k) : ∀ i ∈ fire s e, C i := by
  intro i hi
  unfold fire at hi
  split at hi
  · rename_i hfire
    simp only [Bool.and_eq_true, List.contains_iff_mem] at hfire
    rcases List.mem_cons.mp hi with rfl | hi
    · exact h (hs e.i hfire.1.1) (hs e.j hfire.1.2)
    · exact hs i hi
  · exact hs i hi

theorem expandSound (C : Nat → Prop) (h0 : C 0) (h1 : C 1)
    (hf : ∀ e ∈ fwdEdges, C e.i → C e.j → C e.k) : ∀ i ∈ expanded, C i := by
  have aux (es : List Edge) (s : List Nat) (h : ∀ i ∈ s, C i)
      (he : ∀ e ∈ es, C e.i → C e.j → C e.k) : ∀ i ∈ es.foldl fire s, C i := by
    induction es generalizing s with
    | nil => exact h
    | cons e es ih =>
      exact ih (fire s e) (fireSound C s e h (he e (by simp)))
        (fun a ha => he a (by simp [ha]))
  apply aux fwdEdges [0,1] _ hf
  intro i hi
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hi
  rcases hi with rfl | rfl
  · exact h0
  · exact h1

def containsBlock (F : Nat → Prop) (i : Nat) : Prop := ∀ p, p < 3125 → inBlock i p = true → F p

theorem edgeValid (e : Edge) (he : e ∈ edges) :
  e.i < 61 ∧ e.j < 61 ∧ e.k < 61 ∧ e.a < 3125 ∧ e.b < 3125 ∧
   midpoint e.a e.b < 3125 ∧ inBlock e.i e.a = true ∧ inBlock e.j e.b = true ∧
   inBlock e.k (midpoint e.a e.b) = true := by
  exact of_decide_eq_true (List.all_eq_true.mp edgeChecks e he)

theorem edgesForce (F : Nat → Prop)
    (hmid : ∀ a b, a < 3125 → b < 3125 → F a → F b → F (midpoint a b))
    (hsat : ∀ i p, i < 61 → p < 3125 → inBlock i p = true → F p → containsBlock F i)
    (e : Edge) (he : e ∈ edges) (ha : containsBlock F e.i) (hb : containsBlock F e.j) :
    containsBlock F e.k := by
  rcases edgeValid e he with ⟨_,_,hk,haa,hbb,hm,hia,hjb,hkc⟩
  exact hsat e.k (midpoint e.a e.b) hk hm hkc
    (hmid e.a e.b haa hbb (ha e.a haa hia) (hb e.b hbb hjb))

theorem irreducible (F : Nat → Prop)
    (hmid : ∀ a b, a < 3125 → b < 3125 → F a → F b → F (midpoint a b))
    (hsat : ∀ i p, i < 61 → p < 3125 → inBlock i p = true → F p → containsBlock F i)
    (i j : Fin 61) (hij : i.val < j.val)
    (hi : containsBlock F i.val) (hj : containsBlock F j.val) : ∀ p, p < 3125 → F p := by
  have hr := List.all_eq_true.mp revOK i.val (List.mem_range.mpr i.isLt)
  have hrj := List.all_eq_true.mp hr j.val (List.mem_range.mpr j.isLt)
  simp only [hij, decide_true, Bool.not_true, Bool.false_or] at hrj
  have hbase := certifySound (containsBlock F)
    (fun e he => edgesForce F hmid hsat e (by simp [edges, he]))
    (fun e he => by
      have h := edgeValid e (by simp [edges, he]); exact ⟨h.1,h.2.1,h.2.2.1⟩)
    i.val j.val i.isLt j.isLt hrj hi hj
  have hc := expandSound (containsBlock F) hbase.1 hbase.2
    (fun e he => edgesForce F hmid hsat e (by simp [edges, he]))
  intro p hp
  have hcov := coverage p hp
  have hn : ((List.range 61).filter fun k => inBlock k p).length = 1 := by
    exact beq_iff_eq.mp hcov
  cases he : (List.range 61).filter (fun k => inBlock k p) with
  | nil => simp [he] at hn
  | cons k ks =>
    have hmem : k ∈ (List.range 61).filter (fun k => inBlock k p) := by simp [he]
    have h := List.mem_filter.mp hmem
    exact hc k (List.contains_iff_mem.mp (List.all_eq_true.mp fwdOK k h.1)) p hp h.2

#print axioms sizes
#print axioms coverage
#print axioms largeDir
#print axioms tight
#print axioms edgeChecks
#print axioms revOK
#print axioms fwdOK
#print axioms irreducible
end Affine55Alternative30
