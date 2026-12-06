import Std

namespace CommensurateDP11

structure Packet where
  mass : Nat
  goal : Nat
  fires : Nat
  input : Nat
  deriving DecidableEq, Repr

def Balanced (K : Nat) (p : Packet) : Prop :=
  p.mass + p.input = K * p.fires + p.goal ∧ p.goal < K

def Ready (K : Nat) (p : Packet) : Prop :=
  0 < p.fires ∧ K ≤ p.mass

def fires : List Packet → Nat
  | [] => 0
  | p :: ps => p.fires + fires ps

def inputs : List Packet → Nat
  | [] => 0
  | p :: ps => p.input + inputs ps

theorem packet_stall (K : Nat) (hK : 2 ≤ K) (p : Packet)
    (hb : Balanced K p) (hr : ¬ Ready K p) :
    p.fires ≤ p.input ∧ (0 < p.fires → p.fires + p.goal ≤ p.input) := by
  by_cases hf : 0 < p.fires
  · have hm : p.mass < K := by
      apply Classical.byContradiction
      intro hn
      exact hr ⟨hf, Nat.le_of_not_gt hn⟩
    have he : p.fires = (p.fires-1)+1 := by omega
    have hl := Nat.mul_le_mul_right (p.fires-1) (show 1 ≤ K by omega)
    rw [Nat.one_mul] at hl
    have eq := hb.1
    conv at eq => rhs; rw [he, Nat.mul_add, Nat.mul_one]
    omega
  · omega

theorem lane_stall (K : Nat) (hK : 2 ≤ K) (ps : List Packet)
    (hb : ∀ p ∈ ps, Balanced K p) (hr : ∀ p ∈ ps, ¬ Ready K p) :
    fires ps ≤ inputs ps := by
  induction ps with
  | nil => simp [fires, inputs]
  | cons p ps ih =>
    have h := packet_stall K hK p (hb p (by simp)) (hr p (by simp))
    have ht := ih (fun q hq => hb q (by simp [hq])) (fun q hq => hr q (by simp [hq]))
    simp [fires, inputs]
    omega

theorem lane_stall_strict (K : Nat) (hK : 2 ≤ K) (ps : List Packet)
    (hb : ∀ p ∈ ps, Balanced K p) (hr : ∀ p ∈ ps, ¬ Ready K p)
    (hg : ∀ p ∈ ps, 0 < p.goal) (hf : 0 < fires ps) :
    fires ps < inputs ps := by
  induction ps with
  | nil => simp [fires] at hf
  | cons p ps ih =>
    have h := packet_stall K hK p (hb p (by simp)) (hr p (by simp))
    have hbt : ∀ q ∈ ps, Balanced K q := fun q hq => hb q (by simp [hq])
    have hrt : ∀ q ∈ ps, ¬ Ready K q := fun q hq => hr q (by simp [hq])
    have hgt : ∀ q ∈ ps, 0 < q.goal := fun q hq => hg q (by simp [hq])
    simp only [fires, inputs] at hf ⊢
    by_cases hpf : 0 < p.fires
    · have hp := h.2 hpf
      have ht := lane_stall K hK ps hbt hrt
      have hgoal := hg p (by simp)
      omega
    · have hft : 0 < fires ps := by omega
      have ht := ih hbt hrt hgt hft
      omega

def prev (s i : Nat) : Nat := if i = 0 then s-1 else i-1

