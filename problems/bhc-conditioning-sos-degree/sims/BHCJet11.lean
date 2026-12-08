import Std

namespace BHCJet11
open Lean.Grind Std
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option maxHeartbeats 1000000

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- Truncation modulo all monomials of total degree >= 3.
structure Jet (R : Type) where
  v : R
  x : R
  y : R
  xx : R
  xy : R
  yy : R

def zeroJet : Jet R := ⟨0,0,0,0,0,0⟩
def plus (p q : Jet R) : Jet R :=
  ⟨p.v+q.v,p.x+q.x,p.y+q.y,p.xx+q.xx,p.xy+q.xy,p.yy+q.yy⟩
def times (p q : Jet R) : Jet R :=
  ⟨p.v*q.v,p.v*q.x+p.x*q.v,p.v*q.y+p.y*q.v,
   p.v*q.xx+p.x*q.x+p.xx*q.v,
   p.v*q.xy+p.x*q.y+p.y*q.x+p.xy*q.v,
   p.v*q.yy+p.y*q.y+p.yy*q.v⟩
def xJet : Jet R := ⟨0,1,0,0,0,0⟩
def yJet : Jet R := ⟨0,0,1,0,0,0⟩
def mxJet : Jet R := ⟨1,-1,0,0,0,0⟩
def myJet : Jet R := ⟨1,0,-1,0,0,0⟩
def xyJet : Jet R := ⟨0,0,0,0,1,0⟩

-- The coefficient of a finite sum of squares; no bound on number of factors.
def dot : List (Jet R) → (Jet R → R) → (Jet R → R) → R
  | [], _, _ => 0
  | p::ps, f, g => f p*g p + dot ps f g

def sqsum (ps : List (Jet R)) (f : Jet R → R) : R := dot ps f f

theorem sq_nonneg (a : R) : 0 ≤ a*a := by
  by_cases ha : 0 ≤ a
  · exact OrderedRing.mul_nonneg ha ha
  · have hn : 0 ≤ -a := by grind
    have h := OrderedRing.mul_nonneg hn hn
    grind

theorem sq_pos (a : R) (ha : a ≠ 0) : 0 < a*a := by
  by_cases hp : 0 < a
  · exact OrderedRing.mul_pos hp hp
  · have hn : 0 < -a := by grind
    have h := OrderedRing.mul_pos hn hn
    grind

theorem sqsum_nonneg (ps : List (Jet R)) (f : Jet R → R) : 0 ≤ sqsum ps f := by
  induction ps with
  | nil => simp [sqsum,dot] <;> grind
  | cons p ps ih =>
    have hp := sq_nonneg (f p)
    simp [sqsum,dot] at *
    grind

theorem dot_zero_left (ps : List (Jet R)) (f g : Jet R → R)
    (h : sqsum ps f = 0) : dot ps f g = 0 := by
  induction ps with
  | nil => simp [dot]
  | cons p ps ih =>
    have hs := sqsum_nonneg ps f
    have hp := sq_nonneg (f p)
    have he : f p*f p + sqsum ps f = 0 := by simpa [sqsum,dot] using h
    have htail : sqsum ps f = 0 := by grind
    have hz : f p = 0 := by
      by_cases hn : f p = 0
      · exact hn
      · have hh := sq_pos (f p) hn
        grind
    simp [dot,hz,ih htail] <;> grind

theorem dot_comm (ps : List (Jet R)) (f g : Jet R → R) : dot ps f g = dot ps g f := by
  induction ps with
  | nil => simp [dot]
  | cons p ps ih => simp [dot,ih]; grind

theorem dot_zero_right (ps : List (Jet R)) (f g : Jet R → R)
    (h : sqsum ps g = 0) : dot ps f g = 0 := by
  rw [dot_comm]
  exact dot_zero_left ps g f h

def sos (ps : List (Jet R)) : Jet R :=
  ⟨sqsum ps Jet.v, 2*dot ps Jet.v Jet.x, 2*dot ps Jet.v Jet.y,
   sqsum ps Jet.x+2*dot ps Jet.v Jet.xx,
   2*dot ps Jet.x Jet.y+2*dot ps Jet.v Jet.xy,
   sqsum ps Jet.y+2*dot ps Jet.v Jet.yy⟩

def squares : List (Jet R) → Jet R
  | [] => zeroJet
  | p::ps => plus (times p p) (squares ps)

theorem sos_exact (ps : List (Jet R)) : squares ps = sos ps := by
  induction ps with
  | nil => simp [squares,zeroJet,sos,sqsum,dot]; grind
  | cons p ps ih =>
    rw [squares,ih]
    simp [plus,times,sos,sqsum,dot]
    grind

