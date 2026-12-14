import Std

namespace NinePoint48
open Lean.Grind

def det {F : Type} [CommRing F] (p q r : F × F × F) : F :=
  p.1*(q.2.1*r.2.2-q.2.2*r.2.1) - p.2.1*(q.1*r.2.2-q.2.2*r.1) + p.2.2*(q.1*r.2.1-q.2.1*r.1)

theorem fs_parameter {F : Type} [CommRing F] (u a : F)
    (ha : u*a = 1) (h : -2-a = -1-u) : u*u-u-1=0 := by grind

theorem fs_root {F : Type} [CommRing F] (u : F) (h : u*u-u-1=0)
    (hn : (0:F) ≠ 1) : u ≠ 0 ∧ u ≠ 1 ∧ u ≠ -1 ∧ 2*u+1 ≠ 0 := by
  have hunit : (2*u+1)*(2*u-3)=1 := by grind
  grind

theorem ny_parameter {F : Type} [CommRing F] (u v : F)
    (nd : ∀ a b : F, a*b = 0 → a = 0 ∨ b = 0)
    (hu : u ≠ 1) (hv : v = u*(1-u)) (h : u*v = u-1) : u*u+1=0 := by
  have h1 : (1-u)*(u*u+1)=0 := by grind
  rcases nd _ _ h1 with h2 | h2
  · exfalso; apply hu; grind
  · exact h2

theorem ny_root {F : Type} [CommRing F] (u : F) (h : u*u+1=0)
    (h2 : (2:F) ≠ 0) : u ≠ 0 ∧ u ≠ 1 ∧ u ≠ -1 := by grind

def pairlist (l : List Nat) : List (Nat × Nat) :=
  l.flatMap (fun a => (l.filter (fun b => a < b)).map (fun b => (a,b)))

def degree (ls : List (List Nat)) (a : Nat) := (ls.filter (fun l => l.contains a)).length

def closureStep (ls : List (List Nat)) (s : List Nat) :=
  s ++ ((ls.filter (fun l => (l.filter (fun x => s.contains x)).length >= 2)).flatten)

def closure (ls : List (List Nat)) (s : List Nat) : Nat → List Nat
  | 0 => s
  | n+1 => closureStep ls (closure ls s n)

def fsLines : List (List Nat) := [[0,4,8],[0,5,6],[1,4,7],[1,5,8],[2,5,7],[2,6,8],[3,4,6],[3,7,8],[0,1,2,3]]

theorem fs_linear : (fsLines.flatMap pairlist).Nodup := by decide

theorem fs_peel : fsLines.all (fun l => l.any (fun a => degree fsLines a == 3)) = true := by decide

theorem fs_span : (List.range 9).all (fun i => (closure fsLines [0, 6, 8] 8).contains i) = true := by decide

def fsPoint {F : Type} [CommRing F] (u : F) (i : Nat) : F × F × F :=
  match i with
  | 0 => (1,0,0)
  | 1 => (1,-u,u)
  | 2 => (0,1,-1)
  | 3 => (1,1,-1)
  | 4 => (1,0,-1)
  | 5 => (1,-u,0)
  | 6 => (0,1,0)
  | 7 => (1,1,-u-1)
  | _ => (0,0,1)

