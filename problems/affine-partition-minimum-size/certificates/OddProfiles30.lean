import Std

namespace OddProfiles30
set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Group := Nat × Nat
abbrev Profile := List Group

def divisors (q c : Nat) : List Nat :=
  ((List.range q).filter fun h => h > 0 && c % h == 0 && c / h <= q).reverse

-- The variables are direction multiplicities, not point multiplicities.
-- The residual weighted sum is shifted by the least eligible divisor.
def gen (c base : Nat) : List Nat → Nat → Nat → Nat → List Profile
  | [], d, s, mx =>
    if s == 0 && (d == 0 || ((mx == 0 || mx * base <= c) && (d <= 1 || base * base <= c))) then
      [if d == 0 then [] else [(base,d)]] else []
  | h::hs, d, s, mx =>
    (List.range (min d (s/(h-base))+1)).flatMap fun n =>
      if n == 0 || ((mx == 0 || mx*h<=c) && (n<=1 || h*h<=c)) then
        (gen c base hs (d-n) (s-n*(h-base)) (if mx==0 && n>0 then h else mx)).map fun H =>
          if n == 0 then H else (h,n)::H
      else []

def profiles (q c : Nat) : List Profile :=
  let hs := divisors q c
  match hs.getLast? with
  | none => []
  | some base => if (q+1)*base <= c+q then gen c base hs.dropLast (q+1) (c+q-(q+1)*base) 0 else []

-- Each coordinate of a point pattern is the number of selected lines
-- through a support point of that weight.
def patterns : List Group → Nat → List (List Nat)
  | [], s => if s==0 then [[]] else []
  | (h,n)::hs,s =>
    (List.range (min n (s/h)+1)).flatMap fun z =>
      (patterns hs (s-h*z)).map (z::·)

def active (q c : Nat) (H : Profile) : Profile := H.filter fun a => c/a.1 < q

def choose2 (n : Nat) := n*(n-1)/2

def get (xs : List Nat) (i : Nat) : Nat := xs[i]?.getD 0

def bound (m target : Nat) (P : List (List Nat)) (f : List Nat → Nat) : Bool :=
  (P.any fun p => m*f p <= target) && (P.any fun p => target <= m*f p)

-- First and second incidence moments. For distinct directions, every pair
-- of selected lines meets in exactly one support point.
def momentsOK (q c : Nat) (H : Profile) : Bool :=
  let A := active q c H
  let P := patterns A q
  let m := q*q-c
  !P.isEmpty && (A.all fun a => c <= (q-1)*a.1) &&
  (A.zipIdx.all fun ((h,n),i) =>
    let k := q-c/h
    bound m (q*n*k) P (fun p => get p i) &&
    bound m (choose2 n*k*k) P (fun p => choose2 (get p i)) &&
    ((A.zipIdx.take i).all fun ((g,b),j) =>
      bound m (n*k*b*(q-c/g)) P (fun p => get p i * get p j)))

def filtered (q lo hi : Nat) : List (Nat × Profile) :=
  ((List.range (hi+1-lo)).map (·+lo)).flatMap fun c =>
    ((profiles q c).filter (momentsOK q c)).map (c,·)

-- The exact upper bound and equality profile at q=25. No native_decide.
theorem census25 : filtered 25 120 192 = [(120,[(20,1),(5,25)])] := by decide

-- At order 49, no larger complement can pass the arithmetic tests.
theorem census49 : filtered 49 336 768 = [
 (336,[(21,1),(14,1),(12,1),(8,9),(7,38)]),
 (336,[(21,1),(14,2),(12,1),(8,2),(7,44)]),
 (336,[(21,1),(14,3),(7,46)]),
 (336,[(21,1),(16,1),(14,1),(12,1),(7,46)]),
 (336,[(42,1),(7,49)])] := by decide

-- Exact integer separating inequalities for the four remaining spurious
-- order-49 profiles. Coordinates: 1, r_i, choose(r_i,2), r_i*r_j (j<i),
-- with i increasing in the descending-weight order.
def momentVector (p : List Nat) : List Int :=
  1 :: (p.zipIdx.flatMap fun (z,i) =>
    [Int.ofNat z,Int.ofNat (choose2 z)] ++ ((p.take i).map fun w => Int.ofNat (z*w)))

def targetVector (q c : Nat) (H : Profile) : List Int :=
  let A := active q c H
  Int.ofNat (q*q-c) :: (A.zipIdx.flatMap fun ((h,n),i) =>
    let k := q-c/h
    [Int.ofNat (q*n*k), Int.ofNat (choose2 n*k*k)] ++
      ((A.take i).map fun (g,b) => Int.ofNat (n*k*b*(q-c/g))))

