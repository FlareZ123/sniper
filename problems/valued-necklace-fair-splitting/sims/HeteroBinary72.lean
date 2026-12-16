import Std

namespace HeteroBinary72

abbrev V := Int × Int × Int

def add (u v : V) : V := (u.1+v.1,u.2.1+v.2.1,u.2.2+v.2.2)
def incidence : Fin 6 → V
  | 0 => (1,-1,0)
  | 1 => (-1,1,0)
  | 2 => (1,0,-1)
  | 3 => (-1,0,1)
  | 4 => (0,1,-1)
  | 5 => (0,-1,1)
def balanced : Fin 7 → V
  | 0 => (0,0,0)
  | 1 => (1,0,0)
  | 2 => (0,1,0)
  | 3 => (0,0,1)
  | 4 => (1,1,0)
  | 5 => (1,0,1)
  | 6 => (0,1,1)

def allAccept (x : V) : Bool :=
  decide (max x.1 (max x.2.1 x.2.2) ≤ min x.1 (min x.2.1 x.2.2)+1)
def acceptTwo (x : V) : Bool := decide (max x.1 x.2.1 ≤ x.2.2+1)

-- A binary monochromatic cycle changes each recipient's count by at most 1.
theorem incidence_bounds : ∀ (i : Fin 6),
    let x := incidence i;
    -1 ≤ x.1 ∧ x.1 ≤ 1 ∧ -1 ≤ x.2.1 ∧ x.2.1 ≤ 1 ∧
      -1 ≤ x.2.2 ∧ x.2.2 ≤ 1 ∧ x.1+x.2.1+x.2.2=0 := by decide

-- A single cycle cannot change unique EF1 preference from 0 to 1.
theorem no_single_switch (a b a' b' : Int)
    (h0 : b+2 ≤ a) (h1 : a'+2 ≤ b')
    (ha : a-1 ≤ a' ∧ a' ≤ a+1) (hb : b-1 ≤ b' ∧ b' ≤ b+1) : False := by omega

-- A row one cycle after a unique demand for 0 cannot prefer 2 strictly over 0.
theorem near_start (a c a' c' : Int)
    (h : c+2 ≤ a) (ha : a-1 ≤ a') (hc : c' ≤ c+1) : c' ≤ a' := by omega

-- The analogous reverse-time assertion for unique demand for 1.
theorem near_end (b c b' c' : Int)
    (h : c'+2 ≤ b') (hb : b' ≤ b+1) (hc : c-1 ≤ c') : c ≤ b := by omega

-- In a two-cycle transition between distinct unique demands, the middle
-- row has 0 and 1 tied; the third cannot beat either by the endpoint bounds.
theorem two_cycle_middle (g0 gm g1 : Int)
    (h0 : g0 ≤ -2) (h1 : 2 ≤ g1)
    (d0 : gm-g0 ≤ 2) (d1 : g1-gm ≤ 2) : gm=0 := by omega

-- If both possible single-cycle intermediate states reject bundle 2 in a
-- balanced valuation row, the initial and final balanced profiles have
-- bundle 2 uniquely low. This finite check is only 7*6*6 cases.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem two_cycle_obstruction : ∀ (a : Fin 7) (d e : Fin 6),
    let x := balanced a
    let y := add (add x (incidence d)) (incidence e)
    allAccept y = true → acceptTwo (add x (incidence d)) = false →
      acceptTwo (add x (incidence e)) = false → x=(1,1,0) ∧ y=(1,1,0) := by decide

-- For either orientation of a directed triangle, take the edge INTO 2,
-- then the edge between 0 and 1, then the edge OUT OF 2. Bundle 2 is
-- acceptable throughout, for every normalized balanced integer profile.
def intoTwo (b : Bool) : V := if b then (0,-1,1) else (-1,0,1)
def middle (b : Bool) : V := if b then (-1,1,0) else (1,-1,0)
def outOfTwo (b : Bool) : V := if b then (1,0,-1) else (0,1,-1)

theorem triangle_path : ∀ (a : Fin 7) (b : Bool),
    let x := balanced a
    let y := add x (intoTwo b)
    let z := add y (middle b)
    allAccept x = true ∧ acceptTwo y = true ∧ acceptTwo z = true ∧
      add z (outOfTwo b)=x := by decide

#print axioms incidence_bounds
#print axioms no_single_switch
#print axioms near_start
#print axioms near_end
#print axioms two_cycle_middle
#print axioms two_cycle_obstruction
#print axioms triangle_path

end HeteroBinary72
