import Std
import Std.Tactic

namespace PaletteRelayHub27

def inA (r : Nat) : Prop := r % 4 = 1 ∨ r % 4 = 2
def inB (r : Nat) : Prop := r % 4 = 3 ∨ r % 4 = 0

def hitA (a lo hi : Nat) : Prop := ∃ t, lo ≤ t ∧ t ≤ hi ∧ inA (a+t)
def hitB (a lo hi : Nat) : Prop := ∃ t, lo ≤ t ∧ t ≤ hi ∧ inB (a+t)

-- A three-consecutive-count interval reaches either adjacent pair of residues.
theorem three_hits_A (a lo hi : Nat) (h : lo+2 ≤ hi) : hitA a lo hi := by
  unfold hitA inA
  by_cases h0 : (a+lo)%4 = 1 ∨ (a+lo)%4 = 2
  · exact ⟨lo, by omega, by omega, h0⟩
  by_cases h1 : (a+lo+1)%4 = 1 ∨ (a+lo+1)%4 = 2
  · exact ⟨lo+1, by omega, by omega, by omega⟩
  · exact ⟨lo+2, by omega, by omega, by omega⟩

theorem three_hits_B (a lo hi : Nat) (h : lo+2 ≤ hi) : hitB a lo hi := by
  unfold hitB inB
  by_cases h0 : (a+lo)%4 = 3 ∨ (a+lo)%4 = 0
  · exact ⟨lo, by omega, by omega, h0⟩
  by_cases h1 : (a+lo+1)%4 = 3 ∨ (a+lo+1)%4 = 0
  · exact ⟨lo+1, by omega, by omega, by omega⟩
  · exact ⟨lo+2, by omega, by omega, by omega⟩

-- n1 safe ones, n3 safe zeros, m independent free edges.
-- At most u unsafe edges gives exactly this integer interval of total ones.
def lower (n1 u : Nat) := n1-u
def upper (n1 n3 m u : Nat) := min (n1+n3+m) (n1+m+u)

theorem two_exceptions (a n1 n3 m : Nat) (hd : 2 ≤ n1+n3+m) :
    hitA a (lower n1 2) (upper n1 n3 m 2) := by
  apply three_hits_A
  unfold lower upper
  omega

theorem one_exception_nonuniform (a n1 n3 m : Nat) (hd : 2 ≤ n1+n3+m)
    (h : 0 < m ∨ (0 < n1 ∧ 0 < n3)) :
    hitA a (lower n1 1) (upper n1 n3 m 1) := by
  apply three_hits_A
  unfold lower upper
  omega

theorem two_free_safe (a n1 n3 m : Nat) (h : 2 ≤ m) :
    hitA a (lower n1 0) (upper n1 n3 m 0) := by
  apply three_hits_A
  unfold lower upper
  omega

-- All constant type D1: A-safe bits all one and B-safe bits all zero.
-- One exception fails exactly for the odd degree/offset pair below.
theorem uniform_D1_failure (a d : Nat) (hd : 2 ≤ d) :
    (¬ hitA a (d-1) d ∧ ¬ hitB a 0 1) ↔ (a%4=1 ∧ d%4=3) := by
  unfold hitA hitB inA inB
  constructor
  · rintro ⟨ha,hb⟩
    have h0 : (a+(0))%4 ≠ 3 ∧ (a+(0))%4 ≠ 0 := by
      constructor
      · intro hp; exact hb ⟨0, by omega, by omega, Or.inl hp⟩
      · intro hp; exact hb ⟨0, by omega, by omega, Or.inr hp⟩
    have h1 : (a+(1))%4 ≠ 3 ∧ (a+(1))%4 ≠ 0 := by
      constructor
      · intro hp; exact hb ⟨1, by omega, by omega, Or.inl hp⟩
      · intro hp; exact hb ⟨1, by omega, by omega, Or.inr hp⟩
    have h2 : (a+(d-1))%4 ≠ 1 ∧ (a+(d-1))%4 ≠ 2 := by
      constructor
      · intro hp; exact ha ⟨d-1, by omega, by omega, Or.inl hp⟩
      · intro hp; exact ha ⟨d-1, by omega, by omega, Or.inr hp⟩
    have h3 : (a+(d))%4 ≠ 1 ∧ (a+(d))%4 ≠ 2 := by
      constructor
      · intro hp; exact ha ⟨d, by omega, by omega, Or.inl hp⟩
      · intro hp; exact ha ⟨d, by omega, by omega, Or.inr hp⟩
    omega
  · rintro ⟨ha,hdm⟩
    constructor <;> rintro ⟨t,htlo,hthi,h⟩ <;> omega

