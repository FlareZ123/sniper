import Std

/-! Independent integer-polynomial checker for the finite BV10 Cartan identities.
No native_decide, external axioms, or floating point. The analytic proof connects
these identities to real coefficients. -/
namespace BV10Cartan

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

abbrev Exp := Nat × Nat × Nat × Nat
abbrev Poly := List (Exp × Int)
def zexp : Exp := (0,0,0,0)
def eadd (a b : Exp) : Exp := (a.1+b.1,a.2.1+b.2.1,a.2.2.1+b.2.2.1,a.2.2.2+b.2.2.2)
def esub (a b : Exp) : Exp := (a.1-b.1,a.2.1-b.2.1,a.2.2.1-b.2.2.1,a.2.2.2-b.2.2.2)
def emin (a b : Exp) : Exp := (min a.1 b.1,min a.2.1 b.2.1,min a.2.2.1 b.2.2.1,min a.2.2.2 b.2.2.2)
def eindex (a : Exp) (i : Nat) : Nat := if i=0 then a.1 else if i=1 then a.2.1 else if i=2 then a.2.2.1 else a.2.2.2
def ekey (a : Exp) : Nat := ((a.1*256+a.2.1)*256+a.2.2.1)*256+a.2.2.2

def one : Poly := [(zexp,1)]
def varPoly (i : Nat) : Poly := [((if i=0 then 1 else 0,if i=1 then 1 else 0,if i=2 then 1 else 0,if i=3 then 1 else 0),1)]
def insertTerm (m : Exp) (c : Int) : Poly → Poly
| [] => if c=0 then [] else [(m,c)]
| (n,d)::ps =>
  if c=0 then (n,d)::ps else
  if m=n then if c+d=0 then ps else (n,c+d)::ps else
  if ekey m < ekey n then (m,c)::(n,d)::ps else (n,d)::insertTerm m c ps

def pAdd (a b : Poly) : Poly := b.foldl (fun p t => insertTerm t.1 t.2 p) a
def pNeg (a : Poly) : Poly := a.map fun (m,c) => (m,-c)
def pSub (a b : Poly) : Poly := pAdd a (pNeg b)
def pScale (a : Poly) (k : Int) : Poly := if k=0 then [] else a.map fun (m,c) => (m,k*c)
def pMul (a b : Poly) : Poly := a.foldl (fun acc (m,c) => b.foldl (fun acc (n,d) => insertTerm (eadd m n) (c*d) acc) acc) []
def pSum (ps : List Poly) : Poly := ps.foldl pAdd []

def pairs : List (List Nat) := (List.range 9).flatMap fun i => (List.range 9).filterMap fun j => if i<j then some [i,j] else none
def triples : List (List Nat) := pairs.flatMap fun p => (List.range 9).filterMap fun k => if p[1]!<k then some (p++[k]) else none
def quads : List (List Nat) := triples.flatMap fun p => (List.range 9).filterMap fun k => if p[2]!<k then some (p++[k]) else none
def classes : List (List (List Nat)) := [
 [[0,1,2],[3,4,5],[6,7,8]], [[0,3,6],[1,4,7],[2,5,8]],
 [[0,4,8],[1,5,6],[2,3,7]], [[0,5,7],[1,3,8],[2,4,6]]]
def invCount : List Nat → Nat
| [] => 0
| x::xs => (xs.filter fun y => y<x).length + invCount xs
def sgn (l : List Nat) : Int := if l.eraseDups.length != l.length then 0 else if invCount l % 2 = 0 then 1 else -1
def insNat (x : Nat) : List Nat → List Nat
| [] => [x]
| y::ys => if x≤y then x::y::ys else y::insNat x ys
def sorted (l : List Nat) : List Nat := l.foldr insNat []
def third (i j : Nat) : Nat := ((6-(i/3+j/3))%3)*3+(6-(i%3+j%3))%3
def dir (i j : Nat) : Nat :=
 if i/3=j/3 then 0 else if i%3=j%3 then 1 else
 if (i/3+3-j/3)%3=(i%3+3-j%3)%3 then 2 else 3
