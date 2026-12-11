import Std

namespace Sniper.Agent14.CarouselCone

-- Bit order: all unordered pairs on vertices 0,...,4 in lexicographic order.
def pairs5 : List (Nat × Nat) :=
  [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)]

def edge5 (mask u v : Nat) : Bool :=
  if u == v then false else
    let lo := min u v
    let hi := max u v
    let b := pairs5.idxOf (lo,hi)
    if u < v then mask.testBit b else !(mask.testBit b)

def isCycle3 (mask : Nat) (s : List Nat) : Bool :=
  s.length == 3 && s.all (fun u =>
    (s.filter (fun v => edge5 mask u v)).length == 1)

def isCone (mask : Nat) (s : List Nat) : Bool :=
  s.length == 4 && s.any (fun u =>
    let t := s.filter (· != u)
    isCycle3 mask t && (t.all (edge5 mask u) || t.all (fun v => edge5 mask v u)))

def allQuads5 : List (List Nat) :=
  (List.range 5).map (fun i => (List.range 5).filter (· != i))

def coneCount5 (mask : Nat) : Nat :=
  (allQuads5.filter (isCone mask)).length

-- An independent finite check of the actual graph property used in the proof.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem cone_five_exact :
    (List.range 1024).all (fun mask =>
      coneCount5 mask == 0 || coneCount5 mask == 2) = true := by decide

-- The two-cone hitting condition, using abstract membership bits.
theorem two_cone_cover (a b c u v : Bool)
    (h1 : !(a && b && c && u) = true)
    (h2 : !(a && b && c && v) = true) :
    (!a || !b || !c || (!u && !v)) = true := by
  cases a <;> cases b <;> cases c <;> cases u <;> cases v <;> simp_all

-- A cover of two cones sharing the distinguished vertex, on subsets containing it.
theorem rooted_two_cone_cover (a b u v : Bool)
    (h1 : !(a && b && u) = true)
    (h2 : !(a && b && v) = true) :
    (!a || !b || (!u && !v)) = true := by
  cases a <;> cases b <;> cases u <;> cases v <;> simp_all

-- Numerical bounds in the two even-host cases after substituting L.
theorem no_carousel_deletion_deficit (A B C N : Nat)
    (hn : N ≤ 23*B + 3*C) (h : 13*B + 2*C < A) : N < 2*A := by omega

theorem one_carousel_deletion_deficit (A B C N : Nat)
    (hn : N ≤ A + 13*B + 2*C) (h : 13*B + 2*C < A) : N < 2*A := by omega

theorem local_deficit (A B C N : Nat)
    (hn : N ≤ 8*B) (h : 13*B + 2*C < A) : N < 2*A := by omega

theorem ratio_sufficient (A B C : Nat) (hB : 0 < B)
    (hC : 14*C ≤ B) (h : 14*B ≤ A) :
    13*B + 2*C < A := by omega

theorem simple_range (n m : Nat) (hm : m+1 ≤ n) (h : 13*(n-1) ≤ 15*m) :
    14*(n-m-1) ≤ n+m-1 := by omega

theorem codim_three (m : Nat) (hm : 13 ≤ m) :
    13*1 + 2*0 < m+1 := by omega

#print axioms cone_five_exact
#print axioms two_cone_cover
#print axioms rooted_two_cone_cover
#print axioms no_carousel_deletion_deficit
#print axioms one_carousel_deletion_deficit
#print axioms local_deficit
#print axioms ratio_sufficient
#print axioms simple_range
#print axioms codim_three

end Sniper.Agent14.CarouselCone
