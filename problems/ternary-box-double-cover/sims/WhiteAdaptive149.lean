import Std

/-! A finite arithmetic certificate for arbitrary variable-dimension White
lifts. Only the two structural inputs S+c>=2^j+1 and S<=2*j+1 are assumed.
The state stores scale=2^dimension and excess=count-scale. -/
namespace WhiteAdaptive149

theorem scalar_step (B K d j L E Y c δ : Nat)
    (hInv : B*L ≤ K*E + 2*d*L)
    (hδ : 1 ≤ δ)
    (hGap : B*(Y-c) ≤ K + 2*j*Y) :
    B*(Y*L) ≤ K*(c*E+δ*L) + 2*(d+j)*(Y*L) := by
  by_cases hc : Y ≤ c
  · have h1 : Y*(K*E) ≤ K*(c*E+δ*L) := by
      calc
        Y*(K*E) = K*(Y*E) := by ac_rfl
        _ ≤ K*(c*E) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hc)
        _ ≤ K*(c*E+δ*L) := Nat.mul_le_mul_left _ (Nat.le_add_right _ _)
    have h2 : Y*(2*d*L) ≤ 2*(d+j)*(Y*L) := by
      calc
        Y*(2*d*L) = (2*d)*(Y*L) := by ac_rfl
        _ ≤ _ := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (Nat.le_add_right _ _))
    calc
      B*(Y*L) = Y*(B*L) := by ac_rfl
      _ ≤ Y*(K*E+2*d*L) := Nat.mul_le_mul_left _ hInv
      _ = Y*(K*E)+Y*(2*d*L) := Nat.mul_add _ _ _
      _ ≤ _ := Nat.add_le_add h1 h2
  · let g := Y-c
    have hY : Y=c+g := (Nat.add_sub_of_le (by omega : c ≤ Y)).symm
    have hK : K ≤ K*δ := by
      simpa using Nat.mul_le_mul_left K hδ
    have hg : B*g ≤ K*δ+2*d*g+2*j*Y := by
      change B*(Y-c) ≤ K*δ+2*d*(Y-c)+2*j*Y
      omega
    calc
      B*(Y*L) = c*(B*L)+(B*g)*L := by
        rw [hY]
        simp only [Nat.mul_add, Nat.add_mul]
        ac_rfl
      _ ≤ c*(K*E+2*d*L)+(K*δ+2*d*g+2*j*Y)*L :=
        Nat.add_le_add (Nat.mul_le_mul_left c hInv) (Nat.mul_le_mul_right L hg)
      _ = K*(c*E+δ*L)+2*(d+j)*(Y*L) := by
        rw [hY]
        simp only [Nat.mul_add, Nat.add_mul]
        ac_rfl

structure Step where
  j : Nat
  S : Nat
  c : Nat

def Valid (s : Step) : Prop :=
  0 < s.j ∧ 2^s.j+1 ≤ s.S+s.c ∧ s.S ≤ 2*s.j+1

structure State where
  d : Nat
  scale : Nat
  excess : Nat

def advance (s : Step) (x : State) : State :=
  ⟨x.d+s.j, 2^s.j*x.scale,
    s.c*x.excess + (s.S+s.c-2^s.j)*x.scale⟩

def Inv (J : Nat) (x : State) : Prop :=
  x.scale=2^x.d ∧
  2^J*x.scale ≤ (2*J*2^J)*x.excess + 2*x.d*x.scale

theorem gap_bound (J : Nat) (s : Step) (h : Valid s) :
    2^J*(2^s.j-s.c) ≤ (2*J*2^J)+2*s.j*2^s.j := by
  obtain ⟨_, hw, hs⟩ := h
  have hg : 2^s.j-s.c ≤ 2*s.j := by omega
  by_cases hsmall : s.j ≤ J
  · have h' : 2^J*(2^s.j-s.c) ≤ 2^J*(2*J) :=
      Nat.mul_le_mul_left _ (by omega)
    rw [Nat.mul_comm (2^J) (2*J)] at h'
    omega
  · have hpow : 2^J ≤ 2^s.j :=
      Nat.pow_le_pow_right (by decide : 0 < 2) (by omega)
    calc
      2^J*(2^s.j-s.c) ≤ 2^s.j*(2*s.j) := Nat.mul_le_mul hpow hg
      _ = 2*s.j*2^s.j := by ac_rfl
      _ ≤ _ := Nat.le_add_left _ _

