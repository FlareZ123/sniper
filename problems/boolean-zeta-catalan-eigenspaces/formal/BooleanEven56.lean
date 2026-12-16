import Std

/-! Core-only exact rational formalization of the all-even Boolean incidence
    eigenvector exclusion. Words index subsets; true means membership. -/
namespace BooleanEven56

set_option maxHeartbeats 800000

def Word : Nat → Type
  | 0 => PUnit
  | n+1 => Bool × Word n

abbrev Vec (n : Nat) := Word n → Rat
abbrev Mat2 := Bool → Bool → Rat

def sumW : (n : Nat) → Vec n → Rat
  | 0, f => f PUnit.unit
  | n+1, f => sumW n (fun i => f (false,i)) + sumW n (fun i => f (true,i))

def add {n : Nat} (x y : Vec n) : Vec n := fun i => x i + y i
def sc {n : Nat} (a : Rat) (x : Vec n) : Vec n := fun i => a * x i
def sub {n : Nat} (x y : Vec n) : Vec n := fun i => x i - y i
def zero (n : Nat) : Vec n := fun _ => 0

def dot {n : Nat} (x y : Vec n) : Rat := sumW n (fun i => x i * y i)

theorem sum_add (n : Nat) (x y : Vec n) :
    sumW n (add x y) = sumW n x + sumW n y := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumW, add]
    rw [show (fun i : Word n => x (false,i) + y (false,i)) = add (fun i => x (false,i)) (fun i => y (false,i)) from rfl,
        show (fun i : Word n => x (true,i) + y (true,i)) = add (fun i => x (true,i)) (fun i => y (true,i)) from rfl, ih, ih]
    grind

theorem sum_scale (n : Nat) (a : Rat) (x : Vec n) :
    sumW n (sc a x) = a * sumW n x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumW, sc]
    rw [show (fun i : Word n => a * x (false,i)) = sc a (fun i => x (false,i)) from rfl,
        show (fun i : Word n => a * x (true,i)) = sc a (fun i => x (true,i)) from rfl, ih, ih]
    grind

theorem sum_swap (n m : Nat) (f : Word n → Word m → Rat) :
    sumW n (fun i => sumW m (f i)) = sumW m (fun j => sumW n (fun i => f i j)) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumW]
    rw [ih, ih]
    exact (sum_add m _ _).symm

theorem sum_nonneg (n : Nat) (f : Vec n) (h : ∀ i, 0 ≤ f i) : 0 ≤ sumW n f := by
  induction n with
  | zero => exact h _
  | succ n ih =>
    simp only [sumW]
    exact Rat.add_nonneg (ih _ (fun i => h (false,i))) (ih _ (fun i => h (true,i)))

theorem sum_zero_pointwise (n : Nat) (f : Vec n) (h : ∀ i, 0 ≤ f i)
    (hz : sumW n f = 0) : ∀ i, f i = 0 := by
  induction n with
  | zero => intro i; cases i; exact hz
  | succ n ih =>
    have hf := sum_nonneg n (fun i => f (false,i)) (fun i => h (false,i))
    have ht := sum_nonneg n (fun i => f (true,i)) (fun i => h (true,i))
    simp only [sumW] at hz
    have hf0 : sumW n (fun i => f (false,i)) = 0 := by grind
    have ht0 : sumW n (fun i => f (true,i)) = 0 := by grind
    intro i
    rcases i with ⟨b,w⟩
    cases b
    · exact ih _ (fun i => h (false,i)) hf0 w
    · exact ih _ (fun i => h (true,i)) ht0 w

theorem square_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hp := Rat.mul_nonneg hn hn
    grind

theorem dot_self_zero (n : Nat) (x : Vec n) (h : dot x x = 0) : x = zero n := by
  funext i
  have hz := sum_zero_pointwise n (fun j => x j * x j) (fun j => square_nonneg _) h i
  have h0 := Rat.mul_eq_zero.mp hz
  simp [zero]
  exact h0.elim id id

def mul2 (a b : Mat2) : Mat2 := fun i j => a i false * b false j + a i true * b true j
def tr2 (a : Mat2) : Mat2 := fun i j => a j i
def neg2 (a : Mat2) : Mat2 := fun i j => -a i j
def id2 : Mat2 := fun i j => if i = j then 1 else 0

