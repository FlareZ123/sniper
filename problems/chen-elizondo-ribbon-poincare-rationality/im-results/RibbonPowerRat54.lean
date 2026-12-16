import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 4000000
set_option linter.unusedSimpArgs false
namespace RibbonPowerRat54

-- The exact signed corner in the reversed Hankel pencil.
def signedCorner (r : Nat) (n : Rat) : Rat := (-1)^r * n

def moment (r : Nat) (m n : Rat) (k : Nat) : Rat :=
  if k=r-2 then 1 else if k=r-1 then m else if k=2*r-2 then signedCorner r n else 0

def reversedEntry (r : Nat) (m n : Rat) (i j : Nat) : Rat :=
  if j=i+1 then 1 else if i=j then m else if i=r-1 ∧ j=0 then signedCorner r n else 0

theorem literal_hankel_reversal (r i j : Nat) (hr : 2≤r) (hi : i<r) (hj : j<r) (m n : Rat) :
    moment r m n (i+(r-1-j)) = reversedEntry r m n i j := by
  have h1 : i+(r-1-j)=r-2 ↔ j=i+1 := by omega
  have h2 : i+(r-1-j)=r-1 ↔ i=j := by omega
  have h3 : i+(r-1-j)=2*r-2 ↔ i=r-1 ∧ j=0 := by omega
  simp only [moment,reversedEntry,h1,h2,h3]

-- The rows of the reversed pencil, interpreted over rational scalars.
def Kernel (r : Nat) (m n : Rat) (v : Nat → Rat) : Prop :=
  (∀ i, i+1<r → m*v i + v (i+1)=0) ∧
  signedCorner r n * v 0 + m*v (r-1)=0

theorem chain (r : Nat) (m n : Rat) (v : Nat → Rat) (h : Kernel r m n v) (i : Nat) (hi : i<r) :
    v i = (-m)^i*v 0 := by
  induction i with
  | zero => simp
  | succ i ih =>
    have he := h.1 i hi
    rw [ih (by omega)] at he
    rw [Rat.pow_succ]
    grind

theorem neg_pow (m : Rat) (i : Nat) : (-m)^i = (-1)^i*m^i := by
  induction i with
  | zero => simp
  | succ i ih => rw [Rat.pow_succ,ih,Rat.pow_succ,Rat.pow_succ]; grind

theorem sign_nonzero (r : Nat) : (-1:Rat)^r ≠ 0 := by
  induction r with
  | zero => decide
  | succ r ih =>
    rw [Rat.pow_succ]
    intro h
    rcases Rat.mul_eq_zero.mp h with h|h
    · exact ih h
    · exact (by decide : (-1:Rat)≠0) h

theorem corner_equiv (r : Nat) (hr : 1≤r) (m n a : Rat) :
    signedCorner r n*a + m*((-m)^(r-1)*a)=0 ↔ (n-m^r)*a=0 := by
  have h : r = (r-1)+1 := by omega
  have hm : m^r=m^(r-1)*m := by conv => lhs; rw [h,Rat.pow_succ]
  have hs : (-1:Rat)^r=(-1)^(r-1)*(-1) := by conv => lhs; rw [h,Rat.pow_succ]
  have hsg := sign_nonzero (r-1)
  unfold signedCorner
  rw [hs,neg_pow m (r-1),hm]
  generalize (-1:Rat)^(r-1) = z at *
  generalize m^(r-1) = b at *
  constructor <;> intro he
  · have hh : z*((n-b*m)*a)=0 := by grind
    exact (Rat.mul_eq_zero.mp hh).resolve_left hsg
  · grind

theorem kernel_characterization (r : Nat) (hr : 2≤r) (m n : Rat) (v : Nat → Rat) :
    Kernel r m n v ↔ ((∀ i, i<r → v i=(-m)^i*v 0) ∧ (n-m^r)*v 0=0) := by
  constructor
  · intro h
    refine ⟨chain r m n v h,?_⟩
    have e := h.2
    rw [chain r m n v h (r-1) (by omega)] at e
    exact (corner_equiv r (by omega) m n (v 0)).mp e
  · rintro ⟨h,hc⟩
    refine ⟨?_,?_⟩
    · intro i hi
      rw [h i (by omega),h (i+1) hi,Rat.pow_succ]
      grind
    · rw [h (r-1) (by omega)]
      exact (corner_equiv r (by omega) m n (v 0)).mpr hc

