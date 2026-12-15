import Std

namespace HexWedgeParity136

def bit (x : Int) : Bool := decide (x % 2 = 1)
def band (x : Int) : Prop := x % 4 = 1 ∨ x % 4 = 2

theorem bit_add (a b : Int) : bit (a+b) = (bit a ^^ bit b) := by
  unfold bit
  rw [Int.add_emod]
  rcases Int.emod_two_eq a with ha|ha <;> rcases Int.emod_two_eq b with hb|hb <;> simp [ha,hb]

theorem bit_sub (a b : Int) : bit (a-b) = (bit a ^^ bit b) := by
  unfold bit
  rw [Int.sub_emod]
  rcases Int.emod_two_eq a with ha|ha <;> rcases Int.emod_two_eq b with hb|hb <;> simp [ha,hb]

private def r4 (x : Int) : Fin 4 :=
  ⟨(x % 4).toNat, (Int.toNat_lt (Int.emod_nonneg x (by decide))).2 (Int.emod_lt_of_pos x (by decide))⟩

private theorem r4val (x : Int) : (Int.ofNat (r4 x).val) = x % 4 :=
  Int.toNat_of_nonneg (Int.emod_nonneg x (by decide))

private theorem mod4 (x : Int) : x % 4 = (x % 4) % 4 := (Int.emod_emod x 4).symm

private theorem modAdd {a b c d : Int} (h : a%4=b%4) (k : c%4=d%4) : (a+c)%4=(b+d)%4 := by
  rw [Int.add_emod a c, Int.add_emod b d,h,k]
private theorem modSub {a b c d : Int} (h : a%4=b%4) (k : c%4=d%4) : (a-c)%4=(b-d)%4 := by
  rw [Int.sub_emod a c, Int.sub_emod b d,h,k]
private theorem modMul {a b c d : Int} (h : a%4=b%4) (k : c%4=d%4) : (a*c)%4=(b*d)%4 := by
  rw [Int.mul_emod a c, Int.mul_emod b d,h,k]

private theorem bit4 (x : Int) : bit (x%4) = bit x := by
  unfold bit
  rw [Int.emod_emod_of_dvd x (show (2:Int) ∣ 4 by decide)]

private theorem rowTable : ∀ a b c d : Fin 4,
  band (2*(Int.ofNat a.val)*(Int.ofNat b.val)-(Int.ofNat c.val)*(Int.ofNat c.val)-(Int.ofNat d.val)*(Int.ofNat d.val)) ↔
  (bit (Int.ofNat a.val) && bit (Int.ofNat b.val)) = !(bit (Int.ofNat c.val) && bit (Int.ofNat d.val)) := by unfold band; decide

theorem rowBand (a b c d : Int) (h : band (2*a*b-c*c-d*d)) :
  (bit a && bit b) = !(bit c && bit d) := by
  have t := rowTable (r4 a) (r4 b) (r4 c) (r4 d)
  simp only [r4val,bit4] at t
  apply t.mp
  unfold band at h ⊢
  have m : (2*a*b-c*c-d*d)%4 = (2*(a%4)*(b%4)-(c%4)*(c%4)-(d%4)*(d%4))%4 :=
    modSub (modSub (modMul (modMul rfl (mod4 a)) (mod4 b)) (modMul (mod4 c) (mod4 c))) (modMul (mod4 d) (mod4 d))
  rw [←m]
  exact h

private theorem topTable : ∀ w z q p : Fin 4,
  band ((Int.ofNat w.val-Int.ofNat z.val)*(Int.ofNat w.val+Int.ofNat z.val-2*Int.ofNat q.val)-(Int.ofNat p.val)*(Int.ofNat p.val)) →
  bit (Int.ofNat w.val-Int.ofNat z.val)=true ∧ bit (Int.ofNat z.val)=(bit (Int.ofNat q.val) ^^ bit (Int.ofNat p.val)) := by unfold band; decide

