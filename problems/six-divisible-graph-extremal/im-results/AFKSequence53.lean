import Std

/-! Multiplicity certificate for the 76-term sequence in (Z/6Z)^15.
The mathematical dictionary (three W blocks, two F coordinates, one u
coordinate) is given in triangular-extension-agent53.md. -/

structure WSel where
  h : Int
  z : Int
  p1 : Int
  q1 : Int
  p2 : Int
  q2 : Int
  p3 : Int
  q3 : Int

def WSel.valid (w : WSel) : Prop :=
  0 ≤ w.h ∧ w.h ≤ 1 ∧ 0 ≤ w.z ∧ w.z ≤ 3 ∧
  0 ≤ w.p1 ∧ w.p1 ≤ 2 ∧ 0 ≤ w.q1 ∧ w.q1 ≤ 3 ∧
  0 ≤ w.p2 ∧ w.p2 ≤ 2 ∧ 0 ≤ w.q2 ∧ w.q2 ≤ 3 ∧
  0 ≤ w.p3 ∧ w.p3 ≤ 2 ∧ 0 ≤ w.q3 ∧ w.q3 ≤ 3

def WSel.empty (w : WSel) : Prop :=
  w.h = 0 ∧ w.z = 0 ∧ w.p1 = 0 ∧ w.q1 = 0 ∧
  w.p2 = 0 ∧ w.q2 = 0 ∧ w.p3 = 0 ∧ w.q3 = 0

def WSel.cancels (w : WSel) (eps a b : Int) : Prop :=
  (w.h + w.p1 + w.q1 - a) % 6 = 0 ∧
  (w.h + w.p2 + w.q2 - b + a) % 6 = 0 ∧
  (w.h + w.p3 + w.q3 + b) % 6 = 0 ∧
  (4*w.h + w.z + w.q1 + w.q2 + w.q3 - eps - a - b) % 6 = 0

theorem w_zero (w : WSel) (hv : w.valid) (hc : w.cancels 0 0 0) : w.empty := by
  rcases w with ⟨h,z,p1,q1,p2,q2,p3,q3⟩
  simp only [WSel.valid, WSel.cancels, WSel.empty] at *
  rcases (show h=0 ∨ h=1 from by omega) with rfl | rfl <;> omega

theorem w_cancel_restrict (w : WSel) (eps a b : Int)
    (hv : w.valid) (he : 0 ≤ eps ∧ eps ≤ 1)
    (ha : 0 ≤ a ∧ a ≤ 1) (hb : 0 ≤ b ∧ b ≤ 1)
    (hc : w.cancels eps a b) :
    (eps = 0 → a+b ≤ 1) ∧ (eps = 1 → a=b) := by
  rcases w with ⟨h,z,p1,q1,p2,q2,p3,q3⟩
  simp only [WSel.valid, WSel.cancels] at *
  rcases (show h=0 ∨ h=1 from by omega) with rfl | rfl <;>
    rcases (show eps=0 ∨ eps=1 from by omega) with rfl | rfl <;>
    rcases (show a=0 ∨ a=1 from by omega) with rfl | rfl <;>
    rcases (show b=0 ∨ b=1 from by omega) with rfl | rfl <;> omega

-- Each pure F_i occurs four times. Its multiplicity f_i is in [0,4].
-- A/B choices in a W block total c_i; D choices in the first two blocks total d_i.
theorem outer_empty (eps c1 c2 c3 d1 d2 f1 f2 : Int)
    (he : 0 ≤ eps ∧ eps ≤ 1)
    (hc : 0 ≤ c1 ∧ c1 ≤ 2 ∧ 0 ≤ c2 ∧ c2 ≤ 2 ∧ 0 ≤ c3 ∧ c3 ≤ 2)
    (hd : 0 ≤ d1 ∧ d1 ≤ 2 ∧ 0 ≤ d2 ∧ d2 ≤ 2)
    (hf : 0 ≤ f1 ∧ f1 ≤ 4 ∧ 0 ≤ f2 ∧ f2 ≤ 4)
    (h0 : eps = 0 → c1 ≤ 1 ∧ c2 ≤ 1 ∧ c3 ≤ 1)
    (h1 : eps = 1 → c1 ≠ 1 ∧ c2 ≠ 1 ∧ c3 ≠ 1)
    (hu : (eps+c1+c2+c3+d1+d2) % 6 = 0)
    (hf1 : (-eps+3*c1+2*d1+f1) % 6 = 0)
    (hf2 : (-eps+3*c2+2*d2+f2) % 6 = 0) :
    eps=0 ∧ c1=0 ∧ c2=0 ∧ c3=0 ∧ d1=0 ∧ d2=0 ∧ f1=0 ∧ f2=0 := by
  rcases (show eps=0 ∨ eps=1 from by omega) with rfl | rfl
  · have hc1 : c1+d1≤2 := by
      by_cases hn : c1+d1≤2
      · exact hn
      · have : c1=1 ∧ d1=2 := by omega
        omega
    have hc2 : c2+d2≤2 := by
      by_cases hn : c2+d2≤2
      · exact hn
      · have : c2=1 ∧ d2=2 := by omega
        omega
    have hs : c1+c2+c3+d1+d2=0 := by
      clear hf1 hf2
      omega
    have hz : c1=0 ∧ c2=0 ∧ c3=0 ∧ d1=0 ∧ d2=0 := by omega
    rcases hz with ⟨r1,r2,r3,r4,r5⟩
    subst c1; subst c2; subst c3; subst d1; subst d2
    omega
  · have hd1 : d1≠1 := by
      intro h; subst d1
      rcases (show c1=0 ∨ c1=2 from by omega) with rfl | rfl <;> omega
    have hd2 : d2≠1 := by
      intro h; subst d2
      rcases (show c2=0 ∨ c2=2 from by omega) with rfl | rfl <;> omega
    rcases (show c1=0 ∨ c1=2 from by omega) with rfl | rfl <;>
      rcases (show c2=0 ∨ c2=2 from by omega) with rfl | rfl <;>
      rcases (show c3=0 ∨ c3=2 from by omega) with rfl | rfl <;>
      rcases (show d1=0 ∨ d1=2 from by omega) with rfl | rfl <;>
      rcases (show d2=0 ∨ d2=2 from by omega) with rfl | rfl <;> omega

