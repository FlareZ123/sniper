import Std

namespace NaplesPair102
abbrev Holes := Nat → Prop

def Drop (H : Holes) (p : Nat) : Holes := fun z => H z ∧ z ≠ p

def Next (H : Holes) (a p : Nat) : Prop :=
  H p ∧ a ≤ p ∧ ∀ z, H z → a ≤ z → p ≤ z

def Prev (H : Holes) (a p : Nat) : Prop :=
  H p ∧ p ≤ a ∧ ∀ z, H z → z ≤ a → z ≤ p

/-- Literal priority: greatest eligible hole at or below a, otherwise
    least hole strictly above a. -/
def Choice (H : Holes) (a r p : Nat) : Prop :=
  (Prev H a p ∧ a-p ≤ r) ∨
  (Next H (a+1) p ∧ ∀ z, H z → z ≤ a → r < a-z)

def Full (H : Holes) (a p : Nat) : Prop :=
  Prev H a p ∨ (Next H (a+1) p ∧ ∀ z, H z → a < z)

theorem next_unique {H : Holes} {a p q : Nat} (hp : Next H a p) (hq : Next H a q) : p=q := by
  have h₁ := hp.2.2 q hq.1 hq.2.1
  have h₂ := hq.2.2 p hp.1 hp.2.1
  omega

theorem prev_unique {H : Holes} {a p q : Nat} (hp : Prev H a p) (hq : Prev H a q) : p=q := by
  have h₁ := hp.2.2 q hq.1 hq.2.1
  have h₂ := hq.2.2 p hp.1 hp.2.1
  omega

theorem choice_mem {H : Holes} {a r p : Nat} (hp : Choice H a r p) : H p := by
  rcases hp with h|h <;> exact h.1.1

theorem choice_unique {H : Holes} {a r p q : Nat} (hp : Choice H a r p) (hq : Choice H a r q) : p=q := by
  rcases hp with hp|hp <;> rcases hq with hq|hq
  · exact prev_unique hp.1 hq.1
  · have := hq.2 p hp.1.1 hp.1.2.1; omega
  · have := hp.2 q hq.1.1 hq.1.2.1; omega
  · exact next_unique hp.1 hq.1

theorem full_unique {H : Holes} {a p q : Nat} (hp : Full H a p) (hq : Full H a q) : p=q := by
  rcases hp with hp|hp <;> rcases hq with hq|hq
  · exact prev_unique hp hq
  · have := hq.2 p hp.1; have := hp.2.1; omega
  · have := hp.2 q hq.1; have := hq.2.1; omega
  · exact next_unique hp.1 hq.1

theorem choice_zero_iff_next {H : Holes} {a p : Nat} : Choice H a 0 p ↔ Next H a p := by
  constructor
  · intro h
    rcases h with h|h
    · have hp := h.1.2.1
      have he : p=a := by omega
      subst p
      exact ⟨h.1.1, Nat.le_refl _, by intros; omega⟩
    · refine ⟨h.1.1, by have := h.1.2.1; omega, ?_⟩
      intro z hz haz
      by_cases hza : z≤a
      · have := h.2 z hz hza; omega
      · exact h.1.2.2 z hz (by omega)
  · intro h
    by_cases hpa : p=a
    · subst p
      exact Or.inl ⟨⟨h.1, Nat.le_refl _, by intros; omega⟩, by omega⟩
    · right
      refine ⟨⟨h.1, by have := h.2.1; omega, fun z hz haz => h.2.2 z hz (by omega)⟩, ?_⟩
      intro z hz hza
      by_cases he : z=a
      · have := h.2.2 z hz (by omega); have := h.2.1; omega
      · omega

theorem exact_switch {H : Holes} {a r x y p : Nat}
    (hx : Prev H a x) (hy : Next H (a+1) y) :
    Choice H a r p ↔ (a-x≤r ∧ p=x) ∨ (r<a-x ∧ p=y) := by
  constructor
  · intro h
    rcases h with h|h
    · have he := prev_unique h.1 hx; exact Or.inl ⟨by simpa [he] using h.2, he⟩
    · exact Or.inr ⟨h.2 x hx.1 hx.2.1, next_unique h.1 hy⟩
  · intro h
    rcases h with ⟨hr,rfl⟩|⟨hr,rfl⟩
    · exact Or.inl ⟨hx,hr⟩
    · exact Or.inr ⟨hy, fun z hz hza => by have := hx.2.2 z hz hza; omega⟩

/-- Adjacent free-hole exchange, with no common free hole strictly in the gap. -/
structure Adj (H G : Holes) (x y : Nat) : Prop where
  xy : x < y
  hx : H x
  ngx : ¬ G x
  gy : G y
  nhy : ¬ H y
  common : ∀ z, z≠x → z≠y → (H z ↔ G z)
  gap : ∀ z, x<z → z<y → ¬ H z

theorem initial_adj {H : Holes} {a x y : Nat} (hx : Prev H a x) (hy : Next H (a+1) y) :
    Adj (Drop H y) (Drop H x) x y := by
  have hxa := hx.2.1
  have hay := hy.2.1
  constructor
  · omega
  · exact ⟨hx.1, by omega⟩
  · simp [Drop]
  · exact ⟨hy.1, by omega⟩
  · simp [Drop]
  · intro z hzx hzy; simp [Drop,hzx,hzy]
  · intro z hxz hzy hz
    by_cases hza : z≤a
    · have := hx.2.2 z hz.1 hza; omega
    · have := hy.2.2 z hz.1 (by omega); omega

theorem adj_same_drop {H G : Holes} {x y p : Nat} (h : Adj H G x y)
    (hp : H p) (gp : G p) : Adj (Drop H p) (Drop G p) x y := by
  have hpx : p≠x := by intro e; subst p; exact h.ngx gp
  have hpy : p≠y := by intro e; subst p; exact h.nhy hp
  constructor
  · exact h.xy
  · exact ⟨h.hx, Ne.symm hpx⟩
  · exact fun hz => h.ngx hz.1
  · exact ⟨h.gy, Ne.symm hpy⟩
  · exact fun hz => h.nhy hz.1
  · intro z hzx hzy; simp [Drop,h.common z hzx hzy]
  · exact fun z hxz hzy hz => h.gap z hxz hzy hz.1

theorem adj_coalesce {H G : Holes} {x y : Nat} (h : Adj H G x y) : Drop H x = Drop G y := by
  funext z
  apply propext
  by_cases hzx : z=x
  · subst z; simp [Drop,h.ngx]
  · by_cases hzy : z=y
    · subst z; simp [Drop,h.nhy]
    · simp [Drop,hzx,hzy,h.common z hzx hzy]

/-- In a forward-only suffix the left exclusive hole stays fixed until
    coalescence; the right exclusive hole can only move to the right. -/
theorem forward_adj_step {H G : Holes} {x y a p q : Nat} (h : Adj H G x y)
    (hp : Next H a p) (hq : Next G a q) :
    Drop H p = Drop G q ∨ ∃ y', y≤y' ∧ Adj (Drop H p) (Drop G q) x y' := by
  by_cases hpq : p=q
  · subst q; exact Or.inr ⟨y,Nat.le_refl _,adj_same_drop h hp.1 hq.1⟩
  have hpy : p≠y := by intro e; subst p; exact h.nhy hp.1
  have hqx : q≠x := by intro e; subst q; exact h.ngx hq.1
  have hcases : p=x ∨ q=y := by
    by_cases hpx : p=x
    · exact Or.inl hpx
    · right
      by_cases hn : q=y
      · exact hn
      have hpG := (h.common p hpx hpy).mp hp.1
      have hqH := (h.common q hqx hn).mpr hq.1
      have := hp.2.2 q hqH hq.2.1
      have := hq.2.2 p hpG hp.2.1
      omega
  rcases hcases with hpx|hqy
  · subst p
    have hqy : q=y := by
      by_cases hn : q=y
      · exact hn
      have hqH := (h.common q hqx hn).mpr hq.1
      have hxq := hp.2.2 q hqH hq.2.1
      have hqy := hq.2.2 y h.gy (by have := hp.2.1; have := h.xy; omega)
      exact False.elim (h.gap q (by omega) (by omega) hqH)
    subst q; exact Or.inl (adj_coalesce h)
  · subst q
    by_cases hpx : p=x
    · subst p; exact Or.inl (adj_coalesce h)
    have hpG := (h.common p hpx hpy).mp hp.1
    have hyp := hq.2.2 p hpG hp.2.1
    have hyp' : y<p := by omega
    right
    refine ⟨p, by omega, ?_⟩
    constructor
    · have := h.xy; omega
    · exact ⟨h.hx, Ne.symm hpx⟩
    · exact fun hz => h.ngx hz.1
    · exact ⟨hpG,hpy⟩
    · simp [Drop]
    · intro z hzx hzp
      by_cases hzy : z=y
      · subst z; simp [Drop,h.nhy]
      · simp [Drop,hzp,hzy,h.common z hzx hzy]
    · intro z hxz hzp hz
      by_cases hzy : z<y
      · exact h.gap z hxz hzy hz.1
      · by_cases he : z=y
        · subst z; exact h.nhy hz.1
        · have := hp.2.2 z hz.1 (by have := hq.2.1; omega); omega

/-- A maximum-budget move is global predecessor-or-successor. If the
    left exclusive hole is not removed, adjacent defects are frozen. -/
theorem full_adj_step {H G : Holes} {x y a p q : Nat} (h : Adj H G x y)
    (hp : Full H a p) (hq : Full G a q) (hpx : p≠x) :
    p=q ∧ Adj (Drop H p) (Drop G q) x y := by
  have hpH : H p := by
    rcases hp with hp|hp
    · exact hp.1
    · exact hp.1.1
  have hpy : p≠y := by intro e; subst p; exact h.nhy hpH
  have hpG := (h.common p hpx hpy).mp hpH
  have hpfullG : Full G a p := by
    rcases hp with hp|hp
    · left
      refine ⟨hpG,hp.2.1,?_⟩
      intro z hz hza
      by_cases hzx : z=x
      · subst z; exact False.elim (h.ngx hz)
      · by_cases hzy : z=y
        · subst z
          by_cases hnp : y≤p
          · exact hnp
          have hxp : x≤p := hp.2.2 x h.hx (by have := h.xy; omega)
          exact False.elim (h.gap p (by omega) (by omega) hpH)
        · exact hp.2.2 z ((h.common z hzx hzy).mpr hz) hza
    · right
      refine ⟨⟨hpG,hp.1.2.1,?_⟩,?_⟩
      · intro z hz haz
        by_cases hzx : z=x
        · subst z; exact False.elim (h.ngx hz)
        · by_cases hzy : z=y
          · subst z; have hax := hp.2 x h.hx; have hpx' := hp.1.2.2 x h.hx (by omega); have := h.xy; omega
          · exact hp.1.2.2 z ((h.common z hzx hzy).mpr hz) haz
      · intro z hz
        by_cases hzx : z=x
        · subst z; exact False.elim (h.ngx hz)
        · by_cases hzy : z=y
          · subst z; have := hp.2 x h.hx; have := h.xy; omega
          · exact hp.2 z ((h.common z hzx hzy).mpr hz)
  have he := full_unique hpfullG hq
  subst q
  exact ⟨rfl,adj_same_drop h hpH hpG⟩


def Free (occ : List Nat) : Holes := fun z => 0<z ∧ z∉occ

theorem free_cons (occ : List Nat) (p : Nat) : Free (p::occ) = Drop (Free occ) p := by
  funext z; apply propext
  simp only [Free,Drop,List.mem_cons,not_or]
  constructor
  · intro h; exact ⟨⟨h.1,h.2.2⟩,h.2.1⟩
  · intro h; exact ⟨h.1.1,h.2,h.1.2⟩