theorem uniform_D3_failure (a d : Nat) (hd : 2 ≤ d) :
    (¬ hitA a 0 1 ∧ ¬ hitB a (d-1) d) ↔ (a%4=3 ∧ d%4=3) := by
  unfold hitA hitB inA inB
  constructor
  · rintro ⟨ha,hb⟩
    have h0 : (a+(0))%4 ≠ 1 ∧ (a+(0))%4 ≠ 2 := by
      constructor
      · intro hp; exact ha ⟨0, by omega, by omega, Or.inl hp⟩
      · intro hp; exact ha ⟨0, by omega, by omega, Or.inr hp⟩
    have h1 : (a+(1))%4 ≠ 1 ∧ (a+(1))%4 ≠ 2 := by
      constructor
      · intro hp; exact ha ⟨1, by omega, by omega, Or.inl hp⟩
      · intro hp; exact ha ⟨1, by omega, by omega, Or.inr hp⟩
    have h2 : (a+(d-1))%4 ≠ 3 ∧ (a+(d-1))%4 ≠ 0 := by
      constructor
      · intro hp; exact hb ⟨d-1, by omega, by omega, Or.inl hp⟩
      · intro hp; exact hb ⟨d-1, by omega, by omega, Or.inr hp⟩
    have h3 : (a+(d))%4 ≠ 3 ∧ (a+(d))%4 ≠ 0 := by
      constructor
      · intro hp; exact hb ⟨d, by omega, by omega, Or.inl hp⟩
      · intro hp; exact hb ⟨d, by omega, by omega, Or.inr hp⟩
    omega
  · rintro ⟨ha,hdm⟩
    constructor <;> rintro ⟨t,htlo,hthi,h⟩ <;> omega

-- If exactly one free bit is present, failure of both safe intervals is rigid.
theorem one_free_failure (a n1 n3 : Nat) :
    (¬ hitA a n1 (n1+1) ∧ ¬ hitB a n3 (n3+1)) ↔
    ((a+n1)%4=3 ∧ (a+n3)%4=1) := by
  unfold hitA hitB inA inB
  constructor
  · rintro ⟨ha,hb⟩
    have h0 : (a+(n1))%4 ≠ 1 ∧ (a+(n1))%4 ≠ 2 := by
      constructor
      · intro hp; exact ha ⟨n1, by omega, by omega, Or.inl hp⟩
      · intro hp; exact ha ⟨n1, by omega, by omega, Or.inr hp⟩
    have h1 : (a+(n1+1))%4 ≠ 1 ∧ (a+(n1+1))%4 ≠ 2 := by
      constructor
      · intro hp; exact ha ⟨n1+1, by omega, by omega, Or.inl hp⟩
      · intro hp; exact ha ⟨n1+1, by omega, by omega, Or.inr hp⟩
    have h2 : (a+(n3))%4 ≠ 3 ∧ (a+(n3))%4 ≠ 0 := by
      constructor
      · intro hp; exact hb ⟨n3, by omega, by omega, Or.inl hp⟩
      · intro hp; exact hb ⟨n3, by omega, by omega, Or.inr hp⟩
    have h3 : (a+(n3+1))%4 ≠ 3 ∧ (a+(n3+1))%4 ≠ 0 := by
      constructor
      · intro hp; exact hb ⟨n3+1, by omega, by omega, Or.inl hp⟩
      · intro hp; exact hb ⟨n3+1, by omega, by omega, Or.inr hp⟩
    omega
  · rintro ⟨ha,hb⟩
    constructor <;> rintro ⟨t,htlo,hthi,h⟩ <;> omega

