import Std

namespace SignedBoxOmega104

abbrev Vec (k : Nat) := Fin k -> Nat

def vadd {k : Nat} (a b : Vec k) : Vec k := fun i => a i + b i

def zeroVec (k : Nat) : Vec k := fun _ => 0

def clamp {k : Nat} (B : Nat) (v : Vec k) : Vec k := fun i => min B (v i)

def residual {k : Nat} (B : Nat) (v : Vec k) : Vec k := fun i => v i - B

def bounded {k : Nat} (B : Nat) (t : Vec k) : Prop := forall i, t i <= B

def freeOn {k : Nat} (B : Nat) (t w : Vec k) : Prop := forall i, 0 < w i -> t i = B

def leVec {k : Nat} (a b : Vec k) : Prop := forall i, a i <= b i

def supports {k : Nat} (J : Fin k -> Prop) (u : Vec k) : Prop := forall i, 0 < u i -> J i

/-- A bounded threshold cannot distinguish a vector from its clipped pattern. -/
theorem threshold_clamp {k : Nat} (B : Nat) (b v : Vec k) (hb : bounded B b) :
    leVec b v <-> leVec b (clamp B v) := by
  constructor
  · intro h i
    exact Nat.le_min.mpr ⟨hb i, h i⟩
  · intro h i
    exact Nat.le_trans (h i) (Nat.min_le_right B (v i))

theorem clamp_bounded {k : Nat} (B : Nat) (v : Vec k) : bounded B (clamp B v) := by
  intro i
  exact Nat.min_le_left B (v i)

theorem residual_free {k : Nat} (B : Nat) (v : Vec k) :
    freeOn B (clamp B v) (residual B v) := by
  intro i h
  simp [residual] at h
  exact Nat.min_eq_left (by omega)

theorem clamp_add_residual {k : Nat} (B : Nat) (v : Vec k) :
    vadd (clamp B v) (residual B v) = v := by
  funext i
  simp only [vadd, clamp, residual]
  omega

theorem clamp_box {k : Nat} (B : Nat) (t w : Vec k) (ht : bounded B t)
    (hw : freeOn B t w) : clamp B (vadd t w) = t := by
  funext i
  simp only [clamp, vadd]
  by_cases h : w i = 0
  · simp [h, Nat.min_eq_right (ht i)]
  · rw [hw i (by omega)]
    omega

/-- Full finite-box equivalence, including empty free coordinate sets and B=0. -/
theorem box_iff {k : Nat} (B : Nat) (t v : Vec k) :
    clamp B v = t <-> bounded B t /\ Exists (fun w : Vec k => freeOn B t w /\ vadd t w = v) := by
  constructor
  · intro h
    subst t
    exact ⟨clamp_bounded B v, residual B v, residual_free B v, clamp_add_residual B v⟩
  · rintro ⟨ht,w,hw,he⟩
    rw [← he]
    exact clamp_box B t w ht hw

/-- The antichain lists need not themselves be minimal; only exact threshold
    coverage and a finite coordinate bound are used. -/
def permitted {k : Nat} (T : Fin k -> List (Vec k)) (J : Fin k -> Prop) (v : Vec k) : Prop :=
    forall i, J i -> Not (Exists (fun b => b ∈ T i /\ leVec b v))

theorem permitted_clamp {k : Nat} (B : Nat) (T : Fin k -> List (Vec k))
    (hT : forall i b, b ∈ T i -> bounded B b) (J : Fin k -> Prop) (v : Vec k) :
    permitted T J v <-> permitted T J (clamp B v) := by
  constructor
  · intro h i hi hb
    obtain ⟨b,hb,hb2⟩ := hb
    exact h i hi ⟨b,hb,(threshold_clamp B b v (hT i b hb)).mpr hb2⟩
  · intro h i hi hb
    obtain ⟨b,hb,hb2⟩ := hb
    exact h i hi ⟨b,hb,(threshold_clamp B b v (hT i b hb)).mp hb2⟩

theorem permitted_box {k : Nat} (B : Nat) (T : Fin k -> List (Vec k))
    (hT : forall i b, b ∈ T i -> bounded B b) (J : Fin k -> Prop)
    (t w : Vec k) (ht : bounded B t) (hw : freeOn B t w) :
    permitted T J (vadd t w) <-> permitted T J t := by
  rw [permitted_clamp B T hT J (vadd t w), clamp_box B t w ht hw]