def beta (ps : List Poly) (l : List Nat) : Poly :=
 let i:=l[0]!; let j:=l[1]!; let k:=l[2]!
 if i=j || k != third i j then [] else pScale (ps[dir i j]?.getD []) (sgn l)

def bterm (ps : List Poly) (p q : List Nat) : Poly :=
 let i:=p[0]!; let j:=p[1]!; let m:=third i j
 pMul (beta ps (p++[m])) (beta ps (q++[m]))
def sigVal (pars : List Poly) (q : List Nat) : Poly :=
 let i:=q[0]!; let j:=q[1]!; let k:=q[2]!; let l:=q[3]!
 pSum [bterm pars [i,j] [k,l], bterm pars [i,k] [l,j], bterm pars [i,l] [j,k]]
def sigma (pars : List Poly) (q : List Nat) : Poly := pScale (sigVal pars (sorted q)) (sgn q)
def cterm (pars : List Poly) (p q : List Nat) : Poly :=
 pSum (pairs.map fun r => pMul (sigma pars (p++r)) (sigma pars (q++r)))

def pars (k : Nat) : List Poly := (List.range 4).map fun i => if i<k then varPoly i else []
def diff (f : List Nat → List Nat → Poly) : Poly := pSub (pSub (pScale (f [0,1] [5,8]) 2) (f [0,5] [8,1])) (f [0,8] [1,5])

theorem sigma_nonzero_four : sigma (pars 4) [0,1,5,8] = pMul (varPoly 0) (varPoly 1) := by decide
theorem sigma_nonzero_three : sigma (pars 3) [0,1,5,8] = pMul (varPoly 0) (varPoly 1) := by decide
theorem sigma_nonzero_two : sigma (pars 2) [0,1,5,8] = pMul (varPoly 0) (varPoly 1) := by decide
theorem bianchi_b_four : diff (bterm (pars 4)) = pScale (pMul (varPoly 0) (varPoly 1)) 2 := by decide
theorem bianchi_c_four : diff (cterm (pars 4)) = [] := by decide
theorem bianchi_b_three : diff (bterm (pars 3)) = pScale (pMul (varPoly 0) (varPoly 1)) 2 := by decide
theorem bianchi_c_three : diff (cterm (pars 3)) = [] := by decide
theorem bianchi_b_two : diff (bterm (pars 2)) = pScale (pMul (varPoly 0) (varPoly 1)) 2 := by decide
theorem bianchi_c_two : diff (cterm (pars 2)) = [] := by decide


abbrev Row := List (Nat × Poly)
def rGet (r : Row) (i : Nat) : Poly := ((r.find? fun t => t.1 == i).map Prod.snd).getD []
def rIns (i : Nat) (p : Poly) : Row → Row
| [] => if p.isEmpty then [] else [(i,p)]
| (j,q)::rs =>
  if p.isEmpty then (j,q)::rs else
  if i=j then let s:=pAdd p q; if s.isEmpty then rs else (i,s)::rs else
  if i<j then (i,p)::(j,q)::rs else (j,q)::rIns i p rs
def rAdd (r s : Row) : Row := s.foldl (fun acc (i,p) => rIns i p acc) r
def rScale (r : Row) (p : Poly) : Row := (r.map fun (i,q) => (i,pMul p q)).filter fun (_,q) => !q.isEmpty
def rSub (r s : Row) : Row := rAdd r (rScale s [(zexp,-1)])
def rErase (r : Row) (i : Nat) : Row := r.filter fun t => t.1 != i

def choose2 (n : Nat) : Nat := n*(n-1)/2
def choose3 (n : Nat) : Nat := n*(n-1)*(n-2)/6
def choose4 (n : Nat) : Nat := n*(n-1)*(n-2)*(n-3)/24
def qIndex (q : List Nat) : Nat := 125-(choose4 (8-q[0]!)+choose3 (8-q[1]!)+choose2 (8-q[2]!)+(8-q[3]!))
def through (i d : Nat) : List Nat :=
 let dx := if d=0 then 0 else 1
 let dy := if d=1 then 0 else if d=3 then 2 else 1
 sorted [((i/3+dx)%3)*3+(i%3+dy)%3,((i/3+2*dx)%3)*3+(i%3+2*dy)%3]
