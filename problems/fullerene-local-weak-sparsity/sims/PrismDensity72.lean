import Std

set_option warningAsError true

namespace PrismDensity72

-- A nested mechanical word: a sparse word B obtained by thinning A.
def A (n k i : Nat) : Nat := i * k / n
def B (n k l i : Nat) : Nat := A n k i * l / k
def abit (n k i : Nat) : Nat := A n k (i+1) - A n k i
def bbit (n k l i : Nat) : Nat := B n k l (i+1) - B n k l i
def err (n k l i : Nat) : Nat := i*l - n*B n k l i

 theorem floor_step (d x t : Nat) (hd : 0 < d) (ht : t <= d) :
    x/d <= (x+t)/d /\ (x+t)/d <= x/d+1 := by
  constructor
  · exact Nat.div_le_div_right (by omega)
  · have hx : x < d*(x/d+1) := Nat.lt_mul_div_succ x hd
    have hb : x+t < (x/d+2)*d := by
      rw [Nat.mul_comm d (x/d+1)] at hx
      simp only [Nat.add_mul] at hx ⊢
      omega
    have h := (Nat.div_lt_iff_lt_mul hd).2 hb
    omega

 theorem nested_step (n k l i : Nat) (hn : 0 < n) (hk : 0 < k)
    (hkn : k <= n) (hlk : l <= k) :
    A n k i <= A n k (i+1) /\ abit n k i <= 1 /\
    B n k l i <= B n k l (i+1) /\ bbit n k l i <= abit n k i := by
  have ha := floor_step n (i*k) k hn hkn
  have hA : A n k i <= A n k (i+1) /\ A n k (i+1) <= A n k i+1 := by
    simpa [A, Nat.add_mul] using ha
  have hz : A n k (i+1) = A n k i \/ A n k (i+1) = A n k i+1 := by omega
  rcases hz with h | h
  · simp [abit,bbit,B,h]
  · have hb := floor_step k (A n k i*l) l hk hlk
    have hB : B n k l i <= B n k l (i+1) /\ B n k l (i+1) <= B n k l i+1 := by
      simpa [B,h,Nat.add_mul] using hb
    unfold abit bbit
    omega

 theorem A_period (n k i : Nat) (hn : 0 < n) : A n k (i+n) = A n k i+k := by
  unfold A
  rw [Nat.add_mul, Nat.add_mul_div_left _ _ hn]

 theorem B_period (n k l i : Nat) (hn : 0 < n) (hk : 0 < k) :
    B n k l (i+n) = B n k l i+l := by
  unfold B
  rw [A_period n k i hn, Nat.add_mul, Nat.add_mul_div_left _ _ hk]

 theorem err_bounds (n k l i : Nat) (hn : 0 < n) (hk : 0 < k) (hlk : l <= k) :
    n*B n k l i <= i*l /\ i*l < n*(B n k l i+2) := by
  let a := A n k i
  let b := B n k l i
  change n*b <= i*l /\ i*l < n*(b+2)
  have a0 : n*a <= i*k := Nat.mul_div_le (i*k) n
  have a1 : i*k < n*(a+1) := Nat.lt_mul_div_succ (i*k) hn
  have b0 : k*b <= a*l := Nat.mul_div_le (a*l) k
  have b1 : a*l < k*(b+1) := Nat.lt_mul_div_succ (a*l) hk
  constructor
  · apply Nat.le_of_mul_le_mul_left (c := k) _ hk
    calc
      k*(n*b) = n*(k*b) := by ac_rfl
      _ <= n*(a*l) := Nat.mul_le_mul_left n b0
      _ = (n*a)*l := by ac_rfl
      _ <= (i*k)*l := Nat.mul_le_mul_right l a0
      _ = k*(i*l) := by ac_rfl
  · apply Nat.lt_of_mul_lt_mul_left (a := k)
    calc
      k*(i*l) = (i*k)*l := by ac_rfl
      _ <= (n*(a+1))*l := Nat.mul_le_mul_right l (Nat.le_of_lt a1)
      _ = n*((a+1)*l) := by ac_rfl
      _ < n*(k*(b+2)) := by
        apply Nat.mul_lt_mul_of_pos_left _ hn
        simp only [Nat.add_mul, Nat.mul_add] at b1 ⊢
        omega
      _ = k*(n*(b+2)) := by ac_rfl

 theorem err_lt (n k l i : Nat) (hn : 0 < n) (hk : 0 < k) (hlk : l <= k) :
    err n k l i < 2*n := by
  have h := err_bounds n k l i hn hk hlk
  unfold err
  rw [Nat.mul_add] at h
  omega

 theorem err_period (n k l i : Nat) (hn : 0 < n) (hk : 0 < k) :
    err n k l (i+n) = err n k l i := by
  unfold err
  rw [B_period n k l i hn hk, Nat.add_mul, Nat.mul_add]
  omega

 theorem err_step (n k l i : Nat) (hn : 0 < n) (hk : 0 < k)
    (hkn : k <= n) (hlk : l <= k) :
    err n k l i + l = err n k l (i+1) + n*bbit n k l i := by
  have h0 := (err_bounds n k l i hn hk hlk).1
  have h1 := (err_bounds n k l (i+1) hn hk hlk).1
  have hb := (nested_step n k l i hn hk hkn hlk).2.2.1
  have hx : B n k l (i+1) = B n k l i + bbit n k l i := by
    unfold bbit
    omega
  have hmul := congrArg (fun x => n*x) hx
  simp only [Nat.mul_add] at hmul
  unfold err
  simp only [Nat.add_mul, Nat.one_mul] at h1 ⊢
  omega

