import Std
set_option warningAsError true
namespace FKM31

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => choose n k + choose n (k+1)

@[simp] theorem choose_zero_right (n : Nat) : choose n 0 = 1 := by cases n <;> rfl
@[simp] theorem choose_zero_succ (k : Nat) : choose 0 (k+1) = 0 := rfl
@[simp] theorem choose_pascal (n k : Nat) : choose (n+1) (k+1) = choose n k + choose n (k+1) := rfl

theorem choose_past {n k : Nat} (h : n < k) : choose n k = 0 := by
  induction n generalizing k with
  | zero => cases k with | zero => omega | succ k => rfl
  | succ n ih => cases k with
    | zero => omega
    | succ k => simp [choose_pascal, ih (by omega : n < k), ih (by omega : n < k+1)]

private theorem weighted_step (n k x y u v : Nat)
    (h0 : (k+1)*x=(n+1)*u) (h1 : (k+2)*y=(n+1)*v) (hp : x=u+v) :
    (k+2)*(x+y)=(n+2)*x := by grind

theorem choose_weight (n k : Nat) : (k+1)*choose (n+1) (k+1) = (n+1)*choose n k := by
  induction n generalizing k with
  | zero => cases k with
    | zero => decide
    | succ k => simp [choose]
  | succ n ih => cases k with
    | zero =>
      rw [choose_pascal (n+1) 0]
      simp only [choose_zero_right, Nat.one_mul, Nat.zero_add, Nat.mul_one]
      have h := ih 0
      simp only [choose_zero_right, Nat.zero_add, Nat.one_mul, Nat.mul_one] at h
      omega
    | succ k =>
      rw [choose_pascal (n+1) (k+1)]
      exact weighted_step n k _ _ _ _ (ih k) (ih (k+1)) (choose_pascal n k)

theorem choose_adjacent (n k : Nat) :
    (k+1)*choose n (k+1) + k*choose n k = n*choose n k := by
  cases n with
  | zero => cases k <;> simp [choose]
  | succ n => cases k with
    | zero =>
      simpa using choose_weight n 0
    | succ k =>
      have h0 := choose_weight n k
      have h1 := choose_weight n (k+1)
      calc
        (k+1+1)*choose (n+1) (k+1+1) + (k+1)*choose (n+1) (k+1) =
          (n+1)*choose n (k+1) + (n+1)*choose n k := by rw [h0,h1]
        _ = (n+1)*(choose n k+choose n (k+1)) := by grind
        _ = (n+1)*choose (n+1) (k+1) := by rw [choose_pascal]

theorem choose_drop (n k : Nat) :
    (n+1)*choose n k + k*choose (n+1) k = (n+1)*choose (n+1) k := by
  cases k with
  | zero => simp
  | succ k =>
    rw [choose_weight n k]
    rw [choose_pascal n k]
    grind


-- A finite sum of degree-n products of factors t+i, 0 <= i <= A.
inductive M (A : Nat) : Nat → (Int → Int → Int) → Prop where
  | zero (n : Nat) : M A n (fun _ _ => 0)
  | one : M A 0 (fun _ _ => 1)
  | add {n : Nat} {f g : Int → Int → Int} : M A n f → M A n g → M A n (fun t z => f t z + g t z)
  | shift {n : Nat} {f : Int → Int → Int} (i : Nat) : i ≤ A → M A n f → M A (n+1) (fun t z => f t z * (t + (i : Int)*z))

theorem M.congr {A n : Nat} {f g : Int → Int → Int} (h : M A n f) (eq : ∀ t z, f t z = g t z) : M A n g := by
  have e : f = g := funext (fun t => funext (eq t))
  rwa [← e]

theorem M.mul {A n m : Nat} {f g : Int → Int → Int} (hf : M A n f) (hg : M A m g) : M A (n+m) (fun t z => f t z*g t z) := by
  induction hg with
  | zero m => exact (M.zero (n+m)).congr (by intro t z; simp)
  | one => exact hf.congr (by intro t z; simp)
  | @add m u v hu hv ihu ihv => exact (M.add ihu ihv).congr (by intro t z; simp [Int.mul_add])
  | @shift m u i hi hu ihu =>
    exact (M.shift i hi ihu).congr (by intro t z; simp [Int.mul_assoc])

