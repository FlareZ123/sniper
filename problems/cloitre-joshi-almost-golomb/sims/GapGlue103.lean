import Std
namespace GapGlue103
set_option maxHeartbeats 0

def Mono (f : Int → Int) : Prop := ∀ x y, x ≤ y → f x ≤ f y

theorem mono_of_steps (f : Int → Int) (h : ∀ t, f t ≤ f (t+1)) : Mono f := by
  intro x y hxy
  have hy : y = x + ((y-x).toNat : Int) := by omega
  rw [hy]
  generalize (y-x).toNat = k
  induction k with
  | zero => simp
  | succ k ih =>
    have e : x + ((k+1 : Nat) : Int) = x + (k : Int) + 1 := by omega
    rw [e]
    exact Int.le_trans ih (h _)

theorem tail_inverse (s R : Int) (hs : 0 ≤ s) (_hR : 0 ≤ R)
    (f g A B : Int → Int) (mf : Mono f)
    (fl : ∀ t, t ≤ -R → f t = B t)
    (fr : ∀ t, R ≤ t → f t = A t)
    (gl : ∀ t, t ≤ -R → g t = A t)
    (gr : ∀ t, R ≤ t → g t = B t)
    (ab : ∀ t, B (A t + A (t-s)) = t)
    (ba : ∀ t, A (B t + B (t-s)) = t)
    (finite : ∀ t, -R ≤ t → t ≤ R+s → g (f t + f (t-s)) = t)
    (left : f (-R) + f (-R-s) ≤ -R)
    (right : R ≤ f (R+s) + f R) : ∀ t, g (f t + f (t-s)) = t := by
  intro t
  by_cases hl : t < -R
  · have h1 := mf t (-R) (by omega)
    have h2 := mf (t-s) (-R-s) (by omega)
    have h3 : f t + f (t-s) ≤ -R := by omega
    rw [gl _ h3, fl t (by omega), fl (t-s) (by omega)]
    exact ba t
  by_cases hr : t > R+s
  · have h1 := mf (R+s) t (by omega)
    have h2 := mf R (t-s) (by omega)
    have h3 : R ≤ f t + f (t-s) := by omega
    rw [gr _ h3, fr t (by omega), fr (t-s) (by omega)]
    exact ab t
  · exact finite t (by omega) (by omega)

theorem low_block (s R L M K : Int) (hs : 0 ≤ s) (hM : M = 2*K)
    (a f g : Int → Int) (mf : Mono f)
    (inv : ∀ t, g (f t + f (t-s)) = t)
    (inp : ∀ n, L-R-s ≤ n → n < M-R → a n = K+f (n-L))
    (out : ∀ u, L+R ≤ u → u ≤ 2*L-R → a u = L+g (u-M))
    (lo : L+R ≤ M+f (-R)+f (-R-s))
    (hi : M+f (M-L-R-1)+f (M-L-R-1-s) ≤ 2*L-R)
    (n : Int) (hn1 : L-R ≤ n) (hn2 : n < M-R) : a (a n + a (n-s)) = n := by
  have e1 := inp n (by omega) hn2
  have e2 := inp (n-s) (by omega) (by omega)
  have l1 := mf (-R) (n-L) (by omega)
  have l2 := mf (-R-s) (n-s-L) (by omega)
  have u1 := mf (n-L) (M-L-R-1) (by omega)
  have u2 := mf (n-s-L) (M-L-R-1-s) (by omega)
  have eu : a n + a (n-s) = M+f (n-L)+f (n-L-s) := by
    rw [e1,e2]
    rw [show n-s-L = n-L-s by omega]
    omega
  rw [eu, out _ (by omega) (by omega)]
  have eq : M + f (n-L) + f (n-L-s) - M = f (n-L) + f (n-L-s) := by omega
  rw [eq, inv]
  omega

theorem high_block (s R L M : Int) (hs : 0 ≤ s)
    (a f g : Int → Int) (mg : Mono g)
    (inv : ∀ t, f (g t + g (t-s)) = t)
    (inp : ∀ n, M-R-s ≤ n → n < 2*L-R → a n = L+g (n-M))
    (out : ∀ u, M+R ≤ u → u ≤ 2*M-R → a u = M+f (u-2*L))
    (lo : M+R ≤ 2*L+g (-R)+g (-R-s))
    (hi : 2*L+g (2*L-M-R-1)+g (2*L-M-R-1-s) ≤ 2*M-R)
    (n : Int) (hn1 : M-R ≤ n) (hn2 : n < 2*L-R) : a (a n + a (n-s)) = n := by
  have e1 := inp n (by omega) hn2
  have e2 := inp (n-s) (by omega) (by omega)
  have l1 := mg (-R) (n-M) (by omega)
  have l2 := mg (-R-s) (n-s-M) (by omega)
  have u1 := mg (n-M) (2*L-M-R-1) (by omega)
  have u2 := mg (n-s-M) (2*L-M-R-1-s) (by omega)
  have eu : a n + a (n-s) = 2*L+g (n-M)+g (n-M-s) := by
    rw [e1,e2]
    rw [show n-s-M = n-M-s by omega]
    omega
  rw [eu, out _ (by omega) (by omega)]
  have eq : 2*L + g (n-M) + g (n-M-s) - 2*L = g (n-M) + g (n-M-s) := by omega
  rw [eq, inv]
  omega

theorem dyadic_cover (b : Nat) (hb : 0 < b) (n : Nat) (hn : b ≤ n) :
    ∃ k : Nat, b * 2^k ≤ n ∧ n < b * 2^(k+1) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n < 2*b
    · exact ⟨0, by simpa using hn, by simpa [Nat.mul_comm] using h⟩
    · have h2 : b ≤ n/2 := by omega
      have h3 : n/2 < n := by omega
      obtain ⟨k, hk1, hk2⟩ := ih (n/2) h3 h2
      refine ⟨k+1, ?_, ?_⟩
      · rw [Nat.pow_succ, ← Nat.mul_assoc]
        omega
      · rw [Nat.pow_succ 2 (k+1), ← Nat.mul_assoc]
        omega

#print axioms mono_of_steps
#print axioms tail_inverse
#print axioms low_block
#print axioms high_block
#print axioms dyadic_cover
end GapGlue103
