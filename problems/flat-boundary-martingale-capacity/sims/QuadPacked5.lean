import Std
namespace QuadPacked5

-- h_n, sum over all weak compositions. Structurally recursive in the list.
def h (n : Nat) : List Int → Int
  | [] => if n=0 then 1 else 0
  | a::xs => (List.range (n+1)).foldl (fun acc j => acc + a^j * h (n-j) xs) 0
termination_by structural xs => xs

def value (n : Nat) (branch absolute : Bool) (A C W R : Int) : Int :=
  let a := 1+A
  let c := a+C
  let S := if branch then W else W+R
  let T := if branch then a*W+R else a*W
  let d := 1+S
  let e := 1+T
  let As := c+a*S
  let Bt := c+T
  let HA := h n [As,a*d]
  let HB := h n [Bt,e]
  let KA := h n [As,a*d,a*d]
  let KB := h n [Bt,e,e]
  let DA := (n+2 : Int)*S*HA+KA
  let DB := (n+2 : Int)*T*HB+KB
  let H0 := h n [c,a,1]
  let U0 := h n [c,a,a,1]
  let V0 := h n [c,a,1,1]
  let H1 := h n [c*d*e,As*e,Bt*d]
  let U1 := h n [c*d*e,As*e,As*e,Bt*d]
  let V1 := h n [c*d*e,As*e,Bt*d,Bt*d]
  let sign : Int := if absolute then 1 else -1
  let M := H0*d^(n+1)*e^(n+1)+sign*S*T*H1
  let U := U0*d^(n+2)*e^(n+1)+sign*S*S*T*U1
  let V := V0*d^(n+1)*e^(n+2)+sign*S*T*T*V1
  (n+2 : Int)*(HA*DB*U+HB*DA*V)+sign*(n+3 : Int)*DA*DB*M

def packedCheck (n : Nat) (branch : Bool) : Bool :=
  let norm := (value n branch true 1 1 1 1).toNat
  let k := norm.log2+2
  let base : Nat := 2^k
  let ra := 5*n+3
  let rc := 3*n+1
  let rw := 4*n+5
  let rr := 4*n+5
  let slots := ra*rc*rw*rr
  let v := value n branch false (base : Int) ((base^ra : Nat) : Int)
    ((base^(ra*rc) : Nat) : Int) ((base^(ra*rc*rw) : Nat) : Int)
  let digits := v.toNat
  let top := base^slots
  let mask := ((top-1)/(base-1))*(base/2)
  decide (norm < base/2) && decide (0 ≤ v) && decide (digits < top) &&
    (digits &&& mask == 0) && decide (0 < digits % base)

set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 100000000
theorem packed1a : packedCheck 1 false = true := by decide
#print axioms packed1a
theorem packed1b : packedCheck 1 true = true := by decide
#print axioms packed1b
theorem packed2a : packedCheck 2 false = true := by decide
#print axioms packed2a
theorem packed2b : packedCheck 2 true = true := by decide
#print axioms packed2b
theorem packed3a : packedCheck 3 false = true := by decide
#print axioms packed3a
theorem packed3b : packedCheck 3 true = true := by decide
#print axioms packed3b
theorem packed4a : packedCheck 4 false = true := by decide
#print axioms packed4a
theorem packed4b : packedCheck 4 true = true := by decide
#print axioms packed4b
theorem packed5a : packedCheck 5 false = true := by decide
#print axioms packed5a
theorem packed5b : packedCheck 5 true = true := by decide
#print axioms packed5b
theorem packed6a : packedCheck 6 false = true := by decide
#print axioms packed6a
theorem packed6b : packedCheck 6 true = true := by decide
#print axioms packed6b
theorem packed7a : packedCheck 7 false = true := by decide
#print axioms packed7a
theorem packed7b : packedCheck 7 true = true := by decide
#print axioms packed7b
end QuadPacked5

namespace QuadBalanced5

def encode (B : Int) : List Int → Int
  | [] => 0
  | a::xs => a+B*encode B xs

theorem boundedMultiple (B x k : Int) (_hB : 0 < B)
    (hl : -B < x) (hu : x < B) (h : x = B*k) : x = 0 := by
  have hm : x % B = 0 := by rw [h]; simp
  by_cases hx : 0 ≤ x
  · rwa [Int.emod_eq_of_lt hx hu] at hm
  · have hm' : (-x) % B = 0 := by rw [h]; simp
    have hl' : 0 ≤ -x := by omega
    have hu' : -x < B := by omega
    rw [Int.emod_eq_of_lt hl' hu'] at hm'
    omega

theorem uniqueBalanced (B : Int) (hB : 0 < B) (cs ds : List Int)
    (hlen : cs.length=ds.length)
    (hc : ∀ c ∈ cs, -B < 2*c ∧ 2*c < B)
    (hd : ∀ d ∈ ds, 0 ≤ d ∧ 2*d < B)
    (he : encode B cs = encode B ds) : cs=ds := by
  induction cs generalizing ds with
  | nil => cases ds <;> simp_all
  | cons c cs ih =>
    cases ds with
    | nil => simp at hlen
    | cons d ds =>
      have hc0 := hc c (by simp)
      have hd0 := hd d (by simp)
      have hdiff : c-d = B*(encode B ds-encode B cs) := by
        simp only [encode] at he
        grind
      have hh := boundedMultiple B (c-d) _ hB (by omega) (by omega) hdiff
      have heq : c=d := by omega
      have hh2 : encode B cs=encode B ds := by
        simp only [encode,heq] at he
        have hm : B * (encode B cs-encode B ds)=0 := by grind
        rcases Int.mul_eq_zero.mp hm with hm|hm
        · omega
        · omega
      have ht := ih ds (by simpa using hlen)
        (fun x hx => hc x (List.mem_cons_of_mem _ hx))
        (fun x hx => hd x (List.mem_cons_of_mem _ hx)) hh2
      simp [heq,ht]
#print axioms boundedMultiple
#print axioms uniqueBalanced
end QuadBalanced5
