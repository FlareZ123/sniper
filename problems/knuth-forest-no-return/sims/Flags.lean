import Std

namespace ForestNoReturn

inductive F where
  | nil : F
  | cons : F → F → F
  deriving DecidableEq, Repr

open F

def ne : F → Bool
  | nil => false
  | cons _ _ => true

@[simp] theorem ne_nil : ne nil = false := rfl
@[simp] theorem ne_cons (a b : F) : ne (cons a b) = true := rfl

def cat : F → F → F
  | nil, g => g
  | cons a b, g => cons a (cat b g)

def leaf : F := cons nil nil

def W : F → F
  | nil => nil
  | cons a b => cat (W a) (cons (W b) nil)

structure Flag where
  child : Bool
  prev : Bool
  next : Bool
  deriving DecidableEq, Repr

def phi (x : Flag) : Flag := ⟨x.next, x.child, !x.prev⟩
def rho (x : Flag) : Flag := ⟨x.child, x.next, x.prev⟩

-- External context booleans indicate a previous/next sibling beyond the list.
def wt (g : Flag → Nat) (p q : Bool) : F → Nat
  | nil => 0
  | cons a b => g ⟨ne a, p, ne b || q⟩ + wt g false false a + wt g true q b

theorem ne_cat (f g : F) : ne (cat f g) = (ne f || ne g) := by
  cases f <;> rfl

theorem ne_W (f : F) : ne (W f) = ne f := by
  cases f with
  | nil => rfl
  | cons a b => simp only [W, ne_cat, ne_cons, Bool.or_true]

theorem wt_cat (g : Flag → Nat) (p q : Bool) (a b : F) :
    wt g p q (cat a b) = wt g p (ne b || q) a + wt g (ne a || p) q b := by
  induction a generalizing p q with
  | nil => simp [cat, wt, ne]
  | cons c d ihc ihd =>
    simp only [cat, wt, ne_cat, ne_cons, Bool.true_or]
    rw [ihd]
    simp only [Bool.or_true, Bool.or_assoc]
    omega

theorem W_wt (g : Flag → Nat) (q : Bool) (f : F) :
    wt g false q (W f) = wt (g ∘ phi) (!q) false f := by
  induction f generalizing q with
  | nil => rfl
  | cons a b iha ihb =>
    rw [W, wt_cat]
    simp only [ne_cons, Bool.true_or, Bool.or_false, ne_W]
    rw [iha]
    simp only [wt, ne_nil, Bool.false_or, Bool.or_false, Bool.not_true, Bool.not_not, Function.comp_apply, phi, ne_W]
    rw [ihb]
    simp only [Bool.not_false]
    omega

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

theorem ne_R (f : F) : ne (R f) = ne f := by
  cases f with
  | nil => rfl
  | cons a b => simp only [R, ne_cat, ne_cons, Bool.or_true]

theorem R_wt (g : Flag → Nat) (p q : Bool) (f : F) :
    wt g p q (R f) = wt (g ∘ rho) q p f := by
  induction f generalizing p q with
  | nil => rfl
  | cons a b iha ihb =>
    rw [R, wt_cat]
    simp only [ne_cons, Bool.true_or, ne_R]
    rw [ihb]
    simp only [wt, ne_nil, Bool.false_or, Function.comp_apply, rho, ne_R]
    rw [iha]
    omega

def A : Nat → F
  | 0 => nil
  | n+1 => cat (W (A n)) leaf

theorem ne_A_succ (n : Nat) : ne (A (n+1)) = true := by
  simp only [A, ne_cat, leaf, ne_cons, Bool.or_true]

def p0 : Flag := ⟨false,true,false⟩
def p1 : Flag := ⟨false,false,false⟩
def p2 : Flag := ⟨false,false,true⟩
def p3 : Flag := ⟨true,false,true⟩
def p4 : Flag := ⟨true,true,true⟩
def p5 : Flag := ⟨true,true,false⟩

theorem step_weight (g : Flag → Nat) (n : Nat) :
    wt g false false (A (n+2)) = wt (g ∘ phi) false false (A (n+1)) + g p0 := by
  rw [A, wt_cat]
  simp [leaf, ne_W, ne_A_succ, W_wt, wt, p0]

theorem phi6 (x : Flag) : phi (phi (phi (phi (phi (phi x))))) = x := by
  rcases x with ⟨a,b,c⟩
  cases a <;> cases b <;> cases c <;> rfl

