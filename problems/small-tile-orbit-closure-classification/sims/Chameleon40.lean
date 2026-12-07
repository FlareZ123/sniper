import Std

namespace Chameleon40

/-- A concrete two-sided period-doubling phase. The value at zero is arbitrary. -/
def phaseNat (n : Nat) : Bool :=
  if h : n < 2 then false else
    if n % 2 = 1 then false else !(phaseNat (n / 2))
termination_by n
decreasing_by omega

def phase (n : Int) : Bool := phaseNat n.natAbs

theorem phaseNat_odd (n : Nat) (h : n % 2 = 1) : phaseNat n = false := by
  rw [phaseNat]
  split <;> simp_all

theorem phaseNat_double (n : Nat) (h : n ≠ 0) : phaseNat (2*n) = !(phaseNat n) := by
  rw [phaseNat]
  have h1 : ¬ 2*n < 2 := by omega
  have h3 : 2*n / 2 = n := by omega
  simp [h1,h3]

theorem phase_odd (n : Int) (h : n % 2 = 1) : phase n = false := by
  unfold phase
  apply phaseNat_odd
  omega

theorem phase_double (n : Int) (h : n ≠ 0) : phase (2*n) = !(phase n) := by
  unfold phase
  rw [Int.natAbs_mul]
  change phaseNat (2*n.natAbs) = _
  apply phaseNat_double
  omega

/-- Every interval of length 4|d| contains a witnessed failure of period d.
    Both sampled indices are nonzero, so the exceptional value at zero is harmless. -/
theorem phase_defect (d k : Int) (hd : d ≠ 0) :
    ∃ t : Int, 0 ≤ t ∧ t < 4*(d.natAbs : Int) ∧ k+t ≠ 0 ∧ k+t+d ≠ 0 ∧
      phase (k+t+d) ≠ phase (k+t) := by
  by_cases ho : d % 2 = 1
  · let t := (2-k) % 4
    have ht : 0 ≤ t ∧ t < 4 := by dsimp [t]; omega
    have hk : (k+t) % 4 = 2 := by dsimp [t]; omega
    have h1 : k+t ≠ 0 := by omega
    have h2 : k+t+d ≠ 0 := by omega
    have h3 : (k+t+d) % 2 = 1 := by omega
    have h4 : ((k+t)/2) % 2 = 1 := by omega
    have h5 : 2*((k+t)/2) = k+t := by omega
    have h6 : (k+t)/2 ≠ 0 := by omega
    have h7 : phase (k+t) = true := by
      rw [← h5, phase_double _ h6, phase_odd _ h4]
      rfl
    refine ⟨t, ht.1, by omega, h1, h2, ?_⟩
    rw [phase_odd _ h3, h7]
    decide
  · let e := d/2
    have he : d = 2*e := by dsimp [e]; omega
    have he0 : e ≠ 0 := by omega
    have ha : d.natAbs = 2*e.natAbs := by rw [he, Int.natAbs_mul]; rfl
    let k0 := (k+1)/2
    obtain ⟨s, hs0, hs1, hs2, hs3, hs4⟩ := phase_defect e k0 he0
    let t := 2*(k0+s)-k
    have ht0 : 0 ≤ t := by dsimp [t,k0]; omega
    have ht1 : t < 4*(d.natAbs : Int) := by dsimp [t,k0]; omega
    have ht2 : k+t = 2*(k0+s) := by dsimp [t]; omega
    have ht3 : k+t+d = 2*(k0+s+e) := by omega
    refine ⟨t,ht0,ht1,by omega,by omega,?_⟩
    rw [ht3,ht2,phase_double _ hs3,phase_double _ hs2]
    intro h
    apply hs4
    simpa using h
termination_by d.natAbs
decreasing_by omega


/-- Product-topological orbit closure, defined through finite square windows. -/
def InOrbitClosure (f g : Int → Int → Bool) : Prop :=
  ∀ N : Nat, ∃ sx sy : Int, ∀ x y : Int,
    x.natAbs ≤ N → y.natAbs ≤ N → g x y = f (x+sx) (y+sy)

