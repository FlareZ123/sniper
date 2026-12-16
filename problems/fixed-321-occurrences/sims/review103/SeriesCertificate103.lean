import LaurentCertificate103
import FiniteDifference103
namespace Fixed321Laurent103
open Agent48.Fixed321.Cluster (actualHistograms)

set_option maxHeartbeats 0
set_option maxRecDepth 8192

/-- Truncation modulo x^N, always represented by exactly N coefficients. -/
def trunc (N : Nat) (p : Poly) : Poly :=
  p.take N ++ List.replicate (N-p.length) 0

def smul (N : Nat) (p q : Poly) : Poly := trunc N (mul p q)
def sadd (N : Nat) (p q : Poly) : Poly := trunc N (add p q)

def spow (N : Nat) (p : Poly) : Nat → Poly
  | 0 => trunc N [1]
  | k+1 => smul N p (spow N p k)

def seval (N : Nat) (z : Poly) : Poly → Poly
  | [] => trunc N []
  | c::cs => sadd N [c] (smul N z (seval N z cs))

def catalan28 : Poly := [1, 1, 2, 5, 14, 42, 132, 429, 1430, 4862, 16796, 58786, 208012, 742900, 2674440, 9694845, 35357670, 129644790, 477638700, 1767263190, 6564120420, 24466267020, 91482563640, 343059613650, 1289904147324, 4861946401452, 18367353072152, 69533550916004]

def invC (N : Nat) (p : Poly) : Poly := trunc N (add [1] (shift 1 (scale (-1) p)))

/-- The first 28 coefficients satisfy C=1+x C², which determines each
coefficient uniquely by the preceding ones. -/
theorem catalan_checked : trunc 28 (add [1] (shift 1 (mul catalan28 catalan28))) = catalan28 := by decide

theorem inverse_checked : smul 28 catalan28 (invC 28 catalan28) = trunc 28 [1] := by decide

def countSeries (N r : Nat) (u : Poly) : Poly :=
  smul N (seval N (trunc N catalan28) u)
    (spow N (invC N catalan28) (2*r))

theorem count7_exact : countSeries 28 7 (result actualHistograms 7) = [0, 0, 0, 0, 0, 4, 32, 320, 2544, 17357, 107194, 616449, 3357324, 17513013, 88211386, 431654797, 2061823804, 9649284793, 44378608890, 201071580333, 899293238364, 3976973488739, 17414618917290, 75596105867595, 325646307292636, 1393246785700607, 5924704945526210, 25057649958362459] := by
  rw [U7_exact]
  decide

theorem count8_exact : countSeries 26 8 (result actualHistograms 8) = [0, 0, 0, 0, 0, 0, 24, 260, 2389, 18096, 120197, 730182, 4158993, 22555348, 117666162, 594734142, 2928042741, 14099059425, 66613246311, 309610759498, 1418664576445, 6419748595126, 28732550148622, 127348286412346, 559551599501744, 2439581886004399] := by
  rw [U8_exact]
  decide

/-- This ties the certified cluster recurrence to the exact finite
difference data; the combinatorial and formal-series correspondence is
the analytic proof, not an additional axiom. -/
theorem count8_normalization_data :
    (countSeries 26 8 (result actualHistograms 8)).drop 8 =
      Fixed321Arithmetic103.counts8 := by
  rw [count8_exact]
  decide

theorem no_degree16_from_cluster (coeff : List Int) (hlen : coeff.length ≤ 17)
    (h : ∀ i : Fin 18, Fixed321Arithmetic103.polynomial coeff 0 i *
        Fixed321Arithmetic103.fact (2*(i.val+8)-8) =
      ((countSeries 26 8 (result actualHistograms 8)).drop 8).getD i.val 0 *
        Fixed321Arithmetic103.fact (i.val+25) * Fixed321Arithmetic103.fact i.val) : False := by
  rw [count8_normalization_data] at h
  exact Fixed321Arithmetic103.no_degree16 coeff hlen h

/-- A7 is the numerator obtained after dividing the Lagrange coefficient
sum by the proposed factorial factor and multiplying by prod(n-j),
j=0,...,6. The proof of this rational identity is written separately. -/
def poleNumerator (n : Int) (u : Poly) : Int :=
  (List.range 22).foldl (fun s i =>
    let k : Int := Int.ofNat i-6
    let l := u.getD (i+8) 0
    s + l*k*((List.range i).map (fun j => 2*n+Int.ofNat j-6)).prod *
      ((List.range (21-i)).map (fun j => n+k+1+Int.ofNat j)).prod) 0

theorem pole5_checked : poleNumerator 5 (result actualHistograms 7) =
    194632160654131200000 := by rw [U7_exact]; decide
theorem pole6_checked : poleNumerator 6 (result actualHistograms 7) =
    9809460896968212480000 := by rw [U7_exact]; decide

#print axioms catalan_checked
#print axioms inverse_checked
#print axioms count7_exact
#print axioms count8_exact
#print axioms no_degree16_from_cluster
#print axioms pole5_checked
#print axioms pole6_checked
end Fixed321Laurent103