def dot (x y : List Int) : Int := ((x.zip y).map fun (a,b) => a*b).sum

def separates (q c : Nat) (H : Profile) (Y : List Int) : Bool :=
  let P := patterns (active q c H) q
  Y.length == (targetVector q c H).length &&
  (P.all fun p => 0 <= dot Y (momentVector p)) && dot Y (targetVector q c H) < 0

theorem sep49_1 : separates 49 336 [(21,1),(14,1),(12,1),(8,9),(7,38)]
    [0,0,0,0,0,0,0,0,0,0,-1,0,0,0,1,0,0,0,0,0,0] = true := by decide

theorem sep49_2 : separates 49 336 [(21,1),(14,2),(12,1),(8,2),(7,44)]
    [0,0,0,0,0,0,0,0,-2,-2,0,0,0,0,1,0,0,0,0,0,0] = true := by decide

theorem sep49_3 : separates 49 336 [(21,1),(14,3),(7,46)]
    [0,0,0,0,12,-6,0,20,5,-12] = true := by decide

theorem sep49_4 : separates 49 336 [(21,1),(16,1),(14,1),(12,1),(7,46)]
    [0,-12,0,0,0,0,0,0,0,-11,0,0,0,12,0,0,2,0,-6,5,0] = true := by decide

-- The nonnegative sum principle used by the integer certificates.
theorem nonnegSum (xs : List Int) (h : ∀ x ∈ xs, 0 <= x) : 0 <= xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : 0 <= x := h x (by simp)
    have ht : 0 <= xs.sum := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons]
    omega

-- This is the numerical core of the all-odd planarity theorem.
theorem separate_groups (q w s u v B C : Int)
    (hq : 2 < q) (hs : s < (q-1)*w)
    (hb : q*(q-1)-(q-2)*u-s <= B)
    (hc : q*(q-1)-(q-2)*v-s <= C)
    (hbc : B+C <= q*(q-w)) : q-w < u+v := by
  apply Int.lt_of_not_ge
  intro hn
  have h : u+v <= q-w := by omega
  have hm := Int.mul_le_mul_of_nonneg_left h (show 0 <= q-2 by omega)
  simp only [Int.mul_add, Int.mul_sub, Int.sub_mul] at hm hb hc hbc hs
  omega

-- Near-minimal complement profiles used in the pencil/transport exclusions.
theorem near25 : filtered 25 75 120 = [
 (75,[(5,11),(3,15)]),(75,[(15,1),(5,5),(3,20)]),
 (100,[(5,21),(4,5)]),(100,[(10,1),(5,15),(4,10)]),
 (100,[(10,2),(5,9),(4,15)]),(100,[(20,1),(5,5),(4,20)]),
 (105,[(5,26)]),(110,[(10,1),(5,25)]),(120,[(20,1),(5,25)])] := by decide

theorem near49 : filtered 49 294 335 = [
 (294,[(7,43),(6,7)]),(294,[(14,1),(7,35),(6,14)]),
 (294,[(14,2),(7,27),(6,21)]),(294,[(14,3),(7,19),(6,28)]),
 (294,[(14,4),(7,11),(6,35)]),(294,[(21,1),(7,28),(6,21)]),
 (294,[(21,1),(14,1),(7,20),(6,28)]),(294,[(21,1),(14,2),(7,12),(6,35)]),
 (294,[(21,1),(14,3),(7,4),(6,42)]),(294,[(42,1),(7,7),(6,42)]),
 (301,[(7,50)]),(308,[(14,1),(7,49)]),(315,[(21,1),(7,49)]),
 (322,[(14,3),(7,47)])] := by decide

-- A deliberately permissive census: union all h occurring in profiles,
-- including those for which the separating certificates give contradictions.
def chPairs (q lo hi : Nat) : List (Nat × Nat) :=
  ((filtered q lo hi).flatMap fun (c,H) => H.map fun (h,_) => (c,h)).eraseDups

def pencilCost (q a b h r : Nat) : Nat :=
  let k := b/h
  let marked := q*q-a+q-h
  (r+q-marked%q)%q + (k-1)*((r+h)%q)+(q-k)*r

def pencilOK (q a b h E : Nat) : Bool :=
  (List.range q).any fun r =>
    let x := pencilCost q a b h r
    x <= E && (E-x)%q == 0

