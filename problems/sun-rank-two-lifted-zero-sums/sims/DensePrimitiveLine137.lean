import Std
namespace DensePrimitiveLine137

theorem stabilizer_budget (h k m : Nat) (hh : 2 ≤ h) (hk : 2 ≤ k)
    (hm : m + 2 ≤ h + k) : 2*m ≤ h*k := by
  obtain ⟨u, rfl⟩ := Nat.exists_eq_add_of_le hh
  obtain ⟨v, rfl⟩ := Nat.exists_eq_add_of_le hk
  simp only [Nat.add_mul, Nat.mul_add] at *
  omega

theorem reduced_pair_budget (n d m pairs : Nat)
    (hm : m + d + 1 = n) (hp : d + 1 ≤ pairs) :
    n ≤ m + pairs := by omega

theorem primitive_order_budget (n d M ord p : Nat)
    (hM : n ≤ M + 1 + 2*d) (ho : M + 1 ≤ ord)
    (hsmall : p*ord ≤ n) (_hp : 2 ≤ p) (hlarge : p*(n-2*d) > n)
    (hn : 2*d ≤ n) : False := by
  have hh : n - 2*d ≤ ord := by omega
  have hx := Nat.mul_le_mul_left p hh
  omega

theorem uniform_split (n d e : Nat) (hd : d ≤ e) (hn : 4 ≤ n)
    (h : 5*(d+e)+4 ≤ 2*n) :
    e+4*d+2 ≤ n ∧ (d=0 ∨ 3*d+4 ≤ n) ∧ 4*d < n ∧
    2*d+e+3 ≤ n ∧ 2*d+e+1 ≤ n := by omega

theorem uniform_cover (n d e M R delta : Nat)
    (h : e+4*d+2 ≤ n) (hM : n ≤ M+1+2*d)
    (hR : R+e+1=n) (hdelta : delta ≤ 2*d) :
    2*delta < R ∧ n ≤ M+R+1 := by omega

theorem odd_case_one (n a y D : Nat) (hD : D=a+y)
    (h : 3*(D+4) ≤ 2*n) (hy : 3*y+4 ≤ n) :
    a+2*y+4 ≤ n ∧ 3*(n-2*y)>n := by omega

theorem odd_case_two (n a y D : Nat) (hD : D=a+y)
    (h : 3*(D+4) ≤ 2*n) (hy : n<3*y+4) :
    3*a+4 ≤ n ∧ 2*a+y+3 ≤ n ∧ 3*(n-2*a)>n := by omega

theorem odd_path_budget (n a y D p : Int) (hp : 3 ≤ p)
    (hD : D = a+y) (h : 3*p*(D+4) ≤ (2*p-1)*n)
    (hy : n ≤ 3*y+3) :
    0 < (p-1)*(n-1-y)-2*p*a := by
  have hp1 : 0 ≤ p+1 := by omega
  have hx : 0 ≤ (p+1)*(3*y+3-n) := Int.mul_nonneg hp1 (by omega)
  have hh : 0 ≤ (2*p-1)*n - 3*p*(D+4) := by omega
  have heq : 3*((p-1)*(n-1-y)-2*p*a) =
      2*((2*p-1)*n - 3*p*(D+4)) + (p+1)*(3*y+3-n) + 18*p := by
    rw [hD]
    grind
  omega

theorem projection_difference (q x z : Int) (hx : q ∣ x) (hxy : q ∣ x+z) : q ∣ z := by
  have h := Int.dvd_sub hxy hx
  have he : x+z-x=z := by omega
  rw [he] at h
  exact h

theorem final_bound (n D B V : Nat) (hB : B+D+2=2*n) (hV : V+2≤2*n) :
    B+V+D+4≤4*n := by omega

#print axioms stabilizer_budget
#print axioms reduced_pair_budget
#print axioms primitive_order_budget
#print axioms uniform_split
#print axioms uniform_cover
#print axioms odd_case_one
#print axioms odd_case_two
#print axioms odd_path_budget
#print axioms projection_difference
#print axioms final_bound
end DensePrimitiveLine137
