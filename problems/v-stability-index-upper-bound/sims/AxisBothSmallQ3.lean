import Std
namespace AxisBothSmallQ3

-- The swapped one-block geometry, with a=1, needs no inequality between P,Q.
theorem swap_one_block (g lambda P Q : Int) (hg : g > lambda ∧ lambda > 0) (hp : P≥4) (hq : Q≥4) :
    P+P=2*P ∧ 0 < (g-lambda)*Q ∧ (g-lambda)*Q < g*Q-2 := by
  have h : 0 < (g-lambda)*Q := Int.mul_pos (by omega) (by omega)
  have h' : Q ≤ lambda*Q := by
    have := Int.mul_le_mul_of_nonneg_right (by omega : 1≤lambda) (by omega : 0≤Q)
    simpa using this
  rw [Int.sub_mul] at h ⊢
  omega

-- For complementary half-grid shifts, a wrap from Z to L forces u+v>d/2.
theorem wrapped_half (d z l w u v : Int)
    (hz : 2*z<d) (hl : l=z+2*v-d) (hw : w=l+u-v) (hwn : 0≤w) :
    d<2*(u+v) := by omega

theorem no_wrap_half (d z l v : Int)
    (hz : 0≤z) (hl : l=z+2*v) (h : 2*l<d) : 4*v<d := by omega

theorem mirror_no_wrap (d z l u v : Int)
    (hz : 0≤z) (hl : l=z+2*v) (hd : l+2*u<d) : 2*(u+v)<d := by omega

theorem equal_gain_two (gamma : Int) (h : gamma=2*gamma-2) : gamma=2 := by omega

theorem half_grid_cap (d r u rho A c : Int)
    (h : 0≤rho ∧ rho<d) (hd : 0<d)
    (hc : r+rho= A*d-u+c*d) : r+rho = (A+c)*d-u := by
  rw [Int.add_mul]
  omega

-- For fixed small Q, all private rows have residual r_i=(bin_i+1)d/Q-1.
-- Shared weights are odd half-units a_i*d/(2Q), with a_i<Q/2.
abbrev Row := Int × Int
abbrev Profile := (Int × Int) × List Row

def opts (Q : Int) : List Row :=
  (List.range Q.toNat).flatMap fun (w : Nat) =>
    (List.range Q.toNat).filterMap fun (r : Nat) =>
      let b : Int := (w:Int)+1
      let z : Int := r
      if 2*b<Q && (z+1) % (Int.gcd b Q : Int) == 0 && (z+b)%Q+2*b<Q then some (b,z) else none

def rowLists (options : List Row) : Nat → Int → List (List Row)
  | 0, rem => if rem==0 then [[]] else []
  | n+1, rem =>
    if rem==0 then [[]]
    else (options.zipIdx).flatMap fun (p,i) =>
      if p.1≤rem then (rowLists (options.drop i) n (rem-p.1)).map (p::·) else []

def profiles (Q : Int) : List Profile :=
  (List.range Q.toNat).flatMap fun (i : Nat) =>
    (List.range Q.toNat).flatMap fun (j : Nat) =>
      let a : Int := 2*(i:Int)+1
      let b : Int := 2*(j:Int)+1
      if a≤b && 2*b<Q then
        let mass := Q-(a+b)/2
        (List.range Q.toNat).flatMap fun (h : Nat) =>
          (List.range Q.toNat).flatMap fun (e : Nat) =>
            let hj : Int := (h:Int)+1
            let ell : Int := (e:Int)+1
            if hj+ell≤mass && 3*ell≤Q then
              (rowLists (opts Q) Q.toNat (mass-hj-ell)).filterMap fun rest =>
                let p := (hj,(-2*hj-1)%Q)::(ell,Q-1)::rest
                if p.foldl (fun x (w,r) => x+(r+2*w)/Q) 0 == 2 then some ((a,b),p) else none
            else []
      else []

def residual (Q t : Int) (p : Row) : Int := (p.2-t*p.1)%Q

def caps (Q t : Int) (p : List Row) : Int :=
  p.foldl (fun x (w,r) => x+(t*w-r+Q-1)/Q) 0

def axisFilter (Q : Int) (p : Profile) : Bool :=
  let (a,b) := p.1
  let H := Q-1
  let gamma := H-caps Q H p.2-(a-1)/2-(b-1)/2
  gamma==2 && (List.range (2*Q-2).toNat).all (fun (n : Nat) =>
    let t : Int := (n:Int)
    t==H || t-caps Q t p.2-((a-1)/2+((t-H)*a+2*Q-1)/(2*Q))-((b-1)/2+((t-H)*b+2*Q-1)/(2*Q))<gamma)

def deletionLB (Q t l a b : Int) (p : List Row) : Int :=
  (l*a+2*Q-1)/(2*Q)+(l*b)/(2*Q)+p.foldl (fun x row => x+(residual Q t row+l*row.1)/Q) 0

def additionUB (Q t l a b : Int) (p : List Row) : Int :=
  (l*a)/(2*Q)+(l*b+2*Q-1)/(2*Q)+p.foldl (fun x row => x+(l*row.1-residual Q t row+Q-1)/Q) 0

def hit (Q t : Int) (p : List Row) (i : Nat) : Bool :=
  residual Q t (p[i]?.getD (0,0))==Q-1

def allowed (Q a b : Int) (p : List Row) : List (Int×Bool) :=
  (List.range (2*Q-3).toNat).filterMap fun (n : Nat) =>
    let t : Int := (n:Int)+1
    let upper := if t<Q then Q-1 else 2*Q-3
    let ls := (List.range t.toNat).map (fun (i : Nat) => (i:Int)+1)
    let delBad := ls.any fun l =>
      let L := deletionLB Q t l a b p
      L>l || (L==l && (hit Q (t-l) p 0 || (t>l && hit Q (t-l) p 1)))
    let addBad := (List.range (upper-t).toNat).any fun (i : Nat) =>
      let l : Int := (i:Int)+1
      additionUB Q t l a b p≤l && (hit Q (t+l) p 0 || hit Q (t+l) p 1)
    if delBad || addBad then none
    else some (t, deletionLB Q t t a b p==t)

def survives (Q : Int) (p : Profile) : Bool :=
  if !axisFilter Q p then false else
    let A := allowed Q p.1.1 p.1.2 p.2
    let B := allowed Q p.1.2 p.1.1 p.2
    !A.isEmpty && !B.isEmpty && !( (A++B).all (fun x => x.2 && x.1==(A.head!).1) )

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem q5_profile_count : (profiles 5).length=5 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem q6_profile_count : (profiles 6).length=23 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem q5_no_survivor : (profiles 5).all (fun p => !survives 5 p)=true := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem q6_no_survivor : (profiles 6).all (fun p => !survives 6 p)=true := by decide

#print axioms swap_one_block
#print axioms wrapped_half
#print axioms no_wrap_half
#print axioms mirror_no_wrap
#print axioms equal_gain_two
#print axioms q5_profile_count
#print axioms q6_profile_count
#print axioms q5_no_survivor
#print axioms q6_no_survivor
end AxisBothSmallQ3
