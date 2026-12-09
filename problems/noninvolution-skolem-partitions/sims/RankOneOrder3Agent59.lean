import Std

set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace Prescribed59

-- Mixed-radix encoding: all residues are their canonical nonnegative integers.
def cardinal (ms : List Nat) : Nat := ms.prod

def decode : List Nat → Nat → List Nat
  | [], _ => []
  | m :: ms, x => (x / cardinal ms % m) :: decode ms x

def encode : List Nat → List Nat → Nat
  | m :: ms, a :: as => a % m * cardinal ms + encode ms as
  | _, _ => 0

def inverse (ms : List Nat) (x : Nat) : Nat :=
  encode ms ((ms.zip (decode ms x)).map fun (m,a) => (m - a) % m)

def coordSum (ms : List Nat) (t : List Nat) : Bool :=
  (ms.zipIdx).all fun (m,j) => (t.map fun x => (decode ms x)[j]!).sum % m == 0

def labels (ms : List Nat) (ts : List (List Nat)) : List Nat :=
  ts.flatten.flatMap fun x => [x, inverse ms x]

def check (ms : List Nat) (ts : List (List Nat)) (target : Nat → Bool) : Bool :=
  ms.all (fun m => m > 0) &&
  ts.all (fun t => t.length == 3 && t.all (fun x => x < cardinal ms) && coordSum ms t) &&
  (labels ms ts).all (fun x => x < cardinal ms && x != inverse ms x) &&
  ((labels ms ts).isPerm ((List.range (cardinal ms)).filter target))

/-- Exact source semantics for the finite relative witnesses: every triple
    sums to zero, no self-inverse label occurs, and each required residue
    appears exactly once across all sixes, with no excluded residue appearing. -/
def Relative (ms : List Nat) (ts : List (List Nat)) (target : Nat → Bool) : Prop :=
  (∀ m ∈ ms, 0 < m) ∧
  (∀ t ∈ ts, t.length = 3 ∧ (∀ x ∈ t, x < cardinal ms) ∧ coordSum ms t = true) ∧
  (∀ x ∈ labels ms ts, x < cardinal ms ∧ x ≠ inverse ms x) ∧
  (∀ x, x < cardinal ms → (labels ms ts).count x = if target x then 1 else 0)

theorem check_sound (ms : List Nat) (ts : List (List Nat)) (target : Nat → Bool)
    (h : check ms ts target = true) : Relative ms ts target := by
  simp only [check, Bool.and_eq_true, List.all_eq_true, beq_iff_eq, bne_iff_ne, decide_eq_true_eq] at h
  obtain ⟨⟨⟨hm, ht⟩, hl⟩, hc⟩ := h
  refine ⟨hm, ?_, hl, ?_⟩
  · intro t hmem
    have H := ht t hmem
    exact ⟨H.1.1,H.1.2,H.2⟩
  · intro x hx
    have hp := List.isPerm_iff.mp hc
    rw [hp.count_eq x]
    by_cases htx : target x = true
    · rw [List.count_filter htx, List.count_range, if_pos hx]
      simp [htx]
    · have hfx : target x = false := by cases h : target x <;> simp_all
      have hm : x ∉ (List.range (cardinal ms)).filter target := by
        simp [List.mem_filter, hfx]
      rw [List.count_eq_zero_of_not_mem hm]
      simp [hfx]

-- Integral labels in C3 x Z; the integer sum is checked before any reduction.
def intInv (x : Nat × Int) : Nat × Int := ((3-x.1)%3,-x.2)
def intLabels (ts : List (List (Nat × Int))) : List (Nat × Int) :=
  ts.flatten.flatMap fun x => [x,intInv x]
def interval (m : Nat) : List (Nat × Int) :=
  (List.range 3).flatMap fun a => ((List.range (2*m+1)).filter (· != m)).map fun (b : Nat) => (a,Int.ofNat b - Int.ofNat m)
def intSum (t : List (Nat × Int)) : Bool :=
  ((t.map Prod.fst).sum % 3 == 0) && ((t.map Prod.snd).sum == 0)
