import Std

namespace ModularPower80

/-- Generalized k-power domination by finite derivations. The list records
all as-yet unobserved neighbors; at most k are allowed. It may also contain
already observed vertices or duplicates, without changing the relation. -/
inductive Obs {W : Type} (a : W -> W -> Prop) (s : W -> Prop) (k : Nat) : W -> Prop
| seed {v} : s v -> Obs a s k v
| neighbor {u v} : s u -> a u v -> Obs a s k v
| force {u v} : Obs a s k u -> a u v -> (L : List W) -> L.length <= k ->
    (forall w, a u w -> w ∉ L -> Obs a s k w) -> Obs a s k v

theorem obs_has_seed {W : Type} {a : W -> W -> Prop} {s : W -> Prop} {k : Nat} {v : W}
    (h : Obs a s k v) : exists w, s w := by
  induction h with
  | seed h => exact ⟨_,h⟩
  | neighbor h _ => exact ⟨_,h⟩
  | force _ _ _ _ _ ih _ => exact ih

section
variable {W I : Type} (part : W -> I) (a : W -> W -> Prop) (q : I -> I -> Prop)
  (s : W -> Prop) (k : Nat)

/-- All-or-none intermodule adjacency. Internal adjacency is arbitrary. -/
def adj (u v : W) : Prop := (part u = part v ∧ a u v) ∨ q (part u) (part v)
def localAdj (i : I) (u v : W) : Prop := part u = i ∧ part v = i ∧ a u v
def localSeed (i : I) (v : W) : Prop := part v = i ∧ s v
def externalSeed (i : I) : Prop := exists u, s u ∧ q (part u) i

def base (v : W) : Prop := externalSeed part q s (part v) ∨
    Obs (localAdj part a (part v)) (localSeed part s (part v)) k v

/-- Fully observed modules. Initially full modules have no residual. A full
module can finish any neighbor if the total residual in its neighboring
modules is at most k. The exception list is a literal list of vertices. -/
inductive Full : I -> Prop
| init {i} : (forall v, part v = i -> base part a q s k v) -> Full i
| force {j i} : Full j -> q j i -> (L : List W) -> L.length <= k ->
    (forall w, q j (part w) -> w ∉ L -> ¬ base part a q s k w -> Full (part w)) -> Full i

variable {part a q s k}

theorem local_sound {i : I} {v : W}
    (h : Obs (localAdj part a i) (localSeed part s i) k v) :
    Obs (adj part a q) s k v := by
  induction h with
  | seed hs => exact .seed hs.2
  | neighbor hs ha => exact .neighbor hs.2 (Or.inl ⟨ha.1.trans ha.2.1.symm,ha.2.2⟩)
  | @force u v hu huv L hL hr ihu ihr =>
    apply Obs.force ihu (Or.inl ⟨huv.1.trans huv.2.1.symm,huv.2.2⟩) L hL
    intro w hw hnot
    rcases hw with ⟨he,ha⟩ | hq
    · exact ihr w ⟨huv.1,he.symm.trans huv.1,ha⟩ hnot
    · obtain ⟨x,hx⟩ := obs_has_seed hu
      exact .neighbor hx.2 (Or.inr (by simpa [hx.1,huv.1] using hq))

theorem base_sound {v : W} (h : base part a q s k v) :
    Obs (adj part a q) s k v := by
  rcases h with ⟨u,hs,hq⟩ | hl
  · exact .neighbor hs (Or.inr hq)
  · exact local_sound hl

theorem full_sound (hn : forall i : I, exists u : W, part u = i) {i : I}
    (h : Full part a q s k i) : forall v, part v = i -> Obs (adj part a q) s k v := by
  induction h with
  | init hb => exact fun v hv => base_sound (hb v hv)
  | @force j i hj hq L hL hr ihj ihr =>
    intro v hv
    obtain ⟨u,hu⟩ := hn j
    apply Obs.force (ihj u hu) (Or.inr (by simpa [hu,hv] using hq)) L hL
    intro w hw hnot
    rcases hw with ⟨he,_⟩ | hqw
    · exact ihj w (he.symm.trans hu)
    · have hqw' : q j (part w) := by simpa [hu] using hqw
      by_cases hb : base part a q s k w
      · exact base_sound hb
      · exact ihr w hqw' hnot hb w rfl

