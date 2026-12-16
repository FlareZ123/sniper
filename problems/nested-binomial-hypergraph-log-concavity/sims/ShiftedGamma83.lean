import Std

/-! Finite residuals for the signed gamma kernel. The manuscript proves the
    infinite range and the gamma-basis identity; this file certifies the exact
    finite arithmetic, not that analytic bridge. -/
namespace ShiftedGamma83

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * fac n

def C (n k : Nat) : Nat :=
  if k > n then 0 else fac n / (fac k * fac (n-k))

def B (p c k j : Nat) : Nat :=
  let r := p*(c-1)
  let s := r-k
  if k > r || j > min (2*p) (s+p) then 0 else
    C (k+2*p) (2*p-j) * ((List.range (min j (2*s)+1)).foldl
      (fun a b => a + 2^b * C (2*s) b * C (2*p-j) (j-b)) 0)

def K (p c k j : Nat) : Int :=
  (B p c k j : Int) - (c : Int) * (-4 : Int)^j * (C p j : Int)

def cases : List (Nat × Nat) := [(2,2),(2,3),(2,4),(2,5),(2,6),(3,2),(4,2)]

def residuals : List (Nat × Nat × Nat × Nat × Int) :=
  cases.flatMap fun (p,c) =>
    let r := p*(c-1)
    (List.range (r+1)).flatMap fun k =>
      if C (k+2*p) (2*p) < c then [] else
        (List.range (min (2*p) (r+p-k)+1)).filterMap fun j =>
          let v := K p c k j
          if v < 0 then some (p,c,k,j,v) else none

theorem exact_negative_exceptions : residuals =
  [(2,2,2,2,-17),(2,3,4,2,-20),(2,4,6,2,-19),
   (2,5,8,2,-14),(2,6,10,2,-5),(4,2,4,4,-17)] := by decide

def nextGamma (p c : Nat) (g : List Int) : List Int :=
  (List.range (p*c+1)).map fun l =>
    ((List.range (min l (p*(c-1))+1)).foldl
      (fun a k => a + (g[k]?.getD 0) * K p c k (l-k)) 0) / (c+1 : Nat)

def gamma (p : Nat) : Nat → List Int
  | 0 => [1]
  | n+1 => if n=0 then [1] else nextGamma p n (gamma p n)

def smallActualCases : List (Nat × Nat) := [(2,3),(2,4),(2,5),(2,6),(2,7),(4,3)]

theorem small_actual_nonnegative :
  (smallActualCases.all fun (p,d) => (gamma p d).all fun x => x >= 0) = true := by decide

theorem endpoint_bases : C 15 5 >= 2*4^5 ∧ C 16 4 >= 3*4^4 ∧
  C 12 3 >= 3*4^3 ∧ C 16 2 >= 7*4^2 := by decide

theorem base_dominance : C 12 2 * C 10 5 + 6*4^5 >= 2*(4^6-C 12 6) := by decide

theorem endpoint_min_large_p (p c : Nat) (hp : 4 ≤ p) (hc : 2 ≤ c) :
    4*(c-1) ≤ p*(2*c-3) := by
  have h : c-1 ≤ 2*c-3 := by omega
  calc
    4*(c-1) ≤ 4*(2*c-3) := Nat.mul_le_mul_left 4 h
    _ ≤ p*(2*c-3) := Nat.mul_le_mul_right _ hp

theorem endpoint_min_p3 (c : Nat) (hc : 3 ≤ c) : 4*(c-1) ≤ 3*(2*c-3) := by omega

theorem endpoint_min_p2 (c ell : Nat) (hc : 3 ≤ c) (he : 4*ell ≤ c+2) :
    4*ell ≤ 2*(2*c-3) := by omega

#print axioms exact_negative_exceptions
#print axioms small_actual_nonnegative
#print axioms endpoint_bases
#print axioms base_dominance
#print axioms endpoint_min_large_p
end ShiftedGamma83
