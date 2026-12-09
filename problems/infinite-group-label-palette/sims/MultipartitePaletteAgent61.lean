import Std

/- Arithmetic interfaces for the complete multipartite parity/f-factor theorem.
   The general code-set, graph decomposition and factor arguments are analytic. -/
namespace MultipartitePaletteAgent61

def feasible (e o r : Nat) (largeOdd : Bool) : Bool :=
  let q := 2^r
  if e > q || o > q then false
  else if r == 0 then true
  else if r == 1 then o != 2 || e == 1
  else if o == 2 || o == q-2 then largeOdd || (e > 0 && e < q)
  else true

def minRank (e o : Nat) (largeOdd : Bool) : Nat :=
  ((List.range 10).find? (fun r => feasible e o r largeOdd)).getD 10

def baseRank (e o : Nat) : Nat :=
  ((List.range 10).find? (fun r => max e o <= 2^r)).getD 10

def validType (e o : Nat) (largeOdd : Bool) : Bool :=
  e+o >= 2 && !(o == 0 && largeOdd) && !(e == 0 && o == 2 && !largeOdd)

def smallException (e o r : Nat) (largeOdd : Bool) : Bool :=
  let t := e+o
  (2*r <= t) ||
    (t == 2 && o == 2 && r == 2) ||
    (t == 3 && (e == 3 || o == 3) && r == 2) ||
    (t == 5 && (e == 5 || o == 5) && r == 3) ||
    (t == 6 && o == 6 && !largeOdd && r == 4)

def typeCheck (maxT : Nat) : Bool :=
  (List.range (maxT+1)).all (fun e =>
    (List.range (maxT+1-e)).all (fun o =>
      [false,true].all (fun largeOdd =>
        if validType e o largeOdd then
          let r := minRank e o largeOdd
          r <= baseRank e o + 1 && feasible e o r largeOdd && smallException e o r largeOdd
        else true)))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem smallTypes : typeCheck 9 = true := by decide

def thresholdCheck : Bool :=
  (List.range 32).all (fun i =>
    let t := i+102
    (List.range (t+1)).all (fun e =>
      [false,true].all (fun largeOdd =>
        let o := t-e
        if validType e o largeOdd then
          t >= 16*minRank e o largeOdd-10
        else true)))
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem threshold102to133 : thresholdCheck = true := by decide

def smallPairCapacity : Bool :=
  (List.range 5).all (fun e => (List.range 5).all (fun o =>
    e+o+o%2 <= 8+e%2))
theorem complementPairCapacityRank2 : smallPairCapacity = true := by decide

theorem cloneMinDegree (M D : Nat) (h : 4*D+6 <= M) :
    M / 2 <= M-2*D-2 := by omega

theorem switchExistsCount (M D : Nat) (h : 4*D+6 <= M) :
    4*D < M-4 := by omega

theorem denseThreshold (t a r : Nat) (hr : 1 <= r) (ha : a < 2*r)
    (ht : 16*r-10 <= t) : 4*(a-1+2*(r-1))+6 <= t := by omega

theorem pairContribution (x y d : Nat) (hxy : x <= y) (hd : d <= 2) :
    2*x <= d*x+(2-d)*y := by
  have h : d*x+(2-d)*x <= d*x+(2-d)*y := Nat.add_le_add_left (Nat.mul_le_mul_left _ hxy) _
  have he : d*x+(2-d)*x = 2*x := by rw [← Nat.add_mul]; congr 1; omega
  exact he ▸ h

#print axioms smallTypes
#print axioms threshold102to133
#print axioms complementPairCapacityRank2
#print axioms cloneMinDegree
#print axioms switchExistsCount
#print axioms denseThreshold
#print axioms pairContribution
end MultipartitePaletteAgent61
