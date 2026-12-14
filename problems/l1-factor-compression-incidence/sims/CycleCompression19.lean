import Lean
open Lean.Grind
namespace CycleCompression19
set_option maxHeartbeats 2000000
set_option linter.unusedSectionVars false

variable {R : Type} [CommRing R]
abbrev Mat (m n : Nat) (R : Type) := Fin m → Fin n → R

def s3 (f : Fin 3 → R) : R := f 0+f 1+f 2
def s4 (f : Fin 4 → R) : R := f 0+f 1+f 2+f 3
def s5 (f : Fin 5 → R) : R := f 0+f 1+f 2+f 3+f 4

def mul3 (U : Mat 5 3 R) (V : Mat 3 5 R) : Mat 5 5 R := fun i j => s3 (fun k => U i k*V k j)
def mul4 (X : Mat 5 4 R) (Y : Mat 4 5 R) : Mat 5 5 R := fun i j => s4 (fun k => X i k*Y k j)

theorem fin3cases (k : Fin 3) : k=0 ∨ k=1 ∨ k=2 := by omega
theorem fin4cases (k : Fin 4) : k=0 ∨ k=1 ∨ k=2 ∨ k=3 := by omega
theorem fin5cases (k : Fin 5) : k=0 ∨ k=1 ∨ k=2 ∨ k=3 ∨ k=4 := by omega

-- Binary unsigned incidence of the 4-cycle, with a zero column.
def X0 : Mat 5 4 R := fun i k => if i.val=k.val then 1 else 0
def Y0 : Mat 4 5 R := fun i j => if (j.val < 4 ∧ (i.val=j.val ∨ i.val=(j.val+1)%4)) then 1 else 0
def target : Mat 5 5 R := fun i j => if (j.val < 4 ∧ (i.val=j.val ∨ i.val=(j.val+1)%4)) then 1 else 0

theorem original_product (i j : Fin 5) : mul4 (X0 : Mat 5 4 R) Y0 i j = target i j := by
  rcases fin5cases i with rfl|rfl|rfl|rfl|rfl <;>
    rcases fin5cases j with rfl|rfl|rfl|rfl|rfl <;>
    simp [mul4,s4,X0,Y0,target] <;> grind

def rel (i : Fin 4) : R := if i.val%2=0 then 1 else -1
def rowDependent (Y : Mat 4 5 R) : Prop := ∃ w : Fin 4 → R, (∃ i, w i ≠ 0) ∧ ∀ j, s4 (fun i => w i*Y i j)=0

-- Three-by-three inverse algebra, with definitions independent of Mathlib.
def I3 : Mat 3 3 R := fun i j => if i=j then 1 else 0
def Mmul (A B : Mat 3 3 R) : Mat 3 3 R := fun i j => s3 (fun k => A i k*B k j)

theorem Mmul_assoc (A B C : Mat 3 3 R) : Mmul (Mmul A B) C = Mmul A (Mmul B C) := by
  funext i j; unfold Mmul s3; grind

theorem Mmul_I (A : Mat 3 3 R) : Mmul A I3 = A := by
  funext i j; rcases fin3cases j with rfl|rfl|rfl <;> simp [Mmul,s3,I3] <;> grind

theorem I_Mmul (A : Mat 3 3 R) : Mmul I3 A = A := by
  funext i j; rcases fin3cases i with rfl|rfl|rfl <;> simp [Mmul,s3,I3] <;> grind

def det (A : Mat 3 3 R) : R :=
  A 0 0*(A 1 1*A 2 2-A 1 2*A 2 1)-A 0 1*(A 1 0*A 2 2-A 1 2*A 2 0)+A 0 2*(A 1 0*A 2 1-A 1 1*A 2 0)

def adj (A : Mat 3 3 R) : Mat 3 3 R := fun i j =>
  if i=0 then
    if j=0 then A 1 1*A 2 2-A 1 2*A 2 1 else if j=1 then A 0 2*A 2 1-A 0 1*A 2 2 else A 0 1*A 1 2-A 0 2*A 1 1
  else if i=1 then
    if j=0 then A 1 2*A 2 0-A 1 0*A 2 2 else if j=1 then A 0 0*A 2 2-A 0 2*A 2 0 else A 0 2*A 1 0-A 0 0*A 1 2
  else
    if j=0 then A 1 0*A 2 1-A 1 1*A 2 0 else if j=1 then A 0 1*A 2 0-A 0 0*A 2 1 else A 0 0*A 1 1-A 0 1*A 1 0

def sm (c : R) (A : Mat 3 3 R) : Mat 3 3 R := fun i j => c*A i j