/-- Every globally observed vertex is either in the independent local base
or belongs to a fully observed module in the weighted quotient process. -/
theorem global_complete {v : W} (h : Obs (adj part a q) s k v) :
    base part a q s k v ∨ Full part a q s k (part v) := by
  classical
  induction h with
  | seed hs => exact Or.inl (Or.inr (.seed ⟨rfl,hs⟩))
  | @neighbor u v hs ha =>
    rcases ha with ⟨he,ha⟩ | hq
    · exact Or.inl (Or.inr (.neighbor ⟨he,hs⟩ ⟨he,rfl,ha⟩))
    · exact Or.inl (Or.inl ⟨u,hs,hq⟩)
  | @force u v hu huv L hL hr ihu ihr =>
    rcases huv with ⟨he,ha⟩ | hq
    · by_cases hf : Full part a q s k (part v)
      · exact Or.inr hf
      by_cases hn : externalSeed part q s (part v)
      · exact Or.inl (Or.inl hn)
      have huLocal : Obs (localAdj part a (part v)) (localSeed part s (part v)) k u := by
        rcases ihu with hb | hfu
        · rcases hb with hnu | hlu
          · exact False.elim (hn (by simpa [he] using hnu))
          · simpa [he] using hlu
        · exact False.elim (hf (by simpa [he] using hfu))
      apply Or.inl (Or.inr ?_)
      apply Obs.force huLocal ⟨he,rfl,ha⟩ L hL
      intro w hw hnot
      have hwg : adj part a q u w := Or.inl ⟨he.trans hw.2.1.symm,hw.2.2⟩
      rcases ihr w hwg hnot with hb | hfw
      · rcases hb with hnw | hlw
        · exact False.elim (hn (by simpa [hw.2.1] using hnw))
        · simpa [hw.2.1] using hlw
      · exact False.elim (hf (by simpa [hw.2.1] using hfw))
    · by_cases hs : exists x, part x = part u ∧ s x
      · obtain ⟨x,hx,hsx⟩ := hs
        exact Or.inl (Or.inl ⟨x,hsx,by simpa [hx] using hq⟩)
      have hfu : Full part a q s k (part u) := by
        rcases ihu with hb | hf
        · rcases hb with hn | hl
          · exact .init (fun w hw => Or.inl (by simpa [hw] using hn))
          · obtain ⟨x,hx⟩ := obs_has_seed hl
            exact False.elim (hs ⟨x,hx⟩)
        · exact hf
      apply Or.inr
      apply Full.force hfu hq L hL
      intro w hqw hnot hb
      rcases ihr w (Or.inr hqw) hnot with hbase | hfull
      · exact False.elim (hb hbase)
      · exact hfull

/-- Exact, arbitrary-module quotient factorization. No connectivity,
regularity, or assumptions on internal graph types are needed. -/
theorem modular_iff (hn : forall i : I, exists u : W, part u = i) (v : W) :
    Obs (adj part a q) s k v ↔ base part a q s k v ∨ Full part a q s k (part v) := by
  constructor
  · exact global_complete
  · rintro (hb | hf)
    · exact base_sound hb
    · exact full_sound hn hf v rfl

end

/-- Ordinary power domination, with exactly the usual unique unseen neighbor
rule, independent of the generalized list-based presentation. -/
inductive Ordinary {W : Type} (a : W -> W -> Prop) (s : W -> Prop) : W -> Prop
| seed {v} : s v -> Ordinary a s v
| neighbor {u v} : s u -> a u v -> Ordinary a s v
| force {u v} : Ordinary a s u -> a u v ->
    (forall w, a u w -> w ≠ v -> Ordinary a s w) -> Ordinary a s v

theorem singleton_exception {W : Type} {v w : W} {L : List W}
    (hL : L.length <= 1) (hv : v ∈ L) (hw : w ∈ L) : w = v := by
  cases L with
  | nil => simp at hv
  | cons x xs =>
    have hz : xs.length = 0 := by simpa using hL
    have he : xs = [] := List.length_eq_zero_iff.mp hz
    subst xs
    simp at hv hw
    exact hw.trans hv.symm

theorem generalized_one_iff {W : Type} {a : W -> W -> Prop} {s : W -> Prop} {v : W} :
    Obs a s 1 v ↔ Ordinary a s v := by
  classical
  constructor
  · intro h
    induction h with
    | seed hs => exact .seed hs
    | neighbor hs ha => exact .neighbor hs ha
    | @force u v hu huv L hL hr ihu ihr =>
      by_cases hv : v ∈ L
      · apply Ordinary.force ihu huv
        intro w hw hne
        exact ihr w hw (fun hm => hne (singleton_exception hL hv hm))
      · exact ihr v huv hv
  · intro h
    induction h with
    | seed hs => exact .seed hs
    | neighbor hs ha => exact .neighbor hs ha
    | @force u v hu huv hr ihu ihr =>
      apply Obs.force ihu huv [v] (by simp)
      intro w hw hn
      exact ihr w hw (by simpa using hn)

/-- Padded paths, i.e. distance at most r, including distance zero. -/
inductive Ball {W : Type} (a : W -> W -> Prop) (x : W) : Nat -> W -> Prop
| zero : Ball a x 0 x
| wait {r y} : Ball a x r y -> Ball a x (r+1) y
| step {r y z} : Ball a x r y -> a y z -> Ball a x (r+1) z

def Burns {W : Type} (a : W -> W -> Prop) (k : Nat) : Prop :=
    exists c : Fin k -> W, forall v, exists i : Fin k, Ball a (c i) i.val v

theorem ball0 {W : Type} {a : W -> W -> Prop} {x y : W} (h : Ball a x 0 y) : y = x := by
  cases h; rfl

