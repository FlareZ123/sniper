import Std

namespace MassP1Cubic2
set_option maxRecDepth 8192
set_option maxHeartbeats 0

structure Row where
  k : Nat
  c : Nat
  d : Nat
  e : Nat
  a : Int
  deriving DecidableEq, Repr
structure Col where
  w : Nat
  i : Nat
  j : Nat
  l : Nat
  deriving DecidableEq, Repr

def cert : List Row := [
  ⟨0,2,2,3,1⟩,⟨0,0,0,0,2⟩,⟨0,0,0,1,-1⟩,⟨1,0,0,2,1⟩,
  ⟨1,0,0,0,1⟩,⟨1,0,0,3,-2⟩,⟨0,0,2,0,-3⟩,⟨0,1,0,0,-4⟩,
  ⟨1,0,3,0,-1⟩,⟨1,0,1,1,-6⟩,⟨1,0,1,3,4⟩,⟨1,0,1,2,2⟩,
  ⟨1,0,2,3,1⟩,⟨1,0,2,1,1⟩,⟨0,0,3,2,-1⟩,⟨0,0,1,2,2⟩,
  ⟨0,0,1,3,-2⟩,⟨1,0,3,3,-5⟩,⟨1,0,3,1,7⟩,⟨0,0,3,0,-1⟩,
  ⟨1,0,3,2,-1⟩,⟨0,1,1,0,2⟩,⟨1,1,0,0,2⟩,⟨1,0,2,0,-2⟩,
  ⟨0,2,0,0,1⟩,⟨1,1,2,0,-2⟩,⟨0,1,2,0,4⟩,⟨1,1,1,0,2⟩,
  ⟨1,1,3,0,-2⟩,⟨0,1,3,0,-2⟩,⟨0,1,1,1,-2⟩,⟨1,1,1,3,-2⟩,
  ⟨1,1,2,1,2⟩,⟨0,1,0,2,6⟩,⟨1,1,0,1,-2⟩,⟨0,1,0,1,-2⟩,
  ⟨0,2,1,0,1⟩,⟨0,2,0,2,-1⟩,⟨0,1,2,1,2⟩,⟨0,2,1,3,1⟩,
  ⟨0,2,1,2,-1⟩,⟨0,0,0,3,-1⟩,⟨0,0,3,1,1⟩,⟨0,0,2,2,1⟩,
  ⟨0,1,2,2,-6⟩,⟨0,1,3,1,2⟩,⟨0,0,2,1,2⟩,⟨0,2,2,1,-1⟩,
  ⟨1,1,3,3,2⟩,⟨0,2,1,1,-1⟩,⟨1,2,2,2,-1⟩,⟨0,0,3,3,1⟩,
  ⟨1,2,0,3,1⟩,⟨1,2,1,0,1⟩,⟨1,2,1,2,-1⟩,⟨1,2,1,3,1⟩,
  ⟨1,2,2,0,1⟩,⟨1,2,0,1,-1⟩,⟨1,2,1,1,-1⟩]

def cube : List Row := [⟨0,2,3,2,1⟩,⟨0,0,1,0,-1⟩,⟨0,0,3,2,-1⟩,⟨0,0,1,2,1⟩,
  ⟨0,0,3,0,1⟩,⟨0,2,1,0,1⟩,⟨0,2,1,2,-1⟩,⟨0,2,3,0,-1⟩]

def bitDot (w t : Nat) : Nat :=
  ((List.range 4).map (fun i => (w / 2^i % 2)*(t / 2^i % 2))).sum % 2

def modeDegree (w : Nat) : Int :=
  3 - (([7,9,10,11,12,13,14,15] : List Nat).map
    (fun t => (bitDot w t : Int) * (if t == 7 || t == 15 then -1 else 1))).sum

def cols : List Col := (List.range 16).flatMap fun w =>
  (List.range 4).flatMap fun i => (List.range 4).flatMap fun j =>
  ((List.range 4).filter fun l => ((i+j+l : Nat) : Int) <= modeDegree w).map fun l => ⟨w,i,j,l⟩

def eval (r : Row) (s : Col) : Int :=
  (-1 : Int)^(bitDot s.w 4*r.k + bitDot s.w 5*r.c + bitDot s.w 6*r.d + bitDot s.w 8*r.e) *
  (r.c : Int)^s.i * (r.d : Int)^s.j * (r.e : Int)^s.l

def rhs (r : Row) : Int :=
  if r.k == 0 && r.c == 0 && r.d == 0 && r.e == 0 then 1
  else if r.k == 1 && r.c == 3 && r.d == 3 && r.e == 3 then -1 else 0

