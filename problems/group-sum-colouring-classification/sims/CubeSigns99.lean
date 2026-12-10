import Std

namespace CubeSigns99

def eval (x : Int) : List Int -> Int
  | [] => 0
  | a :: as => a + x * eval x as

def NN : List Int -> Prop
  | [] => True
  | a :: as => 0 <= a /\ NN as

instance decNN (l : List Int) : Decidable (NN l) :=
  match l with
  | [] => isTrue trivial
  | a :: as => @instDecidableAnd (0 <= a) (NN as) (inferInstance) (decNN as)

theorem eval_nn (x : Int) (hx : 0 <= x) (l : List Int) (h : NN l) :
    0 <= eval x l := by
  induction l with
  | nil => simp [eval]
  | cons a as ih =>
    change 0 <= a /\ NN as at h
    have hm := Int.mul_nonneg hx (ih h.2)
    simp only [eval]
    omega

theorem eval_pos (x a : Int) (hx : 0 <= x) (ha : 0 < a)
    (l : List Int) (hl : NN l) : 0 < eval x (a :: l) := by
  have hm := Int.mul_nonneg hx (eval_nn x hx l hl)
  simp only [eval]
  omega

-- Coefficients in x=h-16, in ascending degree. Sign reversals and
-- factor two clear the negative polynomials and half-integer bounds.
def minusB : List Int := [191785799,96996393,21038942,2537070,183698,7986,193,2]
def minusU : List Int := [152127178,79282286,17735005,2207642,165175,7429,186,2]
def minus2Delta : List Int := [22210728,11996179,2594189,291495,18099,592,8]
def twoMargin : List Int := [3130769074163272,3364456496065174,1648926914384282,489241140034231,98229224356545,14113586838108,1494617674233,118222385562,6989724646,305264079,9577028,204478,2664,16]
def J : List Int := [4256569073905,3315939529973,1175010221903,250006004765,35489733461,3529398722,250918053,12752950,454128,10791,154,1]
def posMargin : List Int := [8549933396,4888411271,1223832125,175253403,15702542,901527,32392,666,6]

theorem negative_B (x : Int) (hx : 0 <= x) : 0 < eval x minusB := by
  exact eval_pos x 191785799 hx (by decide) _ (by decide)
theorem negative_U (x : Int) (hx : 0 <= x) : 0 < eval x minusU := by
  exact eval_pos x 152127178 hx (by decide) _ (by decide)
theorem negative_Delta (x : Int) (hx : 0 <= x) : 0 < eval x minus2Delta := by
  exact eval_pos x 22210728 hx (by decide) _ (by decide)
theorem square_margin (x : Int) (hx : 0 <= x) : 0 < eval x twoMargin := by
  exact eval_pos x 3130769074163272 hx (by decide) _ (by decide)
theorem positive_J (x : Int) (hx : 0 <= x) : 0 < eval x J := by
  exact eval_pos x 4256569073905 hx (by decide) _ (by decide)
theorem positive_margin (x : Int) (hx : 0 <= x) : 0 < eval x posMargin := by
  exact eval_pos x 8549933396 hx (by decide) _ (by decide)

-- Common annihilating polynomial degree <= 2h(h-1); each cube
-- replacement uses eight vertices per factor and m=3n/2 edges.
theorem size_bound (n m h d : Nat) (hm : 2*m = 3*n)
    (hd : d <= 2*h*(h-1)) : n+8*d*m <= n*(1+24*h*(h-1)) := by
  have h1 : d*m <= (2*h*(h-1))*m := Nat.mul_le_mul_right m hd
  have h2 : (2*h*(h-1))*m = (3*n)*h*(h-1) := by
    calc
      (2*h*(h-1))*m = (2*m)*h*(h-1) := by ac_rfl
      _ = (3*n)*h*(h-1) := by rw [hm]
  calc
    n+8*d*m = n+8*(d*m) := by rw [Nat.mul_assoc]
    _ <= n+8*((2*h*(h-1))*m) := Nat.add_le_add_left (Nat.mul_le_mul_left 8 h1) n
    _ = n+8*((3*n)*h*(h-1)) := by rw [h2]
    _ = n*(1+24*h*(h-1)) := by
      rw [Nat.mul_add, Nat.mul_one]
      have hn : 8*(3*n*h*(h-1)) = n*(24*h*(h-1)) := by
        calc
          8*(3*n*h*(h-1)) = (8*3)*n*h*(h-1) := by rw [Nat.mul_assoc 8 3]; simp only [Nat.mul_assoc]
          _ = 24*n*h*(h-1) := rfl
          _ = n*(24*h*(h-1)) := by ac_rfl
      rw [hn]

#print axioms negative_B
#print axioms negative_U
#print axioms negative_Delta
#print axioms square_margin
#print axioms positive_J
#print axioms positive_margin
#print axioms size_bound
end CubeSigns99
