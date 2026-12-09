import Std

namespace UnimodularSeed92

def facets : List Nat := [7,19,131,13,69,41,145,97,22,42,138,98,194,28,100,164,196,88,200,112,176]
def pairs : List Nat := (List.range 256).filter (fun n => ((List.range 8).filter (fun j => n.testBit j)).length == 2)
def triples : List Nat := (List.range 256).filter (fun n => ((List.range 8).filter (fun j => n.testBit j)).length == 3)
def contained (a b : Nat) : Bool := (a &&& b) == a

theorem triangle_count : facets.length = 21 := by decide

theorem each_pair_twice : pairs.all (fun e => 2 <= (facets.filter (contained e)).length) = true := by decide

theorem missing_triples : (triples.filter (fun t => !facets.contains t)).length = 35 := by decide

theorem no_tetrahedron : ((List.range 256).filter (fun n => ((List.range 8).filter (fun j => n.testBit j)).length == 4)).all
  (fun s => !(triples.filter (fun t => contained t s)).all (fun t => facets.contains t)) = true := by decide

-- The manuscript gives the same elimination using only unit pivots,
-- valid in every field, including characteristic two.
theorem reduced_boundary (a b c d e f g h i j : Int)
    (h24 : a+b=0) (h26 : -a+c=0) (h27 : -c+d=0)
    (h38 : -e-f=0) (h47 : -g+h=0) (h48 : b-h=0)
    (h56 : i+j=0) (h57 : g-i=0) (h68 : e+j=0)
    (h78 : d+f+h=0) : a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0 ∧ f=0 ∧ g=0 ∧ h=0 ∧ i=0 ∧ j=0 := by omega

theorem pad_intercepts (d t r : Nat) (h : 7*t + r = d+1) : 8*t+r = d+t+1 := by omega

#print axioms triangle_count
#print axioms each_pair_twice
#print axioms missing_triples
#print axioms no_tetrahedron
#print axioms reduced_boundary
#print axioms pad_intercepts
end UnimodularSeed92
