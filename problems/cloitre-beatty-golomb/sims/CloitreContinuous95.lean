import Std

namespace CloitreContinuous95

-- Exact slope equation: p times the sum of child slopes equals one.
theorem sumUpper (xs : List Rat) (M : Rat) (h : ∀ x ∈ xs, x≤M) :
    xs.sum≤(xs.length:Rat)*M := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hh := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons,List.length_cons,Rat.natCast_add]
    grind

theorem sumLower (xs : List Rat) (m : Rat) (h : ∀ x ∈ xs, m≤x) :
    (xs.length:Rat)*m≤xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hh := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons,List.length_cons,Rat.natCast_add]
    grind

theorem eqUpper (xs : List Rat) (M : Rat) (h : ∀ x ∈ xs, x≤M)
    (he : xs.sum=(xs.length:Rat)*M) : ∀ x∈xs,x=M := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hh : ∀ y∈xs,y≤M := fun y hy => h y (by simp [hy])
    have hs := sumUpper xs M hh
    simp only [List.sum_cons,List.length_cons,Rat.natCast_add] at he
    have ex : x=M := by grind
    have es : xs.sum=(xs.length:Rat)*M := by grind
    intro y hy
    rcases List.mem_cons.mp hy with hy|hy
    · rw [hy,ex]
    · exact ih hh es y hy

theorem eqLower (xs : List Rat) (m : Rat) (h : ∀ x∈xs,m≤x)
    (he : xs.sum=(xs.length:Rat)*m) : ∀ x∈xs,x=m := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hh : ∀ y∈xs,m≤y := fun y hy => h y (by simp [hy])
    have hs := sumLower xs m hh
    simp only [List.sum_cons,List.length_cons,Rat.natCast_add] at he
    have ex : x=m := by grind
    have es : xs.sum=(xs.length:Rat)*m := by grind
    intro y hy
    rcases List.mem_cons.mp hy with hy|hy
    · rw [hy,ex]
    · exact ih hh es y hy

-- Two attained extrema force all their children to be opposite extrema.
theorem extremaAlternate (r : Nat) (m M : Rat) (A B : List Rat)
    (hm : 0<m) (hM : 0<M) (ha : A.length=r) (hb : B.length=r)
    (hAu : ∀ x∈A,x≤M) (hBl : ∀ x∈B,m≤x)
    (heA : m*A.sum=1) (heB : M*B.sum=1) :
    (r:Rat)*m*M=1 ∧ (∀ x∈A,x=M) ∧ (∀ x∈B,x=m) := by
  have hu := sumUpper A M hAu
  have hl := sumLower B m hBl
  rw [ha] at hu
  rw [hb] at hl
  have hu' := Rat.mul_le_mul_of_nonneg_left hu (Rat.le_of_lt hm)
  have hl' := Rat.mul_le_mul_of_nonneg_left hl (Rat.le_of_lt hM)
  have he : (r:Rat)*m*M=1 := by grind
  have ha' : A.sum=(r:Rat)*M := by
    apply Rat.le_antisymm hu
    by_cases hn : (r:Rat)*M≤A.sum
    · exact hn
    exfalso
    have hlt : A.sum<(r:Rat)*M := by grind
    have hlt' := Rat.mul_lt_mul_of_pos_left hlt hm
    grind
  have hb' : B.sum=(r:Rat)*m := by
    apply Rat.le_antisymm _ hl
    by_cases hn : B.sum≤(r:Rat)*m
    · exact hn
    exfalso
    have hlt : (r:Rat)*m<B.sum := by grind
    have hlt' := Rat.mul_lt_mul_of_pos_left hlt hM
    grind
  refine ⟨he,eqUpper A M hAu (by rw [ha];exact ha'),eqLower B m hBl (by rw [hb];exact hb')⟩

-- A nonzero bounded alternating error with multiplier >1 is impossible.
theorem absNegMul (a x : Rat) (ha : 0≤a) : (-a*x).abs=a*x.abs := by
  by_cases hx : 0≤x
  · have hnx : -a*x≤0 := by
      have hm := Rat.mul_nonneg ha hx
      grind
    rw [Rat.abs_of_nonpos hnx,Rat.abs_of_nonneg hx]
    grind
  · have hxx : x≤0 := by grind
    have hnx : 0≤-a*x := by
      have h := Rat.mul_nonneg ha (show 0≤-x by grind)
      grind
    rw [Rat.abs_of_nonneg hnx,Rat.abs_of_nonpos hxx]
    grind