def intCheck (m : Nat) (ts : List (List (Nat × Int))) : Bool :=
  ts.all (fun t => t.length == 3 && intSum t) &&
  (intLabels ts).all (fun x => (interval m).contains x) &&
  (interval m).all (fun x => (intLabels ts).count x == 1)
def IntRelative (m : Nat) (ts : List (List (Nat × Int))) : Prop :=
  (∀ t ∈ ts, t.length = 3 ∧ intSum t = true) ∧
  (∀ x ∈ intLabels ts, x ∈ interval m) ∧
  (∀ x ∈ interval m, (intLabels ts).count x = 1)
theorem int_sound (m : Nat) (ts : List (List (Nat × Int)))
    (h : intCheck m ts = true) : IntRelative m ts := by
  simp only [intCheck, Bool.and_eq_true, List.all_eq_true, beq_iff_eq, List.contains_iff_mem] at h
  exact ⟨h.1.1,h.1.2,h.2⟩

-- Parity conditions for the two cyclic relative constructions.
theorem extendedAdmissible (L : Nat) (hL : L ≥ 1) :
  ((L%2=1 ∧ ((L-1)%4=0 ∨ (L-1)%4=1)) ∨
   (L%2=0 ∧ ((L-1)%4=2 ∨ (L-1)%4=3))) ↔ (L%4=0 ∨ L%4=1) := by omega

theorem cycle3Parity (L : Nat) (hL : L ≥ 1) :
    ((if L%2=0 then (9*L)/2 else (9*L-3)/2)%2=0) ↔ (L%4=0 ∨ L%4=3) := by split <;> omega

theorem cycleParity (L : Nat) (hL : L ≥ 1) :
    ((if L%2=0 then (3*L)/2 else (3*L-3)/2)%2=0) ↔ (L%4=0 ∨ L%4=1) := by split <;> omega

theorem langfordAdmissible (L : Nat) (hL : L ≥ 20) (h : L%4=0 ∨ L%4=3) :
    L-3 ≥ 17 ∧ ((L-3)%4=0 ∨ (L-3)%4=1) ∧ 9+3*(L-3)-1=3*L-1 := by omega

theorem smallCycleCases (L : Nat) (hL : 0 < L) (h : L%4=0 ∨ L%4=3) (hsmall : L < 20) :
    L=3 ∨ L=4 ∨ L=7 ∨ L=8 ∨ L=11 ∨ L=12 ∨ L=15 ∨ L=16 ∨ L=19 := by omega

-- The two available order-three labels in C9 leave inverse classes 1,2,4.
-- No choice of signs for those representatives has sum zero modulo 9.
theorem cyclicNineImpossible : ∀ a b c : Fin 2,
    (((if a.val=0 then 1 else 8)+(if b.val=0 then 2 else 7)+(if c.val=0 then 4 else 5)) % 9 : Nat) ≠ 0 := by decide

def I8 : List (List (Nat × Int)) := [[(0,-8), (2,5), (1,3)], [(0,-1), (2,8), (1,-7)], [(0,-6), (2,2), (1,4)], [(0,-3), (2,-5), (1,8)], [(0,-4), (2,3), (1,1)], [(0,-2), (2,6), (1,-4)], [(0,-7), (2,1), (1,6)], [(0,-5), (2,-2), (1,7)]]
theorem interval8 : IntRelative 8 I8 := int_sound _ _ (by decide)

def cycle3_ms : List Nat := [3, 18]
def cycle3_triples : List (List Nat) := [[2, 19, 51], [22, 33, 35], [26, 30, 34], [5, 24, 43], [3, 20, 49], [4, 28, 40], [1, 7, 10], [6, 25, 41]]
def cycle3_target : Nat → Bool := fun x => x % 18 != 0 && x % 18 != 9
theorem cycle3 : Relative cycle3_ms cycle3_triples cycle3_target := check_sound _ _ _ (by decide)

