import Std
set_option warningAsError true
open Lean.Grind
namespace ActualWordSize69

section Field
variable {F : Type} [Field F]
def g (t x : F) : F := 1+t/x

theorem reverse_identity (t x : F) (ht : t ≠ 0) (hx : x ≠ 0) :
    g t (1-g t x) = 1-x := by
  unfold g
  grind

theorem reciprocal_update (s b d t v : F) (hd : d ≠ 0) (hv : v ≠ 0)
    (hdt : d*v+t ≠ 0) :
    s+b/(g t v-(1-d)) = s+(b/d)*v/(v+t/d) := by
  unfold g
  grind

theorem reciprocal_split (s b d t v : F) (_hd : d ≠ 0) (hv : v+t/d ≠ 0) :
    s+(b/d)*v/(v+t/d) = s+b/d-((b/d)*(t/d))/(v+t/d) := by
  grind

theorem next_center (s b d : F) (_hd : d ≠ 0) :
    s+b/(1-(1-d)) = s+b/d := by grind

theorem reverse_update (d t : F) :
    1-(-t/d) = g t d := by unfold g; grind

theorem pole_error (s b p a c : F) (hc : c ≠ 0) (ha : a ≠ p)
    (h : 1/c=s+b/(a-p)) : (a-p)*(1-s*c)=b*c := by grind

theorem inverse_disk_expansion (x y u v r : F) :
    (u*x+v*y-1)^2+(v*x-u*y)^2-r^2*(x^2+y^2)
      = (u^2+v^2-r^2)*(x^2+y^2)-2*(u*x+v*y)+1 := by grind
end Field

section Ordered
variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]

theorem vertical_diameter (x y c r : F)
    (hp : (y+r)^2 ≤ 2*c*x+c^2)
    (hm : (y-r)^2 ≤ 2*c*x+c^2) : r^2 ≤ 2*c*x+c^2 := by
  have hy : 0 ≤ y^2 := OrderedRing.sq_nonneg
  have he : (y+r)^2+(y-r)^2=2*y^2+2*r^2 := by grind
  grind

theorem scaled_diameter (b s c : F) ( _hc : 0 ≤ c)
    (h : (b/8)^2 ≤ 2*c*(s+b)+c^2) :
    b^2 ≤ 128*c*b+128*c*s+64*c^2 := by
  have he : b^2=64*(b/8)^2 := by grind
  have hf : 64*(2*c*(s+b)+c^2)=128*c*b+128*c*s+64*c^2 := by grind
  grind

theorem quadratic_to_linear (b a q : F) (_hb : 0 ≤ b) (ha : 0 ≤ a)
    (hq : 0 ≤ q) (h : b^2 ≤ a*b+q^2) : b ≤ a+q := by
  by_cases hn : b ≤ a+q
  · exact hn
  have h1 : a+q < b := by grind
  have h3 : 0 < b-a-q := by grind
  have hp := OrderedRing.mul_pos (a := b) (b := b-a-q) (by grind) h3
  have hq' := OrderedRing.mul_nonneg (a := q) (b := b-q) hq (by grind)
  have e1 : b*(b-a-q)=b^2-a*b-b*q := by grind
  have e2 : q*(b-q)=b*q-q^2 := by grind
  grind

theorem sqrt_step (s b y m : F) (hs : 1+s=y^2) (_hy : 0 ≤ y)
    (_hm : 0 ≤ m) (hb : b ≤ m*y) :
    1+s+b ≤ (y+m/2)^2 := by
  have hm' : 0 ≤ (m/2)^2 := OrderedRing.sq_nonneg
  have he : (y+m/2)^2=y^2+m*y+(m/2)^2 := by grind
  grind

theorem universal_constant (c q : F) ( _hc : 0 ≤ c) (hc' : c ≤ 27/2)
    (_hq : 0 ≤ q) (hq' : q^2=128*c) : 136*c+q ≤ 1880 := by
  have hq42 : q ≤ 42 := by
    by_cases h : q ≤ 42
    · exact h
    have hp := OrderedRing.mul_pos (a := q-42) (b := q+42) (by grind) (by grind)
    have he : (q-42)*(q+42)=q^2-1764 := by grind
    grind
  grind
end Ordered

inductive Tree where
  | leaf : Tree
  | node : Tree → Tree → Tree

def size : Tree → Nat
  | .leaf => 0
  | .node a b => 1+size a+size b

def minDepth : Tree → Nat
  | .leaf => 0
  | .node a b => 1+min (minDepth a) (minDepth b)

theorem depth_size (t : Tree) : 2^(minDepth t) ≤ size t+1 := by
  induction t with
  | leaf => decide
  | node a b ha hb =>
    simp only [minDepth, size, Nat.add_comm 1 (min _ _), Nat.pow_succ]
    have hma : min (minDepth a) (minDepth b) ≤ minDepth a := Nat.min_le_left ..
    have hmb : min (minDepth a) (minDepth b) ≤ minDepth b := Nat.min_le_right ..
    have hpa : 2^(min (minDepth a) (minDepth b)) ≤ 2^(minDepth a) := Nat.pow_le_pow_right (by decide) hma
    have hpb : 2^(min (minDepth a) (minDepth b)) ≤ 2^(minDepth b) := Nat.pow_le_pow_right (by decide) hmb
    omega

#print axioms reverse_identity
#print axioms reciprocal_update
#print axioms reciprocal_split
#print axioms next_center
#print axioms reverse_update
#print axioms pole_error
#print axioms inverse_disk_expansion
#print axioms vertical_diameter
#print axioms scaled_diameter
#print axioms quadratic_to_linear
#print axioms sqrt_step
#print axioms universal_constant
#print axioms depth_size
end ActualWordSize69
