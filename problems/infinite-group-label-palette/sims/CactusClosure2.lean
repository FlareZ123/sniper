import Std

namespace CactusClosure2

set_option maxHeartbeats 0
set_option maxRecDepth 10000

inductive Color where | red | green | blue
  deriving DecidableEq, Repr

structure Vec where
  x : Int
  y : Int
  z : Int
  deriving DecidableEq, Repr

structure Count where
  x : Nat
  y : Nat
  z : Nat
  deriving DecidableEq, Repr

def zero : Count := ⟨0,0,0⟩
def add (p q : Count) : Count := ⟨p.x+q.x,p.y+q.y,p.z+q.z⟩
def unit : Color → Count
  | .red => ⟨1,0,0⟩
  | .green => ⟨0,1,0⟩
  | .blue => ⟨0,0,1⟩
def degree (p : Count) : Nat := p.x+p.y+p.z
def intVec (p : Count) : Vec := ⟨p.x,p.y,p.z⟩
def vadd (p q : Vec) : Vec := ⟨p.x+q.x,p.y+q.y,p.z+q.z⟩
def vsub (p q : Vec) : Vec := ⟨p.x-q.x,p.y-q.y,p.z-q.z⟩
def shift (i : Color) (k : Int) : Vec := match i with
  | .red => ⟨0,2*k,2*k⟩
  | .green => ⟨2*k,0,2*k⟩
  | .blue => ⟨2*k,2*k,0⟩
def degTag (d : Nat) : Nat := if d<4 then d else 4+d%4
def tagAdd (h n : Nat) : Nat := if h+n<4 then h+n else 4+(h+n)%4

theorem tagAdd_correct (d e : Nat) : tagAdd (degTag d) e = degTag (d+e) := by
  unfold tagAdd degTag
  split <;> (try split) <;> (try split) <;> omega

theorem tagBoth_correct (d e : Nat) : tagAdd (degTag d) (degTag e) = degTag (d+e) := by
  unfold tagAdd degTag
  split <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem degree_add (p q : Count) : degree (add p q) = degree p + degree q := by
  simp [degree,add]; omega
@[simp] theorem degree_unit (c : Color) : degree (unit c) = 1 := by cases c <;> decide

def project (m : Option Color) (p : Count) : Vec :=
  match m with
  | none => intVec p
  | some .red => ⟨p.x,(p.y:Int)-p.z,(p.y:Int)%2⟩
  | some .green => ⟨p.y,(p.x:Int)-p.z,(p.x:Int)%2⟩
  | some .blue => ⟨p.z,(p.x:Int)-p.y,(p.x:Int)%2⟩

def pAdd (m : Option Color) (p q : Vec) : Vec :=
  if m.isNone then vadd p q else ⟨p.x+q.x,p.y+q.y,(p.z+q.z)%2⟩

theorem project_add (m : Option Color) (p q : Count) :
    project m (add p q) = pAdd m (project m p) (project m q) := by
  cases m with
  | none => simp [project,add,pAdd,vadd,intVec]
  | some i => cases i <;> simp [project,add,pAdd] <;> congr 1 <;> omega

structure Target where
  marker : Option Color
  q : Vec
  h : Nat
  deriving DecidableEq, Repr

def rep (p : Target) : Vec := match p.marker with
  | none => p.q
  | some .red => ⟨p.q.x,p.q.z,p.q.z-p.q.y⟩
  | some .green => ⟨p.q.z,p.q.x,p.q.z-p.q.y⟩
  | some .blue => ⟨p.q.z,p.q.z-p.q.y,p.q.x⟩

def Matches (p : Target) (v : Count) : Prop :=
  project p.marker v = p.q ∧ degTag (degree v) = p.h

def primitive (v : Vec) : Prop := Nat.gcd v.x.natAbs (Nat.gcd v.y.natAbs v.z.natAbs) = 1
def robust (p q : Count) : Prop := primitive (vsub (intVec p) (intVec q))

def certified (s : Nat) (v : Vec) : Prop :=
  s=1 ∨ ((s=2 ∨ s=4 ∨ s=8) ∧ (v.x%2=1 ∨ v.y%2=1 ∨ v.z%2=1))
