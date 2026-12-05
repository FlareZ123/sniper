import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace OrderedPatternAgent14

theorem incompatible_cut (i j r s h : Nat) (x y : Bool)
    (M : Nat → Nat → Bool) (hij : i < j) (hjr : j ≤ r) (hrs : r < s)
    (hpref : ∀ a b, a < b → b ≤ h → M a b = !x)
    (hsuff : ∀ a b, a < b → h < a → M a b = !y) :
    ¬ (M i j = x ∧ M r s = y) := by
  intro ⟨hx, hy⟩
  by_cases hcut : j ≤ h
  · have hh := hpref i j hij hcut
    rw [hx] at hh
    cases x <;> simp at hh
  · have hh := hsuff r s hrs (by omega)
    rw [hy] at hh
    cases y <;> simp at hh

theorem stable_no_merge (lo a b newSize : Nat)
    (ha : lo ≤ a) (hb : lo ≤ b) (hdisj : a+b ≤ newSize)
    (hstable : newSize < 2*lo) : False := by omega

theorem rank_chain (lo a b parent : Nat)
    (ha : lo ≤ a) (hb : lo ≤ b) (hdisj : a+b+1 ≤ parent)
    (hparent : parent < 2*lo) : False := by omega

theorem episodes_bound (H changes : Nat) (h : changes ≤ H) : changes+1 ≤ H+1 := by omega

inductive Bit where | z | o | star deriving DecidableEq, BEq, Repr
open Bit
structure Pattern where
  e12 : Bit
  e13 : Bit
  e14 : Bit
  e23 : Bit
  e24 : Bit
  e34 : Bit
  deriving DecidableEq, BEq, Repr

def bits : List Bit := [z,o,star]
def patterns : List Pattern :=
  bits.flatMap fun a => bits.flatMap fun b => bits.flatMap fun c =>
    bits.flatMap fun d => bits.flatMap fun e => bits.map fun f => ⟨a,b,c,d,e,f⟩

def cut1 (p : Pattern) : Bool := p.e23 == star && p.e24 == star && p.e34 == star
def cut2 (p : Pattern) : Bool := p.e12 == star && p.e34 == star
def cut3 (p : Pattern) : Bool := p.e12 == star && p.e13 == star && p.e23 == star

def compatible (p : Pattern) : Bool := cut1 p || cut2 p || cut3 p

def badCross (p : Pattern) : Bool :=
  cut2 p && ((p.e13 == z && p.e14 == z && p.e23 == z && p.e24 == z) ||
    (p.e13 == o && p.e14 == o && p.e23 == o && p.e24 == o) ||
    (p.e13 == o && p.e14 == z && p.e23 == z && p.e24 == o) ||
    (p.e13 == z && p.e14 == o && p.e23 == o && p.e24 == z))

def good (p : Pattern) : Bool := compatible p && !badCross p

theorem pattern_count : patterns.length = 729 := by decide
theorem compatible_count : (patterns.filter compatible).length = 117 := by decide
theorem cross_bad_count : (patterns.filter badCross).length = 4 := by decide
theorem good_count : (patterns.filter good).length = 113 := by decide
theorem bad_count : (patterns.filter (fun p => !good p)).length = 616 := by decide

#print axioms incompatible_cut
#print axioms stable_no_merge
#print axioms rank_chain
#print axioms episodes_bound
#print axioms pattern_count
#print axioms compatible_count
#print axioms cross_bad_count
#print axioms good_count
#print axioms bad_count
end OrderedPatternAgent14
