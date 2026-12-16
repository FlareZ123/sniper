import Lean

namespace GenuineTightPair92

/-- The arithmetic is for literal edge bits, before the root gauge. -/
def Bit (x : Int) : Prop := x = 0 ∨ x = 1

theorem n2_forces_opposite (x y b : Int)
    (proper : (2 + 2 * (x+b)) % 8 ≠ (2 + 2 * (y+b)) % 8) : x ≠ y := by
  intro h; apply proper; rw [h]

theorem n6_forces_opposite (x y h a b c d e : Int)
    (ha : Bit a) (hc : Bit c) (he : Bit e)
    (hpq : (2 + 2 * (a+b)) % 8 ≠ (2 + 2 * (b+c)) % 8)
    (hrs : (2 + 2 * (c+d)) % 8 ≠ (2 + 2 * (d+e)) % 8)
    (hab : (3 + 2 * (x+h+a)) % 8 ≠ (3 + 2 * (y+h+e)) % 8) : x ≠ y := by
  have h1 : a ≠ c := n2_forces_opposite a c b (by omega)
  have h2 : c ≠ e := n2_forces_opposite c e d (by omega)
  have h3 : a = e := by unfold Bit at ha hc he; omega
  intro h4
  apply hab
  rw [h3,h4]

theorem p4_forces_equal (x y a b c t : Int)
    (hx : Bit x) (hy : Bit y) (ha : Bit a) (hc : Bit c)
    (hpq : (2 + 2 * (a+b)) % 8 ≠ (2 + 2 * (b+c)) % 8)
    (hzt : (5 + 2 * (x+y+a+c+t)) % 8 ≠ (1 + 2*t) % 8) : x = y := by
  have h1 : a ≠ c := n2_forces_opposite a c b (by omega)
  unfold Bit at hx hy ha hc
  omega

theorem pair_budget_even (M Lminus P Bu Bv : Int)
    (hnegative : (M+Lminus)%2 = (Bu+Bv)%2)
    (hloops : (Lminus+P)%2 = (Bu+Bv)%2) : (M+P)%2 = 0 := by omega

theorem genuine_spin_choice (z : Int) (h : z%2 = 1) :
    ∃ g : Int, (g = 1 ∨ g = -1) ∧ (g-z)%4 = 0 := by
  by_cases h4 : z%4=1
  · exact ⟨1, Or.inl rfl, by omega⟩
  · exact ⟨-1, Or.inr rfl, by omega⟩

theorem genuine_edge_repair (du dv D Cu Cv lu lv n Bu Bv : Int)
    (hdu : du=n+2*lu) (hdv : dv=n+2*lv)
    (hb : (Bu+Bv)%2=(lu+lv)%2)
    (hchoice : (D+Cu-Cv-2*(1-Bu-Bv))%4=0) :
    (2*(du-dv)+2*(D+Cu-Cv))%8=4 := by omega

theorem cross_stitch_middle (du dv A t : Int)
    (hdu : du%2=1) (hdv : dv%2=1) (ht : t=1 ∨ t=-1) :
    (2*du+A+t)%4 ≠ (2*dv+A-t)%4 := by omega

theorem loop_stitch_middle (du dv A t : Int)
    (hdu : du%2=1) (hdv : dv%2=1) (ht : t=1 ∨ t=-1) :
    (2*du+A+2*t)%4 ≠ (2*dv+A)%4 := by omega

def edges : List (Nat × Nat) := [(0,1),(0,2),(2,3),(3,4),(4,5),(5,1),(2,6),(6,7),(7,3),(4,8),(8,9),(9,5),(3,10),(10,11),(11,3),(0,12),(12,13),(13,14),(14,15),(15,1),(12,16),(16,17),(17,13),(14,18),(18,19),(19,15)]
def bits : List Nat := [0,1,1,0,1,0,0,0,1,0,0,1,0,0,1,0,0,0,0,0,0,0,1,0,0,1]
def wt (v : Nat) : Nat := ((edges.zip bits).foldl (fun w ((x,y),b) => if v=x ∨ v=y then w+1+2*b else w) 0)%8

theorem literal_weights : (List.range 20).map wt = [5,3,7,3,5,7,2,4,2,4,2,4,3,5,3,5,2,4,2,4] := by decide

theorem literal_witness : edges.all (fun (x,y) => wt x != wt y) = true := by decide

#print axioms n2_forces_opposite
#print axioms n6_forces_opposite
#print axioms p4_forces_equal
#print axioms pair_budget_even
#print axioms genuine_spin_choice
#print axioms genuine_edge_repair
#print axioms cross_stitch_middle
#print axioms loop_stitch_middle
#print axioms literal_weights
#print axioms literal_witness
end GenuineTightPair92
