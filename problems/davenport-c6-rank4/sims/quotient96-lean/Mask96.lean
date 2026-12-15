import Quotient96

namespace Mask96
open Quotient96
abbrev Mask := Nat

def code (v : V) : Nat := v.1.val + 5*v.2.1.val + 25*v.2.2.1.val + 125*v.2.2.2.val

theorem code_lt (v : V) : code v < 625 := by
  rcases v with ⟨a,b,c,d⟩
  have := a.isLt; have := b.isLt; have := c.isLt; have := d.isLt
  unfold code; dsimp; omega

theorem code_inj {v w : V} (h : code v = code w) : v = w := by
  rcases v with ⟨a,b,c,d⟩; rcases w with ⟨e,f,g,h'⟩
  have ha := a.isLt; have hb := b.isLt; have hc := c.isLt; have hd := d.isLt
  have he := e.isLt; have hf := f.isLt; have hg := g.isLt; have hh := h'.isLt
  unfold code at h; dsimp at h
  have h1 : a.val = e.val := by omega
  have h2 : b.val = f.val := by omega
  have h3 : c.val = g.val := by omega
  have h4 : d.val = h'.val := by omega
  rw [Fin.ext h1,Fin.ext h2,Fin.ext h3,Fin.ext h4]

def decode (n : Nat) : V :=
  (⟨n % 5, Nat.mod_lt _ (by decide)⟩,
   ⟨n / 5 % 5, Nat.mod_lt _ (by decide)⟩,
   ⟨n / 25 % 5, Nat.mod_lt _ (by decide)⟩,
   ⟨n / 125 % 5, Nat.mod_lt _ (by decide)⟩)

theorem decode_code (v : V) : decode (code v) = v := by
  rcases v with ⟨a,b,c,d⟩
  have ha := a.isLt; have hb := b.isLt; have hc := c.isLt; have hd := d.isLt
  simp only [decode,code,Prod.mk.injEq]
  refine ⟨?_,?_,?_,?_⟩ <;> apply Fin.ext <;> dsimp <;> omega

def allV : List V := (List.range 625).map decode

theorem mem_allV (v : V) : v ∈ allV := by
  exact List.mem_map.mpr ⟨code v,List.mem_range.mpr (code_lt v),decode_code v⟩

def maskOf : List V → Mask
  | [] => 0
  | v::l => (2 ^ code v) ||| maskOf l

def memMask (v : V) (m : Mask) : Prop := m.testBit (code v)=true

theorem bit_maskOf (l : List V) (n : Nat) :
    (maskOf l).testBit n = true ↔ ∃ v ∈ l, code v = n := by
  induction l with
  | nil => simp [maskOf,Nat.zero_testBit]
  | cons v l ih =>
    simp only [maskOf,Nat.testBit_or,Nat.testBit_two_pow,Bool.or_eq_true,decide_eq_true_eq,ih,List.mem_cons]
    constructor
    · rintro (h | ⟨w,hw,hc⟩)
      · exact ⟨v,Or.inl rfl,h⟩
      · exact ⟨w,Or.inr hw,hc⟩
    · rintro ⟨w,(rfl|hw),hc⟩
      · exact Or.inl hc
      · exact Or.inr ⟨w,hw,hc⟩

theorem bit_code (l : List V) (v : V) : memMask v (maskOf l) ↔ v ∈ l := by
  unfold memMask; rw [bit_maskOf]
  constructor
  · rintro ⟨w,hw,h⟩; exact (code_inj h) ▸ hw
  · intro h; exact ⟨v,h,rfl⟩

-- A Boolean inclusion check on arbitrary Nat masks (no boundedness premise).
def subsetMask (m n : Mask) : Bool := decide (m &&& n = m)
theorem subset_sound {m n : Mask} (h : subsetMask m n = true) {v : V}
    (hv : memMask v m) : memMask v n := by
  have hh : m &&& n = m := of_decide_eq_true h
  have hb := congrArg (fun x : Nat => x.testBit (code v)) hh
  simp [memMask,Nat.testBit_and] at hv ⊢
  simpa [Nat.testBit_and,hv] using hb

theorem mem_union (v : V) (m n : Mask) : memMask v (m ||| n) ↔ memMask v m ∨ memMask v n := by
  simp [memMask,Nat.testBit_or]

