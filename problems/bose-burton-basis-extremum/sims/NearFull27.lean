import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- All arithmetic in Nat; comparisons are denominator-cleared.
def choose27 (n k : Nat) : Nat :=
  if k > n then 0 else
    ((List.range k).foldl (fun a j => a * (n-j)) 1) /
      ((List.range k).foldl (fun a j => a * (j+1)) 1)

def points27 (q r : Nat) : Nat := (q^r-1)/(q-1)
def large27 (q r : Nat) : Bool :=
  decide (q^(r-1) >= (r-2)*(r-1)^2*(q+1)^2)

def excess27 (q r m : Nat) : Nat :=
  let h := points27 q r
  let n := h-m
  let k := r-1
  let target := (h-1)^k*(h-r*m) + choose27 r 2*m*(m-1)*(h-1)^(k-1)
  (n*(n-1)^k-target)/(2*((n-1)^k-(n-2)^k))

def ratioNumer27 (q r j : Nat) : Nat :=
  ((List.range (j-2)).foldl (fun a i => a*(r-i-2)) 1) *
  ((List.range (r-j)).foldl (fun a i => a*(points27 q r-points27 q (i+j))) 1)

def harm27 (q r m e : Nat) : Nat :=
  (List.range (r-2)).foldl (fun sum l =>
    let j := l+3
    sum+ratioNumer27 q r j *
      (List.range j).foldl (fun t a0 =>
        let a := a0+1
        if (j-a)%2 == 0 then t+choose27 e a*choose27 (m+e) (j-a) else t) 0) 0

def oneExcess27 (q r m e : Nat) : Bool :=
  let h := points27 q r
  let t := m+e
  let d := ratioNumer27 q r 2
  let harm := harm27 q r m e
  let low3 := choose27 t 3 - (q-1)*choose27 t 2/3
  decide (h-t >= q^(r-1)) &&
  (List.range (r-3)).all (fun i =>
    let j := i+3
    decide ((r-j)*(t-j) <= (j+1)*(h-points27 q j))) &&
  (decide (harm < e*d) ||
    decide (harm+ratioNumer27 q r 4*choose27 t 4 < e*d+ratioNumer27 q r 3*low3))

def oneCase27 (q r m : Nat) : Bool :=
  if large27 q r then true else
    decide (points27 q r >= r*m) &&
    decide (points27 q r-m-1 >= 4*(r-2)) &&
    (List.range (excess27 q r m)).all (fun i => oneExcess27 q r m (i+1))

def casesQ27 (q : Nat) : Bool :=
  (List.range 12).all (fun i => (List.range (q+1)).all (fun j => oneCase27 q (i+4) (j+1)))

-- Fixed, bounded residual range after analytic estimates.
theorem nearfull_residual_2 : casesQ27 2 = true := by decide
theorem nearfull_residual_3 : casesQ27 3 = true := by decide
theorem nearfull_residual_4 : casesQ27 4 = true := by decide
theorem nearfull_residual_5 : casesQ27 5 = true := by decide
theorem nearfull_residual_6 : casesQ27 6 = true := by decide
theorem nearfull_residual_7 : casesQ27 7 = true := by decide
theorem nearfull_residual_8 : casesQ27 8 = true := by decide
theorem nearfull_residual_9 : casesQ27 9 = true := by decide
theorem nearfull_residual_10 : casesQ27 10 = true := by decide
theorem nearfull_residual_11 : casesQ27 11 = true := by decide
theorem nearfull_residual_12 : casesQ27 12 = true := by decide
theorem nearfull_residual_13 : casesQ27 13 = true := by decide
theorem nearfull_residual_14 : casesQ27 14 = true := by decide
theorem nearfull_residual_15 : casesQ27 15 = true := by decide
theorem nearfull_residual_16 : casesQ27 16 = true := by decide
theorem nearfull_residual_17 : casesQ27 17 = true := by decide
theorem nearfull_residual_18 : casesQ27 18 = true := by decide
theorem nearfull_residual_19 : casesQ27 19 = true := by decide

theorem large_20_4 : large27 20 4 = true := by decide
theorem large_2_16 : large27 2 16 = true := by decide
#print axioms nearfull_residual_2
#print axioms nearfull_residual_3
#print axioms nearfull_residual_4
#print axioms nearfull_residual_5
#print axioms nearfull_residual_6
#print axioms nearfull_residual_7
#print axioms nearfull_residual_8
#print axioms nearfull_residual_9
#print axioms nearfull_residual_10
#print axioms nearfull_residual_11
#print axioms nearfull_residual_12
#print axioms nearfull_residual_13
#print axioms nearfull_residual_14
#print axioms nearfull_residual_15
#print axioms nearfull_residual_16
#print axioms nearfull_residual_17
#print axioms nearfull_residual_18
#print axioms nearfull_residual_19
#print axioms large_20_4
#print axioms large_2_16