def entry (a : Mat2) : (n : Nat) → Word n → Word n → Rat
  | 0, _, _ => 1
  | n+1, (i,iw), (j,jw) => a i j * entry a n iw jw

def act (a : Mat2) (n : Nat) (x : Vec n) : Vec n :=
  fun i => sumW n (fun j => entry a n i j * x j)

theorem entry_tr (a : Mat2) (n : Nat) (i j : Word n) :
    entry (tr2 a) n i j = entry a n j i := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rcases i with ⟨i,iw⟩; rcases j with ⟨j,jw⟩
    simp only [entry, tr2, ih]

theorem entry_mul (a b : Mat2) (n : Nat) (i j : Word n) :
    entry (mul2 a b) n i j = sumW n (fun k => entry a n i k * entry b n k j) := by
  induction n with
  | zero => simp [entry,sumW]
  | succ n ih =>
    rcases i with ⟨i,iw⟩; rcases j with ⟨j,jw⟩
    simp only [entry, mul2, sumW, ih]
    have hfalse : (fun k : Word n => a i false * entry a n iw k * (b false j * entry b n k jw)) =
        sc (a i false * b false j) (fun k => entry a n iw k * entry b n k jw) := by
      funext k; simp only [sc]; grind
    have htrue : (fun k : Word n => a i true * entry a n iw k * (b true j * entry b n k jw)) =
        sc (a i true * b true j) (fun k => entry a n iw k * entry b n k jw) := by
      funext k; simp only [sc]; grind
    rw [hfalse, htrue, sum_scale, sum_scale]
    grind

theorem act_add (a : Mat2) (n : Nat) (x y : Vec n) :
    act a n (add x y) = add (act a n x) (act a n y) := by
  funext i
  simp only [act, add]
  rw [show (fun j : Word n => entry a n i j * (x j + y j)) =
    add (fun j => entry a n i j * x j) (fun j => entry a n i j * y j) from by
      funext j; simp only [add]; grind, sum_add]

theorem act_scale (a : Mat2) (n : Nat) (c : Rat) (x : Vec n) :
    act a n (sc c x) = sc c (act a n x) := by
  funext i
  simp only [act, sc]
  rw [show (fun j : Word n => entry a n i j * (c * x j)) =
    sc c (fun j => entry a n i j * x j) from by
      funext j; simp only [sc]; grind, sum_scale]

theorem act_mul (a b : Mat2) (n : Nat) (x : Vec n) :
    act (mul2 a b) n x = act a n (act b n x) := by
  funext i
  simp only [act, entry_mul]
  have hl : (fun j : Word n => sumW n (fun k => entry a n i k * entry b n k j) * x j) =
      (fun j => sumW n (fun k => entry a n i k * entry b n k j * x j)) := by
    funext j
    have h : (fun k : Word n => entry a n i k * entry b n k j * x j) =
        sc (x j) (fun k => entry a n i k * entry b n k j) := by
      funext k; simp only [sc]; grind
    rw [h,sum_scale]; grind
  have hr : (fun j : Word n => entry a n i j * sumW n (fun j_1 => entry b n j j_1 * x j_1)) =
      (fun j => sumW n (fun j_1 => entry a n i j * entry b n j j_1 * x j_1)) := by
    funext j
    have h : (fun j_1 : Word n => entry a n i j * entry b n j j_1 * x j_1) =
        sc (entry a n i j) (fun j_1 => entry b n j j_1 * x j_1) := by
      funext k; simp only [sc]; grind
    rw [h,sum_scale]
  rw [hl,hr]
  exact sum_swap n n _

