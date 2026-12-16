import Std
namespace CheegerEquality27

-- The 11 quotient classes are four P_i, six Q_ij, one H.
def pairs : List (Nat × Nat) := [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
def pop (s k : Nat) : Nat := (List.range k).countP (fun i => s.testBit i)
def inc (p q : Nat) : Nat :=
  ((pairs.zipIdx).map fun ((i,j),k) =>
    if q.testBit k then (if p.testBit i then 1 else 0) + (if p.testBit j then 1 else 0) else 0).sum
def size (p q z : Nat) : Int := 2 * (pop p 4 : Int) + pop q 6 + z
def cut (p q z : Nat) : Int :=
  3 * (pop p 4 : Int) + 2 * (pop q 6 : Int) - 2 * (inc p q : Int) +
  (if z == 0 then (pop q 6 : Int) else 6 - (pop q 6 : Int))
def admOK (p q z : Nat) : Bool :=
  decide (size p q z ≤ 7 → size p q z ≤ cut p q z ∧ (z=1 → 6 ≤ cut p q z))
def quotientOK : Bool :=
  (List.range 16).all fun p => (List.range 64).all fun q => (List.range 2).all fun z => admOK p q z
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem quotient_checked : quotientOK = true := by decide +kernel

theorem quotient (p q z : Nat) (hp : p < 16) (hq : q < 64) (hz : z < 2)
    (hs : size p q z ≤ 7) : size p q z ≤ cut p q z ∧ (z=1 → 6 ≤ cut p q z) := by
  have h := List.all_eq_true.mp quotient_checked p (List.mem_range.mpr hp)
  have h' := List.all_eq_true.mp h q (List.mem_range.mpr hq)
  have h'' := List.all_eq_true.mp h' z (List.mem_range.mpr hz)
  exact (of_decide_eq_true h'') hs

def starMask (i : Nat) : Nat :=
  ((pairs.zipIdx).map fun ((j,k),l) => if i==j || i==k then 2^l else 0).sum

theorem tight_star_checked :
    (List.range 4).all (fun i => decide (size (2^i) (starMask i) 1 = 6 ∧ cut (2^i) (starMask i) 1 = 6)) = true := by decide

theorem rounding_expansion (n w s r cU cS : Int)
    (hsmall : 2*s ≤ n) (h1 : w-s ≤ r) (h2 : s-w ≤ r)
    (hc : cU+r ≤ cS) (he : if 2*w ≤ n then w ≤ cU else n-w ≤ cU) : s ≤ cS := by
  split at he <;> omega

theorem rounding_large (n w s r cU cS t : Int)
    (hn : n=15*t) (ht : 0 ≤ t) (hsmall : 2*s ≤ n)
    (h1 : w-s ≤ r) (hc : cU+r ≤ cS) (he : n-w ≤ cU) : 6*t ≤ cS := by omega

theorem clique_gain (t rp rq rh : Int)
    (ht : 14 ≤ t) (hp : 0 ≤ rp) (hq : 0 ≤ rq) (hh : 0 ≤ rh) :
    rp+rq+rh ≤ (t-2)*rp+(t/2-3)*rq+(t/2-6)*rh := by
  have hpa : 0 ≤ t-3 := by omega
  have hqa : 0 ≤ t/2-4 := by omega
  have hha : 0 ≤ t/2-7 := by omega
  have a := Int.mul_nonneg hpa hp
  have b := Int.mul_nonneg hqa hq
  have c := Int.mul_nonneg hha hh
  simp only [Int.sub_mul] at a b c ⊢
  omega

theorem minority_hub (t r : Int) (ht : 14 ≤ t) (hr : 0 ≤ r) (hminor : 2*r ≤ t) :
    6*r ≤ (t-r)*r := by
  have h : 0 ≤ t-r-6 := by omega
  have h' := Int.mul_nonneg h hr
  simp only [Int.sub_mul] at h' ⊢
  omega

#print axioms quotient_checked
#print axioms quotient
#print axioms tight_star_checked
#print axioms rounding_expansion
#print axioms rounding_large
#print axioms clique_gain
#print axioms minority_hub
end CheegerEquality27
