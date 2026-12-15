import Std

/-! Unbounded scalar core for cross-edge staircase and rooted quartic excess.
    Edge capacity is defined by the exact earlier-parent recurrence. -/
namespace CrossStaircase7

def cap (k : Nat) : Nat → Int
  | 0 => 0
  | n+1 => cap k n + (min k n : Nat)

def B (k n : Int) : Int := let a := max 0 (k-n); a*(a+1)

def E2 (k n : Int) : Int := 2*k*n - k*(k+1) + B k n

theorem cap_step (k n : Nat) : cap k (n+1) = cap k n + (min k n : Nat) := rfl

theorem retained_parents (k p y r : Nat) (hyp : y ≤ p) (hyr : y ≤ r) :
    min (k-r) (p-y) ≤ min k p - y := by omega

theorem cap_double_small (k n : Nat) (hn : n ≤ k) :
    2 * cap k n = (n:Int) * ((n:Int)-1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have h : n ≤ k := by omega
    have he := ih h
    rw [cap_step, Nat.min_eq_right h]
    push_cast
    grind

theorem cap_double_large (k n : Nat) (hn : k ≤ n) :
    2 * cap k n + (k:Int)*((k:Int)+1) = 2*(k:Int)*(n:Int) := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hn
  induction d with
  | zero =>
    simp only [Nat.add_zero]
    have h := cap_double_small k k (Nat.le_refl k)
    grind
  | succ d ih =>
    have h : k ≤ k+d := by omega
    rw [Nat.add_succ, cap_step, Nat.min_eq_left h]
    push_cast at ih ⊢
    grind

theorem cross_capacity (k a b : Nat) (total ea eb : Int)
    (ha : k ≤ a) (hb : k ≤ b)
    (htotal : cap k (a+b) ≤ total)
    (hea : ea ≤ cap k a) (heb : eb ≤ cap k b) :
    (k:Int)*((k:Int)+1) ≤ 2*(total-ea-eb) := by
  have h1 := cap_double_large k a ha
  have h2 := cap_double_large k b hb
  have h3 := cap_double_large k (a+b) (by omega)
  push_cast at h3
  simp only [Int.mul_add] at h1 h2 h3 ⊢
  omega

theorem cap_formula (k n : Nat) : 2*cap k n = E2 k n := by
  unfold E2 B
  by_cases h : k ≤ n
  · have he := cap_double_large k n h
    have hz : max 0 ((k:Int)-(n:Int)) = 0 := by omega
    rw [hz]; simp only [Int.zero_mul, Int.add_zero]
    omega
  · have he := cap_double_small k n (by omega)
    have hz : max 0 ((k:Int)-(n:Int)) = (k:Int)-(n:Int) := by omega
    rw [hz]
    grind

theorem cap_drop_large (k n : Nat) (hk : 1 ≤ k) (hn : k ≤ n) :
    cap (k-1) n + (n:Int)-(k:Int) = cap k n := by
  have h1 := cap_double_large k n hn
  have h2 := cap_double_large (k-1) n (by omega)
  have he : ((k-1:Nat):Int) = (k:Int)-1 := by omega
  rw [he] at h2
  grind

-- Scalar capacity calculation for rooted quartics. d is the number of
-- exterior neighbors of one parent; their induced subgraph has width k-1.
theorem quartic_row (k s d : Int) (_hk : 1 ≤ k) (hs : 2*k ≤ s)
    (hd : 0 ≤ d) (hds : d ≤ s) :
    2*k*d ≤ d*(d-1) + E2 k s - E2 (k-1) d - E2 k (s-d) := by
  unfold E2 B
  have h0 : max 0 (k-s) = 0 := by omega
  rw [h0]; simp only [Int.zero_mul, Int.add_zero]
  by_cases h1 : d ≤ k-1
  · have h2 : max 0 (k-1-d) = k-1-d := by omega
    have h3 : max 0 (k-(s-d)) = 0 := by omega
    rw [h2,h3]; simp only [Int.zero_mul, Int.add_zero]
    grind
  · have h2 : max 0 (k-1-d) = 0 := by omega
    rw [h2]; simp only [Int.zero_mul, Int.add_zero]
    by_cases h3 : d ≤ s-k
    · have h4 : max 0 (k-(s-d)) = 0 := by omega
      rw [h4]; simp only [Int.zero_mul, Int.add_zero]
      have hn : 0 ≤ d-k := by omega
      have hm : 0 ≤ (d-k)*(d-k+1) := Int.mul_nonneg hn (by omega)
      grind
    · have h4 : max 0 (k-(s-d)) = k-(s-d) := by omega
      rw [h4]
      have ha : 0 ≤ s-2*k := by omega
      have hb : 0 ≤ 2*d-s+1 := by omega
      have hm : 0 ≤ (s-2*k)*(2*d-s+1) := Int.mul_nonneg ha hb
      grind

-- Descending cross-degree staircase k,k-1,...,1.
def stair : Nat → List Nat
  | 0 => []
  | n+1 => (n+1) :: stair n

def mass : List Nat → Int
  | [] => 0
  | d :: ds => (d:Int) + mass ds

def truncMass (t : Nat) : List Nat → Int
  | [] => 0
  | d :: ds => (min t d : Nat) + truncMass t ds

def largeCount (t : Nat) : List Nat → Nat
  | [] => 0
  | d :: ds => if t ≤ d then 1 + largeCount t ds else largeCount t ds

def smallMass (t : Nat) : List Nat → Int
  | [] => 0
  | d :: ds => if t ≤ d then smallMass t ds else (d:Int) + smallMass t ds

theorem mass_stair (k : Nat) : 2 * mass (stair k) = (k:Int)*((k:Int)+1) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [stair, mass]
    push_cast
    grind

theorem trunc_le_mass (t : Nat) (ds : List Nat) : truncMass t ds ≤ mass ds := by
  induction ds with
  | nil => simp [truncMass,mass]
  | cons d ds ih =>
    simp only [truncMass,mass]
    have h := Nat.min_le_right t d
    omega

theorem trunc_stair_split (k r t : Nat) :
    truncMass t (stair k) ≤ (r:Int)*(t:Int) + mass (stair (k-r)) := by
  induction r generalizing k with
  | zero => simpa using trunc_le_mass t (stair k)
  | succ r ih =>
    cases k with
    | zero =>
      simp only [stair, truncMass, Nat.zero_sub, mass, Int.add_zero]
      exact Int.mul_nonneg (by omega) (by omega)
    | succ k =>
      simp only [stair, truncMass, Nat.succ_sub_succ_eq_sub]
      have h := ih k
      have hm := Nat.min_le_left t (k+1)
      push_cast
      rw [Int.add_mul, Int.one_mul]
      omega

theorem trunc_decomposition (t : Nat) (ds : List Nat) :
    truncMass t ds = (largeCount t ds : Int)*(t:Int) + smallMass t ds := by
  induction ds with
  | nil => simp [truncMass,largeCount,smallMass]
  | cons d ds ih =>
    by_cases h : t ≤ d
    · simp [truncMass,largeCount,smallMass,h,Nat.min_eq_left h,ih,Int.add_mul]
      omega
    · have h' : d ≤ t := by omega
      simp [truncMass,largeCount,smallMass,h,Nat.min_eq_right h',ih]
      omega

-- The hypothesis is supplied by the cross-capacity theorem after deleting
-- all entries at least t. If their count exceeds k the stair is empty.
def TailBound (k : Nat) (ds : List Nat) : Prop :=
  ∀ t : Nat, mass (stair (k-largeCount t ds)) ≤ smallMass t ds

theorem staircase_truncation (k t : Nat) (ds : List Nat) (h : TailBound k ds) :
    truncMass t (stair k) ≤ truncMass t ds := by
  have h1 := trunc_stair_split k (largeCount t ds) t
  rw [trunc_decomposition t ds]
  have h2 := h t
  omega

-- f(d)=sum_{t=1}^{k-1} min(t,d), for d≤k, is the number of 2-parent
-- choices meeting an exterior vertex with cross degree d.
def concaveMass (ds : List Nat) : Nat → Int
  | 0 => 0
  | k+1 => concaveMass ds k + truncMass k ds

theorem concave_staircase (k l : Nat) (ds : List Nat) (h : TailBound k ds) :
    concaveMass (stair k) l ≤ concaveMass ds l := by
  induction l with
  | zero => simp [concaveMass]
  | succ l ih =>
    have he := staircase_truncation k l ds h
    simp only [concaveMass]
    omega

theorem concave_cons (d : Nat) (ds : List Nat) (l : Nat) :
    concaveMass (d::ds) l = cap d l + concaveMass ds l := by
  induction l with
  | zero => rfl
  | succ l ih =>
    simp only [concaveMass, truncMass, cap_step, ih]
    rw [Nat.min_comm l d]
    omega

theorem cap_mass (l : Nat) (ds : List Nat) :
    concaveMass ds l = (ds.map (fun d => cap d l)).sum := by
  induction ds with
  | nil =>
    induction l with
    | zero => rfl
    | succ l ih => simp [concaveMass,truncMass,ih]
  | cons d ds ih => simp [concave_cons,ih]

theorem two_parent_formula (k d : Nat) (hd : d ≤ k) :
    2 * cap d k = (k:Int)*((k:Int)-1) - ((k:Int)-(d:Int))*((k:Int)-(d:Int)-1) := by
  have h := cap_double_large d k hd
  grind

theorem sum_cap_stair (k l : Nat) (hkl : k ≤ l) :
    6 * concaveMass (stair k) l = (k:Int)*((k:Int)+1)*(3*(l:Int)-(k:Int)-2) := by
  induction k with
  | zero => simp [stair,cap_mass]
  | succ k ih =>
    have h := ih (by omega)
    rw [cap_mass] at h ⊢
    simp only [stair,List.map_cons,List.sum_cons]
    have h1 := cap_double_large (k+1) l hkl
    push_cast at h1 ⊢
    grind

theorem quartic_aggregate (k q D R T : Int)
    (hT : 3*T ≥ k*(k-1)*(k+1))
    (hR : 2*R ≥ k*k*(k+1)+2*k*q)
    (hk3 : 6*D = k*(k-1)*(k-2)) :
    D+T+R ≥ k*k*k+k*q := by
  have he : k*(k-1)*(k-2) + 2*(k*(k-1)*(k+1)) +
      3*(k*k*(k+1)+2*k*q) = 6*(k*k*k+k*q) := by grind
  omega

#print axioms retained_parents
#print axioms cap_double_small
#print axioms cap_double_large
#print axioms cross_capacity
#print axioms cap_formula
#print axioms cap_drop_large
#print axioms quartic_row
#print axioms mass_stair
#print axioms trunc_stair_split
#print axioms trunc_decomposition
#print axioms staircase_truncation
#print axioms concave_staircase
#print axioms cap_mass
#print axioms two_parent_formula
#print axioms sum_cap_stair
#print axioms quartic_aggregate
end CrossStaircase7
