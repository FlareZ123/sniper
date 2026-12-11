import Std

namespace OmegaAffine78

def Member (x y : Nat) : Prop := (x + 2*y) % 5 = 0

def X (a b c _d : Nat) : Nat := 5*a + 3*b + c

def Y (_a b c d : Nat) : Nat := b + 2*c + 5*d

def Bullet (x y a b c d : Nat) : Prop :=
  x <= X a b c d ∧ y <= Y a b c d ∧
  (a = 0 ∨ X a b c d < x+5) ∧
  (b = 0 ∨ X a b c d < x+3 ∨ Y a b c d < y+1) ∧
  (c = 0 ∨ X a b c d < x+1 ∨ Y a b c d < y+2) ∧
  (d = 0 ∨ Y a b c d < y+5)

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 10000 in
theorem bullet_upper (x y a b c d : Nat) (hm : Member x y)
    (hb : Bullet x y a b c d) : a+b+c+d <= max x y := by
  unfold Member at hm
  unfold Bullet X Y at hb
  rcases hb with ⟨hx,hy,ha,hb,hc,hd⟩
  by_cases hxy : x <= y
  · rw [Nat.max_eq_right hxy]
    rcases ha with ha|ha <;> rcases hb with hb|hb|hb <;>
      rcases hc with hc|hc|hc <;> rcases hd with hd|hd <;> try omega
    all_goals
      apply Nat.le_of_not_gt
      intro hn
      have hySmall : y < 8 := by omega
      have hyCases : y=0 ∨ y=1 ∨ y=2 ∨ y=3 ∨ y=4 ∨ y=5 ∨ y=6 ∨ y=7 := by omega
      rcases hyCases with h|h|h|h|h|h|h|h <;> try omega
      all_goals
        have ha0 : a = 0 := by omega
        have hc0 : c = 0 := by omega
        have hd0 : d = 0 := by omega
        omega
  · rw [Nat.max_eq_left (by omega : y <= x)]
    rcases ha with ha|ha <;> rcases hb with hb|hb|hb <;>
      rcases hc with hc|hc|hc <;> rcases hd with hd|hd <;> omega

theorem x_witness (x y : Nat) (h : y <= x) : Bullet x y 0 0 x 0 := by
  unfold Bullet X Y
  omega

theorem y_witness (x y : Nat) (h : x <= y) : Bullet x y 0 y 0 0 := by
  unfold Bullet X Y
  omega

-- A second difference of the hinge, expressed over integers.
def hinge (t : Int) : Int := max t 0

theorem hinge_second (t : Int) : hinge t - 2*hinge (t-1) + hinge (t-2) =
    if t = 1 then 1 else 0 := by
  unfold hinge
  split <;> omega

#print axioms bullet_upper
#print axioms x_witness
#print axioms y_witness
#print axioms hinge_second
end OmegaAffine78