theorem one_free_odd_degree (a n1 n3 : Nat)
    (h1 : (a+n1)%4=3) (h3 : (a+n3)%4=1) :
    (n1+n3+1)%2=1 := by omega

-- In the one-free exceptional profile either type of constant edge may be repaired.
theorem one_free_any_D1 (a n1 : Nat) (h : 0<n1)
    (h1 : (a+n1)%4=3) : inA (a+(n1-1)) := by unfold inA; omega

theorem one_free_any_D3 (a n1 : Nat)
    (h1 : (a+n1)%4=3) : inA (a+n1+2) := by unfold inA; omega

-- Two marked neighbors can select a residue from >=3 independent exterior pins.
theorem three_ports (d target : Nat) (h : 3 ≤ d) : ∃ t, t≤d ∧ t%4=target%4 :=
  ⟨target%4, by omega, by omega⟩

-- Exact low-degree obstruction for two adjacent degree-four marked neighbors.
theorem adjacent_four_ports (b1 b2 : Nat) :
    (¬ ∃ z, z≤1 ∧ (b1+4-z)%4≤2 ∧ (b2+4-z)%4≤2) ↔
    ((b1%4=0 ∧ b2%4=3) ∨ (b1%4=3 ∧ b2%4=0)) := by
  constructor
  · intro h
    have h0 : ¬ ((b1+4-0)%4≤2 ∧ (b2+4-0)%4≤2) := by
      intro hp; exact h ⟨0,by omega,hp.1,hp.2⟩
    have h1 : ¬ ((b1+4-1)%4≤2 ∧ (b2+4-1)%4≤2) := by
      intro hp; exact h ⟨1,by omega,hp.1,hp.2⟩
    omega
  · intro h hh
    obtain ⟨z,hz,h1,h2⟩ := hh
    omega

-- Finite exact residual when the two forced direct neighbors have degree four,
-- are adjacent, and no other freely selectable hub bits exist.
def pairA (r : Fin 4) : Bool := r.val == 1 || r.val == 2

def twoDirectTrial (a n1 n3 a1 a2 : Fin 4) (g x y z : Fin 2) : Bool :=
  let r : Fin 4 := ⟨(a.val + (if g.val == 0 then n1.val else n3.val) + x.val + y.val)%4, by omega⟩
  let t1 := (r.val + 10 - a1.val - x.val - z.val)%4
  let t2 := (r.val + 10 - a2.val - y.val - z.val)%4
  (pairA r == (g.val == 0)) && t1 <= 2 && t2 <= 2

def twoDirectSafe (a n1 n3 a1 a2 : Fin 4) : Bool :=
  (List.finRange 2).any fun g => (List.finRange 2).any fun x =>
    (List.finRange 2).any fun y => (List.finRange 2).any fun z =>
      twoDirectTrial a n1 n3 a1 a2 g x y z

def unorderedPair (x y : Fin 4) (u v : Nat) : Bool :=
  (x.val == u && y.val == v) || (x.val == v && y.val == u)

def twoDirectBad (a n1 n3 a1 a2 : Fin 4) : Bool :=
  let u := (a.val+n1.val)%4
  let v := (a.val+n3.val)%4
  (u == 2 && v == 1 && unorderedPair a1 a2 0 1) ||
  (u == 3 && v == 0 && unorderedPair a1 a2 2 3)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem two_direct_exact : ∀ a n1 n3 a1 a2 : Fin 4,
    twoDirectSafe a n1 n3 a1 a2 = !twoDirectBad a n1 n3 a1 a2 := by decide

#print axioms two_direct_exact

#print axioms three_hits_A
#print axioms three_hits_B
#print axioms two_exceptions
#print axioms one_exception_nonuniform
#print axioms two_free_safe
#print axioms uniform_D1_failure
#print axioms uniform_D3_failure
#print axioms one_free_failure
#print axioms one_free_odd_degree
#print axioms one_free_any_D1
#print axioms one_free_any_D3
#print axioms three_ports
#print axioms adjacent_four_ports
end PaletteRelayHub27
