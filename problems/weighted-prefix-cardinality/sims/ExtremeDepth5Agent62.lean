import Std.Tactic
namespace ExtremeDepth5Agent62
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev State := Fin 243
@[inline] def d (x : State) (i : Nat) : Nat := x.val / (3^(i%5)) % 3
@[inline] def pc (x : State) : Nat :=
  (List.range 5).foldl (fun s i => s + if d x i == 1 then 1 else 0) 0
@[inline] def h (a b : Nat) : Int :=
  if (b+3-a)%3 == 1 then 1 else if (a+3-b)%3 == 1 then -1 else 0
@[inline] def corr (p : State) : Int :=
  (List.range 5).foldl (fun s i => s + h (d p i) (d p (i+2))) 0
@[inline] def valid0 (p t : State) : Bool :=
  (List.range 5).all fun i => !(d t i == 1 && d p i != 0) && !(d t i == 2 && d p i == 1)
@[inline] def valid2 (p t : State) : Bool :=
  (List.range 5).all fun i => !(d t i == 1 && d p (i+1) != 2)
@[inline] def c5 (p t : State) (i : Nat) : Bool :=
  (d p i == 0 || d t (i+2) == 2) && (d t i == 0 || d p (i+3) == 2)
@[inline] def c40 (p t : State) (i : Nat) : Bool :=
  d t i == 0 && (d p i == 0 || d p (i+2) == 2)
@[inline] def c42 (p t : State) (i : Nat) : Bool :=
  d t (i+1) == 2 && (d p i == 0 || d p (i+2) == 2)
@[inline] def r42 (p : State) (i : Nat) : Bool :=
  d p i != 1 || d p (i+2) == 2
@[inline] def score0 (p t : State) : Nat := pc p + pc t +
  (List.range 5).foldl (fun s i => s + if c40 p t i || c5 p t i then 1 else 0) 0
@[inline] def score2 (p t : State) : Nat := pc p + pc t +
  (List.range 5).foldl (fun s i => s + if c42 p t i || (r42 p i && c5 p t (i+4)) then 1 else 0) 0
def good0 (p : State) : Prop := forall t : State, valid0 p t = true -> 3*(Int.ofNat (score0 p t)-5) <= corr p
def good2 (p : State) : Prop := forall t : State, valid2 p t = true -> 3*(Int.ofNat (score2 p t)-5) <= corr p

def reps : List Nat := [0, 1, 2, 4, 5, 7, 8, 10, 11, 13, 14, 16, 17, 19, 20, 22, 23, 25, 26, 31, 32, 34, 35, 38, 40, 41, 43, 44, 47, 49, 50, 52, 53, 61, 62, 67, 68, 70, 71, 76, 77, 79, 80, 121, 122, 125, 131, 134, 152, 161, 242]
def rotate (p : State) (j : Fin 5) : State :=
  Fin.ofNat 243 (p.val / 3^j.val + (p.val % 3^j.val) * 3^(5-j.val))
theorem reps_complete : forall p : State, Exists fun j : Fin 5 => (rotate p j).val ∈ reps := by decide
#print axioms reps_complete

