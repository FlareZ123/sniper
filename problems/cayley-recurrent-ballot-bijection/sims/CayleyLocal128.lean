import Std

/-! Core-only local formalization of the largest-leaf and split/merge
bijections.  Labels and block positions are zero-based.  Outside the
finite label interval, parent and ballot functions are the identity.
A root has its own label as parent; the rank condition excludes every
nontrivial directed cycle. -/
namespace Cayley128

structure Rooted (n : Nat) (p : Nat → Nat) : Prop where
  outside : ∀ x, n ≤ x → p x = x
  bounded : ∀ x, x < n → p x < n
  rank : ∃ h : Nat → Nat, ∀ x, x < n → p x ≠ x → h (p x) < h x

def Prefix (n i : Nat) (p : Nat → Nat) : Prop :=
  i ≤ n ∧ ∀ z, z < i ↔ ∃ x, x < n ∧ p x = z

structure Forest (n i : Nat) (p : Nat → Nat) : Prop where
  rooted : Rooted n p
  image : Prefix n i p

theorem image_lt {n i p} (h : Prefix n i p) {x : Nat} (hx : x < n) : p x < i :=
  (h.2 _).2 ⟨x, hx, rfl⟩

-- Existence of a maximal-rank nonroot needs no finiteness axiom.
theorem max_nonroot (p h : Nat → Nat) (n : Nat)
    (hex : ∃ x, x < n ∧ p x ≠ x) :
    ∃ x, x < n ∧ p x ≠ x ∧ ∀ y, y < n → p y ≠ y → h y ≤ h x := by
  induction n with
  | zero => obtain ⟨x, hx, _⟩ := hex; omega
  | succ n ih =>
    by_cases hsmall : ∃ x, x < n ∧ p x ≠ x
    · obtain ⟨a, ha, hpa, hmax⟩ := ih hsmall
      by_cases hnew : p n ≠ n ∧ h a < h n
      · refine ⟨n, by omega, hnew.1, ?_⟩
        intro y hy hpy
        by_cases he : y = n
        · simp [he]
        · have hh := hmax y (by omega) hpy; omega
      · refine ⟨a, by omega, hpa, ?_⟩
        intro y hy hpy
        by_cases he : y = n
        · subst y; omega
        · exact hmax y (by omega) hpy
    · obtain ⟨a, ha, hpa⟩ := hex
      have he : a = n := by
        apply Classical.byContradiction
        intro hn
        exact hsmall ⟨a, by omega, hpa⟩
      subst a
      refine ⟨n, by omega, hpa, ?_⟩
      intro y hy hpy
      have he : y = n := by
        apply Classical.byContradiction
        intro hn
        exact hsmall ⟨y, by omega, hpy⟩
      simp [he]

-- A forest with no nonroot leaf has no nonroot at all.
theorem all_roots_of_full_prefix {n p} (h : Forest n n p) :
    ∀ x, x < n → p x = x := by
  obtain ⟨rank, hrank⟩ := h.rooted.rank
  intro x hx
  apply Classical.byContradiction
  intro hpx
  obtain ⟨a, ha, hpa, hmax⟩ := max_nonroot p rank n ⟨x,hx,hpx⟩
  obtain ⟨y,hy,hpy⟩ := (h.image.2 a).1 ha
  have hyne : p y ≠ y := by
    intro eq
    have : a = y := hpy.symm.trans eq
    subst y
    exact hpa hpy
  have hlt := hrank y hy hyne
  have hle := hmax y hy hyne
  rw [hpy] at hlt
  omega

theorem largest_is_leaf {n i p} (h : Forest (n+1) i p)
    (hex : ∃ x, x < n+1 ∧ p x ≠ x) :
    i ≤ n ∧ p n < i ∧ ∀ x, x < n+1 → p x ≠ n := by
  have hle := h.image.1
  have hne : i ≠ n+1 := by
    intro he
    subst i
    obtain ⟨x,hx,hpx⟩ := hex
    exact hpx (all_roots_of_full_prefix h x hx)
  have hi : i ≤ n := by omega
  refine ⟨hi, image_lt h.image (by omega), ?_⟩
  intro x hx hpx
  have hh := image_lt h.image hx
  omega

def cut (n : Nat) (p : Nat → Nat) : Nat → Nat := fun x => if x < n then p x else x

def attach (n v : Nat) (p : Nat → Nat) : Nat → Nat := fun x => if x = n then v else p x

theorem cut_attach {n v p} (h : Rooted n p) : cut n (attach n v p) = p := by
  funext x
  by_cases hx : x < n
  · simp [cut, attach, hx, show x ≠ n by omega]
  · simp [cut, hx, h.outside x (by omega)]

theorem attach_cut {n v p} (h : Rooted (n+1) p) (hv : p n = v) :
    attach n v (cut n p) = p := by
  funext x
  by_cases hx : x = n
  · simp [attach, hx, hv]
  · by_cases hlt : x < n
    · simp [attach, cut, hx, hlt]
    · simp [attach, cut, hx, hlt, h.outside x (by omega)]

theorem cut_rooted {n p} (h : Rooted (n+1) p)
    (hb : ∀ x, x < n → p x < n) : Rooted n (cut n p) := by
  constructor
  · intro x hx; simp [cut, show ¬x < n by omega]
  · intro x hx; simp [cut, hx, hb x hx]
  · obtain ⟨rank, hrank⟩ := h.rank
    refine ⟨rank, ?_⟩
    intro x hx hneq
    have hh : cut n p x = p x := by simp [cut,hx]
    rw [hh] at hneq ⊢
    exact hrank x (by omega) hneq

theorem attach_rooted {n v p} (h : Rooted n p) (hv : v < n) :
    Rooted (n+1) (attach n v p) := by
  constructor
  · intro x hx
    simp [attach, show x ≠ n by omega, h.outside x (by omega)]
  · intro x hx
    by_cases he : x = n
    · simp [attach,he]; omega
    · have hp := h.bounded x (by omega)
      simp [attach,he]; omega
  · obtain ⟨rank,hrank⟩ := h.rank
    refine ⟨fun x => if x=n then rank v+1 else rank x, ?_⟩
    intro x hx hneq
    by_cases he : x = n
    · subst x
      simp [attach, show v ≠ n by omega]
    · have hp := h.bounded x (by omega)
      have hn : p x ≠ n := by omega
      have hpx : p x ≠ x := by simpa [attach,he] using hneq
      simpa [attach,he,hn] using hrank x (by omega) hpx

-- Keep an internal vertex, adding the new leaf at that vertex.
theorem attach_keep {n i v p} (h : Forest n i p) (hv : v < i) :
    Forest (n+1) i (attach n v p) := by
  have hsize := h.image.1
  refine ⟨attach_rooted h.rooted (by omega), ?_⟩
  refine ⟨by omega, ?_⟩
  intro z
  constructor
  · intro hz
    obtain ⟨x,hx,hpx⟩ := (h.image.2 z).1 hz
    exact ⟨x,by omega, by simpa [attach,show x ≠ n by omega] using hpx⟩
  · rintro ⟨x,hx,hpx⟩
    by_cases he : x = n
    · subst x; simp [attach] at hpx; omega
    · have hh := image_lt h.image (show x < n by omega)
      simp [attach,he] at hpx; omega

theorem cut_keep {n i v p} (h : Forest (n+1) i p) (hi : i ≤ n)
    (hv : p n = v) (hw : ∃ x, x < n ∧ p x = v) : Forest n i (cut n p) := by
  have hb : ∀ x, x < n → p x < n := by
    intro x hx
    have hh := image_lt h.image (show x < n+1 by omega)
    omega
  refine ⟨cut_rooted h.rooted hb, ⟨hi,?_⟩⟩
  intro z
  constructor
  · intro hz
    obtain ⟨x,hx,hpx⟩ := (h.image.2 z).1 hz
    by_cases he : x = n
    · subst x
      obtain ⟨y,hy,hpy⟩ := hw
      exact ⟨y,hy,by simp [cut,hy,hpy,hv.symm.trans hpx]⟩
    · have hlt : x < n := by omega
      exact ⟨x,hlt,by simpa [cut,hlt] using hpx⟩
  · rintro ⟨x,hx,hpx⟩
    have hh := image_lt h.image (show x < n+1 by omega)
    simp [cut,hx] at hpx; omega

-- Promote the smallest old leaf k to v, shifting old internal labels
-- in [v,k) up by one; its inverse demotes v back to k.
def up (v k x : Nat) : Nat :=
  if x = k then v else if v ≤ x ∧ x < k then x+1 else x

def down (v k x : Nat) : Nat :=
  if x = v then k else if v < x ∧ x ≤ k then x-1 else x

theorem down_up {v k : Nat} (hv : v ≤ k) (x : Nat) : down v k (up v k x) = x := by
  unfold up down
  split <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem up_down {v k : Nat} (hv : v ≤ k) (x : Nat) : up v k (down v k x) = x := by
  unfold up down
  split <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem up_bounded {n v k x : Nat} (hv : v ≤ k) (hk : k < n) (hx : x < n) : up v k x < n := by
  unfold up; split <;> (try split) <;> omega

theorem down_bounded {n v k x : Nat} (_hv : v ≤ k) (hk : k < n) (hx : x < n) : down v k x < n := by
  unfold down; split <;> (try split) <;> omega

theorem up_outside {n v k x : Nat} (_hv : v ≤ k) (hk : k < n) (hx : n ≤ x) : up v k x = x := by
  unfold up; split <;> (try split) <;> omega

theorem down_outside {n v k x : Nat} (_hv : v ≤ k) (hk : k < n) (hx : n ≤ x) : down v k x = x := by
  unfold down; split <;> (try split) <;> omega

theorem up_internal {v k x : Nat} (hv : v ≤ k) : x < k ↔ up v k x < k+1 ∧ up v k x ≠ v := by
  unfold up; split <;> (try split) <;> omega

theorem up_internal_mono {v k x y : Nat} (hx : x < y) (hy : y < k) : up v k x < up v k y := by
  unfold up; split <;> (try split) <;> (try split) <;> (try split) <;> omega

def relabel (u d p : Nat → Nat) : Nat → Nat := fun x => u (p (d x))

theorem relabel_rooted {n p u d} (h : Rooted n p)
    (ud : ∀ x, u (d x) = x) (du : ∀ x, d (u x) = x)
    (bu : ∀ x, x < n → u x < n) (bd : ∀ x, x < n → d x < n)
    (ou : ∀ x, n ≤ x → u x = x) (od : ∀ x, n ≤ x → d x = x) :
    Rooted n (relabel u d p) := by
  constructor
  · intro x hx
    simp [relabel,od x hx,h.outside x hx,ou x hx]
  · intro x hx
    exact bu _ (h.bounded _ (bd _ hx))
  · obtain ⟨rank,hrank⟩ := h.rank
    refine ⟨fun x => rank (d x), ?_⟩
    intro x hx hneq
    have hp : p (d x) ≠ d x := by
      intro he
      exact hneq (by simp [relabel,he,ud])
    simpa [relabel,du] using hrank _ (bd _ hx) hp

theorem relabel_image {n p u d} (ud : ∀ x, u (d x) = x) (du : ∀ x, d (u x) = x)
    (bu : ∀ x, x < n → u x < n) (bd : ∀ x, x < n → d x < n) (z : Nat) :
    (∃ x, x < n ∧ relabel u d p x = z) ↔ (∃ y, y < n ∧ p y = d z) := by
  constructor
  · rintro ⟨x,hx,he⟩
    refine ⟨d x,bd _ hx,?_⟩
    have hh := congrArg d he
    simpa [relabel,du] using hh
  · rintro ⟨y,hy,he⟩
    exact ⟨u y,bu _ hy,by simp [relabel,du,he,ud]⟩