theorem nonspecial_trivial (r : Nat) (hr : 2≤r) (m n : Rat) (hn : n≠m^r) (v : Nat → Rat) (h : Kernel r m n v) :
    ∀ i, i<r → v i=0 := by
  have h' := (kernel_characterization r hr m n v).mp h
  have hz : v 0=0 := (Rat.mul_eq_zero.mp h'.2).resolve_left (by intro he; apply hn; grind)
  intro i hi; rw [h'.1 i hi,hz]; simp

theorem special_generator (r : Nat) (hr : 2≤r) (m a : Rat) : Kernel r m (m^r) (fun i => (-m)^i*a) := by
  apply (kernel_characterization r hr m (m^r) _).mpr
  constructor
  · intro i hi; simp
  · grind

theorem special_nonzero (m : Rat) : (fun i : Nat => (-m)^i*(1:Rat)) 0 ≠ 0 := by simp

-- A uniform strict separation of polynomially growing exponent shifts.
theorem power_monotone (a b k : Nat) (h : a≤b) : a^k≤b^k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.pow_succ,Nat.pow_succ]
    exact Nat.mul_le_mul ih h

theorem power_growth (a b r : Nat) (hr : 2≤r) (ha : 1≤a) (hab : a<b) :
    b^r ≥ a^r + (b-a)*(a+b) := by
  have h1 : b^2 ≥ a^2+(b-a)*(a+b) := by
    generalize he : b-a = c
    have he2 : a+c=b := by omega
    rw [Nat.pow_two,Nat.pow_two,←he2]
    grind
  have h2 : r=2+(r-2) := by omega
  have h3 : 1≤a^(r-2) := Nat.one_le_pow _ _ ha
  have h4 := power_monotone a b (r-2) (by omega)
  rw [h2,Nat.pow_add,Nat.pow_add]
  have he := Nat.mul_le_mul h1 h4
  have he' : (b-a)*(a+b)≤(b-a)*(a+b)*a^(r-2) := by
    have e := Nat.mul_le_mul_left ((b-a)*(a+b)) h3
    simpa using e
  rw [Nat.add_mul] at he
  omega

theorem dominant_shift (r i j M ci cj : Nat) (hr : 2≤r) (hij : i<j)
    (hm : j+ci+cj+2≤M) : ci+(M-i)^r > cj+(M-j)^r := by
  have h := power_growth (M-j) (M-i) r hr (by omega) (by omega)
  have hd : 1≤(M-i)-(M-j) := by omega
  have hs : (M-i)+(M-j)≤((M-i)-(M-j))*((M-j)+(M-i)) := by
    have h := Nat.mul_le_mul_right ((M-j)+(M-i)) hd
    simp at h
    omega
  omega

-- Finite matrix multiplication, with no row-semantics assumptions.
def sumN (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => sumN f n + f n

theorem sumN_add (f g : Nat → Rat) (n : Nat) :
    sumN (fun j => f j+g j) n = sumN f n + sumN g n := by
  induction n with
  | zero => simp [sumN,Rat.zero_add]
  | succ n ih => simp only [sumN,ih]; grind

theorem sumN_congr (f g : Nat → Rat) (n : Nat) (h : ∀ j, j<n → f j=g j) : sumN f n=sumN g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN]; rw [ih (fun j hj => h j (by omega)),h n (by omega)]

theorem sumN_delta (k n : Nat) (x : Rat) :
    sumN (fun j => if j=k then x else 0) n = if k<n then x else 0 := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    simp only [sumN,ih]
    by_cases h : k<n
    · have h' : k<n+1 := by omega
      have he : n≠k := by omega
      simp [h,h',he, Rat.add_zero, Rat.zero_add]
    · by_cases he : n=k
      · have h' : k<n+1 := by omega
        simp [h,h',he, Rat.add_zero, Rat.zero_add]
      · have h' : ¬ k<n+1 := by omega
        simp [h,h',he, Rat.add_zero, Rat.zero_add]

def action (r : Nat) (m n : Rat) (v : Nat → Rat) (i : Nat) : Rat :=
  sumN (fun j => moment r m n (i+(r-1-j))*v j) r

theorem action_formula (r : Nat) (hr : 2≤r) (m n : Rat) (v : Nat → Rat) (i : Nat) (hi : i<r) :
    action r m n v i = (if i+1<r then v (i+1) else 0) + m*v i + (if i=r-1 then signedCorner r n*v 0 else 0) := by
  unfold action
  let f : Nat → Rat := fun j => if j=i+1 then v (i+1) else 0
  let g : Nat → Rat := fun j => if j=i then m*v i else 0
  let h : Nat → Rat := fun j => if j=0 then (if i=r-1 then signedCorner r n*v 0 else 0) else 0
  have he : sumN (fun j => moment r m n (i+(r-1-j))*v j) r = sumN (fun j => (f j+g j)+h j) r := by
    apply sumN_congr
    intro j hj
    rw [literal_hankel_reversal r i j hr hi hj]
    unfold reversedEntry f g h
    repeat first | omega | grind | split

  rw [he,sumN_add (fun j=>f j+g j) h r,sumN_add f g r]
  dsimp [f,g,h]
  rw [sumN_delta,sumN_delta,sumN_delta]
  simp [hi,show 0<r by omega]

def MatrixKernel (r : Nat) (m n : Rat) (v : Nat → Rat) : Prop := ∀ i, i<r → action r m n v i=0

theorem actual_matrix_kernel (r : Nat) (hr : 2≤r) (m n : Rat) (v : Nat → Rat) :
    MatrixKernel r m n v ↔ ((∀ i, i<r → v i=(-m)^i*v 0) ∧ (n-m^r)*v 0=0) := by
  rw [←kernel_characterization r hr m n v]
  constructor
  · intro hm
    constructor
    · intro i hi
      have h := hm i (by omega)
      rw [action_formula r hr m n v i (by omega)] at h
      have hn : i≠r-1 := by omega
      simp [hi,hn] at h
      grind
    · have h := hm (r-1) (by omega)
      rw [action_formula r hr m n v (r-1) (by omega)] at h
      simp [show ¬r-1+1<r by omega] at h
      grind
  · intro hk i hi
    rw [action_formula r hr m n v i hi]
    by_cases he : i+1<r
    · have hn : i≠r-1 := by omega
      simp [he,hn]
      have h := hk.1 i he
      grind
    · have hh : i=r-1 := by omega
      simp [he,hh]
      have h := hk.2
      grind

#print axioms actual_matrix_kernel
#print axioms action_formula
#print axioms literal_hankel_reversal
#print axioms chain
#print axioms kernel_characterization
#print axioms nonspecial_trivial
#print axioms special_generator
#print axioms special_nonzero
#print axioms power_growth
#print axioms dominant_shift
end RibbonPowerRat54
