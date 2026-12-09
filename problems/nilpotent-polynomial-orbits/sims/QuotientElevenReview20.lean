import Std

namespace QuotientEleven20

def R (a : Int) : Nat → Int
  | 0 => 0
  | n+1 => 1+a*R a n

def B (a k : Int) := 1+a*(a-1)*k
def d (a k : Int) := k*(a*k-1)
def G0 (k : Int) := k^2-k-10
def G1 (a k : Int) := 11*k+1+2*a+3*a^2+4*a^3+5*a^4+6*a^5+7*a^6+8*a^7+9*a^8+10*a^9
def G2 (a k : Int) := k^2+R a 9*k

theorem repunit (a : Int) (n : Nat) : (a-1)*R a n = a^n-1 := by
  induction n with
  | zero => simp [R]
  | succ n ih =>
    rw [R, Int.pow_succ]
    calc
      (a-1)*(1+a*R a n) = (a-1)+a*((a-1)*R a n) := by grind
      _ = a^n*a-1 := by rw [ih]; grind

theorem normal_factor (a k c : Int) :
  B a k*(1+a*k*(k-1)+c*a*(a-1)*d a k)-1 =
  a*d a k*(1+(a-1)*(k-1)+c*(a-1)*B a k) := by
  unfold B d
  grind

theorem terminal_factor (a k c : Int) :
  1+(a-1)*B a k+(k-1)*B a k*(B a k-1)+c*B a k*(B a k-1)*(B a k-a)-1 =
  (a-1)*B a k*(1+a*k*(k-1)+c*a*(a-1)*d a k) := by
  unfold B d
  grind

theorem inverse1 (a k : Int) :
  a*(a-1)*G1 a k-11*B a k=(10*a-11)*R a 11 := by
  simp [G1, B, R]
  grind

theorem inverse2 (a k : Int) : a*G2 a k-d a k=k*R a 10 := by
  change a*G2 a k-d a k=k*(1+a*R a 9)
  unfold G2 d
  grind

theorem g1_div (a k : Int) (h : B a k ∣ R a 11) : B a k ∣ G1 a k := by
  obtain ⟨r, hr⟩ := h
  have h1 := inverse1 a k
  have h2 : a*(a-1)*G1 a k = B a k*(11+(10*a-11)*r) := by rw [hr] at h1; grind
  refine ⟨G1 a k-k*(11+(10*a-11)*r), ?_⟩
  calc
    G1 a k = B a k*G1 a k-k*(a*(a-1)*G1 a k) := by unfold B; grind
    _ = _ := by rw [h2]; grind

theorem g2_div (a k : Int) (h : d a k ∣ R a 10) : d a k ∣ G2 a k := by
  obtain ⟨r, hr⟩ := h
  have h1 := inverse2 a k
  have h2 : a*G2 a k=d a k*(1+k*r) := by rw [hr] at h1; grind
  refine ⟨r*G2 a k-R a 9*(1+k*r), ?_⟩
  calc
    G2 a k = R a 10*G2 a k-R a 9*(a*G2 a k) := by change G2 a k = (1+a*R a 9)*G2 a k-R a 9*(a*G2 a k); grind
    _ = _ := by rw [hr,h2]; grind

theorem small_divisor_zero (z D : Int) (h : D ∣ z) (lt : z.natAbs < D.natAbs) : z=0 := by
  by_cases hn : z=0
  · exact hn
  · have hp : 0 < z.natAbs := Int.natAbs_pos.mpr hn
    have hd : D.natAbs ∣ z.natAbs := Int.natAbs_dvd_natAbs.mpr h
    exact False.elim (Nat.not_lt_of_ge (Nat.le_of_dvd hp hd) lt)

-- Dense integer coefficient vectors, lowest degree first.
def peval : List Int → Int → Int
  | [], _ => 0
  | c::cs,x => c+x*peval cs x

def padd : List Int → List Int → List Int
  | [], q => q
  | p, [] => p
  | a::p,b::q => (a+b)::padd p q

def pscale (a : Int) (p : List Int) : List Int := p.map (a*·)

def pmul : List Int → List Int → List Int
  | [], _ => []
  | a::p,q => padd (pscale a q) (0::pmul p q)

