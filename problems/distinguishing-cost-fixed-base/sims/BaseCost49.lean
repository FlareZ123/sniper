import Std

namespace BaseCost49

universe u
variable {X : Type u}

abbrev Perm (X : Type u) := X → X

def IsInj (f : Perm X) : Prop := ∀ ⦃x y⦄, f x = f y → x = y

def Base (G : Perm X → Prop) (B : List X) : Prop :=
  ∀ f g, G f → G g → (∀ x ∈ B, f x = g x) → f = g

def FixesOutside (f : Perm X) (F : List X) : Prop :=
  ∀ x, x ∉ F → f x = x

def Fresh : List (Perm X) → Prop
  | [] => True
  | g :: gs => (∃ x, g x ≠ x ∧ ∀ h ∈ gs, h x = x) ∧ Fresh gs

def words : List (Perm X) → List (Perm X)
  | [] => [id]
  | g :: gs => words gs ++ (words gs).map (fun h => g ∘ h)

theorem words_length (gs : List (Perm X)) : (words gs).length = 2 ^ gs.length := by
  induction gs with
  | nil => rfl
  | cons g gs ih =>
    simp [words, ih, Nat.pow_succ, Nat.mul_two]

theorem words_closed {G : Perm X → Prop} (hid : G id)
    (hmul : ∀ f g, G f → G g → G (f ∘ g))
    {gs : List (Perm X)} (hgs : ∀ g ∈ gs, G g) : ∀ f ∈ words gs, G f := by
  induction gs with
  | nil => simp [words, hid]
  | cons g gs ih =>
    have ht : ∀ h ∈ gs, G h := fun h hh => hgs h (by simp [hh])
    intro f hf
    simp only [words, List.mem_append, List.mem_map] at hf
    rcases hf with hf | ⟨h, hh, rfl⟩
    · exact ih ht f hf
    · exact hmul g h (hgs g (by simp)) (ih ht h hh)

theorem words_fix {gs : List (Perm X)} {x : X}
    (hgs : ∀ g ∈ gs, g x = x) : ∀ f ∈ words gs, f x = x := by
  induction gs with
  | nil => simp [words]
  | cons g gs ih =>
    have ht : ∀ h ∈ gs, h x = x := fun h hh => hgs h (by simp [hh])
    intro f hf
    simp only [words, List.mem_append, List.mem_map] at hf
    rcases hf with hf | ⟨h, hh, rfl⟩
    · exact ih ht f hf
    · simp [Function.comp_apply, ih ht h hh, hgs g (by simp)]

theorem words_inj {gs : List (Perm X)} (hgs : ∀ g ∈ gs, IsInj g) :
    ∀ f ∈ words gs, IsInj f := by
  apply words_closed (G := IsInj)
  · intro x y he; exact he
  · intro f g hf hg x y h
    exact hg (hf h)
  · exact hgs

theorem words_nodup {gs : List (Perm X)} (hgs : ∀ g ∈ gs, IsInj g)
    (hfresh : Fresh gs) : (words gs).Nodup := by
  induction gs with
  | nil => simp [words]
  | cons g gs ih =>
    obtain ⟨⟨x, hmove, hfix⟩, htail⟩ := hfresh
    have hg : IsInj g := hgs g (by simp)
    have hn := ih (fun h hh => hgs h (by simp [hh])) htail
    rw [words, List.nodup_append]
    refine ⟨hn, ?_, ?_⟩
    · rw [List.Nodup, List.pairwise_map]
      apply List.Pairwise.imp _ hn
      intro f h hne heq
      apply hne
      funext y
      exact hg (congrFun heq y)
    · intro f hf q hq heq
      obtain ⟨h, hh, rfl⟩ := List.mem_map.mp hq
      have he := congrFun heq x
      simp only [Function.comp_apply, words_fix hfix f hf, words_fix hfix h hh] at he
      exact hmove he.symm

