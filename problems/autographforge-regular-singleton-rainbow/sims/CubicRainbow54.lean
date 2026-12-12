import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace CubicRainbow54

-- Component arithmetic and the crude ratio that is sharpened in the manuscript.
theorem pathCharge (l t : Nat) (h : t ≤ l) : 3 * ((l-t+2)/3) ≤ l+2-t := by omega

theorem nonfourCycleCharge (l : Nat) (h : 3 ≤ l) (h4 : l ≠ 4) : 7*((l+2)/3) ≤ 3*l := by omega

theorem otherCycleCharge (l : Nat) (h : 3 ≤ l) (h4 : l ≠ 4) (h7 : l ≠ 7) : 5*((l+2)/3) ≤ 2*l := by omega

theorem pureFour (a e4 s saved l4 : Nat) (h1 : e4 ≤ 2*a+s) (h2 : 2*saved ≥ s) (h3 : 2*l4=e4) : l4 ≤ a+saved := by omega

theorem roughRatio (a b e4 erest s saved l4 lr : Nat)
    (h1 : e4+erest ≤ 3*a) (h2 : e4 ≤ 2*a+s) (h3 : 2*saved ≥ s)
    (h4 : 2*l4=e4) (h5 : 7*lr ≤ 3*erest) :
    14*(a+b+l4+lr-saved) ≤ 17*(2*a+b) := by omega

-- C7 weighted distribution: two copies of each rotation of (0,1,4),
-- one copy of each rotation of (0,2,4), hence 21 equally likely samples.
def inPattern (kind : Bool) (shift v : Fin 7) : Bool :=
  let x := (v.val + 7 - shift.val) % 7
  if kind then x == 0 || x == 1 || x == 4 else x == 0 || x == 2 || x == 4

def counts (u v : Fin 7) : Nat :=
  2 * (List.ofFn (fun s : Fin 7 => if inPattern true s u && inPattern true s v then 1 else 0)).sum +
  (List.ofFn (fun s : Fin 7 => if inPattern false s u && inPattern false s v then 1 else 0)).sum

theorem c7Pair : ∀ u v : Fin 7, u ≠ v → 2 ≤ counts u v := by decide

theorem c7Marginal : ∀ v : Fin 7, counts v v = 9 := by decide

theorem c7Dominates : ∀ k : Bool, ∀ s v : Fin 7,
    inPattern k s v = true ∨ inPattern k s ⟨(v.val+1)%7, by omega⟩ = true ∨ inPattern k s ⟨(v.val+6)%7, by omega⟩ = true := by decide

-- Charges in units 1/420 (common multiple of 2,3,5,7,12,42).
-- For each center q is the number of C4 neighbors; z the number of C7 neighbors,
-- c other cycle neighbors and p other degree slots (path or unused).
def charge (q z c p : Nat) : Nat := 210*q + 180*z + 168*c + 140*p

def savedLower (q z c : Nat) : Nat :=
  if q = 3 then 210 else
  if q = 2 ∧ z = 1 then 45 else
  if q = 2 ∧ c = 1 then 35 else
  if q = 1 ∧ z = 2 then 10 else 0

theorem localCharge (q z c p : Nat) (h : q+z+c+p = 3) :
    charge q z c p ≤ 560 + savedLower q z c := by
  unfold charge savedLower
  split <;> try omega
  split <;> try omega
  split <;> try omega
  split <;> omega

theorem totalRatio (a b w s : Nat) (h : 3*w ≤ 4*a+3*s) :
    6*(a+b+w-s) ≤ 7*(2*a+b) := by omega

#print axioms pathCharge
#print axioms nonfourCycleCharge
#print axioms otherCycleCharge
#print axioms pureFour
#print axioms roughRatio
#print axioms c7Pair
#print axioms c7Marginal
#print axioms c7Dominates
#print axioms localCharge
#print axioms totalRatio
end CubicRainbow54

namespace BalloonFast

