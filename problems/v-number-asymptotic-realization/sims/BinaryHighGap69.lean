import Std
namespace BinaryHighGap69

-- Literal monomial products in (x^a, x^r y^s, x^D y^(c-D), y^c).
def mem (a r s c D k X Y : Nat) : Prop :=
  ∃ g h t u : Nat, g+h+t+u=k ∧
    a*g+r*h+D*t≤X ∧ s*h+(c-D)*t+c*u≤Y

def low (a r s k X Y : Nat) : Prop :=
  ∃ g h : Nat, g+h=k ∧ a*g+r*h≤X ∧ s*h≤Y

def socle (a r s c D k X Y : Nat) : Prop :=
  ¬mem a r s c D k X Y ∧ mem a r s c D k (X+1) Y ∧
    mem a r s c D k X (Y+1)

theorem low_subset {a r s c D k X Y : Nat} (h : low a r s k X Y) :
    mem a r s c D k X Y := by
  obtain ⟨g,i,hk,hx,hy⟩ := h
  exact ⟨g,i,0,0,by omega,by simpa using hx,by simpa using hy⟩

-- A product of small excess has many pure x factors.
theorem excess_bound {a r s c D k X Y : Nat}
    (hdeg : a+1≤r+s) (hc : a+1≤c) (hD : D≤c)
    {g h t u : Nat} (hk : g+h+t+u=k)
    (hx : a*g+r*h+D*t≤X) (hy : s*h+(c-D)*t+c*u≤Y) :
    a*k+(h+t+u)≤X+Y := by
  have p := Nat.mul_le_mul_right h hdeg
  have q := Nat.mul_le_mul_right t hc
  have w := Nat.mul_le_mul_right u hc
  have z : D+(c-D)=c := by omega
  have eq := congrArg (fun n : Nat => n*t) z
  have hk' := congrArg (fun n : Nat => a*n) hk
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul] at p q w eq hk'
  omega

-- The high factors can each be absorbed together with one pure x factor
-- into two low mixed factors. This preserves the number of factors.
theorem absorb_high {a r s c D k X Y : Nat} (hr : 2*r≤a)
    (hs : 2*s+D≤c) {g h t u : Nat} (hk : g+h+t+u=k)
    (hg : t+u≤g) (hx : a*g+r*h+D*t≤X)
    (hy : s*h+(c-D)*t+c*u≤Y) : low a r s k X Y := by
  let w := t+u
  let gp := g-w
  let hp := h+2*w
  have e : gp+w=g := by dsimp [gp,w]; omega
  have e' := congrArg (fun n : Nat => a*n) e
  have xr := Nat.mul_le_mul_right w hr
  have yr := Nat.mul_le_mul_right t (show 2*s≤c-D by omega)
  have yu := Nat.mul_le_mul_right u (show 2*s≤c by omega)
  refine ⟨gp,hp,?_,?_,?_⟩
  · dsimp [hp,w] at *; omega
  · dsimp [hp]
    -- Use explicit multiplication equalities rather than nonlinear automation.
    have ex : a*gp+a*w=a*g := by rw [← Nat.mul_add,e]
    have ex2 : r*(h+2*w)=r*h+(2*r)*w := by
      rw [Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm r 2]
    rw [ex2]
    omega
  · dsimp [hp]
    have ey : s*(h+2*w)=s*h+(2*s)*t+(2*s)*u := by
      simp only [w,Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm s 2]
      omega
    rw [ey]
    omega

-- Any two-variable socle of the low two-generator power has the claimed
-- minimum degree, including socles with negative offsets from the pure ray.
theorem low_socle_bound {a r s k X Y : Nat} (hdeg : a≤r+s) (hs : 0<s)
    (hn : ¬low a r s k X Y) (hx : low a r s k (X+1) Y)
    (hy : low a r s k X (Y+1)) : a*k+s≤X+Y+2 := by
  obtain ⟨g,i,hki,hxi,hyi⟩ := hx
  obtain ⟨g',j,hkj,hxj,hyj⟩ := hy
  have ex : a*g+r*i=X+1 := by
    apply Classical.byContradiction
    intro h
    apply hn
    exact ⟨g,i,hki,by omega,hyi⟩
  have ey : s*j=Y+1 := by
    apply Classical.byContradiction
    intro h
    apply hn
    exact ⟨g',j,hkj,hxj,by omega⟩
  have hj : i<j := by
    apply Classical.byContradiction
    intro h
    have hh := Nat.mul_le_mul_left s (show j≤i by omega)
    omega
  have hj' := Nat.mul_le_mul_left s (show i+1≤j by omega)
  have hi := Nat.mul_le_mul_right i hdeg
  have hk := congrArg (fun n : Nat => a*n) hki
  simp only [Nat.mul_add,Nat.add_mul,Nat.mul_one] at hj' hi hk
  omega

