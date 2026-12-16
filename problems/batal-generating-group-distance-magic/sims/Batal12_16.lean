import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace Batal115

def rows12 : List Nat := [0x136,0x509,0x491,0x292,0x42d,0x851,0x4a0,0x44c,0xa03,0x908,0x0d6,0x320]
def rows16 : List Nat := [0x48d8,0x25a4,0x8a4a,0x5305,0x3261,0x8592,0xc415,0xa823,0x542a,0x381c,0x3162,0x9285,0x0f18,0x4692,0xa149,0x48e4]

-- Bool-valued scalar maps are arbitrary functions on the vertex indices.
-- dot is exactly the F_2 neighborhood sum on the first n indices.
def dot : Nat → Nat → (Nat → Bool) → Bool
| 0, _, _ => false
| n+1, r, f => (r.testBit n && f n) ^^ dot n r f

def Magic (rows : List Nat) (f : Nat → Bool) : Prop :=
  ∀ r ∈ rows, dot rows.length r f = dot rows.length (rows.headD 0) f

theorem dot_xor (n r s : Nat) (f : Nat → Bool) :
    dot n (r ^^^ s) f = (dot n r f ^^ dot n s f) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [dot, Nat.testBit_xor, ih]
    cases r.testBit n <;> cases s.testBit n <;> cases f n <;>
      cases dot n r f <;> cases dot n s f <;> rfl

def xorRows : List Nat → Nat
| [] => 0
| r::rs => r ^^^ xorRows rs

def selectRows : List Nat → Nat → List Nat
| [], _ => []
| r::rs,c => if c.testBit 0 then r :: selectRows rs (c/2) else selectRows rs (c/2)

theorem select_subset (rs : List Nat) (c r : Nat) (h : r ∈ selectRows rs c) : r ∈ rs := by
  induction rs generalizing c with
  | nil => simp [selectRows] at h
  | cons s ss ih =>
    simp only [selectRows] at h
    split at h
    · rcases List.mem_cons.mp h with e|hh
      · exact List.mem_cons.mpr (Or.inl e)
      · exact List.mem_cons.mpr (Or.inr (ih _ hh))
    · exact List.mem_cons.mpr (Or.inr (ih _ h))

theorem dot_zero (n : Nat) (f : Nat → Bool) : dot n 0 f = false := by
  induction n with
  | zero => rfl
  | succ n ih => simp [dot, ih]

theorem xorRows_zero (n : Nat) (f : Nat → Bool) (rs : List Nat)
    (h : ∀ r ∈ rs, dot n r f = false) : dot n (xorRows rs) f = false := by
  induction rs with
  | nil => exact dot_zero n f
  | cons r rs ih =>
    rw [xorRows, dot_xor, h r (by simp), ih (fun s hs => h s (by simp [hs]))]
    rfl

def differences (rows : List Nat) : List Nat := rows.tail.map (fun r => r ^^^ rows.headD 0)
def combination (rows : List Nat) (c : Nat) : Nat := xorRows (selectRows (differences rows) c)

