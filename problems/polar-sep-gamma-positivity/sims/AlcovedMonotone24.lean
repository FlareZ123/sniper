import Std

/-! Independent exact arithmetic and structural checks for Gorenstein type-A
alcoved polytopes. The root-normalized integer potential model is literal;
no finite graph enumeration or external axioms. The Ehrhart/poset counting
and geometric steps remain analytic in the accompanying manuscript. -/
namespace AlcovedMonotone24

-- A missing ordered root inequality has an explicit integer witness.
def spike {V : Type} [DecidableEq V] (a b x : V) : Int :=
  if x = a then 1 else if x = b then -1 else 0

def feasible {V : Type} (E : V -> V -> Prop) (x : V -> Int) : Prop :=
  forall a b, E a b -> x a - x b <= 1

theorem spike_valid {V : Type} [DecidableEq V] (E : V -> V -> Prop)
    (a b : V) (hab : a ≠ b) (missing : ¬ E a b) : feasible E (spike a b) := by
  intro u v huv
  by_cases hu : u = a
  . subst u
    have hv : v ≠ b := by intro h; subst v; exact missing huv
    by_cases hva : v = a <;> simp [spike, hva, hv]
  . by_cases hub : u = b <;> by_cases hva : v = a <;> by_cases hvb : v = b <;>
      simp [spike, hu, hub, hva, hvb, Ne.symm hab]

theorem spike_gap {V : Type} [DecidableEq V] (a b : V) (hab : a ≠ b) :
    spike a b a - spike a b b = 2 := by
  have hba : b ≠ a := Ne.symm hab
  simp [spike, hba]

theorem normalized_inclusion_iff {V : Type} [DecidableEq V]
    (E F : V -> V -> Prop) (r : V) (loopless : forall a, ¬ F a a) :
    (forall x : V -> Int, x r = 0 -> feasible E x -> feasible F x) ↔
      (forall a b, F a b -> E a b) := by
  constructor
  . intro inc a b hab
    apply Classical.byContradiction
    intro hm
    have hn : a ≠ b := by intro he; subst b; exact loopless a hab
    let x : V -> Int := fun v => spike a b v - spike a b r
    have hr : x r = 0 := by simp [x]
    have he : feasible E x := by
      intro u v huv
      have hs := spike_valid E a b hn hm u v huv
      dsimp [x]
      omega
    have hf := inc x hr he a b hab
    have hg := spike_gap a b hn
    dsimp [x] at hf
    omega
  . intro inc x _ he a b hab
    exact he a b (inc a b hab)

-- Primitive facet slack is one. The weighted residue transform is exact.
theorem shifted_arc (k t c ma mb fa fb : Int)
    (slack : k*c-ma+mb=1) :
    fa-fb<=t*c ↔ 2*fa+ma-(2*fb+mb)<=(2*t+k)*c-1 := by
  have he : (2*t+k)*c=2*(t*c)+k*c := by grind
  rw [he]
  omega

theorem weighted_residue (q c a b u v : Int) (hq : 0<q)
    (hu : 0<=u ∧ u<q) (hv : 0<=v ∧ v<q) :
    q*a+u-(q*b+v)<=q*c-1 ↔ (a-b<=c ∧ (a-b=c -> u<v)) := by
  have he : q*a+u-(q*b+v)-q*c=q*(a-b-c)+(u-v) := by grind
  constructor
  . intro h
    have hd : a-b<=c := by
      apply Classical.byContradiction
      intro hn
      have hm := Int.mul_le_mul_of_nonneg_left (by omega : 1<=a-b-c) (by omega : 0<=q)
      simp at hm
      omega
    refine ⟨hd, ?_⟩
    intro eq
    have hz : a-b-c=0 := by omega
    rw [hz, Int.mul_zero] at he
    omega
  . rintro ⟨hd, ht⟩
    by_cases hz : a-b=c
    . have hh := ht hz
      have hz0 : a-b-c=0 := by omega
      rw [hz0, Int.mul_zero] at he
      omega
    . have hm := Int.mul_le_mul_of_nonneg_left (by omega : a-b-c<= -1) (by omega : 0<=q)
      simp at hm
      omega

def parity (k m h : Int) : Int := (m-k*h)%2

