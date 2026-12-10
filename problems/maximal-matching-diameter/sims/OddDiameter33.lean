import Std
namespace OddDiameter33

/-- At path order m: counts u=a_m,v=a_(m-1),w=a_(m-2),
    sums U=b_m,V=b_(m-1),W=b_(m-2). -/
structure S where
  u : Int
  v : Int
  w : Int
  U : Int
  V : Int
  W : Int
  deriving DecidableEq, Repr

def step (s : S) : S := ⟨s.u+s.v,s.v+s.w,s.u,s.u+s.v+s.U+s.V,s.v+s.w+s.V+s.W,s.U⟩

def it : Nat → S → S
  | 0, s => s
  | n+1, s => step (it n s)

def start : S := ⟨3,2,2,6,3,2⟩

-- Path values at m=5: a_5=3,a_4=2,a_3=2; b_5=6,b_4=3,b_3=2.
-- Candidate and challenger base and root-deletion counts / sums.
def a (s : S) := 2*s.u+s.v
def b (s : S) := 3*s.u+2*s.v+2*s.U+s.V
def c (s : S) := 2*s.v+s.w
def d (s : S) := 3*s.v+2*s.w+2*s.V+s.W
def e (s : S) := 2*(s.v+s.w)+s.u
def f (s : S) := 4*(s.v+s.w)+2*s.V+2*s.W+s.u+s.U
def g (s : S) := s.v+s.w+s.u
def h (s : S) := 2*(s.v+s.w)+s.V+s.W+s.u+s.U

def c2 (s : S) := h s*c s-d s*g s
def c1 (s : S) := f s*c s+h s*a s-b s*g s-d s*e s
def c0 (s : S) := f s*a s-b s*e s

def s2 (s : S) := c2 s
def s1 (s : S) := 6*c2 s+c1 s
def s0 (s : S) := 9*c2 s+3*c1 s+c0 s

inductive Coeff where | two | one | zero deriving DecidableEq, Repr

def coeff (i : Coeff) (s : S) : Int := match i with
  | .two => s2 s
  | .one => s1 s
  | .zero => s0 s

def seq (i : Coeff) (n : Nat) := coeff i (it n start)

/- All three shifted gap coefficients have the same annihilating recurrence,
    identically for an arbitrary six-coordinate path state. -/
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem universalRec (i : Coeff) (s : S) :
  coeff i (it 9 s) = 4*coeff i (it 8 s)-6*coeff i (it 7 s)+11*coeff i (it 6 s)-5*coeff i (it 5 s)+3*coeff i (it 4 s)+3*coeff i (it 3 s)-4*coeff i (it 2 s)-coeff i (it 1 s)+coeff i s := by
  cases i <;> cases s <;>
    simp [coeff,s2,s1,s0,c2,c1,c0,a,b,c,d,e,f,g,h,it,step] <;> grind

#print axioms universalRec

structure T3 where
  a : Int
  b : Int
  c : Int
  deriving DecidableEq, Repr
structure R6 where
  a : Int
  b : Int
  c : Int
  d : Int
  e : Int
  f : Int
  deriving DecidableEq, Repr

def tstep (s : T3) : T3 := ⟨s.b,s.c,s.a+3*s.b+2*s.c⟩
def rstep (s : R6) : R6 := ⟨s.b,s.c,s.d,s.e,s.f,2*s.f-5*s.e+6*s.d-6*s.c+4*s.b-s.a⟩
def tit : Nat → T3 → T3
  | 0,s => s
  | n+1,s => tstep (tit n s)
def rit : Nat → R6 → R6
  | 0,s => s
  | n+1,s => rstep (rit n s)
def tstart : Coeff → T3
  | .two => ⟨117,362,1114⟩
  | .one => ⟨613,1899,5843⟩
  | .zero => ⟨334,1045,3211⟩
def rstart : Coeff → R6
  | .two => ⟨21,190,36,-441,-285,857⟩
  | .one => ⟨31,1436,597,-3138,-2796,5693⟩
  | .zero => ⟨-288,2566,1941,-5107,-6747,8132⟩
def ts (i : Coeff) (n : Nat) := (tit n (tstart i)).a
def rs (i : Coeff) (n : Nat) := (rit n (rstart i)).a

