import Std

namespace GridGauge88

-- A three-level radix: low digit u, middle digit j, short band v, and
-- unbounded band index p.  The width s, middle radix k, and number m of
-- short bands may be arbitrary positive integers.
structure Digit where
  p : Int
  v : Int
  j : Int
  u : Int

def value (m k s : Int) (x : Digit) : Int :=
  ((x.p*m+x.v)*k+x.j)*s+x.u

def well (m k s : Int) (x : Digit) : Prop :=
  (0 ≤ x.v ∧ x.v < m) ∧ (0 ≤ x.j ∧ x.j < k) ∧ (0 ≤ x.u ∧ x.u < s)

theorem digit_decompose (m k s n : Int) (hm : 0 < m) (hk : 0 < k) (hs : 0 < s) :
    ∃ x : Digit, well m k s x ∧ value m k s x=n := by
  let a := n/s
  let b := a/k
  let x : Digit := ⟨b/m,b%m,a%k,n%s⟩
  have he1 : (b/m)*m+b%m=b := by
    have h := Int.emod_add_mul_ediv b m
    rw [Int.mul_comm m (b/m)] at h
    omega
  have he2 : (a/k)*k+a%k=a := by
    have h := Int.emod_add_mul_ediv a k
    rw [Int.mul_comm k (a/k)] at h
    omega
  have he3 : (n/s)*s+n%s=n := by
    have h := Int.emod_add_mul_ediv n s
    rw [Int.mul_comm s (n/s)] at h
    omega
  refine ⟨x, ⟨⟨Int.emod_nonneg _ (by omega),Int.emod_lt_of_pos _ hm⟩,
    ⟨Int.emod_nonneg _ (by omega),Int.emod_lt_of_pos _ hk⟩,
    ⟨Int.emod_nonneg _ (by omega),Int.emod_lt_of_pos _ hs⟩⟩, ?_⟩
  dsimp [value,x]
  rw [he1,he2,he3]

