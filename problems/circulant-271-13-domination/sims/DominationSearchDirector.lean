import DominationDirector
set_option maxRecDepth 20000
set_option maxHeartbeats 0
namespace P3846

def neighbors (r : Nat) : List Nat := [r,r+12,r+13,r+14,r+26]
def rows := List.range 27
def touches (j r : Nat) : Bool := (neighbors r).contains j
def remain (rs : List Nat) (j : Nat) : List Nat := rs.filter fun r => !touches j r
def allowed (rs : List Nat) (j : Nat) : Bool :=
  rows.all fun r => !touches j r || rs.contains r

def exactCover : Nat → List Nat → List (List Nat)
  | 0, [] => [[]]
  | 0, _::_ => []
  | _+1, [] => [[]]
  | n+1, r::rs => (neighbors r).flatMap fun j =>
    if allowed (r::rs) j then (exactCover n (remain (r::rs) j)).map (j::·) else []

theorem touches_iff (j r : Nat) : touches j r = true ↔ j ∈ neighbors r := by simp [touches]

theorem allowed_iff (rs : List Nat) (j : Nat) : allowed rs j = true ↔
    ∀ r, r < 27 → j ∈ neighbors r → r ∈ rs := by
  simp [allowed, rows, touches, List.all_eq_true, List.mem_range]
  constructor
  · intro h r hr hj
    rcases h r hr with hn | hm
    · exact False.elim (hn hj)
    · exact hm
  · intro h r hr
    by_cases hj : j ∈ neighbors r
    · exact Or.inr (h r hr hj)
    · exact Or.inl hj

theorem remain_iff (rs : List Nat) (j r : Nat) : r ∈ remain rs j ↔
    r ∈ rs ∧ j ∉ neighbors r := by simp [remain,touches]

theorem perfect_select (d : Nat → Bool) (r : Nat) (h : cover d r = 1) :
    ∃ j, j ∈ neighbors r ∧ d j = true := by
  apply Classical.byContradiction
  intro hn
  have hz : ∀ j, j ∈ neighbors r → d j = false := by
    intro j hj
    cases he : d j
    · rfl
    · exact False.elim (hn ⟨j,hj,he⟩)
  unfold cover at h
  rw [hz r (by simp [neighbors]), hz (r+12) (by simp [neighbors]),
      hz (r+13) (by simp [neighbors]), hz (r+14) (by simp [neighbors]),
      hz (r+26) (by simp [neighbors])] at h
  contradiction

theorem perfect_unique (d : Nat → Bool) (r j k : Nat) (h : cover d r = 1)
    (hj : j ∈ neighbors r) (hk : k ∈ neighbors r)
    (dj : d j = true) (dk : d k = true) : j = k := by
  simp [neighbors] at hj hk
  rcases hj with hj|hj|hj|hj|hj <;> rcases hk with hk|hk|hk|hk|hk <;>
    subst j <;> subst k
  all_goals first | rfl | (simp only [cover,dj,dk,Bool.toNat_true] at h; omega)

def picked (d : Nat → Bool) (rs : List Nat) (j : Nat) : Prop :=
  d j = true ∧ ∃ r, r ∈ rs ∧ j ∈ neighbors r