theorem it_add (m n : Nat) (s : S) : it (m+n) s = it n (it m s) := by
  induction n with
  | zero => rfl
  | succ n ih => change step (it (m+n) s) = step (it n (it m s)); rw [ih]
theorem tit_add (m n : Nat) (s : T3) : tit (m+n) s = tit n (tit m s) := by
  induction n with
  | zero => rfl
  | succ n ih => change tstep (tit (m+n) s) = tstep (tit n (tit m s)); rw [ih]
theorem rit_add (m n : Nat) (s : R6) : rit (m+n) s = rit n (rit m s) := by
  induction n with
  | zero => rfl
  | succ n ih => change rstep (rit (m+n) s) = rstep (rit n (rit m s)); rw [ih]

def recurrence (v : Nat → Int) : Prop := ∀ n : Nat,
  v (n+9)=4*v (n+8)-6*v (n+7)+11*v (n+6)-5*v (n+5)+3*v (n+4)+3*v (n+3)-4*v (n+2)-v (n+1)+v n

theorem seq_rec (i : Coeff) : recurrence (seq i) := by
  intro n
  simp only [seq,it_add]
  exact universalRec i (it n start)

set_option maxHeartbeats 0 in
theorem tP (s : T3) : (tit 9 s).a = 4*(tit 8 s).a-6*(tit 7 s).a+11*(tit 6 s).a-5*(tit 5 s).a+3*(tit 4 s).a+3*(tit 3 s).a-4*(tit 2 s).a-(tit 1 s).a+s.a := by
  cases s
  simp [tit,tstep] <;> omega
set_option maxHeartbeats 0 in
theorem rP (s : R6) : (rit 9 s).a = 4*(rit 8 s).a-6*(rit 7 s).a+11*(rit 6 s).a-5*(rit 5 s).a+3*(rit 4 s).a+3*(rit 3 s).a-4*(rit 2 s).a-(rit 1 s).a+s.a := by
  cases s
  simp [rit,rstep] <;> omega

theorem ts_rec (i : Coeff) : recurrence (ts i) := by
  intro n
  simp only [ts,tit_add]
  exact tP (tit n (tstart i))
theorem rs_rec (i : Coeff) : recurrence (rs i) := by
  intro n
  simp only [rs,rit_add]
  exact rP (rit n (rstart i))

-- A finite initial window, followed by the common recurrence, proves the decomposition.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem decomposition_initial (i : Coeff) : ∀ j : Fin 9, 23 * seq i j.val = ts i j.val + rs i j.val := by
  cases i <;> decide

theorem decomposition (i : Coeff) (n : Nat) : 23*seq i n=ts i n+rs i n := by
  have hw : ∀ n : Nat, ∀ j : Fin 9, 23*seq i (n+j.val)=ts i (n+j.val)+rs i (n+j.val) := by
    intro n
    induction n with
    | zero => simpa only [Nat.zero_add] using decomposition_initial i
    | succ n ih =>
      intro j
      by_cases hj : j.val < 8
      · have hh := ih ⟨j.val+1,by omega⟩
        simp only at hh
        have he : n+1+j.val=n+(j.val+1) := by omega
        rw [he]
        exact hh
      · have he : n+1+j.val = n+9 := by omega
        rw [he]
        have h0 := ih ⟨0,by decide⟩
        have h1 := ih ⟨1,by decide⟩
        have h2 := ih ⟨2,by decide⟩
        have h3 := ih ⟨3,by decide⟩
        have h4 := ih ⟨4,by decide⟩
        have h5 := ih ⟨5,by decide⟩
        have h6 := ih ⟨6,by decide⟩
        have h7 := ih ⟨7,by decide⟩
        have h8 := ih ⟨8,by decide⟩
        change 23*seq i n=ts i n+rs i n at h0
        change 23*seq i (n+1)=ts i (n+1)+rs i (n+1) at h1
        change 23*seq i (n+2)=ts i (n+2)+rs i (n+2) at h2
        change 23*seq i (n+3)=ts i (n+3)+rs i (n+3) at h3
        change 23*seq i (n+4)=ts i (n+4)+rs i (n+4) at h4
        change 23*seq i (n+5)=ts i (n+5)+rs i (n+5) at h5
        change 23*seq i (n+6)=ts i (n+6)+rs i (n+6) at h6
        change 23*seq i (n+7)=ts i (n+7)+rs i (n+7) at h7
        change 23*seq i (n+8)=ts i (n+8)+rs i (n+8) at h8
        have hs := seq_rec i n
        have ht := ts_rec i n
        have hr := rs_rec i n
        omega
  simpa only [Nat.add_zero] using hw n ⟨0,by decide⟩