def pzero (p : List Int) : Bool := p.all (· == 0)

theorem peval_add (p q : List Int) (x : Int) : peval (padd p q) x = peval p x+peval q x := by
  induction p generalizing q with
  | nil => simp [padd,peval]
  | cons a p ih =>
    cases q with
    | nil => simp [padd,peval]
    | cons b q => simp [padd,peval,ih]; grind

theorem peval_scale (a : Int) (p : List Int) (x : Int) : peval (pscale a p) x = a*peval p x := by
  induction p with
  | nil => simp [pscale,peval]
  | cons b p ih =>
    simp [pscale,peval] at ih ⊢
    rw [ih]
    grind

theorem peval_mul (p q : List Int) (x : Int) : peval (pmul p q) x = peval p x*peval q x := by
  induction p with
  | nil => simp [pmul,peval]
  | cons a p ih => simp [pmul,peval_add,peval_scale,peval,ih]; grind

theorem peval_zero (p : List Int) (x : Int) (h : pzero p = true) : peval p x=0 := by
  induction p with
  | nil => rfl
  | cons a p ih =>
    have h1 : a = 0 := (List.all_eq_true.mp h) a (by simp) |> of_decide_eq_true
    have h2 : pzero p = true := List.all_eq_true.mpr (fun x hx => List.all_eq_true.mp h x (by simp [hx]))
    simp [peval,h1,ih h2]

abbrev BP := List (List Int)

def beval (p : BP) (a k : Int) := peval (p.map (fun v => peval v a)) k

def badd : BP → BP → BP
  | [],q => q
  | p,[] => p
  | a::p,b::q => padd a b::badd p q

def bscale (a : List Int) (p : BP) : BP := p.map (pmul a)

def bmul : BP → BP → BP
  | [],_ => []
  | a::p,q => badd (bscale a q) ([]::bmul p q)

def bneg (p : BP) : BP := p.map (pscale (-1))
def bzero (p : BP) : Bool := p.all pzero

def bpow (p : BP) : Nat → BP
  | 0 => [[1]]
  | n+1 => bmul p (bpow p n)

theorem beval_cons (v : List Int) (p : BP) (a k : Int) : beval (v::p) a k = peval v a + k*beval p a k := rfl

theorem beval_add (p q : BP) (a k : Int) : beval (badd p q) a k=beval p a k+beval q a k := by
  induction p generalizing q with
  | nil => simp [badd,beval,peval]
  | cons v p ih =>
    cases q with
    | nil => simp [badd,beval,peval]
    | cons w q => simp [badd,beval_cons,peval_add,ih]; grind

theorem beval_scale (v : List Int) (p : BP) (a k : Int) : beval (bscale v p) a k=peval v a*beval p a k := by
  induction p with
  | nil => simp [bscale,beval,peval]
  | cons w p ih =>
    change beval (pmul v w::bscale v p) a k = _
    simp only [beval_cons,peval_mul,ih]
    grind

theorem beval_mul (p q : BP) (a k : Int) : beval (bmul p q) a k=beval p a k*beval q a k := by
  induction p with
  | nil => simp [bmul,beval,peval]
  | cons v p ih => simp [bmul,beval_add,beval_scale,beval_cons,peval,ih]; grind

theorem beval_neg (p : BP) (a k : Int) : beval (bneg p) a k = -beval p a k := by
  induction p with
  | nil => simp [bneg,beval,peval]
  | cons v p ih =>
    change beval (pscale (-1) v::bneg p) a k = _
    simp only [beval_cons,peval_scale,ih]
    grind

theorem beval_zero (p : BP) (a k : Int) (h : bzero p = true) : beval p a k = 0 := by
  induction p with
  | nil => rfl
  | cons v p ih =>
    have h1 : pzero v = true := List.all_eq_true.mp h v (by simp)
    have h2 : bzero p = true := List.all_eq_true.mpr (fun x hx => List.all_eq_true.mp h x (by simp [hx]))
    rw [beval_cons,peval_zero v a h1,ih h2]
    simp

