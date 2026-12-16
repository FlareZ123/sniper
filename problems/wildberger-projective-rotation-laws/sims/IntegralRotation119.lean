import Std
namespace IntegralRotation119

structure Q where
  x : Int
  t : Int
  r : Int
  s : Int
  deriving DecidableEq, Repr
@[ext] theorem Q.ext' (a b : Q) (hx : a.x = b.x) (ht : a.t = b.t)
    (hr : a.r = b.r) (hs : a.s = b.s) : a = b := by
  cases a; cases b; simp_all

def norm (a : Q) : Int := a.x*a.x + a.t*a.t - a.r*a.r - a.s*a.s
def conj (a : Q) : Q := ⟨a.x,-a.t,-a.r,-a.s⟩
def scale (d : Int) (a : Q) : Q := ⟨d*a.x,d*a.t,d*a.r,d*a.s⟩
def mul (a b : Q) : Q :=
  ⟨a.x*b.x-a.t*b.t+a.r*b.r+a.s*b.s,
   a.x*b.t+a.t*b.x+a.r*b.s-a.s*b.r,
   a.x*b.r+a.r*b.x+a.t*b.s-a.s*b.t,
   a.x*b.s+a.s*b.x-a.t*b.r+a.r*b.t⟩

theorem norm_mul (a b : Q) : norm (mul a b) = norm a * norm b := by
  simp [norm,mul]; grind

theorem conj_mul_left (a b : Q) : mul (conj a) (mul a b) = scale (norm a) b := by
  apply Q.ext' <;> simp [mul,conj,scale,norm] <;> grind

theorem conj_mul_right (a b : Q) : mul (mul a b) (conj b) = scale (norm b) a := by
  apply Q.ext' <;> simp [mul,conj,scale,norm] <;> grind

def Divides (d : Int) (a : Q) : Prop := d ∣ a.x ∧ d ∣ a.t ∧ d ∣ a.r ∧ d ∣ a.s
def Primitive (a : Q) : Prop := ∃ u v w z : Int, u*a.x+v*a.t+w*a.r+z*a.s=1

theorem div_mul_left (d : Int) (a b : Q) (h : Divides d a) : Divides d (mul a b) := by
  rcases h with ⟨⟨u,hu⟩,⟨v,hv⟩,⟨w,hw⟩,⟨z,hz⟩⟩
  unfold Divides
  refine ⟨⟨u*b.x-v*b.t+w*b.r+z*b.s,?_⟩,
          ⟨u*b.t+v*b.x+w*b.s-z*b.r,?_⟩,
          ⟨u*b.r+w*b.x+v*b.s-z*b.t,?_⟩,
          ⟨u*b.s+z*b.x-v*b.r+w*b.t,?_⟩⟩ <;> simp [mul,hu,hv,hw,hz] <;> grind

theorem div_mul_right (d : Int) (a b : Q) (h : Divides d b) : Divides d (mul a b) := by
  rcases h with ⟨⟨u,hu⟩,⟨v,hv⟩,⟨w,hw⟩,⟨z,hz⟩⟩
  unfold Divides
  refine ⟨⟨a.x*u-a.t*v+a.r*w+a.s*z,?_⟩,
          ⟨a.x*v+a.t*u+a.r*z-a.s*w,?_⟩,
          ⟨a.x*w+a.r*u+a.t*z-a.s*v,?_⟩,
          ⟨a.x*z+a.s*u-a.t*w+a.r*v,?_⟩⟩ <;> simp [mul,hu,hv,hw,hz] <;> grind

theorem primitive_scale (d n : Int) (a : Q) (h : Primitive a) (hdiv : Divides d (scale n a)) : d ∣ n := by
  rcases h with ⟨u,v,w,z,h⟩
  rcases hdiv with ⟨⟨j,hj⟩,⟨k,hk⟩,⟨l,hl⟩,⟨m,hm⟩⟩
  refine ⟨u*j+v*k+w*l+z*m,?_⟩
  simp [scale] at hj hk hl hm
  calc
    n = n*(u*a.x+v*a.t+w*a.r+z*a.s) := by rw [h]; simp
    _ = d*(u*j+v*k+w*l+z*m) := by grind

theorem content_bound (d : Int) (a b : Q) (ha : Primitive a) (hb : Primitive b)
    (h : Divides d (mul a b)) : d ∣ norm a ∧ d ∣ norm b := by
  have h1 := div_mul_right d (conj a) (mul a b) h
  have h2 := div_mul_left d (mul a b) (conj b) h
  rw [conj_mul_left] at h1
  rw [conj_mul_right] at h2
  exact ⟨primitive_scale d (norm a) b hb h1,primitive_scale d (norm b) a ha h2⟩

theorem sq_mod4 (a : Int) : (a*a)%4 = a%2 := by
  have h := Int.emod_emod_of_dvd a (by decide : (2:Int) ∣ 4)
  have hcases : a%4=0 ∨ a%4=1 ∨ a%4=2 ∨ a%4=3 := by omega
  rw [Int.mul_emod]
  rcases hcases with h0|h1|h2|h3
  · simp [h0] at *; omega
  · simp [h1] at *; omega
  · simp [h2] at *; omega
  · simp [h3] at *; omega

theorem sq_mod8_odd (a : Int) (h : a%2=1) : (a*a)%8=1 := by
  have hh := Int.emod_emod_of_dvd a (by decide : (2:Int) ∣ 8)
  have hcases : a%8=1 ∨ a%8=3 ∨ a%8=5 ∨ a%8=7 := by omega
  rw [Int.mul_emod]
  rcases hcases with h1|h3|h5|h7
  · simp [h1]
  · simp [h3]
  · simp [h5]
  · simp [h7]

theorem mul_mod2 (a b : Int) : (a*b)%2=(a%2)*(b%2) := by
  rw [Int.mul_emod]
  have ha : a%2=0 ∨ a%2=1 := by omega
  have hb : b%2=0 ∨ b%2=1 := by omega
  rcases ha with ha|ha <;> rcases hb with hb|hb <;> simp [ha,hb]

