import Std
set_option autoImplicit false
set_option warningAsError true
namespace Reciprocal12

/-- The lower simplex triangle weights give the desired two coordinates. -/
theorem lowerWeights (X i j u v : Nat) (h : u+v ≤ X) :
    (X-u-v)*i+u*(i+1)+v*i = X*i+u ∧
    (X-u-v)*j+u*j+v*(j+1) = X*j+v := by
  have hw : X-u-v+u+v=X := by omega
  constructor
  · calc
      (X-u-v)*i+u*(i+1)+v*i = ((X-u-v)+u+v)*i+u := by
        simp only [Nat.mul_add, Nat.mul_one, Nat.add_mul]; ac_rfl
      _ = X*i+u := by rw [hw]
  · calc
      (X-u-v)*j+u*j+v*(j+1) = ((X-u-v)+u+v)*j+v := by
        simp only [Nat.mul_add, Nat.mul_one, Nat.add_mul]; ac_rfl
      _ = X*j+v := by rw [hw]

/-- The upper simplex triangle weights use the other three corners. -/
theorem upperWeights (X i j u v : Nat) (hu : u ≤ X) (hv : v ≤ X) (h : X ≤ u+v) :
    (u+v-X)*(i+1)+(X-v)*(i+1)+(X-u)*i = X*i+u ∧
    (u+v-X)*(j+1)+(X-v)*j+(X-u)*(j+1) = X*j+v := by
  have hw : u+v-X+(X-v)+(X-u)=X := by omega
  have ha : u+v-X+(X-v)=u := by omega
  have hb : u+v-X+(X-u)=v := by omega
  constructor
  · calc
      (u+v-X)*(i+1)+(X-v)*(i+1)+(X-u)*i = (u+v-X+(X-v)+(X-u))*i+(u+v-X+(X-v)) := by
        simp only [Nat.mul_add, Nat.mul_one, Nat.add_mul]; ac_rfl
      _ = X*i+u := by rw [hw,ha]
  · calc
      (u+v-X)*(j+1)+(X-v)*j+(X-u)*(j+1) = (u+v-X+(X-v)+(X-u))*j+(u+v-X+(X-u)) := by
        simp only [Nat.mul_add, Nat.mul_one, Nat.add_mul]; ac_rfl
      _ = X*j+v := by rw [hw,hb]

/-- Once two coordinates and the common sum are known, the third follows. -/
theorem thirdWeight (w₀ w₁ w₂ M X A Z F a₀ a₁ a₂ z₀ z₁ z₂ f₀ f₁ f₂ : Nat)
    (hw : w₀+w₁+w₂=X) (hs : A+Z+F=X)
    (h₀ : a₀+z₀+f₀=M) (h₁ : a₁+z₁+f₁=M) (h₂ : a₂+z₂+f₂=M)
    (ha : w₀*a₀+w₁*a₁+w₂*a₂=M*A)
    (hz : w₀*z₀+w₁*z₁+w₂*z₂=M*Z) :
    w₀*f₀+w₁*f₁+w₂*f₂=M*F := by
  have h : (w₀*a₀+w₁*a₁+w₂*a₂)+(w₀*z₀+w₁*z₁+w₂*z₂)+(w₀*f₀+w₁*f₁+w₂*f₂)=M*(A+Z+F) := by
    calc
      _ = w₀*(a₀+z₀+f₀)+w₁*(a₁+z₁+f₁)+w₂*(a₂+z₂+f₂) := by simp only [Nat.mul_add]; ac_rfl
      _ = M*(A+Z+F) := by rw [h₀,h₁,h₂,hs,←hw]; simp only [Nat.mul_add]; ac_rfl
  rw [ha,hz,Nat.mul_add,Nat.mul_add] at h
  omega

def dot (a z f A Z F : Nat) : Nat := a*A+z*Z+f*F

