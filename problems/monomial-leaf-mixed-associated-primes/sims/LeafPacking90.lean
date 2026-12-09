import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace LeafPacking90

/-- Five edges of the path a-b-d-c-f-e with integer vertex capacities. -/
def PathPack (a b c d e f n : Int) : Prop :=
  ∃ x y z r t : Int, 0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z ∧ 0 ≤ r ∧ 0 ≤ t ∧
    x ≤ a ∧ x+y ≤ b ∧ z+r ≤ c ∧ y+z ≤ d ∧ t ≤ e ∧ r+t ≤ f ∧
    n = x+y+z+r+t

/-- A target not exceeding an integer edge packing can be reached by deletion. -/
theorem reduce5 (x y z r t n : Int) (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z)
    (hr : 0 ≤ r) (ht : 0 ≤ t) (hn : 0 ≤ n) (hs : n ≤ x+y+z+r+t) :
    ∃ X Y Z R T : Int, 0 ≤ X ∧ X ≤ x ∧ 0 ≤ Y ∧ Y ≤ y ∧ 0 ≤ Z ∧ Z ≤ z ∧
      0 ≤ R ∧ R ≤ r ∧ 0 ≤ T ∧ T ≤ t ∧ n = X+Y+Z+R+T := by
  let X := min x n
  let Y := min y (n-X)
  let Z := min z (n-X-Y)
  let R := min r (n-X-Y-Z)
  let T := n-X-Y-Z-R
  refine ⟨X,Y,Z,R,T,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;>
    dsimp [X,Y,Z,R,T] <;> omega

