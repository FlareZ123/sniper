import Std
open Lean.Grind
namespace YuS4AllFields79
set_option linter.unusedSimpArgs false
set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Term := Nat × Bool
abbrev Row := List Term
abbrev System := List Row

def negTerm (t : Term) : Term := (t.1, !t.2)
def termValue {K : Type u} [CommRing K] (v : Nat → K) (t : Term) : K :=
  if t.2 then v t.1 else -v t.1

def eval {K : Type u} [CommRing K] (v : Nat → K) : Row → K
  | [] => 0
  | t::ts => termValue v t + eval v ts

theorem termValue_neg {K : Type u} [CommRing K] (v : Nat → K) (t : Term) :
    termValue v (negTerm t) = -termValue v t := by
  rcases t with ⟨i,b⟩
  cases b <;> simp [termValue,negTerm] <;> grind

def insertTerm (t : Term) : Row → Row
  | [] => [t]
  | s::ss => if s = negTerm t then ss else s::insertTerm t ss

theorem eval_insert {K : Type u} [CommRing K] (v : Nat → K) (t : Term) (r : Row) :
    eval v (insertTerm t r) = termValue v t + eval v r := by
  induction r with
  | nil => rfl
  | cons s ss ih =>
    by_cases h : s = negTerm t
    · rw [h]; simp only [insertTerm, ite_eq_left rfl,eval,termValue_neg]; grind
    · simp only [insertTerm,ite_eq_right h,eval,ih]; grind

def merge (a : Row) : Row → Row
  | [] => a
  | t::ts => insertTerm t (merge a ts)

theorem eval_merge {K : Type u} [CommRing K] (v : Nat → K) (a b : Row) :
    eval v (merge a b) = eval v a + eval v b := by
  induction b with
  | nil => simp [merge,eval,Semiring.add_zero]
  | cons t ts ih => simp only [merge,eval_insert,ih,eval]; grind

theorem eval_neg {K : Type u} [CommRing K] (v : Nat → K) (r : Row) :
    eval v (r.map negTerm) = -eval v r := by
  induction r with
  | nil => simp [eval]; grind
  | cons t ts ih => simp only [List.map_cons,eval,termValue_neg,ih]; grind

structure Op where
  target : Nat
  source : Nat
  subtract : Bool
  deriving DecidableEq, Repr

def getRow (s : System) (i : Nat) : Row := s[i]?.getD []
def step (s : System) (o : Op) : System :=
  s.set o.target (merge (getRow s o.target) (if o.subtract then (getRow s o.source).map negTerm else getRow s o.source))
def run (s : System) (ops : List Op) : System := ops.foldl step s

def AllZero {K : Type u} [CommRing K] (v : Nat → K) (s : System) : Prop :=
  ∀ i, eval v (getRow s i) = 0

theorem step_sound {K : Type u} [CommRing K] (v : Nat → K) (s : System) (o : Op)
    (h : AllZero v s) : AllZero v (step s o) := by
  intro i
  unfold getRow step
  rw [List.getElem?_set]
  by_cases hi : o.target = i
  · subst i
    rw [ite_eq_left rfl]
    by_cases hb : o.target < s.length
    · rw [ite_eq_left hb]
      change eval v (merge (getRow s o.target) (if o.subtract then (getRow s o.source).map negTerm else getRow s o.source)) = 0
      rw [eval_merge, h o.target]
      cases ho : o.subtract <;> simp [ho,eval_neg,h o.source] <;> grind
    · rw [ite_eq_right hb]
      rfl
  · rw [ite_eq_right hi]
    exact h i

theorem run_sound {K : Type u} [CommRing K] (v : Nat → K) (s : System) (ops : List Op)
    (h : AllZero v s) : AllZero v (run s ops) := by
  induction ops generalizing s with
  | nil => exact h
  | cons o os ih => exact ih (step s o) (step_sound v s o h)

theorem allZero_mem {K : Type u} [CommRing K] (v : Nat → K) (s : System)
    (h : AllZero v s) (r : Row) (hr : r ∈ s) : eval v r = 0 := by
  obtain ⟨i,hi⟩ := List.mem_iff_getElem?.mp hr
  simpa [getRow,hi] using h i

theorem allZero_of_mem {K : Type u} [CommRing K] (v : Nat → K) (s : System)
    (h : ∀ r ∈ s, eval v r = 0) : AllZero v s := by
  intro i
  unfold getRow
  cases hi : s[i]? with
  | none => simp [eval]
  | some r => exact h r (List.mem_iff_getElem?.mpr ⟨i,hi⟩)

