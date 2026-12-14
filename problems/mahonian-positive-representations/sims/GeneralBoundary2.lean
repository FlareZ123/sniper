import Std
namespace GeneralBoundary2

def startCut (L : Nat) (partialCreated partialActive lastFullEnded : Bool) : Nat :=
  if partialCreated then L + (if partialActive then 1 else 0) + (if partialActive then 0 else 1)
  else L + (if lastFullEnded then 1 else 0)

theorem startCut_eq (L : Nat) (c a e : Bool) :
    startCut L c a e = L + (if c || e then 1 else 0) := by
  cases c <;> cases a <;> cases e <;> simp [startCut]

def choices (lo hi : Nat) : Nat := hi-lo

structure Offsets where
  L : Nat
  R : Nat
  a : Nat
  g : Nat
  b : Nat
  d : Nat

def shift (o : Offsets) : Nat := o.L+o.R+o.g+o.d

def closeStart (o : Offsets) (h : Nat) : Nat := choices (o.L+o.a) (h+1-o.R-o.b)
def openStart (o : Offsets) (h : Nat) : Nat := choices (o.L+o.a) (h+1-o.R-o.d)
def stayAppend (o : Offsets) (h : Nat) : Nat := choices (o.L+o.g) (h-o.R-o.d)
def closeAppend (o : Offsets) (h : Nat) : Nat := choices (o.L+o.g) (h-o.R-o.b)

theorem shift_lengths (o : Offsets) (j : Nat) (h : Nat)
    (ha : o.g ≤ o.a) (hb : o.d ≤ o.b) (hh : h = shift o+j) :
    closeStart o h = j+1-(o.a-o.g)-(o.b-o.d) ∧
    openStart o h = j+1-(o.a-o.g) ∧
    stayAppend o h = j ∧
    closeAppend o h = j-(o.b-o.d) := by
  simp [closeStart,openStart,stayAppend,closeAppend,choices,shift] at *
  omega

theorem below_shift (o : Offsets) (h : Nat)
    (ha : o.g ≤ o.a) (hb : o.d ≤ o.b) (hh : h < shift o) :
    closeStart o h = 0 ∧ openStart o h = 0 ∧
    stayAppend o h = 0 ∧ closeAppend o h = 0 := by
  simp [closeStart,openStart,stayAppend,closeAppend,choices,shift] at *
  omega

theorem close_preserves_floor (o : Offsets) (h : Nat)
    (hb : o.d ≤ o.b) (live : closeAppend o h > 0) : shift o ≤ h-1 := by
  simp [closeAppend,choices,shift] at *
  omega

theorem translate_start (L a g k x : Nat) (ha : g ≤ a) :
    L+a+k+x = (L+g)+(a-g)+k+x := by omega

theorem translate_append (L g k : Nat) : L+g+k = (L+g)+k := rfl

theorem lower_jet_cutoff (g b u t j : Nat)
    (hcover : u ≤ g+b) (hn : t+b ≤ u) (hj : j < t) : j < g := by omega

theorem enough_blocks (n m t b : Nat) (hm : 0 < m) (h : m*(t+b) ≤ n) :
    t+b ≤ n/m := by
  apply (Nat.le_div_iff_mul_le hm).2
  simpa [Nat.mul_comm] using h

#print axioms startCut_eq
#print axioms shift_lengths
#print axioms below_shift
#print axioms close_preserves_floor
#print axioms translate_start
#print axioms lower_jet_cutoff
#print axioms enough_blocks
end GeneralBoundary2
