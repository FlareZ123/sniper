import Std
namespace GapPressure33
theorem high_edge_increases (i j k L i' : Nat)
    (hlen : i + j + 1 <= k) (hL : k <= L) (hedge : L <= j + i') : i < i' := by omega
theorem high_edge_jump (i j k L i' : Nat)
    (hlen : i + j + 1 <= k) (hL : k <= L) (hedge : L <= j + i') :
    i + (L + 1 - k) <= i' := by omega
def geom (a b : Nat) : Nat -> Nat
  | 0 => 0
  | m + 1 => a * geom a b m + b^m
theorem geom_identity (a b m : Nat) (hab : a <= b) :
    (b-a) * geom a b m + a^m = b^m := by
  induction m with
  | zero => simp [geom]
  | succ m ih =>
    rw [geom, Nat.pow_succ, Nat.pow_succ]
    have he : b-a+a=b := Nat.sub_add_cancel hab
    calc
      (b-a)*(a*geom a b m+b^m)+a^m*a
          = a*((b-a)*geom a b m+a^m)+(b-a)*b^m := by rw [Nat.mul_add, Nat.mul_add]; ac_rfl
      _ = a*b^m+(b-a)*b^m := by rw [ih]
      _ = b^m*b := by
        rw [<- Nat.add_mul, Nat.add_comm a (b-a), he, Nat.mul_comm]
theorem weighted_box_term (b x D : Nat) (h : x <= D) : b*x <= b*D :=
  Nat.mul_le_mul_left b h
theorem scaled_pair_bound (H M D E : Nat)
    (h : H*D <= D*D + E) (he : E <= M*D) (hd : 0 < D) : H <= D+M := by
  have h1 : H*D <= (D+M)*D := by
    rw [Nat.add_mul]; omega
  exact Nat.le_of_mul_le_mul_right h1 hd
theorem aggregate_budget (n B T S : Nat)
    (h : n*B + B <= S+T) (ht : T <= n*B) : B <= S := by omega
#print axioms high_edge_increases
#print axioms high_edge_jump
#print axioms geom_identity
#print axioms weighted_box_term
#print axioms scaled_pair_bound
#print axioms aggregate_budget
end GapPressure33
