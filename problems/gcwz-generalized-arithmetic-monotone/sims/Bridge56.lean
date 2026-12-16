import Std

namespace Bridge56

structure F where
  x : Int
  y : Int
  z : Int
  deriving DecidableEq, Repr

def nn (v : F) : Prop := 0 ≤ v.x ∧ 0 ≤ v.y ∧ 0 ≤ v.z
def len (v : F) : Int := v.x + v.y + v.z
def val (a B E : Int) (v : F) : Int := a * len v + B * v.y + E * v.z
def rawDist (u v : F) : Int := max (len u) (len v) - (min u.x v.x + min u.y v.y + min u.z v.z)
def pos (x : Int) : Int := max 0 x
def posDiff (u v : F) : Int := pos (u.x-v.x) + pos (u.y-v.y) + pos (u.z-v.z)

theorem pos_mul_cancel (a b c : Int) (ha : 0 < a) (h : a*b=a*c) : b=c := by
  have h1 := Int.le_of_mul_le_mul_left (show a*b ≤ a*c by omega) ha
  have h2 := Int.le_of_mul_le_mul_left (show a*c ≤ a*b by omega) ha
  omega

theorem gcd_source (a h d : Int) (ha : Int.gcd a d = 1)
    (hh : Int.gcd (h-1) d = 1) : Int.gcd (a*(h-1)+d) (a*(h-1)+2*d) = 1 := by
  have ha' : Int.gcd d a = 1 := by rw [Int.gcd_comm]; exact ha
  have hh' : Int.gcd d (h-1) = 1 := by rw [Int.gcd_comm]; exact hh
  have hg : Int.gcd d (a*(h-1)) = 1 := by rw [Int.gcd_mul_right_right_of_gcd_eq_one ha', hh']
  have h1 : Int.gcd (a*(h-1)+d) d = 1 := by
    rw [Int.gcd_comm]
    simpa using hg
  let B := a*(h-1)+d
  have he : a*(h-1)+2*d = d+B := by dsimp [B]; grind
  rw [he]
  change Int.gcd B (d+B) = 1
  simpa [B] using h1

