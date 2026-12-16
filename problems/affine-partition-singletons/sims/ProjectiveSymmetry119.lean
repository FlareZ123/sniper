import Std
set_option maxHeartbeats 0
set_option maxRecDepth 8192
namespace ProjectiveSymmetry119
theorem residue16 (n f : Nat) (hn : 275 ≤ n ∧ n ≤ 277)
    (hf : f ≤ 18) (hm : n % 16 = f % 16) : f = n - 272 := by omega
theorem residue32 (n f : Nat) (hn : 275 ≤ n ∧ n ≤ 277)
    (hf : f ≤ 18) (hm : n % 32 = f % 32) : False := by omega
theorem residue9 (n f : Nat) (hn : 275 ≤ n ∧ n ≤ 277)
    (hf : f ≤ 2) (hm : n % 9 = f % 9) : False := by omega
theorem residue17 (n f : Nat) (hn : 275 ≤ n ∧ n ≤ 277)
    (hf : f ≤ 2) (hm : n % 17 = f % 17) : False := by omega
theorem residuePrime (p d n f : Nat) (hp : 5 ≤ p) (hd : 1 ≤ d ∧ d ≤ p-2)
    (hf : f ≤ 2) (hn : n % p = p+1-d) (hm : n % p = f) : False := by omega
theorem pluckerDegree (f : Nat) (hf : 3 ≤ f ∧ f ≤ 5) :
    3*(8-f) ≤ 18-f ∧ (3*(8-f) = 18-f ↔ f = 3) := by omega
theorem rootDegree (d e : Nat) (hd : d ≤ 5) (h : 6*e ≤ 2*d) : e ≤ 1 := by omega
theorem splitRootConstant (d e1 e2 : Nat) (hd : d ≤ 5)
    (h1 : 7*e1 ≤ d+e2) (h2 : 7*e2 ≤ d+e1) : e1 = 0 ∧ e2 = 0 := by omega
theorem coverTooMany (f : Nat) (hf : 3 ≤ f ∧ f ≤ 5) : 18 < 2*(18-f) := by omega
theorem fourthRoots : (List.range 17).filter (fun a => a^4%17 == 1) = [1,4,13,16] := by decide
def mu4 : List Nat := [1,4,13,16]
theorem noThreeFourthRoots : mu4.all (fun a => mu4.all (fun b => mu4.all (fun c => (a+b+c)%17 != 0))) = true := by decide
theorem twoPowerValuation : (List.range 4).all (fun i => (17^(i+1)-1)%128 != 0) = true := by decide
theorem sizesDivisibility : (List.range 3).all (fun i => (275+i)%29 != 0 && (275+i)%307 != 0) = true := by decide
#print axioms residue16
#print axioms residue32
#print axioms residue9
#print axioms residue17
#print axioms residuePrime
#print axioms pluckerDegree
#print axioms rootDegree
#print axioms splitRootConstant
#print axioms coverTooMany
#print axioms fourthRoots
#print axioms noThreeFourthRoots
#print axioms twoPowerValuation
#print axioms sizesDivisibility
end ProjectiveSymmetry119
