import Std
namespace Q12A21Noncentral

-- All p-powers <= m are visited: on the domain m<71*68<2^13.
def partPow (p m r : Nat) : Nat → Nat → Nat
  | 0, _ => 1
  | f+1, x => if x>m then 1 else
    (if m/x > r/x+(m-r)/x then p else 1) * partPow p m r f (p*x)

def primaryPart (p m r : Nat) : Nat := partPow p m r 13 p

def smallPrimes : List Nat := [2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67]
def torsionPart (m r q : Nat) : Nat :=
  smallPrimes.foldl (fun T p => if q%p=0 then T*primaryPart p m r else T) 1

def fallProd (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => n*fallProd (n-1) k

def riseProd (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => n*riseProd (n+1) k

def prefixPass (n d : Nat) : Nat → Nat → Nat → Bool
  | 0, A, B => A≤B
  | k+1, A, B => decide (A≤B) && prefixPass (n-1) (d+1) k (A*n) (B*d)

theorem prefix_sound (n d k A B : Nat)
    (H : ∀ j, j≤k → A*fallProd n j ≤ B*riseProd d j) :
    prefixPass n d k A B = true := by
  induction k generalizing n d A B with
  | zero =>
    have h := H 0 (by omega)
    simpa [prefixPass,fallProd,riseProd] using h
  | succ k ih =>
    simp only [prefixPass,Bool.and_eq_true,decide_eq_true_eq]
    constructor
    · simpa [fallProd,riseProd] using H 0 (by omega)
    · apply ih
      intro j hj
      simpa [fallProd,riseProd,Nat.mul_assoc] using H (j+1) (by omega)

def matchPass (m r t T : Nat) : Bool := prefixPass (m-t) (t+1) (r-t) (t+1) ((r+1)*T)

def matchNecessary (m r t T : Nat) : Prop :=
  ∀ j, j≤r-t → (t+1)*fallProd (m-t) j ≤ (r+1)*T*riseProd (t+1) j

def layerK (m r : Nat) : Nat :=
  let den := (r+1)*(r+2)
  ((m-r)*(m-r-1)+den-1)/den

def plotkinNecessary (m r : Nat) : Prop :=
  let w := r+2
  let K := layerK m r
  let b := K*w/m
  let u := K*w%m
  (m<3*(r+1) → K≤2) ∧
  K*w*w ≤ m*(r+1)+K*m ∧
  m*b*(b-1)+2*b*u ≤ K*(K-1)

def plotkinPass (m r : Nat) : Bool :=
  let w := r+2
  let K := layerK m r
  let b := K*w/m
  let u := K*w%m
  decide (m≥3*(r+1) ∨ K≤2) &&
  decide (K*w*w ≤ m*(r+1)+K*m) &&
  decide (m*b*(b-1)+2*b*u ≤ K*(K-1))

theorem plotkin_sound {m r : Nat} (H : plotkinNecessary m r) : plotkinPass m r = true := by
  dsimp [plotkinNecessary] at H
  unfold plotkinPass
  simp only [Bool.and_eq_true,decide_eq_true_eq]
  exact ⟨⟨by omega,H.2.1⟩,H.2.2⟩

-- If a non-3 prime divides both q and N we may use the stronger singleton cap 2.
def edgeCap (m r q : Nat) : Nat :=
  if smallPrimes.any (fun p => decide (p≠3 ∧ q%p=0 ∧ primaryPart p m r>1)) then 2 else 3

-- Closed-form rational lower bound on mean overlap, cleared of denominators.
def overlapNecessary (m r q t : Nat) : Prop :=
  let D := r/2+1
  let s := m/2
  let A := r*(m-r)
  let B := s*(m-s)
  let M := m*(m-1)
  let e := edgeCap m r q
  D*M*B*B*(r+1) ≤ (r-t)*(r+1+2*t)*M*B*B +
    (r+1)*(e*(D-1)*A*B*B+(M-e*B)*(D-2)*A*A)

def overlapPass (m r q t : Nat) : Bool :=
  let D := r/2+1
  let s := m/2
  let A := r*(m-r)
  let B := s*(m-s)
  let M := m*(m-1)
  let e := edgeCap m r q
  decide (D*M*B*B*(r+1) ≤ (r-t)*(r+1+2*t)*M*B*B +
    (r+1)*(e*(D-1)*A*B*B+(M-e*B)*(D-2)*A*A))

def deficitPass (m r q t T : Nat) : Bool :=
  if t=r then T=1 else decide (T>1) && overlapPass m r q t

def deficitNecessary (m r q t T : Nat) : Prop :=
  (t=r → T=1) ∧ (t≠r → T>1 ∧ overlapNecessary m r q t)

theorem deficit_sound {m r q t T : Nat} (H : deficitNecessary m r q t T) :
    deficitPass m r q t T = true := by
  unfold deficitPass
  split <;> rename_i hh
  · simpa using H.1 hh
  · have h := H.2 hh
    simp [h.1,overlapPass]
    exact h.2

-- The largest-factor search is only a witness generator. Every proposed
-- rejection independently verifies primality and the exact nonresonance data.
def stripFactor (p : Nat) : Nat → Nat → Nat
  | 0, n => n
  | f+1, n => if n%p=0 then stripFactor p f (n/p) else n

def largestFactorLoop : Nat → Nat → Nat → Nat → Nat
  | 0, _, n, last => max n last
  | f+1, d, n, last =>
    if n≤1 then last else if d*d>n then n else
    if n%d=0 then largestFactorLoop f (d+1) (stripFactor d 13 n) d
    else largestFactorLoop f (d+1) n last

def largestFactor (n : Nat) : Nat := largestFactorLoop 70 2 n 1

def TrialPrime (p : Nat) : Prop :=
  2≤p ∧ ∀ d, 2≤d → d*d≤p → p%d≠0

def primeWitness (p : Nat) : Bool :=
  decide (2≤p ∧ p≤4756) && (List.range' 2 68).all (fun d => decide (d*d>p ∨ p%d≠0))

theorem prime_witness_sound {p : Nat} (H : primeWitness p = true) : TrialPrime p := by
  unfold primeWitness at H
  simp only [Bool.and_eq_true,decide_eq_true_eq] at H
  refine ⟨H.1.1,?_⟩
  intro d hd hsq
  have h69 : d<70 := by
    by_cases ht : d<70
    · exact ht
    · have H70 : 70≤d := by omega
      have hm : 70*70≤d*d := Nat.mul_le_mul H70 H70
      omega
  have hm : d ∈ List.range' 2 68 := List.mem_range'_1.mpr (by omega)
  have E := List.all_eq_true.mp H.2 d hm
  simp only [decide_eq_true_eq] at E
  omega

def primeReject (m r q j p : Nat) : Bool :=
  decide (1≤j ∧ j<r ∧ p>r ∧ (m-j)%p=0 ∧ (m-j)%(p*p)≠0 ∧ (p-q%p)^j%p≠1)
  && primeWitness p

def saturatedNecessary (m r q : Nat) : Prop :=
  ∀ j p, 1≤j → j<r → p>r → TrialPrime p → (m-j)%p=0 → (m-j)%(p*p)≠0 → (p-q%p)^j%p=1

def saturatedPass (m r q : Nat) : Bool :=
  (List.range' 1 (r-1)).all (fun j => !(primeReject m r q j (largestFactor (m-j))))

theorem saturated_sound {m r q : Nat} (H : saturatedNecessary m r q) : saturatedPass m r q = true := by
  apply List.all_eq_true.mpr
  intro j hj
  cases hR : primeReject m r q j (largestFactor (m-j)) with
  | false => rfl
  | true =>
    unfold primeReject at hR
    simp only [Bool.and_eq_true,decide_eq_true_eq] at hR
    obtain ⟨⟨h1,h2,h3,h4,h5,h6⟩,h7⟩ := hR
    exact False.elim (h6 (H j _ h1 h2 h3 (prime_witness_sound h7) h4 h5))

-- Signed Krawtchouk coefficient scaled by k!: P_0=1, P_1=x.
def parityRec (m : Nat) (x : Int) : Nat → Nat → Int → Int → Int
  | 0, _, _, b => b
  | f+1, k, a, b => parityRec m x f (k+1) b (x*b-(k:Int)*((m-k+1:Nat):Int)*a)

def parityPoly (m r b : Nat) : Int :=
  let x := (m:Int)-2*(b:Int)
  if r=0 then 1 else parityRec m x (r-1) 1 1 x

def parityPass (m r : Nat) : Bool :=
  if primaryPart 2 m r=1 then true else
    (List.range (m+1)).any (fun b => decide (parityPoly m r b=0))

def parityNecessary (m r : Nat) : Prop :=
  primaryPart 2 m r≠1 → ∃ b, b≤m ∧ parityPoly m r b=0

theorem parity_sound {m r : Nat} (H : parityNecessary m r) : parityPass m r = true := by
  unfold parityPass
  split <;> rename_i hh
  · rfl
  · obtain ⟨b,hb,hp⟩ := H hh
    apply List.any_eq_true.mpr
    exact ⟨b,List.mem_range.mpr (by omega),by simp [hp]⟩

-- Precisely the arithmetic necessary conditions used by the finite exclusion.
def Necessary (m r : Nat) : Prop :=
  let q := m/(r+1)
  let t := m%(r+1)
  let T := torsionPart m r q
  matchNecessary m r t T ∧ plotkinNecessary m r ∧ deficitNecessary m r q t T ∧
  (t=r → saturatedNecessary m r q) ∧ parityNecessary m r

def feasible (m r : Nat) : Bool :=
  let q := m/(r+1)
  let t := m%(r+1)
  let T := torsionPart m r q
  matchPass m r t T && plotkinPass m r && deficitPass m r q t T &&
    (if t=r then saturatedPass m r q else true) && parityPass m r

theorem feasible_sound {m r : Nat} (H : Necessary m r) : feasible m r = true := by
  unfold Necessary at H
  unfold feasible
  simp only [Bool.and_eq_true]
  exact ⟨⟨⟨⟨prefix_sound _ _ _ _ _ H.1,plotkin_sound H.2.1⟩,
    deficit_sound H.2.2.1⟩,by split <;> rename_i hh; exact saturated_sound (H.2.2.2.1 hh); rfl⟩,
    parity_sound H.2.2.2.2⟩

def checkRow (r : Nat) : Bool :=
  (List.range' (2*r+2) (71*r-(2*r+2))).all (fun m => !(feasible m r))

theorem row_impossible {m r : Nat} (H : checkRow r = true) (lo : 2*r+2≤m) (hi : m<71*r)
    (N : Necessary m r) : False := by
  have hm : m ∈ List.range' (2*r+2) (71*r-(2*r+2)) := List.mem_range'_1.mpr (by omega)
  have E := List.all_eq_true.mp H m hm
  change (!(feasible m r)) = true at E
  rw [feasible_sound N] at E
  simp at E

def RowOK (lo hi : Nat) : Prop := ∀ r, lo≤r → r<hi → checkRow r=true

theorem row_single {n : Nat} (H : checkRow n=true) : RowOK n (n+1) := by
  intro r lo hi
  have e : r=n := by omega
  simpa [e] using H

theorem row_join {lo mid hi : Nat} (a : RowOK lo mid) (b : RowOK mid hi) : RowOK lo hi := by
  intro r hlo hhi
  by_cases H : r<mid
  · exact a r hlo H
  · exact b r (by omega) hhi

#print axioms prefix_sound
#print axioms plotkin_sound
#print axioms deficit_sound
#print axioms prime_witness_sound
#print axioms saturated_sound
#print axioms feasible_sound
#print axioms row_impossible
end Q12A21Noncentral
