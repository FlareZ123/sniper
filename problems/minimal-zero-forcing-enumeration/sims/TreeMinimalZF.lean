import Lean
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Triple := Nat × Nat × Nat
abbrev State := Triple × List Triple

def leT (a b : Triple) : Bool :=
  a.1 <= b.1 && a.2.1 <= b.2.1 && a.2.2 <= b.2.2

def reduce (xs : List Triple) : List Triple :=
  xs.filter fun d => !(xs.any fun e => e != d && leT e d)

def gop (a b : Triple) : Triple :=
  (min a.1 b.1, max a.2.1 b.2.1, min 2 (a.2.2 + b.2.2))

def phi (a : Triple) : Triple :=
  (max a.1 a.2.2, a.2.1, a.1)

def fout (g : Triple) (x : Bool) : Triple :=
  (if x then 0 else g.1, max g.2.1 (if g.2.2 == 2 then 1 else 0),
    if g.2.2 >= 1 then 1 else 0)

def liftS (s : State) : State :=
  (phi s.1, reduce (s.2.map phi))

def joinG (s t : State) : State :=
  (gop s.1 t.1,
   reduce ((s.2.map fun a => gop a t.1) ++ (t.2.map fun a => gop s.1 a)))

def rootS (s : State) (x : Bool) : State :=
  (fout s.1 x, reduce ((s.2.map fun a => fout a x) ++
    (if x then [fout s.1 false] else [])))

def accepted (s : State) : Bool :=
  s.1.1 == 0 && s.1.2.1 == 0 && s.2.all (fun a => a.1 != 0 || a.2.1 != 0)

def sameS (s t : State) : Bool :=
  s.1 == t.1 && s.2.all (fun a => t.2.contains a) &&
    t.2.all (fun a => s.2.contains a)

def cls (cert : List (State × Nat)) (s : State) : Nat :=
  match cert.find? (fun p => sameS p.1 s) with
  | none => 99
  | some p => p.2