theorem M.scale {A n : Nat} {f : Int → Int → Int} (hf : M A n f) (c : Nat) : M A n (fun t z => (c : Int)*f t z) := by
  induction c with
  | zero => exact (M.zero n).congr (by intro t z; simp)
  | succ c ih => exact (M.add ih hf).congr (by intro t z; simp [Int.add_mul])

theorem M.factor (A i : Nat) (h : i ≤ A) : M A 1 (fun t z => t + (i : Int)*z) := by
  exact (M.shift i h M.one).congr (by intro t z; simp)

theorem M.linear (A d e : Nat) (h : e ≤ A*d) : M A 1 (fun t z => (d : Int)*t + (e : Int)*z) := by
  induction d generalizing e with
  | zero => have he : e = 0 := by omega
            subst e
            exact (M.zero 1).congr (by intro t z; simp)
  | succ d ih =>
      let i := min A e
      have hi : i ≤ A := Nat.min_le_left _ _
      have hie : i ≤ e := Nat.min_le_right _ _
      have hremain : e-i ≤ A*d := by
        by_cases he : e ≤ A
        · simp [i, Nat.min_eq_right he]
        · have hh : i = A := Nat.min_eq_left (by omega)
          rw [hh]
          rw [Nat.mul_succ] at h
          omega
      have hc := M.add (ih (e-i) hremain) (M.factor A i hi)
      apply hc.congr
      intro t z
      rw [Int.ofNat_sub hie, Int.natCast_succ]
      grind

def prodShift (v : Nat → Nat) (k : Nat) (t z : Int) : Int :=
  match k with
  | 0 => 1
  | k+1 => prodShift v k t z * (t + (v k : Int)*z)

theorem M.prodShift (A : Nat) (v : Nat → Nat) (k : Nat) (h : ∀ j < k, v j ≤ A) : M A k (prodShift v k) := by
  induction k with
  | zero => exact M.one
  | succ k ih =>
      exact M.shift (v k) (h k (by omega)) (ih (by intro j hj; exact h j (by omega)))

-- Telescoping generalization of the determinant subtraction. At step j,
-- the multiplicity C(j+1) is large enough that the signed affine difference
-- is a sum of allowed factors. The same holds for the initial negative shift.
theorem telescope (A s b : Nat) (C lo hi : Nat → Nat)
    (hbase : b ≤ C 0 ∧ b ≤ A*(C 0-b))
    (hstep : ∀ j < s, C j ≤ C (j+1) ∧ ∃ e : Nat,
       C (j+1)*lo j = C j*hi j + e ∧ e ≤ A*(C (j+1)-C j))
    (hlo : ∀ j < s, lo j ≤ A) (hhi : ∀ j < s, hi j ≤ A) :
    M A (s+1) (fun t z => (C s : Int)*t*prodShift lo s t z - (b : Int)*(t-z)*prodShift hi s t z) := by
  induction s with
  | zero =>
    have h := M.linear A (C 0-b) b hbase.2
    apply h.congr
    intro t z
    simp only [prodShift, Int.mul_one, Int.ofNat_sub hbase.1]
    grind
  | succ s ih =>
    have prev := ih (fun j hj => hstep j (by omega)) (fun j hj => hlo j (by omega)) (fun j hj => hhi j (by omega))
    obtain ⟨hle, e, he, heA⟩ := hstep s (by omega)
    have lin := M.linear A (C (s+1)-C s) e heA
    have lp := M.prodShift A lo s (fun j hj => hlo j (by omega))
    have linEq : M A 1 (fun t z => (C (s+1) : Int)*(t + (lo s : Int)*z) - (C s : Int)*(t + (hi s : Int)*z)) := by
      apply lin.congr
      intro t z
      rw [Int.ofNat_sub hle]
      have he' : (C (s+1) : Int)*(lo s : Int) = (C s : Int)*(hi s : Int) + e := by exact_mod_cast he
      grind
    have prev' := M.shift (hi s) (hhi s (by omega)) prev
    have add' := M.shift 0 (Nat.zero_le A) (M.mul lp linEq)
    apply (M.add prev' add').congr
    intro t z
    simp only [prodShift, Int.natCast_zero, Int.zero_mul, Int.add_zero]
    grind

