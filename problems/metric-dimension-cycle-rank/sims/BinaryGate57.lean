import Std

namespace BinaryGate57

/-- Finite graph distances; finiteness is needed only through bounded BFS heights.
    no_cut is the edge-boundary formulation of connectivity after deleting one vertex. -/
structure Model (V : Type) where
  d : V → V → Nat
  r : V
  b : V
  p : V → V
  M : V → Prop
  E : V → Prop
  bound : Nat
  zero : ∀ u v, d u v = 0 ↔ u = v
  symm : ∀ u v, d u v = d v u
  tri : ∀ u v w, d u w ≤ d u v + d v w
  step : ∀ u v, u ≠ v → ∃ w, d u w = 1 ∧ d w v + 1 = d u v
  root_parent : p r = r
  parent : ∀ u, u ≠ r → d u (p u) = 1 ∧ d r (p u) + 1 = d r u
  height_bound : ∀ u, d r u ≤ bound
  deg_two : ∀ u, ∃ v w, v ≠ w ∧ d u v = 1 ∧ d u w = 1
  gates_ne : r ≠ b
  root_mark : M r
  gate_mark : M b
  cover : ∀ u v, d u v = 1 → p u ≠ v → p v ≠ u → M u ∨ M v
  shared : ∀ a c z, d a c = 1 → p a ≠ c → p c ≠ a →
    d z c = 1 → p z ≠ c → p c ≠ z → ¬ M a → ¬ M z → a = z
  e_mark : ∀ u, E u → M u
  e_nogates : ¬ E r ∧ ¬ E b
  e_lower : ∀ u v, E u → d u v = 1 → d r v + 1 = d r u
  e_binary : ∀ u a c z, E u → d u a = 1 → d u c = 1 → d u z = 1 → a ≠ c → z = a ∨ z = c
  no_cut : ∀ (U : V → Prop) (q x y : V), U x → ¬ U y → x ≠ q → y ≠ q →
    ∃ a c, U a ∧ ¬ U c ∧ c ≠ q ∧ d a c = 1

namespace Model
variable {V : Type} (G : Model V)
abbrev h (u : V) := G.d G.r u
abbrev db (u : V) := G.d G.b u

