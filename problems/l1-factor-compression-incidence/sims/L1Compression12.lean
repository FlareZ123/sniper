import Lean
open Lean.Grind
namespace L1
set_option linter.unusedSectionVars false
set_option maxHeartbeats 1000000
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] [DecidableLE R]
def ab (x : R) : R := if 0 ≤ x then x else -x
theorem ab_nonneg (x : R) : 0 ≤ ab x := by
  unfold ab; split <;> grind
theorem le_ab (x : R) : x ≤ ab x := by
  unfold ab; split <;> grind
theorem neg_le_ab (x : R) : -x ≤ ab x := by
  unfold ab; split <;> grind
theorem ab_of_nonneg {x : R} (h : 0 ≤ x) : ab x = x := if_pos h
theorem ab_of_nonpos {x : R} (h : x ≤ 0) : ab x = -x := by
  unfold ab; split <;> grind
theorem ab_neg (x : R) : ab (-x) = ab x := by
  unfold ab; split <;> split <;> grind
theorem ab_of_bound {x c : R} (h1 : x ≤ c) (h2 : -x ≤ c) : ab x ≤ c := by
  unfold ab; split <;> assumption
theorem ab_triangle (x y : R) : ab (x+y) ≤ ab x + ab y := by
  apply ab_of_bound
  · have h1 := le_ab x; have h2 := le_ab y; grind
  · have h1 := neg_le_ab x; have h2 := neg_le_ab y; grind
theorem ab_mul (x y : R) : ab (x*y) = ab x * ab y := by
  by_cases hx : 0 ≤ x <;> by_cases hy : 0 ≤ y
  · rw [ab_of_nonneg hx,ab_of_nonneg hy,ab_of_nonneg (OrderedRing.mul_nonneg hx hy)]
  · have hy' : y ≤ 0 := by grind
    rw [ab_of_nonneg hx,ab_of_nonpos hy',ab_of_nonpos (OrderedRing.mul_nonpos_of_nonneg_of_nonpos hx hy')]; grind
  · have hx' : x ≤ 0 := by grind
    rw [ab_of_nonpos hx',ab_of_nonneg hy,ab_of_nonpos (OrderedRing.mul_nonpos_of_nonpos_of_nonneg hx' hy)]; grind
  · have hx' : x ≤ 0 := by grind
    have hy' : y ≤ 0 := by grind
    rw [ab_of_nonpos hx',ab_of_nonpos hy',ab_of_nonneg (OrderedRing.mul_nonneg_of_nonpos_of_nonpos hx' hy')]; grind
theorem ab_sub_symm (x y : R) : ab (x-y) = ab (y-x) := by
  have h : x-y = -(y-x) := by grind
  rw [h,ab_neg]
theorem ab_dist_triangle (x y z : R) : ab (x-y) ≤ ab (x-z) + ab (y-z) := by
  have h : x-y=(x-z)+(z-y) := by grind
  rw [h]
  have t := ab_triangle (x-z) (z-y)
  rw [ab_sub_symm z y] at t
  exact t

def diffs (a b c d : R) : R := ab (a-b)+ab (a-c)+ab (a-d)+ab (b-c)+ab (b-d)+ab (c-d)
theorem diff_bound_pair (a b c d : R) : 3*ab (a-b) ≤ diffs a b c d := by
  have h1 := ab_dist_triangle a b c
  have h2 := ab_dist_triangle a b d
  have h3 := ab_nonneg (c-d)
  unfold diffs; grind

theorem diff_swap12 (a b c d : R) : diffs a b c d = diffs b a c d := by
  unfold diffs; rw [ab_sub_symm a b]; grind
theorem diff_swap23 (a b c d : R) : diffs a b c d = diffs a c b d := by
  unfold diffs; rw [ab_sub_symm b c]; grind
theorem diff_swap34 (a b c d : R) : diffs a b c d = diffs a b d c := by
  unfold diffs; rw [ab_sub_symm c d]; grind

theorem diff_bounds (a b c d : R) :
  3*ab (a-b) ≤ diffs a b c d ∧ 3*ab (a-c) ≤ diffs a b c d ∧
  3*ab (a-d) ≤ diffs a b c d ∧ 3*ab (b-c) ≤ diffs a b c d ∧
  3*ab (b-d) ≤ diffs a b c d ∧ 3*ab (c-d) ≤ diffs a b c d := by
  have h1 := diff_bound_pair a b c d
  have h2 := diff_bound_pair a c b d
  rw [← diff_swap23 a b c d] at h2
  have h3 := diff_bound_pair a d b c
  rw [← diff_swap23 a b d c, ← diff_swap34 a b c d] at h3
  have h4 := diff_bound_pair b c a d
  rw [← diff_swap23 b a c d, ← diff_swap12 a b c d] at h4
  have h5 := diff_bound_pair b d a c
  rw [← diff_swap23 b a d c, ← diff_swap34 b a c d, ← diff_swap12 a b c d] at h5
  have h6 := diff_bound_pair c d a b
  rw [← diff_swap23 c a d b, ← diff_swap34 c a b d, ← diff_swap12 a c b d, ← diff_swap23 a b c d] at h6
  exact ⟨h1,h2,h3,h4,h5,h6⟩