def dRow (ps : List Poly) (i j k : Nat) : Row :=
 (List.range 4).foldl (fun r d =>
  let p:=through i d
  let q := [j,k]++p
  let b := pScale (beta ps (i::p)) (sgn q)
  if b.isEmpty then r else
  rIns (qIndex (sorted q)) b r) []
def allowedQ (q : List Nat) : Bool := ((classes.take 2).flatten).all fun l => l.any q.contains && !(l.all q.contains)
def allowedIds : List Nat := (List.range quads.length).filter fun i => allowedQ quads[i]!
def constraints (ps : List Poly) (restrict : Bool := false) : List Row :=
 let rs := (pairs.flatMap fun p => let i:=p[0]!; let j:=p[1]!; [dRow ps i i j,dRow ps j i j]) ++
   (triples.flatMap fun t => let i:=t[0]!;let j:=t[1]!;let k:=t[2]!;let r:=dRow ps i j k;[rAdd r (dRow ps j i k),rSub r (dRow ps k i j)])
 let rs := if restrict then rs.map fun r => r.filter fun t => allowedIds.contains t.1 else rs
 rs.filter fun r => !r.isEmpty

def primitive (r : Row) : Row :=
 let terms := (r.map Prod.snd).flatten
 match terms with
 | [] => []
 | (m,c)::ts =>
   let ex := ts.foldl (fun m (n,_) => emin m n) m
   let g := ts.foldl (fun g (_,d) => Nat.gcd g d.natAbs) c.natAbs
   r.map fun (i,p) => (i,p.map fun (m,c) => (esub m ex,c / Int.ofNat g))

def step (rows : List Row) (op : Nat × Nat) (k : Nat) : Option (List Row) :=
 match rows[op.1]? with
 | none => none
 | some r =>
   let p := rGet r op.2
   match p with
   | [(m,c)] =>
     if c=0 || (List.range 4).any (fun j => j≥k && eindex m j != 0) then none else
     let pivot := rErase r op.2
     let rs := (rows.eraseIdx op.1).map fun s =>
       let t := rGet s op.2
       if t.isEmpty then s else
         primitive (rSub (rScale (rErase s op.2) p) (rScale pivot t))
     some (rs.filter fun s => !s.isEmpty)
   | _ => none

def replay (rows : List Row) (ops : List (Nat × Nat)) (k : Nat) : Option (List Row) :=
 ops.foldl (fun acc op => acc.bind fun rs => step rs op k) (some rows)

