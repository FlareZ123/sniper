import Std

namespace DavenportKernel48

-- A mask uses bit (v-1) for the nonzero binary column v in {1,...,15}.
def wt (n : Nat) : Nat :=
  let a := n - ((n >>> 1) &&& 21845)
  let b := (a &&& 13107) + ((a >>> 2) &&& 13107)
  let c := (b + (b >>> 4)) &&& 3855
  (c + (c >>> 8)) &&& 31

def bitWeight (n : Nat) : Nat := (List.range 15).countP (fun i => n.testBit i)

def rowMasks : List Nat := [0,21845,26214,13107,30840,11565,7710,19275,32640,10965,6630,19635,2040,21165,24990,13515]
def signs : List Nat := [127,427,694,797,467,2191,2362,2668,2977]
def planes : List Nat := [7,25,42,52,76,82,97,385,642,772,1156,1282,1537,2184,2320,2592,3136,4240,4360,4672,5152,6145,8352,8512,8712,9232,10242,12292,16576,16672,16912,17416,18436,20482,24577]

def rowMaskFrom (a : Nat) : Nat :=
  (List.range 15).foldl (fun r i => if bitWeight (a &&& (i+1)) % 2 == 1 then r ||| (1 <<< i) else r) 0

def planeMaskFrom (i j : Nat) : Nat :=
  (1 <<< (i-1)) ||| (1 <<< (j-1)) ||| (1 <<< ((i ^^^ j)-1))

def allPlaneMasks : List Nat :=
  ((List.range 15).flatMap (fun i => ((List.range 15).filter (fun j => i < j)).map (fun j => planeMaskFrom (i+1) (j+1))))

theorem literalRows : (List.range 16).map rowMaskFrom = rowMasks := by decide
theorem literalPlanes :
    allPlaneMasks.all (fun p => planes.contains p) = true ∧
    planes.all (fun p => allPlaneMasks.contains p) = true := by decide

def goodBy (weight : Nat → Nat) (s g t : Nat) : Bool :=
  let k := weight s
  rowMasks.all fun r => decide (k <= 2 * weight (s &&& (g ^^^ r)) + t)
def coverBy (weight : Nat → Nat) (s t : Nat) : Bool := signs.any fun g => goodBy weight s g t

def excABy (weight : Nat → Nat) (s : Nat) : Bool := weight s == 7 && (rowMasks.drop 1).any (fun r => (s &&& r) == s)
def excBBy (weight : Nat → Nat) (s : Nat) : Bool := weight s == 11 && planes.any (fun p => (s &&& p) == 0)
def check (s : Nat) : Bool :=
  (wt s == bitWeight s) && (coverBy wt s 4 || ((excABy wt s || excBBy wt s) && coverBy wt s 5))

def chunk (start len : Nat) : Bool := (List.range len).all fun i => check (start + i)

