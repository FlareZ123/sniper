import Std

/-!
Exact finite certificate for the side-4 non-edge-to-edge parallelogram tiling
documented in
`problems/sophie-taeuber-arp-perfect-partitions/sims/nonedge_parallelogram_hex4_agent78.py`.

Coordinates are in the basis of two unit triangular-lattice directions; the
third unit direction is their sum. Each fundamental parallelogram is split
into two unit triangles, whose centroids have coordinates
(i+2/3,j+1/3) and (i+1/3,j+2/3). A tile contains a unit triangle exactly when
its centroid is strictly inside the tile parallelogram. The finite check below
proves that the twelve listed parallelograms cover the 96 unit triangles of
the hexagon exactly once.
-/

abbrev Tri := Nat × Nat × Nat

structure Tile where
  i1 : Nat
  i2 : Nat
  p : Nat
  q : Nat
  ox : Nat
  oy : Nat
  deriving DecidableEq, Repr

def triX (t : Tri) : Int :=
  let (i, _j, o) := t
  3 * (Int.ofNat i) + if o == 0 then 2 else 1

def triY (t : Tri) : Int :=
  let (_i, j, o) := t
  3 * (Int.ofNat j) + if o == 0 then 1 else 2

/-- The side-4 regular hexagon is 0<=x,y<=8 and |x-y|<=4. -/
def inHex (t : Tri) : Bool :=
  let x := triX t
  let y := triY t
  decide (0 <= x) && decide (x <= 24) &&
  decide (0 <= y) && decide (y <= 24) &&
  decide (x - y <= 12) && decide (y - x <= 12)

def triangles : List Tri :=
  (List.range 8).flatMap fun i =>
    (List.range 8).flatMap fun j =>
      (List.range 2).filterMap fun o =>
        let t := (i, j, o)
        if inHex t then some t else none

/-- Numerator (with denominator 3) of the first tile coordinate. -/
def alphaNum (tile : Tile) (t : Tri) : Int :=
  let dx := triX t - 3 * (Int.ofNat tile.ox)
  let dy := triY t - 3 * (Int.ofNat tile.oy)
  if tile.i1 == 0 && tile.i2 == 1 then dx
  else if tile.i1 == 0 && tile.i2 == 2 then dx - dy
  else dy - dx

/-- Numerator (with denominator 3) of the second tile coordinate. -/
def betaNum (tile : Tile) (t : Tri) : Int :=
  let dx := triX t - 3 * (Int.ofNat tile.ox)
  let dy := triY t - 3 * (Int.ofNat tile.oy)
  if tile.i1 == 0 && tile.i2 == 1 then dy
  else if tile.i1 == 0 && tile.i2 == 2 then dy
  else dx

/-- A triangle is in a tile iff its centroid is strictly inside it. -/
def inTile (tile : Tile) (t : Tri) : Bool :=
  decide (0 < alphaNum tile t) &&
  decide (alphaNum tile t < 3 * (Int.ofNat tile.p)) &&
  decide (0 < betaNum tile t) &&
  decide (betaNum tile t < 3 * (Int.ofNat tile.q))

def tileTriangles (tile : Tile) : List Tri :=
  triangles.filter (inTile tile)

def tiles : List Tile := [
  ⟨0, 2, 1, 4, 3, 0⟩,
  ⟨0, 1, 1, 4, 7, 4⟩,
  ⟨0, 1, 1, 4, 0, 0⟩,
  ⟨0, 2, 1, 4, 0, 4⟩,
  ⟨0, 1, 1, 4, 1, 0⟩,
  ⟨0, 1, 1, 4, 2, 0⟩,
  ⟨0, 2, 1, 4, 1, 4⟩,
  ⟨0, 2, 1, 4, 2, 4⟩,
  ⟨1, 2, 1, 4, 3, 3⟩,
  ⟨1, 2, 1, 4, 3, 2⟩,
  ⟨1, 2, 2, 2, 5, 2⟩,
  ⟨1, 2, 2, 2, 3, 0⟩
]

def covered : List Tri := tiles.flatMap tileTriangles

theorem hexagon_has_96_unit_triangles : triangles.length = 96 := by decide

theorem tile_count : tiles.length = 12 := by decide

theorem ten_strip_tiles :
    (tiles.filter (fun t => t.p == 1 && t.q == 4)).length = 10 := by decide

theorem two_square_tiles :
    (tiles.filter (fun t => t.p == 2 && t.q == 2)).length = 2 := by decide

theorem all_tiles_have_area_8 :
    tiles.all (fun t => 2 * t.p * t.q == 8) = true := by decide

theorem every_tile_covers_eight :
    tiles.all (fun t => (tileTriangles t).length == 8) = true := by decide

theorem exact_cover_no_overlap : covered.Nodup := by decide

theorem exact_cover_all_triangles :
    covered.toFinset = triangles.toFinset := by decide

#print axioms exact_cover_no_overlap
#print axioms exact_cover_all_triangles
