import Lean

/-!
Generic arithmetic model for a bivariate equigenerated monomial ideal.
`Gen a` says that x^a y^(d-a) is a generator; endpoints 0 and d are present.
`Sums Gen k s` enumerates exactly k generator x-exponents, without assuming
that all integer points of a convex hull are products. The one-step
reduction condition is precisely I^(R+1) ⊆ (x^d,y^d) I^R in this model.
The gcd/residue, socle-gap, and all-defect block-window theorems below
are kernel checked. The ring-theoretic interpretation of this arithmetic
model and reduction from homogeneous to monomial witnesses are supplied
in the accompanying manuscript.
-/

namespace Bivariate104

def Sums (Gen : Nat → Prop) : Nat → Nat → Prop
  | 0, s => s = 0
  | k+1, s => ∃ a t, Gen a ∧ Sums Gen k t ∧ s = t+a

def Reduce (Gen : Nat → Prop) (d R : Nat) : Prop :=
  ∀ s, Sums Gen (R+1) s →
    Sums Gen R s ∨ ∃ t, Sums Gen R t ∧ s = t+d

theorem append {Gen : Nat → Prop} {k t a : Nat}
    (ht : Sums Gen k t) (ha : Gen a) : Sums Gen (k+1) (t+a) :=
  ⟨a,t,ha,ht,rfl⟩

theorem upper {Gen : Nat → Prop} {d : Nat} (hG : ∀ a, Gen a → a ≤ d) :
    ∀ k s, Sums Gen k s → s ≤ k*d := by
  intro k
  induction k with
  | zero =>
    intro s h
    change s = 0 at h
    simp [h]
  | succ k ih =>
    intro s h
    rcases h with ⟨a,t,ha,ht,rfl⟩
    have := ih t ht
    have := hG a ha
    rw [Nat.succ_mul]
    omega

theorem pad {Gen : Nat → Prop} (h0 : Gen 0) :
    ∀ k m s, Sums Gen k s → Sums Gen (k+m) s := by
  intro k m
  induction m with
  | zero => intro s h; simpa using h
  | succ m ih =>
    intro s h
    simpa [Nat.add_assoc] using append (ih s h) h0

theorem pure {Gen : Nat → Prop} {d : Nat} (h0 : Gen 0) (hd : Gen d) :
    ∀ k q, q ≤ k → Sums Gen k (q*d) := by
  intro k
  induction k with
  | zero =>
    intro q hq
    have : q=0 := by omega
    subst q
    simp [Sums]
  | succ k ih =>
    intro q hq
    by_cases h : q≤k
    · simpa using append (ih q h) h0
    · have hq' : q=k+1 := by omega
      subst q
      simpa [Nat.succ_mul] using append (ih k (by omega)) hd