-- Choose min and max explicitly, retaining the fact that they are entries.
def min2 (a b : R) : R := if a ≤ b then a else b
def max2 (a b : R) : R := if a ≤ b then b else a
theorem min2_spec (a b : R) : min2 a b ≤ a ∧ min2 a b ≤ b ∧ (min2 a b = a ∨ min2 a b = b) := by
  unfold min2; split <;> grind
theorem max2_spec (a b : R) : a ≤ max2 a b ∧ b ≤ max2 a b ∧ (max2 a b = a ∨ max2 a b = b) := by
  unfold max2; split <;> grind

def min4 (a b c d : R) : R := min2 (min2 a b) (min2 c d)
def max4 (a b c d : R) : R := max2 (max2 a b) (max2 c d)
theorem min4_spec (a b c d : R) : min4 a b c d ≤ a ∧ min4 a b c d ≤ b ∧ min4 a b c d ≤ c ∧ min4 a b c d ≤ d ∧
  (min4 a b c d = a ∨ min4 a b c d = b ∨ min4 a b c d = c ∨ min4 a b c d = d) := by
  have h1 := min2_spec a b; have h2 := min2_spec c d; have h3 := min2_spec (min2 a b) (min2 c d)
  unfold min4; grind
theorem max4_spec (a b c d : R) : a ≤ max4 a b c d ∧ b ≤ max4 a b c d ∧ c ≤ max4 a b c d ∧ d ≤ max4 a b c d ∧
  (max4 a b c d = a ∨ max4 a b c d = b ∨ max4 a b c d = c ∨ max4 a b c d = d) := by
  have h1 := max2_spec a b; have h2 := max2_spec c d; have h3 := max2_spec (max2 a b) (max2 c d)
  unfold max4; grind

theorem range_bound (a b c d : R) : 3*(max4 a b c d - min4 a b c d) ≤ diffs a b c d := by
  obtain ⟨h1,h2,h3,h4,hmin⟩ := min4_spec a b c d
  obtain ⟨h5,h6,h7,h8,hmax⟩ := max4_spec a b c d
  obtain ⟨d1,d2,d3,d4,d5,d6⟩ := diff_bounds a b c d
  have e1 := le_ab (a-b); have e2 := neg_le_ab (a-b)
  have e3 := le_ab (a-c); have e4 := neg_le_ab (a-c)
  have e5 := le_ab (a-d); have e6 := neg_le_ab (a-d)
  have e7 := le_ab (b-c); have e8 := neg_le_ab (b-c)
  have e9 := le_ab (b-d); have e10 := neg_le_ab (b-d)
  have e11 := le_ab (c-d); have e12 := neg_le_ab (c-d)
  have nd : 0 ≤ diffs a b c d := by
    have n := ab_nonneg (a-b); grind
  rcases hmin with hmin|hmin|hmin|hmin <;> rcases hmax with hmax|hmax|hmax|hmax <;> rw [hmin,hmax] <;> grind

theorem centered_term (x u lo hi : R) (hl : lo ≤ u) (hh : u ≤ hi) :
    x*(2*u-hi-lo) ≤ ab x*(hi-lo) := by
  have hab : ab (2*u-hi-lo) ≤ hi-lo := by apply ab_of_bound <;> grind
  have h := OrderedRing.mul_le_mul_of_nonneg_left hab (ab_nonneg x)
  have t := le_ab (x*(2*u-hi-lo))
  rw [ab_mul] at t
  exact Std.le_trans t h

theorem scalar_bound (x1 x2 x3 x4 a b c d : R) (hs : x1+x2+x3+x4=0) (hd : x1*a+x2*b+x3*c+x4*d=1) :
    6 ≤ (ab x1+ab x2+ab x3+ab x4)*diffs a b c d := by
  let lo := min4 a b c d; let hi := max4 a b c d
  obtain ⟨hl1,hl2,hl3,hl4,_⟩ := min4_spec a b c d
  obtain ⟨hh1,hh2,hh3,hh4,_⟩ := max4_spec a b c d
  have h1 := centered_term x1 a lo hi hl1 hh1
  have h2 := centered_term x2 b lo hi hl2 hh2
  have h3 := centered_term x3 c lo hi hl3 hh3
  have h4 := centered_term x4 d lo hi hl4 hh4
  have he : x1*(2*a-hi-lo)+x2*(2*b-hi-lo)+x3*(2*c-hi-lo)+x4*(2*d-hi-lo) = 2 := by grind
  have he2 : ab x1*(hi-lo)+ab x2*(hi-lo)+ab x3*(hi-lo)+ab x4*(hi-lo) = (ab x1+ab x2+ab x3+ab x4)*(hi-lo) := by grind
  have h5 : 2 ≤ (ab x1+ab x2+ab x3+ab x4)*(hi-lo) := by grind
  have hn : 0 ≤ ab x1+ab x2+ab x3+ab x4 := by
    have n1 := ab_nonneg x1; have n2 := ab_nonneg x2; have n3 := ab_nonneg x3; have n4 := ab_nonneg x4; grind
  have h6 := OrderedRing.mul_le_mul_of_nonneg_left (range_bound a b c d) hn
  change (ab x1+ab x2+ab x3+ab x4)*(3*(hi-lo)) ≤ (ab x1+ab x2+ab x3+ab x4)*diffs a b c d at h6
  have h7 : (ab x1+ab x2+ab x3+ab x4)*(3*(hi-lo)) = 3*((ab x1+ab x2+ab x3+ab x4)*(hi-lo)) := by grind
  grind