/-- Exact linearity of the three-corner barycentric numerator. -/
theorem barycentric (a z f M A Z F w₀ w₁ w₂ A₀ Z₀ F₀ A₁ Z₁ F₁ A₂ Z₂ F₂ : Nat)
    (ha : w₀*A₀+w₁*A₁+w₂*A₂=M*A)
    (hz : w₀*Z₀+w₁*Z₁+w₂*Z₂=M*Z)
    (hf : w₀*F₀+w₁*F₁+w₂*F₂=M*F) :
    w₀*dot a z f A₀ Z₀ F₀+w₁*dot a z f A₁ Z₁ F₁+w₂*dot a z f A₂ Z₂ F₂=M*dot a z f A Z F := by
  calc
    _ = a*(w₀*A₀+w₁*A₁+w₂*A₂)+z*(w₀*Z₀+w₁*Z₁+w₂*Z₂)+f*(w₀*F₀+w₁*F₁+w₂*F₂) := by
      simp only [dot,Nat.mul_add]; ac_rfl
    _ = _ := by rw [ha,hz,hf]; simp only [Nat.mul_add]; ac_rfl

/-- Any lower support values at the corners remain a lower bound at the interior. -/
theorem interpolateLower (a z f M A Z F w₀ w₁ w₂ A₀ Z₀ F₀ A₁ Z₁ F₁ A₂ Z₂ F₂ g₀ g₁ g₂ : Nat)
    (ha : w₀*A₀+w₁*A₁+w₂*A₂=M*A)
    (hz : w₀*Z₀+w₁*Z₁+w₂*Z₂=M*Z)
    (hf : w₀*F₀+w₁*F₁+w₂*F₂=M*F)
    (h₀ : g₀≤dot a z f A₀ Z₀ F₀) (h₁ : g₁≤dot a z f A₁ Z₁ F₁) (h₂ : g₂≤dot a z f A₂ Z₂ F₂) :
    w₀*g₀+w₁*g₁+w₂*g₂≤M*dot a z f A Z F := by
  exact Nat.le_trans (Nat.add_le_add (Nat.add_le_add (Nat.mul_le_mul_left _ h₀) (Nat.mul_le_mul_left _ h₁)) (Nat.mul_le_mul_left _ h₂)) (Nat.le_of_eq (barycentric a z f M A Z F w₀ w₁ w₂ A₀ Z₀ F₀ A₁ Z₁ F₁ A₂ Z₂ F₂ ha hz hf))

theorem interpolateUpper (a z f M A Z F w₀ w₁ w₂ A₀ Z₀ F₀ A₁ Z₁ F₁ A₂ Z₂ F₂ g₀ g₁ g₂ : Nat)
    (ha : w₀*A₀+w₁*A₁+w₂*A₂=M*A)
    (hz : w₀*Z₀+w₁*Z₁+w₂*Z₂=M*Z)
    (hf : w₀*F₀+w₁*F₁+w₂*F₂=M*F)
    (h₀ : dot a z f A₀ Z₀ F₀≤g₀) (h₁ : dot a z f A₁ Z₁ F₁≤g₁) (h₂ : dot a z f A₂ Z₂ F₂≤g₂) :
    M*dot a z f A Z F≤w₀*g₀+w₁*g₁+w₂*g₂ := by
  exact Nat.le_trans (Nat.le_of_eq (barycentric a z f M A Z F w₀ w₁ w₂ A₀ Z₀ F₀ A₁ Z₁ F₁ A₂ Z₂ F₂ ha hz hf).symm) (Nat.add_le_add (Nat.add_le_add (Nat.mul_le_mul_left _ h₀) (Nat.mul_le_mul_left _ h₁)) (Nat.mul_le_mul_left _ h₂))

