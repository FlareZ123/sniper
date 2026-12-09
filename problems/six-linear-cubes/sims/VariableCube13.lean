import Std
namespace VariableCube13
set_option maxHeartbeats 0

def peval : List Int → Int → Int
  | [], _ => 0
  | a :: as, t => a + t * peval as t

def deval : List Int → Int → Int
  | [], _ => 0
  | _ :: as, t => peval as t + t * deval as t

theorem taylor (cs : List Int) (t h : Int) :
    ∃ z : Int, peval cs (t+h) = peval cs t + h * deval cs t + h*h*z := by
  induction cs with
  | nil => exact ⟨0, by simp [peval,deval]⟩
  | cons a as ih =>
    obtain ⟨z,hz⟩ := ih
    refine ⟨deval as t + (t+h)*z, ?_⟩
    simp only [peval,deval,hz]
    grind

theorem taylor9 (cs : List Int) (t k : Int) :
    peval cs (t+3*k) % 9 = (peval cs t + 3*k*deval cs t)%9 := by
  obtain ⟨z,hz⟩ := taylor cs t (3*k)
  have he : peval cs (t+3*k) = peval cs t + 3*k*deval cs t + 9*(k*k*z) := by grind
  rw [he]
  omega

theorem uniqueLift (s d k l : Int) (hd : d%3 ≠ 0)
    (hk0 : 0 ≤ k) (hk3 : k < 3) (hl0 : 0 ≤ l) (hl3 : l < 3)
    (hk : (s+3*k*d)%9=0) (hl : (s+3*l*d)%9=0) : k=l := by
  have K : k=0 ∨ k=1 ∨ k=2 := by omega
  have L : l=0 ∨ l=1 ∨ l=2 := by omega
  rcases K with h|h|h <;> rcases L with j|j|j <;> subst k <;> subst l <;> omega

theorem unitSquare (b : Int) (h : b%3≠0) : (b*b)%3=1 := by
  rw [Int.mul_emod]
  have H : b%3=1 ∨ b%3=2 := by omega
  rcases H with h|h <;> simp [h]

def wt (b d : Int) : Int := d*(b*b)

theorem wtUnit (b d : Int) (h : b%3≠0) : wt b d % 3=d%3 := by
  unfold wt
  rw [Int.mul_emod, unitSquare b h]
  simp

theorem wtZero (b d : Int) (h : b%3=0) : wt b d % 3=0 := by
  unfold wt
  rw [Int.mul_emod d (b*b), Int.mul_emod b b, h]
  simp

abbrev Cong (a b : Int) : Prop := a%3=b%3

theorem congAdd {a b c d : Int} (h : Cong a b) (j : Cong c d) : Cong (a+c) (b+d) := by
  unfold Cong at *
  rw [Int.add_emod a c, Int.add_emod b d, h,j]

def sum6 (a b c d e f : Int) : Int := a+b+c+d+e+f

theorem sumCong {a b c d e f A B C D E F : Int}
    (ha : Cong a A) (hb : Cong b B) (hc : Cong c C)
    (hd : Cong d D) (he : Cong e E) (hf : Cong f F) :
    Cong (sum6 a b c d e f) (sum6 A B C D E F) :=
  congAdd (congAdd (congAdd (congAdd (congAdd ha hb) hc) hd) he) hf

theorem allUnitDifferential (b0 b1 b2 b3 b4 b5 d0 d1 d2 d3 d4 d5 : Int)
    (h0 : b0%3≠0) (h1 : b1%3≠0) (h2 : b2%3≠0) (h3 : b3%3≠0)
    (h4 : b4%3≠0) (h5 : b5%3≠0) (hs : sum6 d0 d1 d2 d3 d4 d5 % 3=0) :
    sum6 (wt b0 d0) (wt b1 d1) (wt b2 d2) (wt b3 d3) (wt b4 d4) (wt b5 d5) % 3=0 := by
  exact (sumCong (wtUnit b0 d0 h0) (wtUnit b1 d1 h1) (wtUnit b2 d2 h2)
    (wtUnit b3 d3 h3) (wtUnit b4 d4 h4) (wtUnit b5 d5 h5)).trans hs

theorem fourUnitDifferential (b0 b1 b2 b3 b4 b5 d0 d1 d2 d3 d4 d5 : Int)
    (h0 : b0%3=0) (h1 : b1%3=0) (h2 : b2%3≠0) (h3 : b3%3≠0)
    (h4 : b4%3≠0) (h5 : b5%3≠0) (hs : sum6 d0 d1 d2 d3 d4 d5 % 3=0)
    (hw : sum6 (wt b0 d0) (wt b1 d1) (wt b2 d2) (wt b3 d3) (wt b4 d4) (wt b5 d5) % 3≠0) :
    (d0+d1)%3≠0 := by
  have hc : Cong (sum6 (wt b0 d0) (wt b1 d1) (wt b2 d2) (wt b3 d3) (wt b4 d4) (wt b5 d5))
      (sum6 0 0 d2 d3 d4 d5) :=
    sumCong (wtZero b0 d0 h0) (wtZero b1 d1 h1) (wtUnit b2 d2 h2) (wtUnit b3 d3 h3)
      (wtUnit b4 d4 h4) (wtUnit b5 d5 h5)
  unfold Cong at hc
  unfold sum6 at hc hs hw
  intro h
  omega

#print axioms taylor
#print axioms taylor9
#print axioms uniqueLift
#print axioms unitSquare
#print axioms wtUnit
#print axioms wtZero
#print axioms allUnitDifferential
#print axioms fourUnitDifferential
end VariableCube13