#print axioms decomposition

def TGood (t : T3) : Prop := 0<t.a ∧ 2*t.a≤t.b ∧ 2*t.b≤t.c
instance (t : T3) : Decidable (TGood t) := by unfold TGood; infer_instance

theorem tstep_good (t : T3) (ht : TGood t) : TGood (tstep t) := by
  cases t
  simp [TGood,tstep] at *
  omega

theorem tit_good (t : T3) (ht : TGood t) (n : Nat) : TGood (tit n t) := by
  induction n with
  | zero => exact ht
  | succ n ih => exact tstep_good _ ih

theorem tstep_grows (t : T3) (ht : TGood t) : 2*t.a≤(tstep t).a := ht.2.1

theorem tit_grows (t : T3) (ht : TGood t) (n : Nat) : (2:Int)^n*t.a ≤ (tit n t).a := by
  induction n with
  | zero => simp [tit]
  | succ n ih =>
    rw [Int.pow_succ]
    have h := tstep_grows (tit n t) (tit_good t ht n)
    change 2*(tit n t).a ≤ (tit (n+1) t).a at h
    grind

def BGood (t : T3) (r : R6) : Prop := TGood t ∧
  (-t.a<12*r.a ∧ 12*r.a<t.a) ∧
  (-t.a<12*r.b ∧ 12*r.b<t.a) ∧
  (-t.a<12*r.c ∧ 12*r.c<t.a) ∧
  (-t.a<12*r.d ∧ 12*r.d<t.a) ∧
  (-t.a<12*r.e ∧ 12*r.e<t.a) ∧
  (-t.a<12*r.f ∧ 12*r.f<t.a)
instance (t : T3) (r : R6) : Decidable (BGood t r) := by unfold BGood; infer_instance

def lin (c r : R6) : Int := c.a*r.a+c.b*r.b+c.c*r.c+c.d*r.d+c.e*r.e+c.f*r.f
def norm (c : R6) : Nat := c.a.natAbs+c.b.natAbs+c.c.natAbs+c.d.natAbs+c.e.natAbs+c.f.natAbs

theorem abs_bound (x T : Int) (lo : -T≤x) (hi : x≤T) : (x.natAbs:Int)≤T := by
  have h : x=↑x.natAbs ∨ x=-(↑x.natAbs:Int) := Int.natAbs_eq_iff.mp rfl
  omega

theorem abs_term (x T : Int) (lo : -T≤12*x) (hi : 12*x≤T) : (12*x).natAbs≤T.toNat := by
  have h := abs_bound (12*x) T lo hi
  omega

