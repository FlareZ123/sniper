import Std

/-! A compact, kernel-checkable classification of the binary supports in
    the length-21 C6^4 Davenport proof. Every matrix below is encoded by
    its four columns (four-bit nibbles), with the first column least
    significant. A support mask has bits indexed by nonzero vectors 1..15.
    No native execution axiom is used. -/
namespace C6Binary43
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev Point := Fin 15
abbrev Root := Fin 46
def roots : Array Nat := #[
  0, 1, 3, 7, 11, 15, 30, 31, 63, 127, 139, 143,
  158, 159, 191, 255, 414, 415, 427, 428, 429, 431, 446, 447,
  510, 511, 955, 959, 1016, 1017, 1019, 1023, 2040, 2041, 2043, 2047,
  3007, 3038, 3039, 3071, 4091, 4095, 8190, 8191, 16383, 32767
]
def signs : Array Nat := #[
  0, 0, 0, 1, 0, 1, 2, 1, 7, 7, 0, 1,
  2, 1, 7, 7, 2, 3, 3, 4, 1, 3, 12, 3,
  42, 7, 3, 7, 8, 9, 25, 7, 24, 25, 11, 15,
  63, 14, 7, 63, 11, 15, 46, 127, 127, 127
]
def transitions : Array Nat := #[
  1555951, 1555307, 1556043, 1520807, 1556135, 1558251, 1556227, 237407, 1556319, 1561195, 1556411, 1615015,
  1556503, 1564139, 1556595, 1555951, 1555952, 1556688, 1535344, 1547856, 1558896, 1559632, 431344, 620496,
  1561840, 1562576, 1629552, 1642064, 1564784, 1565520, 1555952, 1555952, 1555953, 1555954, 1567730, 1579506,
  1591282, 896498, 1096690, 1296882, 1497074, 1650162, 1661938, 1673714, 1685490, 1555953, 1555953, 1555953,
  1555955, 1567731, 1579507, 1567823, 896499, 1096691, 1296883, 1096783, 1650163, 1661939, 1673715, 1662031,
  1555954, 1555954, 1555955, 1555954, 1533875, 1520765, 1556048, 1555960, 1744376, 1932792, 2121208, 2309624,
  2498040, 2686456, 2874872, 1555955, 1555955, 1555955, 1555955, 1555957, 1555313, 1556049, 1555961, 1744377,
  1932793, 1744469, 2309625, 2498041, 2686457, 2498133, 1555957, 1555956, 1555956, 1555956, 1555956, 1558441,
  1556233, 1555962, 1744378, 1932794, 2121210, 2309626, 2498042, 2686458, 1744654, 1555957, 1555957, 1555957,
  1555957, 1555957, 1555958, 1556694, 1555963, 1744379, 1932795, 2121211, 2309627, 2498043, 2686459, 2874875,
  1555958, 1555958, 1555958, 1555958, 1555958, 1555958, 1555959, 1555964, 1744380, 1932796, 2121212, 2309628,
  2498044, 2686460, 2874876, 1555959, 1555959, 1555959, 1555959, 1555959, 1555959, 1555959, 1555965, 1744381,
  1932797, 1744473, 2309629, 1744565, 1935741, 1744657, 1555960, 1555960, 1555961, 1555960, 1533881, 1520771,
  1556054, 1555960, 429881, 237371, 849494, 394691, 429974, 614204, 1557073, 1555961, 1555961, 1555961,
  1555961, 1555963, 1555319, 1556055, 1555961, 849403, 848759, 849495, 1520778, 618306, 613522, 618674,
  1555963, 1555962, 1555962, 1555962, 1555962, 1558447, 1556239, 1555962, 1555966, 1555280, 1556752, 1521562,
  1556890, 1558450, 1556242, 1555963, 1555963, 1555963, 1555963, 1555963, 1555964, 1556700, 1555963, 1555967,
  1555281, 1556753, 1523633, 1547185, 1558410, 1556938, 1555964, 1555964, 1555964, 1555964, 1555964, 1555964,
  1555965, 1555964, 1555973, 1555283, 1579617, 1521565, 1559101, 1558411, 1556250, 1555965, 1555965, 1555965,
  1555965, 1555965, 1555965, 1555965, 1555965, 1555975, 1555331, 1556067, 1520831, 1556159, 1558275, 1556251,
  1555967, 1555966, 1555966, 1555966, 1555966, 1555972, 1556708, 1555966, 1555966, 849412, 850148, 429892,
  618308, 1558922, 1559658, 1555967, 1555967, 1555967, 1555967, 1555967, 1555973, 1556709, 1555967, 1555967,
  849413, 850149, 429893, 618309, 1558923, 1559659, 1555968, 1555968, 1555971, 1555968, 1535363, 1555968,
  1558915, 1555968, 1555968, 237427, 1556339, 216819, 1535731, 240371, 1559283, 1555970, 848720, 1555969,
  1555969, 1186682, 1555969, 856080, 1555969, 1555969, 614350, 1556430, 1621244, 858794, 1564526, 622446,
  1555970, 1555971, 1555970, 1555970, 1547875, 1555970, 1559651, 1555970, 1555970, 848722, 1225600, 1161568,
  622172, 1232224, 856082, 1555971, 1555971, 1555971, 1555971, 1555973, 1555971, 1579525, 1555971, 1555971,
  848723, 1225601, 237386, 1744714, 1581000, 1769416, 1555973, 1555972, 1555972, 1555972, 1555972, 1555972,
  1555974, 1555972, 1555972, 1956452, 1768036, 1912292, 1723876, 1558233, 1935111, 1555973, 1555973, 1555973,
  1555973, 1555973, 1555973, 1555975, 1555973, 1555973, 1555977, 1744393, 1533897, 1723877, 1558924, 1747340,
  1555975, 1555974, 1555974, 1555974, 1555974, 1555974, 1555974, 1555974, 1555974, 1932904, 1744488, 1912296,
  1723880, 1935848, 1747432, 1555975, 1555975, 1555975, 1555975, 1555975, 1555975, 1555975, 1555975, 1555975,
  1555981, 1556717, 1535373, 1547885, 1558925, 1559661, 1555976, 1555976, 1555977, 1555976, 1555976, 1555976,
  1555980, 1555976, 1555976, 1555976, 849420, 419823, 394756, 216782, 1591453, 1555977, 1555977, 1555977,
  1555977, 1555977, 1555977, 1555981, 1555977, 1555977, 1555977, 849421, 1555986, 1567764, 1743760, 1968240,
  1555979, 1555289, 1932903, 1555978, 1555978, 1555978, 1555978, 1555978, 1555978, 1555978, 1555982, 992019,
  1565363, 1564673, 1636019, 1555979, 1555980, 1745132, 1555979, 1555979, 1555979, 1555979, 1555979, 1555979,
  1555979, 1555983, 1186508, 1375660, 858252, 870028, 1555980, 1555980, 1555981, 1555980, 1555980, 1555980,
  1555980, 1555980, 1555980, 1555980, 1555984, 1520798, 1567902, 1544350, 1591454, 1555981, 1555981, 1555981,
  1555981, 1555981, 1555981, 1555981, 1555981, 1555981, 1555981, 1555985, 1555989, 1567765, 1579541, 1591317,
  1555983, 1555339, 1556075, 1555982, 1555982, 1555982, 1555982, 1555982, 1555982, 1555982, 1555982, 1615415,
  1556535, 1564171, 1556627, 1555983, 1555984, 1556720, 1555983, 1555983, 1555983, 1555983, 1555983, 1555983,
  1555983, 1555983, 1635472, 1647984, 1564816, 1565552, 1555984, 1555984, 1555985, 1555984, 1555984, 1555984,
  1555984, 1555984, 1555984, 1555984, 1555984, 1555990, 1567766, 1579542, 1591318, 1555985, 1555985, 1555985,
  1555985, 1555985, 1555985, 1555985, 1555985, 1555985, 1555985, 1555985, 1555991, 1567767, 1579543, 1567859,
  1555986, 1555986, 1555986, 1555986, 1555986, 1555986, 1555989, 1555986, 1555986, 1555986, 849429, 1555986,
  429909, 237399, 1656453, 1555988, 1555987, 1555987, 1555987, 1555987, 1910234, 1555987, 1555987, 1555987,
  1555987, 1650656, 1555987, 1562428, 1368170, 1656728, 1555988, 1555988, 1555988, 1555988, 1555988, 1555989,
  1555988, 1555988, 1555988, 1555988, 897453, 1555988, 443249, 1650566, 2313518, 1555989, 1555989, 1555989,
  1555989, 1555989, 1555989, 1555989, 1555989, 1555989, 1555989, 1555991, 1555989, 1533911, 1520801, 2313519,
  1555990, 1555990, 1555991, 1555990, 1555990, 1555990, 1555990, 1555990, 1555990, 1555990, 1555990, 1555990,
  1634007, 1615377, 1556084, 1555991, 1555991, 1555991, 1555991, 1555991, 1555991, 1555991, 1555991, 1555991,
  1555991, 1555991, 1555991, 1555993, 1555349, 1556085, 1555993, 1555992, 1555992, 1555992, 1555992, 1555992,
  1555992, 1555992, 1555992, 1555992, 1555992, 1555992, 1555992, 1564733, 1556637, 1555993, 1555993, 1555993,
  1555993, 1555993, 1555993, 1555993, 1555993, 1555993, 1555993, 1555993, 1555993, 1555993, 1555994, 1556730,
  1555994, 1555994, 1555994, 1555994, 1555994, 1555994, 1555994, 1555994, 1555994, 1555994, 1555994, 1555994,
  1555994, 1555994, 1555995, 1555995, 1555995, 1555995, 1555995, 1555995, 1555995, 1555995, 1555995, 1555995,
  1555995, 1555995, 1555995, 1555995, 1555995, 1555995
]
def normalMaps : Array Nat := #[
  44081, 36469
]

