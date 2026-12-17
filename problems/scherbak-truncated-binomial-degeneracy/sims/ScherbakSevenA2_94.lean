import Lean
namespace ScherbakSevenA2_94
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Unreduced exact fractions: no opaque rational division or native_decide.
structure Q where
  num : Int
  den : Int

def q (n : Int) : Q := ⟨n, 1⟩
def add (x y : Q) : Q := ⟨x.num*y.den+y.num*x.den, x.den*y.den⟩
def sub (x y : Q) : Q := ⟨x.num*y.den-y.num*x.den, x.den*y.den⟩
def mul (x y : Q) : Q := ⟨x.num*y.num, x.den*y.den⟩
def div (x y : Q) : Q := ⟨x.num*y.den, x.den*y.num⟩
def frac (n d : Int) : Q := ⟨n,d⟩
def lt (x y : Q) : Bool :=
  decide (0 < x.den) && decide (0 < y.den) &&
  decide (x.num*y.den < y.num*x.den)

def paired (a : Nat) (h : Q) : Q :=
  let b : Int := 7*(a:Int)^2
  let e := frac ((a:Int)^3) (b^2)
  ((List.range (2*a+2)).foldl (fun (u, s) i =>
    let j := i+2
    let ji : Int := j
    let v := mul (mul u (frac ((b+3)*(b-ji)) (b*(b+1)))) (div h (add h (q (ji+1))))
    (v, if j % 2 = 1 then add s (div (mul (sub (q (ji-2)) e) v) (q 2)) else s)) (q 1, q 0)).2

def cost (a : Nat) (t : Q) : Q :=
  let b : Int := 7*(a:Int)^2
  let u := div (mul (q a) (add (mul t (q b)) (q 1))) (add (sub (mul (add (q 1) t) (q b)) (q a)) (q 1))
  add (add (q 1) u) (frac (4*(a:Int)^2*b) (b^2-(a:Int)^2))

def costInf (a : Nat) : Q :=
  let b : Int := 7*(a:Int)^2
  add (q (1+(a:Int))) (frac (4*(a:Int)^2*b) (b^2-(a:Int)^2))

def smallMargins (a : Nat) : Bool :=
  let b : Int := 7*(a:Int)^2
  lt (cost a (frac 1 2)) (paired a (frac b 4)) &&
  lt (cost a (q 1)) (paired a (frac b 2)) &&
  lt (costInf a) (paired a (q b))

theorem smallMargins_all : ((List.range 11).all (fun i => smallMargins (i+5))) = true := by decide
theorem upper_binomial_ratio : lt (frac 55 112) (frac 1 2) = true := by decide
theorem upper_binomial_margin : (2:Nat)^28 > 3^11 := by decide
theorem small_h_margin : lt (frac 30 112) (sub (frac (13*112) 16) (frac 143 4)) = true := by decide
theorem q2_small_h : lt (add (frac 1 28) (frac 3 (7*112))) (q 3) = true := by decide
theorem large_small_scale_A : lt (frac 201 111) (q 2) = true := by decide
theorem large_small_scale_h : lt (frac (1792*200) (1792-200)) (q 226) = true := by decide
theorem large_small_scale_cost : lt (q 3) (frac (2*(1792-2)) 226) = true := by decide
theorem cost_second_margin : lt (frac (4*16^2*(7*16^2)) ((7*16^2)^2-16^2)) (frac 3 5) = true := by decide
theorem pair_scale_margin : lt (frac 1 50) (mul (frac 25 1152) (sub (q 1) (frac 1 3920))) = true := by decide
theorem cost_scale_margin : lt (add (frac 8 (5*200)) (div (add (q 1) (frac 1 200)) (q 111))) (frac 1 50) = true := by decide
theorem tail_jdelta_margin : lt (frac (9*2*101) (4*103^2)) (frac 9 196) = true := by decide
theorem tail_small_h : lt (add (frac 1 9) (frac 1 113)) (frac 1 8) = true := by decide
theorem tail_large_margin : lt (add (frac 1 28) (mul (mul (frac 56 19) (frac 203 303)) (frac 2 7))) (frac 3 5) = true := by decide
theorem sqrt14_margin : lt (frac 49 4) (q 14) = true := by decide

#print axioms smallMargins_all
#print axioms upper_binomial_ratio
#print axioms upper_binomial_margin
#print axioms small_h_margin
#print axioms q2_small_h
#print axioms large_small_scale_A
#print axioms large_small_scale_h
#print axioms large_small_scale_cost
#print axioms cost_second_margin
#print axioms pair_scale_margin
#print axioms cost_scale_margin
#print axioms tail_jdelta_margin
#print axioms tail_small_h
#print axioms tail_large_margin
#print axioms sqrt14_margin
end ScherbakSevenA2_94