theorem lin_bound (c r : R6) (T : Int)
    (ha : -T≤12*r.a ∧ 12*r.a≤T)
    (hb : -T≤12*r.b ∧ 12*r.b≤T)
    (hc : -T≤12*r.c ∧ 12*r.c≤T)
    (hd : -T≤12*r.d ∧ 12*r.d≤T)
    (he : -T≤12*r.e ∧ 12*r.e≤T)
    (hf : -T≤12*r.f ∧ 12*r.f≤T) : (12*lin c r).natAbs ≤ norm c*T.toNat := by
  have ht : 12*lin c r = c.a*(12*r.a)+c.b*(12*r.b)+c.c*(12*r.c)+c.d*(12*r.d)+c.e*(12*r.e)+c.f*(12*r.f) := by simp [lin]; grind
  rw [ht]
  have h1 := Int.natAbs_add_le (c.a*(12*r.a)) (c.b*(12*r.b))
  have h2 := Int.natAbs_add_le (c.a*(12*r.a)+c.b*(12*r.b)) (c.c*(12*r.c))
  have h3 := Int.natAbs_add_le (c.a*(12*r.a)+c.b*(12*r.b)+c.c*(12*r.c)) (c.d*(12*r.d))
  have h4 := Int.natAbs_add_le (c.a*(12*r.a)+c.b*(12*r.b)+c.c*(12*r.c)+c.d*(12*r.d)) (c.e*(12*r.e))
  have h5 := Int.natAbs_add_le (c.a*(12*r.a)+c.b*(12*r.b)+c.c*(12*r.c)+c.d*(12*r.d)+c.e*(12*r.e)) (c.f*(12*r.f))
  have hsum : (c.a*(12*r.a)+c.b*(12*r.b)+c.c*(12*r.c)+c.d*(12*r.d)+c.e*(12*r.e)+c.f*(12*r.f)).natAbs ≤ (c.a*(12*r.a)).natAbs+(c.b*(12*r.b)).natAbs+(c.c*(12*r.c)).natAbs+(c.d*(12*r.d)).natAbs+(c.e*(12*r.e)).natAbs+(c.f*(12*r.f)).natAbs := by omega
  apply Nat.le_trans hsum
  simp only [Int.natAbs_mul,norm]
  have a := Nat.mul_le_mul_left c.a.natAbs (abs_term r.a T ha.1 ha.2)
  have b := Nat.mul_le_mul_left c.b.natAbs (abs_term r.b T hb.1 hb.2)
  have d := Nat.mul_le_mul_left c.d.natAbs (abs_term r.d T hd.1 hd.2)
  have cc := Nat.mul_le_mul_left c.c.natAbs (abs_term r.c T hc.1 hc.2)
  have e := Nat.mul_le_mul_left c.e.natAbs (abs_term r.e T he.1 he.2)
  have f := Nat.mul_le_mul_left c.f.natAbs (abs_term r.f T hf.1 hf.2)
  simp only [Nat.add_mul]
  simp only [Int.natAbs_mul] at a b cc d e f
  exact Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (Nat.add_le_add a b) cc) d) e) f

theorem lin_bound_int (c r : R6) (T : Int) (hT:0≤T)
    (ha : -T≤12*r.a ∧ 12*r.a≤T)
    (hb : -T≤12*r.b ∧ 12*r.b≤T)
    (hc : -T≤12*r.c ∧ 12*r.c≤T)
    (hd : -T≤12*r.d ∧ 12*r.d≤T)
    (he : -T≤12*r.e ∧ 12*r.e≤T)
    (hf : -T≤12*r.f ∧ 12*r.f≤T) : -(↑(norm c)*T) ≤ 12*lin c r ∧ 12*lin c r ≤ ↑(norm c)*T := by
  have hn := lin_bound c r T ha hb hc hd he hf
  have hc : ((12*lin c r).natAbs : Int) ≤ ↑(norm c*T.toNat) := Int.ofNat_le.mpr hn
  have hcast : ((norm c*T.toNat : Nat):Int) = ↑(norm c)*T := by simp [Int.toNat_of_nonneg hT]
  rw [hcast] at hc
  have hu : 12*lin c r ≤ ↑(12*lin c r).natAbs := Int.le_natAbs
  have hl : -(12*lin c r) ≤ ↑(-(12*lin c r)).natAbs := Int.le_natAbs
  rw [Int.natAbs_neg] at hl
  omega

