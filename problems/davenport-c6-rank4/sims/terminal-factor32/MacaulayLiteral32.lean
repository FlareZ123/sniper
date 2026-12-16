import MacaulayCore32

namespace Davenport32

structure QGroup where
  u : Nat
  cap : Nat
  lift : Nat -- 0,...,4 forced lift; 5 means arbitrary formal coefficients
  deriving Repr, DecidableEq

structure QCase where
  id : Nat
  direction : Nat
  y : List Nat
  groups : List QGroup
  deriving Repr, DecidableEq

abbrev QProfile := List (QGroup × Nat)
abbrev VKey := Nat × Nat

def activeProfile (c : QCase) (counts : List Nat) : QProfile :=
  (c.groups.zip counts).filter (fun x => x.2 > 0)

def variableGroups (p : QProfile) : List Nat :=
  p.zipIdx.filterMap (fun (g,i) => if g.1.lift=5 then some i else none)

def varKeys (p : QProfile) : List VKey :=
  let first := (variableGroups p).tail.map (fun i => (i,1))
  first ++ ([2,3,4].flatMap (fun r => p.zipIdx.filterMap (fun (g,i) =>
    if g.1.lift=5 && r≤g.2 then some (i,r) else none)))

def sConst (a : F) : SP := if a=0 then [] else [(0,a)]
def sVar (i : Nat) : SP := [(5^i,1)]
def sSum (ps : List SP) : SP := ps.foldl padd []
def sumF (xs : List F) : F := xs.foldl (·+·) 0

def totalScalar (c : QCase) : F := 0-sumF (c.y.map (fun y => f (digit y 3)))
def forcedScalar (p : QProfile) : F :=
  sumF (p.map (fun (g,n) => if g.lift<5 then f n*f g.lift else 0))

def binomLift (n r t : Nat) : F :=
  if r>n then 0 else
    (List.range r).foldl (fun c j => c*f (n-j)*f t) (invFact r)

def lookupVar (ks : List VKey) (k : VKey) : SP :=
  match ks.idxOf? k with
  | some i => sVar i
  | none => []

def ecoeff (c : QCase) (p : QProfile) (ks : List VKey) (i r : Nat) : SP :=
  if r=0 then [(0,1)] else
  match p[i]? with
  | none => []
  | some (g,n) =>
    if r>n then []
    else if g.lift<5 then sConst (binomLift n r g.lift)
    else if r=1 && (variableGroups p).head?=some i then
      padd (sConst (totalScalar c-forcedScalar p))
        (pscale 4 (sSum ((variableGroups p).tail.map (fun j => lookupVar ks (j,1)))))
    else lookupVar ks (i,r)

-- Polynomial in X1,X2,X3,T with coefficients in the formal-residue ring SP.
-- The X exponents are truncated at 5, unlike the formal residues (x^5=x).
abbrev RP := List (Nat × SP)

def rInsert (m : Nat) (c : SP) : RP → RP
  | [] => if c=[] then [] else [(m,c)]
  | (n,d)::ps =>
    if c=[] then (n,d)::ps
    else if m=n then let e:=padd c d; if e=[] then ps else (m,e)::ps
    else if m<n then (m,c)::(n,d)::ps
    else (n,d)::rInsert m c ps

def rAdd (p q : RP) : RP := q.foldl (fun a (m,c) => rInsert m c a) p

def rScale (c : SP) (p : Poly) : RP :=
  if c=[] then [] else p.filterMap (fun (m,d) => let e:=pscale d c; if e=[] then none else some (m,e))

def rMul (nv : Nat) (p q : RP) : RP :=
  p.foldl (fun a (m,c) => q.foldl (fun b (n,d) =>
    if noCarry m n then rInsert (m+n) (sMul nv c d) b else b) a) []

def rCoeff (p : RP) (m : Nat) : SP :=
  p.foldl (fun a (k,c) => if k=m then padd a c else a) []