def gcdForm (i : Color) (v : Vec) : Nat := match i with
  | .red => Nat.gcd v.x.natAbs (v.y-v.z).natAbs
  | .green => Nat.gcd v.y.natAbs (v.x-v.z).natAbs
  | .blue => Nat.gcd v.z.natAbs (v.x-v.y).natAbs

def invForm (i j : Color) (v : Vec) : Nat :=
  if i=j then gcdForm i v else
    match i,j with
    | .red,.green | .green,.red => (v.x+v.y-v.z).natAbs
    | .red,.blue | .blue,.red => (v.x+v.z-v.y).natAbs
    | .green,.blue | .blue,.green => (v.y+v.z-v.x).natAbs
    | _,_ => 0

def Good (p q : Target) : Prop :=
  let v := vsub (rep p) (rep q)
  match p.marker,q.marker with
  | none,none => primitive v
  | some i,none | none,some i => certified (gcdForm i v) v
  | some i,some j => certified (invForm i j v) v

instance (p q : Target) : Decidable (Good p q) := by
  unfold Good
  split <;> simp only [primitive,certified] <;> infer_instance

theorem exact_rep (p : Target) (v : Count) (h : Matches p v) (hm : p.marker=none) :
    intVec v = rep p := by
  have hp := h.1
  simpa [project,rep,hm] using hp

theorem marker_rep (p : Target) (v : Count) (i : Color) (h : Matches p v) (hm : p.marker=some i) :
    ∃ k : Int, intVec v = vadd (rep p) (shift i k) := by
  have hp := h.1
  rw [hm] at hp
  cases i with
  | red =>
    refine ⟨((v.y:Int)-p.q.z)/2, ?_⟩
    have e1 := congrArg Vec.x hp; have e2 := congrArg Vec.y hp; have e3 := congrArg Vec.z hp
    simp [project] at e1 e2 e3
    simp [rep,hm,shift,vadd,intVec]
    congr 1 <;> omega
  | green =>
    refine ⟨((v.x:Int)-p.q.z)/2, ?_⟩
    have e1 := congrArg Vec.x hp; have e2 := congrArg Vec.y hp; have e3 := congrArg Vec.z hp
    simp [project] at e1 e2 e3
    simp [rep,hm,shift,vadd,intVec]
    congr 1 <;> omega
  | blue =>
    refine ⟨((v.x:Int)-p.q.z)/2, ?_⟩
    have e1 := congrArg Vec.x hp; have e2 := congrArg Vec.y hp; have e3 := congrArg Vec.z hp
    simp [project] at e1 e2 e3
    simp [rep,hm,shift,vadd,intVec]
    congr 1 <;> omega

theorem gcd_one_of_common_unit (v : Vec)
    (h : ∀ d : Nat, (d:Int) ∣ v.x → (d:Int) ∣ v.y → (d:Int) ∣ v.z → d=1) : primitive v := by
  let d := Nat.gcd v.x.natAbs (Nat.gcd v.y.natAbs v.z.natAbs)
  have h1 : d ∣ v.x.natAbs := Nat.gcd_dvd_left _ _
  have h2 : d ∣ Nat.gcd v.y.natAbs v.z.natAbs := Nat.gcd_dvd_right _ _
  have h3 : d ∣ v.y.natAbs := Nat.dvd_trans h2 (Nat.gcd_dvd_left _ _)
  have h4 : d ∣ v.z.natAbs := Nat.dvd_trans h2 (Nat.gcd_dvd_right _ _)
  apply h d
  · apply Int.natAbs_dvd_natAbs.mp; simpa using h1
  · apply Int.natAbs_dvd_natAbs.mp; simpa using h3
  · apply Int.natAbs_dvd_natAbs.mp; simpa using h4

