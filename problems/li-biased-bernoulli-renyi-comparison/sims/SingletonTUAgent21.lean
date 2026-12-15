import Std

namespace SingletonTUAgent21

structure Fr where
  num : Nat
  den : Nat
  deriving Repr

def q (n d : Nat) : Fr := ⟨n,d⟩
def one : Fr := q 1 1
def add (a b : Fr) : Fr := q (a.num*b.den+b.num*a.den) (a.den*b.den)
def mul (a b : Fr) : Fr := q (a.num*b.num) (a.den*b.den)
def div (a b : Fr) : Fr := q (a.num*b.den) (a.den*b.num)
def sq (a : Fr) : Fr := mul a a
def cube (a : Fr) : Fr := mul (sq a) a
def lt (a b : Fr) : Bool := decide (a.num*b.den < b.num*a.den)

def c (b : Fr) (odd : Bool) : Fr :=
  div (q 2 1) (if odd then add (q 3 1) (mul (q 2 1) b) else q (3*b.den-b.num) b.den)

def d (b : Fr) (odd : Bool) : Fr :=
  if odd then mul (c b odd) (add (add one b) (mul (q 3 5) (sq b))) else c b odd

def expPartial (x : Fr) : Fr :=
  ((List.range 16).foldl (fun (ts : Fr × Fr) k =>
    let t := div (mul ts.1 x) (q (k+1) 1)
    (t,add ts.2 t)) (one,one)).2

def theta (B : Fr) : Fr :=
  let r := div one (expPartial (div (q 49 10) B))
  mul (q 11 7) (sq (add one (div (mul (q 2 1) r) (q (r.den^3-r.num^3) (r.den^3)))))

def subOne (a : Fr) : Fr := q (a.den-a.num) a.den

def aratio (b : List Fr) : Fr :=
  let B := b.foldl add (q 0 1)
  if B.num == 0 then one else
    div (subOne (b.foldl (fun p t => mul p (subOne t)) one)) B

def upper (box : List (Fr × Fr)) (parities : List Bool) : Fr :=
  let data := (parities.zip box)
  let lo := data.map (fun x => x.2.1)
  let hi := data.map (fun x => x.2.2)
  let eta := data.foldl (fun z x => mul z (c (if x.1 then x.2.1 else x.2.2) x.1)) one
  let gamma := data.foldl (fun z x => mul z (d x.2.2 x.1)) one
  let survival := lo.foldl (fun p t => mul p (subOne t)) one
  add (mul survival eta) (mul (mul gamma (aratio lo)) (theta (hi.foldl add (q 0 1))))

/-- Exact reciprocal counts n=2,4,6,8,10 and the tail n>=12. -/
def evenChoices : List (Fr × Fr) :=
  [(q 1 3,q 1 3),(q 1 5,q 1 5),(q 1 7,q 1 7),
   (q 1 9,q 1 9),(q 1 11,q 1 11),(q 0 1,q 1 13)]

/-- Exact reciprocal counts n=1,3,5,7,9 and the tail n>=11. -/
def oddChoices : List (Fr × Fr) :=
  [(q 1 2,q 1 2),(q 1 4,q 1 4),(q 1 6,q 1 6),
   (q 1 8,q 1 8),(q 1 10,q 1 10),(q 0 1,q 1 12)]

def choices (odd : Bool) : List (Fr × Fr) := if odd then oddChoices else evenChoices

def cartesian : List (List (Fr × Fr)) → List (List (Fr × Fr))
  | [] => [[]]
  | xs :: xss => xs.flatMap (fun x => (cartesian xss).map (fun ys => x :: ys))

def parityTriples : List (List Bool) :=
  [[false,false,false],[true,false,false],[false,true,false],[false,false,true],
   [true,true,false],[true,false,true],[false,true,true],[true,true,true]]

/-- All 8 parity patterns and all 6^3 exact/tail boxes. -/
def certificate : Bool :=
  parityTriples.all (fun ps =>
    (cartesian (ps.map choices)).all (fun box => lt (upper box ps) (q 2 3)))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Every admissible three-coordinate block has F0 < 2/3. -/
theorem all_discrete_boxes : certificate = true := by decide

def powFr (a : Fr) : Nat → Fr
  | 0 => one
  | n+1 => mul a (powFr a n)

/-- Two threefold classes absorb a singleton with n>=2. -/
theorem six_triple_blocks_absorb_singleton :
    lt (mul (q 7 4) (powFr (q 903 1000) 6)) one = true := by
  decide

/-- One threefold class absorbs a singleton whose binomial count is one. -/
theorem three_triple_blocks_absorb_binary_singleton :
    lt (mul (q 5 4) (powFr (q 903 1000) 3)) one = true := by
  decide

#print axioms all_discrete_boxes
#print axioms two_triple_blocks_absorb_singleton
#print axioms one_triple_block_absorbs_binary_singleton

end SingletonTUAgent21