theorem beval_pow (p : BP) (n : Nat) (a k : Int) : beval (bpow p n) a k = (beval p a k)^n := by
  induction n with
  | zero => simp [bpow,beval,peval]
  | succ n ih => rw [bpow,beval_mul,ih,Int.pow_succ]; grind

theorem eq_of_bzero (p q : BP) (h : bzero (badd p (bneg q)) = true) (a k : Int) : beval p a k=beval q a k := by
  have z := beval_zero _ a k h
  rw [beval_add,beval_neg] at z
  omega

def comb (M G : BP) (e : Nat) (qs : List BP) (r : Nat := 0) : BP :=
  match qs with
  | [] => []
  | q::rest => badd (bmul (bmul (bpow M (e-r)) (bpow G r)) q) (comb M G e rest (r+1))

theorem power_div (D u v w : Int) (hu : D ∣ u) (hv : D ∣ v) (e r : Nat) : D^e ∣ u^(e-r)*v^r*w := by
  obtain ⟨p,hp⟩ := hu
  obtain ⟨q,hq⟩ := hv
  rw [hp,hq,Int.mul_pow,Int.mul_pow]
  have he : e ≤ e-r+r := by omega
  have hh : D^(e-r+r) ∣ (D*(p))^(e-r)*(D*q)^r*w := by
    refine ⟨p^(e-r)*q^r*w,?_⟩
    rw [Int.mul_pow,Int.mul_pow,Int.pow_add]
    grind
  -- the displayed factor has exponent e-r+r, which is at least e.
  have hd : D^e ∣ D^(e-r+r) := by
    refine ⟨D^(e-r+r-e),?_⟩
    rw [← Int.pow_add]; congr 1; omega
  exact Int.dvd_trans hd (by simpa only [Int.mul_pow] using hh)

theorem comb_div (M G : BP) (D a k : Int) (hM : D ∣ beval M a k) (hG : D ∣ beval G a k)
    (e : Nat) (qs : List BP) (r : Nat := 0) : D^e ∣ beval (comb M G e qs r) a k := by
  induction qs generalizing r with
  | nil => simp [comb,beval,peval]
  | cons q qs ih =>
    simp only [comb,beval_add,beval_mul,beval_pow]
    exact Int.dvd_add (power_div D _ _ _ hM hG e r) (ih (r+1))


theorem terminal_divisors (a k c : Int) (ha : a≠0) (ha1 : a≠1)
    (h : a^11=1+(a-1)*B a k+(k-1)*B a k*(B a k-1)+c*B a k*(B a k-1)*(B a k-a)) :
    B a k ∣ R a 11 ∧ d a k ∣ R a 10 ∧ (a-1) ∣ G0 k := by
  let X := 1+a*k*(k-1)+c*a*(a-1)*d a k
  have h1 : (a-1)*R a 11=(a-1)*(B a k*X) := by
    rw [repunit,h]
    exact terminal_factor a k c |>.trans (Int.mul_assoc _ _ _)
  have h2 : (a-1)*(R a 11-B a k*X)=0 := by rw [Int.mul_sub,h1,Int.sub_self]
  have h3 : R a 11=B a k*X := by
    rcases Int.mul_eq_zero.mp h2 with hh|hh
    · omega
    · omega
  let Y := 1+(a-1)*(k-1)+c*(a-1)*B a k
  have h4 : a*R a 10=a*(d a k*Y) := by
    calc
      a*R a 10 = R a 11-1 := by change a*R a 10=1+a*R a 10-1; omega
      _ = B a k*X-1 := by rw [h3]
      _ = a*d a k*Y := normal_factor a k c
      _ = _ := Int.mul_assoc _ _ _
  have h5 : a*(R a 10-d a k*Y)=0 := by rw [Int.mul_sub,h4,Int.sub_self]
  have h6 : R a 10=d a k*Y := by
    rcases Int.mul_eq_zero.mp h5 with hh|hh
    · exact False.elim (ha hh)
    · omega
  refine ⟨⟨X,h3⟩,⟨Y,h6⟩,?_⟩
  let U := 10+9*a+8*a^2+7*a^3+6*a^4+5*a^5+4*a^6+3*a^7+2*a^8+a^9
  let V := k*(k-1)+c*a*d a k+a*k*X
  have rq : R a 11-11=(a-1)*U := by
    dsimp [U]; simp [R]; grind only
  have bx : B a k*X-1-k*(k-1)=(a-1)*V := by
    dsimp [X,V]; unfold B d; grind only
  refine ⟨U-V,?_⟩
  rw [Int.mul_sub,←rq,←bx,←h3]
  unfold G0
  grind only