def IsPeriod (g : Int → Int → Bool) (h k : Int) : Prop :=
  ∀ x y, g (x+h) (y+k) = g x y

theorem period_multiple (g : Int → Int → Bool) (h k : Int)
    (hp : IsPeriod g h k) (m : Nat) : IsPeriod g ((m:Int)*h) ((m:Int)*k) := by
  induction m with
  | zero => intro x y; simp
  | succ m ih =>
    intro x y
    have hx : x+((m+1:Nat):Int)*h = (x+(m:Int)*h)+h := by
      simp [Int.add_mul, Int.add_assoc]
    have hy : y+((m+1:Nat):Int)*k = (y+(m:Int)*k)+k := by
      simp [Int.add_mul, Int.add_assoc]
    rw [hx,hy,hp,ih]

/-- Read one robust phase on one full lattice residue class. -/
def ReadsPhase (f : Int → Int → Bool) (M : Nat) (px py a b : Int) : Prop :=
  ∀ i j : Int, f (px+(M:Int)*i) (py+(M:Int)*j) = phase (a*i+b*j)

theorem shifted_sample_bound (p r v t : Int) (M R : Nat)
    (hr : r.natAbs ≤ M) (ht : t.natAbs ≤ R) :
    (p-r+(M:Int)*v*t).natAbs ≤ p.natAbs+M+M*v.natAbs*R := by
  calc
    _ ≤ (p-r).natAbs + ((M:Int)*v*t).natAbs := Int.natAbs_add_le _ _
    _ ≤ p.natAbs+M+M*v.natAbs*R := by
      rw [Int.natAbs_mul,Int.natAbs_mul,Int.natAbs_natCast]
      exact Nat.add_le_add (Nat.le_trans (Int.natAbs_sub_le _ _) (Nat.add_le_add_left hr _))
        (Nat.mul_le_mul_left _ ht)

/-- Exact, finite-window obstruction in the ACTUAL orbit closure of f.
    A period (h,k) of any limit must annihilate the phase's linear form. -/
