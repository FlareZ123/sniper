import LeafPacking90

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace LeafPacking90

/-- The residual integer flow after taking the ace, ade and cd generators. -/
def AugCrossPack (a b c d e f g n : Int) : Prop :=
  ∃ x y r t X T : Int, 0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ r ∧ 0 ≤ t ∧ 0 ≤ X ∧ 0 ≤ T ∧
    x+X ≤ a ∧ x+y+X ≤ b ∧ x+r ≤ c ∧ y+t ≤ d ∧ t+T ≤ e ∧ r+t+T ≤ f ∧
    X+T ≤ g ∧ n = x+y+r+t+X+T

/-- All five cuts suffice, with a direct integer construction. -/
theorem aug_cross_exact (a b c d e f g n : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (he : 0 ≤ e) (hf : 0 ≤ f) (hg : 0 ≤ g) (hn : 0 ≤ n) :
    AugCrossPack a b c d e f g n ↔
    n ≤ b+f ∧ n ≤ f+d+a ∧ n ≤ b+c+e ∧ n ≤ c+d+g ∧ n ≤ c+d+a+e := by
  constructor
  · rintro ⟨x,y,r,t,X,T,hx,hy,hr,ht,hX,hT,h1,h2,h3,h4,h5,h6,h7,hn'⟩
    omega
  · rintro ⟨h1,h2,h3,h4,h5⟩
    let y := min b d
    let r := min f c
    let x := min a (min (b-y) (c-r))
    let t := min e (min (f-r) (d-y))
    let X := min (a-x) (min (b-y-x) g)
    let T := min (e-t) (min (f-r-t) (g-X))
    have hy : 0 ≤ y := by dsimp [y]; omega
    have hr : 0 ≤ r := by dsimp [r]; omega
    have hx : 0 ≤ x := by dsimp [x,y,r]; omega
    have ht : 0 ≤ t := by dsimp [t,y,r]; omega
    have hX : 0 ≤ X := by dsimp [X,x,y,r]; omega
    have hT : 0 ≤ T := by dsimp [T,X,x,t,y,r]; omega
    have hs : n ≤ x+y+r+t+X+T := by
      by_cases hbd : b ≤ d <;> by_cases hfc : f ≤ c
      · have hy' : y = b := by dsimp [y]; omega
        have hr' : r = f := by dsimp [r]; omega
        omega
      · have hy' : y = b := by dsimp [y]; omega
        have hr' : r = c := by dsimp [r]; omega
        have hx' : x = 0 := by dsimp [x]; omega
        have hX' : X = 0 := by dsimp [X]; omega
        dsimp [T,t]
        rw [hy',hr',hX',hx']
        omega
      · have hy' : y = d := by dsimp [y]; omega
        have hr' : r = f := by dsimp [r]; omega
        have ht' : t = 0 := by dsimp [t]; omega
        have hT' : T = 0 := by dsimp [T]; omega
        dsimp [X,x]
        rw [hy',hr',hT',ht']
        omega
      · have hy' : y = d := by dsimp [y]; omega
        have hr' : r = c := by dsimp [r]; omega
        have hx' : x = 0 := by dsimp [x]; omega
        have ht' : t = 0 := by dsimp [t]; omega
        dsimp [T,X]
        rw [hy',hr',hx',ht']
        omega
    let x' := min x n
    let y' := min y (n-x')
    let r' := min r (n-x'-y')
    let t' := min t (n-x'-y'-r')
    let X' := min X (n-x'-y'-r'-t')
    let T' := n-x'-y'-r'-t'-X'
    have hcap : 0 ≤ x' ∧ x' ≤ x ∧ 0 ≤ y' ∧ y' ≤ y ∧ 0 ≤ r' ∧ r' ≤ r ∧
      0 ≤ t' ∧ t' ≤ t ∧ 0 ≤ X' ∧ X' ≤ X ∧ 0 ≤ T' ∧ T' ≤ T ∧
      n = x'+y'+r'+t'+X'+T' := by dsimp [x',y',r',t',X',T']; omega
    have H1 : x+X ≤ a := by dsimp [X,x,y,r]; omega
    have H2 : x+y+X ≤ b := by dsimp [X,x,y,r]; omega
    have H3 : x+r ≤ c := by dsimp [x,y,r]; omega
    have H4 : y+t ≤ d := by dsimp [t,y,r]; omega
    have H5 : t+T ≤ e := by dsimp [T,X,x,t,y,r]; omega
    have H6 : r+t+T ≤ f := by dsimp [T,X,x,t,y,r]; omega
    have H7 : X+T ≤ g := by dsimp [T,X,x,t,y,r]; omega
    refine ⟨x',y',r',t',X',T',?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> omega