theorem sos_first_zero (ps : List (Jet R)) (h : (sos ps).v = 0) :
    (sos ps).x = 0 ∧ (sos ps).y = 0 := by
  have hv : sqsum ps Jet.v = 0 := h
  have hx := dot_zero_left ps Jet.v Jet.x hv
  have hy := dot_zero_left ps Jet.v Jet.y hv
  simp [sos,hx,hy] <;> grind

theorem sos_v_nonneg (ps : List (Jet R)) : 0 ≤ (sos ps).v := sqsum_nonneg ps Jet.v

theorem sos_second_of_v_zero (ps : List (Jet R)) (h : (sos ps).v = 0) :
    (sos ps).xx = sqsum ps Jet.x ∧ (sos ps).yy = sqsum ps Jet.y ∧
    (sos ps).xy = 2*dot ps Jet.x Jet.y := by
  have hv : sqsum ps Jet.v = 0 := h
  have hx := dot_zero_left ps Jet.v Jet.xx hv
  have hy := dot_zero_left ps Jet.v Jet.yy hv
  have hxy := dot_zero_left ps Jet.v Jet.xy hv
  simp [sos,hx,hy,hxy] <;> grind

def certificate (p0 p1 p2 p3 p4 : Jet R) : Jet R :=
  plus (plus (plus (plus p0 (times xJet p1)) (times yJet p2))
    (times mxJet p3)) (times myJet p4)

theorem cert_formula (p0 p1 p2 p3 p4 : Jet R) :
    certificate p0 p1 p2 p3 p4 =
      ⟨p0.v+p3.v+p4.v,
       p0.x+p1.v+p3.x-p3.v+p4.x,
       p0.y+p2.v+p3.y+p4.y-p4.v,
       p0.xx+p1.x+p3.xx-p3.x+p4.xx,
       p0.xy+p1.y+p2.x+p3.xy-p3.y+p4.xy-p4.x,
       p0.yy+p2.y+p3.yy+p4.yy-p4.y⟩ := by
  simp [certificate,plus,times,xJet,yJet,mxJet,myJet]
  grind

-- No certificate exists even in the total-degree-two jet quotient.
-- In particular, actual polynomial SOS certificates cannot exist.
theorem no_xy_certificate (q0 q1 q2 q3 q4 : List (Jet R)) :
    certificate (squares q0) (squares q1) (squares q2) (squares q3) (squares q4) ≠ xyJet := by
  intro h
  simp only [sos_exact] at h
  rw [cert_formula] at h
  have hconst := congrArg Jet.v h
  have hx := congrArg Jet.x h
  have hy := congrArg Jet.y h
  have hxx := congrArg Jet.xx h
  have hyy := congrArg Jet.yy h
  have hxy := congrArg Jet.xy h
  simp [xyJet] at hconst hx hy hxx hyy hxy
  have hv0 := sos_v_nonneg q0
  have hv3 := sos_v_nonneg q3
  have hv4 := sos_v_nonneg q4
  have hz0 : (sos q0).v = 0 := by grind
  have hz3 : (sos q3).v = 0 := by grind
  have hz4 : (sos q4).v = 0 := by grind
  have hfirst0 := sos_first_zero q0 hz0
  have hfirst3 := sos_first_zero q3 hz3
  have hfirst4 := sos_first_zero q4 hz4
  have hz1 : (sos q1).v = 0 := by grind
  have hz2 : (sos q2).v = 0 := by grind
  have hfirst1 := sos_first_zero q1 hz1
  have hfirst2 := sos_first_zero q2 hz2
  have hsecond0 := sos_second_of_v_zero q0 hz0
  have hsecond3 := sos_second_of_v_zero q3 hz3
  have hsecond4 := sos_second_of_v_zero q4 hz4
  have hn0 := sqsum_nonneg q0 Jet.x
  have hn3 := sqsum_nonneg q3 Jet.x
  have hn4 := sqsum_nonneg q4 Jet.x
  have hzx0 : sqsum q0 Jet.x = 0 := by grind
  have hzx3 : sqsum q3 Jet.x = 0 := by grind
  have hzx4 : sqsum q4 Jet.x = 0 := by grind
  have hd0 := dot_zero_left q0 Jet.x Jet.y hzx0
  have hd3 := dot_zero_left q3 Jet.x Jet.y hzx3
  have hd4 := dot_zero_left q4 Jet.x Jet.y hzx4
  grind

#print axioms sqsum_nonneg
#print axioms dot_zero_left
#print axioms sos_exact
#print axioms sos_first_zero
#print axioms sos_second_of_v_zero
#print axioms cert_formula
#print axioms no_xy_certificate
end BHCJet11
