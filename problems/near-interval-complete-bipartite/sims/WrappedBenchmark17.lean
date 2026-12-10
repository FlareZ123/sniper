import Std

set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace WrappedBenchmark17

-- Exactly the proper near-interval matrix formulation of Problem 6.5.
def NearColoring (m n t : Nat) (A : Fin m → Fin n → Nat) : Prop :=
  (∀ i j, A i j < t) ∧
  (∀ i, Function.Injective (A i)) ∧
  (∀ j, Function.Injective (fun i => A i j)) ∧
  (∀ i j k, A i j < A i k + (n+1)) ∧
  (∀ j i k, A i j < A k j + (m+1)) ∧
  (∀ c : Fin t, ∃ i j, A i j = c.val)

-- Five row groups and eight column groups, each of size twenty.
def data : List (List Nat) := [
  [36, 37, 38, 39, 40, 43, 44, 45, 46, 48, 49, 50, 51, 52, 54, 55, 56, 57, 58, 64],
  [59, 60, 61, 62, 63, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 84, 89, 91],
  [99, 100, 101, 102, 103, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 116, 117, 118, 131, 133],
  [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 34, 35],
  [119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 132, 134, 138, 145, 146, 154, 156, 160],
  [135, 136, 137, 139, 140, 141, 142, 143, 144, 147, 148, 149, 150, 151, 152, 153, 155, 157, 158, 159],
  [18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 41, 42, 47, 53],
  [78, 79, 80, 81, 82, 83, 85, 86, 87, 88, 90, 92, 93, 94, 95, 96, 97, 98, 104, 115],
  [41, 47, 53, 59, 60, 61, 62, 63, 65, 66, 67, 68, 69, 70, 73, 74, 76, 78, 90, 96],
  [64, 77, 79, 80, 81, 82, 83, 85, 86, 87, 88, 92, 93, 94, 95, 97, 98, 100, 105, 113],
  [104, 115, 119, 120, 122, 123, 124, 125, 126, 127, 129, 130, 132, 139, 140, 148, 149, 155, 157, 173],
  [18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 42, 52, 54, 56],
  [131, 133, 135, 136, 137, 141, 142, 143, 144, 147, 150, 151, 152, 153, 158, 159, 162, 167, 174, 175],
  [134, 138, 145, 146, 154, 156, 160, 161, 163, 164, 165, 166, 168, 169, 170, 171, 172, 176, 177, 178],
  [34, 35, 36, 37, 38, 39, 40, 43, 44, 45, 46, 48, 49, 50, 51, 55, 57, 58, 71, 72],
  [84, 89, 91, 99, 101, 102, 103, 106, 107, 108, 109, 110, 111, 112, 114, 116, 117, 118, 121, 128],
  [42, 71, 72, 75, 79, 80, 81, 82, 83, 84, 85, 86, 87, 89, 91, 92, 95, 97, 98, 100],
  [78, 90, 96, 99, 101, 102, 103, 104, 106, 107, 108, 109, 110, 111, 112, 114, 115, 116, 117, 118],
  [121, 128, 134, 135, 138, 141, 142, 143, 144, 145, 146, 150, 151, 152, 153, 156, 158, 166, 177, 190],
  [37, 38, 39, 40, 41, 43, 44, 45, 46, 47, 48, 49, 50, 51, 53, 55, 57, 58, 65, 76],
  [139, 140, 148, 149, 155, 157, 161, 163, 164, 165, 168, 169, 170, 171, 172, 176, 178, 182, 183, 193],
  [162, 167, 173, 174, 175, 179, 180, 181, 184, 185, 186, 187, 188, 189, 191, 192, 194, 195, 196, 197],
  [52, 54, 56, 59, 60, 61, 62, 63, 64, 66, 67, 68, 69, 70, 73, 74, 77, 88, 93, 94],
  [105, 113, 119, 120, 122, 123, 124, 125, 126, 127, 129, 130, 131, 132, 133, 136, 137, 147, 154, 159],
  [88, 93, 94, 99, 101, 102, 103, 104, 105, 106, 107, 108, 109, 112, 114, 115, 116, 117, 118, 128],
  [119, 120, 121, 122, 123, 124, 125, 126, 127, 129, 130, 131, 132, 133, 136, 138, 141, 150, 153, 157],
  [137, 147, 154, 159, 160, 162, 165, 167, 168, 170, 171, 172, 174, 175, 176, 178, 185, 186, 188, 197],
  [59, 60, 61, 62, 63, 64, 66, 67, 68, 69, 70, 71, 72, 73, 77, 82, 84, 87, 98, 100],
  [166, 173, 177, 179, 180, 181, 184, 187, 189, 191, 192, 194, 195, 196, 199, 215, 216, 217, 218, 219],
  [182, 183, 190, 193, 198, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214],
  [65, 75, 76, 78, 79, 80, 81, 83, 85, 86, 89, 90, 91, 92, 95, 96, 97, 110, 111, 113],
  [134, 135, 139, 140, 142, 143, 144, 145, 146, 148, 149, 151, 152, 155, 156, 158, 161, 163, 164, 169],
  [77, 110, 111, 113, 119, 120, 121, 122, 123, 124, 125, 126, 127, 129, 130, 131, 132, 133, 135, 136],
  [128, 134, 137, 139, 140, 142, 143, 144, 145, 146, 147, 148, 149, 151, 152, 154, 155, 156, 158, 159],
  [161, 163, 164, 169, 179, 180, 181, 182, 183, 184, 187, 189, 191, 192, 193, 194, 195, 196, 198, 199],
  [74, 75, 78, 79, 80, 81, 83, 85, 86, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 99],
  [185, 186, 188, 190, 197, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214],
  [215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234],
  [82, 84, 87, 98, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 112, 114, 115, 116, 117, 118],
  [138, 141, 150, 153, 157, 160, 162, 165, 166, 167, 168, 170, 171, 172, 173, 174, 175, 176, 177, 178]
]

