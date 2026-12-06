import Std

/-! Independent algebraic core for the Desai arbitrary-cycle-type transform.
    No Mathlib.  All finite sums, subset operators and factorial weights are
    literal definitions over exact rationals.  The character and labelled
    generating-function identifications are analytic, in the accompanying proof. -/
namespace DesaiSubsetAgent46
set_option maxHeartbeats 1000000

-- Unnormalized rising basis R_q(x)=(x+1)...(x+q).
def rise (x : Rat) : Nat → Rat
  | 0 => 1
  | q+1 => rise x q * (x+(q:Rat)+1)

theorem rise_shift (x : Rat) (q : Nat) :
    (x+1)*rise (x+1) q = (x+(q:Rat)+1)*rise x q := by
  induction q with
  | zero => simp [rise]; grind
  | succ q ih =>
    simp only [rise]
    have he : ((q+1:Nat):Rat) = (q:Rat)+1 := by grind
    rw [he]
    calc
      (x+1)*(rise (x+1) q*(x+1+(q:Rat)+1)) =
          ((x+1)*rise (x+1) q)*(x+1+(q:Rat)+1) := by grind
      _ = ((x+(q:Rat)+1)*rise x q)*(x+1+(q:Rat)+1) := by rw [ih]
      _ = (x+((q:Rat)+1)+1)*(rise x q*(x+(q:Rat)+1)) := by grind

-- The antidifference operator diagonalizes on this basis.
def op (n : Rat) (f : Rat → Rat) (x : Rat) : Rat :=
  (n-x)*f x+(x+1)*f (x+1)

theorem eigen (n x : Rat) (q : Nat) :
    op n (fun t => rise t q) x = (n+(q:Rat)+1)*rise x q := by
  unfold op
  rw [rise_shift]
  grind

def polyFrom (q : Nat) (cs : List Rat) (x : Rat) : Rat :=
  match cs with
  | [] => 0
  | c::xs => c*rise x q+polyFrom (q+1) xs x

def inverseFrom (n : Nat) (q : Nat) (cs : List Rat) : List Rat :=
  match cs with
  | [] => []
  | c::xs => (c/((n:Rat)+(q:Rat)+1))::inverseFrom n (q+1) xs

theorem positive_den (n q : Nat) : (n:Rat)+(q:Rat)+1 ≠ 0 := by
  grind

theorem op_inverse (n q : Nat) (cs : List Rat) (x : Rat) :
    op (n:Rat) (polyFrom q (inverseFrom n q cs)) x = polyFrom q cs x := by
  induction cs generalizing q with
  | nil => simp [op,polyFrom,inverseFrom,Rat.add_zero]
  | cons c xs ih =>
    simp only [op,polyFrom,inverseFrom]
    have htail := ih (q+1)
    unfold op at htail
    have he := eigen (n:Rat) x q
    unfold op at he
    have hc := Rat.div_mul_cancel (a:=c) (positive_den n q)
    calc
      ((n:Rat)-x)*(c/((n:Rat)+(q:Rat)+1)*rise x q+polyFrom (q+1) (inverseFrom n (q+1) xs) x) +
          (x+1)*(c/((n:Rat)+(q:Rat)+1)*rise (x+1) q+polyFrom (q+1) (inverseFrom n (q+1) xs) (x+1)) =
        c/((n:Rat)+(q:Rat)+1)*(((n:Rat)-x)*rise x q+(x+1)*rise (x+1) q) +
          (((n:Rat)-x)*polyFrom (q+1) (inverseFrom n (q+1) xs) x+
          (x+1)*polyFrom (q+1) (inverseFrom n (q+1) xs) (x+1)) := by grind
      _ = c*rise x q+polyFrom (q+1) xs x := by rw [he,htail]; grind

-- Exact inverse-binomial weights via factorials.  At the upper endpoint
-- B(n) is defined without any 0/0 expression.
def fac : Nat → Rat
  | 0 => 1
  | t+1 => ((t:Rat)+1)*fac t

theorem fac_pos (t : Nat) : 0 < fac t := by
  induction t with
  | zero => decide
  | succ t ih =>
    unfold fac
    exact Rat.mul_pos (by grind) ih

def alt : Nat → Rat
  | 0 => 1
  | j+1 => -alt j

def aWeight (n j : Nat) : Rat := alt j*fac j*fac (n-1-j)/fac (n-1)
def bWeight (n j : Nat) : Rat := alt j*fac j*fac (n-j)/fac (n-1)

