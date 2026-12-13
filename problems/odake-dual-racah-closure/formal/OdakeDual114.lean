import Std
namespace OdakeDual114
set_option maxHeartbeats 10000000

section Interpolation
variable {K : Type} [Lean.Grind.Field K]

def cardinal (x : Nat → K) (j : Nat) : Nat → K → K
  | 0, _ => 1
  | n+1, z => (if n=j then 1 else (z-x n)/(x j-x n)) * cardinal x j n z

theorem cardinalSelf (x : Nat → K) (j n : Nat)
    (h : ∀ i, i<n → i≠j → x i≠x j) : cardinal x j n (x j)=1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [cardinal, ih (fun i hi => h i (by omega))]
    by_cases hn : n=j
    · simp only [hn, ite_true]
      grind
    · have hne := h n (by omega) hn
      simp only [hn, ite_false]
      grind

theorem cardinalOther (x : Nat → K) (j k n : Nat) (hk : k<n) (hne : k≠j) :
    cardinal x j n (x k)=0 := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [cardinal]
    by_cases h : k=n
    · subst k
      simp only [hne, ite_false]
      grind
    · rw [ih (by omega)]
      grind

def interpolateAux (x b : Nat → K) (N : Nat) : Nat → K → K
  | 0, _ => 0
  | m+1, z => b m * cardinal x m N z + interpolateAux x b N m z

def interpolate (x b : Nat → K) (n : Nat) (z : K) : K :=
  interpolateAux x b n n z

theorem interpolateAuxAt (x b : Nat → K) (N m k : Nat) (hm : m≤N) (hk : k<N)
    (hx : ∀ i j, i<N → j<N → i≠j → x i≠x j) :
    interpolateAux x b N m (x k) = if k<m then b k else 0 := by
  induction m with
  | zero => simp [interpolateAux]
  | succ m ih =>
    rw [interpolateAux, ih (by omega)]
    by_cases h : k=m
    · subst k
      rw [cardinalSelf x m N (fun i hi hn => hx i m hi hk hn)]
      have hn : ¬m<m := by omega
      have hs : m<m+1 := by omega
      simp only [hn, hs, ite_false, ite_true]
      grind
    · rw [cardinalOther x m k N hk h]
      by_cases hkm : k<m
      · have hk1 : k<m+1 := by omega
        simp only [ite_eq_left hkm, ite_eq_left hk1]
        grind
      · have hk1 : ¬k<m+1 := by omega
        simp only [ite_eq_right hkm, ite_eq_right hk1]
        grind

theorem interpolateAt (x b : Nat → K) (n k : Nat) (hk : k<n)
    (hx : ∀ i j, i<n → j<n → i≠j → x i≠x j) :
    interpolate x b n (x k)=b k := by
  unfold interpolate
  rw [interpolateAuxAt x b n n k (by omega) hk hx, ite_eq_left hk]

-- A formal polynomial syntax: every division below is by a scalar,
-- not by an expression in the polynomial variable.
inductive PolyExpr (K : Type) where
  | const : K → PolyExpr K
  | add : PolyExpr K → PolyExpr K → PolyExpr K
  | scale : K → PolyExpr K → PolyExpr K
  | linearFactor : K → K → PolyExpr K → PolyExpr K

def PolyExpr.eval (z : K) : PolyExpr K → K
  | .const a => a
  | .add a b => a.eval z + b.eval z
  | .scale a p => a * p.eval z
  | .linearFactor a d p => ((z-a)/d) * p.eval z

def PolyExpr.degBound : PolyExpr K → Nat
  | .const _ => 0
  | .add a b => max a.degBound b.degBound
  | .scale _ p => p.degBound
  | .linearFactor _ _ p => p.degBound+1

def cardinalPoly (x : Nat → K) (j : Nat) : Nat → PolyExpr K
  | 0 => .const 1
  | n+1 => if n=j then cardinalPoly x j n else
      .linearFactor (x n) (x j-x n) (cardinalPoly x j n)

theorem cardinalPolyEval (x : Nat → K) (j n : Nat) (z : K) :
    (cardinalPoly x j n).eval z = cardinal x j n z := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [cardinalPoly, cardinal]
    by_cases h : n=j
    · simp only [h, ite_true]
      grind
    · simp only [h, ite_false, PolyExpr.eval, ih]

theorem cardinalPolyDegree (x : Nat → K) (j n : Nat) :
    (cardinalPoly x j n).degBound ≤ if j<n then n-1 else n := by
  induction n with
  | zero => simp [cardinalPoly, PolyExpr.degBound]
  | succ n ih =>
    rw [cardinalPoly]
    by_cases h : n=j
    · subst j
      have hn : ¬n<n := by omega
      have hs : n<n+1 := by omega
      simp only [ite_eq_right hn] at ih
      simp only [ite_true, ite_eq_left hs]
      omega
    · simp only [ite_eq_right h, PolyExpr.degBound]
      by_cases hj : j<n
      · have hs : j<n+1 := by omega
        simp only [ite_eq_left hj] at ih
        simp only [ite_eq_left hs]
        omega
      · have hs : ¬j<n+1 := by omega
        simp only [ite_eq_right hj] at ih
        simp only [ite_eq_right hs]
        omega