/-- The actual n=3 squarefree monomial support. Bits 0,...,11 index variables. -/
def support : List Nat := [126, 243, 359, 371, 455, 473, 603, 742, 918, 945, 1254, 1357, 1370, 1433, 1716, 1930, 2362, 2589, 2659, 2709, 2732, 2830, 2835, 3099, 3117, 3149, 3155, 3298, 3425, 3524, 3610, 3905]

def masks : List Nat := [7, 11, 13, 14, 19, 21, 22, 25, 26, 28, 35, 37, 38, 41, 42, 44, 49, 50, 52, 56, 67, 69, 70, 73, 74, 76, 81, 82, 84, 88, 97, 98, 100, 104, 112, 131, 133, 134, 137, 138, 140, 145, 146, 148, 152, 161, 162, 164, 168, 176, 193, 194, 196, 200, 208, 224, 259, 261, 262, 265, 266, 268, 273, 274, 276, 280, 289, 290, 292, 296, 304, 321, 322, 324, 328, 336, 352, 385, 386, 388, 392, 400, 416, 448, 515, 517, 518, 521, 522, 524, 529, 530, 532, 536, 545, 546, 548, 552, 560, 577, 578, 580, 584, 592, 608, 641, 642, 644, 648, 656, 672, 704, 769, 770, 772, 776, 784, 800, 832, 896, 1027, 1029, 1030, 1033, 1034, 1036, 1041, 1042, 1044, 1048, 1057, 1058, 1060, 1064, 1072, 1089, 1090, 1092, 1096, 1104, 1120, 1153, 1154, 1156, 1160, 1168, 1184, 1216, 1281, 1282, 1284, 1288, 1296, 1312, 1344, 1408, 1537, 1538, 1540, 1544, 1552, 1568, 1600, 1664, 1792, 2051, 2053, 2054, 2057, 2058, 2060, 2065, 2066, 2068, 2072, 2081, 2082, 2084, 2088, 2096, 2113, 2114, 2116, 2120, 2128, 2144, 2177, 2178, 2180, 2184, 2192, 2208, 2240, 2305, 2306, 2308, 2312, 2320, 2336, 2368, 2432, 2561, 2562, 2564, 2568, 2576, 2592, 2624, 2688, 2816, 3073, 3074, 3076, 3080, 3088, 3104, 3136, 3200, 3328, 3584]

def degree12 (m : Nat) : Nat := ((List.range 12).filter (Nat.testBit m)).length

theorem support_homogeneous : support.all (fun m => m < 4096 && degree12 m == 6) = true := by decide

theorem support_distinct : support.Nodup := by decide

theorem monomial_annihilator : support.all (fun m => Nat.land m 7 != 0) = true := by decide

theorem masks_complete : masks = (List.range 4096).filter (fun m => degree12 m == 3) := by decide

theorem masks_distinct : masks.Nodup := by decide

theorem masks_length : masks.length = 220 := by decide

/-- The coefficient of f at the disjoint union of two degree-three masks,
    i.e. the ordinary perfect-pairing matrix for multiplication by Df. -/
def pairEntry (i j : Nat) : Bool := Nat.land i j == 0 && support.contains (Nat.lor i j)
def pairRow (i : Nat) : Row := support.filterMap (fun s => if Nat.land i s == i then some (Nat.xor s i,true) else none)
def initial : System := masks.map pairRow

