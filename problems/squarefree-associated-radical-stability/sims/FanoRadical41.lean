import Std

theorem fano_six_cap_rigidity (s a b c d e f g : Int)
    (h145 : b+c+f+g = 2*s)
    (h167 : b+c+d+e = 2*s)
    (h246 : a+c+e+g = 2*s)
    (h257 : a+c+d+f = 2*s)
    (h347 : a+b+e+f = 2*s)
    (h356 : a+b+d+g = 2*s) :
    a=b ∧ b=c ∧ d=e ∧ e=f ∧ f=g ∧ a+d=s := by omega

theorem fano_seven_cap_rigidity (s a b c d e f g : Int)
    (h123 : d+e+f+g=2*s)
    (h145 : b+c+f+g = 2*s)
    (h167 : b+c+d+e = 2*s)
    (h246 : a+c+e+g = 2*s)
    (h257 : a+c+d+f = 2*s)
    (h347 : a+b+e+f = 2*s)
    (h356 : a+b+d+g = 2*s) :
    2*a=s ∧ 2*b=s ∧ 2*c=s ∧ 2*d=s ∧ 2*e=s ∧ 2*f=s ∧ 2*g=s := by omega

theorem star_budget_saturation (s a b c d e f x y z w : Nat)
    (hs : x+y+z+w ≤ s)
    (ha : a ≤ x+y) (hb : b ≤ x+z) (hc : c ≤ x+w)
    (hd : d ≤ y+z) (he : e ≤ y+w) (hf : f ≤ z+w)
    (h1 : a+f=s) (h2 : b+e=s) (h3 : c+d=s) :
    a=x+y ∧ b=x+z ∧ c=x+w ∧ d=y+z ∧ e=y+w ∧ f=z+w := by omega

theorem odd_uniform_stars_impossible (s u x y z w : Nat)
    (hu : u % 2 = 1) (hs : s=2*u) (hb : x+y+z+w ≤ s)
    (hxy : u ≤ x+y) (hxz : u ≤ x+z) (hxw : u ≤ x+w)
    (hyz : u ≤ y+z) (hyw : u ≤ y+w) (hzw : u ≤ z+w) : False := by omega

theorem odd_two_level_stars_impossible (u v x y z w : Nat)
    (hu : u%2=1) (hb : x+y+z+w ≤ u+v)
    (hxy : v ≤ x+y) (hxz : v ≤ x+z) (hxw : v ≤ x+w)
    (hyz : u ≤ y+z) (hyw : u ≤ y+w) (hzw : u ≤ z+w) : False := by omega

#print axioms fano_six_cap_rigidity
#print axioms fano_seven_cap_rigidity
#print axioms star_budget_saturation
#print axioms odd_uniform_stars_impossible
#print axioms odd_two_level_stars_impossible
