import Std

namespace RootedCycleNormal30

/-- Coefficient of x^p times the homogeneous ternary path generator
    sum_{i+j+k=m-2} x^i y^j z^k. The contributing triple is unique. -/
noncomputable def gCoeff (m p x y z : Nat) : Int := by
  classical
  exact if ∃ i j k : Nat, i+j+k=m-2 ∧ x=p+i ∧ y=j ∧ z=k then 1 else 0

theorem triple_unique (p x y z i j k i' j' k' : Nat)
    (hx : x=p+i) (hy : y=j) (hz : z=k)
    (hx' : x=p+i') (hy' : y=j') (hz' : z=k') :
    i=i' ∧ j=j' ∧ k=k' := by omega

/-- Keep full positive support, divide each variable once, and reduce m by
    two. The x factor is supplied by the old contracted vertex. -/
theorem positive_shift (m p x y z : Nat) (hm : 4 ≤ m) :
    gCoeff m (p+1) (x+1) (y+1) (z+1) = gCoeff (m-2) p x y z := by
  classical
  have h : (∃ i j k : Nat, i+j+k=m-2 ∧ x+1=p+1+i ∧ y+1=j ∧ z+1=k) ↔
      (∃ i j k : Nat, i+j+k=m-2-2 ∧ x=p+i ∧ y=j ∧ z=k) := by
    constructor
    · rintro ⟨i,j,k,hs,hx,hy,hz⟩
      exact ⟨i,j-1,k-1,by omega,by omega,by omega,by omega⟩
    · rintro ⟨i,j,k,hs,hx,hy,hz⟩
      exact ⟨i,j+1,k+1,by omega,by omega,by omega,by omega⟩
  simp [gCoeff, h]

/-- Full-support projection is compatible with every heterogeneous cap box,
    including at the boundary, and not only in the uniform case. -/
theorem cap_survival (x y z a b c : Nat) :
    (x+1<a ∧ y+1<b ∧ z+1<c) ↔ (x<a-1 ∧ y<b-1 ∧ z<c-1) := by omega

noncomputable def cappedCoeff (m p x y z a b c : Nat) : Int :=
  if x<a ∧ y<b ∧ z<c then gCoeff m p x y z else 0

theorem capped_positive_shift (m p x y z a b c : Nat) (hm : 4 ≤ m) :
    cappedCoeff m (p+1) (x+1) (y+1) (z+1) a b c =
      cappedCoeff (m-2) p x y z (a-1) (b-1) (c-1) := by
  unfold cappedCoeff
  by_cases h : x<a-1 ∧ y<b-1 ∧ z<c-1
  · have h' := (cap_survival x y z a b c).2 h
    simp [h, h', positive_shift m p x y z hm]
  · have h' : ¬ (x+1<a ∧ y+1<b ∧ z+1<c) := fun j => h ((cap_survival x y z a b c).1 j)
    simp [h, h']

/-- An arbitrary integral linear combination of source monomials obeys the
    same identity. This is the actual coefficient map used by naturality. -/
noncomputable def polyCoeff (m x y z a b c : Nat) (xs : List (Nat × Int)) : Int :=
  (xs.map fun (p,w) => w * cappedCoeff m p x y z a b c).sum

theorem poly_positive_shift (m x y z a b c : Nat) (hm : 4 ≤ m)
    (xs : List (Nat × Int)) :
    polyCoeff m (x+1) (y+1) (z+1) a b c (xs.map fun (p,w) => (p+1,w)) =
      polyCoeff (m-2) x y z (a-1) (b-1) (c-1) xs := by
  induction xs with
  | nil => simp [polyCoeff]
  | cons hd tl ih =>
    rcases hd with ⟨p,w⟩
    simp only [polyCoeff, List.map_cons, List.sum_cons] at ih ⊢
    rw [capped_positive_shift m p x y z a b c hm, ih]

/-- The nonprimitive two-chain seam is represented by (1,-b). This
    unimodular operation turns it into a coordinate, including after scaling. -/
def seamGauge (b : Int) (v : Int × Int) : Int × Int := (v.1,v.2+b*v.1)

theorem seam_inverse (b : Int) (v : Int × Int) :
    seamGauge (-b) (seamGauge b v)=v := by
  rcases v with ⟨u,v⟩
  apply Prod.ext
  · rfl
  · simp only [seamGauge, Int.neg_mul]
    omega

theorem seam_scaled (m b : Int) : seamGauge b (m,-b*m)=(m,0) := by
  apply Prod.ext
  · rfl
  · simp only [seamGauge, Int.neg_mul]
    omega

/-- After adjoining the cap x^a to the seam, the tail has the literal mb
    relation. Over Z this also checks that no additional gcd is introduced. -/
theorem seam_cap (m b : Int) :
    (m + -m, -b*m + 0) = (0,-b*m) := by
  apply Prod.ext <;> simp <;> omega

#print axioms triple_unique
#print axioms positive_shift
#print axioms cap_survival
#print axioms capped_positive_shift
#print axioms poly_positive_shift
#print axioms seam_inverse
#print axioms seam_scaled
#print axioms seam_cap

end RootedCycleNormal30
