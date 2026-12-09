import Std
namespace FK65Positive71
set_option maxHeartbeats 0
set_option maxRecDepth 20000
set_option exponentiation.threshold 2048

-- Carryless product, then polynomial long division modulo X^10+X^7+1.
def raw : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, a, b => (if b % 2 = 1 then a else 0) ^^^ raw n (a*2) (b/2)

def rem : Nat → Nat → Nat
  | 0, a => a
  | n+1, a => rem n (if a.testBit (n+10) then a ^^^ (1153 <<< n) else a)

def mul (a b : Nat) : Nat := rem 10 (raw 10 a b)
def sq (a : Nat) : Nat := mul a a
def fr4 (a : Nat) : Nat := sq (sq a)
def trace5 (x : Nat) : Nat := x ^^^ fr4 x ^^^ fr4 (fr4 x) ^^^ fr4 (fr4 (fr4 x)) ^^^ fr4 (fr4 (fr4 (fr4 x)))
def g (x : Nat) : Nat :=
  let t := trace5 x
  let y := fr4 (fr4 (fr4 (fr4 x)))
  y ^^^ mul (mul (t ^^^ x) (t ^^^ y)) (sq (x ^^^ fr4 x))

-- A proof-producing bitset scan. It rejects duplicate or out-of-range values.
def scan : List Nat → Nat → Option Nat
  | [], a => some a
  | x::xs, a => if x >= 1024 || a.testBit x then none else scan xs (a ||| 2^x)