theorem fs_det_012 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 1) (fsPoint u 2) = 0 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_013 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 1) (fsPoint u 3) = 0 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_014 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 1) (fsPoint u 4) = u := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_015 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 1) (fsPoint u 5) = u+1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_016 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 1) (fsPoint u 6) = -u := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_017 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 1) (fsPoint u 7) = u+1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_018 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 1) (fsPoint u 8) = -u := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_023 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 2) (fsPoint u 3) = 0 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_024 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 2) (fsPoint u 4) = -1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_025 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 2) (fsPoint u 5) = -u := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_026 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 2) (fsPoint u 6) = 1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_027 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 2) (fsPoint u 7) = -u := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_028 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 2) (fsPoint u 8) = 1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_034 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 3) (fsPoint u 4) = -1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_035 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 3) (fsPoint u 5) = -u := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_036 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 3) (fsPoint u 6) = 1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_037 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 3) (fsPoint u 7) = -u := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_038 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 3) (fsPoint u 8) = 1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_045 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 4) (fsPoint u 5) = -u := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_046 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 4) (fsPoint u 6) = 1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_047 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 4) (fsPoint u 7) = 1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_048 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 4) (fsPoint u 8) = 0 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_056 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 5) (fsPoint u 6) = 0 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_057 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 5) (fsPoint u 7) = 2*u+1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_058 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 5) (fsPoint u 8) = -u := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_067 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 6) (fsPoint u 7) = -u-1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_068 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 6) (fsPoint u 8) = 1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_078 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 0) (fsPoint u 7) (fsPoint u 8) = 1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_123 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 1) (fsPoint u 2) (fsPoint u 3) = 0 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_124 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 1) (fsPoint u 2) (fsPoint u 4) = -1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_125 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 1) (fsPoint u 2) (fsPoint u 5) = -u := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_126 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 1) (fsPoint u 2) (fsPoint u 6) = 1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_127 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 1) (fsPoint u 2) (fsPoint u 7) = -u := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_128 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 1) (fsPoint u 2) (fsPoint u 8) = 1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_134 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 1) (fsPoint u 3) (fsPoint u 4) = -u-1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_135 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 1) (fsPoint u 3) (fsPoint u 5) = -2*u-1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_136 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 1) (fsPoint u 3) (fsPoint u 6) = u+1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_137 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 1) (fsPoint u 3) (fsPoint u 7) = -2*u-1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_138 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 1) (fsPoint u 3) (fsPoint u 8) = u+1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_145 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 1) (fsPoint u 4) (fsPoint u 5) = -u-1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_146 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 1) (fsPoint u 4) (fsPoint u 6) = u+1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_147 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 1) (fsPoint u 4) (fsPoint u 7) = 0 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_148 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 1) (fsPoint u 4) (fsPoint u 8) = u := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_156 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 1) (fsPoint u 5) (fsPoint u 6) = u := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_157 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 1) (fsPoint u 5) (fsPoint u 7) = 2*u+1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_158 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 1) (fsPoint u 5) (fsPoint u 8) = 0 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_167 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 1) (fsPoint u 6) (fsPoint u 7) = -2*u-1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_168 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 1) (fsPoint u 6) (fsPoint u 8) = 1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_178 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 1) (fsPoint u 7) (fsPoint u 8) = u+1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_234 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 2) (fsPoint u 3) (fsPoint u 4) = 1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_235 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 2) (fsPoint u 3) (fsPoint u 5) = u := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_236 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 2) (fsPoint u 3) (fsPoint u 6) = -1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_237 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 2) (fsPoint u 3) (fsPoint u 7) = u := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_238 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 2) (fsPoint u 3) (fsPoint u 8) = -1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_245 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 2) (fsPoint u 4) (fsPoint u 5) = u-1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_246 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 2) (fsPoint u 4) (fsPoint u 6) = -1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_247 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 2) (fsPoint u 4) (fsPoint u 7) = u-1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_248 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 2) (fsPoint u 4) (fsPoint u 8) = -1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_256 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 2) (fsPoint u 5) (fsPoint u 6) = -1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_257 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 2) (fsPoint u 5) (fsPoint u 7) = 0 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_258 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 2) (fsPoint u 5) (fsPoint u 8) = -1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_267 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 2) (fsPoint u 6) (fsPoint u 7) = 1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_268 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 2) (fsPoint u 6) (fsPoint u 8) = 0 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_278 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 2) (fsPoint u 7) (fsPoint u 8) = -1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_345 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 3) (fsPoint u 4) (fsPoint u 5) = -1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_346 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 3) (fsPoint u 4) (fsPoint u 6) = 0 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_347 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 3) (fsPoint u 4) (fsPoint u 7) = u := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_348 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 3) (fsPoint u 4) (fsPoint u 8) = -1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_356 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 3) (fsPoint u 5) (fsPoint u 6) = -1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_357 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 3) (fsPoint u 5) (fsPoint u 7) = 2*u+1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_358 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 3) (fsPoint u 5) (fsPoint u 8) = -u-1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_367 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 3) (fsPoint u 6) (fsPoint u 7) = -u := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_368 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 3) (fsPoint u 6) (fsPoint u 8) = 1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_378 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 3) (fsPoint u 7) (fsPoint u 8) = 0 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_456 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 4) (fsPoint u 5) (fsPoint u 6) = -1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_457 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 4) (fsPoint u 5) (fsPoint u 7) = u := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_458 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 4) (fsPoint u 5) (fsPoint u 8) = -u := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_467 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 4) (fsPoint u 6) (fsPoint u 7) = -u := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_468 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 4) (fsPoint u 6) (fsPoint u 8) = 1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_478 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 4) (fsPoint u 7) (fsPoint u 8) = 1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_567 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 5) (fsPoint u 6) (fsPoint u 7) = -u-1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_568 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 5) (fsPoint u 6) (fsPoint u 8) = 1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_578 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 5) (fsPoint u 7) (fsPoint u 8) = u+1 := by
  simp [det,fsPoint]
  <;> grind