def nonparallel (q ell : Nat) (C : List (Nat × Nat)) : List ((Nat × Nat) × (Nat × Nat)) :=
  C.flatMap fun (a,h) => C.filterMap fun (b,k) =>
    if a<=b && q<=h+k && 2*q*q<=q*ell+a+b then
      let E := q*ell+a+b-2*q*q
      if pencilOK q a b k E && pencilOK q b a h E then some ((a,h),(b,k)) else none
    else none

-- Only near-frontier profiles are needed; use an overinclusive low-c list.
-- h=q-1 at c>q-1 is impossible analytically (see manuscript).
def coarsePairs (q lo hi : Nat) : List (Nat × Nat) :=
  ((List.range (hi+1-lo)).map (·+lo)).flatMap fun c =>
    (((List.range (q-1)).filter fun h => h>0 && c%h==0 && c/h<=q).map (c,·))

def high25 : List (Nat × Nat) := [(75,5),(75,3),(75,15),(100,5),(100,4),(100,10),(100,20),(105,5),(110,10),(110,5),(120,20),(120,5)]
def high49 : List (Nat × Nat) := [(294,7),(294,6),(294,14),(294,21),(294,42),(301,7),(308,14),(308,7),(315,21),(315,7),(322,14),(322,7),(336,21),(336,14),(336,12),(336,8),(336,7),(336,16),(336,42)]
theorem highCensus25 : chPairs 25 75 120 = high25 := by decide
theorem highCensus49 : chPairs 49 294 336 = high49 := by decide

-- The minimum over residues is attained at r=0 or r=q-h; the
-- manuscript proves this and the congruence of the cost with E mod q.
def minCost (q a b h : Nat) : Nat :=
  min (b-h+(a+h)%q) ((q-h)*(q-b/h)+a%q)

def fastNonparallel (q ell : Nat) (C : List (Nat × Nat)) : List ((Nat × Nat) × (Nat × Nat)) :=
  C.flatMap fun (a,h) => C.filterMap fun (b,k) =>
    if a<=b && q<=h+k && 2*q*q<=q*ell+a+b then
      let E := q*ell+a+b-2*q*q
      if minCost q a b k <= E && minCost q b a h <= E then some ((a,h),(b,k)) else none
    else none

-- Only maximal budgets need testing; feasibility is monotone in ell.
theorem nonparallel25 : fastNonparallel 25 44 (coarsePairs 25 30 74 ++ high25) = [] := by decide
theorem nonparallel49 : fastNonparallel 49 87 (coarsePairs 49 203 293 ++ high49) = [] := by decide

-- Return (completed hole count, residue, number of extra q-units).
def parallel (q maxC ell : Nat) : List (Nat × Nat × Nat) :=
  ((List.range maxC).map (·+(q*q-maxC))).filterMap fun b =>
    let r := b%q
    let used := 2*b+(q-2)*r
    if used<=q*ell && (q*ell-used)%q==0 then some (b,r,(q*ell-used)/q) else none

theorem parallel25 : ([41,42,43,44].map fun e => parallel 25 120 e) = [
  [],[(525,0,0)],[(525,0,1),(526,1,0)],
  [(525,0,2),(526,1,1),(527,2,0),(550,0,0)]] := by decide

theorem parallel49 : ([85,86,87].map fun e => parallel 49 336 e) = [
  [],[(2107,0,0)],[(2107,0,1),(2108,1,0)]] := by decide

-- Integer count consequences of the geometry and transport exclusions.
theorem bounds25 (ell T s R : Nat) (hR : R=625+24*(ell+T+s))
    (h : (T=0 ∧ 45<=ell) ∨ (T>0 ∧ 25*(25-T)+1+505<=25*ell ∧ T<=25)) : 1705<=R := by omega

theorem bounds49 (ell T s R : Nat) (hR : R=2401+48*(ell+T+s))
    (h : (T=0 ∧ 88<=ell) ∨ (T>0 ∧ 49*(49-T)+1+2065<=49*ell ∧ T<=49)) : 6625<=R := by omega

#print axioms census25
#print axioms census49
#print axioms sep49_1
#print axioms sep49_2
#print axioms sep49_3
#print axioms sep49_4
#print axioms nonnegSum
#print axioms separate_groups
#print axioms near25
#print axioms near49
#print axioms highCensus25
#print axioms highCensus49
#print axioms nonparallel25
#print axioms nonparallel49
#print axioms parallel25
#print axioms parallel49
#print axioms bounds25
#print axioms bounds49
end OddProfiles30