theorem cost_unique (k ma mb c e : Int) (hk : 0<k)
    (h1 : k*c-ma+mb=1) (h2 : k*e-ma+mb=1) : c=e := by
  have hm : k*c=k*e := by omega
  have hz : k*(c-e)=0 := by grind
  rcases Int.mul_eq_zero.mp hz with h|h
  . omega
  . omega

theorem tight_rank (k c ma mb a b : Int)
    (slack : k*c-ma+mb=1) (ht : a-b=c) :
    (k*a-ma)-(k*b-mb)=1 := by
  have he : k*a-k*b=k*(a-b) := by grind
  rw [ht] at he
  omega

theorem tight_parity (k c ma mb a b : Int)
    (slack : k*c-ma+mb=1) (ht : a-b=c) :
    parity k ma a + parity k mb b = 1 := by
  have hr := tight_rank k c ma mb a b slack ht
  unfold parity
  omega

theorem root_out_parity (k c m h : Int) (slack : k*c+m=1)
    (ht : h= -c) : parity k m h=1 := by
  have he : k*h= -(k*c) := by rw [ht, Int.mul_neg]
  unfold parity
  omega

theorem parity_reflection (k m h : Int) :
    parity k (-m) (-1-h)=(k-parity k m h)%2 := by
  have he : -m-k*(-1-h)=k-(m-k*h) := by grind
  simp only [parity, he]
  omega

theorem residue_cap_odd (T u p : Int) (hp : p=0 ∨ p=1) :
    (0<=2*u+p ∧ 2*u+p<2*T+1) ↔ (0<=u ∧ u<=T-p) := by
  rcases hp with hp|hp <;> subst p <;> omega

theorem residue_cap_even (T u p : Int) (hp : p=0 ∨ p=1) :
    (0<=2*u+p ∧ 2*u+p<2*T+2) ↔ (0<=u ∧ u<=T) := by
  rcases hp with hp|hp <;> subst p <;> omega

-- Actual weighted height system with root cap, not merely a local edge rule.
def heights {V : Type} (E : V -> V -> Prop) (c : V -> V -> Int)
    (r : V) (h : V -> Int) : Prop :=
  h r=0 ∧ (forall a b, E a b -> h a-h b<=c a b) ∧
    (forall a, E a r -> h a<=c a r-1)

def tight {V : Type} (E : V -> V -> Prop) (c : V -> V -> Int)
    (r : V) (h : V -> Int) (a b : V) : Prop :=
  a≠r ∧ b≠r ∧ E a b ∧ h a-h b=c a b

def respects {V : Type} (edge : V -> V -> Prop) (pos : V -> Nat) : Prop :=
  forall a b, edge a b -> pos a<pos b

theorem heights_mono {V : Type} (E F : V -> V -> Prop) (c e : V -> V -> Int)
    (r : V) (h : V -> Int) (inc : forall a b, F a b -> E a b)
    (cost : forall a b, F a b -> c a b=e a b) (hp : heights E c r h) :
    heights F e r h := by
  refine ⟨hp.1, ?_, ?_⟩
  . intro a b hab
    rw [←cost a b hab]
    exact hp.2.1 a b (inc a b hab)
  . intro a hab
    rw [←cost a r hab]
    exact hp.2.2 a (inc a r hab)

theorem extension_mono {V : Type} (E F : V -> V -> Prop) (c e : V -> V -> Int)
    (r : V) (h : V -> Int) (pos : V -> Nat) (inc : forall a b, F a b -> E a b)
    (cost : forall a b, F a b -> c a b=e a b)
    (hp : respects (tight E c r h) pos) : respects (tight F e r h) pos := by
  intro a b hb
  exact hp a b ⟨hb.1, hb.2.1, inc a b hb.2.2.1, hb.2.2.2.trans (cost a b hb.2.2.1).symm⟩

def reflectHeight {V : Type} [DecidableEq V] (r : V) (h : V -> Int) (v : V) : Int :=
  if v=r then 0 else -1-h v

theorem reflect_involutive {V : Type} [DecidableEq V] (r : V) (h : V -> Int)
    (hr : h r=0) : reflectHeight r (reflectHeight r h)=h := by
  funext v
  by_cases hv : v=r
  . subst v; simp [reflectHeight,hr]
  . simp [reflectHeight,hv]
    omega