def mat (m x : Nat) : Nat :=
  (if x.testBit 0 then m % 16 else 0) ^^^
  (if x.testBit 1 then (m / 16) % 16 else 0) ^^^
  (if x.testBit 2 then (m / 256) % 16 else 0) ^^^
  (if x.testBit 3 then (m / 4096) % 16 else 0)

def move (m : Nat) (p : Point) : Point :=
  Fin.ofNat 15 (mat m (p.val+1)-1)

def valid (m : Nat) : Prop := ∀ p : Point, 0 < mat m (p.val+1) ∧ mat m (p.val+1) < 16
instance (m : Nat) : Decidable (valid m) := inferInstanceAs (Decidable (∀ p : Point, 0 < mat m (p.val+1) ∧ mat m (p.val+1) < 16))

def bit (i : Root) (p : Point) : Bool := roots[i.val]!.testBit p.val

def trans (i : Root) (v : Point) : Nat := transitions[15*i.val+v.val]!
def dest (i : Root) (v : Point) : Root := Fin.ofNat 46 (trans i v % 46)
def stepMat (i : Root) (v : Point) : Nat := trans i v / 46

def movedMember (i : Root) (v q : Point) : Bool :=
  (List.finRange 15).any (fun p => (bit i p || p == v) && move (stepMat i v) p == q)

