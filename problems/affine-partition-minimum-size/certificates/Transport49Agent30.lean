import Std

/-! Finite incidence and transport-case arithmetic. The geometric arguments
are in order49-transport-refinement-agent30.md. No sorry or native_decide. -/
namespace Transport49Agent30
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev Group := Nat × Nat
abbrev Profile := List Group

def divisors (q c : Nat) : List Nat :=
  ((List.range q).filter fun h => h > 0 && c % h == 0 && c / h <= q).reverse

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

def patterns : List Group → Nat → List (List Nat)
  | [], s => if s==0 then [[]] else []
  | (h,n)::hs,s =>
    (List.range (min n (s/h)+1)).flatMap fun z =>
      (patterns hs (s-h*z)).map (z::·)

def active (q c : Nat) (H : Profile) : Profile := H.filter fun a => c/a.1 < q

def choose2 (n : Nat) : Nat := n*(n-1)/2

def get (xs : List Nat) (i : Nat) : Nat := xs[i]?.getD 0

def bound (m target : Nat) (P : List (List Nat)) (f : List Nat → Nat) : Bool :=
  (P.any fun p => m*f p <= target) && (P.any fun p => target <= m*f p)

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

def chPairs (q lo hi : Nat) : List (Nat × Nat) :=
  ((filtered q lo hi).flatMap fun (c,H) => H.map fun (h,_) => (c,h)).eraseDups

def minCost (q a b h : Nat) : Nat :=
  min (b-h+(a+h)%q) ((q-h)*(q-b/h)+a%q)

def nonparallel (q ell : Nat) (C : List (Nat × Nat)) : List ((Nat × Nat) × (Nat × Nat)) :=
  C.flatMap fun (a,h) => C.filterMap fun (b,k) =>
    if a<=b && q<=h+k && 2*q*q<=q*ell+a+b then
      let E := q*ell+a+b-2*q*q
      if minCost q a b k <= E && minCost q b a h <= E then some ((a,h),(b,k)) else none
    else none


theorem pairs147 : chPairs 49 147 166 = [(147,21),(147,7),(147,3),(160,5),(160,4),(160,8)] := by decide

theorem pairs167 : chPairs 49 167 186 = [(168,7),(168,6),(168,4),(168,8),(180,5),(180,4),(180,6),(180,9),(180,10),(180,12),(180,15),(180,18),(180,20)] := by decide

theorem pairs187 : chPairs 49 187 206 = [(196,7),(196,4),(196,14),(196,28)] := by decide

theorem pairs207 : chPairs 49 207 226 = [(210,7),(210,6),(210,5)] := by decide

theorem pairs227 : chPairs 49 227 246 = [(240,15),(240,8),(240,6),(240,5),(240,10),(240,12),(240,16),(245,7),(245,5),(245,35)] := by decide

theorem pairs247 : chPairs 49 247 266 = [] := by decide

theorem pairs267 : chPairs 49 267 286 = [] := by decide

theorem pairs287 : chPairs 49 287 306 = [(288,9),(288,8),(288,6),(288,12),(288,16),(288,18),(294,7),(294,6),(294,14),(294,21),(294,42),(301,7)] := by decide

theorem pairs307 : chPairs 49 307 326 = [(308,14),(308,7),(315,21),(315,7),(322,14),(322,7)] := by decide

theorem pairs327 : chPairs 49 327 336 = [(336,21),(336,14),(336,12),(336,8),(336,7),(336,16),(336,42)] := by decide

-- Below 147 the coarse divisor filter is sufficient; h=48 is impossible
-- for c>48 by the direction-sum argument in the earlier manuscript.
def coarse : List (Nat × Nat) := ((List.range 91).map (·+56)).flatMap fun c =>
  ((divisors 49 c).filter (· < 48)).map (c,·)

def high : List (Nat × Nat) := [(147,21),(147,7),(147,3),(160,5),(160,4),(160,8),(168,7),(168,6),(168,4),(168,8),(180,5),(180,4),(180,6),(180,9),(180,10),(180,12),(180,15),(180,18),(180,20),(196,7),(196,4),(196,14),(196,28),(210,7),(210,6),(210,5),(240,15),(240,8),(240,6),(240,5),(240,10),(240,12),(240,16),(245,7),(245,5),(245,35),(288,9),(288,8),(288,6),(288,12),(288,16),(288,18),(294,7),(294,6),(294,14),(294,21),(294,42),(301,7),(308,14),(308,7),(315,21),(315,7),(322,14),(322,7),(336,21),(336,14),(336,12),(336,8),(336,7),(336,16),(336,42)]

def compatible (u v : Nat × Nat) : Bool :=
  let (a,h) := u
  let (b,k) := v
  h+k>=49 && 4802<=4410+a+b &&
    minCost 49 a b k <= 4410+a+b-4802 && minCost 49 b a h <= 4410+a+b-4802

-- A compatible pair must contain a direction with h >= 25.
def noLargePair (C : List (Nat × Nat)) : Bool :=
  ((C.filter fun (_,h) => h>=25)).all fun u => !(C.any fun v => compatible u v)

