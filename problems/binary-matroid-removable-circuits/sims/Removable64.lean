import Std
open Std
namespace Removable64
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev V := BitVec 8
abbrev Idx := Fin 17
abbrev U := Fin 256

def cols : Array Nat := #[64,53,61,240,39,42,127,19,14,160,210,145,45,177,43,69,198]
def col (i : Idx) : V := BitVec.ofNat 8 cols[i.val]!
def dot (u x : V) : Bool :=
  (u.getLsbD 0 && x.getLsbD 0) ^^ (u.getLsbD 1 && x.getLsbD 1) ^^
  (u.getLsbD 2 && x.getLsbD 2) ^^ (u.getLsbD 3 && x.getLsbD 3) ^^
  (u.getLsbD 4 && x.getLsbD 4) ^^ (u.getLsbD 5 && x.getLsbD 5) ^^
  (u.getLsbD 6 && x.getLsbD 6) ^^ (u.getLsbD 7 && x.getLsbD 7)
local instance : Std.Associative Bool.xor := ⟨Bool.xor_assoc⟩
local instance : Std.Commutative Bool.xor := ⟨Bool.xor_comm⟩
theorem dot_xor (u x y : V) : dot u (x ^^^ y) = (dot u x ^^ dot u y) := by
  simp only [dot, BitVec.getLsbD_xor, Bool.and_xor_distrib_left]
  ac_rfl

theorem dot_zero (u : V) : dot u 0 = false := by simp [dot]
def cw (u : U) (i : Idx) : Bool := dot (BitVec.ofFin u) (col i)
def indices : List Idx := List.ofFn id
theorem mem_indices (i : Idx) : i ∈ indices := List.mem_ofFn.mpr ⟨i,rfl⟩
def xorCols (s : List Idx) : V := s.foldr (fun i a => col i ^^^ a) 0

theorem xorCols_dot_zero (s : List Idx) (u : U) (h : ∀ i ∈ s, cw u i = false) :
    dot (BitVec.ofFin u) (xorCols s) = false := by
  induction s with
  | nil => exact dot_zero _
  | cons i s ih =>
    change dot (BitVec.ofFin u) (col i ^^^ xorCols s) = false
    rw [dot_xor, show dot (BitVec.ofFin u) (col i) = false from h i (by simp), ih (by intro j hj; exact h j (by simp [hj]))]
    rfl

def subset (m : Nat) : List Idx := indices.filter fun i => m.testBit i.val

def Circuit (u : U) : Prop := u ≠ 0 ∧
  ∀ v : U, v ≠ 0 → (∀ i : Idx, cw v i = true → cw u i = true) → v = u

def Obstruction (u : U) : Prop := ∃ j k : Idx,
  j ≠ k ∧ cw u j = false ∧ cw u k = false ∧
  ∀ v : U, (∀ i : Idx, cw u i = true → cw v i = false) → cw v j = false

def check (u : U) (c : Nat) : Bool :=
  if u.val = 0 then true else
  if c < 256 then
    let v := Fin.ofNat 256 c
    (v != 0) && (v != u) && indices.all (fun i => !cw v i || cw u i)
  else
    let j := Fin.ofNat 17 ((c-256)%32)
    let s := subset ((c-256)/32)
    !cw u j && s.all (cw u) && (xorCols s == col j) && indices.any (fun k => k != j && !cw u k)

