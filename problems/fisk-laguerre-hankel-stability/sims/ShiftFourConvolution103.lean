import ShiftFourDeletion103
namespace FiskShiftFour103

-- An exact sum over ordered splits i+j=k, including zero endpoints.
def S (f : Nat → Nat → Int) : Nat → Int
  | 0 => f 0 0
  | k+1 => f 0 (k+1) + S (fun i j => f (i+1) j) k

theorem S_congr (k : Nat) (f g : Nat → Nat → Int)
    (h : ∀ i j, i+j=k → f i j=g i j) : S f k=S g k := by
  induction k generalizing f g with
  | zero =>
    simp [S,h 0 0]
  | succ k ih =>
    simp only [S]
    rw [h 0 (k+1) (by omega)]
    rw [ih _ _ (by intro i j hij; exact h (i+1) j (by omega))]

theorem S_add (k : Nat) (f g : Nat → Nat → Int) :
    S (fun i j => f i j+g i j) k=S f k+S g k := by
  induction k generalizing f g with
  | zero => rfl
  | succ k ih =>
    simp only [S]
    rw [ih (fun i j => f (i+1) j) (fun i j => g (i+1) j)]
    grind

theorem S_scale (k : Nat) (f : Nat → Nat → Int) (a : Int) :
    S (fun i j => a*f i j) k=a*S f k := by
  induction k generalizing f with
  | zero => rfl
  | succ k ih =>
    simp only [S]
    rw [ih]
    grind

theorem S_left_zero (k : Nat) (f : Nat → Nat → Int)
    (h : ∀ j, f 0 j=0) :
    S f (k+1)=S (fun i j => f (i+1) j) k := by
  simp [S,h]

theorem S_right_zero (k : Nat) (f : Nat → Nat → Int)
    (h : ∀ i, f i 0=0) :
    S f (k+1)=S (fun i j => f i (j+1)) k := by
  induction k generalizing f with
  | zero => simp [S,h]
  | succ k ih =>
    change f 0 (k+1+1)+S (fun i j => f (i+1) j) (k+1) =
      f 0 (k+1+1)+S (fun i j => f (i+1) (j+1)) k
    rw [ih (fun i j => f (i+1) j) (by intro i; exact h (i+1))]

def Zs (p : Nat → Int) (k : Nat) : Int :=
  S (fun i j => p i*p j) k
def Ts (p : Nat → Int) (k : Nat) : Int :=
  S (fun i j => (Int.ofNat i)*(Int.ofNat j)*p i*p j) k
def Us (p : Nat → Int) (k : Nat) : Int :=
  S (fun i j => ((Int.ofNat i)*(Int.ofNat j))^2*p i*p j) k
def Ck (b : Int) (k : Nat) : Int :=
  4*b-4*(Int.ofNat k)^2-2*(Int.ofNat k)
def Recurrence (p : Nat → Int) (b : Int) : Prop :=
  ∀ i : Nat, (Int.ofNat i+1)*p (i+1) =
    2*(2*Int.ofNat i+1)*(b-Int.ofNat i*(Int.ofNat i+1))*p i

-- Multiplication by the total degree can be shifted to incoming weights.
theorem S_delete (k : Nat) (f : Nat → Nat → Int) :
    (Int.ofNat k+1)*S f (k+1) =
      S (fun i j => (Int.ofNat i+1)*f (i+1) j+
                       (Int.ofNat j+1)*f i (j+1)) k := by
  have he : (Int.ofNat k+1)*S f (k+1) =
      S (fun i j => Int.ofNat i*f i j+Int.ofNat j*f i j) (k+1) := by
    rw [← S_scale]
    apply S_congr
    intro i j hij
    have hc : Int.ofNat i+Int.ofNat j=Int.ofNat k+1 := by
      have hh := congrArg Int.ofNat hij
      simpa only [Int.ofNat_eq_natCast, Int.natCast_add, Int.ofNat_one] using hh
    grind
  rw [he,S_add]
  rw [S_left_zero k _ (by simp)]
  rw [S_right_zero k _ (by simp)]
  rw [← S_add]
  apply S_congr
  intro i j hij
  simp only [Int.ofNat_eq_natCast, Int.natCast_add, Int.ofNat_one]