theorem interval_capacity {occ : List Nat} {l m : Nat}
    (h : ∀ z, l≤z → z<l+m → z∈occ) : m≤occ.length := by
  have sub : List.range' l m ⊆ occ := by
    intro z hz
    obtain ⟨d,hd,rfl⟩ := List.mem_range'.mp hz
    simp at *
    exact h (l+d) (by omega) (by omega)
  have := List.Nodup.length_le_of_subset (List.nodup_range' (s:=l) (n:=m)) sub
  simpa using this

theorem initial_gap_capacity {occ : List Nat} {a x y : Nat}
    (hx : Prev (Free occ) a x) (hy : Next (Free occ) (a+1) y) :
    y-x≤occ.length+1 := by
  have hxpos := hx.1.1
  have hxa := hx.2.1
  have hay := hy.2.1
  have hc : ∀ z, x+1≤z → z<x+1+(y-x-1) → z∈occ := by
    intro z hxz hzy
    by_cases hz : z∈occ
    · exact hz
    have hf : Free occ z := ⟨by omega,hz⟩
    by_cases hza : z≤a
    · have := hx.2.2 z hf hza; omega
    · have := hy.2.2 z hf (by omega); omega
  have := interval_capacity hc
  omega

theorem full_budget_is_full {occ : List Nat} {a p : Nat}
    (hp : Choice (Free occ) a occ.length p) : Full (Free occ) a p := by
  rcases hp with hp|hp
  · exact Or.inl hp.1
  · right
    refine ⟨hp.1,?_⟩
    intro z hz
    by_cases haz : a<z
    · exact haz
    have hr := hp.2 z hz (by omega)
    have hzpos := hz.1
    have hc : ∀ k, a-occ.length≤k → k<a-occ.length+(occ.length+1) → k∈occ := by
      intro k hkl hku
      by_cases hk : k∈occ
      · exact hk
      have hf : Free occ k := ⟨by omega,hk⟩
      have := hp.2 k hf (by omega)
      omega
    have := interval_capacity hc
    omega

/-- Existence of a least element of an inhabited predicate on naturals. -/
theorem least_exists (P : Nat → Prop) (h : ∃ k, P k) : ∃ m, P m ∧ ∀ z, P z → m≤z := by
  classical
  have aux : ∀ b, (∃ k, k≤b ∧ P k) → ∃ m, P m ∧ ∀ z, P z → m≤z := by
    intro b
    induction b with
    | zero =>
      intro hb; obtain ⟨k,hk,hp⟩ := hb
      have : k=0 := by omega
      subst k
      exact ⟨0,hp,by intros; omega⟩
    | succ b ih =>
      intro hb
      by_cases hb' : ∃ k, k≤b ∧ P k
      · exact ih hb'
      · obtain ⟨k,hk,hp⟩ := hb
        have he : k=b+1 := by
          by_cases hle : k≤b
          · exact False.elim (hb' ⟨k,hle,hp⟩)
          · omega
        refine ⟨k,hp,?_⟩
        intro z hz
        by_cases hle : z≤b
        · exact False.elim (hb' ⟨z,hle,hz⟩)
        · omega
  obtain ⟨k,hk⟩ := h
  exact aux k ⟨k,Nat.le_refl _,hk⟩

theorem greatest_bounded (P : Nat → Prop) (a : Nat) (h : ∃ z, z≤a ∧ P z) :
    ∃ m, P m ∧ m≤a ∧ ∀ z, P z → z≤a → z≤m := by
  classical
  induction a with
  | zero =>
    obtain ⟨z,hz,hp⟩ := h
    have he : z=0 := by omega
    subst z
    exact ⟨0,hp,Nat.le_refl _,by intros; omega⟩
  | succ a ih =>
    by_cases ht : P (a+1)
    · exact ⟨a+1,ht,Nat.le_refl _,by intros; omega⟩
    · obtain ⟨z,hz,hp⟩ := h
      have hza : z≤a := by
        by_cases hh : z=a+1
        · subst z; contradiction
        · omega
      obtain ⟨m,hm,hma,hmax⟩ := ih ⟨z,hza,hp⟩
      refine ⟨m,hm,by omega,?_⟩
      intro k hk hka
      by_cases hh : k=a+1
      · subst k; contradiction
      · exact hmax k hk (by omega)

theorem next_free_exists (occ : List Nat) (a : Nat) (ha : 0<a) : ∃ p, Next (Free occ) a p := by
  classical
  have hex : ∃ z, Free occ z ∧ a≤z := by
    by_cases h : ∃ z, Free occ z ∧ a≤z
    · exact h
    · exfalso
      have hc : ∀ z, a≤z → z<a+(occ.length+1) → z∈occ := by
        intro z hz hzu
        by_cases hm : z∈occ
        · exact hm
        · exact False.elim (h ⟨z,⟨by omega,hm⟩,hz⟩)
      have := interval_capacity hc
      omega
  obtain ⟨m,hm,hmin⟩ := least_exists (fun z => Free occ z ∧ a≤z) hex
  exact ⟨m,hm.1,hm.2,fun z hz hza => hmin z ⟨hz,hza⟩⟩

theorem choice_exists (occ : List Nat) (a r : Nat) : ∃ p, Choice (Free occ) a r p := by
  classical
  by_cases hb : ∃ z, Free occ z ∧ z≤a ∧ a-z≤r
  · obtain ⟨z,hz,hza,hr⟩ := hb
    obtain ⟨p,hp,hpa,hmax⟩ := greatest_bounded (Free occ) a ⟨z,hza,hz⟩
    have := hmax z hz hza
    exact ⟨p,Or.inl ⟨⟨hp,hpa,hmax⟩,by omega⟩⟩
  · obtain ⟨p,hp⟩ := next_free_exists occ (a+1) (by omega)
    refine ⟨p,Or.inr ⟨hp,?_⟩⟩
    intro z hz hza
    by_cases hr : a-z≤r
    · exact False.elim (hb ⟨z,hz,hza,hr⟩)
    · omega

noncomputable def pick (occ : List Nat) (a r : Nat) : Nat := Classical.choose (choice_exists occ a r)

theorem pick_spec (occ : List Nat) (a r : Nat) : Choice (Free occ) a r (pick occ a r) := Classical.choose_spec (choice_exists occ a r)

theorem pick_eq {occ : List Nat} {a r p : Nat} (h : Choice (Free occ) a r p) : pick occ a r=p := choice_unique (pick_spec occ a r) h

/-- One-based car indices, a positive-integer ray, and the actual literal
    predecessor/forward rule. No artificial bound on the overflow positions. -/
noncomputable def run (a r : Nat → Nat) : Nat → List Nat
| 0 => []
| k+1 => let occ := run a r k; pick occ (a (k+1)) (r (k+1)) :: occ

theorem run_length (a r : Nat → Nat) (k : Nat) : (run a r k).length=k := by
  induction k with
  | zero => rfl
  | succ k ih => simp [run,ih]

theorem run_positive (a r : Nat → Nat) (k : Nat) : ∀ z∈run a r k, 0<z := by
  induction k with
  | zero => simp [run]
  | succ k ih =>
    intro z hz
    simp [run] at hz
    rcases hz with h|h
    · subst z; exact (choice_mem (pick_spec _ _ _)).1
    · exact ih z h

theorem run_nodup (a r : Nat → Nat) (k : Nat) : (run a r k).Nodup := by
  induction k with
  | zero => simp [run]
  | succ k ih =>
    rw [run,List.nodup_cons]
    exact ⟨(choice_mem (pick_spec _ _ _)).2,ih⟩

theorem run_subset {a r : Nat → Nat} {k l : Nat} (h : k≤l) : run a r k ⊆ run a r l := by
  induction l with
  | zero =>
    have hk : k=0 := by omega
    subst k
    intro z hz; exact hz
  | succ l ih =>
    by_cases he : k=l+1
    · subst k; intro z hz; exact hz
    · intro z hz; rw [run,List.mem_cons]; exact Or.inr (ih (by omega) hz)

theorem free_later {a r : Nat → Nat} {k l z : Nat} (hkl : k≤l) (hz : Free (run a r l) z) : Free (run a r k) z :=
  ⟨hz.1, fun hm => hz.2 (run_subset hkl hm)⟩

theorem run_agree {a r s : Nat → Nat} {k : Nat} (h : ∀ z, 0<z → z≤k → r z=s z) : run a r k=run a s k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have hk := ih (fun z hz hzk => h z hz (by omega))
    rw [run,run,hk,h (k+1) (by omega) (by omega)]

theorem same_future {a r s : Nat → Nat} {k l : Nat} (hkl : k≤l)
    (he : run a r k=run a s k) (h : ∀ z, k<z → z≤l → r z=s z) : run a r l=run a s l := by
  induction l with
  | zero =>
    have hk : k=0 := by omega
    subst k
    exact he
  | succ l ih =>
    by_cases hk : k=l+1
    · subst k; exact he
    · have hl := ih (by omega) (fun z hz hzl => h z hz (by omega))
      rw [run,run,hl,h (l+1) (by omega) (by omega)]

-- Free predicates can be equal even when occupation lists differ in order.
theorem free_same_future {a r s : Nat → Nat} {k l : Nat} (hkl : k≤l)
    (he : Free (run a r k)=Free (run a s k)) (h : ∀ z, k<z → z≤l → r z=s z) :
    Free (run a r l)=Free (run a s l) := by
  induction l with
  | zero =>
    have hk : k=0 := by omega
    subst k
    exact he
  | succ l ih =>
    by_cases hk : k=l+1
    · subst k; exact he
    · have hl := ih (by omega) (fun z hz hzl => h z hz (by omega))
      have hr := h (l+1) (by omega) (by omega)
      have hp := pick_spec (run a r l) (a (l+1)) (r (l+1))
      rw [hl,hr] at hp
      have heq := choice_unique hp (pick_spec (run a s l) (a (l+1)) (s (l+1)))
      rw [run,run,free_cons,free_cons,hl,hr,heq]

theorem forward_suffix {a r s : Nat → Nat} {k l x y : Nat} (hkl : k≤l)
    (he : Adj (Free (run a r k)) (Free (run a s k)) x y)
    (h : ∀ z, k<z → z≤l → r z=0 ∧ s z=0) :
    Free (run a r l)=Free (run a s l) ∨ ∃ y', y≤y' ∧ Adj (Free (run a r l)) (Free (run a s l)) x y' := by
  induction l with
  | zero =>
    have hk : k=0 := by omega
    subst k
    exact Or.inr ⟨y,Nat.le_refl _,he⟩
  | succ l ih =>
    by_cases hk : k=l+1
    · subst k; exact Or.inr ⟨y,Nat.le_refl _,he⟩
    have hi := ih (by omega) (fun z hz hzl => h z hz (by omega))
    obtain ⟨hr,hs⟩ := h (l+1) (by omega) (by omega)
    rcases hi with heq|⟨y',hyy',ha⟩
    · exact Or.inl (free_same_future (k:=l) (l:=l+1) (by omega) heq (by
        intro z hz hzl
        have he : z=l+1 := by omega
        subst z
        omega))
    · have hp := pick_spec (run a r l) (a (l+1)) (r (l+1))
      have hq := pick_spec (run a s l) (a (l+1)) (s (l+1))
      rw [hr] at hp; rw [hs] at hq
      have hstep := forward_adj_step ha (choice_zero_iff_next.mp hp) (choice_zero_iff_next.mp hq)
      rw [run,run,free_cons,free_cons,hr,hs]
      rcases hstep with hstep|⟨y'',hyy'',hstep⟩
      · exact Or.inl hstep
      · exact Or.inr ⟨y'',by omega,hstep⟩

theorem full_suffix {a r s : Nat → Nat} {k l x y : Nat} (hkl : k≤l)
    (he : Adj (Free (run a r k)) (Free (run a s k)) x y)
    (h : ∀ z, k<z → z≤l → r z=z-1 ∧ s z=z-1)
    (hx : Free (run a r l) x) : Adj (Free (run a r l)) (Free (run a s l)) x y := by
  induction l with
  | zero =>
    have hk : k=0 := by omega
    subst k
    exact he
  | succ l ih =>
    by_cases hk : k=l+1
    · subst k; exact he
    have hl := ih (by omega) (fun z hz hzl => h z hz (by omega)) (free_later (by omega) hx)
    obtain ⟨hr,hs⟩ := h (l+1) (by omega) (by omega)
    have hp := pick_spec (run a r l) (a (l+1)) (r (l+1))
    have hq := pick_spec (run a s l) (a (l+1)) (s (l+1))
    have hr' : r (l+1)=(run a r l).length := by rw [run_length]; omega
    have hs' : s (l+1)=(run a s l).length := by rw [run_length]; omega
    conv at hp => lhs; rw [hr']
    conv at hq => lhs; rw [hs']
    have hpx : pick (run a r l) (a (l+1)) (r (l+1))≠x := by
      intro heq; apply hx.2; rw [run,List.mem_cons]; exact Or.inl heq.symm
    have hstep := full_adj_step hl (full_budget_is_full hp) (full_budget_is_full hq) hpx
    rw [run,run,free_cons,free_cons]
    exact hstep.2

/-- Success is exactly the absence of an overflow in the literal ray run. -/
def Success (n : Nat) (a r : Nat → Nat) : Prop := ∀ p∈run a r n, p≤n

def NoHole (n : Nat) (H : Holes) : Prop := ∀ z, 0<z → z≤n → ¬ H z

theorem range1_mem {z n : Nat} : z∈List.range' 1 n ↔ 0<z ∧ z≤n := by
  constructor
  · intro h
    obtain ⟨k,hk,hz⟩ := List.mem_range'.mp h
    simp at hz
    omega
  · intro h
    exact List.mem_range'.mpr ⟨z-1,by omega,by simp; omega⟩

theorem filter_missing_lt {xs : List Nat} {p : Nat} (hp : p∈xs) :
    (xs.filter (· ≠ p)).length<xs.length := by
  induction xs with
  | nil => simp at hp
  | cons x xs ih =>
    by_cases h : x=p
    · subst x
      simp
      have := List.length_filter_le (fun x : Nat => !decide (x = p)) xs
      omega
    · have hmem : p∈xs := by simpa [List.mem_cons,Ne.symm h] using hp
      have hl := ih hmem
      simp [h]
      omega

theorem success_iff_nohole (n : Nat) (a r : Nat → Nat) : Success n a r ↔ NoHole n (Free (run a r n)) := by
  classical
  constructor
  · intro hs z hz hzn hf
    have hsub : run a r n ⊆ (List.range' 1 n).filter (· ≠ z) := by
      intro p hp
      apply List.mem_filter.mpr
      exact ⟨range1_mem.mpr ⟨run_positive a r n p hp,hs p hp⟩,by simp; intro e; subst p; exact hf.2 hp⟩
    have hlen := List.Nodup.length_le_of_subset (run_nodup a r n) hsub
    rw [run_length] at hlen
    have ht : ((List.range' 1 n).filter (· ≠ z)).length < (List.range' 1 n).length := by
      exact filter_missing_lt (range1_mem.mpr ⟨hz,hzn⟩)
    rw [List.length_range'] at ht
    omega
  · intro hn p hp
    by_cases hpn : p≤n
    · exact hpn
    · have hsub : List.range' 1 n ⊆ (run a r n).filter (· ≠ p) := by
        intro z hz
        have hz' := range1_mem.mp hz
        apply List.mem_filter.mpr
        constructor
        · by_cases hm : z∈run a r n
          · exact hm
          · exact False.elim (hn z hz'.1 hz'.2 ⟨hz'.1,hm⟩)
        · simp; omega
      have hlen := List.Nodup.length_le_of_subset (List.nodup_range' (s:=1) (n:=n)) hsub
      rw [List.length_range'] at hlen
      have ht : ((run a r n).filter (· ≠ p)).length < (run a r n).length := by
        exact filter_missing_lt hp
      rw [run_length] at ht
      omega

theorem success_prefix {n k : Nat} {a r : Nat → Nat} (h : k≤n) (hs : Success n a r) :
    ∀ z∈run a r k, z≤n := fun z hz => hs z (run_subset h hz)

theorem nohole_equal {n : Nat} {H G : Holes} (he : H=G) : NoHole n H ↔ NoHole n G := by rw [he]

def MaxHole (H : Holes) (n m : Nat) : Prop := H m ∧ m≤n ∧ ∀ z, H z → z≤n → z≤m

theorem maxhole_exists {n k : Nat} {a r : Nat → Nat} (hk : k<n) : ∃ m, MaxHole (Free (run a r k)) n m := by
  classical
  apply greatest_bounded
  by_cases he : ∃ z, z≤n ∧ Free (run a r k) z
  · exact he
  · exfalso
    have hc : ∀ z, 1≤z → z<1+n → z∈run a r k := by
      intro z hz hzn
      by_cases hm : z∈run a r k
      · exact hm
      · exact False.elim (he ⟨z,by omega,by exact ⟨by omega,hm⟩⟩)
    have hl := interval_capacity hc
    rw [run_length] at hl
    omega

theorem maxhole_lower {n k m : Nat} {a r : Nat → Nat} (hm : MaxHole (Free (run a r k)) n m) : n-k≤m := by
  have hc : ∀ z, m+1≤z → z<m+1+(n-m) → z∈run a r k := by
    intro z hz hzn
    by_cases h : z∈run a r k
    · exact h
    · have := hm.2.2 z ⟨by omega,h⟩ (by have := hm.2.1; omega)
      omega
  have hl := interval_capacity hc
  rw [run_length] at hl
  omega

theorem finite_choice_iff {n a r p m : Nat} {H : Holes} (han : a≤n)
    (hm : MaxHole H n m) (hp : Choice H a r p) : p≤n ↔ a≤m+r := by
  constructor
  · intro hpn
    have hpm := hm.2.2 p (choice_mem hp) hpn
    rcases hp with hp|hp
    · have := hp.2; omega
    · have := hp.1.2.1; omega
  · intro har
    rcases hp with hp|hp
    · have := hp.1.2.1; omega
    · by_cases hma : m≤a
      · have := hp.2 m hm.1 hma; omega
      · have := hp.1.2.2 m hm.1 (by omega); have := hm.2.1; omega

theorem max_budget_finite {n k : Nat} {a r : Nat → Nat} (hk : k<n) (ha : a (k+1)≤n)
    (hr : r (k+1)=k) : pick (run a r k) (a (k+1)) (r (k+1))≤n := by
  obtain ⟨m,hm⟩ := maxhole_exists (a:=a) (r:=r) hk
  have hl := maxhole_lower hm
  apply (finite_choice_iff ha hm (pick_spec _ _ _)).mpr
  omega

theorem max_suffix_success {n k : Nat} {a r : Nat → Nat} (hk : k≤n)
    (hp : ∀ z∈run a r k, z≤n)
    (h : ∀ z, k<z → z≤n → a z≤n ∧ r z=z-1) : Success n a r := by
  have aux : ∀ l, k≤l → l≤n → ∀ z∈run a r l, z≤n := by
    intro l
    induction l with
    | zero => simp [run]
    | succ l ih =>
      intro hkl hln
      by_cases he : k=l+1
      · subst k; exact hp
      · have hl := ih (by omega) (by omega)
        obtain ⟨ha,hr⟩ := h (l+1) (by omega) hln
        have hd := max_budget_finite (a:=a) (r:=r) (by omega : l<n) ha (by omega)
        intro z hz
        rw [run,List.mem_cons] at hz
        rcases hz with hz|hz
        · subst z; exact hd
        · exact hl z hz
  exact aux n hk (Nat.le_refl _)

theorem unit_switch {H : Holes} {a r p q : Nat}
    (hp : Choice H a r p) (hq : Choice H a (r+1) q) (hne : p≠q) :
    Prev H a q ∧ Next H (a+1) p ∧ a-q=r+1 := by
  rcases hp with hp|hp <;> rcases hq with hq|hq
  · exact False.elim (hne (prev_unique hp.1 hq.1))
  · have := hq.2 p hp.1.1 hp.1.2.1; omega
  · have hr := hp.2 q hq.1.1 hq.1.2.1
    exact ⟨hq.1,hp.1,by omega⟩
  · exact False.elim (hne (next_unique hp.1 hq.1))

/-- A change in one allowance that changes success must change that car's
    destination.  At a unit change, the destination switch is exact. -/
theorem differing_unit {n i t : Nat} {a r s : Nat → Nat}
    (hi : 0<i) (hin : i≤n)
    (hr : r i=t-1) (hs : s i=t) (ht : 0<t)
    (he : ∀ z, 0<z → z≤n → z≠i → r z=s z)
    (hf : ¬ Success n a r) (hg : Success n a s) :
    ∃ x y, Prev (Free (run a r (i-1))) (a i) x ∧
      Next (Free (run a r (i-1))) (a i+1) y ∧ a i-x=t ∧
      Adj (Free (run a r i)) (Free (run a s i)) x y := by
  have hprefix : run a r (i-1)=run a s (i-1) := run_agree (fun z hz hzi => he z hz (by omega) (by omega))
  let occ := run a r (i-1)
  let p := pick occ (a i) (t-1)
  let q := pick occ (a i) t
  have hp := pick_spec occ (a i) (t-1)
  have hq := pick_spec occ (a i) t
  have hrunr : run a r i=p::occ := by
    have hi' : i=(i-1)+1 := by omega
    conv => lhs; rw [hi',run]; rw [←hi',hr]
  have hruns : run a s i=q::occ := by
    have hi' : i=(i-1)+1 := by omega
    conv => lhs; rw [hi',run]; rw [←hi',hs,←hprefix]
  have hpq : p≠q := by
    intro h
    have hrun : run a r i=run a s i := by rw [hrunr,hruns,h]
    have heq := same_future hin hrun (fun z hz hzn => he z (by omega) hzn (by omega))
    apply hf
    unfold Success at *
    rw [heq]
    exact hg
  have hq' : Choice (Free occ) (a i) ((t-1)+1) q := by
    have ht' : t-1+1=t := by omega
    simpa [ht'] using hq
  obtain ⟨hprev,hnext,hexact⟩ := unit_switch hp hq' hpq
  refine ⟨q,p,hprev,hnext,by omega,?_⟩
  rw [hrunr,hruns,free_cons,free_cons]
  exact initial_adj hprev hnext

/-- If the high run has no final street hole but the low run does, their
    adjacent defect is precisely the unique low final hole. -/
theorem adj_unique_hole {n x y : Nat} {H G : Holes}
    (hadj : Adj H G x y) (_hpos : 0<x) (hH : ¬ NoHole n H) (hG : NoHole n G) :
    x≤n ∧ ∀ z, 0<z → z≤n → (H z ↔ z=x) := by
  classical
  have hex : ∃ z, 0<z ∧ z≤n ∧ H z := by
    by_cases h : ∃ z, 0<z ∧ z≤n ∧ H z
    · exact h
    · exfalso; apply hH; intro z hz hzn hH'; exact h ⟨z,hz,hzn,hH'⟩
  have hxonly : ∀ z, 0<z → z≤n → H z → z=x := by
    intro z hz hzn hhz
    by_cases he : z=x
    · exact he
    · by_cases hy : z=y
      · subst z; exact False.elim (hadj.nhy hhz)
      · exact False.elim (hG z hz hzn ((hadj.common z he hy).mp hhz))
  obtain ⟨z,hz,hzn,hhz⟩ := hex
  have hzx := hxonly z hz hzn hhz
  refine ⟨by omega,?_⟩
  intro w hw hwn
  constructor
  · exact hxonly w hw hwn
  · intro h; subst w; exact hadj.hx

def UniqueHole (n : Nat) (H : Holes) (x : Nat) : Prop := 0<x ∧ x≤n ∧ ∀ z, 0<z → z≤n → (H z ↔ z=x)

theorem unique_hole_eq {n x y : Nat} {H : Holes}
    (hx : UniqueHole n H x) (hy : UniqueHole n H y) : x=y := by
  exact (hy.2.2 x hx.1 hx.2.1).mp ((hx.2.2 x hx.1 hx.2.1).mpr rfl)

/-- A single threshold rescue with an ordinary suffix determines the unique
    final street hole in the lower run, including the actual distance. -/
theorem singleton_rescue {n i t : Nat} {a r s : Nat → Nat}
    (hi : 0<i) (hin : i≤n) (ht : 0<t) (hr : r i=t-1) (hs : s i=t)
    (he : ∀ z, 0<z → z≤n → z≠i → r z=s z)
    (hzero : ∀ z, i<z → z≤n → r z=0 ∧ s z=0)
    (hf : ¬ Success n a r) (hg : Success n a s) :
    UniqueHole n (Free (run a r n)) (a i-t) := by
  obtain ⟨x,y,hprev,hnext,hexact,hadj⟩ := differing_unit hi hin hr hs ht he hf hg
  have hxi : 0<x := hprev.1.1
  have hxa := hprev.2.1
  have heq : x=a i-t := by omega
  rcases forward_suffix hin hadj hzero with h|⟨y',_,h⟩
  · exact False.elim (hf ((success_iff_nohole _ _ _).mpr ((nohole_equal h).mpr ((success_iff_nohole _ _ _).mp hg))))
  · have hn : ¬ NoHole n (Free (run a r n)) := fun hh => hf ((success_iff_nohole _ _ _).mpr hh)
    obtain ⟨hxn,hu⟩ := adj_unique_hole h hxi hn ((success_iff_nohole _ _ _).mp hg)
    rw [←heq]
    exact ⟨hxi,hxn,hu⟩

/-- A failed run with a maximum-budget suffix and a successful comparison
    that has the same prefix just before the changed car. -/
theorem forced_maxhole {n i t : Nat} {a r s : Nat → Nat}
    (hi : 0<i) (hin : i≤n) (ht : 0<t) (han : a i≤n)
    (hr : r i=t-1) (hs : s i=t)
    (he : ∀ z, 0<z → z<i → r z=s z)
    (hfull : ∀ z, i<z → z≤n → a z≤n ∧ r z=z-1)
    (hf : ¬ Success n a r) (hg : Success n a s) :
    MaxHole (Free (run a r (i-1))) n (a i-t) := by
  have hprefix : run a r (i-1)=run a s (i-1) := run_agree (fun z hz hzi => he z hz (by omega))
  have hprefixok : ∀ z∈run a r (i-1), z≤n := by
    rw [hprefix]; exact success_prefix (by omega) hg
  obtain ⟨m,hm⟩ := maxhole_exists (a:=a) (r:=r) (by omega : i-1<n)
  have hsuc : pick (run a r (i-1)) (a i) t≤n := by
    rw [hprefix,←hs]
    have heq : run a s i=pick (run a s (i-1)) (a i) (s i)::run a s (i-1) := by
      have hi' : i=i-1+1 := by omega
      conv => lhs; rw [hi',run,←hi']
    apply hg
    apply run_subset hin
    rw [heq,List.mem_cons]
    exact Or.inl rfl
  have hfail : ¬ pick (run a r (i-1)) (a i) (t-1)≤n := by
    intro hh
    apply hf
    apply max_suffix_success hin _ hfull
    have heq : run a r i=pick (run a r (i-1)) (a i) (t-1)::run a r (i-1) := by
      have hi' : i=i-1+1 := by omega
      conv => lhs; rw [hi',run,←hi',hr]
    intro z hz
    rw [heq,List.mem_cons] at hz
    rcases hz with hz|hz
    · subst z; exact hh
    · exact hprefixok z hz
  have h1 := (finite_choice_iff han hm (pick_spec (run a r (i-1)) (a i) t)).mp hsuc
  have h2 : ¬ a i≤m+(t-1) := fun h => hfail ((finite_choice_iff han hm (pick_spec (run a r (i-1)) (a i) (t-1))).mpr h)
  have hmeq : m=a i-t := by omega
  simpa [hmeq] using hm

/-- The order on usable holes, first reverse on the eligible interval and
    then forward, with the ineligible left tail last. -/
def Eligible (a r z : Nat) : Prop := a≤z+r

def Better (a r x y : Nat) : Prop :=
  Eligible a r x ∧ ((¬ Eligible a r y) ∨
    (x≤a ∧ (a<y ∨ y<x)) ∨ (a<x ∧ a<y ∧ x<y))

theorem choice_eligible {H : Holes} {a r p : Nat} (hp : Choice H a r p) : Eligible a r p := by
  unfold Eligible
  rcases hp with hp|hp
  · have := hp.2; omega
  · have := hp.1.2.1; omega

theorem choice_best {H : Holes} {a r p z : Nat} (hp : Choice H a r p) (hz : H z) (hpz : p≠z) : Better a r p z := by
  refine ⟨choice_eligible hp,?_⟩
  by_cases he : Eligible a r z
  · right
    rcases hp with hp|hp
    · left
      refine ⟨hp.1.2.1,?_⟩
      by_cases hza : z≤a
      · have := hp.1.2.2 z hz hza; right; omega
      · left; omega
    · right
      have hza : a<z := by
        by_cases h : z≤a
        · have := hp.2 z hz h
          unfold Eligible at he
          omega
        · omega
      have := hp.1.2.2 z hz (by omega)
      have := hp.1.2.1
      omega
  · exact Or.inl he

theorem better_asymm {a r x y : Nat} (h : Better a r x y) : ¬ Better a r y x := by
  intro h'
  unfold Better Eligible at *
  omega

-- Adjacent exchange under an arbitrary common allowance.  The left defect
-- can only move left, the right defect only right, until coalescence.
theorem common_adj_step {H G : Holes} {x y a r p q : Nat} (h : Adj H G x y)
    (hp : Choice H a r p) (hq : Choice G a r q) :
    Drop H p = Drop G q ∨ ∃ x' y', x'≤x ∧ y≤y' ∧ Adj (Drop H p) (Drop G q) x' y' := by
  have hpH := choice_mem hp
  have hqG := choice_mem hq
  by_cases hpq : p=q
  · subst q; exact Or.inr ⟨x,y,Nat.le_refl _,Nat.le_refl _,adj_same_drop h hpH hqG⟩
  have hpy : p≠y := by intro e; subst p; exact h.nhy hpH
  have hqx : q≠x := by intro e; subst q; exact h.ngx hqG
  have hcases : p=x ∨ q=y := by
    by_cases hpx : p=x
    · exact Or.inl hpx
    · right
      by_cases hqy : q=y
      · exact hqy
      have hpG := (h.common p hpx hpy).mp hpH
      have hqH := (h.common q hqx hqy).mpr hqG
      exact False.elim (better_asymm (choice_best hp hqH hpq) (choice_best hq hpG (Ne.symm hpq)))
  rcases hcases with hpx|hqy
  · subst p
    by_cases hqy : q=y
    · subst q; exact Or.inl (adj_coalesce h)
    have hqH := (h.common q hqx hqy).mpr hqG
    have hb := choice_best hp hqH hpq
    have hc := choice_best hq h.gy hqy
    have hqx' : q<x := by
      by_cases hlt : q<x
      · exact hlt
      · have hqxy : y<q := by
          by_cases hqyl : q<y
          · exact False.elim (h.gap q (by omega) hqyl hqH)
          · omega
        have hxy := h.xy
        unfold Better Eligible at *
        omega
    right
    refine ⟨q,y,by omega,Nat.le_refl _,?_⟩
    constructor
    · have := h.xy; omega
    · exact ⟨hqH,hqx⟩
    · simp [Drop]
    · exact ⟨h.gy,Ne.symm hqy⟩
    · exact fun hz => h.nhy hz.1
    · intro z hzq hzy
      by_cases hzx : z=x
      · subst z; simp [Drop,h.ngx]
      · simp [Drop,hzx,hzq,h.common z hzx hzy]
    · intro z hqz hzy hz
      by_cases hzx : x<z
      · exact h.gap z hzx hzy hz.1
      · have hzx' : z<x := by have := hz.2; omega
        have hzG := (h.common z (by omega) (by omega)).mp hz.1
        have hbz := choice_best hq hzG (by omega : q≠z)
        have hbx := choice_best hp hqH hpq
        unfold Better Eligible at *
        omega
  · subst q
    by_cases hpx : p=x
    · subst p; exact Or.inl (adj_coalesce h)
    have hpG := (h.common p hpx hpy).mp hpH
    have hb := choice_best hp h.hx hpx
    have hc := choice_best hq hpG (Ne.symm hpy)
    have hyp : y<p := by
      by_cases hlt : y<p
      · exact hlt
      · have hpx' : p<x := by
          by_cases hxp : x<p
          · exact False.elim (h.gap p hxp (by omega) hpH)
          · omega
        have hxy := h.xy
        unfold Better Eligible at *
        omega
    right
    refine ⟨x,p,Nat.le_refl _,by omega,?_⟩
    constructor
    · have := h.xy; omega
    · exact ⟨h.hx,Ne.symm hpx⟩
    · exact fun hz => h.ngx hz.1
    · exact ⟨hpG,hpy⟩
    · simp [Drop]
    · intro z hzx hzp
      by_cases hzy : z=y
      · subst z; simp [Drop,h.nhy]
      · simp [Drop,hzy,hzp,h.common z hzx hzy]
    · intro z hxz hzp hz
      by_cases hzy : z<y
      · exact h.gap z hxz hzy hz.1
      · by_cases he : z=y
        · subst z; exact h.nhy hz.1
        · have hyz : y<z := by omega
          have hzG := (h.common z (by omega) he).mp hz.1
          have hbz := choice_best hp hz.1 (by omega : p≠z)
          have hcz := choice_best hq hzG (by omega : y≠z)
          unfold Better Eligible at *
          omega

theorem common_suffix {a r s : Nat → Nat} {k l x y : Nat} (hkl : k≤l)
    (he : Adj (Free (run a r k)) (Free (run a s k)) x y)
    (h : ∀ z, k<z → z≤l → r z=s z) :
    Free (run a r l)=Free (run a s l) ∨ ∃ x' y', x'≤x ∧ y≤y' ∧ Adj (Free (run a r l)) (Free (run a s l)) x' y' := by
  induction l with
  | zero =>
    have hk : k=0 := by omega
    subst k
    exact Or.inr ⟨x,y,Nat.le_refl _,Nat.le_refl _,he⟩
  | succ l ih =>
    by_cases hk : k=l+1
    · subst k; exact Or.inr ⟨x,y,Nat.le_refl _,Nat.le_refl _,he⟩
    have hi := ih (by omega) (fun z hz hzl => h z hz (by omega))
    have hr := h (l+1) (by omega) (by omega)
    rcases hi with heq|⟨x',y',hxx',hyy',ha⟩
    · exact Or.inl (free_same_future (k:=l) (l:=l+1) (by omega) heq (by
        intro z hz hzl
        have he : z=l+1 := by omega
        subst z
        exact hr))
    · have hp := pick_spec (run a r l) (a (l+1)) (r (l+1))
      have hq := pick_spec (run a s l) (a (l+1)) (s (l+1))
      rw [hr] at hp
      have hstep := common_adj_step ha hp hq
      rw [run,run,free_cons,free_cons,hr]
      rcases hstep with hstep|⟨x'',y'',hxx'',hyy'',hstep⟩
      · exact Or.inl hstep
      · exact Or.inr ⟨x'',y'',by omega,by omega,hstep⟩

theorem adj_nohole_mono {n x y : Nat} {H G : Holes} (h : Adj H G x y) (hx : 0<x)
    (hH : NoHole n H) : NoHole n G := by
  have hxn : n<x := by
    by_cases hle : x≤n
    · exact False.elim (hH x hx hle h.hx)
    · omega
  intro z hz hzn hg
  exact hH z hz hzn ((h.common z (by omega) (by have := h.xy; omega)).mpr hg)

theorem budget_switch {H : Holes} {a r s p q : Nat}
    (hrs : r≤s) (hp : Choice H a r p) (hq : Choice H a s q) (hne : p≠q) :
    Prev H a q ∧ Next H (a+1) p ∧ r<a-q ∧ a-q≤s := by
  rcases hp with hp|hp <;> rcases hq with hq|hq
  · exact False.elim (hne (prev_unique hp.1 hq.1))
  · have := hq.2 p hp.1.1 hp.1.2.1; omega
  · exact ⟨hq.1,hp.1,hp.2 q hq.1.1 hq.1.2.1,hq.2⟩
  · exact False.elim (hne (next_unique hp.1 hq.1))

theorem run_at (a r : Nat → Nat) {i : Nat} (hi : 0<i) :
    run a r i=pick (run a r (i-1)) (a i) (r i)::run a r (i-1) := by
  have he : i=i-1+1 := by omega
  conv => lhs; rw [he,run,←he]

theorem single_change_mono {n i : Nat} {a r s : Nat → Nat}
    (hi : 0<i) (hin : i≤n) (hr : r i≤s i)
    (he : ∀ z, 0<z → z≤n → z≠i → r z=s z)
    (hs : Success n a r) : Success n a s := by
  have hprefix : run a r (i-1)=run a s (i-1) := run_agree (fun z hz hzi => he z hz (by omega) (by omega))
  let occ := run a r (i-1)
  let p := pick occ (a i) (r i)
  let q := pick occ (a i) (s i)
  have hp := pick_spec occ (a i) (r i)
  have hq := pick_spec occ (a i) (s i)
  have hrunr : run a r i=p::occ := run_at a r hi
  have hruns : run a s i=q::occ := by
    rw [run_at a s hi,←hprefix]
  have he' : ∀ z, i<z → z≤n → r z=s z := fun z hz hzn => he z (by omega) hzn (by omega)
  by_cases hpq : p=q
  · have hh : run a r i=run a s i := by rw [hrunr,hruns,hpq]
    have hfinal := same_future hin hh he'
    unfold Success at *
    rw [←hfinal]
    exact hs
  · obtain ⟨hprev,hnext,_,_⟩ := budget_switch hr hp hq hpq
    have hadj : Adj (Free (run a r i)) (Free (run a s i)) q p := by
      rw [hrunr,hruns,free_cons,free_cons]
      exact initial_adj hprev hnext
    rcases common_suffix hin hadj he' with h|⟨x',y',_,_,h⟩
    · apply (success_iff_nohole _ _ _).mpr
      rw [←h]
      exact (success_iff_nohole _ _ _).mp hs
    · exact (success_iff_nohole _ _ _).mpr (adj_nohole_mono h h.hx.1 ((success_iff_nohole _ _ _).mp hs))

theorem success_mono {n : Nat} {a r s : Nat → Nat}
    (h : ∀ z, 0<z → z≤n → r z≤s z) (hs : Success n a r) : Success n a s := by
  let mix := fun k z => if z≤k then s z else r z
  have hmix : ∀ k, k≤n → Success n a (mix k) := by
    intro k
    induction k with
    | zero =>
      intro _
      have he : run a (mix 0) n=run a r n := run_agree (by intro z hz hzn; simp only [mix,ite_eq_right (by omega : ¬ z≤0)])
      unfold Success at *
      rw [he]
      exact hs
    | succ k ih =>
      intro hkn
      apply single_change_mono (i:=k+1) (r:=mix k) (s:=mix (k+1)) (by omega) hkn
      · simp only [mix,ite_eq_right (by omega : ¬ k+1≤k),ite_eq_left (Nat.le_refl (k+1))]
        exact h (k+1) (by omega) hkn
      · intro z hz hzn hne
        by_cases hzk : z≤k
        · simp only [mix,ite_eq_left hzk,ite_eq_left (by omega : z≤k+1)]
        · simp only [mix,ite_eq_right hzk,ite_eq_right (by omega : ¬ z≤k+1)]
      · exact ih (by omega)
  have hfinal := hmix n (Nat.le_refl _)
  have he : run a (mix n) n=run a s n := run_agree (by intro z hz hzn; simp [mix,hzn])
  unfold Success at *
  rw [he] at hfinal
  exact hfinal

def Replace (r : Nat → Nat) (i x : Nat) : Nat → Nat := fun z => if z=i then x else r z

@[simp] theorem replace_self (r : Nat → Nat) (i x : Nat) : Replace r i x i=x := by simp [Replace]

theorem replace_other {r : Nat → Nat} {i x z : Nat} (h : z≠i) : Replace r i x z=r z := by simp [Replace,h]

theorem replace_prefix (a r : Nat → Nat) {i x : Nat} (hi : 0<i) :
    run a (Replace r i x) (i-1)=run a r (i-1) := run_agree (fun z hz hzi => replace_other (by omega))

theorem replace_at (a r : Nat → Nat) {i x : Nat} (hi : 0<i) :
    run a (Replace r i x) i=pick (run a r (i-1)) (a i) x::run a r (i-1) := by
  rw [run_at a (Replace r i x) hi,replace_prefix a r hi,replace_self]

theorem replace_same_pick {a r : Nat → Nat} {n i x y : Nat} (hi : 0<i) (hin : i≤n)
    (hp : pick (run a r (i-1)) (a i) x=pick (run a r (i-1)) (a i) y) :
    run a (Replace r i x) n=run a (Replace r i y) n := by
  have he : run a (Replace r i x) i=run a (Replace r i y) i := by
    rw [replace_at a r hi,replace_at a r hi,hp]
  apply same_future hin he
  intro z hz hzn
  rw [replace_other (by omega : z≠i),replace_other (by omega : z≠i)]

theorem replace_switch {a r : Nat → Nat} {n i t : Nat} (hi : 0<i) (hin : i≤n) (ht : 0<t)
    (hf : ¬ Success n a (Replace r i (t-1))) (hg : Success n a (Replace r i t)) :
    ∃ x y, Prev (Free (run a r (i-1))) (a i) x ∧ Next (Free (run a r (i-1))) (a i+1) y ∧ a i-x=t := by
  obtain ⟨x,y,hx,hy,he,_⟩ := differing_unit (a:=a) (r:=Replace r i (t-1)) (s:=Replace r i t)
    hi hin (replace_self _ _ _) (replace_self _ _ _) ht (by intro z hz hzn hne; simp [Replace,hne]) hf hg
  rw [replace_prefix a r hi] at hx hy
  exact ⟨x,y,hx,hy,he⟩

theorem replace_below_eq {a r : Nat → Nat} {n i t x : Nat} (hi : 0<i) (hin : i≤n) (ht : 0<t)
    (hf : ¬ Success n a (Replace r i (t-1))) (hg : Success n a (Replace r i t)) (hx : x<t) :
    run a (Replace r i x) n=run a (Replace r i (t-1)) n := by
  obtain ⟨p,q,hp,hq,he⟩ := replace_switch hi hin ht hf hg
  apply replace_same_pick hi hin
  have h1 := pick_eq ((exact_switch hp hq).mpr (Or.inr ⟨(by omega : x<a i-p),rfl⟩))
  have h2 := pick_eq ((exact_switch hp hq).mpr (Or.inr ⟨(by omega : t-1<a i-p),rfl⟩))
  rw [h1,h2]

theorem replace_adj {a r : Nat → Nat} {i t x y : Nat}
    (hi : 0<i) (ht : 0<t)
    (hp : Prev (Free (run a r (i-1))) (a i) x)
    (hq : Next (Free (run a r (i-1))) (a i+1) y) (hd : a i-x=t) :
    Adj (Free (run a (Replace r i (t-1)) i)) (Free (run a (Replace r i t) i)) x y := by
  have he1 := pick_eq ((exact_switch hp hq).mpr (Or.inr ⟨(by omega : t-1<a i-x),rfl⟩))
  have he2 := pick_eq ((exact_switch hp hq).mpr (Or.inl ⟨(by omega : a i-x≤t),rfl⟩))
  rw [replace_at a r hi,replace_at a r hi,he1,he2,free_cons,free_cons]
  exact initial_adj hp hq

theorem replace_rescue_zero {a r : Nat → Nat} {n i t : Nat} (hi : 0<i) (hin : i≤n) (ht : 0<t)
    (hf : ¬ Success n a (Replace r i (t-1))) (hg : Success n a (Replace r i t))
    (hzero : ∀ z, i<z → z≤n → r z=0) :
    UniqueHole n (Free (run a (Replace r i 0) n)) (a i-t) := by
  have hu := singleton_rescue (a:=a) (r:=Replace r i (t-1)) (s:=Replace r i t)
    hi hin ht (replace_self _ _ _) (replace_self _ _ _)
    (by intro z hz hzn hne; simp [Replace,hne])
    (by
      intro z hz hzn
      rw [replace_other (by omega : z≠i),replace_other (by omega : z≠i)]
      exact ⟨hzero z hz hzn,hzero z hz hzn⟩) hf hg
  rw [replace_below_eq hi hin ht hf hg ht]
  exact hu

def PairBudget (base : Nat → Nat) (i j x y : Nat) : Nat → Nat := Replace (Replace base i x) j y

def ZeroBudget : Nat → Nat := fun _ => 0

def TopBudget : Nat → Nat := fun z => z-1

def Legal (n : Nat) (r : Nat → Nat) : Prop := ∀ z, 0<z → z≤n → r z<z

def Pref (n : Nat) (a : Nat → Nat) : Prop := ∀ z, 0<z → z≤n → 0<a z ∧ a z≤n

def Shape (i j t u v : Nat) (r : Nat → Nat) : Prop := if r i<t then u≤r j else v≤r j

def Realizes (n : Nat) (a : Nat → Nat) (i j t u v : Nat) : Prop :=
    Pref n a ∧ ∀ r, Legal n r → (Success n a r ↔ Shape i j t u v r)

def Params (n i j t u v : Nat) : Prop :=
    0<t ∧ t<i ∧ i<j ∧ j≤n ∧ v<u ∧ u≤j ∧ (u=j → 0<v)

def Feasible (i j t u v : Nat) : Prop :=
    u=j ∨ ∃ d, t<d ∧ d≤i ∧ v=u-d

theorem pair_i {base : Nat → Nat} {i j x y : Nat} (hij : i<j) : PairBudget base i j x y i=x := by unfold PairBudget; rw [replace_other (by omega : i≠j),replace_self]

@[simp] theorem pair_j (base : Nat → Nat) (i j x y : Nat) : PairBudget base i j x y j=y := by simp [PairBudget]

theorem pair_other {base : Nat → Nat} {i j x y z : Nat} (hi : z≠i) (hj : z≠j) : PairBudget base i j x y z=base z := by simp [PairBudget,Replace,hi,hj]

theorem pair_legal {base : Nat → Nat} {n i j x y : Nat} (hb : Legal n base) (hx : x<i) (hy : y<j) : Legal n (PairBudget base i j x y) := by
  intro z hz hzn
  by_cases hj : z=j
  · subst z; simpa using hy
  · by_cases hi : z=i
    · subst z; simpa [PairBudget,Replace,hj] using hx
    · rw [pair_other hi hj]; exact hb z hz hzn

theorem zero_legal (n : Nat) : Legal n ZeroBudget := by intro z hz hzn; exact hz

theorem top_legal (n : Nat) : Legal n TopBudget := by intro z hz hzn; unfold TopBudget; omega

theorem pair_success_iff {n i j t u v x y : Nat} {a base : Nat → Nat}
    (hij : i<j) (hr : Realizes n a i j t u v) (hb : Legal n base) (hx : x<i) (hy : y<j) :
    Success n a (PairBudget base i j x y) ↔ (if x<t then u≤y else v≤y) := by
  have h := hr.2 _ (pair_legal hb hx hy)
  simpa [Shape,pair_i hij] using h

theorem pair_comm {base : Nat → Nat} {i j x y : Nat} (hij : i<j) :
    PairBudget base i j x y = Replace (Replace base j y) i x := by
  funext z
  by_cases hi : z=i
  · subst z; simp [pair_i hij]
  · by_cases hj : z=j
    · subst z; simp [Replace,hi]
    · simp [PairBudget,Replace,hi,hj]

theorem pair_prefix_i {base : Nat → Nat} {a : Nat → Nat} {i j x y : Nat} (hij : i<j) :
    run a (PairBudget base i j x y) (i-1)=run a base (i-1) := run_agree (fun z hz hzi => pair_other (by omega) (by omega))

theorem pair_prefix_j {base : Nat → Nat} {a : Nat → Nat} {i j x y : Nat} (hj : 0<j) :
    run a (PairBudget base i j x y) (j-1)=run a (Replace base i x) (j-1) := replace_prefix a _ hj

theorem maxhole_unique {n x y : Nat} {H : Holes} (hx : MaxHole H n x) (hy : MaxHole H n y) : x=y := by
  have := hx.2.2 y hy.1 hy.2.1
  have := hy.2.2 x hx.1 hx.2.1
  omega

theorem adj_maxhole {n x y : Nat} {H G : Holes} (h : Adj H G x y) (hx : MaxHole H n x) (hyn : y≤n) : MaxHole G n y := by
  refine ⟨h.gy,hyn,?_⟩
  intro z hz hzn
  by_cases he : z=y
  · omega
  · by_cases he' : z=x
    · subst z; exact False.elim (h.ngx hz)
    · have := hx.2.2 z ((h.common z he' he).mpr hz) hzn
      have := h.xy
      omega

theorem pair_switch_for_base {n i j t u v : Nat} {a base : Nat → Nat}
    (hp : Params n i j t u v) (hr : Realizes n a i j t u v) (hb : Legal n base) :
    ∃ x y, Prev (Free (run a base (i-1))) (a i) x ∧ Next (Free (run a base (i-1))) (a i+1) y ∧ a i-x=t := by
  rcases hp with ⟨ht,hti,hij,hjn,hvu,huj,hcond⟩
  have hf : ¬ Success n a (PairBudget base i j (t-1) v) := by
    rw [pair_success_iff hij hr hb (by omega : t-1<i) (by omega : v<j)]
    simp only [ite_eq_left (by omega : t-1<t)]
    omega
  have hg : Success n a (PairBudget base i j t v) := by
    rw [pair_success_iff hij hr hb hti (by omega : v<j)]
    simp
  rw [pair_comm hij] at hf hg
  obtain ⟨x,y,hx,hy,hd⟩ := replace_switch (by omega : 0<i) (by omega : i≤n) ht hf hg
  have he : run a (Replace base j v) (i-1)=run a base (i-1) := run_agree (fun z hz hzi => replace_other (by omega))
  rw [he] at hx hy
  exact ⟨x,y,hx,hy,hd⟩

theorem pair_adj_start {a base : Nat → Nat} {i j t y0 x y : Nat}
    (hij : i<j) (hi : 0<i) (ht : 0<t)
    (hx : Prev (Free (run a base (i-1))) (a i) x)
    (hy : Next (Free (run a base (i-1))) (a i+1) y) (hd : a i-x=t) :
    Adj (Free (run a (PairBudget base i j (t-1) y0) i)) (Free (run a (PairBudget base i j t y0) i)) x y := by
  have he1 : run a (PairBudget base i j (t-1) y0) i=run a (Replace base i (t-1)) i := run_agree (fun z hz hzi => replace_other (by omega))
  have he2 : run a (PairBudget base i j t y0) i=run a (Replace base i t) i := run_agree (fun z hz hzi => replace_other (by omega))
  rw [he1,he2]
  exact replace_adj hi ht hx hy hd

theorem pair_j_rescue_hole {n i j t u v x w : Nat} {a : Nat → Nat}
    (hp : Params n i j t u v) (hr : Realizes n a i j t u v)
    (hxi : x<i) (hw : 0<w) (hwj : w<j) (hrow : (if x<t then u else v)=w) :
    UniqueHole n (Free (run a (PairBudget ZeroBudget i j x 0) n)) (a j-w) := by
  rcases hp with ⟨ht,hti,hij,hjn,hvu,huj,hcond⟩
  have hf : ¬ Success n a (PairBudget ZeroBudget i j x (w-1)) := by
    rw [pair_success_iff hij hr (zero_legal n) hxi (by omega : w-1<j)]
    by_cases hxt : x<t
    · simp [hxt] at hrow ⊢; omega
    · simp [hxt] at hrow ⊢; omega
  have hg : Success n a (PairBudget ZeroBudget i j x w) := by
    rw [pair_success_iff hij hr (zero_legal n) hxi hwj]
    by_cases hxt : x<t
    · simp [hxt] at hrow ⊢; omega
    · simp [hxt] at hrow ⊢; omega
  exact replace_rescue_zero (a:=a) (r:=Replace ZeroBudget i x) (by omega) hjn hw hf hg
    (fun z hz hzn => replace_other (by omega))

theorem low_hole_identification {n i j t u v : Nat} {a : Nat → Nat}
    (hp : Params n i j t u v) (hr : Realizes n a i j t u v) (huj' : u<j) :
    a i-t=a j-u := by
  obtain ⟨ht,hti,hij,hjn,hvu,huj,hcond⟩ := hp
  have hp : Params n i j t u v := ⟨ht,hti,hij,hjn,hvu,huj,hcond⟩
  let r := PairBudget ZeroBudget i j (t-1) 0
  let s := PairBudget ZeroBudget i j t 0
  have h0 : UniqueHole n (Free (run a r n)) (a j-u) := pair_j_rescue_hole hp hr (by omega) (by omega) huj'
    (by simp only [ite_eq_left (by omega : t-1<t)])
  obtain ⟨x,y,hx,hy,hd⟩ := pair_switch_for_base hp hr (zero_legal n)
  have hadj : Adj (Free (run a r i)) (Free (run a s i)) x y := pair_adj_start hij (by omega) ht hx hy hd
  have hforward : ∀ z, i<z → z≤n → r z=0 ∧ s z=0 := by
    intro z hz hzn
    by_cases hjz : z=j
    · subst z; simp [r,s]
    · exact ⟨pair_other (by omega) hjz,pair_other (by omega) hjz⟩
  have hh : Free (run a r n) (a j-u) := (h0.2.2 _ h0.1 h0.2.1).mpr rfl
  have hs : ¬ Free (run a s n) (a j-u) := by
    by_cases hv0 : v=0
    · have hg : Success n a s := by
        unfold s
        rw [pair_success_iff hij hr (zero_legal n) hti (by omega : 0<j)]
        simp [hv0]
      exact (success_iff_nohole _ _ _).mp hg _ h0.1 h0.2.1
    · have h1 : UniqueHole n (Free (run a s n)) (a j-v) := pair_j_rescue_hole hp hr hti (by omega) (by omega)
        (by simp)
      intro hg
      have he := (h1.2.2 _ h0.1 h0.2.1).mp hg
      have hp0 := h0.1
      omega
  rcases forward_suffix (by omega : i≤n) hadj hforward with he|⟨y',_,he⟩
  · exact False.elim (hs (he ▸ hh))
  · have hxeq : a j-u=x := by
      by_cases hxx : a j-u=x
      · exact hxx
      · by_cases hyy : a j-u=y'
        · exact False.elim (he.nhy (hyy ▸ hh))
        · exact False.elim (hs ((he.common _ hxx hyy).mp hh))
    have hxa := hx.2.1
    omega

theorem pair_forced_max {n i j t u v x w : Nat} {a : Nat → Nat}
    (hp : Params n i j t u v) (hr : Realizes n a i j t u v)
    (hxi : x<i) (hw : 0<w) (hwj : w<j) (hrow : (if x<t then u else v)=w) :
    MaxHole (Free (run a (Replace TopBudget i x) (j-1))) n (a j-w) := by
  rcases hp with ⟨ht,hti,hij,hjn,hvu,huj,hcond⟩
  have hf : ¬ Success n a (PairBudget TopBudget i j x (w-1)) := by
    rw [pair_success_iff hij hr (top_legal n) hxi (by omega : w-1<j)]
    by_cases hxt : x<t
    · simp [hxt] at hrow ⊢; omega
    · simp [hxt] at hrow ⊢; omega
  have hg : Success n a (PairBudget TopBudget i j x w) := by
    rw [pair_success_iff hij hr (top_legal n) hxi hwj]
    by_cases hxt : x<t
    · simp [hxt] at hrow ⊢; omega
    · simp [hxt] at hrow ⊢; omega
  have hm := forced_maxhole (a:=a) (r:=PairBudget TopBudget i j x (w-1)) (s:=PairBudget TopBudget i j x w)
    (by omega : 0<j) hjn hw (hr.1 j (by omega) hjn).2 (pair_j _ _ _ _ _) (pair_j _ _ _ _ _)
    (by intro z hz hzj; unfold PairBudget; rw [replace_other (by omega : z≠j),replace_other (by omega : z≠j)])
    (by intro z hz hzn; exact ⟨(hr.1 z (by omega) hzn).2,pair_other (by omega) (by omega)⟩) hf hg
  rw [pair_prefix_j (by omega : 0<j)] at hm
  exact hm

/-- The nontrivial direction of the complete two-coordinate inverse theorem.
    No assumption about a sorted preference word is made. -/
theorem pair_necessary {n i j t u v : Nat} {a : Nat → Nat}
    (hp : Params n i j t u v) (hr : Realizes n a i j t u v) : Feasible i j t u v := by
  obtain ⟨ht,hti,hij,hjn,hvu,huj,hcond⟩ := hp
  have hp : Params n i j t u v := ⟨ht,hti,hij,hjn,hvu,huj,hcond⟩
  by_cases he : u=j
  · exact Or.inl he
  have hu : u<j := by omega
  have hident := low_hole_identification hp hr hu
  let r := Replace TopBudget i (t-1)
  let s := Replace TopBudget i t
  obtain ⟨x,y,hx,hy,hd⟩ := pair_switch_for_base hp hr (top_legal n)
  have hxid : x=a j-u := by have := hx.2.1; omega
  have hm : MaxHole (Free (run a r (j-1))) n x := by
    rw [hxid]
    exact pair_forced_max hp hr (by omega) (by omega) hu (by simp only [ite_eq_left (by omega : t-1<t)])
  have hadj : Adj (Free (run a r i)) (Free (run a s i)) x y := replace_adj (by omega) ht hx hy hd
  have hfinal := full_suffix (by omega : i≤j-1) hadj
    (fun z hz hzl => ⟨replace_other (by omega),replace_other (by omega)⟩) hm.1
  have hsu : Success n a (PairBudget TopBudget i j (t-1) u) := by
    rw [pair_success_iff hij hr (top_legal n) (by omega : t-1<i) hu]
    simp only [ite_eq_left (by omega : t-1<t),Nat.le_refl]
  have hyin : y∈run a r i := by
    unfold r
    rw [replace_at a TopBudget (by omega : 0<i)]
    have heq := pick_eq ((exact_switch hx hy).mpr (Or.inr ⟨(by omega : t-1<a i-x),rfl⟩))
    rw [heq,List.mem_cons]
    exact Or.inl rfl
  have hpre : run a (PairBudget TopBudget i j (t-1) u) i=run a r i := run_agree (fun z hz hzi => replace_other (by omega))
  have hyn : y≤n := by
    apply success_prefix (by omega : i≤n) hsu y
    rw [hpre]; exact hyin
  have hmy := adj_maxhole hfinal hm hyn
  have hgap := initial_gap_capacity hx hy
  rw [run_length] at hgap
  have hlt : t<y-x := by have := hx.2.1; have := hy.2.1; omega
  have hle : y-x≤i := by omega
  right
  refine ⟨y-x,hlt,hle,?_⟩
  by_cases hv : v=0
  · have hsuc : Success n a (PairBudget TopBudget i j t 0) := by
      rw [pair_success_iff hij hr (top_legal n) hti (by omega : 0<j)]
      simp [hv]
    have hprej : run a (PairBudget TopBudget i j t 0) j=pick (run a s (j-1)) (a j) 0::run a s (j-1) := replace_at a s (by omega)
    have hpn : pick (run a s (j-1)) (a j) 0≤n := by
      apply success_prefix hjn hsuc
      rw [hprej,List.mem_cons]; exact Or.inl rfl
    have hay := (finite_choice_iff (hr.1 j (by omega) hjn).2 hmy (pick_spec (run a s (j-1)) (a j) 0)).mp hpn
    have hpos : 0<x := hm.1.1
    omega
  · have hm' : MaxHole (Free (run a s (j-1))) n (a j-v) := pair_forced_max hp hr hti (by omega) (by omega) (by simp)
    have hyeq := maxhole_unique hmy hm'
    have hpos : 0<x := hm.1.1
    omega

theorem choice_lucky {H : Holes} {a r : Nat} (ha : H a) : Choice H a r a :=
  Or.inl ⟨⟨ha,Nat.le_refl _,by intros; assumption⟩,by omega⟩

theorem pick_lucky {occ : List Nat} {a r : Nat} (h : Free occ a) : pick occ a r=a := pick_eq (choice_lucky h)

theorem pref_occupied {a r : Nat → Nat} {k l : Nat} (hk : 0<k) (hkl : k≤l) (ha : 0<a k) : a k∈run a r l := by
  apply run_subset hkl
  rw [run_at a r hk,List.mem_cons]
  by_cases hm : a k∈run a r (k-1)
  · exact Or.inr hm
  · exact Or.inl (pick_lucky ⟨ha,hm⟩).symm

theorem lucky_prefix {a r : Nat → Nat} {k : Nat}
    (ha : ∀ l, 0<l → l≤k → 0<a l)
    (hinj : ∀ p q, 0<p → p<q → q≤k → a p≠a q) :
    ∀ z, z∈run a r k ↔ ∃ l, 0<l ∧ l≤k ∧ z=a l := by
  induction k with
  | zero =>
    intro z
    simp only [run,List.not_mem_nil,false_iff]
    rintro ⟨l,hl,hlk,_⟩
    omega
  | succ k ih =>
    have he := ih (fun l hl hlk => ha l hl (by omega)) (fun p q hp hpq hqk => hinj p q hp hpq (by omega))
    have hf : Free (run a r k) (a (k+1)) := by
      refine ⟨ha (k+1) (by omega) (by omega),?_⟩
      intro hm
      obtain ⟨l,hl,hlk,heq⟩ := (he _).mp hm
      exact hinj l (k+1) hl (by omega) (by omega) heq.symm
    intro z
    rw [run,pick_lucky (r:=r (k+1)) hf,List.mem_cons,he]
    constructor
    · intro h
      rcases h with hz|⟨l,hl,hlk,hz⟩
      · exact ⟨k+1,by omega,by omega,hz⟩
      · exact ⟨l,hl,by omega,hz⟩
    · intro h
      obtain ⟨l,hl,hlk,hz⟩ := h
      by_cases hl' : l=k+1
      · subst l; exact Or.inl hz
      · exact Or.inr ⟨l,hl,by omega,hz⟩

-- If the remaining preferences are 1,2,..., every subsequent move stays
-- in the street.  Earlier occurrences of these preferences fill all holes
-- strictly below the current preference, independently of budgets.
theorem ascending_tail_success {n k : Nat} {a r : Nat → Nat} (hk : k≤n)
    (hp : ∀ z∈run a r k, z≤n) (ha : ∀ z, k<z → z≤n → a z=z-k) : Success n a r := by
  have aux : ∀ l, k≤l → l≤n → ∀ z∈run a r l, z≤n := by
    intro l
    induction l with
    | zero => simp [run]
    | succ l ih =>
      intro hkl hln
      by_cases he : k=l+1
      · subst k; exact hp
      have hl := ih (by omega) (by omega)
      obtain ⟨m,hm⟩ := maxhole_exists (a:=a) (r:=r) (by omega : l<n)
      have ha' := ha (l+1) (by omega) hln
      have hma : a (l+1)≤m := by
        by_cases hlt : m<a (l+1)
        · have hmpos : 0<m := hm.1.1
          have hax := ha (k+m) (by omega) (by omega)
          have hocc := pref_occupied (a:=a) (r:=r) (k:=k+m) (l:=l) (by omega) (by omega) (by omega)
          have heq : a (k+m)=m := by omega
          exact False.elim (hm.1.2 (heq ▸ hocc))
        · omega
      have hpn := (finite_choice_iff (by omega : a (l+1)≤n) hm (pick_spec (run a r l) (a (l+1)) (r (l+1)))).mpr (by omega : a (l+1)≤m+r (l+1))
      intro z hz
      rw [run,List.mem_cons] at hz
      rcases hz with hz|hz
      · subst z; exact hpn
      · exact hl z hz
  exact aux n hk (Nat.le_refl _)

/-- The explicit finite-u realizer, h = n-j+1, d in [t+1,i]. -/
def FiniteWord (n i j t u d : Nat) (k : Nat) : Nat :=
  let h := n-j+1
  if k<i then h+k+(if k<d then 0 else 1)
  else if k=i then h+t
  else if k<j then h+k
  else if k=j then h+u
  else k-j

theorem finite_word_pref {n i j t u d : Nat} (hij : i<j) (hjn : j≤n) (htd : t<d) (hdi : d≤i) (hu : u<j) : Pref n (FiniteWord n i j t u d) := by
  intro k hk hkn
  simp only [FiniteWord]
  split
  · split <;> omega
  · split
    · omega
    · split
      · omega
      · split <;> omega

theorem finite_word_initial {n i j t u d : Nat} {r : Nat → Nat} (_hij : i<j) (hjn : j≤n) (hd : 0<d) (hdi : d≤i) :
    ∀ z, z∈run (FiniteWord n i j t u d) r (i-1) ↔ n-j+1<z ∧ z≤n-j+1+i ∧ z≠n-j+1+d := by
  let a := FiniteWord n i j t u d
  let h := n-j+1
  have hprefix : ∀ k, 0<k → k<i → a k=h+k+(if k<d then 0 else 1) := by
    intro k hk hki; unfold a FiniteWord; rw [ite_eq_left hki]
  have he := lucky_prefix (a:=a) (r:=r) (k:=i-1)
    (by intro k hk hki; rw [hprefix k hk (by omega)]; omega)
    (by
      intro p q hp hpq hqi
      rw [hprefix p hp (by omega),hprefix q (by omega) (by omega)]
      by_cases hqd : q<d
      · rw [ite_eq_left hqd,ite_eq_left (by omega : p<d)]; omega
      · rw [ite_eq_right hqd]
        split <;> omega)
  intro z
  change z∈run a r (i-1) ↔ h<z ∧ z≤h+i ∧ z≠h+d
  rw [he]
  constructor
  · rintro ⟨k,hk,hki,rfl⟩
    rw [hprefix k hk (by omega)]
    split <;> omega
  · intro hz
    by_cases hzd : z<h+d
    · refine ⟨z-h,by omega,by omega,?_⟩
      rw [hprefix (z-h) (by omega) (by omega),ite_eq_left (by omega : z-h<d)]
      omega
    · refine ⟨z-h-1,by omega,by omega,?_⟩
      rw [hprefix (z-h-1) (by omega) (by omega),ite_eq_right (by omega : ¬ z-h-1<d)]
      omega

-- The two branches occupy the entire upper interval through stage k, with
-- exactly one of h and h+d remaining free.  This holds for ALL allowances.
theorem finite_word_block {n i j t u d : Nat} {r : Nat → Nat}
    (hij : i<j) (hjn : j≤n) (ht : 0<t) (htd : t<d) (hdi : d≤i) :
    ∀ k, i≤k → k<j → ∀ z,
      z∈run (FiniteWord n i j t u d) r k ↔
        if r i<t then n-j+1<z ∧ z≤n-j+1+k
        else n-j+1≤z ∧ z≤n-j+1+k ∧ z≠n-j+1+d := by
  let a := FiniteWord n i j t u d
  let h := n-j+1
  have hbefore := finite_word_initial (r:=r) (t:=t) (u:=u) hij hjn (by omega : 0<d) hdi
  have ha_i : a i=h+t := by
    unfold a FiniteWord
    rw [ite_eq_right (by omega : ¬ i<i),ite_eq_left rfl]
  have hprev : Prev (Free (run a r (i-1))) (a i) h := by
    rw [ha_i]
    refine ⟨⟨by omega,?_⟩,by omega,?_⟩
    · intro hm; have := (hbefore h).mp hm; omega
    · intro z hz hza
      by_cases hzh : z≤h
      · exact hzh
      · exact False.elim (hz.2 ((hbefore z).mpr ⟨by omega,by omega,by omega⟩))
  have hnext : Next (Free (run a r (i-1))) (a i+1) (h+d) := by
    rw [ha_i]
    refine ⟨⟨by omega,?_⟩,by omega,?_⟩
    · intro hm; have := (hbefore (h+d)).mp hm; omega
    · intro z hz hza
      by_cases hzh : h+d≤z
      · exact hzh
      · exact False.elim (hz.2 ((hbefore z).mpr ⟨by omega,by omega,by omega⟩))
  have hbase : ∀ z, z∈run a r i ↔
        if r i<t then h<z ∧ z≤h+i else h≤z ∧ z≤h+i ∧ z≠h+d := by
    intro z
    rw [run_at a r (by omega : 0<i),List.mem_cons]
    by_cases hr : r i<t
    · have hp := pick_eq ((exact_switch hprev hnext).mpr (Or.inr ⟨(by omega : r i<a i-h),rfl⟩))
      rw [hp,ite_eq_left hr,hbefore]
      omega
    · have hp := pick_eq ((exact_switch hprev hnext).mpr (Or.inl ⟨(by omega : a i-h≤r i),rfl⟩))
      rw [hp,ite_eq_right hr,hbefore]
      omega
  intro k
  induction k with
  | zero => intro hki hkj; omega
  | succ k ih =>
    intro hki hkj z
    by_cases he : i=k+1
    · subst i; exact hbase z
    have hl := ih (by omega) (by omega)
    have ha_k : a (k+1)=h+k+1 := by
      unfold a FiniteWord
      rw [ite_eq_right (by omega : ¬ k+1<i),ite_eq_right (by omega : k+1≠i),ite_eq_left hkj]
      omega
    have hf : Free (run a r k) (a (k+1)) := by
      refine ⟨by omega,?_⟩
      intro hm
      have hh := (hl _).mp hm
      rw [ha_k] at hh
      split at hh <;> omega
    rw [run,pick_lucky (r:=r (k+1)) hf,List.mem_cons,ha_k,hl]
    split <;> omega

theorem finite_word_realizes {n i j t u v d : Nat} (hp : Params n i j t u v) (hu : u<j)
    (htd : t<d) (hdi : d≤i) (hv : v=u-d) : Realizes n (FiniteWord n i j t u d) i j t u v := by
  obtain ⟨ht,hti,hij,hjn,hvu,huj,hcond⟩ := hp
  let a := FiniteWord n i j t u d
  let h := n-j+1
  have ha := finite_word_pref (n:=n) hij hjn htd hdi hu
  refine ⟨ha,?_⟩
  intro r hr
  have hblock := finite_word_block (r:=r) (u:=u) hij hjn ht htd hdi (j-1) (by omega) (by omega)
  have hap : a j=h+u := by
    unfold a FiniteWord
    rw [ite_eq_right (by omega : ¬ j<i),ite_eq_right (by omega : j≠i),ite_eq_right (by omega : ¬ j<j),ite_eq_left rfl]
  let m := if r i<t then h else h+d
  have hm : MaxHole (Free (run a r (j-1))) n m := by
    by_cases hri : r i<t
    · have hblock' : ∀ z, z∈run a r (j-1) ↔ h<z ∧ z≤h+(j-1) := by
        intro z; simpa only [ite_eq_left hri] using hblock z
      have he : m=h := by simp only [m,ite_eq_left hri]
      rw [he]
      refine ⟨⟨by omega,?_⟩,by omega,?_⟩
      · intro hm; have := (hblock' h).mp hm; omega
      · intro z hz hzn
        by_cases hzh : z≤h
        · exact hzh
        · exact False.elim (hz.2 ((hblock' z).mpr ⟨by omega,by omega⟩))
    · have hblock' : ∀ z, z∈run a r (j-1) ↔ h≤z ∧ z≤h+(j-1) ∧ z≠h+d := by
        intro z; simpa only [ite_eq_right hri] using hblock z
      have he : m=h+d := by simp only [m,ite_eq_right hri]
      rw [he]
      refine ⟨⟨by omega,?_⟩,by omega,?_⟩
      · intro hm; have := (hblock' (h+d)).mp hm; omega
      · intro z hz hzn
        by_cases hzh : z≤h+d
        · exact hzh
        · exact False.elim (hz.2 ((hblock' z).mpr ⟨by omega,by omega,by omega⟩))
  have hprefix : ∀ z∈run a r (j-1), z≤n := by
    intro z hz
    have hb := (hblock z).mp hz
    split at hb <;> omega
  have hstep : pick (run a r (j-1)) (a j) (r j)≤n ↔ Shape i j t u v r := by
    rw [finite_choice_iff (ha j (by omega) hjn).2 hm (pick_spec (run a r (j-1)) (a j) (r j))]
    change a j≤m+r j ↔ Shape i j t u v r
    rw [hap]
    unfold Shape m
    by_cases hh : r i<t
    · rw [ite_eq_left hh,ite_eq_left hh]; omega
    · rw [ite_eq_right hh,ite_eq_right hh]; omega
  constructor
  · intro hs
    apply hstep.mp
    apply success_prefix hjn hs
    rw [run_at a r (by omega : 0<j),List.mem_cons]
    exact Or.inl rfl
  · intro hs
    have hjok := hstep.mpr hs
    apply ascending_tail_success hjn (a:=a) (r:=r)
    · intro z hz
      rw [run_at a r (by omega : 0<j),List.mem_cons] at hz
      rcases hz with hz|hz
      · subst z; exact hjok
      · exact hprefix z hz
    · intro z hz hzn
      unfold a FiniteWord
      rw [ite_eq_right (by omega : ¬ z<i),ite_eq_right (by omega : z≠i),ite_eq_right (by omega : ¬ z<j),ite_eq_right (by omega : z≠j)]

-- All principal thresholds have the simple rightmost-spot construction.
def PrincipalWord (n : Nat) (b : Nat → Nat) (k : Nat) : Nat := n-k+1+b k

theorem principal_word_pref {n : Nat} {b : Nat → Nat} (hb : Legal n b) : Pref n (PrincipalWord n b) := by
  intro k hk hkn
  have := hb k hk hkn
  unfold PrincipalWord
  omega

theorem principal_prefix {n k : Nat} {b r : Nat → Nat} (hb : Legal n b) (hkn : k≤n) :
    ((∀ z∈run (PrincipalWord n b) r k, z≤n) ↔ ∀ l, 0<l → l≤k → b l≤r l) ∧
    ((∀ z∈run (PrincipalWord n b) r k, z≤n) → ∀ z, z∈run (PrincipalWord n b) r k ↔ n-k<z ∧ z≤n) := by
  let a := PrincipalWord n b
  induction k with
  | zero =>
    constructor
    · constructor
      · intro _ l hl hlk; omega
      · intro _; simp [run]
    · intro _ z
      simp [run]
  | succ k ih =>
    obtain ⟨ih1,ih2⟩ := ih (by omega)
    let P := ∀ z∈run a r k, z≤n
    let Q := ∀ z∈run a r (k+1), z≤n
    have hstep : P → ((pick (run a r k) (a (k+1)) (r (k+1))≤n ↔ b (k+1)≤r (k+1)) ∧
      (b (k+1)≤r (k+1) → pick (run a r k) (a (k+1)) (r (k+1))=n-k)) := by
      intro hp
      have hocc := ih2 hp
      have hm : MaxHole (Free (run a r k)) n (n-k) := by
        refine ⟨⟨by omega,?_⟩,by omega,?_⟩
        · intro hmem; have := (hocc _).mp hmem; omega
        · intro z hz hzn
          by_cases hle : z≤n-k
          · exact hle
          · exact False.elim (hz.2 ((hocc z).mpr ⟨by omega,hzn⟩))
      have ha' : a (k+1)=n-k+b (k+1) := by unfold a PrincipalWord; omega
      constructor
      · rw [finite_choice_iff (principal_word_pref hb (k+1) (by omega) hkn).2 hm (pick_spec (run a r k) (a (k+1)) (r (k+1)))]
        change a (k+1)≤n-k+r (k+1) ↔ b (k+1)≤r (k+1)
        rw [ha']
        omega
      · intro hh
        apply pick_eq
        left
        refine ⟨⟨hm.1,by omega,?_⟩,by omega⟩
        intro z hz hza
        have ha_le : a (k+1)≤n := (principal_word_pref hb (k+1) (by omega) hkn).2
        exact hm.2.2 z hz (by omega)
    have hpq : Q ↔ P ∧ pick (run a r k) (a (k+1)) (r (k+1))≤n := by
      constructor
      · intro hq
        exact ⟨fun z hz => hq z (by rw [run,List.mem_cons]; exact Or.inr hz),hq _ (by rw [run,List.mem_cons]; exact Or.inl rfl)⟩
      · rintro ⟨hp,hd⟩ z hz
        rw [run,List.mem_cons] at hz
        rcases hz with hz|hz
        · subst z; exact hd
        · exact hp z hz
    constructor
    · constructor
      · intro hq l hl hlk
        obtain ⟨hp,hd⟩ := hpq.mp hq
        by_cases he : l=k+1
        · subst l; exact (hstep hp).1.mp hd
        · exact (ih1.mp hp) l hl (by omega)
      · intro hr
        have hp : P := ih1.mpr (fun l hl hlk => hr l hl (by omega))
        exact hpq.mpr ⟨hp,(hstep hp).1.mpr (hr (k+1) (by omega) (by omega))⟩
    · intro hq z
      obtain ⟨hp,hd⟩ := hpq.mp hq
      have he := (hstep hp).2 ((hstep hp).1.mp hd)
      rw [run,he,List.mem_cons,ih2 hp z]
      omega

theorem principal_word_success {n : Nat} {b r : Nat → Nat} (hb : Legal n b) :
    Success n (PrincipalWord n b) r ↔ ∀ l, 0<l → l≤n → b l≤r l := (principal_prefix hb (Nat.le_refl n)).1

theorem conjunction_realizes {n i j t u v : Nat} (hp : Params n i j t u v) (hu : u=j) :
    Realizes n (PrincipalWord n (PairBudget ZeroBudget i j t v)) i j t u v := by
  obtain ⟨ht,hti,hij,hjn,hvu,huj,hcond⟩ := hp
  let b := PairBudget ZeroBudget i j t v
  have hb : Legal n b := pair_legal (zero_legal n) hti (by omega)
  refine ⟨principal_word_pref hb,?_⟩
  intro r hr
  rw [principal_word_success hb]
  unfold Shape
  have he : (∀ l, 0<l → l≤n → b l≤r l) ↔ t≤r i ∧ v≤r j := by
    constructor
    · intro h
      have hi := h i (by omega) (by omega)
      have hj := h j (by omega) hjn
      unfold b at hi hj
      rw [pair_i hij] at hi
      rw [pair_j] at hj
      exact ⟨hi,hj⟩
    · rintro ⟨hi,hj⟩ l hl hln
      by_cases hjl : l=j
      · subst l; simpa [b] using hj
      · by_cases hil : l=i
        · subst l; simpa only [b,pair_i hij] using hi
        · unfold b
          rw [pair_other hil hjl]
          exact Nat.zero_le _
  rw [he]
  have hjr := hr j (by omega) hjn
  split <;> omega

/-- Exact, universal inverse-realizability classification for the two-row
    staircase form.  In particular, the necessity is not merely verified on
    a finite test universe, and every feasible instance has an explicit word. -/
theorem two_coordinate_iff {n i j t u v : Nat} (hp : Params n i j t u v) :
    (∃ a, Realizes n a i j t u v) ↔ Feasible i j t u v := by
  constructor
  · rintro ⟨a,ha⟩; exact pair_necessary hp ha
  · intro hf
    rcases hf with he|⟨d,hd,hdi,hv⟩
    · exact ⟨_,conjunction_realizes hp he⟩
    · by_cases hu : u=j
      · exact ⟨_,conjunction_realizes hp hu⟩
      · have hu' : u<j := by have := hp.2.2.2.2.2.1; omega
        exact ⟨_,finite_word_realizes hp hu' hd hdi hv⟩

def DependsTwo (n : Nat) (a : Nat → Nat) (i j : Nat) : Prop :=
    ∀ r s, Legal n r → Legal n s → r i=s i → r j=s j → (Success n a r ↔ Success n a s)

def Essential (n : Nat) (a : Nat → Nat) (i : Nat) : Prop :=
    ∃ r s, Legal n r ∧ Legal n s ∧
      (∀ z, 0<z → z≤n → z≠i → r z=s z) ∧ Success n a r ∧ ¬ Success n a s

theorem pair_mono {n i j x x' y y' : Nat} {a base : Nat → Nat} (hij : i<j)
    (hx : x≤x') (hy : y≤y') (hs : Success n a (PairBudget base i j x y)) :
    Success n a (PairBudget base i j x' y') := by
  apply success_mono _ hs
  intro z hz hzn
  by_cases hjz : z=j
  · subst z; simpa using hy
  · by_cases hiz : z=i
    · subst z; simpa only [pair_i hij] using hx
    · rw [pair_other hiz hjz,pair_other hiz hjz]
      exact Nat.le_refl _

theorem row_threshold (n i j x : Nat) (a base : Nat → Nat) (hij : i<j) :
    ∃ u, u≤j ∧ ∀ y, y<j → (Success n a (PairBudget base i j x y) ↔ u≤y) := by
  classical
  by_cases he : ∃ y, y<j ∧ Success n a (PairBudget base i j x y)
  · obtain ⟨u,hu,hmin⟩ := least_exists _ he
    refine ⟨u,by have := hu.1; omega,?_⟩
    intro y hy
    constructor
    · intro hs; exact hmin y ⟨hy,hs⟩
    · intro h; exact pair_mono hij (Nat.le_refl x) h hu.2
  · refine ⟨j,Nat.le_refl _,?_⟩
    intro y hy
    constructor
    · intro hs; exact False.elim (he ⟨y,hy,hs⟩)
    · intro h; omega

theorem essential_pair_rows {n i j : Nat} {a : Nat → Nat} (hi : 0<i) (hij : i<j) (hjn : j≤n)
    (hdep : DependsTwo n a i j) (hei : Essential n a i) :
    ∃ y, y<j ∧ ¬ Success n a (PairBudget ZeroBudget i j 0 y) ∧ Success n a (PairBudget ZeroBudget i j (i-1) y) := by
  obtain ⟨r,s,hr,hs,he,hgood,hbad⟩ := hei
  have hy : r j=s j := he j (by omega) hjn (by omega)
  refine ⟨r j,hr j (by omega) hjn,?_,?_⟩
  · intro h
    have hl := pair_mono hij (Nat.zero_le (s i)) (Nat.le_refl (r j)) h
    apply hbad
    exact (hdep s _ hs (pair_legal (zero_legal n) (hs i hi (by omega)) (hr j (by omega) hjn))
      (by rw [pair_i hij]) (by rw [pair_j,hy])).mpr hl
  · have hl := (hdep r _ hr (pair_legal (zero_legal n) (hr i hi (by omega)) (hr j (by omega) hjn))
      (by rw [pair_i hij]) (by rw [pair_j])).mp hgood
    exact pair_mono hij (by have := hr i hi (by omega : i≤n); omega) (Nat.le_refl (r j)) hl

-- A nonconstant first-coordinate effect forces a single actual switch t,
-- valid for every possible second-coordinate allowance.
theorem first_row_switch {n i j : Nat} {a : Nat → Nat} (hi : 0<i) (hij : i<j) (hjn : j≤n)
    (hdep : DependsTwo n a i j) (hei : Essential n a i) :
    ∃ t, 0<t ∧ t<i ∧ ∀ x y, x<i → y<j →
      (Success n a (PairBudget ZeroBudget i j x y) ↔
        if x<t then Success n a (PairBudget ZeroBudget i j 0 y)
        else Success n a (PairBudget ZeroBudget i j (i-1) y)) := by
  obtain ⟨y0,hy0,hbad,hgood⟩ := essential_pair_rows hi hij hjn hdep hei
  rw [pair_comm hij] at hbad hgood
  let base := Replace ZeroBudget j y0
  let occ := run a base (i-1)
  let p := pick occ (a i) 0
  let q := pick occ (a i) (i-1)
  have hpq : p≠q := by
    intro h
    have he := replace_same_pick (a:=a) (r:=base) (n:=n) hi (by omega : i≤n) h
    apply hbad
    unfold Success at *
    rw [he]
    exact hgood
  obtain ⟨hx,hy,ht0,ht1⟩ := budget_switch (by omega : 0≤i-1) (pick_spec occ (a i) 0) (pick_spec occ (a i) (i-1)) hpq
  let t := a i-q
  have hprefix : ∀ y, run a (Replace ZeroBudget j y) (i-1)=occ := by
    intro y
    apply run_agree
    intro z hz hzi
    rw [replace_other (by omega : z≠j)]
    unfold base
    rw [replace_other (by omega : z≠j)]
  refine ⟨t,ht0,by unfold t; omega,?_⟩
  intro x y hxi hyj
  rw [pair_comm hij,pair_comm hij,pair_comm hij]
  by_cases hxt : x<t
  · rw [ite_eq_left hxt]
    have heq : pick (run a (Replace ZeroBudget j y) (i-1)) (a i) x=pick (run a (Replace ZeroBudget j y) (i-1)) (a i) 0 := by
      rw [hprefix y]
      have hp := pick_eq ((exact_switch hx hy).mpr (Or.inr ⟨hxt,rfl⟩))
      exact hp
    have he := replace_same_pick hi (by omega : i≤n) heq
    unfold Success
    rw [he]
  · rw [ite_eq_right hxt]
    have heq : pick (run a (Replace ZeroBudget j y) (i-1)) (a i) x=pick (run a (Replace ZeroBudget j y) (i-1)) (a i) (i-1) := by
      rw [hprefix y]
      have hp := pick_eq ((exact_switch hx hy).mpr (Or.inl ⟨(by unfold t at hxt; omega : a i-q≤x),rfl⟩))
      exact hp
    have he := replace_same_pick hi (by omega : i≤n) heq
    unfold Success
    rw [he]

/-- The actual literal success set, if it depends on and is essential at
    precisely two ordered coordinates, HAS the unique two-row shape. -/
theorem two_coordinate_normal_form {n i j : Nat} {a : Nat → Nat} (hi : 0<i) (hij : i<j) (hjn : j≤n)
    (ha : Pref n a) (hdep : DependsTwo n a i j) (hei : Essential n a i) (hej : Essential n a j) :
    ∃ t u v, Params n i j t u v ∧ Realizes n a i j t u v ∧ Feasible i j t u v := by
  obtain ⟨t,ht,hti,hswitch⟩ := first_row_switch hi hij hjn hdep hei
  obtain ⟨u,huj,hu⟩ := row_threshold n i j 0 a ZeroBudget hij
  obtain ⟨v,hvj,hv⟩ := row_threshold n i j (i-1) a ZeroBudget hij
  obtain ⟨y,hy,hbad,hgood⟩ := essential_pair_rows hi hij hjn hdep hei
  have hvu : v<u := by
    have h1 := (hv y hy).mp hgood
    have h2 : ¬ u≤y := fun h => hbad ((hu y hy).mpr h)
    omega
  have hreal : Realizes n a i j t u v := by
    refine ⟨ha,?_⟩
    intro r hr
    have hxi := hr i hi (by omega : i≤n)
    have hyj := hr j (by omega) hjn
    have he := hdep r (PairBudget ZeroBudget i j (r i) (r j)) hr
      (pair_legal (zero_legal n) hxi hyj) (by rw [pair_i hij]) (by rw [pair_j])
    rw [he,hswitch (r i) (r j) hxi hyj]
    unfold Shape
    by_cases hrt : r i<t
    · rw [ite_eq_left hrt,ite_eq_left hrt,hu (r j) hyj]
    · rw [ite_eq_right hrt,ite_eq_right hrt,hv (r j) hyj]
  have hcond : u=j → 0<v := by
    intro he
    by_cases hpos : 0<v
    · exact hpos
    · obtain ⟨r,s,hr,hs,hagree,hgood,hbad⟩ := hej
      have hri : r i=s i := hagree i hi (by omega) (by omega)
      have h1 := (hreal.2 r hr).mp hgood
      have h2 : ¬ Shape i j t u v s := fun h => hbad ((hreal.2 s hs).mpr h)
      have hjr := hr j (by omega) hjn
      have hjs := hs j (by omega) hjn
      unfold Shape at h1 h2
      rw [hri] at h1
      by_cases hst : s i<t
      · rw [ite_eq_left hst] at h1
        omega
      · rw [ite_eq_right hst] at h2
        omega
  have hp : Params n i j t u v := ⟨ht,hti,hij,hjn,hvu,huj,hcond⟩
  exact ⟨t,u,v,hp,hreal,pair_necessary hp hreal⟩

theorem realized_shape_essential {n i j t u v : Nat} {a : Nat → Nat} (hp : Params n i j t u v)
    (hr : Realizes n a i j t u v) : DependsTwo n a i j ∧ Essential n a i ∧ Essential n a j := by
  obtain ⟨ht,hti,hij,hjn,hvu,huj,hcond⟩ := hp
  constructor
  · intro r s hrl hsl hi hj
    rw [hr.2 r hrl,hr.2 s hsl]
    simp [Shape,hi,hj]
  constructor
  · let r := PairBudget ZeroBudget i j t v
    let s := PairBudget ZeroBudget i j (t-1) v
    refine ⟨r,s,pair_legal (zero_legal n) hti (by omega),pair_legal (zero_legal n) (by omega) (by omega),?_,?_,?_⟩
    · intro z hz hzn hne
      by_cases he : z=j
      · subst z; simp [r,s]
      · unfold r s; rw [pair_other hne he,pair_other hne he]
    · rw [pair_success_iff hij hr (zero_legal n) hti (by omega : v<j)]
      simp
    · rw [pair_success_iff hij hr (zero_legal n) (by omega : t-1<i) (by omega : v<j)]
      rw [ite_eq_left (by omega : t-1<t)]
      omega
  · by_cases hu : u=j
    · have hv := hcond hu
      let r := PairBudget ZeroBudget i j t v
      let s := PairBudget ZeroBudget i j t (v-1)
      refine ⟨r,s,pair_legal (zero_legal n) hti (by omega),pair_legal (zero_legal n) hti (by omega),?_,?_,?_⟩
      · intro z hz hzn hne; unfold r s PairBudget; rw [replace_other hne,replace_other hne]
      · rw [pair_success_iff hij hr (zero_legal n) hti (by omega : v<j)]
        simp
      · rw [pair_success_iff hij hr (zero_legal n) hti (by omega : v-1<j)]
        simp; omega
    · let r := PairBudget ZeroBudget i j 0 u
      let s := PairBudget ZeroBudget i j 0 (u-1)
      refine ⟨r,s,pair_legal (zero_legal n) (by omega) (by omega),pair_legal (zero_legal n) (by omega) (by omega),?_,?_,?_⟩
      · intro z hz hzn hne; unfold r s PairBudget; rw [replace_other hne,replace_other hne]
      · rw [pair_success_iff hij hr (zero_legal n) (by omega : 0<i) (by omega : u<j)]
        simp [ht]
      · rw [pair_success_iff hij hr (zero_legal n) (by omega : 0<i) (by omega : u-1<j)]
        simp [ht]; omega

-- Independently defined finite-street semantics and the ray bridge.
def Street (n : Nat) (H : Holes) : Holes := fun z => H z ∧ z≤n

theorem choice_street_iff {n a r p : Nat} {H : Holes} (ha : a≤n) (hp : p≤n) :
    Choice (Street n H) a r p ↔ Choice H a r p := by
  constructor
  · intro h
    rcases h with h|h
    · left
      exact ⟨⟨h.1.1.1,h.1.2.1,fun z hz hza => h.1.2.2 z ⟨hz,by omega⟩ hza⟩,h.2⟩
    · right
      refine ⟨⟨h.1.1.1,h.1.2.1,?_⟩,?_⟩
      · intro z hz hza
        by_cases hzn : z≤n
        · exact h.1.2.2 z ⟨hz,hzn⟩ hza
        · omega
      · intro z hz hza; exact h.2 z ⟨hz,by omega⟩ hza
  · intro h
    rcases h with h|h
    · exact Or.inl ⟨⟨⟨h.1.1,hp⟩,h.1.2.1,fun z hz hza => h.1.2.2 z hz.1 hza⟩,h.2⟩
    · exact Or.inr ⟨⟨⟨h.1.1,hp⟩,h.1.2.1,fun z hz hza => h.1.2.2 z hz.1 hza⟩,fun z hz hza => h.2 z hz.1 hza⟩

/-- Finite street: a car must choose an actual usable spot in [1,n].
    If none exists, the relation has no next state. -/
inductive FiniteRun (n : Nat) (a r : Nat → Nat) : Nat → List Nat → Prop where
| nil : FiniteRun n a r 0 []
| cons {k occ p} : FiniteRun n a r k occ → Choice (Street n (Free occ)) (a (k+1)) (r (k+1)) p →
    FiniteRun n a r (k+1) (p::occ)

def LiteralSuccess (n : Nat) (a r : Nat → Nat) : Prop := ∃ occ, FiniteRun n a r n occ

theorem finite_run_iff {n k : Nat} {a r : Nat → Nat} {occ : List Nat} (ha : Pref n a) (hkn : k≤n) :
    FiniteRun n a r k occ ↔ occ=run a r k ∧ ∀ z∈occ, z≤n := by
  constructor
  · intro hf
    induction hf with
    | nil => simp [run]
    | @cons k occ p hf hp ih =>
      obtain ⟨he,hbound⟩ := ih (by omega)
      have hpn := (choice_mem hp).2
      have hp' := (choice_street_iff (ha (k+1) (by omega) hkn).2 hpn).mp hp
      have heq := pick_eq hp'
      subst occ
      constructor
      · rw [run,heq]
      · intro z hz
        rw [List.mem_cons] at hz
        rcases hz with hz|hz
        · subst z; exact hpn
        · exact hbound z hz
  · rintro ⟨rfl,hbound⟩
    induction k with
    | zero => exact FiniteRun.nil
    | succ k ih =>
      have hk : ∀ z∈run a r k, z≤n := fun z hz => hbound z (by rw [run,List.mem_cons]; exact Or.inr hz)
      have hpn : pick (run a r k) (a (k+1)) (r (k+1))≤n := hbound _ (by rw [run,List.mem_cons]; exact Or.inl rfl)
      rw [run]
      exact FiniteRun.cons (ih (by omega) hk) ((choice_street_iff (ha (k+1) (by omega) hkn).2 hpn).mpr (pick_spec _ _ _))

theorem literal_success_iff {n : Nat} {a r : Nat → Nat} (ha : Pref n a) : LiteralSuccess n a r ↔ Success n a r := by
  constructor
  · rintro ⟨occ,hf⟩
    obtain ⟨he,hb⟩ := (finite_run_iff ha (Nat.le_refl n)).mp hf
    rw [he] at hb
    exact hb
  · intro hs
    exact ⟨_,(finite_run_iff ha (Nat.le_refl n)).mpr ⟨rfl,hs⟩⟩

def LiteralRealizes (n : Nat) (a : Nat → Nat) (i j t u v : Nat) : Prop :=
    Pref n a ∧ ∀ r, Legal n r → (LiteralSuccess n a r ↔ Shape i j t u v r)

theorem literal_realizes_iff {n i j t u v : Nat} {a : Nat → Nat} :
    LiteralRealizes n a i j t u v ↔ Realizes n a i j t u v := by
  constructor
  · rintro ⟨ha,h⟩
    exact ⟨ha,fun r hr => (literal_success_iff ha).symm.trans (h r hr)⟩
  · rintro ⟨ha,h⟩
    exact ⟨ha,fun r hr => (literal_success_iff ha).trans (h r hr)⟩

theorem literal_two_coordinate_iff {n i j t u v : Nat} (hp : Params n i j t u v) :
    (∃ a, LiteralRealizes n a i j t u v) ↔ Feasible i j t u v := by
  constructor
  · rintro ⟨a,ha⟩
    exact (two_coordinate_iff hp).mp ⟨a,literal_realizes_iff.mp ha⟩
  · intro hf
    obtain ⟨a,ha⟩ := (two_coordinate_iff hp).mpr hf
    exact ⟨a,literal_realizes_iff.mpr ha⟩

#print axioms exact_switch
#print axioms initial_adj
#print axioms forward_adj_step
#print axioms full_adj_step
#print axioms common_adj_step
#print axioms interval_capacity
#print axioms full_budget_is_full
#print axioms choice_exists
#print axioms run_nodup
#print axioms forward_suffix
#print axioms full_suffix
#print axioms common_suffix
#print axioms success_iff_nohole
#print axioms finite_choice_iff
#print axioms max_budget_finite
#print axioms max_suffix_success
#print axioms success_mono
#print axioms differing_unit
#print axioms singleton_rescue
#print axioms forced_maxhole
#print axioms pair_switch_for_base
#print axioms low_hole_identification
#print axioms pair_necessary
#print axioms ascending_tail_success
#print axioms finite_word_block
#print axioms finite_word_realizes
#print axioms principal_word_success
#print axioms conjunction_realizes
#print axioms two_coordinate_iff
#print axioms two_coordinate_normal_form
#print axioms realized_shape_essential
#print axioms choice_street_iff
#print axioms finite_run_iff
#print axioms literal_success_iff
#print axioms literal_two_coordinate_iff
end NaplesPair102
