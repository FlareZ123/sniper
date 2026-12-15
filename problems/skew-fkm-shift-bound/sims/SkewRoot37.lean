import Std

namespace SkewRoot37

structure Sample where
  w : Rat
  x : Rat
  y : Rat

def aa : List Sample → Rat
  | [] => 0
  | p :: ps => p.w * p.x * p.x + aa ps

def bb : List Sample → Rat
  | [] => 0
  | p :: ps => p.w * p.y * p.y + bb ps

def ab : List Sample → Rat
  | [] => 0
  | p :: ps => p.w * p.x * p.y + ab ps

def Good (ps : List Sample) : Prop := ∀ p ∈ ps, 0 ≤ p.w

theorem sq_nonneg (a : Rat) : 0 ≤ a * a := by
  rcases (Rat.le_total : 0 ≤ a ∨ a ≤ 0) with h | h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -a := by
      have := Rat.neg_le_neg h
      simpa using this
    have hh := Rat.mul_nonneg hn hn
    have eq : (-a) * (-a) = a * a := by grind
    rwa [eq] at hh

theorem add_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a + b := by
  have h : 0 + 0 ≤ a + 0 := Rat.add_le_add_right.mpr ha
  have h' : a + 0 ≤ a + b := Rat.add_le_add_left.mpr hb
  have hh := Rat.le_trans h h'
  grind

theorem cross_nonneg (ps : List Sample) (h : Good ps) (x y : Rat) :
    0 ≤ x*x*bb ps + y*y*aa ps - 2*x*y*ab ps := by
  induction ps with
  | nil => simp [aa,bb,ab] <;> grind
  | cons p ps ih =>
    have hp : 0 ≤ p.w := h p (by simp)
    have ht : Good ps := fun z hz => h z (by simp [hz])
    have h1 := Rat.mul_nonneg hp (sq_nonneg (x*p.y-y*p.x))
    have h2 := add_nonneg h1 (ih ht)
    have eq : x*x*bb (p::ps) + y*y*aa (p::ps) - 2*x*y*ab (p::ps) =
        p.w*((x*p.y-y*p.x)*(x*p.y-y*p.x)) + (x*x*bb ps + y*y*aa ps - 2*x*y*ab ps) := by
      simp only [aa,bb,ab]; grind
    rw [eq]; exact h2

theorem weighted_cauchy (ps : List Sample) (h : Good ps) :
    ab ps * ab ps ≤ aa ps * bb ps := by
  induction ps with
  | nil => simp [aa,bb,ab] <;> grind
  | cons p ps ih =>
    have hp : 0 ≤ p.w := h p (by simp)
    have ht : Good ps := fun z hz => h z (by simp [hz])
    have h1 := Rat.mul_nonneg hp (cross_nonneg ps ht p.x p.y)
    have h2 := (Rat.le_iff_sub_nonneg _ _).mp (ih ht)
    have h3 := add_nonneg h1 h2
    apply (Rat.le_iff_sub_nonneg _ _).mpr
    have eq : aa (p::ps)*bb (p::ps) - ab (p::ps)*ab (p::ps) =
      p.w*(p.x*p.x*bb ps+p.y*p.y*aa ps-2*p.x*p.y*ab ps)+(aa ps*bb ps-ab ps*ab ps) := by
      simp only [aa,bb,ab]; grind
    rw [eq]; exact h3

def eval : List Rat → Rat → Rat
  | [], _ => 0
  | c::cs, a => c + a * eval cs a

def samples : List Rat → Rat → Rat → Rat → Rat → List Sample
  | [], _, _, _, _ => []
  | c::cs, a, r, w, y => ⟨c*w,1,y⟩ :: samples cs a r (w*a) (y*r)

def Nonneg (cs : List Rat) : Prop := ∀ c ∈ cs, 0 ≤ c

theorem samples_good (cs : List Rat) (a r w y : Rat) (hc : Nonneg cs)
    (ha : 0 ≤ a) (hw : 0 ≤ w) : Good (samples cs a r w y) := by
  induction cs generalizing w y with
  | nil => simp [samples,Good]
  | cons c cs ih =>
    intro p hp
    simp only [samples,List.mem_cons] at hp
    rcases hp with he | ht
    · subst p; exact Rat.mul_nonneg (hc c (by simp)) hw
    · exact ih (w*a) (y*r) (fun z hz => hc z (by simp [hz])) (Rat.mul_nonneg hw ha) p ht

theorem samples_aa (cs : List Rat) (a r w y : Rat) :
    aa (samples cs a r w y) = w * eval cs a := by
  induction cs generalizing w y with
  | nil => simp [samples,aa,eval] <;> grind
  | cons c cs ih => simp only [samples,aa,eval,ih]; grind

theorem samples_ab (cs : List Rat) (a r w y : Rat) :
    ab (samples cs a r w y) = w*y * eval cs (a*r) := by
  induction cs generalizing w y with
  | nil => simp [samples,ab,eval] <;> grind
  | cons c cs ih => simp only [samples,ab,eval,ih]; grind

theorem samples_bb (cs : List Rat) (a r w y : Rat) :
    bb (samples cs a r w y) = w*y*y * eval cs (a*r*r) := by
  induction cs generalizing w y with
  | nil => simp [samples,bb,eval] <;> grind
  | cons c cs ih => simp only [samples,bb,eval,ih]; grind

theorem geometric_log_convex (cs : List Rat) (a r : Rat) (hc : Nonneg cs)
    (ha : 0 ≤ a) : eval cs (a*r) * eval cs (a*r) ≤ eval cs a * eval cs (a*r*r) := by
  have h := weighted_cauchy (samples cs a r 1 1) (samples_good cs a r 1 1 hc ha (by decide))
  rw [samples_aa,samples_ab,samples_bb] at h
  grind

theorem upper_ratio (d : Int) (hd : 0 < d) :
    4*(2*d+1)^2 < 2*(3*d+1)*(3*d+2) := by
  have h := Int.mul_pos hd (show 0 < d+1 by omega)
  grind

theorem weighted_ratio (d : Nat) (hd : 2 ≤ d) :
    2*(6*d+8) < 3*(6*d+2) := by omega

theorem high_base : (44 : Int)*13*12*11*10*9*8*7 < 14*15*16*17*18*19*20 := by decide

theorem even_power (n : Nat) : 4*(n+4) ≤ 2^(n+4) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [show n.succ+4 = (n+4)+1 by omega, Nat.pow_succ]
    omega

theorem odd_power (n : Nat) : 4*(n+5)+2 ≤ 2^(n+5) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [show n.succ+5 = (n+5)+1 by omega, Nat.pow_succ]
    omega

theorem nine_base : (17 : Int)^4 > 18*8^4 := by decide

theorem scalar_factorization (a c lam q : Rat) :
    1-2*(1+lam)*a + (4*lam-(lam-1)*q)*a*a -(q+lam-1)*c =
    (1-(1+lam)*a)*(1-(1+lam)*a) - (c+(lam-1)*a*a)*(q+lam-1) := by grind

#print axioms upper_ratio
#print axioms weighted_ratio
#print axioms high_base
#print axioms even_power
#print axioms odd_power
#print axioms nine_base
#print axioms scalar_factorization
#print axioms weighted_cauchy
#print axioms geometric_log_convex

end SkewRoot37