-- The 11th power of the R companion matrix has maximum absolute row sum 1201 < 2^11.
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block11 (t : T3) (r : R6) (hb : BGood t r) : BGood (tit 11 t) (rit 11 r) := by
  have htg := tit_good t hb.1 11
  have hgrow := tit_grows t hb.1 11
  change 2048*t.a ≤ (tit 11 t).a at hgrow
  refine ⟨htg,?_⟩
  have hpos := hb.1.1
  rcases hb.2 with ⟨⟨ha,ha'⟩,⟨hb,hb'⟩,⟨hc,hc'⟩,⟨hd,hd'⟩,⟨he,he'⟩,⟨hf,hf'⟩⟩
  have H (c : R6) (hn : norm c<2048) : -(tit 11 t).a<12*lin c r ∧ 12*lin c r<(tit 11 t).a := by
    have hl := lin_bound_int c r t.a (Int.le_of_lt hpos) ⟨Int.le_of_lt ha,Int.le_of_lt ha'⟩ ⟨Int.le_of_lt hb,Int.le_of_lt hb'⟩ ⟨Int.le_of_lt hc,Int.le_of_lt hc'⟩ ⟨Int.le_of_lt hd,Int.le_of_lt hd'⟩ ⟨Int.le_of_lt he,Int.le_of_lt he'⟩ ⟨Int.le_of_lt hf,Int.le_of_lt hf'⟩
    have hn' : (norm c:Int)<2048 := by omega
    have hm := Int.mul_lt_mul_of_pos_right hn' hpos
    clear ha ha' hb hb' hc hc' hd hd' he he' hf hf'
    omega
  have eqa : (rit 11 r).a = lin ⟨-14,57,-82,67,-46,10⟩ r := by
    cases r
    simp [rit,rstep,lin] <;> omega
  have hha := H ⟨-14,57,-82,67,-46,10⟩ (by decide)
  rw [← eqa] at hha
  have eqb : (rit 11 r).b = lin ⟨-10,26,-3,-22,17,-26⟩ r := by
    cases r
    simp [rit,rstep,lin] <;> omega
  have hhb := H ⟨-10,26,-3,-22,17,-26⟩ (by decide)
  rw [← eqb] at hhb
  have eqc : (rit 11 r).c = lin ⟨26,-114,182,-159,108,-35⟩ r := by
    cases r
    simp [rit,rstep,lin] <;> omega
  have hhc := H ⟨26,-114,182,-159,108,-35⟩ (by decide)
  rw [← eqc] at hhc
  have eqd : (rit 11 r).d = lin ⟨35,-114,96,-28,16,38⟩ r := by
    cases r
    simp [rit,rstep,lin] <;> omega
  have hhd := H ⟨35,-114,96,-28,16,38⟩ (by decide)
  rw [← eqd] at hhd
  have eqe : (rit 11 r).e = lin ⟨-38,187,-342,324,-218,92⟩ r := by
    cases r
    simp [rit,rstep,lin] <;> omega
  have hhe := H ⟨-38,187,-342,324,-218,92⟩ (by decide)
  rw [← eqe] at hhe
  have eqf : (rit 11 r).f = lin ⟨-92,330,-365,210,-136,-34⟩ r := by
    cases r
    simp [rit,rstep,lin] <;> omega
  have hhf := H ⟨-92,330,-365,210,-136,-34⟩ (by decide)
  rw [← eqf] at hhf
  exact ⟨hha,hhb,hhc,hhd,hhe,hhf⟩

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem block8_initial (i : Coeff) : BGood (tit 8 (tstart i)) (rit 8 (rstart i)) := by
  cases i <;> decide

