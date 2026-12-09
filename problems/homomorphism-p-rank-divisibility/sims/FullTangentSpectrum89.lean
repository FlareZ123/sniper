import Std.Tactic

theorem adjacent_deficits (j b : Int) :
    (b+1)*(j-(b+1)) = b*(j-b)+(j-2*b-2)+1 := by grind

theorem rectangle_deficit (p j b : Int) :
    j*p - (b*p+(j-b)*(p-b)) = b*(j-b) := by grind

theorem high_endpoint (p j : Int) :
    j*p-(j-p+1)*(p-1) = p*p-(2*p-1-j) := by grind

theorem balanced_even (b : Int) : b*(2*b-b) = b*b := by grind

theorem balanced_odd (b : Int) : b*((2*b+1)-b) = b*(b+1) := by grind

theorem cut_even (b : Int) :
    b*(b+1)+(2*b-b)*(2*b-b+1) = 2*(b*(b+1)) := by grind

theorem cut_odd (b : Int) :
    b*(b+1)+(2*b+1-b)*(2*b+1-b+1) = 2*(b+1)*(b+1) := by grind

#print axioms adjacent_deficits
#print axioms rectangle_deficit
#print axioms high_endpoint
#print axioms balanced_even
#print axioms balanced_odd
#print axioms cut_even
#print axioms cut_odd