theorem b_left (n j : Nat) (hj : j<n) :
    bWeight n j = ((n:Rat)-(j:Rat))*aWeight n j := by
  have he : n-j=(n-1-j)+1 := by omega
  have hcast : ((n-1-j:Nat):Rat)+1 = (n:Rat)-(j:Rat) := by
    have hi : ((n-1-j:Nat):Int)+1 = (n:Int)-(j:Int) := by omega
    have hr := congrArg (fun x : Int => (x:Rat)) hi
    simpa only [Rat.intCast_add,Rat.intCast_one,Rat.intCast_sub,Rat.intCast_natCast] using hr
  unfold bWeight aWeight
  rw [he,fac,hcast]
  grind [Rat.div_def]

theorem b_right (n j : Nat) (hj : j<n) :
    bWeight n (j+1) = -((j:Rat)+1)*aWeight n j := by
  have he : n-(j+1)=n-1-j := by omega
  unfold bWeight aWeight
  rw [alt,fac,he]
  grind [Rat.div_def]

def B (n j : Nat) (R : Rat → Rat) : Rat := bWeight n j*R (j:Rat)

theorem single_step (n j : Nat) (R : Rat → Rat) (hj : j<n) :
    aWeight n j*op (n:Rat) R (j:Rat) = B n j R - B n (j+1) R := by
  unfold B op
  rw [b_left n j hj,b_right n j hj]
  have he : ((j+1:Nat):Rat) = (j:Rat)+1 := by grind
  rw [he]
  grind

-- A finite interval, with start and length as independent natural numbers.
def sumFrom (f : Nat → Rat) (s : Nat) : Nat → Rat
  | 0 => 0
  | l+1 => f s+sumFrom f (s+1) l

theorem sum_congr (f g : Nat → Rat) (s l : Nat)
    (h : ∀ j, s<=j → j<s+l → f j=g j) : sumFrom f s l=sumFrom g s l := by
  induction l generalizing s with
  | zero => rfl
  | succ l ih =>
    simp only [sumFrom]
    rw [h s (by omega) (by omega),ih (s+1) (by intro j h1 h2; apply h <;> omega)]

theorem sum_add (f g : Nat → Rat) (s l : Nat) :
    sumFrom (fun j => f j+g j) s l=sumFrom f s l+sumFrom g s l := by
  induction l generalizing s with
  | zero => simp [sumFrom,Rat.add_zero]
  | succ l ih => simp only [sumFrom,ih]; grind

theorem sum_sub (f g : Nat → Rat) (s l : Nat) :
    sumFrom (fun j => f j-g j) s l=sumFrom f s l-sumFrom g s l := by
  induction l generalizing s with
  | zero => simp [sumFrom,Rat.sub_self]
  | succ l ih => simp only [sumFrom,ih]; grind

theorem sum_mul (a : Rat) (f : Nat → Rat) (s l : Nat) :
    sumFrom (fun j => a*f j) s l=a*sumFrom f s l := by
  induction l generalizing s with
  | zero => simp [sumFrom]
  | succ l ih => simp only [sumFrom,ih]; grind

theorem telescope (n s l : Nat) (R : Rat → Rat) (hl : s+l<=n) :
    sumFrom (fun j => aWeight n j*op (n:Rat) R (j:Rat)) s l = B n s R-B n (s+l) R := by
  induction l generalizing s with
  | zero => simp [sumFrom,Rat.sub_self]
  | succ l ih =>
    simp only [sumFrom]
    rw [single_step n s R (by omega),ih (s+1) (by omega)]
    have he : s+1+l=s+(l+1) := by omega
    rw [he]
    grind

-- Alternating subset-sum functional: distinct equal-length cycles are distinct
-- factors, exactly as required by the hook generating polynomial.
def subsetDiff (ds : List Nat) (f : Nat → Rat) (s : Nat) : Rat :=
  match ds with
  | [] => f s
  | d::rest => subsetDiff rest f s-subsetDiff rest f (s+d)

theorem subset_sub (ds : List Nat) (f g : Nat → Rat) (s : Nat) :
    subsetDiff ds (fun j => f j-g j) s = subsetDiff ds f s-subsetDiff ds g s := by
  induction ds generalizing s with
  | nil => rfl
  | cons d ds ih => simp only [subsetDiff,ih]; grind