theorem six_weight (g : Flag → Nat) (n : Nat) :
    wt g false false (A (n+7)) = wt g false false (A (n+1)) +
      (g p0 + g p1 + g p2 + g p3 + g p4 + g p5) := by
  -- Write arithmetic indices in successor form so the recurrence matches.
  have h0 := step_weight g (n+5)
  have h1 := step_weight (g ∘ phi) (n+4)
  have h2 := step_weight (g ∘ phi ∘ phi) (n+3)
  have h3 := step_weight (g ∘ phi ∘ phi ∘ phi) (n+2)
  have h4 := step_weight (g ∘ phi ∘ phi ∘ phi ∘ phi) (n+1)
  have h5 := step_weight (g ∘ phi ∘ phi ∘ phi ∘ phi ∘ phi) n
  have h6 : g ∘ phi ∘ phi ∘ phi ∘ phi ∘ phi ∘ phi = g := by
    funext x
    simp only [Function.comp_apply, phi6]
  change _ = wt (g ∘ phi ∘ phi ∘ phi ∘ phi ∘ phi ∘ phi) false false (A (n+1)) + _ at h5
  rw [h6] at h5
  change wt g false false (A (n+7)) = wt g false false (A (n+1)) + _
  simp only [Function.comp_apply] at h1 h2 h3 h4 h5
  change wt g false false (A (n+7)) = wt (g ∘ phi) false false (A (n+6)) + g p0 at h0
  change wt (g ∘ phi) false false (A (n+6)) = wt (g ∘ phi ∘ phi) false false (A (n+5)) + g p1 at h1
  change wt (g ∘ phi ∘ phi) false false (A (n+5)) = wt (g ∘ phi ∘ phi ∘ phi) false false (A (n+4)) + g p2 at h2
  change wt (g ∘ phi ∘ phi ∘ phi) false false (A (n+4)) = wt (g ∘ phi ∘ phi ∘ phi ∘ phi) false false (A (n+3)) + g p3 at h3
  change wt (g ∘ phi ∘ phi ∘ phi ∘ phi) false false (A (n+3)) = wt (g ∘ phi ∘ phi ∘ phi ∘ phi ∘ phi) false false (A (n+2)) + g p4 at h4
  change wt (g ∘ phi ∘ phi ∘ phi ∘ phi ∘ phi) false false (A (n+2)) = wt g false false (A (n+1)) + g p5 at h5
  rw [h0, h1, h2, h3, h4, h5]
  omega

def c0 : Flag → Nat := fun x => if x = p0 then 1 else 0
def c2 : Flag → Nat := fun x => if x = p2 then 1 else 0

theorem mirror_counts (f : F) (h : R f = f) :
    wt c0 false false f = wt c2 false false f := by
  have h1 := R_wt c0 false false f
  rw [h] at h1
  have he : c0 ∘ rho = c2 := by
    funext x
    rcases x with ⟨a,b,c⟩
    cases a <;> cases b <;> cases c <;> decide
  simpa only [he] using h1

theorem six_c0 (n : Nat) : wt c0 false false (A (n+7)) = wt c0 false false (A (n+1)) + 1 := by
  have h := six_weight c0 n
  simpa [c0, p0,p1,p2,p3,p4,p5] using h

theorem six_c2 (n : Nat) : wt c2 false false (A (n+7)) = wt c2 false false (A (n+1)) + 1 := by
  have h := six_weight c2 n
  simpa [c2, p0,p1,p2,p3,p4,p5] using h

theorem obstruction3 (q : Nat) :
    wt c0 false false (A (6*q+3)) = wt c2 false false (A (6*q+3)) + 1 := by
  induction q with
  | zero => decide
  | succ q ih =>
    have h0 := six_c0 (6*q+2)
    have h2 := six_c2 (6*q+2)
    have e : 6*(q+1)+3 = 6*q+2+7 := by omega
    rw [e, h0, h2]
    change wt c0 false false (A (6*q+3)) + 1 = wt c2 false false (A (6*q+3)) + 1 + 1
    omega

theorem obstruction6 (q : Nat) :
    wt c0 false false (A (6*q+6)) = wt c2 false false (A (6*q+6)) + 1 := by
  induction q with
  | zero => decide
  | succ q ih =>
    have h0 := six_c0 (6*q+5)
    have h2 := six_c2 (6*q+5)
    have e : 6*(q+1)+6 = 6*q+5+7 := by omega
    rw [e, h0, h2]
    change wt c0 false false (A (6*q+6)) + 1 = wt c2 false false (A (6*q+6)) + 1 + 1
    omega

theorem no_return_multiple_three (n : Nat) (hn : 0 < n) (hd : n % 3 = 0) : R (A n) ≠ A n := by
  intro h
  have hm := mirror_counts (A n) h
  by_cases h6 : n % 6 = 0
  · have e : n = 6*(n/6-1)+6 := by omega
    have hb := obstruction6 (n/6-1)
    rw [← e] at hb
    omega
  · have e : n = 6*(n/6)+3 := by omega
    have hb := obstruction3 (n/6)
    rw [← e] at hb
    omega

#print axioms W_eq_RT
#print axioms W_wt
#print axioms R_wt
#print axioms no_return_multiple_three

end ForestNoReturn