theorem fs_det_678 {F : Type} [CommRing F] (u : F) (_h : u^2-u-1=0) :
    det (fsPoint u 6) (fsPoint u 7) (fsPoint u 8) = -1 := by
  simp [det,fsPoint]
  <;> grind

def nyLines : List (List Nat) := [[0,1,6],[0,2,4],[0,3,8],[0,5,7],[1,3,5],[1,7,8],[2,3,6],[2,5,8],[3,4,7],[4,5,6]]

theorem ny_linear : (nyLines.flatMap pairlist).Nodup := by decide

theorem ny_peel : nyLines.all (fun l => l.any (fun a => degree nyLines a == 3)) = true := by decide

theorem ny_span : (List.range 9).all (fun i => (closure nyLines [0, 1, 2] 8).contains i) = true := by decide

def nyPoint {F : Type} [CommRing F] (u : F) (i : Nat) : F × F × F :=
  match i with
  | 0 => (1,0,0)
  | 1 => (0,1,0)
  | 2 => (1,0,-1)
  | 3 => (0,1,-1)
  | 4 => (1,0,-u)
  | 5 => (0,1,-u)
  | 6 => (1,-1,0)
  | 7 => (u-1,u,1)
  | _ => (1-u,1,-1)

theorem ny_det_012 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 1) (nyPoint u 2) = -1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_013 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 1) (nyPoint u 3) = -1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_014 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 1) (nyPoint u 4) = -u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_015 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 1) (nyPoint u 5) = -u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_016 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 1) (nyPoint u 6) = 0 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_017 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 1) (nyPoint u 7) = 1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_018 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 1) (nyPoint u 8) = -1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_023 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 2) (nyPoint u 3) = 1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_024 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 2) (nyPoint u 4) = 0 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_025 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 2) (nyPoint u 5) = 1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_026 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 2) (nyPoint u 6) = -1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_027 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 2) (nyPoint u 7) = u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_028 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 2) (nyPoint u 8) = 1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_034 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 3) (nyPoint u 4) = -u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_035 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 3) (nyPoint u 5) = 1-u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_036 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 3) (nyPoint u 6) = -1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_037 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 3) (nyPoint u 7) = u+1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_038 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 3) (nyPoint u 8) = 0 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_045 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 4) (nyPoint u 5) = u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_046 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 4) (nyPoint u 6) = -u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_047 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 4) (nyPoint u 7) = -1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_048 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 4) (nyPoint u 8) = u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_056 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 5) (nyPoint u 6) = -u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_057 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 5) (nyPoint u 7) = 0 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_058 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 5) (nyPoint u 8) = u-1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_067 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 6) (nyPoint u 7) = -1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_068 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 6) (nyPoint u 8) = 1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_078 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 0) (nyPoint u 7) (nyPoint u 8) = -u-1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_123 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 1) (nyPoint u 2) (nyPoint u 3) = 1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_124 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 1) (nyPoint u 2) (nyPoint u 4) = u-1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_125 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 1) (nyPoint u 2) (nyPoint u 5) = u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_126 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 1) (nyPoint u 2) (nyPoint u 6) = -1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_127 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 1) (nyPoint u 2) (nyPoint u 7) = -u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_128 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 1) (nyPoint u 2) (nyPoint u 8) = u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_134 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 1) (nyPoint u 3) (nyPoint u 4) = -1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_135 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 1) (nyPoint u 3) (nyPoint u 5) = 0 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_136 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 1) (nyPoint u 3) (nyPoint u 6) = -1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_137 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 1) (nyPoint u 3) (nyPoint u 7) = 1-u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_138 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 1) (nyPoint u 3) (nyPoint u 8) = u-1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_145 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 1) (nyPoint u 4) (nyPoint u 5) = u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_146 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 1) (nyPoint u 4) (nyPoint u 6) = -u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_147 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 1) (nyPoint u 4) (nyPoint u 7) = u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_148 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 1) (nyPoint u 4) (nyPoint u 8) = -u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_156 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 1) (nyPoint u 5) (nyPoint u 6) = -u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_157 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 1) (nyPoint u 5) (nyPoint u 7) = u+1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_158 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 1) (nyPoint u 5) (nyPoint u 8) = -u-1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_167 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 1) (nyPoint u 6) (nyPoint u 7) = -1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_168 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 1) (nyPoint u 6) (nyPoint u 8) = 1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_178 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 1) (nyPoint u 7) (nyPoint u 8) = 0 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_234 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 2) (nyPoint u 3) (nyPoint u 4) = 1-u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_235 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 2) (nyPoint u 3) (nyPoint u 5) = 1-u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_236 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 2) (nyPoint u 3) (nyPoint u 6) = 0 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_237 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 2) (nyPoint u 3) (nyPoint u 7) = 2*u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_238 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 2) (nyPoint u 3) (nyPoint u 8) = 1-u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_245 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 2) (nyPoint u 4) (nyPoint u 5) = u-1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_246 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 2) (nyPoint u 4) (nyPoint u 6) = 1-u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_247 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 2) (nyPoint u 4) (nyPoint u 7) = -u-1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_248 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 2) (nyPoint u 4) (nyPoint u 8) = u-1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_256 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 2) (nyPoint u 5) (nyPoint u 6) = 1-u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_257 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 2) (nyPoint u 5) (nyPoint u 7) = u-1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_258 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 2) (nyPoint u 5) (nyPoint u 8) = 0 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_267 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 2) (nyPoint u 6) (nyPoint u 7) = -2*u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_268 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 2) (nyPoint u 6) (nyPoint u 8) = u-1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_278 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 2) (nyPoint u 7) (nyPoint u 8) = 1-u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_345 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 3) (nyPoint u 4) (nyPoint u 5) = u-1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_346 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 3) (nyPoint u 4) (nyPoint u 6) = 1-u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_347 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 3) (nyPoint u 4) (nyPoint u 7) = 0 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_348 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 3) (nyPoint u 4) (nyPoint u 8) = -u-1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_356 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 3) (nyPoint u 5) (nyPoint u 6) = 1-u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_357 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 3) (nyPoint u 5) (nyPoint u 7) = 2*u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_358 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 3) (nyPoint u 5) (nyPoint u 8) = -2*u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_367 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 3) (nyPoint u 6) (nyPoint u 7) = -2*u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_368 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 3) (nyPoint u 6) (nyPoint u 8) = u-1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_378 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 3) (nyPoint u 7) (nyPoint u 8) = 2 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_456 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 4) (nyPoint u 5) (nyPoint u 6) = 0 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_457 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 4) (nyPoint u 5) (nyPoint u 7) = -u-1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_458 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 4) (nyPoint u 5) (nyPoint u 8) = 2*u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_467 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 4) (nyPoint u 6) (nyPoint u 7) = u+1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_468 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 4) (nyPoint u 6) (nyPoint u 8) = -2*u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_478 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 4) (nyPoint u 7) (nyPoint u 8) = u-1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_567 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 5) (nyPoint u 6) (nyPoint u 7) = u+1 := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_568 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 5) (nyPoint u 6) (nyPoint u 8) = -2*u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_578 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 5) (nyPoint u 7) (nyPoint u 8) = 2*u := by
  simp [det,nyPoint]
  <;> grind

