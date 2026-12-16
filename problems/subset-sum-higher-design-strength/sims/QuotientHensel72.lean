import Std
namespace QuotientHensel72

theorem quotient_relation (c a p d z : Int) (h : a*(p-1)=c*z*(d^2*z-1)) :
    c*z-a+a*p=c*d^2*z^2 := by grind

theorem normalized_discriminant_mod_d_squared (c a p d z t : Int)
    (h : a*(p-1)=c*z*(d^2*z-1)) :
    4*(c*z-a)*(d*t-2)*((p+1)*d*t-2)+16*a*p-8*d*a*p*(p+2)*t =
      d^2*(4*c*z^2*(d*t-2)*((p+1)*d*t-2)-4*a*p*(p+1)*t^2) := by grind

theorem hensel_lift_identity (P S T K Q r L : Int)
    (hQ : P-S^2=K*Q) (hL : Q-2*S*r=T*L) :
    P-(S+K*r)^2=K*T*L-K^2*r^2 := by grind

theorem seed_inverse_identity (z d a c p : Int)
    (h : a*(p-1)=c*z*(d^2*z-1)) :
    c*z*(1-d^2*z)=a*(1-p) := by grind

def mod9Discr (b r p : Nat) : Nat :=
    (p^(2*r)+9-(16*b*p)%9+24*b*(p+2)*p^r)%9

def excludes9 (b r : Nat) : Bool :=
    ([1,2,4,5,7,8] : List Nat).all fun p =>
      !([0,1,4,7] : List Nat).contains (mod9Discr b r p)

theorem mod9_square_residues : ((List.range 9).map (fun x => x*x%9)).eraseDups = [0,1,4,7] := by decide
theorem mod9_unit_period : ([1,2,4,5,7,8] : List Nat).all (fun p => p^6%9 == 1) = true := by decide
theorem mod9_table : ((List.range 9).map fun b => (List.range 6).filter (excludes9 b)) =
    [[],[2,5],[5],[],[],[2,5],[],[2,5],[2]] := by decide

#print axioms quotient_relation
#print axioms normalized_discriminant_mod_d_squared
#print axioms hensel_lift_identity
#print axioms seed_inverse_identity
#print axioms mod9_square_residues
#print axioms mod9_unit_period
#print axioms mod9_table
end QuotientHensel72
