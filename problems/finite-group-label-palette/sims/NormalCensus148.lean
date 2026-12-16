import Std
namespace NormalCensus148

def bit (b : Bool) : Nat := if b then 1 else 0
def residue (b h : Bool) : Nat := bit b+2*bit h
def posLoop (x : Bool) : Nat := 1+2*bit x

theorem pos_loop_flexible (b h target : Bool) :
    Exists fun x : Bool => (residue b h+posLoop x)%4=residue (!b) target := by
  cases b <;> cases h <;> cases target <;> decide

theorem mixed_loop_flexible (b h target : Bool) :
    Exists fun x : Bool => (residue b h+posLoop x+2)%4=residue (!b) target := by
  cases b <;> cases h <;> cases target <;> decide

theorem negative_loop (b h : Bool) : (residue b h+2)%4=residue b (!h) := by
  cases b <;> cases h <;> decide

theorem distinct_middle (b h k : Bool) : residue b h != residue (!b) k := by
  cases b <;> cases h <;> cases k <;> decide

theorem same_middle (b h k : Bool) : (residue b h != residue b k) = Bool.xor h k := by
  cases b <;> cases h <;> cases k <;> decide

theorem cut_defect (c d f g : Bool) (hc : Bool.xor c d = true) :
    (Bool.xor c f == Bool.xor d g) = Bool.xor f g := by
  cases c <;> cases d <;> cases f <;> cases g <;> simp_all [Bool.xor]

theorem high_phase (c d h k : Bool) (hc : Bool.xor c d = true) :
    (Bool.xor h k) = (Bool.xor c h == Bool.xor d k) := by
  cases c <;> cases d <;> cases h <;> cases k <;> simp_all [Bool.xor]

theorem parity_elimination (base sign color neg extra pos : Bool)
    (h1 : Bool.xor sign (Bool.xor neg extra) = color)
    (h2 : Bool.xor base (Bool.xor neg (Bool.xor extra pos)) = true) :
    pos = Bool.xor true (Bool.xor base (Bool.xor color sign)) := by
  cases base <;> cases sign <;> cases color <;> cases neg <;> cases extra <;> cases pos <;> simp_all [Bool.xor]

theorem parity_completion (base sign color pos : Bool)
    (h : pos = Bool.xor true (Bool.xor base (Bool.xor color sign))) :
    Bool.xor base (Bool.xor sign pos) = !color := by
  cases base <;> cases sign <;> cases color <;> cases pos <;> simp_all [Bool.xor]

#print axioms pos_loop_flexible
#print axioms mixed_loop_flexible
#print axioms negative_loop
#print axioms distinct_middle
#print axioms same_middle
#print axioms cut_defect
#print axioms high_phase
#print axioms parity_elimination
#print axioms parity_completion
end NormalCensus148