/-- Euclid cancellation, followed by the two literal linear constraints. -/
theorem equal_length_kernel (a B E : Int) (u v : F) (hE : 0 < E)
    (hc : Int.gcd B E = 1) (hl : len u = len v) (hv : val a B E u = val a B E v) :
    ∃ t : Int, u.x-v.x=t*(E-B) ∧ u.y-v.y= -t*E ∧ u.z-v.z=t*B := by
  have hv' : B*(v.y-u.y) = E*(u.z-v.z) := by
    unfold val at hv
    rw [hl] at hv
    grind
  have hdvd : E ∣ B*(v.y-u.y) := ⟨u.z-v.z,hv'⟩
  have hcc : Int.gcd E B = 1 := by rwa [Int.gcd_comm]
  have hdy : E ∣ v.y-u.y := by
    have H := (Int.dvd_gcd_mul_iff_dvd_mul (k:=E) (n:=B) (m:=v.y-u.y)).2 hdvd
    simpa [hcc] using H
  obtain ⟨t, ht⟩ := hdy
  have hh : E*(u.z-v.z)=E*(t*B) := by rw [←hv',ht]; grind
  have hz : u.z-v.z=t*B := pos_mul_cancel E _ _ hE hh
  refine ⟨t,?_,?_,hz⟩
  · unfold len at hl
    have hmul : t*(E-B)=E*t-t*B := by grind
    omega
  · have hh' : -t*E= -(E*t) := by grind
    omega

theorem dist_as_pos (u v : F) (hl : len v ≤ len u) : rawDist u v=posDiff u v := by
  unfold rawDist posDiff pos len at *
  omega

-- Classical integer Bezout (the Euclidean recurrence is identical to standard gcd recursion).
theorem bezout (a b : Nat) : ∃ x y : Int, x*(a:Int)+y*(b:Int)=(a.gcd b:Int) := by
  by_cases ha : a = 0
  · subst a
    exact ⟨0,1,by simp⟩
  · have hlt : b % a < a := Nat.mod_lt _ (Nat.pos_of_ne_zero ha)
    obtain ⟨x,y,h⟩ := bezout (b % a) a
    refine ⟨y-x*(b/a:Int),x,?_⟩
    rw [Nat.gcd_rec a b]
    have heq : (b%a:Int) + (b/a:Int)*(a:Int) = (b:Int) := by
      have H : b % a + (b/a)*a = b := by simpa [Nat.mul_comm] using Nat.mod_add_div b a
      exact_mod_cast H
    calc
      (y-x*(b/a:Int))*(a:Int)+x*(b:Int) = x*((b:Int)-(b/a:Int)*(a:Int))+y*(a:Int) := by grind
      _ = x*(b%a:Int)+y*(a:Int) := by
        have hh : (b:Int)-(b/a:Int)*(a:Int) = (b%a:Int) := by omega
        rw [hh]
      _ = _ := h
termination_by a

/-- Exact primitive solution, with the strict overlap margins needed for the stronger bridge. -/
theorem primitive_strict (a B E : Int) (ha : 3 ≤ a) (hB : a < B) (hE : B < E)
    (hc : Int.gcd B E = 1) (hac : Int.gcd a (E-B)=1) :
    ∃ x y w : Int, 2 ≤ x ∧ x ≤ E-B+1 ∧ 2 ≤ y ∧ y ≤ E-2 ∧
      1 ≤ w ∧ w < B ∧ x+y+w=E+1 ∧ B*y+E*w=B*E-a := by
  have hBp : 0 ≤ B := by omega
  have hEp : 0 < E := by omega
  obtain ⟨u,v,huv⟩ := bezout B.toNat E.toNat
  have hbez : u*B+v*E=1 := by
    have hb : (B.toNat:Int)=B := Int.toNat_of_nonneg hBp
    have he : (E.toNat:Int)=E := Int.toNat_of_nonneg (by omega)
    have hg : Nat.gcd B.toNat E.toNat = 1 := by
      rw [← Int.gcd_natCast_natCast,hb,he,hc]
    rw [hb,he,hg] at huv
    exact huv
  let y := (-a*u)%E
  let j := (-a*u)/E
  have hy0 : 0 ≤ y := Int.emod_nonneg _ (by omega)
  have hyE : y < E := Int.emod_lt_of_pos _ hEp
  have hyj : y+E*j= -a*u := Int.emod_add_mul_ediv _ _
  let w := B-a*v+B*j
  have hval : B*y+E*w=B*E-a := by
    dsimp [w]
    calc
      B*y+E*(B-a*v+B*j) = B*E+B*(y+E*j)-a*(v*E) := by grind
      _ = B*E-a*(u*B+v*E) := by rw [hyj]; grind
      _ = B*E-a := by rw [hbez]; simp
  have hW : E*w = B*(E-y)-a := by rw [Int.mul_sub]; omega
  have hw : 1 ≤ w := by
    have H : B ≤ B*(E-y) := by
      simpa using Int.mul_le_mul_of_nonneg_left (show 1 ≤ E-y by omega) hBp
    by_cases hn : 1 ≤ w
    · exact hn
    · have hz : E*w ≤ 0 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega)
      omega
  have hy : 1 ≤ y := by
    by_cases hn : 1 ≤ y
    · exact hn
    · have hz : y=0 := by omega
      have hdiv : E ∣ a := by
        refine ⟨B-w, ?_⟩
        rw [Int.mul_sub,Int.mul_comm E B]
        simp [hz] at hval
        omega
      have hm := Int.emod_eq_zero_of_dvd hdiv
      rw [Int.emod_eq_of_lt (by omega) (by omega)] at hm
      omega
  have hwB : w < B := by
    have hh' : 0 ≤ B*y := Int.mul_nonneg hBp hy0
    have ht : E*w < E*B := by rw [Int.mul_comm E B]; omega
    by_cases hn : w < B
    · exact hn
    · have hbad := Int.mul_le_mul_of_nonneg_left (show B ≤ w by omega) (show 0 ≤ E by omega)
      omega
  have hy2 : 2 ≤ y := by
    by_cases hn : 2 ≤ y
    · exact hn
    · have hz : y=1 := by omega
      have hmul : E*(B-w) = B+a := by
        rw [Int.mul_sub,Int.mul_comm E B]
        simp [hz] at hval
        omega
      have hb1 : 1 ≤ B-w := by omega
      have hp : E ≤ E*(B-w) := by simpa using Int.mul_le_mul_of_nonneg_left hb1 (show 0 ≤ E by omega)
      have hlt : B+a < 2*E := by omega
      have hb2 : B-w < 2 := by
        by_cases hbad : B-w < 2
        · exact hbad
        · have H := Int.mul_le_mul_of_nonneg_left (show 2 ≤ B-w by omega) (show 0 ≤ E by omega)
          have H2 : E*2 = 2*E := by omega
          omega
      have hbw : B-w=1 := by omega
      rw [hbw,Int.mul_one] at hmul
      have haEq : E-B=a := by omega
      rw [haEq,Int.gcd_self] at hac
      omega
  have hyE2 : y ≤ E-2 := by
    by_cases hn : y ≤ E-2
    · exact hn
    · have hz : y=E-1 := by omega
      rw [hz] at hW
      have h1 : E*w = B-a := by rw [show E-(E-1)=1 by omega, Int.mul_one] at hW; exact hW
      have H := Int.mul_le_mul_of_nonneg_left hw (show 0 ≤ E by omega)
      simp at H
      omega
  have hsum : y+w ≤ E-1 := by
    by_cases hn : y+w ≤ E-1
    · exact hn
    · have hh := Int.mul_le_mul_of_nonneg_left (show E ≤ y+w by omega) hBp
      rw [Int.mul_add] at hh
      have hh2 := Int.mul_le_mul_of_nonneg_right (show B ≤ E by omega) (show 0 ≤ w by omega)
      omega
  have hsum2 : y+w ≥ B := by
    by_cases hn : y+w ≥ B
    · exact hn
    · have hh := Int.mul_le_mul_of_nonneg_left (show y+w ≤ B-1 by omega) (show 0 ≤ E by omega)
      rw [Int.mul_add,Int.mul_sub,Int.mul_one] at hh
      have hh2 := Int.mul_le_mul_of_nonneg_right (show B ≤ E by omega) (show 0 ≤ y by omega)
      have heq : E*B=B*E := by grind
      omega
  exact ⟨E+1-y-w,y,w,by omega,by omega,hy2,hyE2,hw,hwB,by omega,hval⟩