theorem check_sound (u : U) (c : Nat) (hc : check u c = true) (hu : Circuit u) : Obstruction u := by
  unfold check at hc
  have hu0 : u.val ≠ 0 := by intro h; exact hu.1 (Fin.ext h)
  simp only [hu0, ↓reduceIte] at hc
  split at hc
  · let v := Fin.ofNat 256 c
    change (v != 0 && v != u && indices.all (fun i => !cw v i || cw u i)) = true at hc
    simp only [Bool.and_eq_true, bne_iff_ne] at hc
    have he := hu.2 v hc.1.1 (by
      intro i hi
      have hh := List.all_eq_true.mp hc.2 i (mem_indices i)
      simpa [hi] using hh)
    exact False.elim (hc.1.2 he)
  · let j := Fin.ofNat 17 ((c-256)%32)
    let s := subset ((c-256)/32)
    change (!cw u j && s.all (cw u) && (xorCols s == col j) && indices.any (fun k => k != j && !cw u k)) = true at hc
    simp only [Bool.and_eq_true, Bool.not_eq_true', beq_iff_eq] at hc
    obtain ⟨k, hk, hk'⟩ := List.any_eq_true.mp hc.2
    simp only [Bool.and_eq_true, bne_iff_ne, Bool.not_eq_true'] at hk'
    refine ⟨j,k,Ne.symm hk'.1,hc.1.1.1,hk'.2,?_⟩
    intro v hv
    change dot (BitVec.ofFin v) (col j) = false
    rw [← hc.1.2]
    exact xorCols_dot_zero s v (by intro i hi; exact hv i (List.all_eq_true.mp hc.1.1.2 i hi))
def certs : List Nat := [
  0,1577344,2656512,3188032,133952,340226,1577344,36617,663937,1390400,2265349,2656512,526151,2164096,1063172,434432,
  363136,1082368,2892608,2240000,3478016,2656512,787968,1738,787968,1082368,133952,1577344,7,34370,1122821,133952,
  806848,1115656,2405056,3761152,787968,23,1082368,148096,287045,1784320,2656512,3393280,148096,2117952,17,92416,
  709376,1100224,92416,2892608,14,434432,82830,399619,92416,434432,2164096,3411712,2117952,2656512,1713920,288001,
  1081892,10,530177,460036,33477,1347841,2754180,3212033,3801633,7,133921,786981,34370,1507745,2101609,30,
  3477795,133921,7,172333,133921,1573287,2983169,3153219,5,2106250,1507682,528815,530177,1182978,2361729,3314530,
  12,2117921,1321315,606978,288001,54,2117921,3801443,2361666,2343297,1577250,133921,147875,1577250,8,2164002,
  33,2376196,1303073,40,606596,1321505,2182245,3801633,3212033,2910754,1656097,414530,148002,1836161,29,63,
  2376196,10,858880,148096,30,53771,27,20234,8,3188032,148096,526923,1656128,148096,3478016,148096,
  2117952,3096832,583040,1463552,1061638,92416,2656512,2164096,2117952,3411712,133952,1577344,1577344,460036,2138500,5,
  2656512,1347841,78221,1059591,1123587,434432,3212033,2359750,2138882,3553664,592195,1181062,1182085,529221,2306816,2361666,
  787968,2164096,434432,1577344,1577344,198413,1082368,2656512,2104448,3801664,787968,1154304,397830,592385,12,2164096,
  84264,147875,5,2239779,2564419,2117921,55,1082147,1656097,15714,10,2654502,2361666,2117921,340226,1630977,
  1081892,967169,12,2564609,2157057,30,148002,23,14,377633,148002,2361729,2671777,29,26923,40,
  1640614,268812,14,2892577,592385,23,102921,1835716,74850,663937,3772994,2525217,2163109,2361666,8,34370,
  2002209,34243,3285257,2633987,2633987,3212033,2924,1577250,1347841,663874,2361729,2164002,2361666,3212033,663874,15777]

def tests : List (Nat × Nat) := (List.range 256).zip certs

theorem cert_length : certs.length = 256 := by decide

theorem tests_ok : tests.all (fun p => check (Fin.ofNat 256 p.1) p.2) = true := by decide

theorem all_checked (u : U) : ∃ c, check u c = true := by
  have h : u.val < tests.length := by simp [tests,cert_length]
  have hm := List.getElem_mem (l:=tests) h
  have ht := List.all_eq_true.mp tests_ok tests[u.val] hm
  have hf : tests[u.val].1 = u.val := by simp [tests, List.getElem_zip]
  have he : Fin.ofNat 256 u.val = u := by apply Fin.ext; simp [Fin.ofNat, Nat.mod_eq_of_lt u.isLt]
  exact ⟨tests[u.val].2, by simpa [hf,he] using ht⟩

theorem no_removable (u : U) (hu : Circuit u) : Obstruction u := by
  obtain ⟨c,hc⟩ := all_checked u
  exact check_sound u c hc hu

def weight (u : U) : Nat := (indices.filter (cw u)).length

theorem weight_bound : (List.range 255).all (fun u => decide (6 ≤ weight (Fin.ofNat 256 (u+1)))) = true := by decide

theorem weight_six (u : U) (h : u ≠ 0) : 6 ≤ weight u := by
  have hu : u.val ≠ 0 := fun h' => h (Fin.ext h')
  have hm : u.val-1 ∈ List.range 255 := List.mem_range.mpr (by omega)
  have hc := List.all_eq_true.mp weight_bound _ hm
  have he : Fin.ofNat 256 (u.val-1+1) = u := by apply Fin.ext; simp [Fin.ofNat, Nat.sub_add_cancel (by omega : 1 ≤ u.val), Nat.mod_eq_of_lt u.isLt]
  simpa [he] using hc

def shortSums : List V := [0] ++ indices.map col ++ (indices.flatMap fun i => (indices.filter fun j => i.val < j.val).map fun j => col i ^^^ col j)
theorem short_sums_distinct : shortSums.Nodup := by decide

theorem five_dependency : xorCols [0,1,4,6,12] = 0 := by decide

theorem weight_example : weight (5 : U) = 6 := by decide

-- Quantitative union-bound arithmetic, independently exact.
theorem pair_constant : 2^64 * 3^155 < (4:Nat)^155 := by decide

theorem dependency_constant : 31^155 < 30^150 * (2:Nat)^32 := by decide

theorem probability_budget : 17 < (30:Nat) := by decide

#print axioms dot_xor
#print axioms no_removable
#print axioms tests_ok
#print axioms weight_six
#print axioms short_sums_distinct
#print axioms five_dependency
#print axioms weight_example
#print axioms pair_constant
#print axioms dependency_constant
end Removable64
