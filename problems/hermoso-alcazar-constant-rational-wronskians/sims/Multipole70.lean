import Std

/- The combinatorial allocation step for prescribed ramification weights
   in an n x M rectangle. Each sorted weight w is represented by its
   contiguous interval [p,p+w), where p is the preceding total.
   The overlap with each capacity-M column defines a GL_n weight.
   The zero-coordinate property, row sums and column sums are exact. -/
namespace Multipole70

def clip (a l t : Nat) : Nat := min l (t-a)

def overlap (a l b m : Nat) : Nat :=
  clip a l (b+m) - clip a l b

theorem clip_mono (a l s t : Nat) (h : s ≤ t) :
    clip a l s ≤ clip a l t := by
  unfold clip
  omega

theorem overlap_symm (a l b m : Nat) :
    overlap a l b m = overlap b m a l := by
  unfold overlap clip
  omega

theorem overlap_bounded (a l b m : Nat) :
    overlap a l b m ≤ l ∧ overlap a l b m ≤ m := by
  constructor
  · unfold overlap clip
    omega
  · rw [overlap_symm]
    unfold overlap clip
    omega

def row (M p w n : Nat) : List Nat :=
  (List.range n).map (fun j => overlap p w (j*M) M)

theorem row_sum (M p w n : Nat) :
    (row M p w n).sum = clip p w (n*M) - clip p w 0 := by
  induction n with
  | zero => simp [row]
  | succ n ih =>
    have h : clip p w (n*M) ≤ clip p w (n*M+M) :=
      clip_mono _ _ _ _ (by omega)
    have h0 : clip p w 0 ≤ clip p w (n*M) :=
      clip_mono _ _ _ _ (Nat.zero_le _)
    simp only [row, List.range_succ, List.map_append, List.map_singleton,
      List.sum_append, List.sum_cons, List.sum_nil, Nat.add_zero]
    change (row M p w n).sum + overlap p w (n*M) M = _
    rw [ih]
    simp only [overlap, Nat.succ_mul]
    omega

theorem row_full (M p w n : Nat) (h : p+w ≤ n*M) :
    (row M p w n).sum = w := by
  rw [row_sum]
  unfold clip
  omega

theorem row_zero_coordinate (n M p w : Nat)
    (hn : 3 ≤ n) (hw : w ≤ (n-1)*M)
    (hp : p=0 ∨ w≤p) :
    ∃ j, j<n ∧ overlap p w (j*M) M=0 := by
  by_cases h : M ≤ p
  · refine ⟨0,by omega,?_⟩
    simp only [Nat.zero_mul]
    unfold overlap clip
    omega
  · have h2 : 2*M ≤ (n-1)*M :=
      Nat.mul_le_mul_right M (by omega)
    have ht : p+w ≤ (n-1)*M := by
      rcases hp with he | he
      · omega
      · omega
    refine ⟨n-1,by omega,?_⟩
    unfold overlap clip
    omega

def col (b M p : Nat) : List Nat → Nat
  | [] => 0
  | w::ws => overlap p w b M + col b M (p+w) ws

theorem col_sum (b M p : Nat) (ws : List Nat) :
    col b M p ws = clip b M (p+ws.sum) - clip b M p := by
  induction ws generalizing p with
  | nil => simp [col]
  | cons w ws ih =>
    simp only [col, List.sum_cons]
    rw [ih, overlap_symm]
    have h1 : clip b M p ≤ clip b M (p+w) :=
      clip_mono _ _ _ _ (by omega)
    have h2 : clip b M (p+w) ≤ clip b M (p+w+ws.sum) :=
      clip_mono _ _ _ _ (by omega)
    unfold overlap
    rw [← Nat.add_assoc]
    omega

theorem col_full (n M j : Nat) (ws : List Nat)
    (hs : ws.sum=n*M) (hj : j<n) :
    col (j*M) M 0 ws = M := by
  rw [col_sum, hs]
  have h : (j+1)*M ≤ n*M := Nat.mul_le_mul_right M (by omega)
  rw [Nat.add_mul, Nat.one_mul] at h
  unfold clip
  omega

/- For the n=2 Pieri proof, each label occupies a contiguous block of
   at most M positions. Positions j and M+j cannot have the same label. -/
