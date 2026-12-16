import Lean

namespace CodeCodim4

-- All matrices are represented by their row bitmasks, with 4 columns.
def bit (x j : Nat) : Int := if x.testBit j then 1 else 0

def det2 (a b i j : Nat) : Int := bit a i * bit b j - bit a j * bit b i

def det3 (a b c i j k : Nat) : Int :=
  bit a i * det2 b c j k - bit a j * det2 b c i k + bit a k * det2 b c i j

def det4 (a b c d : Nat) : Int :=
  bit a 0 * det3 b c d 1 2 3 - bit a 1 * det3 b c d 0 2 3 +
  bit a 2 * det3 b c d 0 1 3 - bit a 3 * det3 b c d 0 1 2

def det3std (a b c : Nat) : Int := det3 a b c 0 1 2

def rows3 : List (Nat × Nat × Nat) :=
  (List.range 8).flatMap fun a => ((List.range 8).filter (a < ·)).flatMap fun b =>
    ((List.range 8).filter (b < ·)).map fun c => (a,b,c)

def rows4 : List (Nat × Nat × Nat × Nat) :=
  (List.range 16).flatMap fun a => ((List.range 16).filter (a < ·)).flatMap fun b =>
    ((List.range 16).filter (b < ·)).flatMap fun c =>
      ((List.range 16).filter (c < ·)).map fun d => (a,b,c,d)

def check3 (t : Nat × Nat × Nat) : Bool :=
  let (a,b,c) := t
  (det3std a b c).natAbs <= 2

def exceptional (a b c d : Nat) : Bool :=
  [(3,5,9,14), (3,6,10,13), (5,6,11,12), (7,9,10,12), (7,11,13,14)].contains (a,b,c,d)

def repair (a b c d x : Nat) : Bool :=
  x == 0 || x == a || x == b || x == c || x == d ||
  ([det4 x b c d,det4 a x c d,det4 a b x d,det4 a b c x].any fun v => v.natAbs == 1)

def check4 (t : Nat × Nat × Nat × Nat) : Bool :=
  let (a,b,c,d) := t
  let z := (det4 a b c d).natAbs
  (z <= 3) && ((z == 3) == exceptional a b c d) &&
    (z != 3 || (List.range 16).all (repair a b c d))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem small_det3_certificate : rows3.all check3 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem small_det4_certificate : rows4.all check4 = true := by decide

-- The rank-deficient configuration consists of three pair columns and
-- their containing triangle column, with the final row from the triple.
theorem triangle_repair : det4 9 10 12 15 = -2 := by decide

-- Parity of floor(t/2) is parity of the number of selected unordered pairs.
-- The product t(t-1) is even; we avoid a division-by-two cancellation premise.
theorem parity_step (s b : Nat) (h : s/2%2=b%2) : (s+2)/2%2=(b+2*s+1)%2 := by
  have h1 : (s+2)/2=s/2+1 := by omega
  have h2 : (b+2*s+1)%2=(b+1)%2 := by omega
  rw [h1,h2]
  rw [Nat.add_mod (s/2) 1 2, Nat.add_mod b 1 2, h]

theorem floor_pair_parity (t : Nat) : t/2%2 = (t*(t-1)/2)%2 := by
  -- A direct induction on two-step increments is enough.
  induction t using Nat.strongRecOn with
  | ind t ih =>
    by_cases ht : t < 2
    · have hsmall : t=0 ∨ t=1 := by omega
      rcases hsmall with rfl | rfl <;> decide
    · have hprev := ih (t-2) (by omega)
      have ht' : t=(t-2)+2 := by omega
      let s := t-2
      change s/2%2 = (s*(s-1)/2)%2 at hprev
      have htS : t=s+2 := by omega
      have he : t*(t-1)=s*(s-1)+4*s+2 := by
        by_cases hs : s=0
        · have : t=2 := by omega
          simp [this,hs]
        · have hs' : s=s-1+1 := by omega
          calc
            t*(t-1) = (s+2)*(s+1) := by congr 1 <;> omega
            _ = s*(s+1)+2*(s+1) := by rw [Nat.add_mul]
            _ = s*(s-1)+4*s+2 := by
              rw [show s+1=s-1+2 by omega, Nat.mul_add, Nat.mul_add]
              omega
      rw [he]
      have hdiv : (s*(s-1)+4*s+2)/2=s*(s-1)/2+2*s+1 := by omega
      rw [hdiv,htS]
      exact parity_step s (s*(s-1)/2) hprev

#print axioms small_det3_certificate
#print axioms small_det4_certificate
#print axioms triangle_repair
#print axioms floor_pair_parity
end CodeCodim4