def literalGroup (c : QCase) (p : QProfile) (ks : List VKey) (i : Nat) : RP :=
  match p[i]? with
  | none => []
  | some (g,n) =>
    (List.range (min n 4+1)).foldl (fun acc r =>
      rAdd acc (rScale (ecoeff c p ks i r) (tShift r (ppow (lin3 g.u) (n-r))))) []

def literalProduct (c : QCase) (p : QProfile) (ks : List VKey) : RP :=
  (List.range p.length).foldl (fun acc i => rMul ks.length acc (literalGroup c p ks i)) [(0,[(0,1)])]

def literalCovariance (c : QCase) (p : QProfile) (ks : List VKey) : RP :=
  p.zipIdx.foldl (fun acc ((g,n),i) =>
    let L:=lin3 g.u
    let e1:=ecoeff c p ks i 1
    let e2:=ecoeff c p ks i 2
    let a:=rScale (sConst (f n)) (pmul L L)
    let b:=rScale (pscale 2 e1) (tShift 1 L)
    let d:=padd (sMul ks.length e1 e1) (pscale 3 e2)
    rAdd (rAdd (rAdd acc a) b) [(250,d)]) []

-- The literal centered cubic-plus-linear equation, independently reconstructed
-- from the projected singleton labels and the formal product/covariance.
def literalPolynomial (c : QCase) (p : QProfile) (ks : List VKey)
    (P PM : RP) (mask : Nat) : SP :=
  if mask=4096 then sConst (forcedScalar p-totalScalar c) else
  let z:=centered c.y mask
  let top:=P.foldl (fun a (m,d) =>
    let k:=(List.range 4).foldl (fun v j =>
      let b:=4-digit m j
      v*fpow (z[j]?.getD 0) b*invFact b) 1
    padd a (pscale k d)) []
  let lin:=(List.range 4).foldl (fun a j =>
    padd a (pscale (4*(z[j]?.getD 0)) (rCoeff PM (624-pow5 j)))) []
  padd (padd top lin) (sConst (0-maskRhs mask))

def literalSystem (c : QCase) (counts : List Nat) : Nat × (Nat → SP) :=
  let p:=activeProfile c counts
  let ks:=varKeys p
  let P:=literalProduct c p ks
  let M:=literalCovariance c p ks
  let PM:=rMul ks.length P M
  (ks.length,literalPolynomial c p ks P PM)

def maskAllowed (c : QCase) (counts : List Nat) (m : Nat) : Bool :=
  if m=4096 then (variableGroups (activeProfile c counts)).isEmpty else binaryZero m

-- A solution has arbitrary residues for all unforced formal coefficients.
-- The first variable group's e1 is determined by the scalar total, and the
-- unique-lift groups are fixed binomial powers. Every mask is literal.
def FormalSolution (c : QCase) (counts : List Nat) (xs : List F) : Prop :=
  let sys:=literalSystem c counts
  ∀ m : Nat, maskAllowed c counts m = true → evalSP sys.1 xs (sys.2 m)=0

structure ProfileCert where
  counts : List Nat
  cert : List (Nat × SP)
  deriving Repr, DecidableEq

def checkProfileCert (c : QCase) (b : ProfileCert) : Bool :=
  let sys:=literalSystem c b.counts
  b.cert.all (fun a => maskAllowed c b.counts a.1) &&
    certificatePoly sys.1 sys.2 b.cert == [(0,1)]

theorem rejectProfileCert (c : QCase) (b : ProfileCert) (h : checkProfileCert c b = true) :
    ¬ ∃ xs : List F, FormalSolution c b.counts xs := by
  have h1 := (Bool.and_eq_true_iff.mp h).1
  have h2 := (Bool.and_eq_true_iff.mp h).2
  let sys:=literalSystem c b.counts
  have hc : certificatePoly sys.1 sys.2 b.cert = [(0,1)] := by
    exact beq_iff_eq.mp h2
  intro ⟨xs,hx⟩
  apply noSolutionOfCertificate sys.1 sys.2 b.cert hc
  exact ⟨xs,fun a ha => hx a.1 ((List.all_eq_true.mp h1) a ha)⟩

end Davenport32

#print axioms Davenport32.rejectProfileCert
