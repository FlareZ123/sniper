import Std

set_option warningAsError true
set_option autoImplicit false
namespace LauRepair91

-- A finite collection of constraints, each excluding at most one of a
-- list of distinct candidates, cannot cover a longer candidate list.
theorem exists_good {A B : Type} [DecidableEq A] (bad : B → A → Prop)
    (cs : List B) (xs : List A) (nd : xs.Nodup)
    (few : cs.length < xs.length)
    (uniq : ∀ b ∈ cs, ∀ x ∈ xs, ∀ y ∈ xs, bad b x → bad b y → x=y) :
    ∃ x ∈ xs, ∀ b ∈ cs, ¬ bad b x := by
  induction cs generalizing xs with
  | nil =>
    obtain ⟨x,hx⟩ := List.length_pos_iff_exists_mem.mp (by simpa using few)
    exact ⟨x,hx,by simp⟩
  | cons b cs ih =>
    classical
    by_cases h : ∃ x ∈ xs, bad b x
    · obtain ⟨y,hy,hbad⟩ := h
      have hf : cs.length < (xs.erase y).length := by
        rw [List.length_erase_of_mem hy]; simp only [List.length_cons] at few; omega
      have hu : ∀ c ∈ cs, ∀ x ∈ xs.erase y, ∀ z ∈ xs.erase y,
          bad c x → bad c z → x=z := by
        intro c hc x hx z hz a b'
        exact uniq c (List.mem_cons.mpr (Or.inr hc)) x
          (List.mem_of_mem_erase hx) z (List.mem_of_mem_erase hz) a b'
      obtain ⟨x,hx,hgood⟩ := ih (xs.erase y) (nd.erase y) hf hu
      refine ⟨x,List.mem_of_mem_erase hx,?_⟩
      intro c hc hc_bad
      rcases List.mem_cons.mp hc with heq | hmem
      · subst c
        have xy := uniq b (by simp) x (List.mem_of_mem_erase hx) y hy hc_bad hbad
        subst x
        exact nd.not_mem_erase hx
      · exact hgood c hmem hc_bad
    · have hf : cs.length < xs.length := by simp only [List.length_cons] at few; omega
      have hu : ∀ c ∈ cs, ∀ x ∈ xs, ∀ y ∈ xs, bad c x → bad c y → x=y :=
        fun c hc => uniq c (List.mem_cons.mpr (Or.inr hc))
      obtain ⟨x,hx,hgood⟩ := ih xs nd hf hu
      refine ⟨x,hx,?_⟩
      intro c hc hc_bad
      rcases List.mem_cons.mp hc with rfl | hc
      · exact h ⟨x,hx,hc_bad⟩
      · exact hgood c hc hc_bad

-- The actual label permutation used by the repair algorithm.
def swapV {V : Type} [DecidableEq V] (a b v : V) : V :=
  if v=a then b else if v=b then a else v

def swapped {V : Type} [DecidableEq V] (f : V → Nat) (a b v : V) : Nat :=
  f (swapV a b v)

theorem swap_left {V : Type} [DecidableEq V] (f : V → Nat) (a b : V) :
    swapped f a b a = f b := by simp [swapped,swapV]

theorem swap_right {V : Type} [DecidableEq V] (f : V → Nat) {a b : V} (hab : a≠b) :
    swapped f a b b = f a := by
  have hba : b≠a := Ne.symm hab
  simp [swapped,swapV,hba]

theorem swap_else {V : Type} [DecidableEq V] (f : V → Nat) {a b v : V}
    (ha : v≠a) (hb : v≠b) : swapped f a b v = f v := by simp [swapped,swapV,ha,hb]

