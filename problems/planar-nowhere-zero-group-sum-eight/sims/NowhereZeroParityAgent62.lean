import Std

namespace NowhereZeroParityAgent62

set_option maxHeartbeats 0
set_option maxRecDepth 8192

variable {V : Type} [DecidableEq V]

abbrev Edge (V : Type) := V × V
abbrev Label (V : Type) (k : Nat) := Edge V → BitVec k

def incident (e : Edge V) (v : V) : Bool := decide (e.1 = v ∨ e.2 = v)
def wx {k : Nat} (G : List (Edge V)) (f : Label V k) (v : V) : BitVec k :=
  G.foldr (fun e a => (if incident e v then f e else 0#k) ^^^ a) (0#k)
def pair {k : Nat} (u v : V) (a : BitVec k) (z : V) : BitVec k :=
  (if u = z then a else 0#k) ^^^ (if v = z then a else 0#k)
def single {k : Nat} (e : Edge V) (a : BitVec k) : Label V k :=
  fun d => if d = e then a else 0#k

theorem xor_four {k : Nat} (a b c d : BitVec k) :
    (a ^^^ b) ^^^ (c ^^^ d) = (a ^^^ c) ^^^ (b ^^^ d) := by
  rw [BitVec.xor_assoc, ← BitVec.xor_assoc b c d, BitVec.xor_comm b c,
    BitVec.xor_assoc, ← BitVec.xor_assoc a c (b ^^^ d)]

theorem wx_add {k : Nat} (G : List (Edge V)) (f g : Label V k) (v : V) :
    wx G (fun e => f e ^^^ g e) v = wx G f v ^^^ wx G g v := by
  induction G with
  | nil => simp [wx]
  | cons e G ih =>
    simp only [wx, List.foldr_cons] at *
    rw [ih]
    by_cases h : incident e v = true
    · simp [h, xor_four]
    · simp [h]

theorem wx_zero {k : Nat} (G : List (Edge V)) (v : V) :
    wx G (fun _ => 0#k) v = 0#k := by
  induction G with
  | nil => rfl
  | cons e G ih =>
    change (if incident e v then 0#k else 0#k) ^^^ wx G (fun _ => 0#k) v = _
    simp [ih]

theorem wx_single_absent {k : Nat} {G : List (Edge V)} {e : Edge V}
    (h : e ∉ G) (a : BitVec k) (v : V) : wx G (single e a) v = 0#k := by
  induction G with
  | nil => rfl
  | cons d G ih =>
    have hd : d ≠ e := by intro he; subst d; exact h (by simp)
    have ht : e ∉ G := by intro hm; exact h (by simp [hm])
    change (if incident d v then single e a d else 0#k) ^^^ wx G (single e a) v = _
    simp [single, hd, ih ht]

theorem wx_single {k : Nat} {G : List (Edge V)} (hn : G.Nodup)
    {e : Edge V} (he : e ∈ G) (hneq : e.1 ≠ e.2) (a : BitVec k) (v : V) :
    wx G (single e a) v = pair e.1 e.2 a v := by
  induction G with
  | nil => simp at he
  | cons d G ih =>
    obtain ⟨hd, hG⟩ := List.nodup_cons.mp hn
    rcases List.mem_cons.mp he with h | h
    · subst d
      have hz := wx_single_absent hd a v
      simp only [wx, List.foldr_cons, single]
      change (if incident e v then a else 0#k) ^^^ wx G (single e a) v = _
      rw [hz, BitVec.xor_zero]
      by_cases h1 : e.1 = v <;> by_cases h2 : e.2 = v
      · exact False.elim (hneq (h1.trans h2.symm))
      · simp [incident, pair, h1, h2]
      · simp [incident, pair, h1, h2]
      · simp [incident, pair, h1, h2]
    · have hde : d ≠ e := by intro h'; subst d; exact hd h
      simp only [wx, List.foldr_cons]
      change (if incident d v then single e a d else 0#k) ^^^ wx G (single e a) v = _
      rw [ih hG h]
      simp [single, hde]

inductive Reach (G : List (Edge V)) : V → V → Prop where
  | refl (v : V) : Reach G v v
  | step {u v w : V} (h : Reach G u v) (e : (v,w) ∈ G ∨ (w,v) ∈ G) : Reach G u w

theorem pair_cancel {k : Nat} (u v w z : V) (a : BitVec k) :
    pair u v a z ^^^ pair v w a z = pair u w a z := by
  unfold pair
  rw [← BitVec.xor_assoc, BitVec.xor_assoc (if u = z then a else 0#k), BitVec.xor_self, BitVec.xor_zero]

theorem pair_comm {k : Nat} (u v z : V) (a : BitVec k) : pair u v a z = pair v u a z := by
  unfold pair; rw [BitVec.xor_comm]

theorem path_realize {k : Nat} {G : List (Edge V)} (hn : G.Nodup)
    (hs : ∀ e ∈ G, e.1 ≠ e.2) {u v : V} (h : Reach G u v) (a : BitVec k) :
    ∃ f : Label V k, ∀ z, wx G f z = pair u v a z := by
  induction h with
  | refl => exact ⟨fun _ => 0#k, fun z => by simp [wx_zero, pair]⟩
  | @step v w h hEdge ih =>
    obtain ⟨f,hf⟩ := ih
    rcases hEdge with hE | hE
    · refine ⟨fun e => f e ^^^ single (v,w) a e, fun z => ?_⟩
      rw [wx_add, hf, wx_single hn hE (hs _ hE), pair_cancel]
    · refine ⟨fun e => f e ^^^ single (w,v) a e, fun z => ?_⟩
      rw [wx_add, hf, wx_single hn hE (hs _ hE), pair_comm w v, pair_cancel]

def sx {k : Nat} (L : List V) (w : V → BitVec k) : BitVec k :=
  L.foldr (fun v a => w v ^^^ a) (0#k)

theorem sum_pairs {k : Nat} (L : List V) (w : V → BitVec k) (r z : V) (hn : L.Nodup) :
    sx L (fun v => pair r v (w v) z) =
      (if r = z then sx L w else 0#k) ^^^ (if z ∈ L then w z else 0#k) := by
  induction L with
  | nil => simp [sx]
  | cons v L ih =>
    obtain ⟨hvn, hL⟩ := List.nodup_cons.mp hn
    simp only [sx, List.foldr_cons] at *
    rw [ih hL]
    unfold pair
    by_cases hr : r = z <;> by_cases hv : v = z
    · subst v; simp [hr, hvn]
      rw [BitVec.xor_comm (w z), BitVec.xor_assoc, BitVec.xor_self, BitVec.xor_zero]
    · have hnz : z ≠ v := Ne.symm hv
      simp [hr, hv, hnz, BitVec.xor_assoc]
    · subst v; simp [hr, hvn]
    · have hnz : z ≠ v := Ne.symm hv
      simp [hr, hv, hnz]

theorem realize_sum_pairs {k : Nat} {G : List (Edge V)} (hn : G.Nodup)
    (hs : ∀ e ∈ G, e.1 ≠ e.2) (r : V) (L : List V) (w : V → BitVec k)
    (hc : ∀ v ∈ L, Reach G r v) :
    ∃ f : Label V k, ∀ z, wx G f z = sx L (fun v => pair r v (w v) z) := by
  induction L with
  | nil => exact ⟨fun _ => 0#k, fun z => by simp [wx_zero, sx]⟩
  | cons v L ih =>
    obtain ⟨f,hf⟩ := ih (fun u hu => hc u (List.mem_cons_of_mem _ hu))
    obtain ⟨g,hg⟩ := path_realize hn hs (hc v (by simp)) (w v)
    exact ⟨fun e => g e ^^^ f e, fun z => by rw [wx_add, hg, hf]; rfl⟩

theorem connected_realize {k : Nat} {G : List (Edge V)} (hn : G.Nodup)
    (hs : ∀ e ∈ G, e.1 ≠ e.2) (r : V) (L : List V) (w : V → BitVec k)
    (hL : (r :: L).Nodup) (hc : ∀ v ∈ L, Reach G r v)
    (htotal : sx (r :: L) w = 0#k) :
    ∃ f : Label V k, ∀ z ∈ r :: L, wx G f z = w z := by
  obtain ⟨hr, hLn⟩ := List.nodup_cons.mp hL
  obtain ⟨f,hf⟩ := realize_sum_pairs hn hs r L w hc
  refine ⟨f, fun z hz => ?_⟩
  rw [hf, sum_pairs L w r z hLn]
  rcases List.mem_cons.mp hz with h | h
  · subst z
    have hsum : sx L w = w r := by
      change w r ^^^ sx L w = 0#k at htotal
      exact (BitVec.xor_eq_zero_iff.mp htotal).symm
    simp [hr, hsum]
  · have hne : r ≠ z := by intro he; subst z; contradiction
    simp [hne, h]

theorem partial_realize {k : Nat} {G : List (Edge V)} (hn : G.Nodup)
    (hs : ∀ e ∈ G, e.1 ≠ e.2) (S : List V) (w : V → BitVec k)
    (hfree : ∀ v ∈ S, ∃ r, r ∉ S ∧ Reach G v r) :
    ∃ f : Label V k, ∀ v ∈ S, wx G f v = w v := by
  induction S with
  | nil => exact ⟨fun _ => 0#k, by simp⟩
  | cons v S ih =>
    obtain ⟨f,hf⟩ := ih (fun u hu => by
      obtain ⟨r, hr, hreach⟩ := hfree u (List.mem_cons_of_mem _ hu)
      exact ⟨r, fun h => hr (List.mem_cons_of_mem _ h), hreach⟩)
    obtain ⟨r,hr,hreach⟩ := hfree v (by simp)
    obtain ⟨g,hg⟩ := path_realize hn hs hreach (w v ^^^ wx G f v)
    refine ⟨fun e => g e ^^^ f e, fun z hz => ?_⟩
    rw [wx_add,hg]
    have hrz : r ≠ z := by intro he; subst r; contradiction
    by_cases hv : v = z
    · subst z; simp [pair, hrz, BitVec.xor_assoc]
    · have hm : z ∈ S := (List.mem_cons.mp hz).resolve_left (Ne.symm hv)
      simp [pair, hv, hrz, hf z hm]


theorem sx_add {k : Nat} (L : List V) (f g : V → BitVec k) :
    sx L (fun v => f v ^^^ g v) = sx L f ^^^ sx L g := by
  induction L with
  | nil => simp [sx]
  | cons v L ih =>
    simp only [sx, List.foldr_cons] at *
    rw [ih, xor_four]

theorem sx_indicator {k : Nat} (L : List V) (a : BitVec k) (v : V) (hn : L.Nodup) :
    sx L (fun z => if v = z then a else 0#k) = if v ∈ L then a else 0#k := by
  induction L with
  | nil => simp [sx]
  | cons z L ih =>
    obtain ⟨hz,hL⟩ := List.nodup_cons.mp hn
    simp only [sx, List.foldr_cons] at *
    rw [ih hL]
    by_cases h : v = z
    · subst z; simp [hz]
    · simp [h]

theorem sx_wx {k : Nat} (G : List (Edge V)) (L : List V) (f : Label V k)
    (hn : L.Nodup) (hs : ∀ e ∈ G, e.1 ≠ e.2)
    (hends : ∀ e ∈ G, e.1 ∈ L ∧ e.2 ∈ L) : sx L (wx G f) = 0#k := by
  induction G with
  | nil =>
    induction L with
    | nil => rfl
    | cons v L ih =>
      have hi := ih ((List.nodup_cons.mp hn).2) (by simp)
      change 0#k ^^^ sx L (wx [] f) = _
      simpa using hi
  | cons e G ih =>
    have he := hs e (by simp)
    have hendsE := hends e (by simp)
    have htail := ih (fun d hd => hs d (List.mem_cons_of_mem _ hd))
      (fun d hd => hends d (List.mem_cons_of_mem _ hd))
    have hpair : (fun v => wx (e :: G) f v) = fun v => pair e.1 e.2 (f e) v ^^^ wx G f v := by
      funext v
      change (if incident e v then f e else 0#k) ^^^ wx G f v = _
      by_cases h1 : e.1 = v <;> by_cases h2 : e.2 = v
      · exact False.elim (he (h1.trans h2.symm))
      · simp [incident, pair, h1, h2]
      · simp [incident, pair, h1, h2]
      · simp [incident, pair, h1, h2]
    change sx L (fun v => wx (e :: G) f v) = _
    rw [hpair, sx_add, htail, BitVec.xor_zero]
    unfold pair
    rw [sx_add, sx_indicator L _ _ hn, sx_indicator L _ _ hn]
    simp [hendsE.1, hendsE.2]

theorem wx_filter {k : Nat} (G : List (Edge V)) (p : Edge V → Bool) (f : Label V k) (v : V) :
    wx G (fun e => if p e then f e else 0#k) v = wx (G.filter p) f v := by
  induction G with
  | nil => rfl
  | cons e G ih =>
    change (if incident e v then (if p e then f e else 0#k) else 0#k) ^^^
      wx G (fun e => if p e then f e else 0#k) v = _
    rw [ih, List.filter_cons]
    by_cases hp : p e = true
    · simp only [hp, ↓reduceIte]
      rfl
    · simp [hp]

theorem wx_noincident {k : Nat} (G : List (Edge V)) (f : Label V k) (v : V)
    (h : ∀ e ∈ G, incident e v = false) : wx G f v = 0#k := by
  induction G with
  | nil => rfl
  | cons e G ih =>
    change (if incident e v then f e else 0#k) ^^^ wx G f v = _
    rw [h e (by simp)]
    simpa using ih (fun d hd => h d (List.mem_cons_of_mem _ hd))

def deletion (G : List (Edge V)) (v : V) := G.filter (fun e => !incident e v)

theorem fixed_star_realize {k : Nat} {G : List (Edge V)} (hn : G.Nodup)
    (hs : ∀ e ∈ G, e.1 ≠ e.2) (v r : V) (L : List V)
    (hL : (v :: r :: L).Nodup) (hends : ∀ e ∈ G, e.1 ∈ v :: r :: L ∧ e.2 ∈ v :: r :: L)
    (hc : ∀ u ∈ L, Reach (deletion G v) r u) (w : V → BitVec k)
    (htotal : sx (v :: r :: L) w = 0#k) (h : Label V k)
    (hv : wx G h v = w v) :
    ∃ f : Label V k, (∀ u ∈ v :: r :: L, wx G f u = w u) ∧
      (∀ e ∈ G, incident e v = true → f e = h e) := by
  let H := deletion G v
  have hH : H.Nodup := List.Pairwise.filter _ hn
  have hHs : ∀ e ∈ H, e.1 ≠ e.2 := fun e he => hs e (List.mem_filter.mp he).1
  let b := fun u => w u ^^^ wx G h u
  have hsum : sx (v :: r :: L) b = 0#k := by
    change sx (v :: r :: L) (fun u => w u ^^^ wx G h u) = _
    rw [sx_add, htotal, sx_wx G _ h hL hs hends, BitVec.xor_zero]
  have hb : b v = 0#k := by simp [b, hv]
  have ht : sx (r :: L) b = 0#k := by
    change b v ^^^ sx (r :: L) b = _ at hsum
    simpa [hb] using hsum
  obtain ⟨t,ht⟩ := connected_realize hH hHs r L b (List.nodup_cons.mp hL).2 hc ht
  let f : Label V k := fun e => h e ^^^ (if !incident e v then t e else 0#k)
  refine ⟨f, fun u hu => ?_, fun e he hi => by simp [f, hi]⟩
  change wx G (fun e => h e ^^^ (if !incident e v then t e else 0#k)) u = _
  rw [wx_add, wx_filter]
  rcases List.mem_cons.mp hu with hu | hu
  · subst u
    have hz : wx H t v = 0#k := by
      apply wx_noincident
      intro e he
      have hp := (List.mem_filter.mp he).2
      simpa using hp
    change wx G h v ^^^ wx H t v = _
    rw [hz, hv, BitVec.xor_zero]
  · change wx G h u ^^^ wx H t u = _
    rw [ht u hu]
    unfold b
    rw [BitVec.xor_comm (w u), ← BitVec.xor_assoc, BitVec.xor_self, BitVec.zero_xor]

-- Projection to a two-bit quotient and a one-bit kernel. The actual group is
-- BitVec 2 × BitVec 1 with coordinatewise xor.
def support (G : List (Edge V)) (f : Label V 2) := G.filter (fun e => f e != 0#2)
def base (f : Label V 2) : Label V 1 := fun e => if f e = 0#2 then 1#1 else 0#1
def lift (f : Label V 2) (t : Label V 1) : Label V 1 :=
  fun e => if f e = 0#2 then 1#1 else t e

theorem lift_wx (G : List (Edge V)) (f : Label V 2) (t : Label V 1) (v : V) :
    wx G (lift f t) v = wx G (base f) v ^^^ wx (support G f) t v := by
  have heq : lift f t = fun e => base f e ^^^ (if f e != 0#2 then t e else 0#1) := by
    funext e
    by_cases he : f e = 0#2 <;> simp [lift, base, he]
  rw [heq, wx_add, wx_filter]; rfl

def Good (G : List (Edge V)) (f : Label V 2) (t : Label V 1) : Prop :=
  ∀ e ∈ G, (f e, t e) ≠ (0#2, 0#1) ∧
    (wx G f e.1, wx G t e.1) ≠ (wx G f e.2, wx G t e.2)

theorem lift_proper (G : List (Edge V)) (f : Label V 2)
    (h : ∀ e ∈ G, wx G f e.1 ≠ wx G f e.2) : ∃ t, Good G f t := by
  refine ⟨base f, fun e he => ⟨?_, ?_⟩⟩
  · intro hn
    have hf := congrArg Prod.fst hn
    have ht := congrArg Prod.snd hn
    change f e = 0#2 at hf
    change base f e = 0#1 at ht
    simp [base, hf] at ht
  · intro heq; exact h e he (congrArg Prod.fst heq)

theorem lift_partial (G : List (Edge V)) (f : Label V 2) (S : List V) (y : V → BitVec 1)
    (hn : G.Nodup) (hs : ∀ e ∈ G, e.1 ≠ e.2)
    (hfree : ∀ v ∈ S, ∃ r, r ∉ S ∧ Reach (support G f) v r)
    (hproper : ∀ e ∈ G, wx G f e.1 = wx G f e.2 → e.1 ∈ S ∧ e.2 ∈ S ∧ y e.1 ≠ y e.2) :
    ∃ t, Good G f t := by
  have hN : (support G f).Nodup := List.Pairwise.filter _ hn
  have hS : ∀ e ∈ support G f, e.1 ≠ e.2 := fun e he => hs e (List.mem_filter.mp he).1
  obtain ⟨t,ht⟩ := partial_realize hN hS S (fun v => y v ^^^ wx G (base f) v) hfree
  have hcorrect : ∀ v ∈ S, wx G (lift f t) v = y v := by
    intro v hv
    rw [lift_wx, ht v hv, BitVec.xor_comm (y v), ← BitVec.xor_assoc, BitVec.xor_self, BitVec.zero_xor]
  refine ⟨lift f t, fun e he => ⟨?_, ?_⟩⟩
  · intro heq
    have hf := congrArg Prod.fst heq
    have ht := congrArg Prod.snd heq
    change f e = 0#2 at hf
    change lift f t e = 0#1 at ht
    simp [lift, hf] at ht
  · intro heq
    obtain ⟨h1,h2,hy⟩ := hproper e he (congrArg Prod.fst heq)
    have hh := congrArg Prod.snd heq
    change wx G (lift f t) e.1 = wx G (lift f t) e.2 at hh
    rw [hcorrect e.1 h1, hcorrect e.2 h2] at hh
    exact hy hh


-- Four color classes, represented by a parity mask and an explicit permutation
-- of the four elements of the elementary Abelian quotient.
def perms : List (List (BitVec 2)) := [
  [0,1,2,3],[0,1,3,2],[0,2,1,3],[0,2,3,1],[0,3,1,2],[0,3,2,1],
  [1,0,2,3],[1,0,3,2],[1,2,0,3],[1,2,3,0],[1,3,0,2],[1,3,2,0],
  [2,0,1,3],[2,0,3,1],[2,1,0,3],[2,1,3,0],[2,3,0,1],[2,3,1,0],
  [3,0,1,2],[3,0,2,1],[3,1,0,2],[3,1,2,0],[3,2,0,1],[3,2,1,0]]
def colval (p : List (BitVec 2)) (i : Fin 4) : BitVec 2 := p[i.val]?.getD 0

def hot (i : Fin 4) : BitVec 4 := BitVec.ofNat 4 (2^i.val)
def evalMask (m : BitVec 4) (p : List (BitVec 2)) : BitVec 2 :=
  (if m.getLsbD 0 then colval p 0 else 0) ^^^
  (if m.getLsbD 1 then colval p 1 else 0) ^^^
  (if m.getLsbD 2 then colval p 2 else 0) ^^^
  (if m.getLsbD 3 then colval p 3 else 0)
def balanced (m : BitVec 4) : Bool :=
  ([0,1,2,3] : List Nat).countP (fun i => m.getLsbD i) != 2

theorem perm_inj : ∀ p ∈ perms, ∀ i j : Fin 4, colval p i = colval p j → i = j := by decide

theorem eval_zero : ∀ p ∈ perms, evalMask 0 p = 0 := by decide

theorem eval_step : ∀ p ∈ perms, ∀ (m : BitVec 4) (i : Fin 4),
    evalMask (m ^^^ hot i) p = evalMask m p ^^^ colval p i := by decide

theorem choose_balanced : ∀ m : BitVec 4, balanced m = true → ∃ p ∈ perms, evalMask m p = 0 := by decide

theorem choose_exception : ∀ (m : BitVec 4) (i : Fin 4), balanced m = false →
    ∃ j : Fin 4, j ≠ i ∧ ∃ p ∈ perms, colval p j = 0 ∧ evalMask (m ^^^ hot i ^^^ hot j) p = 0 := by decide

theorem two_leaf_mask : ∀ (m : BitVec 4) (a b c d : Fin 4), a ≠ b → c ≠ d →
    ∃ a' c' : Fin 4, a' ≠ b ∧ c' ≠ d ∧ balanced (m ^^^ hot a ^^^ hot a' ^^^ hot c ^^^ hot c') = true := by decide

def classMask (L : List V) (c : V → Fin 4) : BitVec 4 := sx L (fun v => hot (c v))

theorem sum_classes (L : List V) (c : V → Fin 4) (p : List (BitVec 2)) (hp : p ∈ perms) :
    sx L (fun v => colval p (c v)) = evalMask (classMask L c) p := by
  induction L with
  | nil => exact (eval_zero p hp).symm
  | cons v L ih =>
    change colval p (c v) ^^^ sx L (fun v => colval p (c v)) =
      evalMask (hot (c v) ^^^ classMask L c) p
    rw [ih, BitVec.xor_comm (hot (c v)), eval_step p hp, BitVec.xor_comm]

def recolor (c : V → Fin 4) (v : V) (j : Fin 4) (u : V) : Fin 4 := if v = u then j else c u

theorem mask_recolor (L : List V) (c : V → Fin 4) (v : V) (j : Fin 4)
    (hn : L.Nodup) (hv : v ∈ L) :
    classMask L (recolor c v j) = classMask L c ^^^ hot (c v) ^^^ hot j := by
  have heq : (fun u => hot (recolor c v j u)) =
      (fun u => hot (c u) ^^^ (if v = u then hot (c v) ^^^ hot j else 0#4)) := by
    funext u
    by_cases h : v = u
    · subst u; simp [recolor, ← BitVec.xor_assoc]
    · simp [recolor, h]
  unfold classMask
  rw [heq, sx_add, sx_indicator L _ _ hn, if_pos hv, BitVec.xor_assoc]

-- Existence of nonzero labels summing to zero on any list of at least two
-- distinct incident edges.
theorem sx_congr {k : Nat} (L : List V) (f g : V → BitVec k) (h : ∀ v ∈ L, f v = g v) : sx L f = sx L g := by
  induction L with
  | nil => rfl
  | cons v L ih =>
    change f v ^^^ sx L f = g v ^^^ sx L g
    rw [h v (by simp), ih (fun u hu => h u (List.mem_cons_of_mem _ hu))]

theorem sx_ones (L : List V) : sx L (fun _ => 1#2) = if L.length % 2 = 0 then 0#2 else 1#2 := by
  induction L with
  | nil => rfl
  | cons v L ih =>
    change 1#2 ^^^ sx L (fun _ => 1#2) = _
    rw [ih]
    simp only [List.length_cons]
    by_cases h : L.length % 2 = 0
    · have h' : (L.length + 1) % 2 ≠ 0 := by omega
      simp [h, h']
    · have h' : (L.length + 1) % 2 = 0 := by omega
      simp [h, h']

theorem zero_nonzero_list (L : List V) (hn : L.Nodup) (hsize : 2 ≤ L.length) :
    ∃ f : V → BitVec 2, (∀ v ∈ L, f v ≠ 0) ∧ sx L f = 0 := by
  by_cases h : L.length % 2 = 0
  · exact ⟨fun _ => 1#2, fun _ _ => by change (1#2) ≠ 0; decide, by rw [sx_ones]; simp [h]⟩
  · cases L with
    | nil => simp at hsize
    | cons a L =>
      cases L with
      | nil => simp at hsize
      | cons b L =>
        obtain ⟨ha,hnt⟩ := List.nodup_cons.mp hn
        obtain ⟨hb,hL⟩ := List.nodup_cons.mp hnt
        have hab : a ≠ b := by intro he; subst b; exact ha (by simp)
        have hal : a ∉ L := fun he => ha (List.mem_cons_of_mem _ he)
        have hp : L.length % 2 ≠ 0 := by simp at h; omega
        let f : V → BitVec 2 := fun v => if v = a then 2 else if v = b then 3 else 1
        refine ⟨f, fun v hv => ?_, ?_⟩
        · unfold f
          by_cases h1 : v = a
          · simp [h1]
          · by_cases h2 : v = b
            · simp [h1,h2,Ne.symm hab]
            · simp [h1,h2,Ne.symm hab]
        · change f a ^^^ (f b ^^^ sx L f) = _
          have htail : sx L f = sx L (fun _ => 1#2) := sx_congr L _ _ (fun v hv => by
            have h1 : v ≠ a := fun he => hal (he ▸ hv)
            have h2 : v ≠ b := fun he => hb (he ▸ hv)
            simp [f,h1,h2])
          rw [htail,sx_ones]
          simp [f, Ne.symm hab, hp]

theorem wx_incident_sum {k : Nat} (G : List (Edge V)) (f : Label V k) (v : V) :
    wx G f v = sx (G.filter (fun e => incident e v)) f := by
  induction G with
  | nil => rfl
  | cons e G ih =>
    change (if incident e v then f e else 0#k) ^^^ wx G f v = _
    rw [ih, List.filter_cons]
    by_cases h : incident e v = true
    · simp only [h, ↓reduceIte]; rfl
    · simp [h]

theorem zero_star_labels (G : List (Edge V)) (v : V) (hn : G.Nodup)
    (hdeg : 2 ≤ (G.filter (fun e => incident e v)).length) :
    ∃ f : Label V 2, wx G f v = 0 ∧ ∀ e ∈ G, incident e v = true → f e ≠ 0 := by
  obtain ⟨f,hf,hs⟩ := zero_nonzero_list _ (List.Pairwise.filter _ hn) hdeg
  exact ⟨f, by rw [wx_incident_sum,hs], fun e he hi => hf e (List.mem_filter.mpr ⟨he,hi⟩)⟩


def Adj (G : List (Edge V)) (u v : V) : Prop := (u,v) ∈ G ∨ (v,u) ∈ G

theorem adj_symm {G : List (Edge V)} {u v : V} (h : Adj G u v) : Adj G v u := h.symm

theorem support_sub {G : List (Edge V)} {f : Label V 2} {e : Edge V}
    (he : e ∈ support G f) : e ∈ G := (List.mem_filter.mp he).1

theorem support_ne {G : List (Edge V)} {f : Label V 2} {e : Edge V}
    (he : e ∈ support G f) : f e ≠ 0 := by
  have h := (List.mem_filter.mp he).2
  simpa using h

theorem support_mem {G : List (Edge V)} {f : Label V 2} {e : Edge V}
    (he : e ∈ G) (hf : f e ≠ 0) : e ∈ support G f := List.mem_filter.mpr ⟨he, by simpa using hf⟩

theorem support_adj_sub {G : List (Edge V)} {f : Label V 2} {u v : V}
    (h : Adj (support G f) u v) : Adj G u v := h.elim (fun h => Or.inl (support_sub h)) (fun h => Or.inr (support_sub h))

theorem another_support_edge (G : List (Edge V)) (f : Label V 2) (u : V) (e : Edge V)
    (hn : G.Nodup) (he : e ∈ support G f) (hi : incident e u = true)
    (hz : wx G f u = 0) : ∃ d ∈ support G f, incident d u = true ∧ d ≠ e := by
  classical
  by_cases h : ∃ d ∈ support G f, incident d u = true ∧ d ≠ e
  · exact h
  · let J := G.filter (fun d => incident d u)
    have heJ : e ∈ J := List.mem_filter.mpr ⟨support_sub he,hi⟩
    have hJ : J.Nodup := List.Pairwise.filter _ hn
    have heq : sx J f = sx J (fun d => if e = d then f e else 0#2) := by
      apply sx_congr
      intro d hd
      by_cases hed : e = d
      · subst d; simp
      · have hdG := (List.mem_filter.mp hd).1
        have hdI := (List.mem_filter.mp hd).2
        have hd0 : f d = 0 := by
          by_cases h0 : f d = 0
          · exact h0
          · exact False.elim (h ⟨d,support_mem hdG h0,hdI,Ne.symm hed⟩)
        simp [hed,hd0]
    rw [wx_incident_sum] at hz
    change sx J f = 0 at hz
    rw [heq,sx_indicator J (f e) e hJ,if_pos heJ] at hz
    exact False.elim (support_ne he hz)

theorem another_support_neighbour (G : List (Edge V)) (f : Label V 2) (u v : V)
    (hn : G.Nodup) (hs : ∀ e ∈ G, e.1 ≠ e.2)
    (hrev : ∀ e ∈ G, (e.2,e.1) ∉ G)
    (he : Adj (support G f) u v) (hz : wx G f u = 0) :
    ∃ r, r ≠ v ∧ r ≠ u ∧ Adj (support G f) u r := by
  have helper : ∀ e ∈ support G f, (e = (u,v) ∨ e = (v,u)) →
      ∃ r, r ≠ v ∧ r ≠ u ∧ Adj (support G f) u r := by
    intro e he heuv
    have hi : incident e u = true := by rcases heuv with h|h <;> subst e <;> simp [incident]
    obtain ⟨d,hd,hdi,hdne⟩ := another_support_edge G f u e hn he hi hz
    have dneq := hs d (support_sub hd)
    have hnotrev := hrev e (support_sub he)
    have hdi' : d.1 = u ∨ d.2 = u := of_decide_eq_true hdi
    rcases hdi' with h1|h2
    · refine ⟨d.2, ?_, ?_, Or.inl ?_⟩
      · intro hv
        have de : d = (u,v) := Prod.ext h1 hv
        rcases heuv with ee|ee
        · exact hdne (de.trans ee.symm)
        · rw [ee] at hnotrev
          exact hnotrev (de ▸ support_sub hd)
      · exact fun h => dneq (h1.trans h.symm)
      · simpa only [← h1] using hd
    · refine ⟨d.1, ?_, ?_, Or.inr ?_⟩
      · intro hv
        have de : d = (v,u) := Prod.ext hv h2
        rcases heuv with ee|ee
        · rw [ee] at hnotrev
          exact hnotrev (de ▸ support_sub hd)
        · exact hdne (de.trans ee.symm)
      · exact fun h => dneq (h.trans h2.symm)
      · simpa only [← h2] using hd
  rcases he with h|h
  · exact helper (u,v) h (Or.inl rfl)
  · exact helper (v,u) h (Or.inr rfl)

theorem support_star_free (G : List (Edge V)) (f : Label V 2) (S : List V) (v : V)
    (hn : G.Nodup) (hs : ∀ e ∈ G, e.1 ≠ e.2)
    (hrev : ∀ e ∈ G, (e.2,e.1) ∉ G)
    (hroot : v ∈ S) (hother : ∃ u ∈ S, u ≠ v)
    (hstar : ∀ u ∈ S, u ≠ v → Adj (support G f) v u)
    (hindep : ∀ u ∈ S, ∀ w ∈ S, u ≠ v → w ≠ v → ¬Adj G u w)
    (hz : ∀ u ∈ S, wx G f u = 0) :
    ∀ z ∈ S, ∃ r, r ∉ S ∧ Reach (support G f) z r := by
  obtain ⟨u,hu,huv⟩ := hother
  have hvu := hstar u hu huv
  obtain ⟨r,hrv,hru,hur⟩ := another_support_neighbour G f u v hn hs hrev (adj_symm hvu) (hz u hu)
  have hr : r ∉ S := fun hr => hindep u hu r hr huv hrv (support_adj_sub hur)
  intro z hzS
  have hreach : Reach (support G f) z v := by
    by_cases h : z = v
    · subst z; exact Reach.refl v
    · exact Reach.step (Reach.refl z) (adj_symm (hstar z hzS h))
  exact ⟨r,hr,Reach.step (Reach.step hreach hvu) hur⟩


def ProperColor (G : List (Edge V)) (c : V → Fin 4) : Prop := ∀ e ∈ G, c e.1 ≠ c e.2

theorem elementaryEight_balanced (G : List (Edge V)) (r : V) (L : List V)
    (hn : G.Nodup) (hs : ∀ e ∈ G, e.1 ≠ e.2)
    (hL : (r :: L).Nodup) (hends : ∀ e ∈ G, e.1 ∈ r :: L ∧ e.2 ∈ r :: L)
    (hc : ∀ u ∈ L, Reach G r u) (c : V → Fin 4) (hp : ProperColor G c)
    (hb : balanced (classMask (r :: L) c) = true) : ∃ f t, Good G f t := by
  obtain ⟨p,hp',ht⟩ := choose_balanced _ hb
  let w := fun u => colval p (c u)
  have htotal : sx (r :: L) w = 0 := by rw [sum_classes _ _ p hp',ht]
  obtain ⟨f,hf⟩ := connected_realize hn hs r L w hL hc htotal
  obtain ⟨t,ht⟩ := lift_proper G f (fun e he h => by
    rw [hf e.1 (hends e he).1,hf e.2 (hends e he).2] at h
    exact hp e he (perm_inj p hp' _ _ h))
  exact ⟨f,t,ht⟩

theorem proper_adj {G : List (Edge V)} {c : V → Fin 4} (hp : ProperColor G c)
    {u w : V} (he : Adj G u w) : c u ≠ c w := by
  rcases he with he|he
  · exact hp (u,w) he
  · exact Ne.symm (hp (w,u) he)

theorem elementaryEight_noncut (G : List (Edge V)) (v r : V) (L : List V)
    (hn : G.Nodup) (hs : ∀ e ∈ G, e.1 ≠ e.2) (hrev : ∀ e ∈ G, (e.2,e.1) ∉ G)
    (hL : (v :: r :: L).Nodup) (hends : ∀ e ∈ G, e.1 ∈ v :: r :: L ∧ e.2 ∈ v :: r :: L)
    (hc : ∀ u ∈ r :: L, Reach G v u) (hdc : ∀ u ∈ L, Reach (deletion G v) r u)
    (hdeg : 2 ≤ (G.filter (fun e => incident e v)).length)
    (c : V → Fin 4) (hp : ProperColor G c) : ∃ f t, Good G f t := by
  classical
  by_cases hb : balanced (classMask (v :: r :: L) c) = true
  · exact elementaryEight_balanced G v (r :: L) hn hs hL hends hc c hp hb
  · have hb' : balanced (classMask (v :: r :: L) c) = false := by
      cases hbal : balanced (classMask (v :: r :: L) c) <;> simp_all
    obtain ⟨j,hji,p,hp',hj0,hbal⟩ := choose_exception _ (c v) hb'
    let c' := recolor c v j
    let w := fun u => colval p (c' u)
    have htotal : sx (v :: r :: L) w = 0 := by
      change sx (v :: r :: L) (fun u => colval p (recolor c v j u)) = 0
      rw [sum_classes _ _ p hp',mask_recolor _ c v j hL (by simp),hbal]
    have hwv : w v = 0 := by simp [w,c',recolor,hj0]
    obtain ⟨h,hv,hnz⟩ := zero_star_labels G v hn hdeg
    obtain ⟨f,hf,hfstar⟩ := fixed_star_realize hn hs v r L hL hends hdc w htotal h (hv.trans hwv.symm)
    let S := (v :: r :: L).filter (fun u => decide (u = v ∨ Adj G v u ∧ c u = j))
    let y : V → BitVec 1 := fun u => if u = v then 0#1 else 1#1
    have memS : ∀ u, u ∈ S ↔ u ∈ v :: r :: L ∧ (u = v ∨ Adj G v u ∧ c u = j) := by
      intro u
      simp only [S, List.mem_filter, decide_eq_true_eq]
    have hroot : v ∈ S := (memS v).mpr ⟨by simp,Or.inl rfl⟩
    have hstar : ∀ u ∈ S, u ≠ v → Adj (support G f) v u := by
      intro u hu hne
      obtain ⟨hAdj,_⟩ := (memS u).mp hu |>.2.resolve_left hne
      rcases hAdj with he|he
      · have hi : incident (v,u) v = true := by simp [incident]
        exact Or.inl (support_mem he (by rw [hfstar _ he hi]; exact hnz _ he hi))
      · have hi : incident (u,v) v = true := by simp [incident]
        exact Or.inr (support_mem he (by rw [hfstar _ he hi]; exact hnz _ he hi))
    have hj : ∀ u ∈ S, u ≠ v → c u = j := by
      intro u hu hne; exact ((memS u).mp hu |>.2.resolve_left hne).2
    have hindep : ∀ u ∈ S, ∀ z ∈ S, u ≠ v → z ≠ v → ¬Adj G u z := by
      intro u hu z hz hune hzne he
      exact proper_adj hp he ((hj u hu hune).trans (hj z hz hzne).symm)
    have hz : ∀ u ∈ S, wx G f u = 0 := by
      intro u hu; rw [hf u ((memS u).mp hu).1]
      by_cases he : u = v
      · subst u; exact hwv
      · have hcj := hj u hu he
        simp [w,c',recolor,Ne.symm he,hcj,hj0]
    have hconf : ∀ e ∈ G, wx G f e.1 = wx G f e.2 → e.1 ∈ S ∧ e.2 ∈ S ∧ y e.1 ≠ y e.2 := by
      intro e he hw
      have he1 := (hends e he).1
      have he2 := (hends e he).2
      rw [hf e.1 he1,hf e.2 he2] at hw
      have hce : c' e.1 = c' e.2 := perm_inj p hp' _ _ hw
      have hneq := hs e he
      by_cases h1 : e.1 = v
      · have h2 : e.2 ≠ v := fun h => hneq (h1.trans h.symm)
        have hce2 : c e.2 = j := by
          simpa [c',recolor,h1,Ne.symm h2] using hce.symm
        have ha : Adj G v e.2 := by
          apply Or.inl; simpa only [← h1] using he
        exact ⟨h1 ▸ hroot, (memS e.2).mpr ⟨he2,Or.inr ⟨ha,hce2⟩⟩,by simp [y,h1,h2]⟩
      · by_cases h2 : e.2 = v
        · have hce1 : c e.1 = j := by simpa [c',recolor,h2,Ne.symm h1] using hce
          have ha : Adj G v e.1 := by
            apply Or.inr; simpa only [← h2] using he
          exact ⟨(memS e.1).mpr ⟨he1,Or.inr ⟨ha,hce1⟩⟩,h2 ▸ hroot,by simp [y,h1,h2]⟩
        · exact False.elim (hp e he (by simpa [c',recolor,Ne.symm h1,Ne.symm h2] using hce))
    by_cases hother : ∃ u ∈ S, u ≠ v
    · have hfree := support_star_free G f S v hn hs hrev hroot hother hstar hindep hz
      obtain ⟨t,ht⟩ := lift_partial G f S y hn hs hfree hconf
      exact ⟨f,t,ht⟩
    · have hproper : ∀ e ∈ G, wx G f e.1 ≠ wx G f e.2 := by
        intro e he hEq
        obtain ⟨h1,h2,hy⟩ := hconf e he hEq
        have h1' : e.1 = v := by
          by_cases h : e.1 = v
          · exact h
          · exact False.elim (hother ⟨e.1,h1,h⟩)
        have h2' : e.2 = v := by
          by_cases h : e.2 = v
          · exact h
          · exact False.elim (hother ⟨e.2,h2,h⟩)
        exact hs e he (h1'.trans h2'.symm)
      obtain ⟨t,ht⟩ := lift_proper G f hproper
      exact ⟨f,t,ht⟩


def Leaf (G : List (Edge V)) (u b : V) : Prop := Adj G u b ∧ ∀ z, Adj G u z → z = b

theorem recolor_leaf {G : List (Edge V)} {c : V → Fin 4} (hp : ProperColor G c)
    (hs : ∀ e ∈ G, e.1 ≠ e.2) {u b : V} (hleaf : Leaf G u b) (j : Fin 4)
    (hj : j ≠ c b) : ProperColor G (recolor c u j) := by
  intro e he heq
  by_cases h1 : e.1 = u
  · have h2 : e.2 ≠ u := fun h => hs e he (h1.trans h.symm)
    have he2 : e.2 = b := hleaf.2 _ (Or.inl (h1 ▸ he))
    have hub : u ≠ b := fun h => h2 (he2.trans h.symm)
    exact hj (by simpa [recolor,h1,Ne.symm h2,he2,hub] using heq)
  · by_cases h2 : e.2 = u
    · have he1 : e.1 = b := hleaf.2 _ (Or.inr (h2 ▸ he))
      have hub : u ≠ b := fun h => h1 (he1.trans h.symm)
      exact hj (by simpa [recolor,Ne.symm h1,h2,he1,hub] using heq.symm)
    · exact hp e he (by simpa [recolor,Ne.symm h1,Ne.symm h2] using heq)

theorem elementaryEight_two_leaves (G : List (Edge V)) (r : V) (L : List V)
    (hn : G.Nodup) (hs : ∀ e ∈ G, e.1 ≠ e.2)
    (hL : (r :: L).Nodup) (hends : ∀ e ∈ G, e.1 ∈ r :: L ∧ e.2 ∈ r :: L)
    (hc : ∀ u ∈ L, Reach G r u) (c : V → Fin 4) (hp : ProperColor G c)
    (u b z d : V) (hu : u ∈ r :: L) (hz : z ∈ r :: L)
    (hu' : Leaf G u b) (hz' : Leaf G z d) (huz : u ≠ z) (hadj : ¬Adj G u z) :
    ∃ f t, Good G f t := by
  have hab : c u ≠ c b := proper_adj hp hu'.1
  have hcd : c z ≠ c d := proper_adj hp hz'.1
  obtain ⟨a',c',ha,hc',hbal⟩ := two_leaf_mask (classMask (r :: L) c) (c u) (c b) (c z) (c d) hab hcd
  let c1 := recolor c u a'
  let c2 := recolor c1 z c'
  have hp1 : ProperColor G c1 := recolor_leaf hp hs hu' a' ha
  have hud : u ≠ d := by
    intro h; exact hadj (adj_symm (h ▸ hz'.1))
  have hc1d : c1 d = c d := by simp [c1,recolor,hud]
  have hc1z : c1 z = c z := by simp [c1,recolor,huz]
  have hp2 : ProperColor G c2 := recolor_leaf hp1 hs hz' c' (by rw [hc1d]; exact hc')
  have hb : balanced (classMask (r :: L) c2) = true := by
    change balanced (classMask (r :: L) (recolor c1 z c')) = true
    rw [mask_recolor _ c1 z c' hL hz, hc1z]
    change balanced (classMask (r :: L) (recolor c u a') ^^^ hot (c z) ^^^ hot c') = true
    rw [mask_recolor _ c u a' hL hu]
    exact hbal
  exact elementaryEight_balanced G r L hn hs hL hends hc c2 hp2 hb


theorem reach_mono {G H : List (Edge V)} (hsub : ∀ e ∈ G, e ∈ H) {u v : V} (h : Reach G u v) : Reach H u v := by
  induction h with
  | refl => exact Reach.refl _
  | step h he ih => exact Reach.step ih (he.elim (fun h => Or.inl (hsub _ h)) (fun h => Or.inr (hsub _ h)))

theorem reach_trans {G : List (Edge V)} {u v w : V} (h : Reach G u v) (h' : Reach G v w) : Reach G u w := by
  induction h' with
  | refl => exact h
  | step h' he ih => exact Reach.step ih he

theorem reach_symm {G : List (Edge V)} {u v : V} (h : Reach G u v) : Reach G v u := by
  induction h with
  | refl => exact Reach.refl _
  | step h he ih => exact reach_trans (Reach.step (Reach.refl _) he.symm) ih

theorem adj_ends {G : List (Edge V)} {L : List V} (hends : ∀ e ∈ G, e.1 ∈ L ∧ e.2 ∈ L)
    {u v : V} (h : Adj G u v) : u ∈ L ∧ v ∈ L := by
  rcases h with he|he
  · exact hends (u,v) he
  · exact (hends (v,u) he).symm

theorem adj_distinct {G : List (Edge V)} (hs : ∀ e ∈ G, e.1 ≠ e.2)
    {u v : V} (h : Adj G u v) : u ≠ v := by
  rcases h with he|he
  · exact hs (u,v) he
  · exact Ne.symm (hs (v,u) he)

def induced (G : List (Edge V)) (S : List V) := G.filter (fun e => decide (e.1 ∈ S ∧ e.2 ∈ S))

theorem adj_induced {G : List (Edge V)} {S : List V} {u v : V}
    (he : Adj G u v) (hu : u ∈ S) (hv : v ∈ S) : Adj (induced G S) u v := by
  rcases he with he|he
  · exact Or.inl (List.mem_filter.mpr ⟨he,by simp [hu,hv]⟩)
  · exact Or.inr (List.mem_filter.mpr ⟨he,by simp [hu,hv]⟩)

theorem boundary_edge {G : List (Edge V)} (S : List V) {r u : V}
    (hr : r ∈ S) (hu : u ∉ S) (h : Reach G r u) : ∃ x ∈ S, ∃ y, y ∉ S ∧ Adj G x y := by
  induction h with
  | refl => exact False.elim (hu hr)
  | @step v w h he ih =>
    by_cases hv : v ∈ S
    · exact ⟨v,hv,w,hu,he⟩
    · exact ih hv

theorem grow_noncut (G : List (Edge V)) (S R : List V) (r : V)
    (hr : r ∈ S) (hn : (S ++ R).Nodup) (hR : R ≠ [])
    (hends : ∀ e ∈ G, e.1 ∈ S ++ R ∧ e.2 ∈ S ++ R)
    (hc : ∀ u ∈ S ++ R, Reach G r u)
    (hS : ∀ u ∈ S, Reach (induced G S) r u) :
    ∃ v ∈ R, ∀ u ∈ S ++ R, u ≠ v → Reach (deletion G v) r u := by
  have hSR := List.nodup_append.mp hn
  by_cases hlen : R.length = 1
  · cases R with
    | nil => exact False.elim (hR rfl)
    | cons v R =>
      have he : R = [] := by simpa using hlen
      subst R
      have hv : v ∉ S := fun h => hSR.2.2 v h v (by simp) rfl
      refine ⟨v,by simp,fun u hu hune => ?_⟩
      have huS : u ∈ S := (List.mem_append.mp hu).resolve_right (by simpa using hune)
      apply reach_mono (G := induced G S) (h := hS u huS)
      intro e he
      have heG := (List.mem_filter.mp he).1
      have heS : e.1 ∈ S ∧ e.2 ∈ S := of_decide_eq_true (List.mem_filter.mp he).2
      have h1 : e.1 ≠ v := fun h => hv (h ▸ heS.1)
      have h2 : e.2 ≠ v := fun h => hv (h ▸ heS.2)
      exact List.mem_filter.mpr ⟨heG,by simp [incident,h1,h2]⟩
  · obtain ⟨z,hz⟩ := List.exists_mem_of_ne_nil R hR
    have hzS : z ∉ S := fun h => hSR.2.2 z h z hz rfl
    obtain ⟨x,hx,y,hy,hxy⟩ := boundary_edge S hr hzS (hc z (List.mem_append_right S hz))
    have hyR : y ∈ R := (List.mem_append.mp (adj_ends hends hxy).2).resolve_left hy
    have hmem : ∀ u, u ∈ (y :: S) ++ R.erase y ↔ u ∈ S ++ R := by
      intro u
      simp only [List.mem_append,List.mem_cons,hSR.2.1.mem_erase_iff]
      by_cases h : u = y
      · subst u; simp [hyR]
      · simp [h]
    have hn' : ((y :: S) ++ R.erase y).Nodup := by
      apply List.nodup_append.mpr
      refine ⟨List.nodup_cons.mpr ⟨hy,hSR.1⟩,hSR.2.1.erase _,?_⟩
      intro a ha b hb hab
      subst b
      obtain ⟨hne,hr'⟩ := hSR.2.1.mem_erase_iff.mp hb
      rcases List.mem_cons.mp ha with h|h
      · exact hne h
      · exact hSR.2.2 a h a hr' rfl
    have hR' : R.erase y ≠ [] := by
      intro h
      have hlen' := List.length_erase_of_mem hyR
      rw [h] at hlen'
      have hpos := List.length_pos_iff.mpr hR
      simp at hlen'
      omega
    have hS' : ∀ u ∈ y :: S, Reach (induced G (y :: S)) r u := by
      have hm : ∀ e ∈ induced G S, e ∈ induced G (y :: S) := by
        intro e he
        have hs : e.1 ∈ S ∧ e.2 ∈ S := of_decide_eq_true (List.mem_filter.mp he).2
        exact List.mem_filter.mpr ⟨(List.mem_filter.mp he).1,by simp [hs.1,hs.2]⟩
      intro u hu
      rcases List.mem_cons.mp hu with h|h
      · subst u
        exact Reach.step (reach_mono hm (hS x hx)) (adj_induced hxy (by simp [hx]) (by simp))
      · exact reach_mono hm (hS u h)
    obtain ⟨v,hv,hv'⟩ := grow_noncut G (y :: S) (R.erase y) r
      (by simp [hr]) hn' hR' (fun e he => ⟨(hmem _).mpr (hends e he).1,(hmem _).mpr (hends e he).2⟩)
      (fun u hu => hc u ((hmem u).mp hu)) hS'
    exact ⟨v,List.mem_of_mem_erase hv,fun u hu hu' => hv' u ((hmem u).mpr hu) hu'⟩
termination_by R.length
decreasing_by
  rw [List.length_erase_of_mem hyR]
  have := List.length_pos_iff.mpr hR
  omega


def Connected (G : List (Edge V)) (U : List V) : Prop := ∀ u ∈ U, ∀ w ∈ U, Reach G u w

def Noncut (G : List (Edge V)) (U : List V) (v : V) : Prop :=
  ∀ u ∈ U, ∀ w ∈ U, u ≠ v → w ≠ v → Reach (deletion G v) u w

theorem noncut_other (G : List (Edge V)) (U : List V) (r : V)
    (hr : r ∈ U) (hn : U.Nodup) (hlen : 2 ≤ U.length)
    (hends : ∀ e ∈ G, e.1 ∈ U ∧ e.2 ∈ U) (hc : Connected G U) :
    ∃ v ∈ U, v ≠ r ∧ Noncut G U v := by
  let R := U.erase r
  have hperm : U.Perm ([r] ++ R) := List.perm_cons_erase hr
  have hR : R ≠ [] := by
    intro h
    have hl := List.length_erase_of_mem hr
    change R.length = U.length - 1 at hl
    rw [h] at hl
    simp at hl
    omega
  obtain ⟨v,hv,hv'⟩ := grow_noncut G [r] R r (by simp) (hperm.nodup_iff.mp hn) hR
    (fun e he => ⟨hperm.mem_iff.mp (hends e he).1,hperm.mem_iff.mp (hends e he).2⟩)
    (fun u hu => hc r hr u (hperm.mem_iff.mpr hu))
    (fun u hu => by
      have h : u = r := by simpa using hu
      subst u
      exact Reach.refl r)
  have hvU := hn.mem_erase_iff.mp hv
  refine ⟨v,hvU.2,hvU.1,fun u hu w hw huv hwv => ?_⟩
  exact reach_trans (reach_symm (hv' u (hperm.mem_iff.mp hu) huv)) (hv' w (hperm.mem_iff.mp hw) hwv)

theorem elementaryEight_at_noncut (G : List (Edge V)) (U : List V) (v : V)
    (hn : G.Nodup) (hs : ∀ e ∈ G, e.1 ≠ e.2) (hrev : ∀ e ∈ G, (e.2,e.1) ∉ G)
    (hU : U.Nodup) (hlen : 2 ≤ U.length)
    (hends : ∀ e ∈ G, e.1 ∈ U ∧ e.2 ∈ U) (hc : Connected G U)
    (hv : v ∈ U) (hcut : Noncut G U v) (hdeg : 2 ≤ (G.filter (fun e => incident e v)).length)
    (c : V → Fin 4) (hp : ProperColor G c) : ∃ f t, Good G f t := by
  have hR : U.erase v ≠ [] := by
    intro h; have hl := List.length_erase_of_mem hv; rw [h] at hl; simp at hl; omega
  obtain ⟨r,hr⟩ := List.exists_mem_of_ne_nil _ hR
  let L := (U.erase v).erase r
  have hperm : U.Perm (v :: r :: L) := (List.perm_cons_erase hv).trans ((List.perm_cons_erase hr).cons v)
  have hr' := hU.mem_erase_iff.mp hr
  have htail : ∀ u ∈ L, u ≠ v ∧ u ∈ U := by
    intro u hu
    exact hU.mem_erase_iff.mp (List.mem_of_mem_erase hu)
  exact elementaryEight_noncut G v r L hn hs hrev (hperm.nodup_iff.mp hU)
    (fun e he => ⟨hperm.mem_iff.mp (hends e he).1,hperm.mem_iff.mp (hends e he).2⟩)
    (fun u hu => hc v hv u (hperm.mem_iff.mpr (List.mem_cons_of_mem _ hu)))
    (fun u hu => hcut r hr'.2 u (htail u hu).2 hr'.1 (htail u hu).1) hdeg c hp

theorem reach_neighbour {G : List (Edge V)} {u v : V} (h : Reach G u v) (hne : u ≠ v) : ∃ w, Adj G u w := by
  induction h with
  | refl => exact False.elim (hne rfl)
  | @step z w h he ih =>
    by_cases hz : u = z
    · subst z; exact ⟨w,he⟩
    · exact ih hz

theorem mem_eq_of_length_lt_two (L : List V) (h : L.length < 2) {a b : V} (ha : a ∈ L) (hb : b ∈ L) : a = b := by
  cases L with
  | nil => simp at ha
  | cons x L =>
    have hl : L = [] := by
      have hz : L.length = 0 := by simp at h; omega
      exact List.eq_nil_of_length_eq_zero hz
    subst L
    have ha' : a = x := by simpa using ha
    have hb' : b = x := by simpa using hb
    exact ha'.trans hb'.symm

theorem leaf_of_small_degree (G : List (Edge V)) (u : V)
    (hdeg : (G.filter (fun e => incident e u)).length < 2)
    (hhas : ∃ b, Adj G u b) : ∃ b, Leaf G u b := by
  obtain ⟨b,hb⟩ := hhas
  refine ⟨b,hb,fun z hz => ?_⟩
  let J := G.filter (fun e => incident e u)
  have hJ : J.length < 2 := hdeg
  have hf : ∀ w, Adj G u w → Adj J u w := by
    intro w hw
    rcases hw with he|he
    · exact Or.inl (List.mem_filter.mpr ⟨he,by simp [incident]⟩)
    · exact Or.inr (List.mem_filter.mpr ⟨he,by simp [incident]⟩)
  rcases hf b hb with h1|h1 <;> rcases hf z hz with h2|h2
  · exact (congrArg Prod.snd (mem_eq_of_length_lt_two J hJ h2 h1))
  · have he := mem_eq_of_length_lt_two J hJ h2 h1
    exact (congrArg Prod.fst he).trans (congrArg Prod.snd he)
  · have he := mem_eq_of_length_lt_two J hJ h2 h1
    exact (congrArg Prod.snd he).trans (congrArg Prod.fst he)
  · exact (congrArg Prod.fst (mem_eq_of_length_lt_two J hJ h2 h1))

theorem two_leaves_nonadjacent (G : List (Edge V)) (U : List V)
    (hU : U.Nodup) (hlen : 3 ≤ U.length) (hc : Connected G U)
    {u z b d : V} (hu : u ∈ U) (hz : z ∈ U) (huz : u ≠ z)
    (h1 : Leaf G u b) (h2 : Leaf G z d) : ¬Adj G u z := by
  intro he
  have hzb : z = b := h1.2 z he
  have hud : u = d := h2.2 u he.symm
  subst b; subst d
  have hz' : z ∈ U.erase u := hU.mem_erase_iff.mpr ⟨Ne.symm huz,hz⟩
  have hlen' : 0 < ((U.erase u).erase z).length := by
    rw [List.length_erase_of_mem hz',List.length_erase_of_mem hu]
    omega
  obtain ⟨w,hw⟩ := List.exists_mem_of_ne_nil _ (List.length_pos_iff.mp hlen')
  obtain ⟨hwz,hw'⟩ := (hU.erase u).mem_erase_iff.mp hw
  obtain ⟨hwu,hwU⟩ := hU.mem_erase_iff.mp hw'
  have hreach := hc u hu w hwU
  have hp : ∀ t, Reach G u t → t = u ∨ t = z := by
    intro t ht
    induction ht with
    | refl => exact Or.inl rfl
    | @step x y hx hxy ih =>
      rcases ih with h|h
      · subst x; exact Or.inr (h1.2 _ hxy)
      · subst x; exact Or.inl (h2.2 _ hxy)
  exact (hp w hreach).elim hwu hwz

theorem elementaryEight (G : List (Edge V)) (U : List V)
    (hn : G.Nodup) (hs : ∀ e ∈ G, e.1 ≠ e.2) (hrev : ∀ e ∈ G, (e.2,e.1) ∉ G)
    (hU : U.Nodup) (hlen : 3 ≤ U.length)
    (hends : ∀ e ∈ G, e.1 ∈ U ∧ e.2 ∈ U) (hc : Connected G U)
    (c : V → Fin 4) (hp : ProperColor G c) : ∃ f t, Good G f t := by
  classical
  by_cases hex : ∃ v ∈ U, Noncut G U v ∧ 2 ≤ (G.filter (fun e => incident e v)).length
  · obtain ⟨v,hv,hcut,hdeg⟩ := hex
    exact elementaryEight_at_noncut G U v hn hs hrev hU (by omega) hends hc hv hcut hdeg c hp
  · cases U with
    | nil => simp at hlen
    | cons r L =>
      have hr : r ∈ r :: L := by simp
      obtain ⟨u,hu,hur,hcutu⟩ := noncut_other G (r :: L) r hr hU (by omega) hends hc
      obtain ⟨z,hz,hzu,hcutz⟩ := noncut_other G (r :: L) u hu hU (by omega) hends hc
      have hdu : (G.filter (fun e => incident e u)).length < 2 := by
        by_cases h : 2 ≤ (G.filter (fun e => incident e u)).length
        · exact False.elim (hex ⟨u,hu,hcutu,h⟩)
        · omega
      have hdz : (G.filter (fun e => incident e z)).length < 2 := by
        by_cases h : 2 ≤ (G.filter (fun e => incident e z)).length
        · exact False.elim (hex ⟨z,hz,hcutz,h⟩)
        · omega
      obtain ⟨b,hb⟩ := leaf_of_small_degree G u hdu (reach_neighbour (hc u hu r hr) hur)
      obtain ⟨d,hd⟩ := leaf_of_small_degree G z hdz (reach_neighbour (hc z hz u hu) hzu)
      have hno := two_leaves_nonadjacent G (r :: L) hU hlen hc hu hz (Ne.symm hzu) hb hd
      exact elementaryEight_two_leaves G r L hn hs hU hends
        (fun w hw => hc r hr w (List.mem_cons_of_mem _ hw)) c hp u b z d hu hz hb hd (Ne.symm hzu) hno

#print axioms elementaryEight
end NowhereZeroParityAgent62