theorem small_divisor {d s : Nat} {v : Vec}
    (hs : certified s v) (hd : d ∣ s)
    (hx : (d:Int) ∣ v.x) (hy : (d:Int) ∣ v.y) (hz : (d:Int) ∣ v.z) : d=1 := by
  rcases hs with h | ⟨h,odd⟩
  · subst s; exact Nat.dvd_one.mp hd
  have spos : 0<s := by omega
  have dle : d≤s := Nat.le_of_dvd spos hd
  have dnz : d≠0 := by intro H; subst d; simp at hd; omega
  have cases : d=1 ∨ d=2 ∨ d=3 ∨ d=4 ∨ d=5 ∨ d=6 ∨ d=7 ∨ d=8 := by omega
  rcases cases with H|H|H|H|H|H|H|H
  · exact H
  all_goals subst d
  all_goals first
    | (rcases h with H|H|H <;> subst s <;> decide +revert)
    | (rw [Int.dvd_iff_emod_eq_zero] at hx hy hz; omega)

theorem dvd_abs {d : Nat} {x : Int} (h : (d:Int) ∣ x) : d ∣ x.natAbs := by
  simpa using Int.natAbs_dvd_natAbs.mpr h

theorem gcdForm_dvd (i : Color) (v : Vec) (d : Nat)
    (hx : (d:Int) ∣ v.x) (hy : (d:Int) ∣ v.y) (hz : (d:Int) ∣ v.z) : d ∣ gcdForm i v := by
  cases i <;> simp [gcdForm]
  · exact Nat.dvd_gcd (dvd_abs hx) (dvd_abs (Int.dvd_sub hy hz))
  · exact Nat.dvd_gcd (dvd_abs hy) (dvd_abs (Int.dvd_sub hx hz))
  · exact Nat.dvd_gcd (dvd_abs hz) (dvd_abs (Int.dvd_sub hx hy))

theorem invForm_dvd (i j : Color) (v : Vec) (d : Nat)
    (hx : (d:Int) ∣ v.x) (hy : (d:Int) ∣ v.y) (hz : (d:Int) ∣ v.z) : d ∣ invForm i j v := by
  by_cases hij : i=j
  · subst j; simp [invForm]; exact gcdForm_dvd i v d hx hy hz
  cases i <;> cases j <;> simp [invForm] at hij ⊢ <;>
    first | contradiction | exact dvd_abs (Int.dvd_sub (Int.dvd_add hx hy) hz) | exact dvd_abs (Int.dvd_sub (Int.dvd_add hx hz) hy) | exact dvd_abs (Int.dvd_sub (Int.dvd_add hy hz) hx)

theorem cert_even_shift (s : Nat) (v : Vec) (i j : Color) (a b : Int)
    (h : certified s v) : certified s (vsub (vadd v (shift i a)) (shift j b)) := by
  rcases h with h | ⟨h,odd⟩
  · exact Or.inl h
  · refine Or.inr ⟨h,?_⟩
    cases i <;> cases j <;> simp [vsub,vadd,shift] <;> omega

theorem invariant (i j : Color) (v : Vec) (a b : Int) :
    invForm i j (vsub (vadd v (shift i a)) (shift j b)) = invForm i j v := by
  cases i <;> cases j <;> simp [invForm,gcdForm,vsub,vadd,shift] <;> (try congr 1) <;> first | omega | congr 1 <;> omega

theorem affine_primitive (i j : Color) (v : Vec) (a b : Int)
    (h : certified (invForm i j v) v) : primitive (vsub (vadd v (shift i a)) (shift j b)) := by
  let w := vsub (vadd v (shift i a)) (shift j b)
  apply gcd_one_of_common_unit
  intro d hx hy hz
  have hd := invForm_dvd i j w d hx hy hz
  have he : invForm i j w = invForm i j v := invariant i j v a b
  rw [he] at hd
  exact small_divisor (cert_even_shift _ v i j a b h) hd hx hy hz

theorem shift_zero (i : Color) : shift i 0 = ⟨0,0,0⟩ := by cases i <;> decide

theorem vadd_zero (v : Vec) : vadd v ⟨0,0,0⟩ = v := by cases v <;> simp [vadd]
theorem vsub_zero (v : Vec) : vsub v ⟨0,0,0⟩ = v := by cases v <;> simp [vsub]

theorem diff_shift (v w : Vec) (i j : Color) (a b : Int) :
  vsub (vadd v (shift i a)) (vadd w (shift j b)) = vsub (vadd (vsub v w) (shift i a)) (shift j b) := by
  cases v; cases w; cases i <;> cases j <;> simp [vsub,vadd,shift] <;> congr 1 <;> omega