def valid (a b c d p x y : Nat) : Bool :=
  let ok (v i j k : Nat) := (v != 0) || ((i == 1 || j == 1 || k == 1) && (i == 2 || j == 2 || k == 2))
  ok a b d x && ok b a c x && ok c b d y && ok d a c y && ok x a b p && ok y c d p

def roman (a b c d p x y : Nat) : Bool :=
  let ok (v i j k : Nat) := (v != 0) || (i == 2 || j == 2 || k == 2)
  ok a b d x && ok b a c x && ok c b d y && ok d a c y && ok x a b p && ok y c d p

def weight (a b c d p x y : Nat) : Nat :=
  (if a==0 then 0 else 1)+(if b==0 then 0 else 1)+(if c==0 then 0 else 1)+(if d==0 then 0 else 1)+(if p==0 then 0 else 1)+(if x==0 then 0 else 1)+(if y==0 then 0 else 1)

def check (n : Nat) : Bool :=
  let a := n%3; let b := n/3%3; let c := n/9%3; let d := n/27%3
  let p := n/81%3; let x := n/243%3; let y := n/729%3
  ((weight a b c d p x y >= 4) || !valid a b c d p x y) && ((a+b+c+d+p+x+y >= 4) || !roman a b c d p x y)

theorem scan : (List.range 2187).all check = true := by decide

-- Direct statement on arbitrary valid labels.
theorem dsLocal (a b c d p x y : Nat) (ha : a<3) (hb : b<3) (hc : c<3) (hd : d<3) (hp : p<3) (hx : x<3) (hy : y<3)
    (hv : valid a b c d p x y = true) : 4 ≤ weight a b c d p x y := by
  let n := a+3*b+9*c+27*d+81*p+243*x+729*y
  have hn : n < 2187 := by dsimp [n]; omega
  have h := List.all_eq_true.mp scan n (List.mem_range.mpr hn)
  have h1 : n%3=a := by dsimp [n]; omega
  have h2 : n/3%3=b := by dsimp [n]; omega
  have h3 : n/9%3=c := by dsimp [n]; omega
  have h4 : n/27%3=d := by dsimp [n]; omega
  have h5 : n/81%3=p := by dsimp [n]; omega
  have h6 : n/243%3=x := by dsimp [n]; omega
  have h7 : n/729%3=y := by dsimp [n]; omega
  simp [check,h1,h2,h3,h4,h5,h6,h7,hv] at h
  exact h.1

theorem romanLocal (a b c d p x y : Nat) (ha : a<3) (hb : b<3) (hc : c<3) (hd : d<3) (hp : p<3) (hx : x<3) (hy : y<3)
    (hv : roman a b c d p x y = true) : 4 ≤ a+b+c+d+p+x+y := by
  let n := a+3*b+9*c+27*d+81*p+243*x+729*y
  have hn : n < 2187 := by dsimp [n]; omega
  have h := List.all_eq_true.mp scan n (List.mem_range.mpr hn)
  have h1 : n%3=a := by dsimp [n]; omega
  have h2 : n/3%3=b := by dsimp [n]; omega
  have h3 : n/9%3=c := by dsimp [n]; omega
  have h4 : n/27%3=d := by dsimp [n]; omega
  have h5 : n/81%3=p := by dsimp [n]; omega
  have h6 : n/243%3=x := by dsimp [n]; omega
  have h7 : n/729%3=y := by dsimp [n]; omega
  simp [check,h1,h2,h3,h4,h5,h6,h7,hv] at h
  exact h.2

theorem dsWitness : valid 0 0 1 1 0 2 1 = true ∧ weight 0 0 1 1 0 2 1 = 4 := by decide

theorem romanWitness : roman 0 0 0 0 0 2 2 = true := by decide

#print axioms romanLocal
#print axioms dsWitness
#print axioms romanWitness
#print axioms scan
#print axioms dsLocal
end BalloonFast
