import SharpTournament144

namespace SharpTournament144

-- Integer constraints sufficient for the two arithmetic forcing arguments.
-- x=floor(sqrt(k)) is an external witness, x>=100.

theorem square_budget (x k a : Int) (hx : 0≤x) (hk : x*x≤k)
    (ha : 0≤a) (hab : a≤2*x) : a*a≤4*k := by
  have h1 := Int.mul_le_mul_of_nonneg_right hab ha
  have h2 := Int.mul_le_mul_of_nonneg_left hab (show 0≤2*x by omega)
  grind

theorem core_product_upper (k t a : Int) (ha : a*a≤4*k) :
    2*t*(a-t)≤2*k := by
  have h := Int.sq_nonneg (2*t-a)
  grind

theorem low_internal_lower (s t a S : Int) (_hs : 0≤s) (ht : 0≤t)
    (hts : t≤s) (hS : 0≤S) (hinner : (2*s+1)*(s-a)≤S) :
    -S≤2*t*(a-t) := by
  by_cases h : t≤a
  · have hm := Int.mul_nonneg (show 0≤2*t by omega) (show 0≤a-t by omega)
    omega
  · have hsa : 0≤s-a := by omega
    have h1 := Int.mul_le_mul_of_nonneg_left (show t-a≤s-a by omega) (show 0≤2*t by omega)
    have h2 := Int.mul_le_mul_of_nonneg_right (show 2*t≤2*s+1 by omega) hsa
    grind

theorem high_internal_lower (h u g S : Int) (_hh : 0≤h) (hu : 0≤u)
    (huh : u≤h) (hS : 0≤S) (hinner : h*(2*h-1-2*g)≤S) :
    -(h+S)≤2*u*(g-u) := by
  by_cases hug : u≤g
  · have hm := Int.mul_nonneg (show 0≤2*u by omega) (show 0≤g-u by omega)
    omega
  · have hhg : 0≤h-g := by omega
    have h1 := Int.mul_le_mul_of_nonneg_left (show u-g≤h-g by omega) (show 0≤2*u by omega)
    have h2 := Int.mul_le_mul_of_nonneg_right (show 2*u≤2*h by omega) hhg
    grind

theorem positive_gate (x k t A delta : Int)
    (hx : 100≤x) (hk : 100*x≤k) (_ht : 0≤t) (htb : t≤2*x)
    (hAlo : -4*x≤A) (hAhi : A≤2*k+2*x)
    (he : k-2*(k-t)*delta=A) : delta=0 := by
  by_cases hn : delta=0
  · exact hn
  exfalso
  have hkt : 0≤2*(k-t) := by omega
  rcases (show delta≤-1 ∨ 1≤delta by omega) with h | h
  · have hmul := Int.mul_le_mul_of_nonneg_left h hkt
    grind
  · have hmul := Int.mul_le_mul_of_nonneg_left h hkt
    grind

theorem negative_gate (x k u A delta : Int)
    (hx : 100≤x) (hk : 100*x≤k) (_hu : 1≤u) (hub : u≤2*x)
    (hAlo : -2*k-6*x≤A) (hAhi : A≤6*x)
    (he : k-2*(k+1-u)*delta=A) : delta=1 := by
  by_cases hn : delta=1
  · exact hn
  exfalso
  have hku : 0≤2*(k+1-u) := by omega
  rcases (show delta≤0 ∨ 2≤delta by omega) with h | h
  · have hmul := Int.mul_le_mul_of_nonneg_left h hku
    grind
  · have hmul := Int.mul_le_mul_of_nonneg_left h hku
    grind