theorem check0_0 : good0 0 := by unfold good0; decide
theorem check0_1 : good0 1 := by unfold good0; decide
theorem check0_2 : good0 2 := by unfold good0; decide
theorem check0_4 : good0 4 := by unfold good0; decide
theorem check0_5 : good0 5 := by unfold good0; decide
theorem check0_7 : good0 7 := by unfold good0; decide
theorem check0_8 : good0 8 := by unfold good0; decide
theorem check0_10 : good0 10 := by unfold good0; decide
theorem check0_11 : good0 11 := by unfold good0; decide
theorem check0_13 : good0 13 := by unfold good0; decide
theorem check0_14 : good0 14 := by unfold good0; decide
theorem check0_16 : good0 16 := by unfold good0; decide
theorem check0_17 : good0 17 := by unfold good0; decide
theorem check0_19 : good0 19 := by unfold good0; decide
theorem check0_20 : good0 20 := by unfold good0; decide
theorem check0_22 : good0 22 := by unfold good0; decide
theorem check0_23 : good0 23 := by unfold good0; decide
theorem check0_25 : good0 25 := by unfold good0; decide
theorem check0_26 : good0 26 := by unfold good0; decide
theorem check0_31 : good0 31 := by unfold good0; decide
theorem check0_32 : good0 32 := by unfold good0; decide
theorem check0_34 : good0 34 := by unfold good0; decide
theorem check0_35 : good0 35 := by unfold good0; decide
theorem check0_38 : good0 38 := by unfold good0; decide
theorem check0_40 : good0 40 := by unfold good0; decide
theorem check0_41 : good0 41 := by unfold good0; decide
theorem check0_43 : good0 43 := by unfold good0; decide
theorem check0_44 : good0 44 := by unfold good0; decide
theorem check0_47 : good0 47 := by unfold good0; decide
theorem check0_49 : good0 49 := by unfold good0; decide
theorem check0_50 : good0 50 := by unfold good0; decide
theorem check0_52 : good0 52 := by unfold good0; decide
theorem check0_53 : good0 53 := by unfold good0; decide
theorem check0_61 : good0 61 := by unfold good0; decide
theorem check0_62 : good0 62 := by unfold good0; decide
theorem check0_67 : good0 67 := by unfold good0; decide
theorem check0_68 : good0 68 := by unfold good0; decide
theorem check0_70 : good0 70 := by unfold good0; decide
theorem check0_71 : good0 71 := by unfold good0; decide
theorem check0_76 : good0 76 := by unfold good0; decide
theorem check0_77 : good0 77 := by unfold good0; decide
theorem check0_79 : good0 79 := by unfold good0; decide
theorem check0_80 : good0 80 := by unfold good0; decide
theorem check0_121 : good0 121 := by unfold good0; decide
theorem check0_122 : good0 122 := by unfold good0; decide
theorem check0_125 : good0 125 := by unfold good0; decide
theorem check0_131 : good0 131 := by unfold good0; decide
theorem check0_134 : good0 134 := by unfold good0; decide
theorem check0_152 : good0 152 := by unfold good0; decide
theorem check0_161 : good0 161 := by unfold good0; decide
theorem check0_242 : good0 242 := by unfold good0; decide
theorem check2_0 : good2 0 := by unfold good2; decide
theorem check2_1 : good2 1 := by unfold good2; decide
theorem check2_2 : good2 2 := by unfold good2; decide
theorem check2_4 : good2 4 := by unfold good2; decide
theorem check2_5 : good2 5 := by unfold good2; decide
theorem check2_7 : good2 7 := by unfold good2; decide
theorem check2_8 : good2 8 := by unfold good2; decide
theorem check2_10 : good2 10 := by unfold good2; decide
theorem check2_11 : good2 11 := by unfold good2; decide
theorem check2_13 : good2 13 := by unfold good2; decide
theorem check2_14 : good2 14 := by unfold good2; decide
theorem check2_16 : good2 16 := by unfold good2; decide
theorem check2_17 : good2 17 := by unfold good2; decide
theorem check2_19 : good2 19 := by unfold good2; decide
theorem check2_20 : good2 20 := by unfold good2; decide
theorem check2_22 : good2 22 := by unfold good2; decide
theorem check2_23 : good2 23 := by unfold good2; decide
theorem check2_25 : good2 25 := by unfold good2; decide
theorem check2_26 : good2 26 := by unfold good2; decide
theorem check2_31 : good2 31 := by unfold good2; decide
theorem check2_32 : good2 32 := by unfold good2; decide
theorem check2_34 : good2 34 := by unfold good2; decide
theorem check2_35 : good2 35 := by unfold good2; decide
theorem check2_38 : good2 38 := by unfold good2; decide
theorem check2_40 : good2 40 := by unfold good2; decide
theorem check2_41 : good2 41 := by unfold good2; decide
theorem check2_43 : good2 43 := by unfold good2; decide
theorem check2_44 : good2 44 := by unfold good2; decide
theorem check2_47 : good2 47 := by unfold good2; decide
theorem check2_49 : good2 49 := by unfold good2; decide
theorem check2_50 : good2 50 := by unfold good2; decide
theorem check2_52 : good2 52 := by unfold good2; decide
theorem check2_53 : good2 53 := by unfold good2; decide
theorem check2_61 : good2 61 := by unfold good2; decide
theorem check2_62 : good2 62 := by unfold good2; decide
theorem check2_67 : good2 67 := by unfold good2; decide
theorem check2_68 : good2 68 := by unfold good2; decide
theorem check2_70 : good2 70 := by unfold good2; decide
theorem check2_71 : good2 71 := by unfold good2; decide
theorem check2_76 : good2 76 := by unfold good2; decide
theorem check2_77 : good2 77 := by unfold good2; decide
theorem check2_79 : good2 79 := by unfold good2; decide
theorem check2_80 : good2 80 := by unfold good2; decide
theorem check2_121 : good2 121 := by unfold good2; decide
theorem check2_122 : good2 122 := by unfold good2; decide
theorem check2_125 : good2 125 := by unfold good2; decide
theorem check2_131 : good2 131 := by unfold good2; decide
theorem check2_134 : good2 134 := by unfold good2; decide
theorem check2_152 : good2 152 := by unfold good2; decide
theorem check2_161 : good2 161 := by unfold good2; decide
theorem check2_242 : good2 242 := by unfold good2; decide

