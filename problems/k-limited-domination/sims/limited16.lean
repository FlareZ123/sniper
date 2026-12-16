import Std
namespace LimitedCertificate
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 3000

def n : Nat := 16
def rows : List Nat := [0x417c,0xb4c4,0x710b,0xab05,0x4e61,0xaa91,0x5193,0x9362,0x50cd,0x8cb8,0x7a12,0xa638,0x45c6,0x8c2e,0x1555,0x2aaa]
def A (v : Nat) : Nat := rows[v]!
def clearOne (x : Nat) : Nat := x &&& (x-1)
def atMostTwo (x : Nat) : Bool := clearOne (clearOne x) == 0
def atMostThree (x : Nat) : Bool := clearOne (clearOne (clearOne x)) == 0

def feasibleLoop (w : Nat) : Nat → Nat → Bool
  | 0, _ => true
  | j+1,v => (if w.testBit v then (A v &&& (65535 ^^^ w)) != 0 else atMostTwo (A v &&& w)) && feasibleLoop w j (v+1)
def feasible (w : Nat) : Bool := feasibleLoop w n 0

def check (w : Nat) : Bool := atMostThree w || !(feasible w)
def rangeCheck : Nat → Nat → Bool
  | 0,_ => true
  | k+1,j => check j && rangeCheck k (j+1)

theorem range_get {k j t : Nat} (h : rangeCheck k j = true) (ht : t < k) : check (j+t) = true := by
  induction k generalizing j t with
  | zero => omega
  | succ k ih =>
    simp only [rangeCheck, Bool.and_eq_true] at h
    cases t with
    | zero => simpa using h.1
    | succ t =>
      have h' := ih h.2 (by omega : t < k)
      rw [show j + (t + 1) = j + 1 + t by omega]
      exact h'

theorem block_0 : rangeCheck 4096 0 = true := by decide
theorem block_1 : rangeCheck 4096 4096 = true := by decide
theorem block_2 : rangeCheck 4096 8192 = true := by decide
theorem block_3 : rangeCheck 4096 12288 = true := by decide
theorem block_4 : rangeCheck 4096 16384 = true := by decide
theorem block_5 : rangeCheck 4096 20480 = true := by decide
theorem block_6 : rangeCheck 4096 24576 = true := by decide
theorem block_7 : rangeCheck 4096 28672 = true := by decide
theorem block_8 : rangeCheck 4096 32768 = true := by decide
theorem block_9 : rangeCheck 4096 36864 = true := by decide
theorem block_10 : rangeCheck 4096 40960 = true := by decide
theorem block_11 : rangeCheck 4096 45056 = true := by decide
theorem block_12 : rangeCheck 4096 49152 = true := by decide
theorem block_13 : rangeCheck 4096 53248 = true := by decide
theorem block_14 : rangeCheck 4096 57344 = true := by decide
theorem block_15 : rangeCheck 4096 61440 = true := by decide

theorem each_mask (w : Nat) (hw : w < 65536) : check w = true := by
  by_cases h0 : w < 4096
  · have h := range_get block_0 (t := w-0) (by omega)
    have he : 0 + (w-0) = w := by omega
    simpa only [he] using h
  by_cases h1 : w < 8192
  · have h := range_get block_1 (t := w-4096) (by omega)
    have he : 4096 + (w-4096) = w := by omega
    simpa only [he] using h
  by_cases h2 : w < 12288
  · have h := range_get block_2 (t := w-8192) (by omega)
    have he : 8192 + (w-8192) = w := by omega
    simpa only [he] using h
  by_cases h3 : w < 16384
  · have h := range_get block_3 (t := w-12288) (by omega)
    have he : 12288 + (w-12288) = w := by omega
    simpa only [he] using h
  by_cases h4 : w < 20480
  · have h := range_get block_4 (t := w-16384) (by omega)
    have he : 16384 + (w-16384) = w := by omega
    simpa only [he] using h
  by_cases h5 : w < 24576
  · have h := range_get block_5 (t := w-20480) (by omega)
    have he : 20480 + (w-20480) = w := by omega
    simpa only [he] using h
  by_cases h6 : w < 28672
  · have h := range_get block_6 (t := w-24576) (by omega)
    have he : 24576 + (w-24576) = w := by omega
    simpa only [he] using h
  by_cases h7 : w < 32768
  · have h := range_get block_7 (t := w-28672) (by omega)
    have he : 28672 + (w-28672) = w := by omega
    simpa only [he] using h
  by_cases h8 : w < 36864
  · have h := range_get block_8 (t := w-32768) (by omega)
    have he : 32768 + (w-32768) = w := by omega
    simpa only [he] using h
  by_cases h9 : w < 40960
  · have h := range_get block_9 (t := w-36864) (by omega)
    have he : 36864 + (w-36864) = w := by omega
    simpa only [he] using h
  by_cases h10 : w < 45056
  · have h := range_get block_10 (t := w-40960) (by omega)
    have he : 40960 + (w-40960) = w := by omega
    simpa only [he] using h
  by_cases h11 : w < 49152
  · have h := range_get block_11 (t := w-45056) (by omega)
    have he : 45056 + (w-45056) = w := by omega
    simpa only [he] using h
  by_cases h12 : w < 53248
  · have h := range_get block_12 (t := w-49152) (by omega)
    have he : 49152 + (w-49152) = w := by omega
    simpa only [he] using h
  by_cases h13 : w < 57344
  · have h := range_get block_13 (t := w-53248) (by omega)
    have he : 53248 + (w-53248) = w := by omega
    simpa only [he] using h
  by_cases h14 : w < 61440
  · have h := range_get block_14 (t := w-57344) (by omega)
    have he : 57344 + (w-57344) = w := by omega
    simpa only [he] using h
  have h := range_get block_15 (t := w-61440) (by omega)
  have he : 61440 + (w-61440) = w := by omega
  simpa only [he] using h

theorem no_large_white (w : Nat) (hw : w < 65536) (hf : feasible w = true) : atMostThree w = true := by
  have h := each_mask w hw
  simp [check, hf] at h
  exact h

theorem white_three : feasible 57344 = true := by decide
#print axioms each_mask
#print axioms no_large_white
#print axioms white_three
end LimitedCertificate