def movedMaskList (i : Root) (v : Point) : List Point → Nat
  | [] => 0
  | p :: ps => (if bit i p || p == v then 2^(move (stepMat i v) p).val else 0) |||
      movedMaskList i v ps

theorem movedMaskSpec (i : Root) (v q : Point) (ps : List Point) :
    (movedMaskList i v ps).testBit q.val =
      ps.any (fun p => (bit i p || p == v) && move (stepMat i v) p == q) := by
  induction ps with
  | nil => simp [movedMaskList]
  | cons p ps ih =>
    rw [movedMaskList, Nat.testBit_or, List.any_cons, ih]
    cases h : (bit i p || p == v) with
    | false => simp [h]
    | true =>
      have hEq : decide ((move (stepMat i v) p).val = q.val) = (move (stepMat i v) p == q) := by
        by_cases he : move (stepMat i v) p = q
        · simp [he]
        · have hn : (move (stepMat i v) p).val ≠ q.val := fun h' => he (Fin.ext h')
          simp [he, hn]
      simp [h, Nat.testBit_two_pow, hEq]

def closedAt (i : Root) : Prop := ∀ v : Point,
    valid (stepMat i v) ∧
    roots[(dest i v).val]! = movedMaskList i v (List.finRange 15)
instance (i : Root) : Decidable (closedAt i) := inferInstanceAs (Decidable (∀ v : Point,
    valid (stepMat i v) ∧ roots[(dest i v).val]! = movedMaskList i v (List.finRange 15)))