-- No low-degree socle can evade the two-generator analysis.
theorem socle_lower {a r s c D k X Y : Nat}
    (hr : 2*r≤a) (hdeg : a+1≤r+s) (hs : 0<s)
    (hc : a+1≤c) (hhigh : 2*s+D≤c) (hk : 2*s≤k)
    (h : socle a r s c D k X Y) : a*k+s≤X+Y+2 := by
  apply Classical.byContradiction
  intro hbad
  obtain ⟨hn,hx,hy⟩ := h
  have reduce (P Q : Nat) (hp : P+Q+1≤X+Y+2)
      (hm : mem a r s c D k P Q) : low a r s k P Q := by
    obtain ⟨g,i,t,u,he,hpx,hpy⟩ := hm
    have eb := excess_bound hdeg hc (show D≤c by omega) he hpx hpy
    have hg : t+u≤g := by omega
    exact absorb_high hr hhigh he hg hpx hpy
  have hlx := reduce (X+1) Y (by omega) hx
  have hly := reduce X (Y+1) (by omega) hy
  have hnl : ¬low a r s k X Y := fun h => hn (low_subset h)
  exact hbad (low_socle_bound (by omega : a≤r+s) hs hnl hlx hly)

-- Explicit minimum-degree witness: x^(ak-1)y^(s-1).
theorem socle_witness {a r s c D k : Nat}
    (ha : 0<a) (hr : r<a) (hs : 0<s) (hD : 0<D)
    (hhigh : 2*s+D≤c) (hk : 0<k) :
    socle a r s c D k (a*k-1) (s-1) := by
  have ak : 0<a*k := Nat.mul_pos ha hk
  refine ⟨?_,?_,?_⟩
  · rintro ⟨g,h,t,u,he,hx,hy⟩
    have hz : h=0 := by
      apply Classical.byContradiction
      intro hh
      have hm := Nat.mul_le_mul_left s (show 1≤h by omega)
      simp only [Nat.mul_one] at hm
      omega
    have ht : t=0 := by
      apply Classical.byContradiction
      intro ht
      have hm := Nat.mul_le_mul_left (c-D) (show 1≤t by omega)
      simp only [Nat.mul_one] at hm
      omega
    have hu : u=0 := by
      apply Classical.byContradiction
      intro hu
      have hm := Nat.mul_le_mul_left c (show 1≤u by omega)
      simp only [Nat.mul_one] at hm
      omega
    have eg : g=k := by omega
    simp [hz,ht,hu,eg] at hx
    omega
  · refine ⟨k,0,0,0,by omega,?_,by simp⟩
    simp only [Nat.mul_zero,Nat.add_zero]
    omega
  · refine ⟨k-1,1,0,0,by omega,?_,?_⟩
    · have he : a*(k-1)+a=a*k := by rw [← Nat.mul_succ]; congr; omega
      simp only [Nat.mul_one,Nat.mul_zero,Nat.add_zero]
      omega
    · simp only [Nat.mul_one,Nat.mul_zero,Nat.add_zero]
      omega

-- Pure quotients alone suffice when their total is at least k.
theorem pure_mem {a r s c D k X Y q p : Nat}
    (hx : a*q≤X) (hy : c*p≤Y) (hk : k≤q+p) : mem a r s c D k X Y := by
  let g := min q k
  let u := k-g
  have hg : g≤q := Nat.min_le_left ..
  have hgk : g≤k := Nat.min_le_right ..
  have hu : u≤p := by dsimp [g,u]; omega
  refine ⟨g,0,0,u,by dsimp [u]; omega,?_,?_⟩
  · simpa using Nat.le_trans (Nat.mul_le_mul_left a hg) hx
  · simpa using Nat.le_trans (Nat.mul_le_mul_left c hu) hy