def PosPair (a : Q) : Prop := a.x%2=1 ∧ a.t%2=1 ∧ a.r%2=0 ∧ a.s%2=0
def NegPair (a : Q) : Prop := a.x%2=0 ∧ a.t%2=0 ∧ a.r%2=1 ∧ a.s%2=1
def CrossPair (a : Q) : Prop := a.x%2+a.t%2=1 ∧ a.r%2+a.s%2=1

theorem norm_mod4 (a : Q) : norm a %4 = (a.x%2+a.t%2-a.r%2-a.s%2)%4 := by
  have hx := sq_mod4 a.x; have ht := sq_mod4 a.t; have hr := sq_mod4 a.r; have hs := sq_mod4 a.s
  unfold norm
  omega

theorem norm1_pair (a : Q) (h : norm a %4=2) : PosPair a ∨ NegPair a := by
  have hh := norm_mod4 a
  unfold PosPair NegPair
  omega

theorem all_odd_norm8 (a : Q) (hx : a.x%2=1) (ht : a.t%2=1) (hr : a.r%2=1) (hs : a.s%2=1) : norm a %8=0 := by
  have h1 := sq_mod8_odd a.x hx
  have h2 := sq_mod8_odd a.t ht
  have h3 := sq_mod8_odd a.r hr
  have h4 := sq_mod8_odd a.s hs
  unfold norm
  omega

theorem prim_not_all_even (a : Q) (h : Primitive a) : a.x%2+a.t%2+a.r%2+a.s%2>0 := by
  rcases h with ⟨u,v,w,z,h⟩
  have h1 := mul_mod2 u a.x
  have h2 := mul_mod2 v a.t
  have h3 := mul_mod2 w a.r
  have h4 := mul_mod2 z a.s
  by_cases hh : a.x%2+a.t%2+a.r%2+a.s%2>0
  · exact hh
  have hx : a.x%2=0 := by omega
  have ht : a.t%2=0 := by omega
  have hr : a.r%2=0 := by omega
  have hs : a.s%2=0 := by omega
  simp [hx,ht,hr,hs] at h1 h2 h3 h4
  omega

theorem norm2_pair (a : Q) (ha : Primitive a) (h : norm a %8=4) : CrossPair a := by
  have h1 := norm_mod4 a
  have h2 := Int.emod_emod_of_dvd (norm a) (by decide : (4:Int) ∣ 8)
  have h3 := prim_not_all_even a ha
  have h4 : ¬ (a.x%2=1 ∧ a.t%2=1 ∧ a.r%2=1 ∧ a.s%2=1) := by
    rintro ⟨hx,ht,hr,hs⟩
    have he := all_odd_norm8 a hx ht hr hs
    omega
  unfold CrossPair
  omega

-- Parity coordinates computed through the exact integer product.
def bits (a : Q) : Q := ⟨a.x%2,a.t%2,a.r%2,a.s%2⟩
theorem product_bits (a b : Q) : bits (mul a b) = bits (mul (bits a) (bits b)) := by
  apply Q.ext' <;> simp [bits,mul]
  all_goals
    have h1 := mul_mod2 a.x b.x; have h2 := mul_mod2 a.t b.t
    have h3 := mul_mod2 a.r b.r; have h4 := mul_mod2 a.s b.s
    have h5 := mul_mod2 a.x b.t; have h6 := mul_mod2 a.t b.x
    have h7 := mul_mod2 a.r b.s; have h8 := mul_mod2 a.s b.r
    have h9 := mul_mod2 a.x b.r; have h10 := mul_mod2 a.r b.x
    have h11 := mul_mod2 a.t b.s; have h12 := mul_mod2 a.s b.t
    have h13 := mul_mod2 a.x b.s; have h14 := mul_mod2 a.s b.x
    have h15 := mul_mod2 a.t b.r; have h16 := mul_mod2 a.r b.t
    omega

theorem equal_valuation1_even (a b : Q) (ha : norm a%4=2) (hb : norm b%4=2) : Divides 2 (mul a b) := by
  have hp := product_bits a b
  have ha' := norm1_pair a ha
  have hb' := norm1_pair b hb
  have hz : bits (mul a b) = ⟨0,0,0,0⟩ := by
    rw [hp]
    rcases ha' with ha'|ha' <;> rcases hb' with hb'|hb' <;>
      rcases ha' with ⟨hax,hat,har,has⟩ <;> rcases hb' with ⟨hbx,hbt,hbr,hbs⟩ <;>
      simp [bits,hax,hat,har,has,hbx,hbt,hbr,hbs,mul] <;> decide
  have h1 := congrArg Q.x hz; have h2 := congrArg Q.t hz
  have h3 := congrArg Q.r hz; have h4 := congrArg Q.s hz
  unfold Divides
  simp only [Int.dvd_iff_emod_eq_zero]
  exact ⟨h1,h2,h3,h4⟩

theorem mixed_valuation12_odd (a b : Q) (ha : norm a%4=2) (hb : norm b%8=4) (hprim : Primitive b) : bits (mul a b) = ⟨1,1,1,1⟩ := by
  rw [product_bits]
  have ha' := norm1_pair a ha
  have hb' := norm2_pair b hprim hb
  have hx : b.x%2=0 ∨ b.x%2=1 := by omega
  have hr : b.r%2=0 ∨ b.r%2=1 := by omega
  unfold CrossPair at hb'
  rcases ha' with ha'|ha' <;> rcases ha' with ⟨hax,hat,har,has⟩ <;>
    rcases hx with hx|hx <;> rcases hr with hr|hr <;>
    have ht : b.t%2=1-b.x%2 := by omega
  all_goals
    have hs : b.s%2=1-b.r%2 := by omega
    simp [bits,hax,hat,har,has,hx,hr,ht,hs,mul] <;> decide

theorem mixed_valuation21_odd (a b : Q) (ha : norm a%8=4) (hb : norm b%4=2) (hprim : Primitive a) : bits (mul a b) = ⟨1,1,1,1⟩ := by
  rw [product_bits]
  have hb' := norm1_pair b hb
  have ha' := norm2_pair a hprim ha
  have hx : a.x%2=0 ∨ a.x%2=1 := by omega
  have hr : a.r%2=0 ∨ a.r%2=1 := by omega
  unfold CrossPair at ha'
  rcases hb' with hb'|hb' <;> rcases hb' with ⟨hbx,hbt,hbr,hbs⟩ <;>
    rcases hx with hx|hx <;> rcases hr with hr|hr <;>
    have ht : a.t%2=1-a.x%2 := by omega
  all_goals
    have hs : a.s%2=1-a.r%2 := by omega
    simp [bits,hbx,hbt,hbr,hbs,hx,hr,ht,hs,mul] <;> decide