theorem phase_forces_direction (f g : Int → Int → Bool) (M : Nat)
    (hM : 0 < M) (px py a b v w h k : Int)
    (hprim : a*v+b*w=1) (hs : ReadsPhase f M px py a b)
    (hc : InOrbitClosure f g) (hp : IsPeriod g h k) : a*h+b*k=0 := by
  apply Classical.byContradiction
  intro hn
  let d := a*h+b*k
  let R := 4*d.natAbs
  let N := px.natAbs+py.natAbs+2*M+M*v.natAbs*R+M*w.natAbs*R+
      M*h.natAbs+M*k.natAbs
  obtain ⟨sx,sy,hl⟩ := hc N
  let qx := sx/(M:Int)
  let qy := sy/(M:Int)
  let rx := sx%(M:Int)
  let ry := sy%(M:Int)
  have hM' : (0:Int) < M := by omega
  have hrx : rx.natAbs ≤ M := by
    have hh := Int.emod_nonneg sx (by omega : (M:Int) ≠ 0)
    have hh' := Int.emod_lt_of_pos sx hM'
    dsimp [rx]; omega
  have hry : ry.natAbs ≤ M := by
    have hh := Int.emod_nonneg sy (by omega : (M:Int) ≠ 0)
    have hh' := Int.emod_lt_of_pos sy hM'
    dsimp [ry]; omega
  have hdx : (M:Int)*qx+rx=sx := by
    dsimp [qx,rx]; exact Int.mul_ediv_add_emod sx (M:Int)
  have hdy : (M:Int)*qy+ry=sy := by
    dsimp [qy,ry]; exact Int.mul_ediv_add_emod sy (M:Int)
  obtain ⟨t,ht0,ht1,_,_,htd⟩ := phase_defect d (a*qx+b*qy) hn
  have htR : t.natAbs ≤ R := by dsimp [R]; omega
  let x := px-rx+(M:Int)*v*t
  let y := py-ry+(M:Int)*w*t
  have hx : x.natAbs ≤ px.natAbs+M+M*v.natAbs*R :=
    shifted_sample_bound px rx v t M R hrx htR
  have hy : y.natAbs ≤ py.natAbs+M+M*w.natAbs*R :=
    shifted_sample_bound py ry w t M R hry htR
  have hx' : (x+(M:Int)*h).natAbs ≤ px.natAbs+M+M*v.natAbs*R+M*h.natAbs := by
    apply Nat.le_trans (Int.natAbs_add_le _ _)
    rw [Int.natAbs_mul,Int.natAbs_natCast]
    exact Nat.add_le_add_right hx _
  have hy' : (y+(M:Int)*k).natAbs ≤ py.natAbs+M+M*w.natAbs*R+M*k.natAbs := by
    apply Nat.le_trans (Int.natAbs_add_le _ _)
    rw [Int.natAbs_mul,Int.natAbs_natCast]
    exact Nat.add_le_add_right hy _
  have h1 := hl x y (by dsimp [N]; omega) (by dsimp [N]; omega)
  have h2 := hl (x+(M:Int)*h) (y+(M:Int)*k) (by dsimp [N]; omega) (by dsimp [N]; omega)
  have hpM := period_multiple g h k hp M x y
  have h3 : x+sx=px+(M:Int)*(qx+v*t) := by
    rw [← hdx]
    dsimp [x]
    rw [Int.mul_add,Int.mul_assoc]
    omega
  have h4 : y+sy=py+(M:Int)*(qy+w*t) := by
    rw [← hdy]
    dsimp [y]
    rw [Int.mul_add,Int.mul_assoc]
    omega
  have h5 : x+(M:Int)*h+sx=px+(M:Int)*(qx+v*t+h) := by
    rw [Int.mul_add]
    omega
  have h6 : y+(M:Int)*k+sy=py+(M:Int)*(qy+w*t+k) := by
    rw [Int.mul_add]
    omega
  rw [h3,h4,hs] at h1
  rw [h5,h6,hs] at h2
  have heq : phase (a*(qx+v*t+h)+b*(qy+w*t+k)) = phase (a*(qx+v*t)+b*(qy+w*t)) := by
    rw [← h1,← h2,hpM]
  have h7 : a*(qx+v*t)+b*(qy+w*t)=a*qx+b*qy+t := by
    simp only [Int.mul_add, ← Int.mul_assoc]
    have he := congrArg (fun z : Int => z*t) hprim
    simp only [Int.add_mul,Int.one_mul] at he
    omega
  have h8 : a*(qx+v*t+h)+b*(qy+w*t+k)=a*qx+b*qy+t+d := by
    simp only [Int.mul_add, ← Int.mul_assoc] at *
    dsimp [d]
    omega
  rw [h7,h8] at heq
  exact htd heq

/-- Two independent primitive phase readouts force a free orbit closure. -/
theorem two_phases_free (f g : Int → Int → Bool) (M : Nat) (hM : 0<M)
    (px py qx qy a b c e v w z u h k : Int)
    (hprim1 : a*v+b*w=1) (hprim2 : c*z+e*u=1)
    (hind : a*e-b*c≠0)
    (hs1 : ReadsPhase f M px py a b) (hs2 : ReadsPhase f M qx qy c e)
    (hc : InOrbitClosure f g) (hp : IsPeriod g h k) : h=0 ∧ k=0 := by
  have h1 := phase_forces_direction f g M hM px py a b v w h k hprim1 hs1 hc hp
  have h2 := phase_forces_direction f g M hM qx qy c e z u h k hprim2 hs2 hc hp
  have hh : (a*e-b*c)*h=0 := by
    have he := congrArg (fun t : Int => e*t) h1
    have hb := congrArg (fun t : Int => b*t) h2
    simp only [Int.mul_add, Int.mul_zero] at he hb
    simp only [Int.sub_mul, ← Int.mul_assoc] at *
    rw [Int.mul_comm e a,Int.mul_comm e b] at he
    omega
  have hk : (a*e-b*c)*k=0 := by
    have hc' := congrArg (fun t : Int => c*t) h1
    have ha := congrArg (fun t : Int => a*t) h2
    simp only [Int.mul_add,Int.mul_zero] at hc' ha
    simp only [Int.sub_mul, ← Int.mul_assoc] at *
    rw [Int.mul_comm c a,Int.mul_comm c b] at hc'
    omega
  exact ⟨(Int.mul_eq_zero.mp hh).resolve_left hind,(Int.mul_eq_zero.mp hk).resolve_left hind⟩


