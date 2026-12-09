import Std

/-! Independent finite enumeration of extensions of span(X,X^(2^s)) over F_128.
The manuscript supplies the field/linearized-polynomial and MSRD interpretation.
The large closed Boolean census is proved by native_decide (compiler trust),
while the quantified reflection lemmas below are ordinary kernel proofs. -/
namespace CorankTwo
set_option maxHeartbeats 0
set_option maxRecDepth 10000

abbrev B := Nat × Nat × Nat
abbrev V := Array Nat

def mulAux : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, a, b =>
    let t := (2*a) % 128
    let a' := if a.testBit 6 then Nat.xor t 3 else t
    Nat.xor (if b % 2 == 1 then a else 0) (mulAux n a' (b/2))

def mul (a b : Nat) : Nat := mulAux 7 a b

def table : Array Nat := (Array.range 16384).map (fun i => mul (i/128) (i%128))
def tmul (t : Array Nat) (a b : Nat) : Nat := t[a*128+b]!

def fp (t : Array Nat) (x : Nat) : Nat → Nat
  | 0 => x
  | n+1 => let z := fp t x n; tmul t z z

def validBasis (u : B) : Bool :=
  let (a,b,c) := u
  decide (0 < a ∧ a < b ∧ b < c ∧ c < 128) &&
  decide (b ≤ Nat.xor a b ∧ c ≤ Nat.xor a c ∧ c ≤ Nat.xor b c ∧ c ≤ Nat.xor (Nat.xor a b) c)

def bases : List B :=
  ((List.range 128).flatMap fun a =>
    ((List.range 128).filter fun b => decide (0<a ∧ a<b ∧ b ≤ Nat.xor a b)).flatMap fun b =>
      (List.range 128).map fun c => (a,b,c)).filter validBasis

def exponents (s : Nat) : Array Nat := ((List.range 7).filter fun j => j != 0 && j != s).toArray

def det (t : Array Nat) (s j : Nat) (u : B) : Nat :=
  let (a,b,c) := u
  let x := tmul t (tmul t b (fp t c s) ^^^ tmul t c (fp t b s)) (fp t a j)
  let y := tmul t (tmul t a (fp t c s) ^^^ tmul t c (fp t a s)) (fp t b j)
  let z := tmul t (tmul t a (fp t b s) ^^^ tmul t b (fp t a s)) (fp t c j)
  x ^^^ y ^^^ z

def rows (t : Array Nat) (s : Nat) : List V :=
  bases.map fun u => (exponents s).map (fun j => det t s j u)

/-- The first two nonzero coordinates are normalized to 1. Later coordinates
are the consecutive seven-bit digits of n. -/
def coeff (a b n j : Nat) : Nat :=
  if j == a || j == b then 1 else if b < j then (n >>> (7*(j-b-1))) % 128 else 0

def prefixDot (t : Array Nat) (h : V) (a b n : Nat) : Nat := Id.run do
  let mut d := h[a]! ^^^ h[b]!
  for j in [b+1:4] do
    d := d ^^^ tmul t h[j]! (coeff a b n j)
  return d

def fullDot (t : Array Nat) (h : V) (a b n x : Nat) : Nat :=
  prefixDot t h a b n ^^^ tmul t h[4]! x

def inverse (t : Array Nat) (a : Nat) : Nat :=
  ((List.range 128).find? fun b => tmul t a b == 1).getD 0

def fullMask : Nat := 2^128-1

/-- The mask contains only values whose literal determinant is checked zero.
No correctness premise about the inverse-search optimization is needed. -/
def mark (t inv : Array Nat) (h : V) (a b n : Nat) : Nat :=
  if h[4]! == 0 then
    if (List.range 128).all (fun x => fullDot t h a b n x == 0) then fullMask else 0
  else
    let x := tmul t inv[h[4]!]! (prefixDot t h a b n)
    if fullDot t h a b n x == 0 then 2^x else 0

def accumulate (t inv : Array Nat) (a b n : Nat) : List V → Nat → Nat
  | [], m => m
  | h::hs, m =>
    if m == fullMask then m else accumulate t inv a b n hs (m ||| mark t inv h a b n)

def checkPair (t inv : Array Nat) (hs : List V) (a b : Nat) : Bool :=
  if b == 4 then hs.any (fun h => h[a]! ^^^ h[b]! == 0)
  else (List.range (128^(3-b))).all (fun n => accumulate t inv a b n hs 0 == fullMask)

def checked (s : Nat) : Bool :=
  let t := table
  let inv := (Array.range 128).map (inverse t)
  let hs := rows t s
  bases.length == 11811 &&
  (List.range 5).all fun a => (List.range 5).all fun b =>
    if a < b then checkPair t inv hs a b else true

-- Separate bounded chunks make native replay practical without changing coverage.
def checkedOther (s : Nat) : Bool :=
  let t := table
  let inv := (Array.range 128).map (inverse t)
  let hs := rows t s
  bases.length == 11811 &&
  (List.range 5).all fun a => (List.range 5).all fun b =>
    if a < b ∧ 1 < b then checkPair t inv hs a b else true

def chunk (s start count : Nat) : Bool :=
  let t := table
  let inv := (Array.range 128).map (inverse t)
  let hs := rows t s
  (List.range count).all (fun n => accumulate t inv 0 1 (start+n) hs 0 == fullMask)

-- Generic reflection, independent of the particular finite computation.
theorem mark_sound (t inv : Array Nat) (h : V) (a b n x : Nat)
    (hx : x < 128) (hm : (mark t inv h a b n).testBit x = true) :
    fullDot t h a b n x = 0 := by
  unfold mark at hm
  split at hm
  · split at hm
    · rename_i hAll
      exact of_decide_eq_true (by simpa using List.all_eq_true.mp hAll x (List.mem_range.mpr hx))
    · simp at hm
  · dsimp only at hm
    split at hm
    · rename_i hzero
      rw [Nat.testBit_two_pow] at hm
      have he := of_decide_eq_true hm
      subst x
      simpa using hzero
    · simp at hm

theorem accumulate_sound (t inv : Array Nat) (a b n x : Nat) (hs : List V) (m : Nat)
    (hout : (accumulate t inv a b n hs m).testBit x = true) :
    m.testBit x = true ∨ ∃ h ∈ hs, (mark t inv h a b n).testBit x = true := by
  induction hs generalizing m with
  | nil => exact Or.inl hout
  | cons h hs ih =>
    unfold accumulate at hout
    split at hout
    · exact Or.inl hout
    · rcases ih _ hout with hor | ⟨h', hh', hbit⟩
      · rw [Nat.testBit_or, Bool.or_eq_true] at hor
        rcases hor with hm | hmark
        · exact Or.inl hm
        · exact Or.inr ⟨h,by simp,hmark⟩
      · exact Or.inr ⟨h',by simp [hh'],hbit⟩