theorem adj_left (A : Mat 3 3 R) : Mmul (adj A) A = sm (det A) I3 := by
  funext i j; rcases fin3cases i with rfl|rfl|rfl <;> rcases fin3cases j with rfl|rfl|rfl <;>
    simp [Mmul,s3,adj,det,sm,I3] <;> grind

theorem adj_right (A : Mat 3 3 R) : Mmul A (adj A) = sm (det A) I3 := by
  funext i j; rcases fin3cases i with rfl|rfl|rfl <;> rcases fin3cases j with rfl|rfl|rfl <;>
    simp [Mmul,s3,adj,det,sm,I3] <;> grind

theorem det_mul (A B : Mat 3 3 R) : det (Mmul A B)=det A*det B := by
  unfold det Mmul s3; grind

theorem det_I : det (I3 : Mat 3 3 R)=1 := by simp [det,I3] <;> grind

theorem right_inverse (A B : Mat 3 3 R) (h : Mmul A B=I3) : Mmul B A=I3 := by
  have hd : det A*det B=1 := by rw [← det_mul,h,det_I]
  have he : adj A = Mmul (adj A) (Mmul A B) := by rw [h,Mmul_I]
  rw [← Mmul_assoc,adj_left] at he
  have hb : ∀ i j, adj A i j=det A*B i j := by
    intro i j
    have h' := congrFun (congrFun he i) j
    rcases fin3cases i with rfl|rfl|rfl <;> simp [Mmul,s3,sm,I3] at h' <;> grind
  have hc : B=sm (det B) (adj A) := by
    funext i j; simp [sm,hb]; grind
  calc
    Mmul B A = Mmul (sm (det B) (adj A)) A := by rw [← hc]
    _ = sm (det B) (Mmul (adj A) A) := by funext i j; simp [Mmul,s3,sm]; grind
    _ = I3 := by rw [adj_left]; funext i j; simp [sm]; grind

-- Rectangular algebra for the literal unsigned incidence target.
def Bmat (U : Mat 5 3 R) : Mat 3 3 R := fun i k => U (Fin.castLE (by decide : 3≤5) i) k
def Cmat (V : Mat 3 5 R) : Mat 3 3 R := fun k j =>
  if j=0 then V k 0 - V k 1 + V k 2 else if j=1 then V k 1 - V k 2 else V k 2

theorem BC_id (U : Mat 5 3 R) (V : Mat 3 5 R) (h : ∀ i j, mul3 U V i j = target i j) :
  Mmul (Bmat U) (Cmat V)=I3 := by
  funext i j
  rcases fin3cases i with rfl|rfl|rfl <;> rcases fin3cases j with rfl|rfl|rfl
  ·
    have h0 := h 0 0
    have h1 := h 0 1
    have h2 := h 0 2
    simp [mul3,s3,target] at h0 h1 h2
    simp [Mmul,s3,Bmat,Cmat,I3,Fin.castLE]
    calc
      _ = (U 0 0*V 0 0+U 0 1*V 1 0+U 0 2*V 2 0)-(U 0 0*V 0 1+U 0 1*V 1 1+U 0 2*V 2 1)+(U 0 0*V 0 2+U 0 1*V 1 2+U 0 2*V 2 2) := by clear h h0 h1 h2; grind
      _ = _ := by rw [h0,h1,h2]; grind
  ·
    have h0 := h 0 0
    have h1 := h 0 1
    have h2 := h 0 2
    simp [mul3,s3,target] at h0 h1 h2
    simp [Mmul,s3,Bmat,Cmat,I3,Fin.castLE]
    calc
      _ = (U 0 0*V 0 1+U 0 1*V 1 1+U 0 2*V 2 1)-(U 0 0*V 0 2+U 0 1*V 1 2+U 0 2*V 2 2) := by clear h h0 h1 h2; grind
      _ = _ := by rw [h1,h2]; grind
  ·
    have h0 := h 0 0
    have h1 := h 0 1
    have h2 := h 0 2
    simp [mul3,s3,target] at h0 h1 h2
    simp [Mmul,s3,Bmat,Cmat,I3,Fin.castLE]
    exact h2
  ·
    have h0 := h 1 0
    have h1 := h 1 1
    have h2 := h 1 2
    simp [mul3,s3,target] at h0 h1 h2
    simp [Mmul,s3,Bmat,Cmat,I3,Fin.castLE]
    calc
      _ = (U 1 0*V 0 0+U 1 1*V 1 0+U 1 2*V 2 0)-(U 1 0*V 0 1+U 1 1*V 1 1+U 1 2*V 2 1)+(U 1 0*V 0 2+U 1 1*V 1 2+U 1 2*V 2 2) := by clear h h0 h1 h2; grind
      _ = _ := by rw [h0,h1,h2]; grind
  ·
    have h0 := h 1 0
    have h1 := h 1 1
    have h2 := h 1 2
    simp [mul3,s3,target] at h0 h1 h2
    simp [Mmul,s3,Bmat,Cmat,I3,Fin.castLE]
    calc
      _ = (U 1 0*V 0 1+U 1 1*V 1 1+U 1 2*V 2 1)-(U 1 0*V 0 2+U 1 1*V 1 2+U 1 2*V 2 2) := by clear h h0 h1 h2; grind
      _ = _ := by rw [h1,h2]; grind
  ·
    have h0 := h 1 0
    have h1 := h 1 1
    have h2 := h 1 2
    simp [mul3,s3,target] at h0 h1 h2
    simp [Mmul,s3,Bmat,Cmat,I3,Fin.castLE]
    exact h2
  ·
    have h0 := h 2 0
    have h1 := h 2 1
    have h2 := h 2 2
    simp [mul3,s3,target] at h0 h1 h2
    simp [Mmul,s3,Bmat,Cmat,I3,Fin.castLE]
    calc
      _ = (U 2 0*V 0 0+U 2 1*V 1 0+U 2 2*V 2 0)-(U 2 0*V 0 1+U 2 1*V 1 1+U 2 2*V 2 1)+(U 2 0*V 0 2+U 2 1*V 1 2+U 2 2*V 2 2) := by clear h h0 h1 h2; grind
      _ = _ := by rw [h0,h1,h2]; grind
  ·
    have h0 := h 2 0
    have h1 := h 2 1
    have h2 := h 2 2
    simp [mul3,s3,target] at h0 h1 h2
    simp [Mmul,s3,Bmat,Cmat,I3,Fin.castLE]
    calc
      _ = (U 2 0*V 0 1+U 2 1*V 1 1+U 2 2*V 2 1)-(U 2 0*V 0 2+U 2 1*V 1 2+U 2 2*V 2 2) := by clear h h0 h1 h2; grind
      _ = _ := by rw [h1,h2]; grind
  ·
    have h0 := h 2 0
    have h1 := h 2 1
    have h2 := h 2 2
    simp [mul3,s3,target] at h0 h1 h2
    simp [Mmul,s3,Bmat,Cmat,I3,Fin.castLE]
    exact h2