theorem advance_inv (J : Nat) (s : Step) (x : State)
    (hs : Valid s) (hx : Inv J x) : Inv J (advance s x) := by
  obtain ⟨hscale, hInv⟩ := hx
  constructor
  · simp only [advance]
    rw [hscale, Nat.pow_add, Nat.mul_comm]
  · have hδ : 1 ≤ s.S+s.c-2^s.j := by
      have := hs.2.1
      omega
    exact scalar_step (2^J) (2*J*2^J) x.d s.j x.scale x.excess
      (2^s.j) s.c (s.S+s.c-2^s.j) hInv hδ (gap_bound J s hs)

-- Verify that scale+excess is exactly the box count in the construction,
-- including the truncation in the integer representation of the excess.
theorem advance_count (s : Step) (x : State) (hs : Valid s) :
    (advance s x).scale+(advance s x).excess =
      s.S*x.scale+s.c*(x.scale+x.excess) := by
  let Y := 2^s.j
  let δ := s.S+s.c-Y
  have heq : Y+δ=s.S+s.c := Nat.add_sub_of_le (by have := hs.2.1; omega)
  change Y*x.scale+(s.c*x.excess+δ*x.scale) = _
  calc
    _ = (Y+δ)*x.scale+s.c*x.excess := by rw [Nat.add_mul]; ac_rfl
    _ = _ := by rw [heq]; simp only [Nat.add_mul, Nat.mul_add]; ac_rfl

def run : List Step → State → State
  | [], x => x
  | s::ss, x => run ss (advance s x)

theorem run_inv (J : Nat) (ss : List Step) (x : State)
    (hs : ∀ s ∈ ss, Valid s) (hx : Inv J x) : Inv J (run ss x) := by
  induction ss generalizing x with
  | nil => exact hx
  | cons s ss ih =>
    apply ih
    · intro t ht
      exact hs t (by simp [ht])
    · exact advance_inv J s x (hs s (by simp)) hx

theorem initial_inv (J : Nat) (hJ : 1 ≤ J) :
    Inv J ⟨0,1,1⟩ := by
  constructor
  · rfl
  · simp only [Nat.mul_one]
    have h : 1 ≤ 2*J := by omega
    have hm := Nat.mul_le_mul_right (2^J) h
    simpa using hm

-- From the two-occurrence dimension-zero cover, every finite sequence
-- of allowable lifts obeys the bound, simultaneously for every J>=1.
theorem adaptive_lower (J : Nat) (hJ : 1 ≤ J) (ss : List Step)
    (hs : ∀ s ∈ ss, Valid s) :
    let x := run ss ⟨0,1,1⟩
    2^J*2^x.d ≤ (2*J*2^J)*x.excess+2*x.d*2^x.d := by
  dsimp only
  have h := run_inv J ss ⟨0,1,1⟩ hs (initial_inv J hJ)
  rw [← h.1]
  exact h.2

-- The same invariant holds from any fixed base of positive excess.
-- Choosing J sufficiently large guarantees the initial inequality.
theorem adaptive_from_base (J : Nat) (ss : List Step) (x0 : State)
    (hs : ∀ s ∈ ss, Valid s) (hscale : x0.scale=2^x0.d)
    (hbase : x0.scale ≤ 2*J*x0.excess) :
    let x := run ss x0
    2^J*2^x.d ≤ (2*J*2^J)*x.excess+2*x.d*2^x.d := by
  have hInv : Inv J x0 := by
    refine ⟨hscale, ?_⟩
    calc
      2^J*x0.scale ≤ 2^J*(2*J*x0.excess) := Nat.mul_le_mul_left _ hbase
      _ = (2*J*2^J)*x0.excess := by ac_rfl
      _ ≤ _ := Nat.le_add_right _ _
  dsimp only
  have h := run_inv J ss x0 hs hInv
  rw [← h.1]
  exact h.2

#print axioms scalar_step
#print axioms gap_bound
#print axioms advance_inv
#print axioms advance_count
#print axioms run_inv
#print axioms adaptive_lower
#print axioms adaptive_from_base

end WhiteAdaptive149
