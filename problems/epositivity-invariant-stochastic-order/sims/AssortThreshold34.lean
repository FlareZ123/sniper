import Std

/-! Independent finite arithmetic for the order-18 witness.  No native_decide.
A stable set of a graph is a clique of its complement.  The two blocks have
complement components C3+C4 and P3+4 K2.  For a subset of a component, its
clique-partition polynomial counts partitions by the reduction in the number
of blocks relative to singletons.  Disjoint components multiply. -/
namespace AssortThreshold34
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def bit (m i : Nat) : Bool := m.testBit i
def pop (m n : Nat) : Nat := ((List.range n).filter (bit m)).length

def pair (a b : Nat) : Nat × Nat := (min a b,max a b)
def allPairs (n : Nat) : List (Nat × Nat) :=
  (List.range n).flatMap fun i => ((List.range n).filter (i < ·)).map fun j => (i,j)

def missingL : List (Nat × Nat) := [(0,1),(0,2),(1,2),(3,4),(4,5),(5,6),(3,6)]
def missingH : List (Nat × Nat) := [(0,1),(0,2),(3,4),(5,6),(7,8),(9,10)]
def edges : List (Nat × Nat) :=
  ((allPairs 7).filter fun p => !missingL.contains p) ++
  (((allPairs 11).filter fun p => !missingH.contains p).map fun p => (p.1+7,p.2+7)) ++ [(0,7)]
def deg (v : Nat) : Nat := (edges.filter fun p => p.1 == v || p.2 == v).length
def degrees : List Nat := (List.range 18).map deg
def L : Nat := degrees.sum
def S : Nat := (degrees.map fun d => d*d).sum
def T : Nat := (degrees.map fun d => d*d*d).sum
def V : Nat := L*T-S*S
def D : Nat := (edges.map fun p => let a:=deg p.1; let b:=deg p.2; (max a b-min a b)^2).sum

theorem literal_degree_list : degrees = [5,4,4,4,4,4,4,9,9,9,9,9,9,9,9,9,9,9] := by decide
theorem literal_assortativity : L=128 ∧ S=1012 ∧ V=67440 ∧ D=20 ∧ 843*D*L=32*V := by decide

-- A small independent partition enumerator on a literal complement component.
-- The cells are nonempty cliques, and each set partition is reached in the
-- order of its least vertex. We compare this with the closed local formulas.
def clique (E : List (Nat × Nat)) (B : List Nat) : Bool :=
  B.all fun u => B.all fun v => u == v || E.contains (pair u v)

def insertVertex (E : List (Nat × Nat)) (v : Nat) : List (List Nat) → List (List (List Nat))
  | [] => [[[v]]]
  | b::bs => (if clique E (v::b) then [(v::b)::bs] else []) ++
      (insertVertex E v bs).map (b::·)

def parts (E : List (Nat × Nat)) : List Nat → List (List (List Nat))
  | [] => [[]]
  | v::vs => (parts E vs).flatMap (insertVertex E v)

def polyDirect (E : List (Nat × Nat)) (n m : Nat) : List Nat :=
  let B := (List.range n).filter (bit m)
  let ps := parts E B
  (List.range (n+1)).map fun j => (ps.filter fun p => B.length-p.length == j).length

def trianglePoly (m : Nat) : List Nat :=
  let s := pop m 3
  [1, if s==3 then 3 else if s==2 then 1 else 0, if s==3 then 1 else 0,0]

def cycle4Poly (m : Nat) : List Nat :=
  [1, ([(0,1),(1,2),(2,3),(0,3)].filter fun p => bit m p.1 && bit m p.2).length,
      if pop m 4==4 then 2 else 0,0,0]

def path3Poly (m : Nat) : List Nat :=
  [1,(if bit m 0 && bit m 1 then 1 else 0)+(if bit m 0 && bit m 2 then 1 else 0),0,0]

def edgePoly (m : Nat) : List Nat := [1,if bit m 0 && bit m 1 then 1 else 0,0]

theorem local_triangle_semantics : (List.range 8).all (fun m =>
  polyDirect [(0,1),(0,2),(1,2)] 3 m == trianglePoly m) = true := by decide
theorem local_cycle_semantics : (List.range 16).all (fun m =>
  polyDirect [(0,1),(1,2),(2,3),(0,3)] 4 m == cycle4Poly m) = true := by decide