theorem peval_congr (p : List Int) (x y m : Int) (h : x%m=y%m) : peval p x %m=peval p y %m := by
  induction p with
  | nil => rfl
  | cons c p ih =>
    simp only [peval]
    rw [Int.add_emod c (x*peval p x),Int.add_emod c (y*peval p y),Int.mul_emod x (peval p x),Int.mul_emod y (peval p y),h,ih]

theorem beval_congr (p : BP) (a b k l m : Int) (ha : a%m=b%m) (hk : k%m=l%m) :
    beval p a k %m=beval p b l %m := by
  induction p with
  | nil => rfl
  | cons v p ih =>
    rw [beval_cons,beval_cons]
    rw [Int.add_emod (peval v a) (k*beval p a k),Int.add_emod (peval v b) (l*beval p b l),
      Int.mul_emod k (beval p a k),Int.mul_emod l (beval p b l),peval_congr v a b m ha,hk,ih]

theorem primitive_zero (H P C : BP) (h : bzero (badd H (bneg (bmul C P)))=true)
    (a k : Int) (hc : beval C a k ≠ 0) (hz : beval H a k=0) : beval P a k=0 := by
  have eq := eq_of_bzero _ _ h a k
  rw [beval_mul,hz] at eq
  rcases Int.mul_eq_zero.mp eq.symm with h1|h2
  · exact False.elim (hc h1)
  · exact h2

def pweight (p : List Int) (j gamma : Nat) (i : Nat := 0) : Nat :=
  match p with
  | [] => 0
  | c::cs => max (if c=0 then 0 else 12*i+gamma*j) (pweight cs j gamma (i+1))
def bweight (p : BP) (gamma : Nat) (j : Nat := 0) : Nat :=
  match p with
  | [] => 0
  | v::vs => max (pweight v j gamma) (bweight vs gamma (j+1))
def sumabs (p : List Int) : Nat := (p.map Int.natAbs).sum
def boundNum (p : BP) (u v deg : Nat) (j : Nat := 0) : Nat :=
  match p with
  | [] => 0
  | a::as => sumabs a*u^j*v^(deg-j)+boundNum as u v deg (j+1)
def heightOK (H : BP) (beta h m l lowNum lowDen upNum upDen : Nat) : Bool :=
  let t := 12*h+(24+beta)*m+(12+2*beta)*l
  let w := bweight H (beta+1)
  let deg := H.length-1
  let n := 100^(h+m+l)*10^(max h l)*lowDen^(m+2*l)*boundNum H upNum upDen deg
  let den := 99^(h+m+l)*lowNum^(m+2*l)*upDen^deg
  decide (w<t ∧ n^12 < 3^(72*(t-w))*den^12)

def M0 : BP := [[-1,1]]
def M1 : BP := [List.replicate 11 1]
def M2 : BP := [List.replicate 10 1]
def g0 : BP := [[-10],[-1],[1]]
def g1 : BP := [[1,2,3,4,5,6,7,8,9,10],[11]]
def g2 : BP := [[],List.replicate 9 1,[1]]

theorem bridge0 (a k : Int) : beval M0 a k=a-1 ∧ beval g0 a k=G0 k := by simp [beval,M0,g0,G0,peval]; grind
theorem bridge1 (a k : Int) : beval M1 a k=R a 11 ∧ beval g1 a k=G1 a k := by simp [beval,M1,g1,G1,peval,R]; grind
theorem bridge2 (a k : Int) : beval M2 a k=R a 10 ∧ beval g2 a k=G2 a k := by simp [beval,M2,g2,G2,peval,R]; grind

#print axioms terminal_divisors
#print axioms g1_div
#print axioms g2_div
#print axioms small_divisor_zero
#print axioms comb_div
#print axioms primitive_zero
#print axioms beval_congr

end QuotientEleven20
