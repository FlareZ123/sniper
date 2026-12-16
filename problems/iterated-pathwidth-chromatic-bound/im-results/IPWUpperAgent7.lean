import RookLowerAgent7

namespace Rook
/-- A proper q-coloring has labels in 0,...,q-1 and separates adjacent vertices. -/
def ProperColoring (V : VertSet) (q : Nat) (c : Vertex → Nat) : Prop :=
    (∀ x, V x → c x < q) ∧ (∀ x y, V x → V y → Adj x y → c x ≠ c y)

theorem rook_row_coloring (k s : Nat) : ProperColoring (Rect k s) k Prod.fst := by
  exact ⟨fun _ h => h.1,fun _ _ _ _ h => h.1⟩

theorem rook_coloring_lower (k s q : Nat) (hs : k ≤ s) (c : Vertex → Nat)
    (hc : ProperColoring (Rect k s) q c) : k ≤ q := by
  let f : Nat → Nat := fun i => c (i,i)
  have hnd : ((List.range k).map f).Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ (List.nodup_range)
    intro i j hi hj hn he
    have hi' : i < k := List.mem_range.mp hi
    have hj' : j < k := List.mem_range.mp hj
    exact hc.2 (i,i) (j,j) ⟨hi',by omega⟩ ⟨hj',by omega⟩ ⟨hn,hn⟩ he
  have hsub : (List.range k).map f ⊆ List.range q := by
    intro z hz
    obtain ⟨i,hi,he⟩ := List.mem_map.mp hz
    have hi' := List.mem_range.mp hi
    subst z
    exact List.mem_range.mpr (hc.1 (i,i) ⟨hi',by omega⟩)
  have hlen := List.Nodup.length_le_of_subset hnd hsub
  simpa using hlen

end Rook

/- General upper bound for the source's starred iterated pathwidth.
   This is independent of the special rook-complement lower-bound geometry. -/
namespace IPW
universe u
abbrev VertSet (α : Type u) := α → Prop

structure Graph (α : Type u) where
  adj : α → α → Prop
  symm : ∀ {x y}, adj x y → adj y x
  loopless : ∀ x, ¬ adj x x

variable {α : Type u} (G : Graph α)

def Clique (V : VertSet α) : Prop := ∀ x y, V x → V y → x ≠ y → G.adj x y

structure Model (V : VertSet α) where
  N : Nat
  lo : α → Nat
  hi : α → Nat
  valid : ∀ x, V x → lo x ≤ hi x ∧ hi x ≤ N
  edge : ∀ x y, V x → V y → G.adj x y → lo x ≤ hi y ∧ lo y ≤ hi x

def Model.bag {G : Graph α} {V : VertSet α} (I : Model G V) (t : Nat) : VertSet α :=
  fun x => V x ∧ I.lo x ≤ t ∧ t ≤ I.hi x

def RankLE : Nat → VertSet α → Prop
  | 0, V => Clique G V
  | n+1, V => Clique G V ∨ ∃ I : Model G V, ∀ t, t ≤ I.N → RankLE n (I.bag t)

theorem clique_rank (n : Nat) (V : VertSet α) (h : Clique G V) : RankLE G n V := by
  cases n with
  | zero => exact h
  | succ n => exact Or.inl h

theorem rank_mono (n : Nat) (V W : VertSet α) (h : ∀ x, W x → V x) :
    RankLE G n V → RankLE G n W := by
  induction n generalizing V W with
  | zero => exact fun hc x y hx hy hn => hc x y (h x hx) (h y hy) hn
  | succ n ih =>
    intro hv
    rcases hv with hc | ⟨I,hI⟩
    · exact Or.inl (fun x y hx hy hn => hc x y (h x hx) (h y hy) hn)
    · let J : Model G W := {
        N := I.N, lo := I.lo, hi := I.hi
        valid := fun x hx => I.valid x (h x hx)
        edge := fun x y hx hy ha => I.edge x y (h x hx) (h y hy) ha }
      exact Or.inr ⟨J,fun t ht => ih _ _ (fun x hx => ⟨h x hx.1,hx.2⟩) (hI t ht)⟩

theorem rank_succ (n : Nat) (V : VertSet α) : RankLE G n V → RankLE G (n+1) V := by
  intro h
  let I : Model G V := {
    N := 0, lo := fun _ => 0, hi := fun _ => 0
    valid := by simp
    edge := by simp }
  exact Or.inr ⟨I,fun t _ => rank_mono G n V (I.bag t) (fun _ hx => hx.1) h⟩

theorem rank_up (a b : Nat) (V : VertSet α) (hab : a ≤ b) : RankLE G a V → RankLE G b V := by
  induction b with
  | zero =>
    have ha : a = 0 := by omega
    subst a
    exact id
  | succ b ih =>
    by_cases h : a = b+1
    · subst a; exact id
    · intro hr; exact rank_succ G b V (ih (by omega) hr)

def Union (V P : VertSet α) : VertSet α := fun x => V x ∨ P x

def Pair (a b : α) : VertSet α := fun x => x = a ∨ x = b

/-- A clique joined to all old vertices does not increase recursive depth. -/
theorem rank_add_dominant (n : Nat) (V P : VertSet α)
    (hP : ∀ x y, P x → Union V P y → x ≠ y → G.adj x y) :
    RankLE G n V → RankLE G n (Union V P) := by
  induction n generalizing V with
  | zero =>
    intro hc x y hx hy hne
    rcases hx with hx | hx <;> rcases hy with hy | hy
    · exact hc x y hx hy hne
    · exact G.symm (hP y x hy (Or.inl hx) hne.symm)
    · exact hP x y hx (Or.inl hy) hne
    · exact hP x y hx (Or.inr hy) hne
  | succ n ih =>
    intro hv
    rcases hv with hc | ⟨I,hI⟩
    · apply Or.inl
      intro x y hx hy hne
      rcases hx with hx | hx <;> rcases hy with hy | hy
      · exact hc x y hx hy hne
      · exact G.symm (hP y x hy (Or.inl hx) hne.symm)
      · exact hP x y hx (Or.inl hy) hne
      · exact hP x y hx (Or.inr hy) hne
    · classical
      let J : Model G (Union V P) := {
        N := I.N
        lo := fun x => if P x then 0 else I.lo x
        hi := fun x => if P x then I.N else I.hi x
        valid := by
          intro x hx
          by_cases hp : P x
          · simp [hp]
          · have hv : V x := hx.resolve_right hp
            simpa [hp] using I.valid x hv
        edge := by
          intro x y hx hy ha
          by_cases hpx : P x <;> by_cases hpy : P y
          · simp [hpx,hpy]
          · have hv : V y := hy.resolve_right hpy
            have := I.valid y hv
            simp [hpx,hpy]; omega
          · have hv : V x := hx.resolve_right hpx
            have := I.valid x hv
            simp [hpx,hpy]; omega
          · simpa [hpx,hpy] using I.edge x y (hx.resolve_right hpx) (hy.resolve_right hpy) ha }
      refine Or.inr ⟨J,?_⟩
      intro t ht
      have hr : RankLE G n (Union (I.bag t) P) := ih _ (by
        intro x y hx hy hn
        apply hP x y hx _ hn
        rcases hy with hy | hy
        · exact Or.inl hy.1
        · exact Or.inr hy) (hI t ht)
      apply rank_mono G n _ _ _ hr
      intro x hx
      by_cases hp : P x
      · exact Or.inr hp
      · apply Or.inl
        refine ⟨hx.1.resolve_right hp,?_⟩
        simpa [J,hp] using hx.2

/-- At a complete old leaf, two nonadjacent added vertices can be split
    into clique bags N(a)+a, old clique, N(b)+b. -/
theorem clique_add_pair (V : VertSet α) (a b : α) (ha : ¬ V a) (hb : ¬ V b)
    (hne : a ≠ b) (hn : ¬ G.adj a b) (hc : Clique G V) :
    RankLE G 1 (Union V (Pair a b)) := by
  classical
  let lo : α → Nat := fun x => if x = a then 0 else if x = b then 2 else if G.adj a x then 0 else 1
  let hi : α → Nat := fun x => if x = a then 0 else if x = b then 2 else if G.adj b x then 2 else 1
  have hlo : ∀ x, V x → lo x ≤ 1 := by
    intro x hx
    have hxa : x ≠ a := fun e => ha (e ▸ hx)
    have hxb : x ≠ b := fun e => hb (e ▸ hx)
    by_cases h : G.adj a x <;> simp [lo,hxa,hxb,h]
  have hhi : ∀ x, V x → 1 ≤ hi x ∧ hi x ≤ 2 := by
    intro x hx
    have hxa : x ≠ a := fun e => ha (e ▸ hx)
    have hxb : x ≠ b := fun e => hb (e ▸ hx)
    by_cases h : G.adj b x <;> simp [hi,hxa,hxb,h]
  have hal : lo a = 0 := by simp [lo]
  have hah : hi a = 0 := by simp [hi]
  have hbl : lo b = 2 := by simp [lo,hne.symm]
  have hbh : hi b = 2 := by simp [hi,hne.symm]
  have hA : ∀ x, V x → G.adj a x → lo x = 0 := by
    intro x hx hadj
    have hxa : x ≠ a := fun e => ha (e ▸ hx)
    have hxb : x ≠ b := fun e => hb (e ▸ hx)
    simp [lo,hxa,hxb,hadj]
  have hB : ∀ x, V x → G.adj b x → hi x = 2 := by
    intro x hx hadj
    have hxa : x ≠ a := fun e => ha (e ▸ hx)
    have hxb : x ≠ b := fun e => hb (e ▸ hx)
    simp [hi,hxa,hxb,hadj]
  have hA' : ∀ x, V x → lo x = 0 → G.adj a x := by
    intro x hx ht
    have hxa : x ≠ a := fun e => ha (e ▸ hx)
    have hxb : x ≠ b := fun e => hb (e ▸ hx)
    by_cases h : G.adj a x
    · exact h
    · simp [lo,hxa,hxb,h] at ht
  have hB' : ∀ x, V x → hi x = 2 → G.adj b x := by
    intro x hx ht
    have hxa : x ≠ a := fun e => ha (e ▸ hx)
    have hxb : x ≠ b := fun e => hb (e ▸ hx)
    by_cases h : G.adj b x
    · exact h
    · simp [hi,hxa,hxb,h] at ht
  let I : Model G (Union V (Pair a b)) := {
    N := 2, lo := lo, hi := hi
    valid := by
      intro x hx
      rcases hx with hx | (rfl | rfl)
      · have := hlo x hx; have := hhi x hx; omega
      · omega
      · omega
    edge := by
      intro x y hx hy he
      rcases hx with hx | (rfl | rfl) <;> rcases hy with hy | (rfl | rfl)
      · have := hlo x hx; have := hlo y hy; have := hhi x hx; have := hhi y hy; omega
      · have := hA x hx (G.symm he); omega
      · have := hB x hx (G.symm he); have := hlo x hx; omega
      · have := hA y hy he; omega
      · exact False.elim (G.loopless _ he)
      · exact False.elim (hn he)
      · have := hB y hy he; have := hlo y hy; omega
      · exact False.elim (hn (G.symm he))
      · exact False.elim (G.loopless _ he) }
  refine Or.inr ⟨I,?_⟩
  intro t ht x y hx hy hxy
  change (V x ∨ x = a ∨ x = b) ∧ lo x ≤ t ∧ t ≤ hi x at hx
  change (V y ∨ y = a ∨ y = b) ∧ lo y ≤ t ∧ t ≤ hi y at hy
  obtain ⟨hx,hxl,hxh⟩ := hx
  obtain ⟨hy,hyl,hyh⟩ := hy
  rcases hx with hx | (rfl | rfl) <;> rcases hy with hy | (rfl | rfl)
  · exact hc x y hx hy hxy
  · exact G.symm (hA' x hx (by omega))
  · exact G.symm (hB' x hx (by have := hhi x hx; omega))
  · exact hA' y hy (by omega)
  · exact False.elim (hxy rfl)
  · omega
  · exact hB' y hy (by have := hhi y hy; omega)
  · omega
  · exact False.elim (hxy rfl)

/-- Adding an independent pair raises starred depth by at most one. -/
theorem rank_add_pair (n : Nat) (V : VertSet α) (a b : α)
    (ha : ¬ V a) (hb : ¬ V b) (hne : a ≠ b) (hn : ¬ G.adj a b) :
    RankLE G n V → RankLE G (n+1) (Union V (Pair a b)) := by
  induction n generalizing V with
  | zero => exact clique_add_pair G V a b ha hb hne hn
  | succ n ih =>
    intro hv
    rcases hv with hc | ⟨I,hI⟩
    · exact rank_up G 1 (n+2) _ (by omega) (clique_add_pair G V a b ha hb hne hn hc)
    · classical
      let J : Model G (Union V (Pair a b)) := {
        N := I.N
        lo := fun x => if Pair a b x then 0 else I.lo x
        hi := fun x => if Pair a b x then I.N else I.hi x
        valid := by
          intro x hx
          by_cases hp : Pair a b x
          · simp [hp]
          · simpa [hp] using I.valid x (hx.resolve_right hp)
        edge := by
          intro x y hx hy he
          by_cases hpx : Pair a b x <;> by_cases hpy : Pair a b y
          · simp [hpx,hpy]
          · have := I.valid y (hy.resolve_right hpy); simp [hpx,hpy]; omega
          · have := I.valid x (hx.resolve_right hpx); simp [hpx,hpy]; omega
          · simpa [hpx,hpy] using I.edge x y (hx.resolve_right hpx) (hy.resolve_right hpy) he }
      refine Or.inr ⟨J,?_⟩
      intro t ht
      have h : RankLE G (n+1) (Union (I.bag t) (Pair a b)) :=
        ih _ (fun h => ha h.1) (fun h => hb h.1) (hI t ht)
      apply rank_mono G (n+1) _ _ _ h
      intro x hx
      by_cases hp : Pair a b x
      · exact Or.inr hp
      · exact Or.inl ⟨hx.1.resolve_right hp,by simpa [J,hp] using hx.2⟩

/-- General finite-order bound, using independent-pair deletion rather
    than the complement-star classification. -/
theorem order_bound (l : List α) (hnd : l.Nodup) :
    RankLE G (l.length/2) (fun x => x ∈ l) := by
  classical
  let P := fun n => ∀ l : List α, l.length = n → l.Nodup → RankLE G (n/2) (fun x => x ∈ l)
  have hP : ∀ n, P n := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro l hlen hnd
      by_cases hc : Clique G (fun x => x ∈ l)
      · exact clique_rank G _ _ hc
      · have hex : ∃ a b, a ∈ l ∧ b ∈ l ∧ a ≠ b ∧ ¬ G.adj a b := by
          by_cases h : ∃ a b, a ∈ l ∧ b ∈ l ∧ a ≠ b ∧ ¬ G.adj a b
          · exact h
          · exfalso; apply hc; intro a b ha hb hne
            by_cases h' : G.adj a b
            · exact h'
            · exact False.elim (h ⟨a,b,ha,hb,hne,h'⟩)
        obtain ⟨a,b,ha,hb,hne,hn⟩ := hex
        let l' := (l.erase a).erase b
        have hb' : b ∈ l.erase a := List.mem_erase_of_ne hne.symm |>.2 hb
        have hlen' : l'.length+2 = n := by
          simp only [l',List.length_erase_of_mem ha,List.length_erase_of_mem hb']
          have h1 := List.length_pos_of_mem ha
          have h2 := List.length_pos_of_mem hb'
          rw [List.length_erase_of_mem ha] at h2
          omega
        have hnd1 := hnd.erase a
        have hnd' := hnd1.erase b
        have hnotA : a ∉ l' := by
          intro h
          exact (List.Nodup.not_mem_erase hnd) ((List.mem_of_mem_erase h))
        have hnotB : b ∉ l' := List.Nodup.not_mem_erase hnd1
        have hr := ih l'.length (by omega) l' rfl hnd'
        have hp := rank_add_pair G (l'.length/2) (fun x => x ∈ l') a b hnotA hnotB hne hn hr
        have he : l'.length/2+1 = n/2 := by omega
        rw [he] at hp
        apply rank_mono G (n/2) _ _ _ hp
        intro x hx
        by_cases hxa : x = a
        · exact Or.inr (Or.inl hxa)
        · by_cases hxb : x = b
          · exact Or.inr (Or.inr hxb)
          · exact Or.inl ((List.mem_erase_of_ne hxb).2 ((List.mem_erase_of_ne hxa).2 hx))
  exact hP _ l rfl hnd


def OptSet (p : Option α) : VertSet α := fun x => p = some x

def Protected (p q : Option α) : VertSet α := Union (OptSet p) (OptSet q)

def Parts (W X : VertSet α) (p q : Option α) : VertSet α :=
  fun x => W x ∨ X x ∨ OptSet p x ∨ OptSet q x

/-- The four-neighborhood schedule, with possibly absent protected vertices.
    No arbitrary ordering hypothesis is used beyond an injective finite index
    on the class X. Every surviving class representative is adjacent to every
    surviving protected vertex. -/
theorem protected_schedule (W X : VertSet α) (p q : Option α)
    (B : Nat) (idx : α → Nat) (hB : 0 < B)
    (hidx : ∀ x, X x → idx x < B)
    (hinj : ∀ x y, X x → X y → idx x = idx y → x = y)
    (hX : ∀ x y, X x → X y → ¬ G.adj x y)
    (hWX : ∀ x, W x → ¬ X x)
    (hWP : ∀ x, W x → ¬ Protected p q x)
    (hXP : ∀ x, X x → ¬ Protected p q x)
    (hPQ : ∀ x, OptSet p x → ¬ OptSet q x) :
    ∃ I : Model G (Parts W X p q),
      (∀ t x y, X x → X y → I.bag t x → I.bag t y → x = y) ∧
      (∀ t x y, X x → Protected p q y → I.bag t x → I.bag t y → G.adj y x) := by
  classical
  let nearP : α → Prop := fun x => ∃ a, OptSet p a ∧ G.adj a x
  let nearQ : α → Prop := fun x => ∃ b, OptSet q b ∧ G.adj b x
  let g : α → Nat := fun x => if nearP x then (if nearQ x then 2 else 1) else (if nearQ x then 3 else 0)
  let time : α → Nat := fun x => g x * B + idx x + 1
  let lo : α → Nat := fun x => if X x then time x else if OptSet p x then B+1 else if OptSet q x then 2*B+1 else 0
  let hi : α → Nat := fun x => if X x then time x else if OptSet p x then 3*B else 4*B
  have htime : ∀ x, X x → 1 ≤ time x ∧ time x ≤ 4*B := by
    intro x hx
    have hb := hidx x hx
    by_cases h1 : nearP x <;> by_cases h2 : nearQ x <;> simp [time,g,h1,h2] <;> omega
  have htimeP : ∀ x, X x → (nearP x ↔ B+1 ≤ time x ∧ time x ≤ 3*B) := by
    intro x hx
    have hb := hidx x hx
    by_cases h1 : nearP x <;> by_cases h2 : nearQ x <;> simp [time,g,h1,h2] <;> omega
  have htimeQ : ∀ x, X x → (nearQ x ↔ 2*B+1 ≤ time x ∧ time x ≤ 4*B) := by
    intro x hx
    have hb := hidx x hx
    by_cases h1 : nearP x <;> by_cases h2 : nearQ x <;> simp [time,g,h1,h2] <;> omega
  have htinj : ∀ x y, X x → X y → time x = time y → x = y := by
    intro x y hx hy he
    apply hinj x y hx hy
    have hb1 := hidx x hx
    have hb2 := hidx y hy
    by_cases h1 : nearP x <;> by_cases h2 : nearQ x <;> by_cases h3 : nearP y <;> by_cases h4 : nearQ y <;>
      simp [time,g,h1,h2,h3,h4] at he <;> omega
  have hWin : ∀ x, W x → lo x = 0 ∧ hi x = 4*B := by
    intro x hx
    have h1 : ¬ OptSet p x := fun h => hWP x hx (Or.inl h)
    have h2 : ¬ OptSet q x := fun h => hWP x hx (Or.inr h)
    simp [lo,hi,hWX x hx,h1,h2]
  have hXin : ∀ x, X x → lo x = time x ∧ hi x = time x := by
    intro x hx; simp [lo,hi,hx]
  have hPin : ∀ x, OptSet p x → lo x = B+1 ∧ hi x = 3*B := by
    intro x hx
    have h : ¬ X x := fun h => hXP x h (Or.inl hx)
    simp [lo,hi,h,hx]
  have hQin : ∀ x, OptSet q x → lo x = 2*B+1 ∧ hi x = 4*B := by
    intro x hx
    have h : ¬ X x := fun h => hXP x h (Or.inr hx)
    have h' : ¬ OptSet p x := fun h => hPQ x h hx
    simp [lo,hi,h,h',hx]
  have hvalid : ∀ x, Parts W X p q x → lo x ≤ hi x ∧ hi x ≤ 4*B := by
    intro x hx
    rcases hx with hx | hx | hx | hx
    · have := hWin x hx; omega
    · have := hXin x hx; have := htime x hx; omega
    · have := hPin x hx; omega
    · have := hQin x hx; omega
  let I : Model G (Parts W X p q) := {
    N := 4*B, lo := lo, hi := hi, valid := hvalid
    edge := by
      intro x y hx hy ha
      have hvx := hvalid x hx
      have hvy := hvalid y hy
      rcases hx with hx | hx | hx | hx <;> rcases hy with hy | hy | hy | hy
      · have := hWin x hx; omega
      · have := hWin x hx; omega
      · have := hWin x hx; omega
      · have := hWin x hx; omega
      · have := hWin y hy; omega
      · exact False.elim (hX x y hx hy ha)
      · have := hXin x hx; have := hPin y hy
        have := (htimeP x hx).1 ⟨y,hy,G.symm ha⟩
        omega
      · have := hXin x hx; have := hQin y hy
        have := (htimeQ x hx).1 ⟨y,hy,G.symm ha⟩
        omega
      · have := hWin y hy; omega
      · have := hPin x hx; have := hXin y hy
        have := (htimeP y hy).1 ⟨x,hx,ha⟩
        omega
      · have := hPin x hx; have := hPin y hy; omega
      · have := hPin x hx; have := hQin y hy; omega
      · have := hWin y hy; omega
      · have := hQin x hx; have := hXin y hy
        have := (htimeQ y hy).1 ⟨x,hx,ha⟩
        omega
      · have := hQin x hx; have := hPin y hy; omega
      · have := hQin x hx; have := hQin y hy; omega }
  refine ⟨I,?_,?_⟩
  · intro t x y hx hy hxt hyt
    have h1 := hXin x hx
    have h2 := hXin y hy
    change Parts W X p q x ∧ lo x ≤ t ∧ t ≤ hi x at hxt
    change Parts W X p q y ∧ lo y ≤ t ∧ t ≤ hi y at hyt
    exact htinj x y hx hy (by omega)
  · intro t x y hx hy hxt hyt
    have h1 := hXin x hx
    change Parts W X p q x ∧ lo x ≤ t ∧ t ≤ hi x at hxt
    change Parts W X p q y ∧ lo y ≤ t ∧ t ≤ hi y at hyt
    rcases hy with hp | hq
    · have h2 := hPin y hp
      obtain ⟨z,hz,hzadj⟩ := (htimeP x hx).2 (by omega)
      have he : z = y := Option.some.inj (hz.symm.trans hp)
      simpa [he] using hzadj
    · have h2 := hQin y hq
      obtain ⟨z,hz,hzadj⟩ := (htimeQ x hx).2 (by omega)
      have he : z = y := Option.some.inj (hz.symm.trans hq)
      simpa [he] using hzadj


def Proper (V : VertSet α) (c : α → Nat) (k : Nat) : Prop :=
  (∀ x, V x → c x < k) ∧ (∀ x y, V x → V y → G.adj x y → c x ≠ c y)

def Remain (V : VertSet α) (c : α → Nat) (i : Nat) : VertSet α := fun x => V x ∧ i ≤ c x

def Class (V : VertSet α) (c : α → Nat) (i : Nat) : VertSet α := fun x => V x ∧ c x = i

def Stage (V : VertSet α) (c : α → Nat) (i : Nat) (U : List α) (p q : Option α) : VertSet α :=
  fun x => Remain V c i x ∨ x ∈ U ∨ Protected p q x

structure StageGood (V : VertSet α) (c : α → Nat) (i : Nat) (U : List α) (p q : Option α) : Prop where
  nodup : U.Nodup
  uvalid : ∀ x, x ∈ U → V x ∧ c x < i
  pvalid : ∀ x, Protected p q x → V x ∧ c x < i
  disj : ∀ x, x ∈ U → ¬ Protected p q x
  pqdisj : ∀ x, OptSet p x → ¬ OptSet q x
  dominant : ∀ x y, Protected p q x → (y ∈ U ∨ Protected p q y) → x ≠ y → G.adj x y

structure ChoiceOK (V : VertSet α) (c : α → Nat) (i : Nat)
    (p q rep p' q' : Option α) : Prop where
  repvalid : ∀ x, OptSet rep x → Class V c i x
  psub : ∀ x, OptSet p' x → OptSet p x
  qsub : ∀ x, OptSet q' x → OptSet q x
  adj : ∀ x y, OptSet rep x → Protected p' q' y → G.adj y x

theorem choice_protected_sub {V : VertSet α} {c : α → Nat} {i : Nat}
    {p q rep p' q' : Option α} (h : ChoiceOK G V c i p q rep p' q') :
    ∀ x, Protected p' q' x → Protected p q x := by
  intro x hx
  rcases hx with hp | hq
  · exact Or.inl (h.psub x hp)
  · exact Or.inr (h.qsub x hq)

theorem opt_unique {p : Option α} {x y : α} (hx : OptSet p x) (hy : OptSet p y) : x = y :=
  Option.some.inj (hx.symm.trans hy)

theorem opt_nodup (p : Option α) : p.toList.Nodup := by cases p <;> simp

theorem opt_len (p : Option α) : p.toList.length ≤ 1 := by cases p <;> simp

/-- Each bag of the stage model has a legal successor obtained by retaining
    at most one class representative and restricting the protected pair. -/
theorem split_stage (V : VertSet α) (c : α → Nat) (k i : Nat) (U : List α) (p q : Option α)
    (hcol : Proper G V c k) (hg : StageGood G V c i U p q)
    (B : Nat) (idx : α → Nat) (hB : 0 < B)
    (hidx : ∀ x, V x → idx x < B)
    (hinj : ∀ x y, V x → V y → idx x = idx y → x = y) :
    ∃ I : Model G (Stage V c i U p q), ∀ t, t ≤ I.N →
      ∃ rep p' q' : Option α, ChoiceOK G V c i p q rep p' q' ∧
        ∀ x, I.bag t x → Remain V c (i+1) x ∨ x ∈ U ∨ OptSet rep x ∨ Protected p' q' x := by
  classical
  let X := Class V c i
  let W : VertSet α := fun x => Remain V c (i+1) x ∨ x ∈ U
  have hX : ∀ x y, X x → X y → ¬ G.adj x y := by
    intro x y hx hy ha
    exact hcol.2 x y hx.1 hy.1 ha (hx.2.trans hy.2.symm)
  have hWX : ∀ x, W x → ¬ X x := by
    intro x hw hx
    rcases hw with hr | hu
    · have h1 := hr.2; have h2 := hx.2; omega
    · have h1 := (hg.uvalid x hu).2; have h2 := hx.2; omega
  have hWP : ∀ x, W x → ¬ Protected p q x := by
    intro x hw hp
    rcases hw with hr | hu
    · have h1 := hr.2; have h2 := (hg.pvalid x hp).2; omega
    · exact hg.disj x hu hp
  have hXP : ∀ x, X x → ¬ Protected p q x := by
    intro x hx hp
    have h1 := hx.2; have h2 := (hg.pvalid x hp).2; omega
  obtain ⟨I,hu,ha⟩ := protected_schedule G W X p q B idx hB
    (fun x hx => hidx x hx.1) (fun x y hx hy => hinj x y hx.1 hy.1) hX hWX hWP hXP hg.pqdisj
  have hsub : ∀ x, Stage V c i U p q x → Parts W X p q x := by
    intro x hx
    rcases hx with hr | hu | hp
    · by_cases hi : c x = i
      · exact Or.inr (Or.inl ⟨hr.1,hi⟩)
      · exact Or.inl (Or.inl ⟨hr.1,by have := hr.2; omega⟩)
    · exact Or.inl (Or.inr hu)
    · exact Or.inr (Or.inr hp)
  let J : Model G (Stage V c i U p q) := {
    N := I.N, lo := I.lo, hi := I.hi
    valid := fun x hx => I.valid x (hsub x hx)
    edge := fun x y hx hy h => I.edge x y (hsub x hx) (hsub y hy) h }
  have hbag : ∀ t x, J.bag t x → I.bag t x := fun t x hx => ⟨hsub x hx.1,hx.2⟩
  refine ⟨J,?_⟩
  intro t ht
  have hrep : ∃ rep : Option α, ∀ x, OptSet rep x ↔ X x ∧ I.bag t x := by
    by_cases h : ∃ x, X x ∧ I.bag t x
    · obtain ⟨v,hv,hvt⟩ := h
      refine ⟨some v,?_⟩
      intro x
      constructor
      · intro hx
        have he : v = x := Option.some.inj hx
        subst x
        exact ⟨hv,hvt⟩
      · intro hx
        have he := hu t v x hv hx.1 hvt hx.2
        exact congrArg some he
    · refine ⟨none,?_⟩
      intro x
      constructor
      · intro hx; contradiction
      · intro hx; exact False.elim (h ⟨x,hx⟩)
  obtain ⟨rep,hr⟩ := hrep
  let p' := p.filter (fun x => decide (I.bag t x))
  let q' := q.filter (fun x => decide (I.bag t x))
  have hp' : ∀ x, OptSet p' x ↔ OptSet p x ∧ I.bag t x := by
    intro x; simp [OptSet,p',Option.filter_eq_some_iff]
  have hq' : ∀ x, OptSet q' x ↔ OptSet q x ∧ I.bag t x := by
    intro x; simp [OptSet,q',Option.filter_eq_some_iff]
  refine ⟨rep,p',q',⟨fun x hx => ((hr x).1 hx).1,fun x hx => ((hp' x).1 hx).1,
    fun x hx => ((hq' x).1 hx).1,?_⟩,?_⟩
  · intro x y hx hy
    have hxr := (hr x).1 hx
    rcases hy with hy | hy
    · have hyr := (hp' y).1 hy
      exact ha t x y hxr.1 (Or.inl hyr.1) hxr.2 hyr.2
    · have hyr := (hq' y).1 hy
      exact ha t x y hxr.1 (Or.inr hyr.1) hxr.2 hyr.2
  · intro x hx
    have hy := hbag t x hx
    rcases hy.1 with hw | hx' | hp | hq
    · rcases hw with hw | hw
      · exact Or.inl hw
      · exact Or.inr (Or.inl hw)
    · exact Or.inr (Or.inr (Or.inl ((hr x).2 ⟨hx',hy⟩)))
    · exact Or.inr (Or.inr (Or.inr (Or.inl ((hp' x).2 ⟨hp,hy⟩))))
    · exact Or.inr (Or.inr (Or.inr (Or.inr ((hq' x).2 ⟨hq,hy⟩))))

/-- Normal transition: put the class representative, if any, in the
    unprotected list. The surviving protected vertices remain dominant. -/
theorem choice_normal_good {V : VertSet α} {c : α → Nat} {i : Nat} {U : List α}
    {p q rep p' q' : Option α} (hg : StageGood G V c i U p q)
    (h : ChoiceOK G V c i p q rep p' q') :
    StageGood G V c (i+1) (rep.toList ++ U) p' q' := by
  constructor
  · apply List.nodup_append.mpr
    refine ⟨opt_nodup _,hg.nodup,?_⟩
    intro a ha b hb he
    have h1 := (h.repvalid a (Option.mem_toList.mp ha)).2
    have h2 := (hg.uvalid b hb).2
    subst b; omega
  · intro x hx
    rcases List.mem_append.mp hx with hx | hx
    · have h1 := h.repvalid x (Option.mem_toList.mp hx)
      exact ⟨h1.1,by have := h1.2; omega⟩
    · have h1 := hg.uvalid x hx
      exact ⟨h1.1,by have := h1.2; omega⟩
  · intro x hx
    have h1 := hg.pvalid x (choice_protected_sub G h x hx)
    exact ⟨h1.1,by have := h1.2; omega⟩
  · intro x hx hp
    rcases List.mem_append.mp hx with hx | hx
    · have h1 := (h.repvalid x (Option.mem_toList.mp hx)).2
      have h2 := (hg.pvalid x (choice_protected_sub G h x hp)).2
      omega
    · exact hg.disj x hx (choice_protected_sub G h x hp)
  · intro x hp hq
    exact hg.pqdisj x (h.psub x hp) (h.qsub x hq)
  · intro x y hx hy hn
    rcases hy with hy | hy
    · rcases List.mem_append.mp hy with hy | hy
      · exact h.adj y x (Option.mem_toList.mp hy) hx
      · exact hg.dominant x y (choice_protected_sub G h x hx) (Or.inl hy) hn
    · exact hg.dominant x y (choice_protected_sub G h x hx)
        (Or.inr (choice_protected_sub G h y hy)) hn

/-- First transition: choose the first class representative as protected. -/
theorem choice_first_good {V : VertSet α} {c : α → Nat} {rep p' q' : Option α}
    (h : ChoiceOK G V c 0 none none rep p' q') :
    StageGood G V c 1 [] rep none := by
  constructor
  · simp
  · simp
  · intro x hx
    rcases hx with hx | hx
    · have h1 := h.repvalid x hx
      exact ⟨h1.1,by have := h1.2; omega⟩
    · contradiction
  · simp
  · intro x hx hy; contradiction
  · intro x y hx hy hn
    rcases hx with hx | hx
    · rcases hy with hy | hy
      · simp at hy
      · rcases hy with hy | hy
        · exact False.elim (hn (opt_unique hx hy))
        · contradiction
    · contradiction

/-- Second transition: keep the surviving first protected representative
    and protect the second representative, if present. -/
theorem choice_second_good {V : VertSet α} {c : α → Nat} {p rep p' q' : Option α}
    (hg : StageGood G V c 1 [] p none)
    (h : ChoiceOK G V c 1 p none rep p' q') :
    StageGood G V c 2 [] p' rep := by
  constructor
  · simp
  · simp
  · intro x hx
    rcases hx with hx | hx
    · have h1 := hg.pvalid x (Or.inl (h.psub x hx))
      exact ⟨h1.1,by have := h1.2; omega⟩
    · have h1 := h.repvalid x hx
      exact ⟨h1.1,by have := h1.2; omega⟩
  · simp
  · intro x hx hy
    have h1 := (hg.pvalid x (Or.inl (h.psub x hx))).2
    have h2 := (h.repvalid x hy).2
    omega
  · intro x y hx hy hn
    rcases hy with hy | hy
    · simp at hy
    · rcases hx with hx | hx <;> rcases hy with hy | hy
      · exact False.elim (hn (opt_unique hx hy))
      · exact h.adj y x hy (Or.inl hx)
      · exact G.symm (h.adj x y hx (Or.inl hy))
      · exact False.elim (hn (opt_unique hx hy))


/-- After two protected levels, each remaining class adds at most one
    unprotected vertex. The terminal list is handled by the order bound. -/
theorem normal_bound (V : VertSet α) (c : α → Nat) (k : Nat)
    (hcol : Proper G V c k) (B : Nat) (idx : α → Nat) (hB : 0 < B)
    (hidx : ∀ x, V x → idx x < B)
    (hinj : ∀ x y, V x → V y → idx x = idx y → x = y)
    (r i : Nat) (hik : i+r = k) (U : List α) (p q : Option α)
    (hg : StageGood G V c i U p q) :
    RankLE G (r+(U.length+r)/2) (Stage V c i U p q) := by
  induction r generalizing i U p q with
  | zero =>
    have he : i = k := by omega
    subst i
    have hr := order_bound G U hg.nodup
    have hd := rank_add_dominant G (U.length/2) (fun x => x ∈ U) (Protected p q) hg.dominant hr
    simp only [Nat.add_zero,Nat.zero_add]
    apply rank_mono G (U.length/2) _ _ _ hd
    intro x hx
    rcases hx with hx | hx | hx
    · have h1 := hx.2; have h2 := hcol.1 x hx.1; omega
    · exact Or.inl hx
    · exact Or.inr hx
  | succ r ih =>
    have he : r+1+(U.length+(r+1))/2 = (r+(U.length+(r+1))/2)+1 := by omega
    change RankLE G (r+1+(U.length+(r+1))/2) _
    rw [he]
    obtain ⟨I,hI⟩ := split_stage G V c k i U p q hcol hg B idx hB hidx hinj
    refine Or.inr ⟨I,?_⟩
    intro t ht
    obtain ⟨rep,p',q',hc,hcover⟩ := hI t ht
    let U' := rep.toList ++ U
    have hg' := choice_normal_good G hg hc
    have hr := ih (i+1) (by omega) U' p' q' hg'
    have hlen : U'.length ≤ U.length+1 := by
      simp [U']; have := opt_len rep; omega
    have hr' := rank_up G _ (r+(U.length+(r+1))/2) _ (by omega) hr
    apply rank_mono G _ _ _ _ hr'
    intro x hx
    rcases hcover x hx with hx | hx | hx | hx
    · exact Or.inl hx
    · exact Or.inr (Or.inl (List.mem_append.mpr (Or.inr hx)))
    · exact Or.inr (Or.inl (List.mem_append.mpr (Or.inl (Option.mem_toList.mpr hx))))
    · exact Or.inr (Or.inr hx)

/-- The universal chromatic upper bound, given a finite injective indexing
    of the original vertex set. No restriction on edges between color classes. -/
theorem color_bound_indexed (V : VertSet α) (c : α → Nat) (k : Nat) (hk : 2 ≤ k)
    (hcol : Proper G V c k) (B : Nat) (idx : α → Nat) (hB : 0 < B)
    (hidx : ∀ x, V x → idx x < B)
    (hinj : ∀ x y, V x → V y → idx x = idx y → x = y) :
    RankLE G (k+(k-2)/2) V := by
  let r := k-2
  have hkr : k = r+2 := by dsimp [r]; omega
  have hzero : StageGood G V c 0 [] none none := by
    constructor
    · simp
    · simp
    · intro x hx; rcases hx with hx | hx <;> contradiction
    · simp
    · intro x hx; contradiction
    · intro x y hx; rcases hx with hx | hx <;> contradiction
  obtain ⟨I,hI⟩ := split_stage G V c k 0 [] none none hcol hzero B idx hB hidx hinj
  have hr0 : RankLE G (r+r/2+2) (Stage V c 0 [] none none) := by
    refine Or.inr ⟨I,?_⟩
    intro t ht
    obtain ⟨rep,p',q',h,hcover⟩ := hI t ht
    have hg1 := choice_first_good G h
    obtain ⟨J,hJ⟩ := split_stage G V c k 1 [] rep none hcol hg1 B idx hB hidx hinj
    have hr1 : RankLE G (r+r/2+1) (Stage V c 1 [] rep none) := by
      refine Or.inr ⟨J,?_⟩
      intro t ht
      obtain ⟨rep₂,p₂,q₂,h₂,hcover₂⟩ := hJ t ht
      have hg2 := choice_second_good G hg1 h₂
      have hr2 := normal_bound G V c k hcol B idx hB hidx hinj r 2 (by omega) [] p₂ rep₂ hg2
      simp only [List.length_nil,Nat.zero_add] at hr2
      apply rank_mono G _ _ _ _ hr2
      intro x hx
      rcases hcover₂ x hx with hx | hx | hx | hx
      · exact Or.inl hx
      · simp at hx
      · exact Or.inr (Or.inr (Or.inr hx))
      · rcases hx with hx | hx
        · exact Or.inr (Or.inr (Or.inl hx))
        · have hn := h₂.qsub x hx; contradiction
    apply rank_mono G _ _ _ _ hr1
    intro x hx
    rcases hcover x hx with hx | hx | hx | hx
    · exact Or.inl hx
    · simp at hx
    · exact Or.inr (Or.inr (Or.inl hx))
    · rcases hx with hx | hx
      · have hn := h.psub x hx; contradiction
      · have hn := h.qsub x hx; contradiction
  have hr := rank_mono G _ _ V (fun x hx => Or.inl ⟨hx,Nat.zero_le _⟩) hr0
  have he : r+r/2+2 = k+(k-2)/2 := by dsimp [r]; omega
  rw [← he]
  exact hr

/-- Universal upper bound for any finite simple graph on a list of vertices. -/
theorem color_bound (l : List α) (c : α → Nat) (k : Nat) (hk : 2 ≤ k)
    (hcol : Proper G (fun x => x ∈ l) c k) :
    RankLE G (k+(k-2)/2) (fun x => x ∈ l) := by
  classical
  let idx : α → Nat := fun x => l.idxOf x
  apply color_bound_indexed G _ c k hk hcol (l.length+1) idx (by omega)
  · intro x hx
    have he := List.idxOf_lt_length_iff.mpr hx
    dsimp [idx]; omega
  · intro x y hx hy he
    have hx' : l.idxOf x < l.length := List.idxOf_lt_length_iff.mpr hx
    have hy' : l.idxOf y < l.length := List.idxOf_lt_length_iff.mpr hy
    have h1 : l[l.idxOf x]? = some x := by rw [List.getElem?_eq_getElem hx', List.getElem_idxOf hx']
    have h2 : l[l.idxOf y]? = some y := by rw [List.getElem?_eq_getElem hy', List.getElem_idxOf hy']
    change l.idxOf x = l.idxOf y at he
    rw [he,h2] at h1
    exact Option.some.inj h1.symm

/-- For one independent color class the exact universal upper bound is one. -/
theorem one_color_bound (V : VertSet α) (c : α → Nat) (hcol : Proper G V c 1)
    (B : Nat) (idx : α → Nat) (_hB : 0 < B)
    (hidx : ∀ x, V x → idx x < B)
    (hinj : ∀ x y, V x → V y → idx x = idx y → x = y) : RankLE G 1 V := by
  have hnone : ∀ x y, V x → V y → ¬ G.adj x y := by
    intro x y hx hy ha
    exact hcol.2 x y hx hy ha (by have := hcol.1 x hx; have := hcol.1 y hy; omega)
  let I : Model G V := {
    N := B, lo := idx, hi := idx
    valid := by intro x hx; have := hidx x hx; omega
    edge := by intro x y hx hy ha; exact False.elim (hnone x y hx hy ha) }
  refine Or.inr ⟨I,?_⟩
  intro t ht x y hx hy hne
  have he : idx x = idx y := by
    change V x ∧ idx x ≤ t ∧ t ≤ idx x at hx
    change V y ∧ idx y ≤ t ∧ t ≤ idx y at hy
    omega
  exact False.elim (hne (hinj x y hx.1 hy.1 he))

end IPW
#print axioms IPW.color_bound
#print axioms IPW.one_color_bound