def ops : List Op := [
  ⟨197,28,true⟩, ⟨119,33,true⟩, ⟨180,39,true⟩, ⟨20,40,true⟩, ⟨214,103,true⟩, ⟨142,167,true⟩, ⟨174,184,true⟩, ⟨174,190,true⟩,
  ⟨23,13,true⟩, ⟨83,13,true⟩, ⟨32,64,true⟩, ⟨151,64,true⟩, ⟨90,97,true⟩, ⟨154,97,true⟩, ⟨130,156,true⟩, ⟨143,156,true⟩,
  ⟨20,158,true⟩, ⟨112,158,true⟩, ⟨113,161,true⟩, ⟨201,161,true⟩, ⟨91,162,true⟩, ⟨140,162,true⟩, ⟨74,183,true⟩, ⟨178,183,true⟩,
  ⟨37,187,true⟩, ⟨193,187,true⟩, ⟨51,189,true⟩, ⟨145,189,true⟩, ⟨54,145,true⟩, ⟨137,145,true⟩, ⟨29,197,true⟩, ⟨185,197,true⟩,
  ⟨7,48,true⟩, ⟨41,48,true⟩, ⟨60,48,true⟩, ⟨73,54,true⟩, ⟨75,54,true⟩, ⟨207,54,true⟩, ⟨26,101,true⟩, ⟨137,101,true⟩,
  ⟨216,101,true⟩, ⟨29,111,true⟩, ⟨71,111,true⟩, ⟨147,111,true⟩, ⟨4,122,true⟩, ⟨86,122,true⟩, ⟨211,122,true⟩, ⟨22,128,true⟩,
  ⟨62,128,true⟩, ⟨170,128,true⟩, ⟨93,133,true⟩, ⟨109,133,true⟩, ⟨138,133,true⟩, ⟨50,141,true⟩, ⟨136,141,true⟩, ⟨176,141,true⟩,
  ⟨139,179,true⟩, ⟨163,179,true⟩, ⟨203,179,true⟩, ⟨24,163,true⟩, ⟨104,139,true⟩, ⟨116,139,true⟩, ⟨129,139,true⟩, ⟨71,104,true⟩,
  ⟨116,104,true⟩, ⟨140,104,true⟩, ⟨27,116,true⟩, ⟨78,186,true⟩, ⟨146,186,true⟩, ⟨168,186,true⟩, ⟨46,200,true⟩, ⟨59,200,true⟩,
  ⟨168,200,true⟩, ⟨25,207,true⟩, ⟨44,207,true⟩, ⟨185,207,true⟩, ⟨32,185,true⟩, ⟨115,185,true⟩, ⟨31,53,true⟩, ⟨110,53,true⟩,
  ⟨144,53,true⟩, ⟨202,53,true⟩, ⟨43,144,true⟩, ⟨170,144,true⟩, ⟨171,144,true⟩, ⟨112,69,true⟩, ⟨123,69,true⟩, ⟨135,69,true⟩,
  ⟨159,69,true⟩, ⟨21,159,true⟩, ⟨92,159,true⟩, ⟨24,82,true⟩, ⟨170,82,true⟩, ⟨188,82,true⟩, ⟨194,82,true⟩, ⟨38,24,true⟩,
  ⟨10,38,true⟩, ⟨124,38,true⟩, ⟨31,117,true⟩, ⟨74,117,true⟩, ⟨151,117,true⟩, ⟨203,117,true⟩, ⟨168,74,true⟩, ⟨180,74,true⟩,
  ⟨204,74,true⟩, ⟨51,168,true⟩, ⟨109,168,true⟩, ⟨90,130,true⟩, ⟨110,130,true⟩, ⟨113,130,true⟩, ⟨135,130,true⟩, ⟨31,134,true⟩,
  ⟨63,134,true⟩, ⟨171,134,true⟩, ⟨178,134,true⟩, ⟨95,153,true⟩, ⟨125,153,true⟩, ⟨127,153,true⟩, ⟨164,153,true⟩, ⟨56,95,true⟩,
  ⟨131,95,true⟩, ⟨218,95,true⟩, ⟨150,131,true⟩, ⟨81,150,true⟩, ⟨91,150,true⟩, ⟨212,150,true⟩, ⟨30,178,true⟩, ⟨107,178,true⟩,
  ⟨138,178,true⟩, ⟨201,178,true⟩, ⟨31,138,true⟩, ⟨51,138,true⟩, ⟨55,102,true⟩, ⟨76,102,true⟩, ⟨209,102,true⟩, ⟨213,102,true⟩,
  ⟨216,102,true⟩, ⟨2,112,true⟩, ⟨4,112,true⟩, ⟨46,112,true⟩, ⟨66,112,true⟩, ⟨79,112,true⟩, ⟨8,118,true⟩, ⟨15,118,true⟩,
  ⟨25,118,true⟩, ⟨27,118,true⟩, ⟨76,118,true⟩, ⟨83,76,true⟩, ⟨50,25,true⟩, ⟨71,25,true⟩, ⟨196,25,true⟩, ⟨55,196,true⟩,
  ⟨81,196,true⟩, ⟨30,50,true⟩, ⟨109,50,true⟩, ⟨204,50,true⟩, ⟨22,109,true⟩, ⟨27,109,true⟩, ⟨216,109,true⟩, ⟨100,83,true⟩,
  ⟨155,83,true⟩, ⟨203,83,true⟩, ⟨211,83,true⟩, ⟨12,44,true⟩, ⟨17,44,true⟩, ⟨37,44,true⟩, ⟨125,44,true⟩, ⟨215,44,true⟩,
  ⟨219,44,true⟩, ⟨100,125,true⟩, ⟨154,125,true⟩, ⟨136,100,true⟩, ⟨160,100,true⟩, ⟨204,100,true⟩, ⟨208,204,true⟩, ⟨27,208,true⟩,
  ⟨210,208,true⟩, ⟨70,160,true⟩, ⟨114,160,true⟩, ⟨126,160,true⟩, ⟨30,114,true⟩, ⟨32,219,true⟩, ⟨99,219,true⟩, ⟨154,219,true⟩,
  ⟨198,219,true⟩, ⟨210,219,true⟩, ⟨34,32,true⟩, ⟨52,32,true⟩, ⟨205,32,true⟩, ⟨61,198,true⟩, ⟨170,198,true⟩, ⟨172,198,true⟩,
  ⟨209,198,true⟩, ⟨199,170,true⟩, ⟨34,209,true⟩, ⟨73,34,true⟩, ⟨30,61,true⟩, ⟨62,61,true⟩, ⟨129,61,true⟩, ⟨52,30,true⟩,
  ⟨99,30,true⟩, ⟨65,99,true⟩, ⟨147,99,true⟩, ⟨88,147,true⟩, ⟨49,68,true⟩, ⟨70,68,true⟩, ⟨79,68,true⟩, ⟨93,68,true⟩,
  ⟨206,68,true⟩, ⟨214,68,true⟩, ⟨173,70,true⟩, ⟨27,173,true⟩, ⟨21,27,true⟩, ⟨41,27,true⟩, ⟨106,27,true⟩, ⟨23,79,true⟩,
  ⟨193,79,true⟩, ⟨213,79,true⟩, ⟨7,93,true⟩, ⟨26,93,true⟩, ⟨55,93,true⟩, ⟨26,214,true⟩, ⟨155,214,true⟩, ⟨195,214,true⟩,
  ⟨123,155,true⟩, ⟨12,195,true⟩, ⟨176,195,true⟩, ⟨8,176,true⟩, ⟨218,176,true⟩, ⟨42,218,true⟩, ⟨58,218,true⟩, ⟨63,218,true⟩,
  ⟨202,218,true⟩, ⟨169,42,true⟩, ⟨21,11,true⟩, ⟨89,19,true⟩, ⟨108,29,true⟩, ⟨2,51,true⟩, ⟨31,73,true⟩, ⟨181,81,true⟩,
  ⟨123,94,true⟩, ⟨31,98,true⟩, ⟨123,108,true⟩, ⟨89,136,true⟩, ⟨77,89,false⟩, ⟨146,89,false⟩, ⟨123,146,false⟩, ⟨126,146,true⟩,
  ⟨26,126,true⟩, ⟨157,126,true⟩, ⟨67,157,true⟩, ⟨21,26,true⟩, ⟨174,26,true⟩, ⟨80,174,true⟩, ⟨16,21,false⟩, ⟨36,21,false⟩,
  ⟨129,21,false⟩, ⟨2,36,true⟩, ⟨124,36,true⟩, ⟨22,129,true⟩, ⟨31,129,false⟩, ⟨123,129,true⟩, ⟨217,123,true⟩, ⟨9,217,true⟩,
  ⟨143,217,true⟩, ⟨201,217,true⟩, ⟨77,143,true⟩, ⟨31,9,true⟩, ⟨154,9,true⟩, ⟨205,154,true⟩, ⟨215,154,true⟩, ⟨16,215,true⟩,
  ⟨124,16,true⟩, ⟨201,2,true⟩, ⟨194,22,true⟩, ⟨201,31,true⟩, ⟨213,67,true⟩, ⟨149,77,true⟩, ⟨213,80,false⟩, ⟨177,149,true⟩,
  ⟨72,177,true⟩, ⟨171,191,true⟩, ⟨119,171,true⟩, ⟨205,171,true⟩, ⟨72,205,true⟩, ⟨72,119,true⟩, ⟨201,119,true⟩, ⟨72,201,false⟩,
  ⟨181,201,false⟩, ⟨213,72,true⟩, ⟨181,213,true⟩, ⟨194,181,false⟩, ⟨191,194,true⟩, ⟨92,181,true⟩, ⟨22,181,true⟩, ⟨169,213,true⟩,
  ⟨80,213,true⟩, ⟨172,201,true⟩, ⟨182,201,true⟩, ⟨73,201,true⟩, ⟨81,201,true⟩, ⟨31,201,false⟩, ⟨177,201,true⟩, ⟨51,119,true⟩,
  ⟨2,119,false⟩, ⟨75,171,true⟩, ⟨65,191,true⟩, ⟨47,191,true⟩, ⟨202,177,true⟩, ⟨165,177,true⟩, ⟨77,177,true⟩, ⟨149,177,false⟩,
  ⟨46,80,true⟩, ⟨211,80,true⟩, ⟨88,80,true⟩, ⟨67,80,true⟩, ⟨12,77,true⟩, ⟨84,77,true⟩, ⟨78,67,true⟩, ⟨151,67,true⟩,
  ⟨188,2,true⟩, ⟨175,2,true⟩, ⟨8,2,true⟩, ⟨113,124,true⟩, ⟨107,124,true⟩, ⟨136,124,true⟩, ⟨6,16,true⟩, ⟨96,215,true⟩,
  ⟨132,215,true⟩, ⟨57,215,true⟩, ⟨216,154,true⟩, ⟨43,9,true⟩, ⟨63,9,true⟩, ⟨41,217,true⟩, ⟨62,217,true⟩, ⟨107,217,true⟩,
  ⟨57,217,true⟩, ⟨10,123,true⟩, ⟨35,123,true⟩, ⟨29,129,true⟩, ⟨98,129,true⟩, ⟨108,129,false⟩, ⟨56,36,true⟩, ⟨11,21,false⟩,
  ⟨85,157,true⟩, ⟨120,157,true⟩, ⟨94,146,true⟩, ⟨110,89,false⟩, ⟨66,89,false⟩, ⟨19,89,false⟩, ⟨199,98,true⟩, ⟨23,94,true⟩,
  ⟨86,94,true⟩, ⟨71,51,true⟩, ⟨90,19,true⟩, ⟨4,11,true⟩, ⟨91,11,true⟩, ⟨7,182,true⟩, ⟨88,182,true⟩, ⟨1,88,true⟩,
  ⟨20,88,true⟩, ⟨166,211,true⟩, ⟨20,211,true⟩, ⟨45,151,true⟩, ⟨210,151,true⟩, ⟨66,151,true⟩, ⟨15,151,true⟩, ⟨87,151,true⟩,
  ⟨105,87,true⟩, ⟨169,105,true⟩, ⟨20,105,true⟩, ⟨216,91,true⟩, ⟨20,91,true⟩, ⟨47,169,true⟩, ⟨5,15,true⟩, ⟨127,5,true⟩,
  ⟨58,5,true⟩, ⟨47,5,true⟩, ⟨175,47,true⟩, ⟨7,47,true⟩, ⟨132,66,true⟩, ⟨166,66,true⟩, ⟨58,66,true⟩, ⟨65,58,true⟩,
  ⟨17,58,true⟩, ⟨17,86,true⟩, ⟨148,17,true⟩, ⟨210,17,true⟩, ⟨212,7,true⟩, ⟨0,7,true⟩, ⟨4,0,true⟩, ⟨210,0,true⟩,
  ⟨49,216,true⟩, ⟨172,216,true⟩, ⟨172,78,true⟩, ⟨63,57,true⟩, ⟨166,57,true⟩, ⟨165,45,true⟩, ⟨37,45,true⟩, ⟨165,37,true⟩,
  ⟨60,165,true⟩, ⟨135,202,true⟩, ⟨56,35,true⟩, ⟨3,35,true⟩, ⟨4,3,true⟩, ⟨135,3,true⟩, ⟨8,135,true⟩, ⟨106,56,true⟩,
  ⟨142,56,true⟩, ⟨8,56,true⟩, ⟨71,8,true⟩, ⟨180,175,true⟩, ⟨71,175,true⟩, ⟨148,71,true⟩, ⟨84,142,true⟩, ⟨148,142,true⟩,
  ⟨10,148,true⟩, ⟨121,63,true⟩, ⟨107,63,true⟩, ⟨192,23,true⟩, ⟨52,192,true⟩, ⟨180,52,true⟩, ⟨137,132,true⟩, ⟨92,132,true⟩,
  ⟨127,132,true⟩, ⟨41,127,true⟩, ⟨121,127,true⟩, ⟨59,10,true⟩, ⟨96,59,true⟩, ⟨152,75,true⟩, ⟨18,152,true⟩, ⟨90,152,true⟩,
  ⟨14,84,true⟩, ⟨62,113,true⟩, ⟨60,18,true⟩
]