theorem subset_mul (ds : List Nat) (a : Rat) (f : Nat → Rat) (s : Nat) :
    subsetDiff ds (fun j => a*f j) s=a*subsetDiff ds f s := by
  induction ds generalizing s with
  | nil => rfl
  | cons d ds ih => simp only [subsetDiff,ih]; grind

theorem subset_congr (ds : List Nat) (f g : Nat → Rat) (s : Nat)
    (h : ∀ d, s<=d → d<=s+ds.sum → f d=g d) : subsetDiff ds f s=subsetDiff ds g s := by
  induction ds generalizing s with
  | nil => exact h s (by omega) (by simp)
  | cons d ds ih =>
    simp only [subsetDiff]
    have hsum : (d::ds).sum=d+ds.sum := rfl
    rw [ih s (by intro j h1 h2; apply h <;> omega),ih (s+d) (by intro j h1 h2; apply h <;> omega)]

theorem subset_constant (ds : List Nat) (c : Rat) (s : Nat) (h : ds ≠ []) :
    subsetDiff ds (fun _ => c) s=0 := by
  induction ds generalizing s with
  | nil => contradiction
  | cons d ds ih =>
    by_cases h' : ds=[]
    · subst ds; simp [subsetDiff,Rat.sub_self]
    · simp only [subsetDiff,ih s h',ih (s+d) h',Rat.sub_self]

-- Commutation of finite summation with the signed subset transform.
theorem sum_subset (ds : List Nat) (f : Nat → Nat → Rat) (u s l : Nat) :
    sumFrom (fun j => subsetDiff ds (f j) u) s l =
      subsetDiff ds (fun d => sumFrom (fun j => f j d) s l) u := by
  induction ds generalizing u with
  | nil => rfl
  | cons d ds ih =>
    simp only [subsetDiff]
    rw [sum_sub,ih u,ih (u+d)]

-- Indicator-cutoff version of the same telescoping identity.
theorem cutoff_step (n d j : Nat) (R : Rat → Rat) (hj : j<n) :
    (if d<=j then aWeight n j*op (n:Rat) R (j:Rat) else 0) =
      B n (max j d) R-B n (max (j+1) d) R := by
  by_cases hd : d<=j
  · rw [ite_eq_left hd,Nat.max_eq_left hd,Nat.max_eq_left (by omega : d<=j+1)]
    exact single_step n j R hj
  · rw [ite_eq_right hd,Nat.max_eq_right (by omega : j<=d),Nat.max_eq_right (by omega : j+1<=d),Rat.sub_self]

theorem cutoff_tel (n d s l : Nat) (R : Rat → Rat) (hl : s+l<=n) :
    sumFrom (fun j => if d<=j then aWeight n j*op (n:Rat) R (j:Rat) else 0) s l =
      B n (max s d) R-B n (max (s+l) d) R := by
  induction l generalizing s with
  | zero => simp [sumFrom,Rat.sub_self]
  | succ l ih =>
    simp only [sumFrom]
    rw [cutoff_step n d s R (by omega),ih (s+1) (by omega)]
    have he : s+1+l=s+(l+1) := by omega
    rw [he]
    grind

-- H(j) is the coefficient of z^j in prod(1-z^d)/(1-z).
def hookH (ds : List Nat) (j : Nat) : Rat :=
  subsetDiff ds (fun d => if d<=j then 1 else 0) 0

theorem hookH_positive_start (ds : List Nat) (s : Nat) (hs : 0<s) :
    subsetDiff ds (fun d => if d<=0 then 1 else 0) s=0 := by
  induction ds generalizing s with
  | nil => simp [subsetDiff,show ¬s<=0 by omega]
  | cons d ds ih => simp only [subsetDiff,ih s hs,ih (s+d) (by omega),Rat.sub_self]

theorem hookH_zero (ds : List Nat) (hp : ∀ d ∈ ds, 0<d) : hookH ds 0=1 := by
  induction ds with
  | nil => simp [hookH,subsetDiff]
  | cons d ds ih =>
    have hp' : ∀ a ∈ ds, 0<a := by intro a ha; exact hp a (by simp [ha])
    have hd := hp d (by simp)
    have hh := ih hp'
    unfold hookH at hh ⊢
    simp only [subsetDiff,Nat.zero_add,hh,hookH_positive_start ds d hd]
    grind

