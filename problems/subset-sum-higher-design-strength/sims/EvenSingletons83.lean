import Lean

namespace EvenSingletons83

-- All natural numbers: N=n/2, T=|H[3]|, q=|H[2]|, P=|H_2|.
-- An error budget E<N-4 guarantees N-2-E>2.
theorem orderTwoDominance (N E : Nat) (h : E + 4 < N) : 2 < N - 2 - E := by omega

-- A C2 factor, except when the odd part is elementary ternary and P=2.
theorem splitInvolution (N T : Nat) (hN : 36 <= N) (hT : 2*T <= N) :
    T + 3 < N := by omega

-- A C4 factor and no C2 factor: q<=n/8=N/4, T<=n/4=N/2.
theorem heightOne (N q T : Nat) (hN : 36 <= N) (hq : 4*q <= N) (hT : 2*T <= N) :
    q + T + 3 < N := by omega

-- All 2-primary cyclic factors have size at least 8, rank one.
theorem heightTwoRankOne (N T : Nat) (hN : 36 <= N) (hT : 4*T <= N) :
    2 + 4 + T + 3 < N := by omega

-- All factors have size >=8, rank >=2; q>=4, q^3<=P=2*A.
theorem squareSlack (q : Nat) (hq : 4 <= q) : q + 6 <= q*q := by
  have h : 4*q <= q*q := Nat.mul_le_mul_right q hq
  omega

theorem heightTwoRankMany (N A M q T : Nat) (hq : 4 <= q)
    (hP : q*q*q <= 2*A) (hM : 1 <= M) (hA : 1 <= A)
    (hN : N = A*M) (hT : T <= M) : q + q*q + T + 3 < N := by
  have hp : (q*q)*4 <= (q*q)*q := Nat.mul_le_mul_left (q*q) hq
  have hs := squareSlack q hq
  have hgap : q + q*q + 6 <= A := by omega
  have hmul : A + M <= N + 1 := by
    have h : (A-1)*1 <= (A-1)*M := Nat.mul_le_mul_left (A-1) hM
    rw [Nat.mul_one, Nat.sub_mul, Nat.one_mul] at h
    omega
  omega

-- Three-block singleton counts: the low-coset correction must cover the whole
-- coset, but proper ternary torsion accounts for at most half of it.
theorem tripleCoverage (N T : Nat) (hN : 36 <= N) (hT : 2*T <= N) :
    T + 3 < N - 1 := by omega

-- The square-root bound q<=n/8 follows from q*q<=n, n>=72.
theorem squareRootLinear (n q : Nat) (hn : 72 <= n) (hq : q*q <= n) :
    8*q <= n := by
  by_cases h : q <= 9
  · omega
  · have hh : 8*q <= q*q := Nat.mul_le_mul_right q (by omega)
    omega

#print axioms orderTwoDominance
#print axioms splitInvolution
#print axioms heightOne
#print axioms heightTwoRankOne
#print axioms squareSlack
#print axioms heightTwoRankMany
#print axioms tripleCoverage
#print axioms squareRootLinear

end EvenSingletons83