def cycle4_ms : List Nat := [3, 24]
def cycle4_triples : List (List Nat) := [[2, 5, 17], [28, 29, 39], [6, 40, 50], [1, 25, 70], [8, 35, 53], [9, 33, 54], [30, 32, 34], [3, 44, 49], [11, 27, 58], [4, 37, 55], [10, 65, 45]]
def cycle4_target : Nat → Bool := fun x => x % 24 != 0 && x % 24 != 12
theorem cycle4 : Relative cycle4_ms cycle4_triples cycle4_target := check_sound _ _ _ (by decide)

def cycle7_ms : List Nat := [3, 42]
def cycle7_triples : List (List Nat) := [[3, 15, 24], [19, 49, 100], [2, 12, 28], [4, 46, 118], [1, 78, 89], [11, 56, 101], [57, 71, 82], [9, 55, 104], [10, 52, 106], [17, 121, 72], [51, 58, 59], [43, 44, 81], [5, 65, 98], [8, 75, 85], [7, 123, 80], [16, 53, 99], [6, 60, 102], [61, 73, 76], [13, 120, 77], [20, 54, 94]]
def cycle7_target : Nat → Bool := fun x => x % 42 != 0 && x % 42 != 21
theorem cycle7 : Relative cycle7_ms cycle7_triples cycle7_target := check_sound _ _ _ (by decide)

def cycle8_ms : List Nat := [3, 48]
def cycle8_triples : List (List Nat) := [[6, 54, 132], [1, 88, 103], [11, 142, 87], [2, 78, 112], [71, 77, 92], [3, 73, 116], [57, 67, 68], [19, 74, 99], [16, 66, 110], [17, 69, 106], [20, 129, 91], [7, 51, 134], [10, 49, 133], [9, 12, 27], [8, 56, 128], [22, 139, 79], [13, 70, 109], [4, 14, 30], [65, 81, 94], [23, 61, 108], [55, 62, 75], [15, 140, 85], [5, 90, 97]]
def cycle8_target : Nat → Bool := fun x => x % 48 != 0 && x % 48 != 24
theorem cycle8 : Relative cycle8_ms cycle8_triples cycle8_target := check_sound _ _ _ (by decide)

def cycle11_ms : List Nat := [3, 66]
def cycle11_triples : List (List Nat) := [[6, 29, 31], [69, 73, 122], [3, 19, 44], [2, 79, 183], [1, 127, 136], [74, 80, 110], [97, 113, 120], [18, 105, 141], [28, 101, 135], [94, 106, 130], [67, 83, 114], [12, 109, 143], [11, 87, 166], [9, 93, 162], [20, 70, 174], [5, 8, 53], [27, 104, 133], [16, 108, 140], [7, 119, 138], [24, 76, 164], [15, 21, 30], [4, 92, 168], [88, 117, 125], [10, 68, 186], [84, 89, 91], [14, 71, 179], [17, 86, 161], [107, 111, 112], [32, 182, 116], [25, 187, 118], [26, 189, 115], [23, 72, 169]]
def cycle11_target : Nat → Bool := fun x => x % 66 != 0 && x % 66 != 33
theorem cycle11 : Relative cycle11_ms cycle11_triples cycle11_target := check_sound _ _ _ (by decide)

def cycle12_ms : List Nat := [3, 72]
def cycle12_triples : List (List Nat) := [[6, 23, 43], [34, 201, 125], [3, 19, 50], [2, 81, 205], [1, 138, 149], [77, 98, 113], [30, 214, 116], [28, 196, 136], [33, 184, 143], [10, 119, 159], [18, 88, 182], [11, 208, 141], [8, 101, 179], [13, 78, 197], [9, 121, 158], [15, 90, 183], [24, 73, 191], [16, 112, 160], [114, 120, 126], [17, 115, 156], [14, 93, 181], [7, 95, 186], [25, 212, 123], [4, 118, 166], [12, 84, 192], [20, 111, 157], [26, 194, 140], [32, 103, 153], [5, 137, 146], [85, 86, 117], [31, 79, 178], [75, 89, 124], [35, 99, 154], [21, 206, 133], [27, 100, 161]]
def cycle12_target : Nat → Bool := fun x => x % 72 != 0 && x % 72 != 36
theorem cycle12 : Relative cycle12_ms cycle12_triples cycle12_target := check_sound _ _ _ (by decide)