/-- The two equal-length primitive directions, with their common part retained. -/
def leftF (c : F) (t d B : Int) : F := ⟨c.x+t*d,c.y,c.z+t*B⟩
def rightF (c : F) (t E : Int) : F := ⟨c.x,c.y+t*E,c.z⟩
def bridgeF (c : F) (t d B E x y w j : Int) : F :=
  ⟨c.x+x+j*d,c.y+(t-1-j)*E+y,c.z+w+j*B⟩

theorem bridge_length_value (a d B E t x y w j : Int) (c : F)
    (hd : d=E-B) (hl : x+y+w=E+1) (hv : B*y+E*w=B*E-a) :
    len (bridgeF c t d B E x y w j) = len (leftF c t d B)+1 ∧
    val a B E (bridgeF c t d B E x y w j) = val a B E (leftF c t d B) := by
  have hL : len (bridgeF c t d B E x y w j) = len (leftF c t d B)+1 := by
    simp [len,bridgeF,leftF]
    grind
  constructor
  · exact hL
  · unfold val
    rw [hL]
    simp [bridgeF,leftF]
    grind

theorem exact_pair_dist (c : F) (t d B E : Int) (ht : 0 ≤ t) (hd : 0 ≤ d)
    (hB : 0 ≤ B) (hE : E=B+d) : rawDist (leftF c t d B) (rightF c t E)=t*E := by
  have htd := Int.mul_nonneg ht hd
  have htB := Int.mul_nonneg ht hB
  have htE := Int.mul_nonneg ht (show 0 ≤ E by omega)
  have heq : t*E=t*B+t*d := by grind
  simp only [rawDist,len,leftF,rightF]
  omega