/-- Integer sums over finite lists; no convergence hypothesis is hidden. -/
def sm {A : Type} (xs : List A) (f : A → Int) : Int := (xs.map f).sum

@[simp] theorem sm_nil {A : Type} (f : A → Int) : sm [] f = 0 := rfl
@[simp] theorem sm_cons {A : Type} (x : A) (xs : List A) (f : A → Int) :
    sm (x::xs) f = f x + sm xs f := rfl

theorem sm_congr {A : Type} (xs : List A) (f g : A → Int)
    (h : ∀ x ∈ xs, f x = g x) : sm xs f = sm xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [sm_cons]
    rw [h x (by simp), ih (fun y hy => h y (by simp [hy]))]

theorem sm_add {A : Type} (xs : List A) (f g : A → Int) :
    sm xs (fun x => f x+g x) = sm xs f+sm xs g := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [sm_cons,ih]; omega

theorem sm_mul {A : Type} (xs : List A) (a : Int) (f : A → Int) :
    sm xs (fun x => a*f x) = a*sm xs f := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [sm_cons,ih,Int.mul_add]

theorem sm_zero {A : Type} (xs : List A) : sm xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [ih]

theorem sm_swap {A B : Type} (xs : List A) (ys : List B) (f : A → B → Int) :
    sm xs (fun x => sm ys (f x)) = sm ys (fun y => sm xs (fun x => f x y)) := by
  induction xs with
  | nil => simp [sm_zero]
  | cons x xs ih =>
    simp only [sm_cons,ih]
    rw [← sm_add]

theorem sm_nonneg {A : Type} (xs : List A) (f : A → Int)
    (h : ∀ x ∈ xs, 0 ≤ f x) : 0 ≤ sm xs f := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hy := ih (fun y hy => h y (by simp [hy]))
    simp only [sm_cons]; omega

theorem sm_mem_le {A : Type} (xs : List A) (f : A → Int)
    (h : ∀ x ∈ xs, 0 ≤ f x) (x : A) (hx : x ∈ xs) : f x ≤ sm xs f := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    have hy := h y (by simp)
    have hz : ∀ z ∈ ys, 0 ≤ f z := fun z hz => h z (by simp [hz])
    simp only [List.mem_cons] at hx
    simp only [sm_cons]
    rcases hx with rfl | hx
    · have hys := sm_nonneg ys f hz; omega
    · have hys := ih hz hx; omega

theorem single_key_sum (ks : List Int) (hk : ks.Nodup) (k : Int) (a : Int) :
    sm ks (fun j => if k=j then a else 0) = if k ∈ ks then a else 0 := by
  induction ks with
  | nil => simp
  | cons j js ih =>
    have hnd := List.nodup_cons.mp hk
    simp only [sm_cons,ih hnd.2,List.mem_cons]
    by_cases h : k=j
    · subst k
      simp [hnd.1]
    · simp [h]

def uniq : List Int → List Int
  | [] => []
  | x::xs => if x ∈ uniq xs then uniq xs else x::uniq xs

theorem uniq_mem (xs : List Int) (x : Int) : x ∈ uniq xs ↔ x ∈ xs := by
  induction xs generalizing x with
  | nil => simp [uniq]
  | cons y ys ih =>
    rw [uniq]
    split <;> rename_i hh
    · have hyy := (ih y).mp hh
      simp only [ih,List.mem_cons]
      constructor
      · exact Or.inr
      · intro h; rcases h with rfl | h; exact hyy; exact h
    · simp [ih]

theorem uniq_nodup (xs : List Int) : (uniq xs).Nodup := by
  induction xs with
  | nil => simp [uniq]
  | cons x xs ih =>
    rw [uniq]
    split <;> rename_i hh
    · exact ih
    · exact List.nodup_cons.mpr ⟨hh,ih⟩