theorem CB_id (U : Mat 5 3 R) (V : Mat 3 5 R) (h : ∀ i j, mul3 U V i j = target i j) :
  Mmul (Cmat V) (Bmat U)=I3 := right_inverse _ _ (BC_id U V h)

def Mvec (A : Mat 3 3 R) (v : Fin 3 → R) : Fin 3 → R := fun i => s3 (fun k => A i k*v k)
def vecM (v : Fin 3 → R) (A : Mat 3 3 R) : Fin 3 → R := fun j => s3 (fun k => v k*A k j)

theorem Mvec_assoc (A B : Mat 3 3 R) (v : Fin 3 → R) : Mvec A (Mvec B v)=Mvec (Mmul A B) v := by
  funext i; simp [Mvec,Mmul,s3]; grind

theorem vecM_assoc (v : Fin 3 → R) (A B : Mat 3 3 R) : vecM (vecM v A) B=vecM v (Mmul A B) := by
  funext j; simp [vecM,Mmul,s3]; grind

theorem Mvec_I (v : Fin 3 → R) : Mvec I3 v=v := by
  funext i; rcases fin3cases i with rfl|rfl|rfl <;> simp [Mvec,s3,I3] <;> grind

theorem vecM_I (v : Fin 3 → R) : vecM v I3=v := by
  funext j; rcases fin3cases j with rfl|rfl|rfl <;> simp [vecM,s3,I3] <;> grind

theorem Mvec_zero (A : Mat 3 3 R) : Mvec A (fun _ => 0) = (fun _ => 0) := by
  funext i; simp [Mvec,s3] <;> grind

theorem vecM_zero (A : Mat 3 3 R) : vecM (fun _ => 0) A = (fun _ => 0) := by
  funext i; simp [vecM,s3] <;> grind

theorem col_cancel (A B : Mat 3 3 R) (h : Mmul B A=I3) (v : Fin 3 → R) (hv : Mvec A v=(fun _ => 0)) : v=(fun _ => 0) := by
  have hh := Mvec_assoc B A v
  rw [h,Mvec_I,hv,Mvec_zero] at hh
  exact hh.symm

theorem row_cancel (A B : Mat 3 3 R) (h : Mmul A B=I3) (v : Fin 3 → R) (hv : vecM v A=(fun _ => 0)) : v=(fun _ => 0) := by
  have hh := vecM_assoc v A B
  rw [h,vecM_I,hv,vecM_zero] at hh
  exact hh.symm