theorem bridge_pos_costs (c : F) (t d B E x y w j : Int)
    (_ht : 1 ≤ t) (hd : 1 ≤ d) (hB : 1 ≤ B) (hE : E=B+d)
    (hx : 2 ≤ x) (hxd : x ≤ d+1) (hy : 2 ≤ y) (hyE : y ≤ E-2)
    (hw : 1 ≤ w) (hwB : w<B) (hl : x+y+w=E+1)
    (hj : 0 ≤ j) (hjt : j<t) :
    posDiff (bridgeF c t d B E x y w j) (leftF c t d B) = (t-1-j)*E+y+pos (x-(t-j)*d) ∧
    posDiff (bridgeF c t d B E x y w j) (rightF c t E) = (j+1)*E+1-y ∧
    posDiff (bridgeF c t d B E x y w j) (leftF c t d B) ≤ t*E-1 ∧
    posDiff (bridgeF c t d B E x y w j) (rightF c t E) ≤ t*E-1 := by
  have hE0 : 0 ≤ E := by omega
  have h_jd := Int.mul_nonneg hj (show 0 ≤ d by omega)
  have h_jB := Int.mul_nonneg hj (show 0 ≤ B by omega)
  have h_jE := Int.mul_nonneg hj hE0
  have h_iE := Int.mul_nonneg (show 0 ≤ t-1-j by omega) hE0
  have hgapB : B ≤ (t-j)*B := by simpa using Int.mul_le_mul_of_nonneg_right (show 1 ≤ t-j by omega) (show 0 ≤ B by omega)
  have hgapd : d ≤ (t-j)*d := by simpa using Int.mul_le_mul_of_nonneg_right (show 1 ≤ t-j by omega) (show 0 ≤ d by omega)
  have hgapE : E ≤ (j+1)*E := by simpa using Int.mul_le_mul_of_nonneg_right (show 1 ≤ j+1 by omega) hE0
  have h1 : (t-j)*B=t*B-j*B := by grind
  have h2 : (t-j)*d=t*d-j*d := by grind
  have h3 : (j+1)*E=j*E+E := by grind
  have h4 : (t-1-j)*E=t*E-E-j*E := by grind
  have h5 : j*E=j*d+j*B := by grind
  simp only [posDiff,bridgeF,leftF,rightF,pos]
  omega

theorem bridge_nn (c : F) (t d B E x y w j : Int) (hc : nn c)
    (hd : 0 ≤ d) (hB : 0 ≤ B) (hE : 0 ≤ E)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hw : 0 ≤ w)
    (hj : 0 ≤ j) (hjt : j<t) : nn (bridgeF c t d B E x y w j) := by
  have h1 := Int.mul_nonneg hj hd
  have h2 := Int.mul_nonneg hj hB
  have h3 := Int.mul_nonneg (show 0 ≤ t-1-j by omega) hE
  simp only [nn,bridgeF] at *
  omega

theorem bridge_outside (c : F) (t d B E x y w j : Int)
    (hd : 1 ≤ d) (hB : 1 ≤ B) (hE : E=B+d) (hy : 1 ≤ y) (hx : 1 ≤ x) (hw : 1 ≤ w)
    (ho : j<0 ∨ t≤j) :
    t*E < max (posDiff (bridgeF c t d B E x y w j) (leftF c t d B))
      (posDiff (bridgeF c t d B E x y w j) (rightF c t E)) := by
  have hE0 : 0 ≤ E := by omega
  rcases ho with h | h
  · have hje := Int.mul_nonpos_of_nonpos_of_nonneg (show j+1 ≤ 0 by omega) hE0
    have heq : (t-1-j)*E=t*E-(j+1)*E := by grind
    simp only [posDiff,bridgeF,leftF,rightF,pos]
    omega
  · have h1 := Int.mul_le_mul_of_nonneg_right h (show 0 ≤ d by omega)
    have h2 := Int.mul_le_mul_of_nonneg_right h (show 0 ≤ B by omega)
    have heq : t*E=t*d+t*B := by grind
    simp only [posDiff,bridgeF,leftF,rightF,pos]
    omega

