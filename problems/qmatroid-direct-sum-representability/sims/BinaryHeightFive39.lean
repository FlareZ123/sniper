import Std

namespace BinaryHeightFive39

def pdeg (a : Nat) : Nat := a.log2

def premFuel : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b => if a == 0 || b == 0 || pdeg a < pdeg b then a
      else premFuel k (a ^^^ (b <<< (pdeg a - pdeg b))) b

def prem (a b : Nat) : Nat := premFuel (pdeg a + 1) a b

def pgcdFuel : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b => if b == 0 then a else pgcdFuel k b (prem a b)

def pgcd (a b : Nat) : Nat := pgcdFuel (pdeg a + pdeg b + 3) a b

def pmulFuel : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | k+1, a, b => (if b % 2 == 1 then a else 0) ^^^ pmulFuel k (a <<< 1) (b >>> 1)

def pmul (a b : Nat) : Nat := pmulFuel (pdeg b+1) a b

def span : List Nat → List Nat
  | [] => [0]
  | b::bs => let v := span bs; v ++ v.map (· ^^^ b)

def goodPair (n a b : Nat) : Bool :=
  a == 0 || b == 0 || a == b || n + pdeg (pgcd a b) <= max (pdeg a) (pdeg b)

def good (n : Nat) (bs : List Nat) : Bool :=
  let v := span bs
  v.all (fun a => v.all (goodPair n a))


def small : List (Nat × List Nat) := [(6,[18,109,163,294,513]),(7,[1,128,266,580,1100]),(8,[1,256,522,1196,2238]),(9,[1,512,1030,2122,4216]),(10,[1,1024,2058,4134,8776]),(11,[1,2048,4102,8258,16394]),(5,[1,32,74,406,642]),(6,[1,78,280,668,1054,2186]),(8,[10,433,710,1220,2130,4100]),(9,[1,522,1174,2434,4276,8654]),(10,[1,1024,2062,4388,8694,16922]),(11,[1,2048,4106,9734,18324,33690]),(12,[1,4096,8206,17434,34072,67806])]

def corrs : List Nat := [2218,98,2058,890,24762,80906,138842,122626,620202,1544026,3081114,4217746,2777626,9415002,4759106,3303618,3403698,110540322,2042034,8915010,12229042,10183706,4191098,15253114,10266714,9725114,356482,4549618,6589490,16715066,13416634,5637322,14949338,7326394,16243946,10496618,9942794,40223986,13932378,2439290,12018746,3878530,9170858,63786,11711410,4664018,4432994,2557442,3283058,6865962,14027562,14368178,11046082,39914490,11884618,2311818,13434570,9991346,11994666,2463962,6652650,15243962,11644330,4418954,9239034,261090,2172338,8719002,6538354,5715290,9283362,1355570,9960890,11639906,6432186,1790138,11999874,15388754,15505146,1354146,1121106,10007418,14256354,6655674,15308946,5107338,3515746,7008618,428842,4795226,2770090,148956682,16455074,122118018,8534874,4073002,136934522,7155074,10024754,7894834,5832290,14504010,1947010,14364066,8798890,1147898,13106906,2551738,5666866,15378074,9874330,5743250,11326786,1231106,12049858,10280530,81935690,527530]

def graph5 (f : Nat) : List Nat := [1,f,(f <<< 1) ^^^ 52,(f <<< 2) ^^^ 22,(f <<< 3) ^^^ 56]

def correction (p : Nat) : Nat := (if p.testBit 1 then 52 else 0) ^^^ (if p.testBit 2 then 22 else 0) ^^^ (if p.testBit 3 then 56 else 0)
def value (f p c : Nat) : Nat := pmul f p ^^^ correction p ^^^ c
def determinant (p q c d : Nat) : Nat := pmul p (correction q ^^^ d) ^^^ pmul q (correction p ^^^ c)
def conditions (f m : Nat) : Bool :=
  (List.range 16).all fun p => (List.range p).all fun q =>
    if q == 0 then true else
      (List.range 2).all fun c => (List.range 2).all fun d =>
        let w := determinant p q c d
        w != 0 && prem m w == 0 && pdeg (pgcd (value f p c) (value f q d)) <= max (pdeg p) (pdeg q)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem small_witnesses : small.all (fun (n,bs) => good n bs && (span bs).eraseDups.length == 2^bs.length) = true := by native_decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_interval : corrs.length = 118 ∧ (corrs.zipIdx 12).all (fun (r,n) => r < 2^n && good n (graph5 (2^n ^^^ r))) = true := by native_decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem crt_conditions : conditions 95378 2319415297570148603735902969678023771520 = true ∧ pdeg 2319415297570148603735902969678023771520 = 130 := by native_decide

def fieldMod : Nat := 8219
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem irreducibility_check : (List.range 126).all (fun i => prem fieldMod (i+2) != 0) = true ∧ pdeg fieldMod = 13 := by decide

def fieldProducts : List Nat := ((span [1,884,5447,3754,4291]).filter (· != 0)).flatMap fun b => (List.range 31).map fun a => prem (pmul (a+1) b) fieldMod

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem field_products : fieldProducts.length = 961 ∧ fieldProducts.eraseDups.length = 961 ∧ !fieldProducts.contains 0 = true := by native_decide

#print axioms small_witnesses
#print axioms finite_interval
#print axioms crt_conditions
#print axioms irreducibility_check
#print axioms field_products
end BinaryHeightFive39