theorem exactCover_complete (d : Nat → Bool) (hperf : ∀ r, r < 27 → cover d r = 1)
    (fuel : Nat) (rs : List Nat) (hlen : rs.length ≤ fuel)
    (hrange : ∀ r, r ∈ rs → r < 27)
    (ha : ∀ j, picked d rs j → allowed rs j = true) :
    ∃ sel, sel ∈ exactCover fuel rs ∧ ∀ j, j ∈ sel ↔ picked d rs j := by
  induction fuel generalizing rs with
  | zero =>
    cases rs with
    | nil => exact ⟨[], by simp [exactCover], by simp [picked]⟩
    | cons r rs => simp at hlen
  | succ fuel ih =>
    cases rs with
    | nil => exact ⟨[], by simp [exactCover], by simp [picked]⟩
    | cons r rs =>
      have hr : r < 27 := hrange r (by simp)
      obtain ⟨j,hj,dj⟩ := perfect_select d r (hperf r hr)
      have hpick : picked d (r::rs) j := ⟨dj,r,by simp,hj⟩
      have hall := ha j hpick
      let rr := remain (r::rs) j
      have hlen' : rr.length ≤ fuel := by
        unfold rr remain
        simp [touches,hj]
        have hle := List.length_filter_le (fun r => !decide (j ∈ neighbors r)) rs
        simp at hlen
        omega
      have hrange' : ∀ u, u ∈ rr → u < 27 := by
        intro u hu
        exact hrange u ((remain_iff _ _ _).mp hu).1
      have ha' : ∀ k, picked d rr k → allowed rr k = true := by
        intro k hk
        obtain ⟨dk,u,hu,hku⟩ := hk
        obtain ⟨hur,hnj⟩ := (remain_iff _ _ _).mp hu
        have hneq : k ≠ j := by intro he; subst k; exact hnj hku
        have hkall := (allowed_iff _ _).mp (ha k ⟨dk,u,hur,hku⟩)
        apply (allowed_iff _ _).mpr
        intro v hv hkv
        apply (remain_iff _ _ _).mpr
        refine ⟨hkall v hv hkv, ?_⟩
        intro hjv
        exact hneq (perfect_unique d v k j (hperf v hv) hkv hjv dk dj)
      obtain ⟨sel,hsel,hseliff⟩ := ih rr hlen' hrange' ha'
      refine ⟨j::sel, ?_, ?_⟩
      · simp only [exactCover,List.mem_flatMap]
        refine ⟨j,hj,?_⟩
        simp [hall, rr, hsel]
      · intro k
        simp only [List.mem_cons]
        rw [hseliff]
        constructor
        · intro hk
          rcases hk with he|⟨dk,u,hu,hku⟩
          · subst k; exact hpick
          · exact ⟨dk,u,((remain_iff _ _ _).mp hu).1,hku⟩
        · intro hk
          obtain ⟨dk,u,hu,hku⟩ := hk
          by_cases he : k = j
          · exact Or.inl he
          · apply Or.inr
            refine ⟨dk,u,(remain_iff _ _ _).mpr ⟨hu,?_⟩,hku⟩
            intro hju
            exact he (perfect_unique d u k j (hperf u (hrange u hu)) hku hju dk dj)

def selected (js : List Nat) (i : Nat) : Bool := js.contains i

def endpoints : List (Window × Window) :=
  (exactCover 27 rows).map fun js => (window (selected js) 0, window (selected js) 27)

theorem endpoints_complete (d : Nat → Bool) (hperf : ∀ r, r < 27 → cover d r = 1) :
    (window d 0,window d 27) ∈ endpoints := by
  obtain ⟨js,hjs,hm⟩ := exactCover_complete d hperf 27 rows (by decide)
    (by intro r hr; simpa [rows] using hr)
    (by intro j _; apply (allowed_iff _ _).mpr; intro r hr _; simp [rows,hr])
  have heq : ∀ i, i < 53 → selected js i = d i := by
    intro i hi
    have hrow : ∃ r, r ∈ rows ∧ i ∈ neighbors r := by
      by_cases h : i < 27
      · exact ⟨i,by simp [rows,h],by simp [neighbors]⟩
      · refine ⟨i-26, by simp [rows]; omega,?_⟩
        simp [neighbors]
        omega
    have hiff : i ∈ js ↔ d i = true := by
      rw [hm]
      exact ⟨fun h => h.1,fun h => ⟨h,hrow⟩⟩
    cases hd : d i <;> simp_all [selected]
  have hwin (a : Nat) (ha : a ≤ 27) : window (selected js) a = window d a := by
    apply BitVec.eq_of_getLsbD_eq
    intro i hi
    unfold window
    rw [pack_bit _ _ _ _ hi,pack_bit _ _ _ _ hi]
    exact heq _ (by omega)
  unfold endpoints
  apply List.mem_map.mpr
  exact ⟨js,hjs,by rw [hwin 0 (by decide),hwin 27 (by decide)]⟩

abbrev Item := Window × Nat
abbrev Layer := List Item

