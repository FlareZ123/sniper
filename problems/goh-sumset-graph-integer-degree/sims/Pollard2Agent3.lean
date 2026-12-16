import Std
import Lean

-- Pure arithmetic in the parity-threshold allocation; group-theoretic
-- application of prime Pollard is in the manuscript.
theorem allocation_identity (a0 a1 b0 b1 k x y : Int) :
  (k+x+y)*(2*(a0+b0)-(k+x+y)) +
  (k-x-y)*(2*(a1+b1)-(k-x-y)) +
  (k+x-y)*(2*(a0+b1)-(k+x-y)) +
  (k-x+y)*(2*(a1+b0)-(k-x+y)) =
  4*(k*(a0+a1+b0+b1-k) + x*(a0-a1-x) + y*(b0-b1-y)) := by
  grind

theorem allocation_nonnegative (a0 a1 b0 b1 k x y : Int)
  (hx : 0 ≤ x) (hxx : x ≤ a0-a1) (hy : 0 ≤ y) (hyy : y ≤ b0-b1) :
  4*(k*(a0+a1+b0+b1-k)) ≤
  (k+x+y)*(2*(a0+b0)-(k+x+y)) +
  (k-x-y)*(2*(a1+b1)-(k-x-y)) +
  (k+x-y)*(2*(a0+b1)-(k+x-y)) +
  (k-x+y)*(2*(a1+b0)-(k-x+y)) := by
  rw [allocation_identity]
  have h1 : 0 ≤ x*(a0-a1-x) := Int.mul_nonneg hx (by omega)
  have h2 : 0 ≤ y*(b0-b1-y) := Int.mul_nonneg hy (by omega)
  omega

theorem rounding_loss (a0 a1 b0 b1 k : Int)
  (h : b1 ≤ b0) :
  4*(k*(a0+a1+b0+b1-k)-1) ≤
  (k+1)*(2*(a0+b0)-(k+1)) +
  (k-1)*(2*(a1+b1)-(k-1)) +
  (k-1)*(2*(a0+b1)-(k-1)) +
  (k+1)*(2*(a1+b0)-(k+1)) := by
  have hh := allocation_identity a0 a1 b0 b1 k 0 1
  simp at hh
  rw [hh]
  omega

#print axioms allocation_identity
#print axioms allocation_nonnegative
#print axioms rounding_loss

def F (a b w : Int) : Int := w*(a+b-w)

theorem sat_F (a b : Int) : F a b (min a b) = a*b := by
  by_cases h : a ≤ b
  · have hm : min a b = a := by omega
    rw [hm]
    unfold F
    grind
  · have hh : b ≤ a := by omega
    have hm : min a b = b := by omega
    rw [hm]
    unfold F
    grind

theorem two_residual (a0 a1 b0 b1 w0 w1 k : Int)
  (ha0 : w0 ≤ a0) (ha1 : w1 ≤ a1) (hb0 : w0 ≤ b0) (hb1 : w1 ≤ b1)
  (hs : w0+w1=k) :
  a0*b0+a1*b1-F a0 b0 w0-F a1 b1 w1 ≤
    (a0+a1-k)*(b0+b1-k) := by
  have p1 := Int.mul_nonneg (show 0 ≤ a0-w0 by omega) (show 0 ≤ b1-w1 by omega)
  have p2 := Int.mul_nonneg (show 0 ≤ a1-w1 by omega) (show 0 ≤ b0-w0 by omega)
  have hid : (a0+a1-k)*(b0+b1-k) =
    a0*b0+a1*b1-F a0 b0 w0-F a1 b1 w1 + (a0-w0)*(b1-w1)+(a1-w1)*(b0-w0) := by
    subst k
    unfold F
    grind
  omega

theorem row_identity (a0 a1 b0 b1 k : Int) :
  F a0 b0 (k-a1)+F a1 b1 a1+F a0 b1 (k-a1)+F a1 b0 a1 =
    k*(a0+a1+b0+b1-k)+(k-2*a1)*(a0+a1-k) := by
  unfold F
  grind

