import Bridge56

namespace GapBridge56
open Bridge56

def scaledVal (a B E g : Int) (f : F) : Int := val a (g*B) (g*E) f

theorem length_gap_divisibility (a B E g : Int) (f z : F)
    (hc : Int.gcd a g=1) (hv : scaledVal a B E g f=scaledVal a B E g z) :
    g ∣ len f-len z := by
  have hv' : a*(len f-len z)=g*(B*(z.y-f.y)+E*(z.z-f.z)) := by
    simp [scaledVal,val] at hv
    grind
  have H : g ∣ a*(len f-len z) := ⟨_,hv'⟩
  have hg : Int.gcd g a=1 := by rwa [Int.gcd_comm]
  have H' := (Int.dvd_gcd_mul_iff_dvd_mul (k:=g) (n:=a) (m:=len f-len z)).2 H
  simpa [hg] using H'

/-- Canonical residue, for every signed normalized length gap r. -/
theorem gap_residue (a B E r : Int) (hB : 0≤B) (hE : 0<E) (hc : Int.gcd B E=1) :
    ∃ y w : Int, 0≤y ∧ y<E ∧ B*y+E*w=B*E-r*a := by
  obtain ⟨u,v,huv⟩ := bezout B.toNat E.toNat
  have hbez : u*B+v*E=1 := by
    have hb : (B.toNat:Int)=B := Int.toNat_of_nonneg hB
    have he : (E.toNat:Int)=E := Int.toNat_of_nonneg (by omega)
    have hg : Nat.gcd B.toNat E.toNat = 1 := by
      rw [← Int.gcd_natCast_natCast,hb,he,hc]
    rw [hb,he,hg] at huv
    exact huv
  let y := (-r*a*u)%E
  let j := (-r*a*u)/E
  have hy : y+E*j= -r*a*u := Int.emod_add_mul_ediv _ _
  let w := B-r*a*v+B*j
  refine ⟨y,w,Int.emod_nonneg _ (by omega),Int.emod_lt_of_pos _ hE,?_⟩
  dsimp [w]
  calc
    B*y+E*(B-r*a*v+B*j) = B*E+B*(y+E*j)-r*a*(v*E) := by grind
    _ = B*E-r*a*(u*B+v*E) := by rw [hy]; grind
    _ = _ := by rw [hbez]; simp