theorem Good_sound (p q : Target) (v w : Count) (hp : Matches p v) (hq : Matches q w)
    (hg : Good p q) : robust v w := by
  unfold robust
  cases hmp : p.marker with
  | none =>
    rw [exact_rep p v hp hmp]
    cases hmq : q.marker with
    | none => rw [exact_rep q w hq hmq]; simpa [Good,hmp,hmq] using hg
    | some j =>
      obtain ⟨b,hb⟩ := marker_rep q w j hq hmq
      rw [hb]
      have H : certified (invForm j j (vsub (rep p) (rep q))) (vsub (rep p) (rep q)) := by
        simpa [Good,hmp,hmq,invForm] using hg
      have HH := affine_primitive j j (vsub (rep p) (rep q)) 0 b H
      rw [shift_zero,vadd_zero] at HH
      have eq := diff_shift (rep p) (rep q) j j 0 b
      rw [shift_zero,vadd_zero,vadd_zero] at eq
      rwa [eq]
  | some i =>
    obtain ⟨a,ha⟩ := marker_rep p v i hp hmp
    rw [ha]
    cases hmq : q.marker with
    | none =>
      rw [exact_rep q w hq hmq]
      have H : certified (invForm i i (vsub (rep p) (rep q))) (vsub (rep p) (rep q)) := by
        simpa [Good,hmp,hmq,invForm] using hg
      have HH := affine_primitive i i (vsub (rep p) (rep q)) a 0 H
      rw [shift_zero,vsub_zero] at HH
      have eq := diff_shift (rep p) (rep q) i i a 0
      rw [shift_zero,vadd_zero,vsub_zero] at eq
      rwa [eq]
    | some j =>
      obtain ⟨b,hb⟩ := marker_rep q w j hq hmq
      rw [hb,diff_shift]
      exact affine_primitive i j _ a b (by simpa [Good,hmp,hmq] using hg)


-- A rooted cactus block-tree, with a binary merge identifying only the roots.
-- A cycle has a nonempty walk followed by a last decoration, hence >=3 vertices.
mutual
  inductive Dec : Type where
    | empty : Dec
    | merge : Dec → Dec → Dec
    | bridge : Dec → Dec
    | cycle : Walk → Dec → Dec
  inductive Walk : Type where
    | one : Dec → Walk
    | snoc : Walk → Dec → Walk
end

mutual
  inductive DLabel : Dec → Type where
    | empty : DLabel .empty
    | merge : DLabel a → DLabel b → DLabel (.merge a b)
    | bridge : Color → DLabel a → DLabel (.bridge a)
    | cycle : WLabel w → DLabel a → Color → DLabel (.cycle w a)
  inductive WLabel : Walk → Type where
    | one : DLabel a → Color → Color → WLabel (.one a)
    | snoc : WLabel w → DLabel a → Color → WLabel (.snoc w a)
end

def firstColor : WLabel w → Color
  | .one _ x _ => x
  | .snoc w _ _ => firstColor w

def lastColor : WLabel w → Color
  | .one _ _ y => y
  | .snoc _ _ y => y

def rootCount : DLabel d → Count
  | .empty => zero
  | .merge a b => add (rootCount a) (rootCount b)
  | .bridge x _ => unit x
  | .cycle w _ y => add (unit (firstColor w)) (unit y)

def lastCount : WLabel w → Count
  | .one a x y => add (rootCount a) (add (unit x) (unit y))
  | .snoc w a y => add (rootCount a) (add (unit (lastColor w)) (unit y))

def rootDegree : Dec → Nat
  | .empty => 0
  | .merge a b => rootDegree a+rootDegree b
  | .bridge _ => 1
  | .cycle _ _ => 2

mutual
  def decSize : Dec → Nat
    | .empty => 0
    | .merge a b => decSize a+decSize b
    | .bridge a => decSize a+1
    | .cycle w a => walkSize w+decSize a+1
  def walkSize : Walk → Nat
    | .one a => decSize a+1
    | .snoc w a => walkSize w+decSize a+1
end