theorem path_exact (a b c d e f n : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (he : 0 ≤ e) (hf : 0 ≤ f) (hn : 0 ≤ n) :
    PathPack a b c d e f n ↔
    n ≤ b+d+f ∧ n ≤ b+c+f ∧ n ≤ b+c+e ∧ n ≤ a+d+f ∧ n ≤ a+c+d+e := by
  constructor
  · rintro ⟨x,y,z,r,t,hx,hy,hz,hr,ht,xa,xb,xc,xd,xe,xf,hn'⟩
    omega
  · rintro ⟨h1,h2,h3,h4,h5⟩
    let x := min a b
    let t := min e f
    let y := min (b-x) d
    let r := min (f-t) c
    let z := min (d-y) (c-r)
    have hx : 0 ≤ x := by dsimp [x]; omega
    have ht : 0 ≤ t := by dsimp [t]; omega
    have hy : 0 ≤ y := by dsimp [y,x]; omega
    have hr : 0 ≤ r := by dsimp [r,t]; omega
    have hz : 0 ≤ z := by dsimp [z,y,r,x,t]; omega
    have hs : n ≤ x+y+z+r+t := by dsimp [x,y,z,r,t]; omega
    obtain ⟨X,Y,Z,R,T,hX,hX',hY,hY',hZ,hZ',hR,hR',hT,hT',hn'⟩ :=
      reduce5 x y z r t n hx hy hz hr ht hn hs
    refine ⟨X,Y,Z,R,T,hX,hY,hZ,hR,hT,?_,?_,?_,?_,?_,?_,hn'⟩ <;>
      dsimp [x,y,z,r,t] at * <;> omega

/-- A 2-by-2 bipartite packing: edges bc and fd are individually capped
by a and e, while bd and fc are not individually capped. -/
def CrossPack (a b c d e f n : Int) : Prop :=
  ∃ x y r t : Int, 0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ r ∧ 0 ≤ t ∧
    x ≤ a ∧ x+y ≤ b ∧ x+r ≤ c ∧ y+t ≤ d ∧ t ≤ e ∧ r+t ≤ f ∧
    n = x+y+r+t

theorem cross_exact (a b c d e f n : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (he : 0 ≤ e) (hf : 0 ≤ f) (hn : 0 ≤ n) :
    CrossPack a b c d e f n ↔
    n ≤ b+f ∧ n ≤ c+d ∧ n ≤ f+d+a ∧ n ≤ b+c+e := by
  constructor
  · rintro ⟨x,y,r,t,hx,hy,hr,ht,xa,xb,xc,xd,xe,xf,hn'⟩
    omega
  · rintro ⟨h1,h2,h3,h4⟩
    let y := min b d
    let r := min f c
    let x := min a (min (b-y) (c-r))
    let t := min e (min (f-r) (d-y))
    have hx : 0 ≤ x := by dsimp [x,y,r]; omega
    have ht : 0 ≤ t := by dsimp [t,y,r]; omega
    have hy : 0 ≤ y := by dsimp [y]; omega
    have hr : 0 ≤ r := by dsimp [r]; omega
    have hs : n ≤ x+y+0+r+t := by dsimp [x,y,r,t]; omega
    obtain ⟨X,Y,Z,R,T,hX,hX',hY,hY',hZ,hZ',hR,hR',hT,hT',hn'⟩ :=
      reduce5 x y 0 r t n hx hy (by omega) hr ht hn hs
    have hZ0 : Z = 0 := by omega
    refine ⟨X,Y,R,T,hX,hY,hR,hT,?_,?_,?_,?_,?_,?_,by omega⟩ <;>
      dsimp [x,y,r,t] at * <;> omega

/-- Exact ordinary-power exponent membership for I=(ab,bd,cd,ace,ade,cf,ef). -/
def IPack (a b c d e f s : Int) : Prop :=
  ∃ x y z p q r t : Int, 0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z ∧ 0 ≤ p ∧ 0 ≤ q ∧ 0 ≤ r ∧ 0 ≤ t ∧
    x+p+q ≤ a ∧ x+y ≤ b ∧ z+p+r ≤ c ∧ y+z+q ≤ d ∧ p+q+t ≤ e ∧ r+t ≤ f ∧
    s = x+y+z+p+q+r+t

/-- Exact ordinary-power exponent membership for J=(abc,bd,cd,ace,ade,cf,def). -/
def JPack (a b c d e f s : Int) : Prop :=
  ∃ x y z p q r t : Int, 0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z ∧ 0 ≤ p ∧ 0 ≤ q ∧ 0 ≤ r ∧ 0 ≤ t ∧
    x+p+q ≤ a ∧ x+y ≤ b ∧ x+z+p+r ≤ c ∧ y+z+q+t ≤ d ∧ p+q+t ≤ e ∧ r+t ≤ f ∧
    s = x+y+z+p+q+r+t

/-- The eight integer inequalities for I (all omit at least one coordinate). -/
def Iineq (a b c d e f s : Int) : Prop :=
    s ≤ b+d+e+f ∧ 2*s ≤ 2*b+c+d+e+f ∧ s ≤ b+c+e ∧
    s ≤ b+c+d+f ∧ 2*s ≤ a+b+c+d+2*f ∧
    s ≤ a+d+f ∧ s ≤ a+c+d+e ∧ s ≤ a+b+c+f

/-- The seven integer inequalities for J (all omit at least one coordinate). -/
def Jineq (a b c d e f s : Int) : Prop :=
    s ≤ c+d ∧ 2*s ≤ b+c+d+e+f ∧ s ≤ b+d+e+f ∧
    s ≤ b+c+e ∧ 2*s ≤ a+b+c+d+f ∧ s ≤ a+d+f ∧ s ≤ a+b+c+f

theorem I_exact (a b c d e f s : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (he : 0 ≤ e) (hf : 0 ≤ f) (hs : 0 ≤ s) :
    IPack a b c d e f s ↔ Iineq a b c d e f s := by
  constructor
  · rintro ⟨x,y,z,p,q,r,t,hx,hy,hz,hp,hq,hr,ht,h1,h2,h3,h4,h5,h6,htot⟩
    unfold Iineq
    omega
  · intro h
    unfold Iineq at h
    let p := max 0 (s-b-d-f)
    let q := max 0 (s-b-c-f)
    have hp : 0 ≤ p := by dsimp [p]; omega
    have hq : 0 ≤ q := by dsimp [q]; omega
    have hpa : 0 ≤ a-p-q := by dsimp [p,q]; omega
    have hpc : 0 ≤ c-p := by dsimp [p]; omega
    have hqd : 0 ≤ d-q := by dsimp [q]; omega
    have hpe : 0 ≤ e-p-q := by dsimp [p,q]; omega
    have hps : 0 ≤ s-p-q := by dsimp [p,q]; omega
    have cov : s-p-q ≤ b+(d-q)+f ∧ s-p-q ≤ b+(c-p)+f ∧
        s-p-q ≤ b+(c-p)+(e-p-q) ∧ s-p-q ≤ (a-p-q)+(d-q)+f ∧
        s-p-q ≤ (a-p-q)+(c-p)+(d-q)+(e-p-q) := by dsimp [p,q]; omega
    obtain ⟨x,y,z,r,t,hx,hy,hz,hr,ht,h1,h2,h3,h4,h5,h6,htot⟩ :=
      (path_exact (a-p-q) b (c-p) (d-q) (e-p-q) f (s-p-q) hpa hb hpc hqd hpe hf hps).2 cov
    exact ⟨x,y,z,p,q,r,t,hx,hy,hz,hp,hq,hr,ht,by omega,h2,by omega,by omega,by omega,h6,by omega⟩

theorem J_exact (a b c d e f s : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (he : 0 ≤ e) (hf : 0 ≤ f) (hs : 0 ≤ s) :
    JPack a b c d e f s ↔ Jineq a b c d e f s := by
  constructor
  · rintro ⟨x,y,z,p,q,r,t,hx,hy,hz,hp,hq,hr,ht,h1,h2,h3,h4,h5,h6,htot⟩
    unfold Jineq
    omega
  · intro h
    unfold Jineq at h
    let k := max 0 (s-b-f)
    let lp := max 0 (k-d)
    let lq := max 0 (k-c)
    let up := b+c+e-s
    let uq := a+d+f-s
    let H := max (lp+lq) (k-c-d+s)
    let p := max lp (H-uq)
    let q := H-p
    let z := k-H
    have hk : 0 ≤ k := by dsimp [k]; omega
    have hlp : 0 ≤ lp := by dsimp [lp,k]; omega
    have hlq : 0 ≤ lq := by dsimp [lq,k]; omega
    have hlp' : lp ≤ up := by dsimp [lp,k,up]; omega
    have hlq' : lq ≤ uq := by dsimp [lq,k,uq]; omega
    have hH1 : H ≤ a := by dsimp [H,lp,lq,k]; omega
    have hH2 : H ≤ e := by dsimp [H,lp,lq,k]; omega
    have hH3 : H ≤ k := by dsimp [H,lp,lq,k]; omega
    have hH4 : H ≤ up+uq := by dsimp [H,lp,lq,k,up,uq]; omega
    have hH5 : lp+lq ≤ H := by dsimp [H]; omega
    have hH6 : k-c-d+s ≤ H := by dsimp [H]; omega
    have hp1 : lp ≤ p := by dsimp [p]; omega
    have hp2 : p ≤ up := by dsimp [p]; omega
    have hq1 : lq ≤ q := by dsimp [p,q]; omega
    have hq2 : q ≤ uq := by dsimp [p,q]; omega
    have hp : 0 ≤ p := by omega
    have hq : 0 ≤ q := by omega
    have hz : 0 ≤ z := by dsimp [z]; omega
    have hpq : p+q = H := by dsimp [q]; omega
    have hpqz : p+q+z = k := by dsimp [q,z]; omega
    have hpz : p+z ≤ c := by
      have : k-c ≤ lq := by dsimp [lq]; omega
      omega
    have hqz : q+z ≤ d := by
      have : k-d ≤ lp := by dsimp [lp]; omega
      omega
    have hzs : z ≤ c+d-s := by dsimp [z]; omega
    have hk1 : k ≤ s := by dsimp [k]; omega
    have hk2 : s-k ≤ b+f := by dsimp [k]; omega
    have hpa : 0 ≤ a-p-q := by omega
    have hpc : 0 ≤ c-p-z := by omega
    have hqd : 0 ≤ d-q-z := by omega
    have hpe : 0 ≤ e-p-q := by omega
    have hps : 0 ≤ s-p-q-z := by omega
    have cov : s-p-q-z ≤ b+f ∧ s-p-q-z ≤ (c-p-z)+(d-q-z) ∧
        s-p-q-z ≤ f+(d-q-z)+(a-p-q) ∧ s-p-q-z ≤ b+(c-p-z)+(e-p-q) := by
      dsimp [up,uq] at hp2 hq2
      omega
    obtain ⟨x,y,r,t,hx,hy,hr,ht,h1,h2,h3,h4,h5,h6,htot⟩ :=
      (cross_exact (a-p-q) b (c-p-z) (d-q-z) (e-p-q) f (s-p-q-z) hpa hb hpc hqd hpe hf hps).2 cov
    exact ⟨x,y,z,p,q,r,t,hx,hy,hz,hp,hq,hr,ht,by omega,h2,by omega,by omega,by omega,h6,by omega⟩

theorem I_no_socle (a b c d e f s : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (he : 0 ≤ e) (hf : 0 ≤ f) (hs : 0 ≤ s)
    (h0 : IPack (a+1) b c d e f s)
    (h1 : IPack a (b+1) c d e f s)
    (h2 : IPack a b (c+1) d e f s)
    (h3 : IPack a b c (d+1) e f s)
    (h4 : IPack a b c d (e+1) f s)
    (h5 : IPack a b c d e (f+1) s)
    : IPack a b c d e f s := by
  have H0 := (I_exact (a+1) b c d e f s (by omega) hb hc hd he hf hs).1 h0
  have H1 := (I_exact a (b+1) c d e f s ha (by omega) hc hd he hf hs).1 h1
  have H2 := (I_exact a b (c+1) d e f s ha hb (by omega) hd he hf hs).1 h2
  have H3 := (I_exact a b c (d+1) e f s ha hb hc (by omega) he hf hs).1 h3
  have H4 := (I_exact a b c d (e+1) f s ha hb hc hd (by omega) hf hs).1 h4
  have H5 := (I_exact a b c d e (f+1) s ha hb hc hd he (by omega) hs).1 h5
  apply (I_exact a b c d e f s ha hb hc hd he hf hs).2
  unfold Iineq at *
  omega
theorem J_no_socle (a b c d e f s : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (he : 0 ≤ e) (hf : 0 ≤ f) (hs : 0 ≤ s)
    (h0 : JPack (a+1) b c d e f s)
    (h1 : JPack a (b+1) c d e f s)
    (h2 : JPack a b (c+1) d e f s)
    (h3 : JPack a b c (d+1) e f s)
    (h4 : JPack a b c d (e+1) f s)
    (h5 : JPack a b c d e (f+1) s)
    : JPack a b c d e f s := by
  have H0 := (J_exact (a+1) b c d e f s (by omega) hb hc hd he hf hs).1 h0
  have H1 := (J_exact a (b+1) c d e f s ha (by omega) hc hd he hf hs).1 h1
  have H2 := (J_exact a b (c+1) d e f s ha hb (by omega) hd he hf hs).1 h2
  have H3 := (J_exact a b c (d+1) e f s ha hb hc (by omega) he hf hs).1 h3
  have H4 := (J_exact a b c d (e+1) f s ha hb hc hd (by omega) hf hs).1 h4
  have H5 := (J_exact a b c d e (f+1) s ha hb hc hd he (by omega) hs).1 h5
  apply (J_exact a b c d e f s ha hb hc hd he hf hs).2
  unfold Jineq at *
  omega
/-- Exact ordinary-power exponent membership for L=I intersect (c,d,g). -/
def LPack (a b c d e f g s : Int) : Prop :=
  ∃ x y z p q r t X T : Int,
    0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z ∧ 0 ≤ p ∧ 0 ≤ q ∧ 0 ≤ r ∧ 0 ≤ t ∧ 0 ≤ X ∧ 0 ≤ T ∧
    x+p+q+X ≤ a ∧ x+y+X ≤ b ∧ x+z+p+r ≤ c ∧ y+z+q+t ≤ d ∧
    p+q+t+T ≤ e ∧ r+t+T ≤ f ∧ X+T ≤ g ∧ s = x+y+z+p+q+r+t+X+T

theorem L_weight (a b c d e f g s : Int) (h : LPack a b c d e f g s) :
    4*s ≤ a+2*b+2*c+2*d+e+2*f+g := by
  obtain ⟨x,y,z,p,q,r,t,X,T,hx,hy,hz,hp,hq,hr,ht,hX,hT,h1,h2,h3,h4,h5,h6,h7,hn⟩ := h
  omega

theorem I_single (a b c d e f : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hd : 0 ≤ d) (he : 0 ≤ e) (hf : 0 ≤ f) :
    IPack a b c d e f 1 ↔
    (1 ≤ a ∧ 1 ≤ b) ∨ (1 ≤ b ∧ 1 ≤ d) ∨ (1 ≤ c ∧ 1 ≤ d) ∨
    (1 ≤ a ∧ 1 ≤ c ∧ 1 ≤ e) ∨ (1 ≤ a ∧ 1 ≤ d ∧ 1 ≤ e) ∨
    (1 ≤ c ∧ 1 ≤ f) ∨ (1 ≤ e ∧ 1 ≤ f) := by
  constructor
  · rintro ⟨x,y,z,p,q,r,t,hx,hy,hz,hp,hq,hr,ht,h1,h2,h3,h4,h5,h6,hn⟩
    omega
  · rintro (h|h|h|h|h|h|h)
    · refine ⟨1,0,0,0,0,0,0,?_⟩ <;> omega
    · refine ⟨0,1,0,0,0,0,0,?_⟩ <;> omega
    · refine ⟨0,0,1,0,0,0,0,?_⟩ <;> omega
    · refine ⟨0,0,0,1,0,0,0,?_⟩ <;> omega
    · refine ⟨0,0,0,0,1,0,0,?_⟩ <;> omega
    · refine ⟨0,0,0,0,0,1,0,?_⟩ <;> omega
    · refine ⟨0,0,0,0,0,0,1,?_⟩ <;> omega

theorem J_single (a b c d e f : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hd : 0 ≤ d) (he : 0 ≤ e) (hf : 0 ≤ f) :
    JPack a b c d e f 1 ↔
    (1 ≤ a ∧ 1 ≤ b ∧ 1 ≤ c) ∨ (1 ≤ b ∧ 1 ≤ d) ∨ (1 ≤ c ∧ 1 ≤ d) ∨
    (1 ≤ a ∧ 1 ≤ c ∧ 1 ≤ e) ∨ (1 ≤ a ∧ 1 ≤ d ∧ 1 ≤ e) ∨
    (1 ≤ c ∧ 1 ≤ f) ∨ (1 ≤ d ∧ 1 ≤ e ∧ 1 ≤ f) := by
  constructor
  · rintro ⟨x,y,z,p,q,r,t,hx,hy,hz,hp,hq,hr,ht,h1,h2,h3,h4,h5,h6,hn⟩
    omega
  · rintro (h|h|h|h|h|h|h)
    · refine ⟨1,0,0,0,0,0,0,?_⟩ <;> omega
    · refine ⟨0,1,0,0,0,0,0,?_⟩ <;> omega
    · refine ⟨0,0,1,0,0,0,0,?_⟩ <;> omega
    · refine ⟨0,0,0,1,0,0,0,?_⟩ <;> omega
    · refine ⟨0,0,0,0,1,0,0,?_⟩ <;> omega
    · refine ⟨0,0,0,0,0,1,0,?_⟩ <;> omega
    · refine ⟨0,0,0,0,0,0,1,?_⟩ <;> omega

theorem L_single (a b c d e f g : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hd : 0 ≤ d) (he : 0 ≤ e) (hf : 0 ≤ f) (hg : 0 ≤ g) :
    LPack a b c d e f g 1 ↔
    (1 ≤ a ∧ 1 ≤ b ∧ 1 ≤ c) ∨ (1 ≤ b ∧ 1 ≤ d) ∨ (1 ≤ c ∧ 1 ≤ d) ∨
    (1 ≤ a ∧ 1 ≤ c ∧ 1 ≤ e) ∨ (1 ≤ a ∧ 1 ≤ d ∧ 1 ≤ e) ∨
    (1 ≤ c ∧ 1 ≤ f) ∨ (1 ≤ d ∧ 1 ≤ e ∧ 1 ≤ f) ∨
    (1 ≤ a ∧ 1 ≤ b ∧ 1 ≤ g) ∨ (1 ≤ e ∧ 1 ≤ f ∧ 1 ≤ g) := by
  constructor
  · rintro ⟨x,y,z,p,q,r,t,X,T,hx,hy,hz,hp,hq,hr,ht,hX,hT,h1,h2,h3,h4,h5,h6,h7,hn⟩
    omega
  · rintro (h|h|h|h|h|h|h|h|h)
    · refine ⟨1,0,0,0,0,0,0,0,0,?_⟩ <;> omega
    · refine ⟨0,1,0,0,0,0,0,0,0,?_⟩ <;> omega
    · refine ⟨0,0,1,0,0,0,0,0,0,?_⟩ <;> omega
    · refine ⟨0,0,0,1,0,0,0,0,0,?_⟩ <;> omega
    · refine ⟨0,0,0,0,1,0,0,0,0,?_⟩ <;> omega
    · refine ⟨0,0,0,0,0,1,0,0,0,?_⟩ <;> omega
    · refine ⟨0,0,0,0,0,0,1,0,0,?_⟩ <;> omega
    · refine ⟨0,0,0,0,0,0,0,1,0,?_⟩ <;> omega
    · refine ⟨0,0,0,0,0,0,0,0,1,?_⟩ <;> omega

theorem J_intersection (a b c d e f : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hd : 0 ≤ d) (he : 0 ≤ e) (hf : 0 ≤ f) :
    JPack a b c d e f 1 ↔ IPack a b c d e f 1 ∧ 1 ≤ c+d := by
  rw [J_single a b c d e f ha hb hc hd he hf, I_single a b c d e f ha hb hc hd he hf]
  omega

theorem L_intersection (a b c d e f g : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hd : 0 ≤ d) (he : 0 ≤ e) (hf : 0 ≤ f) (hg : 0 ≤ g) :
    LPack a b c d e f g 1 ↔ IPack a b c d e f 1 ∧ 1 ≤ c+d+g := by
  rw [L_single a b c d e f g ha hb hc hd he hf hg, I_single a b c d e f ha hb hc hd he hf]
  omega

/-- The seven-variable socle witness works in every ordinary power s >= 3. -/
theorem L_socle (s : Int) (hs : 3 ≤ s) :
    ¬ LPack 1 (s-2) 1 (s-2) 1 1 1 s ∧
    LPack 2 (s-2) 1 (s-2) 1 1 1 s ∧
    LPack 1 (s-1) 1 (s-2) 1 1 1 s ∧
    LPack 1 (s-2) 2 (s-2) 1 1 1 s ∧
    LPack 1 (s-2) 1 (s-1) 1 1 1 s ∧
    LPack 1 (s-2) 1 (s-2) 2 1 1 s ∧
    LPack 1 (s-2) 1 (s-2) 1 2 1 s ∧
    LPack 1 (s-2) 1 (s-2) 1 1 2 s := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_⟩
  · intro h
    have H := L_weight _ _ _ _ _ _ _ _ h
    omega
  · refine ⟨0,s-3,0,0,1,1,0,1,0,?_⟩ <;> omega
  · refine ⟨0,s-2,0,0,0,1,0,1,0,?_⟩ <;> omega
  · refine ⟨0,s-3,1,0,0,1,0,1,0,?_⟩ <;> omega
  · refine ⟨0,s-2,1,0,0,0,0,0,1,?_⟩ <;> omega
  · refine ⟨0,s-2,0,1,0,0,0,0,1,?_⟩ <;> omega
  · refine ⟨0,s-3,0,0,0,1,1,1,0,?_⟩ <;> omega
  · refine ⟨0,s-3,1,0,0,0,0,1,1,?_⟩ <;> omega

end LeafPacking90

#print axioms LeafPacking90.I_exact
#print axioms LeafPacking90.J_exact
#print axioms LeafPacking90.I_no_socle
#print axioms LeafPacking90.J_no_socle
#print axioms LeafPacking90.J_intersection
#print axioms LeafPacking90.L_intersection
#print axioms LeafPacking90.L_socle