def finalRows : System := [
  [(352,true)], [(592,true)], [(1344,true)], [(2816,true)], [(584,true)], [(2568,true)], [(104,true)], [(448,true)],
  [(3584,true)], [(2561,true)], [(208,true)], [(3080,true)], [(704,true)], [(3076,true)], [(84,true)], [(2688,true)],
  [(896,true)], [(76,true)], [(1664,true)], [(2306,true)], [(292,true)], [(322,false)], [(56,true)], [(1284,true)],
  [(1296,true)], [(50,true)], [(290,true)], [(1288,true)], [(42,true)], [(1282,true)], [(3328,true)], [(28,true)],
  [(259,true)], [(22,true)], [(131,true)], [(112,true)], [(2576,true)], [(608,true)], [(336,true)], [(1792,true)],
  [(2592,true)], [(800,true)], [(772,true)], [(1568,true)], [(321,true)], [(784,true)], [(580,true)], [(578,true)],
  [(2564,true)], [(1540,true)], [(262,true)], [(3104,true)], [(546,true)], [(273,true)], [(35,true)], [(1030,true)],
  [(100,true)], [(1096,true)], [(193,true)], [(1168,true)], [(2096,true)], [(2562,true)], [(200,true)], [(2088,true)],
  [(642,true)], [(1153,true)], [(656,true)], [(69,true)], [(67,true)], [(2066,true)], [(641,true)], [(152,true)],
  [(37,true)], [(3200,true)], [(1042,true)], [(137,true)], [(7,true)], [(88,true)], [(1544,true)], [(530,true)],
  [(81,true)], [(545,true)], [(529,true)], [(25,true)], [(2320,true)], [(2192,true)], [(2312,true)], [(2068,true)],
  [(3088,true)], [(70,false)], [(416,true)], [(388,true)], [(2177,true)], [(3074,true)], [(400,true)], [(196,true)],
  [(2184,true)], [(2180,true)], [(1156,true)], [(2082,true)], [(164,true)], [(162,true)], [(19,true)], [(11,true)],
  [(134,true)], [(304,true)], [(276,true)], [(1072,true)], [(2084,true)], [(289,true)], [(1044,true)], [(38,true)],
  [(3136,true)], [(1160,true)], [(146,true)], [(2054,true)], [(161,true)], [(145,true)], [(3073,true)], [(49,true)],
  [(2128,true)], [(2120,true)], [(224,true)], [(324,true)], [(2065,true)], [(2081,true)], [(392,true)], [(328,true)],
  [(672,true)], [(385,true)], [(2060,true)], [(2240,true)], [(2057,true)], [(2053,true)], [(644,true)], [(2336,true)],
  [(2208,true)], [(2432,true)], [(261,true)], [(2051,true)], [(2178,true)], [(280,true)], [(2144,true)], [(560,true)],
  [(770,true)], [(265,true)], [(2114,true)], [(2308,true)], [(2624,true)], [(648,true)], [(73,true)], [(82,true)],
  [(74,true)], [(2113,true)], [(13,true)], [(2116,true)], [(2368,true)], [(2072,true)], [(176,true)], [(386,true)],
  [(2058,true)], [(148,true)], [(2305,true)], [(52,true)], [(138,true)], [(1104,true)], [(1064,true)], [(776,true)],
  [(1060,true)], [(1552,true)], [(1057,true)], [(1034,true)], [(296,true)], [(521,true)], [(1538,true)], [(1036,true)],
  [(577,true)], [(1048,true)], [(274,true)], [(266,true)], [(1312,true)], [(1184,true)], [(1408,true)], [(1029,true)],
  [(1027,true)], [(1154,true)], [(532,true)], [(1120,true)], [(552,true)], [(548,true)], [(517,true)], [(1090,true)],
  [(1058,true)], [(1600,true)], [(524,true)], [(1216,true)], [(518,true)], [(515,true)], [(1089,true)], [(1537,true)],
  [(1092,true)], [(1033,true)], [(268,true)], [(168,true)], [(21,true)], [(133,true)], [(140,true)], [(1281,true)],
  [(44,true)], [(14,true)], [(832,true)], [(536,true)], [(41,true)], [(1041,true)], [(522,true)], [(194,true)],
  [(769,true)], [(98,true)], [(97,true)], [(26,true)]
]