-- Mod-2 matrices. This certificate depends on just five parity flags,
-- not on any bounded search over integer norms.
structure M2 where
  a : Bool
  b : Bool
  c : Bool
  d : Bool
  deriving DecidableEq, Repr

def mm (u v : M2) : M2 := ⟨xor (u.a && v.a) (u.b && v.c),xor (u.a && v.b) (u.b && v.d),xor (u.c && v.a) (u.d && v.c),xor (u.c && v.b) (u.d && v.d)⟩
def mi (u : M2) : M2 := ⟨u.d,u.b,u.c,u.a⟩
def det2 (u : M2) : Bool := xor (u.a && u.d) (u.b && u.c)
def eps (u : M2) : Bool := xor u.a u.d || xor u.b u.c

def gl2 : List M2 := [⟨true,false,false,true⟩,⟨false,true,true,false⟩,
  ⟨true,true,false,true⟩,⟨true,false,true,true⟩,
  ⟨false,true,true,true⟩,⟨true,true,true,false⟩]

-- m,n,c,m/c,n/c modulo 2; i,j,l are the desired lattice defects.
def feasible (m n c mc nc i j l : Bool) : Bool :=
  let A : M2 := ⟨m,false,false,true⟩
  let B : M2 := ⟨true,false,c,n⟩
  let P : M2 := ⟨mc,false,true,nc⟩
  gl2.any fun U => gl2.any fun V => gl2.any fun W =>
    (eps (mm (mm U A) (mi V)) == i) &&
    (eps (mm (mm V B) (mi W)) == j) &&
    (eps (mm (mm U P) (mi W)) == l)

theorem gl2_det : gl2.all det2 = true := by decide
-- Case c odd, one odd norm; all defects zero.
theorem parity_odd_norm (n : Bool) : feasible true n true true n false false false = true := by cases n <;> decide
-- Both valuations 1: e=1, c even, both quotients odd, no lattice defects.
theorem parity_11 : feasible false false false true true false false false = true := by decide
-- e=0 with both norms even and second valuation >=2: (i,j,l)=(0,1,1).
theorem parity_even_zero (n : Bool) : feasible false n true false n false true true = true := by cases n <;> decide
-- a=1,b>=3 and e=1: (i,j,l)=(0,1,0), c odd.
theorem parity_1high_one : feasible false false true false false false true false = true := by decide
-- a,b>=2 and e=1: (i,j,l)=(1,1,1), c odd.
theorem parity_high_one (m n : Bool) : feasible m n true m n true true true = true := by cases m <;> cases n <;> decide
-- a,b>=2 and e=2: (i,j,l)=(1,1,0), c odd.
theorem parity_high_two (m n : Bool) : feasible m n true m n true true false = true := by cases m <;> cases n <;> decide
-- a,b>=e>=3: (i,j,l)=(1,1,0), c even, m,n even; quotient flags arbitrary.
theorem parity_high_many (mc nc : Bool) : feasible false false false mc nc true true false = true := by cases mc <;> cases nc <;> decide


structure ZMat where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr
@[ext] theorem ZMat.ext' (u v : ZMat) (ha : u.a=v.a) (hb : u.b=v.b) (hc : u.c=v.c) (hd : u.d=v.d) : u=v := by
  cases u; cases v; simp_all

def zmul (u v : ZMat) : ZMat := ⟨u.a*v.a+u.b*v.c,u.a*v.b+u.b*v.d,u.c*v.a+u.d*v.c,u.c*v.b+u.d*v.d⟩
def zadj (u : ZMat) : ZMat := ⟨u.d,-u.b,-u.c,u.a⟩
def zdet (u : ZMat) : Int := u.a*u.d-u.b*u.c
def zscale (k : Int) (u : ZMat) : ZMat := ⟨k*u.a,k*u.b,k*u.c,k*u.d⟩
def zprim (u : ZMat) : Prop := ∃ w x y z : Int, w*u.a+x*u.b+y*u.c+z*u.d=1

theorem zdet_mul (u v : ZMat) : zdet (zmul u v) = zdet u * zdet v := by simp [zdet,zmul]; grind
theorem zdet_adj (u : ZMat) : zdet (zadj u) = zdet u := by simp [zdet,zadj]; grind
theorem zdet_scale (k : Int) (u : ZMat) : zdet (zscale k u) = k*k*zdet u := by simp [zdet,zscale]; grind

theorem zprim_left (A U : ZMat) (hU : zdet U=1) (hA : zprim A) : zprim (zmul U A) := by
  rcases hA with ⟨w,x,y,z,h⟩
  refine ⟨w*U.d-y*U.c,x*U.d-z*U.c,y*U.a-w*U.b,z*U.a-x*U.b,?_⟩
  simp [zmul]
  unfold zdet at hU
  calc
    _ = (U.a*U.d-U.b*U.c)*(w*A.a+x*A.b+y*A.c+z*A.d) := by grind
    _ = 1 := by rw [hU,h]; decide

theorem zprim_right (A U : ZMat) (hU : zdet U=1) (hA : zprim A) : zprim (zmul A U) := by
  rcases hA with ⟨w,x,y,z,h⟩
  refine ⟨w*U.d-x*U.b,x*U.a-w*U.c,y*U.d-z*U.b,z*U.a-y*U.c,?_⟩
  simp [zmul]
  unfold zdet at hU
  calc
    _ = (U.a*U.d-U.b*U.c)*(w*A.a+x*A.b+y*A.c+z*A.d) := by grind
    _ = 1 := by rw [hU,h]; decide

def odd (a : Int) : Bool := a%2==1
def zbits (u : ZMat) : M2 := ⟨odd u.a,odd u.b,odd u.c,odd u.d⟩

theorem odd_neg (a : Int) : odd (-a) = odd a := by
  unfold odd
  have ha : a%2=0 ∨ a%2=1 := by omega
  have hn : (-a)%2=a%2 := by omega
  rw [hn]