theorem bridge_family (a d B E t x y w : Int) (c f : F)
    (hE : E=B+d) (hd : 1 ≤ d) (hB : 1 ≤ B) (hcop : Int.gcd B E=1)
    (hL : x+y+w=E+1) (hV : B*y+E*w=B*E-a)
    (hfL : len f=len (leftF c t d B)+1) (hfV : val a B E f=val a B E (leftF c t d B)) :
    ∃ j : Int, f=bridgeF c t d B E x y w j := by
  have hbase := bridge_length_value a d B E t x y w 0 c (by omega) hL hV
  obtain ⟨j,hj1,hj2,hj3⟩ := equal_length_kernel a B E f (bridgeF c t d B E x y w 0)
    (by omega) hcop (by omega) (by omega)
  refine ⟨j,?_⟩
  cases f
  simp [bridgeF] at *
  grind

theorem bridge_full_classification (a d B E t x y w : Int) (c f : F)
    (hE : E=B+d) (hd : 1 ≤ d) (hB : 1 ≤ B) (hcop : Int.gcd B E=1) (ht : 1 ≤ t)
    (hc : nn c) (hx : 2 ≤ x) (hxd : x ≤ d+1) (hy : 2 ≤ y) (hyE : y ≤ E-2)
    (hw : 1 ≤ w) (hwB : w<B) (hL : x+y+w=E+1) (hV : B*y+E*w=B*E-a)
    (hfL : len f=len (leftF c t d B)+1) (hfV : val a B E f=val a B E (leftF c t d B)) :
    (nn f ∧ rawDist f (leftF c t d B) ≤ t*E ∧ rawDist f (rightF c t E) ≤ t*E) ↔
    ∃ j : Int, 0 ≤ j ∧ j<t ∧ f=bridgeF c t d B E x y w j := by
  have hlen : len (leftF c t d B)=len (rightF c t E) := by simp [len,leftF,rightF]; grind
  have hrL := dist_as_pos f (leftF c t d B) (by omega)
  have hrR := dist_as_pos f (rightF c t E) (by omega)
  constructor
  · intro ⟨hfn,h1,h2⟩
    obtain ⟨j,hjf⟩ := bridge_family a d B E t x y w c f hE hd hB hcop hL hV hfL hfV
    by_cases hj : 0≤j ∧ j<t
    · exact ⟨j,hj.1,hj.2,hjf⟩
    · have hbad := bridge_outside c t d B E x y w j hd hB hE (by omega) (by omega) hw (by omega)
      rw [hjf] at hrL hrR h1 h2
      omega
  · intro ⟨j,hj,hjt,hjf⟩
    subst f
    have hnn := bridge_nn c t d B E x y w j hc (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) hj hjt
    have hcost := bridge_pos_costs c t d B E x y w j ht hd hB hE hx hxd hy hyE hw hwB hL hj hjt
    exact ⟨hnn,by omega,by omega⟩


