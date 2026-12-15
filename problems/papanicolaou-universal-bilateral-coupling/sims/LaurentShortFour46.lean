import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace LaurentFour46
-- Four variables, packed in base 64. No carry: the recurrence through H13
-- has total degree at most seven; all certificate products are also checked.
abbrev Poly := List (Nat × Int)
def pack (a b c d : Nat) : Nat := a + 64*b + 4096*c + 262144*d
def digits (x : Nat) : List Nat := [x%64, x/64%64, x/4096%64, x/262144]
def dot (s : List Int) (m : List Nat) : Int := (s.zip m).foldl (fun x (a,b) => x + a*(Int.ofNat b)) 0
-- A second implementation, with sort and run-sum rather than a dictionary.
def mergeTerm (acc : Poly) (t : Nat × Int) : Poly :=
  match acc with
  | [] => if t.2 == 0 then [] else [t]
  | u::us => if t.1 == u.1 then
      let c := u.2 + t.2
      if c == 0 then us else (u.1,c)::us
    else if t.2 == 0 then acc else t::acc
def norm (p : Poly) : Poly :=
  ((p.mergeSort (fun a b => a.1 ≤ b.1)).foldl mergeTerm []).reverse
def mul (p q : Poly) : Poly := norm (p.flatMap (fun (i,a) => q.map (fun (j,b) => (i+j,a*b))))
def scale (c : Int) (p : Poly) : Poly := p.map (fun (m,a) => (m,c*a))
def deriv (s : List Int) (p : Poly) : Poly := p.map (fun (m,a) => (m,-dot s (digits m)*a))
def W (s : List Int) (n : Nat) : List Poly :=
  (List.range (n-1)).foldl (fun ws j =>
    let k := j+1
    let prod := (List.range (k-1)).flatMap (fun a => mul ws[a+1]! ws[k-a-1]!)
    ws ++ [norm (deriv s ws[k]! ++ scale (-1) prod)])
    [[], [(1,-1),(64,-1),(4096,-1),(262144,-1)]]
def means (s : List Int) (n : Nat) : List Poly :=
  (W s n).map (fun p => p.filter (fun (m,_) => dot s (digits m) == 0))
-- Strip common monomial and positive integer content, after specializing the
-- fourth amplitude to 1. The fourth formal variable now represents 1/(abc).
def normalizeMean (p : Poly) : Poly :=
  let a := (p.map (fun t => t.1%64)).foldl min 63
  let b := (p.map (fun t => t.1/64%64)).foldl min 63
  let c := (p.map (fun t => t.1/4096%64)).foldl min 63
  let g := (p.map (fun t => t.2.natAbs)).foldl Nat.gcd 0
  norm (p.map (fun (m,v) => (m%262144-pack a b c 0, v / Int.ofNat g)))
def inputs (s : List Int) (n : Nat) : List Poly :=
  [(0,-1),(pack 1 1 1 1,1)] :: ((means s n).filter (fun p => !p.isEmpty)).map normalizeMean
-- A structurally recursive sparse normalizer for ordinary kernel decide.
def insertTerm (t : Nat × Int) : Poly → Poly
  | [] => if t.2 == 0 then [] else [t]
  | u::us => if t.2 == 0 then u::us else if t.1 == u.1 then
      let c := u.2 + t.2
      if c == 0 then us else (u.1,c)::us
    else if t.1 < u.1 then t::u::us else u::insertTerm t us
def normStrict (p : Poly) : Poly := p.foldl (fun acc t => insertTerm t acc) []
def explicitIdentity (F C : List Poly) (D : Int) : Bool :=
  (0 < D) && (F.length == C.length) &&
  (normStrict ((F.zip C).flatMap (fun (p,q) => p.flatMap (fun (i,a) => q.map (fun (j,b) => (i+j,a*b))))) == [(0,D)])
-- Independently enumerate the finite signed-minor supports.
def rows (L : Nat) : List (List Nat) := (List.range (L+1)).flatMap fun a =>
  (List.range (L-a+1)).flatMap fun b =>
    (List.range (L-a-b+1)).map fun c => [a,b,c,L-a-b-c]
def det3 (a b c : List Int) : Int :=
  a[0]!*(b[1]!*c[2]!-b[2]!*c[1]!) - a[1]!*(b[0]!*c[2]!-b[2]!*c[0]!) + a[2]!*(b[0]!*c[1]!-b[1]!*c[0]!)
def cross (u v w : List Nat) : List Int := (List.range 4).map fun i =>
  let rem := fun (x : List Nat) => (x.take i ++ x.drop (i+1)).map Int.ofNat
  (if i%2 == 0 then 1 else -1) * det3 (rem u) (rem v) (rem w)
def canon (s : List Int) : Option (List Int) :=
  let g := s.foldl (fun x a => Nat.gcd x a.natAbs) 0
  if g == 0 || s.contains 0 || s.eraseDups.length != 4 || !(s.any (· < 0)) || !(s.any (· > 0)) then none else
  let p := (s.map (fun x => x / Int.ofNat g)).mergeSort (· ≤ ·)
  let q := p.reverse.map (fun x => -x)
  some (if p.lex q then p else q)
def noShorter (s : List Int) (L : Nat) : Bool :=
  (List.range (L-1)).all (fun n => (rows (n+1)).all (fun m => dot s m != 0)) && (rows L).any (fun m => dot s m == 0)
def census (L : Nat) : List (List Int) :=
  let r := (rows L).filter (fun m => m.all (· < L))
  let nxt := (rows (L+1)).filter (fun m => m.all (· < L+1))
  let all := (r.flatMap (fun u => r.flatMap (fun v => (r++nxt).filterMap (fun w => canon (cross u v w))))).eraseDups
  (all.filter (fun s => noShorter s L)).mergeSort (fun a b => !b.lex a)
-- Equal first and second moments of distinct 2:1 weighted pairs.
theorem weightedReflection (a b c d : Int) (h1 : 2*a+b=2*c+d)
    (h2 : 2*a*a+b*b=2*c*c+d*d) (hne : a ≠ c) :
    3*c = a+2*b ∧ 3*d = 4*a-b := by
  have hd : d = 2*a+b-2*c := by omega
  have hf : 2*(a-c)*(a+2*b-3*c) = 0 := by
    grind
  have h3 : a+2*b-3*c = 0 := by
    rcases Int.mul_eq_zero.mp hf with h | h
    · rcases Int.mul_eq_zero.mp h with h | h
      · omega
      · omega
    · exact h
  omega
#print axioms weightedReflection
end LaurentFour46
