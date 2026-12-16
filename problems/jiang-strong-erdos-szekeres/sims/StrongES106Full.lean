import Std

namespace Monotone106

def rel {n : Nat} (p : Fin n → Nat) (d : Bool) (x y : Fin n) : Prop :=
  x.val < y.val ∧ (if d then p x < p y else p y < p x)

def endChain {n : Nat} (p : Fin n → Nat) (d : Bool) (i : Fin n) (l : Nat) : Prop :=
  ∃ xs : List (Fin n), xs.length = l ∧ (xs ++ [i]).Pairwise (rel p d)

theorem rel_trans {n : Nat} (p : Fin n → Nat) (d : Bool) {x y z : Fin n}
    (hxy : rel p d x y) (hyz : rel p d y z) : rel p d x z := by
  cases d <;> simp [rel] at * <;> omega

theorem chain_extend {n : Nat} (p : Fin n → Nat) (d : Bool) {i j : Fin n} {l : Nat}
    (hc : endChain p d i l) (hij : rel p d i j) : endChain p d j (l+1) := by
  obtain ⟨xs, hl, hp⟩ := hc
  refine ⟨xs ++ [i], by simp [hl], ?_⟩
  apply List.pairwise_append.mpr
  refine ⟨hp, List.pairwise_singleton _ _, ?_⟩
  intro x hx y hy
  simp at hy
  subst y
  rcases List.mem_append.mp hx with hx | hx
  · have hh := (List.pairwise_append.mp hp).2.2 x hx i (by simp)
    exact rel_trans p d hh hij
  · simp at hx
    subst x
    exact hij

theorem bounded_max (P : Nat → Prop) (b : Nat) (h0 : P 0) :
    ∃ a : Nat, a ≤ b ∧ P a ∧ ∀ x ≤ b, P x → x ≤ a := by
  induction b with
  | zero => exact ⟨0, by omega, h0, by omega⟩
  | succ b ih =>
    classical
    by_cases h : P (b+1)
    · exact ⟨b+1, by omega, h, by omega⟩
    · obtain ⟨a, hab, ha, hmax⟩ := ih
      refine ⟨a, by omega, ha, ?_⟩
      intro x hx hpx
      have hx' : x ≤ b := by
        apply Classical.byContradiction
        intro hn
        have : x = b+1 := by omega
        subst x
        contradiction
      exact hmax x hx' hpx

theorem bounded_chain {n L : Nat} (p : Fin n → Nat) (d : Bool) (hL : 2 ≤ L)
    (hn : ¬ ∃ xs : List (Fin n), xs.length = L ∧ xs.Pairwise (rel p d))
    {i : Fin n} {l : Nat} (hc : endChain p d i l) : l ≤ L-2 := by
  obtain ⟨xs, hl, hp⟩ := hc
  apply Classical.byContradiction
  intro h
  have hlen : L ≤ (xs ++ [i]).length := by simp [hl]; omega
  apply hn
  refine ⟨(xs ++ [i]).take L, ?_, hp.take⟩
  rw [List.length_take, Nat.min_eq_left hlen]

noncomputable def rank {n L : Nat} (p : Fin n → Nat) (d : Bool) (i : Fin n) : Nat :=
  Classical.choose (bounded_max (endChain p d i) (L-2)
    ⟨[], rfl, by simp⟩)

theorem rank_spec {n L : Nat} (p : Fin n → Nat) (d : Bool) (i : Fin n) :
    rank (L:=L) p d i ≤ L-2 ∧ endChain p d i (rank (L:=L) p d i) ∧
      ∀ x ≤ L-2, endChain p d i x → x ≤ rank (L:=L) p d i := by
  unfold rank
  exact Classical.choose_spec (bounded_max (endChain p d i) (L-2) ⟨[], rfl, by simp⟩)

theorem rank_grows {n L : Nat} (p : Fin n → Nat) (d : Bool) (hL : 2 ≤ L)
    (hn : ¬ ∃ xs : List (Fin n), xs.length = L ∧ xs.Pairwise (rel p d))
    {i j : Fin n} (hij : rel p d i j) : rank (L:=L) p d i < rank (L:=L) p d j := by
  have hc := chain_extend p d (rank_spec (L:=L) p d i).2.1 hij
  have hb := bounded_chain p d hL hn hc
  have hh := (rank_spec (L:=L) p d j).2.2 _ hb hc
  omega

theorem pigeonhole {n b : Nat} (f : Fin n → Nat) (hinj : ∀ i j, f i = f j → i = j)
    (hbound : ∀ i, f i < b) : n ≤ b := by
  have hnd : ((List.finRange n).map f).Nodup := by
    rw [List.Nodup, List.pairwise_map]
    exact (List.nodup_finRange n).imp (fun hneq heq => hneq (hinj _ _ heq))
  have hs : (List.finRange n).map f ⊆ List.range b := by
    intro x hx
    obtain ⟨i, _, heq⟩ := List.mem_map.mp hx
    subst x
    exact List.mem_range.mpr (hbound i)
  have := hnd.length_le_of_subset hs
  simpa using this

