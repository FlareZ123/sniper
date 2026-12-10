import Std
namespace RegularGate109
theorem interface_bound (xx xy xz zx zcap : Nat)
    (h : xx+xy+xz = xx+zx) (hz : zx <= zcap) : xy <= zcap := by omega
theorem null_interface (xx xy xz zx : Nat)
    (h : xx+xy+xz = xx+zx) (hz : zx = 0) : xy = 0 := by omega
theorem cycle_totals (u v z m : Nat) (hu : m <= u) (hv : m <= v) (hz : m <= z) :
    m+(u-m)=u ∧ m+(v-m)=v ∧ m+(z-m)=z := by omega
theorem residual_partition (u v z m : Nat) (hu : m <= u) (hv : m <= v) (hz : m <= z) :
    (u-m)+(v-m)+(z-m)+m+m+m=u+v+z := by omega
theorem late_time_bound (n t : Nat) (h : n < t) : 2^n < 2^t := by
  exact Nat.pow_lt_pow_right (by decide : 1 < 2) h
theorem lower_excludes_late (q cap flow : Nat) (h1 : cap < q)
    (h2 : q <= flow) (h3 : flow <= cap) : False := by omega
theorem three_quarters (a b c d : Nat) (ha : 4*a <= d) (hb : 4*b <= d)
    (hc : 4*c <= d) : 4*(a+b+c) <= 3*d := by omega
#print axioms interface_bound
#print axioms null_interface
#print axioms cycle_totals
#print axioms residual_partition
#print axioms late_time_bound
#print axioms lower_excludes_late
#print axioms three_quarters
end RegularGate109