-- The central theorem: arbitrary finite positive cycle type, no fixed-tail
-- assumption and no disjointness assumption on the subset-sum intervals.
theorem arbitrary_hook_transform (ds : List Nat) (n : Nat) (cs : List Rat)
    (hs : ds.sum=n) (hne : ds ≠ []) :
    sumFrom (fun j => aWeight n j*polyFrom 0 cs (j:Rat)*hookH ds j) 0 n =
      subsetDiff ds (fun d => B n d (polyFrom 0 (inverseFrom n 0 cs))) 0 := by
  let R := polyFrom 0 (inverseFrom n 0 cs)
  let F := fun j d : Nat => if d<=j then aWeight n j*op (n:Rat) R (j:Rat) else 0
  calc
    sumFrom (fun j => aWeight n j*polyFrom 0 cs (j:Rat)*hookH ds j) 0 n =
        sumFrom (fun j => subsetDiff ds (F j) 0) 0 n := by
      apply sum_congr
      intro j hj hj'
      unfold hookH
      rw [← subset_mul ds (aWeight n j*polyFrom 0 cs (j:Rat))]
      apply subset_congr
      intro d hd hd'
      unfold F R
      rw [op_inverse]
      by_cases h : d<=j <;> simp [h]
    _ = subsetDiff ds (fun d => sumFrom (fun j => F j d) 0 n) 0 := sum_subset ds F 0 0 n
    _ = subsetDiff ds (fun d => B n d R-B n n R) 0 := by
      apply subset_congr
      intro d hd hd'
      have hdn : d<=n := by omega
      unfold F
      rw [cutoff_tel n d 0 n R (by omega)]
      simp [Nat.max_eq_left hdn]
    _ = subsetDiff ds (fun d => B n d R) 0 := by
      rw [subset_sub,subset_constant ds (B n n R) 0 hne]
      grind

-- Relate the exact factorial weight to n / binomial(n,j).
def chooseRat (n j : Nat) : Rat := fac n/(fac j*fac (n-j))

theorem fac_pred (n : Nat) (hn : 0<n) : fac n=(n:Rat)*fac (n-1) := by
  cases n with
  | zero => omega
  | succ m => simp [fac,Rat.natCast_add]

theorem choose_nonzero (n j : Nat) : chooseRat n j ≠ 0 := by
  have h1 : fac n ≠ 0 := Rat.ne_of_gt (fac_pos n)
  have h2 : fac j ≠ 0 := Rat.ne_of_gt (fac_pos j)
  have h3 : fac (n-j) ≠ 0 := Rat.ne_of_gt (fac_pos (n-j))
  unfold chooseRat
  grind [Rat.div_def]

theorem b_choose (n j : Nat) (hn : 0<n) :
    bWeight n j=(n:Rat)*alt j/chooseRat n j := by
  have h1 : fac (n-1) ≠ 0 := Rat.ne_of_gt (fac_pos (n-1))
  have h2 : fac j ≠ 0 := Rat.ne_of_gt (fac_pos j)
  have h3 : fac (n-j) ≠ 0 := Rat.ne_of_gt (fac_pos (n-j))
  have h4 : chooseRat n j ≠ 0 := choose_nonzero n j
  have h5 : (n:Rat) ≠ 0 := by simpa using Nat.ne_of_gt hn
  have h6 : fac n ≠ 0 := Rat.ne_of_gt (fac_pos n)
  unfold bWeight chooseRat at *
  rw [fac_pred n hn] at h4 ⊢
  grind [Rat.div_def]

theorem choose_sym (n j : Nat) (hj : j<=n) : chooseRat n (n-j)=chooseRat n j := by
  unfold chooseRat
  rw [show n-(n-j)=j by omega,Rat.mul_comm (fac (n-j)) (fac j)]

theorem choose_zero (n : Nat) : chooseRat n 0=1 := by
  unfold chooseRat
  have h : fac n ≠ 0 := Rat.ne_of_gt (fac_pos n)
  simp [fac,Rat.one_mul]
  grind [Rat.div_def]

theorem choose_self (n : Nat) : chooseRat n n=1 := by
  have h := choose_sym n 0 (Nat.zero_le _)
  simpa [choose_zero] using h

theorem alt_mul (i j : Nat) : alt (i+j)=alt i*alt j := by
  induction j with
  | zero => simp [alt]
  | succ j ih => rw [show i+(j+1)=(i+j)+1 by omega,alt,alt,ih,Rat.mul_neg]

