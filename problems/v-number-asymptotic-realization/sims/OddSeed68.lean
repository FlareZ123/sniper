import Std

def vs : List Nat := [0,1,2,3,4,5,6,8]
def es : List (Nat × Nat) := [(0,1),(0,4),(0,5),(1,6),(2,3),(2,5),(3,4),(4,8),(5,8),(6,8)]
def adj (u v : Nat) : Bool := es.any fun p => (p.1 == u && p.2 == v) || (p.2 == u && p.1 == v)
def independent (s : List Nat) : Bool := s.all fun u => s.all fun v => !(adj u v)
def neighbor (s : List Nat) (v : Nat) : Bool := s.any fun u => adj u v
def isolator (s : List Nat) : Bool := independent s && independent (vs.filter fun v => !(neighbor s v))

theorem no_single : vs.all (fun v => !(isolator [v])) = true := by decide
theorem no_pair : vs.all (fun u => vs.all (fun v => !(isolator [u,v]))) = true := by decide
theorem three_isolates : isolator [0,2,6] = true := by decide
theorem no_triangle : vs.all (fun a => vs.all (fun b => vs.all (fun c => !(adj a b && adj b c && adj c a)))) = true := by decide

def prime2 : List Nat := [0,3,5,6,8]
def witness2 : List Nat := [0,1,2,4]
def pairWitness : Nat → List (Nat × Nat)
 | 0 => [(0,1),(0,4)]
 | 3 => [(0,1),(2,3)]
 | 5 => [(0,1),(2,5)]
 | 6 => [(1,6),(0,4)]
 | 8 => [(4,8),(0,1)]
 | _ => []
def fits (s : List Nat) (m : List (Nat × Nat)) : Bool := m.all (fun e => adj e.1 e.2) && vs.all (fun v => ((m.flatMap fun e => [e.1,e.2]).count v) <= s.count v)
theorem two_matching_cert : prime2.all (fun v => (pairWitness v).length == 2 && fits (v :: witness2) (pairWitness v)) = true := by decide
theorem two_complement_independent : independent (vs.filter fun v => !(prime2.contains v)) = true := by decide
theorem two_no_pair_without_zero : independent ((witness2 ++ (vs.filter fun v => !(prime2.contains v))).filter fun v => v != 0) = true := by decide

def cy : List Nat := [0,1,6,8,4]
def cycleN := vs.filter (neighbor cy)
def matchingWithout : Nat → List (Nat × Nat)
 | 0 => [(1,6),(8,4)]
 | 1 => [(0,4),(6,8)]
 | 6 => [(0,1),(8,4)]
 | 8 => [(1,6),(0,4)]
 | 4 => [(0,1),(6,8)]
 | _ => []
theorem cycle_exposes_all : cy.all (fun v => (matchingWithout v).length == 2 && fits (cy.filter (· != v)) (matchingWithout v)) = true := by decide
theorem cycle_cover : independent (vs.filter fun v => !(neighbor cy v)) = true := by decide
theorem matching_lower : independent [0,2] && independent [0,3] && independent [1,2] && independent [1,3] && adj 0 1 && adj 2 3 = true := by decide
#print axioms no_single
#print axioms no_pair
#print axioms three_isolates
#print axioms no_triangle
#print axioms two_matching_cert
#print axioms two_complement_independent
#print axioms two_no_pair_without_zero
#print axioms cycle_exposes_all
#print axioms cycle_cover
#print axioms matching_lower
