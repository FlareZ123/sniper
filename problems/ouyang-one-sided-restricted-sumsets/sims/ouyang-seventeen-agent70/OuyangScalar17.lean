import Std.Tactic

namespace OuyangScalar17

-- Only arithmetic ingredients of the combinatorial proof are formalized.
def choose2 (n : Nat) : Nat := n * (n-1) / 2
def balanced (a k : Nat) : Nat := k * choose2 (a/k) + (a%k)*(a/k)

theorem noFullInclusion17 (m p : Nat) (hm : 18 <= m) (hm' : m <= 30)
    (hp : 257 <= p) : 224 < (m-16) * (p-m-29) := by
  have h1 : 2 <= m-16 := by omega
  have h2 : 198 <= p-m-29 := by omega
  have h3 := Nat.mul_le_mul h1 h2
  omega

theorem energyExcludes27 : ∀ m : Fin 4,
    2176 < balanced (17*(m.val+26)) (m.val+40) := by decide

theorem splitThreshold (H u v t : Nat) (h : H <= u+v) (ht : u < t) :
    H+1-t <= v := by omega

theorem sizeCapFromParallelogram (m u v : Nat) (hm : 25 <= m)
    (hu : u <= 31-m) (hv : v <= 31-m) : u+v < 13 := by omega

theorem supportCut (r : Nat) (h : 30+30*r <= 900) : r <= 29 := by omega

theorem signedCountCut (a b c : Nat) (h : 2*a+2*b+1 <= 2*c+1) : a+b <= c := by omega

theorem cutoff17 : ∀ w : Fin 8,
    (w.val+9) * 2^(17-(w.val+9)) <= 2304 := by decide

theorem cutoff17High : ∀ w : Fin 4,
    (w.val+13) * 2^(17-(w.val+13)) < 257 := by decide

theorem cutoffTwoRun : 15*3^2 < 257 := by decide

#print axioms noFullInclusion17
#print axioms energyExcludes27
#print axioms splitThreshold
#print axioms sizeCapFromParallelogram
#print axioms supportCut
#print axioms signedCountCut
#print axioms cutoff17
#print axioms cutoff17High
#print axioms cutoffTwoRun
end OuyangScalar17
