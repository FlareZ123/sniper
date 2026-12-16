import Lean

namespace ConsecutiveDice32

-- All profiles are in coordinates for degrees 3,4,...,9.
def U0 : List Nat := [0,0,0,1,0,0,0]
def U1 : List Nat := [0,0,1,0,1,0,0]
def U2 : List Nat := [0,1,0,0,0,1,0]
def q : List Nat := [0,0,4,2,2,1,0]
def p : List Nat := [0,1,2,2,4,0,0]
def V1 : List Nat := [1,0,0,1,3,0,0]
def V2 : List Nat := [1,1,0,1,1,2,0]
def V3 : List Nat := [1,1,1,1,1,1,1]
def Vplus : List Nat := [1,1,1,0,0,0,2]
def basis (k : Nat) : List Nat := (List.range 7).map (fun i => if i+3=k then 1 else 0)
def combination (v : List (Nat × List Nat)) : List Nat :=
  (List.range 7).map fun i => v.foldl (fun s (c,w) => s+c*w[i]!) 0
def profile (xs : List Nat) : List Nat :=
  (List.range 7).map (fun i => xs.count (i+3))
def curvature (v : List Nat) : Int :=
  (List.range 7).foldl (fun (s : Int) (i : Nat) => s+(3-(Int.ofNat i))*(Int.ofNat v[i]!)) 0

def periodicBit (i j : Nat) : Int :=
  if (i%3=2 && j%3=1) || (i%3=0 && j%3=2) then 1 else 0

def cylinderDegree (b : Nat → Nat → Int) (i j : Nat) : Nat :=
  (6+b i j+b (i+5) (j+5)-b (i+5) j-b i (j+5)).toNat

def periodDegrees (b : Nat → Nat → Int) : List Nat :=
  (List.range 3).flatMap (fun j => (List.range 3).map (fun i => cylinderDegree b i j))

theorem q_profile : profile (periodDegrees periodicBit)=q := by decide
theorem p_profile : profile (periodDegrees (fun i j => 1-periodicBit i j))=p := by decide

theorem stack_profiles : profile [7,7,7,6,3]=V1 ∧ profile [8,8,7,6,4,3]=V2 ∧
  profile [9,8,7,6,5,4,3]=V3 ∧ profile [9,9,5,4,3]=Vplus := by decide

theorem zero_curvature : ([U0,U1,U2,p,q,V1,V2,V3,Vplus].map curvature).all (·=0)=true := by decide

theorem critical5 : combination [(1,U0),(1,U1)]=[0,0,1,1,1,0,0] := by decide

theorem critical4 : combination [(11,U2),(6,U1),(8,U0),(1,p),(1,q)]=[0,12,12,12,12,12,0] := by decide

theorem critical3 : combination [(32,Vplus),(4,V1),(28,V2),(5,q),(1,p),(3,U2),(10,U1),(20,U0)]
    = [64,64,64,64,64,64,64] := by decide

theorem asymmetric_pair : combination [(1,p),(1,q)]=combination [(1,U2),(6,U1),(4,U0)] := by decide

-- Integer determinant witnesses for the independent columns: use rows 4,5,6,7
-- for the four degree-4..8 generators and rows 3,4,5,6,7,9 for six generators.
def det : Nat → List (List Int) → Int
  | 0, _ => 1
  | n+1, m => (List.range (n+1)).foldl (fun s j =>
      let minor := (m.drop 1).map (fun row => (row.take j) ++ (row.drop (j+1)))
      s + (if j%2=0 then 1 else -1) * (m[0]![j]!) * det n minor) 0

def matrix (rows : List Nat) (cols : List (List Nat)) : List (List Int) :=
  rows.map (fun k => cols.map (fun c => Int.ofNat c[k-3]!))

theorem rank5_witness : det 2 (matrix [5,6] [U0,U1]) ≠ 0 := by decide
theorem rank4_witness : det 4 (matrix [4,5,6,7] [U0,U1,U2,q]) ≠ 0 := by decide
theorem rank3_witness : det 6 (matrix [3,4,5,6,7,9] [U0,U1,U2,q,Vplus,V1]) ≠ 0 := by decide

