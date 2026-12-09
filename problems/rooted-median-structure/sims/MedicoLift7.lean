import Std

/-! Exhaustive four-coordinate lift of a punctured cube.  Each of the seven
present projected corners has one of three nonempty fibres.  All computations
are finite, with no external SAT solver or unchecked witness. -/
namespace MedicoLift7

def vs : List Nat := List.range 16
def dirs : List Nat := [1,2,4,8]
def has (f x : Nat) : Bool := f.testBit x
def bitMask (b : Nat) : Nat :=
  if b == 1 then 43690 else if b == 2 then 52428 else if b == 4 then 61680 else 65280
def iso (f : Nat) : Bool :=
  vs.all fun x => !has f x ||
    let candidates := dirs.foldl (fun m b =>
      if has f (x ^^^ b) then
        m &&& (if x &&& b != 0 then bitMask b else 65535 ^^^ bitMask b)
      else m) 65535
    f &&& candidates == (1 <<< x)
def boundary (f b : Nat) : Nat := f &&& (f >>> b) &&& (65535 ^^^ bitMask b)
def am (f : Nat) : Bool := iso f && dirs.all (fun b => iso (boundary f b))
def noBad (f : Nat) : Bool :=
  dirs.all fun outside =>
    [0,outside].all fun base =>
      let face := if base == 0 then 65535 ^^^ bitMask outside else bitMask outside
      (0 :: dirs.filter (· != outside)).all fun m =>
        f &&& face != (face ^^^ (1 <<< (base ||| m)))

def lift (missing code : Nat) : Nat :=
  ((List.range 8).filter (· != missing)).zipIdx.foldl (fun s (x,i) =>
    let t := code / (3^i) % 3 + 1
    let lo := if t &&& 1 != 0 then 1 <<< x else 0
    let hi := if t &&& 2 != 0 then 1 <<< (x+8) else 0
    s ||| lo ||| hi) 0

def strongCheck (code : Nat) : Bool :=
  let f := lift 0 code
  !am f || !noBad f

def weakCheck (code : Nat) : Bool :=
  let f := lift 1 code
  !am f || !noBad f || f == 56816 || f == 62924

-- Split into fixed 81-case blocks; ordinary kernel reduction, not native_decide.
def block (p : Nat → Bool) (start : Nat) : Bool :=
  (List.range 81).all fun k => p (start+k)

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem strong0 : block strongCheck 0 = true := by decide
theorem strong1 : block strongCheck 81 = true := by decide
theorem strong2 : block strongCheck 162 = true := by decide
theorem strong3 : block strongCheck 243 = true := by decide
theorem strong4 : block strongCheck 324 = true := by decide
theorem strong5 : block strongCheck 405 = true := by decide
theorem strong6 : block strongCheck 486 = true := by decide
theorem strong7 : block strongCheck 567 = true := by decide
theorem strong8 : block strongCheck 648 = true := by decide
theorem strong9 : block strongCheck 729 = true := by decide
theorem strong10 : block strongCheck 810 = true := by decide
theorem strong11 : block strongCheck 891 = true := by decide
theorem strong12 : block strongCheck 972 = true := by decide
theorem strong13 : block strongCheck 1053 = true := by decide
theorem strong14 : block strongCheck 1134 = true := by decide
theorem strong15 : block strongCheck 1215 = true := by decide
theorem strong16 : block strongCheck 1296 = true := by decide
theorem strong17 : block strongCheck 1377 = true := by decide
theorem strong18 : block strongCheck 1458 = true := by decide
theorem strong19 : block strongCheck 1539 = true := by decide
theorem strong20 : block strongCheck 1620 = true := by decide
theorem strong21 : block strongCheck 1701 = true := by decide
theorem strong22 : block strongCheck 1782 = true := by decide
theorem strong23 : block strongCheck 1863 = true := by decide
theorem strong24 : block strongCheck 1944 = true := by decide
theorem strong25 : block strongCheck 2025 = true := by decide
theorem strong26 : block strongCheck 2106 = true := by decide

theorem strong_complete (code : Nat) (hc : code < 2187) : strongCheck code = true := by
  have hq : code / 81 < 27 := by omega
  have hk : code % 81 < 81 := by omega
  have hs : 81 * (code / 81) + code % 81 = code := Nat.div_add_mod code 81
  have hb : block strongCheck (81 * (code / 81)) = true := by
    have H : code / 81 = 0 ∨ code / 81 = 1 ∨ code / 81 = 2 ∨ code / 81 = 3 ∨ code / 81 = 4 ∨ code / 81 = 5 ∨ code / 81 = 6 ∨ code / 81 = 7 ∨ code / 81 = 8 ∨ code / 81 = 9 ∨ code / 81 = 10 ∨ code / 81 = 11 ∨ code / 81 = 12 ∨ code / 81 = 13 ∨ code / 81 = 14 ∨ code / 81 = 15 ∨ code / 81 = 16 ∨ code / 81 = 17 ∨ code / 81 = 18 ∨ code / 81 = 19 ∨ code / 81 = 20 ∨ code / 81 = 21 ∨ code / 81 = 22 ∨ code / 81 = 23 ∨ code / 81 = 24 ∨ code / 81 = 25 ∨ code / 81 = 26 := by omega
    rcases H with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7 | h8 | h9 | h10 | h11 | h12 | h13 | h14 | h15 | h16 | h17 | h18 | h19 | h20 | h21 | h22 | h23 | h24 | h25 | h26
    · rw [h0]; exact strong0
    · rw [h1]; exact strong1
    · rw [h2]; exact strong2
    · rw [h3]; exact strong3
    · rw [h4]; exact strong4
    · rw [h5]; exact strong5
    · rw [h6]; exact strong6
    · rw [h7]; exact strong7
    · rw [h8]; exact strong8
    · rw [h9]; exact strong9
    · rw [h10]; exact strong10
    · rw [h11]; exact strong11
    · rw [h12]; exact strong12
    · rw [h13]; exact strong13
    · rw [h14]; exact strong14
    · rw [h15]; exact strong15
    · rw [h16]; exact strong16
    · rw [h17]; exact strong17
    · rw [h18]; exact strong18
    · rw [h19]; exact strong19
    · rw [h20]; exact strong20
    · rw [h21]; exact strong21
    · rw [h22]; exact strong22
    · rw [h23]; exact strong23
    · rw [h24]; exact strong24
    · rw [h25]; exact strong25
    · rw [h26]; exact strong26
  have h := List.all_eq_true.mp hb (code % 81) (List.mem_range.mpr hk)
  change strongCheck (81 * (code / 81) + code % 81) = true at h
  rw [hs] at h
  exact h