theorem maps_support {F : List X} {f : Perm X} (hinj : IsInj f)
    (hfix : FixesOutside f F) : ∀ x ∈ F, f x ∈ F := by
  intro x hx
  classical
  by_cases hn : f x ∈ F
  · exact hn
  · have hy : f (f x) = f x := hfix (f x) hn
    have hxy : f x = x := hinj hy
    apply False.elim
    apply hn
    rw [hxy]
    exact hx

/-- All length-k words over a list alphabet. -/
def tuples (F : List X) : Nat → List (List X)
  | 0 => [[]]
  | k+1 => F.flatMap (fun x => (tuples F k).map (List.cons x))

theorem sum_const (l : List X) (n : Nat) : (l.map (fun _ => n)).sum = l.length * n := by
  induction l with
  | nil => simp
  | cons x l ih => simp [ih, Nat.succ_mul, Nat.add_comm]

theorem tuples_length (F : List X) (k : Nat) : (tuples F k).length = F.length ^ k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [tuples, List.length_flatMap, Nat.pow_succ, Nat.mul_comm]
    simp only [List.length_map, ih]
    exact sum_const F (F.length ^ k)

theorem map_mem_tuples (B F : List X) (f : Perm X)
    (hmap : ∀ x ∈ B, f x ∈ F) : B.map f ∈ tuples F B.length := by
  induction B with
  | nil => simp [tuples]
  | cons x B ih =>
    apply List.mem_flatMap.mpr
    refine ⟨f x, hmap x (by simp), ?_⟩
    apply List.mem_map.mpr
    refine ⟨B.map f, ih (fun y hy => hmap y (by simp [hy])), rfl⟩

