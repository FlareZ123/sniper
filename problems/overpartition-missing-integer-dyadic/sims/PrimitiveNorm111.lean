import Lean

namespace PrimitiveNorm111

def norm (c A B : Int) : Int := A*A + A*B + c*B*B

def Admissible (A B : Int) : Prop := A % 2 = 0 ∧ B % 2 = 1

def Rep (c : Int) (t : Nat) : Prop :=
  ∃ A B : Int, Admissible A B ∧ norm c A B = (2:Int)^t

theorem pow2_dvd_cancel_odd (k : Nat) (a b : Int) (hb : b%2=1)
    (h : (2:Int)^k ∣ a*b) : (2:Int)^k ∣ a := by
  induction k generalizing a with
  | zero => simp
  | succ k ih =>
    obtain ⟨q,hq⟩ := h
    rw [Int.pow_succ] at hq
    have h2 : (a*b)%2=0 := by
      rw [hq]
      have he : (2:Int)^k*2*q = 2*((2:Int)^k*q) := by grind
      rw [he]
      omega
    rw [Int.mul_emod, hb] at h2
    have ha : a%2=0 := by omega
    have hac : a=2*(a/2) := by omega
    have hq' : (a/2)*b=(2:Int)^k*q := by
      have he : 2*((a/2)*b)=2*((2:Int)^k*q) := by
        calc
          2*((a/2)*b) = a*b := by grind
          _ = (2:Int)^k*2*q := hq
          _ = 2*((2:Int)^k*q) := by grind
      omega
    obtain ⟨r,hr⟩ := ih (a/2) ⟨q,hq'⟩
    refine ⟨r,?_⟩
    rw [Int.pow_succ]
    grind

theorem norm_identity (c A B : Int) :
    4*norm c A B = (2*A+B)^2+(4*c-1)*B^2 := by
  unfold norm
  grind

theorem norm_mul (c A B C D : Int) :
    norm c (A*C-c*B*D) (A*D+B*C+B*D) = norm c A B * norm c C D := by
  unfold norm
  grind

theorem norm_conj (c A B : Int) : norm c (A+B) (-B) = norm c A B := by
  unfold norm
  grind

theorem norm_scale (c A B w : Int) : norm c (w*A) (w*B) = w*w*norm c A B := by
  unfold norm
  grind

theorem determinant_identity (c A B C D : Int) :
    norm c A B * D^2 - norm c C D * B^2 = (A*D-C*B)*(A*D+C*B+B*D) := by
  unfold norm
  grind

theorem quotient_first_identity (c A B C D : Int) :
    (A*(C+D)+c*B*D)*D = B*norm c C D + (A*D-C*B)*(C+D) := by
  unfold norm
  grind

theorem quotient_product (c A B C D : Int) :
    let K := A*(C+D)+c*B*D
    let L := B*C-A*D
    K*C-c*L*D = A*norm c C D ∧ K*D+L*C+L*D = B*norm c C D := by
  simp only [norm]
  constructor <;> grind

theorem quotient_norm (c A B C D : Int) :
    norm c (A*(C+D)+c*B*D) (B*C-A*D) = norm c A B * norm c C D := by
  unfold norm
  grind

theorem pow_sub_factor (a b : Nat) (h : b ≤ a) :
    (2:Int)^a=(2:Int)^b*(2:Int)^(a-b) := by
  have he : a=b+(a-b) := by omega
  calc
    (2:Int)^a = (2:Int)^(b+(a-b)) := congrArg (fun t : Nat => (2:Int)^t) he
    _ = _ := Int.pow_add ..

theorem admissible_product (c A B C D : Int) (hc : c%2=0)
    (h1 : Admissible A B) (h2 : Admissible C D) :
    Admissible (A*C-c*B*D) (A*D+B*C+B*D) := by
  rcases h1 with ⟨hA,hB⟩
  rcases h2 with ⟨hC,hD⟩
  constructor
  · rw [Int.sub_emod, Int.mul_emod A C, Int.mul_assoc c B D, Int.mul_emod c, hA,hC,hc]
    simp
  · rw [Int.add_emod, Int.add_emod (A*D) (B*C), Int.mul_emod A D, Int.mul_emod B C, Int.mul_emod B D, hA,hB,hC,hD]
    decide