theorem amgm12 (u v : R) (hu : 0 ≤ u) (hv : 0 ≤ v) (hp : 36 ≤ u*v) : 12 ≤ u+v := by
  have hsq := OrderedRing.sq_nonneg (a := u-v)
  have he : (u+v)^2 = (u-v)^2+4*(u*v) := by grind
  have hbig : 144 ≤ (u+v)^2 := by grind
  apply Classical.byContradiction; intro h
  have hl : u+v < 12 := by grind
  have hnon : 0 ≤ u+v := by grind
  have ha := OrderedRing.mul_le_mul_of_nonneg_left (show u+v ≤ 12 by grind) hnon
  have hb := OrderedRing.mul_lt_mul_of_pos_right hl (show 0 < (12:R) by grind)
  have he2 : (u+v)^2=(u+v)*(u+v) := by grind
  have he3 : (12:R)*12=144 := by grind
  grind

theorem cross12 (a b c d : R) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (h1 : 6 ≤ a*b) (h2 : 6 ≤ c*d) : 12 ≤ a*d+c*b := by
  have h3 := OrderedRing.mul_le_mul_of_nonneg_right h1 (OrderedRing.mul_nonneg hc hd)
  have h4 := OrderedRing.mul_le_mul_of_nonneg_left h2 (show 0 ≤ (6:R) by grind)
  have he : (a*b)*(c*d) = (a*d)*(c*b) := by grind
  have he2 : (6:R)*6=36 := by grind
  have hp : 36 ≤ (a*d)*(c*b) := by grind
  exact amgm12 _ _ (OrderedRing.mul_nonneg ha hd) (OrderedRing.mul_nonneg hc hb) hp

theorem product54 (a b c d e f : R) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d) (he : 0 ≤ e) (hf : 0 ≤ f)
    (h1 : 6 ≤ a*b) (h2 : 6 ≤ c*d) (h3 : 6 ≤ e*f) : 54 ≤ (a+c+e)*(b+d+f) := by
  have p := cross12 a b c d ha hb hc hd h1 h2
  have q := cross12 a b e f ha hb he hf h1 h3
  have r := cross12 c d e f hc hd he hf h2 h3
  have z : (a+c+e)*(b+d+f)=a*b+c*d+e*f+(a*d+c*b)+(a*f+e*b)+(c*f+e*d) := by grind
  grind

#print axioms scalar_bound
#print axioms product54
end L1
open Lean.Grind
namespace L1
set_option maxHeartbeats 2000000
variable {R : Type} [CommRing R]
structure V3 (R : Type) where
  a : R
  b : R
  c : R
structure M3 (R : Type) where
  r1 : V3 R
  r2 : V3 R
  r3 : V3 R

def vzero : V3 R := ⟨0,0,0⟩
def dot (u v : V3 R) : R := u.a*v.a+u.b*v.b+u.c*v.c
def subV (u v : V3 R) : V3 R := ⟨u.a-v.a,u.b-v.b,u.c-v.c⟩
def col1 (A : M3 R) : V3 R := ⟨A.r1.a,A.r2.a,A.r3.a⟩
def col2 (A : M3 R) : V3 R := ⟨A.r1.b,A.r2.b,A.r3.b⟩
def col3 (A : M3 R) : V3 R := ⟨A.r1.c,A.r2.c,A.r3.c⟩
def mv (A : M3 R) (u : V3 R) : V3 R := ⟨dot A.r1 u,dot A.r2 u,dot A.r3 u⟩
def vm (u : V3 R) (A : M3 R) : V3 R := ⟨dot u (col1 A),dot u (col2 A),dot u (col3 A)⟩
def mm (A B : M3 R) : M3 R := ⟨vm A.r1 B,vm A.r2 B,vm A.r3 B⟩
def id3 : M3 R := ⟨⟨1,0,0⟩,⟨0,1,0⟩,⟨0,0,1⟩⟩
def sm (s : R) (A : M3 R) : M3 R :=
  ⟨⟨s*A.r1.a,s*A.r1.b,s*A.r1.c⟩,⟨s*A.r2.a,s*A.r2.b,s*A.r2.c⟩,⟨s*A.r3.a,s*A.r3.b,s*A.r3.c⟩⟩