theorem nodup_map_on {A C : Type u} {l : List A} {f : A → C}
    (hn : l.Nodup) (hi : ∀ a ∈ l, ∀ b ∈ l, f a = f b → a = b) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at hn
    simp only [List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨b, hb, he⟩ := List.mem_map.mp hm
      have hab := hi b (by simp [hb]) a (by simp) he
      exact hn.1 (hab ▸ hb)
    · exact ih hn.2 (fun a ha b hb he => hi a (by simp [ha]) b (by simp [hb]) he)

/-- Binary choices of fresh-support permutations inject into base images.
    No finiteness of the ambient action or abstract group enumeration is needed. -/
theorem fresh_support_bound [DecidableEq X] {G : Perm X → Prop} {B F : List X}
    (hbase : Base G B) (hid : G id)
    (hmul : ∀ f g, G f → G g → G (f ∘ g))
    {gs : List (Perm X)} (hgs : ∀ g ∈ gs, G g)
    (hinj : ∀ g ∈ gs, IsInj g) (hfresh : Fresh gs)
    (hsupp : ∀ g ∈ gs, FixesOutside g F) :
    2 ^ gs.length ≤ F.length ^ (B.filter (fun x => decide (x ∈ F))).length := by
  let B' := B.filter (fun x => decide (x ∈ F))
  have hmem : ∀ x, x ∈ B' ↔ x ∈ B ∧ x ∈ F := by
    intro x; simp [B']
  have hfix : ∀ f ∈ words gs, FixesOutside f F := by
    intro f hf x hx
    exact words_fix (fun g hg => hsupp g hg x hx) f hf
  have hcl := words_closed hid hmul hgs
  let eval := fun (f : Perm X) => B'.map f
  have hnd : ((words gs).map eval).Nodup := by
    apply nodup_map_on (words_nodup hinj hfresh)
    intro f hf g hg he
    apply hbase f g (hcl f hf) (hcl g hg)
    intro x hx
    by_cases h : x ∈ F
    · exact (List.map_inj_left.mp he) x ((hmem x).mpr ⟨hx,h⟩)
    · rw [hfix f hf x h, hfix g hg x h]
  have hsub : (words gs).map eval ⊆ tuples F B'.length := by
    intro v hv
    obtain ⟨f, hf, rfl⟩ := List.mem_map.mp hv
    apply map_mem_tuples
    intro x hx
    exact maps_support (words_inj hinj f hf) (hfix f hf) x ((hmem x).mp hx).2
  have hle := hnd.length_le_of_subset hsub
  simpa [eval, words_length, tuples_length, B'] using hle

/-- A new generator must move at least one and at most M previously fixed points.
    D lists exactly those new points, without repetitions. -/
inductive Chain (G : Perm X → Prop) (M : Nat) : List (Perm X) → List X → Prop
  | nil : Chain G M [] []
  | step {gs F g D} : Chain G M gs F → G g → D ≠ [] → D.Nodup → D.length ≤ M →
      (∀ x, x ∈ D ↔ x ∉ F ∧ g x ≠ x) → Chain G M (g :: gs) (D ++ F)

theorem chain_members {G : Perm X → Prop} {M : Nat} {gs F}
    (hc : Chain G M gs F) : ∀ g ∈ gs, G g := by
  induction hc with
  | nil => simp
  | step hc hg hne hnd hlen hd ih =>
    intro f hf
    rcases List.mem_cons.mp hf with he | ht
    · exact he ▸ hg
    · exact ih f ht

theorem chain_support {G : Perm X → Prop} {M : Nat} {gs F}
    (hc : Chain G M gs F) : ∀ x, x ∈ F ↔ ∃ g ∈ gs, g x ≠ x := by
  induction hc with
  | nil => simp
  | @step gs F g D hc hg hne hnd hlen hd ih =>
    intro x
    rw [List.mem_append, hd, ih]
    constructor
    · rintro (⟨_, hm⟩ | ⟨f, hf, hm⟩)
      · exact ⟨g, by simp, hm⟩
      · exact ⟨f, by simp [hf], hm⟩
    · rintro ⟨f, hf, hm⟩
      rcases List.mem_cons.mp hf with he | ht
      · subst f
        classical
        by_cases hx : x ∈ F
        · exact Or.inr ((ih x).mp hx)
        · exact Or.inl ⟨fun he => hx ((ih x).mpr he), hm⟩
      · exact Or.inr ⟨f, ht, hm⟩

theorem chain_fresh {G : Perm X → Prop} {M : Nat} {gs F}
    (hc : Chain G M gs F) : Fresh gs := by
  induction hc with
  | nil => trivial
  | @step gs F g D hc hg hne hnd hlen hd ih =>
    cases D with
    | nil => contradiction
    | cons x D =>
      have hx := (hd x).mp (by simp)
      refine ⟨⟨x, hx.2, ?_⟩, ih⟩
      intro f hf
      classical
      by_cases he : f x = x
      · exact he
      · exact False.elim (hx.1 ((chain_support hc x).mpr ⟨f, hf, he⟩))

theorem chain_length {G : Perm X → Prop} {M : Nat} {gs F}
    (hc : Chain G M gs F) : F.length ≤ gs.length * M := by
  induction hc with
  | nil => simp
  | step hc hg hne hnd hlen hd ih =>
    simp only [List.length_append, List.length_cons, Nat.succ_mul]
    omega

theorem chain_nodup {G : Perm X → Prop} {M : Nat} {gs F}
    (hc : Chain G M gs F) : F.Nodup := by
  induction hc with
  | nil => simp
  | step hc hg hne hnd hlen hd ih =>
    rw [List.nodup_append]
    refine ⟨hnd, ih, ?_⟩
    intro x hx y hy he
    exact ((hd x).mp hx).1 (he ▸ hy)

theorem chain_count [DecidableEq X] {G : Perm X → Prop} {B : List X} {M : Nat} {gs F}
    (hc : Chain G M gs F) (hbase : Base G B) (hid : G id)
    (hmul : ∀ f g, G f → G g → G (f ∘ g)) (hinj : ∀ g, G g → IsInj g) :
    F ≠ [] → 2 ^ gs.length ≤ (gs.length * M) ^ B.length := by
  intro hF
  have h := fresh_support_bound hbase hid hmul (chain_members hc)
    (fun g hg => hinj g (chain_members hc g hg)) (chain_fresh hc)
    (fun g hg x hx => by
      classical
      by_cases he : g x = x
      · exact he
      · exact False.elim (hx ((chain_support hc x).mpr ⟨g, hg, he⟩)))
  have hf : (B.filter (fun x => decide (x ∈ F))).length ≤ B.length := List.length_filter_le ..
  have hp : 0 < F.length := List.length_pos_iff.mpr hF
  exact Nat.le_trans h (Nat.le_trans (Nat.pow_le_pow_right hp hf)
    (Nat.pow_le_pow_left (chain_length hc) _))

/-- The arithmetic cutoff used in the paper. -/
theorem exponential_cutoff {b M k : Nat} (hb : 0 < b) (hk : 0 < k)
    (hM : 2 * b * M ≤ 2 ^ k) :
    (4 * b * k * M) ^ b < 2 ^ (4 * b * k) := by
  have h2k : 2 * k ≤ 2 ^ (k + 1) := by
    rw [Nat.pow_succ]
    have h := Nat.lt_two_pow_self (n := k)
    omega
  have hmul := Nat.mul_le_mul hM h2k
  have h1 : 4 * b * k * M ≤ 2 ^ (k + (k + 1)) := by
    rw [Nat.pow_add]
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hmul
  have h2 : k + (k + 1) < 4 * k := by omega
  have h3 := Nat.lt_of_le_of_lt h1 (Nat.pow_lt_pow_right (by decide : 1 < 2) h2)
  have h4 := Nat.pow_lt_pow_left (n := b) h3 (by omega)
  rw [← Nat.pow_mul] at h4
  simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h4

theorem chain_cutoff [DecidableEq X] {G : Perm X → Prop} {B : List X} {M k : Nat} {gs F}
    (hc : Chain G M gs F) (hbase : Base G B) (hid : G id)
    (hmul : ∀ f g, G f → G g → G (f ∘ g)) (hinj : ∀ g, G g → IsInj g)
    (hb : 0 < B.length) (hk : 0 < k) (hM : 2 * B.length * M ≤ 2 ^ k) :
    gs.length < 4 * B.length * k := by
  induction hc with
  | nil => simp; exact Nat.mul_pos (Nat.mul_pos (by decide) hb) hk
  | @step gs F g D hc hg hne hnd hlen hd ih =>
    have hcount := chain_count (Chain.step hc hg hne hnd hlen hd) hbase hid hmul hinj (by simp [hne])
    have hcut := exponential_cutoff hb hk hM
    simp only [List.length_cons] at hcount ⊢
    have hle : gs.length + 1 ≤ 4 * B.length * k := by omega
    by_cases he : gs.length + 1 = 4 * B.length * k
    · rw [he] at hcount
      omega
    · omega

/-- Appending another admissible chain, skipping steps that add no new support,
    yields a chain covering both supports. -/
theorem chain_absorb [DecidableEq X] {G : Perm X → Prop} {M : Nat} {gs1 F1 gs2 F2}
    (hc1 : Chain G M gs1 F1) (hc2 : Chain G M gs2 F2) :
    ∃ gs F, Chain G M gs F ∧ gs1.length ≤ gs.length ∧ F1 ⊆ F ∧ F2 ⊆ F ∧
      (gs.length = gs1.length → F ⊆ F1) := by
  induction hc2 with
  | nil => exact ⟨gs1, F1, hc1, Nat.le_refl _, fun _ h => h, by simp, fun _ _ h => h⟩
  | @step gs2 F2 g D hc2 hg hne hnd hlen hd ih =>
    obtain ⟨gs, F, hc, hlen', hF1, hF2, heq⟩ := ih
    let D' := D.filter (fun x => decide (x ∉ F))
    have hd' : ∀ x, x ∈ D' ↔ x ∉ F ∧ g x ≠ x := by
      intro x
      simp only [D', List.mem_filter, decide_eq_true_eq, hd]
      constructor
      · exact fun h => ⟨h.2, h.1.2⟩
      · exact fun h => ⟨⟨fun hx => h.1 (hF2 hx), h.2⟩, h.1⟩
    by_cases hz : D' = []
    · refine ⟨gs, F, hc, hlen', hF1, ?_, heq⟩
      intro x hx
      rcases List.mem_append.mp hx with hx | hx
      · by_cases hf : x ∈ F
        · exact hf
        · have hh : x ∈ D' := (hd' x).mpr ⟨hf, ((hd x).mp hx).2⟩
          simp [hz] at hh
      · exact hF2 hx
    · have hnd' : D'.Nodup := hnd.sublist (List.filter_sublist ..)
      have hlen'' : D'.length ≤ M := Nat.le_trans (List.length_filter_le ..) hlen
      refine ⟨g :: gs, D' ++ F, Chain.step hc hg hz hnd' hlen'' hd', ?_, ?_, ?_, ?_⟩
      · simp; omega
      · intro x hx; exact List.mem_append_right _ (hF1 hx)
      · intro x hx
        rcases List.mem_append.mp hx with hx | hx
        · by_cases hf : x ∈ F
          · exact List.mem_append_right _ hf
          · exact List.mem_append_left _ ((hd' x).mpr ⟨hf, ((hd x).mp hx).2⟩)
        · exact List.mem_append_right _ (hF2 hx)
      · intro hh; simp at hh; omega

def conj (p q g : Perm X) : Perm X := p ∘ g ∘ q

theorem mem_map_bij {p q : Perm X} (hp : ∀ x, p (q x) = x) (hq : ∀ x, q (p x) = x)
    {F : List X} {x : X} : x ∈ F.map p ↔ q x ∈ F := by
  constructor
  · intro hx
    obtain ⟨y, hy, he⟩ := List.mem_map.mp hx
    rw [← he, hq]; exact hy
  · intro hx; exact List.mem_map.mpr ⟨q x, hx, hp x⟩

theorem conj_moves {p q g : Perm X} (hp : ∀ x, p (q x) = x) (hq : ∀ x, q (p x) = x)
    (x : X) : conj p q g x ≠ x ↔ g (q x) ≠ q x := by
  constructor
  · intro h he
    apply h; simp [conj, Function.comp_apply, he, hp]
  · intro h he
    apply h
    have hh := congrArg q he
    simpa [conj, Function.comp_apply, hq] using hh

theorem chain_conj {G : Perm X → Prop} {M : Nat} {gs F} (hc : Chain G M gs F)
    {p q : Perm X} (hp : ∀ x, p (q x) = x) (hq : ∀ x, q (p x) = x)
    (hconj : ∀ g, G g → G (conj p q g)) : Chain G M (gs.map (conj p q)) (F.map p) := by
  induction hc with
  | nil => exact Chain.nil
  | @step gs F g D hc hg hne hnd hlen hd ih =>
    rw [List.map_cons, List.map_append]
    apply Chain.step ih (hconj g hg)
    · simpa using hne
    · apply nodup_map_on hnd
      intro a _ b _ he
      have hh := congrArg q he
      simpa [hq] using hh
    · simpa using hlen
    · intro x
      rw [mem_map_bij hp hq, hd, mem_map_bij hp hq, conj_moves hp hq]

/-- Bounded nonempty predicates on naturals attain their maximum. -/
theorem max_nat_pred (P : Nat → Prop) (h0 : P 0) (N : Nat)
    (hbound : ∀ n, P n → n ≤ N) : ∃ n, P n ∧ ∀ m, P m → m ≤ n := by
  classical
  induction N with
  | zero => exact ⟨0, h0, hbound⟩
  | succ N ih =>
    by_cases h : P (N+1)
    · exact ⟨N+1, h, hbound⟩
    · apply ih
      intro n hn
      have hle := hbound n hn
      have hne : n ≠ N+1 := fun he => h (he ▸ hn)
      omega

theorem maximal_chain_absorbs [DecidableEq X] {G : Perm X → Prop} {M : Nat} {gs F}
    (hc : Chain G M gs F) (hmax : ∀ gs' F', Chain G M gs' F' → gs'.length ≤ gs.length)
    {hs E} (he : Chain G M hs E) : E ⊆ F := by
  obtain ⟨gs', F', hc', hlen, _, hE, hback⟩ := chain_absorb hc he
  have h := hmax gs' F' hc'
  have heq : gs'.length = gs.length := by omega
  intro x hx
  exact hback heq (hE hx)

/-- Exact invariant small-motion saturation, valid even on an infinite set.
    A finite base is expressed as injectivity of restrictions to a base list.
    The final clause uses an exact duplicate-free list of newly moved points. -/
theorem invariant_saturation [DecidableEq X] {G : Perm X → Prop} {B : List X}
    (hbase : Base G B) (hid : G id)
    (hmul : ∀ f g, G f → G g → G (f ∘ g)) (hinj : ∀ g, G g → IsInj g)
    (hinv : ∀ p, G p → ∃ q, G q ∧ (∀ x, p (q x) = x) ∧ (∀ x, q (p x) = x))
    {M k : Nat} (hb : 0 < B.length) (hk : 0 < k) (hM : 2 * B.length * M ≤ 2 ^ k) :
    ∃ F : List X, F.Nodup ∧ F.length ≤ (4 * B.length * k - 1) * M ∧
      (∀ p, G p → ∀ x, x ∈ F ↔ p x ∈ F) ∧
      (∀ g D, G g → D.Nodup → D.length ≤ M →
        (∀ x, x ∈ D ↔ x ∉ F ∧ g x ≠ x) → D = []) ∧
      (∀ hs E, Chain G M hs E → E ⊆ F) := by
  let P := fun n => ∃ gs F, Chain G M gs F ∧ gs.length = n
  have hbound : ∀ n, P n → n ≤ 4 * B.length * k - 1 := by
    intro n hn
    obtain ⟨gs, F, hc, heq⟩ := hn
    have h := chain_cutoff hc hbase hid hmul hinj hb hk hM
    omega
  obtain ⟨n, hn, hmax⟩ := max_nat_pred P ⟨[], [], Chain.nil, rfl⟩ _ hbound
  obtain ⟨gs, F, hc, heq⟩ := hn
  have hm : ∀ gs' F', Chain G M gs' F' → gs'.length ≤ gs.length := by
    intro gs' F' hc'
    rw [heq]
    exact hmax gs'.length ⟨gs',F',hc',rfl⟩
  have habs : ∀ hs E, Chain G M hs E → E ⊆ F := fun _ _ he => maximal_chain_absorbs hc hm he
  have hsize := chain_length hc
  have hlen := chain_cutoff hc hbase hid hmul hinj hb hk hM
  refine ⟨F, chain_nodup hc, Nat.le_trans hsize (Nat.mul_le_mul_right M (by omega)), ?_, ?_, habs⟩
  · intro p hp x
    obtain ⟨q, hq, hpq, hqp⟩ := hinv p hp
    have hpc : ∀ g, G g → G (conj p q g) := fun g hg => hmul p (g ∘ q) hp (hmul g q hg hq)
    have hqc : ∀ g, G g → G (conj q p g) := fun g hg => hmul q (g ∘ p) hq (hmul g p hg hp)
    have h1 := habs _ _ (chain_conj hc hpq hqp hpc)
    have h2 := habs _ _ (chain_conj hc hqp hpq hqc)
    constructor
    · intro hx; exact h1 (List.mem_map.mpr ⟨x,hx,rfl⟩)
    · intro hx
      have hy := h2 (List.mem_map.mpr ⟨p x,hx,rfl⟩)
      simpa [hqp] using hy
  · intro g D hg hd hl hD
    by_cases hz : D = []
    · exact hz
    · have hh := hm _ _ (Chain.step hc hg hz hd hl hD)
      simp at hh
      omega

#print axioms fresh_support_bound
#print axioms chain_cutoff
#print axioms invariant_saturation

end BaseCost49