def dest (back : Bool) (s : Window) (b : Bool) : Window := if back then prev s b else next s b

def weight (back : Bool) (s : Window) (b : Bool) : Nat := if back then revScore s b else score s b

def extend (back : Bool) (p : Item) (b : Bool) : Option Item :=
  let w := weight back p.1 b
  let c := p.2 + (w-1)
  if 1 ≤ w ∧ c ≤ 4 then some (dest back p.1 b,c) else none

def step (back : Bool) (xs : Layer) : Layer :=
  xs.flatMap fun p => [false,true].filterMap (extend back p)

def layer (back : Bool) (s : Window) : Nat → Layer
  | 0 => [(s,0)]
  | n+1 => step back (layer back s n)

theorem step_contains (back : Bool) (xs : Layer) (s : Window) (c : Nat) (b : Bool)
    (hm : (s,c) ∈ xs) (hw : 1 ≤ weight back s b)
    (hc : c+(weight back s b-1) ≤ 4) :
    (dest back s b,c+(weight back s b-1)) ∈ step back xs := by
  simp only [step,List.mem_flatMap,List.mem_filterMap]
  refine ⟨(s,c),hm,b,?_ ,?_⟩
  · cases b <;> simp
  · simp [extend,hw,hc]

def partCost (d : Nat → Bool) (a k : Nat) := sumN (fun i => excess d (a+i)) k

theorem partCost_succ (d : Nat → Bool) (a k : Nat) :
    partCost d a (k+1) = partCost d a k + excess d (a+k) := rfl

theorem partCost_front (d : Nat → Bool) (a k : Nat) :
    partCost d a (k+1) = excess d a + partCost d (a+1) k := by
  unfold partCost
  rw [Nat.add_comm k 1, sumN_add]
  simp [sumN,Nat.add_assoc]

theorem layer_forward (d : Nat → Bool) (hd : ∀ i, 1 ≤ cover d i) (a k : Nat)
    (hc : partCost d a k ≤ 4) :
    (window d (a+k),partCost d a k) ∈ layer false (window d a) k := by
  induction k with
  | zero => simp [layer,partCost,sumN]
  | succ k ih =>
    have he := partCost_succ d a k
    have hp : partCost d a k ≤ 4 := by omega
    have hm := ih hp
    have hs : weight false (window d (a+k)) (d (a+k+26)) = cover d (a+k) := by
      simp [weight,window_score]
    have hh := step_contains false (layer false (window d a) k) (window d (a+k))
      (partCost d a k) (d (a+k+26)) hm (by rw [hs]; exact hd _) (by rw [hs]; exact hc)
    rw [hs] at hh
    change (next (window d (a+k)) (d (a+k+26)), partCost d a k + excess d (a+k)) ∈ _ at hh
    rw [← window_next,← he] at hh
    simpa [layer,Nat.add_assoc] using hh

theorem layer_backward (d : Nat → Bool) (hd : ∀ i, 1 ≤ cover d i) (a k : Nat)
    (hc : partCost d a k ≤ 4) :
    (window d a,partCost d a k) ∈ layer true (window d (a+k)) k := by
  induction k generalizing a with
  | zero => simp [layer,partCost,sumN]
  | succ k ih =>
    have he := partCost_front d a k
    have hp : partCost d (a+1) k ≤ 4 := by omega
    have hm := ih (a+1) hp
    rw [show a+1+k = a+(k+1) by omega] at hm
    have hs : weight true (window d (a+1)) ((window d a).getLsbD 25) = cover d a := by
      unfold weight
      rw [ite_eq_left rfl, window_next, reverse_score, window_score]
    have hh := step_contains true (layer true (window d (a+(k+1))) k) (window d (a+1))
      (partCost d (a+1) k) ((window d a).getLsbD 25) hm
      (by rw [hs]; exact hd _) (by rw [hs]; unfold excess at he; omega)
    rw [hs] at hh
    change (prev (window d (a+1)) ((window d a).getLsbD 25), partCost d (a+1) k + excess d a) ∈ _ at hh
    rw [window_next,prev_next] at hh
    have hcost : partCost d (a+1) k + excess d a = partCost d a (k+1) := by omega
    rw [hcost] at hh
    exact hh