def valid (r : Row) : Bool :=
  r.k < 2 && r.c < 4 && r.d < 4 && r.e < 4 &&
  let j : Int := (r.d : Int) - r.c - 2*r.e
  if j == -2 || j == -4 then (r.k : Int) == (1 + j/2) % 2 else true

def contraction (rs : List Row) (s : Col) : Int :=
  (rs.map fun r => r.a * eval r s).sum

def moment (s : Col) : Int :=
  if s == ⟨0,1,0,2⟩ then 32 else if s == ⟨0,0,1,2⟩ then -32 else 0

def cubeMoment (s : Col) : Int := if s == ⟨0,1,1,1⟩ then 8 else 0

theorem exact_degrees : (List.range 16).map modeDegree = [3,2,2,-1,2,-1,-1,2,-2,1,1,2,1,2,2,1] := by decide

theorem rows_admissible : (cert ++ cube).all valid = true := by decide

theorem certificate_columns : cols.all (fun s => contraction cert s == moment s) = true := by decide

theorem cube_columns : cols.all (fun s => contraction cube s == cubeMoment s) = true := by decide

theorem certificate_rhs : (cert.map fun r => r.a * rhs r).sum = 2 := by decide

theorem cube_rhs : (cube.map fun r => r.a * rhs r).sum = 0 := by decide

theorem sum_mul (l : List α) (f : α → Int) (a : Int) :
    a * (l.map f).sum = (l.map fun x => a * f x).sum := by
  induction l with
  | nil => simp
  | cons x l ih => simp [Int.mul_add, ih]

theorem sum_add (l : List α) (f g : α → Int) :
    (l.map (fun x => f x + g x)).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => simp
  | cons x l ih => simp [ih, Int.add_assoc, Int.add_comm, Int.add_left_comm]

theorem sum_swap (l : List α) (m : List β) (f : α → β → Int) :
    (l.map fun x => (m.map fun y => f x y).sum).sum =
    (m.map fun y => (l.map fun x => f x y).sum).sum := by
  induction l with
  | nil =>
    change 0 = (m.map fun _ => (0 : Int)).sum
    induction m with
    | nil => rfl
    | cons y m ih => simp only [List.map_cons, List.sum_cons, Int.zero_add]; exact ih
  | cons x l ih => simp only [List.map_cons, List.sum_cons]; rw [ih, sum_add]

theorem sum_congr_mem (l : List α) (f g : α → Int)
    (h : ∀ x ∈ l, f x = g x) : (l.map f).sum = (l.map g).sum := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [h x (by simp), ih (fun y hy => h y (by simp [hy]))]

def predict (a : Col → Int) (r : Row) : Int :=
  (cols.map fun s => eval r s * a s).sum

theorem contract_predict (rs : List Row) (a : Col → Int) :
    (rs.map fun r => r.a * predict a r).sum =
    (cols.map fun s => contraction rs s * a s).sum := by
  unfold predict contraction
  rw [sum_congr_mem rs _ _ (fun r _ => sum_mul cols _ _)]
  rw [sum_swap]
  apply sum_congr_mem
  intro s _
  rw [Int.mul_comm, sum_mul]
  apply sum_congr_mem
  intro r _
  simp [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]

