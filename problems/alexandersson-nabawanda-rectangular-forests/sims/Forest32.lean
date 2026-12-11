import Std
namespace Forest32

-- A path using only vertices of one block.
inductive Walk {V : Type} (E : V → V → Prop) (b : List V) : V → V → Prop where
  | nil (x : V) (hx : x ∈ b) : Walk E b x x
  | cons {x y z : V} (hx : x ∈ b) (hxy : E x y) (tail : Walk E b y z) : Walk E b x z

theorem Walk.first_mem {V : Type} {E : V → V → Prop} {b : List V} {x y : V}
    (h : Walk E b x y) : x ∈ b := by
  cases h with
  | nil _ hx => exact hx
  | cons hx _ _ => exact hx

-- The only edge crossing the cut is uv (in either direction).
def Bridge {V : Type} (E : V → V → Prop) (s : V → Bool) (u v : V) : Prop :=
  ∀ x y, E x y → s x ≠ s y → (x = u ∧ y = v) ∨ (x = v ∧ y = u)

def Connected {V : Type} (E : V → V → Prop) (b : List V) : Prop :=
  ∀ x ∈ b, ∀ y ∈ b, Walk E b x y

def Cross {V : Type} (s : V → Bool) (b : List V) : Prop :=
  ∃ x ∈ b, ∃ y ∈ b, s x ≠ s y

