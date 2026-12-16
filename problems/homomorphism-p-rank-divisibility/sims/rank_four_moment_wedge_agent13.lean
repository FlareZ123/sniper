import Std

namespace RankFourMomentWedgeAgent13

def bxor (a b : Nat) : Nat := Nat.xor a b

def indep3 (a b c : Nat) : Bool :=
  [a, b, c, bxor a b, bxor a c, bxor b c, bxor (bxor a b) c].all (fun x => x != 0)

def indep4 (a b c d : Nat) : Bool :=
  [a, b, c, d,
   bxor a b, bxor a c, bxor a d, bxor b c, bxor b d, bxor c d,
   bxor (bxor a b) c, bxor (bxor a b) d,
   bxor (bxor a c) d, bxor (bxor b c) d,
   bxor (bxor (bxor a b) c) d].all (fun x => x != 0)

-- A non-basis-permutation C2^2 stabilizer.
-- e1=1, e2=2, e3=4, e4=8.
def vS1 : List Nat := [1, 3, 5, 7]
def vS2 : List Nat := [2]
def vS3 : List Nat := [4]
def vS4 : List Nat := [8]

def vFrames : List (Nat × Nat × Nat × Nat) :=
  vS1.flatMap (fun a =>
    vS2.flatMap (fun b =>
      vS3.flatMap (fun c => vS4.map (fun d => (a,b,c,d)))))

def vFrameCount : Nat :=
  (vFrames.filter (fun t => indep4 t.1 t.2.1 t.2.2.1 t.2.2.2)).length

def transvection (v x : Nat) : Nat :=
  if x % 2 = 1 then bxor x v else x

def vParams : List Nat := [0, 2, 4, 6]

def preservesV (v : Nat) : Bool :=
  vS1.all (fun x => vS1.contains (transvection v x)) &&
  vS2.all (fun x => vS2.contains (transvection v x)) &&
  vS3.all (fun x => vS3.contains (transvection v x)) &&
  vS4.all (fun x => vS4.contains (transvection v x))

def vParamsClosed : Bool :=
  vParams.all (fun v => vParams.all (fun w => vParams.contains (bxor v w)))

def vInvolutive : Bool :=
  vParams.all (fun v =>
    (List.range 16).all (fun x => transvection v (transvection v x) == x))

def vImagesDistinct : Bool :=
  (vParams.map (fun v => transvection v 1)).Nodup

theorem v_moment_vectors_are_rank_three : indep3 2 4 8 = true := by decide

theorem v_first_moment_is_zero : bxor (bxor 1 3) (bxor 5 7) = 0 := by decide

theorem v_support_union_has_rank_four : indep4 1 2 4 8 = true := by decide

theorem v_compatible_basis_count_eq_four : vFrameCount = 4 := by decide

theorem v_support_stabilizer_preserves_all_colors : vParams.all preservesV = true := by decide

theorem v_stabilizer_parameter_space_is_closed : vParamsClosed = true := by decide

theorem v_transvections_are_involutions : vInvolutive = true := by decide

theorem v_transvections_are_distinct : vImagesDistinct = true := by decide

-- A larger non-basis-permutation C2^3 stabilizer, for comparison.
def uS1 : List Nat := [1, 3, 5, 7, 9, 11, 13, 15]
def uS2 : List Nat := [2]
def uS3 : List Nat := [4]
def uS4 : List Nat := [8]

def uFrames : List (Nat × Nat × Nat × Nat) :=
  uS1.flatMap (fun a =>
    uS2.flatMap (fun b =>
      uS3.flatMap (fun c => uS4.map (fun d => (a,b,c,d)))))

def uFrameCount : Nat :=
  (uFrames.filter (fun t => indep4 t.1 t.2.1 t.2.2.1 t.2.2.2)).length

def uParams : List Nat := [0, 2, 4, 6, 8, 10, 12, 14]

def preservesU (v : Nat) : Bool :=
  uS1.all (fun x => uS1.contains (transvection v x)) &&
  uS2.all (fun x => uS2.contains (transvection v x)) &&
  uS3.all (fun x => uS3.contains (transvection v x)) &&
  uS4.all (fun x => uS4.contains (transvection v x))

def uParamsClosed : Bool :=
  uParams.all (fun v => uParams.all (fun w => uParams.contains (bxor v w)))

def uInvolutive : Bool :=
  uParams.all (fun v =>
    (List.range 16).all (fun x => transvection v (transvection v x) == x))

def uImagesDistinct : Bool :=
  (uParams.map (fun v => transvection v 1)).Nodup

theorem u_moment_vectors_are_rank_three : indep3 2 4 8 = true := by decide

theorem u_first_moment_is_zero :
    bxor (bxor (bxor 1 3) 5) (bxor (bxor 7 9) (bxor (bxor 11 13) 15)) = 0 := by decide

theorem u_support_union_has_rank_four : indep4 1 2 4 8 = true := by decide

theorem u_compatible_basis_count_eq_eight : uFrameCount = 8 := by decide

theorem u_support_stabilizer_preserves_all_colors : uParams.all preservesU = true := by decide

theorem u_stabilizer_parameter_space_is_closed : uParamsClosed = true := by decide

theorem u_transvections_are_involutions : uInvolutive = true := by decide

theorem u_transvections_are_distinct : uImagesDistinct = true := by decide

end RankFourMomentWedgeAgent13