theorem rank15_multiplicity_certificate
    (w1 w2 w3 : WSel) (eps a1 b1 a2 b2 a3 b3 d1 d2 f1 f2 : Int)
    (hW : w1.valid ∧ w2.valid ∧ w3.valid)
    (he : 0 ≤ eps ∧ eps ≤ 1)
    (hab : (0 ≤ a1 ∧ a1 ≤ 1) ∧ (0 ≤ b1 ∧ b1 ≤ 1) ∧
           (0 ≤ a2 ∧ a2 ≤ 1) ∧ (0 ≤ b2 ∧ b2 ≤ 1) ∧
           (0 ≤ a3 ∧ a3 ≤ 1) ∧ (0 ≤ b3 ∧ b3 ≤ 1))
    (hd : 0 ≤ d1 ∧ d1 ≤ 2 ∧ 0 ≤ d2 ∧ d2 ≤ 2)
    (hf : 0 ≤ f1 ∧ f1 ≤ 4 ∧ 0 ≤ f2 ∧ f2 ≤ 4)
    (h1 : w1.cancels eps a1 b1) (h2 : w2.cancels eps a2 b2)
    (h3 : w3.cancels eps a3 b3)
    (hu : (eps+(a1+b1)+(a2+b2)+(a3+b3)+d1+d2) % 6 = 0)
    (hf1 : (-eps+3*(a1+b1)+2*d1+f1) % 6 = 0)
    (hf2 : (-eps+3*(a2+b2)+2*d2+f2) % 6 = 0) :
    w1.empty ∧ w2.empty ∧ w3.empty ∧ eps=0 ∧
    a1=0 ∧ b1=0 ∧ a2=0 ∧ b2=0 ∧ a3=0 ∧ b3=0 ∧
    d1=0 ∧ d2=0 ∧ f1=0 ∧ f2=0 := by
  rcases hW with ⟨hw1,hw2,hw3⟩
  rcases hab with ⟨ha1,hb1,ha2,hb2,ha3,hb3⟩
  have t1 := w_cancel_restrict w1 eps a1 b1 hw1 he ha1 hb1 h1
  have t2 := w_cancel_restrict w2 eps a2 b2 hw2 he ha2 hb2 h2
  have t3 := w_cancel_restrict w3 eps a3 b3 hw3 he ha3 hb3 h3
  have hx := outer_empty eps (a1+b1) (a2+b2) (a3+b3) d1 d2 f1 f2 he
    (by omega) hd hf (by omega) (by omega) hu hf1 hf2
  have hz : eps=0 ∧ a1=0 ∧ b1=0 ∧ a2=0 ∧ b2=0 ∧ a3=0 ∧ b3=0 ∧
      d1=0 ∧ d2=0 ∧ f1=0 ∧ f2=0 := by omega
  rcases hz with ⟨r0,r1,r2,r3,r4,r5,r6,r7,r8,r9,r10⟩
  subst eps; subst a1; subst b1; subst a2; subst b2; subst a3; subst b3
  subst d1; subst d2; subst f1; subst f2
  exact ⟨w_zero w1 hw1 h1, w_zero w2 hw2 h2, w_zero w3 hw3 h3,
    rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩

#print axioms rank15_multiplicity_certificate
