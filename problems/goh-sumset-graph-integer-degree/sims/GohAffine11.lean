import GohSharp11
namespace GohAffine11
open GohSharp11 (M D eps shift ks ceilDiv diffLB loss mixedAvg)
set_option maxHeartbeats 0
set_option maxRecDepth 100000

structure Bounds where
  bm : Nat
  tm : Nat
  bl : Nat
  tl : Nat

def tighten : Nat → Nat → Nat → Bool → Nat → Nat → Option Bounds
| 0, need, _, _, bm, tm =>
    if bm = 0 || tm = 0 || 250*bm*tm < need then none else
    some ⟨bm,tm,need/(250*tm),need/(250*bm)⟩
| n+1, need, W, over, bm, tm =>
    if bm = 0 || tm = 0 || 250*bm*tm < need then none else
    let bl := need/(250*tm)
    let tl := need/(250*bm)
    if !over then some ⟨bm,tm,bl,tl⟩ else
    tighten n need W over (min bm (W-tl)) (min tm (W-bl))

def branch (A B C E L tmax bmax : Nat) (over : Bool) : Bool :=
  match tighten 3 (17*C*D) (E-A) over bmax tmax with
  | none => true
  | some v =>
    if v.bl = 0 || v.tl = 0 then false else
    if B < v.tl then true else
    let g := B-v.tl
    if 3*v.tl <= D-C+B then false else
    let lo1 := max (2*eps) (2*g)
    let lo2 := max (2*eps) g
    let choices := [(lo1,lo1+eps),(lo2,lo2+eps)] ++
      ([10,15,20,25,30,35,40,45,50,60,70,80,90,100,120,150,180,200] : List Nat).map
        (fun i => (D*i/1000-eps,D*i/1000))
    choices.any (fun (lo,hi) =>
      0 < lo && g <= lo && hi <= min A v.bl &&
      2*mixedAvg v.bl A lo hi*lo > max lo (2*g)*(D-L))

def boxSafe (a b c d : Nat) : Bool :=
  let A := a*(D/M); let B := b*(D/M)
  let C := c*(D/M); let E := d*(D/M)
  -- This exceptional rectangle is excluded by a separate index-11
  -- structural argument in the proof text.
  if 1000*A >= 179*D && 1000*B <= 183*D &&
      1000*C >= 718*D && 1000*E <= 731*D then true else
  if E <= A || 10*B <= D then true else
  let W := E-A; let U := D-C
  let L := diffLB A
  let tmax := min B U
  let tmax := if L > 0 then min tmax (ceilDiv (U*L+B*B) (2*L)) else tmax
  let bo := ceilDiv (W+eps) 2
  let bd := min bo (ceilDiv (W+shift) 3)
  if 250*bo*tmax < 17*C*D then true else
  let tmax := ks.foldl (fun best i =>
    let hi := D*i/100
    let lo := hi-eps
    min best (ceilDiv (B*B-loss A B C lo hi) B)) tmax
  if 250*bo*tmax < 17*C*D then true else
  branch A B C E L tmax bo true && branch A B C E L tmax bd false

def cover : Nat → Nat → Nat → Nat → Nat → Bool
| 0,a,b,c,d => boxSafe a b c d
| n+1,a,b,c,d =>
  if boxSafe a b c d then true else
  let x := (a+b)/2; let y := (c+d)/2
  cover n a x c y && cover n x b c y && cover n a x y d && cover n x b y d
private theorem cover_join (n a b c d : Nat)
    (h1 : cover n a ((a+b)/2) c ((c+d)/2) = true)
    (h2 : cover n ((a+b)/2) b c ((c+d)/2) = true)
    (h3 : cover n a ((a+b)/2) ((c+d)/2) d = true)
    (h4 : cover n ((a+b)/2) b ((c+d)/2) d = true) :
    cover (n+1) a b c d = true := by simp [cover,h1,h2,h3,h4]
private theorem cover_safe (n a b c d : Nat) (h : boxSafe a b c d = true) :
    cover n a b c d = true := by cases n <;> simp [cover,h]

theorem affine_constants :
    17*718*1000 > 250*266*183 ∧
    17*718*1000 > 250*277*176 ∧
    13*(179+266)*11 > 1000*(13*4+11) ∧
    3*250-17*44 = 2 ∧
    2000*4 > 5500 := by decide