theorem walkSize_pos (w : Walk) : 0 < walkSize w := by cases w <;> simp [walkSize]

def rootTag (d : Dec) := degTag (rootDegree d)
def sizeTag (d : Dec) := min 2 (decSize d)

theorem rootCount_degree (d : Dec) (L : DLabel d) : degree (rootCount L) = rootDegree d := by
  induction L using DLabel.rec (motive_2 := fun _ _ => True) with
  | empty => rfl
  | merge _ _ ha hb => simp [rootCount,rootDegree,degree_add,ha,hb]
  | bridge x _ _ => simp [rootCount,rootDegree]
  | cycle w _ x _ _ => simp [rootCount,rootDegree,degree_add]
  | one => trivial
  | snoc => trivial

mutual
  -- For a decoration attached at a vertex, the supplied final count includes
  -- ALL edges incident there (both in and outside this decoration).
  def valid : DLabel d → Count → Prop
    | .empty,_ => True
    | .merge a b,p => valid a p ∧ valid b p
    | .bridge x a,p =>
      let q := add (rootCount a) (unit x)
      valid a q ∧ robust p q
    | .cycle w a y,p =>
      let q := add (rootCount a) (add (unit (lastColor w)) (unit y))
      walkValid w p ∧ valid a q ∧ robust (lastCount w) q ∧ robust q p
  def walkValid : WLabel w → Count → Prop
    | .one a x y,p =>
      let q := add (rootCount a) (add (unit x) (unit y))
      valid a q ∧ robust p q
    | .snoc w a y,p =>
      let q := add (rootCount a) (add (unit (lastColor w)) (unit y))
      walkValid w p ∧ valid a q ∧ robust (lastCount w) q
end

-- Tables and relations are lower bounds on realizable witnesses. No finiteness
-- assumption is needed for the soundness argument; the certificate supplies it.
abbrev Table := Target → Vec → Prop
abbrev Rel := Color → Target → Color → Target → Prop

def SubTable (F G : Table) := ∀ p v, F p v → G p v
def SubRel (A B : Rel) := ∀ x p y q, A x p y q → B x p y q

def SoundRoot (d : Dec) (F : Table) : Prop :=
  ∀ p v, F p v → ∃ L : DLabel d, project p.marker (rootCount L) = v ∧
    ∀ final, Matches p final → valid L final

def SoundWalk (w : Walk) (A : Rel) : Prop :=
  ∀ x p y q, A x p y q → ∃ L : WLabel w,
    firstColor L=x ∧ lastColor L=y ∧ Matches q (lastCount L) ∧
      ∀ final, Matches p final → walkValid L final

def leaf : Table := fun p v => v = project p.marker zero

def mergeTable (F G : Table) : Table := fun p v =>
  ∃ a b, F p a ∧ G p b ∧ v = pAdd p.marker a b

def complete (h : Nat) (F : Table) (p : Target) (ports : Count) : Prop :=
  tagAdd h (degree ports)=p.h ∧ ∃ v, F p v ∧ pAdd p.marker v (project p.marker ports)=p.q

def bridgeTable (h : Nat) (F : Table) : Table := fun p v =>
  ∃ x q, Good p q ∧ complete h F q (unit x) ∧ v=project p.marker (unit x)

def transition (h : Nat) (F : Table) : Rel := fun x p y q =>
  Good p q ∧ complete h F q (add (unit x) (unit y))

def compose (A B : Rel) : Rel := fun x p y q => ∃ c t, A x p c t ∧ B c t y q

def closeTable (A : Rel) : Table := fun p v =>
  ∃ x y q, A x p y q ∧ Good q p ∧ v = project p.marker (add (unit x) (unit y))

def accepting (h : Nat) (F : Table) := ∃ p, complete h F p zero

theorem root_mono (d : Dec) (F G : Table) (h : SubTable F G) (s : SoundRoot d G) : SoundRoot d F :=
  fun p v H => s p v (h p v H)

theorem walk_mono (w : Walk) (A B : Rel) (h : SubRel A B) (s : SoundWalk w B) : SoundWalk w A :=
  fun x p y q H => s x p y q (h x p y q H)

