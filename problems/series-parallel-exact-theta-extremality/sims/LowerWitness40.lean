import Std
namespace LowerWitness40
abbrev Poly := List Int

def add : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::add p q

def mul : Poly → Poly → Poly
  | [], _ => []
  | a::p, q => add (q.map (a*·)) (0::mul p q)

def neg (p : Poly) : Poly := p.map (-·)
def shift (p : Poly) : Poly := 0::p

def trim (p : Poly) : Poly := (p.reverse.dropWhile (· == 0)).reverse
abbrev Pair := Poly × Poly
def edge : Pair := ([],[1])
def ser (x y : Pair) : Pair :=
  let (a,b) := x
  let (c,d) := y
  let bd := mul b d
  (trim (add (mul a c) (shift bd)),trim (add (add (mul a d) (mul b c)) (add (shift bd) (neg bd))))
def par (x y : Pair) : Pair := (trim (mul x.1 y.1),trim (mul x.2 y.2))
def diamond := par (ser edge edge) (ser edge edge)
def u := ser edge (ser diamond edge)
def t := par u u
def graph := par edge (ser diamond (ser edge t))
def p : Poly := [1,-9,35,-78,114,-123,108,-81,55,-32,15,-5,1]

theorem polynomial_identity : trim (add graph.1 (shift graph.2)) = 0::p := by decide +kernel

def normalize (p : Poly) : Poly :=
  let g : Nat := p.foldl (fun a b => Nat.gcd a b.natAbs) 0
  if g = 0 then p else p.map (fun x => x / Int.ofNat g)

def scaled : Poly := normalize ((p.zipIdx).map (fun (a,i) => a * 15587^i * 10000^(12-i)))

def pass (p : Poly) : Bool :=
  match p with
  | [] => false
  | [a] => false
  | a::_ => a.natAbs < (p.getLastD 0).natAbs

def reduceSchur (p : Poly) : Poly :=
  let a := p.headD 0
  let b := p.getLastD 0
  normalize ((List.zipWith (fun x y => b*x-a*y) p p.reverse).drop 1)

def seq : Poly → Nat → List Poly
  | p, 0 => [p]
  | p, n+1 => p :: seq (reduceSchur p) n

def failure : Poly := (seq scaled 10).getLastD []

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem all_prior_strict : ((seq scaled 9).all pass) = true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem quadratic_obstruction : failure.length = 3 ∧ (failure.getLastD 0).natAbs < (failure.headD 0).natAbs := by decide +kernel

#print axioms polynomial_identity
#print axioms all_prior_strict
#print axioms quadratic_obstruction
end LowerWitness40
