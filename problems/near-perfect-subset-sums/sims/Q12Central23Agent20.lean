import Std
namespace Q12A20C23

def profile : Array Nat := (List.range 45).toArray.map fun x =>
  if [3,6,12,24].contains x then 0 else
  if [0,21,33,39,42].contains x then 2 else 1

def occupied : Array Nat := (List.range 45).toArray.filter fun x => profile[x]!>0

def nibble (a i : Nat) : Nat := (a >>> (4*i)) &&& 15

def rawDP : Array (Array Nat) := Id.run do
  let mut f := Array.replicate 24 (Array.replicate 45 0)
  f := f.set! 0 ((f[0]!).set! 0 1)
  for x in [:45] do
    for _ in [:profile[x]!] do
      for t in [:23] do
        let k:=23-t
        let row:=(List.range 45).toArray.map fun y => f[k]![y]!+f[k-1]![(y+45-x)%45]!
        f:=f.set! k row
  return f

def incidence : Array (Array Nat) := Id.run do
  let f:=rawDP
  let mut out:=#[]
  for x in occupied do
    let mut e:=f[0]!
    for k in [1:23] do
      e:=(List.range 45).toArray.map fun y => f[k]![y]!-e[(y+45-x)%45]!
    out:=out.push ((List.range 45).toArray.map fun y => e[(y+45-x)%45]!)
  return out

-- Valuation, right-side parity, packed row multiplier, packed coefficient row.
def rows : List (Nat × Nat × Nat × Nat) := [
  (0, 0, 80, 3383636450623103490049132228909098884741306369816),
  (0, 0, 1824, 22702917959177163294489203116425824212066475462920),
  (0, 0, 63344, 4194826240478766821599062232909416032116689014790),
  (0, 0, 745296, 6818074504314564037495753747670190803191852957706),
  (0, 0, 9700016, 17039442306826437724349287582266666095354704887808),
  (0, 0, 154056208, 10994003181365226520670224986658282905236217528320),
  (0, 0, 859050928, 20825437306387941242675199804532941692017631559688),
  (0, 0, 31478271280, 18068064031012066722224826595955257837156684529664),
  (0, 0, 124414457888, 1145509785878830286189453640708393372892780298244),
  (0, 0, 1760808641376, 19351516508363319830436192375298863736141020921868),
  (0, 0, 279736910503616, 21133443764042779917018556012639644188209737367560),
  (0, 0, 532166648785776, 19747164672508539175669491738685100782333118644238),
  (1, 0, 49779194481574672, 1673855285419651481545394324195258455694860353536),
  (1, 0, 506790765952944080, 2112822974957448931916421472138703093046892822532),
  (1, 0, 9095362468307472816, 4390706289991579858067410501208149037831516323840),
  (1, 0, 250997832233588789776, 1658115233598092315263486499677347313520996253700),
  (1, 0, 576148699494954792480, 29058415471072920375530006442634754009560252422),
  (1, 0, 7827574842641052370224, 4477416889260213370631738944832919975322890272768),
  (1, 0, 143347570546736226553664, 10889572822513855084135158021592685804121099337730),
  (1, 0, 14368793932668138618995808, 11551792904909108683125351343737805987240738820),
  (1, 0, 227892080056914372102816016, 1644682751433481715227820890731720520229841797124),
  (3, 1, 82529271423591647768510657, 97054242346510355556756170166099551644830138369),
  (3, 0, 555882625579673313267779423, 91343857779028531118840118341486559765792292864)
]

def checkRows : Bool :=
  let D:=incidence
  rows.all fun (v,b,lam,a) =>
    v<4 && ((List.range 45).foldl (fun s y => s+8*nibble lam y) 0)% (2^(v+1)) == 2^v*b &&
    (List.range 41).all fun j =>
      ((List.range 45).foldl (fun s y => s+nibble lam y*D[j]![y]!) 0)%16 == (2^v*nibble a j)%16

set_option maxHeartbeats 0 in
 theorem rowWitnesses : checkRows = true := by native_decide

def parityRow (a : Nat) : Nat := (List.range 41).foldl (fun s j => s+(((nibble a j)%2) <<< j)) 0

def affineRows : Array Nat := rows.toArray.map fun (_,b,_,a) => parityRow a+(b <<< 41)

def bit (x i : Nat) : Bool := ((x >>> i) &&& 1)==1

def reduce : Array Nat × Array Nat := Id.run do
  let mut a:=affineRows
  let mut piv:=#[]
  for j in [:41] do
    let mut found:=a.size
    for i in [piv.size:a.size] do
      if bit a[i]! j then
        found:=i
        break
    if found<a.size then
      let k:=piv.size
      let row:=a[found]!
      a:=(a.set! found a[k]!).set! k row
      for i in [:a.size] do
        if i != k && bit a[i]! j then a:=a.set! i (a[i]! ^^^ row)
      piv:=piv.push j
  return (a,piv)

def parametrization : Nat × Array Nat := Id.run do
  let (a,piv):=reduce
  let mut base:=0
  let mut vs:=#[]
  for i in [:piv.size] do
    if bit a[i]! 41 then base:=base ||| (1 <<< piv[i]!)
  for j in [:41] do
    if !piv.contains j then
      let mut v:=1 <<< j
      for i in [:piv.size] do
        if bit a[i]! j then v:=v ||| (1 <<< piv[i]!)
      vs:=vs.push v
  return (base,vs)
def expectedBasis : Array Nat := #[266369, 9495586, 16868366, 69341184, 135864424, 302589998, 540210211, 1115374602, 2149712128, 4298269858, 8629324360, 17183174248, 34363045027, 68721704976, 137475261518, 274880172033, 549762828358, 1099549060612]
set_option maxHeartbeats 0 in
 theorem affineParam : parametrization = (1,expectedBasis) ∧ reduce.2.size=23 := by native_decide

def powMod (a e p : Nat) : Nat := (List.range e).foldl (fun s _ => s*a%p) 1

theorem rootOrders : (powMod 3 45 181=1 ∧ powMod 3 15 181≠1 ∧ powMod 3 9 181≠1) ∧
  (powMod 8 45 271=1 ∧ powMod 8 15 271≠1 ∧ powMod 8 9 271≠1) := by decide +kernel
#print axioms rowWitnesses
#print axioms affineParam
#print axioms rootOrders
end Q12A20C23