theorem topBand (w z q p : Int) (h : band ((w-z)*(w+z-2*q)-p*p)) :
    bit (w-z)=true ∧ bit z=(bit q ^^ bit p) := by
  have t := topTable (r4 w) (r4 z) (r4 q) (r4 p)
  simp only [r4val,bit_sub,bit4] at t
  rw [bit_sub]
  apply t
  unfold band at h ⊢
  have m : ((w-z)*(w+z-2*q)-p*p)%4 = (((w%4)-(z%4))*((w%4)+(z%4)-2*(q%4))-(p%4)*(p%4))%4 :=
    modSub (modMul (modSub (mod4 w) (mod4 z)) (modSub (modAdd (mod4 w) (mod4 z)) (modMul rfl (mod4 q)))) (modMul (mod4 p) (mod4 p))
  rw [←m]
  exact h

def inv (c x y p : Bool) : Prop := (c=false ∨ y=true) → (x ^^ p)=true

theorem invariantStep : ∀ c x y p dl dr P U : Bool,
    inv c x y p →
    (x && dl) = !(p && (c ^^ dl ^^ dr)) →
    (y && dr) = !(c && U) →
    inv (c ^^ dl ^^ dr) (x ^^ P ^^ (c ^^ dl ^^ dr)) (y ^^ (c ^^ dl ^^ dr) ^^ U) P := by unfold inv; decide

theorem bit_delta : ∀ a b c d : Bool, (a ^^ c) ^^ (a ^^ b) ^^ (c ^^ d) = (b ^^ d) := by decide

theorem xor_contra : ∀ a b c : Bool, (a ^^ b)=true → (a ^^ c)=b → c=false → False := by decide

