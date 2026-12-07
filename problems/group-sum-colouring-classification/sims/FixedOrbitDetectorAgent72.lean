import Lean

/- Integer arithmetic core only. The orbit, graph, chromatic polynomial and
   connectivity lemmas are proved in the accompanying manuscript. -/

theorem detectorCounts (p m x y d : Int) (hy : y = m*x-d) :
    p*y = (p*m)*x-p*d := by
  rw [hy, Int.mul_sub, Int.mul_assoc]

theorem specialOneCounts (p m a d : Int) (ha : a=m-d) :
    p*m+a = m*(p+1)-d := by
  rw [Int.mul_add, Int.mul_one, Int.mul_comm m p]
  omega

theorem specialTwoCounts (p m a d : Int) (ha : a=m-d) :
    p*(2*m-1)+(p+a) = m*(2*p+1)-d := by
  rw [Int.mul_sub, Int.mul_one, Int.mul_add, Int.mul_one]
  have h : p*(2*m)=m*(2*p) := by
    rw [Int.mul_comm 2 m, ← Int.mul_assoc, Int.mul_comm p m,
        Int.mul_assoc, Int.mul_comm p 2]
  omega

theorem specialTwoDegrees (p m a : Int) :
    p*(m-1)-(a-1)+1+(p+a-2)=p*m ∧
    p*(m-1)-1+(p-1)+2=p*m := by
  simp only [Int.mul_sub, Int.mul_one]
  omega

theorem thetaAlternateUnit (p u v : Int) (hp : 1<p)
    (hu : p ∣ u-1) (hv : v=2*u-3) : ¬ p ∣ v := by
  intro h
  obtain ⟨a, ha⟩ := hu
  obtain ⟨b, hb⟩ := h
  have h1 : p ∣ 2*(u-1) := Int.dvd_trans (show p ∣ u-1 from ⟨a,ha⟩) (Int.dvd_mul_left 2 (u-1))
  have h2 := Int.dvd_sub h1 (show p ∣ v from ⟨b,hb⟩)
  have he : 2*(u-1)-v=1 := by omega
  rw [he] at h2
  have hh := Int.le_of_dvd (by decide : (0:Int)<1) h2
  omega

theorem commonNeighbours (p a b : Int) (ha : a>=p-2) (hb : b>=2) :
    p<=a+b := by omega

theorem twoBlockCountsAvoid (p t t' : Int) (hp : 2<p)
    (ht : p ∣ t'-t+1) : ¬ (p ∣ 2*t-1 ∧ p ∣ 2*t'-1) := by
  rintro ⟨h,h'⟩
  have ha := Int.dvd_sub h' h
  have hb : p ∣ 2*(t'-t+1) := Int.dvd_trans ht (Int.dvd_mul_left 2 (t'-t+1))
  have hc := Int.dvd_sub hb ha
  have he : 2*(t'-t+1)-(2*t'-1-(2*t-1))=2 := by omega
  rw [he] at hc
  have hh := Int.le_of_dvd (by decide : (0:Int)<2) hc
  omega

theorem upperCapacity (p n l : Int) (hp : 0<=p) (hn : 0<=n) (hn' : n<=2*p)
    (hl : l<=2*n) : p*l+n<=4*p*p+2*p := by
  have h1 := Int.mul_le_mul_of_nonneg_left hl hp
  have h2 := Int.mul_le_mul_of_nonneg_left hn' hp
  have h3 : p*(2*n)=2*(p*n) := by rw [← Int.mul_assoc, Int.mul_comm p 2, Int.mul_assoc]
  have h4 : p*(2*p)=2*p*p := by rw [← Int.mul_assoc, Int.mul_comm p 2]
  have h5 : 4*p*p=2*(2*p*p) := by
    calc
      4*p*p = (2*2)*p*p := by rfl
      _ = 2*(2*p*p) := by rw [Int.mul_assoc 2 2 p, Int.mul_assoc 2 (2*p) p]
  rw [h3] at h1
  rw [h4] at h2
  omega

#print axioms detectorCounts
#print axioms specialOneCounts
#print axioms specialTwoCounts
#print axioms specialTwoDegrees
#print axioms thetaAlternateUnit
#print axioms commonNeighbours
#print axioms twoBlockCountsAvoid
#print axioms upperCapacity