def signedTwo (s : Int) : List Poly := [one,[(zexp,s)],[],[]]
def sel4 : List (Nat × Nat) := [(4, 0), (5, 36), (6, 1), (8, 2), (10, 3), (12, 4), (14, 5), (19, 71), (31, 91), (43, 73), (44, 77), (48, 80), (53, 81), (54, 84), (0, 14), (1, 13), (2, 29), (3, 27), (16, 63), (17, 62), (42, 74), (45, 75), (46, 79), (50, 100), (52, 82), (58, 105), (64, 88), (56, 104), (60, 108), (62, 87), (15, 55), (27, 90), (37, 110), (51, 120), (57, 124), (61, 125), (86, 42), (88, 38), (82, 45), (90, 46), (94, 49), (99, 9), (100, 17), (101, 25), (104, 20), (105, 6), (106, 35), (107, 22), (108, 30), (116, 34), (117, 26), (120, 19), (121, 7), (141, 21), (174, 69), (180, 11), (188, 33), (190, 68), (24, 50), (36, 98), (67, 52), (69, 111), (84, 53), (224, 85), (222, 107), (129, 61), (179, 115), (85, 18), (96, 99), (207, 114), (204, 78), (7, 24), (9, 15), (13, 10), (11, 32), (147, 117), (91, 103), (235, 97), (18, 92), (49, 41), (30, 39), (160, 70), (130, 83), (102, 58), (181, 28), (133, 56), (163, 123), (22, 96), (65, 48), (34, 40), (63, 101), (78, 37), (194, 66), (76, 72), (226, 102), (169, 119), (142, 43), (184, 109), (26, 51), (66, 112), (206, 86), (134, 113), (28, 44), (68, 54), (131, 94), (80, 106), (135, 31), (161, 57), (126, 16), (209, 23), (33, 65), (35, 60), (151, 64), (87, 122), (166, 93), (167, 12), (75, 76), (79, 116), (171, 59), (23, 8), (25, 67), (110, 121), (74, 89), (114, 47), (20, 95)]
def sel3 : List (Nat × Nat) := [(86, 42), (132, 76), (4, 0), (5, 36), (6, 1), (10, 3), (14, 5), (20, 81), (21, 71), (22, 2), (24, 84), (26, 4), (30, 97), (31, 91), (34, 96), (40, 100), (43, 73), (44, 40), (8, 48), (52, 82), (61, 125), (74, 74), (85, 79), (88, 92), (93, 105), (106, 60), (110, 62), (48, 43), (56, 51), (64, 88), (76, 46), (77, 7), (80, 49), (81, 20), (87, 26), (96, 45), (97, 33), (98, 28), (99, 9), (124, 17), (125, 30), (0, 8), (1, 13), (2, 29), (3, 32), (16, 63), (17, 59), (18, 75), (45, 39), (47, 120), (78, 47), (127, 31), (130, 101), (152, 27), (135, 104), (38, 109), (42, 93), (32, 103), (53, 37), (55, 124), (90, 41), (128, 77), (122, 16), (166, 10), (46, 98), (58, 86), (60, 108), (136, 89), (151, 64), (165, 58), (11, 55), (25, 90), (39, 110), (103, 115), (133, 102), (154, 121), (176, 119), (137, 69), (19, 67), (23, 14), (121, 52), (126, 25), (120, 19), (104, 83), (28, 44), (50, 113), (79, 6), (82, 78), (100, 57), (164, 56), (36, 50), (54, 111), (138, 80), (94, 54), (91, 21), (108, 61), (95, 34), (129, 68), (72, 94), (7, 24), (9, 15), (169, 66), (146, 18), (162, 38), (12, 87), (62, 112), (75, 11), (89, 22), (84, 53), (33, 23), (35, 65), (109, 12), (112, 114), (116, 122), (92, 35), (114, 72), (131, 70), (134, 118), (173, 99), (107, 123), (139, 106), (172, 85)]
def res3 : List Nat := [105, 83, 101, 143, 118, 212, 117, 113, 123]
def sel2neg : List (Nat × Nat) := [(20, 41), (24, 39), (34, 81), (35, 80), (46, 74), (52, 101), (53, 100), (56, 96), (57, 105), (3, 75), (2, 47), (5, 79), (4, 51), (7, 92), (6, 48), (9, 98), (8, 54), (12, 59), (14, 60), (16, 16), (17, 29), (42, 77), (18, 62), (21, 50), (22, 65), (25, 52), (26, 14), (27, 31), (45, 88), (28, 93), (30, 104), (32, 15), (36, 24), (38, 27), (47, 87), (48, 10), (40, 76), (41, 85), (64, 94), (65, 107), (0, 28), (1, 17), (10, 46), (11, 45)]
def sel2pos : List (Nat × Nat) := [(20, 41), (24, 39), (34, 81), (35, 80), (46, 74), (52, 101), (53, 100), (56, 96), (57, 105), (3, 75), (2, 47), (5, 79), (4, 51), (7, 92), (6, 48), (9, 98), (8, 54), (12, 59), (14, 60), (16, 16), (17, 29), (42, 77), (18, 62), (21, 50), (22, 65), (25, 52), (26, 14), (27, 31), (45, 88), (28, 93), (30, 104), (32, 15), (36, 24), (38, 27), (47, 87), (48, 10), (40, 76), (41, 85), (64, 94), (65, 107), (0, 28), (1, 17), (10, 46), (11, 45)]

