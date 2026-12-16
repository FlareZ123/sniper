import MixedCount106
set_option warningAsError true
namespace SexticWitness106
open MixedCount106

def A : List Nat := List.range 6
def T : List Nat := (List.range 8).map (·+6)
def masks : List Nat := [12288,3584,448,16320,16320,16320,444,380,252,3130,2618,1594,8249,4153]
def edge (u v : Nat) : Bool := masks[u]!.testBit v
def ok (u v : Nat) : Bool := !(edge u v)
def vertices := T ++ A

theorem vertices_distinct : vertices.Nodup := by decide
theorem core_independent : indep ok A = true := by decide
theorem graph_valid : (List.range 14).all (fun u =>
    !edge u u && (List.range 14).all (fun v => edge u v == edge v u)) = true := by decide

def edgeCount : Nat := ((List.range 14).map (fun u =>
    ((List.range 14).filter (fun v => u < v && edge u v)).length)).sum

theorem exact_edges : edgeCount = 39 := by decide

def mixedCoeff (k : Nat) : Nat :=
    ((independentSubsets ok T).map (fun s =>
      if s.length ≤ k then choose (A.filter (allowed ok s)).length (k-s.length) else 0)).sum

def expected : List Nat := [1,14,52,67,15,6,1,0,0,0,0,0,0,0,0]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem mixed_exact : (List.range 15).map mixedCoeff = expected := by decide

theorem literal_coefficients : (List.range 15).map (fun k => countLen k (independentSubsets ok vertices)) = expected := by
  have h : (fun k => countLen k (independentSubsets ok vertices)) = mixedCoeff := by
    funext k
    exact mixed_coefficient ok T A core_independent k
  rw [h]
  exact mixed_exact

-- Descending coefficients of the polynomial of degree six.
def hurwitz (i j : Nat) : Int :=
  if i ≤ 2*j+1 && 2*j+1-i ≤ 6 then Int.ofNat expected[6-(2*j+1-i)]! else 0

def det : (n : Nat) → (Nat → Nat → Int) → Int
  | 0, _ => 1
  | n+1, a => ((List.range (n+1)).map (fun j =>
      (if j%2==0 then 1 else -1) * a 0 j *
      det n (fun r c => a (r+1) (if c<j then c else c+1)))).sum

theorem degree_six : expected[6]! = 1 ∧ (List.range 8).all (fun i => expected[i+7]! == 0) = true := by decide
theorem negative_third_minor : det 3 hurwitz = -247 := by decide
theorem strictly_negative : det 3 hurwitz < 0 := by rw [negative_third_minor]; decide

#print axioms vertices_distinct
#print axioms core_independent
#print axioms graph_valid
#print axioms exact_edges
#print axioms mixed_exact
#print axioms literal_coefficients
#print axioms degree_six
#print axioms negative_third_minor
#print axioms strictly_negative
end SexticWitness106
