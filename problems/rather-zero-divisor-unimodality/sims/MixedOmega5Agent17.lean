import Std.Tactic

namespace MixedOmega5Agent17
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

def rows (es : List Nat) (vs : List Vertex) : Nat → List Nat → Rows
 | 0, _ => [(0,1)]
 | fuel+1, ls =>
   if ls.isEmpty then [(0,1)] else
   let iso := ls.filter (fun a => degreeIn es vs ls a == 0)
   if !iso.isEmpty then
     (rows es vs fuel (ls.filter (fun a => !iso.contains a))).map
       fun (m,c) => (m ||| rowSet iso,c)
   else
     let v := pick es vs ls
     let absent := rows es vs fuel (ls.filter (· != v))
     let take := rows es vs fuel (ls.filter (fun a => a != v && !adjacent es vs a v))
     collect (absent ++ take.map (fun (m,c) => (m ||| (1 <<< v),c)) ++ take.map (fun (m,c) => (m,-c)))

def counts (r : Rows) : Nat × Nat :=
 (r.foldl (fun s (_,c) => s+c.toNat) 0,
  r.foldl (fun s (_,c) => s+(-c).toNat) 0)

def rowCounts (es : List Nat) : List (Nat × Nat) :=
 let vs := proper es
 let cl := (List.range vs.length).filter fun i => squareZero es vs[i]!
 let fr := (List.range vs.length).filter fun i => !cl.contains i
 counts (rows es vs vs.length fr) :: cl.map (fun i => counts (rows es vs vs.length (fr.filter fun j => !adjacent es vs i j)))

def phiPow (p e : Nat) : Nat := if e == 0 then 1 else (p-1)*p^(e-1)
def wt (es ps v : List Nat) : Nat :=
 ((es.zip (ps.zip v)).map (fun (e,(p,a)) => phiPow p (e-a))).foldl (·*·) 1

def alpha (es ps : List Nat) : Nat :=
 ((proper es).map (fun v => max (wt es ps v) (wt es ps ((es.zip v).map fun (e,a) => e-a)))).foldl (·+·) 0 / 2

def exceptionalTriples : List (List Nat) :=
 [[2,3,5],[2,3,7],[2,3,11],[2,3,13],[2,5,7],[3,5,7]].flatMap fun s =>
   [ [s[0]!,s[1]!,s[2]!], [s[0]!,s[2]!,s[1]!], [s[1]!,s[2]!,s[0]!] ]

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem counts_221 : rowCounts [2,2,1] = [(12,11),(3,2),(1,0),(1,0)] := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem counts_2111 : rowCounts [2,1,1,1] = [(51,50),(1,0)] := by decide

theorem exceptional_shift_mass : exceptionalTriples.all (fun ps =>
 let a:=ps[0]!-1; let b:=ps[1]!-1
 6*(5*a*b+a+b) ≤ alpha [2,2,1] ps) = true := by decide

-- Integer-cleared uniform tail inequalities.
theorem margin_low221 (k : Nat) (hk : 15 ≤ k) :
  21*(330+7*(k+1)) ≤ 600*(k+1) := by omega
-- 11/(2(k+1)) + 7/60 <= 10/21
-- 50/(2(k+1)) + 1/162 <= 10/21
 theorem margin_low2111 (k : Nat) (hk : 53 ≤ k) :
  21*(4050+(k+1)) ≤ 1620*(k+1) := by omega
-- 11/(k+1) + 1/6 <= 3/4, k>=33.
theorem margin_high221 (k : Nat) (hk : 33 ≤ k) :
  4*(66+(k+1)) ≤ 18*(k+1) := by omega
-- 50/(k+1)+1/81 <=3/4, k>=81.
theorem margin_high2111 (k : Nat) (hk : 81 ≤ k) :
  4*(4050+(k+1)) ≤ 243*(k+1) := by omega

theorem amgm_low (k : Nat) (hk : 6 ≤ k) :
  441*(k*k)+420*k+100 < 441*(k*k)+441*k := by omega

theorem amgm_high (k : Nat) (hk : 2 ≤ k) :
 16*(k*k)+24*k+9 < 16*(k*k)+32*k := by omega

#print axioms counts_221
#print axioms counts_2111
#print axioms exceptional_shift_mass
#print axioms margin_low221
#print axioms margin_low2111
#print axioms margin_high221
#print axioms margin_high2111
#print axioms amgm_low
#print axioms amgm_high
end MixedOmega5Agent17
