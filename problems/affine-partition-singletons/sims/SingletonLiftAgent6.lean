import Std

/-! Independent finite premises for the singleton-preserving lifting theorem.
    No native_decide, axioms, or imported mathematics library. -/
namespace SingletonLiftAgent6
set_option maxRecDepth 20000
set_option maxHeartbeats 0
abbrev P := Nat × Nat × Nat
abbrev L := P × P

def add (q a b : Nat) : Nat := if q == 4 then a ^^^ b else (a+b)%q
def neg (q a : Nat) : Nat := if q == 4 then a else (q-a)%q
def mul4 : Nat → Nat → Nat
  | 0, _ => 0
  | _, 0 => 0
  | 1, b => b
  | a, 1 => a
  | 2, 2 => 3
  | 2, 3 => 1
  | 3, 2 => 1
  | 3, 3 => 2
  | _, _ => 0
def mul (q a b : Nat) : Nat := if q == 4 then mul4 a b else a*b%q

def va (q : Nat) (a b : P) : P :=
  (add q a.1 b.1, add q a.2.1 b.2.1, add q a.2.2 b.2.2)
def sm (q c : Nat) (a : P) : P := (mul q c a.1, mul q c a.2.1, mul q c a.2.2)
def dot (q : Nat) (a b : P) : Nat :=
  add q (add q (mul q a.1 b.1) (mul q a.2.1 b.2.1)) (mul q a.2.2 b.2.2)
def ps (q : Nat) : List P :=
  (List.range q).flatMap fun a => (List.range q).flatMap fun b => (List.range q).map fun c => (a,b,c)
def nz (q : Nat) : List P := (ps q).filter (· != (0,0,0))
def lp (q : Nat) (l : L) : List P := (List.range q).map fun t => va q l.1 (sm q t l.2)
def legal (q : Nat) (p : P) : Bool := p.1 < q && p.2.1 < q && p.2.2 < q
def holes (q : Nat) (ls : List L) : List P := (ps q).filter fun p => !(ls.any fun l => (lp q l).contains p)

def fieldChecks (q : Nat) : Bool :=
  let fs := List.range q
  fs.all (fun a => (add q a 0 == a) && (mul q a 1 == a) &&
    (add q a (neg q a) == 0) && (a == 0 || fs.any (fun b => mul q a b == 1)) &&
    fs.all (fun b => add q a b < q && mul q a b < q &&
      add q a b == add q b a && mul q a b == mul q b a &&
      fs.all (fun c => add q (add q a b) c == add q a (add q b c) &&
        mul q (mul q a b) c == mul q a (mul q b c) &&
        mul q a (add q b c) == add q (mul q a b) (mul q a c))))

def baseChecks (q h : Nat) (ls : List L) : Bool :=
  let hs := holes q ls
  ls.all (fun l => legal q l.1 && legal q l.2 && l.2 != (0,0,0) &&
    (lp q l).all (legal q) && (lp q l).eraseDups.length == q) &&
  (ps q).all (fun p => (ls.filter fun l => (lp q l).contains p).length ≤ 1) &&
  hs.length == h && hs.all (fun p => (nz q).all fun v => !( (lp q (p,v)).all hs.contains)) &&
  (nz q).all (fun f => ls.any fun l => dot q f l.2 != 0)

-- Coordinates in the basis (1, alpha, alpha^2), alpha^3 = -1-alpha.
def m (q : Nat) (v : P) : P := (neg q v.2.2, add q v.1 (neg q v.2.2), v.2.1)
def tr (q t : Nat) (v : P) : P := va q v (sm q t (m q v))
def cubicNoRoot (q : Nat) : Bool := (List.range q).all fun x =>
  add q (add q (mul q (mul q x x) x) x) 1 != 0

def sameDir (q : Nat) (u v : P) : Bool :=
  (List.range q).any fun t => t != 0 && sm q t v == u

def coverChecks (q : Nat) (ls : List L) (removed : L) (ns : List (Nat × P)) : Bool :=
  ls.contains removed && ns.map Prod.fst == (List.range q).filter (· != 0) &&
  ns.all (fun (t,f) => legal q f && dot q f (tr q t removed.2) != 0) &&
  (ls.filter (· != removed)).all (fun l => ns.any fun (t,f) =>
    dot q f l.2 == 0 || sameDir q l.2 (tr q t removed.2))

def p (n : Nat) : P := (n/100,(n/10)%10,n%10)
def l (a b : Nat) : L := (p a,p b)
def ls4 : List L := [l 2 121,l 12 123,l 3 100,l 33 112,l 22 120,l 200 13,l 31 122,
  l 21 103,l 30 102,l 20 113,l 23 103,l 13 101,l 32 102,l 301 12]
def ls5 : List L := [l 440 1,l 1 10,l 103 11,l 303 13,l 203 14,l 0 100,l 32 101,
  l 10 103,l 23 103,l 13 110,l 24 111,l 40 112,l 2 120,l 43 122,l 22 123,l 30 124,
  l 3 131,l 34 132,l 42 132,l 14 134,l 44 143,l 12 144]
def ns4 : List (Nat × P) := [(1,p 11),(2,p 113),(3,p 131)]
def ns5 : List (Nat × P) := [(1,p 11),(2,p 101),(3,p 134),(4,p 140)]

theorem field4 : fieldChecks 4 = true := by decide
theorem field5 : fieldChecks 5 = true := by decide
theorem base4 : baseChecks 4 8 ls4 = true := by decide
theorem base5 : baseChecks 5 15 ls5 = true := by decide
theorem cubic4 : cubicNoRoot 4 = true := by decide
theorem cubic5 : cubicNoRoot 5 = true := by decide
theorem cover4 : coverChecks 4 ls4 (l 12 123) ns4 = true := by decide
theorem cover5 : coverChecks 5 ls5 (l 103 11) ns5 = true := by decide
#print axioms field4
#print axioms field5
#print axioms base4
#print axioms base5
#print axioms cubic4
#print axioms cubic5
#print axioms cover4
#print axioms cover5
end SingletonLiftAgent6