theorem backward_chain {s : Nat} (g : Nat → Nat)
    (hs : ∀ i, i < s → g i ≤ g (prev s i)) :
    ∀ j i, j < s → i ≤ j → g j ≤ g i := by
  intro j
  induction j with
  | zero =>
    intro i _ hi
    have h : i = 0 := by omega
    subst i
    exact Nat.le_refl _
  | succ j ih =>
    intro i hj hi
    by_cases he : i = j+1
    · subst i; exact Nat.le_refl _
    · have hi' : i ≤ j := by omega
      have h := hs (j+1) hj
      simp [prev] at h
      exact Nat.le_trans h (ih i (by omega) hi')

theorem cyclic_flat {s : Nat} (hs : 0 < s) (g : Nat → Nat)
    (h : ∀ i, i < s → g i ≤ g (prev s i)) :
    ∀ i, i < s → g i = g 0 := by
  intro i hi
  have h1 := backward_chain g h i 0 hi (Nat.zero_le _)
  have h2 := h 0 hs
  simp [prev] at h2
  have h3 := backward_chain g h (s-1) i (by omega) (by omega)
  omega

/-- The non-stalling step: the cyclic balance of outstanding incoming and outgoing
    carries, and one nonempty positive target lane, force a ready packet whenever
    some carry remains. This is the scheduling obstruction for s>1. -/
theorem no_stall {K s : Nat} (hK : 2 ≤ K) (hs : 0 < s)
    (P : Nat → List Packet)
    (hb : ∀ r, r < s → ∀ p ∈ P r, Balanced K p)
    (hcycle : ∀ r, r < s → inputs (P r) = fires (P (prev s r)))
    (hpos : ∃ r, r < s ∧ ∀ p ∈ P r, 0 < p.goal)
    (hrem : ∃ r, r < s ∧ 0 < fires (P r)) :
    ∃ r, r < s ∧ ∃ p ∈ P r, Ready K p := by
  apply Classical.byContradiction
  intro hn
  have hr : ∀ r, r < s → ∀ p ∈ P r, ¬ Ready K p := by
    intro r h r' hm hready
    exact hn ⟨r,h,r',hm,hready⟩
  have hmono : ∀ r, r < s → fires (P r) ≤ fires (P (prev s r)) := by
    intro r h
    rw [← hcycle r h]
    exact lane_stall K hK (P r) (hb r h) (hr r h)
  have flat := cyclic_flat hs (fun i => fires (P i)) hmono
  obtain ⟨u,hu,hfu⟩ := hrem
  have h0 : 0 < fires (P 0) := by simpa [flat u hu] using hfu
  obtain ⟨v,hv,hgv⟩ := hpos
  have hpv : 0 < fires (P v) := by rw [flat v hv]; exact h0
  have ht := lane_stall_strict K hK (P v) (hb v hv) (hr v hv) hgv hpv
  have hprev : prev s v < s := by unfold prev; split <;> omega
  rw [hcycle v hv, flat v hv, flat (prev s v) hprev] at ht
  omega

#print axioms no_stall

/-- Local arithmetic: a fire consumes K units of mass and one remaining output,
    and receiving a carry consumes one outstanding input while adding one mass. -/
def fire (K : Nat) (p : Packet) : Packet :=
  { p with mass := p.mass-K, fires := p.fires-1 }

def receive (p : Packet) : Packet :=
  { p with mass := p.mass+1, input := p.input-1 }

theorem fire_balanced {K : Nat} {p : Packet} (hb : Balanced K p) (hr : Ready K p) :
    Balanced K (fire K p) := by
  obtain ⟨he,hg⟩ := hb
  obtain ⟨hf,hm⟩ := hr
  constructor
  · simp [fire]
    have h : p.fires = (p.fires-1)+1 := by omega
    conv at he => rhs; rw [h, Nat.mul_add, Nat.mul_one]
    omega
  · exact hg

theorem receive_balanced {K : Nat} {p : Packet} (hb : Balanced K p) (hi : 0 < p.input) :
    Balanced K (receive p) := by
  obtain ⟨he,hg⟩ := hb
  constructor
  · simp [receive]
    omega
  · exact hg

theorem positive_input_packet (ps : List Packet) (h : 0 < inputs ps) :
    ∃ p ∈ ps, 0 < p.input := by
  induction ps with
  | nil => simp [inputs] at h
  | cons p ps ih =>
    by_cases hp : 0 < p.input
    · exact ⟨p, by simp, hp⟩
    · have ht : 0 < inputs ps := by simp [inputs] at h; omega
      obtain ⟨q,hq,hq'⟩ := ih ht
      exact ⟨q, by simp [hq], hq'⟩

#print axioms fire_balanced
#print axioms receive_balanced

/- Word-level refinement of the abstract scheduler. -/

def digit (d : Nat) : List Nat := if d=0 then [] else [d]

def Good (K : Nat) (w : List Nat) : Prop := ∀ d ∈ w, 0 < d ∧ d < K

theorem digit_sum (d : Nat) : (digit d).sum = d := by
  unfold digit; split <;> simp_all

theorem digit_good {K d : Nat} (hd : d < K) : Good K (digit d) := by
  intro a ha
  unfold digit at ha
  split at ha
  · simp at ha
  · simp at ha
    subst a
    exact ⟨by omega, hd⟩

inductive HeadMerge (K : Nat) : List Nat → List Nat → Prop where
  | merge (a b : Nat) (rest : List Nat) (ha : 0 < a) (hb : 0 < b) (h : a+b < K) :
      HeadMerge K (a::b::rest) ((a+b)::rest)

inductive HeadReach (K : Nat) : List Nat → List Nat → Prop where
  | refl (w : List Nat) : HeadReach K w w
  | step {u v w : List Nat} : HeadMerge K u v → HeadReach K v w → HeadReach K u w

theorem head_merge_sum {K : Nat} {u v : List Nat} (h : HeadMerge K u v) : u.sum = v.sum := by
  cases h; simp [List.sum_cons, Nat.add_assoc]

theorem head_reach_sum {K : Nat} {u v : List Nat} (h : HeadReach K u v) : u.sum = v.sum := by
  induction h with
  | refl => rfl
  | step h _ ih => exact (head_merge_sum h).trans ih

theorem head_merge_good {K : Nat} {u v : List Nat} (h : HeadMerge K u v) (hg : Good K u) : Good K v := by
  cases h with
  | merge a b rest ha hb hab =>
    intro d hd
    simp only [List.mem_cons] at hd
    rcases hd with hd | hd
    · subst d; exact ⟨by omega, hab⟩
    · exact hg d (by simp [hd])

theorem head_reach_good {K : Nat} {u v : List Nat} (h : HeadReach K u v) (hg : Good K u) : Good K v := by
  induction h with
  | refl => exact hg
  | step h _ ih => exact ih (head_merge_good h hg)

/-- A packet with at least K total mass can make exactly one carry by
    non-carry head merges followed by a ready adjacent pair. -/
theorem ready_pair {K : Nat} (hK : 2 ≤ K) (w : List Nat) (hg : Good K w) (hm : K ≤ w.sum) :
    ∃ a b rest, HeadReach K w (a::b::rest) ∧ K ≤ a+b ∧
      Good K (a::b::rest) := by
  cases w with
  | nil => simp at hm; omega
  | cons a t =>
    cases t with
    | nil =>
      have ha := hg a (by simp)
      simp at hm; omega
    | cons b rest =>
      by_cases h : a+b < K
      · have ha := hg a (by simp)
        have hb := hg b (by simp)
        let step := HeadMerge.merge (K:=K) a b rest ha.1 hb.1 h
        have hs := head_merge_sum step
        have hgood := head_merge_good step hg
        have hmass : K ≤ ((a+b)::rest).sum := by omega
        obtain ⟨c,d,t,hr,hd,hg'⟩ := ready_pair hK ((a+b)::rest) hgood hmass
        exact ⟨c,d,t,HeadReach.step step hr,hd,hg'⟩
      · exact ⟨a,b,rest,HeadReach.refl _,by omega,hg⟩
termination_by w.length

theorem normalize_small {K : Nat} (hK : 2 ≤ K) (w : List Nat) (hg : Good K w) (hm : w.sum < K) :
    HeadReach K w (digit w.sum) := by
  cases w with
  | nil => simp [digit]; exact HeadReach.refl _
  | cons a t =>
    cases t with
    | nil =>
      have ha := hg a (by simp)
      simp [digit, show a ≠ 0 by omega]
      exact HeadReach.refl _
    | cons b rest =>
      have ha := hg a (by simp)
      have hb := hg b (by simp)
      have hab : a+b < K := by simp [List.sum_cons] at hm; omega
      let step := HeadMerge.merge (K:=K) a b rest ha.1 hb.1 hab
      have he := head_merge_sum step
      have hm' : ((a+b)::rest).sum < K := by omega
      have hn := normalize_small hK ((a+b)::rest) (head_merge_good step hg) hm'
      rw [he]
      exact HeadReach.step step hn
termination_by w.length

abbrev Words := Nat → List Nat

def upd {α : Type} (f : Nat → α) (r : Nat) (x : α) : Nat → α := fun j => if j=r then x else f j

def nxt (s r : Nat) : Nat := if r+1=s then 0 else r+1

theorem nxt_lt {s r : Nat} (hr : r < s) : nxt s r < s := by unfold nxt; split <;> omega

theorem nxt_ne {s r : Nat} (hs : 1 < s) (hr : r < s) : nxt s r ≠ r := by unfold nxt; split <;> omega

theorem prev_nxt {s r : Nat} (hr : r < s) : prev s (nxt s r) = r := by
  unfold nxt prev
  split <;> split <;> omega

theorem nxt_prev {s r : Nat} (hr : r < s) : nxt s (prev s r) = r := by
  unfold nxt prev
  split <;> split <;> omega

theorem prev_lt {s r : Nat} (hr : r < s) : prev s r < s := by unfold prev; split <;> omega

/-- Exact Director word rules in the distinct-next-lane (s>1) case. -/
inductive WMove (K s : Nat) : Words → Words → Prop where
  | small (W : Words) (r : Nat) (hr : r < s) (left right : List Nat) (a b : Nat)
      (ha : 0 < a) (hb : 0 < b) (hab : a+b < K)
      (he : W r=left++a::b::right) :
      WMove K s W (upd W r (left++(a+b)::right))
  | carry (W : Words) (r : Nat) (hr : r < s) (hne : nxt s r ≠ r)
      (left right insLeft insRight : List Nat) (a b : Nat)
      (ha : 0 < a) (hb : 0 < b) (haK : a < K) (hbK : b < K) (hab : K ≤ a+b)
      (he : W r=left++a::b::right) (hi : W (nxt s r)=insLeft++insRight) :
      WMove K s W (upd (upd W r (left++digit (a+b-K)++right)) (nxt s r) (insLeft++1::insRight))

inductive WReach (K s : Nat) : Words → Words → Prop where
  | refl (w : Words) : WReach K s w w
  | step {u v w : Words} : WMove K s u v → WReach K s v w → WReach K s u w

theorem WReach.trans {K s : Nat} {u v w : Words} (a : WReach K s u v) (b : WReach K s v w) : WReach K s u w := by
  induction a with
  | refl => exact b
  | step hm _ ih => exact WReach.step hm (ih b)

theorem upd_self {α : Type} (f : Nat → α) (r : Nat) (x : α) : upd f r x r=x := by simp [upd]

theorem upd_ne {α : Type} (f : Nat → α) (r j : Nat) (x : α) (h : j ≠ r) : upd f r x j=f j := by simp [upd,h]

theorem upd_upd {α : Type} (f : Nat → α) (r : Nat) (x y : α) : upd (upd f r x) r y = upd f r y := by
  funext j; by_cases h : j=r <;> simp [upd,h]

theorem upd_same {α : Type} (f : Nat → α) (r : Nat) : upd f r (f r)=f := by
  funext j; by_cases h : j=r
  · subst j; simp [upd]
  · simp [upd,h]

theorem head_lift {K s r : Nat} (hr : r < s) (W : Words) (left right : List Nat)
    {u v : List Nat} (he : W r=left++u++right) (hp : HeadReach K u v) :
    WReach K s W (upd W r (left++v++right)) := by
  induction hp generalizing W with
  | refl => rw [← he, upd_same]; exact WReach.refl _
  | step h _ ih =>
    cases h with
    | merge a b rest ha hb hab =>
      let W' := upd W r (left++(a+b)::(rest++right))
      have hmove : WMove K s W W' := by
        apply WMove.small W r hr left (rest++right) a b ha hb hab
        simpa [List.append_assoc] using he
      have hsplit : W' r=left++((a+b)::rest)++right := by simp [W',upd,List.append_assoc]
      have hh := ih W' hsplit
      unfold W' at hh
      rw [upd_upd] at hh
      exact WReach.step hmove hh