def sCert : List (State × Nat) := [
  (((0, 0, 0), [(0, 0, 0)]), 0),
  (((0, 0, 0), [(0, 0, 1)]), 1),
  (((0, 0, 0), [(0, 0, 1), (0, 1, 0)]), 1),
  (((0, 0, 0), [(0, 0, 1), (0, 1, 0), (1, 0, 0)]), 1),
  (((0, 0, 0), [(0, 0, 1), (1, 0, 0)]), 1),
  (((0, 0, 0), [(0, 0, 1), (1, 1, 0)]), 1),
  (((0, 0, 0), [(0, 1, 0), (1, 0, 0)]), 2),
  (((0, 0, 0), [(0, 1, 0), (1, 0, 1)]), 2),
  (((0, 0, 0), [(0, 1, 1), (1, 0, 0)]), 2),
  (((0, 0, 0), [(0, 1, 1), (1, 0, 1)]), 2),
  (((0, 0, 0), [(0, 1, 1), (1, 0, 1), (1, 1, 0)]), 2),
  (((0, 0, 0), [(1, 0, 0)]), 2),
  (((0, 0, 0), [(1, 0, 1)]), 2),
  (((0, 0, 0), [(1, 0, 1), (1, 1, 0)]), 2),
  (((0, 0, 1), [(0, 0, 1)]), 0),
  (((0, 0, 1), [(0, 1, 1)]), 3),
  (((0, 0, 1), [(0, 1, 1), (1, 0, 1)]), 4),
  (((0, 0, 1), [(1, 0, 1)]), 4),
  (((0, 0, 1), [(1, 1, 1)]), 3),
  (((0, 1, 0), [(0, 1, 0)]), 0),
  (((0, 1, 0), [(0, 1, 1)]), 0),
  (((0, 1, 0), [(0, 1, 1), (1, 1, 0)]), 0),
  (((0, 1, 0), [(1, 1, 0)]), 0),
  (((0, 1, 0), [(1, 1, 1)]), 0),
  (((0, 1, 1), [(0, 1, 1)]), 0),
  (((0, 1, 1), [(1, 1, 1)]), 0),
  (((1, 0, 0), []), 5),
  (((1, 0, 0), [(1, 0, 0)]), 0),
  (((1, 0, 0), [(1, 0, 1)]), 0),
  (((1, 0, 0), [(1, 0, 1), (1, 1, 0)]), 0),
  (((1, 0, 0), [(1, 1, 0)]), 5),
  (((1, 0, 0), [(1, 1, 1)]), 5),
  (((1, 0, 1), []), 5),
  (((1, 0, 1), [(1, 0, 1)]), 0),
  (((1, 0, 1), [(1, 1, 1)]), 5),
  (((1, 1, 0), [(1, 1, 0)]), 0),
  (((1, 1, 0), [(1, 1, 1)]), 0),
  (((1, 1, 1), []), 0),
  (((1, 1, 1), [(1, 1, 1)]), 0)
]
def gCert : List (State × Nat) := [
  (((0, 0, 0), [(0, 0, 0)]), 0),
  (((0, 0, 0), [(0, 0, 1)]), 1),
  (((0, 0, 0), [(0, 0, 1), (0, 1, 0)]), 1),
  (((0, 0, 0), [(0, 0, 1), (0, 1, 0), (1, 0, 0)]), 2),
  (((0, 0, 0), [(0, 0, 1), (1, 0, 0)]), 2),
  (((0, 0, 0), [(0, 0, 1), (1, 1, 0)]), 1),
  (((0, 0, 0), [(0, 1, 0), (1, 0, 0)]), 3),
  (((0, 0, 0), [(0, 1, 0), (1, 0, 1)]), 4),
  (((0, 0, 0), [(0, 1, 1), (1, 0, 0)]), 3),
  (((0, 0, 0), [(0, 1, 1), (1, 0, 1)]), 4),
  (((0, 0, 0), [(0, 1, 1), (1, 0, 1), (1, 1, 0)]), 4),
  (((0, 0, 0), [(1, 0, 0)]), 3),
  (((0, 0, 0), [(1, 0, 1)]), 4),
  (((0, 0, 0), [(1, 0, 1), (1, 1, 0)]), 4),
  (((0, 0, 1), [(0, 0, 1)]), 0),
  (((0, 0, 1), [(0, 0, 2)]), 5),
  (((0, 0, 1), [(0, 0, 2), (0, 1, 1)]), 5),
  (((0, 0, 1), [(0, 0, 2), (0, 1, 1), (1, 0, 1)]), 6),
  (((0, 0, 1), [(0, 0, 2), (1, 0, 1)]), 6),
  (((0, 0, 1), [(0, 0, 2), (1, 1, 1)]), 5),
  (((0, 0, 1), [(0, 1, 1), (1, 0, 1)]), 6),
  (((0, 0, 1), [(0, 1, 1), (1, 0, 2)]), 5),
  (((0, 0, 1), [(0, 1, 2), (1, 0, 1)]), 6),
  (((0, 0, 1), [(0, 1, 2), (1, 0, 2)]), 5),
  (((0, 0, 1), [(0, 1, 2), (1, 0, 2), (1, 1, 1)]), 5),
  (((0, 0, 1), [(1, 0, 1)]), 6),
  (((0, 0, 1), [(1, 0, 2)]), 5),
  (((0, 0, 1), [(1, 0, 2), (1, 1, 1)]), 5),
  (((0, 0, 2), [(0, 0, 2)]), 0),
  (((0, 0, 2), [(0, 1, 2), (1, 0, 2)]), 0),
  (((0, 0, 2), [(1, 0, 2)]), 0),
  (((0, 1, 0), [(0, 1, 0)]), 0),
  (((0, 1, 0), [(0, 1, 1)]), 0),
  (((0, 1, 0), [(0, 1, 1), (1, 1, 0)]), 0),
  (((0, 1, 0), [(1, 1, 0)]), 0),
  (((0, 1, 0), [(1, 1, 1)]), 0),
  (((0, 1, 1), [(0, 1, 1)]), 0),
  (((0, 1, 1), [(0, 1, 2)]), 0),
  (((0, 1, 1), [(0, 1, 2), (1, 1, 1)]), 0),
  (((0, 1, 1), [(1, 1, 1)]), 0),
  (((0, 1, 1), [(1, 1, 2)]), 0),
  (((0, 1, 2), [(0, 1, 2)]), 0),
  (((0, 1, 2), [(1, 1, 2)]), 0),
  (((1, 0, 0), []), 7),
  (((1, 0, 0), [(1, 0, 0)]), 0),
  (((1, 0, 0), [(1, 0, 1)]), 8),
  (((1, 0, 0), [(1, 0, 1), (1, 1, 0)]), 8),
  (((1, 0, 0), [(1, 1, 0)]), 7),
  (((1, 0, 0), [(1, 1, 1)]), 7),
  (((1, 0, 1), []), 9),
  (((1, 0, 1), [(1, 0, 1)]), 0),
  (((1, 0, 1), [(1, 0, 2)]), 9),
  (((1, 0, 1), [(1, 0, 2), (1, 1, 1)]), 9),
  (((1, 0, 1), [(1, 1, 1)]), 9),
  (((1, 0, 1), [(1, 1, 2)]), 9),
  (((1, 0, 2), []), 0),
  (((1, 0, 2), [(1, 0, 2)]), 0),
  (((1, 0, 2), [(1, 1, 2)]), 0),
  (((1, 1, 0), [(1, 1, 0)]), 0),
  (((1, 1, 0), [(1, 1, 1)]), 0),
  (((1, 1, 1), []), 0),
  (((1, 1, 1), [(1, 1, 1)]), 0),
  (((1, 1, 1), [(1, 1, 2)]), 0),
  (((1, 1, 2), []), 0),
  (((1, 1, 2), [(1, 1, 2)]), 0)
]
def liftTable : List Nat := [0, 3, 4, 7, 8, 9]
def joinTable : List (List Nat) := [[0, 0, 0, 0, 0, 0, 0, 0, 0, 0], [0, 1, 0, 0, 1, 5, 0, 1, 1, 5], [0, 0, 0, 0, 0, 0, 0, 2, 2, 6], [0, 0, 0, 0, 0, 0, 0, 3, 2, 6], [0, 1, 0, 0, 1, 5, 0, 4, 1, 5], [0, 5, 0, 0, 5, 0, 0, 5, 5, 0], [0, 0, 0, 0, 0, 0, 0, 6, 6, 0], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9], [0, 1, 2, 2, 1, 5, 6, 8, 8, 9], [0, 5, 6, 6, 5, 0, 0, 9, 9, 0]]
def rootTable : List (List Nat) := [[0, 0], [1, 0], [1, 0], [2, 0], [2, 0], [3, 0], [4, 0], [5, 2], [0, 1], [5, 4]]