theorem blockGood_q (i : Coeff) (q : Nat) : BGood (tit (8+11*q) (tstart i)) (rit (8+11*q) (rstart i)) := by
  induction q with
  | zero => exact block8_initial i
  | succ q ih =>
    have he : 8+11*(q+1) = (8+11*q)+11 := by omega
    rw [he,tit_add,rit_add]
    exact block11 _ _ ih

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem withinBlock (t : T3) (r : R6) (hb : BGood t r) (j : Fin 11) : 0<(tit j.val t).a+(rit j.val r).a := by
  have hpos := hb.1.1
  have hgr := tit_grows t hb.1 j.val
  rcases hb.2 with ⟨⟨ha,ha'⟩,⟨hb,hb'⟩,⟨hc,hc'⟩,⟨hd,hd'⟩,⟨he,he'⟩,⟨hf,hf'⟩⟩
  have H (c : R6) : -(↑(norm c)*t.a) ≤ 12*lin c r := (lin_bound_int c r t.a (Int.le_of_lt hpos) ⟨Int.le_of_lt ha,Int.le_of_lt ha'⟩ ⟨Int.le_of_lt hb,Int.le_of_lt hb'⟩ ⟨Int.le_of_lt hc,Int.le_of_lt hc'⟩ ⟨Int.le_of_lt hd,Int.le_of_lt hd'⟩ ⟨Int.le_of_lt he,Int.le_of_lt he'⟩ ⟨Int.le_of_lt hf,Int.le_of_lt hf'⟩).1
  have hj : j.val=0 ∨ j.val=1 ∨ j.val=2 ∨ j.val=3 ∨ j.val=4 ∨ j.val=5 ∨ j.val=6 ∨ j.val=7 ∨ j.val=8 ∨ j.val=9 ∨ j.val=10 := by omega
  clear ha ha' hb hb' hc hc' hd hd' he he' hf hf'
  rcases hj with hj|hj|hj|hj|hj|hj|hj|hj|hj|hj|hj
  · rw [hj] at hgr ⊢
    change 1*t.a ≤ (tit 0 t).a at hgr
    have heq : (rit 0 r).a = lin ⟨1,0,0,0,0,0⟩ r := by
      cases r
      simp [rit,rstep,lin] <;> omega
    have hh := H ⟨1,0,0,0,0,0⟩
    change -(1*t.a) ≤ 12*lin ⟨1,0,0,0,0,0⟩ r at hh
    rw [← heq] at hh
    omega
  · rw [hj] at hgr ⊢
    change 2*t.a ≤ (tit 1 t).a at hgr
    have heq : (rit 1 r).a = lin ⟨0,1,0,0,0,0⟩ r := by
      cases r
      simp [rit,rstep,lin] <;> omega
    have hh := H ⟨0,1,0,0,0,0⟩
    change -(1*t.a) ≤ 12*lin ⟨0,1,0,0,0,0⟩ r at hh
    rw [← heq] at hh
    omega
  · rw [hj] at hgr ⊢
    change 4*t.a ≤ (tit 2 t).a at hgr
    have heq : (rit 2 r).a = lin ⟨0,0,1,0,0,0⟩ r := by
      cases r
      simp [rit,rstep,lin] <;> omega
    have hh := H ⟨0,0,1,0,0,0⟩
    change -(1*t.a) ≤ 12*lin ⟨0,0,1,0,0,0⟩ r at hh
    rw [← heq] at hh
    omega
  · rw [hj] at hgr ⊢
    change 8*t.a ≤ (tit 3 t).a at hgr
    have heq : (rit 3 r).a = lin ⟨0,0,0,1,0,0⟩ r := by
      cases r
      simp [rit,rstep,lin] <;> omega
    have hh := H ⟨0,0,0,1,0,0⟩
    change -(1*t.a) ≤ 12*lin ⟨0,0,0,1,0,0⟩ r at hh
    rw [← heq] at hh
    omega
  · rw [hj] at hgr ⊢
    change 16*t.a ≤ (tit 4 t).a at hgr
    have heq : (rit 4 r).a = lin ⟨0,0,0,0,1,0⟩ r := by
      cases r
      simp [rit,rstep,lin] <;> omega
    have hh := H ⟨0,0,0,0,1,0⟩
    change -(1*t.a) ≤ 12*lin ⟨0,0,0,0,1,0⟩ r at hh
    rw [← heq] at hh
    omega
  · rw [hj] at hgr ⊢
    change 32*t.a ≤ (tit 5 t).a at hgr
    have heq : (rit 5 r).a = lin ⟨0,0,0,0,0,1⟩ r := by
      cases r
      simp [rit,rstep,lin] <;> omega
    have hh := H ⟨0,0,0,0,0,1⟩
    change -(1*t.a) ≤ 12*lin ⟨0,0,0,0,0,1⟩ r at hh
    rw [← heq] at hh
    omega
  · rw [hj] at hgr ⊢
    change 64*t.a ≤ (tit 6 t).a at hgr
    have heq : (rit 6 r).a = lin ⟨-1,4,-6,6,-5,2⟩ r := by
      cases r
      simp [rit,rstep,lin] <;> omega
    have hh := H ⟨-1,4,-6,6,-5,2⟩
    change -(24*t.a) ≤ 12*lin ⟨-1,4,-6,6,-5,2⟩ r at hh
    rw [← heq] at hh
    omega
  · rw [hj] at hgr ⊢
    change 128*t.a ≤ (tit 7 t).a at hgr
    have heq : (rit 7 r).a = lin ⟨-2,7,-8,6,-4,-1⟩ r := by
      cases r
      simp [rit,rstep,lin] <;> omega
    have hh := H ⟨-2,7,-8,6,-4,-1⟩
    change -(28*t.a) ≤ 12*lin ⟨-2,7,-8,6,-4,-1⟩ r at hh
    rw [← heq] at hh
    omega
  · rw [hj] at hgr ⊢
    change 256*t.a ≤ (tit 8 t).a at hgr
    have heq : (rit 8 r).a = lin ⟨1,-6,13,-14,11,-6⟩ r := by
      cases r
      simp [rit,rstep,lin] <;> omega
    have hh := H ⟨1,-6,13,-14,11,-6⟩
    change -(51*t.a) ≤ 12*lin ⟨1,-6,13,-14,11,-6⟩ r at hh
    rw [← heq] at hh
    omega
  · rw [hj] at hgr ⊢
    change 512*t.a ≤ (tit 9 t).a at hgr
    have heq : (rit 9 r).a = lin ⟨6,-23,30,-23,16,-1⟩ r := by
      cases r
      simp [rit,rstep,lin] <;> omega
    have hh := H ⟨6,-23,30,-23,16,-1⟩
    change -(99*t.a) ≤ 12*lin ⟨6,-23,30,-23,16,-1⟩ r at hh
    rw [← heq] at hh
    omega
  · rw [hj] at hgr ⊢
    change 1024*t.a ≤ (tit 10 t).a at hgr
    have heq : (rit 10 r).a = lin ⟨1,2,-17,24,-18,14⟩ r := by
      cases r
      simp [rit,rstep,lin] <;> omega
    have hh := H ⟨1,2,-17,24,-18,14⟩
    change -(76*t.a) ≤ 12*lin ⟨1,2,-17,24,-18,14⟩ r at hh
    rw [← heq] at hh
    omega

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem seq_small (i : Coeff) : ∀ j : Fin 8, 0<seq i j.val := by
  cases i <;> decide