theorem act_id (n : Nat) (x : Vec n) : act id2 n x = x := by
  induction n with
  | zero => funext i; cases i; simp [act, sumW, entry, Rat.one_mul]
  | succ n ih =>
    funext i
    rcases i with ⟨i,iw⟩
    cases i <;> simp only [act,sumW,entry,id2,Bool.false_eq_true,Bool.true_eq_false,ite_true,ite_false,Rat.one_mul,Rat.zero_mul]
    · have h0 : sumW n (fun _ => (0 : Rat)) = 0 := by
        have hs := sum_scale n 0 (fun _ => (1 : Rat))
        have hsc : sc 0 (fun _ : Word n => (1 : Rat)) = (fun _ => 0) := by
          funext i; simp [sc]
        rw [hsc,Rat.zero_mul] at hs
        exact hs
      rw [h0,Rat.add_zero]
      exact congrFun (ih (fun j => x (false,j))) iw
    · have h0 : sumW n (fun _ => (0 : Rat)) = 0 := by
        have hs := sum_scale n 0 (fun _ => (1 : Rat))
        have hsc : sc 0 (fun _ : Word n => (1 : Rat)) = (fun _ => 0) := by
          funext i; simp [sc]
        rw [hsc,Rat.zero_mul] at hs
        exact hs
      rw [h0,Rat.zero_add]
      exact congrFun (ih (fun j => x (true,j))) iw

theorem act_adjoint (a : Mat2) (n : Nat) (x y : Vec n) :
    dot (act a n x) y = dot x (act (tr2 a) n y) := by
  simp only [dot,act,entry_tr]
  have hl : (fun i : Word n => sumW n (fun j => entry a n i j * x j) * y i) =
      (fun i => sumW n (fun j => entry a n i j * x j * y i)) := by
    funext i
    have h : (fun j : Word n => entry a n i j * x j * y i) =
        sc (y i) (fun j => entry a n i j * x j) := by
      funext j; simp only [sc]; grind
    rw [h,sum_scale]; grind
  have hr : (fun j : Word n => x j * sumW n (fun i => entry a n i j * y i)) =
      (fun j => sumW n (fun i => entry a n i j * x j * y i)) := by
    funext j
    have h : (fun i : Word n => entry a n i j * x j * y i) =
        sc (x j) (fun i => entry a n i j * y i) := by
      funext i; simp only [sc]; grind
    rw [h,sum_scale]
  rw [hl,hr]
  exact sum_swap n n _

-- A factor of -1 on every coordinate cancels on an even number of factors.
theorem entry_neg_even (a : Mat2) (r : Nat) (i j : Word (2*r)) :
    entry (neg2 a) (2*r) i j = entry a (2*r) i j := by
  induction r with
  | zero => rfl
  | succ r ih =>
    have h : 2*(r+1) = (2*r)+1+1 := by omega
    -- Keep the dependent word types aligned by changing the index definitionally.
    change Word ((2*r)+1+1) at i j
    rcases i with ⟨i1,i2,iw⟩; rcases j with ⟨j1,j2,jw⟩
    change (-a i1 j1) * ((-a i2 j2) * entry (neg2 a) (2*r) iw jw) =
        a i1 j1 * (a i2 j2 * entry a (2*r) iw jw)
    rw [ih]; grind

theorem act_neg_even (a : Mat2) (r : Nat) (x : Vec (2*r)) :
    act (neg2 a) (2*r) x = act a (2*r) x := by
  funext i; simp only [act,entry_neg_even]

-- The literal incidence entries, not a surrogate model.
def u : Mat2 := fun i j => if i && !j then 0 else 1
def l : Mat2 := tr2 u
def k : Mat2 := fun i j => if i = j then 0 else if i then 1 else -1
def a : Mat2 := mul2 u k

def subsetW : (n : Nat) → Word n → Word n → Bool
  | 0, _, _ => true
  | n+1, (i,iw), (j,jw) => !(i && !j) && subsetW n iw jw

theorem entry_u_literal (n : Nat) (i j : Word n) :
    entry u n i j = if subsetW n i j then 1 else 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rcases i with ⟨i,iw⟩; rcases j with ⟨j,jw⟩
    cases i <;> cases j <;> cases h : subsetW n iw jw <;>
      simp [entry,u,subsetW,ih,h,Rat.zero_mul,Rat.one_mul]

theorem entry_l_literal (n : Nat) (i j : Word n) :
    entry l n i j = if subsetW n j i then 1 else 0 := by
  rw [l,entry_tr,entry_u_literal]