theorem pair_checked {s a b : Nat} (hc : checked s = true) (ha : a < b) (hb : b < 5) :
    checkPair table ((Array.range 128).map (inverse table)) (rows table s) a b = true := by
  unfold checked at hc
  simp only [Bool.and_eq_true] at hc
  have h1 := (List.all_eq_true.mp hc.2) a (List.mem_range.mpr (Nat.lt_trans ha hb))
  have h2 := (List.all_eq_true.mp h1) b (List.mem_range.mpr hb)
  simpa [ha] using h2

theorem exclusion {s a b n x : Nat} (hc : checked s = true)
    (ha : a < b) (hb : b < 4) (hn : n < 128^(3-b)) (hx : x < 128) :
    ∃ h ∈ rows table s, fullDot table h a b n x = 0 := by
  have hp := pair_checked hc ha (by omega : b < 5)
  unfold checkPair at hp
  rw [if_neg (by simpa using (show b ≠ 4 by omega))] at hp
  have he := List.all_eq_true.mp hp n (List.mem_range.mpr hn)
  have heq : accumulate table ((Array.range 128).map (inverse table)) a b n (rows table s) 0 = fullMask := by simpa using he
  have hbit : (accumulate table ((Array.range 128).map (inverse table)) a b n (rows table s) 0).testBit x = true := by
    rw [heq]
    change (2^128-1 : Nat).testBit x = true
    rw [Nat.testBit_two_pow_sub_one]
    exact decide_eq_true hx
  rcases accumulate_sound table ((Array.range 128).map (inverse table)) a b n x (rows table s) 0 hbit with h0 | ⟨h,hh,hm⟩
  · simp at h0
  · exact ⟨h,hh,mark_sound _ _ _ _ _ _ _ hx hm⟩