set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem block_000 : chunk 0 256 = true := by decide
theorem block_001 : chunk 256 256 = true := by decide
theorem block_002 : chunk 512 256 = true := by decide
theorem block_003 : chunk 768 256 = true := by decide
theorem block_004 : chunk 1024 256 = true := by decide
theorem block_005 : chunk 1280 256 = true := by decide
theorem block_006 : chunk 1536 256 = true := by decide
theorem block_007 : chunk 1792 256 = true := by decide
theorem block_008 : chunk 2048 256 = true := by decide
theorem block_009 : chunk 2304 256 = true := by decide
theorem block_010 : chunk 2560 256 = true := by decide
theorem block_011 : chunk 2816 256 = true := by decide
theorem block_012 : chunk 3072 256 = true := by decide
theorem block_013 : chunk 3328 256 = true := by decide
theorem block_014 : chunk 3584 256 = true := by decide
theorem block_015 : chunk 3840 256 = true := by decide
theorem block_016 : chunk 4096 256 = true := by decide
theorem block_017 : chunk 4352 256 = true := by decide
theorem block_018 : chunk 4608 256 = true := by decide
theorem block_019 : chunk 4864 256 = true := by decide
theorem block_020 : chunk 5120 256 = true := by decide
theorem block_021 : chunk 5376 256 = true := by decide
theorem block_022 : chunk 5632 256 = true := by decide
theorem block_023 : chunk 5888 256 = true := by decide
theorem block_024 : chunk 6144 256 = true := by decide
theorem block_025 : chunk 6400 256 = true := by decide
theorem block_026 : chunk 6656 256 = true := by decide
theorem block_027 : chunk 6912 256 = true := by decide
theorem block_028 : chunk 7168 256 = true := by decide
theorem block_029 : chunk 7424 256 = true := by decide
theorem block_030 : chunk 7680 256 = true := by decide
theorem block_031 : chunk 7936 256 = true := by decide
theorem block_032 : chunk 8192 256 = true := by decide
theorem block_033 : chunk 8448 256 = true := by decide
theorem block_034 : chunk 8704 256 = true := by decide
theorem block_035 : chunk 8960 256 = true := by decide
theorem block_036 : chunk 9216 256 = true := by decide
theorem block_037 : chunk 9472 256 = true := by decide
theorem block_038 : chunk 9728 256 = true := by decide
theorem block_039 : chunk 9984 256 = true := by decide
theorem block_040 : chunk 10240 256 = true := by decide
theorem block_041 : chunk 10496 256 = true := by decide
theorem block_042 : chunk 10752 256 = true := by decide
theorem block_043 : chunk 11008 256 = true := by decide
theorem block_044 : chunk 11264 256 = true := by decide
theorem block_045 : chunk 11520 256 = true := by decide
theorem block_046 : chunk 11776 256 = true := by decide
theorem block_047 : chunk 12032 256 = true := by decide
theorem block_048 : chunk 12288 256 = true := by decide
theorem block_049 : chunk 12544 256 = true := by decide
theorem block_050 : chunk 12800 256 = true := by decide
theorem block_051 : chunk 13056 256 = true := by decide
theorem block_052 : chunk 13312 256 = true := by decide
theorem block_053 : chunk 13568 256 = true := by decide
theorem block_054 : chunk 13824 256 = true := by decide
theorem block_055 : chunk 14080 256 = true := by decide
theorem block_056 : chunk 14336 256 = true := by decide
theorem block_057 : chunk 14592 256 = true := by decide
theorem block_058 : chunk 14848 256 = true := by decide
theorem block_059 : chunk 15104 256 = true := by decide
theorem block_060 : chunk 15360 256 = true := by decide
theorem block_061 : chunk 15616 256 = true := by decide
theorem block_062 : chunk 15872 256 = true := by decide
theorem block_063 : chunk 16128 256 = true := by decide
theorem block_064 : chunk 16384 256 = true := by decide
theorem block_065 : chunk 16640 256 = true := by decide
theorem block_066 : chunk 16896 256 = true := by decide
theorem block_067 : chunk 17152 256 = true := by decide
theorem block_068 : chunk 17408 256 = true := by decide
theorem block_069 : chunk 17664 256 = true := by decide
theorem block_070 : chunk 17920 256 = true := by decide
theorem block_071 : chunk 18176 256 = true := by decide
theorem block_072 : chunk 18432 256 = true := by decide
theorem block_073 : chunk 18688 256 = true := by decide
theorem block_074 : chunk 18944 256 = true := by decide
theorem block_075 : chunk 19200 256 = true := by decide
theorem block_076 : chunk 19456 256 = true := by decide
theorem block_077 : chunk 19712 256 = true := by decide
theorem block_078 : chunk 19968 256 = true := by decide
theorem block_079 : chunk 20224 256 = true := by decide
theorem block_080 : chunk 20480 256 = true := by decide
theorem block_081 : chunk 20736 256 = true := by decide
theorem block_082 : chunk 20992 256 = true := by decide
theorem block_083 : chunk 21248 256 = true := by decide
theorem block_084 : chunk 21504 256 = true := by decide
theorem block_085 : chunk 21760 256 = true := by decide
theorem block_086 : chunk 22016 256 = true := by decide
theorem block_087 : chunk 22272 256 = true := by decide
theorem block_088 : chunk 22528 256 = true := by decide
theorem block_089 : chunk 22784 256 = true := by decide
theorem block_090 : chunk 23040 256 = true := by decide
theorem block_091 : chunk 23296 256 = true := by decide
theorem block_092 : chunk 23552 256 = true := by decide
theorem block_093 : chunk 23808 256 = true := by decide
theorem block_094 : chunk 24064 256 = true := by decide
theorem block_095 : chunk 24320 256 = true := by decide
theorem block_096 : chunk 24576 256 = true := by decide
theorem block_097 : chunk 24832 256 = true := by decide
theorem block_098 : chunk 25088 256 = true := by decide
theorem block_099 : chunk 25344 256 = true := by decide
theorem block_100 : chunk 25600 256 = true := by decide
theorem block_101 : chunk 25856 256 = true := by decide
theorem block_102 : chunk 26112 256 = true := by decide
theorem block_103 : chunk 26368 256 = true := by decide
theorem block_104 : chunk 26624 256 = true := by decide
theorem block_105 : chunk 26880 256 = true := by decide
theorem block_106 : chunk 27136 256 = true := by decide
theorem block_107 : chunk 27392 256 = true := by decide
theorem block_108 : chunk 27648 256 = true := by decide
theorem block_109 : chunk 27904 256 = true := by decide
theorem block_110 : chunk 28160 256 = true := by decide
theorem block_111 : chunk 28416 256 = true := by decide
theorem block_112 : chunk 28672 256 = true := by decide
theorem block_113 : chunk 28928 256 = true := by decide
theorem block_114 : chunk 29184 256 = true := by decide
theorem block_115 : chunk 29440 256 = true := by decide
theorem block_116 : chunk 29696 256 = true := by decide
theorem block_117 : chunk 29952 256 = true := by decide
theorem block_118 : chunk 30208 256 = true := by decide
theorem block_119 : chunk 30464 256 = true := by decide
theorem block_120 : chunk 30720 256 = true := by decide
theorem block_121 : chunk 30976 256 = true := by decide
theorem block_122 : chunk 31232 256 = true := by decide
theorem block_123 : chunk 31488 256 = true := by decide
theorem block_124 : chunk 31744 256 = true := by decide
theorem block_125 : chunk 32000 256 = true := by decide
theorem block_126 : chunk 32256 256 = true := by decide
theorem block_127 : chunk 32512 256 = true := by decide

