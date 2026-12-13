import Std
abbrev F5 := Fin 5
abbrev V2 := F5 × F5
def f5 (n : Nat) : F5 := ⟨n % 5, Nat.mod_lt _ (by decide)⟩
def add5 (a b : F5) : F5 := f5 (a.val + b.val)
def mul5 (a b : F5) : F5 := f5 (a.val * b.val)
def addV (a b : V2) : V2 := (add5 a.1 b.1, add5 a.2 b.2)
def zeroV : V2 := (f5 0, f5 0)
def term5 (code i : Nat) : V2 :=
  let c := f5 (code / 4^i % 4 + 1)
  (c, mul5 c (f5 i))
def sumMask5 (code mask : Nat) : V2 :=
  (List.range 5).foldl (fun s i =>
    if Nat.testBit mask i then addV s (term5 code i) else s) zeroV
def zsf5 (code : Nat) : Bool :=
  (List.range 32).all (fun mask =>
    mask == 0 || sumMask5 code mask != zeroV)
def hasLineValues5 (code : Nat) : Bool :=
  (List.range 5).all (fun t => t == 0 ||
    (List.range 32).any (fun mask =>
      mask != 0 && sumMask5 code mask == (f5 0, f5 t)))
theorem rep_256 : zsf5 256 = true ∧ hasLineValues5 256 = true := by decide
theorem rep_768 : zsf5 768 = true ∧ hasLineValues5 768 = true := by decide
theorem rep_832 : zsf5 832 = true ∧ hasLineValues5 832 = true := by decide
theorem rep_720 : zsf5 720 = true ∧ hasLineValues5 720 = true := by decide
theorem rep_976 : zsf5 976 = true ∧ hasLineValues5 976 = true := by decide
theorem rep_864 : zsf5 864 = true ∧ hasLineValues5 864 = true := by decide
def term6 (code i : Nat) : V2 :=
  let c := f5 (code / 4^i % 4 + 1)
  if i = 5 then (f5 0, c) else (c, mul5 c (f5 i))
def sumMask6 (code mask : Nat) : V2 :=
  (List.range 6).foldl (fun s i =>
    if Nat.testBit mask i then addV s (term6 code i) else s) zeroV
theorem six_rep_0 : sumMask6 0 31 = zeroV := by decide
theorem six_rep_256 : sumMask6 256 62 = zeroV := by decide
theorem six_rep_512 : sumMask6 512 22 = zeroV := by decide
theorem six_rep_768 : sumMask6 768 56 = zeroV := by decide
theorem six_rep_320 : sumMask6 320 26 = zeroV := by decide
theorem six_rep_1344 : sumMask6 1344 26 = zeroV := by decide
theorem six_rep_1600 : sumMask6 1600 22 = zeroV := by decide
theorem six_rep_2624 : sumMask6 2624 22 = zeroV := by decide
theorem six_rep_640 : sumMask6 640 11 = zeroV := by decide
theorem six_rep_1920 : sumMask6 1920 11 = zeroV := by decide
