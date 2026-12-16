import Std

namespace MixedRankLow41

def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    ((List.range k).foldl (fun z i => z * (n-i)) 1) /
      ((List.range k).foldl (fun z i => z * (i+1)) 1)

def ps : List Nat := [7,11,13,17,19,23,29,31,37,41,43,47]

def cells : List (Nat × Nat) :=
  ps.flatMap (fun p => (List.range (p-5)).map (fun i => (p,i+5)))

def exceptions : List (Nat × Nat × Nat) :=
  [(7,5,301),(7,6,343),(11,5,451),(11,6,539),(13,5,533),(13,6,637),
   (17,5,697),(17,6,833),(19,5,779),(19,6,931),(23,5,943),(23,6,1127),
   (29,5,1189),(29,6,1421),(31,5,1271),(31,6,1519),(37,5,1517),
   (37,6,1813),(41,6,2009),(43,6,2107)]

def upper (p s : Nat) : Nat :=
  ((exceptions.find? (fun x => x.1 == p && x.2.1 == s)).map (fun x => x.2.2)).getD (p*(p+2))

def safe (p s g : Nat) : Bool :=
  let t:=s/2
  let u:=s-1-t
  decide (choose (g-1) u > 4*p*g*s ∧
          choose (2*g-3) (s-1) > 8*g*g*s*(s+1)^2 ∧
          choose (g-2) t > 4*g*(s+1)^2)

def signs (p g s b : Nat) : Int × Int :=
  let a:=b*(b+1)/2 - (if b==p then 1 else 0)
  let d:=if b<=p-2 then (p-b-1)*(p-b-2)/2 else 0
  let gamma:=p*(p-1)-a-d
  let O : Int := (a*choose (2*g-3) s : Nat) - (gamma*choose (2*g-3) (s-1) : Nat) + (d*choose (2*g-3) (s-2) : Nat)
  let t:=s/2
  let w:=(s*p+b)/2-t*p
  let A:=min w (p-1)
  let E : Int := (A*choose (g-2) t : Nat) - ((p-1-A)*choose (g-2) (t-1) : Nat)
  (O,E)

def cellPass (p s : Nat) : Bool :=
  let L:=p*(p+2)
  let H:=upper p s
  decide (L<=H ∧ (H-L)%(2*p)=0) && safe p s H &&
  (List.range ((H-L)/(2*p))).all (fun i =>
    let g:=L+2*p*i
    (List.range p).all (fun j =>
      let b:=j+1
      if (p*s+b)%2==0 then
        let (O,E):=signs p g s b
        decide (min (O+E).natAbs (O-E).natAbs > 2*g*(s+1)^2)
      else true))

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_low_all : cells.all (fun ps => cellPass ps.1 ps.2) = true := by decide +kernel

theorem large_base : (53:Nat)*(53+2)-3 > 48*53 ∧
    (53*(53+2):Nat)^2 > 34560 ∧ 53*(53+2)>293 := by decide +kernel

end MixedRankLow41

#print axioms MixedRankLow41.finite_low_all
#print axioms MixedRankLow41.large_base
