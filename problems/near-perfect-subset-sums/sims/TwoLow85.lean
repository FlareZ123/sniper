import Std

def cycloBoundCheck (t c u : Nat) : Bool :=
  let roots := Nat.gcd c (if t < u then u-t else t-u) + Nat.gcd c (t+u) +
      Nat.gcd u (if t < c then c-t else t-c) + Nat.gcd u (t+c) - 2
  let e := if c%6==3 && (u%12==2 || u%12==10) && (t%12==4 || t%12==8) then 4 else 0
  roots+e == 2*max t (max c u)

def smallTriples : List (Nat × Nat × Nat) :=
  (List.range 9).flatMap fun t => (List.range 9).flatMap fun c =>
    (List.range 9).filterMap fun u =>
      if t>0 && c>0 && u>0 && t%2==0 && c%2==1 && u%2==0 && t != u &&
        Nat.gcd (Nat.gcd t c) u==1 && cycloBoundCheck t c u
      then some (t,c,u) else none

theorem small_cyclotomic_classification : smallTriples = [(4,3,2)] := by decide +kernel

def qMoment (s t h v : Rat) : Rat :=
  let D := t^2-v^2-(v-s)^2
  let E := t^4-v^4-(v-s)^4
  2*E/D-v^2-3*t^2-h^2

def nMoment (s t a c : Rat) : Rat :=
  let h := a+c-s
  (qMoment s t h c/a-qMoment s t h a/c)/(a-c)

theorem exceptional_moments :
  [nMoment 1 4 1 3, nMoment 1 4 5 3, nMoment 1 4 (-3) 3,
   nMoment 5 4 5 3, nMoment 5 4 9 3, nMoment 5 4 1 3] =
  ([-24,12,4/9,4,8/9,-32] : List Rat) := by decide +kernel

#print axioms small_cyclotomic_classification
#print axioms exceptional_moments