def selectRows (ps : List Poly) (restrict : Bool) (ids : List Nat) : List Row :=
 let rs:=constraints ps restrict
 ids.map (fun i => rs[i]?.getD [])
def replaySelected (ps : List Poly) (restrict : Bool) (sel : List (Nat × Nat)) (extra : List Nat) (k : Nat) : Option (List Row) :=
 replay (selectRows ps restrict (sel.map Prod.fst ++ extra)) (sel.map fun t => (0,t.2)) k

def checkRankFour : Bool := sel4.length == 125 && (sel4.map Prod.snd).eraseDups.length == 125 && replaySelected (pars 4) false sel4 [] 4 == some []

def checkRankThree : Bool :=
 let free := (List.range 126).filter fun i => !(sel3.map Prod.snd).contains i
 let ds := [[0,1],[0,2],[1,2]].map fun ij => pSub (pMul (varPoly ij[0]!) (varPoly ij[0]!)) (pMul (varPoly ij[1]!) (varPoly ij[1]!))
 match replaySelected (pars 3) false sel3 res3 3 with
 | none => false
 | some rs => sel3.length==122 && (sel3.map Prod.snd).eraseDups.length==122 &&
   rs.length==9 && rs.all (fun r => r.length==1) &&
   (free.filter fun i => ds.all fun d => rs.any fun r => r==[(i,d)] || r==[(i,pNeg d)]).length==3

def checkRankTwo (s : Int) (sel : List (Nat × Nat)) : Bool := allowedIds.length==45 && sel.length==44 &&
 (sel.map Prod.snd).eraseDups.length==44 && (sel.map Prod.snd).all allowedIds.contains && replaySelected (signedTwo s) true sel [] 0 == some []

theorem rank_four : checkRankFour = true := by decide
theorem rank_three : checkRankThree = true := by decide
theorem rank_two_neg : checkRankTwo (-1) sel2neg = true := by decide
theorem rank_two_pos : checkRankTwo 1 sel2pos = true := by decide

def constant (x : Int) : Poly := if x=0 then [] else [(zexp,x)]
def witnessNumerator (sgns zs : List Int) : Int :=
 let ps := sgns.map constant ++ [[]]
 let groups := classes[3]!
 ((List.range 3).flatMap fun i => (List.range 3).flatMap fun j => (List.range 3).map fun k =>
   let p := [groups[0]![i]!,groups[1]![j]!,groups[2]![k]!]
   let v := ((beta ps p).head?).map Prod.snd |>.getD 0
   v*zs[i]!*zs[3+j]!*zs[6+k]!).foldl (· + ·) 0

theorem equal_triple_1 : witnessNumerator [1,-1,-1] [-1,-1,1,-1,1,1,-1,1,-1] = -7 := by decide
theorem equal_triple_2 : witnessNumerator [1,-1,1] [-1,-1,1,-1,-1,1,-1,-1,1] = -7 := by decide
theorem equal_triple_3 : witnessNumerator [1,1,-1] [-1,-1,-1,-1,-1,-1,-1,-1,-1] = -9 := by decide
theorem equal_triple_4 : witnessNumerator [1,1,1] [-1,-1,1,-1,1,-1,-1,1,1] = -7 := by decide

def gridCheck : Bool := triples.all fun q =>
 let k := classes.findIdx fun c => c.contains q
 beta (pars 4) q == ((pars 4)[k]?.getD [])
theorem grid_matches_cartan : gridCheck = true := by decide

#print axioms rank_four
#print axioms rank_three
#print axioms rank_two_neg
#print axioms rank_two_pos
#print axioms bianchi_b_four
#print axioms bianchi_c_four
#print axioms bianchi_b_three
#print axioms bianchi_c_three
#print axioms bianchi_b_two
#print axioms bianchi_c_two
#print axioms sigma_nonzero_four
#print axioms sigma_nonzero_three
#print axioms sigma_nonzero_two
#print axioms equal_triple_1
#print axioms equal_triple_2
#print axioms equal_triple_3
#print axioms equal_triple_4
#print axioms grid_matches_cartan
end BV10Cartan