theorem reflect_heights {V : Type} [DecidableEq V] (E : V -> V -> Prop) (c : V -> V -> Int)
    (r : V) (h : V -> Int) (loopless : forall a, ¬ E a a)
    (hh : heights E c r h) :
    heights (fun a b => E b a) (fun a b => c b a) r (reflectHeight r h) := by
  refine ⟨by simp [reflectHeight], ?_, ?_⟩
  . intro a b hab
    by_cases ha : a=r
    . subst a
      have hb : b≠r := by intro he; subst b; exact loopless r hab
      have old := hh.2.2 b hab
      simp [reflectHeight,hb]
      omega
    . by_cases hb : b=r
      . subst b
        have old := hh.2.1 r a hab
        have hr := hh.1
        simp [reflectHeight,ha]
        omega
      . have old := hh.2.1 b a hab
        simp [reflectHeight,ha,hb]
        omega
  . intro a hab
    have ha : a≠r := by intro he; subst a; exact loopless r hab
    have old := hh.2.1 r a hab
    simp [reflectHeight,ha]
    have hr := hh.1
    omega

theorem reflect_heights_iff {V : Type} [DecidableEq V] (E : V -> V -> Prop) (c : V -> V -> Int)
    (r : V) (h : V -> Int) (loopless : forall a, ¬ E a a) (hr : h r=0) :
    heights E c r h ↔
    heights (fun a b => E b a) (fun a b => c b a) r (reflectHeight r h) := by
  constructor
  . exact reflect_heights E c r h loopless
  . intro hh
    have hback := reflect_heights (fun a b => E b a) (fun a b => c b a)
      r (reflectHeight r h) loopless hh
    rw [reflect_involutive r h hr] at hback
    exact hback

theorem reflect_tight_iff {V : Type} [DecidableEq V] (E : V -> V -> Prop) (c : V -> V -> Int)
    (r : V) (h : V -> Int) (a b : V) :
    tight (fun a b => E b a) (fun a b => c b a) r (reflectHeight r h) a b ↔
      tight E c r h b a := by
  by_cases ha : a=r
  . simp [tight,ha]
  . by_cases hb : b=r
    . simp [tight,hb]
    . simp [tight,ha,hb,reflectHeight]
      omega

-- Every tight generator connects opposite parities. The whole run class
-- remains valid under independent reordering of each run.
theorem permute_weighted_runs {V : Type} (E : V -> V -> Prop) (c : V -> V -> Int)
    (r : V) (h m : V -> Int) (k : Int) (old new : V -> Nat) (block : Nat -> Nat)
    (slack : forall a b, E a b -> k*c a b-m a+m b=1)
    (mono : forall i j, i<=j -> block i<=block j)
    (same : forall a, block (new a)=block (old a))
    (uniform : forall a b, block (old a)=block (old b) -> parity k (m a) (h a)=parity k (m b) (h b))
    (valid : respects (tight E c r h) old) : respects (tight E c r h) new := by
  intro a b hab
  have oldlt := valid a b hab
  have hp := tight_parity k (c a b) (m a) (m b) (h a) (h b) (slack a b hab.2.2.1) hab.2.2.2
  have diff : block (old a)≠block (old b) := by
    intro eq
    have hpar := uniform a b eq
    omega
  have hb := mono (old a) (old b) (by omega)
  have hn : block (new a)<block (new b) := by rw [same,same]; omega
  apply Classical.byContradiction
  intro hh
  have hbad := mono (new b) (new a) (by omega)
  omega

-- The directed-cycle obstruction rules out all negative algebraic dilations.
def psum (f : Nat -> Int) : Nat -> Int
  | 0 => 0
  | n+1 => psum f n+f n

theorem psum_mul (k : Int) (f : Nat -> Int) (n : Nat) :
    psum (fun i => k*f i) n=k*psum f n := by
  induction n with
  | zero => simp [psum]
  | succ n ih => simp only [psum,ih,Int.mul_add]

theorem psum_cycle_slack (k : Int) (c m : Nat -> Int) (n : Nat)
    (h : forall i, i<n -> k*c i-m i+m (i+1)=1) :
    k*psum c n-m 0+m n=(n:Int) := by
  induction n with
  | zero => simp [psum]; omega
  | succ n ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hn := h n (by omega)
    simp only [psum, Int.mul_add, Int.natCast_succ]
    omega