theorem disjoint_false_sound {m n : Mask} (h : m &&& n ≠ 0) :
    ∃ k, m.testBit k = true ∧ n.testBit k = true := by
  classical
  by_cases hn : ∃ k, m.testBit k = true ∧ n.testBit k = true
  · exact hn
  · exfalso
    apply h
    apply Nat.eq_of_testBit_eq; intro k
    simp only [Nat.testBit_and,Nat.zero_testBit]
    cases hm : m.testBit k <;> cases hn' : n.testBit k <;> simp_all

inductive Axis where | a | b | c | d
  deriving DecidableEq, Repr

def stride : Axis → Nat
  | .a => 1 | .b => 5 | .c => 25 | .d => 125

def digit (k : Axis) (v : V) : F :=
  match k with
  | .a => v.1 | .b => v.2.1 | .c => v.2.2.1 | .d => v.2.2.2

def axisVec (k : Axis) (s : F) : V :=
  match k with
  | .a => (s,0,0,0) | .b => (0,s,0,0) | .c => (0,0,s,0) | .d => (0,0,0,s)

theorem axis_code_low (k : Axis) (s : F) (v : V)
    (h : (digit k v).val + s.val < 5) :
    code (add (axisVec k s) v) = code v + s.val * stride k := by
  rcases v with ⟨a,b,c,d⟩
  cases k <;> simp [digit,axisVec,stride,code,add,Fin.val_add] at * <;> omega

theorem axis_code_high (k : Axis) (s : F) (v : V)
    (h : 5 ≤ (digit k v).val+s.val) :
    code v = code (add (axisVec k s) v) + (5-s.val)*stride k := by
  rcases v with ⟨a,b,c,d⟩
  have hs := s.isLt; have ha := a.isLt; have hb := b.isLt; have hc := c.isLt; have hd := d.isLt
  cases k <;> simp [digit,axisVec,stride,code,add,Fin.val_add] at * <;> omega

def low (k : Axis) (s : F) : List V := allV.filter (fun v => (digit k v).val + s.val < 5)
def high (k : Axis) (s : F) : List V := allV.filter (fun v => 5 ≤ (digit k v).val + s.val)
theorem mem_low (k : Axis) (s : F) (v : V) : v ∈ low k s ↔ (digit k v).val + s.val < 5 := by
  simp [low,mem_allV]
theorem mem_high (k : Axis) (s : F) (v : V) : v ∈ high k s ↔ 5 ≤ (digit k v).val + s.val := by
  simp [high,mem_allV]

def lowMask (k : Axis) (s : F) : Mask :=
  match k with
  | .a => match s.val with
    | 0 => 0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
    | 1 => 0xf7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef
    | 2 => 0x739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce7
    | 3 => 0x318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c63
    | 4 => 0x108421084210842108421084210842108421084210842108421084210842108421084210842108421084210842108421084210842108421084210842108421084210842108421084210842108421
    | _ => 0
  | .b => match s.val with
    | 0 => 0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
    | 1 => 0xfffff07ffff83ffffc1ffffe0fffff07ffff83ffffc1ffffe0fffff07ffff83ffffc1ffffe0fffff07ffff83ffffc1ffffe0fffff07ffff83ffffc1ffffe0fffff07ffff83ffffc1ffffe0fffff
    | 2 => 0x7fff003fff801fffc00fffe007fff003fff801fffc00fffe007fff003fff801fffc00fffe007fff003fff801fffc00fffe007fff003fff801fffc00fffe007fff003fff801fffc00fffe007fff
    | 3 => 0x3ff0001ff8000ffc0007fe0003ff0001ff8000ffc0007fe0003ff0001ff8000ffc0007fe0003ff0001ff8000ffc0007fe0003ff0001ff8000ffc0007fe0003ff0001ff8000ffc0007fe0003ff
    | 4 => 0x1f00000f800007c00003e00001f00000f800007c00003e00001f00000f800007c00003e00001f00000f800007c00003e00001f00000f800007c00003e00001f00000f800007c00003e00001f
    | _ => 0
  | .c => match s.val with
    | 0 => 0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
    | 1 => 0xfffffffffffffffffffffffff0000007ffffffffffffffffffffffff8000003ffffffffffffffffffffffffc000001ffffffffffffffffffffffffe000000fffffffffffffffffffffffff
    | 2 => 0x7ffffffffffffffffff0000000000003ffffffffffffffffff8000000000001ffffffffffffffffffc000000000000ffffffffffffffffffe0000000000007ffffffffffffffffff
    | 3 => 0x3ffffffffffff0000000000000000001ffffffffffff8000000000000000000ffffffffffffc0000000000000000007fffffffffffe0000000000000000003ffffffffffff
    | 4 => 0x1ffffff0000000000000000000000000ffffff80000000000000000000000007fffffc0000000000000000000000003fffffe0000000000000000000000001ffffff
    | _ => 0
  | .d => match s.val with
    | 0 => 0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
    | 1 => 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
    | 2 => 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
    | 3 => 0x3ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff
    | 4 => 0x1fffffffffffffffffffffffffffffff
    | _ => 0

