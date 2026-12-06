import Std
namespace FiniteWitness39
set_option linter.unusedSimpArgs false

def Span : List Nat → Nat → Prop
  | [], y => y = 0
  | x::xs, y => Span xs y ∨ Span xs (y ^^^ x)

def Indep : List Nat → Prop
  | [] => True
  | x::xs => Indep xs ∧ ¬ Span xs x

def clear (x k y : Nat) : Nat := if y.testBit k then y ^^^ x else y

theorem clear_zero (x k : Nat) : clear x k 0 = 0 := by simp [clear]
theorem clear_xor (x k a b : Nat) : clear x k (a ^^^ b) = clear x k a ^^^ clear x k b := by
  unfold clear
  rw [Nat.testBit_xor]
  cases ha : a.testBit k <;> cases hb : b.testBit k <;>
    simp [ha, hb] <;> apply Nat.eq_of_testBit_eq <;> intro i <;>
    simp only [Nat.testBit_xor] <;>
    cases a.testBit i <;> cases b.testBit i <;> cases x.testBit i <;> decide

theorem span_clear (x k : Nat) (xs : List Nat) (y : Nat) (h : Span xs y) :
    Span (xs.map (clear x k)) (clear x k y) := by
  induction xs generalizing y with
  | nil => simp only [Span, List.map_nil] at h ⊢; rw [h, clear_zero]
  | cons a xs ih =>
    simp only [Span, List.map_cons] at h ⊢
    rcases h with h | h
    · exact Or.inl (ih y h)
    · exact Or.inr (by rw [← clear_xor]; exact ih (y ^^^ a) h)

theorem indep_of_map (x k : Nat) (xs : List Nat) (h : Indep (xs.map (clear x k))) :
    Indep xs := by
  induction xs with
  | nil => trivial
  | cons a xs ih =>
    simp only [List.map_cons, Indep] at h ⊢
    exact ⟨ih h.1, fun hs => h.2 (span_clear x k xs a hs)⟩

theorem clear_injective_on_span (x k : Nat) (xs : List Nat)
    (hi : Indep (xs.map (clear x k))) (y : Nat) (hs : Span xs y)
    (hy : clear x k y = 0) : y = 0 := by
  induction xs generalizing y with
  | nil => exact hs
  | cons a xs ih =>
    simp only [Span] at hs
    simp only [List.map_cons, Indep] at hi
    rcases hs with hs | hs
    · exact ih hi.1 y hs hy
    · have h := span_clear x k xs (y ^^^ a) hs
      rw [clear_xor, hy, Nat.zero_xor] at h
      exact False.elim (hi.2 h)

def independentFuel : Nat → List Nat → Bool
  | _, [] => true
  | 0, _::_ => false
  | k+1, x::xs => if x = 0 then false else independentFuel k (xs.map (clear x x.log2))

def independent (xs : List Nat) : Bool := independentFuel xs.length xs

theorem independentFuel_sound (k : Nat) (xs : List Nat)
    (h : independentFuel k xs = true) : Indep xs := by
  induction k generalizing xs with
  | zero => cases xs <;> simp [independentFuel, Indep] at h ⊢
  | succ k ih =>
    cases xs with
    | nil => trivial
    | cons x xs =>
      by_cases hx : x = 0
      · simp [independentFuel, hx] at h
      · simp only [independentFuel, if_neg hx] at h
        have hi := ih _ h
        refine ⟨indep_of_map x x.log2 xs hi, ?_⟩
        intro hs
        have hz : clear x x.log2 x = 0 := by simp [clear, Nat.testBit_log2 hx]
        exact hx (clear_injective_on_span x x.log2 xs hi x hs hz)

theorem independent_sound (xs : List Nat) (h : independent xs = true) : Indep xs :=
  independentFuel_sound xs.length xs h

-- Coefficients in F2 are represented by a same-length Boolean list.
def linComb : List Nat → List Bool → Nat
  | x::xs, b::bs => (if b then x else 0) ^^^ linComb xs bs
  | _, _ => 0

