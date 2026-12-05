import Std

/-
The occupancy interval obstruction for positive-slack Kneser round burning.
Counts are measured in a fixed membership cell of the early manual sources.
The literal list-partition lemma below identifies the exact slack count in
that cell; no independence or probabilistic premise is used.
-/
namespace KneserAtom67

def Near (c L H a : Nat) : Prop := a ≤ L ∨ c ≤ a + H

def B (p d : Nat) : Nat → Nat
  | 0 => 0
  | i+1 => p * B p d i + d

theorem B_le_succ (p d : Nat) (hp : 1 ≤ p) (i : Nat) :
    B p d i ≤ B p d (i+1) := by
  simp only [B]
  have := Nat.mul_le_mul_right (B p d i) hp
  simp at this
  omega

theorem sum_le_mul (l : List Nat) (L : Nat) (h : ∀ a ∈ l, a ≤ L) :
    l.sum ≤ l.length * L := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [List.sum_cons,List.length_cons,Nat.add_mul,Nat.one_mul]
    omega

theorem member_le_sum (l : List Nat) (a : Nat) (h : a ∈ l) : a ≤ l.sum := by
  induction l with
  | nil => simp at h
  | cons b l ih =>
    simp only [List.mem_cons] at h
    simp only [List.sum_cons]
    rcases h with rfl | h
    · omega
    · have := ih h; omega