-- The high ray absorbs all residues in blocks D; the remaining loss is at
-- most D-1. For sufficiently large k the pure-x factor count is bounded.
theorem regularity_upper {a r s c D k X Y : Nat}
    (ha : 0<a) (hc : a+1≤c) (hD : 0<D) (hDc : D≤c)
    (hk : 2*a≤k) (hdegree : c*k+(D-1)≤X+Y) :
    mem a r s c D k X Y := by
  let q := X/a
  let p := Y/c
  let R := X%a
  let S := Y%c
  have ex : a*q+R=X := Nat.div_add_mod X a
  have ey : c*p+S=Y := Nat.div_add_mod Y c
  have hR : R<a := Nat.mod_lt X ha
  have hS : S<c := Nat.mod_lt Y (by omega)
  by_cases hqp : k≤q+p
  · exact pure_mem (by omega : a*q≤X) (by omega : c*p≤Y) hqp
  have hk1 := Nat.mul_le_mul_left c (show q+p+1≤k by omega)
  have hqa := Nat.mul_le_mul_right q hc
  simp only [Nat.mul_add,Nat.mul_one,Nat.add_mul,Nat.one_mul] at hk1 hqa
  have hq : q+1<a := by omega
  let t := R/D
  let rem := R%D
  have er : D*t+rem=R := Nat.div_add_mod R D
  have hr : rem<D := Nat.mod_lt R hD
  have ht : t≤R := Nat.div_le_self R D
  have hqt : q+t≤k := by omega
  let u := k-q-t
  have hsum : q+t+u=k := by dsimp [u]; omega
  have e := congrArg (fun n : Nat => c*n) hsum
  have ed := congrArg (fun n : Nat => n*t) (show c-D+D=c by omega)
  simp only [Nat.mul_add,Nat.add_mul] at e ed
  refine ⟨q,0,t,u,by omega,?_,?_⟩
  · simp only [Nat.mul_zero,Nat.add_zero]; omega
  · simp only [Nat.mul_zero,Nat.zero_add]
    have hca := Nat.mul_le_mul_right q (show a≤c by omega)
    omega

-- A matching standard monomial x^(D-1)y^(ck-1).
theorem regularity_witness {a r s c D k : Nat}
    (ha : D≤a) (hr : D≤r) (hD : 0<D) (hc : 0<c) (hk : 0<k) :
    ¬mem a r s c D k (D-1) (c*k-1) := by
  rintro ⟨g,h,t,u,he,hx,hy⟩
  have hg : g=0 := by
    apply Classical.byContradiction
    intro hh
    have hm := Nat.mul_le_mul_left a (show 1≤g by omega)
    simp only [Nat.mul_one] at hm
    omega
  have hh : h=0 := by
    apply Classical.byContradiction
    intro hh
    have hm := Nat.mul_le_mul_left r (show 1≤h by omega)
    simp only [Nat.mul_one] at hm
    omega
  have ht : t=0 := by
    apply Classical.byContradiction
    intro hh
    have hm := Nat.mul_le_mul_left D (show 1≤t by omega)
    simp only [Nat.mul_one] at hm
    omega
  have hu : u=k := by omega
  simp [hh,ht,hu] at hy
  have hck : 0<c*k := Nat.mul_pos hc hk
  omega

-- Entire literal monomial model, with the original generator exponents,
-- not a statement assuming the desired extremal degree inequalities.
theorem exact_binary {a r s c D k : Nat}
    (hr : 2*r≤a) (hdeg : a+1≤r+s) (hD : 0<D) (hDr : D≤r)
    (hhigh : 2*s+D≤c) (hk : max (2*s) (2*a)≤k) :
    (∀ X Y, socle a r s c D k X Y → a*k+s≤X+Y+2) ∧
    socle a r s c D k (a*k-1) (s-1) ∧
    (∀ X Y, c*k+(D-1)≤X+Y → mem a r s c D k X Y) ∧
    ¬mem a r s c D k (D-1) (c*k-1) := by
  have ha : 0<a := by omega
  have hs : 0<s := by omega
  have hc : a+1≤c := by omega
  have hk1 : 2*s≤k := Nat.le_trans (Nat.le_max_left ..) hk
  have hk2 : 2*a≤k := Nat.le_trans (Nat.le_max_right ..) hk
  exact ⟨fun X Y h => socle_lower hr hdeg hs hc hhigh hk1 h,
    socle_witness ha (by omega) hs hD hhigh (by omega),
    fun X Y h => regularity_upper ha hc hD (by omega) hk2 h,
    regularity_witness (by omega) hDr hD (by omega) (by omega)⟩

#print axioms excess_bound
#print axioms absorb_high
#print axioms low_socle_bound
#print axioms socle_lower
#print axioms socle_witness
#print axioms regularity_upper
#print axioms regularity_witness
#print axioms exact_binary
end BinaryHighGap69
