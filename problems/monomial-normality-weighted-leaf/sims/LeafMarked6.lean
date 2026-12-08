import Std
namespace LeafMarked6

-- A trace-count certificate: a,b,c,d are 00,10,01,11 counts.
-- f,g,h are respectively fresh 00,10,01 assignments.  The integer
-- deficits dx,dz are the number of times x,z must be omitted.
theorem integer_allocation (a b c d dx dz y : Nat)
    (hx : dx <= a+c) (hz : dz <= a+b)
    (hyx : dx <= y) (hyz : dz <= y) (hm : dx+dz <= y+a) :
    ∃ f g h : Nat, f <= a ∧ g <= b ∧ h <= c ∧ f+g+h <= y ∧ dx <= f+h ∧ dz <= f+g := by
  let f := min a (max dx dz)
  let g := dz-f
  let h := dx-f
  refine ⟨f,g,h,?_,?_,?_,?_,?_,?_⟩ <;> dsimp [f,g,h] <;> omega

-- Extract the integer-budget marked-count condition from a rational
-- witness represented by its integral root denominator D.
theorem root_budget (D dx dz y a f g h : Nat) (hD : 0<D)
    (hf : f<=a) (ht : f+g+h<=D*y)
    (hx : D*dx<=f+h) (hz : D*dz<=f+g) :
    dx<=y ∧ dz<=y ∧ D*(dx+dz-y)<=a := by
  have h1 : D*dx<=D*y := by omega
  have h2 : D*dz<=D*y := by omega
  have h3 : D*dx+D*dz<=D*y+a := by omega
  refine ⟨Nat.le_of_mul_le_mul_left h1 hD, Nat.le_of_mul_le_mul_left h2 hD, ?_⟩
  rw [Nat.mul_sub,Nat.mul_add]
  omega

-- Appending the nonmarked-coordinate row converts a lower marked bound
-- exactly to an upper monomial exponent bound, also after root scaling.
theorem marked_row (D k L a b c d : Nat) (hL : L<=k)
    (hs : a+b+c+d=D*k) :
    D*L<=a ↔ b+c+d<=D*(k-L) := by
  rw [Nat.mul_sub]
  have hh : D*L<=D*k := Nat.mul_le_mul_left D hL
  omega

-- For nested traces, the marked-count restriction is redundant.
theorem nested_trace10 (a b c d dx dz y : Nat) (hb : b=0)
    (hz : dz<=a+b) (hyx : dx<=y) : dx+dz<=y+a := by omega

theorem nested_trace01 (a b c d dx dz y : Nat) (hc : c=0)
    (hx : dx<=a+c) (hyz : dz<=y) : dx+dz<=y+a := by omega

-- If all positive-denominator root packings of a fixed old capacity and
-- appended nonmarked capacity round, then the attachment allocation rounds.
-- This is a scalar interface; the old exponent-vector capacity is external.
theorem auxiliary_rounding (D k dx dz y q00 q10 q01 q11 f g h : Nat)
    (hD : 0<D) (hs : q00+q10+q01+q11=D*k)
    (hf : f<=q00) (ht : f+g+h<=D*y)
    (hx : D*dx<=f+h) (hz : D*dz<=f+g)
    (hL : dx+dz-y<=k)
    (round : q10+q01+q11<=D*(k-(dx+dz-y)) →
       ∃ a b c d : Nat, a+b+c+d=k ∧ dx<=a+c ∧ dz<=a+b ∧ b+c+d<=k-(dx+dz-y)) :
    ∃ a b c d F G H : Nat, a+b+c+d=k ∧
       F<=a ∧ G<=b ∧ H<=c ∧ F+G+H<=y ∧ dx<=F+H ∧ dz<=F+G := by
  obtain ⟨hyx,hyz,hm⟩ := root_budget D dx dz y q00 f g h hD hf ht hx hz
  have hr := (marked_row D k (dx+dz-y) q00 q10 q01 q11 hL hs).mp hm
  obtain ⟨a,b,c,d,ha,hb,hc,hd⟩ := round hr
  have hmark : dx+dz<=y+a := by omega
  obtain ⟨F,G,H,hF,hG,hH,hbudget,hX,hZ⟩ := integer_allocation a b c d dx dz y hb hc hyx hyz hmark
  exact ⟨a,b,c,d,F,G,H,ha,hF,hG,hH,hbudget,hX,hZ⟩

-- Two explicit nonnormal input ideal masks excluded in the computation.
def pairwiseIntersect (G : List Nat) : Bool := G.all fun g => G.all fun h => (g &&& h) != 0

def rootFits (G q : List Nat) : Bool := (List.range 6).all fun j =>
  ((G.zip q).foldl (fun s (g,c) => s+(if g.testBit j then c else 0)) 0) <= 2

theorem old_exclusion1 : pairwiseIntersect [11,22,28,44,49] = true ∧
    rootFits [11,22,28,44,49] [1,1,0,1,1] = true := by decide

theorem old_exclusion2 : pairwiseIntersect [19,28,38,41,48] = true ∧
    rootFits [19,28,38,41,48] [1,1,1,1,0] = true := by decide

#print axioms integer_allocation
#print axioms root_budget
#print axioms marked_row
#print axioms auxiliary_rounding
#print axioms old_exclusion1
#print axioms old_exclusion2
end LeafMarked6