theorem extra_relation (U : Mat 5 3 R) (V : Mat 3 5 R) (h : ∀ i j, mul3 U V i j = target i j) (k : Fin 3) :
  V k 3=V k 0 - V k 1 + V k 2 := by
  let w : Fin 3 → R := fun k => V k 3 - V k 0 + V k 1 - V k 2
  have hw : Mvec (Bmat U) w=(fun _ => 0) := by
    funext i
    rcases fin3cases i with rfl|rfl|rfl
    · have h0 := h 0 0; have h1 := h 0 1; have h2 := h 0 2; have h3 := h 0 3
      simp [mul3,s3,target] at h0 h1 h2 h3
      simp [Mvec,Bmat,w,s3,Fin.castLE]; grind
    · have h0 := h 1 0; have h1 := h 1 1; have h2 := h 1 2; have h3 := h 1 3
      simp [mul3,s3,target] at h0 h1 h2 h3
      simp [Mvec,Bmat,w,s3,Fin.castLE]; grind
    · have h0 := h 2 0; have h1 := h 2 1; have h2 := h 2 2; have h3 := h 2 3
      simp [mul3,s3,target] at h0 h1 h2 h3
      simp [Mvec,Bmat,w,s3,Fin.castLE]; grind
  have hh := congrFun (col_cancel _ _ (CB_id U V h) w hw) k
  simp [w] at hh; grind

theorem column_relation (U : Mat 5 3 R) (V : Mat 3 5 R) (h : ∀ i j, mul3 U V i j = target i j) (k : Fin 3) :
  U 0 k - U 1 k + U 2 k - U 3 k=0 := by
  let w : Fin 3 → R := fun k => U 0 k - U 1 k + U 2 k - U 3 k
  have h0 (j : Fin 5) : s3 (fun k => w k*V k j)=0 := by
    have h0 := h 0 j; have h1 := h 1 j; have h2 := h 2 j; have h3 := h 3 j
    rcases fin5cases j with rfl|rfl|rfl|rfl|rfl <;>
      simp [mul3,s3,target] at h0 h1 h2 h3 <;> simp [s3,w] <;> grind
  have hw : vecM w (Cmat V)=(fun _ => 0) := by
    funext j
    have a := h0 0; have b := h0 1; have c := h0 2
    simp [s3] at a b c
    rcases fin3cases j with rfl|rfl|rfl <;> simp [vecM,Cmat,s3] <;> grind
  have hh := congrFun (row_cancel _ _ (CB_id U V h) w hw) k
  exact hh

theorem pairing (U : Mat 5 3 R) (V : Mat 3 5 R) (h : ∀ i j, mul3 U V i j = target i j) (k : Fin 3) :
  U 0 k*(V k 0-V k 1+V k 2)+U 1 k*(V k 1-V k 2)+U 2 k*V k 2=1 := by
  have hh := congrFun (congrFun (CB_id U V h) k) k
  simp [Mmul,s3,Cmat,Bmat,I3,Fin.castLE] at hh; grind

variable [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] [DecidableLE R]
def ab (x : R) : R := if 0 ≤ x then x else -x

theorem ab_nonneg (x : R) : 0 ≤ ab x := by unfold ab; split <;> grind
theorem le_ab (x : R) : x ≤ ab x := by unfold ab; split <;> grind
theorem neg_le_ab (x : R) : -x ≤ ab x := by unfold ab; split <;> grind
theorem ab_of_bound {x c : R} (h1 : x ≤ c) (h2 : -x ≤ c) : ab x ≤ c := by unfold ab; split <;> assumption
theorem ab_pos {x : R} (h : 0 ≤ x) : ab x=x := by unfold ab; simp [h]
theorem ab_negval {x : R} (h : x ≤ 0) : ab x = -x := by unfold ab; split <;> grind
theorem ab_neg (x : R) : ab (-x)=ab x := by unfold ab; split <;> split <;> grind
theorem ab_triangle (x y : R) : ab (x+y) ≤ ab x+ab y := by
  apply ab_of_bound
  · have h1 := le_ab x; have h2 := le_ab y; grind
  · have h1 := neg_le_ab x; have h2 := neg_le_ab y; grind

theorem ab_mul (x y : R) : ab (x*y)=ab x*ab y := by
  by_cases hx : 0 ≤ x <;> by_cases hy : 0 ≤ y
  · rw [ab_pos hx,ab_pos hy,ab_pos (OrderedRing.mul_nonneg hx hy)]
  · have hy' : y ≤ 0 := by grind
    rw [ab_pos hx,ab_negval hy',ab_negval (OrderedRing.mul_nonpos_of_nonneg_of_nonpos hx hy')]; grind
  · have hx' : x ≤ 0 := by grind
    rw [ab_negval hx',ab_pos hy,ab_negval (OrderedRing.mul_nonpos_of_nonpos_of_nonneg hx' hy)]; grind
  · have hx' : x ≤ 0 := by grind
    have hy' : y ≤ 0 := by grind
    rw [ab_negval hx',ab_negval hy',ab_pos (OrderedRing.mul_nonneg_of_nonpos_of_nonpos hx' hy')]; grind