/-- Exact source bullet condition in a commutative group (written with its
    subtraction operation). phi is the factorization map. -/
def bullet {k : Nat} {G : Type} [Sub G] (phi : Vec k -> G)
    (g : Fin k -> G) (M : G -> Prop) (x : G) (u : Vec k) : Prop :=
    M (phi u - x) /\ forall i, 0 < u i -> Not (M (phi u - x - g i))

/-- Complete equivalence between the source's bullet vectors and the signed
    box representation. The assumptions are exactly the factorization map's
    additivity/image, the principal-ideal threshold description, and a
    commutative-group subtraction identity. They hold for finite torsion as
    well as torsion-free groups. -/
theorem bullet_box_iff {k : Nat} {G : Type} [Add G] [Sub G]
    (phi : Vec k -> G) (g : Fin k -> G) (M : G -> Prop)
    (hadd : forall a b, phi (vadd a b) = phi a + phi b)
    (himage : forall y, M y <-> Exists (fun v => phi v = y))
    (hgroup : forall a b c d : G, a-b=c+d <-> a-d=b+c)
    (B : Nat) (T : Fin k -> List (Vec k))
    (hT : forall i b, b ∈ T i -> bounded B b)
    (hthreshold : forall i v, M (phi v - g i) <-> Exists (fun b => b ∈ T i /\ leVec b v))
    (x : G) (u : Vec k) :
    bullet phi g M x u <-> Exists (fun J : Fin k -> Prop =>
      Exists (fun t : Vec k => Exists (fun w : Vec k =>
        supports J u /\ bounded B t /\ freeOn B t w /\ permitted T J t /\
        phi u - phi w = x + phi t))) := by
  constructor
  · intro hu
    obtain ⟨v,hv⟩ := (himage (phi u-x)).mp hu.1
    let J : Fin k -> Prop := fun i => 0 < u i
    let t := clamp B v
    let w := residual B v
    have htw : vadd t w = v := clamp_add_residual B v
    have ht : bounded B t := clamp_bounded B v
    have hw : freeOn B t w := residual_free B v
    have hp : permitted T J v := by
      intro i hi hb
      apply hu.2 i hi
      rw [← hv]
      exact (hthreshold i v).mpr hb
    have hpt : permitted T J t := (permitted_clamp B T hT J v).mp hp
    have hval : phi u - x = phi t + phi w := by
      rw [← hadd, htw, hv]
    exact ⟨J,t,w,fun _ hi => hi,ht,hw,hpt,(hgroup _ _ _ _).mp hval⟩
  · rintro ⟨J,t,w,hs,ht,hw,hp,he⟩
    let v := vadd t w
    have hv : phi u - x = phi v := by
      rw [hadd]
      exact (hgroup _ _ _ _).mpr he
    have hperm : permitted T J v := (permitted_box B T hT J t w ht hw).mpr hp
    refine ⟨(himage _).mpr ⟨v,hv.symm⟩,?_⟩
    intro i hi hm
    apply hperm i (hs i hi)
    rw [hv] at hm
    exact (hthreshold i v).mp hm

/-- If a permitted box allowed a nonzero positive-side relation between J and
    the free directions, its excess would admit a forbidden atom deletion. -/
theorem signed_relation_no_positive {k : Nat} {G : Type} [Add G] [Sub G]
    (phi : Vec k -> G) (g : Fin k -> G) (M : G -> Prop)
    (hadd : forall a b, phi (vadd a b) = phi a + phi b)
    (hremove : forall a i, 0 < a i -> M (phi a - g i))
    (B : Nat) (T : Fin k -> List (Vec k))
    (hT : forall i b, b ∈ T i -> bounded B b)
    (hthreshold : forall i v, M (phi v - g i) <-> Exists (fun b => b ∈ T i /\ leVec b v))
    (J : Fin k -> Prop) (t u w : Vec k)
    (hs : supports J u) (ht : bounded B t) (hw : freeOn B t w)
    (hp : permitted T J t) (he : phi u = phi w) : u = zeroVec k := by
  have hperm := (permitted_box B T hT J t w ht hw).mpr hp
  funext i
  simp only [zeroVec]
  by_cases hz : u i = 0
  · exact hz
  · exfalso
    have hi : 0 < u i := by omega
    have hd : M (phi (vadd t u) - g i) := hremove (vadd t u) i (by change 0 < t i + u i; omega)
    rw [hadd, he, ← hadd] at hd
    exact hperm i (hs i hi) ((hthreshold i (vadd t w)).mp hd)