-- All exact-cost prefix layers in descending length order.
def layerSeq (s : Window) : Nat → List Layer
  | 0 => [[(s,0)]]
  | n+1 => let ls := layerSeq s n; step false (ls.headD []) :: ls

theorem layerSeq_head (s : Window) (n : Nat) : (layerSeq s n).headD [] = layer false s n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change step false ((layerSeq s n).headD []) = step false (layer false s n)
    rw [ih]

theorem layerSeq_succ (s : Window) (n : Nat) : layerSeq s (n+1) = layer false s (n+1) :: layerSeq s n := by
  change step false ((layerSeq s n).headD []) :: layerSeq s n = _
  rw [layerSeq_head]
  rfl

@[noinline] def matchSuffix (v : Window) (c : Nat) (b : Layer) : Bool :=
  b.any fun q => (v == q.1) && decide (c+q.2 ≤ 9)

def bridge (f b : Layer) : Bool := if b.isEmpty then false else f.any fun p => [false,true].any fun v =>
  let w := score p.1 v
  decide (1 ≤ w) && matchSuffix (next p.1 v) (p.2+(w-1)) b

def noBridges : List Layer → Layer → Bool
  | [], _ => true
  | f::fs, b => !bridge f b && noBridges fs (step true b)

def checkPair (s t : Window) : Bool :=
  !(layer false t 244).any (fun p => p.1 == s) &&
  noBridges (layerSeq t 243) [(s,0)]

theorem bridge_hit (f b : Layer) (u v : Window) (c e : Nat) (x : Bool)
    (hf : (u,c) ∈ f) (hb : (v,e) ∈ b) (hw : 1 ≤ score u x)
    (hn : next u x = v) (hc : c+(score u x-1)+e ≤ 9) : bridge f b = true := by
  have hne : b.isEmpty = false := by cases b <;> simp_all
  simp only [bridge,hne,Bool.false_eq_true,ite_false,List.any_eq_true]
  refine ⟨(u,c),hf,x,?_ ,?_⟩
  · cases x <;> simp
  · simp only [Bool.and_eq_true,decide_eq_true_eq]
    constructor
    · exact hw
    · unfold matchSuffix
      apply List.any_eq_true.mpr
      exact ⟨(v,e),hb,by simp [hn,hc]⟩

theorem noBridges_at (s t : Window) (n r : Nat) (h : r ≤ n)
    (hcheck : noBridges (layerSeq t n) (layer true s 0) = true) :
    bridge (layer false t (n-r)) (layer true s r) = false := by
  -- A more general assertion starts at any backward depth.
  suffices hh : ∀ (n r k : Nat), r ≤ n →
      noBridges (layerSeq t n) (layer true s k) = true →
      bridge (layer false t (n-r)) (layer true s (k+r)) = false by
    simpa using hh n r 0 h hcheck
  intro n
  induction n with
  | zero =>
    intro r k hr hc
    have he : r=0 := by omega
    subst r
    simp [layerSeq,noBridges] at hc
    exact hc
  | succ n ih =>
    intro r k hr hc
    rw [layerSeq_succ] at hc
    simp only [noBridges,Bool.and_eq_true] at hc
    cases r with
    | zero => simpa using hc.1
    | succ r =>
      have hh := ih r (k+1) (by omega) hc.2
      have he : n+1-(r+1) = n-r := by omega
      rw [he,show k+(r+1) = k+1+r by omega]
      exact hh

