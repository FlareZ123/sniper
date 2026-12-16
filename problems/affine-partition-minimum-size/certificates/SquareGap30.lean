import Std

/-!
Exact integer certificate for the odd square complement gap (Agent 30).
The analytic field/ring and geometric reduction is in square-complement-gap-agent30.md.
No external solver or native_decide is used.
-/

namespace SquareGap30

abbrev Profile := List (Nat × Nat) -- (scaled weight k, number of active directions)

def countDirs (A : Profile) : Nat := (A.map Prod.snd).sum

def choices (p r : Nat) : List Nat :=
  ((List.range p).reverse).filter (fun k => k > 0 && r % k == 0 && r < p*k)

def build (p r : Nat) : List Nat → Nat → Nat → List Profile
  | [], rem, _ => if rem == 0 then [[]] else []
  | k :: ks, rem, largest =>
      let gain := p*k-r
      let maxn := if largest > 0 && largest*k > r then 0
                  else if k*k > r then min 1 (rem/gain)
                  else rem/gain
      (List.range (maxn+1)).flatMap fun n =>
        (build p r ks (rem-n*gain) (if largest == 0 && n > 0 then k else largest)).map
          (fun a => if n == 0 then a else (k,n)::a)

def patterns : Profile → Nat → List (List Nat)
  | [], rem => if rem == 0 then [[]] else []
  | (k,n)::as, rem =>
      (List.range (min n (rem/k)+1)).flatMap fun t =>
        (patterns as (rem-t*k)).map (fun a => t::a)

def choose2 (n : Nat) : Nat := n*(n-1)/2

def rows (p r k : Nat) : Nat := p*p-p*(r/k)

def within (M target : Nat) (ps : List (List Nat)) (stat : List Nat → Nat) : Bool :=
  (ps.any fun x => M*stat x ≤ target) && (ps.any fun x => target ≤ M*stat x)

def momentOK (p r : Nat) (A : Profile) (ps : List (List Nat)) : Bool :=
  let q := p*p
  let M := q*(q-r)
  (List.range A.length).all fun i =>
    let (ki,ni) := A[i]!
    let Ri := rows p r ki
    within M (q*ni*Ri) ps (fun x => x[i]!) &&
    within M (choose2 ni * Ri^2) ps (fun x => choose2 x[i]!) &&
    (List.range i).all fun j =>
      let (kj,nj) := A[j]!
      within M (ni*Ri*nj*rows p r kj) ps (fun x => x[i]!*x[j]!)

-- All possible active profiles of c=q*r above the sharp-square construction,
-- subject to the proven lifted moment lower bound on local degree and the
-- first and second incidence identities.
def census (p bound : Nat) : List (Nat × Profile) :=
  ((List.range bound).map (fun i => p+i)).flatMap fun r =>
    if r % p == 0 || r > (p*p-1)/3 || 2*(r/p+1)^2 > p then [] else
      ((build p r (choices p r) (p*p-r) 0).filter fun A =>
        countDirs A ≤ p*p+1 &&
        momentOK p r A (patterns A p) &&
        let ps := (patterns A p).filter (fun x => x.sum ≥ 2*(r/p)+2)
        !ps.isEmpty &&
        (List.range A.length).all fun i =>
          let (k,n) := A[i]!
          within (p*p*(p*p-r)) (p*p*n*rows p r k) ps (fun x => x[i]!)).map (fun A => (r,A))

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem census11 : census 11 11 = [(18,[(3,5),(2,7)])] := by decide

theorem census13 : census 13 13 = [
 (24,[(3,3),(2,50)]),
 (24,[(4,1),(3,3),(2,36)]),
 (24,[(4,1),(3,5),(2,21)]),
 (24,[(4,2),(3,3),(2,22)]),
 (24,[(4,2),(3,5),(2,7)]),
 (24,[(6,1),(3,3),(2,23)]),
 (24,[(6,1),(4,1),(3,3),(2,9)])] := by decide

-- All surviving odd-weight directions have scaled weight 3, and for
-- p=11,13 an occupied point has odd incidence count at most floor(p/3)=4.
-- Thus counts 1 and 3 only: 2*C(a,2)=3*(a-1).
theorem odd_local (a : Nat) (h1 : a%2=1) (h2 : a≤4) :
    2*choose2 a = 3*(a-1) := by
  have ha : a=1 ∨ a=3 := by omega
  rcases ha with h|h <;> subst a <;> decide

theorem five_odd_dirs11 :
    2*choose2 5*(rows 11 18 3)^2 ≠
    3*(11^2*5*rows 11 18 3 - 11^2*(11^2-18)) := by decide

theorem five_odd_dirs13 :
    2*choose2 5*(rows 13 24 3)^2 ≠
    3*(13^2*5*rows 13 24 3 - 13^2*(13^2-24)) := by decide

-- In the three-odd-direction case, a selected row-label set is a coset of
-- an additive subgroup of order rows(13,24,3); its order must divide q.
theorem three_odd_dirs13 : 13^2 % rows 13 24 3 ≠ 0 := by decide

-- Numerical bounds and sharp witnesses from A21, once c>p(q-1) is excluded.
theorem masses :
    121^2-11*(121-1)=13321 ∧ 169^2-13*(169-1)=26377 := by decide

theorem slopes :
    (121-1)*13321=1598520 ∧ (169-1)*26377=4431336 := by decide

#print axioms census11
#print axioms census13
#print axioms odd_local
#print axioms five_odd_dirs11
#print axioms five_odd_dirs13
#print axioms three_odd_dirs13
#print axioms masses
#print axioms slopes

end SquareGap30
