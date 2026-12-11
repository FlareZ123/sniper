import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000
open Lean.Grind

namespace RankThree12
def posMask : Nat := 447522059805035060345557380849557020205880793868776044298949809623666331344366234962301361033425841690701126704442812974679809112632948683553978423778437245276451546848639200692739347289239080277527401153128118366041476334621682945970954573661258517632222799989481914708799493069675287072565500653216015365212986193738983147525423759351323355142981935170108334846457971770529536385141366527319855936107738242484154090854214742916235930853038585802459267031682294590400995962307726746032744754123458818234984454651904
def negMask : Nat := 468140961485639252016312529003505914378684179608704924258004290299274754927332997526463078556602777717703791472373771517382026760478941105806953557529467550709418340149607890407307250363617830521226020299185022355246595302967329679849092926653632053119526705164964601121075696657384349546504396426175509390513288042836191839661494920013702329991101563363858718048904542255965487407801713558453776203916372473771940005081863431059017353627728170989175867425394983318483818392131074000259725871519330830445229599883264
def chi (a b c : Fin 12) : Int :=
  let i := a.val*144+b.val*12+c.val
  if posMask.testBit i then 1 else if negMask.testBit i then -1 else 0
def pointsPacked : Nat := 142949001089709959992475186630720
def mulPacked : Nat := 2821848294356612419217921029917578219971947684264937521152
def point (i : Fin 12) : Nat × Nat × Nat :=
  let n := i.val*9
  ((pointsPacked >>> n) &&& 7, (pointsPacked >>> (n+3)) &&& 7, (pointsPacked >>> (n+6)) &&& 7)
def mul (a b : Nat) : Nat := (mulPacked >>> (3*(8*a+b))) &&& 7
def add (a b : Nat) : Nat := Nat.xor a b
def det (a b c : Nat × Nat × Nat) : Nat :=
  add (add (mul a.1 (add (mul b.2.1 c.2.2) (mul b.2.2 c.2.1)))
    (mul a.2.1 (add (mul b.1 c.2.2) (mul b.2.2 c.1))))
    (mul a.2.2 (add (mul b.1 c.2.1) (mul b.2.1 c.1)))
def supportCheck (a b c : Fin 12) : Bool :=
  (chi a b c == 0) == (det (point a) (point b) (point c) == 0)
def gp (a b c d e : Fin 12) : Bool :=
  let p := chi a b c * chi a d e
  let q := -(chi a b d * chi a c e)
  let r := chi a b e * chi a c d
  (p == 0 && q == 0 && r == 0) ||
  ((p == 1 || q == 1 || r == 1) && (p == -1 || q == -1 || r == -1))
theorem support : ∀ a b c : Fin 12, supportCheck a b c = true := by decide
#print axioms support
variable {F : Type} [Field F]
theorem obstruction (g j : F) (hg : g ≠ 0) (hj : j ≠ 0) (hg1 : g ≠ 1)
  (h1 : j*(1-g+g*g)-(1-g*g)=0)
  (h2 : j*(g*g-2*g)-(j-1-g)*(1-g)=0) : (1:F)+1=0 := by
  have h : ((1:F)+1)*j*g*(g-1)=0 := by grind
  by_cases hn : (1:F)+1=0
  · exact hn
  · grind
#print axioms obstruction
end RankThree12