theorem relabel_inverse {p u d : Nat → Nat} (_ud : ∀ x, u (d x)=x) (du : ∀ x, d (u x)=x) :
    relabel d u (relabel u d p) = p := by
  funext x; simp [relabel,du]

theorem relabel_root_iff {p u d : Nat → Nat} (_ud : ∀ x, u (d x)=x) (du : ∀ x, d (u x)=x) (x : Nat) :
    relabel u d p (u x) = u x ↔ p x = x := by
  constructor
  · intro he
    have hh := congrArg d he
    simpa [relabel,du] using hh
  · intro he; simp [relabel,du,he]

def promote (n v k : Nat) (p : Nat → Nat) := attach n v (relabel (up v k) (down v k) p)

def demote (n v k : Nat) (p : Nat → Nat) := relabel (down v k) (up v k) (cut n p)

-- The actual promoted parent function has the initial segment [0,k+1)
-- as its image, with no cycle.  Its new parent v is not a root and was
-- not in the old image after relabeling.
theorem promote_forest {n v k p} (h : Forest n k p) (hv : v ≤ k) (hk : k < n) :
    Forest (n+1) (k+1) (promote n v k p) := by
  let u := up v k
  let d := down v k
  let q := relabel u d p
  have ud : ∀ x, u (d x)=x := up_down hv
  have du : ∀ x, d (u x)=x := down_up hv
  have bu : ∀ x, x<n → u x<n := fun _ hx => up_bounded hv hk hx
  have bd : ∀ x, x<n → d x<n := fun _ hx => down_bounded hv hk hx
  have qr : Rooted n q := relabel_rooted h.rooted ud du bu bd
      (fun _ hx => up_outside hv hk hx) (fun _ hx => down_outside hv hk hx)
  have qi : ∀ z, (∃ x, x<n ∧ q x=z) ↔ z<k+1 ∧ z≠v := by
    intro z
    rw [relabel_image ud du bu bd z, ← h.image.2]
    have hh := up_internal (x:=d z) hv
    simpa [u,d,up_down hv] using hh
  refine ⟨attach_rooted qr (by omega),⟨by omega,?_⟩⟩
  intro z
  change z<k+1 ↔ ∃ x, x<n+1 ∧ attach n v q x=z
  constructor
  · intro hz
    by_cases he : z=v
    · exact ⟨n,by omega,by simp [attach,he]⟩
    · obtain ⟨x,hx,hqx⟩ := (qi z).2 ⟨hz,he⟩
      exact ⟨x,by omega,by simpa [attach,show x≠n by omega] using hqx⟩
  · rintro ⟨x,hx,hqx⟩
    by_cases he : x=n
    · subst x; simp [attach] at hqx; omega
    · have hh := (qi z).1 ⟨x,by omega,by simpa [attach,he] using hqx⟩
      exact hh.1

theorem promote_new_parent {n v k p} : promote n v k p n = v := by simp [promote,attach]

theorem promote_unique_child {n v k p} (h : Forest n k p) (hv : v≤k) (hk : k<n) :
    ∀ x, x<n → promote n v k p x ≠ v := by
  intro x hx
  have hb := down_bounded hv hk hx
  have hp := image_lt h.image hb
  have hh := (up_internal hv).1 hp
  simpa [promote,attach,relabel,show x≠n by omega] using hh.2

theorem demote_forest {n v k p} (h : Forest (n+1) (k+1) p) (hk : k<n)
    (hv : v≤k) (hpn : p n=v) (unique : ∀ x, x<n → p x≠v) :
    Forest n k (demote n v k p) := by
  let u := down v k
  let d := up v k
  let q := cut n p
  have ud : ∀ x, u (d x)=x := down_up hv
  have du : ∀ x, d (u x)=x := up_down hv
  have bu : ∀ x, x<n → u x<n := fun _ hx => down_bounded hv hk hx
  have bd : ∀ x, x<n → d x<n := fun _ hx => up_bounded hv hk hx
  have qr : Rooted n q := cut_rooted h.rooted (by
    intro x hx; have hh := image_lt h.image (show x<n+1 by omega); omega)
  have qi : ∀ z, (∃ x, x<n ∧ q x=z) ↔ z<k+1 ∧ z≠v := by
    intro z
    constructor
    · rintro ⟨x,hx,hqx⟩
      have hh := image_lt h.image (show x<n+1 by omega)
      have hn := unique x hx
      have he : p x=z := by simpa [q,cut,hx] using hqx
      omega
    · rintro ⟨hz,hne⟩
      obtain ⟨x,hx,hpx⟩ := (h.image.2 z).1 hz
      have he : x≠n := by intro he; subst x; omega
      have hlt : x<n := by omega
      exact ⟨x,hlt,by simpa [q,cut,hlt] using hpx⟩
  refine ⟨relabel_rooted qr ud du bu bd (fun _ hx=>down_outside hv hk hx)
    (fun _ hx=>up_outside hv hk hx), ⟨by omega,?_⟩⟩
  intro z
  change z<k ↔ ∃ x, x<n ∧ relabel u d q x=z
  rw [relabel_image ud du bu bd z,qi]
  exact up_internal hv

theorem demote_promote {n v k p} (h : Forest n k p) (hv : v≤k) (hk : k<n) :
    demote n v k (promote n v k p)=p := by
  have qr := relabel_rooted h.rooted (up_down hv) (down_up hv)
    (fun _ hx=>up_bounded hv hk hx) (fun _ hx=>down_bounded hv hk hx)
    (fun _ hx=>up_outside hv hk hx) (fun _ hx=>down_outside hv hk hx)
  unfold demote promote
  rw [cut_attach qr]
  exact relabel_inverse (up_down hv) (down_up hv)

theorem promote_demote {n v k p} (h : Forest (n+1) (k+1) p) (hv : v≤k)
    (hpn : p n=v) : promote n v k (demote n v k p)=p := by
  unfold promote demote
  rw [relabel_inverse (down_up hv) (up_down hv)]
  exact attach_cut h.rooted hpn

-- All roots are old internal labels; the promoted leaf cannot be a root.
-- Thus this lemma plus monotonicity on [0,k) proves the standardized root
-- transport is unchanged by promotion, without assuming R has trivial action.
theorem promote_root_iff {n v k p x} (_h : Forest n k p) (hv : v≤k) (hk : k<n) (hx : x<n) :
    promote n v k p (up v k x)=up v k x ↔ p x=x := by
  have hb := up_bounded hv hk hx
  simpa [promote,attach,show up v k x≠n by omega] using
    relabel_root_iff (p:=p) (up_down hv) (down_up hv) x


-- Ordered nonempty blocks are represented by their surjective index map.
structure Ballot (n i r : Nat) (b : Nat → Nat) : Prop where
  outside : ∀ x, n ≤ x → b x = x
  image : Prefix n i b
  distinguished : r ≤ n
  ordered : ∀ x y, x < y → y < r → b x < b y
  collision : r < n → ∃ j, j < r ∧ b r = b j

theorem prefix_collision_lt {n i r j b} (h : Prefix n i b) (hr : r < n) (hj : j < n)
    (hne : j ≠ r) (he : b r = b j) : i < n := by
  have hm : r ∈ List.range n := List.mem_range.mpr hr
  have hsub : List.range i ⊆ ((List.range n).erase r).map b := by
    intro z hz
    obtain ⟨x,hx,hbx⟩ := (h.2 z).1 (List.mem_range.mp hz)
    apply List.mem_map.mpr
    by_cases hxr : x=r
    · subst x
      exact ⟨j,(List.mem_erase_of_ne hne).2 (List.mem_range.mpr hj),he.symm.trans hbx⟩
    · exact ⟨x,(List.mem_erase_of_ne hxr).2 (List.mem_range.mpr hx),hbx⟩
  have hle := List.nodup_range.length_le_of_subset hsub
  simp [List.length_erase_of_mem hm] at hle
  omega

theorem ballot_nonbase_lt {n i r b} (h : Ballot n i r b) (hr : r<n) : i<n := by
  obtain ⟨j,hj,hbj⟩ := h.collision hr
  exact prefix_collision_lt h.image hr (by omega) (by omega) hbj

-- A strictly increasing finite index map grows by at least the distance.
theorem ordered_step (b : Nat → Nat) (r x d : Nat)
    (ho : ∀ x y, x<y → y<r → b x<b y) (hx : x+d<r) : b x+d≤b (x+d) := by
  induction d with
  | zero => simp
  | succ d ih =>
    have hp := ih (by omega)
    have hs := ho (x+d) (x+(d+1)) (by omega) hx
    omega

theorem ordered_lower {b : Nat→Nat} {r x} (ho : ∀ x y, x<y → y<r → b x<b y)
    (hx : x<r) : x≤b x := by
  have hh := ordered_step b r 0 x ho (by omega)
  simp at hh; omega

theorem ballot_base {r i b} (h : Ballot r i r b) : i=r ∧ b=id := by
  have hisize := h.image.1
  have hieq : i=r := by
    by_cases hr : r=0
    · omega
    · have hlt : r-1<r := by omega
      have hl := ordered_lower h.ordered hlt
      have hi := image_lt h.image hlt
      omega
  refine ⟨hieq,?_⟩
  funext x
  by_cases hx : x<r
  · have hl := ordered_lower h.ordered hx
    have hstep := ordered_step b r x (r-1-x) h.ordered (by omega)
    have he : x+(r-1-x)=r-1 := by omega
    rw [he] at hstep
    have hi := image_lt h.image (show r-1<r by omega)
    simp only [id_eq]
    omega
  · exact h.outside x (by omega)

theorem base_ballot (r : Nat) : Ballot r r r id := by
  refine ⟨?_,⟨by omega,?_⟩,by omega,?_,?_⟩
  · intro x _; rfl
  · intro z; constructor
    · intro hz; exact ⟨z,hz,rfl⟩
    · rintro ⟨x,hx,hxz⟩; simp at hxz; omega
  · intro x y hxy _; exact hxy
  · intro hr; omega

theorem cut_attach_outside {n v b} (h : ∀ x, n≤x → b x=x) : cut n (attach n v b)=b := by
  funext x
  by_cases hx : x<n
  · simp [cut,attach,hx,show x≠n by omega]
  · simp [cut,hx,h x (by omega)]

theorem attach_cut_outside {n v b} (h : ∀ x, n+1≤x → b x=x) (hv : b n=v) :
    attach n v (cut n b)=b := by
  funext x
  by_cases hx : x=n
  · simp [attach,hx,hv]
  · by_cases hlt : x<n
    · simp [attach,cut,hx,hlt]
    · simp [attach,cut,hx,hlt,h x (by omega)]

theorem attach_keep_prefix {n i v b} (h : Prefix n i b) (hv : v<i) : Prefix (n+1) i (attach n v b) := by
  have hsize := h.1
  refine ⟨by omega,?_⟩
  intro z; constructor
  · intro hz
    obtain ⟨x,hx,hbx⟩ := (h.2 z).1 hz
    exact ⟨x,by omega,by simpa [attach,show x≠n by omega] using hbx⟩
  · rintro ⟨x,hx,hbx⟩
    by_cases he : x=n
    · subst x; simp [attach] at hbx; omega
    · have hh := image_lt h (show x<n by omega)
      simp [attach,he] at hbx; omega

