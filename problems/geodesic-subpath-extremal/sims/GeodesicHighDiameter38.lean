import Std

namespace GeodesicHigh38

-- Balanced upper product with k nonnegative integer factors of total at most p.
def B (k p : Nat) : Nat :=
  if k == 0 then 1 else if p < k then 0 else
    (p / k)^(k - p % k) * (p / k + 1)^(p % k)

-- k factors of the form w(w-1), w>=2, with e extra units beyond 2k.
def BB (k e : Nat) : Nat :=
  if k == 0 then 1 else
    let q := (e+2*k)/k
    let t := (e+2*k)%k
    (q*(q-1))^(k-t) * ((q+1)*q)^t

-- i doubled layers and j-i single layers, e excess above all widths one.
def pairCap (i j e : Nat) : Nat :=
  if e < i then 0 else
    ((List.range (e-i+1)).map fun t => BB i t * B (j-i) (j-i+e-i-t)).foldl max 0

def totalCap (r s d w : Nat) : Nat :=
  let e := r-1-d
  let E := e+1-w
  let b := s-d+1
  let one := 1+b+b*(b-1)/2
  let oneArm := ((List.range d).map fun a =>
    let j := a+1
    w * B (j-1) (j-1+E) * B (j+2) (s-(d-j-1)+2)).sum
  let twoArms := ((List.range (min d (E+1))).map fun a =>
    let i := a+1
    ((List.range (d+1-2*i)).map fun c =>
      let j := i+c
      let cnt := w*(w-1)*pairCap (i-1) (j-1) E
      (if i == j then cnt/2 else cnt) * B (i+j+2) (s-(d-j-1)+2)).sum).sum
  one+oneArm+twoArms

def K (n : Nat) : Nat :=
  if n%3 == 0 then let k := (n-6)/3; (121*3^k+66*k-9)/4
  else if n%3 == 1 then let k := (n-10)/3; (529*3^k+66*k+31)/4
  else let k := (n-8)/3; (253*3^k+66*k+11)/4

def profiles (n dmin : Nat) : List (Nat × Nat × Nat) :=
  (List.range (n/2)).flatMap fun a =>
    let r := a+1
    (List.range (r-dmin)).flatMap fun b =>
      let d := b+dmin
      (List.range (r-d)).map fun c => (r,d,c+1)

def maxCap (n dmin : Nat) : Nat :=
  ((profiles n dmin).map fun (r,d,w) => totalCap r (n-r) d w).foldl max 0

def highOK (n dmin : Nat) : Bool :=
  (profiles n dmin).all fun (r,d,w) => totalCap r (n-r) d w < K n-K (n-1)

theorem profile_complete (n dmin r d w : Nat)
    (hr : 1 ≤ r) (hrn : r ≤ n/2) (hd : dmin ≤ d) (hdr : d < r)
    (hw : 1 ≤ w) (hwr : w ≤ r-d) : (r,d,w) ∈ profiles n dmin := by
  unfold profiles
  apply List.mem_flatMap.mpr
  refine ⟨r-1, List.mem_range.mpr (by omega), ?_⟩
  have he : r-1+1=r := by omega
  simp only [he]
  apply List.mem_flatMap.mpr
  refine ⟨d-dmin, List.mem_range.mpr (by omega), ?_⟩
  have he2 : d-dmin+dmin=d := by omega
  simp only [he2]
  apply List.mem_map.mpr
  refine ⟨w-1, List.mem_range.mpr (by omega), ?_⟩
  have he3 : w-1+1=w := by omega
  simp only [he3]

theorem highOK_sound (n dmin r d w : Nat)
    (h : highOK n dmin = true)
    (hr : 1 ≤ r) (hrn : r ≤ n/2) (hd : dmin ≤ d) (hdr : d < r)
    (hw : 1 ≤ w) (hwr : w ≤ r-d) :
    totalCap r (n-r) d w < K n-K (n-1) := by
  unfold highOK at h
  have hh := List.all_eq_true.mp h (r,d,w) (profile_complete n dmin r d w hr hrn hd hdr hw hwr)
  exact of_decide_eq_true hh

set_option maxHeartbeats 0
set_option maxRecDepth 100000
-- Kernel reduction (decide, not native_decide).  Stronger diameter cutoffs
-- 7,8,9 on the three subintervals below.
theorem high20 : highOK 20 7 = true := by decide
theorem high21 : highOK 21 7 = true := by decide
theorem high22 : highOK 22 7 = true := by decide
theorem high23 : highOK 23 7 = true := by decide
theorem high24 : highOK 24 8 = true := by decide
theorem high25 : highOK 25 8 = true := by decide
theorem high26 : highOK 26 8 = true := by decide
theorem high27 : highOK 27 9 = true := by decide
theorem high28 : highOK 28 9 = true := by decide
theorem high29 : highOK 29 9 = true := by decide
theorem high30 : highOK 30 9 = true := by decide

#eval (List.range 11).map fun i => let n:=20+i; (n,maxCap n (if n≤23 then 7 else if n≤26 then 8 else 9),K n-K (n-1))
#print axioms profile_complete
#print axioms highOK_sound
#print axioms high20
#print axioms high21
#print axioms high22
#print axioms high23
#print axioms high24
#print axioms high25
#print axioms high26
#print axioms high27
#print axioms high28
#print axioms high29
#print axioms high30
end GeodesicHigh38