def cycle15_ms : List Nat := [3, 90]
def cycle15_triples : List (List Nat) := [[6, 98, 256], [2, 166, 192], [20, 152, 188], [42, 238, 170], [4, 149, 207], [3, 131, 226], [44, 127, 189], [95, 103, 162], [110, 165, 175], [21, 92, 247], [140, 146, 164], [18, 259, 173], [136, 147, 167], [8, 22, 60], [102, 114, 144], [11, 94, 255], [10, 108, 242], [13, 28, 49], [23, 133, 204], [25, 264, 161], [12, 107, 241], [31, 112, 217], [35, 123, 202], [1, 99, 260], [7, 148, 205], [37, 117, 206], [93, 130, 137], [36, 251, 163], [132, 139, 179], [38, 121, 201], [125, 151, 174], [9, 17, 64], [15, 126, 219], [16, 160, 184], [40, 232, 178], [27, 115, 218], [5, 124, 231], [33, 240, 177], [14, 97, 249], [29, 116, 215], [24, 32, 34], [39, 254, 157], [19, 150, 191], [43, 269, 138]]
def cycle15_target : Nat → Bool := fun x => x % 90 != 0 && x % 90 != 45
theorem cycle15 : Relative cycle15_ms cycle15_triples cycle15_target := check_sound _ _ _ (by decide)

def cycle16_ms : List Nat := [3, 96]
def cycle16_triples : List (List Nat) := [[12, 107, 265], [3, 171, 210], [37, 135, 212], [108, 131, 145], [7, 153, 224], [1, 138, 245], [42, 251, 187], [45, 280, 155], [113, 177, 190], [18, 32, 46], [142, 168, 170], [19, 281, 180], [15, 122, 247], [20, 127, 237], [5, 161, 218], [23, 106, 255], [6, 21, 69], [40, 151, 193], [22, 124, 238], [10, 173, 201], [38, 105, 241], [26, 156, 202], [30, 111, 243], [35, 123, 226], [4, 163, 217], [29, 272, 179], [44, 118, 222], [31, 121, 232], [100, 109, 175], [39, 125, 220], [41, 254, 185], [25, 134, 225], [11, 154, 219], [34, 150, 200], [43, 248, 189], [2, 115, 267], [13, 97, 274], [8, 286, 186], [101, 114, 169], [126, 176, 178], [36, 256, 188], [28, 120, 236], [9, 24, 63], [17, 140, 227], [47, 102, 235], [14, 285, 181], [16, 116, 252]]
def cycle16_target : Nat → Bool := fun x => x % 96 != 0 && x % 96 != 48
theorem cycle16 : Relative cycle16_ms cycle16_triples cycle16_target := check_sound _ _ _ (by decide)

def cycle19_ms : List Nat := [3, 114]
def cycle19_triples : List (List Nat) := [[2, 31, 81], [137, 210, 223], [21, 333, 216], [135, 211, 224], [13, 174, 269], [26, 166, 264], [54, 143, 259], [30, 184, 242], [118, 162, 176], [32, 183, 241], [6, 147, 303], [48, 305, 217], [29, 320, 221], [23, 38, 53], [42, 315, 213], [14, 163, 279], [15, 190, 251], [45, 159, 252], [50, 132, 274], [3, 122, 331], [24, 148, 284], [9, 35, 70], [5, 191, 260], [131, 160, 165], [34, 178, 244], [41, 154, 261], [1, 155, 300], [175, 194, 201], [4, 340, 226], [7, 117, 332], [12, 130, 314], [28, 40, 46], [27, 336, 207], [55, 164, 237], [19, 43, 52], [36, 173, 247], [51, 119, 286], [16, 206, 234], [39, 328, 203], [49, 144, 263], [11, 188, 257], [18, 180, 258], [145, 200, 225], [8, 161, 287], [47, 134, 275], [20, 330, 220], [157, 186, 227], [22, 127, 307], [25, 115, 316], [37, 152, 267], [10, 158, 288], [56, 306, 208], [17, 129, 310], [167, 185, 218], [121, 133, 202], [138, 139, 179]]
def cycle19_target : Nat → Bool := fun x => x % 114 != 0 && x % 114 != 57
theorem cycle19 : Relative cycle19_ms cycle19_triples cycle19_target := check_sound _ _ _ (by decide)