private theorem initial_bound (n a A b c : Nat) (hn : 0<n)
    (rel : n*c=2*(a+1)*b) (h : n*(A+1) ≤ 2*A*(a+1)) :
    b ≤ c ∧ b ≤ A*(c-b) := by
  have h1 : n*((A+1)*b) ≤ n*(A*c) := by
    calc
      n*((A+1)*b) = (n*(A+1))*b := by grind
      _ ≤ (2*A*(a+1))*b := Nat.mul_le_mul_right b h
      _ = n*(A*c) := by grind
  have h2 := Nat.le_of_mul_le_mul_left h1 hn
  have h3 : A*b+b ≤ A*c := by simpa [Nat.add_mul] using h2
  have hb : b ≤ c := by
    by_cases hbc : b ≤ c
    · exact hbc
    · have h4 := Nat.mul_le_mul_left A (by omega : c≤b)
      omega
  refine ⟨hb, ?_⟩
  rw [Nat.mul_sub_left_distrib]
  omega

private theorem step_bound (A l u x y : Nat) (hl : 0<l) (hlu : l≤u)
    (hlA : l≤A) (h : l*y=(u+1)*x) :
    x≤y ∧ y*l=x*u+x ∧ x≤A*(y-x) := by
  have h1 : l*x≤l*y := by rw [h]; exact Nat.mul_le_mul_right x (by omega)
  have hxy := Nat.le_of_mul_le_mul_left h1 hl
  have h2 : y*l=x*u+x := by grind
  have h3 : (l+1)*x ≤ (u+1)*x := Nat.mul_le_mul_right x (by omega)
  rw [← h, Nat.add_mul, Nat.one_mul] at h3
  refine ⟨hxy,h2,?_⟩
  calc
    x ≤ l*(y-x) := by rw [Nat.mul_sub_left_distrib]; omega
    _ ≤ A*(y-x) := Nat.mul_le_mul_right _ hlA

-- R = overlap-1, s = smaller row length - overlap. The width is a.
-- Thus N=a+R+1, the two lengths are R+1+s and a-s.
def count (a R j : Nat) : Nat := 2*choose (a+R) (R+j)

def smaller (R s : Nat) : Nat := R+1+s

def larger (a s : Nat) : Nat := a-s

def lower (R j : Nat) : Nat := R+1+j

def upper (a j : Nat) : Nat := a-1-j

private theorem count_base (a R : Nat) :
    (a+R+1)*count a R 0 = 2*(a+1)*choose (a+R+1) R := by
  have h := choose_drop (a+R) R
  unfold count
  rw [Nat.add_zero]
  -- Avoid unfolding choose via broad rewriting.
  have rel : (a+R+1)*choose (a+R) R = (a+1)*choose (a+R+1) R := by
    have e : (a+R+1)*choose (a+R+1) R = (a+1)*choose (a+R+1) R + R*choose (a+R+1) R := by grind
    omega
  grind

private theorem count_step (a R j : Nat) (ha : j+1≤a) :
    lower R j * count a R (j+1) = (upper a j +1)*count a R j := by
  have h := choose_adjacent (a+R) (R+j)
  have h' : (R+j+1)*choose (a+R) (R+j+1) = (a-j)*choose (a+R) (R+j) := by
    have e : (a+R)*choose (a+R) (R+j) = (a-j)*choose (a+R) (R+j) + (R+j)*choose (a+R) (R+j) := by
      have he : a+R=(a-j)+(R+j) := by omega
      rw [← Nat.add_mul, ← he]
    omega
  have he : upper a j +1 = a-j := by unfold upper; omega
  unfold lower count
  rw [he]
  have hh : R+1+j = R+j+1 := by omega
  rw [hh]
  have hk : R+(j+1)=R+j+1 := by omega
  rw [hk]
  grind

