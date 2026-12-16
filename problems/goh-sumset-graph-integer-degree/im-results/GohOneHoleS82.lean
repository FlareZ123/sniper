import Lean

def witnessIndex (p : Nat) : Nat :=
  let m := (p+1)/2
  (List.range (m/3)).foldl (fun a i =>
    let e := i+1
    if e*(m-2*e)*(p-2*a)>a*(m-2*a)*(p-2*e) then e else a) 1

def noncliqueSplitCheck (p d e : Nat) : Bool :=
  let m := (p+1)/2
  let b := m+2-3*d
  if b<2 then true else decide (b*d*(p-2*e)<e*(m-2*e)*(2*b+d+1))

def noncliqueSplitP (p : Nat) : Bool :=
  let e := witnessIndex p
  (List.range ((p+1)/6)).all (fun i => noncliqueSplitCheck p (i+5) e)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem noncliqueSplit29to99 : (List.range 36).all (fun i => noncliqueSplitP (29+2*i)) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem noncliqueSplit101to159 : (List.range 30).all (fun i => noncliqueSplitP (101+2*i)) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem noncliqueSplit161to219 : (List.range 30).all (fun i => noncliqueSplitP (161+2*i)) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem noncliqueSplit221to279 : (List.range 30).all (fun i => noncliqueSplitP (221+2*i)) = true := by decide

def cliqueSplitCheck (p d e : Nat) : Bool :=
  let m := (p+1)/2
  let L := d+1+max 2 ((d-2)/2+1)
  let smax := p-max (2*d-1) (L+1)
  if smax<m then true else
  let b := min (min (m+5-3*d-(L-d+2)/2) (m-2*d)) ((smax-d)/2)
  if b<2 then true else decide (b*d*(p-2*e)<e*(m-2*e)*max (2*b+d) m)

def cliqueSplitP (p : Nat) : Bool :=
  let e := witnessIndex p
  (List.range 6).all (fun i => cliqueSplitCheck p (i+4) e)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cliqueSplit59to105 : (List.range 24).all (fun i => cliqueSplitP (59+2*i)) = true := by decide

theorem oneHoleInverseSizes (p b d u ell : Int)
    (hp : p>=59) (hd : 35*d>3*p) (hb : 35*b>3*p) (hu : u>=2*d-2) (he : ell<=2) :
    b>=5 ∧ d>5 ∧ u>=5 := by omega

theorem splitNoncliqueLarge (p b d s : Int)
    (hp : p>=281) (hs : s>0)
    (hb : 95*b*d<=4*(p+5)*s) : 70*b*d<3*p*s := by
  have h := Int.mul_pos (a := 5*p-1400) (b := s) (by omega) hs
  grind

#print axioms noncliqueSplit29to99
#print axioms noncliqueSplit101to159
#print axioms noncliqueSplit161to219
#print axioms noncliqueSplit221to279
#print axioms cliqueSplit59to105
#print axioms oneHoleInverseSizes
#print axioms splitNoncliqueLarge
