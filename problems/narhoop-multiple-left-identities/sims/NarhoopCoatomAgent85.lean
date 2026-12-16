import Std

namespace NarhoopCoatomAgent85

universe u

structure OrderData (α : Type u) where
  le : α → α → Prop
  refl : ∀ a, le a a
  trans : ∀ {a b c}, le a b → le b c → le a c
  antisymm : ∀ {a b}, le a b → le b a → a = b
  bot : α
  top : α
  bot_le : ∀ a, le bot a
  le_top : ∀ a, le a top
  sup : α → α → α
  le_sup_left : ∀ a b, le a (sup a b)
  le_sup_right : ∀ a b, le b (sup a b)
  sup_le : ∀ {a b c}, le a c → le b c → le (sup a b) c

variable {α : Type u} (D : OrderData α)

def Lt (a b : α) : Prop := D.le a b ∧ a ≠ b

def Coatom (a : α) : Prop := a ≠ D.top ∧ ∀ b, D.le a b → b ≠ D.top → b = a

def JoinIrred (a : α) : Prop := a ≠ D.bot ∧ ∀ b c, D.sup b c = a → b = a ∨ c = a

def foldSup : List α → α
  | [] => D.bot
  | a :: l => D.sup a (foldSup l)

theorem foldSup_le {l : List α} {x : α} (h : ∀ y ∈ l, D.le y x) : D.le (foldSup D l) x := by
  induction l with
  | nil => exact D.bot_le x
  | cons a l ih =>
    exact D.sup_le (h a (by simp)) (ih (fun y hy => h y (by simp [hy])))

theorem foldSup_append (l m : List α) : foldSup D (l ++ m) = D.sup (foldSup D l) (foldSup D m) := by
  induction l with
  | nil =>
    apply D.antisymm
    · exact D.le_sup_right _ _
    · exact D.sup_le (D.bot_le _) (D.refl _)
  | cons a l ih =>
    simp only [List.cons_append, foldSup, ih]
    apply D.antisymm
    · apply D.sup_le
      · exact D.trans (D.le_sup_left _ _) (D.le_sup_left _ _)
      · apply D.sup_le
        · exact D.trans (D.le_sup_right _ _) (D.le_sup_left _ _)
        · exact D.le_sup_right _ _
    · apply D.sup_le
      · apply D.sup_le
        · exact D.le_sup_left _ _
        · exact D.trans (D.le_sup_left _ _) (D.le_sup_right _ _)
      · exact D.trans (D.le_sup_right _ _) (D.le_sup_right _ _)

inductive ChainAt : Nat → α → Prop
  | zero (x : α) : ChainAt 0 x
  | step {n : Nat} {x y : α} : ChainAt n x → Lt D x y → ChainAt (n+1) y

theorem exists_max_bounded (P : Nat → Prop) (N : Nat) (hne : ∃ n, P n)
    (hb : ∀ n, P n → n ≤ N) : ∃ n, P n ∧ ∀ m, P m → m ≤ n := by
  classical
  induction N with
  | zero =>
    obtain ⟨n, hn⟩ := hne
    exact ⟨n, hn, fun m hm => by have h1 := hb n hn; have h2 := hb m hm; omega⟩
  | succ N ih =>
    by_cases h : P (N+1)
    · exact ⟨N+1, h, hb⟩
    · apply ih
      intro n hn
      have hh := hb n hn
      have hne' : n ≠ N+1 := fun e => h (e ▸ hn)
      omega

variable (H : Nat) (bound : ∀ n x, ChainAt D n x → n ≤ H)

noncomputable def rank (x : α) : Nat := Classical.choose
  (exists_max_bounded (fun n => ChainAt D n x) H ⟨0, ChainAt.zero x⟩ (fun n hn => bound n x hn))

theorem rank_chain (x : α) : ChainAt D (rank D H bound x) x :=
  (Classical.choose_spec (exists_max_bounded (fun n => ChainAt D n x) H
    ⟨0, ChainAt.zero x⟩ (fun n hn => bound n x hn))).1

theorem chain_le_rank {n : Nat} {x : α} (hn : ChainAt D n x) : n ≤ rank D H bound x :=
  (Classical.choose_spec (exists_max_bounded (fun n => ChainAt D n x) H
    ⟨0, ChainAt.zero x⟩ (fun n hn => bound n x hn))).2 n hn

theorem rank_bound (x : α) : rank D H bound x ≤ H := bound _ _ (rank_chain D H bound x)

