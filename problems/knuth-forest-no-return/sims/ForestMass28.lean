import Std
namespace ForestMass28

inductive F where
  | nil : F
  | cons : F → F → F
  deriving DecidableEq, Repr
open F

def cat : F → F → F
  | nil, g => g
  | cons a b, g => cons a (cat b g)

def leaf : F := cons nil nil

def sz : F → Nat
  | nil => 0
  | cons a b => 1 + sz a + sz b

def W : F → F
  | nil => nil
  | cons a b => cat (W a) (cons (W b) nil)

def R : F → F
  | nil => nil
  | cons a b => cat (R b) (cons (R a) nil)

def T : F → F
  | nil => nil
  | cons a b => cons (T b) (T a)

theorem W_eq_RT (f : F) : W f = R (T f) := by
  induction f with
  | nil => rfl
  | cons a b iha ihb => simp [W, R, T, iha, ihb]

@[simp] theorem sz_cat (a b : F) : sz (cat a b) = sz a + sz b := by
  induction a with
  | nil => simp [cat,sz]
  | cons x y ihx ihy => simp [cat,sz,ihy]; omega

@[simp] theorem sz_W (f : F) : sz (W f) = sz f := by
  induction f with
  | nil => rfl
  | cons a b iha ihb => simp [W,sz,iha,ihb]; omega

@[simp] theorem sz_R (f : F) : sz (R f) = sz f := by
  induction f with
  | nil => rfl
  | cons a b iha ihb => simp [R,sz,iha,ihb]; omega

-- g counts any feature of (descendants, full preceding sibling-tree mass).
def pref (g : Nat → Nat → Nat) (p : Nat) : F → Nat
  | nil => 0
  | cons a b => g (sz a) p + pref g 0 a + pref g (p+1+sz a) b

-- q is the mass of external following siblings of the current list.
def suff (g : Nat → Nat → Nat) (q : Nat) : F → Nat
  | nil => 0
  | cons a b => g (sz a) (sz b+q) + suff g 0 a + suff g q b

theorem pref_cat (g : Nat → Nat → Nat) (p : Nat) (a b : F) :
    pref g p (cat a b) = pref g p a + pref g (p+sz a) b := by
  induction a generalizing p with
  | nil => simp [cat,sz,pref]
  | cons x y ihx ihy =>
    simp only [cat,pref,sz]
    rw [ihy]
    have h : p+1+sz x+sz y = p+(1+sz x+sz y) := by omega
    rw [h]
    omega

theorem pref_W (g : Nat → Nat → Nat) (f : F) :
    pref g 0 (W f) = suff (fun c q => g q c) 0 f := by
  induction f with
  | nil => rfl
  | cons a b iha ihb =>
    rw [W,pref_cat,iha]
    simp only [pref,sz_W,Nat.zero_add,suff,Nat.add_zero,ihb]
    omega

theorem pref_R (g : Nat → Nat → Nat) (p : Nat) (f : F) :
    pref g p (R f) = suff g p f := by
  induction f generalizing p with
  | nil => rfl
  | cons a b iha ihb =>
    rw [R,pref_cat,ihb]
    simp only [pref,sz_R,suff,iha]
    have h : p+sz b = sz b+p := by omega
    rw [h]
    omega

def A : Nat → F
  | 0 => nil
  | n+1 => cat (W (A n)) leaf

theorem sz_A (n : Nat) : sz (A n) = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [A,leaf,sz,ih]

theorem joint_step (g : Nat → Nat → Nat) (n : Nat) :
    pref g 0 (A (n+1)) = suff (fun c q => g q c) 0 (A n) + g 0 n := by
  rw [A,pref_cat,pref_W]
  simp [leaf,pref,sz,sz_A]

theorem return_joint (g : Nat → Nat → Nat) (n : Nat)
    (h : R (A (n+1)) = A (n+1)) :
    suff g 0 (A (n+1)) = suff (fun c q => g q c) 0 (A n) + g 0 n := by
  have hr := pref_R g 0 (A (n+1))
  rw [h] at hr
  rw [← hr,joint_step]

-- The weight of a literal binary subtree at a node is sz of that subtree.
def binWt (g : Nat → Nat) : F → Nat
  | nil => 0
  | cons a b => g (sz (cons a b)) + binWt g a + binWt g b

theorem suff_size (g : Nat → Nat) (f : F) :
    suff (fun c q => g (1+c+q)) 0 f = binWt g f := by
  induction f with
  | nil => rfl
  | cons a b iha ihb => simp only [suff,binWt,sz,Nat.add_zero,iha,ihb]

theorem return_subtree_histogram (g : Nat → Nat) (n : Nat)
    (h : R (A (n+1)) = A (n+1)) :
    binWt g (A (n+1)) = binWt g (A n) + g (n+1) := by
  have hj := return_joint (fun c q => g (1+c+q)) n h
  have hs : (fun c q : Nat => g (1+q+c)) = (fun c q : Nat => g (1+c+q)) := by
    funext c q
    congr 1
    omega
  rw [hs,suff_size,suff_size] at hj
  simpa [Nat.add_comm] using hj

-- A reflection return forces equality of every exact mass histogram coefficient.
theorem return_size_count (k n : Nat)
    (h : R (A (n+1)) = A (n+1)) :
    binWt (fun x => if x = k then 1 else 0) (A (n+1)) =
    binWt (fun x => if x = k then 1 else 0) (A n) +
      (if n+1 = k then 1 else 0) :=
  return_subtree_histogram _ _ h

#print axioms W_eq_RT
#print axioms pref_cat
#print axioms pref_W
#print axioms pref_R
#print axioms joint_step
#print axioms return_joint
#print axioms suff_size
#print axioms return_subtree_histogram
#print axioms return_size_count

end ForestMass28