theorem ab_sub_symm (x y : R) : ab (x-y)=ab (y-x) := by
  have h : x-y=-(y-x) := by grind
  rw [h,ab_neg]

theorem dist_tri (a b c : R) : ab (a-c) ≤ ab (a-b)+ab (b-c) := by
  have h : a-c=(a-b)+(b-c) := by grind
  rw [h]; exact ab_triangle _ _

def cyc (a b c d : R) : R := ab (a-b)+ab (b-c)+ab (c-d)+ab (d-a)

theorem cyc_adjacent (a b c d : R) : 2*ab (a-b) ≤ cyc a b c d := by
  have h1 := dist_tri b c d
  have h2 := dist_tri b d a
  rw [ab_sub_symm b a] at h2
  unfold cyc; grind

theorem cyc_opposite (a b c d : R) : 2*ab (a-c) ≤ cyc a b c d := by
  have h1 := dist_tri a b c
  have h2 := dist_tri c d a
  rw [ab_sub_symm c a] at h2
  unfold cyc; grind

theorem cyc_rotate (a b c d : R) : cyc a b c d=cyc b c d a := by unfold cyc; grind

theorem cyc_bounds (a b c d : R) :
  2*ab (a-b) ≤ cyc a b c d ∧ 2*ab (a-c) ≤ cyc a b c d ∧ 2*ab (a-d) ≤ cyc a b c d ∧
  2*ab (b-c) ≤ cyc a b c d ∧ 2*ab (b-d) ≤ cyc a b c d ∧ 2*ab (c-d) ≤ cyc a b c d := by
  have h1 := cyc_adjacent a b c d
  have h2 := cyc_opposite a b c d
  have h3 := cyc_adjacent d a b c
  rw [← cyc_rotate c d a b,← cyc_rotate b c d a,← cyc_rotate a b c d,ab_sub_symm d a] at h3
  have h4 := cyc_adjacent b c d a
  rw [← cyc_rotate a b c d] at h4
  have h5 := cyc_opposite b c d a
  rw [← cyc_rotate a b c d] at h5
  have h6 := cyc_adjacent c d a b
  rw [← cyc_rotate b c d a,← cyc_rotate a b c d] at h6
  exact ⟨h1,h2,h3,h4,h5,h6⟩

def min2 (a b : R) : R := if a≤b then a else b
def max2 (a b : R) : R := if a≤b then b else a
theorem min2_spec (a b : R) : min2 a b≤a ∧ min2 a b≤b ∧ (min2 a b=a ∨ min2 a b=b) := by unfold min2; split <;> grind
theorem max2_spec (a b : R) : a≤max2 a b ∧ b≤max2 a b ∧ (max2 a b=a ∨ max2 a b=b) := by unfold max2; split <;> grind
def min4 (a b c d : R) := min2 (min2 a b) (min2 c d)
def max4 (a b c d : R) := max2 (max2 a b) (max2 c d)
theorem min4_spec (a b c d : R) : min4 a b c d≤a ∧ min4 a b c d≤b ∧ min4 a b c d≤c ∧ min4 a b c d≤d ∧
    (min4 a b c d=a ∨ min4 a b c d=b ∨ min4 a b c d=c ∨ min4 a b c d=d) := by
  have h1 := min2_spec a b; have h2 := min2_spec c d; have h3 := min2_spec (min2 a b) (min2 c d)
  unfold min4; grind

theorem max4_spec (a b c d : R) : a≤max4 a b c d ∧ b≤max4 a b c d ∧ c≤max4 a b c d ∧ d≤max4 a b c d ∧
    (max4 a b c d=a ∨ max4 a b c d=b ∨ max4 a b c d=c ∨ max4 a b c d=d) := by
  have h1 := max2_spec a b; have h2 := max2_spec c d; have h3 := max2_spec (max2 a b) (max2 c d)
  unfold max4; grind