-- Table scaled uniformly by six. Each combination is exactly the claimed
-- high-degree target with a strictly smaller low-degree coordinate.
def table : List (Nat × Nat × List (Nat × List Nat)) := [
 (2,3,[(6,basis 3)]),
 (2,4,[(6,basis 3),(6,basis 4)]),
 (2,5,[(6,basis 3),(6,basis 4),(6,basis 5)]),
 (2,6,[(6,basis 3),(6,basis 4),(6,basis 5),(6,U0)]),
 (2,7,[(2,V1),(4,basis 3),(6,basis 4),(6,basis 5),(4,U0)]),
 (2,8,[(3,V2),(1,V1),(2,basis 3),(3,basis 4),(6,basis 5),(2,U0)]),
 (2,9,[(6,V3)]),
 (3,4,[(6,basis 4)]),
 (3,5,[(6,basis 4),(6,basis 5)]),
 (3,6,[(6,basis 4),(6,basis 5),(6,U0)]),
 (3,7,[(2,V1),(6,basis 4),(6,basis 5),(4,U0)]),
 (3,8,[(3,V2),(1,V1),(3,basis 4),(6,basis 5),(2,U0)]),
 (4,5,[(6,basis 5)]),
 (4,6,[(6,basis 5),(6,U0)]),
 (4,7,[(6,U1),(6,U0)]),
 (5,6,[(6,U0)])]

-- Explicit equality test without overloaded Boolean punctuation.
def validRow (r : Nat × Nat × List (Nat × List Nat)) : Bool :=
  let (a,b,cs) := r
  let v := combination cs
  (List.range 7).all fun i =>
    let k := i+3
    if k<a || k>b then v[i]! == 0
    else if k=a then v[i]! < 6 else v[i]! == 6

theorem subcritical_table : table.all validRow = true := by decide

-- Arithmetic for the regular-component repairs. Explicit representatives,
-- not a finite test pretending to prove a universal Frobenius claim.
def rep4 : List (Nat × Nat) := [(0,0),(2,1),(1,0),(0,1),(2,0),(1,1)]
theorem rep4_check : (List.range 6).all (fun i =>
    let (a,b) := rep4[i]!
    (8*a+9*b)%6==i && 8*a+9*b<=25) = true := by decide

theorem regular4_all (n : Nat) (hn : 25<=n) :
    ∃ a b c : Nat, n=6*a+8*b+9*c := by
  have h : n%6<6 := Nat.mod_lt n (by decide)
  have he : n%6=0 ∨ n%6=1 ∨ n%6=2 ∨ n%6=3 ∨ n%6=4 ∨ n%6=5 := by omega
  rcases he with h0|h1|h2|h3|h4|h5
  · exact ⟨n/6,0,0,by omega⟩
  · exact ⟨(n-25)/6,2,1,by omega⟩
  · exact ⟨(n-8)/6,1,0,by omega⟩
  · exact ⟨(n-9)/6,0,1,by omega⟩
  · exact ⟨(n-16)/6,2,0,by omega⟩
  · exact ⟨(n-17)/6,1,1,by omega⟩

theorem regular5_all (n : Nat) (hn : 100<=n) (hp : n%2=0) :
    ∃ a b : Nat, n=12*a+22*b := by
  have h : n%12<12 := Nat.mod_lt n (by decide)
  have he : n%12=0 ∨ n%12=2 ∨ n%12=4 ∨ n%12=6 ∨ n%12=8 ∨ n%12=10 := by omega
  rcases he with h0|h2|h4|h6|h8|h10
  · exact ⟨n/12,0,by omega⟩
  · exact ⟨(n-110)/12,5,by omega⟩
  · exact ⟨(n-88)/12,4,by omega⟩
  · exact ⟨(n-66)/12,3,by omega⟩
  · exact ⟨(n-44)/12,2,by omega⟩
  · exact ⟨(n-22)/12,1,by omega⟩

theorem six_reserve (n : Nat) (hn : 4<=n) :
    ∃ a b : Nat, n=2*a+5*b ∧ 12*(a+b)<=6*n := by
  by_cases hp : n%2=0
  · exact ⟨n/2,0,by omega,by omega⟩
  · exact ⟨(n-5)/2,1,by omega,by omega⟩

theorem cubic_reserve (n : Nat) (hn : 4<=n) (hp : n%2=0) :
    ∃ a b : Nat, n=4*a+6*b := by
  by_cases h : n%4=0
  · exact ⟨n/4,0,by omega⟩
  · exact ⟨(n-6)/4,1,by omega⟩

#print axioms q_profile
#print axioms p_profile
#print axioms stack_profiles
#print axioms zero_curvature
#print axioms critical5
#print axioms critical4
#print axioms critical3
#print axioms asymmetric_pair
#print axioms rank5_witness
#print axioms rank4_witness
#print axioms rank3_witness
#print axioms subcritical_table
#print axioms rep4_check
#print axioms regular4_all
#print axioms regular5_all
#print axioms six_reserve
#print axioms cubic_reserve

end ConsecutiveDice32