theorem boundedAlternating (a M : Rat) (e : Nat→Rat) (ha : 1<a)
    (hr : ∀ n,e (n+1)= -a*e n) (hb : ∀ n,(e n).abs≤M) : e 0=0 := by
  by_cases hn : e 0=0
  · exact hn
  exfalso
  have hp : 0<(e 0).abs := Rat.abs_pos_iff.mpr hn
  have hg : 0<(a-1)*(e 0).abs := Rat.mul_pos (by grind) hp
  have hlin : ∀ n : Nat,(e 0).abs+(n:Rat)*((a-1)*(e 0).abs) ≤ (e n).abs := by
    intro n
    induction n with
    | zero => simp <;> grind
    | succ n ih =>
      have hn0 := Rat.natCast_nonneg (a := n)
      have hm := Rat.mul_nonneg hn0 (Rat.le_of_lt hg)
      have hlo : (e 0).abs≤(e n).abs := by grind
      have hh := Rat.mul_le_mul_of_nonneg_left hlo (show 0≤a-1 by grind)
      rw [hr,absNegMul a (e n) (by grind),Rat.natCast_add]
      grind
  let d := (a-1)*(e 0).abs
  have hd : 0<d := hg
  let n : Nat := ((M/d).ceil+1).toNat
  have hM : 0≤M := Rat.le_trans (Rat.abs_nonneg) (hb 0)
  have hdiv : 0≤M/d := by
    rw [Rat.div_def]
    exact Rat.mul_nonneg hM (Rat.le_of_lt (Rat.inv_pos.mpr hd))
  have hceil := Rat.le_ceil (x:=M/d)
  have hcn : 0≤(M/d).ceil := Rat.intCast_nonneg.mp (Rat.le_trans hdiv hceil)
  have hc : (n:Rat)=((M/d).ceil:Rat)+1 := by
    unfold n
    rw [←Rat.intCast_natCast,Int.toNat_of_nonneg (by omega),Rat.intCast_add,Rat.intCast_one]
  have hgt : M/d<(n:Rat) := by grind
  have hmul := Rat.mul_lt_mul_of_pos_right hgt hd
  have hcanc : M/d*d=M := by
    exact Rat.div_mul_cancel (by grind : d≠0)
  rw [hcanc] at hmul
  have hbound := hlin n
  have hb' := hb n
  change (e 0).abs+(n:Rat)*d≤(e n).abs at hbound
  grind

-- Local affine-tail recurrence h_{n+2}=h_n-(a-c)h_{n+1}.
theorem tailRecurrence (a c M : Rat) (h : Nat→Rat)
    (ha : 1<a) (hc : 0<c) (hac : a*c=1)
    (hr : ∀ n,h (n+2)=h n-(a-c)*h (n+1))
    (hb : ∀ n, 0≤h n ∧ h n≤M) : h 1=c*h 0 := by
  let e (n:Nat) := h (n+1)-c*h n
  have he : ∀ n,e (n+1) = -a*e n := by
    intro n
    unfold e
    rw [show n+1+1=n+2 by omega,hr]
    grind
  have heb : ∀ n,(e n).abs ≤ (1+c)*M := by
    intro n
    have hn := hb n
    have hn1 := hb (n+1)
    have hu := Rat.mul_le_mul_of_nonneg_left hn.2 (Rat.le_of_lt hc)
    have hl := Rat.mul_nonneg (Rat.le_of_lt hc) hn.1
    unfold e
    by_cases hz : 0≤h (n+1)-c*h n
    · rw [Rat.abs_of_nonneg hz]
      have hcm := Rat.mul_nonneg (Rat.le_of_lt hc) (show 0≤M by grind)
      grind
    · rw [Rat.abs_of_nonpos (by grind : h (n+1)-c*h n≤0)]
      grind
  have he0 := boundedAlternating a ((1+c)*M) e ha he heb
  unfold e at he0
  grind

-- Graph-coordinate representation z=x+a*y, H=x-a*y.
theorem graphLipschitz (a x X y Y : Rat) (ha : 0≤a)
    (hx : x≤X) (hy : y≤Y) :
    ((X-a*Y)-(x-a*y)).abs≤(X+a*Y)-(x+a*y) := by
  have h := Rat.mul_le_mul_of_nonneg_left hy ha
  by_cases he : 0≤(X-a*Y)-(x-a*y)
  · rw [Rat.abs_of_nonneg he];grind
  · rw [Rat.abs_of_nonpos (by grind : (X-a*Y)-(x-a*y)≤0)];grind

theorem coordinateError (a x y X Y u v : Rat) (ha : 0≤a)
    (hx : -u≤X-x ∧ X-x≤u) (hy : -v≤Y-y ∧ Y-y≤v) :
    - (u+a*v)≤(X+a*Y)-(x+a*y) ∧ (X+a*Y)-(x+a*y)≤u+a*v ∧
    - (u+a*v)≤(X-a*Y)-(x-a*y) ∧ (X-a*Y)-(x-a*y)≤u+a*v := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hy.1 ha
  have h2 := Rat.mul_le_mul_of_nonneg_left hy.2 ha
  grind

theorem swapScale (a x y : Rat) (ha : a≠0) :
    y+a*(x/(a*a))=(x+a*y)/a ∧
    y-a*(x/(a*a))= -(x-a*y)/a := by
  have hh : a*a≠0 := by grind
  have h1 : (x/(a*a))*(a*a)=x := Rat.div_mul_cancel hh
  have h2 : ((x+a*y)/a)*a=x+a*y := Rat.div_mul_cancel ha
  have h3 : ((-(x-a*y))/a)*a= -(x-a*y) := Rat.div_mul_cancel ha
  constructor
  · have he : (y+a*(x/(a*a)))*a=((x+a*y)/a)*a := by grind
    grind
  · have he : (y-a*(x/(a*a)))*a=(-(x-a*y)/a)*a := by grind
    grind

#print axioms extremaAlternate
#print axioms boundedAlternating
#print axioms tailRecurrence
#print axioms graphLipschitz
#print axioms coordinateError
#print axioms swapScale

end CloitreContinuous95