theorem allBlocks : (List.range 128).all (fun i => chunk (i*256) 256) = true := by
  simp only [List.range_succ, List.range_zero, List.all_append, List.all_cons, List.all_nil, Nat.reduceMul, Bool.and_true,
    block_000, block_001, block_002, block_003, block_004, block_005, block_006, block_007,
    block_008, block_009, block_010, block_011, block_012, block_013, block_014, block_015,
    block_016, block_017, block_018, block_019, block_020, block_021, block_022, block_023,
    block_024, block_025, block_026, block_027, block_028, block_029, block_030, block_031,
    block_032, block_033, block_034, block_035, block_036, block_037, block_038, block_039,
    block_040, block_041, block_042, block_043, block_044, block_045, block_046, block_047,
    block_048, block_049, block_050, block_051, block_052, block_053, block_054, block_055,
    block_056, block_057, block_058, block_059, block_060, block_061, block_062, block_063,
    block_064, block_065, block_066, block_067, block_068, block_069, block_070, block_071,
    block_072, block_073, block_074, block_075, block_076, block_077, block_078, block_079,
    block_080, block_081, block_082, block_083, block_084, block_085, block_086, block_087,
    block_088, block_089, block_090, block_091, block_092, block_093, block_094, block_095,
    block_096, block_097, block_098, block_099, block_100, block_101, block_102, block_103,
    block_104, block_105, block_106, block_107, block_108, block_109, block_110, block_111,
    block_112, block_113, block_114, block_115, block_116, block_117, block_118, block_119,
    block_120, block_121, block_122, block_123, block_124, block_125, block_126, block_127]

theorem checkAll (s : Nat) (hs : s < 32768) : check s = true := by
  have hb : s / 256 < 128 := (Nat.div_lt_iff_lt_mul (by decide : 0 < 256)).2 (by omega)
  have h := List.all_eq_true.mp allBlocks (s / 256) (List.mem_range.mpr hb)
  have h' := List.all_eq_true.mp h (s % 256) (List.mem_range.mpr (Nat.mod_lt _ (by decide)))
  have he : s / 256 * 256 + s % 256 = s := by omega
  simpa only [he] using h'

theorem weightExact (s : Nat) (hs : s < 32768) : wt s = bitWeight s := by
  have h := checkAll s hs
  simp only [check, Bool.and_eq_true, beq_iff_eq] at h
  exact h.1