-- Divide kernel reductions into 46 independent bounded checks.
private theorem close0 : closedAt 0 := by decide
private theorem close1 : closedAt 1 := by decide
private theorem close2 : closedAt 2 := by decide
private theorem close3 : closedAt 3 := by decide
private theorem close4 : closedAt 4 := by decide
private theorem close5 : closedAt 5 := by decide
private theorem close6 : closedAt 6 := by decide
private theorem close7 : closedAt 7 := by decide
private theorem close8 : closedAt 8 := by decide
private theorem close9 : closedAt 9 := by decide
private theorem close10 : closedAt 10 := by decide
private theorem close11 : closedAt 11 := by decide
private theorem close12 : closedAt 12 := by decide
private theorem close13 : closedAt 13 := by decide
private theorem close14 : closedAt 14 := by decide
private theorem close15 : closedAt 15 := by decide
private theorem close16 : closedAt 16 := by decide
private theorem close17 : closedAt 17 := by decide
private theorem close18 : closedAt 18 := by decide
private theorem close19 : closedAt 19 := by decide
private theorem close20 : closedAt 20 := by decide
private theorem close21 : closedAt 21 := by decide
private theorem close22 : closedAt 22 := by decide
private theorem close23 : closedAt 23 := by decide
private theorem close24 : closedAt 24 := by decide
private theorem close25 : closedAt 25 := by decide
private theorem close26 : closedAt 26 := by decide
private theorem close27 : closedAt 27 := by decide
private theorem close28 : closedAt 28 := by decide
private theorem close29 : closedAt 29 := by decide
private theorem close30 : closedAt 30 := by decide
private theorem close31 : closedAt 31 := by decide
private theorem close32 : closedAt 32 := by decide
private theorem close33 : closedAt 33 := by decide
private theorem close34 : closedAt 34 := by decide
private theorem close35 : closedAt 35 := by decide
private theorem close36 : closedAt 36 := by decide
private theorem close37 : closedAt 37 := by decide
private theorem close38 : closedAt 38 := by decide
private theorem close39 : closedAt 39 := by decide
private theorem close40 : closedAt 40 := by decide
private theorem close41 : closedAt 41 := by decide
private theorem close42 : closedAt 42 := by decide
private theorem close43 : closedAt 43 := by decide
private theorem close44 : closedAt 44 := by decide
private theorem close45 : closedAt 45 := by decide

theorem allClosed : ∀ i : Root, closedAt i := by
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close0
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close1
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close2
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close3
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close4
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close5
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close6
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close7
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close8
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close9
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close10
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close11
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close12
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close13
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close14
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close15
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close16
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close17
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close18
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close19
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close20
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close21
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close22
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close23
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close24
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close25
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close26
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close27
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close28
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close29
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close30
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close31
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close32
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close33
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close34
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close35
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close36
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close37
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close38
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close39
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close40
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close41
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close42
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close43
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close44
  rw [Fin.forall_fin_succ]
  refine ⟨?_, ?_⟩
  · exact close45
  exact Fin.forall_fin_zero.mpr trivial

theorem closureValid (i : Root) (v : Point) : valid (stepMat i v) := (allClosed i v).1

theorem closureMember (i : Root) (v q : Point) : bit (dest i v) q = movedMember i v q := by
  unfold bit movedMember
  rw [(allClosed i v).2, movedMaskSpec]