theorem replay : run initial ops = finalRows := by decide

theorem final_complete : masks.all (fun m => finalRows.contains [(m,true)] || finalRows.contains [(m,false)]) = true := by decide

/-- This conclusion holds over every commutative ring, including every field,
    with no characteristic restriction or native computation axiom. -/
theorem complement_kernel_trivial {K : Type u} [CommRing K] (v : Nat → K)
    (h : ∀ m ∈ masks, eval v (pairRow m) = 0) : ∀ m ∈ masks, v m = 0 := by
  have hz : AllZero v initial := by
    apply allZero_of_mem v initial
    intro r hr
    obtain ⟨m,hm,he⟩ := List.mem_map.mp hr
    rw [← he]
    exact h m hm
  have hf := run_sound v initial ops hz
  rw [replay] at hf
  intro m hm
  have hc := List.all_eq_true.mp final_complete m hm
  have hmem : [(m,true)] ∈ finalRows ∨ [(m,false)] ∈ finalRows := by simpa using hc
  rcases hmem with hp | hn
  · have hh := allZero_mem v finalRows hf [(m,true)] hp
    simpa [eval,termValue,Semiring.add_zero] using hh
  · have hh := allZero_mem v finalRows hf [(m,false)] hn
    simp [eval,termValue,Semiring.add_zero] at hh
    grind

