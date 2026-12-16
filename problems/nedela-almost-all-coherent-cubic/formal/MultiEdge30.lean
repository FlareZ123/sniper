import Std

namespace MultiEdge30

/-- Exact, two-sided decomposition of a finite sample into an output and a
    choice coordinate. No probability assumptions are built into this type. -/
structure Split (A B C : Type) where
  encode : A → B × C
  decode : B × C → A
  left_inv : ∀ a, decode (encode a) = a
  right_inv : ∀ bc, encode (decode bc) = bc

/-- Compose two constant-fibre maps. The choice coordinates are retained,
    so the full inverse works at every output, not merely almost everywhere. -/
def Split.thenSplit (s : Split A B C) (t : Split B D E) : Split A D (E × C) where
  encode a := ((t.encode (s.encode a).1).1, ((t.encode (s.encode a).1).2, (s.encode a).2))
  decode p := s.decode (t.decode (p.1, p.2.1), p.2.2)
  left_inv a := by
    change s.decode (t.decode (t.encode (s.encode a).1), (s.encode a).2) = a
    rw [t.left_inv]
    exact s.left_inv a
  right_inv p := by
    rcases p with ⟨d,e,c⟩
    dsimp
    rw [s.right_inv, t.right_inv]

/-- A fixed finite list of choices gives exactly the same number of
    preimages for every listed output. -/
def grid (bs : List B) (cs : List C) : List (B × C) :=
  match bs with
  | [] => []
  | b::bs => (cs.map fun c => (b,c)) ++ grid bs cs

theorem grid_length (bs : List B) (cs : List C) :
    (grid bs cs).length = bs.length * cs.length := by
  induction bs with
  | nil => simp [grid]
  | cons b bs ih =>
    simp only [grid, List.length_append, List.length_map, List.length_cons, ih, Nat.succ_mul]
    omega

theorem constant_map_count (cs : List C) (bad : B → Bool) (b : B) :
    ((cs.map fun c => (b,c)).filter (fun bc => bad bc.1)).length =
      if bad b then cs.length else 0 := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    cases h : bad b <;> simp_all

theorem grid_filtered_length (bs : List B) (cs : List C) (bad : B → Bool) :
    ((grid bs cs).filter (fun bc => bad bc.1)).length =
      (bs.filter bad).length * cs.length := by
  induction bs with
  | nil => simp [grid]
  | cons b bs ih =>
    simp only [grid, List.filter_append, List.length_append, constant_map_count, ih]
    cases h : bad b <;> simp [h, Nat.succ_mul, Nat.add_comm]

/-- The pullback count is exact in an enumeration indexed by the output and
    the choice coordinate. The bijection's inverse makes this an enumeration
    of the inputs whenever both coordinate lists enumerate without repetition. -/
theorem pullback_count (s : Split A B C) (bs : List B) (cs : List C)
    (bad : B → Bool) :
    (((grid bs cs).map s.decode).filter (fun a => bad (s.encode a).1)).length =
      (bs.filter bad).length * cs.length := by
  rw [← grid_filtered_length bs cs bad]
  induction grid bs cs with
  | nil => rfl
  | cons p ps ih =>
    simp only [List.map_cons, List.filter_cons, s.right_inv]
    cases bad p.1 <;> simp_all

/-- Exact degree balance: a forest with c components and a complementary
    induced subgraph of t edges in a cubic graph. The three edge-count
    hypotheses are explicit. -/
theorem degree_balance (n a j c t e cross : Nat)
    (hn : n = a + j) (hf : e + c = a)
    (ha : 3*a = 2*e + cross) (hj : 3*j = 2*t + cross) :
    4*j = n + 2*c + 2*t := by omega

/-- For the 2 mod 4 BWZ branch, exact optimal cardinality implies the
    partition has one tree and no complement edges. -/
theorem bwz_branch (m j c t k : Nat) (hm : m = 4*k+2)
    (hj : j = k+1) (hc : 1 ≤ c) (hb : 4*j = m+2*c+2*t) :
    c = 1 ∧ t = 0 := by omega

/-- r gadgets delete six vertices each. Adding their two endpoints to the
    independent side changes the cardinality by two and the internal edge
    count by one each. The displayed equality is the exact cubic constraint. -/
theorem multi_lift_balance (m n r j : Nat)
    (hn : n = m + 6*r) (hj : 4*j = m+2) :
    4*(j+2*r) = n+2+2*r := by omega

/-- Compatibility of the parity condition, with the half-size integer
    represented without truncated subtraction. -/
theorem multi_lift_parity (m n r k : Nat) (hm : m = 4*k+2) (hn : n = m+6*r) :
    n = 4*(k+r)+2*r+2 := by omega

/-- The local exposure denominator is positive under the stated size bound.
    Integer cross-multiplication of the failure bound's denominator: for
    n >= 18*r+1, 3*n-26*r-1 >= n. -/
theorem exposure_denom (n r : Nat) (h : 18*r+1 ≤ n) :
    n ≤ 3*n-26*r-1 := by omega

/-- Number of marked-stub exposures plus all thirteen edge exposures per
    gadget. The deliberately conservative aggregate numerator is bounded by
    610*r^2 for every positive r. -/
theorem exposure_numerator (r : Nat) (hr : 1 ≤ r) :
    (r+13*r)*(42*r) + 16*r ≤ 610*r*r := by
  have h : r ≤ r*r := by
    calc
      r = r*1 := by simp
      _ ≤ r*r := Nat.mul_le_mul_left r hr
  have h1 : r+13*r=14*r := by omega
  have h2 : (14*r)*(42*r)=588*(r*r) := by
    calc
      (14*r)*(42*r) = (14*42)*(r*r) := by ac_rfl
      _ = 588*(r*r) := rfl
  rw [h1, h2, Nat.mul_assoc 610 r r]
  omega

end MultiEdge30

#print axioms MultiEdge30.Split.thenSplit
#print axioms MultiEdge30.grid_length
#print axioms MultiEdge30.grid_filtered_length
#print axioms MultiEdge30.pullback_count
#print axioms MultiEdge30.degree_balance
#print axioms MultiEdge30.bwz_branch
#print axioms MultiEdge30.multi_lift_balance
#print axioms MultiEdge30.multi_lift_parity
#print axioms MultiEdge30.exposure_denom
#print axioms MultiEdge30.exposure_numerator