theorem weighted_dvd (p : Int) (rs : List Row) (a : Col → Int)
    (h : ∀ r ∈ rs, p ∣ predict a r - rhs r) :
    p ∣ (rs.map fun r => r.a * predict a r).sum - (rs.map fun r => r.a * rhs r).sum := by
  induction rs with
  | nil => simp
  | cons r rs ih =>
    have h1 := h r (by simp)
    have h2 := ih (fun s hs => h s (by simp [hs]))
    have hm : p ∣ r.a * (predict a r - rhs r) := by
      obtain ⟨k,hk⟩ := h1
      refine ⟨r.a*k, ?_⟩
      rw [hk]
      simp [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
    have ha := Int.dvd_add hm h2
    simp only [List.map_cons, List.sum_cons]
    rw [Int.mul_sub] at ha
    have he : r.a * predict a r + (rs.map fun r => r.a * predict a r).sum -
        (r.a * rhs r + (rs.map fun r => r.a * rhs r).sum) =
        r.a * predict a r - r.a * rhs r +
          ((rs.map fun r => r.a * predict a r).sum - (rs.map fun r => r.a * rhs r).sum) := by omega
    rw [he]
    exact ha

theorem certificate_congruence (p : Int) (a : Col → Int)
    (h : ∀ r ∈ cert, p ∣ predict a r - rhs r) :
    p ∣ (cols.map fun s => moment s * a s).sum - 2 := by
  have hw := weighted_dvd p cert a h
  rw [contract_predict, certificate_rhs] at hw
  rw [sum_congr_mem cols _ _ (fun s hs => by
    have h' := (List.all_eq_true.mp certificate_columns) s hs
    simp only [beq_iff_eq] at h'
    rw [h'])] at hw
  exact hw

theorem no_divisor_two (p : Int) (hp : 11 ≤ p) : ¬ p ∣ (2 : Int) := by
  intro h
  obtain ⟨k,hk⟩ := h
  by_cases hn : k ≤ 0
  · have hm := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ p by omega) hn
    omega
  · have hm := Int.mul_le_mul_of_nonneg_left (show 1 ≤ k by omega) (show 0 ≤ p by omega)
    simp at hm
    omega

theorem no_quadratic (p : Int) (hp : 11 ≤ p) (a : Col → Int)
    (hz : ∀ s ∈ cols, s.i+s.j+s.l = 3 → a s = 0)
    (h : ∀ r ∈ cert, p ∣ predict a r - rhs r) : False := by
  have hc := certificate_congruence p a h
  have hzero : (cols.map fun s => moment s * a s).sum = 0 := by
    have hpoint : ∀ s ∈ cols, moment s * a s = 0 := by
      intro s hs
      by_cases h1 : s = ⟨0,1,0,2⟩
      · rw [hz s hs (by rw [h1]; decide), Int.mul_zero]
      by_cases h2 : s = ⟨0,0,1,2⟩
      · rw [hz s hs (by rw [h2]; decide), Int.mul_zero]
      simp [moment, h1, h2]
    rw [sum_congr_mem cols _ (fun _ => 0) hpoint]
    decide
  rw [hzero] at hc
  have h2 : p ∣ (2 : Int) := by
    obtain ⟨k,hk⟩ := hc
    refine ⟨-k, ?_⟩
    rw [Int.mul_neg]
    omega
  exact no_divisor_two p hp h2

theorem row_realizable (p k c d e : Int) (hp : 11 ≤ p) (hodd : p % 2 = 1)
    (hk : 0 ≤ k ∧ k ≤ 1) (hc : 0 ≤ c ∧ c ≤ 3) (hd : 0 ≤ d ∧ d ≤ 3)
    (he : 0 ≤ e ∧ e ≤ 3)
    (hm : let j := d-c-2*e; (j = -2 ∨ j = -4) → k = (1+j/2)%2) :
    ∃ n : Int, 0 ≤ n ∧ n ≤ 2*p-3 ∧ n%2=k ∧
      (2*n+c-d+2*e=0 ∨ 2*n+c-d+2*e=p ∨ 2*n+c-d+2*e=2*p ∨
        2*n+c-d+2*e=3*p ∨ 2*n+c-d+2*e=4*p) := by
  let j := d-c-2*e
  have hj : -9 ≤ j ∧ j ≤ 3 := by dsimp [j]; omega
  by_cases hjodd : j%2=1
  · let n := (p+j)/2
    by_cases hn : n%2=k
    · refine ⟨n, ?_⟩
      dsimp [n,j] at *; omega
    · refine ⟨n+p, ?_⟩
      dsimp [n,j] at *; omega
  · let h := j/2
    by_cases hh : 0 ≤ h
    · by_cases hn : h%2=k
      · refine ⟨h, ?_⟩; dsimp [h,j] at *; omega
      · refine ⟨h+p, ?_⟩; dsimp [h,j] at *; omega
    · by_cases ht : h ≤ -3
      · by_cases hn : (h+p)%2=k
        · refine ⟨h+p, ?_⟩; dsimp [h,j] at *; omega
        · refine ⟨h+2*p, ?_⟩; dsimp [h,j] at *; omega
      · refine ⟨h+p, ?_⟩
        dsimp [h,j] at *; omega

theorem swap_count (p c d e : Int) (hp : 11 ≤ p) (ho : p%2=1)
    (hc : 0 ≤ c ∧ c ≤ 1) (hd : 0 ≤ d ∧ d ≤ 1) (he : 0 ≤ e ∧ e ≤ 1) :
    ∃ n : Int, 3 ≤ n ∧ n ≤ 2*p-6 ∧
      (2*n+c-d+2*e=p ∨ 2*n+c-d+2*e=2*p) := by
  by_cases h : c=d
  · exact ⟨p-e, by omega⟩
  · exact ⟨(p+d-c)/2-e, by omega⟩

#print axioms exact_degrees
#print axioms rows_admissible
#print axioms certificate_columns
#print axioms cube_columns
#print axioms certificate_rhs
#print axioms cube_rhs
#print axioms certificate_congruence
#print axioms no_quadratic
#print axioms row_realizable
#print axioms swap_count
end MassP1Cubic2