/-- Arbitrary independent switches of finite convolution fibers preserve
    convolution whenever both alternatives have the same fiber sums. -/
theorem switch_fiber_sums {A : Type} (xs : List A) (key : A → Int)
    (B C : A → Int) (s : Int → Bool)
    (h : ∀ j, sm xs (fun x => if key x=j then B x else 0) =
               sm xs (fun x => if key x=j then C x else 0)) :
    sm xs (fun x => if s (key x) then C x else B x) = sm xs B := by
  let ks := uniq (xs.map key)
  have hnd : ks.Nodup := uniq_nodup _
  have hmem : ∀ x ∈ xs, key x ∈ ks := by
    intro x hx
    apply (uniq_mem _ _).mpr
    exact List.mem_map.mpr ⟨x,hx,rfl⟩
  have hExpand (f : A → Int) :
      sm xs f = sm ks (fun j => sm xs (fun x => if key x=j then f x else 0)) := by
    rw [← sm_swap]
    apply sm_congr
    intro x hx
    rw [single_key_sum ks hnd]
    simp [hmem x hx]
  rw [hExpand (fun x => if s (key x) then C x else B x), hExpand B]
  apply sm_congr
  intro j hj
  by_cases hs : s j = true
  · rw [h j]
    apply sm_congr
    intro x hx
    by_cases he : key x=j <;> simp [he,hs]
  · apply sm_congr
    intro x hx
    by_cases he : key x=j <;> simp [he,hs]

abbrev Tile := List (Int × Int)
abbrev Field := Int → Int → Int

def cover (F : Tile) (f : Field) (x y : Int) : Int :=
    sm F (fun p => f (x-p.1) (y-p.2))

def selected (B C : Field) (key : Int → Int → Int) (s : Int → Bool) : Field :=
    fun x y => if s (key x y) then C x y else B x y

def SameFiberCover (F : Tile) (B C : Field) (key : Int → Int → Int) : Prop :=
    ∀ x y j : Int,
      sm F (fun p => if key (x-p.1) (y-p.2)=j then B (x-p.1) (y-p.2) else 0) =
      sm F (fun p => if key (x-p.1) (y-p.2)=j then C (x-p.1) (y-p.2) else 0)

theorem cover_selected (F : Tile) (B C : Field) (key : Int → Int → Int) (s : Int → Bool)
    (h : SameFiberCover F B C key) (x y : Int) :
    cover F (selected B C key s) x y = cover F B x y := by
  exact switch_fiber_sums F (fun p => key (x-p.1) (y-p.2))
    (fun p => B (x-p.1) (y-p.2)) (fun p => C (x-p.1) (y-p.2)) s (h x y)

def NN (f : Field) : Prop := ∀ x y, 0 ≤ f x y

theorem selected_nn (B C : Field) (key : Int → Int → Int) (s : Int → Bool)
    (hB : NN B) (hC : NN C) : NN (selected B C key s) := by
  intro x y; unfold selected; split <;> first | apply hB | apply hC

theorem cover_add (F : Tile) (f g : Field) (x y : Int) :
    cover F (fun a b => f a b + g a b) x y = cover F f x y + cover F g x y :=
  sm_add F _ _

/-- Nonnegative integral anchor multiplicities with level at most one
    are automatically binary, provided the tile is nonempty. -/
theorem cover_binary (F : Tile) (f E : Field) (hF : F ≠ []) (hn : NN f)
    (hE : ∀ x y, E x y ≤ 1) (h : ∀ x y, cover F f x y=E x y) :
    ∀ x y, 0 ≤ f x y ∧ f x y ≤ 1 := by
  intro x y
  cases F with
  | nil => contradiction
  | cons p ps =>
    have hl := sm_mem_le (p::ps) (fun q => f (x+p.1-q.1) (y+p.2-q.2))
      (fun q _ => hn _ _) p (by simp)
    have hcov := h (x+p.1) (y+p.2)
    have he := hE (x+p.1) (y+p.2)
    unfold cover at hcov
    have hx : x+p.1-p.1=x := by omega
    have hy : y+p.2-p.2=y := by omega
    rw [hx,hy] at hl
    exact ⟨hn _ _,by omega⟩