#print axioms ready_pair
#print axioms normalize_small
#print axioms head_lift


structure Group where
  word : List Nat
  goal : Nat
  fires : Nat
  input : Nat
  deriving DecidableEq, Repr

def Group.packet (g : Group) : Packet := ⟨g.word.sum,g.goal,g.fires,g.input⟩
def Group.valid (K : Nat) (g : Group) : Prop := Good K g.word ∧ Balanced K g.packet

def laneFire (L : List Group) : Nat := fires (L.map Group.packet)
def laneInput (L : List Group) : Nat := inputs (L.map Group.packet)
def flat (L : List Group) : List Nat := (L.map Group.word).flatten
def goals (L : List Group) : List Nat := (L.map (fun g => digit g.goal)).flatten

theorem fires_append (L R : List Packet) : fires (L++R)=fires L+fires R := by
  induction L with
  | nil => simp [fires]
  | cons p L ih => simp [fires,ih,Nat.add_assoc]

theorem inputs_append (L R : List Packet) : inputs (L++R)=inputs L+inputs R := by
  induction L with
  | nil => simp [inputs]
  | cons p L ih => simp [inputs,ih,Nat.add_assoc]

theorem laneFire_split (L R : List Group) (g : Group) :
    laneFire (L++g::R)=laneFire L+g.fires+laneFire R := by
  simp [laneFire, List.map_append,fires_append,fires,Group.packet,Nat.add_assoc]

theorem laneInput_split (L R : List Group) (g : Group) :
    laneInput (L++g::R)=laneInput L+g.input+laneInput R := by
  simp [laneInput, List.map_append,inputs_append,inputs,Group.packet,Nat.add_assoc]

theorem flat_split (L R : List Group) (g : Group) :
    flat (L++g::R)=flat L++g.word++flat R := by
  simp [flat,List.map_append,List.flatten_append,List.append_assoc]

theorem goals_split (L R : List Group) (g : Group) :
    goals (L++g::R)=goals L++digit g.goal++goals R := by
  simp [goals,List.map_append,List.flatten_append,List.append_assoc]

theorem good_append {K : Nat} {u v : List Nat} (hu : Good K u) (hv : Good K v) : Good K (u++v) := by
  intro a ha
  rcases List.mem_append.mp ha with h | h
  · exact hu a h
  · exact hv a h