-- All heights: the row-by-row invariant on two actual integer columns.
-- p is the left preceding drop, u the right following drop, c the shared drop.
theorem stripInvariant (T : Nat) (ql qr xl xr p u : Nat → Int)
    (hq0 : ql 0 = 0 ∧ qr 0 = 0 ∧ p 0 = 0 ∧ u 0 = 0)
    (hl : ∀ j, j < T → band (2*xl j*(ql (j+1)-ql j)-(ql (j+1)-qr (j+1))*(ql (j+1)-qr (j+1))-p j*p j))
    (hr : ∀ j, j < T → band (2*xr j*(qr (j+1)-qr j)-u (j+1)*u (j+1)-(ql j-qr j)*(ql j-qr j)))
    (hxl : ∀ j, j < T → xl (j+1) = xl j + p (j+1) - (ql (j+1)-qr (j+1)))
    (hxr : ∀ j, j < T → xr (j+1) = xr j + (ql (j+1)-qr (j+1)) - u (j+1))
    (hT : 0 < T) :
    ∀ j, j ≤ T → inv (bit (ql j-qr j)) (bit (xl j)) (bit (xr j)) (bit (p j)) := by
  intro j hj
  induction j with
  | zero =>
    have h := rowBand (xl 0) (ql 1-ql 0) (ql 1-qr 1) (p 0) (hl 0 hT)
    rw [hq0.2.2.1, show bit 0 = false by decide] at h
    have hx : bit (xl 0) = true := by
      cases e : bit (xl 0) <;> simp [e] at h ⊢
    rw [hq0.1,hq0.2.1,hq0.2.2.1,hx]
    unfold inv
    simp [show bit 0 = false by decide]
  | succ j ih =>
    have hj' : j < T := by omega
    have hL := rowBand (xl j) (ql (j+1)-ql j) (ql (j+1)-qr (j+1)) (p j) (hl j hj')
    have hR := rowBand (xr j) (qr (j+1)-qr j) (u (j+1)) (ql j-qr j) (hr j hj')
    have hc : bit (ql (j+1)-qr (j+1)) = (bit (ql j-qr j) ^^ bit (ql (j+1)-ql j) ^^ bit (qr (j+1)-qr j)) := by
      simp only [bit_sub]
      cases bit (ql j) <;> cases bit (qr j) <;> cases bit (ql (j+1)) <;> cases bit (qr (j+1)) <;> decide
    rw [Bool.and_comm (bit (ql (j+1)-qr (j+1))) (bit (p j)), hc] at hL
    rw [Bool.and_comm (bit (u (j+1))) (bit (ql j-qr j))] at hR
    have hs := invariantStep (bit (ql j-qr j)) (bit (xl j)) (bit (xr j)) (bit (p j)) (bit (ql (j+1)-ql j)) (bit (qr (j+1)-qr j)) (bit (p (j+1))) (bit (u (j+1))) (ih (by omega)) hL hR
    have hXL : bit (xl (j+1)) = (bit (xl j) ^^ bit (p (j+1)) ^^ (bit (ql j-qr j) ^^ bit (ql (j+1)-ql j) ^^ bit (qr (j+1)-qr j))) := by
      rw [hxl j hj',bit_sub,bit_add,hc]
    have hXR : bit (xr (j+1)) = (bit (xr j) ^^ (bit (ql j-qr j) ^^ bit (ql (j+1)-ql j) ^^ bit (qr (j+1)-qr j)) ^^ bit (u (j+1))) := by
      rw [hxr j hj',bit_sub,bit_add,hc]
    rw [hc,hXL,hXR]
    exact hs


-- Final top boundary contradiction, including all integer mass residues.
theorem noTwoColumns (T : Nat) (ql qr xl xr p u : Nat → Int) (z0 z1 z2 : Int)
    (hq0 : ql 0 = 0 ∧ qr 0 = 0 ∧ p 0 = 0 ∧ u 0 = 0)
    (hl : ∀ j, j < T → band (2*xl j*(ql (j+1)-ql j)-(ql (j+1)-qr (j+1))*(ql (j+1)-qr (j+1))-p j*p j))
    (hr : ∀ j, j < T → band (2*xr j*(qr (j+1)-qr j)-u (j+1)*u (j+1)-(ql j-qr j)*(ql j-qr j)))
    (hxl : ∀ j, j < T → xl (j+1) = xl j + p (j+1) - (ql (j+1)-qr (j+1)))
    (hxr : ∀ j, j < T → xr (j+1) = xr j + (ql (j+1)-qr (j+1)) - u (j+1))
    (hT : 0 < T)
    (topXL : xl T = z0-z1) (topXR : xr T = z1-z2)
    (topL : band ((z0-z1)*(z0+z1-2*ql T)-p T*p T))
    (topR : band ((z1-z2)*(z1+z2-2*qr T)-(ql T-qr T)*(ql T-qr T))) : False := by
  have I := stripInvariant T ql qr xl xr p u hq0 hl hr hxl hxr hT T (by omega)
  have L := topBand z0 z1 (ql T) (p T) topL
  have R := topBand z1 z2 (qr T) (ql T-qr T) topR
  rw [←topXL] at L
  have xR : bit (xr T)=true := by rw [topXR]; exact R.1
  have hP : bit (p T)=false := by
    have h := I (Or.inr xR)
    rw [L.1] at h
    cases e : bit (p T) <;> simp [e] at h ⊢
  have hZ1 : bit z1 = bit (ql T) := by simpa [hP] using L.2
  have hZ2 : bit z2 = bit (ql T) := by
    rw [R.2,bit_sub]
    cases bit (qr T) <;> cases bit (ql T) <;> decide
  have h := R.1
  rw [bit_sub,hZ1,hZ2,Bool.xor_self] at h
  contradiction

theorem noTwoBridge (z0 z1 z2 : Int)
    (h1 : band (z0*z0-z1*z1)) (h2 : band (z1*z1-z2*z2)) : False := by
  have L := topBand z0 z1 0 0 (by
    have e : (z0-z1)*(z0+z1-2*0)-0*0 = z0*z0-z1*z1 := by
      simp only [Int.mul_zero, Int.sub_zero, Int.sub_mul, Int.mul_add]
      rw [Int.mul_comm z1 z0]
      omega
    rwa [e])
  have R := topBand z1 z2 0 0 (by
    have e : (z1-z2)*(z1+z2-2*0)-0*0 = z1*z1-z2*z2 := by
      simp only [Int.mul_zero, Int.sub_zero, Int.sub_mul, Int.mul_add]
      rw [Int.mul_comm z2 z1]
      omega
    rwa [e])
  have h := R.1
  rw [bit_sub,L.2,R.2,Bool.xor_self] at h
  contradiction

#print axioms noTwoColumns
#print axioms noTwoBridge
#print axioms rowBand
#print axioms topBand
#print axioms invariantStep
#print axioms stripInvariant

end HexWedgeParity136