theorem cyc_range (a b c d : R) : 2*(max4 a b c d-min4 a b c d)≤cyc a b c d := by
  obtain ⟨_,_,_,_,hlo⟩ := min4_spec a b c d
  obtain ⟨_,_,_,_,hhi⟩ := max4_spec a b c d
  obtain ⟨h1,h2,h3,h4,h5,h6⟩ := cyc_bounds a b c d
  have q1 := le_ab (a-b); have q2 := neg_le_ab (a-b)
  have q3 := le_ab (a-c); have q4 := neg_le_ab (a-c)
  have q5 := le_ab (a-d); have q6 := neg_le_ab (a-d)
  have q7 := le_ab (b-c); have q8 := neg_le_ab (b-c)
  have q9 := le_ab (b-d); have q10 := neg_le_ab (b-d)
  have q11 := le_ab (c-d); have q12 := neg_le_ab (c-d)
  have hn : 0≤cyc a b c d := by
    have u := ab_nonneg (a-b); have v := ab_nonneg (b-c); have w := ab_nonneg (c-d); have z := ab_nonneg (d-a)
    unfold cyc; grind
  rcases hlo with hlo|hlo|hlo|hlo <;> rcases hhi with hhi|hhi|hhi|hhi <;> rw [hlo,hhi] <;> grind

theorem centered_term (x v lo hi : R) (hl : lo≤v) (hh : v≤hi) : x*(2*v-hi-lo)≤ab x*(hi-lo) := by
  have hb : ab (2*v-hi-lo)≤hi-lo := by apply ab_of_bound <;> grind
  have hm := OrderedRing.mul_le_mul_of_nonneg_left hb (ab_nonneg x)
  have ht := le_ab (x*(2*v-hi-lo)); rw [ab_mul] at ht
  exact Std.le_trans ht hm

theorem scalar_bound (x1 x2 x3 x4 a b c d : R) (hs : x1+x2+x3+x4=0) (hd : x1*a+x2*b+x3*c+x4*d=1) :
    4≤(ab x1+ab x2+ab x3+ab x4)*cyc a b c d := by
  let lo := min4 a b c d; let hi := max4 a b c d
  obtain ⟨hl1,hl2,hl3,hl4,_⟩ := min4_spec a b c d
  obtain ⟨hh1,hh2,hh3,hh4,_⟩ := max4_spec a b c d
  have h1 := centered_term x1 a lo hi hl1 hh1
  have h2 := centered_term x2 b lo hi hl2 hh2
  have h3 := centered_term x3 c lo hi hl3 hh3
  have h4 := centered_term x4 d lo hi hl4 hh4
  have he : x1*(2*a-hi-lo)+x2*(2*b-hi-lo)+x3*(2*c-hi-lo)+x4*(2*d-hi-lo)=2 := by grind
  have he' : ab x1*(hi-lo)+ab x2*(hi-lo)+ab x3*(hi-lo)+ab x4*(hi-lo)=(ab x1+ab x2+ab x3+ab x4)*(hi-lo) := by grind
  have hp : 2≤(ab x1+ab x2+ab x3+ab x4)*(hi-lo) := by grind
  have hn : 0≤ab x1+ab x2+ab x3+ab x4 := by
    have n1 := ab_nonneg x1; have n2 := ab_nonneg x2; have n3 := ab_nonneg x3; have n4 := ab_nonneg x4; grind
  have h5 := OrderedRing.mul_le_mul_of_nonneg_left (cyc_range a b c d) hn
  change (ab x1+ab x2+ab x3+ab x4)*(2*(hi-lo)) ≤ (ab x1+ab x2+ab x3+ab x4)*cyc a b c d at h5
  have he'' : (ab x1+ab x2+ab x3+ab x4)*(2*(hi-lo))=2*((ab x1+ab x2+ab x3+ab x4)*(hi-lo)) := by grind
  grind

def colNorm (U : Mat 5 3 R) (k : Fin 3) : R := s5 (fun i => ab (U i k))
def rowNorm (V : Mat 3 5 R) (k : Fin 3) : R := s5 (fun j => ab (V k j))
def norm53 (U : Mat 5 3 R) : R := s3 (colNorm U)
def norm35 (V : Mat 3 5 R) : R := s3 (rowNorm V)
def norm54 (X : Mat 5 4 R) : R := s4 (fun k => s5 (fun i => ab (X i k)))
def norm45 (Y : Mat 4 5 R) : R := s4 (fun i => s5 (fun j => ab (Y i j)))

theorem col_nonneg (U : Mat 5 3 R) (k : Fin 3) : 0≤colNorm U k := by
  have a := ab_nonneg (U 0 k); have b := ab_nonneg (U 1 k); have c := ab_nonneg (U 2 k)
  have d := ab_nonneg (U 3 k); have e := ab_nonneg (U 4 k)
  unfold colNorm s5; grind

theorem row_nonneg (V : Mat 3 5 R) (k : Fin 3) : 0≤rowNorm V k := by
  have a := ab_nonneg (V k 0); have b := ab_nonneg (V k 1); have c := ab_nonneg (V k 2)
  have d := ab_nonneg (V k 3); have e := ab_nonneg (V k 4)
  unfold rowNorm s5; grind