private theorem count_final (a R s : Nat) (hs : R+1+2*s≤a) :
    count a R s ≤ choose (a+R+1) (smaller R s) := by
  have h := choose_weight (a+R) (R+s)
  have hm : smaller R s = R+s+1 := by unfold smaller; omega
  have h' : (a+R+1)*count a R s = (2*smaller R s)*choose (a+R+1) (smaller R s) := by
    unfold count
    rw [hm]
    grind
  apply Nat.le_of_mul_le_mul_left (c := a+R+1) _ (by omega)
  rw [h']
  exact Nat.mul_le_mul_right _ (by unfold smaller; omega)

-- This is the complete residual polynomial after removing the common factors.
theorem residual (a R s A : Nat) (hs : R+1+2*s≤a) (hA : a≤A+1)
    (hb : (a+R+1)*(A+1)≤2*A*(a+1)) :
    M A (s+1) (fun t z => (choose (a+R+1) (smaller R s) : Int)*t*prodShift (lower R) s t z -
      (choose (a+R+1) R : Int)*(t-z)*prodShift (upper a) s t z) := by
  have hbase := initial_bound (a+R+1) a A (choose (a+R+1) R) (count a R 0) (by omega) (count_base a R) hb
  have hstep : ∀ j<s, count a R j ≤ count a R (j+1) ∧ ∃ e : Nat,
      count a R (j+1)*lower R j = count a R j*upper a j + e ∧ e ≤ A*(count a R (j+1)-count a R j) := by
    intro j hj
    have hh := step_bound A (lower R j) (upper a j) (count a R j) (count a R (j+1))
      (by unfold lower; omega) (by unfold lower upper; omega) (by unfold lower; omega) (count_step a R j (by omega))
    exact ⟨hh.1, count a R j, hh.2.1, hh.2.2⟩
  have hlo : ∀ j<s, lower R j≤A := by intro j hj; unfold lower; omega
  have hhi : ∀ j<s, upper a j≤A := by intro j hj; unfold upper; omega
  have ht := telescope A s (choose (a+R+1) R) (count a R) (lower R) (upper a) hbase hstep hlo hhi
  have hm := M.shift 0 (Nat.zero_le A) (M.prodShift A (lower R) s hlo)
  have hf := count_final a R s hs
  have hm' := hm.scale (choose (a+R+1) (smaller R s)-count a R s)
  apply (M.add ht hm').congr
  intro t z
  rw [Int.ofNat_sub hf]
  simp only [Int.natCast_zero, Int.zero_mul, Int.add_zero]
  grind


def rising (k : Nat) (t z : Int) : Int := prodShift id k t z

def risingPlus (k : Nat) (t z : Int) : Int := prodShift (fun j => j+1) k t z

theorem rising_succ (k : Nat) (t z : Int) : rising (k+1) t z = rising k t z*(t+(k : Int)*z) := rfl

theorem rising_split (r s : Nat) (t z : Int) :
    rising (r+s) t z = rising r t z*prodShift (fun j => r+j) s t z := by
  induction s with
  | zero => simp [prodShift]
  | succ s ih =>
    rw [← Nat.add_assoc, rising_succ, ih]
    simp only [prodShift]
    grind

theorem rising_one_split (R : Nat) (t z : Int) : rising (R+1) t z = t*risingPlus R t z := by
  have h := rising_split 1 R t z
  have he : 1+R = R+1 := by omega
  rw [he] at h
  have hv : (fun j : Nat => 1+j) = (fun j : Nat => j+1) := by funext j; omega
  rw [hv] at h
  simpa [rising, risingPlus, prodShift] using h

theorem rising_reverse_split (a s : Nat) (hs : s≤a) (t z : Int) :
    rising a t z = rising (a-s) t z*prodShift (upper a) s t z := by
  induction s with
  | zero => simp [prodShift]
  | succ s ih =>
    have he : a-s=(a-(s+1))+1 := by omega
    have he' : upper a s = a-(s+1) := by unfold upper; omega
    rw [ih (by omega), he, rising_succ]
    simp only [prodShift, he']
    grind

-- The exact numerator of the two-row Kreweras determinant. The parameters
-- are outer width a, overlap R+1, and smaller length R+1+s (after sorting).
-- N = a+R+1 = smaller+larger. The two multinomial coefficients are choose N
-- smaller and choose N R respectively.
def twoRowNumerator (a R s : Nat) (t z : Int) : Int :=
    (choose (a+R+1) (smaller R s) : Int)*rising (smaller R s) t z*rising (larger a s) t z -
    (choose (a+R+1) R : Int)*(t-z)*rising a t z*risingPlus R t z

theorem two_row (a R s A : Nat) (hs : R+1+2*s≤a) (hA : a≤A+1)
    (hb : (a+R+1)*(A+1)≤2*A*(a+1)) :
    M A (a+R+1) (twoRowNumerator a R s) := by
  have h1 : M A (larger a s) (rising (larger a s)) := by
    apply M.prodShift
    intro j hj
    unfold larger at hj
    exact (by omega : j≤A)
  have h2 : M A R (risingPlus R) := by
    apply M.prodShift
    intro j hj
    omega
  have h3 := M.mul (M.mul h1 h2) (residual a R s A hs hA hb)
  have hn : larger a s+R+(s+1)=a+R+1 := by unfold larger; omega
  rw [hn] at h3
  apply h3.congr
  intro t z
  unfold twoRowNumerator
  have hsm : smaller R s = R+1+s := rfl
  rw [hsm, rising_split, rising_one_split, rising_reverse_split a s (by omega)]
  unfold larger lower
  grind

-- The original printed width bound is valid for every two-row shape.
theorem two_row_width (a R s : Nat) (hs : R+1+2*s≤a) :
    M a (a+R+1) (twoRowNumerator a R s) := by
  apply two_row a R s a hs (by omega)
  have h : a+R+1≤2*a := by omega
  have hh := Nat.mul_le_mul_right (a+1) h
  exact hh

-- If the diagram is not a full rectangle with two equal rows, then width-1
-- already suffices. R+1=a forces s=0 and is exactly the full rectangle.
theorem two_row_width_minus_one (a R s : Nat) (hs : R+1+2*s≤a) (hr : R+1<a) :
    M (a-1) (a+R+1) (twoRowNumerator a R s) := by
  have ha : 2≤a := by omega
  apply two_row a R s (a-1) hs (by omega)
  have hn : a+R+1≤2*a-1 := by omega
  have h1 := Nat.mul_le_mul_right a hn
  have h2 : a-1+1=a := by omega
  rw [h2]
  apply Nat.le_trans h1
  have h3 : (2*a-1)*a ≤ 2*(a-1)*(a+1) := by
    have ha' : a=2+(a-2) := by omega
    have hsub : a-1=1+(a-2) := by omega
    have hsub2 : 2*a-1=3+2*(a-2) := by omega
    rw [hsub,hsub2]
    -- Cancel the equal quadratic terms explicitly.
    let x := a-2
    have h : a=2+x := ha'
    rw [h]
    have hxx : 2+x-2=x := by omega
    rw [hxx]
    grind
  exact h3


-- Explicit multiset semantics: M is not just coefficientwise nonnegativity.
def evalWord (w : List Nat) (t z : Int) : Int :=
  match w with
  | [] => 1
  | i::w => evalWord w t z * (t + (i : Int)*z)

def evalWords (ws : List (List Nat)) (t z : Int) : Int :=
  match ws with
  | [] => 0
  | w::ws => evalWord w t z + evalWords ws t z

theorem evalWords_append (u v : List (List Nat)) (t z : Int) :
    evalWords (u++v) t z = evalWords u t z + evalWords v t z := by
  induction u with
  | nil => simp [evalWords]
  | cons w u ih => simp [evalWords, ih, Int.add_assoc]

theorem evalWords_prefix (ws : List (List Nat)) (i : Nat) (t z : Int) :
    evalWords (ws.map (fun w => i::w)) t z = evalWords ws t z * (t+(i : Int)*z) := by
  induction ws with
  | nil => simp [evalWords]
  | cons w ws ih => simp [evalWords, evalWord, ih, Int.add_mul]

theorem M.witness {A n : Nat} {f : Int → Int → Int} (h : M A n f) :
    ∃ ws : List (List Nat), (∀ w ∈ ws, w.length=n ∧ ∀ i∈w, i≤A) ∧
      ∀ t z, f t z = evalWords ws t z := by
  induction h with
  | zero n => exact ⟨[], by simp, by intro t z; rfl⟩
  | one => exact ⟨[[]], by simp, by intro t z; rfl⟩
  | @add n f g hf hg ihf ihg =>
    obtain ⟨u, hu, eu⟩ := ihf
    obtain ⟨v, hv, ev⟩ := ihg
    refine ⟨u++v, ?_, ?_⟩
    · intro w hw
      rcases List.mem_append.mp hw with hh | hh
      · exact hu w hh
      · exact hv w hh
    · intro t z
      change f t z + g t z = _
      rw [evalWords_append, eu, ev]
  | @shift n f i hi hf ih =>
    obtain ⟨u, hu, eu⟩ := ih
    refine ⟨u.map (fun w => i::w), ?_, ?_⟩
    · intro w hw
      obtain ⟨w', hw', he⟩ := List.mem_map.mp hw
      rw [← he]
      obtain ⟨hn, hb⟩ := hu w' hw'
      refine ⟨by simp [hn], ?_⟩
      intro j hj
      rcases List.mem_cons.mp hj with hh | hh
      · simpa [hh] using hi
      · exact hb j hh
    · intro t z
      change f t z * (t+(i : Int)*z) = _
      rw [evalWords_prefix, eu]

theorem M.word (A : Nat) (w : List Nat) (h : ∀ i∈w, i≤A) : M A w.length (evalWord w) := by
  induction w with
  | nil => exact M.one
  | cons i w ih =>
    exact M.shift i (h i (by simp)) (ih (by intro j hj; exact h j (by simp [hj])))

theorem M.ofWords (A n : Nat) (ws : List (List Nat))
    (h : ∀ w∈ws, w.length=n ∧ ∀ i∈w, i≤A) : M A n (evalWords ws) := by
  induction ws with
  | nil => exact M.zero n
  | cons w ws ih =>
    obtain ⟨hn, hw⟩ := h w (by simp)
    have hh := M.word A w hw
    rw [hn] at hh
    exact M.add hh (ih (by intro u hu; exact h u (by simp [hu])))

theorem M.iffWords {A n : Nat} {f : Int → Int → Int} : M A n f ↔
    ∃ ws : List (List Nat), (∀ w∈ws, w.length=n ∧ ∀ i∈w, i≤A) ∧
      ∀ t z, f t z = evalWords ws t z := by
  constructor
  · exact M.witness
  · rintro ⟨ws, hw, he⟩
    exact (M.ofWords A n ws hw).congr (by intro t z; exact (he t z).symm)

-- Signed evaluation is nonnegative beyond the last shift.
theorem M.sign {A n : Nat} {f : Int → Int → Int} (h : M A n f)
    (t z : Int) (hs : ∀ i : Nat, i≤A → t+(i : Int)*z≤0) :
    0 ≤ (-1 : Int)^n*f t z := by
  induction h with
  | zero n => simp
  | one => simp
  | @add n f g hf hg ihf ihg => rw [Int.mul_add]; omega
  | @shift n f i hi hf ih =>
    have he : (-1 : Int)^(n+1)*(f t z*(t+(i : Int)*z)) = ((-1 : Int)^n*f t z)*(-(t+(i : Int)*z)) := by
      rw [Int.pow_succ]
      grind
    rw [he]
    exact Int.mul_nonneg ih (by have hh:=hs i hi; omega)

theorem sign_nonzero (n : Nat) : (-1 : Int)^n ≠ 0 := by
  induction n with
  | zero => decide
  | succ n ih => rw [Int.pow_succ]; simp [ih]

-- If every possible factor is strictly negative, a zero evaluation can only
-- come from the identically zero member of the integer monoid.
theorem M.zero_at_negative {A n : Nat} {f : Int → Int → Int} (h : M A n f)
    (t z : Int) (hs : ∀ i : Nat, i≤A → t+(i : Int)*z<0)
    (hz : f t z=0) : ∀ x y, f x y=0 := by
  induction h with
  | zero n => intros; rfl
  | one => change (1 : Int) = 0 at hz; omega
  | @add n f g hf hg ihf ihg =>
    change f t z + g t z = 0 at hz
    have sf := hf.sign t z (fun i hi => Int.le_of_lt (hs i hi))
    have sg := hg.sign t z (fun i hi => Int.le_of_lt (hs i hi))
    have e : (-1 : Int)^n*f t z+(-1 : Int)^n*g t z=0 := by rw [← Int.mul_add, hz]; simp
    have e1 : (-1 : Int)^n*f t z=0 := by omega
    have e2 : (-1 : Int)^n*g t z=0 := by omega
    have ef : f t z=0 := (Int.mul_eq_zero.mp e1).resolve_left (sign_nonzero n)
    have eg : g t z=0 := (Int.mul_eq_zero.mp e2).resolve_left (sign_nonzero n)
    intro x y
    change f x y + g x y = 0
    rw [ihf ef, ihg eg]
    decide
  | @shift n f i hi hf ih =>
    have ef : f t z=0 := (Int.mul_eq_zero.mp hz).resolve_right (by have hh:=hs i hi; omega)
    intro x y
    change f x y * (x+(i : Int)*y) = 0
    rw [ih ef]
    simp

-- Height-only repair fails already for (5,3)/(2): two rows of length 3,
-- overlap 1, so height=3. Homogeneous scaled evaluation at -19/9 is negative.
theorem height_only_eval : twoRowNumerator 5 0 2 (-19) 9 = -1520 := by decide

theorem height_only_false : ¬ M 2 6 (twoRowNumerator 5 0 2) := by
  intro h
  have hs : ∀ i : Nat, i≤2 → (-19 : Int)+(i : Int)*9≤0 := by
    intro i hi
    have h' : (i : Int)≤2 := by exact_mod_cast hi
    omega
  have hh := h.sign (-19) 9 hs
  rw [height_only_eval] at hh
  have hbad : ¬ (0 ≤ (-1 : Int)^6 * (-1520)) := by decide
  exact hbad hh

-- Exact homogeneous 9! times Kreweras determinant for lambda=(3,3,3), mu=0.
-- P_k is the falling product with k factors beginning at t+2*z.
def rectP (k : Nat) (t z : Int) : Int :=
  match k with
  | 0 => 1
  | k+1 => rectP k t z * (t+(2-(k : Int))*z)

def rect3x3Numerator (t z : Int) : Int :=
  1680*(rectP 3 t z)^3 + 630*(rectP 4 t z)^2*rectP 1 t z +
  756*rectP 5 t z*(rectP 2 t z)^2 - 2520*rectP 4 t z*rectP 2 t z*rectP 3 t z -
  504*rectP 5 t z*rectP 3 t z*rectP 1 t z

theorem rect3x3_factor (t z : Int) : rect3x3Numerator t z =
    42*t*(t+z)^2*(t+2*z)^3*(t+3*z)^2*(t+4*z) := by
  simp [rect3x3Numerator, rectP]
  grind

theorem rect3x3_zero : rect3x3Numerator (-4) 1 = 0 := by decide

theorem rect3x3_nonzero : rect3x3Numerator 1 1 = 362880 := by decide

theorem original_false : ¬ M 3 9 rect3x3Numerator := by
  intro h
  have hs : ∀ i : Nat, i≤3 → (-4 : Int)+(i : Int)*1<0 := by
    intro i hi
    have h' : (i : Int)≤3 := by exact_mod_cast hi
    omega
  have e := h.zero_at_negative (-4) 1 hs rect3x3_zero 1 1
  rw [rect3x3_nonzero] at e
  omega

#print axioms M.linear
#print axioms telescope
#print axioms choose_weight
#print axioms choose_adjacent
#print axioms choose_drop
#print axioms residual
#print axioms two_row
#print axioms two_row_width
#print axioms two_row_width_minus_one
#print axioms M.witness
#print axioms M.iffWords
#print axioms M.sign
#print axioms height_only_eval
#print axioms height_only_false
#print axioms rect3x3_factor
#print axioms rect3x3_zero
#print axioms rect3x3_nonzero
#print axioms original_false
end FKM31
