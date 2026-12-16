import Std

namespace MacLane48
open Lean.Grind

-- The three constraints remaining after projective frame normalization.
theorem parameter_forced {F : Type} [CommRing F] (u v w : F)
    (h1 : v*w = 1) (h2 : v*(1+u) = 1) (h3 : w*(1+u) = u) :
    w = 1+u ∧ u*u+u+1 = 0 ∧ v = -u := by
  have hw : w = 1+u := by
    calc
      w = w * (v * (1+u)) := by rw [h2]; grind
      _ = (v*w)*(1+u) := by grind
      _ = 1+u := by rw [h1]; grind
  have hu : u*u+u+1 = 0 := by rw [hw] at h3; grind
  have hv : v = -u := by
    have hinv : (-u)*(1+u) = 1 := by grind
    calc
      v = v*((-u)*(1+u)) := by rw [hinv]; grind
      _ = (-u)*(v*(1+u)) := by grind
      _ = -u := by rw [h2]; grind
  exact ⟨hw,hu,hv⟩

theorem parameter_converse {F : Type} [CommRing F] (u : F)
    (h : u*u+u+1 = 0) :
    (-u)*(1+u) = 1 ∧ (1+u)*(1+u) = u := by grind

theorem root_nondegenerate {F : Type} [CommRing F] (u : F)
    (h : u*u+u+1 = 0) (hne : (0:F) ≠ 1) :
    u ≠ 0 ∧ u ≠ -1 ∧ -u ≠ 0 ∧ -u ≠ 1 ∧ 1+u ≠ 0 ∧ 1+u ≠ 1 := by grind

-- The ordered triples of the affine plane of order 3 with one point deleted.
def lines : List (List Nat) := [[2,3,4],[5,6,7],[0,3,6],[1,4,7],
  [0,2,7],[1,3,5],[1,2,6],[0,4,5]]

def pairs : List (Nat × Nat) := lines.flatMap fun l =>
  match l with
  | [a,b,c] => [(min a b,max a b),(min a c,max a c),(min b c,max b c)]
  | _ => []

theorem incidence_linear : pairs.Nodup := by decide

theorem regular : (List.range 8).all (fun i => (lines.filter (fun l => l.contains i)).length == 3) = true := by decide

-- The frame 0,1,2 spans all other labels under the line-closure rule.
def closeStep (s : List Nat) : List Nat :=
  s ++ ((lines.filter (fun l => (l.filter (fun x => s.contains x)).length >= 2)).flatten)

def spanClosure : List Nat := [0,1,2] |> closeStep |> closeStep |> closeStep |> closeStep

theorem frame_spans : (List.range 8).all (fun i => spanClosure.contains i) = true := by decide

-- Affine normalized representatives; all determinants are checked below.
def point {F : Type} [CommRing F] (u : F) (i : Nat) : F × F × F :=
  match i with
  | 0 => (1,0,0)
  | 1 => (0,1,0)
  | 2 => (0,0,1)
  | 3 => (-u,1,1)
  | 4 => (1,1+u,1)
  | 5 => (-u,1+u,1)
  | 6 => (0,1,1)
  | _ => (1,0,1)

def det {F : Type} [CommRing F] (p q r : F × F × F) : F :=
  p.1*(q.2.1*r.2.2-q.2.2*r.2.1) - p.2.1*(q.1*r.2.2-q.2.2*r.1) + p.2.2*(q.1*r.2.1-q.2.1*r.1)

theorem det_012 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 0) (point u 1) (point u 2) = 1 := by
  simp [det,point]
  <;> grind

theorem det_013 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 0) (point u 1) (point u 3) = 1 := by
  simp [det,point]
  <;> grind

theorem det_014 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 0) (point u 1) (point u 4) = 1 := by
  simp [det,point]
  <;> grind

theorem det_015 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 0) (point u 1) (point u 5) = 1 := by
  simp [det,point]
  <;> grind

theorem det_016 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 0) (point u 1) (point u 6) = 1 := by
  simp [det,point]
  <;> grind

theorem det_017 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 0) (point u 1) (point u 7) = 1 := by
  simp [det,point]
  <;> grind

theorem det_023 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 0) (point u 2) (point u 3) = -1 := by
  simp [det,point]
  <;> grind

theorem det_024 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 0) (point u 2) (point u 4) = -u-1 := by
  simp [det,point]
  <;> grind

theorem det_025 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 0) (point u 2) (point u 5) = -u-1 := by
  simp [det,point]
  <;> grind

theorem det_026 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 0) (point u 2) (point u 6) = -1 := by
  simp [det,point]
  <;> grind

theorem det_027 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 0) (point u 2) (point u 7) = 0 := by
  simp [det,point]
  <;> grind

theorem det_034 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 0) (point u 3) (point u 4) = -u := by
  simp [det,point]
  <;> grind

theorem det_035 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 0) (point u 3) (point u 5) = -u := by
  simp [det,point]
  <;> grind

theorem det_036 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 0) (point u 3) (point u 6) = 0 := by
  simp [det,point]
  <;> grind

theorem det_037 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 0) (point u 3) (point u 7) = 1 := by
  simp [det,point]
  <;> grind

theorem det_045 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 0) (point u 4) (point u 5) = 0 := by
  simp [det,point]
  <;> grind

theorem det_046 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 0) (point u 4) (point u 6) = u := by
  simp [det,point]
  <;> grind

theorem det_047 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 0) (point u 4) (point u 7) = u+1 := by
  simp [det,point]
  <;> grind

theorem det_056 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 0) (point u 5) (point u 6) = u := by
  simp [det,point]
  <;> grind

theorem det_057 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 0) (point u 5) (point u 7) = u+1 := by
  simp [det,point]
  <;> grind