theorem S_delete_pair (k : Nat) (f : Nat → Nat → Int) :
    (Int.ofNat k-1)*S (fun i j => Int.ofNat i*Int.ofNat j*f i j) (k+1) =
      S (fun i j =>
        (Int.ofNat i+1)*Int.ofNat i*Int.ofNat j*f (i+1) j+
        (Int.ofNat j+1)*Int.ofNat i*Int.ofNat j*f i (j+1)) k := by
  have he : (Int.ofNat k-1)*S (fun i j => Int.ofNat i*Int.ofNat j*f i j) (k+1) =
    S (fun i j => Int.ofNat i*(Int.ofNat i-1)*Int.ofNat j*f i j+
                  Int.ofNat j*Int.ofNat i*(Int.ofNat j-1)*f i j) (k+1) := by
    rw [← S_scale]
    apply S_congr
    intro i j hij
    have hc : Int.ofNat i+Int.ofNat j=Int.ofNat k+1 := by
      have hh := congrArg Int.ofNat hij
      simpa only [Int.ofNat_eq_natCast, Int.natCast_add, Int.ofNat_one] using hh
    grind
  rw [he,S_add]
  rw [S_left_zero k _ (by simp)]
  rw [S_right_zero k _ (by simp)]
  rw [← S_add]
  apply S_congr
  intro i j hij
  simp only [Int.ofNat_eq_natCast, Int.natCast_add, Int.ofNat_one]
  grind

#print axioms S_delete
#print axioms S_delete_pair

-- Exact convolution recurrences from the pointwise p recurrence.
theorem Z_recurrence (p : Nat → Int) (b : Int) (hp : Recurrence p b) (k : Nat) :
    Zs p (k+1)=Ck b k*Zs p k+12*Ts p k := by
  apply Int.eq_of_mul_eq_mul_left (a := Int.ofNat k+1) (by rw [Int.ofNat_eq_natCast]; omega)
  unfold Zs
  rw [S_delete]
  calc
    _ = S (fun i j => (Int.ofNat k+1)*
          (Ck b k*(p i*p j)+12*(Int.ofNat i*Int.ofNat j*p i*p j))) k := by
      apply S_congr
      intro i j hij
      have hk : Int.ofNat i+Int.ofNat j=Int.ofNat k := by
        have h := congrArg Int.ofNat hij
        simpa only [Int.ofNat_eq_natCast, Int.natCast_add] using h
      have hi := hp i
      have hj := hp j
      have hh := deletion_multiplier (Int.ofNat i) (Int.ofNat j) b
      unfold Ck
      grind
    _ = _ := by
      unfold Ts
      rw [S_scale,S_add,S_scale,S_scale]

theorem T_recurrence (p : Nat → Int) (b : Int) (hp : Recurrence p b) (k : Nat) :
    (Int.ofNat k-1)*Ts p (k+1)=(Int.ofNat k+1)*(Ck b k*Ts p k+12*Us p k) := by
  unfold Ts
  have he : S (fun i j => Int.ofNat i*Int.ofNat j*p i*p j) (k+1) =
      S (fun i j => Int.ofNat i*Int.ofNat j*(p i*p j)) (k+1) := by
    apply S_congr
    intro i j hij
    grind
  rw [he,S_delete_pair]
  calc
    _ = S (fun i j => (Int.ofNat k+1)*
          (Ck b k*(Int.ofNat i*Int.ofNat j*p i*p j)+
              12*((Int.ofNat i*Int.ofNat j)^2*p i*p j))) k := by
      apply S_congr
      intro i j hij
      have hk : Int.ofNat i+Int.ofNat j=Int.ofNat k := by
        have h := congrArg Int.ofNat hij
        simpa only [Int.ofNat_eq_natCast, Int.natCast_add] using h
      have hi := hp i
      have hj := hp j
      have hh := deletion_multiplier (Int.ofNat i) (Int.ofNat j) b
      unfold Ck
      grind
    _ = _ := by
      unfold Us
      rw [S_scale,S_add,S_scale,S_scale]

#print axioms Z_recurrence
#print axioms T_recurrence

-- Transport the list-level weighted Cauchy theorem to the split sum.
def splitList {α : Type} (f : Nat → Nat → α) : Nat → List α
  | 0 => [f 0 0]
  | k+1 => f 0 (k+1) :: splitList (fun i j => f (i+1) j) k

theorem splitList_map {α β : Type} (k : Nat) (f : Nat → Nat → α) (g : α → β) :
    (splitList f k).map g=splitList (fun i j => g (f i j)) k := by
  induction k generalizing f with
  | zero => rfl
  | succ k ih =>
    simp only [splitList,List.map_cons,ih]