-- Main arithmetic certificate for the s>=h band-size case.
-- The graph/pairing argument proves these hypotheses, not assumed theorem output.
theorem explicit_positive_case (x k s h a b g e S L : Int)
    (hx : 100≤x) (hk : x*x≤k)
    (hs : 0≤s) (hh : 0≤h) (hsh : h≤s) (hsb : s≤2*x)
    (ha : 0≤a) (hS : 0≤S) (hSb : S≤L) (hL : L≤2*x)
    (hinner : (2*s+1)*(s-a)≤S)
    (total : (2*s+1)*(-k+a)+2*(k-s-h)*b+2*h*(k-g)+e=0)
    (hres : a+absI (2*h*(a-g-2*b)+e)≤L) :
    ∃ p q r : Int, 0<p ∧ 0<q ∧ p%2=1 ∧ q%2=1 ∧
      2*k+1=p*q+2*r ∧ (p+q-2)/2+absI r≤L := by
  let t := s-h
  let delta := b-t
  let r := 2*h*(a-g-2*b)+e
  have hxl := Int.mul_le_mul_of_nonneg_right hx (show 0≤x by omega)
  have hkb : 100*x≤k := by omega
  have ht : 0≤t := by dsimp [t]; omega
  have hts : t≤s := by dsimp [t]; omega
  have htb : t≤2*x := by omega
  change a+absI r≤L at hres
  have hrr : r≤L-a ∧ -r≤L-a := (absI_le_iff r (L-a)).mp (by omega)
  have hab : a≤2*x := by omega
  have hsq := square_budget x k a (by omega) hk ha hab
  have hprodhi := core_product_upper k t a hsq
  have hprodlo := low_internal_lower s t a S hs ht hts hS hinner
  have he : k*(1-2*delta)=a+2*t*(a-t-delta)+r :=
    positive_rearrangement k s h a b g e total
  have he' : k-2*(k-t)*delta=a+2*t*(a-t)+r := by grind
  have hAlo : -4*x≤a+2*t*(a-t)+r := by omega
  have hAhi : a+2*t*(a-t)+r≤2*k+2*x := by omega
  have hd := positive_gate x k t (a+2*t*(a-t)+r) delta hx hkb ht htb hAlo hAhi he'
  have hmainEq : k=a+2*t*(a-t)+r := by simpa [hd] using he
  have hmain : 0<2*t*(a-t) := by omega
  obtain ⟨p,q,hp,hq,hpe,hqe,hn,hc⟩ := positive_product k t a r L ht hmain hmainEq hres
  refine ⟨p,q,r,by omega,by omega,?_,?_,hn,hc⟩ <;> omega

-- Main arithmetic certificate for h>s, including the additional negative
-- endpoint profile i=-s-1 responsible for the sharp residual.
theorem explicit_negative_case (x k s h a b g e S L : Int)
    (hx : 100≤x) (hk : x*x≤k)
    (hs : 0≤s) (hh : 0≤h) (hhs : s<h) (hhb : h≤2*x)
    (hg : 0≤g) (hS : 0≤S) (hSb : S≤L) (hL : L≤2*x)
    (hinner : h*(2*h-1-2*g)≤S)
    (total : (2*s+1)*(-k+a)+2*(k-s-h)*b+2*h*(k-g)+e=0)
    (hres : g+absI (-(2*s+1)*(a-g-2*b)-e)≤L) :
    ∃ p q r : Int, 0<p ∧ 0<q ∧ p%2=1 ∧ q%2=1 ∧
      2*k+1=p*q+2*r ∧ (p+q-2)/2+absI r≤L := by
  let u := h-s
  let delta := b+u
  let r := -(2*s+1)*(a-g-2*b)-e
  have hxl := Int.mul_le_mul_of_nonneg_right hx (show 0≤x by omega)
  have hkb : 100*x≤k := by omega
  have hu : 1≤u := by dsimp [u]; omega
  have huh : u≤h := by dsimp [u]; omega
  have hub : u≤2*x := by omega
  change g+absI r≤L at hres
  have hrr : r≤L-g ∧ -r≤L-g := (absI_le_iff r (L-g)).mp (by omega)
  have hgb : g≤2*x := by omega
  have hsq := square_budget x k g (by omega) hk hg hgb
  have hprodhi := core_product_upper k u g hsq
  have hprodlo := high_internal_lower h u g S hh (by omega) huh hS hinner
  have he : k*(1-2*delta)=g-2*u+2*delta-2*u*(g-u+delta)-r :=
    negative_rearrangement k s h a b g e total
  have he' : k-2*(k+1-u)*delta=g-2*u-2*u*(g-u)-r := by grind
  have hAlo : -2*k-6*x≤g-2*u-2*u*(g-u)-r := by omega
  have hAhi : g-2*u-2*u*(g-u)-r≤6*x := by omega
  have hd := negative_gate x k u (g-2*u-2*u*(g-u)-r) delta hx hkb hu hub hAlo hAhi he'
  have hmainEq : k=2*u*(g-u)+4*u-g-2+r := by
    rw [hd] at he
    grind
  have hmain : 0<2*u*(g-u) := by omega
  obtain ⟨p,q,hp,hq,hpe,hqe,hn,hc⟩ := negative_product k u g r L hu hmain hmainEq hres
  refine ⟨p,q,r,hp,by omega,?_,?_,hn,hc⟩ <;> omega