theorem k_square : mul2 k k = neg2 id2 := by
  funext i j; cases i <;> cases j <;> simp [mul2,a,u,l,k,neg2,id2,tr2] <;> grind

theorem a_cube : mul2 a (mul2 a a) = neg2 id2 := by
  funext i j; cases i <;> cases j <;> simp [mul2,a,u,l,k,neg2,id2,tr2] <;> grind

theorem ak : mul2 a k = neg2 u := by
  funext i j; cases i <;> cases j <;> simp [mul2,a,u,l,k,neg2,id2,tr2] <;> grind

theorem aak : mul2 a (mul2 a k) = neg2 l := by
  funext i j; cases i <;> cases j <;> simp [mul2,a,u,l,k,neg2,id2,tr2] <;> grind

theorem k_tr : tr2 k = neg2 k := by
  funext i j; cases i <;> cases j <;> simp [mul2,a,u,l,k,neg2,id2,tr2] <;> grind

def M (n : Nat) (v : Vec n) : Vec n := add (act u n v) (act l n v)
def K (n : Nat) (v : Vec n) : Vec n := act k n v
def R (n : Nat) (v : Vec n) : Vec n := act a n v

theorem K2 (r : Nat) (v : Vec (2*r)) : K (2*r) (K (2*r) v) = v := by
  simp only [K, ← act_mul, k_square, act_neg_even, act_id]

theorem R3 (r : Nat) (v : Vec (2*r)) : R (2*r) (R (2*r) (R (2*r) v)) = v := by
  simp only [R, ← act_mul, a_cube, act_neg_even, act_id]

theorem RK (r : Nat) (v : Vec (2*r)) : R (2*r) (K (2*r) v) = act u (2*r) v := by
  simp only [R,K,← act_mul,ak,act_neg_even]

theorem RRK (r : Nat) (v : Vec (2*r)) : R (2*r) (R (2*r) (K (2*r) v)) = act l (2*r) v := by
  simp only [R,K,← act_mul,aak,act_neg_even]

theorem MK (r : Nat) (v : Vec (2*r)) : M (2*r) (K (2*r) v) =
    add (R (2*r) v) (R (2*r) (R (2*r) v)) := by
  rw [M, ← RK r (K (2*r) v), ← RRK r (K (2*r) v), K2]

theorem dot_add_left (n : Nat) (x y z : Vec n) :
    dot (add x y) z = dot x z + dot y z := by
  simp only [dot,add]
  rw [show (fun i : Word n => (x i + y i) * z i) = add (fun i => x i * z i) (fun i => y i * z i) from by
    funext i; simp only [add]; grind, sum_add]

theorem dot_scale_left (n : Nat) (c : Rat) (x y : Vec n) :
    dot (sc c x) y = c * dot x y := by
  simp only [dot,sc]
  rw [show (fun i : Word n => c * x i * y i) = sc c (fun i => x i * y i) from by
    funext i; simp only [sc]; grind, sum_scale]

theorem dot_symm (n : Nat) (x y : Vec n) : dot x y = dot y x := by
  simp only [dot]
  congr 1; funext i; exact Rat.mul_comm _ _

theorem dot_add_right (n : Nat) (x y z : Vec n) : dot x (add y z) = dot x y + dot x z := by
  rw [dot_symm n x (add y z),dot_add_left,dot_symm n y x,dot_symm n z x]

theorem M_selfadjoint (n : Nat) (x y : Vec n) : dot (M n x) y = dot x (M n y) := by
  rw [M,M,dot_add_left,dot_add_right,act_adjoint,act_adjoint]
  have h : tr2 l = u := rfl
  rw [h]
  change dot x (act l n y) + dot x (act u n y) = _
  grind

theorem K_selfadjoint (r : Nat) (x y : Vec (2*r)) : dot (K (2*r) x) y = dot x (K (2*r) y) := by
  simp only [K,act_adjoint,k_tr,act_neg_even]

theorem K_isometry (r : Nat) (v : Vec (2*r)) : dot (K (2*r) v) (K (2*r) v) = dot v v := by
  rw [K_selfadjoint,K2]