theorem cut_keep_prefix {n i v b} (h : Prefix (n+1) i b) (hi : i≤n)
    (hv : b n=v) (hw : ∃ x, x<n ∧ b x=v) : Prefix n i (cut n b) := by
  refine ⟨hi,?_⟩
  intro z; constructor
  · intro hz
    obtain ⟨x,hx,hbx⟩ := (h.2 z).1 hz
    by_cases he : x=n
    · subst x
      obtain ⟨y,hy,hby⟩ := hw
      exact ⟨y,hy,by simp [cut,hy,hby,hv.symm.trans hbx]⟩
    · have hlt : x<n := by omega
      exact ⟨x,hlt,by simpa [cut,hlt] using hbx⟩
  · rintro ⟨x,hx,hbx⟩
    have hh := image_lt h (show x<n+1 by omega)
    simp [cut,hx] at hbx; omega

theorem keep_ballot {n i r v b} (h : Ballot n i r b) (hv : v<i) :
    Ballot (n+1) i r (attach n v b) := by
  have hr := h.distinguished
  refine ⟨?_,attach_keep_prefix h.image hv,by omega,?_,?_⟩
  · intro x hx; simp [attach,show x≠n by omega,h.outside x (by omega)]
  · intro x y hxy hyr
    simpa [attach,show x≠n by omega,show y≠n by omega] using h.ordered x y hxy hyr
  · intro hrn
    by_cases he : r=n
    · obtain ⟨j,hj,hbj⟩ := (h.image.2 v).1 hv
      refine ⟨j,by omega,?_⟩
      simp [attach,he,show j≠n by omega,hbj]
    · obtain ⟨j,hj,hbj⟩ := h.collision (by omega)
      exact ⟨j,hj,by simpa [attach,show r≠n by omega,show j≠n by omega] using hbj⟩

theorem unkeep_ballot {n i r v b} (h : Ballot (n+1) i r b) (hr : r≤n)
    (hv : b n=v) (hw : ∃ x,x<n ∧ b x=v) : Ballot n i r (cut n b) := by
  have hi : i≤n := by have hh := ballot_nonbase_lt h (by omega); omega
  refine ⟨?_,cut_keep_prefix h.image hi hv hw,hr,?_,?_⟩
  · intro x hx; simp [cut,show ¬x<n by omega]
  · intro x y hxy hyr
    simpa [cut,show x<n by omega,show y<n by omega] using h.ordered x y hxy hyr
  · intro hrn
    obtain ⟨j,hj,hbj⟩ := h.collision (by omega)
    exact ⟨j,hj,by simpa [cut,hrn,show j<n by omega] using hbj⟩

-- Inserting a singleton creates a new position, so it only shifts block
-- indices, in contrast to the forest operation which rotates labels.
def shift (v x : Nat) := if v≤x then x+1 else x

def unshift (v x : Nat) := if v<x then x-1 else x

theorem unshift_shift (v x : Nat) : unshift v (shift v x)=x := by
  unfold shift unshift; split <;> (try split) <;> omega

theorem shift_unshift {v x : Nat} (h : x≠v) : shift v (unshift v x)=x := by
  unfold shift unshift; split <;> (try split) <;> omega

theorem shift_mono {v x y : Nat} (h : x<y) : shift v x<shift v y := by
  unfold shift; split <;> (try split) <;> omega

theorem unshift_mono {v x y : Nat} (h : x<y) (hnex : x≠v) (hney : y≠v) : unshift v x<unshift v y := by
  unfold unshift; split <;> (try split) <;> omega

theorem shift_range {v k x : Nat} (hv : v≤k) : x<k ↔ shift v x<k+1 ∧ shift v x≠v := by
  unfold shift; split <;> omega

theorem shift_ne (v x : Nat) : shift v x≠v := by
  unfold shift; split <;> omega

def insertSingleton (n v : Nat) (b : Nat→Nat) : Nat→Nat :=
  fun x => if x=n then v else if x<n then shift v (b x) else x

def removeSingleton (n v : Nat) (b : Nat→Nat) : Nat→Nat :=
  fun x => if x<n then unshift v (b x) else x

theorem insert_singleton_ballot {n k r v b} (h : Ballot n k r b) (hv : v≤k) (hr : r<n) :
    Ballot (n+1) (k+1) r (insertSingleton n v b) := by
  have hk := h.image.1
  refine ⟨?_,⟨by omega,?_⟩,by omega,?_,?_⟩
  · intro x hx; simp [insertSingleton,show x≠n by omega,show ¬x<n by omega]
  · intro z; constructor
    · intro hz
      by_cases he : z=v
      · exact ⟨n,by omega,by simp [insertSingleton,he]⟩
      · have hu : unshift v z<k := by
          apply (shift_range hv).2
          simpa [shift_unshift he] using And.intro hz he
        obtain ⟨x,hx,hbx⟩ := (h.image.2 _).1 hu
        exact ⟨x,by omega,by simp [insertSingleton,show x≠n by omega,hx,hbx,shift_unshift he]⟩
    · rintro ⟨x,hx,hbx⟩
      by_cases he : x=n
      · subst x; simp [insertSingleton] at hbx; omega
      · have hlt : x<n := by omega
        have hs := ((shift_range hv).1 (image_lt h.image hlt)).1
        simp [insertSingleton,he,hlt] at hbx; omega
  · intro x y hxy hyr
    have hs := shift_mono (v:=v) (h.ordered x y hxy hyr)
    simpa [insertSingleton,show x≠n by omega,show y≠n by omega,show x<n by omega,show y<n by omega] using hs
  · intro _
    obtain ⟨j,hj,hbj⟩ := h.collision hr
    exact ⟨j,hj,by simp [insertSingleton,show r≠n by omega,show j≠n by omega,hr,show j<n by omega,hbj]⟩

theorem insert_singleton_value {n v b} : insertSingleton n v b n=v := by simp [insertSingleton]

theorem insert_singleton_unique {n v b} : ∀ x,x<n → insertSingleton n v b x≠v := by
  intro x hx
  simpa [insertSingleton,show x≠n by omega,hx] using shift_ne v (b x)

theorem singleton_not_first_suffix {n i r v b} (h : Ballot (n+1) i r b) (hr : r≤n)
    (hv : b n=v) (hu : ∀ x,x<n → b x≠v) : r<n := by
  by_cases he : r=n
  · obtain ⟨j,hj,hbj⟩ := h.collision (by omega)
    rw [he,hv] at hbj
    exact False.elim (hu j (by omega) hbj.symm)
  · omega