#print axioms check0_0
#print axioms check0_1
#print axioms check0_2
#print axioms check0_4
#print axioms check0_5
#print axioms check0_7
#print axioms check0_8
#print axioms check0_10
#print axioms check0_11
#print axioms check0_13
#print axioms check0_14
#print axioms check0_16
#print axioms check0_17
#print axioms check0_19
#print axioms check0_20
#print axioms check0_22
#print axioms check0_23
#print axioms check0_25
#print axioms check0_26
#print axioms check0_31
#print axioms check0_32
#print axioms check0_34
#print axioms check0_35
#print axioms check0_38
#print axioms check0_40
#print axioms check0_41
#print axioms check0_43
#print axioms check0_44
#print axioms check0_47
#print axioms check0_49
#print axioms check0_50
#print axioms check0_52
#print axioms check0_53
#print axioms check0_61
#print axioms check0_62
#print axioms check0_67
#print axioms check0_68
#print axioms check0_70
#print axioms check0_71
#print axioms check0_76
#print axioms check0_77
#print axioms check0_79
#print axioms check0_80
#print axioms check0_121
#print axioms check0_122
#print axioms check0_125
#print axioms check0_131
#print axioms check0_134
#print axioms check0_152
#print axioms check0_161
#print axioms check0_242
#print axioms check2_0
#print axioms check2_1
#print axioms check2_2
#print axioms check2_4
#print axioms check2_5
#print axioms check2_7
#print axioms check2_8
#print axioms check2_10
#print axioms check2_11
#print axioms check2_13
#print axioms check2_14
#print axioms check2_16
#print axioms check2_17
#print axioms check2_19
#print axioms check2_20
#print axioms check2_22
#print axioms check2_23
#print axioms check2_25
#print axioms check2_26
#print axioms check2_31
#print axioms check2_32
#print axioms check2_34
#print axioms check2_35
#print axioms check2_38
#print axioms check2_40
#print axioms check2_41
#print axioms check2_43
#print axioms check2_44
#print axioms check2_47
#print axioms check2_49
#print axioms check2_50
#print axioms check2_52
#print axioms check2_53
#print axioms check2_61
#print axioms check2_62
#print axioms check2_67
#print axioms check2_68
#print axioms check2_70
#print axioms check2_71
#print axioms check2_76
#print axioms check2_77
#print axioms check2_79
#print axioms check2_80
#print axioms check2_121
#print axioms check2_122
#print axioms check2_125
#print axioms check2_131
#print axioms check2_134
#print axioms check2_152
#print axioms check2_161
#print axioms check2_242
end ExtremeDepth5Agent62