theorem alt_sq (i : Nat) : alt i*alt i=1 := by
  induction i with
  | zero => simp [alt]
  | succ i ih => simp only [alt]; grind

theorem alt_complement (n d : Nat) (hd : d<=n) : alt (n-d)=alt n*alt d := by
  have h := alt_mul (n-d) d
  rw [show n-d+d=n by omega] at h
  have hh := alt_sq d
  grind

-- The literal two-mark polynomial and the antidifference for alpha=(2).
def twoCS (n : Nat) : List Rat := [(n:Rat)+1,-1]

theorem two_poly (n : Nat) (x : Rat) : polyFrom 0 (twoCS n) x=(n:Rat)-x := by
  simp [twoCS,polyFrom,rise]
  grind

theorem two_inverse (n : Nat) (x : Rat) :
    polyFrom 0 (inverseFrom n 0 (twoCS n)) x=((n:Rat)+1-x)/((n:Rat)+2) := by
  have h1 : (n:Rat)+1 ≠ 0 := by grind
  have h2 : (n:Rat)+2 ≠ 0 := by grind
  simp [twoCS,inverseFrom,polyFrom,rise]
  grind [Rat.div_def]

-- Endpoint-corrected direct hook sum for two marks in the same cycle.
def twoMarkedX (n j : Nat) : Rat :=
  if j=0 then (n:Rat)*((n:Rat)-1)/2 else (n:Rat)-(j:Rat)

def twoHook (ds : List Nat) (n : Nat) : Rat :=
  sumFrom (fun j => aWeight n j*twoMarkedX n j*hookH ds j) 0 n /
    ((n:Rat)*((n:Rat)-1))

theorem a_zero (n : Nat) : aWeight n 0=1 := by
  have h : fac (n-1) ≠ 0 := Rat.ne_of_gt (fac_pos (n-1))
  simp [aWeight,alt,fac,Rat.one_mul]
  grind [Rat.div_def]

theorem two_hook_transform (ds : List Nat) (n : Nat) (hn : 0<n)
    (hs : ds.sum=n) (hne : ds ≠ []) (hp : ∀ d ∈ ds, 0<d) :
    twoHook ds n =
      ((n:Rat)*((n:Rat)-3)/2 + subsetDiff ds (fun d =>
        (n:Rat)*alt d/chooseRat n d*(((n:Rat)+1-(d:Rat))/((n:Rat)+2))) 0) /
      ((n:Rat)*((n:Rat)-1)) := by
  have hmain := arbitrary_hook_transform ds n (twoCS n) hs hne
  have hc : ∀ j, twoMarkedX n j = polyFrom 0 (twoCS n) (j:Rat) +
      (if j=0 then (n:Rat)*((n:Rat)-3)/2 else 0) := by
    intro j
    rw [two_poly]
    by_cases hj : j=0
    · subst j; simp [twoMarkedX]; grind
    · simp [twoMarkedX,hj,Rat.add_zero]
  have hsplit :
      sumFrom (fun j => aWeight n j*twoMarkedX n j*hookH ds j) 0 n =
        sumFrom (fun j => aWeight n j*polyFrom 0 (twoCS n) (j:Rat)*hookH ds j) 0 n +
        (n:Rat)*((n:Rat)-3)/2 := by
    obtain ⟨l,rfl⟩ : ∃ l, n=l+1 := ⟨n-1,by omega⟩
    simp only [sumFrom]
    rw [hc 0,a_zero,hookH_zero ds hp]
    have he : sumFrom (fun j => aWeight (l+1) j*twoMarkedX (l+1) j*hookH ds j) 1 l =
        sumFrom (fun j => aWeight (l+1) j*polyFrom 0 (twoCS (l+1)) (j:Rat)*hookH ds j) 1 l := by
      apply sum_congr
      intro j hj hj'
      rw [hc j]
      simp [show j≠0 by omega,Rat.add_zero]
    rw [he]
    grind
  unfold twoHook
  rw [hsplit,hmain]
  have hB : subsetDiff ds (fun d => B n d (polyFrom 0 (inverseFrom n 0 (twoCS n)))) 0 =
      subsetDiff ds (fun d => (n:Rat)*alt d/chooseRat n d*(((n:Rat)+1-(d:Rat))/((n:Rat)+2))) 0 := by
    apply subset_congr
    intro d hd hd'
    rw [B,b_choose n d hn,two_inverse]
  rw [hB]
  grind