theorem combo_zero (rows : List Nat) (f : Nat → Bool) (h : Magic rows f) (c : Nat) :
    dot rows.length (combination rows c) f = false := by
  apply xorRows_zero
  intro r hr
  have hr' := select_subset _ _ _ hr
  obtain ⟨s,hs,rfl⟩ := List.mem_map.mp hr'
  have hs' : s ∈ rows := List.mem_of_mem_tail hs
  rw [dot_xor, h s hs']
  simp

-- All combination masks are pinned literal constants, and these statements
-- use the actual row-difference equations, not a separately supplied rank.
def cert12 : List (Nat × Nat) := [(0x401,0xfc),(0x2,0x66e),(0x404,0x3e6),(0x8,0x5ab),(0x410,0x71c),(0x20,0x7c2),(0x440,0x776),(0x80,0x699),(0x500,0x42d),(0x200,0x694),(0x800,0x1fd)]
def cert16 : List (Nat × Nat) := [(0x4001,0x3282),(0x8002,0x209a),(0x4004,0x162c),(0x8008,0x34f0),(0x4010,0x348c),(0x8020,0x284f),(0xc240,0x41b),(0x280,0x1414),(0xc300,0x1010),(0x4400,0x81f),(0x8800,0x86e),(0x5000,0x2ca7),(0xa000,0x2a64)]
theorem certificate12 : cert12.all (fun (r,c) => combination rows12 c == r) = true := by decide
theorem certificate16 : cert16.all (fun (r,c) => combination rows16 c == r) = true := by decide

def sumLabels (n r : Nat) : Nat := ((List.range n).map (fun j => if r.testBit j then j+1 else 0)).sum
def degree (n r : Nat) : Nat := ((List.range n).filter (fun j => r.testBit j)).length

def graphOk (rows : List Nat) (k : Nat) : Prop :=
  ∀ i : Fin rows.length, rows[i.val]! < 2^rows.length ∧ rows[i.val]!.testBit i.val = false ∧
    sumLabels rows.length rows[i.val]! = k ∧
    ∀ j : Fin rows.length, rows[i.val]!.testBit j.val = rows[j.val]!.testBit i.val

theorem graph12 : rows12.length = 12 ∧ graphOk rows12 25 := by unfold graphOk; decide
theorem graph16 : rows16.length = 16 ∧ graphOk rows16 51 ∧
    (∀ i : Fin rows16.length, degree rows16.length rows16[i.val]! = 6) := by unfold graphOk; decide

theorem eq12_0 (f : Nat → Bool) (h : Magic rows12 f) : f 0 = (f 10) := by
  have hh := combo_zero rows12 f h 0xfc
  change dot 12 0x401 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he0 : f 0 <;> cases he10 : f 10 <;> simp_all

theorem eq12_1 (f : Nat → Bool) (h : Magic rows12 f) : f 1 = (false) := by
  have hh := combo_zero rows12 f h 0x66e
  change dot 12 0x2 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he1 : f 1 <;> simp_all

theorem eq12_2 (f : Nat → Bool) (h : Magic rows12 f) : f 2 = (f 10) := by
  have hh := combo_zero rows12 f h 0x3e6
  change dot 12 0x404 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he2 : f 2 <;> cases he10 : f 10 <;> simp_all

theorem eq12_3 (f : Nat → Bool) (h : Magic rows12 f) : f 3 = (false) := by
  have hh := combo_zero rows12 f h 0x5ab
  change dot 12 0x8 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he3 : f 3 <;> simp_all

theorem eq12_4 (f : Nat → Bool) (h : Magic rows12 f) : f 4 = (f 10) := by
  have hh := combo_zero rows12 f h 0x71c
  change dot 12 0x410 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he4 : f 4 <;> cases he10 : f 10 <;> simp_all

theorem eq12_5 (f : Nat → Bool) (h : Magic rows12 f) : f 5 = (false) := by
  have hh := combo_zero rows12 f h 0x7c2
  change dot 12 0x20 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he5 : f 5 <;> simp_all

theorem eq12_6 (f : Nat → Bool) (h : Magic rows12 f) : f 6 = (f 10) := by
  have hh := combo_zero rows12 f h 0x776
  change dot 12 0x440 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he6 : f 6 <;> cases he10 : f 10 <;> simp_all

theorem eq12_7 (f : Nat → Bool) (h : Magic rows12 f) : f 7 = (false) := by
  have hh := combo_zero rows12 f h 0x699
  change dot 12 0x80 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he7 : f 7 <;> simp_all

theorem eq12_8 (f : Nat → Bool) (h : Magic rows12 f) : f 8 = (f 10) := by
  have hh := combo_zero rows12 f h 0x42d
  change dot 12 0x500 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he8 : f 8 <;> cases he10 : f 10 <;> simp_all

theorem eq12_9 (f : Nat → Bool) (h : Magic rows12 f) : f 9 = (false) := by
  have hh := combo_zero rows12 f h 0x694
  change dot 12 0x200 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he9 : f 9 <;> simp_all

theorem eq12_11 (f : Nat → Bool) (h : Magic rows12 f) : f 11 = (false) := by
  have hh := combo_zero rows12 f h 0x1fd
  change dot 12 0x800 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he11 : f 11 <;> simp_all

theorem determined12 (f : Nat → Bool) (h : Magic rows12 f) (i : Fin 12) : f i.val = if i.val % 2 = 0 then f 10 else false := by
  have e0 := eq12_0 f h
  have e1 := eq12_1 f h
  have e2 := eq12_2 f h
  have e3 := eq12_3 f h
  have e4 := eq12_4 f h
  have e5 := eq12_5 f h
  have e6 := eq12_6 f h
  have e7 := eq12_7 f h
  have e8 := eq12_8 f h
  have e9 := eq12_9 f h
  have e11 := eq12_11 f h
  rcases (show i.val = 0 ∨ i.val = 1 ∨ i.val = 2 ∨ i.val = 3 ∨ i.val = 4 ∨ i.val = 5 ∨ i.val = 6 ∨ i.val = 7 ∨ i.val = 8 ∨ i.val = 9 ∨ i.val = 10 ∨ i.val = 11 by omega) with hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi
  all_goals simp [hi, e0, e1, e2, e3, e4, e5, e6, e7, e8, e9, e11]

theorem eq16_0 (f : Nat → Bool) (h : Magic rows16 f) : f 0 = (f 14) := by
  have hh := combo_zero rows16 f h 0x3282
  change dot 16 0x4001 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he0 : f 0 <;> cases he14 : f 14 <;> simp_all

theorem eq16_1 (f : Nat → Bool) (h : Magic rows16 f) : f 1 = (f 15) := by
  have hh := combo_zero rows16 f h 0x209a
  change dot 16 0x8002 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he1 : f 1 <;> cases he15 : f 15 <;> simp_all

theorem eq16_2 (f : Nat → Bool) (h : Magic rows16 f) : f 2 = (f 14) := by
  have hh := combo_zero rows16 f h 0x162c
  change dot 16 0x4004 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he2 : f 2 <;> cases he14 : f 14 <;> simp_all

theorem eq16_3 (f : Nat → Bool) (h : Magic rows16 f) : f 3 = (f 15) := by
  have hh := combo_zero rows16 f h 0x34f0
  change dot 16 0x8008 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he3 : f 3 <;> cases he15 : f 15 <;> simp_all

theorem eq16_4 (f : Nat → Bool) (h : Magic rows16 f) : f 4 = (f 14) := by
  have hh := combo_zero rows16 f h 0x348c
  change dot 16 0x4010 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he4 : f 4 <;> cases he14 : f 14 <;> simp_all

theorem eq16_5 (f : Nat → Bool) (h : Magic rows16 f) : f 5 = (f 15) := by
  have hh := combo_zero rows16 f h 0x284f
  change dot 16 0x8020 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he5 : f 5 <;> cases he15 : f 15 <;> simp_all

theorem eq16_6 (f : Nat → Bool) (h : Magic rows16 f) : f 6 = (f 9 ^^ f 14 ^^ f 15) := by
  have hh := combo_zero rows16 f h 0x41b
  change dot 16 0xc240 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he6 : f 6 <;> cases he9 : f 9 <;> cases he14 : f 14 <;> cases he15 : f 15 <;> simp_all

theorem eq16_7 (f : Nat → Bool) (h : Magic rows16 f) : f 7 = (f 9) := by
  have hh := combo_zero rows16 f h 0x1414
  change dot 16 0x280 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he7 : f 7 <;> cases he9 : f 9 <;> simp_all

theorem eq16_8 (f : Nat → Bool) (h : Magic rows16 f) : f 8 = (f 9 ^^ f 14 ^^ f 15) := by
  have hh := combo_zero rows16 f h 0x1010
  change dot 16 0xc300 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he8 : f 8 <;> cases he9 : f 9 <;> cases he14 : f 14 <;> cases he15 : f 15 <;> simp_all

theorem eq16_10 (f : Nat → Bool) (h : Magic rows16 f) : f 10 = (f 14) := by
  have hh := combo_zero rows16 f h 0x81f
  change dot 16 0x4400 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he10 : f 10 <;> cases he14 : f 14 <;> simp_all

theorem eq16_11 (f : Nat → Bool) (h : Magic rows16 f) : f 11 = (f 15) := by
  have hh := combo_zero rows16 f h 0x86e
  change dot 16 0x8800 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he11 : f 11 <;> cases he15 : f 15 <;> simp_all

theorem eq16_12 (f : Nat → Bool) (h : Magic rows16 f) : f 12 = (f 14) := by
  have hh := combo_zero rows16 f h 0x2ca7
  change dot 16 0x5000 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he12 : f 12 <;> cases he14 : f 14 <;> simp_all

theorem eq16_13 (f : Nat → Bool) (h : Magic rows16 f) : f 13 = (f 15) := by
  have hh := combo_zero rows16 f h 0x2a64
  change dot 16 0xa000 f = false at hh
  simp [dot, Nat.testBit_eq_decide_div_mod_eq] at hh
  cases he13 : f 13 <;> cases he15 : f 15 <;> simp_all

def expand16 (a b c : Bool) : List Bool := [b,c,b,c,b,c,a ^^ b ^^ c,a,a ^^ b ^^ c,a,b,c,b,c,b,c]

theorem determined16 (f : Nat → Bool) (h : Magic rows16 f) (i : Fin 16) : f i.val = (expand16 (f 9) (f 14) (f 15))[i.val]! := by
  have e0 := eq16_0 f h
  have e1 := eq16_1 f h
  have e2 := eq16_2 f h
  have e3 := eq16_3 f h
  have e4 := eq16_4 f h
  have e5 := eq16_5 f h
  have e6 := eq16_6 f h
  have e7 := eq16_7 f h
  have e8 := eq16_8 f h
  have e10 := eq16_10 f h
  have e11 := eq16_11 f h
  have e12 := eq16_12 f h
  have e13 := eq16_13 f h
  rcases (show i.val = 0 ∨ i.val = 1 ∨ i.val = 2 ∨ i.val = 3 ∨ i.val = 4 ∨ i.val = 5 ∨ i.val = 6 ∨ i.val = 7 ∨ i.val = 8 ∨ i.val = 9 ∨ i.val = 10 ∨ i.val = 11 ∨ i.val = 12 ∨ i.val = 13 ∨ i.val = 14 ∨ i.val = 15 by omega) with hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi|hi
  all_goals simp [hi, e0, e1, e2, e3, e4, e5, e6, e7, e8, e10, e11, e12, e13, expand16]

theorem dependent12 (f g : Nat → Bool) (hf : Magic rows12 f) (hg : Magic rows12 g) :
    (∀ i : Fin 12, f i.val = false) ∨ (∀ i : Fin 12, g i.val = false) ∨ (∀ i : Fin 12, f i.val = g i.val) := by
  cases h1 : f 10
  · exact Or.inl (fun i => by rw [determined12 f hf i, h1]; split <;> rfl)
  · cases h2 : g 10
    · exact Or.inr (Or.inl (fun i => by rw [determined12 g hg i, h2]; split <;> rfl))
    · exact Or.inr (Or.inr (fun i => by rw [determined12 f hf i, determined12 g hg i, h1, h2]))

#print axioms dot_xor
#print axioms combo_zero
#print axioms certificate12
#print axioms certificate16
#print axioms graph12
#print axioms graph16
#print axioms determined12
#print axioms dependent12
#print axioms determined16
end Batal115