theorem odd_mul_add (a b c d : Int) : odd (a*b+c*d) = xor (odd a && odd b) (odd c && odd d) := by
  have ha : a%2=0 ∨ a%2=1 := by omega
  have hb : b%2=0 ∨ b%2=1 := by omega
  have hc : c%2=0 ∨ c%2=1 := by omega
  have hd : d%2=0 ∨ d%2=1 := by omega
  have h1 := mul_mod2 a b
  have h2 := mul_mod2 c d
  rcases ha with ha|ha <;> rcases hb with hb|hb <;> rcases hc with hc|hc <;> rcases hd with hd|hd <;>
    simp [ha,hb,hc,hd] at h1 h2
  all_goals
    have H : (a*b+c*d)%2 = ((a*b)%2+(c*d)%2)%2 := Int.add_emod _ _ _
    rw [h1,h2] at H
    simp [odd,ha,hb,hc,hd,H]

theorem zbits_mul (u v : ZMat) : zbits (zmul u v) = mm (zbits u) (zbits v) := by
  simp [zbits,zmul,mm,odd_mul_add]

theorem zbits_adj (u : ZMat) : zbits (zadj u) = mi (zbits u) := by
  simp [zbits,zadj,mi,odd_neg]

theorem lift_gl2 (u : M2) (h : u ∈ gl2) : ∃ U : ZMat, zdet U=1 ∧ zbits U=u := by
  simp [gl2] at h
  rcases h with h|h|h|h|h|h <;> subst u
  · exact ⟨⟨1,0,0,1⟩,by decide,by decide⟩
  · exact ⟨⟨0,-1,1,0⟩,by decide,by decide⟩
  · exact ⟨⟨1,1,0,1⟩,by decide,by decide⟩
  · exact ⟨⟨1,0,1,1⟩,by decide,by decide⟩
  · exact ⟨⟨0,-1,1,1⟩,by decide,by decide⟩
  · exact ⟨⟨1,-1,1,0⟩,by decide,by decide⟩

def mat (q : Q) : ZMat := ⟨q.x+q.s,q.r-q.t,q.r+q.t,q.x-q.s⟩
def twiceInv (u : ZMat) : Q := ⟨u.a+u.d,u.c-u.b,u.b+u.c,u.a-u.d⟩
def half (q : Q) : Q := ⟨q.x/2,q.t/2,q.r/2,q.s/2⟩
def factor (b : Bool) : Int := if b then 2 else 1
def fromMat (u : ZMat) : Q := if eps (zbits u) then twiceInv u else half (twiceInv u)

theorem mat_det (q : Q) : zdet (mat q) = norm q := by simp [zdet,mat,norm]; grind

theorem mat_mul (q p : Q) : mat (mul q p) = zmul (mat q) (mat p) := by
  apply ZMat.ext' <;> simp [mat,mul,zmul] <;> grind

theorem mat_scale (d : Int) (q : Q) : mat (scale d q) = zscale d (mat q) := by
  apply ZMat.ext' <;> simp [mat,scale,zscale] <;> grind

theorem mat_inj (a b : Q) (h : mat a=mat b) : a=b := by
  have h1 := congrArg ZMat.a h; have h2 := congrArg ZMat.b h
  have h3 := congrArg ZMat.c h; have h4 := congrArg ZMat.d h
  simp [mat] at h1 h2 h3 h4
  apply Q.ext' <;> omega

theorem mat_twiceInv (u : ZMat) : mat (twiceInv u) = zscale 2 u := by
  apply ZMat.ext' <;> simp [mat,twiceInv,zscale] <;> omega

theorem eps_false (u : ZMat) (h : eps (zbits u)=false) : u.a%2=u.d%2 ∧ u.b%2=u.c%2 := by
  unfold eps zbits odd at h
  simp at h
  have ha : u.a%2=0 ∨ u.a%2=1 := by omega
  have hb : u.b%2=0 ∨ u.b%2=1 := by omega
  have hc : u.c%2=0 ∨ u.c%2=1 := by omega
  have hd : u.d%2=0 ∨ u.d%2=1 := by omega
  rcases ha with ha|ha <;> rcases hb with hb|hb <;> rcases hc with hc|hc <;> rcases hd with hd|hd <;> simp_all

theorem eps_true (u : ZMat) (h : eps (zbits u)=true) : (twiceInv u).x%2=1 ∨ (twiceInv u).t%2=1 := by
  unfold eps zbits odd at h
  have ha : u.a%2=0 ∨ u.a%2=1 := by omega
  have hb : u.b%2=0 ∨ u.b%2=1 := by omega
  have hc : u.c%2=0 ∨ u.c%2=1 := by omega
  have hd : u.d%2=0 ∨ u.d%2=1 := by omega
  rcases ha with ha|ha <;> rcases hb with hb|hb <;> rcases hc with hc|hc <;> rcases hd with hd|hd <;> simp [ha,hb,hc,hd] at h
  all_goals simp [twiceInv]; omega

theorem mat_fromMat (u : ZMat) : mat (fromMat u) = zscale (factor (eps (zbits u))) u := by
  cases h : eps (zbits u)
  · have ⟨h1,h2⟩ := eps_false u h
    apply ZMat.ext' <;> simp [fromMat,h,factor,mat,half,twiceInv,zscale] <;> omega
  · simp [fromMat,h,factor,mat_twiceInv]

