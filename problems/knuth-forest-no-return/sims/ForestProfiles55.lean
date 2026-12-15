import Std

namespace ForestProfiles55

inductive F where
  | nil : F
  | cons : F → F → F
  deriving DecidableEq, Repr
open F

def cat : F → F → F
  | nil, g => g
  | cons a b, g => cons a (cat b g)

def leaf : F := cons nil nil

def W : F → F
  | nil => nil
  | cons a b => cat (W a) (cons (W b) nil)

def R : F → F
  | nil => nil
  | cons a b => cat (R b) (cons (R a) nil)

def A : Nat → F
  | 0 => nil
  | n+1 => cat (W (A n)) leaf

def sz : F → Nat
  | nil => 0
  | cons a b => sz a + sz b + 1

def roots : F → Nat
  | nil => 0
  | cons _ b => roots b + 1

-- Sum of real ancestor depths, preceding/following sibling heights.
def D : F → Nat
  | nil => 0
  | cons a b => D a + D b + sz a

def P : F → Nat
  | nil => 0
  | cons a b => P a + P b + sz b

def Q : F → Nat
  | nil => 0
  | cons a b => Q a + Q b + (sz a + 1) * roots b

theorem sz_cat (f g : F) : sz (cat f g) = sz f + sz g := by
  induction f with
  | nil => simp [cat,sz]
  | cons a b iha ihb => simp [cat,sz,ihb] <;> omega

theorem roots_cat (f g : F) : roots (cat f g) = roots f + roots g := by
  induction f with
  | nil => simp [cat,roots]
  | cons a b iha ihb => simp [cat,roots,ihb] <;> omega

theorem d_cat (f g : F) : D (cat f g) = D f + D g := by
  induction f with
  | nil => simp [cat,D]
  | cons a b iha ihb => simp [cat,D,ihb] <;> omega

theorem p_cat (f g : F) : P (cat f g) = P f + P g + roots f * sz g := by
  induction f with
  | nil => simp [cat,P,roots]
  | cons a b iha ihb => simp [cat,P,ihb,sz_cat,roots,Nat.add_mul] <;> omega

theorem q_cat (f g : F) : Q (cat f g) = Q f + Q g + sz f * roots g := by
  induction f with
  | nil => simp [cat,Q,sz]
  | cons a b iha ihb =>
    simp [cat,Q,ihb,roots_cat,sz,Nat.add_mul,Nat.mul_add] <;> omega

theorem sz_W (f : F) : sz (W f) = sz f := by
  induction f with
  | nil => rfl
  | cons a b iha ihb => simp [W,sz_cat,sz,iha,ihb] <;> omega

theorem sz_R (f : F) : sz (R f) = sz f := by
  induction f with
  | nil => rfl
  | cons a b iha ihb => simp [R,sz_cat,sz,iha,ihb] <;> omega

theorem roots_R (f : F) : roots (R f) = roots f := by
  induction f with
  | nil => rfl
  | cons a b iha ihb => simp [R,roots_cat,roots,ihb]

theorem d_W (f : F) : D (W f) = P f := by
  induction f with
  | nil => rfl
  | cons a b iha ihb =>
    simp [W,d_cat,D,sz_W,iha,ihb,P] <;> omega

theorem q_W (f : F) : Q (W f) = D f := by
  induction f with
  | nil => rfl
  | cons a b iha ihb =>
    simp [W,q_cat,Q,roots,sz_W,iha,ihb,D] <;> omega

theorem p_R (f : F) : P (R f) = Q f := by
  induction f with
  | nil => rfl
  | cons a b iha ihb =>
    simp [R,p_cat,P,roots_R,sz_R,sz,iha,ihb,Q,Nat.mul_comm] <;> omega

theorem sz_A (n : Nat) : sz (A n) = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [A,sz_cat,sz_W,leaf,sz,ih]

theorem depth_step (n : Nat) : D (A (n+1)) = P (A n) := by
  simp [A,d_cat,d_W,D,leaf,sz]

theorem following_step (n : Nat) : Q (A (n+1)) = D (A n) + n := by
  simp [A,q_cat,q_W,sz_W,Q,roots,leaf,sz,sz_A]

theorem return_depth_gap (n : Nat) (h : R (A (n+1)) = A (n+1)) :
    D (A (n+2)) = D (A n) + n := by
  have hp := p_R (A (n+1))
  rw [h] at hp
  rw [depth_step, hp, following_step]

#print axioms d_W
#print axioms q_W
#print axioms p_R
#print axioms return_depth_gap

end ForestProfiles55