theorem splitList_sum (k : Nat) (f : Nat → Nat → Int) :
    (splitList f k).sum=S f k := by
  induction k generalizing f with
  | zero => simp [splitList,S]
  | succ k ih => simp only [splitList,S,List.sum_cons,ih]

theorem splitList_mem {α : Type} (k : Nat) (f : Nat → Nat → α) (a : α)
    (h : a ∈ splitList f k) : ∃ i j, i+j=k ∧ a=f i j := by
  induction k generalizing f with
  | zero =>
    simp [splitList] at h
    exact ⟨0,0,rfl,h⟩
  | succ k ih =>
    simp only [splitList,List.mem_cons] at h
    rcases h with h | h
    · exact ⟨0,k+1,by omega,h⟩
    · obtain ⟨i,j,hij,he⟩ := ih _ h
      exact ⟨i+1,j,by omega,he⟩

theorem split_variance (p : Nat → Int) (hp : ∀ i, 0≤p i) (k : Nat) :
    0≤Zs p k*Us p k-(Ts p k)^2 := by
  let f : Nat → Nat → Int × Int := fun i j => (p i*p j, Int.ofNat i*Int.ofNat j)
  let l := splitList f k
  have hn : ∀ a ∈ l, 0≤a.1 := by
    intro a ha
    obtain ⟨i,j,hij,he⟩ := splitList_mem k f a ha
    rw [he]
    exact Int.mul_nonneg (hp i) (hp j)
  have hc := moment_cauchy l hn
  have hz : W l=Zs p k := by
    unfold W l Zs
    rw [splitList_map,splitList_sum]
  have ht : M l=Ts p k := by
    unfold M l Ts
    rw [splitList_map,splitList_sum]
    apply S_congr
    intro i j hij
    dsimp [f]
    grind
  have hu : Q l=Us p k := by
    unfold Q l Us
    rw [splitList_map,splitList_sum]
    apply S_congr
    intro i j hij
    dsimp [f]
    grind
  rw [hz,ht,hu] at hc
  exact hc

theorem pair_monotonicity (p : Nat → Int) (b : Int) (hp : Recurrence p b)
    (hn : ∀ i, 0≤p i) (k : Nat) :
    (Int.ofNat k-1)*Ts p (k+1)*Zs p k ≥
      (Int.ofNat k+1)*Ts p k*Zs p (k+1) := by
  have h := split_variance p hn k
  have hZ := Z_recurrence p b hp k
  have hT := T_recurrence p b hp k
  have hk : 0≤12*(Int.ofNat k+1) := by rw [Int.ofNat_eq_natCast]; omega
  have hpos := Int.mul_nonneg hk h
  have eq :
      (Int.ofNat k-1)*Ts p (k+1)*Zs p k -
      (Int.ofNat k+1)*Ts p k*Zs p (k+1) =
      12*(Int.ofNat k+1)*(Zs p k*Us p k-(Ts p k)^2) := by
    rw [hZ,hT]
    grind
  omega

-- Positivity of the total split weight on the entire support.
theorem S_nonneg (k : Nat) (f : Nat → Nat → Int)
    (h : ∀ i j, i+j=k → 0≤f i j) : 0≤S f k := by
  induction k generalizing f with
  | zero => exact h 0 0 rfl
  | succ k ih =>
    have h0 := h 0 (k+1) (by omega)
    have ht := ih (fun i j => f (i+1) j) (by intro i j hij; exact h (i+1) j (by omega))
    simp only [S]
    omega

theorem S_ge_term (k : Nat) (f : Nat → Nat → Int)
    (h : ∀ i j, i+j=k → 0≤f i j) (i j : Nat) (hij : i+j=k) :
    f i j≤S f k := by
  induction k generalizing f i j with
  | zero =>
    have hi : i=0 := by omega
    have hj : j=0 := by omega
    subst i
    subst j
    exact Int.le_refl _
  | succ k ih =>
    cases i with
    | zero =>
      have hj : j=k+1 := by omega
      subst j
      have ht := S_nonneg k (fun i j => f (i+1) j)
        (by intro i j hij; exact h (i+1) j (by omega))
      simp only [S]
      omega
    | succ i =>
      have ht := ih (fun i j => f (i+1) j)
        (by intro a b hab; exact h (a+1) b (by omega)) i j (by omega)
      have h0 := h 0 (k+1) (by omega)
      simp only [S]
      omega