-- Collapse the four subset terms for two cycles.  The parity is encoded
-- by alt n = +/-1, with no numerical approximation.
theorem two_cycle_raw (n d : Nat) (hd : 0<d) (hdn : d<n) :
    twoHook [d,n-d] n =
      ((n:Rat)-3)/(2*((n:Rat)-1)) +
      (((n:Rat)+1)+alt n-alt d/chooseRat n d*
        (((n:Rat)+1-(d:Rat))+alt n*((d:Rat)+1))) /
        (((n:Rat)-1)*((n:Rat)+2)) := by
  have hn : 0<n := by omega
  have hs : ([d,n-d]:List Nat).sum=n := by simp; omega
  have hp : ∀ a ∈ [d,n-d], 0<a := by
    intro a ha; simp at ha; rcases ha with h|h <;> omega
  have hcast : ((n-d:Nat):Rat)=(n:Rat)-(d:Rat) := by
    have hi : ((n-d:Nat):Int)=(n:Int)-(d:Int) := by omega
    simpa only [Rat.intCast_natCast,Rat.intCast_sub] using congrArg (fun x : Int => (x:Rat)) hi
  have h0 : (n:Rat) ≠ 0 := by simpa using Nat.ne_of_gt hn
  have h1 : (n:Rat)-1 ≠ 0 := by
    have hn' : 1<n := by omega
    have hlt : (1:Rat)<(n:Rat) := by exact Rat.natCast_lt_natCast.mpr hn'
    grind
  have h2 : (n:Rat)+2 ≠ 0 := by grind
  have h3 := choose_nonzero n d
  rw [two_hook_transform [d,n-d] n hn hs (by simp) hp]
  simp only [subsetDiff,Nat.zero_add,show d+(n-d)=n by omega,choose_zero,choose_self,alt,
    choose_sym n d (by omega),alt_complement n d (by omega),hcast]
  simp only [Rat.div_def,Rat.inv_mul_rev]
  clear hp hs
  grind

theorem two_cycle_even (n d : Nat) (hd : 0<d) (hdn : d<n) (he : alt n=1) :
    twoHook [d,n-d] n = (1:Rat)/2-alt d/(((n:Rat)-1)*chooseRat n d) := by
  have h1 : (n:Rat)-1 ≠ 0 := by
    have hn' : 1<n := by omega
    have hlt : (1:Rat)<(n:Rat) := Rat.natCast_lt_natCast.mpr hn'
    grind
  have h2 : (n:Rat)+2 ≠ 0 := by grind
  have h3 := choose_nonzero n d
  rw [two_cycle_raw n d hd hdn,he]
  grind [Rat.div_def]

theorem two_cycle_odd (n d : Nat) (hd : 0<d) (hdn : d<n) (he : alt n= -1) :
    twoHook [d,n-d] n = (1:Rat)/2-2/(((n:Rat)-1)*((n:Rat)+2))-
      alt d*((n:Rat)-2*(d:Rat))/(((n:Rat)-1)*((n:Rat)+2)*chooseRat n d) := by
  have h1 : (n:Rat)-1 ≠ 0 := by
    have hn' : 1<n := by omega
    have hlt : (1:Rat)<(n:Rat) := Rat.natCast_lt_natCast.mpr hn'
    grind
  have h2 : (n:Rat)+2 ≠ 0 := by grind
  have h3 := choose_nonzero n d
  rw [two_cycle_raw n d hd hdn,he]
  grind [Rat.div_def]

-- Falling factorial ratios, including the zero binomial boundary of both
-- Agent29 low-hook coefficient formulas (use b+2 for the signed one).
def fall (x : Rat) : Nat → Rat
  | 0 => 1
  | r+1 => fall x r*(x-(r:Rat))

theorem nat_sub_cast (n r : Nat) (hr : r<=n) :
    ((n-r:Nat):Rat)=(n:Rat)-(r:Rat) := by
  have hi : ((n-r:Nat):Int)=(n:Int)-(r:Int) := by omega
  simpa only [Rat.intCast_natCast,Rat.intCast_sub] using congrArg (fun x : Int => (x:Rat)) hi