theorem det_067 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 0) (point u 6) (point u 7) = 1 := by
  simp [det,point]
  <;> grind

theorem det_123 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 1) (point u 2) (point u 3) = -u := by
  simp [det,point]
  <;> grind

theorem det_124 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 1) (point u 2) (point u 4) = 1 := by
  simp [det,point]
  <;> grind

theorem det_125 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 1) (point u 2) (point u 5) = -u := by
  simp [det,point]
  <;> grind

theorem det_126 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 1) (point u 2) (point u 6) = 0 := by
  simp [det,point]
  <;> grind

theorem det_127 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 1) (point u 2) (point u 7) = 1 := by
  simp [det,point]
  <;> grind

theorem det_134 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 1) (point u 3) (point u 4) = u+1 := by
  simp [det,point]
  <;> grind

theorem det_135 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 1) (point u 3) (point u 5) = 0 := by
  simp [det,point]
  <;> grind

theorem det_136 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 1) (point u 3) (point u 6) = u := by
  simp [det,point]
  <;> grind

theorem det_137 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 1) (point u 3) (point u 7) = u+1 := by
  simp [det,point]
  <;> grind

theorem det_145 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 1) (point u 4) (point u 5) = -u-1 := by
  simp [det,point]
  <;> grind

theorem det_146 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 1) (point u 4) (point u 6) = -1 := by
  simp [det,point]
  <;> grind

theorem det_147 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 1) (point u 4) (point u 7) = 0 := by
  simp [det,point]
  <;> grind

theorem det_156 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 1) (point u 5) (point u 6) = u := by
  simp [det,point]
  <;> grind

theorem det_157 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 1) (point u 5) (point u 7) = u+1 := by
  simp [det,point]
  <;> grind

theorem det_167 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 1) (point u 6) (point u 7) = 1 := by
  simp [det,point]
  <;> grind

theorem det_234 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 2) (point u 3) (point u 4) = 0 := by
  simp [det,point]
  <;> grind

theorem det_235 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 2) (point u 3) (point u 5) = u+1 := by
  simp [det,point]
  <;> grind

theorem det_236 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 2) (point u 3) (point u 6) = -u := by
  simp [det,point]
  <;> grind

theorem det_237 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 2) (point u 3) (point u 7) = -1 := by
  simp [det,point]
  <;> grind

theorem det_245 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 2) (point u 4) (point u 5) = u := by
  simp [det,point]
  <;> grind

theorem det_246 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 2) (point u 4) (point u 6) = 1 := by
  simp [det,point]
  <;> grind

theorem det_247 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 2) (point u 4) (point u 7) = -u-1 := by
  simp [det,point]
  <;> grind

theorem det_256 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 2) (point u 5) (point u 6) = -u := by
  simp [det,point]
  <;> grind

theorem det_257 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 2) (point u 5) (point u 7) = -u-1 := by
  simp [det,point]
  <;> grind

theorem det_267 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 2) (point u 6) (point u 7) = -1 := by
  simp [det,point]
  <;> grind

theorem det_345 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 3) (point u 4) (point u 5) = -1 := by
  simp [det,point]
  <;> grind

theorem det_346 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 3) (point u 4) (point u 6) = u+1 := by
  simp [det,point]
  <;> grind

theorem det_347 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 3) (point u 4) (point u 7) = -u := by
  simp [det,point]
  <;> grind

theorem det_356 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 3) (point u 5) (point u 6) = u+1 := by
  simp [det,point]
  <;> grind

theorem det_357 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 3) (point u 5) (point u 7) = 1 := by
  simp [det,point]
  <;> grind

theorem det_367 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 3) (point u 6) (point u 7) = -u := by
  simp [det,point]
  <;> grind

theorem det_456 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 4) (point u 5) (point u 6) = -1 := by
  simp [det,point]
  <;> grind

theorem det_457 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 4) (point u 5) (point u 7) = u := by
  simp [det,point]
  <;> grind

theorem det_467 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 4) (point u 6) (point u 7) = u+1 := by
  simp [det,point]
  <;> grind

theorem det_567 {F : Type} [CommRing F] (u : F) (_h : u*u+u+1=0) :
    det (point u 5) (point u 6) (point u 7) = 0 := by
  simp [det,point]
  <;> grind

#print axioms parameter_forced
#print axioms parameter_converse
#print axioms root_nondegenerate
#print axioms incidence_linear
#print axioms regular
#print axioms frame_spans
#print axioms det_012
#print axioms det_013
#print axioms det_014
#print axioms det_015
#print axioms det_016
#print axioms det_017
#print axioms det_023
#print axioms det_024
#print axioms det_025
#print axioms det_026
#print axioms det_027
#print axioms det_034
#print axioms det_035
#print axioms det_036
#print axioms det_037
#print axioms det_045
#print axioms det_046
#print axioms det_047
#print axioms det_056
#print axioms det_057
#print axioms det_067
#print axioms det_123
#print axioms det_124
#print axioms det_125
#print axioms det_126
#print axioms det_127
#print axioms det_134
#print axioms det_135
#print axioms det_136
#print axioms det_137
#print axioms det_145
#print axioms det_146
#print axioms det_147
#print axioms det_156
#print axioms det_157
#print axioms det_167
#print axioms det_234
#print axioms det_235
#print axioms det_236
#print axioms det_237
#print axioms det_245
#print axioms det_246
#print axioms det_247
#print axioms det_256
#print axioms det_257
#print axioms det_267
#print axioms det_345
#print axioms det_346
#print axioms det_347
#print axioms det_356
#print axioms det_357
#print axioms det_367
#print axioms det_456
#print axioms det_457
#print axioms det_467
#print axioms det_567

end MacLane48