theorem ball1 {W : Type} {a : W -> W -> Prop} {x y : W} (h : Ball a x 1 y) : y = x ∨ a x y := by
  cases h with
  | wait h => exact Or.inl (ball0 h)
  | step h ha => rw [ball0 h] at ha; exact Or.inr ha

theorem near_universal {W : Type} {a : W -> W -> Prop} (x y : W)
    (h : forall v, v = y ∨ v = x ∨ a x v)
    (hn : exists u, u ≠ y ∧ a u y) : forall v, Ordinary a (fun w => w = x) v := by
  classical
  have init : forall v, v ≠ y -> Ordinary a (fun w => w = x) v := by
    intro v hv
    rcases h v with he | he | ha
    · exact False.elim (hv he)
    · exact .seed he
    · exact .neighbor rfl ha
  intro v
  by_cases hv : v = y
  · subst v
    obtain ⟨u,hu,ha⟩ := hn
    exact .force (init u hu) ha (fun w _ hw => init w hw)
  · exact init v hv

/-- Direct formal touch 708 for any graph with a two-vertex total dominating
set and no isolates, not merely a join. It has a list of ordinary power
seeds with length plus one at most every burning-cover length. -/
theorem td_pair_burn {W : Type} {a : W -> W -> Prop} (x y : W) (hne : x ≠ y)
    (hdom : forall v, a x v ∨ a y v)
    (hnoiso : forall v, exists u, u ≠ v ∧ a u v) {k : Nat} (hb : Burns a k) :
    exists S : List W, S.length + 1 <= k ∧ forall v, Ordinary a (fun w => w ∈ S) v := by
  classical
  have hk : 2 <= k := by
    by_cases hn : 2 <= k
    · exact hn
    exfalso
    have hk' : k = 0 ∨ k = 1 := by omega
    obtain ⟨c,hc⟩ := hb
    rcases hk' with hk' | hk'
    · subst k
      obtain ⟨i,_⟩ := hc x
      exact Nat.not_lt_zero _ i.isLt
    · subst k
      obtain ⟨i,hi⟩ := hc x
      obtain ⟨j,hj⟩ := hc y
      have hie : i = ⟨0,by decide⟩ := Fin.ext (by have := i.isLt; omega)
      have hje : j = ⟨0,by decide⟩ := Fin.ext (by have := j.isLt; omega)
      subst i j
      exact hne ((ball0 hi).trans (ball0 hj).symm)
  by_cases h3 : 3 <= k
  · refine ⟨[x,y],by simp; omega,?_⟩
    intro v
    rcases hdom v with h | h
    · exact .neighbor (u := x) (by simp) h
    · exact .neighbor (u := y) (by simp) h
  · have he : k = 2 := by omega
    subst k
    obtain ⟨c,hc⟩ := hb
    let a0 := c ⟨1,by decide⟩
    let b0 := c ⟨0,by decide⟩
    have h : forall v, v = b0 ∨ v = a0 ∨ a a0 v := by
      intro v
      obtain ⟨i,hi⟩ := hc v
      have hei : i = ⟨0,by decide⟩ ∨ i = ⟨1,by decide⟩ := by
        have := i.isLt
        rcases Nat.eq_zero_or_pos i.val with hz | hp
        · exact Or.inl (Fin.ext hz)
        · exact Or.inr (Fin.ext (by change i.val = 1; omega))
      rcases hei with hi0 | hi1
      · subst i; exact Or.inl (ball0 hi)
      · subst i; exact Or.inr (ball1 hi)
    refine ⟨[a0],by simp,?_⟩
    intro v
    simpa using near_universal a0 b0 h (hnoiso b0) v

/-- The nontrivial-join hypothesis supplied by the classical cograph theorem
implies the actual ordinary power-domination/burning inequality. -/
theorem touch708 {W : Type} {a : W -> W -> Prop} (P : W -> Prop)
    (x y : W) (hx : P x) (hy : ¬ P y)
    (cross : forall u v, (P u ↔ ¬ P v) -> a u v)
    {k : Nat} (hb : Burns a k) :
    exists S : List W, S.length + 1 <= k ∧ forall v, Ordinary a (fun w => w ∈ S) v := by
  classical
  apply td_pair_burn x y (fun he => hy (he ▸ hx)) _ _ hb
  · intro v
    by_cases hv : P v
    · exact Or.inr (cross y v (by simp [hy,hv]))
    · exact Or.inl (cross x v (by simp [hx,hv]))
  · intro v
    by_cases hv : P v
    · exact ⟨y,fun he => hy (he.symm ▸ hv),cross y v (by simp [hy,hv])⟩
    · exact ⟨x,fun he => hv (he ▸ hx),cross x v (by simp [hx,hv])⟩

#print axioms generalized_one_iff
#print axioms near_universal
#print axioms td_pair_burn
#print axioms touch708

#print axioms obs_has_seed
#print axioms local_sound
#print axioms base_sound
#print axioms full_sound
#print axioms global_complete
#print axioms modular_iff
end ModularPower80
