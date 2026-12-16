import Std.Tactic

namespace MixedOmega6Agent17
abbrev Vertex := List Nat
abbrev Row := Nat × Int
abbrev Rows := List Row

def box : List Nat → List Vertex
 | [] => [[]]
 | e::es => (List.range (e+1)).flatMap fun a => (box es).map (a::·)
def proper (es : List Nat) : List Vertex :=
 (box es).filter fun v => v.any (· != 0) && v != es

def conflict (es v w : Vertex) : Bool :=
 ((es.zip (v.zip w))).all fun (e,(a,b)) => e ≤ a+b

def squareZero (es v : Vertex) : Bool := conflict es v v

def adjacent (es : List Nat) (vs : List Vertex) (a b : Nat) : Bool :=
 a != b && conflict es vs[a]! vs[b]!

def insertRow (a : Row) : Rows → Rows
 | [] => if a.2 == 0 then [] else [a]
 | b::bs => if a.1 == b.1 then
      if a.2+b.2 == 0 then bs else (a.1,a.2+b.2)::bs
    else b::insertRow a bs

def collect (rs : Rows) : Rows := rs.foldl (fun acc a => insertRow a acc) []
def rowSet (ls : List Nat) : Nat := ls.foldl (fun a b => a ||| (1 <<< b)) 0

def degreeIn (es : List Nat) (vs : List Vertex) (ls : List Nat) (a : Nat) : Nat :=
 (ls.filter (adjacent es vs a)).length

def pick (es : List Nat) (vs : List Vertex) (ls : List Nat) : Nat :=
 ls.foldl (fun a b => if degreeIn es vs ls b > degreeIn es vs ls a then b else a) ls.head!

-- Count signed rows before collecting identical masks (upper bounds suffice).
def counts (es : List Nat) (vs : List Vertex) : Nat → List Nat → Nat × Nat
 | 0, _ => (1,0)
 | fuel+1, ls =>
   if ls.isEmpty then (1,0) else
   let iso := ls.filter (fun a => degreeIn es vs ls a == 0)
   if !iso.isEmpty then counts es vs fuel (ls.filter (fun a => !iso.contains a))
   else
     let v := pick es vs ls
     let a := counts es vs fuel (ls.filter (· != v))
     let b := counts es vs fuel (ls.filter (fun a => a != v && !adjacent es vs a v))
     (a.1+b.1+b.2,a.2+b.1+b.2)

def rowCounts (es : List Nat) : List (Nat × Nat) :=
 let vs := proper es
 let cl := (List.range vs.length).filter fun i => squareZero es vs[i]!
 let fr := (List.range vs.length).filter fun i => !cl.contains i
 counts es vs vs.length fr :: cl.map (fun i => counts es vs vs.length (fr.filter fun j => !adjacent es vs i j))

def phiPow (p e : Nat) : Nat := if e == 0 then 1 else (p-1)*p^(e-1)
def wt (es ps v : List Nat) : Nat :=
 ((es.zip (ps.zip v)).map (fun (e,(p,a)) => phiPow p (e-a))).foldl (·*·) 1

def alpha (es ps : List Nat) : Nat :=
 ((proper es).map (fun v => max (wt es ps v) (wt es ps ((es.zip v).map fun (e,a) => e-a)))).foldl (·+·) 0 / 2

def squareAlpha (ps : List Nat) : Nat :=
 let es := [2,2,2]
 1 + (((proper es).filter (· != [1,1,1])).map (fun v => max (wt es ps v) (wt es ps ((es.zip v).map fun (e,a) => e-a)))).foldl (·+·) 0 / 2

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem counts_222 : rowCounts [2,2,2] = [(23,22),(23,22),(4,3),(4,3),(1,0),(4,3),(1,0),(1,0)] := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem counts_3111 : rowCounts [3,1,1,1] = [(127,126),(1,0)] := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem counts_2211 : rowCounts [2,2,1,1] = [(249,248),(7,6),(1,0),(1,0)] := by decide

theorem exceptions222 : ([[2,3,5],[2,3,7]] : List (List Nat)).all (fun ps =>
 let a:=ps[0]!-1; let b:=ps[1]!-1; let c:=ps[2]!-1
 3*(7*(a*b+a*c+b*c)+a+b+c) ≤ squareAlpha ps) = true := by decide

-- Use k+1 >= k to bound all terms at K by constants.
-- 44/200+1/4 <= 10/21; 66/200+1/3 <= 3/4.
theorem margins222 : 21*(44*4+200) ≤ 10*4*200 ∧ 4*(66*3+200) ≤ 3*3*200 := by decide
-- 126/350+1/162 <= 10/21; 126/175+1/81 <= 3/4.
theorem margins3111 : 21*(126*162+350) ≤ 10*350*162 ∧ 4*(126*81+175) ≤ 3*175*81 := by decide
-- 248/850+13/108 <= 10/21; 248/425+13/81 <= 3/4.
theorem margins2211 : 21*(248*108+13*850) ≤ 10*850*108 ∧ 4*(248*81+13*425) ≤ 3*425*81 := by decide

theorem splitMass (Bp Bm D : Nat) (h : Bm≤Bp) (hd : 3*(Bp+Bm)≤D) : 2*(Bp+2*Bm)≤D := by omega

theorem amgm_low (k : Nat) (hk : 6 ≤ k) :
  441*(k*k)+420*k+100 < 441*(k*k)+441*k := by omega

theorem amgm_high (k : Nat) (hk : 2 ≤ k) :
 16*(k*k)+24*k+9 < 16*(k*k)+32*k := by omega

#print axioms counts_222
#print axioms counts_3111
#print axioms counts_2211
#print axioms exceptions222
#print axioms margins222
#print axioms margins3111
#print axioms margins2211
#print axioms splitMass
#print axioms amgm_low
#print axioms amgm_high
end MixedOmega6Agent17