theorem local_path_semantics : (List.range 8).all (fun m =>
  polyDirect [(0,1),(0,2)] 3 m == path3Poly m) = true := by decide
theorem local_edge_semantics : (List.range 4).all (fun m =>
  polyDirect [(0,1)] 2 m == edgePoly m) = true := by decide

def conv (a b : List Nat) : List Nat :=
  (List.range (a.length+b.length-1)).map fun k =>
    ((List.range (k+1)).map fun i => a[i]?.getD 0 * b[k-i]?.getD 0).sum

def polyL (m : Nat) : List Nat :=
  conv (trianglePoly (m%8)) (cycle4Poly (m/8))
def polyH (m : Nat) : List Nat :=
  (List.range 4).foldl (fun p j => conv p (edgePoly ((m/2^(3+2*j))%4))) (path3Poly (m%8))

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def fallingLinear (k : Nat) : Int :=
  if k==0 then 0 else if k%2==1 then Int.ofNat (fact (k-1)) else -Int.ofNat (fact (k-1))
def linear (n m : Nat) (p : List Nat) : Int :=
  let k := pop m n
  (p.zipIdx.map fun (a,j) => Int.ofNat a * fallingLinear (k-j)).sum

def linL (m : Nat) : Int := linear 7 m (polyL m)
def linH (m : Nat) : Int := linear 11 m (polyH m)

-- Rooted power-sum coefficients: the specified nonroot blocks have the
-- given distinct sizes; the remaining root-containing block is forced.
def submasks (m : Nat) : List Nat :=
  ((List.range (m+1)).filter fun s => s &&& m == s)

def blockMasks (n m k : Nat) : List Nat :=
  (submasks m).filter fun s => pop s n == k

def rooted (n : Nat) (lin : Nat → Int) (remaining : Nat) : List Nat → Int
  | [] => lin remaining
  | k::ks => ((blockMasks n (remaining &&& (2^n-2)) k).map fun s =>
      lin s * rooted n lin (remaining ^^^ s) ks).sum

-- Low block has only six non-root vertices. Direct subset recursion.
def rL (ks : List Nat) : Int := rooted 7 linL 127 ks

-- The high block has four labelled, disjoint matching pairs and a P3 whose
-- center is the root. Color 0 is the root block, colors 1 and 2 have
-- specified distinct nonzero sizes (size zero means an absent block).
-- For each matching pair the unordered colors have six possibilities.
-- Enumerate multiplicity vectors and weight by the multinomial factor and
-- by the two orientations of each bichromatic pair. The two leaves of P3
-- are individually labelled. This is an exact orbit sum, not sampling.
def choose (n k : Nat) : Nat := if k>n then 0 else fact n/(fact k*fact (n-k))
def smallLinear (k m r : Nat) : Int :=
  if k==0 then 1 else
  ((List.range (m+2)).map fun j =>
    let a := choose m j + (if j==0 then 0 else r*choose m (j-1))
    Int.ofNat a * fallingLinear (k-j)).sum

def comps : Nat → Nat → List (List Nat)
  | 0,n => if n==0 then [[]] else []
  | k+1,n => (List.range (n+1)).flatMap fun j => (comps k (n-j)).map (j::·)

def highTerm (s1 s2 u v : Nat) (cs : List Nat) : Int :=
  let aa:=cs[0]!; let ab:=cs[1]!; let ac:=cs[2]!
  let bb:=cs[3]!; let bc:=cs[4]!; let cc:=cs[5]!
  let z:= fun i => (if u==i then 1 else 0)+(if v==i then 1 else 0)
  let k0:=1+z 0+2*aa+ab+ac
  let k1:=z 1+2*bb+ab+bc
  let k2:=z 2+2*cc+ac+bc
  if k1 != s1 || k2 != s2 then 0 else
    let weight:=fact 4 / (fact aa*fact ab*fact ac*fact bb*fact bc*fact cc) * 2^(ab+ac+bc)
    Int.ofNat weight*smallLinear k0 aa (z 0)*smallLinear k1 bb 0*smallLinear k2 cc 0

def rH (s1 s2 : Nat) : Int :=
  ((List.range 3).map fun u => ((List.range 3).map fun v =>
    ((comps 6 4).map (highTerm s1 s2 u v)).sum).sum).sum