theorem prim_fromMat (u : ZMat) (hp : zprim u) : Primitive (fromMat u) := by
  rcases hp with ⟨w,x,y,z,hp⟩
  let q := fromMat u
  have H := mat_fromMat u
  have ha := congrArg ZMat.a H; have hb := congrArg ZMat.b H
  have hc := congrArg ZMat.c H; have hd := congrArg ZMat.d H
  change (mat q).a = _ at ha
  change (mat q).b = _ at hb
  change (mat q).c = _ at hc
  change (mat q).d = _ at hd
  simp [mat,zscale] at ha hb hc hd
  have E : (w+z)*q.x+(y-x)*q.t+(x+y)*q.r+(w-z)*q.s = factor (eps (zbits u)) := by
    calc
      _ = w*(q.x+q.s)+x*(q.r-q.t)+y*(q.r+q.t)+z*(q.x-q.s) := by grind
      _ = factor (eps (zbits u))*(w*u.a+x*u.b+y*u.c+z*u.d) := by rw [ha,hb,hc,hd]; grind
      _ = _ := by rw [hp]; simp
  cases h : eps (zbits u)
  · exact ⟨w+z,y-x,x+y,w-z,by simpa [h,factor] using E⟩
  · have E2 : (w+z)*q.x+(y-x)*q.t+(x+y)*q.r+(w-z)*q.s = 2 := by simpa [h,factor] using E
    have ho := eps_true u h
    have hq : q=twiceInv u := by simp [q,fromMat,h]
    rw [← hq] at ho
    rcases ho with ho|ho
    · refine ⟨1-(q.x/2)*(w+z),-(q.x/2)*(y-x),-(q.x/2)*(x+y),-(q.x/2)*(w-z),?_⟩
      change _=1
      calc
        _ = q.x-(q.x/2)*((w+z)*q.x+(y-x)*q.t+(x+y)*q.r+(w-z)*q.s) := by grind
        _ = 1 := by rw [E2]; omega
    · refine ⟨-(q.t/2)*(w+z),1-(q.t/2)*(y-x),-(q.t/2)*(x+y),-(q.t/2)*(w-z),?_⟩
      change _=1
      calc
        _ = q.t-(q.t/2)*((w+z)*q.x+(y-x)*q.t+(x+y)*q.r+(w-z)*q.s) := by grind
        _ = 1 := by rw [E2]; omega

theorem norm_fromMat (u : ZMat) : norm (fromMat u) = factor (eps (zbits u))*factor (eps (zbits u))*zdet u := by
  rw [← mat_det,mat_fromMat,zdet_scale]

theorem zmul_scale (k l : Int) (u v : ZMat) : zmul (zscale k u) (zscale l v) = zscale (k*l) (zmul u v) := by
  apply ZMat.ext' <;> simp [zmul,zscale] <;> grind

theorem zscale_scale (k l : Int) (u : ZMat) : zscale k (zscale l u) = zscale (k*l) u := by
  apply ZMat.ext' <;> simp [zscale] <;> grind

-- All integer sizes are parameters. The only finite check is the parity table.
theorem construct (m n c mc nc D : Int) (hm : m=c*mc) (hn : n=c*nc)
    (i j l : Bool) (hf : feasible (odd m) (odd n) (odd c) (odd mc) (odd nc) i j l=true)
    (hD : D * factor l = factor i * factor j * c) :
    ∃ a b p : Q, Primitive a ∧ Primitive b ∧ Primitive p ∧
      norm a = factor i * factor i * m ∧ norm b = factor j * factor j * n ∧ mul a b = scale D p := by
  unfold feasible at hf
  rcases List.any_eq_true.mp hf with ⟨U,hu,h⟩
  rcases List.any_eq_true.mp h with ⟨V,hv,h⟩
  rcases List.any_eq_true.mp h with ⟨W,hw,h⟩
  simp only [Bool.and_eq_true,beq_iff_eq] at h
  rcases h with ⟨⟨hi,hj⟩,hl⟩
  rcases lift_gl2 U hu with ⟨UZ,hUd,hUb⟩
  rcases lift_gl2 V hv with ⟨VZ,hVd,hVb⟩
  rcases lift_gl2 W hw with ⟨WZ,hWd,hWb⟩
  let A0 : ZMat := ⟨m,0,0,1⟩
  let B0 : ZMat := ⟨1,0,c,n⟩
  let P0 : ZMat := ⟨mc,0,1,nc⟩
  let A := zmul (zmul UZ A0) (zadj VZ)
  let B := zmul (zmul VZ B0) (zadj WZ)
  let P := zmul (zmul UZ P0) (zadj WZ)
  have hA0 : zprim A0 := ⟨0,0,0,1,by simp [A0]⟩
  have hB0 : zprim B0 := ⟨1,0,0,0,by simp [B0]⟩
  have hP0 : zprim P0 := ⟨0,0,1,0,by simp [P0]⟩
  have hAp : zprim A := zprim_right _ _ (by rw [zdet_adj,hVd]) (zprim_left _ _ hUd hA0)
  have hBp : zprim B := zprim_right _ _ (by rw [zdet_adj,hWd]) (zprim_left _ _ hVd hB0)
  have hPp : zprim P := zprim_right _ _ (by rw [zdet_adj,hWd]) (zprim_left _ _ hUd hP0)
  have hAd : zdet A=m := by
    unfold A
    rw [zdet_mul,zdet_mul,zdet_adj,hUd,hVd]
    simp [A0,zdet]
  have hBd : zdet B=n := by
    unfold B
    rw [zdet_mul,zdet_mul,zdet_adj,hVd,hWd]
    simp [B0,zdet]
  have hAi : eps (zbits A)=i := by
    unfold A
    rw [zbits_mul,zbits_mul,zbits_adj,hUb,hVb]
    exact hi
  have hBj : eps (zbits B)=j := by
    unfold B
    rw [zbits_mul,zbits_mul,zbits_adj,hVb,hWb]
    exact hj
  have hPl : eps (zbits P)=l := by
    unfold P
    rw [zbits_mul,zbits_mul,zbits_adj,hUb,hWb]
    exact hl
  have hprod : zmul A B=zscale c P := by
    apply ZMat.ext' <;> simp [A,B,P,A0,B0,P0,zmul,zadj,zscale,hm,hn]
    all_goals
      unfold zdet at hVd
      grind
  refine ⟨fromMat A,fromMat B,fromMat P,prim_fromMat A hAp,prim_fromMat B hBp,prim_fromMat P hPp,?_,?_,?_⟩
  · rw [norm_fromMat,hAi,hAd]
  · rw [norm_fromMat,hBj,hBd]
  · apply mat_inj
    rw [mat_mul,mat_scale,mat_fromMat,mat_fromMat,mat_fromMat,hAi,hBj,hPl,zmul_scale,hprod,zscale_scale,zscale_scale, hD]


def defectExp (b : Bool) : Nat := if b then 1 else 0
theorem factor_pow (b : Bool) : factor b = (2:Int)^defectExp b := by cases b <;> decide