theorem remove_singleton_ballot {n k r v b} (h : Ballot (n+1) (k+1) r b) (hv : v≤k)
    (hr : r≤n) (hb : b n=v) (hu : ∀ x,x<n → b x≠v) :
    Ballot n k r (removeSingleton n v b) := by
  have hrn := singleton_not_first_suffix h hr hb hu
  have hk : k+1≤n := by have hh := ballot_nonbase_lt h (by omega); omega
  refine ⟨?_,⟨by omega,?_⟩,hr,?_,?_⟩
  · intro x hx; simp [removeSingleton,show ¬x<n by omega]
  · intro z; constructor
    · intro hz
      have hs := (shift_range hv).1 hz
      obtain ⟨x,hx,hbx⟩ := (h.image.2 _).1 hs.1
      have hxn : x≠n := by intro he; subst x; exact hs.2 (hbx.symm.trans hb)
      have hlt : x<n := by omega
      exact ⟨x,hlt,by simp [removeSingleton,hlt,hbx,unshift_shift]⟩
    · rintro ⟨x,hx,hbx⟩
      have hs : b x<k+1 ∧ b x≠v := ⟨image_lt h.image (by omega),hu x hx⟩
      have ht : unshift v (b x)<k := (shift_range hv).2 (by simpa [shift_unshift hs.2] using hs)
      simp [removeSingleton,hx] at hbx; omega
  · intro x y hxy hyr
    have hlt := h.ordered x y hxy hyr
    have hnx := hu x (show x<n by omega)
    have hny := hu y (show y<n by omega)
    simpa [removeSingleton,show x<n by omega,show y<n by omega] using unshift_mono hlt hnx hny
  · intro hrn'
    obtain ⟨j,hj,hbj⟩ := h.collision (by omega)
    exact ⟨j,hj,by simp [removeSingleton,hrn',show j<n by omega,hbj]⟩

theorem remove_insert_singleton {n v b} (ho : ∀ x,n≤x → b x=x) :
    removeSingleton n v (insertSingleton n v b)=b := by
  funext x
  by_cases hx : x<n
  · simp [removeSingleton,insertSingleton,hx,show x≠n by omega,unshift_shift]
  · simp [removeSingleton,hx,ho x (by omega)]

theorem insert_remove_singleton {n v b} (ho : ∀ x,n+1≤x → b x=x) (hb : b n=v)
    (hu : ∀ x,x<n → b x≠v) : insertSingleton n v (removeSingleton n v b)=b := by
  funext x
  by_cases he : x=n
  · simp [insertSingleton,he,hb]
  · by_cases hx : x<n
    · simp [insertSingleton,removeSingleton,he,hx,shift_unshift (hu x hx)]
    · simp [insertSingleton,he,hx,ho x (by omega)]


-- Root labels are indexed in increasing order.  This describes the
-- standardization of any recurrent species on the root set.
structure RootIndex (n r : Nat) (p a : Nat→Nat) : Prop where
  bounded : ∀ j,j<r → a j<n
  ordered : ∀ x y,x<y → y<r → a x<a y
  exactRoots : ∀ x,x<n → (p x=x ↔ ∃ j,j<r ∧ a j=x)

def Roots (n r : Nat) (p : Nat→Nat) : Prop := ∃ a, RootIndex n r p a

theorem roots_le_size {n r p} (h : Roots n r p) : r≤n := by
  obtain ⟨a,ha⟩ := h
  by_cases hr : r=0
  · omega
  · have hl := ordered_lower ha.ordered (show r-1<r by omega)
    have hb := ha.bounded (r-1) (by omega)
    omega

theorem roots_le_internal {n i r p} (h : Forest n i p) (hr : Roots n r p) : r≤i := by
  obtain ⟨a,ha⟩ := hr
  by_cases he : r=0
  · omega
  · have ht : r-1<r := by omega
    have hl := ordered_lower ha.ordered ht
    have hb := ha.bounded (r-1) ht
    have hf := (ha.exactRoots _ hb).2 ⟨r-1,ht,rfl⟩
    have hi := image_lt h.image hb
    omega

theorem has_nonroot {n r p} (h : Roots n r p) (hr : r<n) : ∃ x,x<n ∧ p x≠x := by
  obtain ⟨a,ha⟩ := h
  apply Classical.byContradiction
  intro hn
  have hsub : List.range n ⊆ (List.range r).map a := by
    intro x hx
    have hlt := List.mem_range.mp hx
    have hp : p x=x := Classical.byContradiction (fun hneq=>hn ⟨x,hlt,hneq⟩)
    obtain ⟨j,hj,haj⟩ := (ha.exactRoots x hlt).1 hp
    exact List.mem_map.mpr ⟨j,List.mem_range.mpr hj,haj⟩
  have hle := List.nodup_range.length_le_of_subset hsub
  simp at hle; omega

theorem rootIndex_full {n p a} (h : RootIndex n n p a) : ∀ x,x<n → a x=x := by
  intro x hx
  have hlo := ordered_lower h.ordered hx
  have hstep := ordered_step a n x (n-1-x) h.ordered (by omega)
  have he : x+(n-1-x)=n-1 := by omega
  rw [he] at hstep
  have hi := h.bounded (n-1) (by omega)
  omega

theorem forest_base {n i p} (h : Forest n i p) (hr : Roots n n p) : i=n ∧ p=id := by
  have hni := roots_le_internal h hr
  have hin := h.image.1
  refine ⟨by omega,?_⟩
  obtain ⟨a,ha⟩ := hr
  funext x
  by_cases hx : x<n
  · exact (ha.exactRoots x hx).2 ⟨x,hx,rootIndex_full ha x hx⟩
  · exact h.rooted.outside x (by omega)

theorem base_forest (r : Nat) : Forest r r id := by
  refine ⟨⟨?_,?_,?_⟩, (base_ballot r).image⟩
  · intro x _; rfl
  · intro x hx; exact hx
  · exact ⟨id,by intro x _ he; exact False.elim (he rfl)⟩

theorem base_roots (r : Nat) : Roots r r id := by
  refine ⟨id,?_⟩
  constructor
  · intro j hj; exact hj
  · intro x y hxy _; exact hxy
  · intro x hx; constructor
    · intro _; exact ⟨x,hx,rfl⟩
    · intro _; rfl

theorem attach_roots {n r v p} (h : Roots n r p) (hv : v<n) : Roots (n+1) r (attach n v p) := by
  obtain ⟨a,ha⟩ := h
  refine ⟨a,⟨?_,ha.ordered,?_⟩⟩
  · intro j hj; have hb := ha.bounded j hj; omega
  · intro x hx
    by_cases he : x=n
    · subst x
      constructor
      · intro hh; simp [attach] at hh; omega
      · rintro ⟨j,hj,haj⟩; have hb := ha.bounded j hj; omega
    · have hlt : x<n := by omega
      simpa [attach,he] using ha.exactRoots x hlt

theorem cut_roots {n r p} (h : Roots (n+1) r p) (hn : p n≠n) : Roots n r (cut n p) := by
  obtain ⟨a,ha⟩ := h
  refine ⟨a,⟨?_,ha.ordered,?_⟩⟩
  · intro j hj
    have hb := ha.bounded j hj
    have hf := (ha.exactRoots _ hb).2 ⟨j,hj,rfl⟩
    by_cases he : a j=n
    · rw [he] at hf; exact False.elim (hn hf)
    · omega
  · intro x hx; simpa [cut,hx] using ha.exactRoots x (show x<n+1 by omega)

theorem relabel_roots {n r p u d} (h : Roots n r p)
    (ud : ∀ x,u (d x)=x) (du : ∀ x,d (u x)=x)
    (bu : ∀ x,x<n → u x<n) (bd : ∀ x,x<n → d x<n)
    (ho : ∀ x y,x<n → y<n → p x=x → p y=y → x<y → u x<u y) :
    Roots n r (relabel u d p) := by
  obtain ⟨a,ha⟩ := h
  refine ⟨fun j=>u (a j),?_⟩
  constructor
  · intro j hj; exact bu _ (ha.bounded _ hj)
  · intro x y hxy hyr
    have hxr : x<r := by omega
    have hax := ha.bounded x hxr
    have hay := ha.bounded y hyr
    exact ho _ _ hax hay ((ha.exactRoots _ hax).2 ⟨x,hxr,rfl⟩)
      ((ha.exactRoots _ hay).2 ⟨y,hyr,rfl⟩) (ha.ordered x y hxy hyr)
  · intro x hx
    have hdx := bd x hx
    have he := relabel_root_iff (p:=p) ud du (d x)
    rw [ud] at he
    rw [he,ha.exactRoots _ hdx]
    constructor
    · rintro ⟨j,hj,haj⟩; exact ⟨j,hj,by rw [haj,ud]⟩
    · rintro ⟨j,hj,haj⟩
      exact ⟨j,hj,by simpa [du] using congrArg d haj⟩

theorem promote_roots {n k r v p} (h : Forest n k p) (hr : Roots n r p)
    (hv : v≤k) (hk : k<n) : Roots (n+1) r (promote n v k p) := by
  unfold promote
  apply attach_roots _ (by omega)
  apply relabel_roots hr (up_down hv) (down_up hv)
    (fun _ hx=>up_bounded hv hk hx) (fun _ hx=>down_bounded hv hk hx)
  intro x y _hx hy _hpx hpy hxy
  have hlt := image_lt h.image hy
  rw [hpy] at hlt
  exact up_internal_mono hxy hlt

theorem down_internal_mono {v k x y : Nat} (hxy : x<y) (hy : y≤k)
    (hnx : x≠v) (hny : y≠v) : down v k x<down v k y := by
  unfold down; split <;> (try split) <;> (try split) <;> (try split) <;> omega

theorem demote_roots {n k r v p} (h : Forest (n+1) (k+1) p) (hr : Roots (n+1) r p)
    (hv : v≤k) (hk : k<n) (hp : p n=v) (hu : ∀ x,x<n → p x≠v) :
    Roots n r (demote n v k p) := by
  unfold demote
  apply relabel_roots (cut_roots hr (by omega)) (down_up hv) (up_down hv)
    (fun _ hx=>down_bounded hv hk hx) (fun _ hx=>up_bounded hv hk hx)
  intro x y hx hy hpx hpy hxy
  have hxroot : p x=x := by simpa [cut,hx] using hpx
  have hyroot : p y=y := by simpa [cut,hy] using hpy
  have hlt := image_lt h.image (show y<n+1 by omega)
  rw [hyroot] at hlt
  apply down_internal_mono hxy (by omega)
  · intro he; exact hu x hx (hxroot.trans he)
  · intro he; exact hu y hy (hyroot.trans he)

-- A common class of histories, indexed by the number of labels, internal
-- nodes/blocks, and distinguished roots.  A singleton is forbidden at
-- the first suffix label, and promotion requires an old nonroot leaf.
inductive Growth (r : Nat) : Nat → Nat → Type where
  | base : Growth r r r
  | keep {n i : Nat} (g : Growth r n i) (v : Fin i) : Growth r (n+1) i
  | single {n i : Nat} (g : Growth r n i) (hr : r<n) (hi : i<n) (v : Fin (i+1)) :
      Growth r (n+1) (i+1)

def Growth.forest {r n i} : Growth r n i → Nat→Nat
  | .base => id
  | @Growth.keep _ n _ g v => attach n v.val g.forest
  | @Growth.single _ n i g _ _ v => promote n v.val i g.forest

def Growth.ballot {r n i} : Growth r n i → Nat→Nat
  | .base => id
  | @Growth.keep _ n _ g v => attach n v.val g.ballot
  | @Growth.single _ n _ g _ _ v => insertSingleton n v.val g.ballot

theorem Growth.forest_valid {r n i} (g : Growth r n i) : Forest n i g.forest ∧ Roots n r g.forest := by
  induction g with
  | base => exact ⟨base_forest r,base_roots r⟩
  | @keep n i g v ih =>
    have hi := ih.1.image.1
    exact ⟨attach_keep ih.1 v.isLt,attach_roots ih.2 (by have := v.isLt; omega)⟩
  | @single n i g hr hi v ih =>
    have hv : v.val≤i := by have := v.isLt; omega
    exact ⟨promote_forest ih.1 hv hi,promote_roots ih.1 ih.2 hv hi⟩

theorem Growth.ballot_valid {r n i} (g : Growth r n i) : Ballot n i r g.ballot := by
  induction g with
  | base => exact base_ballot r
  | keep g v ih => exact keep_ballot ih v.isLt
  | single g hr hi v ih => exact insert_singleton_ballot ih (by have := v.isLt; omega) hr

-- Every actual finite parent map with exactly r roots is obtained from
-- a legal history; the recursive choice is its largest-label parent and
-- whether that label occurs among the remaining parent values.
theorem forest_history (r n i : Nat) (p : Nat→Nat) (h : Forest n i p) (hroot : Roots n r p) :
    ∃ g : Growth r n i, g.forest=p := by
  induction n generalizing i p with
  | zero =>
    have hr := roots_le_size hroot
    have hi := h.image.1
    have he : r=0 := by omega
    subst r
    have ⟨he,hp⟩ := forest_base h hroot
    subst i
    exact ⟨.base,hp.symm⟩
  | succ n ih =>
    have hr := roots_le_size hroot
    by_cases he : n+1=r
    · subst r
      have ⟨he,hp⟩ := forest_base h hroot
      subst i
      exact ⟨.base,hp.symm⟩
    · have hlt : r<n+1 := by omega
      obtain ⟨hi,hv,hleaf⟩ := largest_is_leaf h (has_nonroot hroot hlt)
      have hn : p n≠n := by omega
      let v := p n
      by_cases hw : ∃ x,x<n ∧ p x=v
      · have hc := cut_keep h hi (v:=v) rfl hw
        have hcr := cut_roots hroot hn
        obtain ⟨g,hg⟩ := ih i (cut n p) hc hcr
        refine ⟨.keep g ⟨v,hv⟩,?_⟩
        change attach n v g.forest=p
        rw [hg]
        exact attach_cut h.rooted rfl
      · cases i with
        | zero => omega
        | succ k =>
          have hvk : v≤k := by omega
          have hk : k<n := by omega
          have hu : ∀ x,x<n → p x≠v := by
            intro x hx hpx; exact hw ⟨x,hx,hpx⟩
          have hd := demote_forest h hk hvk (v:=v) rfl hu
          have hdr := demote_roots h hroot hvk hk (v:=v) rfl hu
          have hri := roots_le_internal hd hdr
          obtain ⟨g,hg⟩ := ih k (demote n v k p) hd hdr
          refine ⟨.single g (by omega) hk ⟨v,by omega⟩,?_⟩
          change promote n v k g.forest=p
          rw [hg]
          exact promote_demote h hvk rfl

-- Every normalized ballot likewise has a legal history, with exactly
-- the same choice parameters.  The singleton collision excludes the
-- only problematic boundary case at n=r+1.
theorem ballot_history (r n i : Nat) (b : Nat→Nat) (h : Ballot n i r b) :
    ∃ g : Growth r n i, g.ballot=b := by
  induction n generalizing i b with
  | zero =>
    have hr := h.distinguished
    have he : r=0 := by omega
    subst r
    have ⟨he,hp⟩ := ballot_base h
    subst i
    exact ⟨.base,hp.symm⟩
  | succ n ih =>
    have hr := h.distinguished
    by_cases he : n+1=r
    · subst r
      have ⟨he,hp⟩ := ballot_base h
      subst i
      exact ⟨.base,hp.symm⟩
    · have hi : i≤n := by have hh := ballot_nonbase_lt h (by omega); omega
      let v := b n
      have hv : v<i := image_lt h.image (by omega)
      by_cases hw : ∃ x,x<n ∧ b x=v
      · have hc := unkeep_ballot h (by omega) (v:=v) rfl hw
        obtain ⟨g,hg⟩ := ih i (cut n b) hc
        refine ⟨.keep g ⟨v,hv⟩,?_⟩
        change attach n v g.ballot=b
        rw [hg]
        exact attach_cut_outside h.outside rfl
      · cases i with
        | zero => omega
        | succ k =>
          have hvk : v≤k := by omega
          have hk : k<n := by omega
          have hu : ∀ x,x<n → b x≠v := by intro x hx hbx; exact hw ⟨x,hx,hbx⟩
          have hrn := singleton_not_first_suffix h (by omega) (v:=v) rfl hu
          have hd := remove_singleton_ballot h hvk (by omega) rfl hu
          obtain ⟨g,hg⟩ := ih k (removeSingleton n v b) hd
          refine ⟨.single g hrn hk ⟨v,by omega⟩,?_⟩
          change insertSingleton n v g.ballot=b
          rw [hg]
          exact insert_remove_singleton h.outside rfl hu


-- Deterministic decoding of the two kinds of growth instruction.  These
-- are executable functions; no classical choice is used to define them.
def hasOther (n : Nat) (p : Nat→Nat) (v : Nat) : Bool :=
  (List.range n).any (fun x=>p x == v)

theorem hasOther_true {n p v} : hasOther n p v=true ↔ ∃ x,x<n ∧ p x=v := by
  simp [hasOther,List.any_eq_true]

theorem hasOther_false {n p v} : hasOther n p v=false ↔ ∀ x,x<n → p x≠v := by
  simp [hasOther,List.any_eq_false]

def Growth.code {r n i} : Growth r n i → List (Bool×Nat)
  | .base => []
  | .keep g v => (false,v.val)::g.code
  | .single g _ _ v => (true,v.val)::g.code

def readForest (r : Nat) : Nat → Nat → (Nat→Nat) → List (Bool×Nat)
  | 0, _, _ => []
  | n+1, i, p =>
    if n+1≤r then [] else
      let v := p n
      if hasOther n p v then (false,v)::readForest r n i (cut n p)
      else (true,v)::readForest r n (i-1) (demote n v (i-1) p)

def readBallot (r : Nat) : Nat → Nat → (Nat→Nat) → List (Bool×Nat)
  | 0, _, _ => []
  | n+1, i, b =>
    if n+1≤r then [] else
      let v := b n
      if hasOther n b v then (false,v)::readBallot r n i (cut n b)
      else (true,v)::readBallot r n (i-1) (removeSingleton n v b)

theorem attach_hasOther {n i v p} (h : Prefix n i p) (hv : v<i) :
    hasOther n (attach n v p) v=true := by
  obtain ⟨x,hx,hpx⟩ := (h.2 v).1 hv
  exact hasOther_true.2 ⟨x,hx,by simpa [attach,show x≠n by omega] using hpx⟩

theorem Growth.read_forest {r n i} (g : Growth r n i) : readForest r n i g.forest=g.code := by
  induction g with
  | base => cases r <;> simp [Growth.code,readForest]
  | @keep n i g v ih =>
    have hf := g.forest_valid
    have hr := roots_le_size hf.2
    have ho := attach_hasOther hf.1.image v.isLt
    have hc := cut_attach hf.1.rooted (v:=v.val)
    simp [Growth.forest,Growth.code,readForest,show ¬n+1≤r by omega,show attach n v.val g.forest n=v.val by simp [attach],ho,hc,ih]
  | @single n i g hr hi v ih =>
    have hf := g.forest_valid.1
    have hv : v.val≤i := by have := v.isLt; omega
    have ho : hasOther n (promote n v.val i g.forest) v.val=false := hasOther_false.2 (promote_unique_child hf hv hi)
    have hd := demote_promote hf hv hi
    simp [Growth.forest,Growth.code,readForest,show ¬n+1≤r by omega,promote_new_parent,ho,hd,ih]

theorem Growth.read_ballot {r n i} (g : Growth r n i) : readBallot r n i g.ballot=g.code := by
  induction g with
  | base => cases r <;> simp [Growth.code,readBallot]
  | @keep n i g v ih =>
    have hb := g.ballot_valid
    have hr := hb.distinguished
    have ho := attach_hasOther hb.image v.isLt
    have hc := cut_attach_outside hb.outside (v:=v.val)
    simp [Growth.ballot,Growth.code,readBallot,show ¬n+1≤r by omega,show attach n v.val g.ballot n=v.val by simp [attach],ho,hc,ih]
  | @single n i g hr hi v ih =>
    have hb := g.ballot_valid
    have ho : hasOther n (insertSingleton n v.val g.ballot) v.val=false := hasOther_false.2 insert_singleton_unique
    have hc := remove_insert_singleton hb.outside (v:=v.val)
    simp [Growth.ballot,Growth.code,readBallot,show ¬n+1≤r by omega,insert_singleton_value,ho,hc,ih]

structure EvalState where
  n : Nat
  i : Nat
  forest : Nat→Nat
  ballot : Nat→Nat

def replay (r : Nat) : List (Bool×Nat) → EvalState
  | [] => ⟨r,r,id,id⟩
  | (single,v)::tail =>
    let st := replay r tail
    if single then
      ⟨st.n+1,st.i+1,promote st.n v st.i st.forest,insertSingleton st.n v st.ballot⟩
    else ⟨st.n+1,st.i,attach st.n v st.forest,attach st.n v st.ballot⟩

theorem Growth.replay_code {r n i} (g : Growth r n i) :
    replay r g.code=⟨n,i,g.forest,g.ballot⟩ := by
  induction g with
  | base => rfl
  | keep g v ih => simp [Growth.code,Growth.forest,Growth.ballot,replay,ih]
  | single g hr hi v ih => simp [Growth.code,Growth.forest,Growth.ballot,replay,ih]

def forestToBallot (r n i : Nat) (p : Nat→Nat) : Nat→Nat :=
  (replay r (readForest r n i p)).ballot

def ballotToForest (r n i : Nat) (b : Nat→Nat) : Nat→Nat :=
  (replay r (readBallot r n i b)).forest

theorem forestToBallot_history {r n i} (g : Growth r n i) : forestToBallot r n i g.forest=g.ballot := by
  simp [forestToBallot,g.read_forest,g.replay_code]

theorem ballotToForest_history {r n i} (g : Growth r n i) : ballotToForest r n i g.ballot=g.forest := by
  simp [ballotToForest,g.read_ballot,g.replay_code]

-- End-to-end theorem for the first bijection: actual finite parent maps
-- (including acyclicity and exact root count) and actual surjective block
-- maps (including the normalization conditions), all n,i,r.
theorem forestToBallot_valid {r n i p} (h : Forest n i p) (hr : Roots n r p) :
    Ballot n i r (forestToBallot r n i p) := by
  obtain ⟨g,hg⟩ := forest_history r n i p h hr
  rw [←hg,forestToBallot_history]
  exact g.ballot_valid

theorem ballotToForest_valid {r n i b} (h : Ballot n i r b) :
    Forest n i (ballotToForest r n i b) ∧ Roots n r (ballotToForest r n i b) := by
  obtain ⟨g,hg⟩ := ballot_history r n i b h
  rw [←hg,ballotToForest_history]
  exact g.forest_valid

theorem forest_ballot_left_inverse {r n i p} (h : Forest n i p) (hr : Roots n r p) :
    ballotToForest r n i (forestToBallot r n i p)=p := by
  obtain ⟨g,hg⟩ := forest_history r n i p h hr
  rw [←hg,forestToBallot_history,ballotToForest_history]

theorem forest_ballot_right_inverse {r n i b} (h : Ballot n i r b) :
    forestToBallot r n i (ballotToForest r n i b)=b := by
  obtain ⟨g,hg⟩ := ballot_history r n i b h
  rw [←hg,ballotToForest_history,forestToBallot_history]

-- The rank condition has the intended graph meaning: every parent chain
-- terminates at a fixed point.  Conversely, the minimal stopping time
-- provides a rank on every finite rooted forest.
def climb (p : Nat→Nat) : Nat → Nat → Nat
  | 0,x => x
  | k+1,x => climb p k (p x)

theorem reaches_of_rank {n p} (h : Rooted n p) :
    ∀ x,x<n → ∃ k,p (climb p k x)=climb p k x := by
  obtain ⟨rank,hr⟩ := h.rank
  have aux : ∀ a x,x<n → rank x≤a → ∃ k,p (climb p k x)=climb p k x := by
    intro a
    induction a with
    | zero =>
      intro x hx ha
      by_cases he : p x=x
      · exact ⟨0,he⟩
      · have ht := hr x hx he; omega
    | succ a ih =>
      intro x hx ha
      by_cases he : p x=x
      · exact ⟨0,he⟩
      · have ht := hr x hx he
        obtain ⟨k,hk⟩ := ih (p x) (h.bounded x hx) (by omega)
        exact ⟨k+1,hk⟩
  intro x hx; exact aux (rank x) x hx (by omega)

-- Minimal witness for an arbitrary inhabited predicate on the naturals.
theorem exists_min_nat (P : Nat→Prop) (h : ∃ k,P k) : ∃ k,P k ∧ ∀ j,j<k → ¬P j := by
  obtain ⟨k,hk⟩ := h
  induction k using Nat.strongRecOn with
  | ind k ih =>
    by_cases hmin : ∃ j,j<k ∧ P j
    · obtain ⟨j,hj,hpj⟩ := hmin
      exact ih j hj hpj
    · exact ⟨k,hk,by intro j hj hp; exact hmin ⟨j,hj,hp⟩⟩

theorem rank_of_reaches {n p} (hb : ∀ x,x<n → p x<n)
    (hr : ∀ x,x<n → ∃ k,p (climb p k x)=climb p k x) :
    ∃ rank : Nat→Nat,∀ x,x<n → p x≠x → rank (p x)<rank x := by
  classical
  have hmin : ∀ x,x<n → ∃ k,(p (climb p k x)=climb p k x) ∧
      ∀ j,j<k → p (climb p j x)≠climb p j x := by
    intro x hx; exact exists_min_nat _ (hr x hx)
  let rank : Nat→Nat := fun x => if hx : x<n then Classical.choose (hmin x hx) else 0
  refine ⟨rank,?_⟩
  intro x hx hpx
  have hy := hb x hx
  have hsx := Classical.choose_spec (hmin x hx)
  have hsy := Classical.choose_spec (hmin (p x) hy)
  have heq : rank x=Classical.choose (hmin x hx) := by simp [rank,hx]
  have heqy : rank (p x)=Classical.choose (hmin (p x) hy) := by simp [rank,hy]
  have hxzero : rank x≠0 := by
    intro hz
    have h := hsx.1
    rw [←heq,hz] at h
    exact hpx h
  have hxpos : 0<rank x := by omega
  have hreach : p (climb p (rank x-1) (p x))=climb p (rank x-1) (p x) := by
    have h := hsx.1
    rw [←heq,show rank x=(rank x-1)+1 by omega] at h
    exact h
  by_cases hlt : rank x-1<rank (p x)
  · have hh := hsy.2 (rank x-1) (by omega)
    exact False.elim (hh hreach)
  · omega


/-! Second bijection: the least suffix label x is represented by none,
ordinary suffix labels by some a. Within each set/block we may list
labels increasingly; x is then necessarily at its head. A Block has a
head by construction, so empty blocks cannot enter the model. -/
abbrev Block (α : Type) := α × List α
structure Slot (α : Type) where
  set : List α
  blocks : List (Block α)

def blockLabels {α : Type} (b : Block α) : List α := b.1::b.2
def slotLabels {α : Type} (s : Slot α) : List α := s.set ++ s.blocks.flatMap blockLabels

-- The chosen distinguished block is located by the length of before.
-- All earlier/later gaps are paired with their adjacent distinguished
-- blocks exactly as in the split/merge construction.
structure Gaps (α : Type) where
  before : List (Slot α)
  chosenSet : List α
  left : List (Block α)
  right : List (Block α)
  after : List (Slot α)

inductive XSlot (α : Type) where
  | inSet (set : List α) (blocks : List (Block α))
  | inBlock (set : List α) (left : List (Block α)) (remainder : Option (Block α)) (right : List (Block α))

structure AtX (α : Type) where
  before : List (Slot α)
  chosen : XSlot α
  after : List (Slot α)

def mergeX {α : Type} (g : Gaps α) (mark : Bool) : AtX α :=
  ⟨g.before,
    if mark then
      match g.right with
      | [] => .inSet g.chosenSet g.left
      | b::bs => .inBlock g.chosenSet g.left (some b) bs
    else .inBlock g.chosenSet g.left none g.right,
    g.after⟩

def splitX {α : Type} (t : AtX α) : Gaps α × Bool :=
  match t.chosen with
  | .inSet s left => (⟨t.before,s,left,[],t.after⟩,true)
  | .inBlock s left none right => (⟨t.before,s,left,right,t.after⟩,false)
  | .inBlock s left (some b) right => (⟨t.before,s,left,b::right,t.after⟩,true)

theorem split_mergeX {α : Type} (g : Gaps α) (mark : Bool) : splitX (mergeX g mark)=(g,mark) := by
  cases g with
  | mk before s left right after => cases mark <;> cases right <;> rfl

theorem merge_splitX {α : Type} (t : AtX α) : mergeX (splitX t).1 (splitX t).2=t := by
  cases t with
  | mk before chosen after =>
    cases chosen with
    | inSet s blocks => rfl
    | inBlock s left rem right => cases rem <;> rfl

def gapsLabels {α : Type} (g : Gaps α) : List α :=
  g.before.flatMap slotLabels ++ g.chosenSet ++ g.left.flatMap blockLabels ++
  g.right.flatMap blockLabels ++ g.after.flatMap slotLabels

def XSlot.ordinaryLabels {α : Type} : XSlot α → List α
  | .inSet s blocks => s ++ blocks.flatMap blockLabels
  | .inBlock s left rem right => s ++ left.flatMap blockLabels ++
      (match rem with | none=>[] | some b=>blockLabels b) ++ right.flatMap blockLabels

def AtX.ordinaryLabels {α : Type} (t : AtX α) : List α :=
  t.before.flatMap slotLabels ++ t.chosen.ordinaryLabels ++ t.after.flatMap slotLabels

theorem merge_preserves_labels {α : Type} (g : Gaps α) (mark : Bool) :
    (mergeX g mark).ordinaryLabels=gapsLabels g := by
  cases g with
  | mk before s left right after =>
    cases mark <;> cases right <;> simp [mergeX,AtX.ordinaryLabels,XSlot.ordinaryLabels,gapsLabels,List.append_assoc]

def slotBlockCount {α : Type} (ss : List (Slot α)) : Nat := (ss.map fun s=>s.blocks.length).sum

def gapsBlockCount {α : Type} (g : Gaps α) : Nat :=
  slotBlockCount g.before + g.left.length + g.right.length + slotBlockCount g.after

def XSlot.blockCount {α : Type} : XSlot α → Nat
  | .inSet _ blocks => blocks.length
  | .inBlock _ left _ right => left.length+1+right.length

def AtX.blockCount {α : Type} (t : AtX α) : Nat :=
  slotBlockCount t.before + t.chosen.blockCount + slotBlockCount t.after

theorem merge_block_weight {α : Type} (g : Gaps α) (mark : Bool) :
    (mergeX g mark).blockCount=gapsBlockCount g+(if mark then 0 else 1) := by
  cases g with
  | mk before s left right after =>
    cases mark <;> cases right <;> simp [mergeX,AtX.blockCount,XSlot.blockCount,gapsBlockCount] <;> omega

-- Literal rendering into the product of r sets and r ballots. No extra
-- pointer is stored in this representation: x itself identifies the slot.
def someBlock {α : Type} (b : Block α) : Block (Option α) := (some b.1,b.2.map some)
def someSlot {α : Type} (s : Slot α) : Slot (Option α) := ⟨s.set.map some,s.blocks.map someBlock⟩
def xBlock {α : Type} (rem : Option (Block α)) : Block (Option α) :=
  (none,match rem with | none=>[] | some b=>(blockLabels b).map some)
def renderXSlot {α : Type} : XSlot α → Slot (Option α)
  | .inSet s blocks => ⟨none::s.map some,blocks.map someBlock⟩
  | .inBlock s left rem right => ⟨s.map some,left.map someBlock ++ xBlock rem::right.map someBlock⟩
def renderTarget {α : Type} (t : AtX α) : List (Slot (Option α)) :=
  t.before.map someSlot ++ renderXSlot t.chosen::t.after.map someSlot

def decodeList {α β : Type} (dec : β→Option α) : List β→Option (List α)
  | [] => some []
  | b::bs => do
    let a ← dec b
    let as ← decodeList dec bs
    pure (a::as)

theorem decodeList_map {α β : Type} (dec : β→Option α) (enc : α→β)
    (h : ∀ a,dec (enc a)=some a) (xs : List α) : decodeList dec (xs.map enc)=some xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [decodeList,h,ih]

theorem decodeList_sound {α β : Type} (dec : β→Option α) (enc : α→β)
    (h : ∀ b a,dec b=some a → enc a=b) (xs : List β) (ys : List α)
    (he : decodeList dec xs=some ys) : ys.map enc=xs := by
  induction xs generalizing ys with
  | nil => simp [decodeList] at he; subst ys; rfl
  | cons b bs ih =>
    cases hd : dec b with
    | none => simp [decodeList,hd] at he
    | some a =>
      cases hs : decodeList dec bs with
      | none => simp [decodeList,hd,hs] at he
      | some as =>
        simp [decodeList,hd,hs] at he
        subst ys
        simp [h b a hd,ih as hs]

def stripList {α : Type} : List (Option α)→Option (List α) := decodeList id

theorem stripList_some {α : Type} (xs : List α) : stripList (xs.map some)=some xs :=
  decodeList_map id some (fun _=>rfl) xs

theorem stripList_sound {α : Type} {xs : List (Option α)} {ys : List α}
    (h : stripList xs=some ys) : ys.map some=xs :=
  decodeList_sound id some (by intro b a he; exact he.symm) xs ys h

def stripBlock {α : Type} (b : Block (Option α)) : Option (Block α) := do
  let h ← b.1
  let t ← stripList b.2
  pure (h,t)

theorem stripBlock_some {α : Type} (b : Block α) : stripBlock (someBlock b)=some b := by
  cases b; simp [stripBlock,someBlock,stripList_some]

theorem stripBlock_sound {α : Type} (b : Block (Option α)) (a : Block α)
    (he : stripBlock b=some a) : someBlock a=b := by
  cases b with
  | mk h t =>
    cases h with
    | none => simp [stripBlock] at he
    | some x =>
      cases ht : stripList t with
      | none => simp [stripBlock,ht] at he
      | some xs =>
        simp [stripBlock,ht] at he
        subst a
        simp [someBlock,stripList_sound ht]

def stripSlot {α : Type} (s : Slot (Option α)) : Option (Slot α) := do
  let a ← stripList s.set
  let bs ← decodeList stripBlock s.blocks
  pure ⟨a,bs⟩

theorem stripSlot_some {α : Type} (s : Slot α) : stripSlot (someSlot s)=some s := by
  cases s
  simp [stripSlot,someSlot,stripList_some,decodeList_map,stripBlock_some]

theorem stripSlot_sound {α : Type} (s : Slot (Option α)) (t : Slot α)
    (he : stripSlot s=some t) : someSlot t=s := by
  cases s with
  | mk a bs =>
    cases ha : stripList a with
    | none => simp [stripSlot,ha] at he
    | some sa =>
      cases hb : decodeList stripBlock bs with
      | none => simp [stripSlot,ha,hb] at he
      | some sb =>
        simp [stripSlot,ha,hb] at he
        subst t
        simp [someSlot,stripList_sound ha,decodeList_sound stripBlock someBlock stripBlock_sound bs sb hb]

abbrev XBlocks (α : Type) := List (Block α) × Option (Block α) × List (Block α)

def listToBlock {α : Type} : List α→Option (Block α)
  | [] => none
  | h::t => some (h,t)

def blockToList {α : Type} : Option (Block α)→List α
  | none => []
  | some b => blockLabels b

theorem list_block_inverse {α : Type} (xs : List α) : blockToList (listToBlock xs)=xs := by cases xs <;> rfl
theorem block_list_inverse {α : Type} (b : Option (Block α)) : listToBlock (blockToList b)=b := by
  cases b with
  | none => rfl
  | some b => cases b; rfl

def renderXBlocks {α : Type} (t : XBlocks α) : List (Block (Option α)) :=
  t.1.map someBlock ++ xBlock t.2.1::t.2.2.map someBlock

def parseXBlocks {α : Type} : List (Block (Option α))→Option (XBlocks α)
  | [] => none
  | b::bs =>
    match b.1 with
    | none => do
      let rem ← stripList b.2
      let right ← decodeList stripBlock bs
      pure ([],listToBlock rem,right)
    | some _ => do
      let a ← stripBlock b
      let t ← parseXBlocks bs
      pure (a::t.1,t.2)

theorem parseXBlocks_render {α : Type} (left : List (Block α)) (rem : Option (Block α)) (right : List (Block α)) :
    parseXBlocks (renderXBlocks (left,rem,right))=some (left,rem,right) := by
  induction left with
  | nil =>
    cases rem with
    | none => simp [renderXBlocks,xBlock,parseXBlocks,stripList,decodeList,decodeList_map,stripBlock_some,listToBlock]
    | some b =>
      cases b with
      | mk h t =>
        have hs : stripList (some h::t.map some)=some (h::t) := stripList_some (h::t)
        simp [renderXBlocks,xBlock,parseXBlocks,blockLabels,hs,decodeList_map,stripBlock_some,listToBlock]
  | cons a as ih =>
    simp [renderXBlocks] at ih
    simp [renderXBlocks,parseXBlocks,someBlock,stripBlock,stripList_some,ih]

theorem parseXBlocks_sound {α : Type} (bs : List (Block (Option α))) (t : XBlocks α)
    (he : parseXBlocks bs=some t) : renderXBlocks t=bs := by
  induction bs generalizing t with
  | nil => simp [parseXBlocks] at he
  | cons b bs ih =>
    cases b with
    | mk h tail =>
      cases h with
      | none =>
        cases hs : stripList tail with
        | none => simp [parseXBlocks,hs] at he
        | some xs =>
          cases hr : decodeList stripBlock bs with
          | none => simp [parseXBlocks,hs,hr] at he
          | some right =>
            simp [parseXBlocks,hs,hr] at he
            subst t
            have ht := stripList_sound hs
            have hb := decodeList_sound stripBlock someBlock stripBlock_sound bs right hr
            rw [←ht,←hb]
            cases xs <;> rfl
      | some x =>
        cases ha : stripBlock (some x,tail) with
        | none => simp [parseXBlocks,ha] at he
        | some a =>
          cases hp : parseXBlocks bs with
          | none => simp [parseXBlocks,ha,hp] at he
          | some rest =>
            simp [parseXBlocks,ha,hp] at he
            subst t
            have hb := stripBlock_sound (some x,tail) a ha
            have hrest := ih rest hp
            simp [renderXBlocks,hb,←hrest]

def parseXSlot {α : Type} (s : Slot (Option α)) : Option (XSlot α) :=
  match s.set with
  | none::tail => do
    let a ← stripList tail
    let bs ← decodeList stripBlock s.blocks
    pure (.inSet a bs)
  | _ => do
    let a ← stripList s.set
    let t ← parseXBlocks s.blocks
    pure (.inBlock a t.1 t.2.1 t.2.2)

theorem parseXSlot_render {α : Type} (s : XSlot α) : parseXSlot (renderXSlot s)=some s := by
  cases s with
  | inSet a bs => simp [parseXSlot,renderXSlot,stripList_some,decodeList_map,stripBlock_some]
  | inBlock a left rem right =>
    have hp := parseXBlocks_render left rem right
    simp only [renderXBlocks] at hp
    cases a with
    | nil => simp [parseXSlot,renderXSlot,stripList,decodeList,hp]
    | cons h t =>
      have hs : stripList (some h::t.map some)=some (h::t) := stripList_some (h::t)
      simp [parseXSlot,renderXSlot,hs,hp]

theorem renderXSlot_not_plain {α : Type} (s : XSlot α) : stripSlot (renderXSlot s)=none := by
  cases s with
  | inSet a bs => simp [stripSlot,renderXSlot,stripList,decodeList]
  | inBlock a left rem right =>
    have hb : decodeList stripBlock (left.map someBlock ++ xBlock rem::right.map someBlock)=none := by
      induction left with
      | nil => simp [decodeList,xBlock,stripBlock]
      | cons b bs ih => simp [decodeList,stripBlock_some,ih]
    simp [stripSlot,renderXSlot,stripList_some,hb]

theorem parseXSlot_sound {α : Type} (s : Slot (Option α)) (t : XSlot α)
    (he : parseXSlot s=some t) : renderXSlot t=s := by
  cases s with
  | mk a bs =>
    cases a with
    | nil =>
      cases hp : parseXBlocks bs with
      | none => simp [parseXSlot,stripList,decodeList,hp] at he
      | some p =>
        simp [parseXSlot,stripList,decodeList,hp] at he
        subst t
        have hs := parseXBlocks_sound bs p hp
        simpa [renderXSlot,renderXBlocks] using congrArg (fun x=>Slot.mk [] x) hs
    | cons h tail =>
      cases h with
      | none =>
        cases ha : stripList tail with
        | none => simp [parseXSlot,ha] at he
        | some a =>
          cases hb : decodeList stripBlock bs with
          | none => simp [parseXSlot,ha,hb] at he
          | some blocks =>
            simp [parseXSlot,ha,hb] at he
            subst t
            simp [renderXSlot,stripList_sound ha,decodeList_sound stripBlock someBlock stripBlock_sound bs blocks hb]
      | some x =>
        cases ha : stripList (some x::tail) with
        | none => simp [parseXSlot,ha] at he
        | some a =>
          cases hb : parseXBlocks bs with
          | none => simp [parseXSlot,ha,hb] at he
          | some blocks =>
            simp [parseXSlot,ha,hb] at he
            subst t
            have ht := stripList_sound ha
            have hs := parseXBlocks_sound bs blocks hb
            simp [renderXSlot,ht,←hs,renderXBlocks]

def parseTarget {α : Type} : List (Slot (Option α))→Option (AtX α)
  | [] => none
  | s::ss =>
    match stripSlot s with
    | some a => do
      let t ← parseTarget ss
      pure ⟨a::t.before,t.chosen,t.after⟩
    | none => do
      let chosen ← parseXSlot s
      let after ← decodeList stripSlot ss
      pure ⟨[],chosen,after⟩

theorem parseTarget_render {α : Type} (t : AtX α) : parseTarget (renderTarget t)=some t := by
  cases t with
  | mk before chosen after =>
    induction before with
    | nil => simp [renderTarget,parseTarget,renderXSlot_not_plain,parseXSlot_render,decodeList_map,stripSlot_some]
    | cons a as ih =>
      simp only [renderTarget] at ih
      simp [renderTarget,parseTarget,stripSlot_some,ih]

theorem parseTarget_sound {α : Type} (ss : List (Slot (Option α))) (t : AtX α)
    (he : parseTarget ss=some t) : renderTarget t=ss := by
  induction ss generalizing t with
  | nil => simp [parseTarget] at he
  | cons s ss ih =>
    cases hs : stripSlot s with
    | none =>
      cases hx : parseXSlot s with
      | none => simp [parseTarget,hs,hx] at he
      | some x =>
        cases ht : decodeList stripSlot ss with
        | none => simp [parseTarget,hs,hx,ht] at he
        | some after =>
          simp [parseTarget,hs,hx,ht] at he
          subst t
          simp [renderTarget,parseXSlot_sound s x hx,decodeList_sound stripSlot someSlot stripSlot_sound ss after ht]
    | some a =>
      cases hp : parseTarget ss with
      | none => simp [parseTarget,hs,hp] at he
      | some rest =>
        simp [parseTarget,hs,hp] at he
        subst t
        have hh := ih rest hp
        simp [renderTarget,stripSlot_sound s a hs,←hh]

-- The explicit parser recovers the mark and all gaps from the raw product
-- itself, not from an extra pointer. A successful parse has exactly the
-- reconstructed product; the source partition is preserved by merge.
def encodeProduct {α : Type} (g : Gaps α) (mark : Bool) : List (Slot (Option α)) := renderTarget (mergeX g mark)
def decodeProduct {α : Type} (ss : List (Slot (Option α))) : Option (Gaps α × Bool) :=
  (parseTarget ss).map splitX

theorem decode_encode_product {α : Type} (g : Gaps α) (mark : Bool) :
    decodeProduct (encodeProduct g mark)=some (g,mark) := by
  simp [decodeProduct,encodeProduct,parseTarget_render,split_mergeX]

theorem encode_decode_product {α : Type} (ss : List (Slot (Option α))) (g : Gaps α) (mark : Bool)
    (he : decodeProduct ss=some (g,mark)) : encodeProduct g mark=ss := by
  cases hp : parseTarget ss with
  | none => simp [decodeProduct,hp] at he
  | some t =>
    have hh : splitX t=(g,mark) := by simpa [decodeProduct,hp] using he
    have hm := merge_splitX t
    rw [hh] at hm
    simpa [encodeProduct,hm] using parseTarget_sound ss t hp


-- A literal legal target has exactly one least suffix label x and x is
-- first in its own set/block (the canonical increasing representation).
-- This independent validity predicate is not defined by the parser.
def xCount {α : Type} (xs : List (Option α)) : Nat := xs.countP Option.isNone
def blockXCount {α : Type} (b : Block (Option α)) : Nat := xCount (blockLabels b)
def blocksXCount {α : Type} (bs : List (Block (Option α))) : Nat := (bs.map blockXCount).sum
def slotXCount {α : Type} (s : Slot (Option α)) : Nat := xCount s.set + blocksXCount s.blocks
def slotsXCount {α : Type} (ss : List (Slot (Option α))) : Nat := (ss.map slotXCount).sum

def tailsPlain {α : Type} (s : Slot (Option α)) : Prop :=
  xCount s.set.tail=0 ∧ ∀ b,b∈s.blocks → xCount b.2=0

def legalProduct {α : Type} (ss : List (Slot (Option α))) : Prop :=
  slotsXCount ss=1 ∧ ∀ s,s∈ss → tailsPlain s

theorem xCount_some {α : Type} (xs : List α) : xCount (xs.map some)=0 := by
  simp [xCount]

theorem stripList_complete {α : Type} (xs : List (Option α)) (hx : xCount xs=0) :
    ∃ ys,stripList xs=some ys := by
  induction xs with
  | nil => exact ⟨[],rfl⟩
  | cons a xs ih =>
    cases a with
    | none => simp [xCount] at hx
    | some a =>
      have ht : xCount xs=0 := by simpa [xCount] using hx
      obtain ⟨ys,hy⟩ := ih ht
      exact ⟨a::ys,by simp [stripList,decodeList,show decodeList id xs=some ys from hy]⟩

theorem stripBlock_complete {α : Type} (b : Block (Option α)) (hx : blockXCount b=0) :
    ∃ a,stripBlock b=some a := by
  cases b with
  | mk h t =>
    cases h with
    | none => simp [blockXCount,blockLabels,xCount] at hx
    | some h =>
      have ht : xCount t=0 := by simpa [blockXCount,blockLabels,xCount] using hx
      obtain ⟨ys,hy⟩ := stripList_complete t ht
      exact ⟨(h,ys),by simp [stripBlock,hy]⟩

theorem stripBlocks_complete {α : Type} (bs : List (Block (Option α))) (hx : blocksXCount bs=0) :
    ∃ as,decodeList stripBlock bs=some as := by
  induction bs with
  | nil => exact ⟨[],rfl⟩
  | cons b bs ih =>
    have he : blockXCount b+blocksXCount bs=0 := by simpa [blocksXCount] using hx
    obtain ⟨a,ha⟩ := stripBlock_complete b (by omega)
    obtain ⟨as,has⟩ := ih (by omega)
    exact ⟨a::as,by simp [decodeList,ha,has]⟩

theorem stripSlot_complete {α : Type} (s : Slot (Option α)) (hx : slotXCount s=0) :
    ∃ a,stripSlot s=some a := by
  have he : xCount s.set+blocksXCount s.blocks=0 := hx
  obtain ⟨a,ha⟩ := stripList_complete s.set (by omega)
  obtain ⟨bs,hb⟩ := stripBlocks_complete s.blocks (by omega)
  exact ⟨⟨a,bs⟩,by simp [stripSlot,ha,hb]⟩

theorem stripSlots_complete {α : Type} (ss : List (Slot (Option α))) (hx : slotsXCount ss=0) :
    ∃ as,decodeList stripSlot ss=some as := by
  induction ss with
  | nil => exact ⟨[],rfl⟩
  | cons s ss ih =>
    have he : slotXCount s+slotsXCount ss=0 := by simpa [slotsXCount] using hx
    obtain ⟨a,ha⟩ := stripSlot_complete s (by omega)
    obtain ⟨as,has⟩ := ih (by omega)
    exact ⟨a::as,by simp [decodeList,ha,has]⟩

theorem someBlock_count {α : Type} (b : Block α) : blockXCount (someBlock b)=0 := by
  simp [blockXCount,blockLabels,someBlock,xCount]

theorem someBlocks_count {α : Type} (bs : List (Block α)) : blocksXCount (bs.map someBlock)=0 := by
  induction bs with
  | nil => rfl
  | cons b bs ih => simp [blocksXCount,someBlock_count] at *; exact ih

theorem someSlot_count {α : Type} (s : Slot α) : slotXCount (someSlot s)=0 := by
  simp [slotXCount,someSlot,xCount_some,someBlocks_count]

theorem someSlots_count {α : Type} (ss : List (Slot α)) : slotsXCount (ss.map someSlot)=0 := by
  induction ss with
  | nil => rfl
  | cons s ss ih => simp [slotsXCount,someSlot_count] at *; exact ih

theorem stripSlot_none_of_positive {α : Type} (s : Slot (Option α)) (hx : 0<slotXCount s) : stripSlot s=none := by
  cases hs : stripSlot s with
  | none => rfl
  | some a =>
    have he := stripSlot_sound s a hs
    rw [←he,someSlot_count] at hx
    omega

theorem parseXBlocks_complete {α : Type} (bs : List (Block (Option α)))
    (hx : blocksXCount bs=1) (ht : ∀ b,b∈bs → xCount b.2=0) :
    ∃ t,parseXBlocks bs=some t := by
  induction bs with
  | nil => simp [blocksXCount] at hx
  | cons b bs ih =>
    have hb := ht b (by simp)
    have hbs : ∀ b,b∈bs → xCount b.2=0 := by intro b hm; exact ht b (by simp [hm])
    have he : blockXCount b+blocksXCount bs=1 := by simpa [blocksXCount] using hx
    cases b with
    | mk h t =>
      cases h with
      | none =>
        have hbc : blockXCount (none,t)=1 := by
          change xCount (none::t)=1
          simp [xCount] at hb ⊢; omega
        obtain ⟨a,ha⟩ := stripList_complete t hb
        obtain ⟨right,hr⟩ := stripBlocks_complete bs (by omega)
        exact ⟨([],listToBlock a,right),by simp [parseXBlocks,ha,hr]⟩
      | some h =>
        have hbc : blockXCount (some h,t)=0 := by
          change xCount (some h::t)=0
          simpa [xCount] using hb
        obtain ⟨a,ha⟩ := stripBlock_complete (some h,t) hbc
        obtain ⟨rest,hr⟩ := ih (by omega) hbs
        exact ⟨(a::rest.1,rest.2),by simp [parseXBlocks,ha,hr]⟩

theorem parseXSlot_complete {α : Type} (s : Slot (Option α))
    (hx : slotXCount s=1) (ht : tailsPlain s) : ∃ t,parseXSlot s=some t := by
  cases s with
  | mk a bs =>
    have he : xCount a+blocksXCount bs=1 := hx
    have hb : ∀ b,b∈bs → xCount b.2=0 := ht.2
    cases a with
    | nil =>
      have hz : xCount ([] : List (Option α))=0 := rfl
      obtain ⟨t,hp⟩ := parseXBlocks_complete bs (by omega) hb
      exact ⟨.inBlock [] t.1 t.2.1 t.2.2,by simp [parseXSlot,stripList,decodeList,hp]⟩
    | cons h tail =>
      have htail : xCount tail=0 := ht.1
      cases h with
      | none =>
        have hz : xCount (none::tail)=1 := by simp [xCount] at htail ⊢; omega
        obtain ⟨a,ha⟩ := stripList_complete tail htail
        obtain ⟨blocks,hblocks⟩ := stripBlocks_complete bs (by omega)
        exact ⟨.inSet a blocks,by simp [parseXSlot,ha,hblocks]⟩
      | some h =>
        have hz : xCount (some h::tail)=0 := by simpa [xCount] using htail
        obtain ⟨a,ha⟩ := stripList_complete (some h::tail) hz
        obtain ⟨t,hp⟩ := parseXBlocks_complete bs (by omega) hb
        exact ⟨.inBlock a t.1 t.2.1 t.2.2,by simp [parseXSlot,ha,hp]⟩

theorem parseTarget_complete {α : Type} (ss : List (Slot (Option α))) (h : legalProduct ss) :
    ∃ t,parseTarget ss=some t := by
  induction ss with
  | nil => simp [legalProduct,slotsXCount] at h
  | cons s ss ih =>
    have he : slotXCount s+slotsXCount ss=1 := by simpa [slotsXCount] using h.1
    by_cases hz : slotXCount s=0
    · obtain ⟨a,ha⟩ := stripSlot_complete s hz
      obtain ⟨t,ht⟩ := ih ⟨by omega,by intro u hu; exact h.2 u (by simp [hu])⟩
      exact ⟨⟨a::t.before,t.chosen,t.after⟩,by simp [parseTarget,ha,ht]⟩
    · have hp := stripSlot_none_of_positive s (by omega)
      obtain ⟨x,hx⟩ := parseXSlot_complete s (by omega) (h.2 s (by simp))
      obtain ⟨after,ha⟩ := stripSlots_complete ss (by omega)
      exact ⟨⟨[],x,after⟩,by simp [parseTarget,hp,hx,ha]⟩

theorem decodeProduct_complete {α : Type} (ss : List (Slot (Option α))) (h : legalProduct ss) :
    ∃ g mark,decodeProduct ss=some (g,mark) := by
  obtain ⟨t,ht⟩ := parseTarget_complete ss h
  exact ⟨(splitX t).1,(splitX t).2,by simp [decodeProduct,ht]⟩

-- Check that the output is also legal, with exactly one x at a head.
theorem xBlock_count {α : Type} (rem : Option (Block α)) : blockXCount (xBlock rem)=1 := by
  cases rem with
  | none => rfl
  | some b =>
    have h := xCount_some (blockLabels b)
    change xCount (none::(blockLabels b).map some)=1
    simp [xCount] at h ⊢

theorem xBlock_tail {α : Type} (rem : Option (Block α)) : xCount (xBlock rem).2=0 := by
  cases rem with
  | none => rfl
  | some b => exact xCount_some (blockLabels b)

theorem someBlock_tail {α : Type} (b : Block α) : xCount (someBlock b).2=0 := xCount_some b.2

theorem someSlot_tails {α : Type} (s : Slot α) : tailsPlain (someSlot s) := by
  constructor
  · cases h : s.set with
    | nil => simp [someSlot,h,xCount]
    | cons a as => simpa [someSlot,h] using xCount_some as
  · intro b hb
    obtain ⟨a,_,he⟩ := List.mem_map.mp hb
    rw [←he]
    exact someBlock_tail a

theorem renderXSlot_count {α : Type} (s : XSlot α) : slotXCount (renderXSlot s)=1 := by
  cases s with
  | inSet a bs =>
    have h := xCount_some a
    simp [slotXCount,renderXSlot,someBlocks_count,xCount] at h ⊢
  | inBlock a left rem right =>
    have hl := someBlocks_count left
    have hr := someBlocks_count right
    have hx := xBlock_count rem
    simp [slotXCount,renderXSlot,xCount_some,blocksXCount,List.sum_append] at hl hr ⊢
    omega

theorem renderXSlot_tails {α : Type} (s : XSlot α) : tailsPlain (renderXSlot s) := by
  cases s with
  | inSet a bs =>
    constructor
    · exact xCount_some a
    · intro b hb
      obtain ⟨c,_,he⟩ := List.mem_map.mp hb
      rw [←he]; exact someBlock_tail c
  | inBlock a left rem right =>
    constructor
    · cases a with
      | nil => rfl
      | cons h t => exact xCount_some t
    · intro b hb
      change b∈left.map someBlock++xBlock rem::right.map someBlock at hb
      rcases List.mem_append.mp hb with hl | hr
      · obtain ⟨c,_,he⟩ := List.mem_map.mp hl
        rw [←he]; exact someBlock_tail c
      · rcases List.mem_cons.mp hr with he | hm
        · subst b; exact xBlock_tail rem
        · obtain ⟨c,_,he⟩ := List.mem_map.mp hm
          rw [←he]; exact someBlock_tail c

theorem renderTarget_legal {α : Type} (t : AtX α) : legalProduct (renderTarget t) := by
  constructor
  · have hb := someSlots_count t.before
    have ha := someSlots_count t.after
    have hx := renderXSlot_count t.chosen
    simp [renderTarget,slotsXCount,List.sum_append] at hb ha ⊢
    omega
  · intro s hs
    change s∈t.before.map someSlot++renderXSlot t.chosen::t.after.map someSlot at hs
    rcases List.mem_append.mp hs with hb | ha
    · obtain ⟨a,_,he⟩ := List.mem_map.mp hb
      rw [←he]; exact someSlot_tails a
    · rcases List.mem_cons.mp ha with he | hm
      · subst s; exact renderXSlot_tails t.chosen
      · obtain ⟨a,_,he⟩ := List.mem_map.mp hm
        rw [←he]; exact someSlot_tails a

theorem encodeProduct_legal {α : Type} (g : Gaps α) (mark : Bool) : legalProduct (encodeProduct g mark) :=
  renderTarget_legal (mergeX g mark)

theorem encodeProduct_slot_count {α : Type} (g : Gaps α) (mark : Bool) :
    (encodeProduct g mark).length=g.before.length+1+g.after.length := by
  simp [encodeProduct,renderTarget,mergeX]; omega

-- Rendering has not changed the multiset of ordinary labels (indeed,
-- the concatenation order after filtering out x is identical).
def rawOrdinaryLabels {α : Type} (ss : List (Slot (Option α))) : List α :=
  (ss.flatMap slotLabels).filterMap id

theorem someBlock_labels {α : Type} (b : Block α) : (blockLabels (someBlock b)).filterMap id=blockLabels b := by
  cases b
  simp [blockLabels,someBlock,List.filterMap_map,Function.comp_def]

theorem someBlocks_labels {α : Type} (bs : List (Block α)) :
    ((bs.map someBlock).flatMap blockLabels).filterMap id=bs.flatMap blockLabels := by
  induction bs with
  | nil => rfl
  | cons b bs ih => simp [List.filterMap_append,someBlock_labels,ih]

theorem someSlot_labels {α : Type} (s : Slot α) : (slotLabels (someSlot s)).filterMap id=slotLabels s := by
  simp [slotLabels,someSlot,List.filterMap_append,List.filterMap_map,Function.comp_def,someBlocks_labels]

theorem someSlots_labels {α : Type} (ss : List (Slot α)) :
    ((ss.map someSlot).flatMap slotLabels).filterMap id=ss.flatMap slotLabels := by
  induction ss with
  | nil => rfl
  | cons s ss ih => simp [List.filterMap_append,someSlot_labels,ih]

theorem xBlock_labels {α : Type} (rem : Option (Block α)) :
    (blockLabels (xBlock rem)).filterMap id=blockToList rem := by
  cases rem with
  | none => rfl
  | some b => simp [blockLabels,xBlock,blockToList,List.filterMap_map,Function.comp_def]

theorem renderXSlot_labels {α : Type} (s : XSlot α) :
    (slotLabels (renderXSlot s)).filterMap id=s.ordinaryLabels := by
  cases s with
  | inSet a bs => simp [slotLabels,renderXSlot,XSlot.ordinaryLabels,List.filterMap_append,List.filterMap_map,Function.comp_def,someBlocks_labels]
  | inBlock a left rem right =>
    simp [slotLabels,renderXSlot,XSlot.ordinaryLabels,List.flatMap_append,List.filterMap_append,List.filterMap_map,Function.comp_def,someBlocks_labels,xBlock_labels,blockToList,List.append_assoc]

theorem renderTarget_labels {α : Type} (t : AtX α) : rawOrdinaryLabels (renderTarget t)=t.ordinaryLabels := by
  simp [rawOrdinaryLabels,renderTarget,AtX.ordinaryLabels,List.flatMap_append,List.filterMap_append,someSlots_labels,renderXSlot_labels,List.append_assoc]

theorem encodeProduct_labels {α : Type} (g : Gaps α) (mark : Bool) :
    rawOrdinaryLabels (encodeProduct g mark)=gapsLabels g := by
  simp [encodeProduct,renderTarget_labels,merge_preserves_labels]

end Cayley128

#print axioms Cayley128.reaches_of_rank
#print axioms Cayley128.rank_of_reaches
#print axioms Cayley128.largest_is_leaf
#print axioms Cayley128.promote_forest
#print axioms Cayley128.demote_forest
#print axioms Cayley128.promote_roots
#print axioms Cayley128.demote_roots
#print axioms Cayley128.forestToBallot_valid
#print axioms Cayley128.ballotToForest_valid
#print axioms Cayley128.forest_ballot_left_inverse
#print axioms Cayley128.forest_ballot_right_inverse
#print axioms Cayley128.decode_encode_product
#print axioms Cayley128.encode_decode_product
#print axioms Cayley128.decodeProduct_complete
#print axioms Cayley128.encodeProduct_legal
#print axioms Cayley128.encodeProduct_slot_count
#print axioms Cayley128.encodeProduct_labels
#print axioms Cayley128.merge_block_weight