theorem rank_strict {x y : α} (h : Lt D x y) : rank D H bound x < rank D H bound y := by
  have hh := chain_le_rank D H bound (ChainAt.step (rank_chain D H bound x) h)
  omega

theorem rank_mono {x y : α} (h : D.le x y) : rank D H bound x ≤ rank D H bound y := by
  classical
  by_cases e : x = y
  · simp [e]
  · exact Nat.le_of_lt (rank_strict D H bound ⟨h,e⟩)

theorem chain_map (g : α → α) (mono : ∀ {a b}, D.le a b → D.le (g a) (g b))
    (inj : Function.Injective g) {n : Nat} {x : α} (h : ChainAt D n x) : ChainAt D n (g x) := by
  induction h with
  | zero x => exact ChainAt.zero (g x)
  | step h hlt ih => exact ChainAt.step ih ⟨mono hlt.1, fun e => hlt.2 (inj e)⟩

theorem rank_embedding (g : α → α) (mono : ∀ {a b}, D.le a b → D.le (g a) (g b))
    (inj : Function.Injective g) (x : α) : rank D H bound x ≤ rank D H bound (g x) :=
  chain_le_rank D H bound (chain_map D g mono inj (rank_chain D H bound x))

include H bound in
theorem exists_coatom_above {x : α} (hx : x ≠ D.top) : ∃ c, Coatom D c ∧ D.le x c := by
  obtain ⟨n, ⟨c, hc, hxc, hcr⟩, hn⟩ := exists_max_bounded
    (fun n => ∃ c, c ≠ D.top ∧ D.le x c ∧ rank D H bound c = n) H
    ⟨rank D H bound x, x, hx, D.refl x, rfl⟩
    (fun n ⟨c, _, _, h⟩ => h ▸ rank_bound D H bound c)
  refine ⟨c, ⟨hc, ?_⟩, hxc⟩
  intro b hcb hb
  apply Classical.byContradiction
  intro hne
  have hlt := rank_strict D H bound ⟨hcb, fun e => hne e.symm⟩
  have hle := hn (rank D H bound b) ⟨b, hb, D.trans hxc hcb, rfl⟩
  omega

include H bound in
theorem irreducible_decomposition (x : α) : ∃ l : List α,
    (∀ y ∈ l, JoinIrred D y) ∧ foldSup D l = x := by
  classical
  generalize he : rank D H bound x = n
  induction n using Nat.strongRecOn generalizing x with
  | ind n ih =>
    by_cases hx : x = D.bot
    · exact ⟨[], by simp, hx.symm⟩
    by_cases hj : JoinIrred D x
    · refine ⟨[x], ?_, ?_⟩
      · intro y hy
        simp at hy
        simpa [hy] using hj
      · simp only [foldSup]
        exact D.antisymm (D.sup_le (D.refl _) (D.bot_le _)) (D.le_sup_left _ _)
    have hex : ∃ a b, D.sup a b = x ∧ a ≠ x ∧ b ≠ x := by
      apply Classical.byContradiction
      intro hn
      apply hj
      refine ⟨hx, ?_⟩
      intro a b hab
      by_cases ha : a = x
      · exact Or.inl ha
      by_cases hb : b = x
      · exact Or.inr hb
      exact False.elim (hn ⟨a,b,hab,ha,hb⟩)
    obtain ⟨a,b,hab,ha,hb⟩ := hex
    have hax : Lt D a x := ⟨hab ▸ D.le_sup_left a b, ha⟩
    have hbx : Lt D b x := ⟨hab ▸ D.le_sup_right a b, hb⟩
    have har : rank D H bound a < n := he ▸ rank_strict D H bound hax
    have hbr : rank D H bound b < n := he ▸ rank_strict D H bound hbx
    obtain ⟨l, hl, hla⟩ := ih _ har a rfl
    obtain ⟨m, hm, hmb⟩ := ih _ hbr b rfl
    refine ⟨l++m, ?_, ?_⟩
    · intro y hy
      rcases List.mem_append.mp hy with hy|hy
      · exact hl y hy
      · exact hm y hy
    · rw [foldSup_append, hla, hmb, hab]

