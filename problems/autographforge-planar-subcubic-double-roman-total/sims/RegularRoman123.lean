import Std
namespace RegularRoman123
variable {V : Type}

def Covered (adj : V → V → Prop) (S : V → Prop) (v : V) : Prop :=
  ∃ w, S w ∧ adj v w

-- A two-edge switch cannot newly dominate any vertex outside its four endpoints.
theorem switchLocal (old new : V → V → Prop) (S : V → Prop) (a b c d v : V)
    (added : ∀ x y, new x y → old x y ∨
      (x=a ∧ y=c) ∨ (x=c ∧ y=a) ∨ (x=b ∧ y=d) ∨ (x=d ∧ y=b))
    (ha : v ≠ a) (hb : v ≠ b) (hc : v ≠ c) (hd : v ≠ d)
    (h : Covered new S v) : Covered old S v := by
  obtain ⟨w,hw,hn⟩ := h
  rcases added v w hn with ho | h1 | h2 | h3 | h4
  · exact ⟨w,hw,ho⟩
  · exact False.elim (ha h1.1)
  · exact False.elim (hc h2.1)
  · exact False.elim (hb h3.1)
  · exact False.elim (hd h4.1)

-- If each A-vertex needs a neighbor in W, and the chosen witnesses have at most
-- two A-neighbors, at least a/2 witnesses are necessary.
theorem budget (a c w u : Nat) (hcover : a ≤ 2*w) (hpartition : a = c+u)
    (hsmall : 3*(c+w) ≤ 4*a) : a ≤ 6*u := by omega

-- Arithmetic after the clique-block Cauchy--Schwarz lower bound: for epsilon=1/6,
-- at most 4a/3 selected witnesses are removed from the unhit pair set.
theorem unhitPairs (a d x w y : Nat)
    (hcount : a*(d-5) ≤ 72*x) (hd : 202 ≤ d)
    (hw : 3*w ≤ 4*a) (hy : x ≤ y+w) : a*d ≤ 144*y := by
  have hsub : a*(d-5)+5*a = a*d := by
    have h : d-5+5=d := by omega
    calc
      a*(d-5)+5*a = a*(d-5)+a*5 := by rw [Nat.mul_comm 5 a]
      _ = a*(d-5+5) := (Nat.mul_add _ _ _).symm
      _ = a*d := by rw [h]
  have hmin : 202*a ≤ d*a := Nat.mul_le_mul_right _ hd
  rw [Nat.mul_comm d a] at hmin
  omega

-- Uniform four-endpoint loss through a sequence of switches.
theorem switchLoss (before after s : Nat) (h : before ≤ after+4*s)
    (hlarge : 4*s < before) : 0 < after := by omega

-- The degree bound that guarantees an edge outside the forbidden neighborhood.
theorem outsideEdge (m r : Nat) (hr : 0 < r) (hm : 4+4*r < m) :
    2*(2+2*r)*r < m*r := by
  have h := Nat.mul_lt_mul_of_pos_right hm hr
  have he : 2*(2+2*r)=4+4*r := by omega
  rwa [he]

-- Explicit sufficient parameters for the original regular counterexample.
def D : Nat := 2^25
def L : Nat := 2^20
def A : Nat := (D+1)*L
def M : Nat := D*A/2
def R : Nat := D-2

theorem parameters : D%4=0 ∧ M%2=0 ∧ 4*R+4<M ∧ 432≤D ∧ 24≤D := by decide
-- For epsilon=1/6 and ln D <25, epsilon^2 D/16384 > 41.
theorem exponentialGap : 41*36*16384 < D := by decide
-- The robust threshold epsilon^2 D A /4096 exceeds four endpoints per switch.
theorem robustness : 4*R*R*36*4096 < D*A := by decide
-- 56R/A < 1/2 implies the Bernoulli size event has probability >1/2.
theorem sizeProbability : 112*R < A := by decide
-- The final union-bound prefactor, using exp(2A) >= (2A)^3/6.
theorem unionProbability : 4*2*(2*A+1)*6 < (2*A)^3 := by decide
end RegularRoman123
#print axioms RegularRoman123.switchLocal
#print axioms RegularRoman123.budget
#print axioms RegularRoman123.unhitPairs
#print axioms RegularRoman123.switchLoss
#print axioms RegularRoman123.outsideEdge
#print axioms RegularRoman123.parameters
#print axioms RegularRoman123.exponentialGap
#print axioms RegularRoman123.robustness
#print axioms RegularRoman123.sizeProbability
#print axioms RegularRoman123.unionProbability
