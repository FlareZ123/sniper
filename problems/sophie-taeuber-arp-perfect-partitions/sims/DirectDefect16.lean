import Lean

namespace DirectDefect16

-- Pure rational certificate of the monotone two-envelope recurrence step.
def sumOn (l : List Nat) (f : Nat → Rat) : Rat := (l.map f).sum

theorem sumOn_mono (l : List Nat) (f g : Nat → Rat)
    (h : ∀ i ∈ l, f i ≤ g i) : sumOn l f ≤ sumOn l g := by
  induction l with
  | nil => simp [sumOn]
  | cons i l ih =>
    have hi := h i (by simp)
    have ht := ih (fun j hj => h j (by simp [hj]))
    simp [sumOn] at ht ⊢
    grind

theorem sumOn_add (l : List Nat) (f g : Nat → Rat) :
    sumOn l (fun i => f i + g i) = sumOn l f + sumOn l g := by
  induction l with
  | nil => simp [sumOn]; grind
  | cons i l ih =>
    simp [sumOn] at ih ⊢
    grind

def conv (w : Nat → Nat → Rat) (k : Nat) (a b : Nat → Rat) : Rat :=
    sumOn (List.range (k-1)) (fun i => w k (i+1) * a (i+1) * b (k-(i+1)))

theorem conv_mono (w : Nat → Nat → Rat) (k : Nat) (a b c d : Nat → Rat)
    (hw : ∀ j, 0 ≤ w k j)
    (ha0 : ∀ j, 0 ≤ a j) (hb0 : ∀ j, 0 ≤ b j)
    (hc : ∀ j, 0 < j → j < k → a j ≤ c j)
    (hd : ∀ j, 0 < j → j < k → b j ≤ d j) :
    conv w k a b ≤ conv w k c d := by
  unfold conv
  apply sumOn_mono
  intro i hi
  have hi' := List.mem_range.mp hi
  have ha := hc (i+1) (by omega) (by omega)
  have hb := hd (k-(i+1)) (by omega) (by omega)
  have hwa := Rat.mul_le_mul_of_nonneg_left ha (hw (i+1))
  have h1 := Rat.mul_le_mul_of_nonneg_right hwa (hb0 (k-(i+1)))
  have hc0 : 0 ≤ c (i+1) := Rat.le_trans (ha0 (i+1)) ha
  have h2 := Rat.mul_le_mul_of_nonneg_left hb (Rat.mul_nonneg (hw (i+1)) hc0)
  exact Rat.le_trans h1 h2

theorem conv_expand (w : Nat → Nat → Rat) (k : Nat) (n e : Nat → Rat) :
    conv w k (fun j => n j + e j) (fun j => n j + e j) =
      conv w k n n + conv w k n e + conv w k e n + conv w k e e := by
  unfold conv
  rw [← sumOn_add, ← sumOn_add, ← sumOn_add]
  congr 1
  funext i
  grind

-- Assumed bounds on individual analytic and defect pieces are enough to
-- close all recurrence steps through an arbitrary finite order.
theorem envelope_induction (w : Nat → Nat → Rat) (F m ε L : Rat)
    (M N E : Nat → Rat) (limit : Nat)
    (hF : 0 ≤ F) (hm : 0 ≤ m)
    (hM : ∀ k, 0 ≤ M k) (hw : ∀ k j, 0 ≤ w k j)
    (h0 : M 0 ≤ N 0 + E 0) (h1 : M 1 ≤ N 1 + E 1)
    (hrec : ∀ k, 2 ≤ k → k ≤ limit → M k ≤ F * (conv w k M M + m*M (k-1) + m*m*M (k-2) + ε*(2*L)^k))
    (hN : ∀ k, 2 ≤ k → k ≤ limit → F*(conv w k N N + m*N (k-1) + m*m*N (k-2)) ≤ N k)
    (hE : ∀ k, 2 ≤ k → k ≤ limit → F*(conv w k N E + conv w k E N + conv w k E E + m*E (k-1) + m*m*E (k-2) + ε*(2*L)^k) ≤ E k) :
    ∀ k, k ≤ limit → M k ≤ N k + E k := by
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro hkL
    by_cases hk0 : k = 0
    · simpa [hk0] using h0
    by_cases hk1 : k = 1
    · simpa [hk1] using h1
    have hk : 2 ≤ k := by omega
    have hconv := conv_mono w k M M (fun j => N j + E j) (fun j => N j + E j)
      (hw k) hM hM (fun j _ hj => ih j hj (by omega)) (fun j _ hj => ih j hj (by omega))
    rw [conv_expand] at hconv
    have hprev := Rat.mul_le_mul_of_nonneg_left (ih (k-1) (by omega) (by omega)) hm
    have hprev2 := Rat.mul_le_mul_of_nonneg_left (ih (k-2) (by omega) (by omega)) (Rat.mul_nonneg hm hm)
    have hsum : conv w k M M + m*M (k-1) + m*m*M (k-2) + ε*(2*L)^k ≤
      (conv w k N N + m*N (k-1) + m*m*N (k-2)) +
      (conv w k N E + conv w k E N + conv w k E E + m*E (k-1) + m*m*E (k-2) + ε*(2*L)^k) := by grind
    have hscale := Rat.mul_le_mul_of_nonneg_left hsum hF
    have hn := hN k hk hkL
    have he := hE k hk hkL
    have hr := hrec k hk hkL
    grind