theorem exclusion_last {s a : Nat} (hc : checked s = true) (ha : a < 4) :
    ∃ h ∈ rows table s, h[a]! ^^^ h[4]! = 0 := by
  have hp := pair_checked hc ha (by decide : 4 < 5)
  unfold checkPair at hp
  simp only [beq_self_eq_true, if_true] at hp
  obtain ⟨h,hh,hz⟩ := List.any_eq_true.mp hp
  exact ⟨h,hh,by simpa using hz⟩

theorem basis_valid_of_row {t : Array Nat} {s : Nat} {h : V} (hm : h ∈ rows t s) :
    ∃ u : B, validBasis u = true ∧ h = (exponents s).map (fun j => det t s j u) := by
  unfold rows at hm
  obtain ⟨u,hu,he⟩ := List.mem_map.mp hm
  exact ⟨u, (List.mem_filter.mp hu).2, he.symm⟩

theorem chunk_at {s start count n : Nat} (hc : chunk s start count = true)
    (hlo : start ≤ n) (hhi : n < start+count) :
    accumulate table ((Array.range 128).map (inverse table)) 0 1 n (rows table s) 0 = fullMask := by
  unfold chunk at hc
  have hidx : n-start < count := by omega
  have h := List.all_eq_true.mp hc (n-start) (List.mem_range.mpr hidx)
  have he : start + (n-start) = n := by omega
  rw [he] at h
  simpa using h

theorem checked_from_chunks {s : Nat} (ho : checkedOther s = true)
    (h0 : chunk s 0 4096 = true) (h1 : chunk s 4096 4096 = true)
    (h2 : chunk s 8192 4096 = true) (h3 : chunk s 12288 4096 = true) : checked s = true := by
  unfold checkedOther at ho
  simp only [Bool.and_eq_true] at ho
  unfold checked
  rw [Bool.and_eq_true]
  refine ⟨ho.1, List.all_eq_true.mpr ?_⟩
  intro a ha
  apply List.all_eq_true.mpr
  intro b hb
  by_cases hab : a < b
  · rw [if_pos hab]
    by_cases hbig : 1 < b
    · have hA := List.all_eq_true.mp ho.2 a ha
      have hB := List.all_eq_true.mp hA b hb
      simpa [hab,hbig] using hB
    · have hb1 : b = 1 := by omega
      have ha0 : a = 0 := by omega
      subst b
      subst a
      unfold checkPair
      simp only [Nat.reduceBEq, Bool.false_eq_true, if_false]
      apply List.all_eq_true.mpr
      intro n hn
      have hn' : n < 16384 := by simpa using List.mem_range.mp hn
      have h : accumulate table ((Array.range 128).map (inverse table)) 0 1 n (rows table s) 0 = fullMask := by
        by_cases hlt0 : n < 4096
        · exact chunk_at h0 (by omega) (by omega)
        by_cases hlt1 : n < 8192
        · exact chunk_at h1 (by omega) (by omega)
        by_cases hlt2 : n < 12288
        · exact chunk_at h2 (by omega) (by omega)
        exact chunk_at h3 (by omega) (by omega)
      simpa using h
  · simp [hab]

#print axioms exclusion
#print axioms exclusion_last
#print axioms basis_valid_of_row
#print axioms checked_from_chunks
end CorankTwo