theorem reduce_next {Gen : Nat → Prop} {d R : Nat}
    (h : Reduce Gen d R) : Reduce Gen d (R+1) := by
  intro s hs
  rcases hs with ⟨a,t,ha,ht,rfl⟩
  rcases h t ht with ht' | ⟨u,hu,htu⟩
  · exact Or.inl (append ht' ha)
  · right
    refine ⟨u+a, append hu ha, ?_⟩
    omega

theorem reduce_iterate {Gen : Nat → Prop} {d R : Nat}
    (h : Reduce Gen d R) : ∀ m, Reduce Gen d (R+m) := by
  intro m
  induction m with
  | zero => simpa using h
  | succ m ih => simpa [Nat.add_assoc] using reduce_next ih

theorem descend {Gen : Nat → Prop} {d R : Nat}
    (h : Reduce Gen d R) :
    ∀ m s, Sums Gen (R+m) s →
      ∃ t q, Sums Gen R t ∧ q ≤ m ∧ s = t+q*d := by
  intro m
  induction m with
  | zero =>
    intro s hs
    exact ⟨s,0,by simpa using hs,by omega,by simp⟩
  | succ m ih =>
    intro s hs
    have hred := reduce_iterate h m
    rcases hred s hs with hs' | ⟨u,hu,hsu⟩
    · rcases ih s hs' with ⟨t,q,ht,hq,hst⟩
      exact ⟨t,q,ht,by omega,hst⟩
    · rcases ih u hu with ⟨t,q,ht,hq,hut⟩
      refine ⟨t,q+1,ht,by omega,?_⟩
      rw [Nat.add_mul]
      omega

theorem same_residue_at_reduction {Gen : Nat → Prop} {d R k s : Nat}
    (h0 : Gen 0) (h : Reduce Gen d R) (hs : Sums Gen k s) :
    ∃ t, Sums Gen R t ∧ t % d = s % d := by
  by_cases hk : k ≤ R
  · have hp := pad h0 k (R-k) s hs
    have he : k+(R-k)=R := by omega
    rw [he] at hp
    exact ⟨s,hp,rfl⟩
  · have he : k=R+(k-R) := by omega
    rw [he] at hs
    rcases descend h (k-R) s hs with ⟨t,q,ht,hq,rfl⟩
    exact ⟨t,ht,by simp [Nat.add_mod]⟩

def Gap (Gen : Nat → Prop) (k g : Nat) : Prop :=
  ∃ x, Sums Gen k x ∧ Sums Gen k (x+g)

theorem residue_forces_gap {Gen : Nat → Prop} {d R k s g : Nat}
    (h0 : Gen 0) (hd : Gen d) (hG : ∀ a, Gen a → a ≤ d)
    (hD : 0 < d) (hR : Reduce Gen d R) (hs : Sums Gen k s)
    (hres : s % d = g) : Gap Gen R g := by
  rcases same_residue_at_reduction h0 hR hs with ⟨t,ht,hr⟩
  have htbound := upper hG R t ht
  have hdiv : t/d ≤ R := by
    exact (Nat.div_le_iff_le_mul hD).2 (by omega)
  have he : (t/d)*d + g = t := by
    have hmod := Nat.mod_add_div t d
    rw [hr.trans hres] at hmod
    rw [Nat.mul_comm d (t/d)] at hmod
    omega
  refine ⟨(t/d)*d,pure h0 hd R (t/d) hdiv,?_⟩
  rw [he]
  exact ht

theorem gap_persists {Gen : Nat → Prop} {k g : Nat}
    (h0 : Gen 0) (h : Gap Gen k g) : ∀ m, Gap Gen (k+m) g := by
  intro m
  rcases h with ⟨x,hx,hy⟩
  exact ⟨x,pad h0 k m x hx,pad h0 k m (x+g) hy⟩

-- Membership and socle formulas; subtraction is guarded by the product bound.
def Member (Gen : Nat → Prop) (d k u v : Nat) : Prop :=
  ∃ s, Sums Gen k s ∧ s ≤ k*d ∧ s ≤ u ∧ k*d-s ≤ v

def Socle (Gen : Nat → Prop) (d k u v : Nat) : Prop :=
  ¬ Member Gen d k u v ∧ Member Gen d k (u+1) v ∧ Member Gen d k u (v+1)

def Adjacent (Gen : Nat → Prop) (k a b : Nat) : Prop :=
  Sums Gen k a ∧ Sums Gen k b ∧ a < b ∧
    ∀ c, a < c → c < b → ¬ Sums Gen k c

theorem socle_iff_adjacent {Gen : Nat → Prop} {d k u v : Nat}
    (hG : ∀ a, Gen a → a ≤ d) :
    Socle Gen d k u v ↔
      ∃ a b, Adjacent Gen k a b ∧ u+1=b ∧ v+1=k*d-a := by
  constructor
  · rintro ⟨hn,⟨b,hb,hbnd,hbu,hbv⟩,⟨a,ha,hand,hau,hav⟩⟩
    have hnb : ¬ b≤u := by
      intro h; exact hn ⟨b,hb,hbnd,h,hbv⟩
    have hna : ¬ k*d-a≤v := by
      intro h; exact hn ⟨a,ha,hand,hau,h⟩
    have hb' : u+1=b := by omega
    have ha' : v+1=k*d-a := by omega
    refine ⟨a,b,⟨ha,hb,by omega,?_⟩,hb',ha'⟩
    intro c hac hcb hc
    exact hn ⟨c,hc,upper hG k c hc,by omega,by omega⟩
  · rintro ⟨a,b,⟨ha,hb,hab,hn⟩,hu,hv⟩
    have ha' := upper hG k a ha
    have hb' := upper hG k b hb
    refine ⟨?_,⟨b,hb,hb',by omega,by omega⟩,⟨a,ha,ha',by omega,by omega⟩⟩
    rintro ⟨c,hc,hc',hcu,hcv⟩
    exact hn c (by omega) (by omega) hc

theorem adjacent_degree {Gen : Nat → Prop} {d k a b u v : Nat}
    (hG : ∀ a, Gen a → a ≤ d)
    (h : Adjacent Gen k a b) (hu : u+1=b) (hv : v+1=k*d-a) :
    u+v+2 = k*d+(b-a) := by
  have := upper hG k a h.1
  have := h.2.2.1
  omega

theorem sums_dvd {Gen : Nat → Prop} {g : Nat}
    (hG : ∀ a, Gen a → g ∣ a) : ∀ k s, Sums Gen k s → g ∣ s := by
  intro k
  induction k with
  | zero =>
    intro s hs
    change s=0 at hs
    subst s
    exact Nat.dvd_zero g
  | succ k ih =>
    rintro s ⟨a,t,ha,ht,rfl⟩
    exact Nat.dvd_add (ih t ht) (hG a ha)

theorem gap_is_adjacent {Gen : Nat → Prop} {k g : Nat}
    (hg : 0<g) (hG : ∀ a, Gen a → g ∣ a) (h : Gap Gen k g) :
    ∃ a b, Adjacent Gen k a b ∧ b-a=g := by
  rcases h with ⟨a,ha,hb⟩
  refine ⟨a,a+g,⟨ha,hb,by omega,?_⟩,by omega⟩
  intro c hac hcb hc
  have hdiv : g ∣ c-a := Nat.dvd_sub (sums_dvd hG k c hc) (sums_dvd hG k a ha)
  have hge := Nat.le_of_dvd (by omega : 0<c-a) hdiv
  omega

theorem all_later_min_gap {Gen : Nat → Prop} {d R k s g : Nat}
    (h0 : Gen 0) (hd : Gen d) (hG : ∀ a, Gen a → a ≤ d)
    (hdiv : ∀ a, Gen a → g ∣ a) (hg : 0<g) (hD : 0<d)
    (hR : Reduce Gen d R) (hs : Sums Gen k s) (hres : s % d=g) :
    ∀ m, (∃ a b, Adjacent Gen (R+m) a b ∧ b-a=g) ∧
      ∀ a b, Adjacent Gen (R+m) a b → g ≤ b-a := by
  intro m
  have hgap := residue_forces_gap h0 hd hG hD hR hs hres
  refine ⟨gap_is_adjacent hg hdiv (gap_persists h0 hgap m),?_⟩
  intro a b hab
  have hsub := Nat.dvd_sub (sums_dvd hdiv (R+m) b hab.2.1)
    (sums_dvd hdiv (R+m) a hab.1)
  have hpos := hab.2.2.1
  exact Nat.le_of_dvd (by omega) hsub


theorem sums_add {Gen : Nat → Prop} {k x : Nat} (hx : Sums Gen k x) :
    ∀ l y, Sums Gen l y → Sums Gen (k+l) (x+y) := by
  intro l
  induction l with
  | zero =>
    intro y hy
    change y=0 at hy
    subst y
    simpa using hx
  | succ l ih =>
    rintro y ⟨a,t,ha,ht,rfl⟩
    simpa [Nat.add_assoc] using append (ih t ht) ha

def Reach (Gen : Nat → Prop) (d r : Nat) : Prop :=
  ∃ k s, Sums Gen k s ∧ s % d = r % d

theorem reach_zero (Gen : Nat → Prop) (d : Nat) : Reach Gen d 0 :=
  ⟨0,0,rfl,rfl⟩

theorem reach_gen {Gen : Nat → Prop} {d a : Nat} (ha : Gen a) :
    Reach Gen d a :=
  ⟨1,a,by simpa using append (show Sums Gen 0 0 from rfl) ha,rfl⟩

theorem reach_add {Gen : Nat → Prop} {d a b : Nat}
    (ha : Reach Gen d a) (hb : Reach Gen d b) :
    Reach Gen d (a+b) := by
  rcases ha with ⟨k,s,hs,hsa⟩
  rcases hb with ⟨l,t,ht,htb⟩
  refine ⟨k+l,s+t,sums_add hs l t ht,?_⟩
  rw [Nat.add_mod s t d,Nat.add_mod a b d,hsa,htb]

theorem reach_scale {Gen : Nat → Prop} {d a : Nat} (ha : Reach Gen d a) :
    ∀ m, Reach Gen d (m*a) := by
  intro m
  induction m with
  | zero => simpa using reach_zero Gen d
  | succ m ih => simpa [Nat.succ_mul] using reach_add ih ha

theorem reach_sub {Gen : Nat → Prop} {d a b : Nat}
    (hd : 0<d) (ha : Reach Gen d a) (hb : Reach Gen d b) (hab : b≤a) :
    Reach Gen d (a-b) := by
  rcases reach_add ha (reach_scale hb (d-1)) with ⟨k,s,hs,hmod⟩
  refine ⟨k,s,hs,hmod.trans ?_⟩
  have he : a+(d-1)*b = (a-b)+d*b := by
    have hh : d = (d-1)+1 := by omega
    calc
      a+(d-1)*b = (a-b)+((d-1)*b+b) := by omega
      _ = (a-b)+d*b := by
        conv => rhs; rw [hh,Nat.add_mul,Nat.one_mul]
  rw [he,Nat.add_mod]
  simp

private theorem least_nat (P : Nat → Prop) (hex : ∃ n, P n) :
    ∃ n, P n ∧ ∀ m, P m → n≤m := by
  classical
  rcases hex with ⟨n,hn⟩
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : ∃ m, m<n ∧ P m
    · rcases h with ⟨m,hm,hPm⟩
      exact ih m hm hPm
    · refine ⟨n,hn,?_⟩
      intro m hPm
      by_cases hle : n≤m
      · exact hle
      · exact False.elim (h ⟨m,by omega,hPm⟩)

theorem gcd_reachable {Gen : Nat → Prop} {d g : Nat}
    (hd : Gen d) (hD : 0<d)
    (hcommon : ∀ a, Gen a → g ∣ a)
    (hgreatest : ∀ c, (∀ a, Gen a → c ∣ a) → c ∣ g) :
    Reach Gen d g := by
  obtain ⟨h,⟨hh,hreach⟩,hmin⟩ :=
    least_nat (fun x => 0<x ∧ Reach Gen d x) ⟨d,hD,reach_gen hd⟩
  have hhd : h≤d := hmin d ⟨hD,reach_gen hd⟩
  have hhdiv : ∀ a, Gen a → h ∣ a := by
    intro a ha
    have hle : (a/h)*h ≤ a := by
      have hm := Nat.mod_add_div a h
      rw [Nat.mul_comm h (a/h)] at hm
      omega
    have hrem := reach_sub hD (reach_gen ha) (reach_scale hreach (a/h)) hle
    have he : a-(a/h)*h = a%h := by
      have hm := Nat.mod_add_div a h
      rw [Nat.mul_comm h (a/h)] at hm
      omega
    rw [he] at hrem
    by_cases hz : a%h=0
    · exact Nat.dvd_iff_mod_eq_zero.2 hz
    · have hsmall := Nat.mod_lt a hh
      have hlarge := hmin (a%h) ⟨by omega,hrem⟩
      omega
  have h_g : h ∣ g := hgreatest h hhdiv
  have g_h : g ∣ h := by
    by_cases hEq : h=d
    · rw [hEq]; exact hcommon d hd
    · rcases hreach with ⟨k,s,hs,hmod⟩
      have hmod' : s%d=h := hmod.trans (Nat.mod_eq_of_lt (by omega))
      have hsdiv := sums_dvd hcommon k s hs
      have hdd := hcommon d hd
      have hmul : g ∣ d*(s/d) := Nat.dvd_trans hdd (Nat.dvd_mul_right d (s/d))
      have hsub := Nat.dvd_sub hsdiv hmul
      have he : s-d*(s/d)=h := by
        have hm := Nat.mod_add_div s d
        omega
      rwa [he] at hsub
  have he := Nat.dvd_antisymm h_g g_h
  rwa [he] at hreach

/-- Exact gcd version of the generic gap theorem. `hgreatest` is the standard
    divisibility characterization of the gcd of the generator exponents. -/
theorem all_later_min_gap_gcd {Gen : Nat → Prop} {d R g : Nat}
    (h0 : Gen 0) (hd : Gen d) (hG : ∀ a, Gen a → a ≤ d)
    (hcommon : ∀ a, Gen a → g ∣ a)
    (hgreatest : ∀ c, (∀ a, Gen a → c ∣ a) → c ∣ g)
    (hg : 0<g) (hD : 0<d) (hRpos : 1≤R)
    (hR : Reduce Gen d R) :
    ∀ m, (∃ a b, Adjacent Gen (R+m) a b ∧ b-a=g) ∧
      ∀ a b, Adjacent Gen (R+m) a b → g ≤ b-a := by
  have hgd := Nat.le_of_dvd hD (hcommon d hd)
  by_cases he : g=d
  · intro m
    have hgap : Gap Gen (R+m) g := by
      rw [he]
      exact ⟨0,by simpa using pure h0 hd (R+m) 0 (by omega),
        by simpa using pure h0 hd (R+m) 1 (by omega)⟩
    refine ⟨gap_is_adjacent hg hcommon hgap,?_⟩
    intro a b hab
    have hsub := Nat.dvd_sub (sums_dvd hcommon (R+m) b hab.2.1)
      (sums_dvd hcommon (R+m) a hab.1)
    have hpos := hab.2.2.1
    exact Nat.le_of_dvd (by omega) hsub
  · rcases gcd_reachable hd hD hcommon hgreatest with ⟨k,s,hs,hres⟩
    have hres' : s%d=g := hres.trans (Nat.mod_eq_of_lt (by omega))
    exact all_later_min_gap h0 hd hG hcommon hg hD hR hs hres'

/-- The arithmetic form of `v(I^(R+m)) = d*(R+m)+g-2`:
    the stated degree is attained and is a lower bound for every socle. -/
theorem all_later_socle_min {Gen : Nat → Prop} {d R g : Nat}
    (h0 : Gen 0) (hd : Gen d) (hG : ∀ a, Gen a → a ≤ d)
    (hcommon : ∀ a, Gen a → g ∣ a)
    (hgreatest : ∀ c, (∀ a, Gen a → c ∣ a) → c ∣ g)
    (hg : 0<g) (hD : 0<d) (hRpos : 1≤R)
    (hR : Reduce Gen d R) :
    ∀ m, (∃ u v, Socle Gen d (R+m) u v ∧ u+v+2=(R+m)*d+g) ∧
      ∀ u v, Socle Gen d (R+m) u v → (R+m)*d+g ≤ u+v+2 := by
  intro m
  obtain ⟨⟨a,b,hab,hgap⟩,hmin⟩ :=
    all_later_min_gap_gcd h0 hd hG hcommon hgreatest hg hD hRpos hR m
  have hb := upper hG (R+m) b hab.2.1
  have hlt := hab.2.2.1
  have ha := upper hG (R+m) a hab.1
  have hu : b-1+1=b := by omega
  have hv : ((R+m)*d-a-1)+1=(R+m)*d-a := by omega
  refine ⟨⟨b-1,(R+m)*d-a-1,(socle_iff_adjacent hG).2 ⟨a,b,hab,hu,hv⟩,?_⟩,?_⟩
  · have h := adjacent_degree hG hab hu hv
    omega
  · intro u v huv
    obtain ⟨a',b',hab',hu',hv'⟩ := (socle_iff_adjacent hG).1 huv
    have h := adjacent_degree hG hab' hu' hv'
    have h' := hmin a' b' hab'
    omega


/-- The reduction recurrence also gives the reverse inclusion using pure factors. -/
theorem sumset_reduction_iff {Gen : Nat → Prop} {d R m s : Nat}
    (h0 : Gen 0) (hd : Gen d) (hR : Reduce Gen d R) :
    Sums Gen (R+m) s ↔
      ∃ t q, Sums Gen R t ∧ q≤m ∧ s=t+q*d := by
  constructor
  · exact descend hR m s
  · rintro ⟨t,q,ht,hq,rfl⟩
    exact sums_add ht m (q*d) (pure h0 hd m q hq)

/-- The j-th closed length-d block contains residue positions 0 through d.
    Its endpoints are included in every actual block by the pure generators. -/
def Block (Gen : Nat → Prop) (d k j r : Nat) : Prop :=
  r≤d ∧ Sums Gen k (j*d+r)

theorem block_window {Gen : Nat → Prop} {d R m j r : Nat}
    (h0 : Gen 0) (hd : Gen d) (hG : ∀ a, Gen a → a≤d)
    (hD : 0<d) (hRp : 1≤R) (hR : Reduce Gen d R)
    (hj : j<R+m) :
    Block Gen d (R+m) j r ↔
      ∃ i, i<R ∧ i≤j ∧ j≤i+m ∧ Block Gen d R i r := by
  constructor
  · rintro ⟨hr,hs⟩
    by_cases hlt : 0<r ∧ r<d
    · obtain ⟨t,q,ht,hq,he⟩ := descend hR m (j*d+r) hs
      have hbound := upper hG R t ht
      have hmod : t%d=r := by
        have h1 : (j*d+r)%d=r := by simp [Nat.add_mod, Nat.mod_eq_of_lt hlt.2]
        have h2 : (t+q*d)%d=t%d := by simp [Nat.add_mod]
        exact h2.symm.trans (he ▸ h1)
      have htEq : t=(t/d)*d+r := by
        have h1 := Nat.mod_add_div t d
        rw [hmod,Nat.mul_comm d (t/d)] at h1
        omega
      have hi : t/d<R := by
        have h1 : t/d≤R := (Nat.div_le_iff_le_mul hD).2 (by omega)
        by_cases heq : t/d=R
        · rw [heq] at htEq
          omega
        · omega
      have hjEq : j=t/d+q := by
        have hh : j*d=(t/d+q)*d := by
          rw [Nat.add_mul]
          omega
        exact (Nat.eq_of_mul_eq_mul_right hD hh)
      exact ⟨t/d,hi,by omega,by omega,hr,htEq ▸ ht⟩
    · have hends : r=0 ∨ r=d := by omega
      let i := min j (R-1)
      have hi : i<R := by
        dsimp [i]
        have := Nat.min_le_right j (R-1)
        omega
      have hij : i≤j := Nat.min_le_left _ _
      have hjm : j≤i+m := by
        dsimp [i]
        rw [Nat.min_def]
        split <;> omega
      refine ⟨i,hi,hij,hjm,hr,?_⟩
      rcases hends with h|h
      · subst r
        simpa using pure h0 hd R i (by omega)
      · subst r
        simpa [Nat.add_mul] using pure h0 hd R (i+1) (by omega)
  · rintro ⟨i,hi,hij,hjm,hr,hs⟩
    refine ⟨hr,(sumset_reduction_iff h0 hd hR).2 ?_⟩
    refine ⟨i*d+r,j-i,hs,by omega,?_⟩
    have hh : j=i+(j-i) := by omega
    calc
      j*d+r = (i+(j-i))*d+r := by rw [← hh]
      _ = i*d+r+(j-i)*d := by rw [Nat.add_mul]; omega

/-- At and after window width R, the family of nonempty windows is
    exactly the same as for m=R-1: prefixes, the full block set, suffixes. -/
theorem windows_stabilize_forward {R m j : Nat}
    (hRp : 1≤R) (hm : R-1≤m) (hj : j<R+m) :
    ∃ j', j'<R+(R-1) ∧
      ∀ i, i<R → (i≤j ∧ j≤i+m ↔ i≤j' ∧ j'≤i+(R-1)) := by
  by_cases hp : j<R-1
  · exact ⟨j,by omega,fun i hi => by omega⟩
  · by_cases hf : j≤m
    · exact ⟨R-1,by omega,fun i hi => by omega⟩
    · exact ⟨j-m+(R-1),by omega,fun i hi => by omega⟩

theorem windows_stabilize_backward {R m j' : Nat}
    (hRp : 1≤R) (hm : R-1≤m) (hj' : j'<R+(R-1)) :
    ∃ j, j<R+m ∧
      ∀ i, i<R → (i≤j ∧ j≤i+m ↔ i≤j' ∧ j'≤i+(R-1)) := by
  by_cases hp : j'<R-1
  · exact ⟨j',by omega,fun i hi => by omega⟩
  · by_cases hf : j'=R-1
    · exact ⟨R-1,by omega,fun i hi => by omega⟩
    · exact ⟨j'-(R-1)+m,by omega,fun i hi => by omega⟩

theorem blocks_stabilize_forward {Gen : Nat → Prop} {d R m j : Nat}
    (h0 : Gen 0) (hd : Gen d) (hG : ∀ a, Gen a → a≤d)
    (hD : 0<d) (hRp : 1≤R) (hR : Reduce Gen d R)
    (hm : R-1≤m) (hj : j<R+m) :
    ∃ j', j'<R+(R-1) ∧
      ∀ r, Block Gen d (R+m) j r ↔ Block Gen d (R+(R-1)) j' r := by
  obtain ⟨j',hj',hw⟩ := windows_stabilize_forward hRp hm hj
  refine ⟨j',hj',?_⟩
  intro r
  rw [block_window h0 hd hG hD hRp hR hj,block_window h0 hd hG hD hRp hR hj']
  constructor
  · rintro ⟨i,hi,hij,hji,hr⟩
    obtain ⟨h1,h2⟩ := (hw i hi).1 ⟨hij,hji⟩
    exact ⟨i,hi,h1,h2,hr⟩
  · rintro ⟨i,hi,hij,hji,hr⟩
    obtain ⟨h1,h2⟩ := (hw i hi).2 ⟨hij,hji⟩
    exact ⟨i,hi,h1,h2,hr⟩

theorem blocks_stabilize_backward {Gen : Nat → Prop} {d R m j' : Nat}
    (h0 : Gen 0) (hd : Gen d) (hG : ∀ a, Gen a → a≤d)
    (hD : 0<d) (hRp : 1≤R) (hR : Reduce Gen d R)
    (hm : R-1≤m) (hj' : j'<R+(R-1)) :
    ∃ j, j<R+m ∧
      ∀ r, Block Gen d (R+m) j r ↔ Block Gen d (R+(R-1)) j' r := by
  obtain ⟨j,hj,hw⟩ := windows_stabilize_backward hRp hm hj'
  refine ⟨j,hj,?_⟩
  intro r
  rw [block_window h0 hd hG hD hRp hR hj,block_window h0 hd hG hD hRp hR hj']
  constructor
  · rintro ⟨i,hi,hij,hji,hr⟩
    obtain ⟨h1,h2⟩ := (hw i hi).1 ⟨hij,hji⟩
    exact ⟨i,hi,h1,h2,hr⟩
  · rintro ⟨i,hi,hij,hji,hr⟩
    obtain ⟨h1,h2⟩ := (hw i hi).2 ⟨hij,hji⟩
    exact ⟨i,hi,h1,h2,hr⟩

def BlockAdjacent (Gen : Nat → Prop) (d k j a b : Nat) : Prop :=
  Block Gen d k j a ∧ Block Gen d k j b ∧ a<b ∧
    ∀ c, a<c → c<b → ¬ Block Gen d k j c

theorem adjacent_in_block {Gen : Nat → Prop} {d k a b : Nat}
    (h0 : Gen 0) (hd : Gen d) (hG : ∀ a, Gen a → a≤d)
    (hD : 0<d) (hab : Adjacent Gen k a b) :
    ∃ j u v, j<k ∧ BlockAdjacent Gen d k j u v ∧ b-a=v-u := by
  let j := a/d
  let u := a%d
  have haEq : a=j*d+u := by
    dsimp [j,u]
    have hh := Nat.mod_add_div a d
    rw [Nat.mul_comm d (a/d)] at hh
    omega
  have hu : u<d := Nat.mod_lt a hD
  have hlt := hab.2.2.1
  have hbnd := upper hG k b hab.2.1
  have hj : j<k := by
    have h1 : a/d≤k := (Nat.div_le_iff_le_mul hD).2 (by omega)
    dsimp [j] at *
    by_cases hEq : a/d=k
    · rw [hEq] at haEq
      omega
    · omega
  have hb : b≤(j+1)*d := by
    by_cases hle : b≤(j+1)*d
    · exact hle
    · have hmid := pure h0 hd k (j+1) (by omega)
      have h1 : a<(j+1)*d := by rw [Nat.add_mul]; simp; omega
      exact False.elim (hab.2.2.2 _ h1 (by omega) hmid)
  let v := b-j*d
  have hv : v≤d := by
    dsimp [v]
    rw [Nat.add_mul] at hb
    simp at hb
    omega
  have hbEq : b=j*d+v := by
    dsimp [v]
    omega
  refine ⟨j,u,v,hj,⟨⟨by omega,haEq ▸ hab.1⟩,⟨hv,?_⟩,by omega,?_⟩,by omega⟩
  · rw [← hbEq]
    exact hab.2.1
  · intro c huc hcv hmem
    exact hab.2.2.2 (j*d+c) (by omega) (by omega) hmem.2

theorem block_to_adjacent {Gen : Nat → Prop} {d k j a b : Nat}
    (h : BlockAdjacent Gen d k j a b) :
    Adjacent Gen k (j*d+a) (j*d+b) := by
  refine ⟨h.1.2,h.2.1.2,by have := h.2.2.1; omega,?_⟩
  intro c hac hcb hc
  let r := c-j*d
  have hr : r≤d := by
    have := h.2.1.1
    dsimp [r]
    omega
  have he : c=j*d+r := by dsimp [r]; omega
  have hra : a<r := by omega
  have hrb : r<b := by omega
  apply h.2.2.2 r hra hrb
  refine ⟨hr,?_⟩
  rwa [← he]

def Defect (Gen : Nat → Prop) (d k E : Nat) : Prop :=
  ∃ u v, Socle Gen d k u v ∧ u+v+1=k*d+E

theorem defect_iff_block {Gen : Nat → Prop} {d k E : Nat}
    (h0 : Gen 0) (hd : Gen d) (hG : ∀ a, Gen a → a≤d) (hD : 0<d) :
    Defect Gen d k E ↔
      ∃ j a b, j<k ∧ BlockAdjacent Gen d k j a b ∧ b-a=E+1 := by
  constructor
  · rintro ⟨u,v,hs,hE⟩
    obtain ⟨a,b,hab,hu,hv⟩ := (socle_iff_adjacent hG).1 hs
    have hdeg := adjacent_degree hG hab hu hv
    obtain ⟨j,a',b',hj,hblock,hgap⟩ := adjacent_in_block h0 hd hG hD hab
    exact ⟨j,a',b',hj,hblock,by omega⟩
  · rintro ⟨j,a,b,hj,hblock,hE⟩
    have hab := block_to_adjacent hblock
    have hbnd := upper hG k (j*d+b) hab.2.1
    have hlt := hab.2.2.1
    have hu : j*d+b-1+1=j*d+b := by omega
    have hv : k*d-(j*d+a)-1+1=k*d-(j*d+a) := by omega
    refine ⟨j*d+b-1,k*d-(j*d+a)-1,(socle_iff_adjacent hG).2 ⟨_,_,hab,hu,hv⟩,?_⟩
    have hdeg := adjacent_degree hG hab hu hv
    omega

theorem blockAdjacent_congr {Gen : Nat → Prop} {d k j k' j' a b : Nat}
    (h : ∀ r, Block Gen d k j r ↔ Block Gen d k' j' r) :
    BlockAdjacent Gen d k j a b ↔ BlockAdjacent Gen d k' j' a b := by
  constructor
  · intro hA
    exact ⟨(h a).1 hA.1,(h b).1 hA.2.1,hA.2.2.1,
      fun c h1 h2 hc => hA.2.2.2 c h1 h2 ((h c).2 hc)⟩
  · intro hA
    exact ⟨(h a).2 hA.1,(h b).2 hA.2.1,hA.2.2.1,
      fun c h1 h2 hc => hA.2.2.2 c h1 h2 ((h c).1 hc)⟩

/-- All socle-degree defects (not only the minimum) are constant at and
    beyond power 2R-1, for arbitrary bivariate pure-power reduction. -/
theorem all_defects_stabilize {Gen : Nat → Prop} {d R m E : Nat}
    (h0 : Gen 0) (hd : Gen d) (hG : ∀ a, Gen a → a≤d)
    (hD : 0<d) (hRp : 1≤R) (hR : Reduce Gen d R) (hm : R-1≤m) :
    Defect Gen d (R+m) E ↔ Defect Gen d (R+(R-1)) E := by
  rw [defect_iff_block h0 hd hG hD,defect_iff_block h0 hd hG hD]
  constructor
  · rintro ⟨j,a,b,hj,hA,hE⟩
    obtain ⟨j',hj',h⟩ := blocks_stabilize_forward h0 hd hG hD hRp hR hm hj
    exact ⟨j',a,b,hj',(blockAdjacent_congr h).1 hA,hE⟩
  · rintro ⟨j',a,b,hj',hA,hE⟩
    obtain ⟨j,hj,h⟩ := blocks_stabilize_backward h0 hd hG hD hRp hR hm hj'
    exact ⟨j,a,b,hj,(blockAdjacent_congr h).2 hA,hE⟩

end Bivariate104

#print axioms Bivariate104.reduce_next
#print axioms Bivariate104.descend
#print axioms Bivariate104.same_residue_at_reduction
#print axioms Bivariate104.residue_forces_gap
#print axioms Bivariate104.socle_iff_adjacent
#print axioms Bivariate104.all_later_min_gap

#print axioms Bivariate104.gcd_reachable
#print axioms Bivariate104.all_later_min_gap_gcd
#print axioms Bivariate104.all_later_socle_min

#print axioms Bivariate104.block_window
#print axioms Bivariate104.windows_stabilize_forward
#print axioms Bivariate104.windows_stabilize_backward
#print axioms Bivariate104.defect_iff_block
#print axioms Bivariate104.all_defects_stabilize