theorem pair_refutes (d : Nat → Bool) (hp : periodic d) (hd : dominates d)
    (hc : card d ≤ 56) (hcheck : checkPair (window d 0) (window d 27) = true) : False := by
  have hdom := dom_all d hp hd
  have ht := excess_sum d hp hd
  have hsum := sumN_add (excess d) 27 244
  change sumN (excess d) 271 = sumN (excess d) 27 + partCost d 27 244 at hsum
  have hb : partCost d 27 244 ≤ 9 := by omega
  have hend : window d 271 = window d 0 := window_period d hp 0
  simp only [checkPair,Bool.and_eq_true] at hcheck
  rcases budget_bridge (fun i => excess d (27+i)) 244 hb with hlow | ⟨i,hi,hpre,_,hsuf,hcost⟩
  · have hm := layer_forward d hdom 27 244 hlow
    change (window d 271,partCost d 27 244) ∈ _ at hm
    rw [hend] at hm
    have hh : (layer false (window d 27) 244).any (fun p => p.1 == window d 0) = true := by
      apply List.any_eq_true.mpr
      exact ⟨(window d 0,partCost d 27 244),hm,by simp⟩
    rw [hh] at hcheck
    simp at hcheck
  · let r := 243-i
    have hr : r ≤ 243 := by unfold r; omega
    have hlen : 244-i-1 = r := by unfold r; omega
    have ha : 27+i+1+r = 271 := by unfold r; omega
    have hsr : sumN (fun j => excess d (27+(i+1+j))) (244-i-1) = partCost d (27+i+1) r := by
      rw [hlen]
      unfold partCost
      apply sumN_congr
      intro j _
      congr 1
      omega
    rw [hsr] at hsuf hcost
    have hforward := layer_forward d hdom 27 i hpre
    have hback := layer_backward d hdom (27+i+1) r hsuf
    rw [ha,hend] at hback
    have hscore := window_score d (27+i)
    have hnext := window_next d (27+i)
    have hcost' : partCost d 27 i + (score (window d (27+i)) (d (27+i+26))-1) +
        partCost d (27+i+1) r ≤ 9 := by
      rw [hscore]
      change partCost d 27 i + excess d (27+i) + partCost d (27+i+1) r ≤ 9
      change partCost d 27 i + excess d (27+i) + partCost d (27+i+1) r = partCost d 27 244 at hcost
      omega
    have hhit := bridge_hit _ _ (window d (27+i)) (window d (27+i+1))
      (partCost d 27 i) (partCost d (27+i+1) r) (d (27+i+26)) hforward hback
      (by rw [hscore]; exact hdom _) hnext.symm hcost'
    have hno := noBridges_at (window d 0) (window d 27) 243 r hr hcheck.2
    rw [show 243-r = i by unfold r; omega,hhit] at hno
    contradiction

def certificate : Bool := endpoints.all fun p => checkPair p.1 p.2

theorem lower_of_certificate (h : certificate = true) (d : Nat → Bool)
    (hp : periodic d) (hd : graphDominates d) : 57 ≤ card d := by
  apply Classical.byContradiction
  intro hn
  have hdom : dominates d := by
    intro i _
    rw [← graphCover_shift d hp]
    exact hd _
  obtain ⟨e,ep,ed,ec,ez⟩ := rotated_small d hp hdom (by omega)
  have hm := endpoints_complete e ez
  have hcheck := List.all_eq_true.mp h (window e 0,window e 27) hm
  exact pair_refutes e ep ed ec hcheck

theorem exact_domination (h : certificate = true) :
    (∃ d : Nat → Bool, periodic d ∧ graphDominates d ∧ card d = 57) ∧
    (∀ d : Nat → Bool, periodic d → graphDominates d → 57 ≤ card d) :=
  ⟨⟨witness,witness_period,witness_graph,witness_card⟩,lower_of_certificate h⟩

-- Equivalent statement directly quantifying all subsets of the 271 vertices.
theorem exact_domination_fin (h : certificate = true) :
    (∃ d : Fin 271 → Bool, graphDominates (lift d) ∧ card (lift d) = 57) ∧
    (∀ d : Fin 271 → Bool, graphDominates (lift d) → 57 ≤ card (lift d)) := by
  have hw := periodic_eq_lift witness witness_period
  constructor
  · exact ⟨fun i => witness i.val, by rw [hw]; exact witness_graph,
      by rw [hw]; exact witness_card⟩
  · intro d hd
    exact lower_of_certificate h (lift d) (lift_period d) hd

#print axioms periodic_eq_lift
#print axioms exact_domination_fin
#print axioms exact_domination
#print axioms endpoints_complete
#print axioms layer_forward
#print axioms layer_backward
#print axioms pair_refutes
#print axioms lower_of_certificate
#eval endpoints.length

end P3846