theorem psum_cycle_feasible (t : Int) (c f : Nat -> Int) (n : Nat)
    (h : forall i, i<n -> f i-f (i+1)<=t*c i) :
    f 0-f n<=t*psum c n := by
  induction n with
  | zero => simp [psum]
  | succ n ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hn := h n (by omega)
    simp only [psum, Int.mul_add]
    omega

theorem no_negative_cycle (k t : Int) (c m f : Nat -> Int) (n : Nat)
    (hk : 0<k) (ht : t<0) (hn : 0<n) (hm : m 0=m n) (hf : f 0=f n)
    (slack : forall i, i<n -> k*c i-m i+m (i+1)=1)
    (ok : forall i, i<n -> f i-f (i+1)<=t*c i) : False := by
  have h1 := psum_cycle_slack k c m n slack
  have h2 := psum_cycle_feasible t c f n ok
  have hc : 0<psum c n := by
    apply Classical.byContradiction
    intro hh
    have hh2 : psum c n<=0 := by omega
    have hm2 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0<=k) hh2
    omega
  have hbad := Int.mul_neg_of_neg_of_pos ht hc
  omega

-- Formal coefficient cancellation: reflection equality proves L=H even
-- for the difference between two families of run classes.
def zshift (f : Nat -> Int) : Nat -> Int
  | 0 => 0
  | n+1 => f n

theorem reflection_balance (B L H : Nat -> Int)
    (h : forall n, B n+L n+zshift H n=B n+H n+zshift L n) : L=H := by
  funext n
  induction n with
  | zero => have h0 := h 0; simp [zshift] at h0; omega
  | succ n ih => have hn := h (n+1); simp [zshift] at hn; omega

theorem difference_balance (B1 L1 H1 B2 L2 H2 : Nat -> Int)
    (h1 : forall n, B1 n+L1 n+zshift H1 n=B1 n+H1 n+zshift L1 n)
    (h2 : forall n, B2 n+L2 n+zshift H2 n=B2 n+H2 n+zshift L2 n) :
    (fun n => L2 n-L1 n)=(fun n => H2 n-H1 n) := by
  rw [reflection_balance B1 L1 H1 h1, reflection_balance B2 L2 H2 h2]


-- Coordinate Euclidean division and its inverse, including negative values.
theorem divide_shifted (k t m f : Int) (hq : 0<2*t+k) :
    let q := 2*t+k
    let h := (2*f+m)/q
    let w := (2*f+m)%q
    2*f+m=q*h+w ∧ 0<=w ∧ w<q ∧ w%2=parity k m h := by
  dsimp
  have hd := Int.emod_add_mul_ediv (2*f+m) (2*t+k)
  have hw := Int.emod_nonneg (2*f+m) (by omega : 2*t+k ≠ 0)
  have hlt := Int.emod_lt_of_pos (2*f+m) hq
  have he : (2*t+k)*((2*f+m)/(2*t+k))=2*(t*((2*f+m)/(2*t+k)))+k*((2*f+m)/(2*t+k)) := by grind
  refine ⟨by omega, hw, hlt, ?_⟩
  unfold parity
  omega

theorem reconstruct_shifted (k t m h w : Int) (hq : 0<2*t+k)
    (hw : 0<=w ∧ w<2*t+k) (hp : w%2=parity k m h) :
    let q := 2*t+k
    let f := (q*h+w-m)/2
    2*f+m=q*h+w ∧ (2*f+m)/q=h ∧ (2*f+m)%q=w := by
  dsimp
  unfold parity at hp
  have he : (2*t+k)*h=2*(t*h)+k*h := by grind
  have hmod : ((2*t+k)*h+w-m)%2=0 := by omega
  have hd := Int.emod_add_mul_ediv ((2*t+k)*h+w-m) 2
  have eq : 2*(((2*t+k)*h+w-m)/2)+m=(2*t+k)*h+w := by omega
  refine ⟨eq, ?_, ?_⟩
  . rw [eq]
    exact ((Int.ediv_emod_unique (q:=h) (r:=w) hq).mpr ⟨by omega, hw.1, hw.2⟩).1
  . rw [eq]
    exact ((Int.ediv_emod_unique (q:=h) (r:=w) hq).mpr ⟨by omega, hw.1, hw.2⟩).2

