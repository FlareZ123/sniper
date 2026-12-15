import Std
namespace Compression84
set_option maxHeartbeats 2000000

def inside (u s : Int) : Int := max (s-u) (u-s)
def outside (l a b s : Int) : Int := min (s+a) (l-s+b)

theorem inside_inside_two (u v a b s k : Int)
    (ha : a ≤ s) (hb : s ≤ b)
    (h1 : inside u a - inside v a = k)
    (h2 : inside u b - inside v b = k) :
    inside u s - inside v s = k := by
  unfold inside at *
  omega

theorem outside_outside_two (l m p q r t a b s k : Int)
    (ha : a ≤ s) (hb : s ≤ b)
    (h1 : outside l p q a - outside m r t a = k)
    (h2 : outside l p q b - outside m r t b = k) :
    outside l p q s - outside m r t s = k := by
  unfold outside at *
  omega

theorem inside_outside_three (u l p q a b c s k : Int)
    (hab : a < b) (hbc : b < c) (has : a ≤ s) (hsc : s ≤ c)
    (h1 : inside u a - outside l p q a = k)
    (h2 : inside u b - outside l p q b = k)
    (h3 : inside u c - outside l p q c = k) :
    inside u s - outside l p q s = k := by
  unfold inside outside at *
  omega

theorem outside_inside_three (u l p q a b c s k : Int)
    (hab : a < b) (hbc : b < c) (has : a ≤ s) (hsc : s ≤ c)
    (h1 : outside l p q a - inside u a = k)
    (h2 : outside l p q b - inside u b = k)
    (h3 : outside l p q c - inside u c = k) :
    outside l p q s - inside u s = k := by
  have h := inside_outside_three u l p q a b c s (-k) hab hbc has hsc (by omega) (by omega) (by omega)
  omega

inductive DistanceProfile where
  | interior : Int → DistanceProfile
  | exterior : Int → Int → Int → DistanceProfile

def eval (f : DistanceProfile) (s : Int) : Int := match f with
  | .interior u => inside u s
  | .exterior l p q => outside l p q s

-- All four endpoint-entry/inside cases, with arbitrary additive difference.
theorem three_representatives (f g : DistanceProfile) (a b c s k : Int)
    (hab : a < b) (hbc : b < c) (has : a ≤ s) (hsc : s ≤ c)
    (h1 : eval f a - eval g a = k)
    (h2 : eval f b - eval g b = k)
    (h3 : eval f c - eval g c = k) :
    eval f s - eval g s = k := by
  cases f <;> cases g <;> simp only [eval] at *
  · exact inside_inside_two _ _ _ _ _ _ has hsc h1 h3
  · exact inside_outside_three _ _ _ _ _ _ _ _ _ hab hbc has hsc h1 h2 h3
  · exact outside_inside_three _ _ _ _ _ _ _ _ _ hab hbc has hsc h1 h2 h3
  · exact outside_outside_two _ _ _ _ _ _ _ _ _ _ has hsc h1 h3

#print axioms inside_inside_two
#print axioms outside_outside_two
#print axioms inside_outside_three
#print axioms outside_inside_three
#print axioms three_representatives
end Compression84