theorem replace_valid {K : Nat} {L R : List Group} {g g' : Group}
    (h : ∀ x ∈ L++g::R, x.valid K) (h' : g'.valid K) : ∀ x ∈ L++g'::R, x.valid K := by
  intro x hx
  rcases List.mem_append.mp hx with hx | hx
  · exact h x (List.mem_append.mpr (Or.inl hx))
  · rcases List.mem_cons.mp hx with hx | hx
    · subst x; exact h'
    · exact h x (List.mem_append.mpr (Or.inr (List.mem_cons_of_mem _ hx)))

theorem replace_goal {L R : List Group} {g g' : Group} (he : g'.goal=g.goal)
    (h : ∀ x ∈ L++g::R, 0 < x.goal) : ∀ x ∈ L++g'::R, 0 < x.goal := by
  intro x hx
  rcases List.mem_append.mp hx with hx | hx
  · exact h x (List.mem_append.mpr (Or.inl hx))
  · rcases List.mem_cons.mp hx with hx | hx
    · subst x; rw [he]; exact h g (by simp)
    · exact h x (List.mem_append.mpr (Or.inr (List.mem_cons_of_mem _ hx)))

abbrev Groups := Nat → List Group

def wordState (P : Groups) : Words := fun r => flat (P r)
def goalState (P : Groups) : Words := fun r => goals (P r)

structure ValidState (K s : Nat) (P : Groups) : Prop where
  valid : ∀ r, r<s → ∀ g ∈ P r, g.valid K
  cycle : ∀ r, r<s → laneInput (P r)=laneFire (P (prev s r))
  positive : ∃ r, r<s ∧ ∀ g ∈ P r, 0 < g.goal

def sumTo (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sumTo f n+f n

theorem sumTo_positive (f : Nat → Nat) (s : Nat) (h : 0 < sumTo f s) : ∃ r, r<s ∧ 0 < f r := by
  induction s with
  | zero => simp [sumTo] at h
  | succ s ih =>
    by_cases h' : 0 < f s
    · exact ⟨s,by omega,h'⟩
    · have h'' : 0 < sumTo f s := by simp [sumTo] at h; omega
      obtain ⟨r,hr,hf⟩ := ih h''
      exact ⟨r,by omega,hf⟩

theorem sumTo_zero (f : Nat → Nat) (s : Nat) (h : sumTo f s=0) : ∀ r, r<s → f r=0 := by
  induction s with
  | zero => intro r hr; omega
  | succ s ih =>
    intro r hr
    simp [sumTo] at h
    by_cases he : r=s
    · subst r; omega
    · exact ih (by omega) r (by omega)

theorem sumTo_congr {f g : Nat → Nat} {s : Nat} (h : ∀ r, r<s → f r=g r) : sumTo f s=sumTo g s := by
  induction s with
  | zero => rfl
  | succ s ih =>
    have he := ih (fun r hr => h r (by omega))
    simp [sumTo,he,h s (by omega)]

theorem sumTo_drop_one {f g : Nat → Nat} {s r : Nat} (hr : r<s)
    (he : g r+1=f r) (ho : ∀ i, i<s → i≠r → g i=f i) :
    sumTo g s+1=sumTo f s := by
  induction s with
  | zero => omega
  | succ s ih =>
    by_cases h : r=s
    · subst r
      have ee : sumTo g s=sumTo f s := sumTo_congr (fun i hi => ho i (by omega) (by omega))
      simp [sumTo,ee]; omega
    · have ee := ih (by omega) (fun i hi hn => ho i (by omega) hn)
      have es := ho s (by omega) (by omega)
      simp [sumTo,es]; omega

def remaining (P : Groups) (s : Nat) : Nat := sumTo (fun r => laneFire (P r)) s

theorem ready_group {K s : Nat} (hK : 2 ≤ K) (hs : 0 < s) {P : Groups}
    (h : ValidState K s P) (hrem : 0 < remaining P s) :
    ∃ r, r<s ∧ ∃ g ∈ P r, Ready K g.packet := by
  let Q : Nat → List Packet := fun r => (P r).map Group.packet
  have hb : ∀ r, r<s → ∀ p ∈ Q r, Balanced K p := by
    intro r hr p hp
    obtain ⟨g,hg,rfl⟩ := List.mem_map.mp hp
    exact (h.valid r hr g hg).2
  have hc : ∀ r, r<s → inputs (Q r)=fires (Q (prev s r)) := h.cycle
  obtain ⟨r,hr,hpos⟩ := h.positive
  have hpos' : ∃ r, r<s ∧ ∀ p ∈ Q r, 0 < p.goal := by
    refine ⟨r,hr,?_⟩
    intro p hp
    obtain ⟨g,hg,rfl⟩ := List.mem_map.mp hp
    exact hpos g hg
  obtain ⟨u,hu,hfu⟩ := sumTo_positive (fun r => laneFire (P r)) s hrem
  obtain ⟨v,hv,p,hp,hready⟩ := no_stall hK hs Q hb hc hpos' ⟨u,hu,hfu⟩
  obtain ⟨g,hg,rfl⟩ := List.mem_map.mp hp
  exact ⟨v,hv,g,hg,hready⟩

theorem recipient_group {s : Nat} {P : Groups} (h : ValidState K s P) {r : Nat}
    (hr : r<s) (hf : 0 < laneFire (P r)) :
    ∃ g ∈ P (nxt s r), 0 < g.input := by
  have hh := h.cycle (nxt s r) (nxt_lt hr)
  rw [prev_nxt hr] at hh
  have hi : 0 < laneInput (P (nxt s r)) := by omega
  obtain ⟨p,hp,hpi⟩ := positive_input_packet ((P (nxt s r)).map Group.packet) hi
  obtain ⟨g,hg,rfl⟩ := List.mem_map.mp hp
  exact ⟨g,hg,hpi⟩

theorem ready_lane_positive {K : Nat} {L : List Group} {g : Group}
    (hg : g ∈ L) (hr : Ready K g.packet) : 0 < laneFire L := by
  obtain ⟨l,r,he⟩ := List.append_of_mem hg
  rw [he,laneFire_split]
  have hf : 0 < g.fires := hr.1
  omega

/-- One complete scheduled carry: preliminary head merges are lifted inside
    the source group, then one literal word carry goes to the chosen recipient
    group. The resulting group state remains valid and has one fewer fire. -/
theorem scheduled_step {K s : Nat} (hK : 2 ≤ K) (hs : 1 < s) (P : Groups)
    (h : ValidState K s P) (hrem : 0 < remaining P s) :
    ∃ P', ValidState K s P' ∧ remaining P' s+1=remaining P s ∧
      goalState P'=goalState P ∧ (∀ r, s≤r → wordState P' r=wordState P r) ∧
      WReach K s (wordState P) (wordState P') := by
  obtain ⟨r,hr,g,hg,hready⟩ := ready_group hK (by omega) h hrem
  let t := nxt s r
  have ht : t<s := nxt_lt hr
  have hne : t≠r := nxt_ne hs hr
  have hne' : r≠t := Ne.symm hne
  have hpr : prev s t=r := prev_nxt hr
  obtain ⟨z,hz,hzi⟩ := recipient_group h hr (ready_lane_positive hg hready)
  obtain ⟨L,R,hLR⟩ := List.append_of_mem hg
  obtain ⟨I,J,hIJ⟩ := List.append_of_mem hz
  change P t=I++z::J at hIJ
  have gv := h.valid r hr g hg
  have zv := h.valid t ht z hz
  have hm : K ≤ g.word.sum := hready.2
  obtain ⟨a,b,rest,hpath,hcarry,hgood⟩ := ready_pair hK g.word gv.1 hm
  have ha := hgood a (by simp)
  have hb := hgood b (by simp)
  have hrest : Good K rest := fun d hd => hgood d (by simp [hd])
  let g' : Group := { g with word := digit (a+b-K)++rest, fires := g.fires-1 }
  let z' : Group := { z with word := 1::z.word, input := z.input-1 }
  have hmass : g'.word.sum=g.word.sum-K := by
    have he := head_reach_sum hpath
    simp [g',List.sum_append,digit_sum,List.sum_cons] at he ⊢
    omega
  have hgp : g'.packet=fire K g.packet := by
    simp [Group.packet,fire,g',hmass]
  have hzp : z'.packet=receive z.packet := by simp [Group.packet,receive,z',Nat.add_comm]
  have hgv : g'.valid K := by
    constructor
    · exact good_append (digit_good (by omega)) hrest
    · rw [hgp]; exact fire_balanced gv.2 hready
  have hzv : z'.valid K := by
    constructor
    · intro d hd
      simp only [z',List.mem_cons] at hd
      rcases hd with hd | hd
      · subst d; omega
      · exact zv.1 d hd
    · rw [hzp]; exact receive_balanced zv.2 hzi
  let P' : Groups := upd (upd P r (L++g'::R)) t (I++z'::J)
  have hP'r : P' r=L++g'::R := by simp [P',upd,hne']
  have hP't : P' t=I++z'::J := by simp [P',upd]
  have hP'o : ∀ i, i≠r → i≠t → P' i=P i := by intro i hir hit; simp [P',upd,hir,hit]
  have hf : 0 < g.fires := hready.1
  have hF : laneFire (P' r)+1=laneFire (P r) := by
    rw [hP'r,hLR,laneFire_split,laneFire_split]; simp [g']; omega
  have hFt : laneFire (P' t)=laneFire (P t) := by rw [hP't,hIJ,laneFire_split,laneFire_split]
  have hIr : laneInput (P' r)=laneInput (P r) := by rw [hP'r,hLR,laneInput_split,laneInput_split]
  have hIt : laneInput (P' t)+1=laneInput (P t) := by
    rw [hP't,hIJ,laneInput_split,laneInput_split]; simp [z']; omega
  have hFother : ∀ i, i<s → i≠r → laneFire (P' i)=laneFire (P i) := by
    intro i hi hir
    by_cases he : i=t
    · subst i; exact hFt
    · rw [hP'o i hir he]
  have hIother : ∀ i, i<s → i≠t → laneInput (P' i)=laneInput (P i) := by
    intro i hi hit
    by_cases he : i=r
    · subst i; exact hIr
    · rw [hP'o i he hit]
  have hV : ValidState K s P' := by
    constructor
    · intro i hi
      by_cases her : i=r
      · subst i; rw [hP'r]; exact replace_valid (by rw [← hLR]; exact h.valid r hr) hgv
      · by_cases het : i=t
        · subst i; rw [hP't]; exact replace_valid (by rw [← hIJ]; exact h.valid t ht) hzv
        · rw [hP'o i her het]; exact h.valid i hi
    · intro i hi
      by_cases he : i=t
      · subst i
        rw [hpr]
        have old := h.cycle t ht
        rw [hpr] at old
        omega
      · have hprev : prev s i≠r := by
          intro hh
          have eq := nxt_prev hi
          rw [hh] at eq
          exact he eq.symm
        rw [hIother i hi he, hFother (prev s i) (prev_lt hi) hprev]
        exact h.cycle i hi
    · obtain ⟨i,hi,hpos⟩ := h.positive
      refine ⟨i,hi,?_⟩
      by_cases her : i=r
      · subst i; rw [hP'r]; exact replace_goal (g:=g) (g':=g') rfl (by rw [← hLR]; exact hpos)
      · by_cases het : i=t
        · subst i; rw [hP't]; exact replace_goal (g:=z) (g':=z') rfl (by rw [← hIJ]; exact hpos)
        · rw [hP'o i her het]; exact hpos
  have hG : goalState P'=goalState P := by
    funext i; unfold goalState
    by_cases her : i=r
    · subst i; rw [hP'r,hLR,goals_split,goals_split]
    · by_cases het : i=t
      · subst i; rw [hP't,hIJ,goals_split,goals_split]
      · rw [hP'o i her het]
  have hOutside : ∀ i, s≤i → wordState P' i=wordState P i := by
    intro i hi; unfold wordState; rw [hP'o i (by omega) (by omega)]
  have hDecrease : remaining P' s+1=remaining P s := sumTo_drop_one hr hF hFother
  -- First lift all non-carry head merges inside the source group.
  let W := wordState P
  let W₁ := upd W r (flat L++(a::b::rest)++flat R)
  have hW : W r=flat L++g.word++flat R := by unfold W wordState; rw [hLR,flat_split]
  have hp : WReach K s W W₁ := head_lift hr W (flat L) (flat R) hW hpath
  have hW₁r : W₁ r=flat L++a::b::(rest++flat R) := by simp [W₁,upd,List.append_assoc]
  have hW₁t : W₁ t=flat I++(z.word++flat J) := by
    simp [W₁,upd,hne,W,wordState,hIJ,flat_split,List.append_assoc]
  have hc := WMove.carry W₁ r hr hne (flat L) (rest++flat R) (flat I) (z.word++flat J)
    a b ha.1 hb.1 ha.2 hb.2 hcarry hW₁r hW₁t
  have hfinal : upd (upd W₁ r (flat L++digit (a+b-K)++(rest++flat R))) t
      (flat I++1::(z.word++flat J)) = wordState P' := by
    funext i
    by_cases her : i=r
    · subst i
      simp [upd,hne',wordState,hP'r,flat_split,g',List.append_assoc]
    · by_cases het : i=t
      · subst i
        simp [upd,wordState,hP't,flat_split,z',List.append_assoc]
      · simp [upd,her,het,W₁,W,wordState,hP'o i her het]
  rw [hfinal] at hc
  exact ⟨P',hV,hDecrease,hG,hOutside,hp.trans (WReach.step hc (WReach.refl _))⟩

#print axioms scheduled_step


theorem group_fires_zero {L : List Group} (h : laneFire L=0) {g : Group} (hg : g∈L) : g.fires=0 := by
  obtain ⟨l,r,he⟩ := List.append_of_mem hg
  rw [he,laneFire_split] at h
  omega

theorem group_input_zero {L : List Group} (h : laneInput L=0) {g : Group} (hg : g∈L) : g.input=0 := by
  obtain ⟨l,r,he⟩ := List.append_of_mem hg
  rw [he,laneInput_split] at h
  omega

theorem normalize_lane {K s r : Nat} (hK : 2 ≤ K) (hr : r<s) (L : List Group)
    (h : ∀ g∈L, Good K g.word ∧ g.word.sum=g.goal ∧ g.goal<K)
    (W : Words) (left right : List Nat) (he : W r=left++flat L++right) :
    WReach K s W (upd W r (left++goals L++right)) := by
  induction L generalizing W left with
  | nil =>
    simp [flat,goals] at he ⊢
    rw [← he,upd_same]
    exact WReach.refl _
  | cons g L ih =>
    have hg := h g (by simp)
    have hg' : HeadReach K g.word (digit g.goal) := by
      have hp := normalize_small hK g.word hg.1 (by rw [hg.2.1]; exact hg.2.2)
      rw [hg.2.1] at hp
      exact hp
    have hsplit : W r=left++g.word++(flat L++right) := by
      simpa [flat,List.append_assoc] using he
    let W' := upd W r (left++digit g.goal++(flat L++right))
    have hpath : WReach K s W W' := head_lift hr W left (flat L++right) hsplit hg'
    have ht : ∀ g∈L, Good K g.word ∧ g.word.sum=g.goal ∧ g.goal<K := fun g hg => h g (by simp [hg])
    have hsplit' : W' r=(left++digit g.goal)++flat L++right := by simp [W',upd,List.append_assoc]
    have hnorm := ih ht W' (left++digit g.goal) hsplit'
    unfold W' at hnorm
    rw [upd_upd] at hnorm
    have heq : left++digit g.goal++goals L++right=left++goals (g::L)++right := by
      simp [goals,List.append_assoc]
    rw [heq] at hnorm
    exact hpath.trans hnorm

def normalizedPrefix (W T : Words) (k : Nat) : Words := fun r => if r<k then T r else W r

theorem combine_lanes {K s : Nat} (W T : Words)
    (hl : ∀ r, r<s → ∀ V : Words, V r=W r → WReach K s V (upd V r (T r))) :
    ∀ k, k≤s → WReach K s W (normalizedPrefix W T k) := by
  intro k
  induction k with
  | zero =>
    intro _
    have he : normalizedPrefix W T 0=W := by funext r; simp [normalizedPrefix]
    rw [he]; exact WReach.refl _
  | succ k ih =>
    intro hk
    have hp := ih (by omega)
    have he : (normalizedPrefix W T k) k=W k := by simp [normalizedPrefix]
    have hq := hl k (by omega) (normalizedPrefix W T k) he
    have eq : upd (normalizedPrefix W T k) k (T k)=normalizedPrefix W T (k+1) := by
      funext i
      by_cases h : i=k
      · subst i; simp [normalizedPrefix,upd]
      · have he : (i<k+1)=(i<k) := propext (by omega)
        simp [normalizedPrefix,upd,h,he]
    rw [eq] at hq
    exact hp.trans hq

theorem finish_zero {K s : Nat} (hK : 2 ≤ K) (P : Groups) (h : ValidState K s P)
    (hf : remaining P s=0) :
    WReach K s (wordState P) (normalizedPrefix (wordState P) (goalState P) s) := by
  have hz : ∀ r, r<s → laneFire (P r)=0 := sumTo_zero (fun r => laneFire (P r)) s hf
  have hzi : ∀ r, r<s → laneInput (P r)=0 := by
    intro r hr
    rw [h.cycle r hr,hz (prev s r) (prev_lt hr)]
  apply combine_lanes (wordState P) (goalState P) _ s (Nat.le_refl _)
  intro r hr W he
  have hv : ∀ g∈P r, Good K g.word ∧ g.word.sum=g.goal ∧ g.goal<K := by
    intro g hg
    have hgv := h.valid r hr g hg
    have hgf := group_fires_zero (hz r hr) hg
    have hgi := group_input_zero (hzi r hr) hg
    have hb := hgv.2
    simp [Balanced,Group.packet,hgf,hgi] at hb
    exact ⟨hgv.1,hb⟩
  have he' : W r=[]++flat (P r)++[] := by simpa [wordState] using he
  have hh := normalize_lane hK hr (P r) hv W [] [] he'
  simpa [goalState] using hh

/-- Full word-level sufficiency theorem: if the original lane words can be
    partitioned into groups with valid integer carry budgets and a positive
    target lane, the exact distinct-next-lane word rewriting reaches the target.
    No unproved scheduling or simultaneous-fire axiom is used. -/
theorem schedule {K s : Nat} (hK : 2 ≤ K) (hs : 1 < s) (P : Groups) (h : ValidState K s P) :
    WReach K s (wordState P) (normalizedPrefix (wordState P) (goalState P) s) := by
  by_cases hz : remaining P s=0
  · exact finish_zero hK P h hz
  · obtain ⟨P',hV,hdec,hG,houtside,hpath⟩ := scheduled_step hK hs P h (by omega)
    have hq := schedule hK hs P' hV
    have he : normalizedPrefix (wordState P') (goalState P') s =
        normalizedPrefix (wordState P) (goalState P) s := by
      funext r
      by_cases hr : r<s
      · simp [normalizedPrefix,hr,hG]
      · simp [normalizedPrefix,hr,houtside r (by omega)]
    rw [he] at hq
    exact hpath.trans hq
termination_by remaining P s

#print axioms finish_zero
#print axioms schedule


/- Backward reconstruction of an original contiguous partition. -/

def shape (L : List Group) : List Nat := L.map Group.goal

theorem flat_cons (g : Group) (L : List Group) : flat (g::L)=g.word++flat L := by simp [flat]

theorem shape_split (L R : List Group) (g : Group) : shape (L++g::R)=shape L++g.goal::shape R := by simp [shape]

theorem cut_in_group (L : List Group) (left right : List Nat) (hn : L≠[])
    (he : flat L=left++right) :
    ∃ A g B a b, L=A++g::B ∧ g.word=a++b ∧ left=flat A++a ∧ right=b++flat B := by
  induction L generalizing left right with
  | nil => contradiction
  | cons g L ih =>
    rw [flat_cons] at he
    rcases List.append_eq_append_iff.mp he with h | h
    · obtain ⟨mid,hl,hr⟩ := h
      by_cases hL : L=[]
      · subst L
        have e : mid++right=[] := by simpa [flat] using hr.symm
        have em := List.append_eq_nil_iff.mp e
        obtain ⟨rfl,rfl⟩ := em
        refine ⟨[],g,[],g.word,[],by simp,by simp,?_,?_⟩ <;> simp [flat,hl]
      · obtain ⟨A,g',B,a,b,hL',hw,hleft,hright⟩ := ih mid right hL hr
        refine ⟨g::A,g',B,a,b,?_,hw,?_,hright⟩
        · simp [hL']
        · simp [flat_cons,hl,hleft,List.append_assoc]
    · obtain ⟨mid,hw,hr⟩ := h
      exact ⟨[],g,L,left,mid,by simp,hw,by simp [flat],hr⟩

theorem token_in_group (L : List Group) (left right : List Nat) (d : Nat)
    (he : flat L=left++d::right) :
    ∃ A g B a b, L=A++g::B ∧ g.word=a++d::b ∧ left=flat A++a ∧ right=b++flat B := by
  induction L generalizing left right with
  | nil => simp [flat] at he
  | cons g L ih =>
    rw [flat_cons] at he
    rcases List.append_eq_append_iff.mp he with h | h
    · obtain ⟨mid,hl,hr⟩ := h
      obtain ⟨A,g',B,a,b,hL',hw,hleft,hright⟩ := ih mid right hr
      refine ⟨g::A,g',B,a,b,?_,hw,?_,hright⟩
      · simp [hL']
      · simp [flat_cons,hl,hleft,List.append_assoc]
    · obtain ⟨mid,hw,hr⟩ := h
      cases mid with
      | nil =>
        simp at hr
        obtain ⟨A,g',B,a,b,hL',hw',hleft,hright⟩ := ih [] right (by simpa using hr.symm)
        refine ⟨g::A,g',B,a,b,?_,hw',?_,hright⟩
        · simp [hL']
        · simp only [List.append_nil] at hw
          rw [← hw,flat_cons,List.append_assoc,← hleft,List.append_nil]
      | cons c mid =>
        simp at hr
        obtain ⟨hd,hrest⟩ := hr
        subst c
        exact ⟨[],g,L,left,mid,by simp,hw,by simp [flat],hrest⟩

theorem chunk_in_group (L : List Group) (left right old : List Nat) (hn : L≠[])
    (ho : old.length≤1) (he : flat L=left++old++right) :
    ∃ A g B a b, L=A++g::B ∧ g.word=a++old++b ∧ left=flat A++a ∧ right=b++flat B := by
  cases old with
  | nil => simpa using cut_in_group L left right hn (by simpa using he)
  | cons d t =>
    cases t with
    | nil => simpa using token_in_group L left right d (by simpa using he)
    | cons c t => simp at ho

structure LaneEdit (K : Nat) (L L' : List Group) (df di : Nat) : Prop where
  valid : ∀ g∈L', g.valid K
  sameShape : shape L'=shape L
  fire : laneFire L'=laneFire L+df
  input : laneInput L'=laneInput L+di

/-- Reverse a one-letter (or zero-letter) replacement within a fixed
    partition. When the carry residue was zero, its vacated cut belongs to
    some group, including an empty group. No new target group is needed. -/
theorem edit_lane {K : Nat} (L : List Group) (left right old new : List Nat) (df di : Nat)
    (hn : L≠[]) (ho : old.length≤1) (he : flat L=left++old++right)
    (hv : ∀ g∈L, g.valid K) (hnew : Good K new)
    (hmass : new.sum+di=old.sum+K*df) :
    ∃ L', LaneEdit K L L' df di ∧ flat L'=left++new++right := by
  obtain ⟨A,g,B,a,b,hL,hw,hl,hr⟩ := chunk_in_group L left right old hn ho he
  have hg := hv g (by rw [hL]; simp)
  let g' : Group := { g with word:=a++new++b, fires:=g.fires+df, input:=g.input+di }
  let L' := A++g'::B
  have hga : Good K a := by
    intro d hd
    exact hg.1 d (by rw [hw]; simp [hd])
  have hgb : Good K b := by
    intro d hd
    exact hg.1 d (by rw [hw]; simp [hd])
  have hgv : g'.valid K := by
    constructor
    · exact good_append (good_append hga hnew) hgb
    · obtain ⟨hb,hgoal⟩ := hg.2
      change g.word.sum+g.input=K*g.fires+g.goal at hb
      change g'.word.sum+g'.input=K*g'.fires+g'.goal ∧ g'.goal<K
      simp only [g',List.sum_append,Nat.mul_add]
      rw [hw,List.sum_append,List.sum_append] at hb
      exact ⟨by omega,hgoal⟩
  refine ⟨L',⟨?_,?_,?_,?_⟩,?_⟩
  · exact replace_valid (by rw [← hL]; exact hv) hgv
  · simp [L',hL,shape_split,g']
  · simp [L',hL,laneFire_split,g']; omega
  · simp [L',hL,laneInput_split,g']; omega
  · simp [L',flat_split,g',hl,hr,List.append_assoc]

theorem same_shape_positive {L L' : List Group} (h : shape L'=shape L)
    (hp : ∀ g∈L, 0 < g.goal) : ∀ g∈L', 0 < g.goal := by
  intro g hg
  have hmem : g.goal∈shape L' := List.mem_map.mpr ⟨g,hg,rfl⟩
  rw [h] at hmem
  obtain ⟨z,hz,he⟩ := List.mem_map.mp hmem
  rw [← he]; exact hp z hz

theorem same_shape_nonempty {L L' : List Group} (h : shape L'=shape L) (hn : L≠[]) : L'≠[] := by
  intro he
  subst L'
  simp [shape] at h
  exact hn h

#print axioms edit_lane


theorem state_from_edits {K s : Nat} {P Q : Groups} (h : ValidState K s P)
    (hv : ∀ i, i<s → ∀ g∈Q i, g.valid K)
    (hc : ∀ i, i<s → laneInput (Q i)=laneFire (Q (prev s i)))
    (hs : ∀ i, shape (Q i)=shape (P i)) : ValidState K s Q := by
  refine ⟨hv,hc,?_⟩
  obtain ⟨i,hi,hpos⟩ := h.positive
  exact ⟨i,hi,same_shape_positive (hs i) hpos⟩

theorem edit_state_small {K s r : Nat} {P : Groups} (h : ValidState K s P)
    (L : List Group) (he : LaneEdit K (P r) L 0 0) :
    ValidState K s (upd P r L) ∧ (∀ i, shape (upd P r L i)=shape (P i)) := by
  have hshape : ∀ i, shape (upd P r L i)=shape (P i) := by
    intro i; by_cases hh : i=r
    · subst i; simpa [upd] using he.sameShape
    · simp [upd,hh]
  have hfire : ∀ i, laneFire (upd P r L i)=laneFire (P i) := by
    intro i; by_cases hh : i=r
    · subst i; simpa [upd] using he.fire
    · simp [upd,hh]
  have hinput : ∀ i, laneInput (upd P r L i)=laneInput (P i) := by
    intro i; by_cases hh : i=r
    · subst i; simpa [upd] using he.input
    · simp [upd,hh]
  refine ⟨state_from_edits h ?_ ?_ hshape,hshape⟩
  · intro i hi
    by_cases hh : i=r
    · subst i; simpa [upd] using he.valid
    · simpa [upd,hh] using h.valid i hi
  · intro i hi; rw [hinput,hfire]; exact h.cycle i hi

theorem edit_state_carry {K s r : Nat} {P : Groups} (h : ValidState K s P)
    (hr : r<s) (hne : nxt s r≠r) (L R : List Group)
    (hl : LaneEdit K (P r) L 1 0) (hR : LaneEdit K (P (nxt s r)) R 0 1) :
    ValidState K s (upd (upd P r L) (nxt s r) R) ∧
      (∀ i, shape (upd (upd P r L) (nxt s r) R i)=shape (P i)) := by
  let t := nxt s r
  let Q := upd (upd P r L) t R
  have ht : t<s := nxt_lt hr
  have hpr : prev s t=r := prev_nxt hr
  have hne' : r≠t := Ne.symm hne
  have hQr : Q r=L := by simp [Q,upd,hne']
  have hQt : Q t=R := by simp [Q,upd]
  have hQo : ∀ i, i≠r → i≠t → Q i=P i := by intro i hir hit; simp [Q,upd,hir,hit]
  have hshape : ∀ i, shape (Q i)=shape (P i) := by
    intro i; by_cases her : i=r
    · subst i; rw [hQr]; exact hl.sameShape
    · by_cases het : i=t
      · subst i; rw [hQt]; exact hR.sameShape
      · rw [hQo i her het]
  have hfire : ∀ i, i≠r → laneFire (Q i)=laneFire (P i) := by
    intro i hir; by_cases het : i=t
    · subst i; rw [hQt]; simpa using hR.fire
    · rw [hQo i hir het]
  have hinput : ∀ i, i≠t → laneInput (Q i)=laneInput (P i) := by
    intro i hit; by_cases her : i=r
    · subst i; rw [hQr]; simpa using hl.input
    · rw [hQo i her hit]
  change ValidState K s Q ∧ (∀ i, shape (Q i)=shape (P i))
  refine ⟨state_from_edits h ?_ ?_ hshape,hshape⟩
  · intro i hi
    by_cases her : i=r
    · subst i; rw [hQr]; exact hl.valid
    · by_cases het : i=t
      · subst i; rw [hQt]; exact hR.valid
      · rw [hQo i her het]; exact h.valid i hi
  · intro i hi
    by_cases het : i=t
    · subst i; rw [hpr,hQr,hQt,hR.input,hl.fire]
      have he := h.cycle t ht
      rw [hpr] at he
      exact congrArg (fun x => x+1) he
    · have hprev : prev s i≠r := by
        intro hh; have he := nxt_prev hi; rw [hh] at he; exact het he.symm
      rw [hinput i het,hfire (prev s i) hprev]
      exact h.cycle i hi

/-- Backward one-step completeness of grouping: every literal abstract rewrite
    can be undone at the partition level while maintaining all target goals. -/
theorem restore_step {K s : Nat} {U V : Words} (hm : WMove K s U V)
    (P : Groups) (hv : ValidState K s P) (hn : ∀ i, i<s → P i≠[])
    (hw : wordState P=V) :
    ∃ Q, ValidState K s Q ∧ wordState Q=U ∧ (∀ i, shape (Q i)=shape (P i)) := by
  cases hm with
  | small r hr left right a b ha hb hab he =>
    have he' : flat (P r)=left++[a+b]++right := by
      have eq := congrFun hw r
      simpa [wordState,upd] using eq
    have hgood : Good K [a,b] := by
      intro d hd
      simp at hd
      rcases hd with h | h <;> subst d <;> omega
    obtain ⟨L,hl,hflat⟩ := edit_lane (P r) left right [a+b] [a,b] 0 0 (hn r hr)
      (by simp) he' (hv.valid r hr) hgood (by simp [List.sum_cons])
    let Q := upd P r L
    have ⟨hQ,hs⟩ := edit_state_small hv L hl
    refine ⟨Q,hQ,?_,hs⟩
    funext i
    by_cases hh : i=r
    · subst i; simp [Q,wordState,upd,hflat,he]
    · have eq := congrFun hw i
      simpa [Q,wordState,upd,hh] using eq
  | carry r hr hne left right insLeft insRight a b ha hb haK hbK hab he hi =>
    let t := nxt s r
    change wordState P = upd (upd U r (left++digit (a+b-K)++right)) t (insLeft++1::insRight) at hw
    change U t = insLeft++insRight at hi
    have ht : t<s := nxt_lt hr
    have hne' : r≠t := Ne.symm hne
    have he' : flat (P r)=left++digit (a+b-K)++right := by
      have eq := congrFun hw r
      simpa [wordState,upd,hne'] using eq
    have hi' : flat (P t)=insLeft++[1]++insRight := by
      have eq := congrFun hw t
      simpa [wordState,upd] using eq
    have hd : (digit (a+b-K)).length≤1 := by unfold digit; split <;> simp
    have hgood : Good K [a,b] := by
      intro d hd
      simp at hd
      rcases hd with h | h <;> subst d <;> omega
    have hmass : ([a,b]:List Nat).sum+0=(digit (a+b-K)).sum+K*1 := by
      simp [List.sum_cons,digit_sum]; omega
    obtain ⟨L,hl,hflat⟩ := edit_lane (P r) left right (digit (a+b-K)) [a,b] 1 0 (hn r hr)
      hd he' (hv.valid r hr) hgood hmass
    obtain ⟨R,hR,hflatR⟩ := edit_lane (P t) insLeft insRight [1] [] 0 1 (hn t ht)
      (by simp) hi' (hv.valid t ht) (by intro d hd; simp at hd) (by simp)
    let Q := upd (upd P r L) t R
    have ⟨hQ,hs⟩ := edit_state_carry hv hr hne L R hl hR
    refine ⟨Q,hQ,?_,hs⟩
    funext i
    by_cases her : i=r
    · subst i; simp [Q,wordState,upd,hne',hflat,he]
    · by_cases het : i=t
      · subst i; simp [Q,wordState,upd,hflatR,hi]
      · have eq := congrFun hw i
        simpa [Q,wordState,upd,her,het] using eq

#print axioms restore_step

/-- The only empty-target group has goal zero; otherwise one group per letter. -/
def canonicalShape (w : List Nat) : List Nat := if w=[] then [0] else w

def targetGroups (w : List Nat) : List Group :=
  if w=[] then [⟨[],0,0,0⟩] else w.map (fun d => ⟨[d],d,0,0⟩)

theorem flat_targetGroups (w : List Nat) : flat (targetGroups w)=w := by
  cases w with
  | nil => simp [targetGroups,flat]
  | cons a w =>
    simp [targetGroups,flat,List.map_map,Function.comp_def]
    induction w with
    | nil => simp
    | cons b w ih => simp [ih]

theorem shape_targetGroups (w : List Nat) : shape (targetGroups w)=canonicalShape w := by
  cases w <;> simp [targetGroups,shape,canonicalShape,List.map_map,Function.comp_def]

theorem canonicalShape_nonempty (w : List Nat) : canonicalShape w≠[] := by
  cases w <;> simp [canonicalShape]

theorem targetGroups_valid {K : Nat} (hK : 2≤K) (w : List Nat) (hw : Good K w) :
    ∀ g∈targetGroups w, g.valid K := by
  intro g hg
  by_cases he : w=[]
  · subst w
    simp [targetGroups] at hg
    subst g
    simp [Group.valid,Good,Group.packet,Balanced]
    omega
  · simp [targetGroups,he] at hg
    obtain ⟨d,hd,hg⟩ := hg
    subst g
    have hb := hw d hd
    simp [Group.valid,Good,Group.packet,Balanced,hb.1,hb.2]

theorem targetGroups_budgets_aux (w : List Nat) :
    laneFire (w.map (fun d => (⟨[d],d,0,0⟩ : Group)))=0 ∧
      laneInput (w.map (fun d => (⟨[d],d,0,0⟩ : Group)))=0 := by
  induction w with
  | nil => simp [laneFire,laneInput,fires,inputs]
  | cons a w ih =>
    simpa [laneFire,laneInput,Group.packet,fires,inputs] using ih

theorem targetGroups_budgets (w : List Nat) :
    laneFire (targetGroups w)=0 ∧ laneInput (targetGroups w)=0 := by
  by_cases he : w=[]
  · subst w; simp [targetGroups,laneFire,laneInput,fires,inputs,Group.packet]
  · simpa [targetGroups,he] using targetGroups_budgets_aux w

theorem targetGroups_positive {K : Nat} {w : List Nat} (hw : Good K w) (hn : w≠[]) :
    ∀ g∈targetGroups w, 0<g.goal := by
  intro g hg
  simp [targetGroups,hn] at hg
  obtain ⟨d,hd,hg⟩ := hg
  subst g; exact (hw d hd).1

theorem targetState_valid {K s : Nat} (hK : 2≤K) (T : Words)
    (ht : ∀ r, r<s → Good K (T r)) (hp : ∃ r, r<s ∧ T r≠[]) :
    ValidState K s (fun r => targetGroups (T r)) := by
  refine ⟨?_,?_,?_⟩
  · intro r hr; exact targetGroups_valid hK _ (ht r hr)
  · intro r hr
    exact (targetGroups_budgets (T r)).2.trans (targetGroups_budgets (T (prev s r))).1.symm
  · obtain ⟨r,hr,hn⟩ := hp
    exact ⟨r,hr,targetGroups_positive (ht r hr) hn⟩

def PartitionCert (K s : Nat) (U T : Words) : Prop :=
  ∃ P : Groups, ValidState K s P ∧ wordState P=U ∧
    ∀ r, r<s → shape (P r)=canonicalShape (T r)

theorem reach_has_partition {K s : Nat} (hK : 2≤K) {U T : Words}
    (ht : ∀ r, r<s → Good K (T r)) (hp : ∃ r, r<s ∧ T r≠[])
    (h : WReach K s U T) : PartitionCert K s U T := by
  induction h with
  | refl w =>
    refine ⟨fun r => targetGroups (w r), targetState_valid hK w ht hp, ?_, ?_⟩
    · funext r; exact flat_targetGroups _
    · intro r _; exact shape_targetGroups _
  | step hm _ ih =>
    obtain ⟨P,hv,hw,hsh⟩ := ih ht hp
    have hn : ∀ i, i<s → P i≠[] := by
      intro i hi he
      have h := hsh i hi
      rw [he] at h
      exact canonicalShape_nonempty _ h.symm
    obtain ⟨Q,hq,hqw,hshape⟩ := restore_step hm P hv hn hw
    exact ⟨Q,hq,hqw,fun r hr => (hshape r).trans (hsh r hr)⟩

theorem goals_shape (L : List Group) : goals L = ((shape L).map digit).flatten := by
  simp [goals,shape,List.map_map,Function.comp_def]

theorem digit_map_flatten {K : Nat} (w : List Nat) (hw : Good K w) :
    (w.map digit).flatten = w := by
  induction w with
  | nil => simp
  | cons a w ih =>
    have ha := (hw a (by simp)).1
    have htail : Good K w := fun d hd => hw d (by simp [hd])
    simp [digit,show a≠0 by omega,ih htail]

theorem goals_from_shape {K : Nat} {L : List Group} {w : List Nat}
    (hw : Good K w) (h : shape L=canonicalShape w) : goals L=w := by
  rw [goals_shape,h]
  by_cases he : w=[]
  · subst w; simp [canonicalShape,digit]
  · simpa [canonicalShape,he] using digit_map_flatten w hw

theorem word_partition_iff {K s : Nat} (hK : 2≤K) (hs : 1<s) (U T : Words)
    (ht : ∀ r, r<s → Good K (T r)) (hp : ∃ r, r<s ∧ T r≠[])
    (hout : ∀ r, s≤r → U r=T r) :
    WReach K s U T ↔ PartitionCert K s U T := by
  constructor
  · exact reach_has_partition hK ht hp
  · intro hc
    obtain ⟨P,hv,hw,hsh⟩ := hc
    have h := schedule hK hs P hv
    have he : normalizedPrefix (wordState P) (goalState P) s = T := by
      funext r
      by_cases hr : r<s
      · simp [normalizedPrefix,hr,goalState,goals_from_shape (ht r hr) (hsh r hr)]
      · simpa [normalizedPrefix,hr,hw] using hout r (by omega)
    rw [he,hw] at h
    exact h

#print axioms reach_has_partition
#print axioms word_partition_iff

/-- The least number of incoming 1s that makes group mass congruent to its goal. -/
def minInput (K A t : Nat) : Nat :=
  if A%K ≤ t then t-A%K else K+t-A%K

theorem minInput_lt {K A t : Nat} (hK : 0<K) (ht : t<K) : minInput K A t<K := by
  have ha := Nat.mod_lt A hK
  unfold minInput
  split <;> omega

theorem group_mod_iff {K A I t : Nat} (hK : 0<K) (ht : t<K) :
    (A+I)%K=t ↔ I%K=minInput K A t := by
  have ha := Nat.mod_lt A hK
  have hi := Nat.mod_lt I hK
  rw [Nat.add_mod]
  unfold minInput
  by_cases h : A%K≤t
  · simp only [if_pos h]
    by_cases hsum : A%K+I%K<K
    · rw [Nat.mod_eq_of_lt hsum]; omega
    · rw [Nat.mod_eq_sub_mod (show K≤A%K+I%K by omega),Nat.mod_eq_of_lt (by omega : A%K+I%K-K<K)]
      omega
  · simp only [if_neg h]
    by_cases hsum : A%K+I%K<K
    · rw [Nat.mod_eq_of_lt hsum]; omega
    · rw [Nat.mod_eq_sub_mod (show K≤A%K+I%K by omega),Nat.mod_eq_of_lt (by omega : A%K+I%K-K<K)]
      omega

theorem group_budget_iff {K A I t : Nat} (hK : 0<K) (ht : t<K) :
    (∃ f, A+I=K*f+t) ↔ I%K=minInput K A t := by
  rw [← group_mod_iff hK ht]
  constructor
  · intro ⟨f,h⟩
    rw [h,Nat.mul_add_mod,Nat.mod_eq_of_lt ht]
  · intro h
    refine ⟨(A+I)/K,?_⟩
    have he := Nat.div_add_mod (A+I) K
    rw [h] at he
    exact he.symm

theorem group_minimal {K A I t : Nat} (hK : 0<K) (ht : t<K)
    (h : ∃ f, A+I=K*f+t) : minInput K A t≤I := by
  have he := (group_budget_iff hK ht).1 h
  rw [← he]
  exact Nat.mod_le _ _

theorem group_add_surplus {K A t : Nat} (hK : 0<K) (ht : t<K) (z : Nat) :
    ∃ f, A+(minInput K A t+K*z)=K*f+t := by
  apply (group_budget_iff hK ht).2
  rw [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (minInput_lt hK ht)]

#print axioms group_budget_iff
#print axioms group_add_surplus

end CommensurateDP11