theorem paircode_inj {b a c a' c' : Nat} (hc : c < b) (hc' : c' < b)
    (h : a*b+c = a'*b+c') : a = a' ∧ c = c' := by
  have hh := congrArg (fun x => x%b) h
  have hm (x y : Nat) (hy : y < b) : (x*b+y)%b=y := by
    rw [Nat.add_mod (x*b) y b, Nat.mul_mod_left, Nat.zero_add,
      Nat.mod_eq_of_lt hy, Nat.mod_eq_of_lt hy]
  rw [hm a c hc, hm a' c' hc'] at hh
  subst c'
  have he : a*b = a'*b := by omega
  exact ⟨Nat.mul_right_cancel (by omega) he, rfl⟩

theorem erdos_szekeres {n L : Nat} (p : Fin n → Nat) (hL : 2 ≤ L)
    (hinj : ∀ i j, p i = p j → i = j) (hn : (L-1)*(L-1) < n) :
    ∃ xs : List (Fin n), xs.length = L ∧ (xs.Pairwise (rel p true) ∨ xs.Pairwise (rel p false)) := by
  classical
  apply Classical.byContradiction
  intro h
  have hinc : ¬ ∃ xs : List (Fin n), xs.length = L ∧ xs.Pairwise (rel p true) := by
    rintro ⟨xs, hl, hp⟩
    exact h ⟨xs, hl, Or.inl hp⟩
  have hdec : ¬ ∃ xs : List (Fin n), xs.length = L ∧ xs.Pairwise (rel p false) := by
    rintro ⟨xs, hl, hp⟩
    exact h ⟨xs, hl, Or.inr hp⟩
  let b := L-1
  let u := rank (L:=L) p true
  let v := rank (L:=L) p false
  have hu (i : Fin n) : u i < b := by
    have := (rank_spec (L:=L) p true i).1
    dsimp [u,b]; omega
  have hv (i : Fin n) : v i < b := by
    have := (rank_spec (L:=L) p false i).1
    dsimp [v,b]; omega
  let f (i : Fin n) := u i * b + v i
  have hsep (i j : Fin n) (hij : i.val < j.val) : u i ≠ u j ∨ v i ≠ v j := by
    rcases Nat.lt_trichotomy (p i) (p j) with hh | hh | hh
    · left
      have hg := rank_grows p true hL hinc (i:=i) (j:=j) ⟨hij, hh⟩
      exact Nat.ne_of_lt hg
    · have he := hinj i j hh
      subst j
      omega
    · right
      have hg := rank_grows p false hL hdec (i:=i) (j:=j) ⟨hij, hh⟩
      exact Nat.ne_of_lt hg
  have hf (i j : Fin n) (he : f i = f j) : i = j := by
    have hp := paircode_inj (hv i) (hv j) he
    rcases Nat.lt_trichotomy i.val j.val with hij | hij | hij
    · rcases hsep i j hij with hne | hne
      · exact False.elim (hne hp.1)
      · exact False.elim (hne hp.2)
    · exact Fin.ext hij
    · rcases hsep j i hij with hne | hne
      · exact False.elim (hne hp.1.symm)
      · exact False.elim (hne hp.2.symm)
  have hbound (i : Fin n) : f i < b*b := by
    have h1 := Nat.mul_le_mul_right b (show u i+1 ≤ b by have := hu i; omega)
    rw [Nat.add_mul, Nat.one_mul] at h1
    dsimp [f]
    have := hv i
    omega
  have hh := pigeonhole f hf hbound
  exact (Nat.not_le_of_lt hn) hh

#print axioms erdos_szekeres
end Monotone106

namespace Cover106

/-- Ordered selections without replacement. Their multiplicity as ordered
    lists is convenient: the ratio of counts equals the subset ratio. -/
def tuples [DecidableEq α] : Nat → List α → List (List α)
  | 0, _ => [[]]
  | k+1, xs => xs.flatMap (fun x => (tuples k (xs.erase x)).map (x :: ·))

def falling (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => n * falling (n-1) k

theorem sum_const_length (xs : List α) (f : α → Nat) (a : Nat)
    (h : ∀ x ∈ xs, f x = a) : (xs.map f).sum = xs.length * a := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    rw [h x (by simp), ih (fun y hy => h y (by simp [hy])), Nat.add_mul, Nat.one_mul]
    omega

theorem tuples_length [DecidableEq α] (k : Nat) (xs : List α) :
    (tuples k xs).length = falling xs.length k := by
  induction k generalizing xs with
  | zero => rfl
  | succ k ih =>
    simp only [tuples, List.length_flatMap, List.length_map, falling]
    apply sum_const_length
    intro x hx
    rw [ih, List.length_erase_of_mem hx]

theorem mem_tuples [DecidableEq α] (k : Nat) (xs ys : List α) (hxs : xs.Nodup) :
    ys ∈ tuples k xs ↔ ys.length = k ∧ ys.Nodup ∧ ∀ y ∈ ys, y ∈ xs := by
  induction k generalizing xs ys with
  | zero =>
    cases ys <;> simp [tuples]
  | succ k ih =>
    cases ys with
    | nil => simp [tuples]
    | cons y ys =>
      simp only [tuples, List.mem_flatMap, List.mem_map, List.cons.injEq, List.length_cons,
        Nat.add_right_cancel_iff, List.nodup_cons, List.mem_cons]
      constructor
      · rintro ⟨x, hx, zs, hz, heq, heq2⟩
        subst x
        subst zs
        obtain ⟨hl, hn, hm⟩ := (ih (xs.erase y) ys (hxs.erase y)).mp hz
        refine ⟨hl, ⟨?_, hn⟩, ?_⟩
        · intro hy
          have hh := hm y hy
          exact (List.Nodup.not_mem_erase hxs) hh
        · intro z hz
          rcases hz with rfl | hz
          · exact hx
          · exact List.mem_of_mem_erase (hm z hz)
      · rintro ⟨hl, ⟨hyn, hynodup⟩, hm⟩
        refine ⟨y, hm y (Or.inl rfl), ys, ?_, rfl, rfl⟩
        apply (ih (xs.erase y) ys (hxs.erase y)).mpr
        refine ⟨hl, hynodup, ?_⟩
        intro z hz
        exact (List.mem_erase_of_ne (show z ≠ y by intro h; subst z; contradiction)).mpr (hm z (Or.inr hz))

theorem flatMap_nodup (xs : List α) (f : α → List β)
    (h₁ : ∀ x ∈ xs, (f x).Nodup)
    (h₂ : xs.Pairwise (fun x y => ∀ z ∈ f x, z ∉ f y)) :
    (xs.flatMap f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.flatMap_cons, List.nodup_append]
    obtain ⟨hxy, hp⟩ := List.pairwise_cons.mp h₂
    refine ⟨h₁ x (by simp), ih (fun y hy => h₁ y (by simp [hy])) hp, ?_⟩
    intro z hz w hw he
    subst w
    obtain ⟨y, hy, hz'⟩ := List.mem_flatMap.mp hw
    exact hxy y hy z hz hz'

theorem tuples_nodup [DecidableEq α] (k : Nat) (xs : List α) (hxs : xs.Nodup) :
    (tuples k xs).Nodup := by
  induction k generalizing xs with
  | zero => simp [tuples]
  | succ k ih =>
    rw [tuples]
    apply flatMap_nodup
    · intro x hx
      rw [List.Nodup, List.pairwise_map]
      exact (ih (xs.erase x) (hxs.erase x)).imp (fun hn he => hn (List.cons.inj he).2)
    · apply hxs.imp
      intro x y hxy z hx hy
      obtain ⟨u, _, hu⟩ := List.mem_map.mp hx
      obtain ⟨v, _, hv⟩ := List.mem_map.mp hy
      have hh := hu.trans hv.symm
      exact hxy (List.cons.inj hh).1

/-- Boolean membership-based coverage of a target by an edge. -/
def covers [DecidableEq α] (e t : List α) : Bool := e.all (fun v => t.contains v)

theorem covers_iff [DecidableEq α] (e t : List α) : covers e t = true ↔ ∀ v ∈ e, v ∈ t := by
  simp [covers]

theorem target_degree [DecidableEq α] (k L : Nat) (vs t : List α)
    (hvs : vs.Nodup) (ht : t ∈ tuples L vs) :
    falling L k ≤ ((tuples k vs).filter (fun e => covers e t)).length := by
  obtain ⟨hlen, hnd, hsub⟩ := (mem_tuples L vs t hvs).mp ht
  have hs : tuples k t ⊆ (tuples k vs).filter (fun e => covers e t) := by
    intro e he
    obtain ⟨helen, hend, hesub⟩ := (mem_tuples k t e hnd).mp he
    apply List.mem_filter.mpr
    exact ⟨(mem_tuples k vs e hvs).mpr ⟨helen, hend, fun x hx => hsub x (hesub x hx)⟩,
      (covers_iff e t).mpr hesub⟩
  have hh := (tuples_nodup k t hnd).length_le_of_subset hs
  rwa [tuples_length, hlen] at hh

/-- Double-counting finite Boolean incidences, with no probabilistic axioms. -/
def degree (C : α → β → Bool) (ts : List β) (e : α) : Nat :=
  (ts.filter (C e)).length

theorem sum_add (xs : List α) (f g : α → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons]; rw [ih]; omega

theorem sum_mono (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x ≤ g x) : (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons]
    exact Nat.add_le_add (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

theorem sum_indicators (C : α → β → Bool) (es : List α) (t : β) :
    (es.map (fun e => if C e t then 1 else 0)).sum =
      (es.filter (fun e => C e t)).length := by
  induction es with
  | nil => simp
  | cons e es ih =>
    cases h : C e t <;> simp [h,ih,Nat.add_comm]

theorem degree_cons (C : α → β → Bool) (t : β) (ts : List β) (e : α) :
    degree C (t::ts) e = (if C e t then 1 else 0) + degree C ts e := by
  cases h : C e t <;> simp [degree,h,Nat.add_comm]

theorem double_count (C : α → β → Bool) (es : List α) (ts : List β) :
    (es.map (degree C ts)).sum =
      (ts.map (fun t => (es.filter (fun e => C e t)).length)).sum := by
  induction ts with
  | nil =>
    simp only [List.map_nil,List.sum_nil]
    have h := sum_const_length es (degree C []) 0 (fun _ _ => rfl)
    simpa using h
  | cons t ts ih =>
    simp only [List.map_cons,List.sum_cons]
    have hmap : es.map (degree C (t::ts)) =
        es.map (fun e => (if C e t then 1 else 0) + degree C ts e) := by
      apply List.map_congr_left
      intro e _
      exact degree_cons C t ts e
    rw [hmap,sum_add,sum_indicators,ih]

theorem filter_complement (p : α → Bool) (xs : List α) :
    (xs.filter p).length + (xs.filter (fun x => !p x)).length = xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    cases h : p x <;> simp [h] <;> omega

theorem best_degree (C : α → β → Bool) (es : List α) (ts : List β)
    (hne : es ≠ []) (c : Nat)
    (h : ∀ t ∈ ts, c ≤ (es.filter (fun e => C e t)).length) :
    ∃ e ∈ es, c*ts.length ≤ es.length * degree C ts e := by
  have hd := double_count C es ts
  have hsum := sum_mono ts (fun _ => c) (fun t => (es.filter (fun e => C e t)).length) h
  rw [sum_const_length ts (fun _ => c) c (by simp),← hd] at hsum
  let e := es.maxOn (degree C ts) hne
  have he : e ∈ es := List.maxOn_mem
  have hmax := sum_mono es (degree C ts) (fun _ => degree C ts e)
    (fun x hx => List.le_apply_maxOn_of_mem hx)
  rw [sum_const_length es (fun _ => degree C ts e) (degree C ts e) (by simp)] at hmax
  refine ⟨e,he,?_⟩
  rw [Nat.mul_comm c ts.length]
  omega

/-- A batch of s greedy choices. left contains exactly targets not covered
    by any selected edge, and satisfies a rational decay inequality. -/
theorem greedy_batch (C : α → β → Bool) (es : List α) (ts : List β)
    (hne : es ≠ []) (c : Nat)
    (h : ∀ t ∈ ts, c ≤ (es.filter (fun e => C e t)).length) (s : Nat) :
    ∃ chosen : List α, ∃ left : List β,
      chosen.length = s ∧ chosen ⊆ es ∧ left ⊆ ts ∧
      (∀ t, t ∈ left ↔ t ∈ ts ∧ ∀ e ∈ chosen, C e t = false) ∧
      (es.length + s*c)*left.length ≤ es.length*ts.length := by
  induction s generalizing ts with
  | zero =>
    refine ⟨[],ts,by simp,by simp,fun _ h => h,?_,by simp⟩
    simp
  | succ s ih =>
    obtain ⟨e,he,hbest⟩ := best_degree C es ts hne c h
    let rem := ts.filter (fun t => !C e t)
    have hr : rem ⊆ ts := by
      intro t ht
      exact (List.mem_filter.mp ht).1
    obtain ⟨ch,left,hclen,hcs,hls,hiff,hbound⟩ :=
      ih rem (fun t ht => h t (hr ht))
    refine ⟨e::ch,left,by simp [hclen],?_,?_,?_,?_⟩
    · intro a ha
      rcases List.mem_cons.mp ha with rfl | ha
      · exact he
      · exact hcs ha
    · intro t ht; exact hr (hls ht)
    · intro t
      rw [hiff]
      simp only [rem,List.mem_filter,List.mem_cons]
      constructor
      · rintro ⟨⟨ht,hct⟩,hall⟩
        exact ⟨ht,fun a ha => by rcases ha with rfl | ha; simpa using hct; exact hall a ha⟩
      · rintro ⟨ht,hall⟩
        exact ⟨⟨ht,by simpa using hall e (Or.inl rfl)⟩,fun a ha => hall a (Or.inr ha)⟩
    · have hcomp := filter_complement (C e) ts
      change degree C ts e + rem.length = ts.length at hcomp
      have hm := Nat.mul_le_mul_left c (List.length_filter_le (fun t => !C e t) ts)
      have hleft : left.length ≤ rem.length := by
        -- left is generated by filters, and ts may be assumed duplicate-free
        -- only if needed. Derive length directly from the batch inequality.
        have hle : es.length * left.length ≤ es.length * rem.length := by
          calc
            es.length*left.length ≤ (es.length+s*c)*left.length := Nat.mul_le_mul_right _ (by omega)
            _ ≤ es.length*rem.length := hbound
        exact Nat.le_of_mul_le_mul_left hle (List.length_pos_iff.mpr hne)
      have hl := Nat.mul_le_mul_left c hleft
      have hsplit : es.length * (degree C ts e + rem.length) = es.length * ts.length := by rw [hcomp]
      rw [Nat.mul_add] at hsplit
      rw [Nat.add_mul] at hbound
      have hcm : c * rem.length ≤ es.length * degree C ts e := Nat.le_trans hm hbest
      have hcl : c * left.length ≤ es.length * degree C ts e := Nat.le_trans hl hcm
      rw [Nat.succ_mul, ← Nat.add_assoc, Nat.add_mul, Nat.add_mul] 
      omega

theorem greedy_halving (C : α → β → Bool) (es : List α) (ts : List β)
    (hne : es ≠ []) (c s : Nat) (hs : es.length ≤ s*c)
    (h : ∀ t ∈ ts, c ≤ (es.filter (fun e => C e t)).length) (b : Nat) :
    ∃ chosen : List α, ∃ left : List β,
      chosen.length = b*s ∧ chosen ⊆ es ∧ left ⊆ ts ∧
      (∀ t, t ∈ left ↔ t ∈ ts ∧ ∀ e ∈ chosen, C e t = false) ∧
      2^b*left.length ≤ ts.length := by
  induction b generalizing ts with
  | zero =>
    refine ⟨[],ts,by simp,by simp,fun _ h => h,?_,by simp⟩
    simp
  | succ b ih =>
    obtain ⟨ch,rem,hclen,hcs,hrs,hriff,hrbound⟩ := greedy_batch C es ts hne c h s
    obtain ⟨ch',left,hclen',hcs',hls,hliff,hlbound⟩ :=
      ih rem (fun t ht => h t (hrs ht))
    refine ⟨ch ++ ch',left,?_,?_,?_,?_,?_⟩
    · rw [List.length_append,hclen,hclen',Nat.succ_mul,Nat.add_comm]
    · intro a ha
      rcases List.mem_append.mp ha with ha | ha
      · exact hcs ha
      · exact hcs' ha
    · intro t ht; exact hrs (hls ht)
    · intro t
      rw [hliff,hriff]
      constructor
      · rintro ⟨⟨ht,hch⟩,hch'⟩
        exact ⟨ht,fun e he => by rcases List.mem_append.mp he with he | he; exact hch e he; exact hch' e he⟩
      · rintro ⟨ht,hall⟩
        exact ⟨⟨ht,fun e he => hall e (List.mem_append_left _ he)⟩,
          fun e he => hall e (List.mem_append_right _ he)⟩
    · have h2 : (es.length+es.length)*rem.length ≤ es.length*ts.length :=
        Nat.le_trans (Nat.mul_le_mul_right _ (Nat.add_le_add_left hs _)) hrbound
      have hm : es.length * (2*rem.length) ≤ es.length*ts.length := by
        rw [Nat.add_mul] at h2
        rw [Nat.mul_comm 2 rem.length, ← Nat.mul_assoc,Nat.mul_comm (es.length*rem.length) 2,Nat.two_mul]
        simpa [Nat.mul_comm es.length rem.length] using h2
      have hr := Nat.le_of_mul_le_mul_left hm (List.length_pos_iff.mpr hne)
      have hlast := Nat.mul_le_mul_left 2 hlbound
      rw [Nat.pow_succ, Nat.mul_comm (2^b) 2, Nat.mul_assoc]
      exact Nat.le_trans hlast hr

theorem greedy_cover (C : α → β → Bool) (es : List α) (ts : List β)
    (hne : es ≠ []) (c s b : Nat) (hs : es.length ≤ s*c)
    (h : ∀ t ∈ ts, c ≤ (es.filter (fun e => C e t)).length)
    (hb : ts.length < 2^b) :
    ∃ chosen : List α, chosen.length = b*s ∧ chosen ⊆ es ∧
      ∀ t ∈ ts, ∃ e ∈ chosen, C e t = true := by
  obtain ⟨ch,left,hclen,hcs,hls,hiff,hbound⟩ := greedy_halving C es ts hne c s hs h b
  refine ⟨ch,hclen,hcs,?_⟩
  have hnil : left = [] := by
    by_cases h : left = []
    · exact h
    · have hp : 1 ≤ left.length := List.length_pos_iff.mpr h
      have hh := Nat.mul_le_mul_left (2^b) hp
      simp at hh
      omega
  intro t ht
  apply Classical.byContradiction
  intro hneg
  have hfalse : ∀ e ∈ ch, C e t = false := by
    intro e he
    cases hval : C e t with
    | false => rfl
    | true => exact False.elim (hneg ⟨e,he,hval⟩)
  have hh := (hiff t).mpr ⟨ht,hfalse⟩
  simp [hnil] at hh

/-- Finite covering design by greedy incidence selection. The target list
    consists of all ordered L-tuples without replacement. -/
theorem cover_design [DecidableEq α] (vs : List α) (k L s b : Nat)
    (hvs : vs.Nodup) (hpos : 0 < falling vs.length k)
    (hs : falling vs.length k ≤ s*falling L k)
    (hb : falling vs.length L < 2^b) :
    ∃ H : List (List α), H.length = b*s ∧
      (∀ e ∈ H, e.length = k ∧ e.Nodup ∧ ∀ x ∈ e, x ∈ vs) ∧
      ∀ t : List α, t.length = L → t.Nodup → (∀ x ∈ t, x ∈ vs) →
        ∃ e ∈ H, ∀ x ∈ e, x ∈ t := by
  have hne : tuples k vs ≠ [] := by
    apply List.length_pos_iff.mp
    simpa [tuples_length] using hpos
  obtain ⟨H,hl,hsub,hcover⟩ := greedy_cover covers (tuples k vs) (tuples L vs) hne
    (falling L k) s b (by simpa [tuples_length] using hs)
    (fun t ht => target_degree k L vs t hvs ht) (by simpa [tuples_length] using hb)
  refine ⟨H,hl,fun e he => (mem_tuples k vs e hvs).mp (hsub he),?_⟩
  intro t ht hnd hmem
  obtain ⟨e,he,hct⟩ := hcover t ((mem_tuples L vs t hvs).mpr ⟨ht,hnd,hmem⟩)
  exact ⟨e,he,(covers_iff e t).mp hct⟩

#print axioms target_degree
#print axioms greedy_batch
#print axioms greedy_cover
#print axioms cover_design
end Cover106

namespace StrongES106
open Monotone106 Cover106

/-- a enumerates the vertices in first-order order; b is the rank
    function for the second order. The definition compares every pair in
    a chosen edge, without depending on the storage order of that edge. -/
def Good {n : Nat} (e : List (Fin n)) (a : Fin n → Fin n) (b : Fin n → Nat) : Prop :=
  (∀ i j : Fin n, a i ∈ e → a j ∈ e → i.val < j.val → b (a i) < b (a j)) ∨
  (∀ i j : Fin n, a i ∈ e → a j ∈ e → i.val < j.val → b (a j) < b (a i))

def Strong {n : Nat} (H : List (List (Fin n))) : Prop :=
  ∀ (a : Fin n → Fin n) (b : Fin n → Nat),
    (∀ i j, a i = a j → i = j) → (∀ i j, b i = b j → i = j) →
      ∃ e ∈ H, Good e a b

/-- A canonical edge representation is a sorted list without repeats.
    Distinct canonical lists are distinct vertex subsets. -/
def canonical {n : Nat} (e : List (Fin n)) : List (Fin n) :=
  e.mergeSort (fun x y => decide (x.val ≤ y.val))

def SimpleUniform {n : Nat} (k : Nat) (H : List (List (Fin n))) : Prop :=
  H.Nodup ∧ ∀ e ∈ H, e.length = k ∧ e.Nodup ∧ e.Pairwise (fun x y => x.val ≤ y.val)

theorem canonical_sorted {n : Nat} (e : List (Fin n)) :
    (canonical e).Pairwise (fun x y => x.val ≤ y.val) := by
  have h := List.pairwise_mergeSort (le:=fun (x y : Fin n) => decide (x.val ≤ y.val))
    (fun x y z hxy hyz => by simp at *; omega)
    (fun x y => by simp; omega) e
  simpa [canonical] using h

theorem canonical_support_unique {n : Nat} (e f : List (Fin n))
    (he : e.Nodup) (hf : f.Nodup)
    (hse : e.Pairwise (fun x y => x.val ≤ y.val))
    (hsf : f.Pairwise (fun x y => x.val ≤ y.val))
    (hmem : ∀ x, x ∈ e ↔ x ∈ f) : e = f := by
  have hp := (List.perm_ext_iff_of_nodup he hf).mpr hmem
  exact List.Perm.eq_of_pairwise (fun x y _ _ hxy hyx => Fin.ext (by omega)) hse hsf hp

def unique [DecidableEq α] : List α → List α
  | [] => []
  | x::xs => let ys := unique xs; if x ∈ ys then ys else x::ys

theorem mem_unique [DecidableEq α] (xs : List α) (x : α) : x ∈ unique xs ↔ x ∈ xs := by
  induction xs with
  | nil => simp [unique]
  | cons y ys ih =>
    simp only [unique]
    split
    · rename_i h
      rw [ih,List.mem_cons]
      constructor
      · exact Or.inr
      · rintro (he | h')
        · exact ih.mp (he ▸ h)
        · exact h'
    · simp [ih]

theorem unique_nodup [DecidableEq α] (xs : List α) : (unique xs).Nodup := by
  induction xs with
  | nil => simp [unique]
  | cons x xs ih => simp only [unique]; split <;> simp_all

theorem unique_length [DecidableEq α] (xs : List α) : (unique xs).length ≤ xs.length := by
  induction xs with
  | nil => simp [unique]
  | cons x xs ih =>
    simp only [unique,List.length_cons]
    split
    · omega
    · simp only [List.length_cons]; omega

theorem good_support {n : Nat} (e f : List (Fin n)) (a : Fin n → Fin n) (b : Fin n → Nat)
    (hs : ∀ x, x ∈ e ↔ x ∈ f) : Good e a b ↔ Good f a b := by
  unfold Good
  simp only [hs]

theorem canonicalize {n k : Nat} (H : List (List (Fin n)))
    (h : ∀ e ∈ H, e.length = k ∧ e.Nodup) (hst : Strong H) :
    ∃ G : List (List (Fin n)), G.length ≤ H.length ∧ SimpleUniform k G ∧ Strong G := by
  let G := unique (H.map canonical)
  refine ⟨G,?_,?_,?_⟩
  · have hh := unique_length (H.map canonical)
    simpa [G] using hh
  · refine ⟨unique_nodup _,?_⟩
    intro f hf
    obtain ⟨e,he,rfl⟩ := List.mem_map.mp ((mem_unique _ _).mp hf)
    have hp := List.mergeSort_perm e (fun x y : Fin n => decide (x.val ≤ y.val))
    obtain ⟨hlen,hnd⟩ := h e he
    exact ⟨hp.length_eq.trans hlen,hp.symm.nodup hnd,canonical_sorted e⟩
  · intro a b ha hb
    obtain ⟨e,he,hgood⟩ := hst a b ha hb
    refine ⟨canonical e,(mem_unique _ _).mpr (List.mem_map.mpr ⟨e,he,rfl⟩),?_⟩
    apply (good_support e (canonical e) a b (fun x => List.mem_mergeSort.symm)).mp hgood

theorem ordered_pair {n : Nat} (R : Fin n → Fin n → Prop)
    (hR : ∀ x y, R x y → x.val < y.val) (xs : List (Fin n)) (hp : xs.Pairwise R)
    (i j : Fin n) (hi : i ∈ xs) (hj : j ∈ xs) (hij : i.val < j.val) : R i j := by
  induction xs with
  | nil => simp at hi
  | cons x xs ih =>
    obtain ⟨hx,hp'⟩ := List.pairwise_cons.mp hp
    rcases List.mem_cons.mp hi with hiEq | hiTail
    · subst i
      rcases List.mem_cons.mp hj with hjEq | hjTail
      · subst j; omega
      · exact hx _ hjTail
    · rcases List.mem_cons.mp hj with hjEq | hjTail
      · subst j
        have := hR x i (hx i hiTail)
        omega
      · exact ih hp' hiTail hjTail

theorem good_from_chain {n : Nat} (xs : List (Fin n)) (e : List (Fin n))
    (a : Fin n → Fin n) (b : Fin n → Nat)
    (ha : ∀ i j, a i = a j → i = j)
    (hsub : ∀ x ∈ e, x ∈ xs.map a)
    (hd : Bool) (hc : xs.Pairwise (rel (fun i => b (a i)) hd)) :
    Good e a b := by
  have hmem (i : Fin n) (hi : a i ∈ e) : i ∈ xs := by
    obtain ⟨j,hj,hij⟩ := List.mem_map.mp (hsub _ hi)
    have he := ha j i hij
    simpa [he] using hj
  have hpair (i j : Fin n) (hi : a i ∈ e) (hj : a j ∈ e) (hij : i.val < j.val) :=
    ordered_pair (rel (fun i => b (a i)) hd) (fun _ _ h => h.1) xs hc i j (hmem i hi) (hmem j hj) hij
  cases hd
  · right; intro i j hi hj hij; exact (hpair i j hi hj hij).2
  · left; intro i j hi hj hij; exact (hpair i j hi hj hij).2

theorem strong_of_cover {n L : Nat} (H : List (List (Fin n)))
    (hL : 2 ≤ L) (hn : (L-1)*(L-1) < n)
    (hcover : ∀ t : List (Fin n), t.length = L → t.Nodup → ∃ e ∈ H, ∀ x ∈ e, x ∈ t) :
    Strong H := by
  intro a b ha hb
  obtain ⟨xs,hl,hmon⟩ := erdos_szekeres (fun i => b (a i)) hL
    (fun i j he => ha i j (hb _ _ he)) hn
  have hnd : xs.Nodup := by
    rcases hmon with hp | hp
    · exact hp.imp (fun hh he => by subst he; exact Nat.lt_irrefl _ hh.1)
    · exact hp.imp (fun hh he => by subst he; exact Nat.lt_irrefl _ hh.1)
  have hnd' : (xs.map a).Nodup := by
    rw [List.Nodup,List.pairwise_map]
    exact hnd.imp (fun hneq he => hneq (ha _ _ he))
  obtain ⟨e,he,hsub⟩ := hcover (xs.map a) (by simp [hl]) hnd'
  refine ⟨e,he,?_⟩
  rcases hmon with hp | hp
  · exact good_from_chain xs e a b ha hsub true hp
  · exact good_from_chain xs e a b ha hsub false hp

theorem strong_design (n k L s b : Nat) (hL : 2 ≤ L) (hn : (L-1)*(L-1) < n)
    (hpos : 0 < falling n k) (hs : falling n k ≤ s*falling L k)
    (hb : falling n L < 2^b) :
    ∃ G : List (List (Fin n)), G.length ≤ b*s ∧ SimpleUniform k G ∧ Strong G := by
  obtain ⟨H,hl,hvalid,hcov⟩ := cover_design (List.finRange n) k L s b
    (List.nodup_finRange n) (by simpa using hpos) (by simpa using hs) (by simpa using hb)
  have hst : Strong H := strong_of_cover H hL hn
    (fun t ht hd => hcov t ht hd (fun x _ => List.mem_finRange x))
  obtain ⟨G,hG,huni,hstrong⟩ := canonicalize H (fun e he => ⟨(hvalid e he).1,(hvalid e he).2.1⟩) hst
  exact ⟨G,hl ▸ hG,huni,hstrong⟩

/-- A direct order semantics in terms of two injective rank functions.
    No choice of a first-order enumeration appears in this statement. -/
def StrongRanks {n : Nat} (H : List (List (Fin n))) : Prop :=
  ∀ (a b : Fin n → Nat), (∀ x y, a x = a y → x = y) →
    (∀ x y, b x = b y → x = y) → ∃ e ∈ H,
    (∀ x y : Fin n, x ∈ e → y ∈ e → a x < a y → b x < b y) ∨
    (∀ x y : Fin n, x ∈ e → y ∈ e → a x < a y → b y < b x)

theorem strong_ranks {n : Nat} (H : List (List (Fin n))) (h : Strong H) : StrongRanks H := by
  intro a b _ha hb
  let vs := (List.finRange n).mergeSort (fun x y => decide (a x ≤ a y))
  have hv : vs.length = n := by simp [vs]
  have hperm : vs.Perm (List.finRange n) := List.mergeSort_perm _ _
  have hnd := hperm.symm.nodup (List.nodup_finRange n)
  have hsort : vs.Pairwise (fun x y => a x ≤ a y) := by
    have hh := List.pairwise_mergeSort (le:=fun (x y : Fin n) => decide (a x ≤ a y))
      (fun x y z hxy hyz => by simp at *; omega)
      (fun x y => by simp; omega) (List.finRange n)
    simpa [vs] using hh
  let f (i : Fin n) := vs[i.val]'(by rw [hv]; exact i.isLt)
  have hf (i j : Fin n) (he : f i = f j) : i = j := by
    apply Fin.ext
    exact (hnd.getElem_inj).mp he
  have hsur (x : Fin n) : ∃ i : Fin n, f i = x := by
    have hm : x ∈ vs := hperm.mem_iff.mpr (List.mem_finRange x)
    obtain ⟨i,hi,he⟩ := List.getElem_of_mem hm
    exact ⟨⟨i,by rwa [hv] at hi⟩,he⟩
  have hle (i j : Fin n) (hij : i.val < j.val) : a (f i) ≤ a (f j) := by
    apply hsort.rel_getElem_of_lt _ _ hij
  have hlt (i j : Fin n) (hij : a (f i) < a (f j)) : i.val < j.val := by
    rcases Nat.lt_trichotomy i.val j.val with hh | hh | hh
    · exact hh
    · have he := Fin.ext hh
      subst j
      omega
    · have := hle j i hh
      omega
  obtain ⟨e,he,hg⟩ := h f b hf hb
  refine ⟨e,he,?_⟩
  rcases hg with hi | hd
  · left
    intro x y hx hy hxy
    obtain ⟨i,rfl⟩ := hsur x
    obtain ⟨j,rfl⟩ := hsur y
    exact hi i j hx hy (hlt i j hxy)
  · right
    intro x y hx hy hxy
    obtain ⟨i,rfl⟩ := hsur x
    obtain ⟨j,rfl⟩ := hsur y
    exact hd i j hx hy (hlt i j hxy)

-- Binomial coefficient in its exact falling-factorial quotient form.
def binom (n k : Nat) : Nat := falling n k / falling k k

def batchSize (n L k : Nat) : Nat := (falling n k + falling L k - 1) / falling L k

set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
set_option exponentiation.threshold 1000

theorem witness52 : ∃ G : List (List (Fin 3845)),
    G.length < binom ((52-1)^2+1) 52 ∧ SimpleUniform 52 G ∧ Strong G := by
  obtain ⟨G,hlen,huni,hstrong⟩ := strong_design 3845 52 63 (batchSize 3845 63 52) 750
    (by decide) (by decide) (by decide) (by decide) (by decide)
  have hnum : 750 * batchSize 3845 63 52 < binom ((52-1)^2+1) 52 := by decide
  exact ⟨G,Nat.lt_of_le_of_lt hlen hnum,huni,hstrong⟩

theorem witness52_ranks : ∃ G : List (List (Fin 3845)),
    G.length < binom ((52-1)^2+1) 52 ∧ SimpleUniform 52 G ∧ StrongRanks G := by
  obtain ⟨G,hnum,huni,hst⟩ := witness52
  exact ⟨G,hnum,huni,strong_ranks G hst⟩

#print axioms witness52_ranks
#print axioms canonical_support_unique
#print axioms strong_of_cover
#print axioms strong_design
#print axioms witness52
end StrongES106