theorem goodExact (s g t : Nat) (hs : s < 32768) :
    goodBy wt s g t = goodBy bitWeight s g t := by
  unfold goodBy
  rw [weightExact s hs]
  apply List.all_congr rfl
  intro r
  rw [weightExact (s &&& (g ^^^ r)) (Nat.lt_of_le_of_lt Nat.and_le_left hs)]

theorem coverExact (s t : Nat) (hs : s < 32768) :
    coverBy wt s t = coverBy bitWeight s t := by
  unfold coverBy
  apply List.any_congr rfl
  intro g
  exact goodExact s g t hs

theorem excAExact (s : Nat) (hs : s < 32768) :
    excABy wt s = excABy bitWeight s := by
  unfold excABy
  rw [weightExact s hs]

theorem excBExact (s : Nat) (hs : s < 32768) :
    excBBy wt s = excBBy bitWeight s := by
  unfold excBBy
  rw [weightExact s hs]

-- Universal support cover, with the actual bit-count semantics rather than
-- the optimized weight routine used only for the finite computation.
theorem exactCover (s : Nat) (hs : s < 32768) :
    (coverBy bitWeight s 4 || ((excABy bitWeight s || excBBy bitWeight s) && coverBy bitWeight s 5)) = true := by
  have h := checkAll s hs
  simp only [check, Bool.and_eq_true] at h
  rw [← coverExact s 4 hs, ← coverExact s 5 hs, ← excAExact s hs, ← excBExact s hs]
  exact h.2

theorem coverWitness (s t : Nat) (h : coverBy bitWeight s t = true) :
    ∃ g ∈ signs, ∀ r ∈ rowMasks, bitWeight s ≤ 2 * bitWeight (s &&& (g ^^^ r)) + t := by
  obtain ⟨g, hg, hgood⟩ := List.any_eq_true.mp h
  refine ⟨g, hg, ?_⟩
  intro r hr
  exact of_decide_eq_true (List.all_eq_true.mp hgood r hr)

theorem oddBound (k c : Nat) (hk : k % 2 = 1) (h : k ≤ 2*c+4) : k ≤ 2*c+3 := by omega

theorem zeroEvenSupport (m : Nat) (hm : 0 < m) (hm' : m % 2 = 1) (w : Int) (hw : w ≤ 4) :
    w - (m : Int) ≤ 3 := by omega

theorem zeroOddSupport (m : Nat) (hm : 0 < m) (hm' : m % 2 = 0) (w : Int) (hw : w ≤ 5) :
    w - (m : Int) ≤ 3 := by omega

-- The correction for a positive even multiplicity of a forbidden type:
-- choose coefficient -2 if neg=true, +2 otherwise. The r bit toggles it.
def extraGood (s g v : Nat) (neg : Bool) : Bool :=
  rowMasks.all fun r =>
    let k := bitWeight s
    let c := bitWeight (s &&& (g ^^^ r))
    if neg != r.testBit (v-1) then decide (k ≤ 2*c+5)
    else decide (k+2 ≤ 2*c+3)

def extraA : List (Nat × Nat × Bool) :=
  [(1,32256,true),(2,32000,true),(3,31744,true),(4,30464,true),
   (5,30208,true),(6,29952,true),(7,29696,false)]
def extraB : List (Nat × Nat × Bool) :=
  [(1,32752,true),(2,32752,true),(3,32752,true)]
theorem extraA_checked : extraA.all (fun (v,g,n) => extraGood 32512 g v n) = true := by decide
theorem extraB_checked : extraB.all (fun (v,g,n) => extraGood 32752 g v n) = true := by decide
theorem extraA_complete : extraA.map Prod.fst = [1,2,3,4,5,6,7] := by decide
theorem extraB_complete : extraB.map Prod.fst = [1,2,3] := by decide

#print axioms literalRows
#print axioms literalPlanes
#print axioms weightExact
#print axioms exactCover
#print axioms coverWitness
#print axioms oddBound
#print axioms zeroEvenSupport
#print axioms zeroOddSupport
#print axioms extraA_checked
#print axioms extraB_checked
#print axioms extraA_complete
#print axioms extraB_complete
end DavenportKernel48