-- The linearized quadratic area is a symmetric conductance operator.
def xspan (g : Int → Int → Int) (i j : Int) : Int := g (i+1) j + g (i-1) j - 2*g i j
def yspan (g : Int → Int → Int) (i j : Int) : Int := g i (j+1) + g i (j-1) - 2*g i j
def clipC (g : Int → Int → Int) (i j : Int) : Int := g (i+1) j + g i (j+1) - g (i+1) (j+1) - g i j
def clipE (g : Int → Int → Int) (i j : Int) : Int := g (i-1) j + g i (j-1) - g (i-1) (j-1) - g i j

theorem east_symmetry (g : Int → Int → Int) (i j : Int) :
    yspan g i j - clipC g i j = yspan g (i+1) j - clipE g (i+1) j := by
  unfold yspan clipC clipE
  rw [show i+1-1=i by omega]
  omega

theorem north_symmetry (g : Int → Int → Int) (i j : Int) :
    xspan g i j - clipC g i j = xspan g i (j+1) - clipE g i (j+1) := by
  unfold xspan clipC clipE
  rw [show j+1-1=j by omega]
  omega

theorem diagonal_symmetry (g : Int → Int → Int) (i j : Int) :
    clipC g i j = clipE g (i+1) (j+1) := by
  unfold clipC clipE
  rw [show i+1-1=i by omega, show j+1-1=j by omega]
  omega

-- The exact zero first moment of the six weights gives the O(W^-2) cutoff cost.
def linOp (x y c p z e w n s ne sw : Rat) : Rat :=
    (y-c)*(e-z)+(y-p)*(w-z)+(x-c)*(n-z)+(x-p)*(s-z)+c*(ne-z)+p*(sw-z)

theorem affine_balance (x y c p z a b : Rat) :
    linOp x y c p z (z+a) (z-a) (z+b) (z-b) (z+a+b) (z-a-b) = 0 := by
  unfold linOp
  grind

theorem edge_green (w u v p q : Rat) :
    p*(w*(v-u))+q*(w*(u-v)) = u*(w*(q-p))+v*(w*(p-q)) := by grind

structure Edge where
  u : Nat
  v : Nat
  w : Rat

def bilinearSum (edges : List Edge) (f g : Nat → Rat) : Rat :=
    (edges.map (fun e => g e.u * (e.w * (f e.v-f e.u)) + g e.v * (e.w * (f e.u-f e.v)))).sum

theorem finite_green (edges : List Edge) (f g : Nat → Rat) :
    bilinearSum edges f g = bilinearSum edges g f := by
  induction edges with
  | nil => simp [bilinearSum]
  | cons e l ih =>
    have he := edge_green e.w (f e.u) (f e.v) (g e.u) (g e.v)
    simp [bilinearSum] at ih ⊢
    grind

def mass (x y c p : Rat) : Rat := 2*x*y-c*c-p*p
def polar (x y c p u v s t : Rat) : Rat := y*u+x*v-c*s-p*t

theorem polar_squares (x y c p u v s t a : Rat) :
    2*x*u*(polar x y c p u v s t-a) =
      u*u*(mass x y c p-a)+x*x*(mass u v s t-a)+a*(u-x)*(u-x)
      +(u*c-x*s)*(u*c-x*s)+(u*p-x*t)*(u*p-x*t) := by
  unfold mass polar
  grind

theorem clip_reconstruct (x c u s : Rat) :
    x*(s-c)=c*(u-x)-(u*c-x*s) := by grind

theorem height_reconstruct (x y c p u v s t : Rat) :
    2*x*(v-y)=mass u v s t-mass x y c p+(s+c)*(s-c)+(t+p)*(t-p)-2*v*(u-x) := by
  unfold mass
  grind

#print axioms sumOn_mono
#print axioms sumOn_add
#print axioms conv_mono
#print axioms conv_expand
#print axioms envelope_induction
#print axioms east_symmetry
#print axioms north_symmetry
#print axioms diagonal_symmetry
#print axioms affine_balance
#print axioms finite_green
#print axioms polar_squares
#print axioms clip_reconstruct
#print axioms height_reconstruct

end DirectDefect16
