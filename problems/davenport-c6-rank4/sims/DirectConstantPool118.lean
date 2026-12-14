import Std

/- Supporting checks for the direct constant-pool certificate.
   No claim that the full C++ enumeration is kernel verified. -/
namespace DirectConstantPool118

theorem exterior_degree_gate (p m : Nat) (hp : 5 ≤ p)
    (hdeg : 4*p-4 ≤ 3*(p-1)+m) : p-1 ≤ m := by omega

theorem one_exterior_nine : ∀ t : Fin 5, 9*t=0 → t=0 := by decide

-- Degree-11 W product times five selected forms, drawn from two labels.
-- K = s*a - t*b. The coefficients for i=1,2,3 cannot all equal 3.
theorem exterior_two_high_labels : ∀ t s K : Fin 5,
    s*s*s*K=3 → 2*t*s*s*K=3 → 3*t*t*s*K=3 → False := by decide

-- With one pure-block-capable pool in each of four slots, excluding the
-- all-2 profile leaves at least six pairs in the variable row.
theorem variable_pair_budget (a b c d : Nat)
    (ha : a ≤ 2) (hb : b ≤ 2) (hc : c ≤ 2) (hd : d ≤ 2)
    (h : ¬ (a=2 ∧ b=2 ∧ c=2 ∧ d=2)) :
    6 ≤ 13-(a+b+c+d) := by omega

-- The block encoding in the C++ program uses 25-bit words for the
-- first two F5 coordinates and permutes blocks for the other two.
def translateIndex (a b : Nat) : Nat :=
    (a%5+b%5)%5 + 5*((a/5+b/5)%5)

def lowMask (x : Nat) : Nat :=
    ((List.range 5).flatMap (fun y => (List.range (5-x)).map (fun i => 1 <<< (i+5*y)))).foldl (· ||| ·) 0

def mask25 : Nat := (1 <<< 25)-1

def shiftWord (t a : Nat) : Nat :=
    let x := a%5
    let y := 5*(a/5)
    let q := if x=0 then t else ((t &&& lowMask x) <<< x) ||| ((t &&& (mask25 ^^^ lowMask x)) >>> (5-x))
    if y=0 then q else ((q <<< y) &&& mask25) ||| (q >>> (25-y))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem translate_basis_bits : ∀ a b : Fin 25,
    shiftWord (1 <<< b.val) a.val = 1 <<< translateIndex a.val b.val := by decide

#print axioms exterior_degree_gate
#print axioms one_exterior_nine
#print axioms exterior_two_high_labels
#print axioms variable_pair_budget
#print axioms translate_basis_bits
end DirectConstantPool118