theorem walk_cross {V : Type} {E : V → V → Prop} {s : V → Bool} {u v : V}
    (hbridge : Bridge E s u v) {b : List V} {x y : V} (h : Walk E b x y) :
    s x ≠ s y → u ∈ b ∧ v ∈ b := by
  induction h with
  | nil x hx => simp
  | @cons x y z hx hxy tail ih =>
    intro hz
    by_cases h : s x = s y
    · apply ih
      intro h'
      exact hz (h.trans h')
    · have hmem := tail.first_mem
      rcases hbridge x y hxy h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
      · exact ⟨hx,hmem⟩
      · exact ⟨hmem,hx⟩

theorem cross_iff_endpoints {V : Type} {E : V → V → Prop} {s : V → Bool} {u v : V}
    (hbridge : Bridge E s u v) (huv : s u ≠ s v) {b : List V}
    (hc : Connected E b) : Cross s b ↔ u ∈ b ∧ v ∈ b := by
  constructor
  · rintro ⟨x,hx,y,hy,hxy⟩
    exact walk_cross hbridge (hc x hx y hy) hxy
  · rintro ⟨hu,hv⟩
    exact ⟨u,hu,v,hv,huv⟩

def mass {V : Type} (w : V → Nat) (b : List V) : Nat := (b.map w).sum

def sideMass {V : Type} (w : V → Nat) (s : V → Bool) (b : List V) : Nat :=
  mass (fun x => if s x then w x else 0) b

theorem mass_append {V : Type} (w : V → Nat) (a b : List V) :
    mass w (a ++ b) = mass w a + mass w b := by
  simp [mass,List.sum_append]

theorem mass_flatten {V : Type} (w : V → Nat) (L : List (List V)) :
    mass w L.flatten = (L.map (mass w)).sum := by
  induction L with
  | nil => rfl
  | cons b L ih => simp [List.flatten_cons,mass_append,ih]

theorem mass_member_le {V : Type} (w : V → Nat) (b : List V) (x : V)
    (hx : x ∈ b) : w x ≤ mass w b := by
  induction b with
  | nil => simp at hx
  | cons y ys ih =>
    simp only [List.mem_cons] at hx
    simp only [mass,List.map_cons,List.sum_cons]
    rcases hx with rfl | hx
    · omega
    · have hh := ih hx
      change w x ≤ (List.map w ys).sum at hh
      omega

theorem sideMass_complement {V : Type} (w : V → Nat) (s : V → Bool) (b : List V) :
    sideMass w s b + sideMass w (fun x => !s x) b = mass w b := by
  induction b with
  | nil => rfl
  | cons x xs ih =>
    simp only [sideMass,mass,List.map_cons,List.sum_cons] at *
    by_cases h : s x = true
    · simp [h] at ih ⊢
      omega
    · have hfalse : s x = false := Bool.eq_false_iff.mpr h
      simp [hfalse] at ih ⊢
      omega

theorem sideMass_all_true {V : Type} (w : V → Nat) (s : V → Bool) (b : List V)
    (h : ∀ x ∈ b, s x = true) : sideMass w s b = mass w b := by
  induction b with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have hh := ih (fun y hy => h y (by simp [hy]))
    simp [sideMass,mass,hx] at hh ⊢
    omega

theorem sideMass_all_false {V : Type} (w : V → Nat) (s : V → Bool) (b : List V)
    (h : ∀ x ∈ b, s x = false) : sideMass w s b = 0 := by
  induction b with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have hh := ih (fun y hy => h y (by simp [hy]))
    simp [sideMass,mass,hx] at hh ⊢
    exact hh

theorem sideMass_noncross {V : Type} (w : V → Nat) (s : V → Bool) (b : List V)
    (h : ¬ Cross s b) : sideMass w s b = 0 ∨ sideMass w s b = mass w b := by
  cases b with
  | nil => exact Or.inl rfl
  | cons x xs =>
    have heq : ∀ y ∈ x :: xs, s y = s x := by
      intro y hy
      by_cases hn : s y = s x
      · exact hn
      · exact False.elim (h ⟨y,hy,x,by simp,hn⟩)
    cases hside : s x
    · exact Or.inl (sideMass_all_false w s _ (fun y hy => (heq y hy).trans hside))
    · exact Or.inr (sideMass_all_true w s _ (fun y hy => (heq y hy).trans hside))

theorem sideMass_cross {V : Type} (w : V → Nat) (s : V → Bool) (b : List V)
    (hp : ∀ x, 0 < w x) (h : Cross s b) : 0 < sideMass w s b ∧ sideMass w s b < mass w b := by
  rcases h with ⟨x,hx,y,hy,hxy⟩
  have he : ∃ a ∈ b, s a = true := by
    cases hsx : s x <;> cases hsy : s y <;> simp [hsx,hsy] at hxy
    · exact ⟨y,hy,hsy⟩
    · exact ⟨x,hx,hsx⟩
  have hf : ∃ a ∈ b, s a = false := by
    cases hsx : s x <;> cases hsy : s y <;> simp [hsx,hsy] at hxy
    · exact ⟨x,hx,hsx⟩
    · exact ⟨y,hy,hsy⟩
  rcases he with ⟨a,ha,hs⟩
  rcases hf with ⟨c,hc,ht⟩
  have h1 := mass_member_le (fun z => if s z then w z else 0) b a ha
  have h2 := mass_member_le (fun z => if !s z then w z else 0) b c hc
  change (if s a then w a else 0) ≤ sideMass w s b at h1
  change (if !s c then w c else 0) ≤ sideMass w (fun z => !s z) b at h2
  simp [hs] at h1
  simp [ht] at h2
  have h3 := sideMass_complement w s b
  have hpa := hp a
  have hpc := hp c
  omega

-- If all blocks have the same weight, noncrossing blocks contribute multiples of k.
theorem no_cross_mod_zero {V : Type} (w : V → Nat) (s : V → Bool) (k : Nat)
    (L : List (List V)) (hm : ∀ b ∈ L, mass w b = k)
    (hn : ∀ b ∈ L, ¬ Cross s b) : sideMass w s L.flatten % k = 0 := by
  induction L with
  | nil => simp [sideMass,mass]
  | cons b L ih =>
    have ht := ih (fun c hc => hm c (by simp [hc])) (fun c hc => hn c (by simp [hc]))
    have hb := hm b (by simp)
    have hb' := hn b (by simp)
    have hside := sideMass_noncross w s b hb'
    change (mass (fun x => if s x then w x else 0) (b ++ L.flatten)) % k = 0
    rw [mass_append]
    change (sideMass w s b + sideMass w s L.flatten) % k = 0
    rcases hside with hs | hs
    · simp [hs,ht]
    · rw [hs,hb,Nat.add_mod]
      simp [ht]

-- Fully quantified bridge modular certificate.  No finite-size enumeration.
theorem bridge_mod_iff {V : Type} (E : V → V → Prop) (w : V → Nat) (s : V → Bool)
    (u v : V) (k : Nat) (L : List (List V))
    (hbridge : Bridge E s u v) (huv : s u ≠ s v)
    (hp : ∀ x, 0 < w x) (_hk : 0 < k)
    (hm : ∀ b ∈ L, mass w b = k)
    (hc : ∀ b ∈ L, Connected E b)
    (hd : L.flatten.Nodup) :
    sideMass w s L.flatten % k = 0 ↔ ¬ (∃ b ∈ L, u ∈ b ∧ v ∈ b) := by
  induction L with
  | nil => simp [sideMass,mass]
  | cons b L ih =>
    have hb := hm b (by simp)
    have hcb := hc b (by simp)
    have hm' : ∀ c ∈ L, mass w c = k := fun c h => hm c (by simp [h])
    have hc' : ∀ c ∈ L, Connected E c := fun c h => hc c (by simp [h])
    change (b ++ L.flatten).Nodup at hd
    have ⟨_,hnd,hdis⟩ := List.nodup_append.mp hd
    have hrec := ih hm' hc' hnd
    have hbridgeb := cross_iff_endpoints hbridge huv hcb
    change (mass (fun x => if s x then w x else 0) (b ++ L.flatten)) % k = 0 ↔ _
    rw [mass_append]
    change (sideMass w s b + sideMass w s L.flatten) % k = 0 ↔ _
    by_cases hcross : Cross s b
    · have huv' := hbridgeb.mp hcross
      have hn : ∀ c ∈ L, ¬ Cross s c := by
        intro c hcl hcc
        have hu := ((cross_iff_endpoints hbridge huv (hc' c hcl)).mp hcc).1
        exact hdis u huv'.1 u (List.mem_flatten.mpr ⟨c,hcl,hu⟩) rfl
      have ht := no_cross_mod_zero w s k L hm' hn
      have hbounds := sideMass_cross w s b hp hcross
      rw [hb] at hbounds
      have hne : (sideMass w s b + sideMass w s L.flatten) % k ≠ 0 := by
        rw [Nat.add_mod,ht,Nat.mod_eq_of_lt hbounds.2,Nat.add_zero,Nat.mod_eq_of_lt hbounds.2]
        omega
      have hex : ∃ c ∈ b :: L, u ∈ c ∧ v ∈ c := ⟨b,by simp,huv'⟩
      exact ⟨fun h => False.elim (hne h), fun h => False.elim (h hex)⟩
    · have hnb : ¬ (u ∈ b ∧ v ∈ b) := fun h => hcross (hbridgeb.mpr h)
      have hside := sideMass_noncross w s b hcross
      have hrhs : (¬ ∃ c ∈ b :: L, u ∈ c ∧ v ∈ c) ↔ ¬ ∃ c ∈ L, u ∈ c ∧ v ∈ c := by
        simp [hnb]
      rw [hrhs,← hrec]
      rcases hside with hs | hs
      · simp [hs]
      · rw [hs,hb,Nat.add_mod]
        simp

-- The side weight (using a common vertex enumeration) determines whether a bridge's
-- endpoints belong to a common block.  If two partitions have the same side mass,
-- this theorem gives identical edge cuts on every bridge.
theorem bridge_partition_agreement {V : Type} (E : V → V → Prop) (w : V → Nat)
    (s : V → Bool) (u v : V) (k : Nat) (L M : List (List V))
    (hbridge : Bridge E s u v) (huv : s u ≠ s v) (hp : ∀ x, 0 < w x) (hk : 0 < k)
    (hmL : ∀ b ∈ L, mass w b = k) (hcL : ∀ b ∈ L, Connected E b) (hdL : L.flatten.Nodup)
    (hmM : ∀ b ∈ M, mass w b = k) (hcM : ∀ b ∈ M, Connected E b) (hdM : M.flatten.Nodup)
    (hsame : sideMass w s L.flatten = sideMass w s M.flatten) :
    (∃ b ∈ L, u ∈ b ∧ v ∈ b) ↔ (∃ b ∈ M, u ∈ b ∧ v ∈ b) := by
  have hL := bridge_mod_iff E w s u v k L hbridge huv hp hk hmL hcL hdL
  have hM := bridge_mod_iff E w s u v k M hbridge huv hp hk hmM hcM hdM
  rw [hsame,hM] at hL
  classical
  constructor
  · intro hl
    by_cases hm : ∃ b ∈ M, u ∈ b ∧ v ∈ b
    · exact hm
    · exact False.elim (hL.mp hm hl)
  · intro hm
    by_cases hl : ∃ b ∈ L, u ∈ b ∧ v ∈ b
    · exact hl
    · exact False.elim (hL.mpr hl hm)

-- Equality of side masses follows automatically from enumerating the same vertices.
theorem mass_perm {V : Type} (w : V → Nat) {a b : List V} (h : a.Perm b) : mass w a = mass w b := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [mass] at ih ⊢; omega
  | swap x y l => simp [mass]; omega
  | trans _ _ h1 h2 => exact h1.trans h2

def CoBlock {V : Type} (L : List (List V)) (x y : V) : Prop :=
  ∃ b ∈ L, x ∈ b ∧ y ∈ b

theorem block_intersection_eq {V : Type} (L : List (List V)) (hd : L.flatten.Nodup)
    {b c : List V} {x : V} (hb : b ∈ L) (hc : c ∈ L) (hxb : x ∈ b) (hxc : x ∈ c) : b = c := by
  induction L with
  | nil => simp at hb
  | cons a L ih =>
    change (a ++ L.flatten).Nodup at hd
    have ⟨_,hnd,hdis⟩ := List.nodup_append.mp hd
    simp only [List.mem_cons] at hb hc
    rcases hb with rfl | hb <;> rcases hc with rfl | hc
    · rfl
    · exact False.elim (hdis x hxb x (List.mem_flatten.mpr ⟨c,hc,hxc⟩) rfl)
    · exact False.elim (hdis x hxc x (List.mem_flatten.mpr ⟨b,hb,hxb⟩) rfl)
    · exact ih hnd hb hc

theorem coblock_trans {V : Type} {L : List (List V)} (hd : L.flatten.Nodup)
    {x y z : V} (h1 : CoBlock L x y) (h2 : CoBlock L y z) : CoBlock L x z := by
  rcases h1 with ⟨b,hb,hxb,hyb⟩
  rcases h2 with ⟨c,hc,hyc,hzc⟩
  have heq := block_intersection_eq L hd hb hc hyb hyc
  subst c
  exact ⟨b,hb,hxb,hzc⟩

theorem walk_transfer {V : Type} {E : V → V → Prop} {L M : List (List V)}
    (hp : L.flatten.Perm M.flatten) (hd : M.flatten.Nodup)
    (hedge : ∀ x y, E x y → CoBlock L x y → CoBlock M x y)
    {b : List V} (hb : b ∈ L) {x y : V} (h : Walk E b x y) : CoBlock M x y := by
  induction h with
  | nil x hx =>
    have hm : x ∈ M.flatten := hp.mem_iff.mp (List.mem_flatten.mpr ⟨b,hb,hx⟩)
    rcases List.mem_flatten.mp hm with ⟨c,hc,hxc⟩
    exact ⟨c,hc,hxc,hxc⟩
  | @cons x y z hx hxy tail ih =>
    exact coblock_trans hd (hedge x y hxy ⟨b,hb,hx,tail.first_mem⟩) ih

-- Graphs whose every edge admits a single-edge separating cut (in particular,
-- undirected forests).  Two equal-mass connected partitions of the same distinct
-- vertices must induce precisely the same equivalence relation, for all vertices.
theorem forest_partition_unique {V : Type} (E : V → V → Prop) (w : V → Nat)
    (k : Nat) (L M : List (List V))
    (hf : ∀ x y, E x y → ∃ s : V → Bool, Bridge E s x y ∧ s x ≠ s y)
    (hp : ∀ x, 0 < w x) (hk : 0 < k)
    (hmL : ∀ b ∈ L, mass w b = k) (hcL : ∀ b ∈ L, Connected E b) (hdL : L.flatten.Nodup)
    (hmM : ∀ b ∈ M, mass w b = k) (hcM : ∀ b ∈ M, Connected E b)
    (hperm : L.flatten.Perm M.flatten) (x y : V) : CoBlock L x y ↔ CoBlock M x y := by
  have hdM := hperm.nodup hdL
  have he : ∀ x y, E x y → (CoBlock L x y ↔ CoBlock M x y) := by
    intro a b hab
    rcases hf a b hab with ⟨s,hs,hab'⟩
    exact bridge_partition_agreement E w s a b k L M hs hab' hp hk hmL hcL hdL hmM hcM hdM
      (mass_perm (fun x => if s x then w x else 0) hperm)
  constructor
  · rintro ⟨b,hb,hxb,hyb⟩
    exact walk_transfer hperm hdM (fun a c hac h => (he a c hac).mp h) hb (hcL b hb x hxb y hyb)
  · rintro ⟨b,hb,hxb,hyb⟩
    exact walk_transfer hperm.symm hdL (fun a c hac h => (he a c hac).mpr h) hb (hcM b hb x hxb y hyb)

-- Local label descent to a unique root implies connectivity of a block.
theorem Walk.concat {V : Type} {E : V → V → Prop} {b : List V} {x y z : V}
    (h1 : Walk E b x y) (h2 : Walk E b y z) : Walk E b x z := by
  induction h1 with
  | nil _ _ => exact h2
  | cons hx hxy _ ih => exact Walk.cons hx hxy (ih h2)

theorem Walk.reverse {V : Type} {E : V → V → Prop} {b : List V} {x y : V}
    (hs : ∀ a c, E a c → E c a) (h : Walk E b x y) : Walk E b y x := by
  induction h with
  | nil x hx => exact Walk.nil x hx
  | @cons x y z hx hxy tail ih =>
    exact ih.concat (Walk.cons tail.first_mem (hs x y hxy) (Walk.nil x hx))

theorem descending_root_walk {V : Type} (E : V → V → Prop) (b : List V)
    (label : V → Nat) (r : V) (hr : r ∈ b)
    (hdes : ∀ x ∈ b, x ≠ r → ∃ y ∈ b, E x y ∧ label y < label x)
    (x : V) (hx : x ∈ b) : Walk E b x r := by
  have hall : ∀ n : Nat, ∀ x ∈ b, label x = n → Walk E b x r := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro v hv hlabel
      by_cases he : v = r
      · subst v; exact Walk.nil r hr
      · rcases hdes v hv he with ⟨y,hy,hedge,hlt⟩
        exact Walk.cons hv hedge (ih (label y) (by omega) y hy rfl)
  exact hall (label x) x hx rfl

theorem rooted_connected {V : Type} (E : V → V → Prop) (b : List V)
    (label : V → Nat) (r : V) (hr : r ∈ b)
    (hs : ∀ a c, E a c → E c a)
    (hdes : ∀ x ∈ b, x ≠ r → ∃ y ∈ b, E x y ∧ label y < label x) : Connected E b := by
  intro x hx y hy
  exact (descending_root_walk E b label r hr hdes x hx).concat
    ((descending_root_walk E b label r hr hdes y hy).reverse hs)

#print axioms walk_cross
#print axioms cross_iff_endpoints
#print axioms sideMass_noncross
#print axioms sideMass_cross
#print axioms no_cross_mod_zero
#print axioms bridge_mod_iff
#print axioms bridge_partition_agreement
#print axioms forest_partition_unique
#print axioms rooted_connected
end Forest32
