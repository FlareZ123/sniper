import Std.Tactic

namespace FivePrimeMixed17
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

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem counts_21111 : rowCounts [2,1,1,1,1] = [(2159,2158),(1,0)] := by decide

-- p<=5: B/D<=4/4575; p>=7: high-half k>=3202.
theorem margin_low : 21*(2158*1830+5762) ≤ 10*5762*1830 := by decide
theorem margin_high_small : 4*(2158*4575+4*2881) ≤ 3*2881*4575 := by decide
theorem margin_high_large : 4*(2158*915+3203) ≤ 3*3203*915 := by decide

#print axioms counts_21111
#print axioms margin_low
#print axioms margin_high_small
#print axioms margin_high_large
end FivePrimeMixed17
