import Std
namespace BiasRigidity33

-- A finite weighted prefix sum, and cumulative counts starting from a.
def eval (q : Rat) : List Rat -> Rat
  | [] => 0
  | x :: xs => x + q * eval q xs

def cumul (a : Rat) : List Rat -> List Rat
  | [] => []
  | x :: xs => (a+x) :: cumul (a+x) xs

-- Abel summation, including the terminal correction.
theorem abel (q a : Rat) (ns : List Rat) :
    (1-q)*eval q (cumul a ns) + q^ns.length*(a+ns.sum) = a+eval q ns := by
  induction ns generalizing a with
  | nil => simp [eval,cumul]; grind
  | cons x xs ih =>
    simp only [cumul,eval,List.length_cons,List.sum_cons]
    have h := ih (a+x)
    rw [Rat.pow_succ]
    grind

-- After clearing a positive common denominator, the finite sum of tilted
-- expectations cannot be both large and bounded by the renewal series.
theorem transfer_contradiction (T M U V W D E : Nat)
    (hU : U <= M) (hV : V <= M) (hW : W <= M)
    (hD : E <= D) (hbig : 2*M*E + 2*M*M < T*E)
    (hseries : T*D <= 2*U*D+2*V*W) : False := by
  have hw : V*W <= M*M := Nat.mul_le_mul hV hW
  have hu : U*D <= M*D := Nat.mul_le_mul_right _ hU
  have ht : T*E <= T*D := Nat.mul_le_mul_left _ hD
  -- First isolate the positive excess T-2M, then reduce D to E.
  have he : 2*M <= T := by
    by_cases hn : 2*M <= T
    · exact hn
    · have hl : T <= 2*M := by omega
      have hle := Nat.mul_le_mul_right E hl
      omega
  have hh : T*D <= (2*M)*D+2*M*M := by
    have h1 : 2*U*D <= 2*M*D := by
      simpa [Nat.mul_assoc] using Nat.mul_le_mul_left 2 hu
    have h2 : 2*V*W <= 2*M*M := by
      rw [Nat.mul_assoc, Nat.mul_assoc]
      exact Nat.mul_le_mul_left 2 hw
    omega
  have hsub : (T-2*M)*D <= 2*M*M := by
    rw [Nat.mul_sub_right_distrib]
    omega
  have hsub2 : (T-2*M)*E <= (T-2*M)*D := Nat.mul_le_mul_left _ hD
  have hgt : 2*M*M < (T-2*M)*E := by
    rw [Nat.mul_sub_right_distrib]
    omega
  omega

-- General length growth bound for polynomial per-rank cumulative counts:
-- at most L+1 ranks, each with a common upper bound M(L).
theorem sum_le_uniform (xs : List Nat) (M : Nat)
    (h : ∀ x ∈ xs, x <= M) : xs.sum <= xs.length*M := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x <= M := h x (by simp)
    have ht : ∀ y ∈ xs, y <= M := fun y hy => h y (by simp [hy])
    have hb := ih ht
    simp [Nat.succ_mul]
    omega

#print axioms abel
#print axioms transfer_contradiction
#print axioms sum_le_uniform
end BiasRigidity33
