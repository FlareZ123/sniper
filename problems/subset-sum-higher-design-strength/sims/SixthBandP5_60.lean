import Std.Tactic

theorem onlySizes : (List.range 5).filter (fun j => (31+j)%3 == 2) = [1,4] := by decide
theorem scalar32 (m : Int) (hm : m ≥ 75) : m-40 > 2 := by omega
theorem scalar35 (m : Int) (hm : m ≥ 75) : 14*(m-8)-36 > m-8 := by omega
theorem dominance (m : Int) (hm : m ≥ 75) :
  (m-3)*(m-4)*(m-5)*(m-6)*(m-7) > 2800*m*m*m := by
  have h : 0 ≤ m-75 := by omega
  have h2 := Int.mul_nonneg h h
  have h3 := Int.mul_nonneg h2 h
  have h4 := Int.mul_nonneg h3 h
  have h5 := Int.mul_nonneg h4 h
  grind
theorem smallOrders : ((List.range 6).flatMap (fun a => (List.range 6).map (fun b => 5^(a+1)*3^(b+1)))).filter
  (fun n => n ≥ 67 && n < 375) = [135,75,225] := by decide

#print axioms onlySizes
#print axioms scalar32
#print axioms scalar35
#print axioms dominance
#print axioms smallOrders