/-- Literal anchor sum after two families of independent slice switches. -/
def switched (r B C D G : Field) (key1 key2 : Int → Int → Int)
    (s1 s2 : Int → Bool) : Field :=
    fun x y => r x y + selected B C key1 s1 x y + selected D G key2 s2 x y

theorem switched_exact (F : Tile) (E r B C D G : Field) (key1 key2 : Int → Int → Int)
    (h1 : SameFiberCover F B C key1) (h2 : SameFiberCover F D G key2)
    (hbase : ∀ x y, cover F (fun a b => r a b+B a b+D a b) x y=E x y)
    (s1 s2 : Int → Bool) (x y : Int) : cover F (switched r B C D G key1 key2 s1 s2) x y=E x y := by
  unfold switched
  rw [cover_add,cover_add,cover_selected F B C key1 s1 h1,cover_selected F D G key2 s2 h2]
  rw [← cover_add,← cover_add]
  exact hbase x y

/-- An abstract chameleon system, stated entirely in literal integer coordinates.
    The background and every switch choice have exactly the desired cover. -/
structure SwitchData where
  F : Tile
  nonempty : F ≠ []
  E : Field
  level : ∀ x y, E x y ≤ 1
  r : Field
  B : Field
  C : Field
  D : Field
  G : Field
  r_nn : NN r
  B_nn : NN B
  C_nn : NN C
  D_nn : NN D
  G_nn : NN G
  key1 : Int → Int → Int
  key2 : Int → Int → Int
  fiber1 : SameFiberCover F B C key1
  fiber2 : SameFiberCover F D G key2
  base : ∀ x y, cover F (fun a b => r a b+B a b+D a b) x y=E x y

def SwitchData.config (S : SwitchData) (s1 s2 : Int → Bool) : Field :=
    switched S.r S.B S.C S.D S.G S.key1 S.key2 s1 s2

theorem SwitchData.exact (S : SwitchData) (s1 s2 : Int → Bool) (x y : Int) :
    cover S.F (S.config s1 s2) x y=S.E x y :=
  switched_exact S.F S.E S.r S.B S.C S.D S.G S.key1 S.key2 S.fiber1 S.fiber2 S.base s1 s2 x y

theorem SwitchData.binary (S : SwitchData) (s1 s2 : Int → Bool) (x y : Int) :
    0 ≤ S.config s1 s2 x y ∧ S.config s1 s2 x y ≤ 1 := by
  apply cover_binary S.F _ S.E S.nonempty _ S.level (S.exact s1 s2)
  intro x y
  have hr := S.r_nn x y
  have h1 := selected_nn S.B S.C S.key1 s1 S.B_nn S.C_nn x y
  have h2 := selected_nn S.D S.G S.key2 s2 S.D_nn S.G_nn x y
  unfold SwitchData.config switched
  omega

/-- At a distinguishing anchor, every contribution from the other family
    and from the background is forced to vanish, not assumed disjoint. -/
theorem SwitchData.read1 (S : SwitchData) (s1 s2 : Int → Bool) (x y : Int)
    (hB : S.B x y=0) (hC : S.C x y=1) :
    S.config s1 s2 x y = if s1 (S.key1 x y) then 1 else 0 := by
  have h := (S.binary (fun _ => true) s2 x y).2
  unfold SwitchData.config switched at h ⊢
  have hh : selected S.B S.C S.key1 (fun _ => true) x y=1 := by simp [selected,hC]
  rw [hh] at h
  have hr := S.r_nn x y
  have h2 := selected_nn S.D S.G S.key2 s2 S.D_nn S.G_nn x y
  have hz : S.r x y + selected S.D S.G S.key2 s2 x y = 0 := by omega
  have hsel : selected S.B S.C S.key1 s1 x y = (if s1 (S.key1 x y) then 1 else 0) := by
    simp [selected,hB,hC]
  rw [hsel]
  omega

