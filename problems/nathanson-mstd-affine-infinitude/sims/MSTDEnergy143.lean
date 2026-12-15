import Std

namespace MSTDEnergy143

theorem delta9 (p E S : Int) (h1 : 114-6*p ≤ E) (h2 : 74-3*p ≤ E)
    (hs : S ≤ 43-2*p) : 2 ≤ E-2*S := by omega

theorem delta10 (p E S : Int) (h1 : 141-6*p ≤ E) (h2 : 92-3*p ≤ E)
    (hs : S ≤ 53-2*p) : 3 ≤ E-2*S := by omega

def contribution (a b : Int) : Int := b*(b-1)+a*b-2*(a+b-1)

theorem lowMultiplicity (a b : Int) (ha0 : 0 ≤ a) (ha1 : a ≤ 1)
    (hb0 : 0 ≤ b) (hb2 : b ≤ 2) (hab : 1 ≤ a+b) : contribution a b ≤ 0 := by
  have ha : a=0 ∨ a=1 := by omega
  have hb : b=0 ∨ b=1 ∨ b=2 := by omega
  rcases ha with h | h <;> rcases hb with g | g | g <;> subst a <;> subst b <;>
    simp [contribution] at * <;> omega

theorem tripleNoDiagonal : contribution 0 3 = 2 := by decide +kernel
theorem tripleDiagonal : contribution 1 3 = 3 := by decide +kernel

def opts : List (Nat × Nat) := [(0,0),(1,0),(1,1),(2,0),(3,0),(3,1),(4,0),(5,0),(5,1),(6,0)]
def zcount (p : Nat × Nat) : Nat := ((List.range p.1).filter (fun j => (p.2+j)%2==0)).length
def ocount (p : Nat × Nat) : Nat := p.1-zcount p

def pathTypes : List (List Nat) := (List.range opts.length).flatMap fun i =>
  ((List.range opts.length).filter (·≥i)).flatMap fun j =>
  ((List.range opts.length).filter (·≥j)).flatMap fun k =>
  ((List.range opts.length).filter (·≥k)).filterMap fun l =>
    let ps := [opts[i]!,opts[j]!,opts[k]!,opts[l]!]
    if (ps.map zcount).sum=3 ∧ (ps.map ocount).sum=3 then some [i,j,k,l] else none

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem allTwelvePathTypes : pathTypes = [
 [0,0,0,9],[0,0,1,8],[0,0,2,7],[0,0,3,6],[0,0,4,5],
 [0,1,2,6],[0,1,3,5],[0,2,3,4],[0,3,3,3],[1,1,2,5],[1,2,2,4],[1,2,3,3]] := by decide +kernel

#print axioms delta9
#print axioms delta10
#print axioms lowMultiplicity
#print axioms tripleNoDiagonal
#print axioms tripleDiagonal
#print axioms allTwelvePathTypes
end MSTDEnergy143
