import Std

namespace Golden8_48
open Lean.Grind

theorem parameter {F : Type} [CommRing F] (s t u v w : F)
    (h1 : s*w=1) (h2 : t=1) (h3 : s=1)
    (h4 : 1+u-u*v=0) (h5 : 1+v-u*v=0) :
    s=1 ∧ t=1 ∧ w=1 ∧ v=u ∧ u*u-u-1=0 := by grind

theorem root_units {F : Type} [CommRing F] (u : F)
    (h : u*u-u-1=0) (hn : (0:F) ≠ 1) :
    u ≠ 0 ∧ u ≠ 1 ∧ u ≠ -1 ∧ 2*u+1 ≠ 0 := by
  have hunit : (2*u+1)*(2*u-3)=1 := by grind
  grind

def point {F : Type} [CommRing F] (u : F) (i : Nat) : F × F × F × F :=
  match i with
  | 1 => (1,0,0,0)
  | 2 => (0,1,0,0)
  | 3 => (0,0,1,0)
  | 4 => (1,1,1,0)
  | 5 => (0,0,0,1)
  | 6 => (1,1,0,1)
  | 7 => (1,0,1,u)
  | _ => (0,1,u,1)

def det3 {F : Type} [CommRing F] (a b c d e f g h i : F) : F :=
  a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

def det4 {F : Type} [CommRing F] (a b c d : F × F × F × F) : F :=
  a.1 * det3 b.2.1 b.2.2.1 b.2.2.2 c.2.1 c.2.2.1 c.2.2.2 d.2.1 d.2.2.1 d.2.2.2
  - a.2.1 * det3 b.1 b.2.2.1 b.2.2.2 c.1 c.2.2.1 c.2.2.2 d.1 d.2.2.1 d.2.2.2
  + a.2.2.1 * det3 b.1 b.2.1 b.2.2.2 c.1 c.2.1 c.2.2.2 d.1 d.2.1 d.2.2.2
  - a.2.2.2 * det3 b.1 b.2.1 b.2.2.1 c.1 c.2.1 c.2.2.1 d.1 d.2.1 d.2.2.1

theorem det_1234 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 2) (point u 3) (point u 4) = 0 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1235 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 2) (point u 3) (point u 5) = 1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1236 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 2) (point u 3) (point u 6) = 1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1237 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 2) (point u 3) (point u 7) = u := by
  simp [det4,det3,point]
  <;> grind

theorem det_1238 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 2) (point u 3) (point u 8) = 1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1245 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 2) (point u 4) (point u 5) = 1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1246 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 2) (point u 4) (point u 6) = 1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1247 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 2) (point u 4) (point u 7) = u := by
  simp [det4,det3,point]
  <;> grind

theorem det_1248 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 2) (point u 4) (point u 8) = 1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1256 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 2) (point u 5) (point u 6) = 0 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1257 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 2) (point u 5) (point u 7) = -1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1258 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 2) (point u 5) (point u 8) = -u := by
  simp [det4,det3,point]
  <;> grind

theorem det_1267 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 2) (point u 6) (point u 7) = -1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1268 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 2) (point u 6) (point u 8) = -u := by
  simp [det4,det3,point]
  <;> grind

theorem det_1278 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 2) (point u 7) (point u 8) = -u := by
  simp [det4,det3,point]
  <;> grind

theorem det_1345 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 3) (point u 4) (point u 5) = -1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1346 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 3) (point u 4) (point u 6) = -1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1347 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 3) (point u 4) (point u 7) = -u := by
  simp [det4,det3,point]
  <;> grind

theorem det_1348 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 3) (point u 4) (point u 8) = -1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1356 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 3) (point u 5) (point u 6) = 1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1357 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 3) (point u 5) (point u 7) = 0 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1358 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 3) (point u 5) (point u 8) = 1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1367 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 3) (point u 6) (point u 7) = -u := by
  simp [det4,det3,point]
  <;> grind

theorem det_1368 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 3) (point u 6) (point u 8) = 0 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1378 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 3) (point u 7) (point u 8) = u := by
  simp [det4,det3,point]
  <;> grind

theorem det_1456 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 4) (point u 5) (point u 6) = 1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1457 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 4) (point u 5) (point u 7) = -1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1458 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 4) (point u 5) (point u 8) = 1-u := by
  simp [det4,det3,point]
  <;> grind

theorem det_1467 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 4) (point u 6) (point u 7) = -u-1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1468 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 4) (point u 6) (point u 8) = -u := by
  simp [det4,det3,point]
  <;> grind

theorem det_1478 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 4) (point u 7) (point u 8) = 0 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1567 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 5) (point u 6) (point u 7) = 1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1568 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 5) (point u 6) (point u 8) = u := by
  simp [det4,det3,point]
  <;> grind

theorem det_1578 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 5) (point u 7) (point u 8) = -1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_1678 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 1) (point u 6) (point u 7) (point u 8) = -u-1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_2345 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 2) (point u 3) (point u 4) (point u 5) = 1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_2346 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 2) (point u 3) (point u 4) (point u 6) = 1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_2347 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 2) (point u 3) (point u 4) (point u 7) = u := by
  simp [det4,det3,point]
  <;> grind