theorem linComb_span (xs : List Nat) (bs : List Bool)
    (hl : bs.length = xs.length) : Span xs (linComb xs bs) := by
  induction xs generalizing bs with
  | nil => simp [Span, linComb]
  | cons x xs ih =>
    cases bs with
    | nil => simp at hl
    | cons b bs =>
      have ht := ih bs (by simpa using hl)
      cases b with
      | false => exact Or.inl (by simpa [linComb] using ht)
      | true =>
        apply Or.inr
        simp only [linComb, if_true]
        rw [Nat.xor_comm x (linComb xs bs), Nat.xor_assoc, Nat.xor_self, Nat.xor_zero]
        exact ht

theorem indep_zero_coefficients (xs : List Nat) (bs : List Bool)
    (hi : Indep xs) (hl : bs.length = xs.length)
    (hz : linComb xs bs = 0) : bs.all (fun b => !b) = true := by
  induction xs generalizing bs with
  | nil => cases bs <;> simp_all
  | cons x xs ih =>
    cases bs with
    | nil => simp at hl
    | cons b bs =>
      have hl' : bs.length = xs.length := by simpa using hl
      rcases hi with ⟨hit, hin⟩
      cases b with
      | false => simpa [linComb] using ih bs hit hl' (by simpa [linComb] using hz)
      | true =>
        have hzero : x ^^^ linComb xs bs = 0 := by simpa [linComb] using hz
        have he : linComb xs bs = x := by
          calc
            linComb xs bs = x ^^^ (x ^^^ linComb xs bs) := by simp [← Nat.xor_assoc]
            _ = x := by rw [hzero, Nat.xor_zero]
        exact False.elim (hin (he ▸ linComb_span xs bs hl'))

theorem check_zero_coefficients (xs : List Nat) (bs : List Bool)
    (hc : independent xs = true) (hl : bs.length = xs.length)
    (hz : linComb xs bs = 0) : bs.all (fun b => !b) = true :=
  indep_zero_coefficients xs bs (independent_sound xs hc) hl hz

#print axioms check_zero_coefficients
#print axioms independent_sound


-- Exact binary polynomial arithmetic, low bit = constant coefficient.
def pdeg (a : Nat) : Nat := a.log2
def premFuel : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b => if a == 0 || b == 0 || pdeg a < pdeg b then a
      else premFuel k (a ^^^ (b <<< (pdeg a - pdeg b))) b
def prem (a b : Nat) : Nat := premFuel (pdeg a + 1) a b
def pgcdFuel : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b => if b == 0 then a else pgcdFuel k b (prem a b)
def pgcd (a b : Nat) : Nat := pgcdFuel (pdeg a + pdeg b + 3) a b
def squareFuel : Nat → Nat → Nat
  | 0, _ => 0
  | k+1, a => (a % 2) + 4 * squareFuel k (a >>> 1)
def psquare (a : Nat) : Nat := squareFuel (pdeg a + 1) a
def irredLoop (p : Nat) : Nat → Nat → Bool
  | 0, _ => true
  | k+1, x => let y := prem (psquare x) p
      pgcd p (y ^^^ 2) == 1 && irredLoop p k y
def irred (m p : Nat) : Bool := p % 2 == 1 && pdeg p == m && irredLoop p (m/2) 2

def spanList : List Nat → List Nat
  | [] => [0]
  | b::bs => let v := spanList bs; v ++ v.map (· ^^^ b)
def B : List Nat := [2181,2400,2673,657,1888]
def pairs : List (Nat × Nat) :=
  let S := spanList B
  S.flatMap fun b => (S.filter fun c => b != 0 && b < c && c < (b ^^^ c)).map fun c => (b,c)
def cols (n p b : Nat) : List Nat :=
  (List.range n).map fun i => prem (b <<< (2*i)) p

def pairCheck (m p : Nat) (bc : Nat × Nat) : Bool :=
  let n := (m-1)/2
  independent (cols n p bc.1 ++ cols n p bc.2)
def witnessCheck (m p : Nat) : Bool :=
  m % 2 == 1 && irred m p && pairs.all (pairCheck m p)

def records : List (Nat × Nat) := [
  (83,0x802d6e91f706ae677466d),
  (93,0x222d47d5dac9300903581fd9),
  (97,0x202062515fd0a66d30846ebd9),
  (99,0xa2380fcb3ad7d62d96c12b249),
  (101,0x2aa0b5341ce3a97072ff309109),
  (103,0xa2a151da6d4cbaae43655f1fd9),
  (107,0x8a1fe26df4a66973ab3bf38de6d),
  (109,0x2029e662d3f15b017bc7e882dad9),
  (111,0x8a020b14062078bc900d071f2bd9),
  (113,0x2226a4c343069e20e41d422ba6b49),
  (117,0x2aa9dc161dc6e5bb9fd1634da1d6d9),
  (121,0x22a2c1c4d65a09be717aecf4c9c13d9),
  (123,0xaabcb10c0327d2ec518c6ed573e2749),
  (127,0xa8a6c583e0797ebe8c62ee97f585bb6d),
  (129,0x222de0aff43a953840e91323777794f6d),
  (131,0x80883f50354bf3119870453e487710fd9),
  (137,0x22a82dc55c30bef93740ed55b841d40df6d),
  (139,0xa8a0a2b966517855c0eed5b21ace2872b6d),
  (141,0x2aa035fe078ef9f38a67146205348fec466d),
  (143,0x802471d5b0f0fe7b6edb84518a304196ddbd),
  (149,0x2a07b502a81119fe3e2468ae4a8969386332d9),
  (151,0xa82ffde2e73f4a5cc44a978579bf728868fb6d),
  (153,0x22a52558e585cd20a933451a36bc6632aedb099),
  (157,0x208d0d0681f9a3d39fe0a7edac707fd952cde9bd),
  (159,0xa29debfc09cb0e9e37442bd5ee162f9a69b8f099),
  (163,0x823cce245ae8a25d077ae3bd9c2d338202a7b83d9),
  (167,0xa227100302cf5ba63a8995645bcab01d9d95d69d99),
  (169,0x2aa3a4ad284ec95b45bb9ae9589474f8b3720c26c09),
  (171,0xaa3abf7e05d6b7ea33460ea77fa793fa05f0019602d),
  (173,0x202171dc68758e0eddb3aaa6c72a02d02513945bfa6d),
  (177,0x222b50deace1bbeb48b7636de6e84c2076609401de26d),
  (179,0xa08609e4a9d16c48d9b5d982e6d56c157c0fe84691f6d),
  (181,0x2aa6b202dbee7431323fa0ec20cda833e792de8fdca009),
  (183,0xaa335da4a86453c6b23dc586d62b36bbd1ab54640ae02d),
  (187,0xa887fff0d98bc0ac79347ec02aca858ae94816885008fd9),
  (191,0x822b8f45b7a6867dab3e5b2472448105da4ca2bb28270efd),
  (193,0x2a262a5e04b95835c71be2dc2de9855c5ec44ac41c88a68bd),
  (197,0x288c442a0ebb8a918ae177288e66e72273697791a8479d0ad9),
  (199,0xa033702fea84677e4fa454125965ed43ee026d2aa2b10867d9),
  (201,0x202ffab0541cf64183b7ba5d082953d828e6290e87130621899),
  (207,0x80b9f3c631bad70e5c4493f41ac3a7db1d039cfb46f5cab8b509),
  (209,0x200b27e195d6d0d4668526eaed53136d6062ab2a494381904a2d9),
  (211,0x82a98fe0297f0cd8c61f3fb769713698fc108e6fa380e18ae0349),
  (213,0x28297d207b0409f10af586de4c2afc9e3e26dc8ca5f6d22a1656d9),
  (219,0x8a19ce46f7327c0c8c1af3dbccef0a135b45acf749c62e11141b02d),
  (221,0x22263d3b15e8645a64fdb057712110a8006a320084e7b472a0015efd),
  (223,0xa823455bfc5eab895e3cc16d9003785d5c5c7c2adbf7c11d18d48409),
  (227,0x8a3d72ba743c7a636453c204b2e2d3870eb50489319817e9c604f0109),
  (229,0x20a658e32cc2097c4d97053eb1627b48c3ffead7be8428b51994025fd9),
  (233,0x2822364673db6daa45acb795ad4fcf25c038fb443af4d1b4d19c40e68bd),
  (237,0x28adc1f120d8f58dcb12390b4229310cc41d3437d44f1d89bfa4b0002bfd),
  (239,0x8020408974fb114fcfc89c4fd86976bf824a9c485e768833d97f460a5809),
  (241,0x288c98fac79b986c00615c56ec78cfde716a3950735b71f6bd3f5bbacae49),
  (243,0x802330f6128d6d5bb07790fd6019e45a505eb0af34f9996b52e230241f249),
  (247,0xa23a159f350de74e4f1551ea7f4ec44c5b20787b1a32d6bcea4c410100b8bd),
  (249,0x2001714254ba7e0a609269850e9e5149d9bab7dafe8d6dcc8fecb9648c00409),
  (251,0xa805dfa8c77ce8bbb1e7388fea7e01df16665e785ad0559c37b40d8860bc649),
  (253,0x288148229eee3fb256e73203807c1b6f4f8ee0fcf613c437c2b45cb80e381e6d),
  (257,0x28857fac62fc0dbb0a5cd318de05fd9f0ec6580d1d65a64ee3cb5494455c6612d),
  (261,0x28ae041a8f95d8491ae99939ef37d4073f62b6c28349c0ad9f064044707a6984bd),
  (263,0xa82bee192ed220cfccd8d3f5819c7a34529ca092b4f803733d0f8c722cc51460bd),
  (267,0x8804949dd70abee10998612543d9502a4f8332bab96e12843162284a475cff71899),
  (269,0x2a8b71a3485052706ef9c974e77382c9246982821900460acace83299c2842cfe2d9),
  (271,0xaa89d7d396e413438769633245848a4537a87fc4cc95ca388cddabd570d2e481d42d),
  (277,0x20a95d75cf26a8d606a881aa834a1c0769668c56a667d23056f19b2f43d331956887fd),
  (279,0xa8a79dbceae9339f3a7c4301465acf14d5f14d4caad766e8f18723e4c20d4902208c2d),
  (281,0x2223505172afb49c8012ed182dc914dbf9291deb6dfd86fcd68fcf41c4816d50337b009),
  (283,0x80154c45f575681c4018dd3e2928615de61bc9fdfe22749c77062dabf301c498b7afc09),
  (289,0x200ea4f1d1643b13ab7f105da80035961ce7a0df615fdf905c7139c68013bf4cb2cc4976d),
  (291,0xa03997331b636ee1ed269f357f7873cfbd98895b03b26cc01ea4b6b27c4924071cc470409),
  (293,0x2a093b5239421d816f8a43e5cf3f46c320c0b271a4821a10cc30fa9d1703b808e11e5b0409),
  (297,0x2804c86c8048f3c93b1c8760c466d78349ffa2bcb9b215a8505b4dcc283b067d82397be72d9),
  (299,0x8a9e4e035cb68afd6108ce376f761153ec88cdd286d4fcbcfe5f131605024bd83900f1f8f49),
  (303,0x8202fde4394fa2e26dcdc56518cf91c1d37fc2608a6eac74a989e7995482378c371846db1809),
  (307,0x8a0e3e4bc48238b47d9c3ce0f3d7589a164f95e36a25cd4de4eafbe070798786d4a2e3621202d),
  (309,0x2a8d76c634de4f8ac7fc70556d0c44a66dac1537a5e070723f3d81624ab36010f6b166578a726d),
  (311,0x8804718fff2e02ca4b1277ee241f2c69c48886b61ec2a252788cfa0681048181164664e719d199),
  (313,0x280d2cf61d2cfaa73b03e125a5eb137805984107a1672fdce4d32c12790659c4814df75325bb099),
  (317,0x22aa004c17956b4256b7b1f3669a81bb4613ceb07e82e97fc2aa793083305e907d30d39864be1ad9),
  (319,0x8a1cc10b49ef0818e6d7bc4ac84a85d6500e2ef9e138a3a243f5d9706674031cc8a2dd82b3df692d),
  (321,0x2aa6c7176c530e461d19b1f1a9506822fbe2e17597befe1cab066889a31ba81210a93d1d4392f612d),
  (323,0xa8b9166578ffea9db381e9fd3c089a4cdf555a08b0174e11da504ad9852c08f178197613b46520d09),
  (327,0xa0bca6949661fb1cd74ab3e9b3469e1913da213d4c32fcfda28999b408d056bfb03c65a42bf8697099),
  (331,0xa0b762dc5ba3bf0594f8d0b32ac2f962bf6023da8a3bf3a6333b6d5155b59faf1c9a2d503c4c65bb36d),
  (333,0x228568de6518120c84f0fd011900c5ed854485090ed529f482fe7f5b5a29ff5c2160496bed929ada69bd),
  (337,0x2206bfcd767e9f7ef0b12d2da81599a943de78373c7e98ad5fa0c228333f5f146fd9188a677ef97770fd9),
  (339,0xaa339d69ff90e70ce39d0f4bfde4a54cad2faa029cfe6efd1e1399b0ab1745ef098f3f42030292a85bc99),
  (341,0x28af90fabdcc154b3f374aed0fb1640340fc4bfdab548239d04faeb271e94e2a638be8425a94e6003686fd),
  (347,0xa2393411a789566dd76f46c537846548edee71f9ee3ea7029de0ef2caf2cbe55eb7419e18cee54b0a2968bd),
  (349,0x2027b516dbe486ab70128482e1aa5a102e1994cf139916ae1636bd15585c359569245943c4a7c67b2c886749),
  (351,0xa828561128d8197f1b19eef0275595473b31311ecc4e84c242b14310d6bb14e6e3830df91410173da1fdfc09),
  (353,0x2a02ef42af4add5f8135f2e5a4abd9fdedec1d67fbfd04cec771657aea0cf04a36bea7785cdb2784b47c60499),
  (359,0x8082c46bec55fae9be9d8c3276bc789a62094ee2201e667cd5986981322b2d3e7c1b911e49ca572554de16c899),
  (361,0x2aa32843fb36e4dfcdc4b378c0bd1f010645bf30c5899c152c38aa568b2c903e1df18981bbba6c709eaa8585809),
  (363,0x82b09e7f98af31d49ad372bbf205d03735f084263b153f5762fcd60c03316d64ddf94e5c838d601f18005e58a49)
]

def coverage : Bool := (List.range 364).all fun m =>
  if m ≥ 91 && m%2 == 1 && m%5 != 0 && m%7 != 0 then records.any (fun r => r.1 == m) else true

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem table_shape : records.length = 95 ∧ coverage = true ∧
    (spanList B).eraseDups.length = 32 ∧ pairs.length = 155 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_witnesses : records.all (fun r => witnessCheck r.1 r.2) = true := by native_decide

-- The computed pair-rank test implies an actual no-nonzero-F2-combination statement.
theorem every_pair_independent (r : Nat × Nat) (hr : r ∈ records)
    (bc : Nat × Nat) (hb : bc ∈ pairs) :
    Indep (cols ((r.1-1)/2) r.2 bc.1 ++ cols ((r.1-1)/2) r.2 bc.2) := by
  have hw := List.all_eq_true.mp finite_witnesses r hr
  simp only [witnessCheck, Bool.and_eq_true] at hw
  exact independent_sound _ (List.all_eq_true.mp hw.2 bc hb)

#print axioms table_shape
#print axioms finite_witnesses
#print axioms every_pair_independent
end FiniteWitness39