/-- With the reduced-monoid zero relation excluded, both sides vanish. This
    is the integer relation obstruction needed for rational cone separation. -/
theorem signed_relation_zero {k : Nat} {G : Type} [Add G] [Sub G]
    (phi : Vec k -> G) (g : Fin k -> G) (M : G -> Prop)
    (hadd : forall a b, phi (vadd a b) = phi a + phi b)
    (hremove : forall a i, 0 < a i -> M (phi a - g i))
    (hzero : forall a, phi a = phi (zeroVec k) -> a = zeroVec k)
    (B : Nat) (T : Fin k -> List (Vec k))
    (hT : forall i b, b ∈ T i -> bounded B b)
    (hthreshold : forall i v, M (phi v - g i) <-> Exists (fun b => b ∈ T i /\ leVec b v))
    (J : Fin k -> Prop) (t u w : Vec k)
    (hs : supports J u) (ht : bounded B t) (hw : freeOn B t w)
    (hp : permitted T J t) (he : phi u = phi w) : u = zeroVec k /\ w = zeroVec k := by
  have hu := signed_relation_no_positive phi g M hadd hremove B T hT hthreshold J t u w hs ht hw hp he
  exact ⟨hu,hzero w (he.symm.trans (congrArg phi hu))⟩

/-- Strictly positive grades bound all candidate word lengths, even with
    zero-score negative generators. -/
theorem grade_length {A : Type} (grade : A -> Nat) (hpos : forall a, 0 < grade a)
    (L : List A) : L.length <= (L.map grade).sum := by
  induction L with
  | nil => simp
  | cons a L ih =>
    simp only [List.length_cons,List.map_cons,List.sum_cons]
    have hp := hpos a
    omega

/-- Abstract exact word recurrence; use a group subtraction to implement
    the final atom removal. The finite positive-grade bound above makes
    the recurrence a DAG. -/
def wordVal {A G : Type} [Add G] [Zero G] (v : A -> G) : List A -> G
  | [] => 0
  | a::L => v a + wordVal v L

def wordScore {A : Type} (s : A -> Nat) (L : List A) : Nat := (L.map s).sum

def achievable {A G : Type} [Add G] [Zero G] (V : List A) (v : A -> G)
    (s : A -> Nat) (z : G) (n : Nat) : Prop :=
    Exists (fun L : List A => (forall a, a ∈ L -> a ∈ V) /\ wordVal v L = z /\ wordScore s L = n)

theorem achievable_step {A G : Type} [Add G] [Zero G] (V : List A) (v : A -> G)
    (s : A -> Nat) (z : G) (n : Nat) :
    achievable V v s z n <-> (z = 0 /\ n = 0) \/
      Exists (fun a : A => a ∈ V /\ Exists (fun z' : G => Exists (fun n' : Nat =>
        v a + z' = z /\ s a + n' = n /\ achievable V v s z' n'))) := by
  constructor
  · rintro ⟨L,hL,hz,hn⟩
    cases L with
    | nil => exact Or.inl ⟨hz.symm,hn.symm⟩
    | cons a L =>
      exact Or.inr ⟨a,hL a (List.mem_cons_self),wordVal v L,wordScore s L,hz,hn,
        L,fun b hb => hL b (List.mem_cons_of_mem _ hb),rfl,rfl⟩
  · intro h
    rcases h with ⟨hz,hn⟩ | ⟨a,ha,z',n',hz,hn,L,hL,hz',hn'⟩
    · exact ⟨[],fun b hb => False.elim (List.not_mem_nil hb),hz.symm,hn.symm⟩
    · refine ⟨a::L,?_,?_,?_⟩
      · intro b hb
        rcases List.mem_cons.mp hb with rfl | hb
        · exact ha
        · exact hL b hb
      · simp only [wordVal,hz',hz]
      · simp only [wordScore,List.map_cons,List.sum_cons] at hn' ⊢
        rw [hn',hn]

#print axioms threshold_clamp
#print axioms box_iff
#print axioms permitted_box
#print axioms bullet_box_iff
#print axioms signed_relation_zero
#print axioms grade_length
#print axioms achievable_step
end SignedBoxOmega104