theorem MKM (r : Nat) (v : Vec (2*r)) :
    M (2*r) (K (2*r) (M (2*r) v)) = add (M (2*r) v) (sc 2 (K (2*r) v)) := by
  -- First expand M K M K from R + R^2, then evaluate on K v.
  have h (w : Vec (2*r)) : M (2*r) (K (2*r) (M (2*r) (K (2*r) w))) =
      add (M (2*r) (K (2*r) w)) (sc 2 w) := by
    rw [MK, MK]
    simp only [R,act_add]
    change add (add (R (2*r) (R (2*r) w)) (R (2*r) (R (2*r) (R (2*r) w))))
      (add (R (2*r) (R (2*r) (R (2*r) w))) (R (2*r) (R (2*r) (R (2*r) (R (2*r) w))))) = _
    rw [R3]
    change add (add (R (2*r) (R (2*r) w)) w) (add w (R (2*r) w)) = add (add (R (2*r) w) (R (2*r) (R (2*r) w))) (sc 2 w)
    funext i; simp only [add,sc]; grind
  simpa only [K2] using h (K (2*r) v)

theorem eig_two_common_fixed (r : Nat) (v : Vec (2*r)) :
    M (2*r) v = sc 2 v ↔ act u (2*r) v = v ∧ act l (2*r) v = v := by
  constructor
  · intro hm
    have heq : dot (M (2*r) v) (K (2*r) (M (2*r) v)) =
        dot (M (2*r) v) v + 2 * dot (K (2*r) v) v := by
      rw [M_selfadjoint,MKM,dot_add_right]
      rw [dot_symm (2*r) v (M (2*r) v),dot_symm (2*r) v (sc 2 (K (2*r) v)),dot_scale_left]
    have hscalar : dot v (K (2*r) v) = dot v v := by
      rw [hm, K, act_scale, ← show K (2*r) v = act k (2*r) v from rfl,
        dot_scale_left,dot_symm (2*r) v (sc 2 (K (2*r) v)),dot_scale_left,
        dot_scale_left,dot_symm (2*r) (K (2*r) v) v] at heq
      grind
    have hz : dot (sub (K (2*r) v) v) (sub (K (2*r) v) v) = 0 := by
      have hd : sub (K (2*r) v) v = add (K (2*r) v) (sc (-1) v) := by
        funext i; simp only [sub,add,sc]; grind
      rw [hd,dot_add_left,dot_add_right,dot_scale_left,dot_add_right,
        dot_symm (2*r) (K (2*r) v) (sc (-1) v),dot_scale_left,K_isometry,
        dot_symm (2*r) v (sc (-1) v),dot_scale_left,hscalar]
      grind
    have hk : K (2*r) v = v := by
      have h := dot_self_zero (2*r) _ hz
      funext i
      have hi := congrFun h i
      simp only [sub,zero] at hi
      grind
    have hr_sum : add (R (2*r) v) (R (2*r) (R (2*r) v)) = sc 2 v := by
      rw [← MK r v,hk,hm]
    have hr_sum2 : add (R (2*r) (R (2*r) v)) v = sc 2 (R (2*r) v) := by
      have h := congrArg (R (2*r)) hr_sum
      change act a (2*r) (add (R (2*r) v) (R (2*r) (R (2*r) v))) = act a (2*r) (sc 2 v) at h
      rw [act_add,act_scale] at h
      change add (R (2*r) (R (2*r) v)) (R (2*r) (R (2*r) (R (2*r) v))) = sc 2 (R (2*r) v) at h
      rw [R3] at h
      exact h
    have hr : R (2*r) v = v := by
      funext i
      have h1 := congrFun hr_sum i
      have h2 := congrFun hr_sum2 i
      simp only [add,sc] at h1 h2
      grind
    have hu : act u (2*r) v = v := by rw [← RK r v,hk,hr]
    have hl : act l (2*r) v = v := by rw [← RRK r v,hk,hr,hr]
    exact ⟨hu,hl⟩
  · rintro ⟨hu,hl⟩
    rw [M,hu,hl]
    funext i; simp only [add,sc]; grind

#print axioms entry_u_literal
#print axioms entry_l_literal
#print axioms MKM
#print axioms eig_two_common_fixed

end BooleanEven56