-- All weighted arc constraints, including root arcs, in one equivalence.
theorem all_arcs_iff {V : Type} [DecidableEq V]
    (E : V -> V -> Prop) (c : V -> V -> Int) (r : V) (m h w : V -> Int) (k q : Int)
    (hq : 0<q) (_loopless : forall a, ¬ E a a)
    (hr : h r=0) (wr : w r=0) (mr : m r=0)
    (slack : forall a b, E a b -> k*c a b-m a+m b=1)
    (hw : forall a, 0<=w a ∧ w a<q) (hp : forall a, w a%2=parity k (m a) (h a)) :
    (forall a b, E a b -> q*h a+w a-(q*h b+w b)<=q*c a b-1) ↔
      (heights E c r h ∧ forall a b, tight E c r h a b -> w a<w b) := by
  constructor
  . intro hf
    have hl : forall a b, E a b -> h a-h b<=c a b ∧ (h a-h b=c a b -> w a<w b) := by
      intro a b hab
      exact (weighted_residue q (c a b) (h a) (h b) (w a) (w b) hq (hw a) (hw b)).mp (hf a b hab)
    refine ⟨⟨hr, fun a b hab => (hl a b hab).1, ?_⟩, ?_⟩
    . intro a har
      have he := hl a r har
      have hw0 := (hw a).1
      by_cases hh : h a-h r=c a r
      . have hs := he.2 hh
        omega
      . omega
    . intro a b hab
      exact (hl a b hab.2.2.1).2 hab.2.2.2
  . rintro ⟨hh, ht ⟩ a b hab
    apply (weighted_residue q (c a b) (h a) (h b) (w a) (w b) hq (hw a) (hw b)).mpr
    refine ⟨hh.2.1 a b hab, ?_⟩
    intro eq
    by_cases ha : a=r
    . subst a
      have hs := slack r b hab
      have hc : h b= -c r b := by omega
      have hp1 := root_out_parity k (c r b) (m b) (h b) (by omega) hc
      have hpb := hp b
      have hwb := (hw b).1
      omega
    . by_cases hb : b=r
      . subst b
        have hs := hh.2.2 a hab
        omega
      . exact ht a b ⟨ha, hb, hab, eq⟩

-- Global root-normalized lattice-point model and its exact coordinate map.
def latticePoint {V : Type} (E : V -> V -> Prop) (c : V -> V -> Int)
    (r : V) (t : Int) (f : V -> Int) : Prop :=
  f r=0 ∧ forall a b, E a b -> f a-f b<=t*c a b

def residuePoint {V : Type} (E : V -> V -> Prop) (c : V -> V -> Int)
    (r : V) (m : V -> Int) (k q : Int) (h w : V -> Int) : Prop :=
  heights E c r h ∧ w r=0 ∧
  (forall a, 0<=w a ∧ w a<q ∧ w a%2=parity k (m a) (h a)) ∧
  (forall a b, tight E c r h a b -> w a<w b)

def divideHeight {V : Type} (k t : Int) (m f : V -> Int) (a : V) : Int := (2*f a+m a)/(2*t+k)
def divideResidue {V : Type} (k t : Int) (m f : V -> Int) (a : V) : Int := (2*f a+m a)%(2*t+k)
def recoverPotential {V : Type} (k t : Int) (m h w : V -> Int) (a : V) : Int := ((2*t+k)*h a+w a-m a)/2

theorem lattice_to_residue {V : Type} [DecidableEq V]
    (E : V -> V -> Prop) (c : V -> V -> Int) (r : V) (m f : V -> Int) (k t : Int)
    (hq : 0<2*t+k) (loopless : forall a, ¬ E a a) (mr : m r=0)
    (slack : forall a b, E a b -> k*c a b-m a+m b=1)
    (hf : latticePoint E c r t f) :
    residuePoint E c r m k (2*t+k) (divideHeight k t m f) (divideResidue k t m f) := by
  let h := divideHeight k t m f
  let w := divideResidue k t m f
  have hr : h r=0 := by simp [h,divideHeight,hf.1,mr]
  have wr : w r=0 := by simp [w,divideResidue,hf.1,mr]
  have hd : forall a, 2*f a+m a=(2*t+k)*h a+w a ∧ 0<=w a ∧ w a<2*t+k ∧ w a%2=parity k (m a) (h a) := by
    intro a
    exact divide_shifted k t (m a) (f a) hq
  have hArc : forall a b, E a b -> (2*t+k)*h a+w a-((2*t+k)*h b+w b)<=(2*t+k)*c a b-1 := by
    intro a b hab
    have hh := (shifted_arc k t (c a b) (m a) (m b) (f a) (f b) (slack a b hab)).mp (hf.2 a b hab)
    rw [(hd a).1,(hd b).1] at hh
    exact hh
  have he := (all_arcs_iff E c r m h w k (2*t+k) hq loopless hr wr mr slack
    (fun a => ⟨(hd a).2.1,(hd a).2.2.1⟩) (fun a => (hd a).2.2.2)).mp hArc
  exact ⟨he.1,wr,(fun a => (hd a).2),he.2⟩