theorem nonparallel90 : noLargePair (coarse ++ high) = true := by decide

def parallel (q maxC ell : Nat) : List (Nat × Nat × Nat) :=
  ((List.range maxC).map (·+(q*q-maxC))).filterMap fun b =>
    let r := b%q
    let used := 2*b+(q-2)*r
    if used<=q*ell && (q*ell-used)%q==0 then some (b,r,(q*ell-used)/q) else none

theorem parallel88 : parallel 49 336 88 =
  [(2107,0,2),(2108,1,1),(2109,2,0),(2156,0,0)] := by decide

theorem parallel89 : parallel 49 336 89 =
  [(2107,0,3),(2108,1,2),(2109,2,1),(2110,3,0),(2156,0,1),(2157,1,0)] := by decide

theorem parallel90 : parallel 49 336 90 =
  [(2107,0,4),(2108,1,3),(2109,2,2),(2110,3,1),(2111,4,0),
   (2156,0,2),(2157,1,1),(2158,2,0),(2205,0,0)] := by decide

def pActive (c : Nat) (H : Profile) : Bool := (active 49 c H).all fun (h,_) => h%7==0

def countActive (c : Nat) (H : Profile) : Nat := ((active 49 c H).map Prod.snd).sum

theorem near290 : (filtered 49 290 335).all (fun (c,H) => pActive c H) = true := by decide

theorem endpoint245 : filtered 49 245 245 =
  [(245,[(7,22),(5,28)]),(245,[(35,1),(7,7),(5,42)])] := by decide

theorem endpoint294 : (filtered 49 294 294).all (fun (c,H) =>
  pActive c H && 8 <= countActive c H && countActive c H % 7 == 1 && (active 49 c H).any (fun (h,_) => h==7)) = true := by decide

theorem near243 : ((filtered 49 243 335).map Prod.fst).eraseDups =
  [245,288,294,301,308,315,322] := by decide

theorem profile288 : (filtered 49 288 288).all (fun (_,H) =>
  (active 49 288 H).any (fun (h,_) => h==6)) = true := by decide

theorem upperNonmultiple : (filtered 49 301 335).all (fun (c,H) =>
  (active 49 c H).all (fun (h,_) => 2 < 49-c/h)) = true := by decide

theorem endpoint196 : filtered 49 196 196 =
  [(196,[(7,15),(4,35)]),(196,[(14,3),(7,5),(4,42)]),(196,[(28,1),(7,7),(4,42)])] := by decide

-- Elementary point-pencil bound for an irreducible factor, and two good normals.
theorem completion_bounds (d G : Nat) (hd : 2<=d ∧ d<=4) (hG : 43<=G ∧ G<=47) :
  d*G-8 > 1+50*(d-1) := by
  have hh : d=2 ∨ d=3 ∨ d=4 := by omega
  rcases hh with h|h|h <;> subst d <;> omega

theorem good_normals : 6*47 < 9*49 ∧ 4^2 < 43-8 := by decide

theorem support90 (r : Nat) (h : r<=4) : 42+r<=46 ∧ 42+2*r<=50 := by omega

theorem five_row_residue (r : Nat) (h : r<=2) : 49*r+7*r<245 := by omega

theorem residual294 (n r : Nat) (hn : 8<=n) (hm : n%7=1) (hr : r<=2)
    (h : 1+6*(n-r)<=49+r) : n=8 := by omega

theorem improved_lower (ell T s R : Nat) (hR : R=2401+48*(ell+T+s))
    (h : (T=0 ∧ 90<=ell) ∨ (T>0 ∧ 49*(49-T)+1+2065<=49*ell ∧ T<=49)) : 6721<=R := by omega

theorem signed_support (r j : Nat) (h : r+j=2) : 336-294+2*r <= 47-j := by omega

theorem coefficients (r j : Nat) (h : r+j=2) : 42 < 47-j := by omega

theorem all_active_too_large : 245 < 1+50*(7-1) := by decide

theorem residual_count (n : Nat) (h : 8 <= n) (h' : 1+6*n <= 49) : n=8 := by omega


#print axioms pairs147
#print axioms pairs167
#print axioms pairs187
#print axioms pairs207
#print axioms pairs227
#print axioms pairs247
#print axioms pairs267
#print axioms pairs287
#print axioms pairs307
#print axioms pairs327
#print axioms nonparallel90
#print axioms parallel88
#print axioms parallel89
#print axioms parallel90
#print axioms near290
#print axioms endpoint245
#print axioms endpoint294
#print axioms near243
#print axioms profile288
#print axioms upperNonmultiple
#print axioms endpoint196
#print axioms completion_bounds
#print axioms good_normals
#print axioms support90
#print axioms five_row_residue
#print axioms residual294
#print axioms improved_lower
#print axioms signed_support
#print axioms coefficients
#print axioms all_active_too_large
#print axioms residual_count
end Transport49Agent30
