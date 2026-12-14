import Std

namespace ArchdeaconPivot12

def sign (m : Fin 16) (i : Fin 4) : Int :=
  if m.val / (2 ^ i.val) % 2 = 0 then 1 else -1

def odd (m : Fin 16) : Bool :=
  sign m 0 * sign m 1 * sign m 2 * sign m 3 == -1

def support (A B C D : Int) : Nat :=
  (if A+B-C-D = 0 then 0 else 1) +
  (if A-B+C-D = 0 then 0 else 1) +
  (if A-B-C+D = 0 then 0 else 1)

def shifted (m : Fin 16) (i j : Fin 4) (u v : Int) : Nat :=
  let a (k : Fin 4) := sign m k + (if k=i then u else 0) + (if k=j then v else 0)
  support (a 0) (a 1) (a 2) (a 3)

def original (m : Fin 16) : Nat := shifted m 0 0 0 0

theorem oddSupport : forall m : Fin 16, odd m = true -> original m = 3 := by decide

theorem evenSupport : forall m : Fin 16, odd m = false -> original m <= 1 := by decide

theorem oneShift : forall (m : Fin 16) (i : Fin 4), odd m = true ->
    shifted m i i 2 0 + shifted m i i (-2) 0 = 3 := by decide

theorem flipOdd : forall (m : Fin 16) (i : Fin 4), odd m = true ->
    shifted m i i (-2 * sign m i) 0 <= 1 := by decide

theorem twoShift : forall (m : Fin 16) (i j : Fin 4), odd m = false -> i != j ->
    shifted m i j 2 2 + shifted m i j 2 (-2) +
    shifted m i j (-2) 2 + shifted m i j (-2) (-2) =
      (if original m = 0 then 6 else 7) := by decide

def b (p : Bool) : Nat := if p then 1 else 0

def active (p q r : Bool) : Nat := b (p != q) + b r

theorem orientationCases : forall (p q r : Bool),
    active p q r = (if (b p+b q+b r)%2=1 then 1 else
      if b p+b q+b r=0 || (p && q && !r) then 0 else 2) := by decide

-- h,s,t are independent coordinates of the three allowed pivot controls.
theorem pairTransform (ux uy vx vy wx wy : Int) :
  ((ux-uy)+(vx-vy)-wx+wy = (ux+vx-wx)-(uy+vy-wy)) /\
  ((ux-uy)-(vx-vy)+wx+wy = (ux-vx+wx)-(uy-vy-wy)) /\
  ((ux-uy)-(vx-vy)-wx-wy = (ux-vx-wx)-(uy-vy+wy)) := by omega

theorem doubledInverse (h s t : Int) :
  (s+h)+(h-t)-(s-t)=2*h /\
  (s+h)-(h-t)+(s-t)=2*s /\
  (s+h)-(h-t)-(s-t)=2*t := by omega

theorem pairCutAverage (a b c d : Nat) (o : Nat)
    (h1 : a+b=o) (h2 : c+d=2*o) :
    2*(min a b + min c d) <= 3*o := by omega

theorem oddBias (a b o : Nat) (h : a+b=3*o) :
    2*min a b <= 3*o := by omega

#print axioms oddSupport
#print axioms evenSupport
#print axioms oneShift
#print axioms flipOdd
#print axioms twoShift
#print axioms orientationCases
#print axioms pairTransform
#print axioms doubledInverse
#print axioms pairCutAverage
#print axioms oddBias

end ArchdeaconPivot12