theorem component_bound (U : Mat 5 3 R) (V : Mat 3 5 R) (h : ∀ i j, mul3 U V i j = target i j) (k : Fin 3) :
  4≤colNorm U k*rowNorm V k := by
  have hs := column_relation U V h k
  have hd := pairing U V h k
  let a := V k 0-V k 1+V k 2
  let b := -(V k 1-V k 2)
  let c := V k 2
  have hs' : U 0 k + (-U 1 k) + U 2 k + (-U 3 k)=0 := by grind
  have hd' : U 0 k*a+(-U 1 k)*b+U 2 k*c+(-U 3 k)*0=1 := by
    dsimp [a,b,c]; grind
  have hscalar := scalar_bound (U 0 k) (-U 1 k) (U 2 k) (-U 3 k) a b c 0 hs' hd'
  rw [ab_neg,ab_neg] at hscalar
  have ex := extra_relation U V h k
  have e0 : a-b=V k 0 := by dsimp [a,b]; grind
  have e1 : b-c= -(V k 1) := by dsimp [b,c]; grind
  have e2 : c-0=V k 2 := by dsimp [c]; grind
  have e3 : 0-a= -(V k 3) := by dsimp [a]; grind
  have erow : cyc a b c 0=ab (V k 0)+ab (V k 1)+ab (V k 2)+ab (V k 3) := by
    unfold cyc; rw [e0,e1,e2,e3,ab_neg,ab_neg]
  rw [erow] at hscalar
  let au := ab (U 0 k)+ab (U 1 k)+ab (U 2 k)+ab (U 3 k)
  let av := ab (V k 0)+ab (V k 1)+ab (V k 2)+ab (V k 3)
  have hn : 0≤av := by
    have a0 := ab_nonneg (V k 0); have a1 := ab_nonneg (V k 1)
    have a2 := ab_nonneg (V k 2); have a3 := ab_nonneg (V k 3)
    dsimp [av]; grind
  have hu : au≤colNorm U k := by
    have q := ab_nonneg (U 4 k); simp [au,colNorm,s5]; grind
  have hv : av≤rowNorm V k := by
    have q := ab_nonneg (V k 4); simp [av,rowNorm,s5]; grind
  change 4≤au*av at hscalar
  exact Std.le_trans hscalar (Std.le_trans (OrderedRing.mul_le_mul_of_nonneg_right hu hn) (OrderedRing.mul_le_mul_of_nonneg_left hv (col_nonneg U k)))

theorem amgm8 (a b : R) (ha : 0≤a) (hb : 0≤b) (h : 16≤a*b) : 8≤a+b := by
  have hs := OrderedRing.sq_nonneg (a := a-b)
  have hq : (a+b)^2=(a-b)^2+4*(a*b) := by grind
  have hbig : 64≤(a+b)^2 := by grind
  apply Classical.byContradiction; intro hn
  have hlt : a+b<8 := by grind
  have hpos : 0≤a+b := by grind
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left (show a+b≤8 by grind) hpos
  have h2 := OrderedRing.mul_lt_mul_of_pos_right hlt (show 0<(8:R) by grind)
  have h3 : (a+b)^2=(a+b)*(a+b) := by grind
  grind

theorem cross8 (a b c d : R) (ha : 0≤a) (hb : 0≤b) (hc : 0≤c) (hd : 0≤d) (h1 : 4≤a*b) (h2 : 4≤c*d) : 8≤a*d+c*b := by
  have h3 := OrderedRing.mul_le_mul_of_nonneg_right h1 (OrderedRing.mul_nonneg hc hd)
  have h4 := OrderedRing.mul_le_mul_of_nonneg_left h2 (show 0≤(4:R) by grind)
  have h5 : (a*b)*(c*d)=(a*d)*(c*b) := by grind
  have hp : 16≤(a*d)*(c*b) := by grind
  exact amgm8 _ _ (OrderedRing.mul_nonneg ha hd) (OrderedRing.mul_nonneg hc hb) hp

theorem product36 (a b c d e f : R) (ha : 0≤a) (hb : 0≤b) (hc : 0≤c) (hd : 0≤d) (he : 0≤e) (hf : 0≤f)
    (h1 : 4≤a*b) (h2 : 4≤c*d) (h3 : 4≤e*f) : 36≤(a+c+e)*(b+d+f) := by
  have p := cross8 a b c d ha hb hc hd h1 h2
  have q := cross8 a b e f ha hb he hf h1 h3
  have r := cross8 c d e f hc hd he hf h2 h3
  have eq : (a+c+e)*(b+d+f)=a*b+c*d+e*f+(a*d+c*b)+(a*f+e*b)+(c*f+e*d) := by grind
  grind