/-- The mask identity behind the actual disjoint-union coefficient formula. -/
theorem union_xor_iff (i j s : Nat) :
    (i &&& s = i ∧ s ^^^ i = j) ↔ (i &&& j = 0 ∧ i ||| j = s) := by
  constructor
  · rintro ⟨hsub,rfl⟩
    constructor
    · apply Nat.eq_of_testBit_eq
      intro b
      have hb := congrArg (fun x : Nat => x.testBit b) hsub
      simp only [Nat.testBit_and] at hb
      simp only [Nat.testBit_and,Nat.testBit_xor,Nat.zero_testBit]
      cases hs : s.testBit b <;> cases hi : i.testBit b <;> simp_all
    · apply Nat.eq_of_testBit_eq
      intro b
      have hb := congrArg (fun x : Nat => x.testBit b) hsub
      simp only [Nat.testBit_and] at hb
      simp only [Nat.testBit_or,Nat.testBit_xor]
      cases hs : s.testBit b <;> cases hi : i.testBit b <;> simp_all
  · rintro ⟨hdis,rfl⟩
    constructor
    · apply Nat.eq_of_testBit_eq
      intro b
      simp only [Nat.testBit_and,Nat.testBit_or]
      cases hi : i.testBit b <;> cases hj : j.testBit b <;> simp
    · apply Nat.eq_of_testBit_eq
      intro b
      have hb := congrArg (fun x : Nat => x.testBit b) hdis
      simp only [Nat.testBit_and,Nat.zero_testBit] at hb
      simp only [Nat.testBit_xor,Nat.testBit_or]
      cases hi : i.testBit b <;> cases hj : j.testBit b <;> simp_all