-- Every sufficiently inexpensive arithmetic representation can be realized
-- by the explicit regular-tournament construction, not just a special one.
theorem absI_nonneg (r : Int) : 0≤absI r := by
  have h1 := Int.le_max_left r (-r)
  have h2 := Int.le_max_right r (-r)
  unfold absI
  omega

theorem square_monotone_int (a b : Int) (ha : 0≤a) (hab : a≤b) : a*a≤b*b := by
  have h1 := Int.mul_le_mul_of_nonneg_right hab ha
  have h2 := Int.mul_le_mul_of_nonneg_left hab (show 0≤b by omega)
  omega

theorem inexpensive_pair_realizable (x k s v r : Int)
    (hx : 100≤x) (hk : x*x≤k) (hs : 0≤s) (hv : 0≤v)
    (hn : 2*k+1=(2*s+1)*(2*v+1)+2*r)
    (hcost : 3*(s+v+absI r)≤5*x) :
    1≤s ∧ 1≤v ∧ absI r≤s ∧ absI r≤v := by
  let p := 2*s+1
  let q := 2*v+1
  have hp : 0<p := by dsimp [p]; omega
  have hq : 0<q := by dsimp [q]; omega
  have hr0 := absI_nonneg r
  have hrhi : r≤absI r := Int.le_max_left _ _
  have hsum : 3*(p+q)≤10*x+6 := by dsimp [p,q]; omega
  have hpq : 6*x*x-10*x+3≤3*p*q := by
    change 2*k+1=p*q+2*r at hn
    grind
  have hxl := Int.mul_le_mul_of_nonneg_right hx (show 0≤x by omega)
  have hpmin : 57*x≤100*p := by
    by_cases h : 57*x≤100*p
    · exact h
    · exfalso
      have hm1 := Int.mul_le_mul_of_nonneg_right (show 100*p≤57*x by omega) (show 0≤3*q by omega)
      have hm2 := Int.mul_le_mul_of_nonneg_left (show 3*q≤10*x+6 by omega) (show 0≤57*x by omega)
      grind
  have hqmin : 57*x≤100*q := by
    by_cases h : 57*x≤100*q
    · exact h
    · exfalso
      have hm1 := Int.mul_le_mul_of_nonneg_right (show 100*q≤57*x by omega) (show 0≤3*p by omega)
      have hm2 := Int.mul_le_mul_of_nonneg_left (show 3*p≤10*x+6 by omega) (show 0≤57*x by omega)
      grind
  have hsumlo : 14*x≤5*(p+q) := by
    by_cases h : 14*x≤5*(p+q)
    · exact h
    · exfalso
      have hm := square_monotone_int (5*(p+q)) (14*x) (by omega) (by omega)
      have hsquare := Int.sq_nonneg (p-q)
      grind
  dsimp [p,q] at hpmin hqmin hsumlo
  omega

-- Existence of an inexpensive odd product uses integer square roots only.
def isqrt (n : Int) : Int := (n.toNat.sqrt : Int)

theorem isqrt_bounds (n : Int) (hn : 0≤n) :
    0≤isqrt n ∧ isqrt n * isqrt n≤n ∧ n<(isqrt n+1)*(isqrt n+1) := by
  have h1 := Int.ofNat_le.mpr (Nat.sqrt_le n.toNat)
  have h2 := Int.ofNat_lt.mpr (Nat.lt_succ_sqrt n.toNat)
  simp [Int.natCast_mul, Nat.succ_eq_add_one, Int.natCast_add, Int.toNat_of_nonneg hn] at h1 h2
  exact ⟨Int.natCast_nonneg _,h1,h2⟩