theorem residue_unique (a B E r y w y' w' : Int) (hE : 0<E) (hc : Int.gcd B E=1)
    (hy : 0≤y) (hyE : y<E) (hy' : 0≤y') (hyE' : y'<E)
    (hv : B*y+E*w=B*E-r*a) (hv' : B*y'+E*w'=B*E-r*a) : y=y' ∧ w=w' := by
  have hdvd : E ∣ B*(y-y') := ⟨w'-w,by grind⟩
  have hcc : Int.gcd E B=1 := by rwa [Int.gcd_comm]
  obtain ⟨t,ht⟩ : E ∣ y-y' := by
    have H := (Int.dvd_gcd_mul_iff_dvd_mul (k:=E) (n:=B) (m:=y-y')).2 hdvd
    simpa [hcc] using H
  have ht0 : t=0 := by
    by_cases h : t=0
    · exact h
    · by_cases hp : 0<t
      · have hh : E≤E*t := by simpa using Int.mul_le_mul_of_nonneg_left (show 1≤t by omega) (show 0≤E by omega)
        omega
      · have hh : E*t≤ -E := by simpa using Int.mul_le_mul_of_nonneg_left (show t≤ -1 by omega) (show 0≤E by omega)
        omega
  rw [ht0,Int.mul_zero] at ht
  have heq : y=y' := by omega
  refine ⟨heq,pos_mul_cancel E w w' hE ?_⟩
  rw [heq] at hv
  omega

theorem scaled_equal_kernel (a B E g : Int) (f z : F) (hg : 0<g) (hE : 0<E)
    (hc : Int.gcd B E=1) (hl : len f=len z) (hv : scaledVal a B E g f=scaledVal a B E g z) :
    ∃ j : Int, f.x-z.x=j*(E-B) ∧ f.y-z.y= -j*E ∧ f.z-z.z=j*B := by
  have H : g*(B*f.y+E*f.z)=g*(B*z.y+E*z.z) := by
    simp [scaledVal,val] at hv
    rw [hl] at hv
    grind
  have h := pos_mul_cancel g _ _ hg H
  apply equal_length_kernel 0 B E f z hE hc hl
  simp [val,h]

theorem gap_family_value (a d B E g r t x y w j : Int) (c : F)
    (hd : d=E-B) (hl : x+y+w=E+r*g) (hv : B*y+E*w=B*E-r*a) :
    len (bridgeF c t d B E x y w j)=len (leftF c t d B)+r*g ∧
    scaledVal a B E g (bridgeF c t d B E x y w j)=scaledVal a B E g (leftF c t d B) := by
  have hL : len (bridgeF c t d B E x y w j)=len (leftF c t d B)+r*g := by
    simp [len,bridgeF,leftF]
    grind
  refine ⟨hL,?_⟩
  unfold scaledVal val
  rw [hL]
  simp only [bridgeF,leftF]
  have hgv := congrArg (fun z : Int => g*z) hv
  grind

theorem gap_family_all (a d B E g r t x y w : Int) (c f : F)
    (hd : d=E-B) (hg : 0<g) (hE : 0<E) (hcop : Int.gcd B E=1)
    (hL : x+y+w=E+r*g) (hV : B*y+E*w=B*E-r*a)
    (hfL : len f=len (leftF c t d B)+r*g)
    (hfV : scaledVal a B E g f=scaledVal a B E g (leftF c t d B)) :
    ∃ j : Int, f=bridgeF c t d B E x y w j := by
  have hbase := gap_family_value a d B E g r t x y w 0 c hd hL hV
  obtain ⟨j,hj1,hj2,hj3⟩ := scaled_equal_kernel a B E g f (bridgeF c t d B E x y w 0) hg hE hcop (by omega) (by omega)
  refine ⟨j,?_⟩
  cases f
  simp [bridgeF] at *
  grind

theorem positive_gap_bounds (a B E r G x y w : Int) (ha : 1≤a) (hr : 1≤r) (hB : 1≤B) (hE : B<E)
    (hy : 0≤y) (hyE : y<E) (hL : x+y+w=E+G) (hV : B*y+E*w=B*E-r*a) :
    w<B ∧ G+1≤x := by
  have hprod : 1≤r*a := by
    have H : a≤r*a := by simpa using Int.mul_le_mul_of_nonneg_right hr (show 0≤a by omega)
    omega
  have hBy := Int.mul_nonneg (show 0≤B by omega) hy
  have hwB : w<B := by
    by_cases h : w<B
    · exact h
    · have H := Int.mul_le_mul_of_nonneg_left (show B≤w by omega) (show 0≤E by omega)
      have he : E*B=B*E := by grind
      omega
  refine ⟨hwB,?_⟩
  by_cases hw : 0≤w
  · by_cases h : y+w<E
    · omega
    · have H := Int.mul_le_mul_of_nonneg_left (show E≤y+w by omega) (show 0≤B by omega)
      rw [Int.mul_add] at H
      have H' := Int.mul_le_mul_of_nonneg_right (show B≤E by omega) hw
      omega
  · omega

/-- In the interior integer parameter range, the two distance inequalities and
    nonnegativity are exactly three linear bounds and one third-coordinate bound. -/
theorem positive_gap_interval (c : F) (t d B E G x y w j eps : Int)
    (hc : nn c) (_ht : 1≤t) (hd : 1≤d) (hB : 1≤B) (hE : E=B+d)
    (hG : 1≤G) (hx : G+1≤x) (hy : 0≤y) (hyE : y<E) (hwB : w<B) (hL : x+y+w=E+G)
    (hj : 0≤j) (hjt : j<t) (heps : 0≤eps ∧ eps≤1) :
    (nn (bridgeF c t d B E x y w j) ∧
      posDiff (bridgeF c t d B E x y w j) (leftF c t d B)≤t*E-eps ∧
      posDiff (bridgeF c t d B E x y w j) (rightF c t E)≤t*E-eps) ↔
    (0≤c.z+w+j*B ∧ G-w-t*d+eps≤j*B ∧ (j+1)*E+G-y≤t*E-eps ∧ x+j*d≤t*E-eps) := by
  have hE0 : 0≤E := by omega
  have hjd := Int.mul_nonneg hj (show 0≤d by omega)
  have hjB := Int.mul_nonneg hj (show 0≤B by omega)
  have hjE := Int.mul_nonneg hj hE0
  have hiE := Int.mul_nonneg (show 0≤t-1-j by omega) hE0
  have hgapB : B≤(t-j)*B := by simpa using Int.mul_le_mul_of_nonneg_right (show 1≤t-j by omega) (show 0≤B by omega)
  have hgapE : E≤(j+1)*E := by simpa using Int.mul_le_mul_of_nonneg_right (show 1≤j+1 by omega) hE0
  have h1 : (t-j)*B=t*B-j*B := by grind
  have h2 : (t-j)*d=t*d-j*d := by grind
  have h3 : (j+1)*E=j*E+E := by grind
  have h4 : (t-1-j)*E=t*E-E-j*E := by grind
  have h5 : j*E=j*d+j*B := by grind
  simp only [nn,bridgeF,posDiff,leftF,rightF,pos] at *
  omega

theorem positive_gap_left_exception (c : F) (t d B E G x y w j eps : Int)
    (hc : nn c) (ht : 1≤t) (hd : 1≤d) (hB : 1≤B) (hE : E=B+d)
    (hG : 1≤G) (hx : G+1≤x) (hy : 0≤y) (hyE : y<E) (hwB : w<B) (hL : x+y+w=E+G)
    (hj : j<0) (heps : 0≤eps ∧ eps≤1) :
    (nn (bridgeF c t d B E x y w j) ∧
      posDiff (bridgeF c t d B E x y w j) (leftF c t d B)≤t*E-eps ∧
      posDiff (bridgeF c t d B E x y w j) (rightF c t E)≤t*E-eps) ↔
    (j= -1 ∧ eps=0 ∧ y=0 ∧ B-w≤c.z ∧ x≤(t+1)*d) := by
  have hE0 : 0≤E := by omega
  by_cases hj1 : j= -1
  · subst j
    have H1 : (t-1-(-1))*E=t*E := by congr 1 <;> omega
    have H2 : (-1:Int)*d= -d := by grind
    have H3 : (-1:Int)*B= -B := by grind
    have H4 : (t+1)*d=t*d+d := by grind
    have H5 : (t+1)*B=t*B+B := by grind
    have htB := Int.mul_nonneg (show 0≤t by omega) (show 0≤B by omega)
    have htE := Int.mul_nonneg (show 0≤t by omega) hE0
    have htD := Int.mul_nonneg (show 0≤t by omega) (show 0≤d by omega)
    have H6 : t*E=t*B+t*d := by grind
    simp only [nn,bridgeF,posDiff,leftF,rightF,pos] at *
    rw [H1,H2,H3]
    constructor
    · intro h
      rcases h with ⟨hn,ha,hb⟩
      have hy0 : y=0 := by omega
      have heps0 : eps=0 := by omega
      exact ⟨True.intro,heps0,hy0,by omega,by omega⟩
    · intro h
      rcases h with ⟨_,heps0,hy0,hz,hxd⟩
      have hxb : d<x := by omega
      have hgap : x-d≤t*d := by omega
      have hgap2 : x-d≤t*E := by omega
      omega
  · have H : (t+1)*E≤(t-1-j)*E := Int.mul_le_mul_of_nonneg_right (by omega) hE0
    have H' : (t+1)*E=t*E+E := by grind
    simp only [nn,bridgeF,posDiff,leftF,rightF,pos] at *
    omega

theorem positive_gap_right_exclusion (c : F) (t d B E G x y w j eps : Int)
    (hd : 1≤d) (hB : 1≤B) (hE : E=B+d) (hG : 1≤G) (hyE : y<E)
    (hL : x+y+w=E+G) (hj : t≤j) (heps : 0≤eps) :
    t*E-eps<posDiff (bridgeF c t d B E x y w j) (rightF c t E) := by
  have H1 := Int.mul_le_mul_of_nonneg_right hj (show 0≤d by omega)
  have H2 := Int.mul_le_mul_of_nonneg_right hj (show 0≤B by omega)
  have H3 : t*E=t*d+t*B := by grind
  simp only [posDiff,bridgeF,rightF,pos]
  omega

/-- Distance and nonnegativity in the full integer bridge family. -/
theorem positive_gap_index (c : F) (t d B E G x y w j eps : Int)
    (hc : nn c) (ht : 1≤t) (hd : 1≤d) (hB : 1≤B) (hE : E=B+d)
    (hG : 1≤G) (hx : G+1≤x) (hy : 0≤y) (hyE : y<E) (hwB : w<B) (hL : x+y+w=E+G)
    (heps : 0≤eps ∧ eps≤1) :
    (nn (bridgeF c t d B E x y w j) ∧
      rawDist (bridgeF c t d B E x y w j) (leftF c t d B)≤t*E-eps ∧
      rawDist (bridgeF c t d B E x y w j) (rightF c t E)≤t*E-eps) ↔
    ((0≤j ∧ j<t ∧ 0≤c.z+w+j*B ∧ G-w-t*d+eps≤j*B ∧ (j+1)*E+G-y≤t*E-eps ∧ x+j*d≤t*E-eps) ∨
    (j= -1 ∧ eps=0 ∧ y=0 ∧ B-w≤c.z ∧ x≤(t+1)*d)) := by
  have hL1 : len (bridgeF c t d B E x y w j)=len (leftF c t d B)+G := by simp [len,bridgeF,leftF]; grind
  have hL2 : len (leftF c t d B)=len (rightF c t E) := by simp [len,leftF,rightF]; grind
  rw [dist_as_pos _ _ (by omega : len (leftF c t d B)≤len (bridgeF c t d B E x y w j)),
      dist_as_pos _ _ (by omega : len (rightF c t E)≤len (bridgeF c t d B E x y w j))]
  by_cases hj : j<0
  · rw [positive_gap_left_exception c t d B E G x y w j eps hc ht hd hB hE hG hx hy hyE hwB hL hj heps]
    omega
  · by_cases hjt : j<t
    · rw [positive_gap_interval c t d B E G x y w j eps hc ht hd hB hE hG hx hy hyE hwB hL (by omega) hjt heps]
      omega
    · have hbad := positive_gap_right_exclusion c t d B E G x y w j eps hd hB hE hG hyE hL (by omega) heps.1
      omega

def zeroF : F := ⟨0,0,0⟩

theorem primitive_positive_criterion (a d B E g r x y w eps : Int)
    (ha : 1≤a) (hd : 1≤d) (hB : 1≤B) (hE : E=B+d) (hg : 1≤g) (hr : 1≤r)
    (hcop : Int.gcd B E=1) (hy : 0≤y) (hyE : y<E)
    (hL : x+y+w=E+r*g) (hV : B*y+E*w=B*E-r*a) (heps : 0≤eps ∧ eps≤1) :
    (∃ f : F, nn f ∧ len f=E+r*g ∧ scaledVal a B E g f=scaledVal a B E g (leftF zeroF 1 d B) ∧
      rawDist f (leftF zeroF 1 d B)≤E-eps ∧ rawDist f (rightF zeroF 1 E)≤E-eps) ↔
    (0≤w ∧ r*g+eps≤y ∧ r*g+eps≤d+w) := by
  have hG : 1≤r*g := by
    have H : g≤r*g := by simpa using Int.mul_le_mul_of_nonneg_right hr (show 0≤g by omega)
    omega
  have hbounds := positive_gap_bounds a B E r (r*g) x y w ha hr hB (by omega) hy hyE hL hV
  have hbaseLen : len (leftF zeroF 1 d B)=E := by simp [len,leftF,zeroF]; omega
  have h0 : nn zeroF := by simp [nn,zeroF]
  constructor
  · intro ⟨f,hn,hfl,hfv,hd1,hd2⟩
    obtain ⟨j,hjf⟩ := gap_family_all a d B E g r 1 x y w zeroF f (by omega) (by omega) (by omega) hcop hL hV (by omega) hfv
    rw [hjf] at hn hd1 hd2
    have hidx := (positive_gap_index zeroF 1 d B E (r*g) x y w j eps h0 (by omega) hd hB hE hG hbounds.2 hy hyE hbounds.1 hL heps).mp (by simpa using And.intro hn (And.intro hd1 hd2))
    simp [zeroF] at hidx
    rcases hidx with h | h
    · have hj : j=0 := by omega
      subst j
      simp at h
      omega
    · omega
  · intro h
    let f := bridgeF zeroF 1 d B E x y w 0
    have hv := gap_family_value a d B E g r 1 x y w 0 zeroF (by omega) hL hV
    have hi := (positive_gap_index zeroF 1 d B E (r*g) x y w 0 eps h0 (by omega) hd hB hE hG hbounds.2 hy hyE hbounds.1 hL heps).mpr (Or.inl (by simp [zeroF]; omega))
    refine ⟨f,hi.1,?_,hv.2,?_,?_⟩
    · dsimp [f]
      omega
    · simpa [f] using hi.2.1
    · simpa [f] using hi.2.2

/-- In a shorter primitive fiber the residue representative is forced, since
    its middle coordinate is in [0,E) and its total length is less than E. -/
theorem primitive_negative_criterion (a d B E g r x y w eps : Int)
    (hd : 1≤d) (hB : 1≤B) (hE : E=B+d) (hg : 1≤g) (hr : r≤ -1)
    (hcop : Int.gcd B E=1) (hy : 0≤y) (hyE : y<E)
    (hL : x+y+w=E+r*g) (hV : B*y+E*w=B*E-r*a) (heps : 0≤eps ∧ eps≤1) :
    (∃ f : F, nn f ∧ len f=E+r*g ∧ scaledVal a B E g f=scaledVal a B E g (leftF zeroF 1 d B) ∧
      rawDist f (leftF zeroF 1 d B)≤E-eps ∧ rawDist f (rightF zeroF 1 E)≤E-eps) ↔
    (0≤x ∧ 0≤w ∧ (eps=0 ∨ (0<y ∧ (0<x ∨ 0<w)))) := by
  have hG : r*g≤ -1 := by
    have H : r*g≤(-1:Int)*g := Int.mul_le_mul_of_nonneg_right hr (by omega)
    simp at H
    omega
  have hbaseLen : len (leftF zeroF 1 d B)=E := by simp [len,leftF,zeroF]; omega
  have hrightLen : len (rightF zeroF 1 E)=E := by simp [len,rightF,zeroF]
  have hdist : ∀ f : F, nn f → len f=E+r*g →
      rawDist f (leftF zeroF 1 d B)=E-(min f.x d+min f.z B) ∧
      rawDist f (rightF zeroF 1 E)=E-f.y := by
    intro f hnn hlen
    simp only [rawDist,zeroF,leftF,rightF,Int.one_mul]
    unfold nn len at *
    simp at *
    omega
  constructor
  · intro ⟨f,hn,hfl,hfv,hd1,hd2⟩
    obtain ⟨j,hjf⟩ := gap_family_all a d B E g r 1 x y w zeroF f (by omega) (by omega) (by omega) hcop hL hV (by omega) hfv
    have hdists := hdist f hn hfl
    have hj : j=0 := by
      have hyb : 0≤f.y ∧ f.y<E := by unfold nn len at *; omega
      rw [hjf] at hyb
      simp [bridgeF,zeroF] at hyb
      by_cases hj : j=0
      · exact hj
      · by_cases hp : 0<j
        · have H : E≤j*E := by simpa using Int.mul_le_mul_of_nonneg_right (show 1≤j by omega) (show 0≤E by omega)
          have H' : -j*E= -(j*E) := by grind
          omega
        · have H : j*E≤ -E := by simpa using Int.mul_le_mul_of_nonneg_right (show j≤ -1 by omega) (show 0≤E by omega)
          have H' : -j*E= -(j*E) := by grind
          omega
    subst j
    have hxF : f.x=x := by rw [hjf]; simp [bridgeF,zeroF]
    have hyF : f.y=y := by rw [hjf]; simp [bridgeF,zeroF]
    have hzF : f.z=w := by rw [hjf]; simp [bridgeF,zeroF]
    unfold nn at hn
    rw [hxF,hyF,hzF] at hn hdists
    omega
  · intro h
    let f := bridgeF zeroF 1 d B E x y w 0
    have hv := gap_family_value a d B E g r 1 x y w 0 zeroF (by omega) hL hV
    have hn : nn f := by simp [f,nn,bridgeF,zeroF]; omega
    have hl : len f=E+r*g := by dsimp [f]; omega
    have hs := hdist f hn hl
    have hxF : f.x=x := by simp [f,bridgeF,zeroF]
    have hyF : f.y=y := by simp [f,bridgeF,zeroF]
    have hzF : f.z=w := by simp [f,bridgeF,zeroF]
    rw [hxF,hyF,hzF] at hs
    exact ⟨f,hn,hl,hv.2,by omega,by omega⟩

def addF (u v : F) : F := ⟨u.x+v.x,u.y+v.y,u.z+v.z⟩

theorem dist_translation (u v c : F) : rawDist (addF u c) (addF v c)=rawDist u v := by
  simp only [rawDist,addF,len]
  omega

theorem dist_symmetric (u v : F) : rawDist u v=rawDist v u := by
  unfold rawDist
  omega

theorem dist_maxpos (u v : F) : rawDist u v=max (posDiff u v) (posDiff v u) := by
  unfold rawDist posDiff pos len
  omega

theorem pos_triangle (u v w : F) : posDiff u w≤posDiff u v+posDiff v w := by
  unfold posDiff pos
  omega

theorem dist_triangle (u v w : F) : rawDist u w≤rawDist u v+rawDist v w := by
  rw [dist_maxpos u w,dist_maxpos u v,dist_maxpos v w]
  have h1 := pos_triangle u v w
  have h2 := pos_triangle w v u
  omega

/-- The uniform bridge property reduces to its single primitive pair. -/
theorem lift_primitive_bridge (a d B E g G t eps : Int) (c f0 : F)
    (hc : nn c) (ht : 1≤t) (hd : 1≤d) (hB : 1≤B) (hE : E=B+d) (heps : 0≤eps ∧ eps≤1)
    (hf0 : nn f0) (hL : len f0=E+G)
    (hV : scaledVal a B E g f0=scaledVal a B E g (leftF zeroF 1 d B))
    (hd1 : rawDist f0 (leftF zeroF 1 d B)≤E-eps) (hd2 : rawDist f0 (rightF zeroF 1 E)≤E-eps) :
    ∃ f : F, nn f ∧ len f=len (leftF c t d B)+G ∧
      scaledVal a B E g f=scaledVal a B E g (leftF c t d B) ∧
      rawDist f (leftF c t d B)≤t*E-eps ∧ rawDist f (rightF c t E)≤t*E-eps := by
  let shift := rightF c (t-1) E
  let f := addF f0 shift
  have hte : 0≤(t-1)*E := Int.mul_nonneg (by omega) (by omega)
  have hnn : nn f := by simp [f,shift,addF,rightF,nn] at *; omega
  have hfl : len f=len (leftF c t d B)+G := by simp [f,shift,addF,leftF,rightF,len] at *; grind
  have hv : scaledVal a B E g f=scaledVal a B E g (leftF c t d B) := by
    simp [scaledVal,val,f,shift,addF,leftF,rightF,zeroF,len] at *
    grind
  have hr : addF (rightF zeroF 1 E) shift=rightF c t E := by
    simp [addF,rightF,zeroF,shift] <;> grind
  let middle := addF (leftF zeroF 1 d B) shift
  have hmid : middle=rightF (leftF c 1 d B) (t-1) E := by
    simp [middle,shift,addF,leftF,rightF,zeroF] <;> grind
  have hl : leftF c t d B=leftF (leftF c 1 d B) (t-1) d B := by
    simp [leftF] <;> grind
  have hdist := exact_pair_dist (leftF c 1 d B) (t-1) d B E (by omega) (by omega) (by omega) hE
  have hsym := dist_symmetric middle (leftF c t d B)
  have hml : rawDist middle (leftF c t d B)=(t-1)*E := by
    rw [hsym,hl,hmid]
    exact hdist
  have hfm : rawDist f middle=rawDist f0 (leftF zeroF 1 d B) := dist_translation f0 (leftF zeroF 1 d B) shift
  have hfr : rawDist f (rightF c t E)=rawDist f0 (rightF zeroF 1 E) := by
    rw [←hr]
    exact dist_translation f0 (rightF zeroF 1 E) shift
  have ht1 := dist_triangle f middle (leftF c t d B)
  have hh : (t-1)*E=t*E-E := by grind
  have hte' : E≤t*E := by simpa using Int.mul_le_mul_of_nonneg_right ht (show 0≤E by omega)
  exact ⟨f,hnn,hfl,hv,by omega,by omega⟩

/-- Scaled value is exactly the literal three-generator dot product. -/
theorem literal_value (a B E g : Int) (f : F) :
    scaledVal a B E g f=a*f.x+(a+g*B)*f.y+(a+g*E)*f.z := by
  simp [scaledVal,val,len]
  grind

def PairProperty (a B E g G eps : Int) : Prop :=
  ∀ z z' : F, nn z → nn z' → len z=len z' →
    scaledVal a B E g z=scaledVal a B E g z' → z'.x<z.x →
    ∃ f : F, nn f ∧ len f=len z+G ∧ scaledVal a B E g f=scaledVal a B E g z ∧
      rawDist f z≤rawDist z z'-eps ∧ rawDist f z'≤rawDist z z'-eps

def PrimitiveProperty (a d B E g G eps : Int) : Prop :=
  ∃ f : F, nn f ∧ len f=E+G ∧ scaledVal a B E g f=scaledVal a B E g (leftF zeroF 1 d B) ∧
    rawDist f (leftF zeroF 1 d B)≤E-eps ∧ rawDist f (rightF zeroF 1 E)≤E-eps

theorem primitive_reduction (a d B E g G eps : Int)
    (hd : 1≤d) (hB : 1≤B) (hE : E=B+d) (hg : 1≤g)
    (hcop : Int.gcd B E=1) (heps : 0≤eps ∧ eps≤1) :
    PairProperty a B E g G eps ↔ PrimitiveProperty a d B E g G eps := by
  have hL : len (leftF zeroF 1 d B)=E := by simp [len,leftF,zeroF]; omega
  have hR : len (rightF zeroF 1 E)=E := by simp [len,rightF,zeroF]
  constructor
  · intro hp
    have H := hp (leftF zeroF 1 d B) (rightF zeroF 1 E)
      (by simp [nn,leftF,zeroF]; omega) (by simp [nn,rightF,zeroF]; omega)
      (by omega) (by simp [scaledVal,val,leftF,rightF,zeroF,len]; grind)
      (by simp [leftF,rightF,zeroF]; omega)
    have hdist := exact_pair_dist zeroF 1 d B E (by omega) (by omega) (by omega) hE
    simpa [PrimitiveProperty,hL,hdist] using H
  · intro ⟨f0,hf0,hl,hv,hd1,hd2⟩ z z' hz hz' hlen hval hx
    have hh : g*(B*z.y+E*z.z)=g*(B*z'.y+E*z'.z) := by
      simp [scaledVal,val] at hval
      rw [hlen] at hval
      grind
    have hh' := pos_mul_cancel g _ _ (by omega) hh
    have hv0 : val 0 B E z=val 0 B E z' := by simp [val,hh']
    obtain ⟨c,t,hc,ht,hzl,hzr⟩ := pair_decomposition 0 d B E z z' hd hB hE hcop hz hz' hlen hv0 hx
    rw [hzl,hzr]
    rw [exact_pair_dist c t d B E (by omega) (by omega) (by omega) hE]
    exact lift_primitive_bridge a d B E g G t eps c f0 hc ht hd hB hE heps hf0 hl hv hd1 hd2

/-- The all-pairs weak/strict bridge property is equivalent to three integer
    inequalities at a single canonical residue, for every positive length gap. -/
theorem uniform_positive_criterion (a d B E g r x y w eps : Int)
    (ha : 1≤a) (hd : 1≤d) (hB : 1≤B) (hE : E=B+d) (hg : 1≤g) (hr : 1≤r)
    (hcop : Int.gcd B E=1) (hy : 0≤y) (hyE : y<E)
    (hL : x+y+w=E+r*g) (hV : B*y+E*w=B*E-r*a) (heps : 0≤eps ∧ eps≤1) :
    PairProperty a B E g (r*g) eps ↔ (0≤w ∧ r*g+eps≤y ∧ r*g+eps≤d+w) := by
  rw [primitive_reduction a d B E g (r*g) eps hd hB hE hg hcop heps]
  exact primitive_positive_criterion a d B E g r x y w eps ha hd hB hE hg hr hcop hy hyE hL hV heps

/-- The corresponding complete criterion for negative length gaps. -/
theorem uniform_negative_criterion (a d B E g r x y w eps : Int)
    (hd : 1≤d) (hB : 1≤B) (hE : E=B+d) (hg : 1≤g) (hr : r≤ -1)
    (hcop : Int.gcd B E=1) (hy : 0≤y) (hyE : y<E)
    (hL : x+y+w=E+r*g) (hV : B*y+E*w=B*E-r*a) (heps : 0≤eps ∧ eps≤1) :
    PairProperty a B E g (r*g) eps ↔ (0≤x ∧ 0≤w ∧ (eps=0 ∨ (0<y ∧ (0<x ∨ 0<w)))) := by
  rw [primitive_reduction a d B E g (r*g) eps hd hB hE hg hcop heps]
  exact primitive_negative_criterion a d B E g r x y w eps hd hB hE hg hr hcop hy hyE hL hV heps

#print axioms length_gap_divisibility
#print axioms gap_residue
#print axioms residue_unique
#print axioms gap_family_all
#print axioms positive_gap_bounds
#print axioms positive_gap_interval
#print axioms positive_gap_left_exception
#print axioms positive_gap_right_exclusion
#print axioms positive_gap_index
#print axioms primitive_positive_criterion
#print axioms primitive_negative_criterion
#print axioms lift_primitive_bridge

#print axioms literal_value
#print axioms primitive_reduction
#print axioms uniform_positive_criterion
#print axioms uniform_negative_criterion

end GapBridge56