theorem product_admissible_left (c E F C D : Int) (hc : c%2=0)
    (hn : norm c E F %2=0) (hCD : Admissible C D)
    (hodd : (E*D+F*C+F*D)%2=1) : Admissible E F := by
  rcases hCD with ⟨hC,hD⟩
  unfold norm at hn
  rw [Int.add_emod, Int.add_emod (E*E) (E*F), Int.mul_emod E E, Int.mul_emod E F, Int.mul_assoc c F F, Int.mul_emod c, hc] at hn
  rw [Int.add_emod, Int.add_emod (E*D) (F*C), Int.mul_emod E D, Int.mul_emod F C, Int.mul_emod F D, hC,hD] at hodd
  have hE : E%2=0 ∨ E%2=1 := by omega
  have hF : F%2=0 ∨ F%2=1 := by omega
  rcases hE with he|he <;> rcases hF with hf|hf <;> simp [he,hf] at hn hodd ⊢
  exact ⟨he,hf⟩

theorem quotient_exists (c A B C D : Int) (a b : Nat)
    (hab : b ≤ a) (hAB : Admissible A B) (hCD : Admissible C D)
    (ha : norm c A B = (2:Int)^a) (hb : norm c C D = (2:Int)^b) :
    ∃ E F : Int, norm c E F = (2:Int)^(a-b) ∧
      A = E*C-c*F*D ∧ B = E*D+F*C+F*D := by
  rcases hAB with ⟨hA,hB⟩
  rcases hCD with ⟨hC,hD⟩
  have hf := pow_sub_factor a b hab
  have hn : (2:Int)^b ∣ norm c A B := ⟨(2:Int)^(a-b),ha.trans hf⟩
  have hn' : (2:Int)^b ∣ norm c C D := ⟨1,by simp [hb]⟩
  have hdvd : (2:Int)^b ∣ (A*D-C*B)*(A*D+C*B+B*D) := by
    rw [← determinant_identity c A B C D]
    exact Int.dvd_sub (Int.dvd_trans hn (Int.dvd_mul_right _ _)) (Int.dvd_trans hn' (Int.dvd_mul_right _ _))
  have hodd : (A*D+C*B+B*D)%2=1 := by
    rw [Int.add_emod,Int.add_emod (A*D) (C*B),Int.mul_emod A D,Int.mul_emod C B,Int.mul_emod B D,hA,hB,hC,hD]
    decide
  have hdiv := pow2_dvd_cancel_odd b (A*D-C*B) (A*D+C*B+B*D) hodd hdvd
  have hK : (2:Int)^b ∣ (A*(C+D)+c*B*D) := by
    apply pow2_dvd_cancel_odd b _ D hD
    rw [quotient_first_identity c A B C D]
    exact Int.dvd_add (Int.dvd_trans hn' (Int.dvd_mul_left _ _)) (Int.dvd_trans hdiv (Int.dvd_mul_right _ _))
  have hL : (2:Int)^b ∣ B*C-A*D := by
    have hd' := Int.dvd_sub (show (2:Int)^b ∣ 0 from ⟨0,by simp⟩) hdiv
    have he : 0-(A*D-C*B)=B*C-A*D := by grind
    rw [he] at hd'
    exact hd'
  obtain ⟨E,hE⟩ := hK
  obtain ⟨F,hF⟩ := hL
  have hq := quotient_norm c A B C D
  rw [hE,hF,norm_scale,ha,hb,hf] at hq
  have hw : (2:Int)^b ≠ 0 := Int.pow_ne_zero (by decide)
  have hw2 : (2:Int)^b*(2:Int)^b ≠ 0 := by
    intro h
    rcases Int.mul_eq_zero.mp h with h|h <;> contradiction
  have hnE : norm c E F = (2:Int)^(a-b) := by
    have he : ((2:Int)^b*(2:Int)^b)*norm c E F = ((2:Int)^b*(2:Int)^b)*(2:Int)^(a-b) := by
      calc
        _ = ((2:Int)^b*(2:Int)^(a-b))*(2:Int)^b := hq
        _ = _ := by grind
    have h := congrArg (fun z : Int => z / ((2:Int)^b*(2:Int)^b)) he
    simpa [Int.mul_ediv_cancel_left _ hw2] using h
  have hp := quotient_product c A B C D
  dsimp only at hp
  rw [hE,hF,hb] at hp
  have h1 : (2:Int)^b*(E*C-c*F*D)=(2:Int)^b*A := by
    calc
      _ = (2:Int)^b*E*C-c*((2:Int)^b*F)*D := by
        rw [Int.mul_sub]
        congr 1 <;> ac_rfl
      _ = A*(2:Int)^b := hp.1
      _ = _ := Int.mul_comm ..
  have h2 : (2:Int)^b*(E*D+F*C+F*D)=(2:Int)^b*B := by
    calc
      _ = (2:Int)^b*E*D+(2:Int)^b*F*C+(2:Int)^b*F*D := by
        rw [Int.mul_add,Int.mul_add]
        simp only [Int.mul_assoc]
      _ = B*(2:Int)^b := hp.2
      _ = _ := Int.mul_comm ..
  have h1' := congrArg (fun z : Int => z / (2:Int)^b) h1
  have h2' := congrArg (fun z : Int => z / (2:Int)^b) h2
  have heq : E*C-c*F*D=A := by simpa [Int.mul_ediv_cancel_left _ hw] using h1'
  have hfeq : E*D+F*C+F*D=B := by simpa [Int.mul_ediv_cancel_left _ hw] using h2'
  exact ⟨E,F,hnE,heq.symm,hfeq.symm⟩

theorem sq_nonneg (x : Int) : 0 ≤ x^2 := by
  rw [Int.pow_succ,Int.pow_one]
  by_cases hx : 0 ≤ x
  · exact Int.mul_nonneg hx hx
  · have hnx : 0 ≤ -x := by omega
    have h := Int.mul_nonneg hnx hnx
    rwa [Int.neg_mul_neg] at h

theorem sq_ge_one (x : Int) (hx : x ≠ 0) : 1 ≤ x^2 := by
  rw [Int.pow_succ,Int.pow_one]
  by_cases hp : 0 < x
  · exact Int.mul_self_le_mul_self (by decide : 0 ≤ (1:Int)) (by omega)
  · have h : (1:Int)*1 ≤ (-x)*(-x) := Int.mul_self_le_mul_self (by decide) (by omega)
    rwa [Int.neg_mul_neg] at h

theorem norm_one (c E F : Int) (hc : 2 ≤ c) (hn : norm c E F = 1) :
    F = 0 ∧ (E = 1 ∨ E = -1) := by
  have he := norm_identity c E F
  rw [hn] at he
  have hF : F=0 := by
    by_cases hz : F=0
    · exact hz
    · exfalso
      have hf := sq_ge_one F hz
      have hh : 4*c-1 ≤ (4*c-1)*F^2 := by
        have hh := Int.mul_le_mul_of_nonneg_left hf (show 0 ≤ 4*c-1 by omega)
        simpa using hh
      have h0 := sq_nonneg (2*E+F)
      omega
  refine ⟨hF,?_⟩
  simp [norm,hF] at hn
  have h : (E-1)*(E+1)=0 := by grind
  rcases Int.mul_eq_zero.mp h with h|h <;> omega

theorem equal_norm_sign (c A B C D : Int) (t : Nat) (hc : 2 ≤ c)
    (hAB : Admissible A B) (hCD : Admissible C D)
    (hA : norm c A B = (2:Int)^t) (hC : norm c C D = (2:Int)^t) :
    (A=C ∧ B=D) ∨ (A=-C ∧ B=-D) := by
  obtain ⟨E,F,hn,h1,h2⟩ := quotient_exists c A B C D t t (Nat.le_refl _) hAB hCD hA hC
  simp at hn
  obtain ⟨hf,he⟩ := norm_one c E F hc hn
  rcases he with he|he <;> simp [hf,he] at h1 h2 <;> omega

theorem rep_add (c : Int) (hc : c%2=0) (a b : Nat) (ha : Rep c a) (hb : Rep c b) : Rep c (a+b) := by
  obtain ⟨A,B,hAB,hA⟩ := ha
  obtain ⟨C,D,hCD,hC⟩ := hb
  refine ⟨A*C-c*B*D,A*D+B*C+B*D,admissible_product c A B C D hc hAB hCD,?_⟩
  rw [norm_mul,hA,hC,Int.pow_add]

theorem rep_sub (c : Int) (hc : c%2=0) (a b : Nat) (hab : b<a) (ha : Rep c a) (hb : Rep c b) : Rep c (a-b) := by
  obtain ⟨A,B,hAB,hA⟩ := ha
  obtain ⟨C,D,hCD,hC⟩ := hb
  obtain ⟨E,F,hn,h1,h2⟩ := quotient_exists c A B C D a b (by omega) hAB hCD hA hC
  refine ⟨E,F,?_ ,hn⟩
  refine product_admissible_left c E F C D hc ?_ hCD ?_
  · rw [hn]
    have he : a-b = (a-b-1)+1 := by omega
    rw [he,Int.pow_succ]
    omega
  · rw [← h2]
    exact hAB.2

theorem least_positive (P : Nat → Prop) (t : Nat) (ht : 0<t) (hp : P t) :
    ∃ h, 0<h ∧ P h ∧ ∀ j, 0<j → j<h → ¬P j := by
  classical
  induction t using Nat.strongRecOn with
  | ind t ih =>
    by_cases h : ∃ j, 0<j ∧ j<t ∧ P j
    · obtain ⟨j,hj,hjt,hp⟩ := h
      exact ih j hjt hj hp
    · refine ⟨t,ht,hp,?_⟩
      intro j hj hjt hjp
      exact h ⟨j,hj,hjt,hjp⟩

theorem period_divisibility (P : Nat → Prop) (h : Nat) (hh : 0<h) (hp : P h)
    (hmin : ∀ j, 0<j → j<h → ¬P j)
    (hadd : ∀ a b, P a → P b → P (a+b))
    (hsub : ∀ a b, b<a → P a → P b → P (a-b)) :
    ∀ t, 0<t → (P t ↔ h∣t) := by
  intro t ht
  constructor
  · intro hpt
    induction t using Nat.strongRecOn with
    | ind t ih =>
      have hle : h≤t := by
        by_cases hn : h≤t
        · exact hn
        · exact False.elim (hmin t ht (by omega) hpt)
      by_cases he : t=h
      · subst t
        exact Nat.dvd_refl h
      · have hb : 0<t-h := by omega
        have hs := hsub t h (by omega) hpt hp
        obtain ⟨k,hk⟩ := ih (t-h) (by omega) hb hs
        refine ⟨k+1,?_⟩
        rw [Nat.mul_succ]
        omega
  · rintro ⟨k,rfl⟩
    have hk : 0<k := by
      by_cases hz : k=0
      · simp [hz] at ht
      · omega
    induction k with
    | zero => omega
    | succ k ih =>
      by_cases hz : k=0
      · simp [hz,hp]
      · rw [Nat.mul_succ]
        exact hadd _ _ (ih (Nat.mul_pos hh (by omega)) (by omega)) hp

theorem norm_order (c : Int) (hc : c%2=0) (t : Nat) (ht : 0<t) (hr : Rep c t) :
    ∃ h, 0<h ∧ Rep c h ∧ ∀ j, 0<j → (Rep c j ↔ h∣j) := by
  obtain ⟨h,hh,hp,hmin⟩ := least_positive (Rep c) t ht hr
  exact ⟨h,hh,hp,period_divisibility (Rep c) h hh hp hmin (rep_add c hc) (rep_sub c hc)⟩

def absI (x : Int) : Int := if 0 ≤ x then x else -x

theorem abs_pos (x : Int) (h : x≠0) : 0<absI x := by
  unfold absI
  split <;> omega

theorem abs_odd (x : Int) (h : x%2=1) : absI x%2=1 := by
  unfold absI
  split <;> omega

theorem abs_sq (x : Int) : absI x^2=x^2 := by
  unfold absI
  split <;> grind

theorem abs_neg (x : Int) : absI (-x)=absI x := by
  unfold absI
  split <;> split <;> omega

def PositiveRep (d : Int) (t : Nat) (u v : Int) : Prop :=
  0<u ∧ 0<v ∧ u%2=1 ∧ v%2=1 ∧ u^2+d*v^2=(2:Int)^(t+2)

theorem oriented_to_positive (c A B : Int) (t : Nat) (h : Admissible A B)
    (hn : norm c A B = (2:Int)^t) :
    PositiveRep (4*c-1) t (absI (2*A+B)) (absI B) := by
  have hU : (2*A+B)%2=1 := by have := h.2; omega
  have hV := h.2
  refine ⟨abs_pos _ (by omega),abs_pos _ (by omega),abs_odd _ hU,abs_odd _ hV,?_⟩
  rw [abs_sq,abs_sq,← norm_identity,hn,Int.pow_add]
  have he : (2:Int)^2=4 := by decide
  rw [he,Int.mul_comm]

theorem positive_to_oriented (c u v : Int) (t : Nat)
    (h : PositiveRep (4*c-1) t u v) :
    ∃ A B, Admissible A B ∧ norm c A B=(2:Int)^t ∧ absI (2*A+B)=u ∧ absI B=v := by
  rcases h with ⟨hu,hv,hou,hov,hn⟩
  let A := (u-v)/2
  have hA : 2*A+v=u := by dsimp [A]; omega
  have hnA : norm c A v=(2:Int)^t := by
    have he := norm_identity c A v
    rw [hA,hn,Int.pow_add] at he
    have h4 : (2:Int)^2=4 := by decide
    rw [h4] at he
    omega
  by_cases hAe : A%2=0
  · exact ⟨A,v,⟨hAe,hov⟩,hnA,by rw [hA]; simp [absI,show 0≤u by omega],by simp [absI,show 0≤v by omega]⟩
  · refine ⟨A+v,-v,⟨by omega,by omega⟩,?_ ,?_ ,?_⟩
    · rw [norm_conj,hnA]
    · have he : 2*(A+v)+ -v=u := by omega
      rw [he]
      simp [absI,show 0≤u by omega]
    · rw [abs_neg]
      simp [absI,show 0≤v by omega]

theorem positive_rep_unique (c : Int) (hc : 2≤c) (t : Nat) (u v x y : Int)
    (h1 : PositiveRep (4*c-1) t u v) (h2 : PositiveRep (4*c-1) t x y) :
    u=x ∧ v=y := by
  obtain ⟨A,B,hAB,hA,hU,hV⟩ := positive_to_oriented c u v t h1
  obtain ⟨C,D,hCD,hC,hX,hY⟩ := positive_to_oriented c x y t h2
  rcases equal_norm_sign c A B C D t hc hAB hCD hA hC with h|h
  · rcases h with ⟨rfl,rfl⟩
    omega
  · rcases h with ⟨ha,hb⟩
    have he : 2*A+B= -(2*C+D) := by omega
    rw [he,abs_neg] at hU
    rw [hb,abs_neg] at hV
    omega

theorem literal_norm_order (d : Int) (hd : d≥7) (hd8 : d%8=7)
    (t : Nat) (ht : 0<t) (u v : Int) (hr : PositiveRep d t u v) :
    ∃ h : Nat, 0<h ∧ ∀ j : Nat, 0<j →
      ((∃ x y : Int, PositiveRep d j x y) ↔ h∣j) ∧
      (∀ a b x y, PositiveRep d j a b → PositiveRep d j x y → a=x ∧ b=y) := by
  let c := (d+1)/4
  have hdc : d=4*c-1 := by dsimp [c]; omega
  have hc : c%2=0 := by dsimp [c]; omega
  have hc2 : c≥2 := by dsimp [c]; omega
  rw [hdc] at hr ⊢
  obtain ⟨A,B,hAB,hA,_,_⟩ := positive_to_oriented c u v t hr
  obtain ⟨h,hh,_,hper⟩ := norm_order c hc t ht ⟨A,B,hAB,hA⟩
  refine ⟨h,hh,?_⟩
  intro j hj
  constructor
  · constructor
    · rintro ⟨x,y,hxy⟩
      obtain ⟨X,Y,hXY,hX,_,_⟩ := positive_to_oriented c x y j hxy
      exact (hper j hj).mp ⟨X,Y,hXY,hX⟩
    · intro hjd
      obtain ⟨X,Y,hXY,hX⟩ := (hper j hj).mpr hjd
      exact ⟨absI (2*X+Y),absI Y,oriented_to_positive c X Y j hXY hX⟩
  · exact positive_rep_unique c hc2 j

#print axioms pow2_dvd_cancel_odd
#print axioms quotient_exists
#print axioms norm_one
#print axioms equal_norm_sign
#print axioms rep_add
#print axioms rep_sub
#print axioms least_positive
#print axioms period_divisibility
#print axioms norm_order
#print axioms oriented_to_positive
#print axioms positive_to_oriented
#print axioms positive_rep_unique
#print axioms literal_norm_order

end PrimitiveNorm111