def highMask (k : Axis) (s : F) : Mask :=
  match k with
  | .a => match s.val with
    | 0 => 0x0
    | 1 => 0x1084210842108421084210842108421084210842108421084210842108421084210842108421084210842108421084210842108421084210842108421084210842108421084210842108421084210
    | 2 => 0x18c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318c6318
    | 3 => 0x1ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739ce739c
    | 4 => 0x1ef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bdef7bde
    | _ => 0
  | .b => match s.val with
    | 0 => 0x0
    | 1 => 0x1f00000f800007c00003e00001f00000f800007c00003e00001f00000f800007c00003e00001f00000f800007c00003e00001f00000f800007c00003e00001f00000f800007c00003e00001f00000
    | 2 => 0x1ff8000ffc0007fe0003ff0001ff8000ffc0007fe0003ff0001ff8000ffc0007fe0003ff0001ff8000ffc0007fe0003ff0001ff8000ffc0007fe0003ff0001ff8000ffc0007fe0003ff0001ff8000
    | 3 => 0x1fffc00fffe007fff003fff801fffc00fffe007fff003fff801fffc00fffe007fff003fff801fffc00fffe007fff003fff801fffc00fffe007fff003fff801fffc00fffe007fff003fff801fffc00
    | 4 => 0x1ffffe0fffff07ffff83ffffc1ffffe0fffff07ffff83ffffc1ffffe0fffff07ffff83ffffc1ffffe0fffff07ffff83ffffc1ffffe0fffff07ffff83ffffc1ffffe0fffff07ffff83ffffc1ffffe0
    | _ => 0
  | .c => match s.val with
    | 0 => 0x0
    | 1 => 0x1ffffff0000000000000000000000000ffffff80000000000000000000000007fffffc0000000000000000000000003fffffe0000000000000000000000001ffffff0000000000000000000000000
    | 2 => 0x1ffffffffffff8000000000000000000ffffffffffffc0000000000000000007fffffffffffe0000000000000000003ffffffffffff0000000000000000001ffffffffffff8000000000000000000
    | 3 => 0x1ffffffffffffffffffc000000000000ffffffffffffffffffe0000000000007ffffffffffffffffff0000000000003ffffffffffffffffff8000000000001ffffffffffffffffffc000000000000
    | 4 => 0x1ffffffffffffffffffffffffe000000fffffffffffffffffffffffff0000007ffffffffffffffffffffffff8000003ffffffffffffffffffffffffc000001ffffffffffffffffffffffffe000000
    | _ => 0
  | .d => match s.val with
    | 0 => 0x0
    | 1 => 0x1fffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
    | 2 => 0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
    | 3 => 0x1fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc00000000000000000000000000000000000000000000000000000000000000
    | 4 => 0x1ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0000000000000000000000000000000
    | _ => 0

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
set_option exponentiation.threshold 10000 in
theorem literal_masks_correct (k : Axis) (s : F) :
    lowMask k s = maskOf (low k s) ∧ highMask k s = maskOf (high k s) := by
  have hs : s.val = 0 ∨ s.val = 1 ∨ s.val = 2 ∨ s.val = 3 ∨ s.val = 4 := by
    have := s.isLt; omega
  rcases hs with hs|hs|hs|hs|hs
  · have hs' : s = (0 : F) := Fin.ext hs
    subst s; cases k <;> decide
  · have hs' : s = (1 : F) := Fin.ext hs
    subst s; cases k <;> decide
  · have hs' : s = (2 : F) := Fin.ext hs
    subst s; cases k <;> decide
  · have hs' : s = (3 : F) := Fin.ext hs
    subst s; cases k <;> decide
  · have hs' : s = (4 : F) := Fin.ext hs
    subst s; cases k <;> decide