/-- Complement reverses inclusion (within the full variable mask). -/
theorem complement_subset_iff (m i s : Nat) (hi : i &&& m = i) (hs : s &&& m = s) :
    ((m ^^^ s) &&& (m ^^^ i) = m ^^^ s) ↔ (i &&& s = i) := by
  constructor <;> intro h <;> apply Nat.eq_of_testBit_eq <;> intro b
  · have hb := congrArg (fun x : Nat => x.testBit b) h
    have hb1 := congrArg (fun x : Nat => x.testBit b) hi
    have hb2 := congrArg (fun x : Nat => x.testBit b) hs
    simp only [Nat.testBit_and,Nat.testBit_xor] at hb hb1 hb2 ⊢
    cases hm : m.testBit b <;> cases hI : i.testBit b <;> cases hS : s.testBit b <;> simp_all
  · have hb := congrArg (fun x : Nat => x.testBit b) h
    have hb1 := congrArg (fun x : Nat => x.testBit b) hi
    have hb2 := congrArg (fun x : Nat => x.testBit b) hs
    simp only [Nat.testBit_and,Nat.testBit_xor] at hb hb1 hb2 ⊢
    cases hm : m.testBit b <;> cases hI : i.testBit b <;> cases hS : s.testBit b <;> simp_all

theorem complement_difference (m i s : Nat) :
    (m ^^^ i) ^^^ (m ^^^ s) = s ^^^ i := by
  apply Nat.eq_of_testBit_eq
  intro b
  simp only [Nat.testBit_xor]
  cases hm : m.testBit b <;> cases hi : i.testBit b <;> cases hs : s.testBit b <;> simp

/-- Multiplication of a coefficient function by a positive unit-coefficient
    squarefree polynomial with the given support. For output t, a term s
    contributes precisely when s is contained in t, with input t xor s.
    This is the ordinary quotient by x_i^2, not exterior multiplication. -/
def productRow (fs : List Nat) (t : Nat) : Row :=
  fs.filterMap (fun s => if s &&& t == s then some (t ^^^ s,true) else none)
def productCoeff {K : Type u} [CommRing K] (fs : List Nat) (v : Nat → K) (t : Nat) : K :=
  eval v (productRow fs t)
def dualSupport : List Nat := support.map (fun s => 4095 ^^^ s)

theorem support_inside : support.all (fun s => s &&& 4095 == s) = true := by decide
theorem masks_inside : masks.all (fun i => i &&& 4095 == i) = true := by decide

