import Std

-- A threshold-rank cancellation after the component counts are expressed
-- in terms of components meeting U and isolated vertices outside N[U].
theorem rank_two_identity (nW nUout W Z U c0 cK cU cW cKZ cTouch : Int)
  (h1 : cK = cKZ + W - Z) (h2 : cW = c0 + cTouch) :
  (nW + (W-c0+nUout) + (W-cK) + (U-cU) - (U+W)) =
  ((nUout+Z-cU)+(nW-cW))-(cKZ-cTouch) := by omega

-- The nonzero mixed correction cannot contribute through fourth order.
theorem mixed_order (u v w : Nat) (hw : 4 ≤ w) (h : w ≤ u+v) :
  5 ≤ u+v+1 := by omega

-- The only quadratic term of a product of differences at X=1.
theorem leading_pair (r d e : Int) :
  d*e - d*r - e*r + r*r = (r-d)*(r-e) := by grind

-- Finite local check for the six edges on four labeled vertices.
def edgeIndex (u v : Nat) : Nat :=
  match min u v, max u v with
  | 0,1 => 0 | 0,2 => 1 | 0,3 => 2 | 1,2 => 3 | 1,3 => 4 | _,_ => 5

def adj (m u v : Nat) : Bool := u != v && m.testBit (edgeIndex u v)
def verts : List Nat := [0,1,2,3]
def deg (m u : Nat) : Nat := (verts.filter (adj m u)).length

def witnesses (m : Nat) : Nat :=
  (verts.flatMap fun u => verts.flatMap fun v => verts.flatMap fun x =>
    verts.filter fun y => u != v && u != x && u != y && v != x && v != y && x != y &&
      adj m u x && !(adj m v x) && adj m v y && !(adj m u y)).length

def target (m : Nat) : Nat :=
  let ds := verts.map (deg m)
  if ds.count 1 == 2 && ds.count 2 == 2 then 4
  else if ds.count 2 == 4 || ds.count 1 == 4 then 8 else 0

-- Exactly 4 oriented witnesses for P4 and 8 for C4 and 2K2; zero otherwise.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem forbidden_witness_count : ∀ m : Fin 64, witnesses m.val = target m.val := by decide

-- Moment-zero consequence for the degree-two logarithmic coefficient.
theorem factor_second_coeff (F H E B : Int) (h : 2*H = F*F+E+2*B) :
  F*F+E-2*H = -2*B := by omega

#print axioms rank_two_identity
#print axioms mixed_order
#print axioms leading_pair
#print axioms forbidden_witness_count
#print axioms factor_second_coeff