theorem Z_positive (p : Nat → Int) (N k : Nat) (hk : k≤2*N)
    (hn : ∀ i, 0≤p i) (hp : ∀ i, i≤N → 0<p i) : 0<Zs p k := by
  let i := min k N
  let j := k-i
  have hi : i≤N := by omega
  have hj : j≤N := by omega
  have hij : i+j=k := by omega
  have he := S_ge_term k (fun i j => p i*p j)
    (by intro a b hab; exact Int.mul_nonneg (hn a) (hn b)) i j hij
  have hpos := Int.mul_pos (hp i hi) (hp j hj)
  unfold Zs
  omega

-- Twice the coefficient of P θP + 4(θP)^2 - 2P θ²P.
def E2 (p : Nat → Int) (k : Nat) : Int :=
  12*Ts p k + (Int.ofNat k - 2*(Int.ofNat k)^2)*Zs p k

theorem E2_step (p : Nat → Int) (b : Int) (N k : Nat)
    (hp : Recurrence p b) (hn : ∀ i, 0≤p i)
    (hpos : ∀ i, i≤N → 0<p i) (hk : 2≤k) (hs : k+1≤2*N)
    (he : 0≤E2 p k) : 0<E2 p (k+1) := by
  have hz := Z_positive p N k (by omega) hn hpos
  have hz1 := Z_positive p N (k+1) hs hn hpos
  have hm := pair_monotonicity p b hp hn k
  have hkI : 2≤Int.ofNat k := by rw [Int.ofNat_eq_natCast]; omega
  have hp0 : 12*Ts p k ≥ Int.ofNat k*(2*Int.ofNat k-1)*Zs p k := by
    unfold E2 at he
    have eq : (Int.ofNat k-2*(Int.ofNat k)^2)*Zs p k =
      -(Int.ofNat k*(2*Int.ofNat k-1)*Zs p k) := by grind
    rw [eq] at he
    omega
  have h := sign_propagation (Int.ofNat k) (Zs p k) (Zs p (k+1))
    (Ts p k) (Ts p (k+1)) hkI hz hz1 hm hp0
  unfold E2
  rw [Int.ofNat_eq_natCast,Int.natCast_add,Int.ofNat_one]
  rw [Int.ofNat_eq_natCast] at h
  have eq : ((Int.ofNat k+1)-2*(Int.ofNat k+1)^2)*Zs p (k+1) =
    -((Int.ofNat k+1)*(2*Int.ofNat k+1)*Zs p (k+1)) := by grind
  rw [Int.ofNat_eq_natCast] at eq
  rw [eq]
  omega

#print axioms split_variance
#print axioms pair_monotonicity
#print axioms Z_positive
#print axioms E2_step

-- Swap the two ordered colours (both endpoint terms are included).
theorem S_right (k : Nat) (f : Nat → Nat → Int) :
    S f (k+1)=f (k+1) 0+S (fun i j => f i (j+1)) k := by
  induction k generalizing f with
  | zero =>
    simp [S]
    grind
  | succ k ih =>
    change f 0 (k+1+1)+S (fun i j => f (i+1) j) (k+1) =
      f (k+1+1) 0+S (fun i j => f i (j+1)) (k+1)
    rw [ih (fun i j => f (i+1) j)]
    change f 0 (k+1+1)+(f (k+1+1) 0+S (fun i j => f (i+1) (j+1)) k) =
      f (k+1+1) 0+(f 0 (k+1+1)+S (fun i j => f (i+1) (j+1)) k)
    grind

theorem S_flip (k : Nat) (f : Nat → Nat → Int) :
    S f k=S (fun i j => f j i) k := by
  induction k generalizing f with
  | zero => rfl
  | succ k ih =>
    change f 0 (k+1)+S (fun i j => f (i+1) j) k =
      S (fun i j => f j i) (k+1)
    rw [S_right k (fun i j => f j i)]
    rw [ih (fun i j => f (i+1) j)]