#print axioms strong_complete

theorem weak0 : block weakCheck 0 = true := by decide
theorem weak1 : block weakCheck 81 = true := by decide
theorem weak2 : block weakCheck 162 = true := by decide
theorem weak3 : block weakCheck 243 = true := by decide
theorem weak4 : block weakCheck 324 = true := by decide
theorem weak5 : block weakCheck 405 = true := by decide
theorem weak6 : block weakCheck 486 = true := by decide
theorem weak7 : block weakCheck 567 = true := by decide
theorem weak8 : block weakCheck 648 = true := by decide
theorem weak9 : block weakCheck 729 = true := by decide
theorem weak10 : block weakCheck 810 = true := by decide
theorem weak11 : block weakCheck 891 = true := by decide
theorem weak12 : block weakCheck 972 = true := by decide
theorem weak13 : block weakCheck 1053 = true := by decide
theorem weak14 : block weakCheck 1134 = true := by decide
theorem weak15 : block weakCheck 1215 = true := by decide
theorem weak16 : block weakCheck 1296 = true := by decide
theorem weak17 : block weakCheck 1377 = true := by decide
theorem weak18 : block weakCheck 1458 = true := by decide
theorem weak19 : block weakCheck 1539 = true := by decide
theorem weak20 : block weakCheck 1620 = true := by decide
theorem weak21 : block weakCheck 1701 = true := by decide
theorem weak22 : block weakCheck 1782 = true := by decide
theorem weak23 : block weakCheck 1863 = true := by decide
theorem weak24 : block weakCheck 1944 = true := by decide
theorem weak25 : block weakCheck 2025 = true := by decide
theorem weak26 : block weakCheck 2106 = true := by decide

theorem weak_complete (code : Nat) (hc : code < 2187) : weakCheck code = true := by
  have hq : code / 81 < 27 := by omega
  have hk : code % 81 < 81 := by omega
  have hs : 81 * (code / 81) + code % 81 = code := Nat.div_add_mod code 81
  have hb : block weakCheck (81 * (code / 81)) = true := by
    have H : code / 81 = 0 ∨ code / 81 = 1 ∨ code / 81 = 2 ∨ code / 81 = 3 ∨ code / 81 = 4 ∨ code / 81 = 5 ∨ code / 81 = 6 ∨ code / 81 = 7 ∨ code / 81 = 8 ∨ code / 81 = 9 ∨ code / 81 = 10 ∨ code / 81 = 11 ∨ code / 81 = 12 ∨ code / 81 = 13 ∨ code / 81 = 14 ∨ code / 81 = 15 ∨ code / 81 = 16 ∨ code / 81 = 17 ∨ code / 81 = 18 ∨ code / 81 = 19 ∨ code / 81 = 20 ∨ code / 81 = 21 ∨ code / 81 = 22 ∨ code / 81 = 23 ∨ code / 81 = 24 ∨ code / 81 = 25 ∨ code / 81 = 26 := by omega
    rcases H with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7 | h8 | h9 | h10 | h11 | h12 | h13 | h14 | h15 | h16 | h17 | h18 | h19 | h20 | h21 | h22 | h23 | h24 | h25 | h26
    · rw [h0]; exact weak0
    · rw [h1]; exact weak1
    · rw [h2]; exact weak2
    · rw [h3]; exact weak3
    · rw [h4]; exact weak4
    · rw [h5]; exact weak5
    · rw [h6]; exact weak6
    · rw [h7]; exact weak7
    · rw [h8]; exact weak8
    · rw [h9]; exact weak9
    · rw [h10]; exact weak10
    · rw [h11]; exact weak11
    · rw [h12]; exact weak12
    · rw [h13]; exact weak13
    · rw [h14]; exact weak14
    · rw [h15]; exact weak15
    · rw [h16]; exact weak16
    · rw [h17]; exact weak17
    · rw [h18]; exact weak18
    · rw [h19]; exact weak19
    · rw [h20]; exact weak20
    · rw [h21]; exact weak21
    · rw [h22]; exact weak22
    · rw [h23]; exact weak23
    · rw [h24]; exact weak24
    · rw [h25]; exact weak25
    · rw [h26]; exact weak26
  have h := List.all_eq_true.mp hb (code % 81) (List.mem_range.mpr hk)
  change weakCheck (81 * (code / 81) + code % 81) = true at h
  rw [hs] at h
  exact h

#print axioms weak_complete

end MedicoLift7