/-- Directed rounding of a tail ratio and its leading-run multiple. -/
theorem roundedLower (a b p q d D r A Z F : Nat)
    (ha : a*d≤p*D) (hb : b*d≤q*D) :
    dot a (r*a) b A Z F*d≤dot p (r*p) q A Z F*D := by
  calc
    _ = (a*d)*A+r*(a*d)*Z+(b*d)*F := by simp only [dot,Nat.add_mul]; ac_rfl
    _ ≤ (p*D)*A+r*(p*D)*Z+(q*D)*F := by exact Nat.add_le_add (Nat.add_le_add (Nat.mul_le_mul_right _ ha) (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ ha))) (Nat.mul_le_mul_right _ hb)
    _ = _ := by simp only [dot,Nat.add_mul]; ac_rfl

theorem roundedUpper (a b p q d D r A Z F : Nat)
    (ha : p*D≤a*d) (hb : q*D≤b*d) :
    dot p (r*p) q A Z F*D≤dot a (r*a) b A Z F*d :=
  roundedLower p q a b D d r A Z F ha hb

/-- Opposite Collatz extrema: compare positive vectors at a maximizing ratio. -/
def smul {S : Type} (c : Nat) (u : S → Nat) : S → Nat := fun y => c*u y

theorem dualCompare {S : Type} (F : (S → Nat) → S → Nat)
    (mono : ∀ u w : S → Nat, (∀ y, u y≤w y) → ∀ x, F u x≤F w x)
    (hom : ∀ c u x, F (smul c u) x=c*F u x)
    (u w : S → Nat) (x : S) (hx : ∀ y, w x*u y≤u x*w y)
    (hu : 0<u x) (hw : 0<w x) (a b c d : Nat)
    (h₁ : a*u x≤b*F u x) (h₂ : d*F w x≤c*w x) : a*d≤b*c := by
  have hh := mono (smul (w x) u) (smul (u x) w) hx x
  rw [hom,hom] at hh
  apply Nat.le_of_mul_le_mul_right (c:=u x*w x) _ (Nat.mul_pos hu hw)
  calc
    (a*d)*(u x*w x) = d*w x*(a*u x) := by ac_rfl
    _ ≤ d*w x*(b*F u x) := by exact Nat.mul_le_mul_left _ h₁
    _ = b*d*(w x*F u x) := by ac_rfl
    _ ≤ b*d*(u x*F w x) := by exact Nat.mul_le_mul_left _ hh
    _ = b*u x*(d*F w x) := by ac_rfl
    _ ≤ b*u x*(c*w x) := by exact Nat.mul_le_mul_left _ h₂
    _ = (b*c)*(u x*w x) := by ac_rfl

/-- Q-octave directed grid uniform distortion, independent of octave count. -/
theorem gridFloor (Q a step m : Nat) (hQa : Q≤a) (hm : m≤(a+1)*step) :
    Q*m≤(Q+1)*(a*step) := by
  have h : Q*(a+1)≤(Q+1)*a := by rw [Nat.mul_add,Nat.add_mul,Nat.mul_one,Nat.one_mul]; omega
  calc
    Q*m≤Q*((a+1)*step) := Nat.mul_le_mul_left _ hm
    _ = (Q*(a+1))*step := by ac_rfl
    _ ≤ ((Q+1)*a)*step := by exact Nat.mul_le_mul_right _ h
    _ = _ := by ac_rfl

theorem gridCeil (Q a step m : Nat) (hQa : Q≤a) (hm : a*step≤m) :
    Q*((a+1)*step)≤(Q+1)*m := by
  have h : Q*(a+1)≤(Q+1)*a := by rw [Nat.mul_add,Nat.add_mul,Nat.mul_one,Nat.one_mul]; omega
  calc
    _ ≤ ((Q+1)*a)*step := by exact Nat.mul_le_mul_right _ h
    _ = (Q+1)*(a*step) := by ac_rfl
    _ ≤ _ := by exact Nat.mul_le_mul_left _ hm

#print axioms lowerWeights
#print axioms upperWeights
#print axioms thirdWeight
#print axioms barycentric
#print axioms interpolateLower
#print axioms interpolateUpper
#print axioms roundedLower
#print axioms roundedUpper
#print axioms dualCompare
#print axioms gridFloor
#print axioms gridCeil
end Reciprocal12