-- Explicit coefficient correspondence: E2 is the coefficient of
-- 2 P θP + 8 (θP)^2 - 4 P θ²P.
theorem E2_coefficient (p : Nat → Int) (k : Nat) :
    E2 p k =
      S (fun i j => (2*Int.ofNat j+8*Int.ofNat i*Int.ofNat j-
                       4*(Int.ofNat j)^2)*p i*p j) k := by
  let f : Nat → Nat → Int := fun i j =>
    (2*Int.ofNat j+8*Int.ofNat i*Int.ofNat j-4*(Int.ofNat j)^2)*p i*p j
  change E2 p k=S f k
  apply Int.eq_of_mul_eq_mul_left (a := 2) (by decide)
  have he : 2*S f k=S (fun i j => f i j+f j i) k := by
    rw [S_add,← S_flip k f]
    grind
  rw [he]
  unfold E2 Ts Zs
  calc
    _ = S (fun i j => 2*(12*(Int.ofNat i*Int.ofNat j*p i*p j)+
              (Int.ofNat k-2*(Int.ofNat k)^2)*(p i*p j))) k := by
      rw [S_scale,S_add,S_scale,S_scale]
    _ = _ := by
      apply S_congr
      intro i j hij
      have hk : Int.ofNat i+Int.ofNat j=Int.ofNat k := by
        have h := congrArg Int.ofNat hij
        simpa only [Int.ofNat_eq_natCast, Int.natCast_add] using h
      dsimp [f]
      grind

theorem E2_zero (p : Nat → Int) : E2 p 0=0 := by
  simp [E2,Ts,Zs,S]

theorem E2_first_negative (p : Nat → Int) (h0 : 0<p 0) (h1 : 0<p 1) :
    E2 p 1<0 := by
  have hp := Int.mul_pos h0 h1
  unfold E2 Ts Zs
  simp only [S]
  grind

theorem E2_top_positive (p : Nat → Int) (N : Nat) (hN : 1≤N)
    (hp : ∀ i, i≤N → 0<p i) (hs : ∀ i, N<i → p i=0) :
    0<E2 p (2*N) := by
  let f : Nat → Nat → Int := fun i j =>
    (12*Int.ofNat i*Int.ofNat j+Int.ofNat (2*N)-2*(Int.ofNat (2*N))^2)*p i*p j
  have eq : E2 p (2*N)=S f (2*N) := by
    unfold E2 Ts Zs
    rw [← S_scale,← S_scale,← S_add]
    apply S_congr
    intro i j hij
    dsimp [f]
    grind
  rw [eq]
  have hcast : Int.ofNat (2*N)=2*Int.ofNat N := by
    simp [Int.ofNat_eq_natCast, Int.natCast_mul]
  have hpN := hp N (by omega)
  have hn : 0<Int.ofNat N := by rw [Int.ofNat_eq_natCast]; omega
  have hcoef : 0<4*(Int.ofNat N)^2+2*Int.ofNat N := by
    have hh := Int.mul_pos hn hn
    have hh2 : (Int.ofNat N)^2=Int.ofNat N*Int.ofNat N := by grind
    rw [hh2]
    omega
  have hterm : 0<f N N := by
    have hmul := Int.mul_pos (Int.mul_pos hcoef hpN) hpN
    dsimp [f]
    have hc : 12*Int.ofNat N*Int.ofNat N+2*Int.ofNat N-
        2*(2*Int.ofNat N)^2=4*(Int.ofNat N)^2+2*Int.ofNat N := by grind
    change 0<(12*Int.ofNat N*Int.ofNat N+2*Int.ofNat N-2*(2*Int.ofNat N)^2)*p N*p N
    rw [hc]
    exact hmul
  have hnon : ∀ i j, i+j=2*N → 0≤f i j := by
    intro i j hij
    by_cases hi : N<i
    · simp [f,hs i hi]
    · by_cases hj : N<j
      · simp [f,hs j hj]
      · have he1 : i=N := by omega
        have he2 : j=N := by omega
        subst i
        subst j
        exact Int.le_of_lt hterm
  have hge := S_ge_term (2*N) f hnon N N (by omega)
  omega

-- The complete coefficient sign pattern: negative first coefficient,
-- positive last coefficient, and any nonnegative interior coefficient
-- forces every later coefficient to be strictly positive.
theorem E2_after_nonnegative (p : Nat → Int) (b : Int) (N k l : Nat)
    (hp : Recurrence p b) (hn : ∀ i, 0≤p i)
    (hpos : ∀ i, i≤N → 0<p i)
    (hk : 2≤k) (hkl : k<l) (hl : l≤2*N) (he : 0≤E2 p k) :
    0<E2 p l := by
  induction l with
  | zero => omega
  | succ l ih =>
    by_cases h : k=l
    · subst l
      exact E2_step p b N k hp hn hpos hk hl he
    · have hlt : k<l := by omega
      have hh := ih hlt (by omega)
      exact E2_step p b N l hp hn hpos (by omega) hl (Int.le_of_lt hh)

