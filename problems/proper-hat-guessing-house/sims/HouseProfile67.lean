import Std

namespace HouseProfile67

def C : Rat := 19397/5000
def L : Rat := C*(C-2)/(C-1)
def U : Rat := L/(L-1)

def f (x : Rat) : Rat := if x <= 1 then C else min C (x/(x-1))

def upper (l1 u1 l2 u2 : Rat) : Rat :=
  let w := (u2-L)/(u2-u1)
  let A := f l1
  let B := f l2
  let a := max 0 (l1-1)
  let d := l2-1-a
  if w*d >= (1-w)*a then
    let y1 := if a = 0 then A else min A (C/a)
    let y2 := min B ((C-a*y1)/d)
    w*y1+(1-w)*y2
  else
    let y2 := min B (C/d)
    let y1 := min A ((C-d*y2)/a)
    w*y1+(1-w)*y2

def check : Nat → Rat → Rat → Rat → Rat → Bool
  | 0, l1, u1, l2, u2 => decide (upper l1 u1 l2 u2 < L)
  | n+1, l1, u1, l2, u2 =>
    if upper l1 u1 l2 u2 < L then true else
      if u1-l1 >= u2-l2 then
        let s := (l1+u1)/2
        check n l1 s l2 u2 && check n s u1 l2 u2
      else
        let s := (l2+u2)/2
        check n l1 u1 l2 s && check n l1 u1 s u2

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem exact_profile_certificate : check 32 0 U L C = true := by decide +kernel

theorem constants : C = 19397/5000 ∧ L = 182273609/71985000 ∧ U = 182273609/110288609 := by decide +kernel

theorem order_constants : (1:Rat) < U ∧ U < L ∧ L < C := by decide +kernel

#print axioms exact_profile_certificate
#print axioms constants
#print axioms order_constants
end HouseProfile67
