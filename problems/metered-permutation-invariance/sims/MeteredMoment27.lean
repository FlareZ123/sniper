import Std

namespace MeteredMoment27

-- A finite first-free search and monotone free-set coupling.
def scan (f : Nat → Bool) (p : Nat) : Nat → Option Nat
  | 0 => none
  | k+1 => if f p then some p else scan f (p+1) k

theorem scan_ge {f : Nat → Bool} {p k x : Nat} (e : scan f p k = some x) : p ≤ x := by
  induction k generalizing p with
  | zero => simp [scan] at e
  | succ k ih =>
    simp only [scan] at e
    split at e
    · simp_all
    · have h := ih e
      omega

def incl (f g : Nat → Bool) : Prop := ∀ a, f a = true → g a = true

theorem scan_incl {f g : Nat → Bool} (h : incl f g) {p k x : Nat}
    (e : scan f p k = some x) :
    ∃ y, scan g p k = some y ∧ y ≤ x ∧ (y = x ∨ f y = false) := by
  induction k generalizing p with
  | zero => simp [scan] at e
  | succ k ih =>
    cases hf : f p with
    | true =>
      have hg := h p hf
      simp [scan, hf] at e
      subst x
      exact ⟨p, by simp [scan, hg], Nat.le_refl _, Or.inl rfl⟩
    | false =>
      have e' : scan f (p+1) k = some x := by simpa [scan, hf] using e
      cases hg : g p with
      | true =>
        have hx := scan_ge e'
        exact ⟨p, by simp [scan, hg], by omega, Or.inr hf⟩
      | false =>
        obtain ⟨y, hy, hx, hfy⟩ := ih e'
        exact ⟨y, by simpa [scan, hg] using hy, hx, hfy⟩

def remove (f : Nat → Bool) (x : Nat) : Nat → Bool := fun a => if a = x then false else f a

def release (f : Nat → Bool) (x : Nat) : Nat → Bool := fun a => if a = x then true else f a

theorem coupled_insert {f g : Nat → Bool} (h : incl f g) {p k x : Nat}
    (e : scan f p k = some x) :
    ∃ y, scan g p k = some y ∧ incl (remove f x) (remove g y) := by
  obtain ⟨y, hy, _, hc⟩ := scan_incl h e
  refine ⟨y, hy, ?_⟩
  intro a ha
  have hax : a ≠ x := by
    intro eq
    simp [remove, eq] at ha
  have hf : f a = true := by simpa [remove, hax] using ha
  have hay : a ≠ y := by
    intro eq
    subst a
    rcases hc with he | he
    · exact hax he
    · simp [he] at hf
  simpa [remove, hay] using h a hf

theorem coupled_release {f g : Nat → Bool} (h : incl f g) (x : Nat) :
    incl (release f x) (release g x) := by
  intro a ha
  by_cases e : a = x
  · simp [release, e]
  · simp [release, e] at ha ⊢
    exact h a ha

-- Exact rational cross-product certificates. All denominators in the listed
-- calculations are positive; pos also explicitly tests the denominator.
abbrev Q := Int × Int

def q (n d : Int) : Q := (n,d)
instance : OfNat Q n where ofNat := (Int.ofNat n,1)
instance : Add Q where add a b := (a.1*b.2+b.1*a.2,a.2*b.2)
instance : Neg Q where neg a := (-a.1,a.2)
instance : Sub Q where sub a b := a + -b
instance : Mul Q where mul a b := (a.1*b.1,a.2*b.2)
instance : Div Q where div a b := (a.1*b.2,a.2*b.1)

def powQ (a : Q) : Nat → Q
  | 0 => 1
  | k+1 => a * powQ a k
instance : HPow Q Nat Q where hPow := powQ

def pos (a : Q) : Bool := decide (a.1 > 0) && decide (a.2 > 0)
def gt (a b : Q) : Bool := pos (a-b)
def eqQ (a b : Q) : Bool := decide (a.1*b.2 = b.1*a.2) && decide (a.2 > 0) && decide (b.2 > 0)
def leQ (a b : Q) : Bool := gt b a || eqQ a b

def logLB (y : Q) : Q := let w := (y-1)/(y+1); 2*(w+(w^3)/3+(w^5)/5)
def cc (a r : Q) : Q := 1/(1-a*r)
def bb (a r z : Q) : Q := 1/(1-cc a r*(z-1))
def supers (a z : Q) (xs : List Q) : Bool :=
  ((1::xs).zip xs).all (fun (x,y) => leQ y z && gt (logLB y) (a*x*y))