-- Charges in units 1/(2n). Each horizontal edge gives err to the
-- forward-source endpoint, 2n-err to the next endpoint. The rung and
-- optional diagonal give n to each endpoint. Each rail has the same load.
 theorem load_identity (n l bit prev next : Nat)
    (hp : prev <= 2*n) (h : prev+l = next+n*bit) :
    (2*n-prev)+next+n+n*bit = 3*n+l := by omega

 theorem nested_load (n k l i : Nat) (hn : 0 < n) (hk : 0 < k)
    (hkn : k <= n) (hlk : l <= k) :
    (2*n-err n k l i)+err n k l (i+1)+n+n*bbit n k l i = 3*n+l := by
  exact load_identity n l (bbit n k l i) (err n k l i) (err n k l (i+1))
    (Nat.le_of_lt (err_lt n k l i hn hk hlk)) (err_step n k l i hn hk hkn hlk)

-- Difference of endpoint errors controls the density of every consecutive block.
 theorem block_discrepancy (n k l i j : Nat) (hn : 0 < n) (hk : 0 < k)
    (hlk : l <= k) (hij : i <= j) :
    (j-i)*l < n*(B n k l j-B n k l i)+2*n /\
    n*(B n k l j-B n k l i) < (j-i)*l+2*n := by
  have hb : B n k l i <= B n k l j := by
    unfold B A
    exact Nat.div_le_div_right (Nat.mul_le_mul_right l
      (Nat.div_le_div_right (Nat.mul_le_mul_right k hij)))
  have h0 := err_bounds n k l i hn hk hlk
  have h1 := err_bounds n k l j hn hk hlk
  have hm : j = i+(j-i) := by omega
  have hb' : B n k l j = B n k l i + (B n k l j-B n k l i) := by omega
  have hm' := congrArg (fun x => x*l) hm
  have hb'' := congrArg (fun x => n*x) hb'
  simp only [Nat.add_mul] at hm'
  simp only [Nat.mul_add] at hb''
  rcases h0 with ⟨h0a,h0b⟩
  rcases h1 with ⟨h1a,h1b⟩
  simp only [Nat.mul_add] at h0b h1b
  omega

#print axioms floor_step
#print axioms nested_step
#print axioms A_period
#print axioms B_period
#print axioms err_bounds
#print axioms err_lt
#print axioms err_period
#print axioms err_step
#print axioms load_identity
#print axioms nested_load
#print axioms block_discrepancy

end PrismDensity72
