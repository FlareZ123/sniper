import Std

/-! Finite carry and gap-sign checks for the near-binary block construction.
The real interval/compactness and asymptotic arguments are in the manuscript. -/
namespace NearBinarySharpCritic

def digit (b d : Nat) : Prop :=
  (d % 2 = 0 ∧ d + 2 ≤ b) ∨
  (d % 2 = 1 ∧ b ≤ d + 1 ∧ d + 3 ≤ 2*b)

def shifted (b d : Nat) : Prop :=
  digit b d ∨ ∃ e, digit b e ∧ d = e + b

-- The two translates of the mixed-radix block alphabet contain an
-- entire central string of consecutive digits (including both ends).
theorem central_digits (b d : Nat) (_hb : 4 ≤ b) (he : b % 2 = 0)
    (hl : b ≤ d + 1) (hu : d + 1 ≤ 2*b) : shifted b d := by
  unfold shifted digit
  by_cases hd : d % 2 = 0
  · right
    refine ⟨d-b, Or.inl ⟨?_, ?_⟩, ?_⟩
    all_goals omega
  · by_cases h : d + 3 ≤ 2*b
    · left
      exact Or.inr ⟨by omega, hl, h⟩
    · right
      refine ⟨d-b, Or.inr ⟨?_, ?_, ?_⟩, ?_⟩
      all_goals omega

-- A closed digit cylinder maps the bounding interval [0,2] into itself.
theorem digit_upper (b d : Nat) (_hb : 4 ≤ b) (h : digit b d) :
    d + 3 ≤ 2*b := by
  unfold digit at h
  omega

-- Integer-grid version of the central carry: for a grid with N units per
-- unit interval, choose consecutive central digits bracketing the residual
-- in [N,2N]. This checks the endpoint 2*b*N as well as interior cells.
theorem carry_cell (b N t : Nat) (hb : 4 ≤ b) (hN : 0 < N)
    (hl : b*N ≤ t) (hu : t ≤ 2*b*N) :
    ∃ d r : Nat, b ≤ d+1 ∧ d+2 ≤ 2*b ∧ N ≤ r ∧ r ≤ 2*N ∧ t = d*N+r := by
  let q := t / N
  let u := t % N
  have hdiv : q*N + u = t := by
    dsimp [q, u]
    simpa [Nat.mul_comm] using Nat.div_add_mod t N
  have hum : u < N := Nat.mod_lt _ hN
  have hqlo : b ≤ q := (Nat.le_div_iff_mul_le hN).2 hl
  have hqhi : q ≤ 2*b := by
    apply Nat.le_of_mul_le_mul_right (c := N) _ hN
    exact Nat.le_trans (Nat.div_mul_le_self t N) hu
  by_cases htop : q = 2*b
  · have hzero : u = 0 := by
      rw [htop] at hdiv
      omega
    refine ⟨q-2, 2*N, ?_, ?_, by omega, by omega, ?_⟩
    · omega
    · omega
    · have hqe : q-2+2 = q := by omega
      have hm := congrArg (fun x : Nat => x*N) hqe
      rw [Nat.add_mul] at hm
      omega
  · refine ⟨q-1, N+u, ?_, ?_, by omega, by omega, ?_⟩
    · omega
    · omega
    · have hqe : q-1+1 = q := by omega
      have hm := congrArg (fun x : Nat => x*N) hqe
      rw [Nat.add_mul, Nat.one_mul] at hm
      omega

-- Finite consequence of the invariant H union (H+1) contains [1,2]:
-- after applying a block (and its unit translate), any grid point in
-- [bN,2bN] has a witness using one of its two consecutive central digits.
theorem carry_grid (b N t : Nat) (P : Nat → Prop)
    (hb : 4 ≤ b) (he : b % 2 = 0) (hN : 0 < N)
    (hl : b*N ≤ t) (hu : t ≤ 2*b*N)
    (hP : ∀ r, N ≤ r → r ≤ 2*N → P r ∨ ∃ z, P z ∧ r = z+N) :
    ∃ e z, shifted b e ∧ P z ∧ t = e*N+z := by
  obtain ⟨d,r,hdlo,hdhi,hrlo,hrhi,hr⟩ := carry_cell b N t hb hN hl hu
  rcases hP r hrlo hrhi with h | ⟨z,hz,hzr⟩
  · exact ⟨d,r,central_digits b d hb he hdlo (by omega),h,hr⟩
  · refine ⟨d+1,z,central_digits b (d+1) hb he (by omega) (by omega),hz,?_⟩
    rw [hr,hzr,Nat.add_mul,Nat.one_mul]
    omega

-- The unshifted alphabet itself has the central adjacent pair, yielding
-- an actual interval in the achievement set, not just in its two translates.
theorem bridge_digits (b : Nat) (hb : 4 ≤ b) (he : b % 2 = 0) :
    digit b (b-2) ∧ digit b (b-1) := by
  unfold digit
  constructor
  · left
    omega
  · right
    omega

theorem bridge_grid (b N t : Nat) (P : Nat → Prop)
    (hb : 4 ≤ b) (he : b % 2 = 0) (hN : 0 < N)
    (hl : (b-1)*N ≤ t) (hu : t ≤ b*N)
    (hP : ∀ r, N ≤ r → r ≤ 2*N → P r ∨ ∃ z, P z ∧ r = z+N) :
    ∃ e z, digit b e ∧ P z ∧ t = e*N+z := by
  let r := t-(b-2)*N
  have h1 : (b-2)*N+N = (b-1)*N := by
    have h : b-2+1 = b-1 := by omega
    have hm := congrArg (fun x : Nat => x*N) h
    rw [Nat.add_mul, Nat.one_mul] at hm
    exact hm
  have h2 : (b-2)*N+2*N = b*N := by
    rw [← Nat.add_mul]
    congr 1
    omega
  have hrlo : N ≤ r := by omega
  have hrhi : r ≤ 2*N := by omega
  have hr : t = (b-2)*N+r := by omega
  rcases hP r hrlo hrhi with h | ⟨z,hz,hzr⟩
  · exact ⟨b-2,r,(bridge_digits b hb he).1,h,hr⟩
  · refine ⟨b-1,z,(bridge_digits b hb he).2,hz,?_⟩
    omega

-- Sign of the gap at a block start, after scaling by the current deficit.
theorem negative_start (deficit future : Int) (hp : 0 < deficit)
    (_hfuture : 0 ≤ future) (hbound : 3*future ≤ deficit) :
    future-deficit < 0 := by omega

-- The normalized estimate on a nonstart is the tail deficit itself.
theorem positive_nonstart (next later : Int) (hn : 0 < next)
    (hl : 0 ≤ later) (hb : 3*later ≤ next) :
    0 < next+later ∧ next ≤ next+later ∧ 3*(next+later) ≤ 4*next := by omega

end NearBinarySharpCritic

#print axioms NearBinarySharpCritic.central_digits
#print axioms NearBinarySharpCritic.digit_upper
#print axioms NearBinarySharpCritic.carry_cell
#print axioms NearBinarySharpCritic.carry_grid
#print axioms NearBinarySharpCritic.bridge_digits
#print axioms NearBinarySharpCritic.bridge_grid
#print axioms NearBinarySharpCritic.negative_start
#print axioms NearBinarySharpCritic.positive_nonstart
