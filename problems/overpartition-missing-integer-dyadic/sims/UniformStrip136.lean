import Std

namespace UniformStrip136

def pref (s : Nat → Int) : Nat → Int
  | 0 => s 0
  | n+1 => pref s n + s (n+1)

def strip (s : Nat → Int) (c : Nat) := 2 * pref s c + s (c+1)

theorem even_top (s : Nat → Int) (c : Nat) (h : strip s c % 4 = 0) :
    s (c+1) % 2 = 0 := by
  unfold strip at h
  omega

theorem adjacent (s : Nat → Int) (c : Nat)
    (h₀ : strip s c % 4 = 0) (h₁ : strip s (c+1) % 4 = 0) :
    s (c+1) % 4 = s (c+2) % 4 := by
  have he₀ := even_top s c h₀
  have he₁ := even_top s (c+1) h₁
  unfold strip at h₀ h₁
  simp only [pref, Nat.add_assoc, Nat.reduceAdd] at h₁
  simp only [Nat.add_assoc, Nat.reduceAdd] at he₁
  omega

theorem vertical_stabilization (s : Nat → Int) (C : Nat)
    (h : ∀ c, C ≤ c → strip s c % 4 = 0) :
    ∀ k, s (C+1+k) % 4 = (-2 * pref s C) % 4 := by
  intro k
  induction k with
  | zero =>
    have h₀ := h C (Nat.le_refl C)
    unfold strip at h₀
    simp only [Nat.add_zero]
    omega
  | succ k ih =>
    have h₀ := h (C+k) (by omega)
    have h₁ := h (C+k+1) (by omega)
    have h₂ := adjacent s (C+k) h₀ h₁
    have e₁ : C+k+1 = C+1+k := by omega
    have e₂ : C+k+2 = C+1+(k+1) := by omega
    rw [e₁,e₂] at h₂
    exact h₂.symm.trans ih

def altFour (f : Nat → Int) (a : Nat) : Int :=
  f (a+1)-f a + (f (a+3)-f (a+2)) +
  (f (a+5)-f (a+4)) + (f (a+7)-f (a+6))

theorem horizontal_sum (f : Nat → Int) (a : Nat) :
    altFour f a + altFour f (a+1) = f (a+8)-f a := by
  simp only [altFour, Nat.add_assoc, Nat.reduceAdd]
  omega

theorem horizontal_stabilization (f : Nat → Int) (a : Nat)
    (hp : f (a+8) % 4 = f a % 4)
    (he : altFour f a % 2 = 0) :
    altFour f (a+1) % 4 = altFour f a % 4 := by
  have hs := horizontal_sum f a
  omega

-- The two exceptional b=1 Deuring quotients and their cancellation in
-- a vertically summed strip. For b=1,c>=2, the usual valuation >=5 applies.
theorem exceptions :
    (2^3-2:Nat)/3 = 2 ∧
    (2^15-2^5-2^3+2:Nat)/15 = 2182 ∧
    (2*2 + 2*2182:Nat)%8 = 0 ∧
    (2*2+2182:Nat)%8=2 := by decide

-- Anchor of the excess recurrence: F = -2 S modulo 8 on the top slice.
theorem anchored_excess (F S p : Int)
    (hs : S % 4 = (-2*p) % 4) (hf : F % 8 = (-2*S) % 8) :
    F % 8 = (4*p) % 8 := by omega

#print axioms even_top
#print axioms adjacent
#print axioms vertical_stabilization
#print axioms horizontal_sum
#print axioms horizontal_stabilization
#print axioms exceptions
#print axioms anchored_excess

end UniformStrip136

namespace UniformMixed136

-- The two cosets are independent of the chosen signed generator p.
def U (x : Nat) : Bool := x % 2 == 1
def K (x : Nat) : Bool := x % 8 == 1 || x % 8 == 3
def chi (x : Nat) : Int := if x % 4 == 1 then 1 else -1

def pSet : List Nat := [3,11,19,27]
def qSet : List Nat := [5,13,21,29]
def signedCycle (x p : Nat) : List (Nat × Int) :=
  (List.range 8).map (fun i => ((x*p^i)%32, (-1:Int)^i))
def fullCycle (x p q : Nat) : List (Nat × Int) :=
  signedCycle x p ++ signedCycle (x*q) p

def oddSigned (x : Nat) : List (Nat × Int) :=
  ((List.range 32).filter U).map (fun r => (r,chi x * chi r))

def sameSigned (a b : List (Nat × Int)) : Bool :=
  a.length == b.length && b.all (fun r => a.count r == b.count r)

def sameResidues (a b : List Nat) : Bool :=
  a.length == b.length && b.all (fun r => a.count r == b.count r)

def allFiniteCases : Bool :=
  ((List.range 32).filter U).all (fun x => pSet.all (fun p => qSet.all (fun q =>
    sameSigned (fullCycle x p q) (oddSigned x) &&
    sameResidues ((signedCycle x p).map Prod.fst)
      ((List.range 32).filter (fun r => U r && K r == K x)))))

-- All 16*4*4 finite unit-group cases are checked by the kernel.
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem group_cases : allFiniteCases = true := by decide

-- Once the signed sums of the two cosets cancel, their mixed difference
-- is independent of coset and sign; the common residue is even.
theorem common_bit (D D' P : Int)
    (ho : (D+D')%4=0) (hp : D%2=P%2) :
    (D'-D)%4 = (2*P)%4 := by omega

theorem sharp_nonzero : (1+3:Int)%4=0 ∧ (2*1:Int)%4=2 := by decide

-- Example of the large-prime exact-cofactor inversion.
theorem prime_cofactor (A K S : Int) (hA : A%4=K%4) :
    (A-S)%4=(K-S)%4 := by omega

theorem higher_prime_power (A B K : Int) (ha : A%4=K%4) (hb : B%4=K%4) :
    (A-B)%4=0 := by omega

#print axioms group_cases
#print axioms common_bit
#print axioms sharp_nonzero
#print axioms prime_cofactor
#print axioms higher_prime_power

end UniformMixed136
