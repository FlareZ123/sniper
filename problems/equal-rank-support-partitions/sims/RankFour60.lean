import Std
namespace RankFour60
abbrev Vec := Int × Int × Int × Int

def dot (a v : Vec) : Int := a.1*v.1 + a.2.1*v.2.1 + a.2.2.1*v.2.2.1 + a.2.2.2*v.2.2.2

def cube : List Vec := [
 (0,0,0,1),(0,0,1,0),(0,0,1,1),(0,1,0,0),(0,1,0,1),(0,1,1,0),(0,1,1,1),
 (1,0,0,0),(1,0,0,1),(1,0,1,0),(1,0,1,1),(1,1,0,0),(1,1,0,1),(1,1,1,0),(1,1,1,1)]

def covers : List (Vec × Vec) := [
 ((1,0,0,-1),(1,0,0,0)),
 ((0,0,0,1),(0,0,1,0)),
 ((1,0,-1,0),(1,0,0,-1)),
 ((0,0,1,-1),(1,1,-1,-1)),
 ((1,-1,0,0),(1,1,-1,0)),
 ((0,0,1,0),(0,1,-1,1)),
 ((0,0,0,1),(1,0,1,-1))]

def exceptional (a : Vec) (q : Int) : Bool :=
 a == (0,0,0,0) || a == (0,0,0,q) || a == (-q,q,q,q) || a == (-q,-q,q,q)

def compat (a : Vec) (q : Int) (v : Vec) : Bool := dot a v == 0 || dot a v == q

def inCover (p : Vec × Vec) (v : Vec) : Bool := dot p.1 v == 0 || dot p.2 v == 0

def coverValid (a : Vec) (q : Int) (p : Vec × Vec) : Bool :=
 (p.1 != (0,0,0,0)) && (p.2 != (0,0,0,0)) && cube.all (fun v => !compat a q v || inCover p v)

def classified (a : Vec) (q : Int) : Bool := exceptional a q || covers.any (coverValid a q)

def coeffs : List Int := [-3,-2,-1,0,1,2,3]
def denoms : List Int := [1,2,3]
def checkSlice (a q : Int) : Bool := coeffs.all fun b => coeffs.all fun c => coeffs.all fun d =>
 if a ≤ b ∧ b ≤ c ∧ c ≤ d then classified (a,b,c,d) q else true

set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem slice_0_1 : checkSlice (-3) 1 = true := by decide
theorem slice_0_2 : checkSlice (-3) 2 = true := by decide
theorem slice_0_3 : checkSlice (-3) 3 = true := by decide
theorem slice_1_1 : checkSlice (-2) 1 = true := by decide
theorem slice_1_2 : checkSlice (-2) 2 = true := by decide
theorem slice_1_3 : checkSlice (-2) 3 = true := by decide
theorem slice_2_1 : checkSlice (-1) 1 = true := by decide
theorem slice_2_2 : checkSlice (-1) 2 = true := by decide
theorem slice_2_3 : checkSlice (-1) 3 = true := by decide
theorem slice_3_1 : checkSlice (0) 1 = true := by decide
theorem slice_3_2 : checkSlice (0) 2 = true := by decide
theorem slice_3_3 : checkSlice (0) 3 = true := by decide
theorem slice_4_1 : checkSlice (1) 1 = true := by decide
theorem slice_4_2 : checkSlice (1) 2 = true := by decide
theorem slice_4_3 : checkSlice (1) 3 = true := by decide
theorem slice_5_1 : checkSlice (2) 1 = true := by decide
theorem slice_5_2 : checkSlice (2) 2 = true := by decide
theorem slice_5_3 : checkSlice (2) 3 = true := by decide
theorem slice_6_1 : checkSlice (3) 1 = true := by decide
theorem slice_6_2 : checkSlice (3) 2 = true := by decide
theorem slice_6_3 : checkSlice (3) 3 = true := by decide
theorem allSlices : coeffs.all (fun a => denoms.all (checkSlice a)) = true := by
  simp [coeffs, denoms, slice_0_1, slice_0_2, slice_0_3, slice_1_1, slice_1_2, slice_1_3, slice_2_1, slice_2_2, slice_2_3, slice_3_1, slice_3_2, slice_3_3, slice_4_1, slice_4_2, slice_4_3, slice_5_1, slice_5_2, slice_5_3, slice_6_1, slice_6_2, slice_6_3]

theorem cube_complete (v : Vec)
    (h1 : v.1 = 0 ∨ v.1 = 1) (h2 : v.2.1 = 0 ∨ v.2.1 = 1)
    (h3 : v.2.2.1 = 0 ∨ v.2.2.1 = 1) (h4 : v.2.2.2 = 0 ∨ v.2.2.2 = 1)
    (hn : v ≠ (0,0,0,0)) : v ∈ cube := by
  rcases v with ⟨a,b,c,d⟩
  rcases h1 with h1|h1 <;> rcases h2 with h2|h2 <;> rcases h3 with h3|h3 <;> rcases h4 with h4|h4 <;>
    simp_all [cube]

theorem classified_sound (a : Vec) (q : Int) (h : classified a q = true) :
  (a = (0,0,0,0) ∨ a = (0,0,0,q) ∨ a = (-q,q,q,q) ∨ a = (-q,-q,q,q)) ∨
  ∃ p : Vec × Vec, p ∈ covers ∧ p.1 ≠ (0,0,0,0) ∧ p.2 ≠ (0,0,0,0) ∧
    ∀ v ∈ cube, (dot a v = 0 ∨ dot a v = q) → (dot p.1 v = 0 ∨ dot p.2 v = 0) := by
  simp only [classified, Bool.or_eq_true] at h
  rcases h with he|hc
  · left
    simpa [exceptional, Bool.or_eq_true, beq_iff_eq, or_assoc] using he
  · right
    obtain ⟨p,hp,hv⟩ := List.any_eq_true.mp hc
    simp only [coverValid, Bool.and_eq_true, bne_iff_ne] at hv
    refine ⟨p,hp,hv.1.1,hv.1.2,?_⟩
    intro v hmem hd
    have hrow := List.all_eq_true.mp hv.2 v hmem
    have hh : compat a q v = true := by simpa [compat, Bool.or_eq_true] using hd
    simpa [hh, inCover, Bool.or_eq_true] using hrow

theorem finiteClassification (a b c d q : Int)
    (ha : a ∈ coeffs) (hb : b ∈ coeffs) (hc : c ∈ coeffs) (hd : d ∈ coeffs)
    (hq : q ∈ denoms) (hab : a ≤ b) (hbc : b ≤ c) (hcd : c ≤ d) :
  ((a,b,c,d) = (0,0,0,0) ∨ (a,b,c,d) = (0,0,0,q) ∨ (a,b,c,d) = (-q,q,q,q) ∨ (a,b,c,d) = (-q,-q,q,q)) ∨
  ∃ p : Vec × Vec, p ∈ covers ∧ p.1 ≠ (0,0,0,0) ∧ p.2 ≠ (0,0,0,0) ∧
    ∀ v ∈ cube, (dot (a,b,c,d) v = 0 ∨ dot (a,b,c,d) v = q) → (dot p.1 v = 0 ∨ dot p.2 v = 0) := by
  have h := List.all_eq_true.mp (List.all_eq_true.mp allSlices a ha) q hq
  unfold checkSlice at h
  have hh := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp h b hb) c hc) d hd
  simp [hab,hbc,hcd] at hh
  exact classified_sound (a,b,c,d) q hh

#print axioms finiteClassification
#print axioms cube_complete
end RankFour60