def rotate (k : Axis) (s : F) (m : Mask) : Mask :=
  ((m &&& lowMask k s) <<< (s.val * stride k)) |||
  ((m &&& highMask k s) >>> ((5-s.val)*stride k))

-- One-sided soundness for arbitrary approximate masks.
theorem rotate_mem (k : Axis) (s : F) (m : Mask) (v : V) (hv : memMask v (rotate k s m)) :
    ∃ x, memMask x m ∧ add (axisVec k s) x = v := by
  simp only [memMask,rotate,(literal_masks_correct k s).1,(literal_masks_correct k s).2,
    Nat.testBit_or,Nat.testBit_shiftLeft,Nat.testBit_shiftRight,Nat.testBit_and,
    Bool.or_eq_true,Bool.and_eq_true,decide_eq_true_eq,bit_maskOf] at hv
  rcases hv with ⟨hn,hm,x,hx,hcode⟩ | ⟨hm,x,hx,hcode⟩
  · have hc := axis_code_low k s x ((mem_low k s x).1 hx)
    refine ⟨x,?_,code_inj (by omega)⟩
    unfold memMask; rwa [hcode]
  · have hc := axis_code_high k s x ((mem_high k s x).1 hx)
    refine ⟨x,?_,code_inj (by omega)⟩
    unfold memMask; rwa [hcode]

theorem rotate_bit_bound (k : Axis) (s : F) (m : Mask) (n : Nat) (hv : (rotate k s m).testBit n = true) : n < 625 := by
  simp only [rotate,(literal_masks_correct k s).1,(literal_masks_correct k s).2,
    Nat.testBit_or,Nat.testBit_shiftLeft,Nat.testBit_shiftRight,Nat.testBit_and,
    Bool.or_eq_true,Bool.and_eq_true,decide_eq_true_eq,bit_maskOf] at hv
  rcases hv with ⟨hn,hm,x,hx,hcode⟩ | ⟨hm,x,hx,hcode⟩
  · have hc := axis_code_low k s x ((mem_low k s x).1 hx)
    have hb := code_lt (add (axisVec k s) x); omega
  · have hc := axis_code_high k s x ((mem_high k s x).1 hx)
    have hb := code_lt (add (axisVec k s) x); omega

def translate (a : V) (m : Mask) : Mask :=
  rotate .d a.2.2.2 (rotate .c a.2.2.1 (rotate .b a.2.1 (rotate .a a.1 m)))

theorem axis_decomp (a : V) :
    add (axisVec .d a.2.2.2) (add (axisVec .c a.2.2.1) (add (axisVec .b a.2.1) (axisVec .a a.1))) = a := by
  rcases a with ⟨a,b,c,d⟩
  simp [add,axisVec,Fin.zero_add,Fin.add_zero]

theorem translate_mem (a : V) (m : Mask) (v : V) (hv : memMask v (translate a m)) :
    ∃ x, memMask x m ∧ add a x = v := by
  obtain ⟨v3,h3,rfl⟩ := rotate_mem .d a.2.2.2 _ v hv
  obtain ⟨v2,h2,rfl⟩ := rotate_mem .c a.2.2.1 _ v3 h3
  obtain ⟨v1,h1,rfl⟩ := rotate_mem .b a.2.1 _ v2 h2
  obtain ⟨x,hx,rfl⟩ := rotate_mem .a a.1 _ v1 h1
  refine ⟨x,hx,?_⟩
  calc
    add a x = add (add (axisVec .d a.2.2.2) (add (axisVec .c a.2.2.1) (add (axisVec .b a.2.1) (axisVec .a a.1)))) x :=
      congrArg (fun z => add z x) (axis_decomp a).symm
    _ = _ := by simp only [add_assoc]

#print axioms subset_sound
#print axioms disjoint_false_sound
#print axioms literal_masks_correct
#print axioms translate_mem
end Mask96