/-- Common-coordinate decomposition from the literal source hypotheses. -/
theorem pair_decomposition (a d B E : Int) (z z' : F)
    (hd : 1 ≤ d) (hB : 1 ≤ B) (hE : E=B+d) (hcop : Int.gcd B E=1)
    (hz : nn z) (hz' : nn z') (hL : len z=len z') (hV : val a B E z=val a B E z')
    (hx : z'.x<z.x) :
    ∃ c : F, ∃ t : Int, nn c ∧ 1≤t ∧ z=leftF c t d B ∧ z'=rightF c t E := by
  obtain ⟨t,hx',hy',hz''⟩ := equal_length_kernel a B E z z' (by omega) hcop hL hV
  have htd : 0<t*(E-B) := by omega
  have ht : 1≤t := by
    by_cases h : 1≤t
    · exact h
    · have hbad := Int.mul_nonpos_of_nonpos_of_nonneg (show t≤0 by omega) (show 0≤E-B by omega)
      omega
  let c : F := ⟨z'.x,z.y,z'.z⟩
  refine ⟨c,t,?_,ht,?_,?_⟩
  · simp [c,nn] at *
    omega
  · have heq : t*(E-B)=t*d := by rw [show E-B=d by omega]
    cases z
    simp [c,leftF] at *
    omega
  · have hneg : -t*E = -(t*E) := by grind
    cases z'
    simp [c,rightF] at *
    omega

/-- Literal generalized-arithmetic generators. Integer vectors with nn are precisely
    natural-number factorization vectors; val equals a*x+(a*h+d)*y+(a*h+2*d)*z. -/
theorem source_value (a h d : Int) (z : F) :
    val a (a*(h-1)+d) (a*(h-1)+2*d) z = a*z.x+(a*h+d)*z.y+(a*h+2*d)*z.z := by
  simp [val,len]
  grind

/-- Stronger source C3: every ordered distinct equal-length pair has a length+1
    factorization at distance strictly below the pair distance from both ends. -/
theorem strict_source_C3 (a h d : Int) (z z' : F)
    (ha : 3≤a) (hh : 2≤h) (hd : 1≤d) (hac : Int.gcd a d=1) (hhc : Int.gcd (h-1) d=1)
    (hz : nn z) (hz' : nn z') (hL : len z=len z')
    (hV : a*z.x+(a*h+d)*z.y+(a*h+2*d)*z.z = a*z'.x+(a*h+d)*z'.y+(a*h+2*d)*z'.z)
    (hx : z'.x<z.x) :
    ∃ f : F, nn f ∧ len f=len z+1 ∧
      a*f.x+(a*h+d)*f.y+(a*h+2*d)*f.z=a*z.x+(a*h+d)*z.y+(a*h+2*d)*z.z ∧
      rawDist f z<rawDist z z' ∧ rawDist f z'<rawDist z z' := by
  let B := a*(h-1)+d
  let E := a*(h-1)+2*d
  have hED : E=B+d := by dsimp [E,B]; grind
  have hBA : a<B := by
    have H := Int.mul_le_mul_of_nonneg_left (show 1≤h-1 by omega) (show 0≤a by omega)
    simp at H
    dsimp [B]
    omega
  have hBE : B<E := by omega
  have hcop : Int.gcd B E=1 := gcd_source a h d hac hhc
  have hg : Int.gcd a (E-B)=1 := by rw [show E-B=d by omega]; exact hac
  have hVal : val a B E z=val a B E z' := by
    simpa [B,E,source_value] using hV
  obtain ⟨c,t,hc,ht,hzF,hz'F⟩ := pair_decomposition a d B E z z' hd (by omega) hED hcop hz hz' hL hVal hx
  obtain ⟨x,y,w,hx2,hxd,hy,hyE,hw,hwB,hll,hvv⟩ := primitive_strict a B E ha hBA hBE hcop hg
  let f := bridgeF c t d B E x y w 0
  have hfx := bridge_length_value a d B E t x y w 0 c (by omega) hll hvv
  have hnn := bridge_nn c t d B E x y w 0 hc (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
  have hcost := bridge_pos_costs c t d B E x y w 0 ht hd (by omega) hED hx2 (by omega) hy hyE hw hwB hll (by omega) (by omega)
  have hdist := exact_pair_dist c t d B E (by omega) (by omega) (by omega) hED
  have hfLen : len f=len z+1 := by rw [hzF]; exact hfx.1
  have hfVal : val a B E f=val a B E z := by rw [hzF]; exact hfx.2
  have hdl := dist_as_pos f z (by omega)
  have hdr := dist_as_pos f z' (by omega)
  refine ⟨f,hnn,hfLen,?_,?_,?_⟩
  · simpa [B,E,source_value] using hfVal
  · rw [hzF] at hdl
    rw [hzF,hz'F]
    dsimp [f] at hdl ⊢
    omega
  · rw [hz'F] at hdr
    rw [hzF,hz'F]
    dsimp [f] at hdr ⊢
    omega

/-- Exact literal prescribed-coordinate counterexample in C3's h<=d case. -/
theorem source_recipe_false :
    ¬ ∃ f : F, nn f ∧ len f=11 ∧ 4*f.x+11*f.y+14*f.z=110 ∧ f.x=5 := by
  intro ⟨f,hn,hl,hv,hx⟩
  simp [nn,len] at *
  omega

/-- Exact minimax over all valid bridges, with no case-search over factorizations. -/
def score (E d x y t j : Int) : Int :=
  max ((t-1-j)*E+y+pos (x-(t-j)*d)) ((j+1)*E+1-y)

theorem even_minimax (E d x y m : Int) (hE : 4≤E) (hd : 1≤d)
    (hx : x≤d+1) (hy : 2≤y) (hyE : y≤E-2) (hm : 1≤m) :
    score E d x y (2*m) (m-1)=m*E+y ∧
    score E d x y (2*m) m=m*E+E+1-y ∧
    ∀ j : Int, m*E+min y (E+1-y) ≤ score E d x y (2*m) j := by
  have hE0 : 0≤E := by omega
  have hd0 : 0≤d := by omega
  have h2d : d+1≤2*d := by omega
  have hdM : 2*d≤(m+1)*d := by
    exact Int.mul_le_mul_of_nonneg_right (by omega) hd0
  have hdM' : d≤m*d := by simpa using Int.mul_le_mul_of_nonneg_right hm hd0
  have hA : score E d x y (2*m) (m-1)=m*E+y := by
    simp only [score,pos]
    rw [show 2*m-1-(m-1)=m by omega,show 2*m-(m-1)=m+1 by omega,show m-1+1=m by omega]
    omega
  have hB : score E d x y (2*m) m=m*E+E+1-y := by
    simp only [score,pos]
    rw [show 2*m-1-m=m-1 by omega,show 2*m-m=m by omega,Int.sub_mul,Int.one_mul,Int.add_mul,Int.one_mul]
    omega
  refine ⟨hA,hB,?_⟩
  intro j
  by_cases h : j≤m-1
  · have H : m*E≤(2*m-1-j)*E := Int.mul_le_mul_of_nonneg_right (by omega) hE0
    simp only [score,pos]
    omega
  · have H : (m+1)*E≤(j+1)*E := Int.mul_le_mul_of_nonneg_right (by omega) hE0
    rw [Int.add_mul,Int.one_mul] at H
    simp only [score,pos]
    omega

theorem odd_minimax (E d x y m : Int) (hE : 4≤E) (hd : 1≤d)
    (hx : x≤d+1) (hy : 2≤y) (hyE : y≤E-2) (hm : 1≤m) :
    score E d x y (2*m+1) m=m*E+max y (E+1-y) ∧
    ∀ j : Int, m*E+max y (E+1-y) ≤ score E d x y (2*m+1) j := by
  have hE0 : 0≤E := by omega
  have hdM : 2*d≤(m+1)*d := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
  have hC : score E d x y (2*m+1) m=m*E+max y (E+1-y) := by
    simp only [score,pos]
    rw [show 2*m+1-1-m=m by omega,show 2*m+1-m=m+1 by omega]
    have he : (m+1)*E=m*E+E := by grind
    omega
  refine ⟨hC,?_⟩
  intro j
  by_cases he : j=m
  · rw [he,hC]
    exact Int.le_refl _
  · by_cases hj : j<m
    · have H : (m+1)*E≤(2*m+1-1-j)*E := Int.mul_le_mul_of_nonneg_right (by omega) hE0
      rw [Int.add_mul,Int.one_mul] at H
      simp only [score,pos]
      omega
    · have H : (m+2)*E≤(j+1)*E := Int.mul_le_mul_of_nonneg_right (by omega) hE0
      rw [Int.add_mul,show 2*E=E+E by omega] at H
      simp only [score,pos]
      omega

#print axioms gcd_source
#print axioms equal_length_kernel
#print axioms primitive_strict
#print axioms bridge_full_classification
#print axioms strict_source_C3
#print axioms source_recipe_false
#print axioms even_minimax
#print axioms odd_minimax

end Bridge56