theorem seq_pos (i : Coeff) (n : Nat) : 0<seq i n := by
  by_cases hn : n<8
  · exact seq_small i ⟨n,hn⟩
  · let q := (n-8)/11
    let j := (n-8)%11
    have hj : j<11 := Nat.mod_lt _ (by decide)
    have hn' : n=8+11*q+j := by
      have hh := Nat.mod_add_div (n-8) 11
      change j+11*q=n-8 at hh
      omega
    have hb := blockGood_q i q
    have hp := withinBlock _ _ hb ⟨j,hj⟩
    change 0<(tit j (tit (8+11*q) (tstart i))).a+(rit j (rit (8+11*q) (rstart i))).a at hp
    rw [← tit_add,← rit_add,← hn'] at hp
    have hh := decomposition i n
    change 23*seq i n=(tit n (tstart i)).a+(rit n (rstart i)).a at hh
    omega

#print axioms block11
#print axioms withinBlock
#print axioms seq_pos

def gap (s : S) (k : Int) := (f s+k*h s)*(a s+k*c s)-(b s+k*d s)*(e s+k*g s)
theorem shifted_gap (s : S) (j : Int) : gap s (3+j) = s2 s*j*j+s1 s*j+s0 s := by
  simp [gap,s2,s1,s0,c2,c1,c0]
  grind

theorem all_odd_gap (n : Nat) (k : Int) (hk : 3≤k) : 0<gap (it n start) k := by
  let j := k-3
  have hj : 0≤j := by dsimp [j]; omega
  have he : k=3+j := by dsimp [j]; omega
  rw [he,shifted_gap]
  have h2 := seq_pos .two n
  have h1 := seq_pos .one n
  have h0 := seq_pos .zero n
  change 0<s2 (it n start) at h2
  change 0<s1 (it n start) at h1
  change 0<s0 (it n start) at h0
  have h22 := Int.mul_nonneg (Int.mul_nonneg (Int.le_of_lt h2) hj) hj
  have h11 := Int.mul_nonneg (Int.le_of_lt h1) hj
  omega

#print axioms all_odd_gap
end OddDiameter33
