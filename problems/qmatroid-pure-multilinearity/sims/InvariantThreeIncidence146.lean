import Std

/- Exact incidence arithmetic for the invariant-three, a=4, n2=0 branch.
   n0,n1,n2 count nonzero functionals by rank of their 2x3 restriction map.
   A,B,C count the seven 2-planes by dim(T1(P)+T2(P)) = 2,3,4. -/

theorem functional_rank_counts (n0 n1 n2 : Int)
    (htotal : n0 + n1 + n2 = 31)
    (hinc : 7*n0 + 3*n1 + n2 = 49) :
    n1 = 9 - 3*n0 /\ n2 = 22 + 2*n0 := by omega

theorem plane_profile_equation (n0 A B C : Int)
    (hplanes : A + B + C = 7)
    (hinc : 7*A + 3*B + C = 9 + 4*n0) :
    3*A + B = 1 + 2*n0 := by omega

theorem full_span_profile (A B C : Int)
    (hplanes : A + B + C = 7)
    (hinc : 7*A + 3*B + C = 9)
    (hA : 0 <= A) (hB : 0 <= B) (hC : 0 <= C) :
    A = 0 /\ B = 1 /\ C = 6 := by omega

theorem codim_one_profiles (A B C : Int)
    (hplanes : A + B + C = 7)
    (hinc : 7*A + 3*B + C = 13)
    (hA : 0 <= A) (hB : 0 <= B) (hC : 0 <= C) :
    (A = 0 /\ B = 3 /\ C = 4) \/ (A = 1 /\ B = 0 /\ C = 6) := by omega

theorem common_image_profile_equation (A B C : Int)
    (hplanes : A + B + C = 7)
    (hinc : 7*A + 3*B + C = 21) :
    3*A + B = 7 := by omega

theorem common_image_profile_singer (A B C : Int)
    (hplanes : A + B + C = 7)
    (hinc : 7*A + 3*B + C = 21)
    (hgeometry : A = 0) :
    B = 7 /\ C = 0 := by omega

#print axioms functional_rank_counts
#print axioms plane_profile_equation
#print axioms full_span_profile
#print axioms codim_one_profiles
#print axioms common_image_profile_equation
#print axioms common_image_profile_singer
