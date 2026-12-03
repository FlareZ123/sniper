import Lean

/- Exact finite certificate for the necessary weighted-trace inequalities
   in odd-second-gap-agent9.md, Section 7. No geometric claims are formalized. -/
namespace OddGapK9

def weights : List Nat := [0,8,12,14,15]

def eps (w : Nat) : Nat :=
  if w == 0 then 0 else if w == 8 then 1 else if w == 12 then 2 else
  if w == 14 then 3 else 4

def censusRow (delta n a b c d e f : Nat) : Bool := Id.run do
  -- a=01, b=02, c=10, d=12, e=20, f=21.
  let budget := 15*(3-delta)
  let k16 := 512-30*(3+delta)
  let r0 := a+b
  let r1 := c+d
  let r2 := e+f
  if !([r0,r1,r2,c+e,a+f,b+d].all (fun x => x <= budget)) then return false
  if 16*n < k16 then return false
  if 16*n+a+c < k16+r0+r1 || 16*n+b+e < k16+r0+r2 ||
      16*n+d+f < k16+r1+r2 then return false
  let u0 := (budget-r0)/4
  let u1 := (budget-r1)/4
  let u2 := (budget-r2)/4
  let d01 := (16*n+a+c-k16-r0-r1)/4
  let d02 := (16*n+b+e-k16-r0-r2)/4
  let d12 := (16*n+d+f-k16-r1-r2)/4
  let loss := min (u0+u1+u2) (min ((d01+d02+d12)/2)
    (min (d01+u2) (min (d02+u1) (d12+u0))))
  let inside := (2^(3-eps c-eps e)-1) + (2^(3-eps a-eps f)-1) +
      (2^(3-eps b-eps d)-1)
  return 3*(n-3)+inside <= 63+loss

def directedSevereCycle (a b c d e f : Nat) : Bool :=
  (a >= 12 && d >= 12 && e >= 12 && b == 0 && c == 0 && f == 0) ||
  (b >= 12 && c >= 12 && f >= 12 && a == 0 && d == 0 && e == 0)

def allowed (delta n : Nat) : Bool :=
  (delta == 0 && n == 31) || (delta == 1 && (n == 27 || n == 28)) ||
  (delta == 2 && n == 24)

def check : Bool := Id.run do
  for delta in List.range 4 do
    let k16 := 512-30*(3+delta)
    let nmin := (k16+15)/16
    for n in List.range (37-nmin) |>.map (·+nmin) do
      for a in weights do
        for b in weights do
          for c in weights do
            for d in weights do
              for e in weights do
                for f in weights do
                  if censusRow delta n a b c d e f then
                    if !(allowed delta n && directedSevereCycle a b c d e f) then return false
  return true

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finite_trace_certificate : check = true := by native_decide

#print axioms finite_trace_certificate
#eval check
end OddGapK9
