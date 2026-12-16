import Std

/-- Integer-scaled finite side conditions for the analytic cofinite-period
    HK proof. No division or approximation occurs in these tests. -/
structure S where
  d : Int
  x : Array Int

def fix : S := ⟨59, #[12,20,32,59]⟩

-- A=0, B=1, C=2, E=3. Common-denominator exact signed-cluster maps.
def step (m : Nat) (s : S) : S :=
  let b := s.x[0]!
  let g := s.x[1]!
  let h := s.x[2]!
  let a := s.x[3]!
  match m with
  | 0 => ⟨468*s.d, #[156*g+78*h,156*b+208*g+104*h,
                         108*b+144*g+72*h+144*a,468*a]⟩
  | 1 => ⟨936*s.d, #[117*h,312*b+416*g+208*h,
                         216*b+288*g+144*h+288*a,936*a]⟩
  | 2 => ⟨312*s.d, #[39*h,208*g+104*h,
                         72*b+96*g+48*h+96*a,312*a]⟩
  | _ => ⟨78*s.d, #[26*g+13*h,52*g+26*h,
                         18*b+24*g+12*h+24*a,78*a]⟩

def masks (m : Nat) : Array Nat :=
  match m with
  | 0 => #[23,21,85,64]
  | 1 => #[31,21,85,64]
  | 2 => #[31,20,85,64]
  | _ => #[23,20,85,64]

def signedMargin (s : S) (m i j k : Nat) (marginDen : Int) : Bool :=
  if i == 0 && j == 1 && k == 1 then true else
  let (num, den) : Int × Int := if i == 0 || i == 2 then (32,59) else (13,50)
  let sg : Int := if k == 0 then 1 else -1
  let diff := Int.ofNat (s.x[i]! - sg*s.x[j]!).natAbs
  let v := num*s.d-den*diff
  let signed := if (masks m)[i]!.testBit (2*j+k) then v else -v
  marginDen*signed > den*s.d

def allMargins (s : S) (m : Nat) (marginDen : Int) : Bool :=
  (List.range 4).all fun i => (List.range 4).all fun j =>
    (List.range 2).all fun k => signedMargin s m i j k marginDen

def word : List Nat := [1,2,2,2,2,3]

def phases : List Nat → S → List (Nat × S)
  | [], _ => []
  | m::ms,s => (m,s) :: phases ms (step m s)

def afterWord : S := word.foldl (fun s m => step m s) fix

def switchGap (m : Nat) (s : S) : Bool :=
  let delta := 59*(s.x[0]!+s.x[1]!)-32*s.d
  if m == 2 then 200*delta < -59*s.d
  else if m == 3 then 100*delta > 59*s.d else true

def greaterBy (s t : S) (i : Nat) (den : Int) : Bool :=
  den*(s.x[i]!*t.d-t.x[i]!*s.d) > s.d*t.d

def same (s t : S) : Bool :=
  (List.range 4).all fun i => s.x[i]!*t.d == t.x[i]!*s.d

def closeTo (s t : S) (den : Int) : Bool :=
  (List.range 4).all fun i =>
    den*Int.ofNat (s.x[i]!*t.d-t.x[i]!*s.d).natAbs < s.d*t.d

def sumDrop (s t : S) : Bool :=
  20*((s.x[0]!+s.x[1]!)*t.d-(t.x[0]!+t.x[1]!)*s.d)>s.d*t.d

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem fixedAndRadius : same (step 0 fix) fix = true ∧ 2*13*59 < 50*32 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finiteSwitchMargins :
  (phases word fix).all (fun (m,s) => allMargins s m 300 && switchGap m s) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem entryMonotonicity :
  ((List.range 3).all (fun i => greaterBy afterWord fix i 100) &&
    sumDrop afterWord (step 0 afterWord) &&
    (List.range 3).all (fun i => greaterBy (step 0 afterWord) (step 0 (step 0 afterWord)) i 100)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finiteAMargins :
  (phases (List.replicate 20 0) afterWord).all (fun (_,s) => allMargins s 0 300) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem tailMargins :
  closeTo ((List.replicate 20 0).foldl (fun s m => step m s) afterWord) fix 500 = true ∧
  allMargins fix 0 20 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem contractionPower : (2000 : Nat)*179^29 < 234^29 := by decide

#print axioms fixedAndRadius
#print axioms finiteSwitchMargins
#print axioms entryMonotonicity
#print axioms finiteAMargins
#print axioms tailMargins
#print axioms contractionPower
