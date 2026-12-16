import Std

set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace FanoExtrema41

def p3 : List (List Int) := [[16,0,0,0],[16,8,0,0],[16,16,4,0],[16,24,10,1],[16,32,20,4],[16,40,32,8]]
def p4 : List (List Int) := [[125,0,0,0,0],[125,50,0,0,0],[125,100,20,0,0],[125,150,55,6,0],[125,200,105,20,1],[125,250,175,50,5],[125,300,255,92,12],[125,350,355,154,24],[125,400,470,240,45],[125,450,600,350,75]]
def ev (cs : List Int) (a : Int) : Int := cs.foldl (fun x c => a*x+c) 0

def choose2 (b : Int) : Int := b*(b-1)/2
def fanoRemainder : List Int := [0,0,0,1,4,8,16]
def fanoValue (a : Int) (b : Nat) : Int := 28*a^3+12*(b:Int)*a^2+4*choose2 b*a+fanoRemainder[b]!

def fanoGapCoeffs (b : Nat) : List Int :=
  let t : Int := b
  let c : Int := 12*t*t-54*t
  [70+30*t+c+27*fanoRemainder[b]!-2*t^3,210+60*t+c,210+30*t,70]

theorem fanoGapPositiveCoefficients :
    (List.range 7).all (fun b => (fanoGapCoeffs b).all (fun c => c > 0)) = true := by decide

def rank3Def : List (List Int) := [[0,0],[36,2],[36,16],[54,27],[36,20],[36,34]]
def rank4Def : List (List Int) := [[0,0,0],[600,40,1],[800,320,16],[1000,600,81],[1200,960,176],[1000,1000,225],[1200,1280,336],[1000,1400,481],[800,1280,496],[600,1160,561]]

theorem rank3DefIdentitySamples :
    (List.range 6).all (fun b => (List.range 4).all (fun a =>
      2*(6*(a:Int)+b)^3-27*ev p3[b]! a == ev rank3Def[b]! a)) = true := by decide

theorem rank4DefIdentitySamples :
    (List.range 10).all (fun b => (List.range 5).all (fun a =>
      (10*(a:Int)+b)^4-80*ev p4[b]! a == ev rank4Def[b]! a)) = true := by decide

theorem rank3ResidualBoundCoefficients :
    (List.range 6).all (fun b =>
      let d := rank3Def[b]!
      216 >= 4*d[0]! && 36*(b:Int) >= 4*d[1]!) = true := by decide

theorem rank4ResidualBoundCoefficients :
    (List.range 10).all (fun b =>
      let d := rank4Def[b]!
      3600 >= 3*d[0]! && 720*(b:Int) >= 3*d[1]! && 36*(b:Int)^2 >= 3*d[2]!) = true := by decide

def gap (b : Nat) (d e a : Int) : Int := d*ev p4[b]! a-e*(10*a+b)^4

def gapCoeffs24 (b : Nat) (d e : Int) : List Int :=
  let a0 : Int := if b < 8 then 3 else 2
  let v0 := gap b d e a0
  let v1 := gap b d e (a0+1)
  let v2 := gap b d e (a0+2)
  let v3 := gap b d e (a0+3)
  let v4 := gap b d e (a0+4)
  let z1 := v1-v0
  let z2 := v2-2*v1+v0
  let z3 := v3-3*v2+3*v1-v0
  let z4 := v4-4*v3+6*v2-4*v1+v0
  [24*v0,24*z1-12*z2+8*z3-6*z4,12*z2-12*z3+11*z4,4*z3-6*z4,z4]

theorem cographicGapTail :
    (List.range 10).all (fun b =>
      let c := gapCoeffs24 b 81 1
      c[0]! > 0 && c.all (fun x => x >= 0)) = true := by decide

theorem fanoDualGapTail :
    (List.range 10).all (fun b =>
      let c := gapCoeffs24 b 2401 28
      c[0]! > 0 && c.all (fun x => x >= 0)) = true := by decide

def f4 : List Int := [1,4,12,28,44,68,104,154,224,320,448,576,736,936,1179,1476,1836,2268,2700,3204,3792,4468,5248,6144]
def c4 : List Int := [1,5,12,24,45,81,117,168,240,328,448,600,780,1008,1296,1584,1932,2352,2821,3381,4032,4752,5589,6561]

theorem strictNonGraphicExceptions :
    (((List.range 24).filter (fun j =>
      let n := j+4
      max f4[j]! c4[j]! > ev p4[n%10]! (n/10))).map (·+4)) = [7,9,18,27] := by decide

#print axioms fanoGapPositiveCoefficients
#print axioms rank3DefIdentitySamples
#print axioms rank4DefIdentitySamples
#print axioms rank3ResidualBoundCoefficients
#print axioms rank4ResidualBoundCoefficients
#print axioms cographicGapTail
#print axioms fanoDualGapTail
#print axioms strictNonGraphicExceptions
end FanoExtrema41