-- The exact occupancy rule: the target plus p witnesses plus slack counts
-- partitions the c points of this cell.
theorem near_step {c p d L H a q : Nat} {ws : List Nat}
    (hlen : ws.length=p) (hq : q≤d) (hpart : a+ws.sum+q=c)
    (hb : ∀ w ∈ ws, Near c L H w) : Near c H (p*L+d) a := by
  by_cases hh : ∃ w ∈ ws, c≤w+H
  · obtain ⟨w,hw,hwH⟩ := hh
    have := member_le_sum ws w hw
    exact Or.inl (by omega)
  · have hl : ∀ w ∈ ws, w≤L := by
      intro w hw
      rcases hb w hw with hl|hh'
      · exact hl
      · exact False.elim (hh ⟨w,hw,hh'⟩)
    have hs := sum_le_mul ws L hl
    rw [hlen] at hs
    exact Or.inr (by omega)

-- Local time 0 is the end of round p+1.  At that time the atom is
-- entirely absent or entirely present in every burned vertex.
-- Subsequent manual sources also have an extreme occupancy in the cell.
def ValidDynamics (p d c : Nat) (P : Nat → Nat → Prop) : Prop :=
  (∀ a, P 0 a → a=0 ∨ a=c) ∧
  (∀ s a, P (s+1) a →
    P s a ∨ a=0 ∨ a=c ∨
    ∃ ws : List Nat, ∃ q : Nat,
      ws.length=p ∧ q≤d ∧ a+ws.sum+q=c ∧ ∀ w ∈ ws, P s w)

-- Even and odd local times give the exact two-step form of the interval
-- envelopes.  Both statements are inductive simultaneously.
theorem envelopes {p d c : Nat} {P : Nat → Nat → Prop}
    (hp : 1≤p) (h : ValidDynamics p d c P) : ∀ i,
    (∀ a, P (2*i) a → Near c (B p d i) (B p d i) a) ∧
    (∀ a, P (2*i+1) a → Near c (B p d i) (B p d (i+1)) a) := by
  intro i
  induction i with
  | zero =>
    have h0 : ∀ a, P 0 a → Near c (B p d 0) (B p d 0) a := by
      intro a ha
      rcases h.1 a ha with rfl|rfl <;> simp [Near,B]
    refine ⟨h0,?_⟩
    intro a ha
    simp only [Nat.mul_zero,Nat.zero_add] at ha
    rcases h.2 0 a ha with hprev | hzero | hfull | ⟨ws,q,hl,hq,hpart,hws⟩
    · have hh := h0 a hprev
      simp only [Near,B] at hh ⊢
      omega
    · exact Or.inl (by omega)
    · exact Or.inr (by omega)
    · have hh := near_step hl hq hpart (fun w hw => h0 w (hws w hw))
      simpa only [B] using hh
  | succ i ih =>
    have hi := B_le_succ p d hp i
    have hi' := B_le_succ p d hp (i+1)
    have even : ∀ a, P (2*(i+1)) a → Near c (B p d (i+1)) (B p d (i+1)) a := by
      intro a ha
      have ht : 2*(i+1)=2*i+1+1 := by omega
      rw [ht] at ha
      rcases h.2 (2*i+1) a ha with hprev | hzero | hfull | ⟨ws,q,hl,hq,hpart,hws⟩
      · have hh := ih.2 a hprev
        unfold Near at hh ⊢
        omega
      · exact Or.inl (by omega)
      · exact Or.inr (by omega)
      · have hh := near_step hl hq hpart (fun w hw => ih.2 w (hws w hw))
        simpa only [B] using hh
    refine ⟨even,?_⟩
    intro a ha
    rcases h.2 (2*(i+1)) a ha with hprev | hzero | hfull | ⟨ws,q,hl,hq,hpart,hws⟩
    · have hh := even a hprev
      unfold Near at hh ⊢
      omega
    · exact Or.inl (by omega)
    · exact Or.inr (by omega)
    · have hh := near_step hl hq hpart (fun w hw => even w (hws w hw))
      simpa only [B] using hh

-- The reservoir atoms may already be missing at most d points at
-- local time zero.  This is the one-step-shifted occupancy envelope.
theorem envelopes_reservoir {p d c : Nat} {P : Nat → Nat → Prop}
    (hp : 1≤p) (h0 : ∀ a, P 0 a → Near c 0 d a)
    (hstep : ∀ s a, P (s+1) a →
      P s a ∨ a=0 ∨ a=c ∨ ∃ ws : List Nat, ∃ q : Nat,
      ws.length=p ∧ q≤d ∧ a+ws.sum+q=c ∧ ∀ w ∈ ws, P s w) : ∀ i,
    (∀ a, P (2*i) a → Near c (B p d i) (B p d (i+1)) a) ∧
    (∀ a, P (2*i+1) a → Near c (B p d (i+1)) (B p d (i+1)) a) := by
  have adv {s L H : Nat} (hLH : L≤H) (hHL : H≤p*L+d)
      (h : ∀ a, P s a → Near c L H a) :
      ∀ a, P (s+1) a → Near c H (p*L+d) a := by
    intro a ha
    rcases hstep s a ha with hprev | hzero | hfull | ⟨ws,q,hl,hq,hpart,hws⟩
    · have hh := h a hprev
      unfold Near at hh ⊢
      omega
    · exact Or.inl (by omega)
    · exact Or.inr (by omega)
    · exact near_step hl hq hpart (fun w hw => h w (hws w hw))
  intro i
  induction i with
  | zero =>
    have he : ∀ a, P (2*0) a → Near c (B p d 0) (B p d (0+1)) a := by
      simpa [B] using h0
    refine ⟨he,?_⟩
    have hh := adv (B_le_succ p d hp 0) (Nat.le_refl _) he
    simpa only [B] using hh
  | succ i ih =>
    have hmono := B_le_succ p d hp (i+1)
    have he' := adv (Nat.le_refl (B p d (i+1))) (by exact hmono) ih.2
    have he : ∀ a, P (2*(i+1)) a → Near c (B p d (i+1)) (B p d (i+1+1)) a := by
      intro a ha
      have ht : 2*(i+1)=2*i+1+1 := by omega
      rw [ht] at ha
      simpa only [B] using he' a ha
    refine ⟨he,?_⟩
    have hh := adv hmono (Nat.le_refl _) he
    simpa only [B] using hh

#print axioms envelopes_reservoir

theorem gap {c L H : Nat} (h : L+H+2≤c) : ¬Near c L H (L+1) := by
  unfold Near
  omega

-- Literal count bridge: an edge is a disjoint partition of the ground after
-- adjoining d slack points.  List permutations give exact count equations.
def occ {α : Type} (cell : α → Bool) (v : List α) : Nat := (v.filter cell).length

theorem occ_append {α : Type} (cell : α → Bool) (a b : List α) :
    occ cell (a++b)=occ cell a+occ cell b := by simp [occ,List.filter_append]

theorem occ_flatten {α : Type} (cell : α → Bool) (ws : List (List α)) :
    occ cell ws.flatten=(ws.map (occ cell)).sum := by
  induction ws with
  | nil => simp [occ]
  | cons w ws ih => simp [List.flatten_cons,occ_append,ih]

theorem literal_occ_step {α : Type} (cell : α → Bool) (ground target slack : List α)
    (ws : List (List α))
    (hpart : (target++ws.flatten++slack).Perm ground) (hd : slack.length=d)
    (hlen : ws.length=p) (hb : ∀ w ∈ ws, Near (occ cell ground) L H (occ cell w)) :
    Near (occ cell ground) H (p*L+d) (occ cell target) := by
  have heq := (hpart.filter cell).length_eq
  change occ cell (target++ws.flatten++slack)=occ cell ground at heq
  rw [occ_append,occ_append,occ_flatten] at heq
  have hs : occ cell slack≤d := by
    have hh := List.length_filter_le cell slack
    unfold occ
    omega
  apply near_step (ws:=ws.map (occ cell)) (q:=occ cell slack) (by simp [hlen]) hs heq
  intro a ha
  obtain ⟨w,hw,rfl⟩ := List.mem_map.mp ha
  exact hb w hw

-- One-round shadow argument after ignoring the last two manual sources.
-- If a missing target contains a point of the penultimate source, then it
-- cannot be newly forced using that source as a disjoint witness.  This
-- abstraction allows arbitrary vertex types and makes the last-source
-- exceptions explicit; the combinatorial degree lemma is analytic.
theorem last_two_obstruction {V U : Type} (base final : V → Prop)
    (contains : V → U → Prop) (Z C : V)
    (hfinal : ∀ T, final T)
    (hcover : ∀ T, final T → base T ∨ T=Z ∨ T=C ∨
      ∀ u, contains T u → ¬contains Z u)
    (hZ : ∃ u, contains Z u)
    (hdegree : ∀ u, ∃ X Y W : V, X≠Y ∧ X≠W ∧ Y≠W ∧
      ¬base X ∧ ¬base Y ∧ ¬base W ∧ contains X u ∧ contains Y u ∧ contains W u) : False := by
  obtain ⟨u,hu⟩ := hZ
  obtain ⟨X,Y,W,hxy,hxw,hyw,hx,hy,hw,hxu,hyu,hwu⟩ := hdegree u
  have only (T : V) (ht : ¬base T) (htu : contains T u) : T=Z ∨ T=C := by
    rcases hcover T (hfinal T) with hb | hz | hc | hd
    · exact False.elim (ht hb)
    · exact Or.inl hz
    · exact Or.inr hc
    · exact False.elim (hd u htu hu)
  rcases only X hx hxu with h1|h1 <;>
    rcases only Y hy hyu with h2|h2 <;>
    rcases only W hw hwu with h3|h3 <;> grind

-- The six-round protected-block arithmetic is a specialization p=2,
-- local time 3: low <= d, high deficiency <= 3d.
theorem six_round_protected {d c : Nat} {P : Nat → Nat → Prop}
    (h : ValidDynamics 2 d c P) (hc : 4*d+2≤c) : ¬P 3 (d+1) := by
  intro ha
  have hh := (envelopes (by decide : 1≤2) h 1).2 (d+1) ha
  simp only [Near,B] at hh
  omega

#print axioms envelopes
#print axioms literal_occ_step
#print axioms last_two_obstruction
#print axioms six_round_protected


-- A synchronous round adds at most one manual vertex and propagates only
-- from the previous burned family.  V represents actual vertices (sets),
-- and edge describes the literal disjoint witness partition.
def Step {V : Type} (edge : V → List V → Prop) (F : V → Prop)
    (source : Option V) (v : V) : Prop :=
  F v ∨ source=some v ∨ ∃ ws : List V, edge v ws ∧ ∀ w ∈ ws, F w

def Rounds {V : Type} (edge : V → List V → Prop) (F : V → Prop)
    (sources : Nat → Option V) : Nat → V → Prop
  | 0 => F
  | t+1 => Step edge (Rounds edge F sources t) (sources t)

-- Literal edge on an injective set representation by point lists.  The
-- ground is Nodup; hence the permutation represents pairwise disjoint
-- k-subsets plus exactly d slack points.  The vertex type V can, e.g., be
-- the k-subsets as Boolean membership predicates restricted to the ground.
def LiteralEdge {V α : Type} (pts : V → List α) (ground : List α)
    (p d : Nat) (v : V) (ws : List V) : Prop :=
  ws.length=p ∧ ∃ slack : List α, slack.length=d ∧
    (pts v ++ (ws.map pts).flatten ++ slack).Perm ground

theorem literal_disjoint {V α : Type} {pts : V → List α} {ground : List α}
    {p d : Nat} {v w : V} {ws : List V}
    (hn : ground.Nodup) (he : LiteralEdge pts ground p d v ws)
    (hw : w∈ws) : ∀ u, u∈pts v → ¬u∈pts w := by
  obtain ⟨_,slack,_,hp⟩ := he
  have hnd := hp.nodup_iff.mpr hn
  have hv := (List.nodup_append.mp (List.nodup_append.mp hnd).1).2.2
  intro u hu huw
  have hmem : u∈(ws.map pts).flatten :=
    List.mem_flatten.mpr ⟨pts w,List.mem_map.mpr ⟨w,hw,rfl⟩,huw⟩
  exact hv u hu u hmem rfl

-- All profiles are occupancy counts of literal vertices burned by the
-- given time.  The hypotheses on sources mean the cell is a source atom.
theorem literal_dynamics {V α : Type} (pts : V → List α) (ground : List α)
    (cell : α → Bool) (p d : Nat) (F : V → Prop) (sources : Nat → Option V)
    (hF : ∀ v, F v → occ cell (pts v)=0 ∨ occ cell (pts v)=occ cell ground)
    (hS : ∀ t v, sources t=some v → occ cell (pts v)=0 ∨ occ cell (pts v)=occ cell ground) :
    ValidDynamics p d (occ cell ground)
      (fun t a => ∃ v, Rounds (LiteralEdge pts ground p d) F sources t v ∧ occ cell (pts v)=a) := by
  refine ⟨?_,?_⟩
  · intro a ha
    obtain ⟨v,hv,rfl⟩ := ha
    exact hF v hv
  · intro t a ha
    obtain ⟨v,hv,rfl⟩ := ha
    change Step (LiteralEdge pts ground p d) (Rounds (LiteralEdge pts ground p d) F sources t) (sources t) v at hv
    rcases hv with hprev | hmanual | ⟨ws,hedge,hws⟩
    · exact Or.inl ⟨v,hprev,rfl⟩
    · rcases hS t v hmanual with hz|hf
      · exact Or.inr (Or.inl hz)
      · exact Or.inr (Or.inr (Or.inl hf))
    · obtain ⟨hlen,slack,hd,hpart⟩ := hedge
      let counts := (ws.map pts).map (occ cell)
      have heq := (hpart.filter cell).length_eq
      change occ cell (pts v ++ (ws.map pts).flatten ++ slack)=occ cell ground at heq
      rw [occ_append,occ_append,occ_flatten] at heq
      refine Or.inr (Or.inr (Or.inr ⟨counts,occ cell slack,?_,?_,heq,?_⟩))
      · simp [counts,hlen]
      · have hh := List.length_filter_le cell slack
        unfold occ; omega
      · intro w hw
        obtain ⟨l,hl,rfl⟩ := List.mem_map.mp hw
        obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hl
        exact ⟨u,hws u hu,rfl⟩

-- Exact shadow lemma for the last two rounds, independent of how the
-- earlier burned family was produced.  The last-round propagation can
-- differ from the source-omitted base only by a witness Z.
theorem shadow {V : Type} (edge : V → List V → Prop) (disjoint : V → V → Prop)
    (F : V → Prop) (Z C T : V)
    (hdis : ∀ v ws w, edge v ws → w∈ws → disjoint v w)
    (h : Step edge (Step edge F (some Z)) (some C) T) :
    Step edge (Step edge F none) none T ∨ T=Z ∨ T=C ∨ disjoint T Z := by
  classical
  have inner (v : V) (hv : Step edge F (some Z) v) : Step edge F none v ∨ v=Z := by
    rcases hv with hf | hm | hp
    · exact Or.inl (Or.inl hf)
    · exact Or.inr (Option.some.inj hm).symm
    · exact Or.inl (Or.inr (Or.inr hp))
  rcases h with hp | hm | ⟨ws,he,hws⟩
  · rcases inner T hp with hb|hz
    · exact Or.inl (Or.inl hb)
    · exact Or.inr (Or.inl hz)
  · exact Or.inr (Or.inr (Or.inl (Option.some.inj hm).symm))
  · by_cases hall : ∀ w∈ws, Step edge F none w
    · exact Or.inl (Or.inr (Or.inr ⟨ws,he,hall⟩))
    · have hex : ∃ w, w∈ws ∧ ¬Step edge F none w := by
        apply Classical.byContradiction
        intro hn
        apply hall
        intro w hw
        apply Classical.byContradiction
        intro hb
        exact hn ⟨w,hw,hb⟩
      obtain ⟨w,hw,hbad⟩ := hex
      rcases inner w (hws w hw) with hb|hz
      · exact False.elim (hbad hb)
      · exact Or.inr (Or.inr (Or.inr (hz ▸ hdis T ws w he hw)))

-- For the literal set representation the shadow disjointness conclusion
-- is exactly the impossibility of sharing any ground point with Z.
theorem literal_shadow {V α : Type} (pts : V → List α) (ground : List α)
    (p d : Nat) (F : V → Prop) (Z C T : V) (hn : ground.Nodup)
    (h : Step (LiteralEdge pts ground p d) (Step (LiteralEdge pts ground p d) F (some Z)) (some C) T) :
    Step (LiteralEdge pts ground p d) (Step (LiteralEdge pts ground p d) F none) none T ∨
    T=Z ∨ T=C ∨ ∀ u, u∈pts T → ¬u∈pts Z := by
  exact shadow (LiteralEdge pts ground p d) (fun v w => ∀ u, u∈pts v → ¬u∈pts w)
    F Z C T (fun _ _ _ he hw => literal_disjoint hn he hw) h

#print axioms literal_dynamics
#print axioms literal_shadow
end KneserAtom67