private theorem qr_unique (q r q' r' s : Int) (hs : 0<s)
    (hr : 0≤r ∧ r<s) (hr' : 0≤r' ∧ r'<s) (he : q*s+r=q'*s+r') :
    q=q' ∧ r=r' := by
  have h1 : (q*s+r)/s=q ∧ (q*s+r)%s=r := by
    apply Int.ediv_emod_unique hs |>.mpr
    exact ⟨by rw [Int.mul_comm s q]; omega,hr⟩
  have h2 : (q'*s+r')/s=q' ∧ (q'*s+r')%s=r' := by
    apply Int.ediv_emod_unique hs |>.mpr
    exact ⟨by rw [Int.mul_comm s q']; omega,hr'⟩
  rw [he] at h1
  omega

private theorem binary_carry (x s : Int) (_hs : 0<s) (hx : 0≤x ∧ x<2*s) :
    ∃ c r : Int, (c=0 ∨ c=1) ∧ 0≤r ∧ r<s ∧ x=c*s+r := by
  by_cases h : x<s
  · exact ⟨0,x,Or.inl rfl,hx.1,h,by simp⟩
  · exact ⟨1,x-s,Or.inr rfl,by omega,by omega,by simp; omega⟩

-- If the short-band digits sum to within two bands of the desired
-- location, their unbounded band indices differ by at most one carry.
private theorem three_carry (e t m : Int) (hm : 0<m)
    (ht : -2*m<t ∧ t<2*m) (he : e*m=t) : e= -1 ∨ e=0 ∨ e=1 := by
  have hlo : -1≤e := by
    apply Classical.byContradiction
    intro h
    have hh := Int.mul_le_mul_of_nonneg_right (show e≤ -2 by omega) (by omega : 0≤m)
    rw [Int.neg_mul] at hh
    rw [Int.two_mul] at hh
    omega
  have hhi : e≤1 := by
    apply Classical.byContradiction
    intro h
    have hh := Int.mul_le_mul_of_nonneg_right (show 2≤e by omega) (by omega : 0≤m)
    rw [Int.two_mul] at hh
    omega
  omega

-- Exact local membership in the grid at band a+w and low digit z.
-- No numerical upper bound on the middle radix k or unbounded band IDs.
theorem grid_carry_exact (m k s p0 a w z : Int) (x y : Digit)
    (hm : 0<m) (hk : 0<k) (hs : 0<s)
    (ha : 0≤a ∧ a<m) (hw : 0≤w ∧ w<m) (hz : 0≤z ∧ z<s)
    (hx : well m k s x) (hy : well m k s y) :
    value m k s x+value m k s y=((p0*m+a+w)*k)*s+z ↔
    ∃ c d e : Int, (c=0 ∨ c=1) ∧ (d=0 ∨ d=1) ∧ (e= -1 ∨ e=0 ∨ e=1) ∧
      x.u+y.u=c*s+z ∧ x.j+y.j+c=d*k ∧ x.p+y.p=p0+e ∧
      e*m+x.v+y.v+d=a+w := by
  have hvx := hx.1
  have hvy := hy.1
  have hjx := hx.2.1
  have hjy := hy.2.1
  have hux := hx.2.2
  have huy := hy.2.2
  have expand : value m k s x+value m k s y=
      (((x.p+y.p)*m+x.v+y.v)*k+x.j+y.j)*s+(x.u+y.u) := by
    simp only [value,Int.add_mul]
    omega
  constructor
  · intro h
    rw [expand] at h
    obtain ⟨c,r,hc,hr0,hr,he⟩ := binary_carry (x.u+y.u) s hs (by omega)
    rw [he,←Int.add_assoc,←Int.add_mul] at h
    obtain ⟨hquot,hrz⟩ := qr_unique _ _ _ _ s hs ⟨hr0,hr⟩ hz h
    have hjc : 0≤x.j+y.j+c ∧ x.j+y.j+c<2*k := by omega
    obtain ⟨d,r2,hd,hr20,hr2,he2⟩ := binary_carry (x.j+y.j+c) k hk hjc
    have hquot2 : (((x.p+y.p)*m+x.v+y.v)+d)*k+r2=(p0*m+a+w)*k+0 := by
      rw [Int.add_mul]
      omega
    obtain ⟨hhigh,hr20'⟩ := qr_unique _ _ _ _ k hk ⟨hr20,hr2⟩ (by omega) hquot2
    let e := x.p+y.p-p0
    have he3 : e*m=a+w-x.v-y.v-d := by
      dsimp [e]
      rw [Int.sub_mul]
      omega
    have hcarry := three_carry e (a+w-x.v-y.v-d) m hm (by omega) he3
    exact ⟨c,d,e,hc,hd,hcarry,by omega,by omega,by dsimp [e]; omega,by omega⟩
  · rintro ⟨c,d,e,_,_,_,hu,hj,hp,hv⟩
    rw [expand,hu,←Int.add_assoc,←Int.add_mul]
    have hhigh : (x.p+y.p)*m+x.v+y.v+d=p0*m+a+w := by
      rw [hp,Int.add_mul]
      omega
    have hquot : ((x.p+y.p)*m+x.v+y.v)*k+x.j+y.j+c=(p0*m+a+w)*k := by
      have hh := congrArg (fun t : Int => t*k) hhigh
      rw [Int.add_mul] at hh
      omega
    rw [hquot]

-- Unbounded high and middle digit coordinates may be encoded by separate
-- injective identifiers.  These predicates describe the actual records.
def rec (U : Digit → Prop) (pi ji : Int → Nat) (P J : Nat) (v u : Int) : Prop :=
  ∃ x : Digit, U x ∧ pi x.p=P ∧ ji x.j=J ∧ x.v=v ∧ x.u=u

def highEdge (U V : Digit → Prop) (pi qi : Int → Nat) (p0 e : Int) (P Q : Nat) : Prop :=
  ∃ x y : Digit, U x ∧ V y ∧ pi x.p=P ∧ qi y.p=Q ∧ x.p+y.p=p0+e

def midEdge (U V : Digit → Prop) (ji ki : Int → Nat) (k c d : Int) (J K : Nat) : Prop :=
  ∃ x y : Digit, U x ∧ V y ∧ ji x.j=J ∧ ki y.j=K ∧ x.j+y.j+c=d*k

def faithful (U : Digit → Prop) (f : Digit → Int) (i : Int → Nat) : Prop :=
  ∀ x y, U x → U y → i (f x)=i (f y) → f x=f y

def compressed (U V : Digit → Prop) (pi qi ji ki : Int → Nat)
    (m k p0 a w z s : Int) : Prop :=
  ∃ (P Q J K : Nat) (v v' u u' c d e : Int),
    rec U pi ji P J v u ∧ rec V qi ki Q K v' u' ∧
    (c=0 ∨ c=1) ∧ (d=0 ∨ d=1) ∧ (e= -1 ∨ e=0 ∨ e=1) ∧
    highEdge U V pi qi p0 e P Q ∧ midEdge U V ji ki k c d J K ∧
    u+u'=c*s+z ∧ e*m+v+v'+d=a+w

theorem compressed_grid_exact (U V : Digit → Prop) (pi qi ji ki : Int → Nat)
    (m k p0 a w z s : Int) (hm : 0<m) (hk : 0<k) (hs : 0<s)
    (ha : 0≤a ∧ a<m) (hw : 0≤w ∧ w<m) (hz : 0≤z ∧ z<s)
    (hu : ∀ x, U x → well m k s x) (hv : ∀ y, V y → well m k s y)
    (hpi : faithful U Digit.p pi) (hqi : faithful V Digit.p qi)
    (hji : faithful U Digit.j ji) (hki : faithful V Digit.j ki) :
    (∃ x y, U x ∧ V y ∧ value m k s x+value m k s y=((p0*m+a+w)*k)*s+z) ↔
    compressed U V pi qi ji ki m k p0 a w z s := by
  constructor
  · rintro ⟨x,y,hx,hy,h⟩
    obtain ⟨c,d,e,hc,hd,he,hlo,hmid,hhigh,hv'⟩ :=
      (grid_carry_exact m k s p0 a w z x y hm hk hs ha hw hz (hu x hx) (hv y hy)).mp h
    exact ⟨pi x.p,qi y.p,ji x.j,ki y.j,x.v,y.v,x.u,y.u,c,d,e,
      ⟨x,hx,rfl,rfl,rfl,rfl⟩,⟨y,hy,rfl,rfl,rfl,rfl⟩,hc,hd,he,
      ⟨x,y,hx,hy,rfl,rfl,hhigh⟩,⟨x,y,hx,hy,rfl,rfl,hmid⟩,hlo,hv'⟩
  · rintro ⟨P,Q,J,K,v,v',u,u',c,d,e,⟨x,hx,hxp,hxj,hxv,hxu⟩,
      ⟨y,hy,hyp,hyj,hyv,hyu⟩,hc,hd,he,
      ⟨x1,y1,hx1,hy1,hx1p,hy1p,hh⟩,
      ⟨x2,y2,hx2,hy2,hx2j,hy2j,hmid⟩,hlo,hv'⟩
    have ep := hpi x x1 hx hx1 (hxp.trans hx1p.symm)
    have eq := hqi y y1 hy hy1 (hyp.trans hy1p.symm)
    have ej := hji x x2 hx hx2 (hxj.trans hx2j.symm)
    have ek := hki y y2 hy hy2 (hyj.trans hy2j.symm)
    refine ⟨x,y,hx,hy,(grid_carry_exact m k s p0 a w z x y hm hk hs ha hw hz (hu x hx) (hv y hy)).mpr ?_⟩
    exact ⟨c,d,e,hc,hd,he,by omega,by omega,by omega,by omega⟩

-- For each of three high labels or four middle labels, a row of the
-- code has at most one partner identifier. These are the counting bounds.
theorem high_edge_unique (U V : Digit → Prop) (pi qi : Int → Nat)
    (p0 e : Int) (P Q Q' : Nat) (hp : faithful U Digit.p pi)
    (h : highEdge U V pi qi p0 e P Q) (h' : highEdge U V pi qi p0 e P Q') : Q=Q' := by
  obtain ⟨x,y,hx,hy,hxp,hyq,he⟩ := h
  obtain ⟨x',y',hx',hy',hxp',hyq',he'⟩ := h'
  have ex := hp x x' hx hx' (hxp.trans hxp'.symm)
  have ey : y.p=y'.p := by omega
  rw [←hyq,←hyq',ey]

theorem mid_edge_unique (U V : Digit → Prop) (ji ki : Int → Nat)
    (k c d : Int) (J K K' : Nat) (hj : faithful U Digit.j ji)
    (h : midEdge U V ji ki k c d J K) (h' : midEdge U V ji ki k c d J K') : K=K' := by
  obtain ⟨x,y,hx,hy,hxj,hyk,he⟩ := h
  obtain ⟨x',y',hx',hy',hxj',hyk',he'⟩ := h'
  have ex := hj x x' hx hx' (hxj.trans hxj'.symm)
  have ey : y.j=y'.j := by omega
  rw [←hyk,←hyk',ey]

-- Apply the exact compression to genuine sumsets of arbitrary integer sets.
theorem actual_grid_exact (U V : Int → Prop) (pi qi ji ki : Int → Nat)
    (m k p0 a w z s : Int) (hm : 0<m) (hk : 0<k) (hs : 0<s)
    (ha : 0≤a ∧ a<m) (hw : 0≤w ∧ w<m) (hz : 0≤z ∧ z<s)
    (hpi : faithful (fun x => well m k s x ∧ U (value m k s x)) Digit.p pi)
    (hqi : faithful (fun x => well m k s x ∧ V (value m k s x)) Digit.p qi)
    (hji : faithful (fun x => well m k s x ∧ U (value m k s x)) Digit.j ji)
    (hki : faithful (fun x => well m k s x ∧ V (value m k s x)) Digit.j ki) :
    (∃ x y, U x ∧ V y ∧ x+y=((p0*m+a+w)*k)*s+z) ↔
    compressed (fun x => well m k s x ∧ U (value m k s x))
      (fun x => well m k s x ∧ V (value m k s x)) pi qi ji ki m k p0 a w z s := by
  rw [←compressed_grid_exact _ _ _ _ _ _ _ _ _ _ _ _ _ hm hk hs ha hw hz
    (fun _ hx => hx.1) (fun _ hx => hx.1) hpi hqi hji hki]
  constructor
  · rintro ⟨a',b',ha',hb',he⟩
    obtain ⟨x,hx,hex⟩ := digit_decompose m k s a' hm hk hs
    obtain ⟨y,hy,hey⟩ := digit_decompose m k s b' hm hk hs
    exact ⟨x,y,⟨hx,by rwa [hex]⟩,⟨hy,by rwa [hey]⟩,by rwa [hex,hey]⟩
  · rintro ⟨x,y,⟨_,hx⟩,⟨_,hy⟩,he⟩
    exact ⟨value m k s x,value m k s y,hx,hy,he⟩

-- The geometry of small shifts on a large-spaced grid.
def grid (l A m s : Int) (x : Int) : Prop :=
  ∃ v u : Int, 0≤v ∧ v<m ∧ 0≤u ∧ u<s ∧ x=l+v*A+u

def expanded (l A m s w : Int) (x : Int) : Prop :=
  ∃ v u : Int, -1≤v ∧ v≤m ∧ -w≤u ∧ u<s+w ∧ x=l+v*A+u

theorem grid_shift (l A m s w x e d : Int) (hx : grid l A m s x)
    (he : -1≤e ∧ e≤1) (hd : -w≤d ∧ d≤w) :
    expanded l A m s w (x+e*A+d) := by
  obtain ⟨v,u,hv,hvm,hu,hus,h⟩ := hx
  refine ⟨v+e,u+d,by omega,by omega,by omega,by omega,?_⟩
  rw [Int.add_mul]
  omega

-- The two outer strips plus the two small shoulders of each interior
-- interval cover every expanded-grid point outside the original grid.
def intRange (a : Int) (n : Nat) : List Int :=
  (List.range n).map (fun i : Nat => a+(i:Int))

private theorem mem_intRange (a x : Int) (n : Nat) :
    x ∈ intRange a n ↔ a≤x ∧ x<a+(n:Int) := by
  constructor
  · intro h
    obtain ⟨i,hi,he⟩ := List.mem_map.mp h
    have hi' := List.mem_range.mp hi
    omega
  · intro h
    let i := (x-a).toNat
    have hi : (i:Int)=x-a := Int.toNat_of_nonneg (by omega)
    exact List.mem_map.mpr ⟨i,List.mem_range.mpr (by omega),by omega⟩

def boundaryCover (l A : Int) (m s w : Nat) : List Int :=
  intRange (l-A-(w:Int)) (s+2*w) ++
  intRange (l+(m:Int)*A-(w:Int)) (s+2*w) ++
  (List.range m).flatMap (fun v : Nat =>
    intRange (l+(v:Int)*A-(w:Int)) w ++ intRange (l+(v:Int)*A+(s:Int)) w)

theorem boundary_mem (l A x : Int) (m s w : Nat)
    (hx : expanded l A (m:Int) (s:Int) (w:Int) x)
    (hn : ¬grid l A (m:Int) (s:Int) x) : x ∈ boundaryCover l A m s w := by
  obtain ⟨v,u,hv,hvm,hu,hus,he⟩ := hx
  simp only [boundaryCover,List.mem_append,List.mem_flatMap]
  by_cases hleft : v= -1
  · left; left
    apply (mem_intRange _ _ _).mpr
    rw [hleft] at he
    simp at he
    omega
  by_cases hright : v=(m:Int)
  · left; right
    apply (mem_intRange _ _ _).mpr
    rw [hright] at he
    omega
  have hv' : 0≤v ∧ v<(m:Int) := by omega
  have houtside : u<0 ∨ (s:Int)≤u := by
    apply Classical.byContradiction
    intro h
    exact hn ⟨v,u,hv'.1,hv'.2,by omega,by omega,he⟩
  right
  refine ⟨v.toNat,List.mem_range.mpr (by omega),?_⟩
  have hcast : ((v.toNat:Nat):Int)=v := Int.toNat_of_nonneg hv'.1
  rw [hcast]
  rcases houtside with h | h
  · exact Or.inl ((mem_intRange _ _ _).mpr (by omega))
  · exact Or.inr ((mem_intRange _ _ _).mpr (by omega))

private theorem sum_const_map (xs : List Nat) (c : Nat) :
    (xs.map (fun _ => c)).sum=xs.length*c := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp [ih,Nat.succ_mul,Nat.add_comm]

theorem boundary_cover_length (l A : Int) (m s w : Nat) :
    (boundaryCover l A m s w).length=2*s+2*(m+2)*w := by
  simp only [boundaryCover,List.length_append,List.length_flatMap,intRange,List.length_map,List.length_range]
  rw [sum_const_map]
  simp only [List.length_range,Nat.mul_add,Nat.add_mul,Nat.mul_assoc]
  omega

theorem boundary_cardinality (l A : Int) (m s w : Nat) (xs : List Int)
    (hn : xs.Nodup)
    (he : ∀ x ∈ xs, expanded l A (m:Int) (s:Int) (w:Int) x ∧ ¬grid l A (m:Int) (s:Int) x) :
    xs.length ≤ 2*s+2*(m+2)*w := by
  have hsub : xs ⊆ boundaryCover l A m s w := fun x hx =>
    boundary_mem l A x m s w (he x hx).1 (he x hx).2
  have h := hn.length_le_of_subset hsub
  rwa [boundary_cover_length] at h

#print axioms digit_decompose
#print axioms grid_carry_exact
#print axioms compressed_grid_exact
#print axioms high_edge_unique
#print axioms mid_edge_unique
#print axioms actual_grid_exact
#print axioms grid_shift
#print axioms boundary_mem
#print axioms boundary_cover_length
#print axioms boundary_cardinality
end GridGauge88