def det (A : M3 R) : R := A.r1.a*(A.r2.b*A.r3.c-A.r2.c*A.r3.b)-A.r1.b*(A.r2.a*A.r3.c-A.r2.c*A.r3.a)+A.r1.c*(A.r2.a*A.r3.b-A.r2.b*A.r3.a)
def adj (A : M3 R) : M3 R := ⟨
  ⟨A.r2.b*A.r3.c-A.r2.c*A.r3.b,A.r1.c*A.r3.b-A.r1.b*A.r3.c,A.r1.b*A.r2.c-A.r1.c*A.r2.b⟩,
  ⟨A.r2.c*A.r3.a-A.r2.a*A.r3.c,A.r1.a*A.r3.c-A.r1.c*A.r3.a,A.r1.c*A.r2.a-A.r1.a*A.r2.c⟩,
  ⟨A.r2.a*A.r3.b-A.r2.b*A.r3.a,A.r1.b*A.r3.a-A.r1.a*A.r3.b,A.r1.a*A.r2.b-A.r1.b*A.r2.a⟩⟩

theorem det_mul (A B : M3 R) : det (mm A B) = det A * det B := by
  simp [det,mm,vm,dot,col1,col2,col3]
  grind

theorem det_id : det (id3 : M3 R) = 1 := by
  simp [det,id3]; grind

theorem adj_left (A : M3 R) : mm (adj A) A = sm (det A) id3 := by
  simp [mm,vm,dot,col1,col2,col3,adj,det,sm,id3]
  repeat' constructor <;> grind

theorem mm_assoc (A B C : M3 R) : mm (mm A B) C = mm A (mm B C) := by
  simp [mm,vm,dot,col1,col2,col3]
  repeat' constructor <;> grind

theorem mm_id_right (A : M3 R) : mm A id3 = A := by
  rcases A with ⟨⟨a,b,c⟩,⟨d,e,f⟩,⟨g,h,i⟩⟩
  simp [mm,vm,dot,col1,col2,col3,id3]; repeat' constructor <;> grind

theorem mm_sm (s : R) (A B : M3 R) : mm (sm s A) B = sm s (mm A B) := by
  simp [mm,vm,dot,col1,col2,col3,sm]; repeat' constructor <;> grind

theorem mm_id_left (A : M3 R) : mm id3 A = A := by
  rcases A with ⟨⟨a,b,c⟩,⟨d,e,f⟩,⟨g,h,i⟩⟩
  simp [mm,vm,dot,col1,col2,col3,id3]; repeat' constructor <;> grind

theorem sm_sm (a b : R) (A : M3 R) : sm a (sm b A) = sm (a*b) A := by
  simp [sm]; repeat' constructor <;> grind

theorem sm_one (A : M3 R) : sm 1 A = A := by
  rcases A with ⟨⟨a,b,c⟩,⟨d,e,f⟩,⟨g,h,i⟩⟩
  simp [sm]; repeat' constructor <;> grind