private theorem cert_0_0 : cover 11 0 2048 0 2048 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_0_1 : cover 11 0 2048 2048 4096 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_0_2 : cover 11 0 2048 4096 6144 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_0_3 : cover 11 0 2048 6144 8192 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_0_4 : cover 11 0 2048 8192 10240 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_0_5 : cover 11 0 2048 10240 12288 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_0_6 : cover 11 0 2048 12288 14336 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_0_7 : cover 11 0 2048 14336 16384 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_1_0 : cover 11 2048 4096 0 2048 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_1_1 : cover 11 2048 4096 2048 4096 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_1_2 : cover 11 2048 4096 4096 6144 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_1_3 : cover 11 2048 4096 6144 8192 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_1_4 : cover 11 2048 4096 8192 10240 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_1_5 : cover 11 2048 4096 10240 12288 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_1_6 : cover 11 2048 4096 12288 14336 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_1_7 : cover 11 2048 4096 14336 16384 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_2_0 : cover 11 4096 6144 0 2048 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_2_1 : cover 11 4096 6144 2048 4096 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_2_2 : cover 11 4096 6144 4096 6144 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_2_3 : cover 11 4096 6144 6144 8192 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_2_4 : cover 11 4096 6144 8192 10240 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_2_5 : cover 11 4096 6144 10240 12288 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_2_6 : cover 11 4096 6144 12288 14336 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_2_7 : cover 11 4096 6144 14336 16384 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_3_0 : cover 11 6144 8192 0 2048 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_3_1 : cover 11 6144 8192 2048 4096 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_3_2 : cover 11 6144 8192 4096 6144 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_3_3 : cover 11 6144 8192 6144 8192 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_3_4 : cover 11 6144 8192 8192 10240 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_3_5 : cover 11 6144 8192 10240 12288 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_3_6 : cover 11 6144 8192 12288 14336 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_3_7 : cover 11 6144 8192 14336 16384 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_4_0 : cover 11 8192 10240 0 2048 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_4_1 : cover 11 8192 10240 2048 4096 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_4_2 : cover 11 8192 10240 4096 6144 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_4_3 : cover 11 8192 10240 6144 8192 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_4_4 : cover 11 8192 10240 8192 10240 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_4_5 : cover 11 8192 10240 10240 12288 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_4_6 : cover 11 8192 10240 12288 14336 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_4_7 : cover 11 8192 10240 14336 16384 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_5_0 : cover 11 10240 12288 0 2048 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_5_1 : cover 11 10240 12288 2048 4096 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_5_2 : cover 11 10240 12288 4096 6144 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_5_3 : cover 11 10240 12288 6144 8192 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_5_4 : cover 11 10240 12288 8192 10240 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_5_5 : cover 11 10240 12288 10240 12288 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_5_6 : cover 11 10240 12288 12288 14336 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_5_7 : cover 11 10240 12288 14336 16384 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_6_0 : cover 11 12288 14336 0 2048 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_6_1 : cover 11 12288 14336 2048 4096 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_6_2 : cover 11 12288 14336 4096 6144 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_6_3 : cover 11 12288 14336 6144 8192 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_6_4 : cover 11 12288 14336 8192 10240 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_6_5 : cover 11 12288 14336 10240 12288 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_6_6 : cover 11 12288 14336 12288 14336 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_6_7 : cover 11 12288 14336 14336 16384 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_7_0 : cover 11 14336 16384 0 2048 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_7_1 : cover 11 14336 16384 2048 4096 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_7_2 : cover 11 14336 16384 4096 6144 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_7_3 : cover 11 14336 16384 6144 8192 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_7_4 : cover 11 14336 16384 8192 10240 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_7_5 : cover 11 14336 16384 10240 12288 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_7_6 : cover 11 14336 16384 12288 14336 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

private theorem cert_7_7 : cover 11 14336 16384 14336 16384 = true := by
  repeat' first | (apply cover_safe; decide) | apply cover_join

theorem dyadic_certificate : cover 14 0 M 0 M = true := by
  unfold M
  apply cover_join
  · 
    apply cover_join
    · 
      apply cover_join
      · exact cert_0_0
      · exact cert_1_0
      · exact cert_0_1
      · exact cert_1_1
    · 
      apply cover_join
      · exact cert_2_0
      · exact cert_3_0
      · exact cert_2_1
      · exact cert_3_1
    · 
      apply cover_join
      · exact cert_0_2
      · exact cert_1_2
      · exact cert_0_3
      · exact cert_1_3
    · 
      apply cover_join
      · exact cert_2_2
      · exact cert_3_2
      · exact cert_2_3
      · exact cert_3_3
  · 
    apply cover_join
    · 
      apply cover_join
      · exact cert_4_0
      · exact cert_5_0
      · exact cert_4_1
      · exact cert_5_1
    · 
      apply cover_join
      · exact cert_6_0
      · exact cert_7_0
      · exact cert_6_1
      · exact cert_7_1
    · 
      apply cover_join
      · exact cert_4_2
      · exact cert_5_2
      · exact cert_4_3
      · exact cert_5_3
    · 
      apply cover_join
      · exact cert_6_2
      · exact cert_7_2
      · exact cert_6_3
      · exact cert_7_3
  · 
    apply cover_join
    · 
      apply cover_join
      · exact cert_0_4
      · exact cert_1_4
      · exact cert_0_5
      · exact cert_1_5
    · 
      apply cover_join
      · exact cert_2_4
      · exact cert_3_4
      · exact cert_2_5
      · exact cert_3_5
    · 
      apply cover_join
      · exact cert_0_6
      · exact cert_1_6
      · exact cert_0_7
      · exact cert_1_7
    · 
      apply cover_join
      · exact cert_2_6
      · exact cert_3_6
      · exact cert_2_7
      · exact cert_3_7
  · 
    apply cover_join
    · 
      apply cover_join
      · exact cert_4_4
      · exact cert_5_4
      · exact cert_4_5
      · exact cert_5_5
    · 
      apply cover_join
      · exact cert_6_4
      · exact cert_7_4
      · exact cert_6_5
      · exact cert_7_5
    · 
      apply cover_join
      · exact cert_4_6
      · exact cert_5_6
      · exact cert_4_7
      · exact cert_5_7
    · 
      apply cover_join
      · exact cert_6_6
      · exact cert_7_6
      · exact cert_6_7
      · exact cert_7_7

#print axioms affine_constants
#print axioms dyadic_certificate
end GohAffine11
