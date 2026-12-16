import Std

def score (n k : Int) : Int := k*(n-k)*((n-1)^2-k^2)

theorem diff (n k : Int) : score n (k+1) - score n k = (k-n+1)*(4*k^2+(n+2)*k-n*(n-2)) := by
  simp [score]
  grind

theorem norm_preserve (x s : Int) : (2177*x+8976*s)^2-17*(528*x+2177*s)^2=x^2-17*s^2 := by grind

theorem congruence_preserve_x (x s : Int) : (2177*x+8976*s)%136=x%136 := by omega

theorem congruence_preserve_s (x s : Int) : (528*x+2177*s)%8=s%8 := by omega

theorem discrim_transform (n s : Int) : (17*n-14)^2-17*s^2=17*(17*n^2-28*n+4-s^2)+128 := by grind

theorem root_discriminant (n k : Int) : (8*k+n+2)^2-(17*n^2-28*n+4)=16*(4*k^2+(n+2)*k-n*(n-2)) := by grind

def seedOK (n : Nat) (i : Nat) : Bool :=
  let s : Int := (i : Int)-90
  let x : Int := 17*(n : Int)-14
  if x*x-17*s*s == 128 && (s-(n : Int)-2)%8 == 0 then
    (x==20 && (s==4 || s == -4)) || (x==71 && s == -17) || (x==190 && s==46)
  else true

def finiteSeedCheck : Bool := (List.range 21).all (fun n => (List.range 181).all (fun i => seedOK (n+2) i))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finite_seed_check : finiteSeedCheck = true := by decide

#print axioms diff
#print axioms norm_preserve
#print axioms finite_seed_check