theorem swap_involution {V : Type} [DecidableEq V] {a b : V} (hab : a≠b) (v : V) :
    swapV a b (swapV a b v) = v := by
  have hba : b≠a := Ne.symm hab
  by_cases h : v=a
  · subst v; simp [swapV,hba]
  · by_cases h' : v=b
    · subst v; simp [swapV,hba]
    · simp [swapV,h,h']

theorem swapped_injective {V : Type} [DecidableEq V] {f : V → Nat}
    (inj : Function.Injective f) {a b : V} (hab : a≠b) :
    Function.Injective (swapped f a b) := by
  intro x y he
  have h : swapV a b x = swapV a b y := inj he
  have hh := congrArg (swapV a b) h
  rw [swap_involution hab,swap_involution hab] at hh
  exact hh

theorem swapped_image {V : Type} [DecidableEq V] (f : V → Nat) {a b : V} (hab : a≠b)
    (k : Nat) : (∃ v, swapped f a b v=k) ↔ (∃ v, f v=k) := by
  constructor
  · rintro ⟨v,hv⟩; exact ⟨swapV a b v,hv⟩
  · rintro ⟨v,hv⟩; refine ⟨swapV a b v,?_⟩
    unfold swapped; rw [swap_involution hab]; exact hv

-- The fixed sum of incident edge labels is s(v); swapping vertex labels
-- f never changes s. An edge is proper when the two weights differ.
def wt {V : Type} (s f : V → Nat) (v : V) : Nat := f v+s v

def properOff {V : Type} (adj : V → V → Prop) (s f : V → Nat) (todo : List V) : Prop :=
  ∀ x y, adj x y → x∉todo → y∉todo → wt s f x ≠ wt s f y

-- One greedy choice. The two independent kinds of forbidden candidates
-- are: a hub colliding with one of its neighbors, or the reservoir vertex
-- colliding with its own fixed neighbor color. The second kind removes at
-- most one candidate per tag/chain, even when the chain is arbitrarily long.
theorem choose_reservoir {V T : Type} [DecidableEq V]
    (adj : V → V → Prop) (s f : V → Nat) (h : V) (R : List V)
    (ns : List V) (tags : List T) (tag : V → T) (color : T → Nat)
    (inj : Function.Injective f) (nd : R.Nodup)
    (coverN : ∀ v, adj h v → v∈ns)
    (coverT : ∀ r∈R, tag r∈tags)
    (sumInj : ∀ r∈R, ∀ q∈R, tag r=tag q → s r=s q → r=q)
    (few : ns.length+tags.length < R.length) :
    ∃ r∈R, (∀ v, adj h v → f r+s h ≠ wt s f v) ∧
      f h+s r ≠ color (tag r) := by
  let bad : Sum V T → V → Prop := fun b r => match b with
    | .inl v => f r+s h=wt s f v
    | .inr t => tag r=t ∧ f h+s r=color t
  let cs : List (Sum V T) := ns.map Sum.inl ++ tags.map Sum.inr
  have hc : cs.length < R.length := by simpa [cs] using few
  have hu : ∀ b∈cs, ∀ x∈R, ∀ y∈R, bad b x → bad b y → x=y := by
    intro b _ x hx y hy bx by'
    cases b with
    | inl v =>
      change f x+s h=wt s f v at bx
      change f y+s h=wt s f v at by'
      exact inj (by omega)
    | inr t =>
      change tag x=t ∧ f h+s x=color t at bx
      change tag y=t ∧ f h+s y=color t at by'
      exact sumInj x hx y hy (bx.1.trans by'.1.symm) (by omega)
  obtain ⟨r,hr,hgood⟩ := exists_good bad cs R nd hc hu
  refine ⟨r,hr,?_,?_⟩
  · intro v hv he
    have hb : Sum.inl v ∈ cs := by
      apply List.mem_append.mpr; left
      exact List.mem_map.mpr ⟨v,coverN v hv,rfl⟩
    exact hgood (.inl v) hb he
  · intro he
    have hb : Sum.inr (tag r) ∈ cs := by
      apply List.mem_append.mpr; right
      exact List.mem_map.mpr ⟨tag r,coverT r hr,rfl⟩
    exact hgood (.inr (tag r)) hb ⟨rfl,he⟩

-- A label repair theorem for arbitrary vertex types, with only finite
-- lists of hubs, candidate vertices, neighbor constraints and tags. It
-- returns an injective new labeling with the SAME image (thus a true
-- permutation of the used labels), and changes at most one reservoir
-- vertex per hub. No finiteness assumption on V is needed by this lemma.
theorem repair_all {V T : Type} [DecidableEq V]
    (adj : V → V → Prop) (sym : ∀ x y, adj x y → adj y x)
    (loopless : ∀ x, ¬ adj x x)
    (s : V → Nat) (nb : V → List V) (D : Nat)
    (tags : List T) (tag : V → T) (color : T → Nat)
    (todo R : List V) (f : V → Nat)
    (ndH : todo.Nodup) (ndR : R.Nodup)
    (disj : ∀ h∈todo, h∉R)
    (sep : ∀ h∈todo, ∀ r∈R, ¬adj h r)
    (indep : ∀ r∈R, ∀ q∈R, ¬adj r q)
    (coverN : ∀ h∈todo, ∀ v, adj h v → v∈nb h)
    (boundN : ∀ h∈todo, (nb h).length≤D)
    (coverT : ∀ r∈R, tag r∈tags)
    (sumInj : ∀ r∈R, ∀ q∈R, tag r=tag q → s r=s q → r=q)
    (fixed : ∀ r∈R, ∀ v, adj r v → wt s f v=color (tag r))
    (inj : Function.Injective f) (pOff : properOff adj s f todo)
    (enough : todo.length+D+tags.length≤R.length) :
    ∃ g : V → Nat, Function.Injective g ∧
      (∀ k : Nat, (∃ v, g v=k) ↔ (∃ v, f v=k)) ∧
      properOff adj s g [] ∧
      ∃ changed : List V, changed.length≤todo.length ∧
        (∀ x∈changed, x∈R) ∧
        (∀ v, v∉todo → v∉changed → g v=f v) := by
  induction todo generalizing R f with
  | nil =>
    exact ⟨f,inj,fun _ => Iff.rfl,pOff,[],by simp,by simp,fun _ _ _ => rfl⟩
  | cons h hs ih =>
    have hh : h∈h::hs := by simp
    have hhR : h∉R := disj h hh
    have hhHs : h∉hs := (List.nodup_cons.mp ndH).1
    have few : (nb h).length+tags.length < R.length := by
      have hb := boundN h hh
      simp only [List.length_cons] at enough
      omega
    obtain ⟨r,hr,hgood,rgood⟩ := choose_reservoir adj s f h R (nb h) tags tag color
      inj ndR (coverN h hh) coverT sumInj few
    have hne : h≠r := by intro he; exact hhR (he ▸ hr)
    have hrh : ¬ adj h r := sep h hh r hr
    let f' := swapped f h r
    let R' := R.erase r
    have ndR' : R'.Nodup := ndR.erase r
    have subR : ∀ q∈R', q∈R := fun _ hq => List.mem_of_mem_erase hq
    have notr : r∉R' := ndR.not_mem_erase
    have inj' : Function.Injective f' := swapped_injective inj hne
    have hstay : ∀ v, v≠h → v≠r → f' v=f v := fun _ a b => swap_else f a b
    have wp : ∀ v, v≠h → v≠r → wt s f' v=wt s f v := by
      intro v a b; unfold wt; rw [hstay v a b]
    have hp : ∀ v, adj h v → wt s f' h≠wt s f' v := by
      intro v hv
      have vh : v≠h := by intro he; subst v; exact loopless h hv
      have vr : v≠r := by intro he; subst v; exact hrh hv
      rw [wp v vh vr]
      change swapped f h r h+s h ≠ wt s f v
      rw [swap_left]; exact hgood v hv
    have rp : ∀ v, adj r v → wt s f' r≠wt s f' v := by
      intro v hv
      have vh : v≠h := by intro he; subst v; exact hrh (sym r h hv)
      have vr : v≠r := by intro he; subst v; exact loopless r hv
      rw [wp v vh vr, fixed r hr v hv]
      change swapped f h r r+s r ≠ color (tag r)
      rw [swap_right f hne]; exact rgood
    have pOff' : properOff adj s f' hs := by
      intro x y he hx hy
      by_cases xh : x=h
      · subst x; exact hp y he
      by_cases yh : y=h
      · subst y; exact Ne.symm (hp x (sym x h he))
      by_cases xr : x=r
      · subst x; exact rp y he
      by_cases yr : y=r
      · subst y; exact Ne.symm (rp x (sym x r he))
      rw [wp x xh xr,wp y yh yr]
      exact pOff x y he (by simp [xh,hx]) (by simp [yh,hy])
    have fixed' : ∀ q∈R', ∀ v, adj q v → wt s f' v=color (tag q) := by
      intro q hq v he
      have vh : v≠h := by
        intro heq; subst v; exact sep h hh q (subR q hq) (sym q h he)
      have vr : v≠r := by
        intro heq; subst v; exact indep q (subR q hq) r hr he
      rw [wp v vh vr]; exact fixed q (subR q hq) v he
    have enough' : hs.length+D+tags.length≤R'.length := by
      change hs.length+D+tags.length≤(R.erase r).length
      rw [List.length_erase_of_mem hr]
      simp only [List.length_cons] at enough; omega
    have inclH : ∀ x∈hs, x∈h::hs := fun x hx => List.mem_cons.mpr (Or.inr hx)
    obtain ⟨g,ginj,gimg,gproper,changed,hcl,hsub,hunch⟩ := ih R' f'
      (List.nodup_cons.mp ndH).2 ndR'
      (fun x hx hq => disj x (inclH x hx) (subR x hq))
      (fun x hx q hq => sep x (inclH x hx) q (subR q hq))
      (fun q hq z hz => indep q (subR q hq) z (subR z hz))
      (fun x hx => coverN x (inclH x hx))
      (fun x hx => boundN x (inclH x hx))
      (fun q hq => coverT q (subR q hq))
      (fun q hq z hz => sumInj q (subR q hq) z (subR z hz))
      fixed' inj' pOff' enough'
    refine ⟨g,ginj,?_,gproper,r::changed,?_,?_,?_⟩
    · intro k; exact (gimg k).trans (swapped_image f hne k)
    · simp only [List.length_cons]; omega
    · intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · exact hr
      · exact subR x (hsub x hx)
    · intro v hv hc
      have hvh : v≠h := fun he => hv (List.mem_cons.mpr (Or.inl he))
      have hvr : v≠r := fun he => hc (List.mem_cons.mpr (Or.inl he))
      have hvhs : v∉hs := fun hm => hv (inclH v hm)
      have hvc : v∉changed := fun hm => hc (List.mem_cons.mpr (Or.inr hm))
      exact (hunch v hvhs hvc).trans (hstay v hvh hvr)

#print axioms exists_good
#print axioms swap_involution
#print axioms swapped_injective
#print axioms swapped_image
#print axioms choose_reservoir
#print axioms repair_all

end LauRepair91