macro "arith" : tactic => `(tactic| ((try simp only [h, db] at *); omega))

def Tight (x u : V) : Prop := G.d x u + G.h x = G.h u
def Cotree (u v : V) : Prop := G.d u v = 1 ∧ G.p u ≠ v ∧ G.p v ≠ u
def Shield (u : V) : Prop := ∃ v, G.d u v = 1 ∧ G.h v = G.h u
def Support (u : V) : Prop := ∃ t, G.Tight u t ∧ ((G.M t ∧ ¬ G.E t) ∨ G.Shield t)
def Strict (u v : V) : Prop := G.db u + G.h v < G.db v + G.h u
def RiseRule : Prop := ∀ u v, G.Cotree u v → ¬ G.M u → G.h u + 1 = G.h v → G.Shield u ∨ G.E v
def DownRule : Prop := ∀ u v, G.Cotree u v → ¬ G.M u → G.h v + 1 = G.h u → G.Strict u v ∨ G.Support u
def Collision (x y : V) : Prop := ∀ s, G.M s → G.d x s + G.h y = G.d y s + G.h x

theorem self (u : V) : G.d u u = 0 := (G.zero u u).2 rfl
theorem tight_self (u : V) : G.Tight u u := by unfold Tight; rw [G.self]; arith
theorem tight_trans {x u v : V} (a : G.Tight x u) (b : G.Tight u v) : G.Tight x v := by
  unfold Tight at *
  have t := G.tri x u v; have q := G.tri G.r x v; arith

theorem rise {x u v : V} (t : G.Tight x u) (e : G.d u v = 1) (hr : G.h u + 1 = G.h v) : G.Tight x v := by
  unfold Tight at *
  have t1 := G.tri x u v; have t2 := G.tri G.r x v; arith

theorem pred {x v : V} (t : G.Tight x v) (ne : v ≠ x) :
    ∃ u, G.Tight x u ∧ G.d u v = 1 ∧ G.h u + 1 = G.h v := by
  obtain ⟨u,e,s⟩ := G.step v x ne
  have t1 := G.tri G.r x u; have t2 := G.tri G.r u v
  rw [G.symm v u] at e
  rw [G.symm u x,G.symm v x] at s
  unfold Tight at *
  exact ⟨u,by arith,e,by arith⟩

theorem lipschitz {u v : V} (e : G.d u v = 1) : G.h u ≤ G.h v+1 ∧ G.h v ≤ G.h u+1 := by
  have t := G.tri G.r u v; have s := G.tri G.r v u
  rw [G.symm v u] at s; arith

theorem parent_lower {u v : V} (e : G.d u v = 1) : G.p u = v → G.h v + 1 = G.h u := by
  intro p
  by_cases q : u = G.r
  · subst u; rw [G.root_parent] at p; subst v; rw [G.self] at e; arith
  · have t := (G.parent u q).2; rwa [p] at t

theorem horizontal {u v : V} (e : G.d u v = 1) (hh : G.h u = G.h v) : G.Cotree u v := by
  have er : G.d v u = 1 := by rw [G.symm]; exact e
  exact ⟨e,fun p => by have t := G.parent_lower e p; arith,
    fun p => by have t := G.parent_lower er p; arith⟩

theorem cover_other {u v : V} (e : G.Cotree u v) (nm : ¬ G.M u) : G.M v := by
  rcases G.cover u v e.1 e.2.1 e.2.2 with hm|hm
  · exact False.elim (nm hm)
  · exact hm

theorem same_hole {a c z : V} (e : G.Cotree a c) (f : G.Cotree z c) (na : ¬G.M a) (nz : ¬G.M z) : a = z :=
  G.shared a c z e.1 e.2.1 e.2.2 f.1 f.2.1 f.2.2 na nz

theorem col_symm {x y : V} (C : G.Collision x y) : G.Collision y x := fun s m => (C s m).symm

theorem gate_eq {x y : V} (C : G.Collision x y) : G.db x + G.h y = G.db y + G.h x := by
  have t := C G.b G.gate_mark
  rwa [G.symm x G.b,G.symm y G.b] at t

theorem tight_mark {x y v : V} (C : G.Collision x y) (hh : G.h x = G.h y) (t : G.Tight x v) (m : G.M v) : G.Tight y v := by
  have c := C v m; unfold Tight at *; arith

theorem tight_ne {x y : V} (hh : G.h x = G.h y) (ne : x ≠ y) : ¬ G.Tight x y := by
  intro t; unfold Tight at t
  exact ne ((G.zero x y).1 (by arith))

/-- Exact first-exit identity for an arbitrary region, by geodesic induction. -/
theorem exit {U : V → Prop} {s z : V} (hs : U s) (hz : ¬ U z) :
    ∃ a c, U a ∧ ¬ U c ∧ G.d a c = 1 ∧ G.d s z = G.d s a + 1 + G.d c z := by
  let P (k : Nat) := ∀ s : V, G.d s z = k → U s →
    ∃ a c, U a ∧ ¬ U c ∧ G.d a c = 1 ∧ G.d s z = G.d s a + 1 + G.d c z
  have H (k : Nat) : P k := by
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro s hk hs
      have ne : s ≠ z := fun eq => hz (eq ▸ hs)
      obtain ⟨t,e,hd⟩ := G.step s z ne
      by_cases ht : U t
      · obtain ⟨a,c,ha,hc,eac,hd2⟩ := ih (G.d t z) (by arith) t rfl ht
        have t1 := G.tri s t a; have t2 := G.tri s a z; have t3 := G.tri a c z
        exact ⟨a,c,ha,hc,eac,by arith⟩
      · exact ⟨s,t,hs,ht,e,by rw [G.self]; arith⟩
  exact H (G.d s z) s rfl hs

theorem cone_contact (x : V) : ∃ a c, G.Tight x a ∧ G.Cotree a c := by
  let P (k : Nat) := ∀ u : V, G.Tight x u → G.bound - G.h u = k → ∃ a c, G.Tight x a ∧ G.Cotree a c
  have H (k : Nat) : P k := by
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro u hu hk
      by_cases rise_exists : ∃ v, G.d u v = 1 ∧ G.h u + 1 = G.h v
      · obtain ⟨v,e,hr⟩ := rise_exists
        have b := G.height_bound v
        exact ih (G.bound - G.h v) (by arith) v (G.rise hu e hr) rfl
      · obtain ⟨a,c,ne,ea,ec⟩ := G.deg_two u
        have child (v : V) (e : G.d u v = 1) : G.p v ≠ u := by
          intro p; have er : G.d v u=1 := by rw [G.symm]; exact e
          exact rise_exists ⟨v,e,G.parent_lower er p⟩
        by_cases pa : G.p u = a
        · exact ⟨u,c,hu,ec,(fun eq => ne (pa.symm.trans eq)),child c ec⟩
        · exact ⟨u,a,hu,ea,pa,child a ea⟩
  exact H (G.bound-G.h x) x (G.tight_self x) rfl

/-- A cotree exit that is strict and downward cannot occur on a shortest path to b. -/
theorem no_gate_exit {s a c : V} (_e : G.d a c = 1) (down : G.h c + 1 = G.h a)
    (strict : G.Strict a c) (hd : G.d s G.b = G.d s a + 1 + G.d c G.b) : False := by
  have t := G.tri s a G.b; have t2 := G.tri a c G.b
  rw [G.symm a G.b] at t
  rw [G.symm a G.b,G.symm c G.b] at t2
  rw [G.symm c G.b] at hd
  unfold Strict at strict
  arith

/-- A downward edge not cotree must lead to the BFS parent. -/
theorem down_parent {a c : V} (e : G.d a c = 1) (down : G.h c + 1 = G.h a)
    (nt : ¬ G.Cotree a c) : G.p a = c := by
  have er : G.d c a=1 := by rw [G.symm]; exact e
  apply Classical.byContradiction
  intro pn
  apply nt
  exact ⟨e,pn,fun q => by have hq := G.parent_lower er q; arith⟩

/-- The weaker supported downward rule already excludes unequal-height collisions. -/
theorem unequal (D : G.DownRule) {x y : V} (C : G.Collision x y) (hi : G.h y < G.h x) : False := by
  have nomark (a : V) (t : G.Tight x a) : ¬ G.M a := by
    intro m; have c := C a m; have h := G.tri G.r y a
    unfold Tight at t; arith
  have contact (a c : V) (t : G.Tight x a) (e : G.Cotree a c) :
      G.h c+1=G.h a ∧ G.Tight y c := by
    have mc := G.cover_other e (nomark a t)
    have he := e.1
    have cc := C c mc; have h := G.tri G.r y c
    have h2 := G.tri x a c; have L := G.lipschitz he
    unfold Tight at *
    exact ⟨by arith,by arith⟩
  have noshield (a : V) (t : G.Tight x a) : ¬ G.Shield a := by
    rintro ⟨c,e,hh⟩
    have down := (contact a c t (G.horizontal e hh.symm)).1; arith
  have strict (a c : V) (t : G.Tight x a) (e : G.Cotree a c) : G.Strict a c := by
    rcases D a c e (nomark a t) (contact a c t e).1 with s|s
    · exact s
    · obtain ⟨v,tv,hm|hs⟩ := s
      · exact False.elim (nomark v (G.tight_trans t tv) hm.1)
      · exact False.elim (noshield v (G.tight_trans t tv) hs)
  have p_in (a : V) (ta : G.Tight x a) (ne : a ≠ x) : G.Tight x (G.p a) := by
    obtain ⟨u,tu,e,hr⟩ := G.pred ta ne
    by_cases pa : G.p a = u
    · rwa [pa]
    · have e' : G.Cotree u a := ⟨e,fun q => by have hq:=G.parent_lower e q; arith,pa⟩
      have hd := (contact u a tu e').1; arith
  have gate (a : V) (t : G.Tight x a) : G.db a + G.h x = G.db x + G.h a := by
    obtain ⟨u,v,tu,nv,e,hd⟩ := G.exit (U:=G.Tight x) t (fun tb=>nomark G.b tb G.gate_mark)
    have L := G.lipschitz e
    have down : G.h v+1=G.h u := by
      by_cases ct : G.Cotree u v
      · exact (contact u v tu ct).1
      · apply Classical.byContradiction
        intro n
        have r : G.h u+1=G.h v := by
          apply Classical.byContradiction
          intro nr
          have hh : G.h u=G.h v := by arith
          exact ct (G.horizontal e hh)
        exact nv (G.rise tu e r)
    have nt : ¬ G.Cotree u v := fun ct => G.no_gate_exit e down (strict u v tu ct) hd
    have p := G.down_parent e down nt
    have ux : u=x := by
      apply Classical.byContradiction
      intro ne; exact nv (p ▸ p_in u tu ne)
    subst u
    have t1 := G.tri a x G.b; have t2 := G.tri x v G.b
    have t3 := G.tri a x G.b
    rw [G.symm a x,G.symm a G.b,G.symm x G.b] at t1 t3
    rw [G.symm a x,G.symm a G.b,G.symm v G.b] at hd
    rw [G.symm x G.b,G.symm v G.b] at t2
    unfold Tight at t; arith
  obtain ⟨a,c,ta,ct⟩ := G.cone_contact x
  have sy := (contact a c ta ct).2
  have f := gate a ta; have g := G.gate_eq C
  have t := G.tri G.b y c
  have ss := strict a c ta ct
  unfold Strict at ss; unfold Tight at sy
  arith

/-- Horizontal contacts cannot occur below the first nonexceptional shared vertex. -/
theorem no_horizontal_below {x y : V} (C : G.Collision x y) (hh : G.h x=G.h y)
    (J : Nat) (common : ∀ v, G.h v < J → G.Tight x v → G.Tight y v → G.E v) :
    ∀ a c, G.h a < J → G.d a c=1 → G.h a=G.h c → (G.Tight x a ∨ G.Tight y a) → False := by
  let P (k : Nat) := ∀ a c, G.h a=k → k<J → G.d a c=1 → G.h a=G.h c → (G.Tight x a ∨ G.Tight y a) → False
  have H (k : Nat) : P k := by
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro a c hak hk e hac tu
      have aux (u v : V) (Cuv : G.Collision u v) (huv : G.h u=G.h v)
          (comm : ∀ w, G.h w<J → G.Tight u w → G.Tight v w → G.E w)
          (tv_to : ∀ w, G.Tight v w → G.Tight x w ∨ G.Tight y w) (ta : G.Tight u a) : False := by
        have haJ : G.h a<J := by arith
        have hcJ : G.h c<J := by arith
        have na : ¬ G.Tight v a := by
          intro t; have E := comm a haJ ta t
          have low := G.e_lower a c E e; arith
        have ma : ¬ G.M a := fun m => na (G.tight_mark Cuv huv ta m)
        have ct := G.horizontal e hac
        have mc := G.cover_other ct ma
        have ce : G.d c a=1 := by rw [G.symm]; exact e
        have nc : ¬G.Tight v c := by
          intro tv; have E := comm c hcJ (G.tight_mark (G.col_symm Cuv) huv.symm tv mc) tv
          have low := G.e_lower c a E ce; arith
        have nuc : ¬G.Tight u c := fun t => nc (G.tight_mark Cuv huv t mc)
        have eq : G.d v c + G.h v = G.h c+1 := by
          have t1 := G.tri u a c; have t2 := G.tri G.r v c; have cc := Cuv c mc
          unfold Tight at ta nc; arith
        obtain ⟨z,w,tz,nw,ezw,hd⟩ := G.exit (U:=G.Tight v) (G.tight_self v) nc
        have L := G.lipschitz ezw
        have nrise : ¬ G.h z+1=G.h w := fun hr => nw (G.rise tz ezw hr)
        have t1 := G.tri G.r w c
        have tcopy := tz; unfold Tight at tcopy
        have hzw : G.h z=G.h w := by arith
        have hzle : G.h z≤k := by arith
        by_cases small : G.h z<k
        · exact ih (G.h z) small z w rfl (by arith) ezw hzw (tv_to z tz)
        · have wc : w=c := (G.zero w c).1 (by arith)
          subst w
          have nz : ¬G.Tight u z := by
            intro tuz; have E := comm z (by arith) tuz tz
            have low := G.e_lower z c E ezw; arith
          have mz : ¬G.M z := fun m => nz (G.tight_mark (G.col_symm Cuv) huv.symm tz m)
          have az := G.same_hole ct (G.horizontal ezw hzw) ma mz
          subst z; exact na tz
      rcases tu with tx|ty
      · exact aux x y C hh common (fun w t=>Or.inr t) tx
      · exact aux y x (G.col_symm C) hh.symm (fun w h ty tx=>common w h tx ty) (fun w t=>Or.inl t) ty
  intro a c ha e he t; exact H (G.h a) a c rfl ha e he t

/-- All shared cone vertices are exceptional binary sinks. -/
theorem common_sinks (A : G.RiseRule) {x y : V} (C : G.Collision x y) (hh : G.h x=G.h y) (ne : x≠y) :
    ∀ w, G.Tight x w → G.Tight y w → G.E w := by
  let P (k : Nat) := ∀ w, G.h w=k → G.Tight x w → G.Tight y w → G.E w
  have H (k : Nat) : P k := by
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro w hw tx ty
      have wx : w≠x := fun eq => G.tight_ne hh.symm ne.symm (eq ▸ ty)
      have wy : w≠y := fun eq => G.tight_ne hh ne (eq ▸ tx)
      obtain ⟨a,ta,ea,ha⟩ := G.pred tx wx
      obtain ⟨c,tc,ec,hc⟩ := G.pred ty wy
      have na : ¬ G.Tight y a := by
        intro t; have E := ih (G.h a) (by arith) a rfl ta t
        have low := G.e_lower a w E ea; arith
      have nc : ¬ G.Tight x c := by
        intro t; have E := ih (G.h c) (by arith) c rfl t tc
        have low := G.e_lower c w E ec; arith
      have neac : a≠c := fun eq => na (eq.symm ▸ tc)
      have ma : ¬G.M a := fun m => na (G.tight_mark C hh ta m)
      have mc : ¬G.M c := fun m => nc (G.tight_mark (G.col_symm C) hh.symm tc m)
      have nh := G.no_horizontal_below C hh k (fun v hv tx ty=>ih (G.h v) hv v rfl tx ty)
      have aux (z : V) (tz : G.Tight x z ∨ G.Tight y z) (ez : G.d z w=1) (hz : G.h z+1=G.h w)
          (mz : ¬G.M z) (pz : G.p w ≠ z) : G.E w := by
        have ct : G.Cotree z w := ⟨ez,fun p => by have h := G.parent_lower ez p; arith,pz⟩
        rcases A z w ct mz hz with sh|E
        · obtain ⟨q,eq,hq⟩ := sh
          exact False.elim (nh z q (by arith) eq hq.symm tz)
        · exact E
      by_cases p : G.p w=a
      · exact aux c (Or.inr tc) ec hc mc (fun pc=>neac (p.symm.trans pc))
      · exact aux a (Or.inl ta) ea ha ma p
  intro w tx ty; exact H (G.h w) w rfl tx ty


def Union (x y v : V) : Prop := G.Tight x v ∨ G.Tight y v
def Exclusive (x y v : V) : Prop := G.Tight x v ∧ ¬G.Tight y v

theorem no_horizontal (A : G.RiseRule) {x y : V} (C : G.Collision x y) (hh : G.h x=G.h y) (ne : x≠y)
    {a c : V} (t : G.Union x y a) (e : G.d a c=1) (he : G.h a=G.h c) : False :=
  G.no_horizontal_below C hh (G.bound+1) (fun w _ tx ty=>G.common_sinks A C hh ne w tx ty)
    a c (Nat.lt_succ_of_le (G.height_bound a)) e he t

theorem exclusive_unmarked {x y a : V} (C : G.Collision x y) (hh : G.h x=G.h y) (t : G.Exclusive x y a) : ¬G.M a :=
  fun m=>t.2 (G.tight_mark C hh t.1 m)

theorem exclusive_root {x y : V} (hh : G.h x=G.h y) (ne : x≠y) : G.Exclusive x y x :=
  ⟨G.tight_self x, G.tight_ne hh.symm ne.symm⟩

theorem union_swap {x y a : V} : G.Union x y a → G.Union y x a := Or.symm

theorem no_gate_in_union (A : G.RiseRule) {x y : V} (C : G.Collision x y) (hh : G.h x=G.h y) (ne : x≠y)
    {a : V} (m : G.M a) (e : ¬G.E a) : ¬G.Union x y a := by
  intro t; rcases t with tx|ty
  · exact e (G.common_sinks A C hh ne a tx (G.tight_mark C hh tx m))
  · exact e (G.common_sinks A C hh ne a (G.tight_mark (G.col_symm C) hh.symm ty m) ty)

/-- All neighbors of a common binary sink are in the union. -/
theorem shared_neighbors (A : G.RiseRule) {x y : V} (C : G.Collision x y) (hh : G.h x=G.h y) (ne : x≠y)
    {a c : V} (tx : G.Tight x a) (ty : G.Tight y a) (e : G.d a c=1) : G.Union x y c := by
  have ax : a≠x := fun eq => (G.exclusive_root hh ne).2 (eq ▸ ty)
  have ay : a≠y := fun eq => (G.exclusive_root hh.symm ne.symm).2 (eq ▸ tx)
  obtain ⟨u,tu,eu,hu⟩ := G.pred tx ax
  obtain ⟨v,tv,ev,hv⟩ := G.pred ty ay
  have E := G.common_sinks A C hh ne a tx ty
  have uv : u≠v := by
    intro eq; subst v
    have E' := G.common_sinks A C hh ne u tu tv
    have low := G.e_lower u a E' eu; arith
  have eu' : G.d a u=1 := by rw [G.symm]; exact eu
  have ev' : G.d a v=1 := by rw [G.symm]; exact ev
  rcases G.e_binary a u v c E eu' ev' e uv with eq|eq
  · subst c; exact Or.inl tu
  · subst c; exact Or.inr tv

/-- An exclusive cone follows tree edges up to its root. -/
theorem exclusive_parent (A : G.RiseRule) {x y : V} (C : G.Collision x y) (hh : G.h x=G.h y) (ne : x≠y)
    {a : V} (ta : G.Exclusive x y a) (ax : a≠x) : G.Tight x (G.p a) := by
  obtain ⟨u,tu,e,hr⟩ := G.pred ta.1 ax
  have nu : ¬G.Tight y u := fun t=>ta.2 (G.rise t e hr)
  have mu := G.exclusive_unmarked C hh ⟨tu,nu⟩
  by_cases pa : G.p a=u
  · rwa [pa]
  · have ct : G.Cotree u a := ⟨e,fun p=>by have hp:=G.parent_lower e p; arith,pa⟩
    rcases A u a ct mu hr with sh|E
    · obtain ⟨v,ev,hv⟩ := sh
      exact False.elim (G.no_horizontal A C hh ne (Or.inl tu) ev hv.symm)
    · exact False.elim (ta.2 (G.tight_mark C hh ta.1 (G.e_mark a E)))

/-- Every edge leaving the union is downward, and its tail is exclusive. -/
theorem boundary_down (A : G.RiseRule) {x y : V} (C : G.Collision x y) (hh : G.h x=G.h y) (ne : x≠y)
    {a c : V} (ta : G.Union x y a) (nc : ¬G.Union x y c) (e : G.d a c=1) :
    G.h c+1=G.h a ∧ (G.Exclusive x y a ∨ G.Exclusive y x a) := by
  have L := G.lipschitz e
  have nr : ¬G.h a+1=G.h c := by
    intro hr; rcases ta with tx|ty
    · exact nc (Or.inl (G.rise tx e hr))
    · exact nc (Or.inr (G.rise ty e hr))
  have nh : ¬G.h a=G.h c := fun he => G.no_horizontal A C hh ne ta e he
  have down : G.h c+1=G.h a := by arith
  refine ⟨down,?_⟩
  rcases ta with tx|ty
  · exact Or.inl ⟨tx,fun ty=>nc (G.shared_neighbors A C hh ne tx ty e)⟩
  · exact Or.inr ⟨ty,fun tx=>nc (G.shared_neighbors A C hh ne tx ty e)⟩

theorem boundary_tree (A : G.RiseRule) {x y : V} (C : G.Collision x y) (hh : G.h x=G.h y) (ne : x≠y)
    {a c : V} (ta : G.Union x y a) (nc : ¬G.Union x y c) (e : G.d a c=1) (nt : ¬G.Cotree a c) :
    (a=x ∧ c=G.p x) ∨ (a=y ∧ c=G.p y) := by
  obtain ⟨down,ex|ey⟩ := G.boundary_down A C hh ne ta nc e
  · have p := G.down_parent e down nt
    have ax : a=x := by
      apply Classical.byContradiction
      intro neq; exact nc (Or.inl (p ▸ G.exclusive_parent A C hh ne ex neq))
    subst a; exact Or.inl ⟨rfl,p.symm⟩
  · have p := G.down_parent e down nt
    have ay : a=y := by
      apply Classical.byContradiction
      intro neq; exact nc (Or.inr (p ▸ G.exclusive_parent A (G.col_symm C) hh.symm ne.symm ey neq))
    subst a; exact Or.inr ⟨rfl,p.symm⟩

theorem boundary_strict (A : G.RiseRule) (D : G.DownRule) {x y : V} (C : G.Collision x y) (hh : G.h x=G.h y) (ne : x≠y)
    {a c : V} (ta : G.Union x y a) (nc : ¬G.Union x y c) (ct : G.Cotree a c) :
    G.Strict a c ∧ G.M c := by
  obtain ⟨down,ex⟩ := G.boundary_down A C hh ne ta nc ct.1
  have nm : ¬G.M a := by
    rcases ex with ex|ey
    · exact G.exclusive_unmarked C hh ex
    · exact G.exclusive_unmarked (G.col_symm C) hh.symm ey
  refine ⟨?_,G.cover_other ct nm⟩
  rcases D a c ct nm down with s|sp
  · exact s
  · obtain ⟨v,tv,hm|sh⟩ := sp
    · rcases ta with tx|ty
      · have txv := G.tight_trans tx tv
        exact False.elim (hm.2 (G.common_sinks A C hh ne v txv (G.tight_mark C hh txv hm.1)))
      · have tyv := G.tight_trans ty tv
        exact False.elim (hm.2 (G.common_sinks A C hh ne v (G.tight_mark (G.col_symm C) hh.symm tyv hm.1) tyv))
    · obtain ⟨w,ew,hw⟩ := sh
      rcases ta with tx|ty
      · exact False.elim (G.no_horizontal A C hh ne (Or.inl (G.tight_trans tx tv)) ew hw.symm)
      · exact False.elim (G.no_horizontal A C hh ne (Or.inr (G.tight_trans ty tv)) ew hw.symm)

/-- Gate distances on each exclusive cone enter through its own root-parent edge. -/
theorem exclusive_gate (A : G.RiseRule) (D : G.DownRule) {x y : V} (C : G.Collision x y) (hh : G.h x=G.h y) (ne : x≠y)
    {a : V} (ta : G.Exclusive x y a) :
    G.db a + G.h x = G.db x + G.h a ∧ G.db x = G.db (G.p x)+1 := by
  have nb := G.no_gate_in_union A C hh ne G.gate_mark G.e_nogates.2
  obtain ⟨u,v,tu,nv,e,hd⟩ := G.exit (U:=G.Union x y) (Or.inl ta.1) nb
  have down := (G.boundary_down A C hh ne tu nv e).1
  have nt : ¬G.Cotree u v := fun ct=>G.no_gate_exit e down (G.boundary_strict A D C hh ne tu nv ct).1 hd
  have t := G.tri a x G.b; have g := G.gate_eq C
  have ty := ta.2; have tx := ta.1
  unfold Tight at ty tx
  rw [G.symm a x,G.symm a G.b,G.symm x G.b] at t
  rcases G.boundary_tree A C hh ne tu nv e nt with ⟨ux,vp⟩|⟨uy,vp⟩
  · subst u; subst v
    have t2 := G.tri x (G.p x) G.b
    rw [G.symm x G.b,G.symm (G.p x) G.b] at t2
    rw [G.symm a x,G.symm a G.b,G.symm (G.p x) G.b] at hd
    exact ⟨by arith,by arith⟩
  · subst u; subst v
    have t2 := G.tri y (G.p y) G.b; have tyb := G.tri G.r y a
    rw [G.symm y G.b,G.symm (G.p y) G.b] at t2
    rw [G.symm a y,G.symm a G.b,G.symm (G.p y) G.b] at hd
    arith

/-- The minimum outside height argument excludes every cotree boundary. -/
theorem no_cotree_boundary (A : G.RiseRule) (D : G.DownRule) {x y : V} (C : G.Collision x y) (hh : G.h x=G.h y) (ne : x≠y) :
    ∀ a c, G.Union x y a → ¬G.Union x y c → G.Cotree a c → False := by
  let P (k : Nat) := ∀ a c, G.h c=k → G.Union x y a → ¬G.Union x y c → G.Cotree a c → False
  have H (k : Nat) : P k := by
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro a c hc ta nc ct
      have aux (u v : V) (Cuv : G.Collision u v) (huv : G.h u=G.h v) (nev : u≠v)
          (tu : G.Exclusive u v a)
          (ncu : ¬G.Union u v c)
          (conv : ∀ w, G.Union u v w ↔ G.Union x y w) : False := by
        have down := (G.boundary_down A Cuv huv nev (Or.inl tu.1) ncu ct.1).1
        have sc := G.boundary_strict A D Cuv huv nev (Or.inl tu.1) ncu ct
        have coll := Cuv c sc.2
        have t1 := G.tri u a c; have ea := ct.1
        have tcopy := tu.1; unfold Tight at tcopy
        have ub : G.d v c + G.h v ≤ G.h c+2 := by arith
        obtain ⟨z,w,tz,nw,e,hd⟩ := G.exit (U:=G.Tight v) (G.tight_self v) (fun tc=>ncu (Or.inr tc))
        have nr : ¬G.h z+1=G.h w := fun hr=>nw (G.rise tz e hr)
        have nh : ¬G.h z=G.h w := fun he=>G.no_horizontal A Cuv huv nev (Or.inr tz) e he
        have L := G.lipschitz e
        have zw : G.h w+1=G.h z := by arith
        have t2 := G.tri G.r w c
        have tcopy := tz; unfold Tight at tcopy
        have twc : G.Tight w c := by unfold Tight; arith
        have nwU : ¬G.Union u v w := by
          intro tw
          rcases tw with t|t
          · exact ncu (Or.inl (G.tight_trans t twc))
          · exact ncu (Or.inr (G.tight_trans t twc))
        have nz : ¬G.Tight u z := fun t=>nwU (G.shared_neighbors A Cuv huv nev t tz e)
        by_cases ctz : G.Cotree z w
        · have wc : G.h w ≤ k := by unfold Tight at twc; arith
          by_cases lt : G.h w < k
          · exact ih (G.h w) lt z w rfl ((conv z).1 (Or.inr tz)) (fun tw=>nwU ((conv w).2 tw)) ctz
          · have eq : w=c := (G.zero w c).1 (by unfold Tight at twc; arith)
            subst w
            have az := G.same_hole ct ctz (G.exclusive_unmarked Cuv huv tu)
              (G.exclusive_unmarked (G.col_symm Cuv) huv.symm ⟨tz,nz⟩)
            subst z; exact tu.2 tz
        · have pv := G.down_parent e zw ctz
          have zv : z=v := by
            apply Classical.byContradiction
            intro nzv; exact nw (pv ▸ G.exclusive_parent A (G.col_symm Cuv) huv.symm nev.symm ⟨tz,nz⟩ nzv)
          subst z
          have fa := (G.exclusive_gate A D Cuv huv nev tu).1
          have fb := (G.exclusive_gate A D (G.col_symm Cuv) huv.symm nev.symm (G.exclusive_root huv.symm nev.symm)).2
          have gate := G.gate_eq Cuv
          have q := G.tri G.b (G.p v) c
          have sr := sc.1; unfold Strict at sr
          have hpar := zw; rw [←pv] at hpar twc
          unfold Tight at twc
          arith
      obtain ⟨_,ex|ey⟩ := G.boundary_down A C hh ne ta nc ct.1
      · exact aux x y C hh ne ex nc (fun _=>Iff.rfl)
      · exact aux y x (G.col_symm C) hh.symm ne.symm ey (fun tw=>nc (G.union_swap tw)) (fun _=>or_comm)
  intro a c ta nc ct; exact H (G.h c) a c rfl ta nc ct

/-- With all cotree exits excluded, equal-depth collisions ascend to the parents. -/
theorem parent_collision (A : G.RiseRule) (D : G.DownRule) {x y : V} (C : G.Collision x y) (hh : G.h x=G.h y) (ne : x≠y) :
    G.Collision (G.p x) (G.p y) ∧ G.p x≠G.p y ∧ G.h (G.p x)<G.h x ∧ G.h (G.p x)=G.h (G.p y) := by
  have nr := G.no_gate_in_union A C hh ne G.root_mark G.e_nogates.1
  have nb := G.no_gate_in_union A C hh ne G.gate_mark G.e_nogates.2
  have xr : x≠G.r := fun e=>nr (e ▸ Or.inl (G.tight_self x))
  have yr : y≠G.r := fun e=>nr (e ▸ Or.inr (G.tight_self y))
  have px := G.parent x xr; have py := G.parent y yr
  have parents_ne : G.p x ≠ G.p y := by
    intro eq
    have xp : x≠G.p x := fun e=>by have hp:=px.2; rw [←e] at hp; arith
    have outside : ∃ s, ¬G.Union x y s ∧ s≠G.p x := by
      by_cases rr : G.r=G.p x
      · exact ⟨G.b,nb,fun e=>G.gates_ne (rr.trans e.symm)⟩
      · exact ⟨G.r,nr,rr⟩
    obtain ⟨s,ns,sp⟩ := outside
    obtain ⟨a,c,ta,nc,cp,e⟩ := G.no_cut (G.Union x y) (G.p x) x s (Or.inl (G.tight_self x)) ns xp sp
    have nt : ¬G.Cotree a c := fun ct=>G.no_cotree_boundary A D C hh ne a c ta nc ct
    rcases G.boundary_tree A C hh ne ta nc e nt with ⟨_,ec⟩|⟨_,ec⟩
    · exact cp ec
    · exact cp (ec.trans eq.symm)
  have external (u v : V) (Cuv : G.Collision u v) (huv : G.h u=G.h v) (nev : u≠v)
      (ur : u≠G.r) (s : V) (ms : G.M s) (ns : ¬G.Union u v s) : G.d u s=G.d (G.p u) s+1 := by
    obtain ⟨a,c,ta,nc,e,hd⟩ := G.exit (U:=G.Union u v) (Or.inl (G.tight_self u)) ns
    have nt : ¬G.Cotree a c := fun ct=>G.no_cotree_boundary A D Cuv huv nev a c ta nc ct
    rcases G.boundary_tree A Cuv huv nev ta nc e nt with ⟨au,cp⟩|⟨av,cp⟩
    · subst a; subst c; rw [G.self] at hd; arith
    · subst a; subst c
      have t := G.tri v (G.p v) s; have col := Cuv s ms
      have pos : G.d u v ≠ 0 := fun h=>nev ((G.zero u v).1 h)
      arith
  refine ⟨?_,parents_ne,by arith,by arith⟩
  intro s ms
  by_cases inside : G.Union x y s
  · have both : G.Tight x s ∧ G.Tight y s := by
      rcases inside with tx|ty
      · exact ⟨tx,G.tight_mark C hh tx ms⟩
      · exact ⟨G.tight_mark (G.col_symm C) hh.symm ty ms,ty⟩
    have ex := G.tri (G.p x) x s; have ey := G.tri (G.p y) y s
    rw [G.symm (G.p x) x] at ex
    rw [G.symm (G.p y) y] at ey
    have lx := G.tri G.r (G.p x) s; have ly := G.tri G.r (G.p y) s
    have tx := both.1; have ty := both.2
    unfold Tight at tx ty
    arith
  · have ex := external x y C hh ne xr s ms inside
    have ey := external y x (G.col_symm C) hh.symm ne.symm yr s ms (fun t=>inside (G.union_swap t))
    have col := C s ms
    arith

/-- Main theorem: the binary-sink / supported strict-contact criterion. -/
theorem resolves (A : G.RiseRule) (D : G.DownRule) {x y : V} (C : G.Collision x y) : x=y := by
  have height : ∀ u v, G.Collision u v → G.h u=G.h v := by
    intro u v col
    by_cases hu : G.h u < G.h v
    · exact False.elim (G.unequal D (G.col_symm col) hu)
    · by_cases hv : G.h v < G.h u
      · exact False.elim (G.unequal D col hv)
      · arith
  let P (k : Nat) := ∀ u v, G.h u=k → G.Collision u v → u=v
  have H (k : Nat) : P k := by
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro u v hk col
      apply Classical.byContradiction
      intro ne
      obtain ⟨pc,pne,lt,_⟩ := G.parent_collision A D col (height u v col) ne
      exact pne (ih (G.h (G.p u)) (by arith) (G.p u) (G.p v) rfl pc)
  exact H (G.h x) x y rfl C

end Model
end BinaryGate57

#print axioms BinaryGate57.Model.unequal
#print axioms BinaryGate57.Model.common_sinks
#print axioms BinaryGate57.Model.no_cotree_boundary
#print axioms BinaryGate57.Model.resolves
