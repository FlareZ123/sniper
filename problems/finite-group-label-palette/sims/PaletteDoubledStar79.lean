import Std

namespace PaletteDoubledStar79

theorem group_switch (m t : Nat) (hm : 2 ≤ m)
    (ht : t < 2) (hf : t = 0 ∨ 4 ≤ m) :
    t + 2 ≤ m ∧ (t + 2) % 2 = t ∧
      (∀ d r : Nat, (d + 2 * (r + 2)) % 8 = (d + 2 * r + 4) % 8) := by
  refine ⟨?_, ?_, ?_⟩
  · omega
  · omega
  · intro d r; omega

theorem doubled_pin (a k b x : Nat) (hk : k ≤ a) (_hb : b < 2) (hx : x < 2)
    (hp : (a - k + x + a) % 2 = b) : x = (b + k) % 2 := by
  omega

theorem rigid_weight (a b : Nat) (hb : b < 2) :
    (2 * a + 1 + 2 * (a + b)) % 8 = 1 + 2 * b + 4 * (a % 2) := by
  omega

theorem center_high_flip (d r s : Nat) (h : r = s + 2 ∨ s = r + 2) :
    (d + 2 * r) % 4 = (d + 2 * s) % 4 ∧
    ((d + 2 * r) % 8) / 4 ≠ ((d + 2 * s) % 8) / 4 := by
  omega

-- Each of the four exterior components has exactly two doubled pin groups
-- and forces exactly one even-red group. Rows 0,1 form a separate pair;
-- rows 2,3,4 form a triangle of groups. Check all 16 orientations and both b.
def edges : List (Nat × Nat) := [(0,1),(2,3),(2,4),(3,4)]
def chosen (mask j : Nat) (e : Nat × Nat) : Nat :=
  if (mask / 2^j) % 2 == 0 then e.1 else e.2

def ydeg (mask u : Nat) : Nat :=
  (edges.zipIdx.filter (fun (e,j) => chosen mask j e == u)).length

def a (u : Nat) : Nat := if u < 2 then 1 else 2

def center (mask b : Nat) : Nat :=
  (5 + 2 * ((List.range 5).filter (fun u => (b + ydeg mask u) % 2 == 1)).length) % 8

def rigid (mask b u : Nat) : Bool :=
  ydeg mask u == 0 && center mask b == 1 + 2*b + 4*(a u % 2)

theorem disconnected_obstruction :
    (List.range 16).all (fun mask =>
      (List.range 2).all (fun b => (List.range 5).any (rigid mask b))) = true := by
  decide

#print axioms group_switch
#print axioms doubled_pin
#print axioms rigid_weight
#print axioms center_high_flip
#print axioms disconnected_obstruction

end PaletteDoubledStar79