theorem residue_to_lattice {V : Type} [DecidableEq V]
    (E : V -> V -> Prop) (c : V -> V -> Int) (r : V) (m h w : V -> Int) (k t : Int)
    (hq : 0<2*t+k) (loopless : forall a, ¬ E a a) (mr : m r=0)
    (slack : forall a b, E a b -> k*c a b-m a+m b=1)
    (hw : residuePoint E c r m k (2*t+k) h w) :
    latticePoint E c r t (recoverPotential k t m h w) := by
  let f := recoverPotential k t m h w
  have hr : f r=0 := by simp [f,recoverPotential,hw.1.1,hw.2.1,mr]
  have hd : forall a, 2*f a+m a=(2*t+k)*h a+w a := by
    intro a
    exact (reconstruct_shifted k t (m a) (h a) (w a) hq
      ⟨(hw.2.2.1 a).1,(hw.2.2.1 a).2.1 ⟩ (hw.2.2.1 a).2.2).1
  have ha := (all_arcs_iff E c r m h w k (2*t+k) hq loopless hw.1.1 hw.2.1 mr slack
    (fun a => ⟨(hw.2.2.1 a).1,(hw.2.2.1 a).2.1⟩) (fun a => (hw.2.2.1 a).2.2)).mpr ⟨hw.1,hw.2.2.2⟩
  refine ⟨hr, ?_⟩
  intro a b hab
  have hh := ha a b hab
  rw [← (hd a), ← (hd b)] at hh
  exact (shifted_arc k t (c a b) (m a) (m b) (f a) (f b) (slack a b hab)).mpr hh

theorem recover_after_division {V : Type} (k t : Int) (m f : V -> Int) (hq : 0<2*t+k) :
    recoverPotential k t m (divideHeight k t m f) (divideResidue k t m f)=f := by
  funext a
  have hd := (divide_shifted k t (m a) (f a) hq).1
  unfold recoverPotential divideHeight divideResidue
  omega

theorem divide_after_recovery {V : Type} (k t : Int) (m h w : V -> Int) (hq : 0<2*t+k)
    (hw : forall a, 0<=w a ∧ w a<2*t+k ∧ w a%2=parity k (m a) (h a)) :
    divideHeight k t m (recoverPotential k t m h w)=h ∧
    divideResidue k t m (recoverPotential k t m h w)=w := by
  constructor
  . funext a
    exact (reconstruct_shifted k t (m a) (h a) (w a) hq
      ⟨(hw a).1,(hw a).2.1 ⟩ (hw a).2.2).2.1
  . funext a
    exact (reconstruct_shifted k t (m a) (h a) (w a) hq
      ⟨(hw a).1,(hw a).2.1 ⟩ (hw a).2.2).2.2

#print axioms divide_shifted
#print axioms reconstruct_shifted
#print axioms all_arcs_iff
#print axioms lattice_to_residue
#print axioms residue_to_lattice
#print axioms recover_after_division
#print axioms divide_after_recovery

#print axioms normalized_inclusion_iff
#print axioms shifted_arc
#print axioms weighted_residue
#print axioms cost_unique
#print axioms tight_rank
#print axioms tight_parity
#print axioms root_out_parity
#print axioms parity_reflection
#print axioms residue_cap_odd
#print axioms residue_cap_even
#print axioms heights_mono
#print axioms extension_mono
#print axioms reflect_heights_iff
#print axioms reflect_tight_iff
#print axioms permute_weighted_runs
#print axioms no_negative_cycle
#print axioms reflection_balance
#print axioms difference_balance
end AlcovedMonotone24
