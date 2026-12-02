import Std

/-- The two-high-label obstruction: same-type edges require opposite bits;
    cross-type edges have fixed bit parity d. This explicit coloring works. -/
def highColor (d i b : Bool) : Bool := xor b (i && !d)

theorem highColor_edge (d i j b c : Bool)
    (h : xor b c = (if i == j then true else d)) :
    Not (highColor d i b = highColor d j c) := by
  cases d <;> cases i <;> cases j <;> cases b <;> cases c <;> simp_all [highColor]

#print axioms highColor_edge