theorem odd_product (a b : Int) : odd (a*b) = (odd a && odd b) := by
  have h := odd_mul_add a b 0 0
  simpa [odd] using h

theorem odd_pow_mul (a : Nat) (x : Int) (hx : odd x=true) : odd ((2:Int)^a*x) = (a==0) := by
  cases a with
  | zero => simp [Int.pow_zero,hx]
  | succ a => rw [Int.pow_succ,odd_product,odd_product]; simp [odd]

def Realizes (M N D : Int) : Prop := ∃ a b p : Q, Primitive a ∧ Primitive b ∧ Primitive p ∧
  norm a=M ∧ norm b=N ∧ mul a b=scale D p

theorem construct_exp (a b e k : Nat) (d x y : Int) (hd : odd d=true) (hx : odd x=true) (hy : odd y=true)
    (i j l : Bool) (hi : 2*defectExp i ≤ a) (hj : 2*defectExp j ≤ b)
    (hk1 : k ≤ a-2*defectExp i) (hk2 : k ≤ b-2*defectExp j)
    (hD : e+defectExp l=defectExp i+defectExp j+k)
    (hf : feasible ((a-2*defectExp i)==0) ((b-2*defectExp j)==0) (k==0)
         ((a-2*defectExp i-k)==0) ((b-2*defectExp j-k)==0) i j l=true) :
    Realizes ((2:Int)^a*(d*x)) ((2:Int)^b*(d*y)) ((2:Int)^e*d) := by
  let m := (2:Int)^(a-2*defectExp i)*(d*x)
  let n := (2:Int)^(b-2*defectExp j)*(d*y)
  let c := (2:Int)^k*d
  let mc := (2:Int)^(a-2*defectExp i-k)*x
  let nc := (2:Int)^(b-2*defectExp j-k)*y
  have hm : m=c*mc := by
    change (2:Int)^(a-2*defectExp i)*(d*x) = _
    have h : k+(a-2*defectExp i-k)=a-2*defectExp i := by omega
    calc
      _ = (2:Int)^(k+(a-2*defectExp i-k))*(d*x) := by rw [h]
      _ = _ := by rw [Int.pow_add]; simp [c,mc]; grind
  have hn : n=c*nc := by
    change (2:Int)^(b-2*defectExp j)*(d*y) = _
    have h : k+(b-2*defectExp j-k)=b-2*defectExp j := by omega
    calc
      _ = (2:Int)^(k+(b-2*defectExp j-k))*(d*y) := by rw [h]
      _ = _ := by rw [Int.pow_add]; simp [c,nc]; grind
  have hdx : odd (d*x)=true := by rw [odd_product,hd,hx]; decide
  have hdy : odd (d*y)=true := by rw [odd_product,hd,hy]; decide
  have hp : feasible (odd m) (odd n) (odd c) (odd mc) (odd nc) i j l=true := by
    simpa [m,n,c,mc,nc,odd_pow_mul,hd,hx,hy,hdx,hdy] using hf
  have hscale : ((2:Int)^e*d)*factor l = factor i*factor j*c := by
    rw [factor_pow i,factor_pow j,factor_pow l]
    calc
      _ = (2:Int)^(e+defectExp l)*d := by rw [Int.pow_add]; grind
      _ = (2:Int)^(defectExp i+defectExp j+k)*d := by rw [hD]
      _ = _ := by rw [Int.pow_add,Int.pow_add]; simp [c]; grind
  have hM : factor i*factor i*m = (2:Int)^a*(d*x) := by
    rw [factor_pow]
    have h : defectExp i+defectExp i+(a-2*defectExp i)=a := by omega
    calc
      _ = (2:Int)^(defectExp i+defectExp i+(a-2*defectExp i))*(d*x) := by rw [Int.pow_add,Int.pow_add]; simp [m]; grind
      _ = _ := by rw [h]
  have hN : factor j*factor j*n = (2:Int)^b*(d*y) := by
    rw [factor_pow]
    have h : defectExp j+defectExp j+(b-2*defectExp j)=b := by omega
    calc
      _ = (2:Int)^(defectExp j+defectExp j+(b-2*defectExp j))*(d*y) := by rw [Int.pow_add,Int.pow_add]; simp [n]; grind
      _ = _ := by rw [h]
  unfold Realizes
  rcases construct m n c mc nc ((2:Int)^e*d) hm hn i j l hp hscale with ⟨q,r,p,hq,hr,hp,hnq,hnr,hprod⟩
  exact ⟨q,r,p,hq,hr,hp,hnq.trans hM,hnr.trans hN,hprod⟩

def Allowed (a b e : Nat) : Prop := e≤a ∧ e≤b ∧ (a=1 ∧ b=1 → e=1) ∧ ((a=1 ∧ b=2) ∨ (a=2 ∧ b=1) → e=0)