def momentBound (a r z : Q) (xs : List Q) : Bool :=
  gt (logLB z) (a*z*z) && gt 1 (cc a r*(z-1)) && supers a z xs &&
  gt r ((xs.foldr (fun y v => 1+cc a r*(y-1)*v) (bb a r z))-1)

def zs (xs : List Int) : List Q := xs.map (fun x => q x 10000)
def a1 : Q := q 11 60
def r1 : Q := q 27 50
def a2 : Q := q 1 6
def r2 : Q := q 3 8
def a3 : Q := q 1 8
def r3 : Q := q 1 5
def a4 : Q := q 1 10
def r4 : Q := q 7 50
def a5 : Q := q 1 12
def r5 : Q := q 109 1000

theorem moment1 : momentBound a1 r1 (q 8 5) (zs [12599,13733,14353,14738,14996,15179,15314,15416]) = true := by decide
theorem moment2 : momentBound a2 r2 (q 7 5) (zs [12269,13062,13383]) = true := by decide
theorem moment3 : momentBound a3 r3 (q 6 5) (zs [11554,11871]) = true := by decide
theorem moment4 : momentBound a4 r4 (q 8 7) (zs [11184,11354]) = true := by decide
theorem moment5 : momentBound a5 r5 (q 9 8) (zs [10956,11063]) = true := by decide

def fact : Nat → Nat
  | 0 => 1
  | k+1 => (k+1)*fact k

def binom (n k : Nat) : Nat := if k>n then 0 else fact n/(fact k*fact (n-k))
def natQ (n : Nat) : Q := (Int.ofNat n,1)

abbrev Poly := List Q
def addP (a b : Poly) : Poly := (List.range (max a.length b.length)).map (fun i => a[i]?.getD 0 + b[i]?.getD 0)
def mulP (a b : Poly) : Poly := (List.range (a.length+b.length-1)).map (fun k =>
  ((List.range (k+1)).map (fun i => a[i]?.getD 0 * b[k-i]?.getD 0)).foldl (·+·) 0)
def scaleP (c : Q) (a : Poly) : Poly := a.map (c*·)
def onePlus (j : Nat) : Poly := (List.range (j+1)).map (fun i => natQ (binom j i))
def shiftP (j : Nat) (a : Poly) : Poly := List.replicate j 0 ++ a

def dd (a r : Q) : Q := (q 3 2)*cc a r+(cc a r)^2
def kk (a r : Q) : Q := (r-cc a r*a-dd a r*a^2)/a^3
def env (a r : Q) : Poly := [0,cc a r,dd a r,kk a r]
def numL (c : Q) (j : Nat) : Poly := ((List.range j).map (fun i =>
  shiftP (i+1) (scaleP (c^(i+1)/natQ (i+2)) (onePlus (j-i-1))))).foldl addP []
def comparison (a r c : Q) (j : Nat) : Poly :=
  addP (numL c j) (scaleP (-1) (mulP (onePlus j) (env a r)))
def transformed (a : Q) (p : Poly) : Poly :=
  let deg := p.length-1
  (List.range (deg+1)).map (fun i => ((List.range (i+1)).map (fun k =>
    p[k]! * a^k * natQ (binom (deg-k) (i-k)))).foldl (·+·) 0)
def blockCert (a r c : Q) (j : Nat) : Bool :=
  let p := comparison a r c j
  pos (kk a r) && eqQ p.head! 0 && (transformed a p.tail!).all pos

theorem block1 : blockCert a1 r1 4 5 = true := by decide
theorem block2 : blockCert a2 r2 (q 7 2) 4 = true := by decide
theorem block3 : blockCert a3 r3 3 2 = true := by decide
theorem block4 : blockCert a4 r4 (q 11 4) 2 = true := by decide
theorem block5 : blockCert a5 r5 (q 5 2) 3 = true := by decide

def gamma : Q := (q 13 24)*(cc a1 r1)^2*(1+r1)
theorem doubleCert : leQ (a1/2) a4 && gt (1-gamma*a1)
    ((1+a1)*(cc a4 r4/2+dd a4 r4*a1/4+kk a4 r4*a1^2/8)) = true := by decide
theorem diluteCert : gt (q 9 10) ((q 3 4)*(cc a4 r4)^2*(1+r4)) &&
    eqQ (r4/a4) (q 7 5) && eqQ ((r4-a4-(q 5 2)*a4^2)/a4^3) 15 = true := by decide

#print axioms scan_incl
#print axioms coupled_insert
#print axioms coupled_release
#print axioms moment1
#print axioms moment2
#print axioms moment3
#print axioms moment4
#print axioms moment5
#print axioms block1
#print axioms block2
#print axioms block3
#print axioms block4
#print axioms block5
#print axioms doubleCert
#print axioms diluteCert

end MeteredMoment27