theorem two_row_column_strict (M start len j : Nat)
    (hlen : len ≤ M) (hleft : start ≤ j)
    (hright : M+j < start+len) : False := by omega

/- Explicit degree-optimal three-pole witness, q=x^3-x,
   numerators p1=(2x^3+x)+(5x^4+10x^2+1),
   p2=5x^4+10x^2+1, p3=x^5+p2.
   Polynomial coefficients and actual formal derivative. -/
abbrev Poly := List Int

def ev : Poly → Rat → Rat
  | [], _ => 0
  | a::as, x => (a : Rat)+x*ev as x

def diffFrom : Nat → Poly → Poly
  | _, [] => []
  | k, a::as => (Int.ofNat k*a)::diffFrom (k+1) as

def diff (p : Poly) : Poly := diffFrom 1 p.tail

def q : Poly := [0,-1,0,1]
def a : Poly := [1,1,10,2,5]
def b : Poly := [1,0,10,0,5]
def c : Poly := [1,0,10,0,5,1]

def jet1 (p : Poly) (x : Rat) : Rat :=
  ev (diff p) x * ev q x - ev p x * ev (diff q) x

def jet2 (p : Poly) (x : Rat) : Rat :=
  (ev (diff (diff p)) x * ev q x - ev p x * ev (diff (diff q)) x) *
    ev q x - 2*jet1 p x*ev (diff q) x

def det3 (a b c d e f g h i : Rat) : Rat :=
  a*(e*i-f*h) - b*(d*i-f*g) + c*(d*h-e*g)

def clearedW (x : Rat) : Rat :=
  det3 (ev a x) (ev b x) (ev c x)
    (jet1 a x) (jet1 b x) (jet1 c x)
    (jet2 a x) (jet2 b x) (jet2 c x)

def rationalW (x : Rat) : Rat :=
  let v := ev q x
  det3 (ev a x/v) (ev b x/v) (ev c x/v)
    (jet1 a x/v^2) (jet1 b x/v^2) (jet1 c x/v^2)
    (jet2 a x/v^3) (jet2 b x/v^3) (jet2 c x/v^3)

theorem denominator (x : Rat) : ev q x = x*(x-1)*(x+1) := by
  simp [q,ev]
  grind

theorem exact_poles :
  ev q 0=0 ∧ ev q 1=0 ∧ ev q (-1)=0 ∧
  ev (diff q) 0=(-1) ∧ ev (diff q) 1=2 ∧ ev (diff q) (-1)=2 ∧
  ev a 0=1 ∧ ev a 1=19 ∧ ev a (-1)=13 ∧
  ev b 0=1 ∧ ev b 1=16 ∧ ev b (-1)=16 ∧
  ev c 0=1 ∧ ev c 1=17 ∧ ev c (-1)=15 := by
  simp [q,a,b,c,diff,diffFrom,ev]
  grind

theorem polynomial_wronskian (x : Rat) :
  det3 (ev a x) (ev b x) (ev c x)
    (ev (diff a) x) (ev (diff b) x) (ev (diff c) x)
    (ev (diff (diff a)) x) (ev (diff (diff b)) x) (ev (diff (diff c)) x)
  = 20*(ev q x)^3 := by
  simp [det3,q,a,b,c,diff,diffFrom,ev]
  grind

theorem cleared_identity (x : Rat) :
  clearedW x = 20*(ev q x)^6 := by
  simp [clearedW,det3,jet1,jet2,q,a,b,c,diff,diffFrom,ev]
  grind

theorem rational_identity (x : Rat) (h : ev q x ≠ 0) :
  rationalW x=20 := by
  have hh := cleared_identity x
  unfold clearedW det3 at hh
  unfold rationalW det3
  dsimp only
  grind

#print axioms clip_mono
#print axioms overlap_symm
#print axioms overlap_bounded
#print axioms row_sum
#print axioms row_full
#print axioms row_zero_coordinate
#print axioms col_sum
#print axioms col_full
#print axioms two_row_column_strict
#print axioms denominator
#print axioms exact_poles
#print axioms polynomial_wronskian
#print axioms cleared_identity
#print axioms rational_identity

end Multipole70