-- The action of a word of matrices, newest matrix first.
def act : List Nat → Point → Point
  | [], p => p
  | m::ms, p => move m (act ms p)

-- The closure theorem lifts to every finite support, without enumerating
-- 32768 supports in Lean. Matrices are linear over F2 by their XOR formula;
-- validity says that every nonzero vector has a nonzero image.
theorem everySupport (S : List Point) : ∃ (i : Root) (ms : List Nat),
    (∀ m ∈ ms, valid m) ∧
    ∀ q : Point, bit i q = true ↔ ∃ p ∈ S, act ms p = q := by
  induction S with
  | nil =>
    refine ⟨0, [], ?_, ?_⟩
    · simp
    · intro q
      have h : ∀ q : Point, bit 0 q = false := by decide
      simp [h q]
  | cons p S ih =>
    obtain ⟨i, ms, hv, he⟩ := ih
    let v := act ms p
    refine ⟨dest i v, stepMat i v :: ms, ?_, ?_⟩
    · intro m hm
      rcases List.mem_cons.mp hm with hm | hm
      · subst m
        exact closureValid i v
      · exact hv m hm
    · intro q
      rw [closureMember]
      simp only [movedMember, List.any_eq_true, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, List.mem_finRange, true_and]
      constructor
      · rintro ⟨r, hr, hq⟩
        rcases hr with hr | hr
        · obtain ⟨s, hs, hsr⟩ := (he r).mp hr
          exact ⟨s, List.mem_cons_of_mem p hs, by simpa [act, hsr] using hq⟩
        · subst r
          exact ⟨p, List.mem_cons_self, hq⟩
      · rintro ⟨s, hs, hsq⟩
        refine ⟨act ms s, ?_, hsq⟩
        rcases List.mem_cons.mp hs with hs | hs
        · subst s
          exact Or.inr rfl
        · exact Or.inl ((he _).mpr ⟨s,hs,rfl⟩)

-- Explicit Walsh sums. This uses the literal dot product on F2^4.
def pop (x : Nat) : Nat := ((List.range 15).filter (fun j => x.testBit j)).length
def dot (a v : Nat) : Bool := (pop (a &&& v)) % 2 == 1
def w (r s a : Nat) : Int :=
  ((List.range 15).map (fun p => if r.testBit p then
     (if s.testBit p == dot a (p+1) then (1 : Int) else -1) else 0)).foldl (· + ·) 0

def bound (i : Root) : Int :=
  if pop roots[i.val]! % 2 == 0 then 4 else if i.val == 28 || i.val == 40 then 5 else 3

theorem signsBound : ∀ (i : Root) (a : Fin 16),
    w roots[i.val]! signs[i.val]! a.val ≤ bound i := by decide

theorem specialRootMasks : roots[28]! = 1016 ∧ roots[40]! = 4091 := by decide

def imageMask (m r : Nat) : Nat :=
  ((List.range 15).map (fun p => if r.testBit p then 2^(mat m (p+1)-1) else 0)).foldl (· + ·) 0

theorem exceptionalNormalization : valid normalMaps[0]! ∧ valid normalMaps[1]! ∧
    imageMask normalMaps[0]! 1016 = 32512 ∧ imageMask normalMaps[1]! 4091 = 32752 := by decide

def repairSigns : Array Nat := #[256,512,768,2048,2304,2560,2816,112,112,112]
def repairSupport (i : Fin 10) : Nat := if i.val < 7 then 32512 else 32752
def repairPoint (i : Fin 10) : Nat := if i.val < 7 then i.val+1 else i.val-6
def repairCoef (i : Fin 10) : Int := if i.val == 6 then 2 else -2

theorem repairBound : ∀ (i : Fin 10) (a : Fin 16),
    w (repairSupport i) repairSigns[i.val]! a.val +
      (if dot a.val (repairPoint i) then -repairCoef i else repairCoef i) ≤ 3 := by decide

#print axioms closureValid
#print axioms closureMember
#print axioms everySupport
#print axioms signsBound
#print axioms specialRootMasks
#print axioms exceptionalNormalization
#print axioms repairBound
end C6Binary43