theorem all_factors_bound (U : Mat 5 3 R) (V : Mat 3 5 R) (h : ∀ i j, mul3 U V i j = target i j) : 36≤norm53 U*norm35 V := by
  exact product36 _ _ _ _ _ _ (col_nonneg U 0) (row_nonneg V 0) (col_nonneg U 1) (row_nonneg V 1) (col_nonneg U 2) (row_nonneg V 2)
    (component_bound U V h 0) (component_bound U V h 1) (component_bound U V h 2)

theorem originalX_norm : norm54 (X0 : Mat 5 4 R)=4 := by
  have h0 : ab (0:R)=0 := ab_pos (by grind)
  have h1 : ab (1:R)=1 := ab_pos (by grind)
  simp [norm54,s4,s5,X0,h0,h1] <;> grind

theorem originalY_norm : norm45 (Y0 : Mat 4 5 R)=8 := by
  have h0 : ab (0:R)=0 := ab_pos (by grind)
  have h1 : ab (1:R)=1 := ab_pos (by grind)
  simp [norm45,s4,s5,Y0,h0,h1] <;> grind

theorem original_dependent : rowDependent (Y0 : Mat 4 5 R) := by
  refine ⟨rel,⟨0,?_⟩,?_⟩
  · simp [rel]; grind
  · intro j; rcases fin5cases j with rfl|rfl|rfl|rfl|rfl <;> simp [rel,s4,Y0] <;> grind

theorem no_compression (U : Mat 5 3 R) (V : Mat 3 5 R) (h : ∀ i j, mul3 U V i j = mul4 X0 Y0 i j) :
  ¬ (norm53 U≤norm54 X0 ∧ norm35 V≤norm45 Y0) := by
  intro ⟨hu,hv⟩
  have ht : ∀ i j, mul3 U V i j=target i j := by intro i j; rw [h i j,original_product]
  have hb := all_factors_bound U V ht
  rw [originalX_norm] at hu; rw [originalY_norm] at hv
  have hn : 0≤norm35 V := by
    have h0 := row_nonneg V 0; have h1 := row_nonneg V 1; have h2 := row_nonneg V 2
    unfold norm35 s3; grind
  have hl := OrderedRing.mul_le_mul_of_nonneg_right hu hn
  have hh := OrderedRing.mul_le_mul_of_nonneg_left hv (show 0≤(4:R) by grind)
  grind

theorem counterexample : rowDependent (Y0 : Mat 4 5 R) ∧ norm54 (X0 : Mat 5 4 R)=4 ∧ norm45 (Y0 : Mat 4 5 R)=8 ∧
  ¬ ∃ (U : Mat 5 3 R) (V : Mat 3 5 R), (∀ i j, mul3 U V i j=mul4 X0 Y0 i j) ∧ norm53 U≤norm54 X0 ∧ norm35 V≤norm45 Y0 := by
  refine ⟨original_dependent,originalX_norm,originalY_norm,?_⟩
  intro ⟨U,V,hp,hu,hv⟩; exact no_compression U V hp ⟨hu,hv⟩

-- Star basis, in the unsigned-incidence hyperplane: e0+e3,e1-e3,e2+e3.
def Ustar : Mat 5 3 R := fun i k =>
  if i.val=k.val then 1 else if i.val=3 then (if k.val=1 then -1 else 1) else 0
def Vstar : Mat 3 5 R := fun k j => Y0 (Fin.castLE (by decide : 3≤4) k) j

theorem star_product (i j : Fin 5) : mul3 (Ustar : Mat 5 3 R) Vstar i j=target i j := by
  rcases fin5cases i with rfl|rfl|rfl|rfl|rfl <;> rcases fin5cases j with rfl|rfl|rfl|rfl|rfl <;>
    simp [mul3,s3,Ustar,Vstar,Y0,target,Fin.castLE] <;> grind

theorem star_norms : norm53 (Ustar : Mat 5 3 R)=6 ∧ norm35 (Vstar : Mat 3 5 R)=6 := by
  have h0 : ab (0:R)=0 := ab_pos (by grind)
  have h1 : ab (1:R)=1 := ab_pos (by grind)
  have hm : ab (-1:R)=1 := by rw [ab_neg,h1]
  constructor <;> simp [norm53,norm35,s3,s5,colNorm,rowNorm,Ustar,Vstar,Y0,Fin.castLE,h0,h1,hm] <;> grind

#print axioms original_product
#print axioms BC_id
#print axioms CB_id
#print axioms extra_relation
#print axioms column_relation
#print axioms pairing
#print axioms cyc_range
#print axioms scalar_bound
#print axioms component_bound
#print axioms product36
#print axioms all_factors_bound
#print axioms originalX_norm
#print axioms originalY_norm
#print axioms original_dependent
#print axioms no_compression
#print axioms counterexample
#print axioms star_product
#print axioms star_norms
end CycleCompression19