theorem SwitchData.read2 (S : SwitchData) (s1 s2 : Int → Bool) (x y : Int)
    (hD : S.D x y=0) (hG : S.G x y=1) :
    S.config s1 s2 x y = if s2 (S.key2 x y) then 1 else 0 := by
  have h := (S.binary s1 (fun _ => true) x y).2
  unfold SwitchData.config switched at h ⊢
  have hh : selected S.D S.G S.key2 (fun _ => true) x y=1 := by simp [selected,hG]
  rw [hh] at h
  have hr := S.r_nn x y
  have h1 := selected_nn S.B S.C S.key1 s1 S.B_nn S.C_nn x y
  have hz : S.r x y + selected S.B S.C S.key1 s1 x y = 0 := by omega
  have hsel : selected S.D S.G S.key2 s2 x y = (if s2 (S.key2 x y) then 1 else 0) := by
    simp [selected,hD,hG]
  rw [hsel]
  omega

/-- Full conditional chameleon theorem: exact tiling AND actual orbit-closure
    freeness are conclusions, not hypotheses. Only the two periodic
    distinguishing residue classes and finite fiber identities are required. -/
theorem chameleon_free (S : SwitchData) (M : Nat) (hM : 0<M)
    (px py qx qy a b c e v w z u : Int)
    (hprim1 : a*v+b*w=1) (hprim2 : c*z+e*u=1) (hind : a*e-b*c≠0)
    (hs1 : ∀ i j : Int,
      S.B (px+(M:Int)*i) (py+(M:Int)*j)=0 ∧
      S.C (px+(M:Int)*i) (py+(M:Int)*j)=1 ∧
      S.key1 (px+(M:Int)*i) (py+(M:Int)*j)=a*i+b*j)
    (hs2 : ∀ i j : Int,
      S.D (qx+(M:Int)*i) (qy+(M:Int)*j)=0 ∧
      S.G (qx+(M:Int)*i) (qy+(M:Int)*j)=1 ∧
      S.key2 (qx+(M:Int)*i) (qy+(M:Int)*j)=c*i+e*j) :
    ∃ f : Int → Int → Bool,
      (∀ x y, cover S.F (fun a b => if f a b then 1 else 0) x y=S.E x y) ∧
      (∀ g h k, InOrbitClosure f g → IsPeriod g h k → h=0 ∧ k=0) := by
  let f : Int → Int → Bool := fun x y => decide (S.config phase phase x y=1)
  have hf : ∀ x y, (if f x y then (1:Int) else 0)=S.config phase phase x y := by
    intro x y
    have h := S.binary phase phase x y
    dsimp [f]
    by_cases hh : S.config phase phase x y=1
    · simp [hh]
    · have hz : S.config phase phase x y=0 := by omega
      simp [hz]
  refine ⟨f,?_,?_⟩
  · intro x y
    unfold cover
    rw [sm_congr S.F _ (fun p => S.config phase phase (x-p.1) (y-p.2)) (fun p _ => hf _ _)]
    exact S.exact phase phase x y
  · have hread1 : ReadsPhase f M px py a b := by
      intro i j
      obtain ⟨h0,h1,hk⟩ := hs1 i j
      have hr := S.read1 phase phase _ _ h0 h1
      dsimp [f]
      rw [hr,hk]
      cases phase (a*i+b*j) <;> decide
    have hread2 : ReadsPhase f M qx qy c e := by
      intro i j
      obtain ⟨h0,h1,hk⟩ := hs2 i j
      have hr := S.read2 phase phase _ _ h0 h1
      dsimp [f]
      rw [hr,hk]
      cases phase (c*i+e*j) <;> decide
    intro g h k hc hp
    exact two_phases_free f g M hM px py qx qy a b c e v w z u h k hprim1 hprim2 hind hread1 hread2 hc hp

#print axioms phase_defect
#print axioms period_multiple
#print axioms shifted_sample_bound
#print axioms phase_forces_direction
#print axioms two_phases_free
#print axioms switch_fiber_sums
#print axioms cover_selected
#print axioms cover_binary
#print axioms switched_exact
#print axioms SwitchData.read1
#print axioms SwitchData.read2
#print axioms chameleon_free

end Chameleon40