def high2_ms : List Nat := [2, 3, 9]
def high2_triples : List (List Nat) := [[1, 13, 22], [15, 36, 39], [4, 53, 42], [9, 11, 16], [10, 34, 46], [2, 41, 47], [17, 32, 50], [12, 35, 52]]
def high2_target : Nat → Bool := fun x => x % 27 / 9 != 0 || x % 9 % 3 != 0
theorem high2 : Relative high2_ms high2_triples high2_target := check_sound _ _ _ (by decide)

def high4_ms : List Nat := [4, 3, 9]
def high4_triples : List (List Nat) := [[10, 31, 103], [37, 39, 68], [2, 13, 21], [45, 46, 80], [9, 56, 79], [1, 43, 100], [47, 51, 73], [32, 38, 74], [16, 35, 102], [14, 36, 94], [17, 59, 77], [4, 48, 92], [12, 63, 69], [28, 34, 55], [49, 53, 78], [11, 29, 104]]
def high4_target : Nat → Bool := fun x => x % 27 / 9 != 0 || x % 9 % 3 != 0
theorem high4 : Relative high4_ms high4_triples high4_target := check_sound _ _ _ (by decide)

def oddRelative_ms : List Nat := [3, 9]
def oddRelative_triples : List (List Nat) := [[10, 19, 7], [11, 20, 5], [13, 22, 1]]
def oddRelative_target : Nat → Bool := fun x => x % 9 % 3 != 0
theorem oddRelative : Relative oddRelative_ms oddRelative_triples oddRelative_target := check_sound _ _ _ (by decide)

def baseEven_ms : List Nat := [2, 3, 3]
def baseEven_triples : List (List Nat) := [[5, 12, 13], [4, 10, 16]]
def baseEven_target : Nat → Bool := fun x => x % 9 != 0 && !(x == 1 || x == 2 || x == 3 || x == 6)
theorem baseEven : Relative baseEven_ms baseEven_triples baseEven_target := check_sound _ _ _ (by decide)

def baseOdd_ms : List Nat := [3, 3]
def baseOdd_triples : List (List Nat) := [[1, 4, 7]]
def baseOdd_target : Nat → Bool := fun x => x % 3 != 0
theorem baseOdd : Relative baseOdd_ms baseOdd_triples baseOdd_target := check_sound _ _ _ (by decide)

end Prescribed59
#print axioms Prescribed59.check_sound
#print axioms Prescribed59.int_sound
#print axioms Prescribed59.extendedAdmissible
#print axioms Prescribed59.cycle3Parity
#print axioms Prescribed59.cycleParity
#print axioms Prescribed59.langfordAdmissible
#print axioms Prescribed59.smallCycleCases
#print axioms Prescribed59.cyclicNineImpossible
#print axioms Prescribed59.interval8
#print axioms Prescribed59.cycle3
#print axioms Prescribed59.cycle4
#print axioms Prescribed59.cycle7
#print axioms Prescribed59.cycle8
#print axioms Prescribed59.cycle11
#print axioms Prescribed59.cycle12
#print axioms Prescribed59.cycle15
#print axioms Prescribed59.cycle16
#print axioms Prescribed59.cycle19
#print axioms Prescribed59.high2
#print axioms Prescribed59.high4
#print axioms Prescribed59.oddRelative
#print axioms Prescribed59.baseEven
#print axioms Prescribed59.baseOdd