theorem ny_det_678 {F : Type} [CommRing F] (u : F) (_h : u^2+1=0) :
    det (nyPoint u 6) (nyPoint u 7) (nyPoint u 8) = -u-1 := by
  simp [det,nyPoint]
  <;> grind

#print axioms fs_parameter
#print axioms fs_root
#print axioms ny_parameter
#print axioms ny_root
#print axioms fs_linear
#print axioms fs_peel
#print axioms fs_span
#print axioms fs_det_012
#print axioms fs_det_013
#print axioms fs_det_014
#print axioms fs_det_015
#print axioms fs_det_016
#print axioms fs_det_017
#print axioms fs_det_018
#print axioms fs_det_023
#print axioms fs_det_024
#print axioms fs_det_025
#print axioms fs_det_026
#print axioms fs_det_027
#print axioms fs_det_028
#print axioms fs_det_034
#print axioms fs_det_035
#print axioms fs_det_036
#print axioms fs_det_037
#print axioms fs_det_038
#print axioms fs_det_045
#print axioms fs_det_046
#print axioms fs_det_047
#print axioms fs_det_048
#print axioms fs_det_056
#print axioms fs_det_057
#print axioms fs_det_058
#print axioms fs_det_067
#print axioms fs_det_068
#print axioms fs_det_078
#print axioms fs_det_123
#print axioms fs_det_124
#print axioms fs_det_125
#print axioms fs_det_126
#print axioms fs_det_127
#print axioms fs_det_128
#print axioms fs_det_134
#print axioms fs_det_135
#print axioms fs_det_136
#print axioms fs_det_137
#print axioms fs_det_138
#print axioms fs_det_145
#print axioms fs_det_146
#print axioms fs_det_147
#print axioms fs_det_148
#print axioms fs_det_156
#print axioms fs_det_157
#print axioms fs_det_158
#print axioms fs_det_167
#print axioms fs_det_168
#print axioms fs_det_178
#print axioms fs_det_234
#print axioms fs_det_235
#print axioms fs_det_236
#print axioms fs_det_237
#print axioms fs_det_238
#print axioms fs_det_245
#print axioms fs_det_246
#print axioms fs_det_247
#print axioms fs_det_248
#print axioms fs_det_256
#print axioms fs_det_257
#print axioms fs_det_258
#print axioms fs_det_267
#print axioms fs_det_268
#print axioms fs_det_278
#print axioms fs_det_345
#print axioms fs_det_346
#print axioms fs_det_347
#print axioms fs_det_348
#print axioms fs_det_356
#print axioms fs_det_357
#print axioms fs_det_358
#print axioms fs_det_367
#print axioms fs_det_368
#print axioms fs_det_378
#print axioms fs_det_456
#print axioms fs_det_457
#print axioms fs_det_458
#print axioms fs_det_467
#print axioms fs_det_468
#print axioms fs_det_478
#print axioms fs_det_567
#print axioms fs_det_568
#print axioms fs_det_578
#print axioms fs_det_678
#print axioms ny_linear
#print axioms ny_peel
#print axioms ny_span
#print axioms ny_det_012
#print axioms ny_det_013
#print axioms ny_det_014
#print axioms ny_det_015
#print axioms ny_det_016
#print axioms ny_det_017
#print axioms ny_det_018
#print axioms ny_det_023
#print axioms ny_det_024
#print axioms ny_det_025
#print axioms ny_det_026
#print axioms ny_det_027
#print axioms ny_det_028
#print axioms ny_det_034
#print axioms ny_det_035
#print axioms ny_det_036
#print axioms ny_det_037
#print axioms ny_det_038
#print axioms ny_det_045
#print axioms ny_det_046
#print axioms ny_det_047
#print axioms ny_det_048
#print axioms ny_det_056
#print axioms ny_det_057
#print axioms ny_det_058
#print axioms ny_det_067
#print axioms ny_det_068
#print axioms ny_det_078
#print axioms ny_det_123
#print axioms ny_det_124
#print axioms ny_det_125
#print axioms ny_det_126
#print axioms ny_det_127
#print axioms ny_det_128
#print axioms ny_det_134
#print axioms ny_det_135
#print axioms ny_det_136
#print axioms ny_det_137
#print axioms ny_det_138
#print axioms ny_det_145
#print axioms ny_det_146
#print axioms ny_det_147
#print axioms ny_det_148
#print axioms ny_det_156
#print axioms ny_det_157
#print axioms ny_det_158
#print axioms ny_det_167
#print axioms ny_det_168
#print axioms ny_det_178
#print axioms ny_det_234
#print axioms ny_det_235
#print axioms ny_det_236
#print axioms ny_det_237
#print axioms ny_det_238
#print axioms ny_det_245
#print axioms ny_det_246
#print axioms ny_det_247
#print axioms ny_det_248
#print axioms ny_det_256
#print axioms ny_det_257
#print axioms ny_det_258
#print axioms ny_det_267
#print axioms ny_det_268
#print axioms ny_det_278
#print axioms ny_det_345
#print axioms ny_det_346
#print axioms ny_det_347
#print axioms ny_det_348
#print axioms ny_det_356
#print axioms ny_det_357
#print axioms ny_det_358
#print axioms ny_det_367
#print axioms ny_det_368
#print axioms ny_det_378
#print axioms ny_det_456
#print axioms ny_det_457
#print axioms ny_det_458
#print axioms ny_det_467
#print axioms ny_det_468
#print axioms ny_det_478
#print axioms ny_det_567
#print axioms ny_det_568
#print axioms ny_det_578
#print axioms ny_det_678
end NinePoint48