theorem dual_row_generic (fs : List Nat) (m i : Nat) (hi : i &&& m = i)
    (hs : ∀ s ∈ fs, s &&& m = s) :
    productRow (fs.map (fun s => m ^^^ s)) (m ^^^ i) =
      fs.filterMap (fun s => if i &&& s == i then some (s ^^^ i,true) else none) := by
  induction fs with
  | nil => rfl
  | cons s ss ih =>
    have hinside := hs s (by simp)
    have ht := ih (fun s hm => hs s (by simp [hm]))
    simp only [productRow,List.map_cons,List.filterMap_cons,beq_iff_eq,List.filterMap_map,Function.comp_def] at ht ⊢
    simp only [complement_difference] at ht
    have he := complement_subset_iff m i s hi hinside
    by_cases h : i &&& s = i
    · have h' := he.mpr h
      simp only [h,h',ite_true,complement_difference,ht]
    · have h' : (m ^^^ s) &&& (m ^^^ i) ≠ m ^^^ s := fun hh => h (he.mp hh)
      simp only [h,h',ite_false,complement_difference,ht]

theorem dual_row_eq (i : Nat) (hi : i ∈ masks) :
    productRow dualSupport (4095 ^^^ i) = pairRow i := by
  have hi' := beq_iff_eq.mp (List.all_eq_true.mp masks_inside i hi)
  exact dual_row_generic support 4095 i hi' (fun s hs => beq_iff_eq.mp (List.all_eq_true.mp support_inside s hs))

theorem degree_three_iff (i : Nat) : i ∈ masks ↔ i < 4096 ∧ degree12 i = 3 := by
  rw [masks_complete,List.mem_filter,List.mem_range,beq_iff_eq]

def homogeneous {K : Type u} [CommRing K] (v : Nat → K) (d : Nat) : Prop :=
  ∀ i, v i ≠ 0 → i < 4096 ∧ degree12 i = d

def monomial7 {K : Type u} [CommRing K] (i : Nat) : K := if i = 7 then 1 else 0

theorem monomial7_homogeneous {K : Type u} [CommRing K] : homogeneous (monomial7 : Nat → K) 3 := by
  intro i hi
  by_cases h : i = 7
  · subst i; decide
  · simp [monomial7,h] at hi

theorem monomial7_nonzero {K : Type u} [CommRing K] (h1 : (1:K) ≠ 0) :
    monomial7 (K:=K) 7 ≠ 0 := by simpa [monomial7] using h1

theorem monomial_product_generic {K : Type u} [CommRing K] (fs : List Nat)
    (hs : ∀ s ∈ fs, s &&& 7 ≠ 0) (t : Nat) : productCoeff fs (monomial7 : Nat → K) t = 0 := by
  induction fs with
  | nil => rfl
  | cons s ss ih =>
    have h7 := hs s (by simp)
    have ht := ih (fun a ha => hs a (by simp [ha]))
    unfold productCoeff at ht ⊢
    simp only [productRow,List.filterMap_cons,beq_iff_eq] at ht ⊢
    by_cases h : s &&& t = s
    · have hn : t ^^^ s ≠ 7 := by
        intro hh
        have hu := (union_xor_iff s 7 t).mp ⟨h,hh⟩
        exact h7 hu.1
      simp [h,hn,eval,termValue,monomial7,ht,Semiring.add_zero]
    · simp only [h,ite_false,ht]

theorem actual_annihilator {K : Type u} [CommRing K] (t : Nat) :
    productCoeff support (monomial7 : Nat → K) t = 0 := by
  apply monomial_product_generic
  intro s hs
  have h := List.all_eq_true.mp monomial_annihilator s hs
  simpa using h

/-- Exact ordinary squarefree multiplication kernel theorem. No abstract
    assumption about nonsingularity of the encoded matrix. -/
theorem actual_complement_injective {K : Type u} [CommRing K] (v : Nat → K)
    (hv : homogeneous v 3) (hz : ∀ t, productCoeff dualSupport v t = 0) : ∀ i, v i = 0 := by
  have hh : ∀ m ∈ masks, eval v (pairRow m) = 0 := by
    intro m hm
    rw [← dual_row_eq m hm]
    exact hz (4095 ^^^ m)
  have hk := complement_kernel_trivial v hh
  intro i
  by_cases hi : v i = 0
  · exact hi
  · exact hk i ((degree_three_iff i).mpr (hv i hi))

/-- A literal positive unit-coefficient counterexample in 12 squarefree
    variables, valid over every nonzero commutative ring with unit. -/
theorem S4_counterexample_all_fields {K : Type u} [CommRing K] (h1 : (1:K) ≠ 0) :
    (∃ v : Nat → K, homogeneous v 3 ∧ (∃ i, v i ≠ 0) ∧
      ∀ t, productCoeff support v t = 0) ∧
    (∀ v : Nat → K, homogeneous v 3 →
      (∀ t, productCoeff dualSupport v t = 0) → ∀ i, v i = 0) := by
  exact ⟨⟨monomial7,monomial7_homogeneous,⟨7,monomial7_nonzero h1⟩,actual_annihilator⟩,actual_complement_injective⟩

#print axioms union_xor_iff
#print axioms complement_subset_iff
#print axioms dual_row_eq
#print axioms degree_three_iff
#print axioms actual_annihilator
#print axioms actual_complement_injective
#print axioms S4_counterexample_all_fields

#print axioms support_homogeneous
#print axioms monomial_annihilator
#print axioms masks_complete
#print axioms masks_distinct
#print axioms step_sound
#print axioms run_sound
#print axioms replay
#print axioms final_complete
#print axioms complement_kernel_trivial
end YuS4AllFields79