theorem col_identity (a0 a1 b0 b1 k : Int) :
  F a0 b0 (k-b1)+F a1 b1 b1+F a0 b1 b1+F a1 b0 (k-b1) =
    k*(a0+a1+b0+b1-k)+(k-2*b1)*(b0+b1-k) := by
  unfold F
  grind

theorem balanced_identity (a0 a1 b0 b1 l h : Int) :
  F a0 b0 h+F a1 b1 l+F a0 b1 l+F a1 b0 h =
    (l+h)*(a0+a1+b0+b1-l-h)+(h-l)*(b0-b1-(h-l)) := by
  unfold F
  grind

-- A threshold for a fiber pair, with the cap on its cardinalities.
def Valid (a b w : Int) : Prop := 0 ≤ w ∧ w ≤ a ∧ w ≤ b

theorem alloc_two (a0 a1 b0 b1 k : Int)
  (ha0 : 0 ≤ a0) (ha1 : 0 ≤ a1) (hb0 : 0 ≤ b0) (hb1 : 0 ≤ b1)
  (hA : a1 ≤ a0) (hB : b1 ≤ b0) (hk : 0 ≤ k)
  (hka : k ≤ a0+a1) (hkb : k ≤ b0+b1) :
  ∃ e0 e1 o0 o1 : Int,
   Valid a0 b0 e0 ∧ Valid a1 b1 e1 ∧ Valid a0 b1 o0 ∧ Valid a1 b0 o1 ∧
   e0+e1 ≤ k ∧ o0+o1 ≤ k ∧
   (e0+e1=k ∨ (e0=min a0 b0 ∧ e1=min a1 b1)) ∧
   (o0+o1=k ∨ (o0=min a0 b1 ∧ o1=min a1 b0)) ∧
   F a0 b0 e0+F a1 b1 e1+F a0 b1 o0+F a1 b0 o1 ≥ k*(a0+a1+b0+b1-k)-1 := by
  let E0 := min a0 b0
  let E1 := min a1 b1
  let O0 := min a0 b1
  let O1 := min a1 b0
  have vE0 : Valid a0 b0 E0 := by unfold Valid E0; omega
  have vE1 : Valid a1 b1 E1 := by unfold Valid E1; omega
  have vO0 : Valid a0 b1 O0 := by unfold Valid O0; omega
  have vO1 : Valid a1 b0 O1 := by unfold Valid O1; omega
  have sE0 : F a0 b0 E0 = a0*b0 := sat_F _ _
  have sE1 : F a1 b1 E1 = a1*b1 := sat_F _ _
  have sO0 : F a0 b1 O0 = a0*b1 := sat_F _ _
  have sO1 : F a1 b0 O1 = a1*b0 := sat_F _ _
  have id0 : a0*b0+a1*b1+a0*b1+a1*b0 - (a0+a1-k)*(b0+b1-k) = k*(a0+a1+b0+b1-k) := by grind
  by_cases he : E0+E1 < k
  · by_cases ho : O0+O1 < k
    · refine ⟨E0,E1,O0,O1,vE0,vE1,vO0,vO1,by omega,by omega,Or.inr ⟨rfl,rfl⟩,Or.inr ⟨rfl,rfl⟩,?_⟩
      rw [sE0,sE1,sO0,sO1]
      have hn := Int.mul_nonneg (show 0 ≤ a0+a1-k by omega) (show 0 ≤ b0+b1-k by omega)
      omega
    · let u := min k O0
      let v := k-u
      have vu : Valid a0 b1 u := by unfold Valid u O0; omega
      have vv : Valid a1 b0 v := by unfold Valid v u O0 O1 at *; omega
      refine ⟨E0,E1,u,v,vE0,vE1,vu,vv,by omega,by unfold v; omega,Or.inr ⟨rfl,rfl⟩,Or.inl (by unfold v; omega),?_⟩
      have hr := two_residual a0 a1 b1 b0 u v k vu.2.1 vv.2.1 vu.2.2 vv.2.2 (by unfold v; omega)
      have hsym : (a0+a1-k)*(b1+b0-k)=(a0+a1-k)*(b0+b1-k) := by grind
      rw [hsym] at hr
      rw [sE0,sE1]
      omega
  · by_cases ho : O0+O1 < k
    · let u := min k E0
      let v := k-u
      have vu : Valid a0 b0 u := by unfold Valid u E0; omega
      have vv : Valid a1 b1 v := by unfold Valid v u E0 E1 at *; omega
      refine ⟨u,v,O0,O1,vu,vv,vO0,vO1,by unfold v; omega,by omega,Or.inl (by unfold v; omega),Or.inr ⟨rfl,rfl⟩,?_⟩
      have hr := two_residual a0 a1 b0 b1 u v k vu.2.1 vv.2.1 vu.2.2 vv.2.2 (by unfold v; omega)
      rw [sO0,sO1]
      omega
    · by_cases hs : 2*a1 < k
      · have hb : a1 ≤ b1 := by
          unfold O0 O1 at ho; omega
        have ve0 : Valid a0 b0 (k-a1) := by unfold Valid E0 E1 at *; omega
        have ve1 : Valid a1 b1 a1 := by unfold Valid; omega
        have vo0 : Valid a0 b1 (k-a1) := by unfold Valid O0 O1 at *; omega
        have vo1 : Valid a1 b0 a1 := by unfold Valid; omega
        refine ⟨k-a1,a1,k-a1,a1,ve0,ve1,vo0,vo1,by omega,by omega,Or.inl (by omega),Or.inl (by omega),?_⟩
        rw [row_identity]
        have h := Int.mul_nonneg (show 0 ≤ k-2*a1 by omega) (show 0 ≤ a0+a1-k by omega)
        omega
      · by_cases ht : 2*b1 < k
        · have ha : b1 ≤ a1 := by omega
          have ve0 : Valid a0 b0 (k-b1) := by unfold Valid E0 E1 at *; omega
          have ve1 : Valid a1 b1 b1 := by unfold Valid; omega
          have vo0 : Valid a0 b1 b1 := by unfold Valid; omega
          have vo1 : Valid a1 b0 (k-b1) := by unfold Valid O0 O1 at *; omega
          refine ⟨k-b1,b1,b1,k-b1,ve0,ve1,vo0,vo1,by omega,by omega,Or.inl (by omega),Or.inl (by omega),?_⟩
          rw [col_identity]
          have h := Int.mul_nonneg (show 0 ≤ k-2*b1 by omega) (show 0 ≤ b0+b1-k by omega)
          omega
        · let l := k/2
          let h := k-l
          have vl : 0 ≤ l ∧ l ≤ h := by unfold l h; omega
          have vh : h ≤ a1 ∧ h ≤ b1 := by unfold h l; omega
          have ve0 : Valid a0 b0 h := by unfold Valid; omega
          have ve1 : Valid a1 b1 l := by unfold Valid; omega
          have vo0 : Valid a0 b1 l := by unfold Valid; omega
          have vo1 : Valid a1 b0 h := by unfold Valid; omega
          refine ⟨h,l,l,h,ve0,ve1,vo0,vo1,by unfold h; omega,by unfold h; omega,Or.inl (by unfold h; omega),Or.inl (by unfold h; omega),?_⟩
          rw [balanced_identity]
          have hh : l+h=k := by unfold h; omega
          rw [show (a0+a1+b0+b1-l-h)=(a0+a1+b0+b1-k) by omega,hh]
          have hdiff : h-l=0 ∨ h-l=1 := by unfold h l; omega
          rcases hdiff with hd|hd <;> rw [hd] <;> simp <;> omega

#print axioms alloc_two