def liftC (i : Nat) : Nat := liftTable[i]!
def joinC (i j : Nat) : Nat := joinTable[i]![j]!
def rootC (i : Nat) (x : Bool) : Nat := rootTable[i]![if x then 1 else 0]!
def acceptC (i : Nat) : Bool := i == 2 || i == 3 || i == 4


def checkS (p : State × Nat) : Bool :=
  let (s,i) := p
  cls sCert s == i && i < 6 && accepted s == acceptC i &&
    cls gCert (liftS s) == liftC i

def checkG (p : State × Nat) : Bool :=
  let (g,i) := p
  cls gCert g == i && i < 10 &&
    cls sCert (rootS g false) == rootC i false &&
    cls sCert (rootS g true) == rootC i true &&
    sCert.all (fun (s,j) =>
      cls gCert (joinG g (liftS s)) == joinC i (liftC j))

theorem identity_checked : cls gCert ((1,0,0), []) = 7 := by decide
theorem roots_checked : sCert.all checkS = true := by decide
theorem aggregate_00 : checkG (gCert[0]!) = true := by decide
theorem aggregate_01 : checkG (gCert[1]!) = true := by decide
theorem aggregate_02 : checkG (gCert[2]!) = true := by decide
theorem aggregate_03 : checkG (gCert[3]!) = true := by decide
theorem aggregate_04 : checkG (gCert[4]!) = true := by decide
theorem aggregate_05 : checkG (gCert[5]!) = true := by decide
theorem aggregate_06 : checkG (gCert[6]!) = true := by decide
theorem aggregate_07 : checkG (gCert[7]!) = true := by decide
theorem aggregate_08 : checkG (gCert[8]!) = true := by decide
theorem aggregate_09 : checkG (gCert[9]!) = true := by decide
theorem aggregate_10 : checkG (gCert[10]!) = true := by decide
theorem aggregate_11 : checkG (gCert[11]!) = true := by decide
theorem aggregate_12 : checkG (gCert[12]!) = true := by decide
theorem aggregate_13 : checkG (gCert[13]!) = true := by decide
theorem aggregate_14 : checkG (gCert[14]!) = true := by decide
theorem aggregate_15 : checkG (gCert[15]!) = true := by decide
theorem aggregate_16 : checkG (gCert[16]!) = true := by decide
theorem aggregate_17 : checkG (gCert[17]!) = true := by decide
theorem aggregate_18 : checkG (gCert[18]!) = true := by decide
theorem aggregate_19 : checkG (gCert[19]!) = true := by decide
theorem aggregate_20 : checkG (gCert[20]!) = true := by decide
theorem aggregate_21 : checkG (gCert[21]!) = true := by decide
theorem aggregate_22 : checkG (gCert[22]!) = true := by decide
theorem aggregate_23 : checkG (gCert[23]!) = true := by decide
theorem aggregate_24 : checkG (gCert[24]!) = true := by decide
theorem aggregate_25 : checkG (gCert[25]!) = true := by decide
theorem aggregate_26 : checkG (gCert[26]!) = true := by decide
theorem aggregate_27 : checkG (gCert[27]!) = true := by decide
theorem aggregate_28 : checkG (gCert[28]!) = true := by decide
theorem aggregate_29 : checkG (gCert[29]!) = true := by decide
theorem aggregate_30 : checkG (gCert[30]!) = true := by decide
theorem aggregate_31 : checkG (gCert[31]!) = true := by decide
theorem aggregate_32 : checkG (gCert[32]!) = true := by decide
theorem aggregate_33 : checkG (gCert[33]!) = true := by decide
theorem aggregate_34 : checkG (gCert[34]!) = true := by decide
theorem aggregate_35 : checkG (gCert[35]!) = true := by decide
theorem aggregate_36 : checkG (gCert[36]!) = true := by decide
theorem aggregate_37 : checkG (gCert[37]!) = true := by decide
theorem aggregate_38 : checkG (gCert[38]!) = true := by decide
theorem aggregate_39 : checkG (gCert[39]!) = true := by decide
theorem aggregate_40 : checkG (gCert[40]!) = true := by decide
theorem aggregate_41 : checkG (gCert[41]!) = true := by decide
theorem aggregate_42 : checkG (gCert[42]!) = true := by decide
theorem aggregate_43 : checkG (gCert[43]!) = true := by decide
theorem aggregate_44 : checkG (gCert[44]!) = true := by decide
theorem aggregate_45 : checkG (gCert[45]!) = true := by decide
theorem aggregate_46 : checkG (gCert[46]!) = true := by decide
theorem aggregate_47 : checkG (gCert[47]!) = true := by decide
theorem aggregate_48 : checkG (gCert[48]!) = true := by decide
theorem aggregate_49 : checkG (gCert[49]!) = true := by decide
theorem aggregate_50 : checkG (gCert[50]!) = true := by decide
theorem aggregate_51 : checkG (gCert[51]!) = true := by decide
theorem aggregate_52 : checkG (gCert[52]!) = true := by decide
theorem aggregate_53 : checkG (gCert[53]!) = true := by decide
theorem aggregate_54 : checkG (gCert[54]!) = true := by decide
theorem aggregate_55 : checkG (gCert[55]!) = true := by decide
theorem aggregate_56 : checkG (gCert[56]!) = true := by decide
theorem aggregate_57 : checkG (gCert[57]!) = true := by decide
theorem aggregate_58 : checkG (gCert[58]!) = true := by decide
theorem aggregate_59 : checkG (gCert[59]!) = true := by decide
theorem aggregate_60 : checkG (gCert[60]!) = true := by decide
theorem aggregate_61 : checkG (gCert[61]!) = true := by decide
theorem aggregate_62 : checkG (gCert[62]!) = true := by decide
theorem aggregate_63 : checkG (gCert[63]!) = true := by decide
theorem aggregate_64 : checkG (gCert[64]!) = true := by decide
#print axioms roots_checked
#print axioms aggregate_00
#print axioms aggregate_64