theorem square_order (a b : Int) (ha : 0≤a) (hb : 0≤b) (h : a*a≤b*b) : a≤b := by
  by_cases hab : a≤b
  · exact hab
  · exfalso
    have H := Int.mul_pos (show 0<a-b by omega) (show 0<a+b by omega)
    grind

theorem inexpensive_pair_exists (x k : Int)
    (hx : 100≤x) (hk : x*x≤k) (hkhi : k<(x+1)*(x+1)) :
    ∃ s v r : Int, 0≤s ∧ 0≤v ∧
      2*k+1=(2*s+1)*(2*v+1)+2*r ∧ 3*(s+v+absI r)≤5*x := by
  let n := 2*k+1
  have hn : 0≤n := by
    have hh := Int.mul_nonneg (show 0≤x by omega) (show 0≤x by omega)
    dsimp [n]; omega
  let a := isqrt n
  let m := a+1
  obtain ⟨ha,halo,hahi⟩ := isqrt_bounds n hn
  change 0≤a at ha
  change a*a≤n at halo
  change n<m*m at hahi
  have hnhi : 49*n≤100*x*x := by
    have hh := Int.mul_le_mul_of_nonneg_right (show 100≤x by omega) (show 0≤x by omega)
    dsimp [n]
    grind
  have ha_bound : 7*a≤10*x := by
    apply square_order (7*a) (10*x) (by omega) (by omega)
    grind
  have hmlo : x<m := by
    by_cases h : x<m
    · exact h
    · exfalso
      have hm := square_monotone_int m x (by dsimp [m]; omega) (by omega)
      dsimp [n] at hahi
      grind
  let w := m*m-n
  have hw : 0≤w := by dsimp [w]; omega
  have hwhi : w<2*m := by
    dsimp [w,m]
    grind
  let b := isqrt w
  obtain ⟨hb,hblo,hbhi⟩ := isqrt_bounds w hw
  change 0≤b at hb
  change b*b≤w at hblo
  change w<(b+1)*(b+1) at hbhi
  have hb_bound : 5*b≤x := by
    have h25 : 50*m≤x*x := by
      have hh := Int.mul_le_mul_of_nonneg_right hx (show 0≤x by omega)
      dsimp [m]
      omega
    apply square_order (5*b) x (by omega) (by omega)
    grind
  let z := if (m+b)%2=1 then b else b+1
  have hz : b≤z ∧ z≤b+1 ∧ (m+z)%2=1 := by
    dsimp [z]
    split <;> omega
  have hdiff : absI (w-z*z)≤2*z+1 := by
    rw [absI_le_iff]
    dsimp [z]
    split <;> grind
  have hzlo : 0≤z := by omega
  have hzhi : 5*z≤x+5 := by omega
  have hp : 0<m-z := by omega
  have hq : 0<m+z := by omega
  let s := (m-z-1)/2
  let v := (m+z-1)/2
  have hse : 2*s+1=m-z := by dsimp [s]; omega
  have hve : 2*v+1=m+z := by dsimp [v]; omega
  have hsv : s+v=a := by dsimp [m] at hse hve; omega
  have hnmod : n%2=1 := by dsimp [n]; omega
  have hprodmod : ((m-z)*(m+z))%2=1 := by
    rw [Int.mul_emod]
    have hpmod : (m-z)%2=1 := by omega
    rw [hpmod,hz.2.2]
    decide
  let r := (n-(m-z)*(m+z))/2
  have hre : 2*r=n-(m-z)*(m+z) := by dsimp [r]; omega
  have hrrel : 2*r=-(w-z*z) := by dsimp [w]; grind
  have hrabs : absI r≤z := by
    rw [absI_le_iff]
    have hbound := (absI_le_iff _ _).mp hdiff
    omega
  refine ⟨s,v,r,by omega,by omega,?_,?_⟩
  · rw [hse,hve]
    dsimp [n] at hre
    omega
  · omega

#print axioms square_budget
#print axioms core_product_upper
#print axioms low_internal_lower
#print axioms high_internal_lower
#print axioms positive_gate
#print axioms negative_gate
#print axioms explicit_positive_case
#print axioms explicit_negative_case
#print axioms inexpensive_pair_realizable
#print axioms isqrt_bounds
#print axioms inexpensive_pair_exists

end SharpTournament144
