import Std

namespace Klein37

def L : Nat → Nat
  | 0 => 0
  | 1 => 0
  | 2 => 1
  | 3 => 2
  | 4 => 5
  | 5 => 6
  | 6 => 9
  | n+7 => L n + 4*n + 12

theorem L_add7 (n : Nat) : L (n+7) = L n + 4*n + 12 := by rfl

structure Shift where
  j : Nat
  a : Nat
  b : Nat
  cs : List Int
  deriving DecidableEq, Repr

def shifts : List Shift := [
  ⟨1,1,1,[1]⟩, ⟨2,2,3,[-2,-1]⟩, ⟨3,2,4,[-1,1]⟩,
  ⟨4,3,8,[1,1,-1]⟩, ⟨5,3,9,[-1,-2]⟩, ⟨6,4,14,[1,3,1]⟩,
  ⟨7,4,16,[1,1]⟩, ⟨8,5,23,[-1,-3,-1]⟩, ⟨10,6,33,[1,-1,-1]⟩,
  ⟨12,7,45,[1,2]⟩, ⟨14,8,59,[-1]⟩]

def others : List Shift := shifts.filter (fun s => s.j != 7 && s.j != 14)

theorem others_bounds : ∀ s ∈ others, s.j ≤ 14 ∧ 4*s.j ≤ 7*s.a := by decide

theorem base_gaps : ∀ n : Fin 7, ∀ s ∈ others,
  s.b + L (19+n.val) + 2 ≤ s.a*(19+n.val) + L (19+n.val-s.j) := by decide

theorem gap (n : Nat) (hn : 19 ≤ n) (s : Shift) (hs : s ∈ others) :
  s.b + L n + 2 ≤ s.a*n + L (n-s.j) := by
  obtain ⟨hj,ha⟩ := others_bounds s hs
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n < 26
    · have hfin : n-19 < 7 := by omega
      have hh := base_gaps ⟨n-19,hfin⟩ s hs
      have he : 19+(n-19) = n := by omega
      simpa only [he] using hh
    · let m := n-7
      have hm : 19 ≤ m := by omega
      have hmn : m < n := by omega
      have hh := ih m hmn hm
      have hn7 : n = m+7 := by omega
      have hmj : s.j ≤ m := by omega
      have hnj : n-s.j = (m-s.j)+7 := by omega
      rw [hn7, L_add7, show m+7-s.j=(m-s.j)+7 by omega, L_add7]
      rw [Nat.mul_add]
      omega

theorem crit7 (n : Nat) (hn : 7 ≤ n) :
  L n = L (n-7) + (4*n-16) := by
  have h : n = n-7+7 := by omega
  have hl : L n = L (n-7)+4*(n-7)+12 := (congrArg L h).trans (L_add7 (n-7))
  omega

theorem crit14 (n : Nat) (hn : 14 ≤ n) :
  L n + 1 = L (n-14) + (8*n-59) := by
  have h := crit7 n (by omega)
  have h' := crit7 (n-7) (by omega)
  have he : n-7-7=n-14 := by omega
  rw [he] at h'
  omega

def Near (q z : Int) (l : Nat) (c d : Int) : Prop :=
  ∃ w : Int, z = q^l * (c + q*d + q^2*w)

theorem critical_step (q z x y u v w c d d' : Int) (l m k e f : Nat)
  (h1 : e+m=l) (h2 : f+k=l+1)
  (hx : Near q x m c d) (hy : Near q y k c d')
  (hz : z = q^e*(1+q)*(1+q^2*u)*x - q^f*(1+q^2*v)*y + q^(l+2)*w) :
  Near q z l c d := by
  obtain ⟨X,hX⟩ := hx
  obtain ⟨Y,hY⟩ := hy
  rw [hX,hY] at hz
  have hpow1 : q^e * q^m = q^l := by rw [←Int.pow_add, h1]
  have hpow2 : q^f * q^k = q^l*q := by rw [←Int.pow_add, h2, Int.pow_succ]
  have hpow3 : q^(l+2) = q^l*q^2 := by rw [Int.pow_add]
  refine ⟨d + X + q*X + u*(1+q)*(c+q*d+q^2*X) - d' - q*Y - q*v*(c+q*d'+q^2*Y) + w, ?_⟩
  have hA : q^e*(1+q)*(1+q^2*u)*(q^m*(c+q*d+q^2*X)) =
      (q^e*q^m)*((1+q)*(1+q^2*u)*(c+q*d+q^2*X)) := by ac_rfl
  have hB : q^f*(1+q^2*v)*(q^k*(c+q*d'+q^2*Y)) =
      (q^f*q^k)*((1+q^2*v)*(c+q*d'+q^2*Y)) := by ac_rfl
  rw [hA,hB,hpow1,hpow2,hpow3] at hz
  rw [hz, Int.mul_assoc (q^l) q, ←Int.mul_sub, Int.mul_assoc (q^l) (q^2), ←Int.mul_add]
  congr 1
  grind

#print axioms L_add7
#print axioms base_gaps
#print axioms gap
#print axioms crit7
#print axioms crit14
#print axioms critical_step

-- Finite polynomial certificate modulo q^91; native_decide is explicitly
-- compiler-backed, not included in the standard-only arithmetic claims.
def cap : Nat := 91
abbrev Poly := Array Int
def zero : Poly := Array.replicate cap 0
def unit : Poly := zero.set! 0 1
def addP (a b : Poly) : Poly := (List.range cap).toArray.map (fun i => a[i]! + b[i]!)
def shiftP (a : Poly) (k : Nat) (c : Int) : Poly :=
  (List.range cap).toArray.map (fun i => if k ≤ i then c * a[i-k]! else 0)
def termP (n : Nat) (prev : Array Poly) (s : Shift) : Poly :=
  if s.j > n then zero else
  let p := s.cs.zipIdx.foldl (fun acc (c,j) => addP acc (shiftP prev[n-s.j]! (s.a*n-s.b+j) c)) zero
  (List.range (s.j-1)).foldl (fun acc i => addP acc (shiftP acc (n-s.j+1+i) (-1))) p
def stepP (n : Nat) (prev : Array Poly) : Poly :=
  shifts.foldl (fun acc s => addP acc (termP n prev s)) zero
def allP : Array Poly := (List.range 18).foldl (fun acc i => acc.push (stepP (i+1) acc)) #[unit]
def lead : List (Int × Int) := [(1,0),(1,0),(-1,1),(-1,-1),(0,-1),(-1,1),(-1,0),(1,1),(1,1),(-1,-1),(-1,0),(2,0),(-1,0),(-1,-1),(1,1),(1,1),(-1,-1),(-1,0),(2,2)]
def baseOK (p : Array Poly) : Bool :=
  (List.range 19).all (fun n =>
    (List.range (L n)).all (fun i => p[n]![i]! == 0) &&
      (p[n]![L n]!,p[n]![L n+1]!) == lead[n]!)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem base_certificate : baseOK allP = true := by native_decide
#print axioms base_certificate
end Klein37
