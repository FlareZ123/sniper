import Std

/-- The layer condition on x=s+2at is equivalent to one congruence
for the quotient parameter t. Put n=2^j to obtain the j-th 2-adic
layer v2(x)=j+1. -/
theorem layer_congruence_equivalence
    (s a t n q : Nat) (hs : s % 2 = 0) :
    s + 2 * (a * t) = 2 * n + 4 * (n * q) ↔
      a * t + s / 2 = n + 2 * (n * q) := by
  have hs2 : s = 2 * (s / 2) := by omega
  constructor
  · intro h
    have h' : 2 * (s / 2 + a * t) = 2 * (n + 2 * (n * q)) := by
      calc
        2 * (s / 2 + a * t) = s + 2 * (a * t) := by omega
        _ = 2 * n + 4 * (n * q) := h
        _ = 2 * (n + 2 * (n * q)) := by omega
    have hc : s / 2 + a * t = n + 2 * (n * q) := by omega
    omega
  · intro h
    have hc : s / 2 + a * t = n + 2 * (n * q) := by omega
    have h' : 2 * (s / 2 + a * t) = 2 * (n + 2 * (n * q)) := congrArg (fun z => 2 * z) hc
    calc
      s + 2 * (a * t) = 2 * (s / 2 + a * t) := by omega
      _ = 2 * (n + 2 * (n * q)) := h'
      _ = 2 * n + 4 * (n * q) := by omega

#print axioms layer_congruence_equivalence