def p18 : Int := -rL [] * rH 0 0
def p16_2 : Int := -(rL [2]*rH 0 0+rL []*rH 2 0)
def p14_4 : Int := -(rL [4]*rH 0 0+rL []*rH 4 0)
def p12_6 : Int := -(rL [6]*rH 0 0+rL []*rH 6 0)
def p12_4_2 : Int := -(rL [4,2]*rH 0 0+rL [4]*rH 2 0+rL [2]*rH 4 0+rL []*rH 4 2)

-- Exact witness p-coefficients and elementary conversion.
#eval [p18,p16_2,p14_4,p12_6,p12_4_2]
theorem p18_exact : p18 = -357254400 := by decide
theorem p16_2_exact : p16_2 = 365404992 := by decide
theorem p14_4_exact : p14_4 = 174744000 := by decide
theorem p12_6_exact : p12_6 = 121675072 := by decide
theorem p12_4_2_exact : p12_4_2 = -180757824 := by decide

def coeff : Int := -36*p18-32*p16_2-56*p14_4-72*p12_6-96*p12_4_2
theorem e_negative : coeff = -25319424 ∧ coeff < 0 := by
  unfold coeff
  rw [p18_exact,p16_2_exact,p14_4_exact,p12_6_exact,p12_4_2_exact]
  decide

-- The exact identity for any fixed center c/2 (weighted variance upper bound).
-- Written over integers without divisions; the final square is nonnegative.
theorem centeredMoment (l s t c : Int) :
  l*(4*t-4*c*s+c*c*l)-4*(l*t-s*s) = (c*l-2*s)*(c*l-2*s) := by
  grind

theorem centeredUpper (l s t c : Int) :
  4*(l*t-s*s) ≤ l*(4*t-4*c*s+c*c*l) := by
  have h := centeredMoment l s t c
  have hn : 0 ≤ (c*l-2*s)*(c*l-2*s) := by
    rcases Int.le_total 0 (c*l-2*s) with hp | hn
    · exact Int.mul_nonneg hp hp
    · exact Int.mul_nonneg_of_nonpos_of_nonpos hn hn
  omega

theorem cut_arithmetic (b e a z components : Nat)
    (hdeg : a=2*e+z) (hcap : 2*e ≤ b*(b-1))
    (hcomponents : b ≤ e+components) (hattach : components ≤ z) :
    a ≤ z+b*(b-1) ∧ 2*b ≤ a+z ∧ a%2=z%2 := by omega

theorem gap_squares (xs : List Nat) :
    (xs.map (fun x => x*x)).sum ≤ xs.sum*xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.map_cons,List.sum_cons,Nat.add_mul,Nat.mul_add]
    omega

-- Basis conversion via allocation of the three distinct elementary factors.
def epieces : List Nat := [12,4,2]
def epiecesOf (m : Nat) : List Nat :=
  ((List.range 3).filter (bit m)).map fun i => epieces[i]!
def singleP (n mask : Nat) : Int :=
  let es:=epiecesOf mask
  if es.isEmpty || es.sum != n then 0 else
    let v := Int.ofNat (n*fact (es.length-1))
    if (n-es.length)%2==0 then v else -v
def productP : List Nat → Nat → Int
  | [],m => if m==0 then 1 else 0
  | a::as,m => ((submasks m).map fun s => singleP a s * productP as (m ^^^ s)).sum

theorem basis_conversion :
    [[18],[16,2],[14,4],[12,6],[12,4,2]].map (fun p => productP p 7) =
      [-36,-32,-56,-72,-96] := by decide

theorem top_tail_obstruction {α : Type} (score : α → Int) (positive : α → Prop)
    (bad : α) (hbad : ¬ positive bad) (hmax : ∀ x, score x ≤ score bad)
    (t : Int) (nonempty : ∃ x, t < score x) :
    ¬ (∀ x, t < score x → positive x) := by
  intro h
  obtain ⟨x,hx⟩ := nonempty
  exact hbad (h bad (Int.lt_of_lt_of_le hx (hmax x)))

#print axioms literal_degree_list
#print axioms literal_assortativity
#print axioms local_triangle_semantics
#print axioms local_cycle_semantics
#print axioms local_path_semantics
#print axioms local_edge_semantics
#print axioms p18_exact
#print axioms p16_2_exact
#print axioms p14_4_exact
#print axioms p12_6_exact
#print axioms p12_4_2_exact
#print axioms e_negative
#print axioms centeredMoment
#print axioms centeredUpper
#print axioms cut_arithmetic
#print axioms gap_squares
#print axioms basis_conversion
#print axioms top_tail_obstruction

end AssortThreshold34
