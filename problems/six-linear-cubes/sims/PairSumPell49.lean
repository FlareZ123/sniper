import Std
namespace PairSumPell49
set_option maxHeartbeats 0

def pair : Nat → Int × Int
  | 0 => (3,12)
  | n+1 => let (b,c) := pair n; (3880899*b+5488420*c,2744210*b+3880899*c)
def param (n : Nat) : Int := (17*(pair n).1*(pair n).1-(pair n).2*(pair n).2-9)/1393

theorem pell (n : Nat) : (pair n).1*(pair n).1-2*(pair n).2*(pair n).2 = -279 := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [pair]
    generalize h : pair n = z at ih ⊢
    obtain ⟨b,c⟩ := z
    simp only at ih ⊢
    grind

theorem congruent (n : Nat) : (pair n).1%4179=3 ∧ (pair n).2%4179=12 := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [pair]
    generalize h : pair n = z at ih ⊢
    obtain ⟨b,c⟩ := z
    simp only at ih ⊢
    omega

theorem positive (n : Nat) : 0 < (pair n).1 ∧ 0 < (pair n).2 := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [pair]
    generalize h : pair n = z at ih ⊢
    obtain ⟨b,c⟩ := z
    simp only at ih ⊢
    omega

theorem grow (n : Nat) : (pair n).1 < (pair (n+1)).1 := by
  have h := positive n
  simp only [pair]
  generalize he : pair n = z at h ⊢
  obtain ⟨b,c⟩ := z
  simp only at h ⊢
  omega

theorem param_exact (n : Nat) : 1393*param n = 17*(pair n).1*(pair n).1-(pair n).2*(pair n).2-9 ∧ param n%3=0 := by
  have hc := congruent n
  unfold param
  generalize h : pair n = z at hc ⊢
  obtain ⟨b,c⟩ := z
  simp only at hc ⊢
  have hb : b=3+4179*(b/4179) := by omega
  have hc' : c=12+4179*(c/4179) := by omega
  have H : 17*b*b-c*c-9 = 4179*(102*(b/4179)+71043*(b/4179)*(b/4179)-24*(c/4179)-4179*(c/4179)*(c/4179)) := by grind
  omega

def u (t : Int) := 9-2*t
def v (t : Int) := -17-5*t
def w (t : Int) := 1+10*t
def target (t : Int) := 17138940*t-5712980

theorem qzero (t b c : Int) (hp : b*b-2*c*c = -279) (ht : 1393*t=17*b*b-c*c-9) : u t+v t*b*b+w t*c*c=0 := by
  unfold u v w
  grind

theorem quadratic_expansion (t b c x : Int) :
  u t*x*x+v t*(b*x+17*w t*c)*(b*x+17*w t*c)+w t*(c*x-17*v t*b)*(c*x-17*v t*b)
  = (u t+v t*b*b+w t*c*c)*(x*x+289*v t*w t)-289*u t*v t*w t := by grind

theorem family_identity (t b c x : Int) (h : u t+v t*b*b+w t*c*c=0) :
  (10*u t+x)^3+(10*u t-x)^3+
  (10*v t+b*x+17*w t*c)^3+(10*v t-b*x-17*w t*c)^3+
  (10*w t+c*x-17*v t*b)^3+(10*w t-c*x+17*v t*b)^3 = target t := by
  have H := quadratic_expansion t b c x
  rw [h] at H
  simp only [Int.zero_mul, Int.zero_sub] at H
  have E : 2000*(u t*u t*u t+v t*v t*v t+w t*w t*w t)-17340*u t*v t*w t=target t := by
    unfold u v w target
    grind
  simp only [Int.pow_succ, Int.pow_zero, Int.one_mul]
  grind

theorem family (n : Nat) (x : Int) :
  let t := param n; let b := (pair n).1; let c := (pair n).2
  (10*u t+x)^3+(10*u t-x)^3+
  (10*v t+b*x+17*w t*c)^3+(10*v t-b*x-17*w t*c)^3+
  (10*w t+c*x-17*v t*b)^3+(10*w t-c*x+17*v t*b)^3 = target t := by
  exact family_identity _ _ _ _ (qzero _ _ _ (pell n) (param_exact n).1)

theorem exceptional (n : Nat) : target (param n)%9=4 := by
  have h := (param_exact n).2
  unfold target
  omega

theorem parameter_grows (n : Nat) : param n < param (n+1) := by
  have p := pell n
  have p' := pell (n+1)
  have h := (param_exact n).1
  have h' := (param_exact (n+1)).1
  have g := grow n
  have pos := (positive n).1
  have pos' := (positive (n+1)).1
  have hh : (pair n).1*(pair n).1 < (pair (n+1)).1*(pair (n+1)).1 := by
    have H := Int.mul_pos (show 0 < (pair (n+1)).1-(pair n).1 by omega) (show 0 < (pair (n+1)).1+(pair n).1 by omega)
    grind
  grind

theorem target_grows (n : Nat) : target (param n) < target (param (n+1)) := by
  have h := parameter_grows n
  unfold target
  omega

#print axioms pell
#print axioms congruent
#print axioms positive
#print axioms grow
#print axioms param_exact
#print axioms qzero
#print axioms quadratic_expansion
#print axioms family_identity
#print axioms family
#print axioms exceptional
#print axioms parameter_grows
#print axioms target_grows
end PairSumPell49