-- A finite cover suffices for surjectivity of an injective self-map.
theorem nodup_cover (l : List α) : ∃ k : List α, k.Nodup ∧ ∀ x, x ∈ k ↔ x ∈ l := by
  classical
  induction l with
  | nil => exact ⟨[], by simp, fun x => Iff.rfl⟩
  | cons a l ih =>
    obtain ⟨k, hk, hkl⟩ := ih
    by_cases ha : a ∈ k
    · refine ⟨k,hk,?_⟩
      intro x
      rw [List.mem_cons]
      constructor
      · exact fun h => Or.inr ((hkl x).mp h)
      · intro h
        rcases h with h|h
        · simpa [h] using ha
        · exact (hkl x).mpr h
    · refine ⟨a::k, List.nodup_cons.mpr ⟨ha,hk⟩,?_⟩
      intro x
      simp [hkl x]

theorem finite_self_surjective (S : α → Prop) (f : α → α)
    (inj : Function.Injective f) (closed : ∀ x, S x → S (f x))
    (l : List α) (cover : ∀ x, S x → x ∈ l) :
    ∀ x, S x → ∃ y, S y ∧ f y = x := by
  classical
  let l' := l.filter (fun x => decide (S x))
  obtain ⟨k, hk, hkl⟩ := nodup_cover l'
  have exactMem : ∀ x, x ∈ k ↔ S x := by
    intro x
    rw [hkl x]
    simp only [l', List.mem_filter, decide_eq_true_eq]
    exact ⟨fun h => h.2, fun h => ⟨cover x h,h⟩⟩
  have hmap : (k.map f).Nodup := by
    rw [List.Nodup, List.pairwise_map]
    exact List.Pairwise.imp (fun h e => h (inj e)) hk
  intro x hx
  by_cases hm : x ∈ k.map f
  · obtain ⟨y,hy,he⟩ := List.mem_map.mp hm
    exact ⟨y,(exactMem y).mp hy,he⟩
  · have hnodup : (x :: k.map f).Nodup := List.nodup_cons.mpr ⟨hm,hmap⟩
    have hsub : (x :: k.map f) ⊆ k := by
      intro y hy
      apply (exactMem y).mpr
      rcases List.mem_cons.mp hy with he|hy
      · exact he.symm ▸ hx
      · obtain ⟨z,hz,he⟩ := List.mem_map.mp hy
        exact he ▸ closed z ((exactMem z).mp hz)
    have hlen := hnodup.length_le_of_subset hsub
    simp at hlen
    omega

structure NarhoopData where
  mul : α → α → α
  div : α → α → α
  adj : ∀ x y z, D.le (mul x y) z ↔ D.le x (div z y)
  unit : ∀ y, mul D.top y = y
  topDivide : ∀ z, mul (div z D.top) D.top = z
  second : ∀ x {y z}, D.le y z → D.le (mul x y) (mul x z)

variable (A : NarhoopData D)

def g (x : α) : α := A.div x D.top

def f (x : α) : α := A.mul x D.top

theorem fg (x : α) : f D A (g D A x) = x := A.topDivide x

theorem g_inj : Function.Injective (g D A) := fun _ _ h => by
  simpa only [fg D A] using congrArg (f D A) h

theorem g_mono {x y : α} (h : D.le x y) : D.le (g D A x) (g D A y) :=
  (A.adj _ _ _).mp (by
    change D.le (f D A (g D A x)) y
    simpa only [fg D A] using h)

theorem g_reflect {x y : α} (h : D.le (g D A x) (g D A y)) : D.le x y := by
  have hh := (A.adj (g D A x) D.top y).mpr h
  change D.le (f D A (g D A x)) y at hh
  simpa only [fg D A] using hh

theorem g_proper {x : α} (h : x ≠ D.top) : g D A x ≠ D.top := by
  intro he
  have hh := fg D A x
  rw [he, f, A.unit] at hh
  exact h hh.symm

theorem mul_first_mono {x x' y : α} (h : D.le x x') : D.le (A.mul x y) (A.mul x' y) :=
  (A.adj _ _ _).mpr (D.trans h ((A.adj _ _ _).mp (D.refl _)))

theorem mul_le_right (x y : α) : D.le (A.mul x y) y := by
  simpa only [A.unit] using mul_first_mono D A (y:=y) (D.le_top x)

theorem mul_sup (x x' y : α) : A.mul (D.sup x x') y = D.sup (A.mul x y) (A.mul x' y) := by
  apply D.antisymm
  · apply (A.adj _ _ _).mpr
    exact D.sup_le ((A.adj _ _ _).mp (D.le_sup_left _ _)) ((A.adj _ _ _).mp (D.le_sup_right _ _))
  · exact D.sup_le (mul_first_mono D A (D.le_sup_left _ _)) (mul_first_mono D A (D.le_sup_right _ _))

theorem distinct_coatom_sup {c d : α} (hc : Coatom D c) (hd : Coatom D d) (hne : c ≠ d) : D.sup c d = D.top := by
  apply Classical.byContradiction
  intro hs
  have h1 := hc.2 _ (D.le_sup_left c d) hs
  have h2 := hd.2 _ (D.le_sup_right c d) hs
  exact hne (h1.symm.trans h2)

-- The key two-coatom obstruction uses only right join preservation
-- and second-coordinate monotonicity, not a second residual.
theorem missing_two_impossible {j c d : α} (hj : JoinIrred D j)
    (hc : Coatom D (g D A c)) (hd : Coatom D (g D A d))
    (hne : c ≠ d) (h1 : ¬ D.le j c) (h2 : ¬ D.le j d) : False := by
  have hs := distinct_coatom_sup D hc hd (fun e => hne (g_inj D A e))
  have he := mul_sup D A (g D A c) (g D A d) j
  rw [hs, A.unit] at he
  have hjc : D.le (A.mul (g D A c) j) c := by
    have hh := A.second (g D A c) (D.le_top j)
    change D.le (A.mul (g D A c) j) (f D A (g D A c)) at hh
    simpa only [fg D A] using hh
  have hjd : D.le (A.mul (g D A d) j) d := by
    have hh := A.second (g D A d) (D.le_top j)
    change D.le (A.mul (g D A d) j) (f D A (g D A d)) at hh
    simpa only [fg D A] using hh
  rcases hj.2 _ _ he.symm with h|h
  · exact h1 (h ▸ hjc)
  · exact h2 (h ▸ hjd)

-- Any family of coatoms whose g-images are coatoms is covered by one
-- representative per irreducible in a finite decomposition of top.
include H bound in
theorem coatom_family_cover (S : α → Prop) (hS : ∀ x, S x → Coatom D x)
    (hgS : ∀ x, S x → Coatom D (g D A x)) : ∃ l : List α, ∀ x, S x → x ∈ l := by
  classical
  obtain ⟨js,hjs,htop⟩ := irreducible_decomposition D H bound D.top
  let pick (j : α) := if he : ∃ c, S c ∧ ¬ D.le j c then Classical.choose he else D.top
  refine ⟨js.map pick, ?_⟩
  intro c hc
  have hex : ∃ j, j ∈ js ∧ ¬ D.le j c := by
    apply Classical.byContradiction
    intro hn
    have hall : ∀ j ∈ js, D.le j c := by
      intro j hj
      apply Classical.byContradiction
      intro hnot
      exact hn ⟨j,hj,hnot⟩
    have htc := foldSup_le D hall
    rw [htop] at htc
    exact (hS c hc).1 (D.antisymm (D.le_top c) htc)
  obtain ⟨j,hj,hjc⟩ := hex
  have he : ∃ d, S d ∧ ¬ D.le j d := ⟨c,hc,hjc⟩
  have hp := Classical.choose_spec he
  have eq : Classical.choose he = c := by
    apply Classical.byContradiction
    intro hn
    exact missing_two_impossible D A (hjs j hj) (hgS _ hp.1) (hgS c hc) hn hp.2 hjc
  exact List.mem_map.mpr ⟨j,hj,by simp [pick,he,eq]⟩

-- Descend in coatom height, using finite self-map surjectivity at each level.
theorem coatom_permutation_above (k : Nat) :
    ∀ c, Coatom D c → H - rank D H bound c < k →
      Coatom D (g D A c) ∧ rank D H bound (g D A c) = rank D H bound c ∧
      ∃ d, Coatom D d ∧ rank D H bound d = rank D H bound c ∧ g D A d = c := by
  induction k with
  | zero => intro c hc h; omega
  | succ k ih =>
    let S (c : α) := Coatom D c ∧ H - rank D H bound c = k
    have higher : ∀ c, Coatom D c → H - rank D H bound c < k →
        Coatom D (g D A c) ∧ rank D H bound (g D A c) = rank D H bound c ∧
        ∃ d, Coatom D d ∧ rank D H bound d = rank D H bound c ∧ g D A d = c := ih
    have closed : ∀ c, S c → S (g D A c) := by
      intro c hc
      obtain ⟨d,hd,hgd⟩ := exists_coatom_above D H bound (g_proper D A hc.1.1)
      have hr1 := rank_embedding D H bound (g D A) (fun h => g_mono D A h) (g_inj D A) c
      have hr2 := rank_mono D H bound hgd
      have hbc := rank_bound D H bound c
      have hbd := rank_bound D H bound d
      have hrcd : rank D H bound c = rank D H bound d := by
        by_cases he : rank D H bound c = rank D H bound d
        · exact he
        have hlt : H - rank D H bound d < k := by
          have hh := hc.2
          omega
        obtain ⟨_,_,p,hp,hrp,hgp⟩ := higher d hd hlt
        have hcp : D.le c p := g_reflect D A (hgp ▸ hgd)
        have hpc := hc.1.2 p hcp hp.1
        exact False.elim (he (hpc ▸ hrp))
      have hge : g D A c = d := by
        apply Classical.byContradiction
        intro hne
        have hh := rank_strict D H bound ⟨hgd,hne⟩
        omega
      rw [hge]
      exact ⟨hd,by rw [← hrcd]; exact hc.2⟩
    obtain ⟨l,hl⟩ := coatom_family_cover D H bound A S (fun c h => h.1) (fun c h => (closed c h).1)
    have onto := finite_self_surjective S (g D A) (g_inj D A) closed l hl
    intro c hc hlt
    by_cases hh : H - rank D H bound c < k
    · exact ih c hc hh
    have he : H - rank D H bound c = k := by omega
    have hsc : S c := ⟨hc,he⟩
    have hsg := closed c hsc
    obtain ⟨d,hd,hgd⟩ := onto c hsc
    have hbc := rank_bound D H bound c
    have hbg := rank_bound D H bound (g D A c)
    have hbd := rank_bound D H bound d
    have h1 := hsg.2
    have h2 := hd.2
    exact ⟨hsg.1,by omega,d,hd.1,by omega,hgd⟩

include H bound in
theorem coatom_permutation (c : α) (hc : Coatom D c) :
    Coatom D (g D A c) ∧ ∃ d, Coatom D d ∧ g D A d = c := by
  obtain ⟨hg,_,d,hd,_,he⟩ := coatom_permutation_above D H bound A (H+1) c hc (by omega)
  exact ⟨hg,d,hd,he⟩

include H bound in
theorem no_proper_top_fibre (x : α) (hx : f D A x = D.top) : x = D.top := by
  apply Classical.byContradiction
  intro hne
  obtain ⟨c,hc,hxc⟩ := exists_coatom_above D H bound hne
  obtain ⟨_,d,hd,hgd⟩ := coatom_permutation D H bound A c hc
  have hxd : D.le x (g D A d) := hgd ▸ hxc
  have h := (A.adj x D.top d).mpr hxd
  change D.le (f D A x) d at h
  rw [hx] at h
  exact hd.1 (D.antisymm (D.le_top d) h)

include H bound in
theorem unique_left_identity (x : α) (hx : ∀ y, A.mul x y = y) : x = D.top :=
  no_proper_top_fibre D H bound A x (hx D.top)

-- Every decomposition of top distributes over every element, in the
-- following join-semilattice formulation (in a lattice use meets).
include H bound A in
theorem top_split {a b : α} (ht : D.sup a b = D.top) (y : α) :
    ∃ u v, D.le u a ∧ D.le u y ∧ D.le v b ∧ D.le v y ∧ D.sup u v = y := by
  have hfg := mul_sup D A (g D A a) (g D A b) D.top
  change f D A (D.sup (g D A a) (g D A b)) = D.sup (f D A (g D A a)) (f D A (g D A b)) at hfg
  rw [fg D A, fg D A, ht] at hfg
  have htop := no_proper_top_fibre D H bound A _ hfg
  have he := mul_sup D A (g D A a) (g D A b) y
  rw [htop, A.unit] at he
  have ha := A.second (g D A a) (D.le_top y)
  change D.le (A.mul (g D A a) y) (f D A (g D A a)) at ha
  rw [fg D A] at ha
  have hb := A.second (g D A b) (D.le_top y)
  change D.le (A.mul (g D A b) y) (f D A (g D A b)) at hb
  rw [fg D A] at hb
  exact ⟨_,_,ha,mul_le_right D A _ _,hb,mul_le_right D A _ _,he.symm⟩

-- Meet-primality written without a primitive meet operation.
include H bound A in
theorem coatom_prime {c a b : α} (hc : Coatom D c) (ha : ¬ D.le a c) (hb : ¬ D.le b c) :
    ∃ u, D.le u a ∧ D.le u b ∧ ¬ D.le u c := by
  have ht : D.sup a c = D.top := by
    apply Classical.byContradiction
    intro hne
    have he := hc.2 _ (D.le_sup_right _ _) hne
    exact ha (he ▸ D.le_sup_left a c)
  obtain ⟨u,v,hua,hub,hvc,hvb,he⟩ := top_split D H bound A ht b
  refine ⟨u,hua,hub,?_⟩
  intro huc
  exact hb (he ▸ D.sup_le huc hvc)

include H bound A in
theorem coatom_private_irred {c : α} (hc : Coatom D c) :
    ∃ j, JoinIrred D j ∧ ¬ D.le j c ∧ ∀ d, Coatom D d → d ≠ c → D.le j d := by
  obtain ⟨l,hl,he⟩ := irreducible_decomposition D H bound D.top
  have hex : ∃ j, j ∈ l ∧ ¬ D.le j c := by
    apply Classical.byContradiction
    intro h
    have hle : ∀ j ∈ l, D.le j c := by
      intro j hj
      apply Classical.byContradiction
      intro hnot
      exact h ⟨j,hj,hnot⟩
    have ht := foldSup_le D hle
    rw [he] at ht
    exact hc.1 (D.antisymm (D.le_top c) ht)
  obtain ⟨j,hj,hn⟩ := hex
  refine ⟨j,hl j hj,hn,?_⟩
  intro d hd hne
  apply Classical.byContradiction
  intro hnd
  exact missing_two_impossible D A (hl j hj) (coatom_permutation D H bound A d hd).1
    (coatom_permutation D H bound A c hc).1 hne hnd hn

include H bound A in
noncomputable def privatePick (c : α) : α := by
  classical
  exact if hc : Coatom D c then Classical.choose (coatom_private_irred D H bound A hc) else D.bot

include H bound A in
theorem privatePick_spec {c : α} (hc : Coatom D c) :
    ¬ D.le (privatePick D H bound A c) c ∧
    ∀ d, Coatom D d → d ≠ c → D.le (privatePick D H bound A c) d := by
  classical
  unfold privatePick
  rw [dite_eq_left hc]
  exact (Classical.choose_spec (coatom_private_irred D H bound A hc)).2

include H bound A in
theorem coatom_chain (l : List α) (nd : l.Nodup) (hl : ∀ c ∈ l, Coatom D c) :
    ChainAt D l.length (foldSup D (l.map (privatePick D H bound A))) := by
  induction l with
  | nil => exact ChainAt.zero _
  | cons c l ih =>
    obtain ⟨hn,hnl⟩ := List.nodup_cons.mp nd
    have hc := hl c (by simp)
    have hct := ih hnl (fun d hd => hl d (by simp [hd]))
    let t := foldSup D (l.map (privatePick D H bound A))
    have htc : D.le t c := by
      apply foldSup_le D
      intro j hj
      obtain ⟨d,hd,he⟩ := List.mem_map.mp hj
      have hd' := hl d (by simp [hd])
      have hne : c ≠ d := fun h => hn (h.symm ▸ hd)
      exact he ▸ (privatePick_spec D H bound A hd').2 c hc hne
    have hp := (privatePick_spec D H bound A hc).1
    have hs : Lt D t (D.sup (privatePick D H bound A c) t) := by
      refine ⟨D.le_sup_right _ _,?_⟩
      intro e
      exact hp (D.trans (e.symm ▸ D.le_sup_left _ _) htc)
    exact ChainAt.step hct hs

include H bound A in
theorem coatom_finite_bounded : ∃ l : List α, l.Nodup ∧
    (∀ c, c ∈ l ↔ Coatom D c) ∧ l.length ≤ H := by
  classical
  obtain ⟨l,hl⟩ := coatom_family_cover D H bound A (Coatom D) (fun _ h => h)
    (fun c h => (coatom_permutation D H bound A c h).1)
  let l' := l.filter (fun c => decide (Coatom D c))
  obtain ⟨k,hk,hkl⟩ := nodup_cover l'
  have he : ∀ c, c ∈ k ↔ Coatom D c := by
    intro c
    rw [hkl c]
    simp only [l',List.mem_filter,decide_eq_true_eq]
    exact ⟨fun h => h.2,fun h => ⟨hl c h,h⟩⟩
  exact ⟨k,hk,he,bound _ _ (coatom_chain D H bound A k hk (fun c hc => (he c).mp hc))⟩

#print axioms irreducible_decomposition
#print axioms missing_two_impossible
#print axioms coatom_permutation
#print axioms no_proper_top_fibre
#print axioms unique_left_identity
#print axioms top_split
#print axioms coatom_prime
#print axioms coatom_finite_bounded

end NarhoopCoatomAgent85