theorem realize_ordered (a b e : Nat) (d x y : Int) (hd : odd d=true) (hx : odd x=true) (hy : odd y=true)
    (hab : a≤b) (h : Allowed a b e) : Realizes ((2:Int)^a*(d*x)) ((2:Int)^b*(d*y)) ((2:Int)^e*d) := by
  rcases h with ⟨he,heb,h11,h12⟩
  by_cases ha0 : a=0
  · have he0 : e=0 := by omega
    subst a; subst e
    apply construct_exp 0 b 0 0 d x y hd hx hy false false false (by decide) (by simp [defectExp]) (by decide) (by simp) (by decide)
    simpa [defectExp] using parity_odd_norm (b==0)
  by_cases ha1 : a=1
  · subst a
    by_cases hb1 : b=1
    · subst b
      have he1 : e=1 := h11 ⟨rfl,rfl⟩
      subst e
      exact construct_exp 1 1 1 1 d x y hd hx hy false false false (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    by_cases he0 : e=0
    · subst e
      apply construct_exp 1 b 0 0 d x y hd hx hy false true true (by decide) (by simp [defectExp]; omega) (by decide) (by simp) (by decide)
      simpa [defectExp] using parity_even_zero ((b-2)==0)
    · have he1 : e=1 := by omega
      subst e
      have hb3 : 3≤b := by omega
      have hn : ((b-2)==0)=false := by simp; omega
      apply construct_exp 1 b 1 0 d x y hd hx hy false true false (by decide) (by simp [defectExp]; omega) (by decide) (by simp) (by decide)
      simpa [defectExp,hn] using parity_1high_one
  have ha2 : 2≤a := by omega
  have hb2 : 2≤b := by omega
  have hm : (a==0)=false := by simp; omega
  by_cases he0 : e=0
  · subst e
    apply construct_exp a b 0 0 d x y hd hx hy false true true (by simp [defectExp]) (by simp [defectExp]; omega) (by simp) (by simp) (by decide)
    simpa [defectExp,hm] using parity_even_zero ((b-2)==0)
  by_cases he1 : e=1
  · subst e
    apply construct_exp a b 1 0 d x y hd hx hy true true true (by simp [defectExp]; omega) (by simp [defectExp]; omega) (by simp) (by simp) (by decide)
    simpa [defectExp] using parity_high_one ((a-2)==0) ((b-2)==0)
  by_cases he2 : e=2
  · subst e
    apply construct_exp a b 2 0 d x y hd hx hy true true false (by simp [defectExp]; omega) (by simp [defectExp]; omega) (by simp) (by simp) (by decide)
    simpa [defectExp] using parity_high_two ((a-2)==0) ((b-2)==0)
  have ha3 : 3≤a := by omega
  have hb3 : 3≤b := by omega
  have hm' : ((a-2)==0)=false := by simp; omega
  have hn' : ((b-2)==0)=false := by simp; omega
  have hk : ((e-2)==0)=false := by simp; omega
  apply construct_exp a b e (e-2) d x y hd hx hy true true false (by simp [defectExp]; omega) (by simp [defectExp]; omega) (by simp [defectExp]; omega) (by simp [defectExp]; omega) (by simp [defectExp]; omega)
  simpa [defectExp,hm',hn',hk] using parity_high_many ((a-2-(e-2))==0) ((b-2-(e-2))==0)

theorem prim_conj (a : Q) (h : Primitive a) : Primitive (conj a) := by
  rcases h with ⟨u,v,w,z,h⟩
  refine ⟨u,-v,-w,-z,?_⟩
  simp [conj]; grind

theorem norm_conj (a : Q) : norm (conj a)=norm a := by simp [norm,conj]; grind
theorem conj_reverse (a b : Q) : conj (mul a b)=mul (conj b) (conj a) := by
  apply Q.ext' <;> simp [conj,mul] <;> grind
theorem conj_scale (d : Int) (a : Q) : conj (scale d a)=scale d (conj a) := by
  apply Q.ext' <;> simp [conj,scale] <;> grind

theorem realizes_swap (M N D : Int) (h : Realizes M N D) : Realizes N M D := by
  rcases h with ⟨a,b,p,ha,hb,hp,hna,hnb,hprod⟩
  refine ⟨conj b,conj a,conj p,prim_conj b hb,prim_conj a ha,prim_conj p hp,?_,?_,?_⟩
  · rwa [norm_conj]
  · rwa [norm_conj]
  · rw [← conj_reverse,hprod,conj_scale]

theorem realize_all (a b e : Nat) (d x y : Int) (hd : odd d=true) (hx : odd x=true) (hy : odd y=true)
    (h : Allowed a b e) : Realizes ((2:Int)^a*(d*x)) ((2:Int)^b*(d*y)) ((2:Int)^e*d) := by
  by_cases hab : a≤b
  · exact realize_ordered a b e d x y hd hx hy hab h
  · have hba : b≤a := by omega
    have hs : Allowed b a e := by unfold Allowed at *; omega
    exact realizes_swap _ _ _ (realize_ordered b a e d y x hd hy hx hba hs)


theorem even_pow_mul (a : Nat) (x : Int) (ha : 0<a) : odd ((2:Int)^a*x)=false := by
  cases a with
  | zero => omega
  | succ a => rw [Int.pow_succ,odd_product,odd_product]; simp [odd]

theorem power_bound (a e : Nat) (d x : Int) (hd : odd d=true) (hx : odd x=true)
    (h : (2:Int)^e*d ∣ (2:Int)^a*(d*x)) : e≤a := by
  by_cases hle : e≤a
  · exact hle
  rcases h with ⟨z,hz⟩
  have he : e=a+(e-a) := by omega
  have hz' : ((2:Int)^a*d)*x = ((2:Int)^a*d)*((2:Int)^(e-a)*z) := by
    rw [he,Int.pow_add] at hz
    have H : e-a=a+(e-a)-a := by omega
    grind
  have hdne : d≠0 := by intro h; simp [h,odd] at hd
  have hpow : 0<(2:Int)^a := Int.pow_pos (by decide)
  have heq := Int.eq_of_mul_eq_mul_left (Int.mul_ne_zero (by omega : (2:Int)^a≠0) hdne) hz'
  rw [heq,even_pow_mul _ _ (by omega)] at hx
  contradiction

theorem norm1_mod4 (z : Int) (hz : odd z=true) : ((2:Int)^1*z)%4=2 := by
  unfold odd at hz
  simp at hz
  simp [Int.pow_one]
  omega

theorem norm2_mod8 (z : Int) (hz : odd z=true) : ((2:Int)^2*z)%8=4 := by
  unfold odd at hz
  simp at hz
  change (4*z)%8=4
  omega

theorem realizes_allowed (a b e : Nat) (d x y : Int) (hd : odd d=true) (hx : odd x=true) (hy : odd y=true)
    (h : Realizes ((2:Int)^a*(d*x)) ((2:Int)^b*(d*y)) ((2:Int)^e*d)) : Allowed a b e := by
  rcases h with ⟨q,r,p,hq,hr,hp,hnq,hnr,hprod⟩
  let D := (2:Int)^e*d
  have hdiv : Divides D (mul q r) := by
    rw [hprod]
    exact ⟨⟨p.x,rfl⟩,⟨p.t,rfl⟩,⟨p.r,rfl⟩,⟨p.s,rfl⟩⟩
  have ⟨hdq,hdr⟩ := content_bound D q r hq hr hdiv
  rw [hnq] at hdq; rw [hnr] at hdr
  have he := power_bound a e d x hd hx hdq
  have heb := power_bound b e d y hd hy hdr
  have hdx : odd (d*x)=true := by simp [odd_product,hd,hx]
  have hdy : odd (d*y)=true := by simp [odd_product,hd,hy]
  refine ⟨he,heb,?_,?_⟩
  · rintro ⟨ha,hb⟩
    have hqn : norm q%4=2 := by rw [hnq,ha]; exact norm1_mod4 _ hdx
    have hrn : norm r%4=2 := by rw [hnr,hb]; exact norm1_mod4 _ hdy
    have htwo := equal_valuation1_even q r hqn hrn
    rw [hprod] at htwo
    have hD := primitive_scale 2 _ p hp htwo
    have hepos : 0<e := by
      by_cases he0:e=0
      · rw [he0,Int.pow_zero,Int.one_mul] at hD
        have hmod := Int.dvd_iff_emod_eq_zero.mp hD
        unfold odd at hd
        simp [hmod] at hd
      · omega
    omega
  · intro hm
    have H : bits (mul q r) = ⟨1,1,1,1⟩ := by
      rcases hm with ⟨ha,hb⟩|⟨ha,hb⟩
      · apply mixed_valuation12_odd q r _ _ hr
        · rw [hnq,ha]; exact norm1_mod4 _ hdx
        · rw [hnr,hb]; exact norm2_mod8 _ hdy
      · apply mixed_valuation21_odd q r _ _ hq
        · rw [hnq,ha]; exact norm2_mod8 _ hdx
        · rw [hnr,hb]; exact norm1_mod4 _ hdy
    by_cases he0:e=0
    · exact he0
    · rw [hprod] at H
      have Hx := congrArg Q.x H
      change ((2:Int)^e*d*p.x)%2=1 at Hx
      have hodd := even_pow_mul e d (by omega)
      have Hodd : odd (((2:Int)^e*d)*p.x)=false := by simp [odd_product,hodd]
      unfold odd at Hodd
      simp [Hx] at Hodd

theorem exact_cancellation_exponents (a b e : Nat) (d x y : Int) (hd : odd d=true) (hx : odd x=true) (hy : odd y=true) :
    Realizes ((2:Int)^a*(d*x)) ((2:Int)^b*(d*y)) ((2:Int)^e*d) ↔ Allowed a b e :=
  ⟨realizes_allowed a b e d x y hd hx hy,realize_all a b e d x y hd hx hy⟩


theorem odd_gcd_two (d : Int) (hd : odd d=true) : d.gcd 2=1 := by
  have hpos := Int.gcd_pos_of_ne_zero_right d (by decide : (2:Int)≠0)
  have hle := Int.gcd_le_right d (by decide : (2:Int)>0)
  by_cases h : d.gcd 2=1
  · exact h
  have h2 : d.gcd 2=2 := by omega
  have hdvd := Int.gcd_dvd_left d 2
  rw [h2] at hdvd
  have hmod := Int.dvd_iff_emod_eq_zero.mp hdvd
  unfold odd at hd
  simp at hd
  omega

theorem odd_divisor (d m : Int) (a e : Nat) (hd : odd d=true)
    (h : (2:Int)^e*d ∣ (2:Int)^a*m) : d ∣ m := by
  have h0 : d ∣ (2:Int)^e*d := Int.dvd_mul_left _ _
  have h1 := Int.dvd_trans h0 h
  have hg : d.gcd ((2:Int)^a)=1 := Int.gcd_pow_right_of_gcd_eq_one (odd_gcd_two d hd)
  have h2 := Int.dvd_gcd_mul_iff_dvd_mul.mpr h1
  simpa [hg] using h2

theorem odd_quotient (d m : Int) (hd : odd d=true) (hm : odd m=true) (h : d ∣ m) : ∃ x : Int, m=d*x ∧ odd x=true := by
  rcases h with ⟨x,hx⟩
  refine ⟨x,hx,?_⟩
  rw [hx,odd_product,hd] at hm
  simpa using hm

-- Exact iff for the odd parts of arbitrary nonzero prescribed signed norms.
theorem exact_cancellation (a b e : Nat) (m n d : Int) (hm : odd m=true) (hn : odd n=true) (hd : odd d=true) :
  Realizes ((2:Int)^a*m) ((2:Int)^b*n) ((2:Int)^e*d) ↔ d ∣ m ∧ d ∣ n ∧ Allowed a b e := by
  constructor
  · intro H
    have H' := H
    rcases H' with ⟨q,r,p,hq,hr,hp,hnq,hnr,hprod⟩
    let D := (2:Int)^e*d
    have hdiv : Divides D (mul q r) := by
      rw [hprod]
      exact ⟨⟨p.x,rfl⟩,⟨p.t,rfl⟩,⟨p.r,rfl⟩,⟨p.s,rfl⟩⟩
    have ⟨h1,h2⟩ := content_bound D q r hq hr hdiv
    rw [hnq] at h1; rw [hnr] at h2
    have hdm := odd_divisor d m a e hd h1
    have hdn := odd_divisor d n b e hd h2
    refine ⟨hdm,hdn,?_⟩
    rcases odd_quotient d m hd hm hdm with ⟨x,hx,hxo⟩
    rcases odd_quotient d n hd hn hdn with ⟨y,hy,hyo⟩
    rw [hx,hy] at H
    exact (exact_cancellation_exponents a b e d x y hd hxo hyo).mp H
  · rintro ⟨hdm,hdn,h⟩
    rcases odd_quotient d m hd hm hdm with ⟨x,hx,hxo⟩
    rcases odd_quotient d n hd hn hdn with ⟨y,hy,hyo⟩
    rw [hx,hy]
    exact (exact_cancellation_exponents a b e d x y hd hxo hyo).mpr h

#print axioms norm_mul
#print axioms content_bound
#print axioms equal_valuation1_even
#print axioms mixed_valuation12_odd
#print axioms mixed_valuation21_odd
#print axioms parity_odd_norm
#print axioms parity_11
#print axioms parity_even_zero
#print axioms parity_1high_one
#print axioms parity_high_one
#print axioms parity_high_two
#print axioms parity_high_many
#print axioms construct
#print axioms realize_all
#print axioms exact_cancellation_exponents
#print axioms exact_cancellation
end IntegralRotation119