theorem coefficient_single_variation (p : Nat → Int) (b : Int) (N : Nat)
    (hN : 1≤N) (hp : Recurrence p b) (hn : ∀ i, 0≤p i)
    (hpos : ∀ i, i≤N → 0<p i) (hs : ∀ i, N<i → p i=0) :
    E2 p 0=0 ∧ E2 p 1<0 ∧ 0<E2 p (2*N) ∧
    (∀ k l, 1≤k → k<l → l≤2*N → 0≤E2 p k → 0<E2 p l) := by
  refine ⟨E2_zero p,E2_first_negative p (hpos 0 (by omega)) (hpos 1 hN),
    E2_top_positive p N hN hpos hs,?_⟩
  intro k l hk hkl hl he
  have hk2 : 2≤k := by
    by_cases h : k=1
    · subst k
      have hh := E2_first_negative p (hpos 0 (by omega)) (hpos 1 hN)
      omega
    · omega
  exact E2_after_nonnegative p b N k l hp hn hpos hk2 hkl hl he

#print axioms E2_coefficient
#print axioms E2_zero
#print axioms E2_first_negative
#print axioms E2_top_positive
#print axioms E2_after_nonnegative
#print axioms coefficient_single_variation

-- For the reverse-Bessel modulus recurrence all positivity and support
-- hypotheses follow from the recurrence and positive constant term alone.
theorem recurrence_positive (p : Nat → Int) (N : Nat)
    (hp : Recurrence p ((Int.ofNat N)*(Int.ofNat N+1)))
    (h0 : 0<p 0) : ∀ k, k≤N → 0<p k := by
  intro k hk
  induction k with
  | zero => exact h0
  | succ k ih =>
    have hki : k<N := by omega
    have hpk := ih (by omega)
    have hfac : 0<(Int.ofNat N)*(Int.ofNat N+1)-Int.ofNat k*(Int.ofNat k+1) := by
      have hh1 : 0<Int.ofNat N-Int.ofNat k := by
        simp only [Int.ofNat_eq_natCast]; omega
      have hh2 : 0<Int.ofNat N+Int.ofNat k+1 := by
        simp only [Int.ofNat_eq_natCast]; omega
      have h := Int.mul_pos hh1 hh2
      have he : (Int.ofNat N-Int.ofNat k)*(Int.ofNat N+Int.ofNat k+1)=
          Int.ofNat N*(Int.ofNat N+1)-Int.ofNat k*(Int.ofNat k+1) := by grind
      rw [he] at h
      exact h
    have hki1 : 0<Int.ofNat k+1 := by
      simp only [Int.ofNat_eq_natCast]; omega
    have hki2 : 0<2*Int.ofNat k+1 := by
      simp only [Int.ofNat_eq_natCast]; omega
    have hh := Int.mul_pos (Int.mul_pos (Int.mul_pos (show (0:Int)<2 by decide) hki2) hfac) hpk
    have he := hp k
    rw [← he] at hh
    exact Int.pos_of_mul_pos_right hh hki1

theorem recurrence_zero (p : Nat → Int) (N : Nat)
    (hp : Recurrence p (Int.ofNat N*(Int.ofNat N+1))) :
    ∀ k, N<k → p k=0 := by
  intro k hk
  induction k with
  | zero => omega
  | succ k ih =>
    have he := hp k
    have hki : Int.ofNat k+1 ≠ 0 := by
      simp only [Int.ofNat_eq_natCast]; omega
    have hz : (Int.ofNat k+1)*p (k+1)=0 := by
      by_cases h : k=N
      · subst k
        rw [he]
        grind
      · have hh := ih (by omega)
        rw [he,hh]
        grind
    exact (Int.mul_eq_zero.mp hz).resolve_left hki

theorem bessel_coefficient_single_variation (p : Nat → Int) (N : Nat)
    (hN : 1≤N) (hp : Recurrence p (Int.ofNat N*(Int.ofNat N+1))) (h0 : 0<p 0) :
    E2 p 0=0 ∧ E2 p 1<0 ∧ 0<E2 p (2*N) ∧
    (∀ k l, 1≤k → k<l → l≤2*N → 0≤E2 p k → 0<E2 p l) := by
  have hpos := recurrence_positive p N hp h0
  have hs := recurrence_zero p N hp
  have hn : ∀ k, 0≤p k := by
    intro k
    by_cases h : k≤N
    · exact Int.le_of_lt (hpos k h)
    · rw [hs k (by omega)]
      decide
  exact coefficient_single_variation p _ N hN hp hn hpos hs

#print axioms recurrence_positive
#print axioms recurrence_zero
#print axioms bessel_coefficient_single_variation
end FiskShiftFour103
