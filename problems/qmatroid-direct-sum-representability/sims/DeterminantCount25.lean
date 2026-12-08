import Lean

def H (q : Nat) := (q+1)^2
def A (q : Nat) := q*(q^2-1)
def D (q : Nat) := q^2*H q/2
def L (q : Nat) := q^4-q^3-q
def S1 (q : Nat) := H q*(q-1) + A q*(q-2-q%2)/2
def S2 (q : Nat) := (2*H q*L q + A q*(L q+q%2))/4
def R3 (q : Nat) := (H q*q^2*(q-1) + A q*(q^3+q%2))/2
def G (q r : Nat) := (List.range r).foldl (fun s i => s*(q^r-q^i)) 1
def N1 (q : Nat) := (q^4-1)^2/(q-1)
def N2 (q : Nat) := ((q^2+1)*(q^2+q+1)-q^2*(q-1)^2/2)^2*G q 2
def N3 (q : Nat) := H q^2*G q 3 + (q-1)*R3 q*A q^2 + (q-1)*D q*H q*(q-1)^2*2*(q-1)*q^2
def N4 (q : Nat) := ((q-1)*(1+S1 q+S2 q) - (q-1)*(q-2)*D q/2)*2*q^2*(q^2-1)^2

theorem binary_counts : (N1 2,N2 2,N3 2,N4 2) = (225,6534,16416,3312) := by decide
theorem ternary_counts : (N1 3,N2 3,N3 3,N4 3) = (3200,602112,3760128,1651968) := by decide
theorem septenary_counts : (N3 7,N4 7) = (196644962304,318552321024) := by decide