theorem leaf_sound : SoundRoot .empty leaf := by
  intro p v hv
  exact ⟨.empty, hv.symm, fun _ _ => True.intro⟩

theorem merge_sound (a b : Dec) (F G : Table) (ha : SoundRoot a F) (hb : SoundRoot b G) :
  SoundRoot (.merge a b) (mergeTable F G) := by
  intro p v hv
  obtain ⟨x,y,hx,hy,rfl⟩ := hv
  obtain ⟨A,hA,hAv⟩ := ha p x hx
  obtain ⟨B,hB,hBv⟩ := hb p y hy
  exact ⟨.merge A B, by simp [rootCount,project_add,hA,hB], fun q hq => ⟨hAv q hq,hBv q hq⟩⟩

theorem completion_sound (a : Dec) (F : Table) (p : Target) (ports : Count)
    (ha : SoundRoot a F) (hc : complete (rootTag a) F p ports) :
    ∃ L : DLabel a, Matches p (add (rootCount L) ports) ∧ valid L (add (rootCount L) ports) := by
  obtain ⟨hd,v,hv,hp⟩ := hc
  obtain ⟨A,hA,hAv⟩ := ha p v hv
  have hm : Matches p (add (rootCount A) ports) := by
    constructor
    · simpa [project_add,hA] using hp
    · simpa [rootTag,degree_add,rootCount_degree,tagAdd_correct] using hd
  exact ⟨A,hm,hAv _ hm⟩

theorem bridge_sound (a : Dec) (F : Table) (ha : SoundRoot a F) :
  SoundRoot (.bridge a) (bridgeTable (rootTag a) F) := by
  intro p v hv
  obtain ⟨x,q,hg,hc,rfl⟩ := hv
  obtain ⟨A,hm,hv⟩ := completion_sound a F q (unit x) ha hc
  exact ⟨.bridge x A,rfl,fun final hf => ⟨hv,Good_sound p q _ _ hf hm hg⟩⟩

theorem one_sound (a : Dec) (F : Table) (ha : SoundRoot a F) :
  SoundWalk (.one a) (transition (rootTag a) F) := by
  intro x p y q hv
  obtain ⟨hg,hc⟩ := hv
  obtain ⟨A,hm,hv⟩ := completion_sound a F q (add (unit x) (unit y)) ha hc
  exact ⟨.one A x y,rfl,rfl,hm,fun final hf => ⟨hv,Good_sound p q _ _ hf hm hg⟩⟩

