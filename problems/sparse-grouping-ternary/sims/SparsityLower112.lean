import Std

/-! Quantitative necessity for the original sparsity-grouping avoidance property.
    The half-open mass convention agrees with Agent 40's TernaryObstruction. -/
namespace SparsityLower112

def mass (f : Nat → Nat) (h : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => mass f h k + f (h+k)
@[simp] theorem mass_zero (f : Nat → Nat) (h : Nat) : mass f h 0 = 0 := rfl
@[simp] theorem mass_succ (f : Nat → Nat) (h k : Nat) :
    mass f h (k+1) = mass f h k + f (h+k) := rfl

theorem mass_add (f : Nat → Nat) (h k l : Nat) :
    mass f h (k+l) = mass f h k + mass f (h+k) l := by
  induction l with
  | zero => simp
  | succ l ih =>
    rw [show k+(l+1)=(k+l)+1 by omega, mass_succ, ih, mass_succ]
    rw [Nat.add_assoc, Nat.add_assoc h k l]

theorem mass_mono (f g : Nat → Nat) (h k : Nat)
    (H : ∀ i, h≤i → i<h+k → f i≤g i) : mass f h k≤mass g h k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [mass_succ, mass_succ]
    exact Nat.add_le_add (ih (fun i a b => H i a (by omega))) (H (h+k) (by omega) (by omega))

theorem mass_congr (f g : Nat → Nat) (h k : Nat)
    (H : ∀ i, h≤i → i<h+k → f i=g i) : mass f h k=mass g h k := by
  exact Nat.le_antisymm (mass_mono f g h k (fun i a b => Nat.le_of_eq (H i a b)))
    (mass_mono g f h k (fun i a b => Nat.le_of_eq (H i a b).symm))

theorem mass_const (c h k : Nat) : mass (fun _=>c) h k=k*c := by
  induction k with
  | zero => simp
  | succ k ih => simp [ih,Nat.add_mul]

theorem mass_mul (c : Nat) (f : Nat → Nat) (h k : Nat) :
    mass (fun i=>c*f i) h k=c*mass f h k := by
  induction k with
  | zero => simp
  | succ k ih => simp [ih,Nat.mul_add]

theorem mass_plus (f g : Nat → Nat) (h k : Nat) :
    mass (fun i=>f i+g i) h k=mass f h k+mass g h k := by
  induction k with
  | zero => simp
  | succ k ih => simp only [mass_succ,ih]; ac_rfl

theorem mass_shift (f : Nat → Nat) (t h k : Nat) :
    mass (fun i=>f (t+i)) h k=mass f (t+h) k := by
  induction k with
  | zero => simp
  | succ k ih => simp [ih,Nat.add_assoc]

theorem mass_subset (f : Nat → Nat) (x l y k : Nat)
    (H1 : x≤y) (H2 : y+k≤x+l) : mass f y k≤mass f x l := by
  have e : y=x+(y-x) := by omega
  have el : l=(y-x)+k+(x+l-(y+k)) := by omega
  have E : mass f x l=mass f x (y-x)+mass f y k+mass f (y+k) (x+l-(y+k)) := by
    calc
      mass f x l=mass f x ((y-x)+k+(x+l-(y+k))) := congrArg (mass f x) el
      _ = _ := by rw [mass_add,mass_add,← Nat.add_assoc,← e]
  omega

theorem mass_grid (f : Nat → Nat) (L u r : Nat) :
    mass f (u*L) (r*L)=mass (fun v=>mass f (v*L) L) u r := by
  induction r with
  | zero => simp
  | succ r ih => simp [Nat.add_mul,mass_add,ih]

theorem grid0 (f : Nat → Nat) (r L : Nat) :
    mass f 0 (r*L)=mass (fun v=>mass f (v*L) L) 0 r := by
  simpa using mass_grid f L 0 r

theorem cell_div (i j L : Nat) (hi : j*L≤i) (hj : i<j*L+L) :
    i/L=j := by
  apply Nat.div_eq_of_lt_le hi
  simpa [Nat.add_mul] using hj

theorem lift_mass (g : Nat→Nat) (r L : Nat) :
    mass (fun i=>g (i/L)) 0 (r*L)=L*mass g 0 r := by
  rw [grid0]
  have h : ∀ j, 0≤j → j<0+r → mass (fun i=>g (i/L)) (j*L) L=L*g j := by
    intro j _ _
    rw [mass_congr _ (fun _=>g j) _ _ (by
      intro i hi hj
      rw [cell_div i j L hi hj]),mass_const]
  rw [mass_congr _ _ _ _ h,mass_mul]

def heavy (f : Nat→Nat) (n q : Nat) : Nat :=
  mass (fun i=>if mass f 0 n≤q*n*f i then 1 else 0) 0 n

def Avoid (f : Nat→Nat) (n m p : Nat) : Prop :=
  ∀ h k, 0<k → h+m*k≤n →
    m<p*heavy (fun j=>mass f (h+j*k) k) m p

theorem avoid_sub (f : Nat→Nat) (N m p h n : Nat)
    (H : Avoid f N m p) (hn : h+n≤N) : Avoid (fun i=>f (h+i)) n m p := by
  intro t k hk hb
  have G := H (h+t) k hk (by omega)
  simpa only [mass_shift,Nat.add_assoc] using G

theorem choose_group (f : Nat→Nat) (n m : Nat) (hm : 0<m) (hn : m≤n) :
    ∃ h, h+m*(n/m)≤n ∧ n≤2*(m*(n/m)) ∧ mass f 0 n≤2*mass f h (m*(n/m)) := by
  let k := n/m
  let L := m*k
  have hk : 0<k := Nat.div_pos hn hm
  have he : L+n%m=n := Nat.div_add_mod n m
  have hr : n%m<m := Nat.mod_lt n hm
  have hml : m≤L := by
    dsimp [L]; simpa using Nat.mul_le_mul_left m (show 1≤k by omega)
  have h1 : L≤n := by omega
  have h2 : n≤2*L := by omega
  have hsum : mass f 0 n≤mass f 0 L+mass f (n-L) L := by
    have e : n=L+(n-L) := by omega
    calc
      mass f 0 n=mass f 0 (L+(n-L)) := congrArg (mass f 0) e
      _=mass f 0 L+mass f L (n-L) := by rw [mass_add,Nat.zero_add]
      _≤_ := Nat.add_le_add_left (mass_subset f (n-L) L L (n-L) (by omega) (by omega)) _
  change ∃ h, h+L≤n ∧ n≤2*L ∧ mass f 0 n≤2*mass f h L
  by_cases H : mass f 0 L≤mass f (n-L) L
  · exact ⟨n-L,by omega,h2,by omega⟩
  · exact ⟨0,by omega,h2,by omega⟩

/-- A row of width k≤m is contained in at most two consecutive m-cells. -/
theorem crossing (j k m i : Nat) (hm : 0<m) (hk : k≤m)
    (hi : j*k≤i) (hj : i<j*k+k) :
    i/m=j*k/m ∨ i/m=j*k/m+1 := by
  have hlow : j*k/m≤i/m := Nat.div_le_div_right hi
  have hd : (j*k/m)*m+j*k%m=j*k := by simpa [Nat.mul_comm] using Nat.div_add_mod (j*k) m
  have hr := Nat.mod_lt (j*k) hm
  have hhigh : i/m<j*k/m+2 := by
    apply (Nat.div_lt_iff_lt_mul hm).2
    rw [Nat.add_mul]
    omega
  omega

def touch (g : Nat→Nat) (k m j : Nat) : Nat :=
  if g (j*k/m)=1 ∨ g (j*k/m+1)=1 then 1 else 0

def prev (g : Nat→Nat) (u : Nat) : Nat :=
  if u=0 then 0 else g (u-1)

def nbr (g : Nat→Nat) (u : Nat) : Nat :=
  prev g u+g u+g (u+1)

theorem prev_mass (g : Nat→Nat) (k : Nat) :
    mass (prev g) 0 (k+1)=mass g 0 k := by
  induction k with
  | zero => simp [prev]
  | succ k ih =>
    rw [mass_succ,ih,mass_succ]
    simp [prev]

theorem nbr_mass (g : Nat→Nat) (k : Nat) (hg : g k=0) :
    mass (nbr g) 0 k≤3*mass g 0 k := by
  have hprev : mass (prev g) 0 k≤mass g 0 k := by
    cases k with
    | zero => simp
    | succ k =>
      rw [prev_mass,mass_succ]
      omega
  have hnext : mass (fun u=>g (u+1)) 0 k≤mass g 0 k := by
    have h := mass_subset g 0 (k+1) 1 k (by omega) (by omega)
    rw [mass_succ,Nat.zero_add,hg,Nat.add_zero] at h
    rw [show (fun u=>g (u+1))=(fun u=>g (1+u)) by funext u; rw [Nat.add_comm],mass_shift,Nat.add_zero]
    exact h
  unfold nbr
  rw [mass_plus,mass_plus]
  omega

theorem touch_bound (g : Nat→Nat) (k m : Nat) (hk : 0<k) (hm : 0<m)
    (hkm : k≤m) (hg : g k=0) :
    k*mass (touch g k m) 0 m≤3*m*mass g 0 k := by
  have h : ∀ i, 0≤i → i<0+m*k → touch g k m (i/k)≤nbr g (i/m) := by
    intro i _ _
    have hlow : i/k*k≤i := Nat.div_mul_le_self i k
    have hhigh : i<i/k*k+k := by
      have hd : i/k*k+i%k=i := by simpa [Nat.mul_comm] using Nat.div_add_mod i k
      have hr := Nat.mod_lt i hk
      omega
    have hcross := crossing (i/k) k m i hm hkm hlow hhigh
    unfold touch
    split
    next ht =>
      rcases hcross with a|a
      · rw [a]
        unfold nbr
        rcases ht with ht|ht <;> omega
      · rw [a]
        unfold nbr prev
        simp only [Nat.add_one_ne_zero,ite_false,Nat.add_sub_cancel]
        rcases ht with ht|ht <;> omega
    next _ => omega
  have H := mass_mono _ _ 0 (m*k) h
  rw [lift_mass] at H
  rw [Nat.mul_comm m k,lift_mass] at H
  have H' := Nat.mul_le_mul_left m (nbr_mass g k hg)
  exact Nat.le_trans H (by simpa only [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using H')


/-- Two-scale base case on an exact m-by-k rectangle. -/
theorem exact_base (f : Nat→Nat) (m k p : Nat) (hm : 0<m) (hk : 0<k)
    (hkm : k≤m) (_hp : 0<p) (hS : 0<mass f 0 (m*k))
    (ha : Avoid f (m*k) m p) :
    m*k<6*p*p*heavy f (m*k) (2*p*p*p) := by
  let S := mass f 0 (m*k)
  let A := fun j=>mass f (j*k) k
  let B := fun w=>mass f (w*m) m
  let H := fun j=>if S≤p*m*A j then 1 else 0
  let g := fun w=>if w<k ∧ S≤2*p*p*k*B w then 1 else 0
  let bad := fun i=>if g (i/m)=0 then f i else 0
  let R := mass (touch g k m) 0 m
  let G := mass g 0 k
  let HC := mass H 0 m
  have hA : mass A 0 m=S := (grid0 f m k).symm
  have hH : m<p*HC := by
    have h := ha 0 k hk (by simp)
    simp only [Nat.zero_add] at h
    change m<p*heavy A m p at h
    unfold heavy at h
    rw [hA] at h
    exact h
  have hg1 : ∀ w, g w≤1 := by intro w; simp [g]; split <;> omega
  have hgk : g k=0 := by simp [g]
  have hrow : ∀ j, 0≤j → j<0+m →
      S*H j≤S*touch g k m j+p*m*mass bad (j*k) k := by
    intro j _ _
    by_cases h : S≤p*m*A j
    · simp only [H,h,ite_true,Nat.mul_one]
      by_cases ht : touch g k m j=1
      · rw [ht,Nat.mul_one]; omega
      · have ht' : ¬(g (j*k/m)=1 ∨ g (j*k/m+1)=1) := by
          intro h'; apply ht; simp [touch,h']
        have h0 : g (j*k/m)=0 := by
          have h1 := hg1 (j*k/m)
          have h2 : g (j*k/m)≠1 := fun e=>ht' (Or.inl e)
          omega
        have h1 : g (j*k/m+1)=0 := by
          have h2 := hg1 (j*k/m+1)
          have h3 : g (j*k/m+1)≠1 := fun e=>ht' (Or.inr e)
          omega
        have he : mass bad (j*k) k=A j := by
          apply mass_congr
          intro i hi hj
          rcases crossing j k m i hm hkm hi hj with e|e
          · simp [bad,e,h0]
          · simp [bad,e,h1]
        rw [he]
        exact Nat.le_trans h (Nat.le_add_left _ _)
    · simp [H,h]
  have hsum := mass_mono _ _ 0 m hrow
  rw [mass_mul,mass_plus,mass_mul,mass_mul,← grid0 bad m k] at hsum
  change S*HC≤S*R+p*m*mass bad 0 (m*k) at hsum
  have hbadcell : ∀ w, 0≤w → w<0+k →
      (2*p*p*k)*mass bad (w*m) m≤S := by
    intro w _ hw
    have hwm : w<k := by omega
    by_cases h : S≤2*p*p*k*B w
    · have hgw : g w=1 := by simp [g,hwm,h]
      have he : mass bad (w*m) m=0 := by
        rw [mass_congr _ (fun _=>0) _ _ (by
          intro i hi hj
          simp [bad,cell_div i w m hi hj,hgw]),mass_const,Nat.mul_zero]
      rw [he,Nat.mul_zero]; omega
    · have hgw : g w=0 := by simp [g,h]
      have he : mass bad (w*m) m=B w := by
        apply mass_congr
        intro i hi hj
        simp [bad,cell_div i w m hi hj,hgw]
      rw [he]
      omega
  have hbadsum := mass_mono _ _ 0 k hbadcell
  rw [mass_mul,mass_const,← grid0 bad k m,Nat.mul_comm k m] at hbadsum
  have hbad : (2*p*p)*mass bad 0 (m*k)≤S := by
    apply Nat.le_of_mul_le_mul_left _ hk
    simpa only [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using hbadsum
  have h2 : 2*((p*HC)*S)≤(2*p*R)*S+m*S := calc
    2*((p*HC)*S)=(2*p)*(S*HC) := by ac_rfl
    _≤(2*p)*(S*R+p*m*mass bad 0 (m*k)) := Nat.mul_le_mul_left _ hsum
    _=(2*p*R)*S+m*((2*p*p)*mass bad 0 (m*k)) := by rw [Nat.mul_add]; ac_rfl
    _≤(2*p*R)*S+m*S := Nat.add_le_add_left (Nat.mul_le_mul_left _ hbad) _
  have hR : m<2*p*R := by
    have h : m*S<(p*HC)*S := Nat.mul_lt_mul_of_pos_right hH hS
    exact Nat.lt_of_mul_lt_mul_right (show m*S<(2*p*R)*S by omega)
  have ht := touch_bound g k m hk hm hkm hgk
  change k*R≤3*m*G at ht
  have hG : k<6*p*G := by
    apply Nat.lt_of_mul_lt_mul_left (a:=m)
    calc
      m*k<(2*p*R)*k := Nat.mul_lt_mul_of_pos_right hR hk
      _=(2*p)*(k*R) := by ac_rfl
      _≤(2*p)*(3*m*G) := Nat.mul_le_mul_left _ ht
      _=m*(6*p*G) := by grind
  let F := fun i=>if S≤(2*p*p*p)*(m*k)*f i then 1 else 0
  have hwindow : ∀ w, 0≤w → w<0+k → m*g w≤p*mass F (w*m) m := by
    intro w _ hw
    by_cases h : g w=1
    · have hg : S≤2*p*p*k*B w := by
        by_cases hn : S≤2*p*p*k*B w
        · exact hn
        · simp [g,hn] at h
      have hb : w*m+m≤m*k := by
        have h' : (w+1)*m≤k*m := Nat.mul_le_mul_right _ (by omega)
        rw [Nat.add_mul,Nat.one_mul,Nat.mul_comm k m] at h'
        exact h'
      have hW := ha (w*m) 1 (by decide) (by simpa using hb)
      have hW' : m<p*heavy (fun i=>f (w*m+i)) m p := by
        simpa [mass] using hW
      unfold heavy at hW'
      rw [mass_shift] at hW'
      change m<p*mass (fun i=>if B w≤p*m*f (w*m+i) then 1 else 0) 0 m at hW'
      have hcomp : ∀ i, 0≤i → i<0+m →
          (if B w≤p*m*f (w*m+i) then 1 else 0)≤F (w*m+i) := by
        intro i _ _
        by_cases hh : B w≤p*m*f (w*m+i)
        · have hs : S≤(2*p*p*p)*(m*k)*f (w*m+i) := calc
            S≤2*p*p*k*B w := hg
            _≤(2*p*p*k)*(p*m*f (w*m+i)) := Nat.mul_le_mul_left _ hh
            _=_ := by ac_rfl
          simp [hh,F,hs]
        · simp [hh]
      have hmass := mass_mono _ _ 0 m hcomp
      rw [mass_shift,Nat.add_zero] at hmass
      have hP := Nat.mul_le_mul_left p hmass
      rw [h,Nat.mul_one]
      omega
    · have h0 : g w=0 := by have hh:=hg1 w; omega
      simp [h0]
  have hF := mass_mono _ _ 0 k hwindow
  rw [mass_mul,mass_mul,← grid0 F k m,Nat.mul_comm k m] at hF
  change m*G≤p*mass F 0 (m*k) at hF
  change m*k<6*p*p*mass F 0 (m*k)
  calc
    m*k<m*(6*p*G) := Nat.mul_lt_mul_of_pos_left hG hm
    _=(6*p)*(m*G) := by ac_rfl
    _≤(6*p)*(p*mass F 0 (m*k)) := Nat.mul_le_mul_left _ hF
    _=_ := by ac_rfl


theorem mass_pos (f : Nat→Nat) (h n : Nat) (hn : 0<n)
    (hf : ∀ i, 0<f i) : 0<mass f h n := by
  cases n with
  | zero => omega
  | succ n =>
    rw [mass_succ]
    have h := hf (h+n)
    omega

/-- Embedding a local heavy set into a global threshold, preserving all indices. -/
theorem heavy_embed (f : Nat→Nat) (n h k q r : Nat)
    (H : ∀ i, i<k →
      mass (fun j=>f (h+j)) 0 k≤q*k*f (h+i) →
      mass f 0 n≤r*n*f (h+i)) :
    heavy (fun i=>f (h+i)) k q≤
      mass (fun i=>if mass f 0 n≤r*n*f i then 1 else 0) h k := by
  unfold heavy
  have hc : ∀ i, 0≤i → i<0+k →
      (if mass (fun j=>f (h+j)) 0 k≤q*k*f (h+i) then 1 else 0)≤
      (if mass f 0 n≤r*n*f (h+i) then 1 else 0) := by
    intro i _ hi
    by_cases h' : mass (fun j=>f (h+j)) 0 k≤q*k*f (h+i)
    · have h'' := H i (by omega) h'
      simp [h',h'']
    · simp [h']
  have hb := mass_mono _ _ 0 k hc
  calc
    _≤mass (fun i=>if mass f 0 n≤r*n*f (h+i) then 1 else 0) 0 k := hb
    _=_ := by
      simpa only [Nat.add_zero] using (mass_shift
        (fun i=>if mass f 0 n≤r*n*f i then 1 else 0) h 0 k)

def denom (p d : Nat) : Nat := 12*p*p*p*(2*p)^d

/-- Base case for arbitrary lengths, not merely multiples of m. -/
theorem arbitrary_base (f : Nat→Nat) (n m p : Nat) (hm : 0<m) (hn : m≤n)
    (hn2 : n<m*m) (hp : 0<p) (hf : ∀ i, 0<f i)
    (ha : Avoid f n m p) : n<denom p 0*heavy f n (denom p 0) := by
  let k := n/m
  let L := m*k
  let Q := denom p 0
  have hQ : Q=12*p*p*p := by simp [Q,denom]
  have hk : 0<k := Nat.div_pos hn hm
  have hkm : k≤m := Nat.le_of_lt ((Nat.div_lt_iff_lt_mul hm).2 hn2)
  obtain ⟨h,hh,hcov,hS⟩ := choose_group f n m hm hn
  change h+L≤n at hh
  change n≤2*L at hcov
  change mass f 0 n≤2*mass f h L at hS
  have hL : 0<L := Nat.mul_pos hm hk
  let g := fun i=>f (h+i)
  have hg : ∀ i, 0<g i := fun i=>hf (h+i)
  have hga := avoid_sub f n m p h L ha hh
  have hb := exact_base g m k p hm hk hkm hp (mass_pos g 0 L hL hg) hga
  change L<6*p*p*heavy g L (2*p*p*p) at hb
  have he : heavy g L (2*p*p*p)≤heavy f n Q := by
    let T := fun i=>if mass f 0 n≤Q*n*f i then 1 else 0
    have H := heavy_embed f n h L (2*p*p*p) Q (by
      intro i _ hi
      rw [mass_shift,Nat.add_zero] at hi
      calc
        mass f 0 n≤2*mass f h L := hS
        _≤2*((2*p*p*p)*L*f (h+i)) := Nat.mul_le_mul_left _ hi
        _=(4*p*p*p)*L*f (h+i) := by grind
        _≤Q*n*f (h+i) := by
          apply Nat.mul_le_mul_right
          apply Nat.mul_le_mul
          · rw [hQ]; grind
          · omega)
    exact Nat.le_trans H (mass_subset T 0 n h L (by omega) (by omega))
  change n<Q*heavy f n Q
  calc
    n≤2*L := hcov
    _<2*(6*p*p*heavy g L (2*p*p*p)) := Nat.mul_lt_mul_of_pos_left hb (by decide)
    _=(12*p*p)*heavy g L (2*p*p*p) := by grind
    _≤Q*heavy f n Q := by
      apply Nat.mul_le_mul _ he
      rw [hQ]
      simpa using Nat.mul_le_mul_left (12*p*p) (show 1≤p by omega)

theorem denom_succ (p d : Nat) : denom p (d+1)=2*p*denom p d := by
  unfold denom
  rw [Nat.pow_succ]
  ac_rfl

/-- For m^(d+1)≤n<m^(d+2), every positive sequence avoiding sparse
    m-groupings at threshold 1/p fails sparsity at threshold 1/denom(p,d).
    The condition is literal all offsets and all integer widths. -/
theorem avoidance_lower (m p d : Nat) (hm : 1<m) (hp : 0<p)
    (f : Nat→Nat) (n : Nat) (hlo : m^(d+1)≤n) (hhi : n<m^(d+2))
    (hf : ∀ i, 0<f i) (ha : Avoid f n m p) :
    n<denom p d*heavy f n (denom p d) := by
  induction d generalizing f n with
  | zero =>
    apply arbitrary_base f n m p (by omega) _ _ hp hf ha
    · simpa using hlo
    · simpa [Nat.pow_succ] using hhi
  | succ d ih =>
    let k := n/m
    let L := m*k
    let Q := denom p d
    let U := denom p (d+1)
    have hU : U=2*p*Q := denom_succ p d
    have hmp : 0<m := by omega
    have hml : m≤n := by
      have h := Nat.pow_le_pow_right hmp (show 1≤d+1+1 by omega)
      exact Nat.le_trans (by simpa using h) hlo
    have hk : 0<k := Nat.div_pos hml hmp
    have hkl : m^(d+1)≤k := by
      apply (Nat.le_div_iff_mul_le hmp).2
      rw [← Nat.pow_succ]
      exact hlo
    have hkh : k<m^(d+2) := by
      apply (Nat.div_lt_iff_lt_mul hmp).2
      rw [← Nat.pow_succ]
      exact hhi
    obtain ⟨h,hh,hcov,hS⟩ := choose_group f n m hmp hml
    change h+L≤n at hh
    change n≤2*L at hcov
    change mass f 0 n≤2*mass f h L at hS
    let S := mass f h L
    let A := fun j=>mass f (h+j*k) k
    let H := fun j=>if S≤p*m*A j then 1 else 0
    let F := fun i=>if mass f 0 n≤U*n*f i then 1 else 0
    have hA : mass A 0 m=S := by
      change mass (fun j=>mass f (h+j*k) k) 0 m=mass f h L
      have hgrid := grid0 (fun i=>f (h+i)) m k
      rw [mass_shift,Nat.add_zero] at hgrid
      simpa only [mass_shift] using hgrid.symm
    have hH : m<p*mass H 0 m := by
      have h' := ha h k hk hh
      change m<p*heavy A m p at h'
      unfold heavy at h'
      rw [hA] at h'
      exact h'
    have hblock : ∀ j, 0≤j → j<0+m →
        k*H j≤Q*mass F (h+j*k) k := by
      intro j _ hj
      by_cases hg : S≤p*m*A j
      · let t := h+j*k
        let g := fun i=>f (t+i)
        have hbound : t+k≤n := by
          have h' : (j+1)*k≤m*k := Nat.mul_le_mul_right _ (by omega)
          rw [Nat.add_mul,Nat.one_mul] at h'
          dsimp [t]
          change h+m*k≤n at hh
          omega
        have hgA := avoid_sub f n m p t k ha hbound
        have hgpos : ∀ i, 0<g i := fun i=>hf (t+i)
        have hi := ih g k hkl hkh hgpos hgA
        change k<Q*heavy g k Q at hi
        have hc : heavy g k Q≤mass F t k := by
          apply heavy_embed
          intro i _ hloc
          rw [mass_shift,Nat.add_zero] at hloc
          change S≤p*m*mass f t k at hg
          change mass f 0 n≤U*n*f (t+i)
          calc
            mass f 0 n≤2*S := hS
            _≤2*(p*m*mass f t k) := Nat.mul_le_mul_left _ hg
            _=(2*p*m)*mass f t k := by ac_rfl
            _≤(2*p*m)*(Q*k*f (t+i)) := Nat.mul_le_mul_left _ hloc
            _=U*L*f (t+i) := by rw [hU]; dsimp [L]; ac_rfl
            _≤U*n*f (t+i) := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (by omega))
        have hprod := Nat.mul_le_mul_left Q hc
        simp only [H,hg,ite_true,Nat.mul_one]
        change k≤Q*mass F t k
        omega
      · simp [H,hg]
    have hsum := mass_mono _ _ 0 m hblock
    rw [mass_mul,mass_mul] at hsum
    have hgrid : mass (fun j=>mass F (h+j*k) k) 0 m=mass F h L := by
      have h' := grid0 (fun i=>F (h+i)) m k
      rw [mass_shift,Nat.add_zero] at h'
      simpa only [mass_shift] using h'.symm
    rw [hgrid] at hsum
    have hF : mass F h L≤mass F 0 n := mass_subset F 0 n h L (by omega) (by omega)
    have hb : L<p*Q*mass F 0 n := calc
      L<(p*mass H 0 m)*k := Nat.mul_lt_mul_of_pos_right hH hk
      _=p*(k*mass H 0 m) := by ac_rfl
      _≤p*(Q*mass F h L) := Nat.mul_le_mul_left _ hsum
      _≤p*Q*mass F 0 n := by
        rw [← Nat.mul_assoc]
        exact Nat.mul_le_mul_left _ hF
    change n<U*mass F 0 n
    calc
      n≤2*L := hcov
      _<2*(p*Q*mass F 0 n) := Nat.mul_lt_mul_of_pos_left hb (by decide)
      _=U*mass F 0 n := by rw [hU]; ac_rfl

/-- Reciprocal rational sparsity at denominator r≥denom is impossible
    under avoidance, since the heavy threshold weakens and count cap shrinks. -/
theorem no_short_sparse_counterexample (m p d r : Nat) (hm : 1<m) (hp : 0<p)
    (f : Nat→Nat) (n : Nat) (hlo : m^(d+1)≤n) (hhi : n<m^(d+2))
    (hf : ∀ i, 0<f i) (hr : denom p d≤r)
    (hs : r*heavy f n r≤n) :
    ∃ h k, 0<k ∧ h+m*k≤n ∧
      p*heavy (fun j=>mass f (h+j*k) k) m p≤m := by
  by_cases hn : ∃ h k, 0<k ∧ h+m*k≤n ∧
      p*heavy (fun j=>mass f (h+j*k) k) m p≤m
  · exact hn
  exfalso
  have ha : Avoid f n m p := by
    intro h k hk hb
    by_cases h' : p*heavy (fun j=>mass f (h+j*k) k) m p≤m
    · exact False.elim (hn ⟨h,k,hk,hb,h'⟩)
    · omega
  have H := avoidance_lower m p d hm hp f n hlo hhi hf ha
  have hc : heavy f n (denom p d)≤heavy f n r := by
    unfold heavy
    apply mass_mono
    intro i _ _
    by_cases h : mass f 0 n≤denom p d*n*f i
    · have h' : mass f 0 n≤r*n*f i := Nat.le_trans h
          (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ hr))
      simp [h,h']
    · simp [h]
  have hh := Nat.mul_le_mul hr hc
  omega

#print axioms choose_group
#print axioms touch_bound
#print axioms exact_base
#print axioms arbitrary_base
#print axioms avoidance_lower
#print axioms no_short_sparse_counterexample

end SparsityLower112