theorem fall_factorial (n r : Nat) (hr : r<=n) :
    fall (n:Rat) r = fac n/fac (n-r) := by
  induction r with
  | zero =>
    have h : fac n ≠ 0 := Rat.ne_of_gt (fac_pos n)
    simp [fall]; grind [Rat.div_def]
  | succ r ih =>
    have hh : r<=n := by omega
    have hpos : 0<n-r := by omega
    have hf := fac_pred (n-r) hpos
    have he : n-r-1=n-(r+1) := by omega
    rw [he,nat_sub_cast n r hh] at hf
    have h1 : fac (n-r) ≠ 0 := Rat.ne_of_gt (fac_pos (n-r))
    have h2 : fac (n-(r+1)) ≠ 0 := Rat.ne_of_gt (fac_pos (n-(r+1)))
    have h3 : (n:Rat)-(r:Rat) ≠ 0 := by
      rw [←nat_sub_cast n r hh]; simpa using Nat.ne_of_gt hpos
    rw [fall,ih hh,hf]
    simp only [Rat.div_def,Rat.inv_mul_rev]
    grind

theorem fall_zero (n r : Nat) (hr : n<r) : fall (n:Rat) r=0 := by
  induction r with
  | zero => omega
  | succ r ih =>
    rw [fall]
    by_cases h : n<r
    · rw [ih h]; simp
    · have he : n=r := by omega
      rw [he]; grind

theorem fall_nonzero (n r : Nat) (hr : r<=n) : fall (n:Rat) r ≠ 0 := by
  rw [fall_factorial n r hr]
  have h1 : fac n ≠ 0 := Rat.ne_of_gt (fac_pos n)
  have h2 : fac (n-r) ≠ 0 := Rat.ne_of_gt (fac_pos (n-r))
  grind [Rat.div_def]

def choose0 (n r : Nat) : Rat := if r<=n then chooseRat n r else 0

theorem hook_factorial_ratio (n k b r : Nat) (hb : b<=k) (hk : k<=n) (hr : b+r<=n) :
    choose0 (n-b-r) (k-b)/fall (n:Rat) k =
      fall ((n:Rat)-(k:Rat)) r/(fac (k-b)*fall (n:Rat) (b+r)) := by
  rw [←nat_sub_cast n k hk]
  by_cases hh : r<=n-k
  · have hc : k-b<=n-b-r := by omega
    rw [choose0,ite_eq_left hc,fall_factorial n k hk,fall_factorial (n-k) r hh,fall_factorial n (b+r) hr]
    unfold chooseRat
    rw [show n-b-r-(k-b)=n-k-r by omega,show n-b-r=n-(b+r) by omega]
    have h1 : fac n ≠ 0 := Rat.ne_of_gt (fac_pos n)
    have h2 : fac (n-k) ≠ 0 := Rat.ne_of_gt (fac_pos (n-k))
    have h3 : fac (n-k-r) ≠ 0 := Rat.ne_of_gt (fac_pos (n-k-r))
    have h4 : fac (k-b) ≠ 0 := Rat.ne_of_gt (fac_pos (k-b))
    have h5 : fac (n-(b+r)) ≠ 0 := Rat.ne_of_gt (fac_pos (n-(b+r)))
    simp only [Rat.div_def,Rat.inv_mul_rev]
    grind
  · have hc : ¬k-b<=n-b-r := by omega
    rw [choose0,ite_eq_right hc,fall_zero (n-k) r (by omega)]
    simp [Rat.div_def]

-- Fixed-point-tail telescoping: the binomial tail weight in A29 (5).
def tailWeight (n a j : Nat) : Rat := fall ((a-1:Nat):Rat) j/fall ((n-1:Nat):Rat) j