theorem snoc_sound (w : Walk) (a : Dec) (A : Rel) (F : Table)
    (hw : SoundWalk w A) (ha : SoundRoot a F) :
  SoundWalk (.snoc w a) (compose A (transition (rootTag a) F)) := by
  intro x p y q hv
  obtain ⟨c,t,hwt,hg,hc⟩ := hv
  obtain ⟨W,hx,hc',ht,hwv⟩ := hw x p c t hwt
  obtain ⟨L,hm,hlv⟩ := completion_sound a F q (add (unit c) (unit y)) ha hc
  rw [← hc'] at hm hlv
  exact ⟨.snoc W L y,hx,rfl,hm,fun final hf => ⟨hwv final hf,hlv,Good_sound t q _ _ ht hm hg⟩⟩

theorem cycle_sound (w : Walk) (a : Dec) (A : Rel) (F : Table)
    (hw : SoundWalk w A) (ha : SoundRoot a F) :
  SoundRoot (.cycle w a) (closeTable (compose A (transition (rootTag a) F))) := by
  intro p v hv
  obtain ⟨x,y,q,⟨c,t,hwt,hg,hc⟩,hqp,rfl⟩ := hv
  obtain ⟨W,hx,hc',ht,hwv⟩ := hw x p c t hwt
  obtain ⟨L,hm,hlv⟩ := completion_sound a F q (add (unit c) (unit y)) ha hc
  rw [← hc'] at hm hlv
  exact ⟨.cycle W L y, by simp [rootCount,hx], fun final hf =>
    ⟨hwv final hf,hlv,Good_sound t q _ _ ht hm hg,Good_sound q p _ _ hm hf hqp⟩⟩

theorem add_zero_count (p : Count) : add p zero=p := by cases p <;> rfl

theorem accepting_sound (a : Dec) (F : Table) (ha : SoundRoot a F)
    (hc : accepting (rootTag a) F) : ∃ L : DLabel a, valid L (rootCount L) := by
  obtain ⟨p,hp⟩ := hc
  obtain ⟨L,_,hv⟩ := completion_sound a F p zero ha hp
  exact ⟨L,by simpa [add_zero_count] using hv⟩


-- A canonical grammar for a block tree: start with a root and append one
-- bridge/cycle at a time; each child is itself an arbitrary decoration.
mutual
  inductive Decoration : Dec → Prop where
    | empty : Decoration .empty
    | append : Decoration a → Block b → Decoration (.merge a b)
  inductive Block : Dec → Prop where
    | bridge : Decoration a → Block (.bridge a)
    | cycle : Path w → Decoration a → Block (.cycle w a)
  inductive Path : Walk → Prop where
    | one : Decoration a → Path (.one a)
    | snoc : Path w → Decoration a → Path (.snoc w a)
end

structure Certificate where
  R : Nat → Nat → Table → Prop
  B : Nat → Nat → Table → Prop
  T : Rel → Prop
  W : Rel → Prop
  leafCovered : ∃ F, R 0 0 F ∧ SubTable F leaf
  rootAccepts : ∀ h F, R h 2 F → accepting h F
  bridgeCovered : ∀ h s F, R h s F →
    ∃ G, B 1 (min 2 (s+1)) G ∧ SubTable G (bridgeTable h F)
  sumCovered : ∀ h s e t F G, R h s F → B e t G →
    ∃ H, R (tagAdd h e) (min 2 (s+t)) H ∧ SubTable H (mergeTable F G)
  transitionCovered : ∀ h s F, R h s F → ∃ A, T A ∧ SubRel A (transition h F)
  pairCovered : ∀ A B, T A → T B → ∃ C, W C ∧ SubRel C (compose A B)
  extendCovered : ∀ A B, W A → T B → ∃ C, W C ∧ SubRel C (compose A B)
  closeCovered : ∀ A, W A → ∃ F, B 2 2 F ∧ SubTable F (closeTable A)

def RootCover (C : Certificate) (d : Dec) :=
  ∃ F, C.R (rootTag d) (sizeTag d) F ∧ SoundRoot d F

def BlockCover (C : Certificate) (d : Dec) :=
  ∃ F, C.B (rootTag d) (sizeTag d) F ∧ SoundRoot d F

def PathCover (C : Certificate) (w : Walk) :=
  ∃ A, (C.T A ∨ C.W A) ∧ SoundWalk w A

theorem compose_mono_right (A B D : Rel) (h : SubRel B D) : SubRel (compose A B) (compose A D) := by
  intro x p y q H
  obtain ⟨c,t,ha,hb⟩ := H
  exact ⟨c,t,ha,h _ _ _ _ hb⟩

theorem subrel_trans (A B D : Rel) (h : SubRel A B) (g : SubRel B D) : SubRel A D :=
  fun x p y q H => g x p y q (h x p y q H)

theorem subtable_trans (F G H : Table) (h : SubTable F G) (g : SubTable G H) : SubTable F H :=
  fun p v hv => g p v (h p v hv)

theorem close_mono (A B : Rel) (h : SubRel A B) : SubTable (closeTable A) (closeTable B) := by
  intro p v H
  obtain ⟨x,y,q,ha,hg,hv⟩ := H
  exact ⟨x,y,q,h _ _ _ _ ha,hg,hv⟩

theorem min_add_cap (a b : Nat) : min 2 (min 2 a+min 2 b) = min 2 (a+b) := by omega

theorem rootTag_merge (a b : Dec) : rootTag (.merge a b) = tagAdd (rootTag a) (rootTag b) := by
  simp [rootTag,rootDegree,tagBoth_correct]

theorem sizeTag_merge (a b : Dec) : sizeTag (.merge a b) = min 2 (sizeTag a+sizeTag b) := by
  simp [sizeTag,decSize,min_add_cap]

theorem sizeTag_bridge (a : Dec) : sizeTag (.bridge a) = min 2 (sizeTag a+1) := by
  simp [sizeTag,decSize]; omega

theorem sizeTag_cycle (w : Walk) (a : Dec) : sizeTag (.cycle w a)=2 := by
  have hw := walkSize_pos w
  simp [sizeTag,decSize]; omega

theorem extend_relation (C : Certificate) (A B : Rel)
    (ha : C.T A ∨ C.W A) (hb : C.T B) : ∃ D, C.W D ∧ SubRel D (compose A B) := by
  rcases ha with h|h
  · exact C.pairCovered A B h hb
  · exact C.extendCovered A B h hb

-- All eight finite closure obligations imply existence of an actual labeling
-- for EVERY canonical block tree, of unbounded degree and cycle lengths.
theorem allRootCover (C : Certificate) (d : Dec) (hd : Decoration d) : RootCover C d := by
  induction hd using Decoration.rec (motive_2 := fun b _ => BlockCover C b)
      (motive_3 := fun w _ => PathCover C w) with
  | empty =>
    obtain ⟨F,hF,h⟩ := C.leafCovered
    exact ⟨F,hF,root_mono .empty F leaf h leaf_sound⟩
  | @append a b _ _ ha hb =>
    obtain ⟨F,hF,hsF⟩ := ha
    obtain ⟨G,hG,hsG⟩ := hb
    obtain ⟨H,hH,hs⟩ := C.sumCovered _ _ _ _ F G hF hG
    exact ⟨H,by rwa [rootTag_merge,sizeTag_merge],root_mono (.merge a b) H _ hs (merge_sound a b F G hsF hsG)⟩
  | @bridge a _ ha =>
    obtain ⟨F,hF,hsF⟩ := ha
    obtain ⟨G,hG,hs⟩ := C.bridgeCovered _ _ F hF
    exact ⟨G,by simpa [rootTag,rootDegree,degTag,sizeTag_bridge] using hG,root_mono (.bridge a) G _ hs (bridge_sound a F hsF)⟩
  | @cycle w a _ _ hw ha =>
    obtain ⟨A,hA,hsA⟩ := hw
    obtain ⟨F,hF,hsF⟩ := ha
    obtain ⟨B,hB,hsB⟩ := C.transitionCovered _ _ F hF
    obtain ⟨D,hD,hsD⟩ := extend_relation C A B hA hB
    obtain ⟨G,hG,hsG⟩ := C.closeCovered D hD
    have H := close_mono D _ (subrel_trans D _ _ hsD (compose_mono_right A B _ hsB))
    exact ⟨G,by simpa [rootTag,rootDegree,degTag,sizeTag_cycle] using hG,
      root_mono (.cycle w a) G _ (subtable_trans G _ _ hsG H) (cycle_sound w a A F hsA hsF)⟩
  | @one a _ ha =>
    obtain ⟨F,hF,hsF⟩ := ha
    obtain ⟨A,hA,hsA⟩ := C.transitionCovered _ _ F hF
    exact ⟨A,Or.inl hA,walk_mono (.one a) A _ hsA (one_sound a F hsF)⟩
  | @snoc w a _ _ hw ha =>
    obtain ⟨A,hA,hsA⟩ := hw
    obtain ⟨F,hF,hsF⟩ := ha
    obtain ⟨B,hB,hsB⟩ := C.transitionCovered _ _ F hF
    obtain ⟨D,hD,hsD⟩ := extend_relation C A B hA hB
    exact ⟨D,Or.inr hD,walk_mono (.snoc w a) D _ (subrel_trans D _ _ hsD (compose_mono_right A B _ hsB)) (snoc_sound w a A F hsA hsF)⟩

theorem robust_cactus (C : Certificate) (d : Dec) (hd : Decoration d) (hs : 2 ≤ decSize d) :
    ∃ L : DLabel d, valid L (rootCount L) := by
  obtain ⟨F,hF,hsF⟩ := allRootCover C d hd
  have he : sizeTag d=2 := by simp [sizeTag]; omega
  rw [he] at hF
  exact accepting_sound d F hsF (C.rootAccepts _ F hF)

#print axioms Good_sound
#print axioms robust_cactus

end CactusClosure2