def interpolatePolyAux (x b : Nat → K) (N : Nat) : Nat → PolyExpr K
  | 0 => .const 0
  | m+1 => .add (.scale (b m) (cardinalPoly x m N)) (interpolatePolyAux x b N m)

theorem interpolatePolyEval (x b : Nat → K) (N m : Nat) (z : K) :
    (interpolatePolyAux x b N m).eval z = interpolateAux x b N m z := by
  induction m with
  | zero => rfl
  | succ m ih =>
    simp only [interpolatePolyAux, PolyExpr.eval, cardinalPolyEval, ih, interpolateAux]

theorem interpolatePolyDegree (x b : Nat → K) (N m : Nat) (hm : m≤N) :
    (interpolatePolyAux x b N m).degBound ≤ N-1 := by
  induction m with
  | zero => simp [interpolatePolyAux, PolyExpr.degBound]
  | succ m ih =>
    simp only [interpolatePolyAux, PolyExpr.degBound]
    have hd := cardinalPolyDegree x m N
    have hl : m<N := by omega
    rw [ite_eq_left hl] at hd
    exact Nat.max_le.mpr ⟨hd, ih (by omega)⟩

end Interpolation

section Closure
variable {K : Type} [Lean.Grind.Field K]
abbrev Mat (K : Type) (n : Nat) := Fin n → Fin n → K

def comm (e : Fin n → K) (M : Mat K n) : Mat K n := fun i j => (e i-e j)*M i j

def p (e : Int → K) (j : Nat) : K := e ((j:Int)+1)-e j
def m (e : Int → K) (j : Nat) : K := e ((j:Int)-1)-e j

def R0 (e : Int → K) (n : Nat) : K → K :=
  interpolate (fun j => e j) (fun j => -p e j * m e j) n
def R1 (e : Int → K) (n : Nat) : K → K :=
  interpolate (fun j => e j) (fun j => p e j + m e j) n
def Rm (e : Int → K) (b : Nat → K) (n : Nat) : K → K :=
  interpolate (fun j => e j) (fun j => p e j * m e j * b j) n

-- The polynomials are constructed, rather than assumed to have their values.
-- The spectrum e is extended to the two virtual endpoint indices in the source.
theorem interpolatedClosure {n : Nat} (e : Int → K) (M : Mat K n) (b : Nat → K)
    (hb : ∀ j : Fin n, b j.val=M j j)
    (hx : ∀ i j : Nat, i<n → j<n → i≠j → e i≠e j)
    (hband : ∀ i j : Fin n, i≠j → (i.val:Int)≠(j.val:Int)+1 →
        (i.val:Int)≠(j.val:Int)-1 → M i j=0) :
    comm (fun i => e i.val) (comm (fun i => e i.val) M) =
      fun i j => M i j * R0 e n (e j.val) +
        comm (fun i => e i.val) M i j * R1 e n (e j.val) +
        (if i=j then Rm e b n (e j.val) else 0) := by
  funext i j
  simp only [R0, R1, Rm, comm]
  rw [interpolateAt _ _ n j.val j.isLt hx,
      interpolateAt _ _ n j.val j.isLt hx,
      interpolateAt _ _ n j.val j.isLt hx]
  by_cases hij : i=j
  · subst i
    simp only [hb j]
    grind
  · simp only [ite_eq_right hij]
    by_cases hp : (i.val:Int)=(j.val:Int)+1
    · have he := congrArg e hp
      simp only [p, m]
      rw [he]
      grind
    · by_cases hm : (i.val:Int)=(j.val:Int)-1
      · have he := congrArg e hm
        simp only [p, m]
        rw [he]
        grind
      · rw [hband i j hij hp hm]
        grind

end Closure

section Conductor
variable {K : Type} [Lean.Grind.CommRing K]
-- The universal quadratic remainder of u*f(u), given f(u)=a*u+b
-- in the quotient u^2=s*u-p.
def mulU (s p : K) (r : K × K) : K × K := (s*r.1+r.2, -p*r.1)

theorem conductorCriterion (s p a b : K) :
    (a=0 ∧ (mulU s p (a,b)).1=0) ↔ (a=0 ∧ b=0) := by
  simp only [mulU]
  constructor <;> intro h <;> constructor <;> grind

theorem racahDiscriminant (t D : K) :
    (2*t+1-D)^2-4*(t^2-D*t)=4*t+(1-D)^2 := by grind

end Conductor
section QDiscriminant
variable {K : Type} [Lean.Grind.CommRing K]
theorem qRacahDiscriminant (S q D h : K) :
    ((1+q)*S-2*h)^2-4*(q*S^2+(q-1)^2*D-h*(1+q)*S+h^2)=
      (1-q)^2*(S^2-4*D) := by grind
end QDiscriminant

#print axioms cardinalPolyEval
#print axioms cardinalPolyDegree
#print axioms interpolatePolyEval
#print axioms interpolatePolyDegree
#print axioms cardinalSelf
#print axioms cardinalOther
#print axioms interpolateAuxAt
#print axioms interpolateAt
#print axioms interpolatedClosure
#print axioms conductorCriterion
#print axioms racahDiscriminant
#print axioms qRacahDiscriminant
end OdakeDual114