theorem tail_step (n a j : Nat) (ha : 0<a) (han : a<n) (hj : j<a) :
    ((n:Rat)-(j:Rat))*tailWeight n a j -
      ((n:Rat)-(j:Rat)-1)*tailWeight n a (j+1) = ((n:Rat)-(a:Rat)+1)*tailWeight n a j := by
  have hn1 : j<=n-1 := by omega
  have hn2 : j+1<=n-1 := by omega
  have h1 := fall_nonzero (n-1) j hn1
  have h2 := fall_nonzero (n-1) (j+1) hn2
  have h3 : ((n-1:Nat):Rat)-(j:Rat) ≠ 0 := by
    rw [←nat_sub_cast (n-1) j hn1]
    have hpos : 0<n-1-j := by omega
    simpa using Nat.ne_of_gt hpos
  unfold tailWeight
  rw [show fall ((a-1:Nat):Rat) (j+1)=fall ((a-1:Nat):Rat) j*(((a-1:Nat):Rat)-(j:Rat)) by rfl,
      show fall ((n-1:Nat):Rat) (j+1)=fall ((n-1:Nat):Rat) j*(((n-1:Nat):Rat)-(j:Rat)) by rfl]
  have hcastn := nat_sub_cast n 1 (by omega)
  have hcasta := nat_sub_cast a 1 (by omega)
  have hh1 : fall ((n:Rat)-1) j ≠ 0 := by simpa only [hcastn,Rat.natCast_ofNat] using h1
  have hh3 : (n:Rat)-1-(j:Rat) ≠ 0 := by simpa only [hcastn,Rat.natCast_ofNat] using h3
  simp only [hcastn,hcasta,Rat.natCast_ofNat,Rat.div_def,Rat.inv_mul_rev]
  grind

theorem fixed_tail_sum (n a t : Nat) (ha : 0<a) (han : a<n) (ht : t<=a) :
    sumFrom (tailWeight n a) t (a-t) =
      ((n:Rat)-(t:Rat))*tailWeight n a t/((n:Rat)-(a:Rat)+1) := by
  have hd : (n:Rat)-(a:Rat)+1 ≠ 0 := by
    have hp : (a:Rat)<(n:Rat) := Rat.natCast_lt_natCast.mpr han
    grind
  let C := (n:Rat)-(a:Rat)+1
  let F := fun j : Nat => ((n:Rat)-(j:Rat))*tailWeight n a j
  have hstep : ∀ s l, s+l<=a → C*sumFrom (tailWeight n a) s l = F s-F (s+l) := by
    intro s l
    induction l generalizing s with
    | zero => intro hs; simp [sumFrom,Rat.sub_self]
    | succ l ih =>
      intro hs
      simp only [sumFrom]
      rw [Rat.mul_add,ih (s+1) (by omega)]
      have he := tail_step n a s ha han (by omega)
      have hcast : ((s+1:Nat):Rat)=(s:Rat)+1 := by grind
      have he' : C*tailWeight n a s=F s-F (s+1) := by
        unfold C F; rw [hcast]; grind
      rw [he']
      have hidx : s+1+l=s+(l+1) := by omega
      rw [hidx]; grind
  have hz : tailWeight n a a=0 := by
    unfold tailWeight
    rw [fall_zero (a-1) a (by omega)]
    simp [Rat.div_def]
  have hh := hstep t (a-t) (by omega)
  rw [show t+(a-t)=a by omega] at hh
  unfold F at hh
  rw [hz] at hh
  unfold C at hh
  grind [Rat.div_def]

end DesaiSubsetAgent46

#print axioms DesaiSubsetAgent46.rise_shift
#print axioms DesaiSubsetAgent46.eigen
#print axioms DesaiSubsetAgent46.op_inverse
#print axioms DesaiSubsetAgent46.fac_pos
#print axioms DesaiSubsetAgent46.b_left
#print axioms DesaiSubsetAgent46.b_right
#print axioms DesaiSubsetAgent46.single_step
#print axioms DesaiSubsetAgent46.sum_subset
#print axioms DesaiSubsetAgent46.cutoff_tel
#print axioms DesaiSubsetAgent46.hookH_zero
#print axioms DesaiSubsetAgent46.arbitrary_hook_transform
#print axioms DesaiSubsetAgent46.b_choose
#print axioms DesaiSubsetAgent46.choose_sym
#print axioms DesaiSubsetAgent46.alt_complement
#print axioms DesaiSubsetAgent46.two_poly
#print axioms DesaiSubsetAgent46.two_inverse
#print axioms DesaiSubsetAgent46.two_hook_transform
#print axioms DesaiSubsetAgent46.two_cycle_raw
#print axioms DesaiSubsetAgent46.two_cycle_even
#print axioms DesaiSubsetAgent46.two_cycle_odd
#print axioms DesaiSubsetAgent46.fall_factorial
#print axioms DesaiSubsetAgent46.fall_zero
#print axioms DesaiSubsetAgent46.hook_factorial_ratio
#print axioms DesaiSubsetAgent46.tail_step
#print axioms DesaiSubsetAgent46.fixed_tail_sum
