import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev F := Fin 17
def cube (x : F) : F := x*x*x
def cval (a b : F) : F := 1-a-b

theorem cubePermutation : forall a b : F, cube a = cube b -> a = b := by decide
theorem noNontrivialCubeRoot : forall a : F, cube a = 1 -> a = 1 := by decide
theorem normalizedSplitTriples : forall a b : F,
    a != 0 -> b != 0 -> cval a b != 0 ->
    a*b+a*cval a b+b*cval a b = 0 ->
    a*b*cval a b = 3 \/ a*b*cval a b = 5 \/ a*b*cval a b = 15 := by decide
theorem nonzeroSquare : forall a : F, a*a = 0 -> a=0 := by decide
theorem depressedCubic : forall a d : F,
    a != 0 -> a*(5-6*d)=0 -> d=15 := by decide
#print axioms cubePermutation
#print axioms noNontrivialCubeRoot
#print axioms normalizedSplitTriples
#print axioms nonzeroSquare
#print axioms depressedCubic