/-- All 12 facet-type inequalities of the enlarged ideal, including its one positive row. -/
def Lineq (a b c d e f g s : Int) : Prop :=
    s ≤ c+d+g ∧ s ≤ b+d+e+f ∧ s ≤ b+c+e ∧ s ≤ b+c+d+f ∧
    2*s ≤ b+c+d+e+f+g ∧ 2*s ≤ 2*b+c+d+e+f ∧ s ≤ a+d+f ∧
    s ≤ a+c+d+e ∧ s ≤ a+b+c+f ∧ 2*s ≤ a+b+c+d+f+g ∧
    2*s ≤ a+b+c+d+2*f ∧ 4*s ≤ a+2*b+2*c+2*d+e+2*f+g

theorem L_exact (a b c d e f g s : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (he : 0 ≤ e) (hf : 0 ≤ f) (hg : 0 ≤ g) (hs : 0 ≤ s) :
    LPack a b c d e f g s ↔ Lineq a b c d e f g s := by
  constructor
  · rintro ⟨x,y,z,p,q,r,t,X,T,hx,hy,hz,hp,hq,hr,ht,hX,hT,h1,h2,h3,h4,h5,h6,h7,hn⟩
    unfold Lineq
    omega
  · intro h
    unfold Lineq at h
    let k := max 0 (s-b-f)
    let lp := max 0 (k-d)
    let lq := max 0 (k-c)
    let up := b+c+e-s
    let uq := a+d+f-s
    let H := max (lp+lq) (k-c-d-g+s)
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
    have hH6 : k-c-d-g+s ≤ H := by dsimp [H]; omega
    have hH7 : H+k ≤ a+c+d+e-s := by dsimp [H,lp,lq,k]; omega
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
    have hzs : z ≤ c+d+g-s := by dsimp [z]; omega
    have hk1 : k ≤ s := by dsimp [k]; omega
    have hk2 : s-k ≤ b+f := by dsimp [k]; omega
    have hpa : 0 ≤ a-p-q := by omega
    have hpc : 0 ≤ c-p-z := by omega
    have hqd : 0 ≤ d-q-z := by omega
    have hpe : 0 ≤ e-p-q := by omega
    have hps : 0 ≤ s-p-q-z := by omega
    have cov : s-p-q-z ≤ b+f ∧ s-p-q-z ≤ f+(d-q-z)+(a-p-q) ∧
        s-p-q-z ≤ b+(c-p-z)+(e-p-q) ∧ s-p-q-z ≤ (c-p-z)+(d-q-z)+g ∧
        s-p-q-z ≤ (c-p-z)+(d-q-z)+(a-p-q)+(e-p-q) := by
      dsimp [up,uq] at hp2 hq2
      omega
    obtain ⟨x,y,r,t,X,T,hx,hy,hr,ht,hX,hT,h1,h2,h3,h4,h5,h6,h7,htot⟩ :=
      (aug_cross_exact (a-p-q) b (c-p-z) (d-q-z) (e-p-q) f g (s-p-q-z)
        hpa hb hpc hqd hpe hf hg hps).2 cov
    exact ⟨x,y,z,p,q,r,t,X,T,hx,hy,hz,hp,hq,hr,ht,hX,hT,by omega,h2,by omega,by omega,by omega,h6,h7,by omega⟩

/-- The seven weight-four generators, with equality in all capacities. -/
def TightPack (a b c d e f g s : Int) : Prop :=
  ∃ y z p q r X T : Int, 0 ≤ y ∧ 0 ≤ z ∧ 0 ≤ p ∧ 0 ≤ q ∧ 0 ≤ r ∧ 0 ≤ X ∧ 0 ≤ T ∧
    a = p+q+X ∧ b = y+X ∧ c = z+p+r ∧ d = y+z+q ∧
    e = p+q+T ∧ f = r+T ∧ g = X+T ∧ s = y+z+p+q+r+X+T

theorem L_tight (a b c d e f g s : Int) (h : LPack a b c d e f g s)
    (hw : a+2*b+2*c+2*d+e+2*f+g = 4*s) : TightPack a b c d e f g s := by
  obtain ⟨x,y,z,p,q,r,t,X,T,hx,hy,hz,hp,hq,hr,ht,hX,hT,h1,h2,h3,h4,h5,h6,h7,hn⟩ := h
  refine ⟨y,z,p,q,r,X,T,hy,hz,hp,hq,hr,hX,hT,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> omega

def LSocle (a b c d e f g s : Int) : Prop :=
  ¬ LPack a b c d e f g s ∧
  LPack (a+1) b c d e f g s ∧
  LPack a (b+1) c d e f g s ∧
  LPack a b (c+1) d e f g s ∧
  LPack a b c (d+1) e f g s ∧
  LPack a b c d (e+1) f g s ∧
  LPack a b c d e (f+1) g s ∧
  LPack a b c d e f (g+1) s

theorem socle_weight (a b c d e f g s : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (he : 0 ≤ e) (hf : 0 ≤ f) (hg : 0 ≤ g) (hs : 0 ≤ s)
    (h : LSocle a b c d e f g s) : a+2*b+2*c+2*d+e+2*f+g = 4*s-1 := by
  obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
  have H0 := mt (L_exact a b c d e f g s ha hb hc hd he hf hg hs).2 h0
  have H1 := (L_exact (a+1) b c d e f g s (by omega) hb hc hd he hf hg hs).1 h1
  have H2 := (L_exact a (b+1) c d e f g s ha (by omega) hc hd he hf hg hs).1 h2
  have H3 := (L_exact a b (c+1) d e f g s ha hb (by omega) hd he hf hg hs).1 h3
  have H4 := (L_exact a b c (d+1) e f g s ha hb hc (by omega) he hf hg hs).1 h4
  have H5 := (L_exact a b c d (e+1) f g s ha hb hc hd (by omega) hf hg hs).1 h5
  have H6 := (L_exact a b c d e (f+1) g s ha hb hc hd he (by omega) hg hs).1 h6
  have H7 := (L_exact a b c d e f (g+1) s ha hb hc hd he hf (by omega) hs).1 h7
  unfold Lineq at *
  omega

/-- Exact maximal socle parameterization, for every power, not a census. -/
theorem socle_classification (a b c d e f g s : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (he : 0 ≤ e) (hf : 0 ≤ f) (hg : 0 ≤ g) (hs : 0 ≤ s) :
    LSocle a b c d e f g s ↔ TightPack (a-1) (b-1) (c-1) (d-1) (e-1) (f-1) (g-1) (s-3) := by
  constructor
  · intro h
    have H := socle_weight a b c d e f g s ha hb hc hd he hf hg hs h
    obtain ⟨h0,h1,h2,h3,h4,h5,h6,h7⟩ := h
    obtain ⟨ya,za,pa,qa,ra,Xa,Ta,hya,hza,hpa,hqa,hra,hXa,hTa,ha1,ha2,ha3,ha4,ha5,ha6,ha7,hat⟩ :=
      L_tight (a+1) b c d e f g s h1 (by omega)
    obtain ⟨ye,ze,pe,qe,re,Xe,Te,hye,hze,hpe,hqe,hre,hXe,hTe,he1,he2,he3,he4,he5,he6,he7,het⟩ :=
      L_tight a b c d (e+1) f g s h5 (by omega)
    have hq' : qa = qe+1 := by omega
    have hr' : ra = re+1 := by omega
    have hX' : Xa = Xe+1 := by omega
    refine ⟨ya,za,pa,qa-1,ra-1,Xa-1,Ta,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> omega
  · rintro ⟨y,z,p,q,r,X,T,hy,hz,hp,hq,hr,hX,hT,h1,h2,h3,h4,h5,h6,h7,hn⟩
    refine ⟨?_,?_,?_,?_,?_,?_,?_,?_⟩
    · intro h
      have H := L_weight _ _ _ _ _ _ _ _ h
      omega
    · refine ⟨0,y,z,p,q+1,r+1,0,X+1,T,?_⟩ <;> omega
    · refine ⟨0,y+1,z,p,q,r+1,0,X+1,T,?_⟩ <;> omega
    · refine ⟨0,y,z+1,p,q,r+1,0,X+1,T,?_⟩ <;> omega
    · refine ⟨0,y+1,z+1,p,q,r,0,X,T+1,?_⟩ <;> omega
    · refine ⟨0,y+1,z,p+1,q,r,0,X,T+1,?_⟩ <;> omega
    · refine ⟨0,y,z,p,q,r+1,1,X+1,T,?_⟩ <;> omega
    · refine ⟨0,y,z+1,p,q,r,0,X+1,T+1,?_⟩ <;> omega

/-- The seven tight-generator exponent vectors are linearly independent. -/
theorem tight_unique (y z p q r X T Y Z P Q R U V : Int)
    (h1 : p+q+X = P+Q+U) (h2 : y+X = Y+U) (h3 : z+p+r = Z+P+R)
    (h4 : y+z+q = Y+Z+Q) (h5 : p+q+T = P+Q+V) (h6 : r+T = R+V) (h7 : X+T = U+V) :
    y=Y ∧ z=Z ∧ p=P ∧ q=Q ∧ r=R ∧ X=U ∧ T=V := by omega

/-- Old-variable maximal socle in any slice. -/
def SliceSocle (a b c d e f g s : Int) : Prop :=
  ¬ LPack a b c d e f g s ∧
  LPack (a+1) b c d e f g s ∧
  LPack a (b+1) c d e f g s ∧
  LPack a b (c+1) d e f g s ∧
  LPack a b c (d+1) e f g s ∧
  LPack a b c d (e+1) f g s ∧
  LPack a b c d e (f+1) g s

/-- Every mixed slice socle enters the very next slice. -/
theorem slice_socle_next (a b c d e f g s : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (he : 0 ≤ e) (hf : 0 ≤ f) (hg : 0 ≤ g) (hs : 0 ≤ s)
    (h : SliceSocle a b c d e f g s) : LSocle a b c d e f g s := by
  obtain ⟨h0,h1,h2,h3,h4,h5,h6⟩ := h
  refine ⟨h0,h1,h2,h3,h4,h5,h6,?_⟩
  have H0 := mt (L_exact a b c d e f g s ha hb hc hd he hf hg hs).2 h0
  have H1 := (L_exact (a+1) b c d e f g s (by omega) hb hc hd he hf hg hs).1 h1
  have H2 := (L_exact a (b+1) c d e f g s ha (by omega) hc hd he hf hg hs).1 h2
  have H3 := (L_exact a b (c+1) d e f g s ha hb (by omega) hd he hf hg hs).1 h3
  have H4 := (L_exact a b c (d+1) e f g s ha hb hc (by omega) he hf hg hs).1 h4
  have H5 := (L_exact a b c d (e+1) f g s ha hb hc hd (by omega) hf hg hs).1 h5
  have H6 := (L_exact a b c d e (f+1) g s ha hb hc hd he (by omega) hg hs).1 h6
  apply (L_exact a b c d e f (g+1) s ha hb hc hd he hf (by omega) hs).2
  unfold Lineq at *
  omega


end LeafPacking90

#print axioms LeafPacking90.aug_cross_exact
#print axioms LeafPacking90.L_exact
#print axioms LeafPacking90.L_tight
#print axioms LeafPacking90.socle_weight
#print axioms LeafPacking90.socle_classification
#print axioms LeafPacking90.tight_unique
#print axioms LeafPacking90.slice_socle_next