theorem right_inverse (A B : M3 R) (h : mm A B = id3) : mm B A = id3 := by
  have hd : det A * det B = 1 := by
    rw [← det_mul,h,det_id]
  have hd' : det B * det A = 1 := by grind
  have ha : adj A = sm (det A) B := calc
    adj A = mm (adj A) id3 := (mm_id_right _).symm
    _ = mm (adj A) (mm A B) := by rw [h]
    _ = mm (mm (adj A) A) B := (mm_assoc _ _ _).symm
    _ = sm (det A) B := by rw [adj_left,mm_sm,mm_id_left]
  have hh : sm (det A) (mm B A) = sm (det A) id3 := by
    rw [← mm_sm,← ha,adj_left]
  have h2 := congrArg (sm (det B)) hh
  rwa [sm_sm,sm_sm,hd',sm_one,sm_one] at h2

theorem mv_assoc (A B : M3 R) (v : V3 R) : mv A (mv B v) = mv (mm A B) v := by
  simp [mv,mm,vm,dot,col1,col2,col3]; repeat' constructor <;> grind

theorem mv_id (v : V3 R) : mv id3 v = v := by
  cases v; simp [mv,id3,dot]; repeat' constructor <;> grind

theorem vm_assoc (v : V3 R) (A B : M3 R) : vm (vm v A) B = vm v (mm A B) := by
  simp [vm,mm,dot,col1,col2,col3]; repeat' constructor <;> grind

theorem vm_id (v : V3 R) : vm v id3 = v := by
  cases v; simp [vm,id3,dot,col1,col2,col3]; repeat' constructor <;> grind

theorem vm_zero (A : M3 R) : vm vzero A = vzero := by
  simp [vm,vzero,dot,col1,col2,col3]; repeat' constructor <;> grind

theorem recover_col (A B : M3 R) (h : mm B A = id3) (v w : V3 R) (hp : mv A v = w) : v = mv B w := by
  rw [← hp,mv_assoc,h,mv_id]

theorem recover_row_zero (A B : M3 R) (h : mm B A = id3) (v : V3 R) (hp : vm v B = vzero) : v = vzero := by
  calc
    v = vm v id3 := (vm_id v).symm
    _ = vm v (mm B A) := by rw [h]
    _ = vm (vm v B) A := (vm_assoc _ _ _).symm
    _ = vzero := by rw [hp,vm_zero]

#print axioms right_inverse
#print axioms recover_col
#print axioms recover_row_zero
end L1
namespace L1
open Lean.Grind
set_option linter.unusedSectionVars false
set_option maxHeartbeats 3000000
variable {R : Type} [CommRing R]
def sum3 (f : Fin 3 → R) := f 0+f 1+f 2
def sum4 (f : Fin 4 → R) := f 0+f 1+f 2+f 3
def sum5 (f : Fin 5 → R) := f 0+f 1+f 2+f 3+f 4
def sum6 (f : Fin 6 → R) := f 0+f 1+f 2+f 3+f 4+f 5
abbrev Mat (m n : Nat) (R : Type) := Fin m → Fin n → R
def mul3 (X : Mat 5 3 R) (Y : Mat 3 6 R) : Mat 5 6 R := fun i j => sum3 (fun k => X i k * Y k j)
def mul4 (X : Mat 5 4 R) (Y : Mat 4 6 R) : Mat 5 6 R := fun i j => sum4 (fun k => X i k * Y k j)

-- Columns: 03, 13, 23, 01, 02, 12, each oriented from first to second.
def start (j : Nat) : Nat := if j=0 then 0 else if j=1 then 1 else if j=2 then 2 else if j=3 then 0 else if j=4 then 0 else 1
def finish (j : Nat) : Nat := if j≤2 then 3 else if j=3 then 1 else 2
def inc (i j : Nat) : R := if i=start j then 1 else if i=finish j then -1 else 0
def originalX : Mat 5 4 R := fun i k => if i.val=k.val then 1 else 0
def originalY : Mat 4 6 R := fun i j => inc i.val j.val
def target : Mat 5 6 R := fun i j => inc i.val j.val

@[simp] theorem fin3_0_val : ( 0 : Fin 3).val = 0 := rfl
@[simp] theorem fin3_1_val : ( 1 : Fin 3).val = 1 := rfl
@[simp] theorem fin3_2_val : ( 2 : Fin 3).val = 2 := rfl
@[simp] theorem fin4_0_val : ( 0 : Fin 4).val = 0 := rfl
@[simp] theorem fin4_1_val : ( 1 : Fin 4).val = 1 := rfl
@[simp] theorem fin4_2_val : ( 2 : Fin 4).val = 2 := rfl
@[simp] theorem fin4_3_val : ( 3 : Fin 4).val = 3 := rfl
@[simp] theorem fin5_0_val : ( 0 : Fin 5).val = 0 := rfl
@[simp] theorem fin5_1_val : ( 1 : Fin 5).val = 1 := rfl
@[simp] theorem fin5_2_val : ( 2 : Fin 5).val = 2 := rfl
@[simp] theorem fin5_3_val : ( 3 : Fin 5).val = 3 := rfl
@[simp] theorem fin5_4_val : ( 4 : Fin 5).val = 4 := rfl
@[simp] theorem fin6_0_val : ( 0 : Fin 6).val = 0 := rfl
@[simp] theorem fin6_1_val : ( 1 : Fin 6).val = 1 := rfl
@[simp] theorem fin6_2_val : ( 2 : Fin 6).val = 2 := rfl
@[simp] theorem fin6_3_val : ( 3 : Fin 6).val = 3 := rfl
@[simp] theorem fin6_4_val : ( 4 : Fin 6).val = 4 := rfl
@[simp] theorem fin6_5_val : ( 5 : Fin 6).val = 5 := rfl

theorem fin3_cases (i : Fin 3) : i=0 ∨ i=1 ∨ i=2 := by omega
theorem fin5_cases (i : Fin 5) : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
theorem fin6_cases (i : Fin 6) : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 ∨ i=5 := by omega

theorem original_product (i : Fin 5) (j : Fin 6) : mul4 (originalX : Mat 5 4 R) originalY i j = target i j := by
  rcases fin5_cases i with rfl|rfl|rfl|rfl|rfl <;> rcases fin6_cases j with rfl|rfl|rfl|rfl|rfl|rfl <;>
    simp [mul4,sum4,originalX,originalY,target,inc,start,finish] <;> grind

theorem original_row_relation (j : Fin 6) : (originalY : Mat 4 6 R) 3 j = -(originalY 0 j + originalY 1 j + originalY 2 j) := by
  rcases fin6_cases j with rfl|rfl|rfl|rfl|rfl|rfl <;> simp [originalY,inc,start,finish] <;> grind

def rowDependent (Y : Mat 4 6 R) : Prop := ∃ w : Fin 4 → R, (∃ i, w i ≠ 0) ∧ ∀ j, sum4 (fun i => w i*Y i j) = 0

def fromFun (f : Fin 3 → R) : V3 R := ⟨f 0,f 1,f 2⟩
def topBlock (X : Mat 5 3 R) : M3 R := ⟨fromFun (X 0),fromFun (X 1),fromFun (X 2)⟩
def starBlock (Y : Mat 3 6 R) : M3 R := ⟨⟨Y 0 0,Y 0 1,Y 0 2⟩,⟨Y 1 0,Y 1 1,Y 1 2⟩,⟨Y 2 0,Y 2 1,Y 2 2⟩⟩
def ycol (Y : Mat 3 6 R) (j : Fin 6) : V3 R := fromFun (fun k => Y k j)
def xsum (X : Mat 5 3 R) : V3 R := fromFun (fun k => X 0 k+X 1 k+X 2 k+X 3 k)

theorem inverse_of_product (X : Mat 5 3 R) (Y : Mat 3 6 R) (hp : ∀ i j, mul3 X Y i j = target i j) : mm (topBlock X) (starBlock Y) = id3 := by
  have h00 := hp 0 0; have h01 := hp 0 1; have h02 := hp 0 2
  have h10 := hp 1 0; have h11 := hp 1 1; have h12 := hp 1 2
  have h20 := hp 2 0; have h21 := hp 2 1; have h22 := hp 2 2
  simp [mul3,sum3,target,inc,start,finish] at h00 h01 h02 h10 h11 h12 h20 h21 h22
  simp [topBlock,starBlock,fromFun,mm,vm,dot,col1,col2,col3,id3]
  exact ⟨⟨h00,h01,h02⟩,⟨h10,h11,h12⟩,⟨h20,h21,h22⟩⟩

theorem column_rec (X : Mat 5 3 R) (Y : Mat 3 6 R) (hp : ∀ i j, mul3 X Y i j = target i j) (j : Fin 6) :
  ycol Y j = mv (starBlock Y) ⟨target 0 j,target 1 j,target 2 j⟩ := by
  have hi := right_inverse _ _ (inverse_of_product X Y hp)
  apply recover_col (topBlock X) (starBlock Y) hi
  have h0 := hp 0 j; have h1 := hp 1 j; have h2 := hp 2 j
  simp [mul3,sum3] at h0 h1 h2
  simp [topBlock,ycol,fromFun,mv,dot]
  exact ⟨h0,h1,h2⟩

theorem extra_columns (X : Mat 5 3 R) (Y : Mat 3 6 R) (hp : ∀ i j, mul3 X Y i j = target i j) (k : Fin 3) :
  Y k 3 = Y k 0-Y k 1 ∧ Y k 4 = Y k 0-Y k 2 ∧ Y k 5 = Y k 1-Y k 2 := by
  have h3 := column_rec X Y hp 3
  have h4 := column_rec X Y hp 4
  have h5 := column_rec X Y hp 5
  simp [ycol,fromFun,starBlock,mv,dot,target,inc,start,finish] at h3 h4 h5
  rcases fin3_cases k with rfl|rfl|rfl <;> obtain ⟨h31,h32,h33⟩ := h3 <;> obtain ⟨h41,h42,h43⟩ := h4 <;> obtain ⟨h51,h52,h53⟩ := h5 <;> exact ⟨by grind,by grind,by grind⟩

theorem column_sum_zero (X : Mat 5 3 R) (Y : Mat 3 6 R) (hp : ∀ i j, mul3 X Y i j = target i j) (k : Fin 3) :
  X 0 k+X 1 k+X 2 k+X 3 k=0 := by
  have hi := right_inverse _ _ (inverse_of_product X Y hp)
  have hs : vm (xsum X) (starBlock Y) = vzero := by
    have h00 := hp 0 0; have h01 := hp 0 1; have h02 := hp 0 2
    have h10 := hp 1 0; have h11 := hp 1 1; have h12 := hp 1 2
    have h20 := hp 2 0; have h21 := hp 2 1; have h22 := hp 2 2
    have h30 := hp 3 0; have h31 := hp 3 1; have h32 := hp 3 2
    simp [mul3,sum3,target,inc,start,finish] at h00 h01 h02 h10 h11 h12 h20 h21 h22 h30 h31 h32
    simp [vm,xsum,fromFun,starBlock,dot,col1,col2,col3,vzero]
    refine ⟨?_,?_,?_⟩
    · calc
        _ = (X 0 0*Y 0 0+X 0 1*Y 1 0+X 0 2*Y 2 0)+(X 1 0*Y 0 0+X 1 1*Y 1 0+X 1 2*Y 2 0)+(X 2 0*Y 0 0+X 2 1*Y 1 0+X 2 2*Y 2 0)+(X 3 0*Y 0 0+X 3 1*Y 1 0+X 3 2*Y 2 0) := by clear hp hi h00 h01 h02 h10 h11 h12 h20 h21 h22 h30 h31 h32; grind
        _ = 0 := by rw [h00,h10,h20,h30]; grind
    · calc
        _ = (X 0 0*Y 0 1+X 0 1*Y 1 1+X 0 2*Y 2 1)+(X 1 0*Y 0 1+X 1 1*Y 1 1+X 1 2*Y 2 1)+(X 2 0*Y 0 1+X 2 1*Y 1 1+X 2 2*Y 2 1)+(X 3 0*Y 0 1+X 3 1*Y 1 1+X 3 2*Y 2 1) := by clear hp hi h00 h01 h02 h10 h11 h12 h20 h21 h22 h30 h31 h32; grind
        _ = 0 := by rw [h01,h11,h21,h31]; grind
    · calc
        _ = (X 0 0*Y 0 2+X 0 1*Y 1 2+X 0 2*Y 2 2)+(X 1 0*Y 0 2+X 1 1*Y 1 2+X 1 2*Y 2 2)+(X 2 0*Y 0 2+X 2 1*Y 1 2+X 2 2*Y 2 2)+(X 3 0*Y 0 2+X 3 1*Y 1 2+X 3 2*Y 2 2) := by clear hp hi h00 h01 h02 h10 h11 h12 h20 h21 h22 h30 h31 h32; grind
        _ = 0 := by rw [h02,h12,h22,h32]; grind
  have hz := recover_row_zero (topBlock X) (starBlock Y) hi (xsum X) hs
  simp [xsum,fromFun,vzero] at hz
  obtain ⟨h0,h1,h2⟩ := hz
  rcases fin3_cases k with rfl|rfl|rfl <;> assumption

theorem diagonal_pairing (X : Mat 5 3 R) (Y : Mat 3 6 R) (hp : ∀ i j, mul3 X Y i j = target i j) (k : Fin 3) :
  X 0 k*Y k 0+X 1 k*Y k 1+X 2 k*Y k 2=1 := by
  have hi := right_inverse _ _ (inverse_of_product X Y hp)
  have h0 := congrArg (fun M : M3 R => M.r1.a) hi
  have h1 := congrArg (fun M : M3 R => M.r2.b) hi
  have h2 := congrArg (fun M : M3 R => M.r3.c) hi
  simp [mm,vm,dot,col1,col2,col3,topBlock,starBlock,fromFun,id3] at h0 h1 h2
  rcases fin3_cases k with rfl|rfl|rfl <;> grind

variable [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] [DecidableLE R]
def columnNorm (X : Mat 5 3 R) (k : Fin 3) : R := sum5 (fun i => ab (X i k))
def rowNorm (Y : Mat 3 6 R) (k : Fin 3) : R := sum6 (fun j => ab (Y k j))
def norm53 (X : Mat 5 3 R) : R := sum3 (columnNorm X)
def norm36 (Y : Mat 3 6 R) : R := sum3 (rowNorm Y)
def norm54 (X : Mat 5 4 R) : R := sum4 (fun k => sum5 (fun i => ab (X i k)))
def norm46 (Y : Mat 4 6 R) : R := sum4 (fun k => sum6 (fun j => ab (Y k j)))

theorem rowNorm_nonneg (Y : Mat 3 6 R) (k : Fin 3) : 0 ≤ rowNorm Y k := by
  have h0 := ab_nonneg (Y k 0); have h1 := ab_nonneg (Y k 1); have h2 := ab_nonneg (Y k 2)
  have h3 := ab_nonneg (Y k 3); have h4 := ab_nonneg (Y k 4); have h5 := ab_nonneg (Y k 5)
  unfold rowNorm sum6; grind

theorem colNorm_nonneg (X : Mat 5 3 R) (k : Fin 3) : 0 ≤ columnNorm X k := by
  have h0 := ab_nonneg (X 0 k); have h1 := ab_nonneg (X 1 k); have h2 := ab_nonneg (X 2 k)
  have h3 := ab_nonneg (X 3 k); have h4 := ab_nonneg (X 4 k)
  unfold columnNorm sum5; grind

theorem component_bound (X : Mat 5 3 R) (Y : Mat 3 6 R) (hp : ∀ i j, mul3 X Y i j = target i j) (k : Fin 3) :
    6 ≤ columnNorm X k * rowNorm Y k := by
  have hs := column_sum_zero X Y hp k
  have hd := diagonal_pairing X Y hp k
  have hd' : X 0 k*Y k 0+X 1 k*Y k 1+X 2 k*Y k 2+X 3 k*0=1 := by grind
  have hb := scalar_bound (X 0 k) (X 1 k) (X 2 k) (X 3 k) (Y k 0) (Y k 1) (Y k 2) 0 hs hd'
  obtain ⟨h3,h4,h5⟩ := extra_columns X Y hp k
  have hr : diffs (Y k 0) (Y k 1) (Y k 2) 0 = rowNorm Y k := by
    simp only [diffs,rowNorm,sum6]
    rw [h3,h4,h5]
    have e0 : Y k 0 - 0 = Y k 0 := by grind
    have e1 : Y k 1 - 0 = Y k 1 := by grind
    have e2 : Y k 2 - 0 = Y k 2 := by grind
    rw [e0,e1,e2]; grind
  rw [hr] at hb
  have hc : ab (X 0 k)+ab (X 1 k)+ab (X 2 k)+ab (X 3 k) ≤ columnNorm X k := by
    have hn := ab_nonneg (X 4 k); unfold columnNorm sum5; grind
  exact Std.le_trans hb (OrderedRing.mul_le_mul_of_nonneg_right hc (rowNorm_nonneg Y k))

theorem all_factors_bound (X : Mat 5 3 R) (Y : Mat 3 6 R) (hp : ∀ i j, mul3 X Y i j = target i j) : 54 ≤ norm53 X * norm36 Y := by
  exact product54 _ _ _ _ _ _ (colNorm_nonneg X 0) (rowNorm_nonneg Y 0) (colNorm_nonneg X 1) (rowNorm_nonneg Y 1) (colNorm_nonneg X 2) (rowNorm_nonneg Y 2)
    (component_bound X Y hp 0) (component_bound X Y hp 1) (component_bound X Y hp 2)

theorem originalX_norm : norm54 (originalX : Mat 5 4 R) = 4 := by
  have h0 : ab (0:R)=0 := ab_of_nonneg (by grind)
  have h1 : ab (1:R)=1 := ab_of_nonneg (by grind)
  simp [norm54,sum4,sum5,originalX,h0,h1]; grind

theorem originalY_norm : norm46 (originalY : Mat 4 6 R) = 12 := by
  have h0 : ab (0:R)=0 := ab_of_nonneg (by grind)
  have h1 : ab (1:R)=1 := ab_of_nonneg (by grind)
  have h2 : ab (-1:R)=1 := by rw [ab_neg,h1]
  simp [norm46,sum4,sum6,originalY,inc,start,finish,h0,h1,h2]; grind

theorem original_dependent : rowDependent (originalY : Mat 4 6 R) := by
  refine ⟨fun _ => 1, ⟨0, ?_⟩, ?_⟩
  · grind
  · intro j
    have h := original_row_relation (R:=R) j
    unfold sum4; grind

theorem no_compression (X : Mat 5 3 R) (Y : Mat 3 6 R) (hp : ∀ i j, mul3 X Y i j = mul4 originalX originalY i j) :
    ¬ (norm53 X ≤ norm54 originalX ∧ norm36 Y ≤ norm46 originalY) := by
  intro ⟨hx,hy⟩
  have hprod : ∀ i j, mul3 X Y i j = target i j := by
    intro i j; rw [hp i j,original_product]
  have hb := all_factors_bound X Y hprod
  rw [originalX_norm] at hx
  rw [originalY_norm] at hy
  have hn : 0 ≤ norm36 Y := by
    have h0 := rowNorm_nonneg Y 0; have h1 := rowNorm_nonneg Y 1; have h2 := rowNorm_nonneg Y 2
    unfold norm36 sum3; grind
  have hl := OrderedRing.mul_le_mul_of_nonneg_right hx hn
  have hu := OrderedRing.mul_le_mul_of_nonneg_left hy (show 0 ≤ (4:R) by grind)
  have hc : (4:R)*12=48 := by grind
  grind

-- The exact fixed-size counterexample: p=5, q=6, r=4, with row dependence
-- an explicit equivalent of rank(Y)<4 over any field. No factor exists.
theorem counterexample : rowDependent (originalY : Mat 4 6 R) ∧ norm54 (originalX : Mat 5 4 R)=4 ∧ norm46 (originalY : Mat 4 6 R)=12 ∧
  ¬ ∃ (X : Mat 5 3 R) (Y : Mat 3 6 R), (∀ i j, mul3 X Y i j = mul4 originalX originalY i j) ∧ norm53 X ≤ norm54 originalX ∧ norm36 Y ≤ norm46 originalY := by
  refine ⟨original_dependent, originalX_norm, originalY_norm, ?_⟩
  intro ⟨X,Y,hp,hx,hy⟩
  exact no_compression X Y hp ⟨hx,hy⟩

#print axioms original_product
#print axioms original_row_relation
#print axioms original_dependent
#print axioms inverse_of_product
#print axioms extra_columns
#print axioms column_sum_zero
#print axioms diagonal_pairing
#print axioms all_factors_bound
#print axioms originalX_norm
#print axioms originalY_norm
#print axioms no_compression
#print axioms counterexample
end L1