theorem scan_sound (l : List Nat) (a b : Nat) (h : scan l a = some b) :
    l.Nodup ∧ ∀ x ∈ l, x < 1024 ∧ a.testBit x = false := by
  induction l generalizing a with
  | nil => simp
  | cons x xs ih =>
    simp only [scan] at h
    split at h
    next hbad => contradiction
    next hgood =>
      have hn : x < 1024 ∧ a.testBit x = false := by simpa using hgood
      have hh := ih (a ||| 2^x) h
      constructor
      · rw [List.nodup_cons]
        refine ⟨?_,hh.1⟩
        intro hx
        have z := (hh.2 x hx).2
        simp [Nat.testBit_or] at z
      · intro y hy
        simp only [List.mem_cons] at hy
        rcases hy with rfl | hy
        · exact hn
        · have hz := hh.2 y hy
          refine ⟨hz.1,?_⟩
          have hz' := hz.2
          rw [Nat.testBit_or] at hz'
          exact (Bool.or_eq_false_iff.mp hz').1

theorem scan_append (l m : List Nat) (a b c : Nat) (h : scan l a = some b) (h' : scan m b = some c) : scan (l++m) a = some c := by
  induction l generalizing a with
  | nil => simp [scan] at h; simpa [h] using h'
  | cons x xs ih =>
    simp only [scan] at h
    split at h
    next => contradiction
    next hx =>
      simp only [List.cons_append,scan,if_neg hx]
      exact ih _ h

def chunk (s : Nat) := (List.range' s 64).map g
def m0 : Nat := 0
def m1 : Nat := 0xc0000000c000c30c033030003c0000000000000000000000000c00000000030000000c000c00000000000000000000000c00000000000300000030000000000000000000cc0c0000000000000003000000c00c00000c0000000f03000000000000000000000000000000000000000000c0000330000000c3
theorem c0 : scan (chunk 0) m0 = some m1 := by decide
def m2 : Nat := 0xc0000030c000c30c033030003c000000c000000000000000300ccc000003033000000c300f000000000000000030c0003c0c000000000330000030000030000000000300cc0c00000c00000030c300000cc00c00000c0000300fc3000000000c00c000000000330003000c0300000030c0300330000030c3
theorem c1 : scan (chunk 64) m1 = some m2 := by decide
def m3 : Nat := 0x30000000c0000c30c000c30c0330f0003c030000c30000c000003000300ccc000003333000000c30cf30c000c00c00300330c0003c0c00000000c330000030000030300000000300cc0c00c00c03000030c3c000ccc00c00300c0030300fc3000000000c00c030c0000033000f0c0c03c0003033c330033000c030c3
theorem c2 : scan (chunk 128) m2 = some m3 := by decide
def m4 : Nat := 0x3003000c000c0033c30c000c30c0330f00c3c033000c3c000c000003000f00ccc0000033330c0300c3ccffcc003c00f003c0330c00c3c0c30000000c33003003000003c300000000300cc0c00c00c03000030c3c030ccc00c00f00f0030300fc30000c0000c00cc30c00f00f3000f0c0c03c300f033c33c033300c030c3
theorem c3 : scan (chunk 192) m3 = some m4 := by decide
def m5 : Nat := 0x30030f0030c0c000c0033c30c000c30f0330f00c3c03300cc3c000c00c033003f00ccc03c0033330c0f00f3ccffcc00fc00f003c033cc00c3c0c30300000c33033303000003ff00c00c00300cf0c00c00c03000030c3c030ccc00f0cf00f0030f00fc30000c0000f00cf30c00f0cff000f0c0c03c300f03fc33c033300c033c3
theorem c4 : scan (chunk 256) m4 = some m5 := by decide
def m6 : Nat := 0xf0033f0030c0f000c0033c3cc000c30f0333f00c3c03300ccfc330c03f03f003f00cfc03c003333cc3f00f3ccffcc00fc00f00fc033cc00ffc0c303c0000c3303330300000fff00f30c0c300cf0c00c00c03000033c3c030fcc00f0cf0ff0033f00fc30000c00c0f00cf30c0cf0fff000fcc0c03f300f03fc33c033300c033c3
theorem c5 : scan (chunk 320) m5 = some m6 := by decide
def m7 : Nat := 0xf0033f0030c0f000c0333c3cc000c3cf3333f00c3c0330cccfc330f03f33f003fcccfc0fc03f333cc3f00f3ccffcc00fc00f00fc033cc00ffc0f303c0003f3f33330300000fff00f30c3cfc0cf0cc3c0fc0300c033c3c030fcc00f0cf0ff0033f00fc300c0c00c0f03cf30f0ff0fff000fcc0c0ff300f03fc33c033330f333c3
theorem c6 : scan (chunk 384) m6 = some m7 := by decide
def m8 : Nat := 0xf0033f003cc0f003f03f3c3cc000cfcf333ff03ffc033ccccfc33cf03ff3f003fcccfc0fc03f333cc3f30f3ccffcc00fc00f00fc033cc00ffc0f3c3c0003f3f333f0f03000fffc0f3cc3cfc0cf0cc3ccfc0f00c333c3f030ffc00f0cf0ff00fff03fc300c3cc0c0f03ff30f0ff0fff000fcc0c0fff00f03fc33c03f330f333c3
theorem c7 : scan (chunk 448) m7 = some m8 := by decide
def m9 : Nat := 0xf0033f0c3cc0f033f03f3c3ccc00ffcf33fff03ffc033ccccfcf3cf03ff3f0c3fccffc3fc0fff33cc3f30f3cfffcc00fc00f00fc0f3cc00ffc0f3f3c0003f3f333f0f03000fffccf3cf3fffccf0cc3ccfccf30c333c3ff30ffc00f0cf0ff00fff03fcf00c3cf0c0f03ff30f0ff0fff00ffcf0c0fff00f03fc33fc3f3f3f333c3
theorem c8 : scan (chunk 512) m8 = some m9 := by decide
def m10 : Nat := 0xf00f3f0c3cc0f033f03f3c3ccc03ffcf33fff0fffc03ffccffcf3cf03ff3f0cffccffcffc0ffff3cc3f3cf3fffffcc0fc0cf00fc0f3cc30ffc0f3f3c0003fff333f0f03f00ffffcf3cfffffcff0cc3ccfcff30c333f3ff30ffc00f0cf0ff00fff0ffcf30c3cf0c0f3fff33f0ffcfff0cffcf0c0fffc0f03fc33fc3f3f3f33fc3
theorem c9 : scan (chunk 576) m9 = some m10 := by decide
def m11 : Nat := 0xf00f3fcc3ccffc33f03f3c3ccc0fffcf33fff0fffc03ffccffcf3cf03ff3fccffcfffcfffcffff3ccff3ff3fffffcc0fcfcf00ff0f3cc3cfff0f3f3c0c0ffff33ff0f33fc0ffffcf3cfffffcff0cc3ccfcfff0c333ffff30ffc00f0cfcff00fff0ffff30c3cf0f0ffffff3fcffcfff0cffcf0c0fffc0f03fc3ffc3f3f3f3ffcf
theorem c10 : scan (chunk 640) m10 = some m11 := by decide
def m12 : Nat := 0xfc0f3fccfccffc3ff33ffc3ccc0fffcf33fff0fffc03ffccffcf3ff03ff3fccffcfffcffffffff3ccff3ff3fffffcccfcfcfccff0ffcc3cfff3ffffc0fcffff33ff0f33fc0ffffff3cfffffcff0cc3ccfcfff0c333ffff3fffc00f0cfcff03fff0fffff0c3ff0f0fffffffffffcfff3fffcf0f3ffffcf03fc3ffc3f3fff3ffff
theorem c11 : scan (chunk 704) m11 = some m12 := by decide
def m13 : Nat := 0xfcffffccfccfff3ff3fffc3cfc3fffcf3ffff0fffc3fffccffff3ffc3ff3fccffcfffcffffffff3ccff3ff3fffffccffcfcfcffffffcc3ffff3ffffc3fcffff33ff0f33fc0ffffff3ffffffcff0cf3cffcfff0cf33ffffffffc33f0ffcff03fff0fffff3f3ff0f0fffffffffffffff3fffff0ffffffff03fc3ffc3f3fff3ffff
theorem c12 : scan (chunk 768) m12 = some m13 := by decide
def m14 : Nat := 0xfcffffffffcfff3fffffff3fffffffcf3ffff0fffcffffccffff3ffc3ff3ffcffcfffcffffffff3ccff3ffffffffccffcfffcffffffff3ffffffffff3fcffff33ff0fffffcffffff3ffffffcff3cffcffcfff3cf3fffffffffc3ff3ffcffcffff0fffff3f3ffff0fffffffffffffffffffff0ffffffffc3fc3ffc3f3fff3ffff
theorem c13 : scan (chunk 832) m13 = some m14 := by decide
def m15 : Nat := 0xfcffffffffffff3fffffffffffffffcffffffcffffffffcfffff3ffc3fffffcffffffcffffffff3cfff3ffffffffcfffcfffffffffffffffffffffff3ffffffffffffffffcffffffffffffffffffffcffcfff3ffffffffffffc3ff3ffcffcffff3fffffff3ffffffffffffffffffffffffff0fffffffff3fcffffffffff3ffff
theorem c14 : scan (chunk 896) m14 = some m15 := by decide
def m16 : Nat := 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
theorem c15 : scan (chunk 960) m15 = some m16 := by decide
theorem whole : scan ((List.range' 0 1024).map g) 0 = some m16 := by
  have h0 := c0
  have h1 := scan_append _ _ _ _ _ h0 c1
  simp only [chunk, ← List.map_append] at h1
  have hr1 : List.range' 0 64 ++ List.range' 64 64 = List.range' 0 128 := List.range'_append (s:=0) (m:=64) (n:=64) (step:=1)
  simp only [chunk] at h0
  rw [hr1] at h1
  have h2 := scan_append _ _ _ _ _ h1 c2
  simp only [chunk, ← List.map_append] at h2
  have hr2 : List.range' 0 128 ++ List.range' 128 64 = List.range' 0 192 := List.range'_append (s:=0) (m:=128) (n:=64) (step:=1)
  rw [hr2] at h2
  have h3 := scan_append _ _ _ _ _ h2 c3
  simp only [chunk, ← List.map_append] at h3
  have hr3 : List.range' 0 192 ++ List.range' 192 64 = List.range' 0 256 := List.range'_append (s:=0) (m:=192) (n:=64) (step:=1)
  rw [hr3] at h3
  have h4 := scan_append _ _ _ _ _ h3 c4
  simp only [chunk, ← List.map_append] at h4
  have hr4 : List.range' 0 256 ++ List.range' 256 64 = List.range' 0 320 := List.range'_append (s:=0) (m:=256) (n:=64) (step:=1)
  rw [hr4] at h4
  have h5 := scan_append _ _ _ _ _ h4 c5
  simp only [chunk, ← List.map_append] at h5
  have hr5 : List.range' 0 320 ++ List.range' 320 64 = List.range' 0 384 := List.range'_append (s:=0) (m:=320) (n:=64) (step:=1)
  rw [hr5] at h5
  have h6 := scan_append _ _ _ _ _ h5 c6
  simp only [chunk, ← List.map_append] at h6
  have hr6 : List.range' 0 384 ++ List.range' 384 64 = List.range' 0 448 := List.range'_append (s:=0) (m:=384) (n:=64) (step:=1)
  rw [hr6] at h6
  have h7 := scan_append _ _ _ _ _ h6 c7
  simp only [chunk, ← List.map_append] at h7
  have hr7 : List.range' 0 448 ++ List.range' 448 64 = List.range' 0 512 := List.range'_append (s:=0) (m:=448) (n:=64) (step:=1)
  rw [hr7] at h7
  have h8 := scan_append _ _ _ _ _ h7 c8
  simp only [chunk, ← List.map_append] at h8
  have hr8 : List.range' 0 512 ++ List.range' 512 64 = List.range' 0 576 := List.range'_append (s:=0) (m:=512) (n:=64) (step:=1)
  rw [hr8] at h8
  have h9 := scan_append _ _ _ _ _ h8 c9
  simp only [chunk, ← List.map_append] at h9
  have hr9 : List.range' 0 576 ++ List.range' 576 64 = List.range' 0 640 := List.range'_append (s:=0) (m:=576) (n:=64) (step:=1)
  rw [hr9] at h9
  have h10 := scan_append _ _ _ _ _ h9 c10
  simp only [chunk, ← List.map_append] at h10
  have hr10 : List.range' 0 640 ++ List.range' 640 64 = List.range' 0 704 := List.range'_append (s:=0) (m:=640) (n:=64) (step:=1)
  rw [hr10] at h10
  have h11 := scan_append _ _ _ _ _ h10 c11
  simp only [chunk, ← List.map_append] at h11
  have hr11 : List.range' 0 704 ++ List.range' 704 64 = List.range' 0 768 := List.range'_append (s:=0) (m:=704) (n:=64) (step:=1)
  rw [hr11] at h11
  have h12 := scan_append _ _ _ _ _ h11 c12
  simp only [chunk, ← List.map_append] at h12
  have hr12 : List.range' 0 768 ++ List.range' 768 64 = List.range' 0 832 := List.range'_append (s:=0) (m:=768) (n:=64) (step:=1)
  rw [hr12] at h12
  have h13 := scan_append _ _ _ _ _ h12 c13
  simp only [chunk, ← List.map_append] at h13
  have hr13 : List.range' 0 832 ++ List.range' 832 64 = List.range' 0 896 := List.range'_append (s:=0) (m:=832) (n:=64) (step:=1)
  rw [hr13] at h13
  have h14 := scan_append _ _ _ _ _ h13 c14
  simp only [chunk, ← List.map_append] at h14
  have hr14 : List.range' 0 896 ++ List.range' 896 64 = List.range' 0 960 := List.range'_append (s:=0) (m:=896) (n:=64) (step:=1)
  rw [hr14] at h14
  have h15 := scan_append _ _ _ _ _ h14 c15
  simp only [chunk, ← List.map_append] at h15
  have hr15 : List.range' 0 960 ++ List.range' 960 64 = List.range' 0 1024 := List.range'_append (s:=0) (m:=960) (n:=64) (step:=1)
  rw [hr15] at h15
  exact h15
theorem nodup : ((List.range 1024).map g).Nodup := by
  rw [List.range_eq_range']
  exact (scan_sound _ _ _ whole).1

theorem injective (a b : Fin 1024) (h : g a.val = g b.val) : a = b := by
  have p := List.pairwise_iff_getElem.mp (List.nodup_iff_pairwise_ne.mp nodup)
  apply Fin.ext
  by_cases hn : a.val = b.val
  · exact hn
  · have hlt : a.val < b.val ∨ b.val < a.val := by omega
    rcases hlt with hab | hba
    · have ne := p a.val b.val (by simpa using a.isLt) (by simpa using b.isLt) hab
      simp only [List.getElem_map,List.getElem_range] at ne
      exact False.elim (ne h)
    · have ne := p b.val a.val (by simpa using b.isLt) (by simpa using a.isLt) hba
      simp only [List.getElem_map,List.getElem_range] at ne
      exact False.elim (ne h.symm)
#print axioms scan_sound
#print axioms whole
#print axioms injective
end FK65Positive71