theorem det_2348 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 2) (point u 3) (point u 4) (point u 8) = 1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_2356 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 2) (point u 3) (point u 5) (point u 6) = -1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_2357 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 2) (point u 3) (point u 5) (point u 7) = -1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_2358 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 2) (point u 3) (point u 5) (point u 8) = 0 := by
  simp [det4,det3,point]
  <;> grind

theorem det_2367 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 2) (point u 3) (point u 6) (point u 7) = u-1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_2368 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 2) (point u 3) (point u 6) (point u 8) = 1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_2378 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 2) (point u 3) (point u 7) (point u 8) = 1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_2456 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 2) (point u 4) (point u 5) (point u 6) = -1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_2457 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 2) (point u 4) (point u 5) (point u 7) = 0 := by
  simp [det4,det3,point]
  <;> grind

theorem det_2458 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 2) (point u 4) (point u 5) (point u 8) = u := by
  simp [det4,det3,point]
  <;> grind

theorem det_2467 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 2) (point u 4) (point u 6) (point u 7) = u := by
  simp [det4,det3,point]
  <;> grind

theorem det_2468 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 2) (point u 4) (point u 6) (point u 8) = u+1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_2478 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 2) (point u 4) (point u 7) (point u 8) = u+1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_2567 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 2) (point u 5) (point u 6) (point u 7) = -1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_2568 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 2) (point u 5) (point u 6) (point u 8) = -u := by
  simp [det4,det3,point]
  <;> grind

theorem det_2578 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 2) (point u 5) (point u 7) (point u 8) = -u := by
  simp [det4,det3,point]
  <;> grind

theorem det_2678 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 2) (point u 6) (point u 7) (point u 8) = 0 := by
  simp [det4,det3,point]
  <;> grind

theorem det_3456 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 3) (point u 4) (point u 5) (point u 6) = 0 := by
  simp [det4,det3,point]
  <;> grind

theorem det_3457 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 3) (point u 4) (point u 5) (point u 7) = 1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_3458 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 3) (point u 4) (point u 5) (point u 8) = -1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_3467 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 3) (point u 4) (point u 6) (point u 7) = 1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_3468 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 3) (point u 4) (point u 6) (point u 8) = -1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_3478 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 3) (point u 4) (point u 7) (point u 8) = -u-1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_3567 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 3) (point u 5) (point u 6) (point u 7) = -1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_3568 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 3) (point u 5) (point u 6) (point u 8) = 1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_3578 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 3) (point u 5) (point u 7) (point u 8) = 1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_3678 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 3) (point u 6) (point u 7) (point u 8) = -u := by
  simp [det4,det3,point]
  <;> grind

theorem det_4567 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 4) (point u 5) (point u 6) (point u 7) = -1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_4568 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 4) (point u 5) (point u 6) (point u 8) = 1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_4578 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 4) (point u 5) (point u 7) (point u 8) = -u := by
  simp [det4,det3,point]
  <;> grind

theorem det_4678 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 4) (point u 6) (point u 7) (point u 8) = -2*u-1 := by
  simp [det4,det3,point]
  <;> grind

theorem det_5678 {F : Type} [CommRing F] (u : F) (_h : u*u-u-1=0) :
    det4 (point u 5) (point u 6) (point u 7) (point u 8) = u+1 := by
  simp [det4,det3,point]
  <;> grind

#print axioms parameter
#print axioms root_units
#print axioms det_1234
#print axioms det_1235
#print axioms det_1236
#print axioms det_1237
#print axioms det_1238
#print axioms det_1245
#print axioms det_1246
#print axioms det_1247
#print axioms det_1248
#print axioms det_1256
#print axioms det_1257
#print axioms det_1258
#print axioms det_1267
#print axioms det_1268
#print axioms det_1278
#print axioms det_1345
#print axioms det_1346
#print axioms det_1347
#print axioms det_1348
#print axioms det_1356
#print axioms det_1357
#print axioms det_1358
#print axioms det_1367
#print axioms det_1368
#print axioms det_1378
#print axioms det_1456
#print axioms det_1457
#print axioms det_1458
#print axioms det_1467
#print axioms det_1468
#print axioms det_1478
#print axioms det_1567
#print axioms det_1568
#print axioms det_1578
#print axioms det_1678
#print axioms det_2345
#print axioms det_2346
#print axioms det_2347
#print axioms det_2348
#print axioms det_2356
#print axioms det_2357
#print axioms det_2358
#print axioms det_2367
#print axioms det_2368
#print axioms det_2378
#print axioms det_2456
#print axioms det_2457
#print axioms det_2458
#print axioms det_2467
#print axioms det_2468
#print axioms det_2478
#print axioms det_2567
#print axioms det_2568
#print axioms det_2578
#print axioms det_2678
#print axioms det_3456
#print axioms det_3457
#print axioms det_3458
#print axioms det_3467
#print axioms det_3468
#print axioms det_3478
#print axioms det_3567
#print axioms det_3568
#print axioms det_3578
#print axioms det_3678
#print axioms det_4567
#print axioms det_4568
#print axioms det_4578
#print axioms det_4678
#print axioms det_5678

end Golden8_48
