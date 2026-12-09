import Std
set_option maxHeartbeats 0
set_option maxRecDepth 200000
namespace SharpComparability
structure Graph where
  n : Nat
  edges : List (Nat × Nat)

def V (G : Graph) := List.range G.n
def adj (G : Graph) (v w : Nat) := G.edges.contains (v,w) || G.edges.contains (w,v)
def members (G : Graph) (s : Nat) := (V G).filter (fun v => s.testBit v)
def subset (_G : Graph) (s t : Nat) := (s &&& t) == s
def conn (G : Graph) (s : Nat) : Bool :=
  match members G s with
  | [] => false
  | v::_ =>
    let reach := (V G).foldl (fun (R : List Nat) _ =>
      (members G s).filter (fun w => R.contains w || R.any (fun u => adj G u w))) [v]
    reach.length == (members G s).length

def sets (G : Graph) (r : Nat) := (List.range (2^G.n)).filter (fun s => (members G s).length == r)
def connected (G : Graph) (r : Nat) := (sets G r).filter (conn G)
def disconnected (G : Graph) (r : Nat) := (sets G r).filter (fun s => !(conn G s))
def anti (G : Graph) (v s : Nat) := (members G s).all (fun u => u != v && !(adj G u v))
def noReducer (G : Graph) (r : Nat) := (V G).all (fun v => (connected G r).any (anti G v))
def transitiveNatural (G : Graph) :=
  (V G).all (fun i => (V G).all (fun j => (V G).all (fun k =>
    !(i < j && j < k && adj G i j && adj G j k) || adj G i k)))
def bipartite (G : Graph) (p : Nat) := G.edges.all (fun e => e.1 < p && p <= e.2 && e.2 < G.n)
def simple (G : Graph) := G.edges.all (fun e => e.1 < e.2 && e.2 < G.n)

def verifyChordalCore (G : Graph) (r : Nat) (allSets : List Nat) : List Nat → List Nat → Bool
  | C, [] => C.isEmpty
  | C, e::es =>
    let containing := C.filter (fun s => subset G e s)
    let N := containing.foldl (fun x y => x ||| y) e
    (members G e).length == r-1 && !containing.isEmpty &&
      (allSets.filter (fun s => subset G s N)).all (fun s => C.contains s) &&
      verifyChordalCore G r allSets (C.filter (fun s => !(subset G e s))) es

def verifyChordal (G : Graph) (r : Nat) := verifyChordalCore G r (sets G r)

def diff (G : Graph) (s t : Nat) := (members G s).filter (fun v => !(t.testBit v))
def verifyLQ (G : Graph) : List Nat → List Nat → Bool
  | _, [] => true
  | old, g::gs =>
    old.all (fun h => old.any (fun k =>
      (diff G k g).length == 1 && (diff G k g).all (fun v => h.testBit v))) &&
      verifyLQ G (g::old) gs

def fullLQ (G : Graph) (r : Nat) (order : List Nat) :=
  order.length == (connected G r).length && (connected G r).all (fun s => order.contains s) && verifyLQ G [] order

def C5 : Graph := ⟨9,[(0,1),(0,3),(0,8),(1,3),(2,3),(2,4),(2,6),(4,6),(5,6),(5,7),(5,8),(7,8)]⟩
def B5 : Graph := ⟨10,[(0,3),(0,4),(0,5),(0,6),(1,3),(1,4),(1,5),(1,7),(2,6),(2,7),(2,8),(2,9)]⟩
def cSeq : List Nat := [15,43,139,27,75,291,263,275,323,29,45,77,293,277,325,105,89,169,57,153,201,305,337,30,46,78,142,60,92,156,172,204,116,53,23,39,71,51,83,99,85,101,113,54,86,150,180,212,228,102,166,198,240,114,58,90,154,106,170,202,178,210,226,120,184,216,232]
def cGen : List Nat := [31,79,93,94,109,110,124,236,244,271,285,299,301,333,361,364,372,357,355,369,395,397,419,425,481,484,496]
def bSeq : List Nat := [27,15,23,39,43,75,139,267,51,83,147,275,99,163,291,195,29,45,141,269,53,149,277,165,293,325,71,323,57,89,153,281,105,169,297,201,329,393,113,177,305,209,337,401,225,353,417,449,30,46,78,270,54,86,278,102,294,326,390,135,263,387,389,58,90,154,282,106,170,298,202,330,394,114,178,306,210,338,402,226,354,418,450,452,204,92,60,156,284,108,172,300,332,396,212,116,180,308,340,404,228,356,420,120,184,312,216,344,408,232,360,424,456,240,368,432,464,480]
def bGen : List Nat := [59,91,79,87,93,103,107,109,115,117,121,155,143,151,158,167,171,174,179,182,186,199,203,205,206,211,213,214,227,229,230,333,341,357,398,406,422,453,454,589,597,613,654,662,678,709,710,837,902,964]

theorem c_class : simple C5 = true ∧ transitiveNatural C5 = true := by decide
theorem b_class : simple B5 = true ∧ bipartite B5 3 = true := by decide
theorem c_noReducer : noReducer C5 5 = true := by decide
theorem b_noReducer : noReducer B5 5 = true := by decide
theorem c_counts : (connected C5 5).length = 27 ∧ (disconnected C5 5).length = 99 := by decide
theorem b_counts : (connected B5 5).length = 50 ∧ (disconnected B5 5).length = 202 := by decide
theorem c_chordal : verifyChordal C5 5 (disconnected C5 5) cSeq = true := by decide
theorem b_chordal : verifyChordal B5 5 (disconnected B5 5) bSeq = true := by decide
theorem c_lq : fullLQ C5 5 cGen = true := by decide
theorem b_lq : fullLQ B5 5 bGen = true := by decide
#print axioms c_class
#print axioms b_class
#print axioms c_noReducer
#print axioms b_noReducer
#print axioms c_counts
#print axioms b_counts
#print axioms c_chordal
#print axioms b_chordal
#print axioms c_lq
#print axioms b_lq
end SharpComparability