def block (i j : Nat) : List Nat := data.getD (i*8+j) []
def B (i j k : Nat) : Nat := (block i j).getD k 0

def rowPal (i : Nat) : List Nat := (List.range 8).flatMap (block i)
def colPal (j : Nat) : List Nat := (List.range 5).flatMap (fun i => block i j)
def rowStart (i : Nat) : Nat := [0,18,37,59,74].getD i 0
def colStart (j : Nat) : Nat := [36,59,99,0,119,134,18,78].getD j 0
def rowHole (i : Nat) : Nat := [77,75,160,74,76].getD i 0
def colHole (j : Nat) : Nat := [134,135,136,36,198,199,99,100].getD j 0
def rowTarget (i : Nat) : List Nat := (List.range' (rowStart i) 161).filter (· != rowHole i)
def colTarget (j : Nat) : List Nat := (List.range' (colStart j) 101).filter (· != colHole j)

def distinctB : List Nat → Bool
  | [] => true
  | a::l => !(l.contains a) && distinctB l

theorem distinct_sound {l : List Nat} (h : distinctB l = true) : l.Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp [distinctB, List.nodup_cons] at h ⊢
    exact ⟨h.1, ih h.2⟩

theorem rowPal_nodup (i : Fin 5) : (rowPal i.val).Nodup := by
  apply distinct_sound
  exact (by decide : ∀ i : Fin 5, distinctB (rowPal i.val) = true) i

theorem colPal_nodup (j : Fin 8) : (colPal j.val).Nodup := by
  apply distinct_sound
  exact (by decide : ∀ j : Fin 8, distinctB (colPal j.val) = true) j

theorem rowPal_window : ∀ (i : Fin 5), (rowPal i.val).all (fun c => rowStart i.val ≤ c && c < rowStart i.val+161 && c < 235) = true := by decide

theorem colPal_window : ∀ (j : Fin 8), (colPal j.val).all (fun c => colStart j.val ≤ c && c < colStart j.val+101) = true := by decide

theorem rowPal_map (i : Fin 5) : rowPal i.val = (List.range 160).map (fun x => B i.val (x/20) (x%20)) := by
  exact (by decide : ∀ i : Fin 5, rowPal i.val = (List.range 160).map (fun x => B i.val (x/20) (x%20))) i

theorem colPal_map (j : Fin 8) : colPal j.val = (List.range 100).map (fun x => B (x/20) j.val (x%20)) := by
  exact (by decide : ∀ j : Fin 8, colPal j.val = (List.range 100).map (fun x => B (x/20) j.val (x%20))) j

theorem rowPal_length (i : Fin 5) : (rowPal i.val).length=160 := by rw [rowPal_map i]; simp

theorem colPal_length (j : Fin 8) : (colPal j.val).length=100 := by rw [colPal_map j]; simp

theorem rowPal_at (i : Fin 5) (x : Fin 160) : (rowPal i.val)[x.val]'(by rw [rowPal_length]; exact x.isLt) = B i.val (x.val/20) (x.val%20) := by
  simp only [rowPal_map i, List.getElem_map, List.getElem_range]

theorem colPal_at (j : Fin 8) (x : Fin 100) : (colPal j.val)[x.val]'(by rw [colPal_length]; exact x.isLt) = B (x.val/20) j.val (x.val%20) := by
  simp only [colPal_map j, List.getElem_map, List.getElem_range]

def rg (i : Fin 100) : Fin 5 := ⟨i.val/20,by have h:=i.isLt; omega⟩
def cg (j : Fin 160) : Fin 8 := ⟨j.val/20,by have h:=j.isLt; omega⟩
def rot (i j : Nat) : Nat := (i%20+j%20)%20

def ri (i : Fin 100) (j : Fin 160) : Fin 160 := ⟨20*(j.val/20)+rot i.val j.val,by
  unfold rot; have h:=j.isLt; omega⟩
def ci (i : Fin 100) (j : Fin 160) : Fin 100 := ⟨20*(i.val/20)+rot i.val j.val,by
  unfold rot; have h:=i.isLt; omega⟩

def A (i : Fin 100) (j : Fin 160) : Nat := B (rg i).val (cg j).val (rot i.val j.val)

theorem ri_injective (i : Fin 100) : Function.Injective (ri i) := by
  intro j j' he
  have h := congrArg Fin.val he
  change 20*(j.val/20)+rot i.val j.val = 20*(j'.val/20)+rot i.val j'.val at h
  unfold rot at h
  apply Fin.ext
  omega

theorem ci_injective (j : Fin 160) : Function.Injective (fun i => ci i j) := by
  intro i i' he
  have h := congrArg Fin.val he
  change 20*(i.val/20)+rot i.val j.val = 20*(i'.val/20)+rot i'.val j.val at h
  unfold rot at h
  apply Fin.ext
  omega

theorem A_row (i : Fin 100) (j : Fin 160) : A i j = (rowPal (rg i).val)[(ri i j).val]'(by rw [rowPal_length]; exact (ri i j).isLt) := by
  rw [rowPal_at]
  have hd : (ri i j).val/20=(cg j).val := by unfold ri cg rot; simp; omega
  have hm : (ri i j).val%20=rot i.val j.val := by unfold ri rot; simp
  rw [hd,hm]
  rfl

theorem A_col (i : Fin 100) (j : Fin 160) : A i j = (colPal (cg j).val)[(ci i j).val]'(by rw [colPal_length]; exact (ci i j).isLt) := by
  rw [colPal_at]
  have hd : (ci i j).val/20=(rg i).val := by unfold ci rg rot; simp; omega
  have hm : (ci i j).val%20=rot i.val j.val := by unfold ci rot; simp
  rw [hd,hm]
  rfl

theorem A_row_inj (i : Fin 100) : Function.Injective (A i) := by
  intro j k he
  rw [A_row i j,A_row i k] at he
  have hh := (rowPal_nodup (rg i)).getElem_inj.mp he
  exact ri_injective i (Fin.ext hh)

theorem A_col_inj (j : Fin 160) : Function.Injective (fun i => A i j) := by
  intro i k he
  change A i j=A k j at he
  rw [A_col i j,A_col k j] at he
  have hh := (colPal_nodup (cg j)).getElem_inj.mp he
  exact ci_injective j (Fin.ext hh)

theorem A_row_window (i : Fin 100) (j : Fin 160) : rowStart (rg i).val ≤ A i j ∧ A i j < rowStart (rg i).val+161 ∧ A i j < 235 := by
  have hm : A i j ∈ rowPal (rg i).val := List.mem_of_getElem (A_row i j).symm
  have h := List.all_eq_true.mp (rowPal_window (rg i)) (A i j) hm
  simpa only [Bool.and_eq_true, decide_eq_true_eq, and_assoc] using h

theorem A_col_window (i : Fin 100) (j : Fin 160) : colStart (cg j).val ≤ A i j ∧ A i j < colStart (cg j).val+101 := by
  have hm : A i j ∈ colPal (cg j).val := List.mem_of_getElem (A_col i j).symm
  have h := List.all_eq_true.mp (colPal_window (cg j)) (A i j) hm
  simpa only [Bool.and_eq_true, decide_eq_true_eq] using h

def witnesses : List (Nat × Nat) := [
  (0,60), (1,60), (2,60), (3,60), (4,60), (5,60), (6,60), (7,60), (8,60), (9,60),
  (10,60), (11,60), (12,60), (13,60), (14,60), (15,60), (16,60), (17,60), (0,120), (1,120),
  (2,120), (3,120), (4,120), (5,120), (6,120), (7,120), (8,120), (9,120), (10,120), (11,120),
  (12,120), (13,120), (14,120), (15,120), (18,60), (19,60), (0,0), (1,0), (2,0), (3,0),
  (4,0), (16,120), (17,120), (5,0), (6,0), (7,0), (8,0), (18,120), (9,0), (10,0),
  (11,0), (12,0), (13,0), (19,120), (14,0), (15,0), (16,0), (17,0), (18,0), (0,20),
  (1,20), (2,20), (3,20), (4,20), (19,0), (5,20), (6,20), (7,20), (8,20), (9,20),
  (10,20), (11,20), (12,20), (13,20), (14,20), (15,20), (16,20), (21,20), (0,140), (1,140),
  (2,140), (3,140), (4,140), (5,140), (17,20), (6,140), (7,140), (8,140), (9,140), (18,20),
  (10,140), (19,20), (11,140), (12,140), (13,140), (14,140), (15,140), (16,140), (17,140), (0,40),
  (1,40), (2,40), (3,40), (4,40), (18,140), (5,40), (6,40), (7,40), (8,40), (9,40),
  (10,40), (11,40), (12,40), (13,40), (14,40), (19,140), (15,40), (16,40), (17,40), (0,80),
  (1,80), (2,80), (3,80), (4,80), (5,80), (6,80), (7,80), (8,80), (9,80), (10,80),
  (11,80), (18,40), (12,80), (19,40), (13,80), (0,100), (1,100), (2,100), (14,80), (3,100),
  (4,100), (5,100), (6,100), (7,100), (8,100), (15,80), (16,80), (9,100), (10,100), (11,100),
  (12,100), (13,100), (14,100), (15,100), (17,80), (16,100), (18,80), (17,100), (18,100), (19,100),
  (19,80), (27,100), (36,80), (28,100), (29,100), (30,100), (31,100), (37,80), (32,100), (33,100),
  (34,100), (35,100), (36,100), (39,40), (38,80), (39,80), (37,100), (38,100), (39,100), (45,100),
  (46,100), (47,100), (57,80), (58,80), (48,100), (49,100), (50,100), (51,100), (52,100), (53,100),
  (59,40), (54,100), (55,100), (59,80), (56,100), (57,100), (58,100), (59,100), (64,100), (74,80),
  (65,100), (66,100), (67,100), (68,100), (69,100), (70,100), (71,100), (72,100), (73,100), (74,100),
  (75,100), (76,100), (77,100), (78,100), (79,100), (75,80), (76,80), (77,80), (78,80), (79,80),
  (85,100), (86,100), (87,100), (88,100), (89,100), (90,100), (91,100), (92,100), (93,100), (94,100),
  (95,100), (96,100), (97,100), (98,100), (99,100)
]
def wr (c : Fin 235) : Fin 100 := Fin.ofNat 100 (witnesses.getD c.val (0,0)).1
def wc (c : Fin 235) : Fin 160 := Fin.ofNat 160 (witnesses.getD c.val (0,0)).2

theorem witness_ok : ∀ c : Fin 235, A (wr c) (wc c) = c.val := by decide

theorem upper : NearColoring 100 160 235 A := by
  refine ⟨?_,A_row_inj,A_col_inj,?_,?_,?_⟩
  · intro i j; exact (A_row_window i j).2.2
  · intro i j k; have h:=A_row_window i j; have h':=A_row_window i k; omega
  · intro j i k; have h:=A_col_window i j; have h':=A_col_window k j; omega
  · intro c; exact ⟨wr c,wc c,witness_ok c⟩

-- Lower bound, independently using a two-band residue set.  We permit
-- arbitrary matrices into 0,...,233, even if some colors are unused.
def special (c : Nat) : Bool :=
  (32 ≤ c%101 && c%101 < 41) || (92 ≤ c%101 && c%101 < 101)

def specialWindow (a : Nat) : List Nat := (List.range' a 161).filter special
def complement : List Nat := (List.range 101).filter (fun c => !special c)

theorem window_bound : ∀ a : Fin 74, (specialWindow a.val).length ≤ 27 := by decide

theorem complement_length : complement.length = 83 := by decide

theorem nodup_map_inj {α β : Type} {f : α → β}
    (hf : Function.Injective f) {l : List α} (hl : l.Nodup) :
    (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at hl
    rw [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih hl.2⟩
    intro hm
    obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
    exact hl.1 (hf he ▸ hb)

theorem finite_injective_le {a b : Nat} (f : Fin a → Fin b)
    (hf : Function.Injective f) : a ≤ b := by
  have hn := nodup_map_inj hf (List.nodup_finRange a)
  have hs : (List.finRange a).map f ⊆ List.finRange b := by
    intro x hx
    exact List.mem_finRange x
  have h := List.Nodup.length_le_of_subset hn hs
  simpa only [List.length_map,List.length_finRange] using h

theorem idx_injective_of_mem {l : List Nat} {a b : Nat}
    (ha : a ∈ l) (hb : b ∈ l) (he : l.idxOf a = l.idxOf b) : a=b := by
  have hla := List.idxOf_lt_length_iff.mpr ha
  have hlb := List.idxOf_lt_length_iff.mpr hb
  have h1 : l[l.idxOf a]? = some a := by rw [List.getElem?_eq_getElem hla,List.getElem_idxOf hla]
  have h2 : l[l.idxOf b]? = some b := by rw [List.getElem?_eq_getElem hlb,List.getElem_idxOf hlb]
  rw [he] at h1
  exact Option.some.inj (h1.symm.trans h2)

def rowList (F : Fin 100 → Fin 160 → Nat) (i : Fin 100) : List Nat := (List.finRange 160).map (F i)
def rowMin (F : Fin 100 → Fin 160 → Nat) (i : Fin 100) : Nat :=
  (rowList F i).min (by
    intro h
    have hl := congrArg List.length h
    simp [rowList] at hl)
def windowStart (F : Fin 100 → Fin 160 → Nat) (i : Fin 100) : Nat := min (rowMin F i) 73

theorem in_rowList (F : Fin 100 → Fin 160 → Nat) (i : Fin 100) (j : Fin 160) : F i j ∈ rowList F i := by
  exact List.mem_map.mpr ⟨j,List.mem_finRange j,rfl⟩

theorem windowStart_spec (F : Fin 100 → Fin 160 → Nat)
    (hb : ∀ i j, F i j < 234) (hr : ∀ i j k, F i j < F i k+161)
    (i : Fin 100) (j : Fin 160) :
    windowStart F i ≤ 73 ∧ windowStart F i ≤ F i j ∧ F i j < windowStart F i+161 := by
  have hm : rowMin F i ∈ rowList F i := List.min_mem _
  have hlo : rowMin F i ≤ F i j := List.min_le_of_mem (in_rowList F i j)
  obtain ⟨k,_,hk⟩ := List.mem_map.mp hm
  have hh := hr i j k
  rw [hk] at hh
  have hbound := hb i j
  unfold windowStart
  omega

theorem specialWindow_mem (F : Fin 100 → Fin 160 → Nat)
    (hb : ∀ i j, F i j < 234) (hr : ∀ i j k, F i j < F i k+161)
    (i : Fin 100) (j : Fin 160) (hs : special (F i j) = true) :
    F i j ∈ specialWindow (windowStart F i) := by
  have h := windowStart_spec F hb hr i j
  apply List.mem_filter.mpr
  refine ⟨List.mem_range'.mpr ⟨F i j-windowStart F i,by omega,by omega⟩,hs⟩

theorem complement_mem (c : Nat) (h : ¬ special c = true) : c%101 ∈ complement := by
  apply List.mem_filter.mpr
  refine ⟨List.mem_range.mpr (Nat.mod_lt _ (by decide)),?_⟩
  have hh : special c = false := Bool.eq_false_iff.mpr h
  have he : special (c%101) = special c := by simp [special]
  rw [he,hh]
  rfl

-- Each cell goes either into a row's <=27 special-color slots or a
-- column's 83 nonspecial-residue slots.  The two ranges are disjoint.
theorem lower_234 (F : Fin 100 → Fin 160 → Nat)
    (hb : ∀ i j, F i j < 234)
    (hri : ∀ i, Function.Injective (F i))
    (hci : ∀ j, Function.Injective (fun i => F i j))
    (hrs : ∀ i j k, F i j < F i k+161)
    (hcs : ∀ j i k, F i j < F k j+101) : False := by
  let row : Fin 16000 → Fin 100 := fun x => ⟨x.val/160,by have h:=x.isLt; omega⟩
  let col : Fin 16000 → Fin 160 := fun x => ⟨x.val%160,by omega⟩
  let c : Fin 16000 → Nat := fun x => F (row x) (col x)
  let sw : Fin 16000 → List Nat := fun x => specialWindow (windowStart F (row x))
  let sx : Fin 16000 → Nat := fun x => (sw x).idxOf (c x)
  let nx : Fin 16000 → Nat := fun x => complement.idxOf (c x %101)
  have smem : ∀ x, special (c x) = true → c x ∈ sw x := fun x hx => specialWindow_mem F hb hrs (row x) (col x) hx
  have nmem : ∀ x, ¬ special (c x) = true → c x%101 ∈ complement := fun x hx => complement_mem (c x) hx
  have sb : ∀ x, special (c x) = true → sx x < 27 := by
    intro x hx
    have h1 := List.idxOf_lt_length_iff.mpr (smem x hx)
    have h2 := window_bound ⟨windowStart F (row x),by unfold windowStart; omega⟩
    change sx x < (sw x).length at h1
    change (sw x).length ≤ 27 at h2
    omega
  have nb : ∀ x, ¬ special (c x) = true → nx x < 83 := by
    intro x hx
    have hh := List.idxOf_lt_length_iff.mpr (nmem x hx)
    change nx x < complement.length at hh
    rw [complement_length] at hh
    exact hh
  let f : Fin 16000 → Fin 15980 := fun x =>
    if hx : special (c x) = true then ⟨(row x).val*27+sx x,by have h:=sb x hx; have r:=(row x).isLt; omega⟩
    else ⟨2700+(col x).val*83+nx x,by have h:=nb x hx; have r:=(col x).isLt; omega⟩
  have decode : ∀ x y, row x=row y → col x=col y → x=y := by
    intro x y heR heC
    have hrV := congrArg Fin.val heR
    have hcV := congrArg Fin.val heC
    change x.val/160=y.val/160 at hrV
    change x.val%160=y.val%160 at hcV
    apply Fin.ext
    omega
  have hinj : Function.Injective f := by
    intro x y he
    have hv := congrArg Fin.val he
    by_cases hx : special (c x) = true
    · by_cases hy : special (c y) = true
      · have hv' : (row x).val*27+sx x = (row y).val*27+sx y := by simpa [f,hx,hy] using hv
        have bx := sb x hx; have by' := sb y hy
        have hr : row x=row y := Fin.ext (by omega)
        have hi : sx x=sx y := by omega
        have hw : sw x=sw y := by unfold sw; rw [hr]
        have hm1 := smem x hx
        have hm2 := smem y hy
        change (sw x).idxOf (c x)=(sw y).idxOf (c y) at hi
        rw [hw] at hi hm1
        have hc := idx_injective_of_mem hm1 hm2 hi
        have hcol : col x=col y := by
          apply hri (row y)
          change F (row y) (col x)=F (row y) (col y)
          change F (row x) (col x)=F (row y) (col y) at hc
          rw [hr] at hc
          exact hc
        exact decode x y hr hcol
      · have hv' : (row x).val*27+sx x = 2700+(col y).val*83+nx y := by simpa [f,hx,hy] using hv
        have bx := sb x hx; have br := (row x).isLt
        omega
    · by_cases hy : special (c y) = true
      · have hv' : 2700+(col x).val*83+nx x = (row y).val*27+sx y := by simpa [f,hx,hy] using hv
        have by' := sb y hy; have br := (row y).isLt
        omega
      · have hv' : 2700+(col x).val*83+nx x = 2700+(col y).val*83+nx y := by simpa [f,hx,hy] using hv
        have bx := nb x hx; have by' := nb y hy
        have hc : col x=col y := Fin.ext (by omega)
        have hi : nx x=nx y := by omega
        have hm := idx_injective_of_mem (nmem x hx) (nmem y hy) hi
        have hab : c x < c y+101 := by
          have hh:=hcs (col x) (row x) (row y)
          change F (row x) (col x)<F (row y) (col x)+101 at hh
          rw [hc] at hh
          change F (row x) (col x)<F (row y) (col y)+101
          rw [hc]; exact hh
        have hba : c y < c x+101 := by
          have hh:=hcs (col x) (row y) (row x)
          change F (row y) (col x)<F (row x) (col x)+101 at hh
          change F (row y) (col y)<F (row x) (col x)+101
          rw [←hc]; exact hh
        have hce : c x=c y := by omega
        have hr : row x=row y := by
          apply hci (col y)
          change F (row x) (col y)=F (row y) (col y)
          change F (row x) (col x)=F (row y) (col y) at hce
          rw [hc] at hce
          exact hce
        exact decode x y hr hc
  have impossible := finite_injective_le f hinj
  omega

theorem lower (t : Nat) (F : Fin 100 → Fin 160 → Nat) (h : NearColoring 100 160 t F) : 235 ≤ t := by
  rcases h with ⟨hb,hri,hci,hrs,hcs,_⟩
  by_cases ht : 235 ≤ t
  · exact ht
  · exact False.elim (lower_234 F (fun i j => by have h:=hb i j; omega) hri hci hrs hcs)

theorem exact_minimum : (∃ F : Fin 100 → Fin 160 → Nat, NearColoring 100 160 235 F) ∧
    (∀ (t : Nat) (F : Fin 100 → Fin 160 → Nat), NearColoring 100 160 t F → 235 ≤ t) :=
  ⟨⟨A,upper⟩,lower⟩

end WrappedBenchmark17

#print axioms WrappedBenchmark17.upper
#print axioms WrappedBenchmark17.window_bound
#print axioms WrappedBenchmark17.lower_234
#print axioms WrappedBenchmark17.exact_minimum
