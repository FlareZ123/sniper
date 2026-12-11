import Lean

-- Scalar consequences of G4 at a common mean, with H(a,a)=1/2.
-- Scale evaluations by four, so H(a,a) is 2 and Q sums are 4.
theorem equalQ (qa qb qc : Int) (h1 : qb + qc = 4) (h2 : qa + qc = 4) (h3 : qa + qb = 4) :
    qa = 2 ∧ qb = 2 ∧ qc = 2 := by omega

theorem vanishNorms (s1 s2 s3 : Int) (h1 : s1 - s2 - s3 = 0)
    (h2 : s2 - s1 - s3 = 0) (h3 : s3 - s1 - s2 = 0) :
    s1 = 0 ∧ s2 = 0 ∧ s3 = 0 := by omega

theorem tripleProduct (q d n t : Int) (hq : q = 2) (hG1 : q - 2*d = 4)
    (hn : n = 0) (hd : d = n - t) : t = 1 := by omega

theorem diagObstruction (x y z : Int) (h1 : -x = 0) (h2 : -y = 0) (h3 : -z = 0) :
    x = 0 ∧ y = 0 ∧ z = 0 := by omega

theorem scalarCommon (a b c : Int) (h1 : b+c=a) (h2 : a+c=b) (h3 : a+b=c) :
    a=0 ∧ b=0 ∧ c=0 := by omega

#print axioms equalQ
#print axioms vanishNorms
#print axioms tripleProduct
#print axioms diagObstruction
#print axioms scalarCommon
