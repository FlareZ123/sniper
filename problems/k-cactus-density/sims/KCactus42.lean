import Std

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false

namespace KCactus42

variable {V : Type} [BEq V] [LawfulBEq V]

-- All internal-vertex lists of simple paths, with a fuel bound on their length.
-- S is a duplicate-free list of all available vertices, including u and v.
def paths (g : V -> V -> Bool) : Nat -> List V -> V -> V -> List (List V)
  | 0, _, u, v => if g u v then [[]] else []
  | n+1, S, u, v =>
    (if g u v then [[]] else []) ++
      (((S.filter (g u)).erase v).flatMap fun w =>
        (paths g n (S.erase u) w v).map (fun p => w :: p))

def count (g : V -> V -> Bool) (S : List V) (u v : V) : Nat :=
  (paths g S.length S u v).length

-- Literal vertex-connectivity: every induced graph left by < r deletions
-- has a simple path between each distinct pair; the order is >= r+1.
def connected (g : V -> V -> Bool) (r : Nat) (S : List V) : Prop :=
  S.Nodup /\ r + 1 <= S.length /\
  forall T : List V, List.Sublist T S -> S.length - T.length < r ->
    forall u v : V, u ∈ T -> v ∈ T -> u ≠ v -> 0 < count g T u v

def P : Nat -> Nat
  | 0 => 1
  | r+1 => 1 + (r+1) * P r

theorem P_pos (r : Nat) : 0 < P r := by
  cases r <;> simp [P] <;> omega

theorem count_zero_no_neighbors (g : V -> V -> Bool) (S : List V) (u v : V)
    (hv : v ∈ S) (h : forall x, x ∈ S -> g u x = false) : count g S u v = 0 := by
  have hnil : S.filter (g u) = [] := by
    apply List.eq_nil_iff_forall_not_mem.mpr
    intro x hx
    have hx' := List.mem_filter.mp hx
    rw [h x hx'.1] at hx'
    simp at hx'
  unfold count
  cases S.length <;> simp [paths, h v hv, hnil]

theorem length_filter_complement (f : V -> Bool) (S : List V) :
    (S.filter f).length + (S.filter (fun x => !f x)).length = S.length := by
  induction S with
  | nil => simp
  | cons a S ih => cases ha : f a <;> simp [ha] <;> omega

theorem degree_ge (g : V -> V -> Bool) (hloop : forall x, g x x = false)
    {r : Nat} {S : List V} (hc : connected g r S) {u : V} (hu : u ∈ S) :
    r <= (S.filter (g u)).length := by
  rcases hc with ⟨ hn, hs, hconn ⟩
  by_cases hsmall : r <= (S.filter (g u)).length
  · exact hsmall
  · exfalso
    let T := S.filter (fun x => !(g u x))
    have hT : List.Sublist T S := List.filter_sublist
    have hlen : (S.filter (g u)).length + T.length = S.length := length_filter_complement _ _
    have huT : u ∈ T := by simp [T, hu, hloop]
    have ht2 : 2 <= T.length := by omega
    have hnodup : T.Nodup := hn.sublist hT
    have huErase : (T.erase u).length = T.length - 1 := List.length_erase_of_mem huT
    have hex : T.erase u ≠ [] := by
      intro he
      rw [he] at huErase
      simp at huErase
      omega
    obtain ⟨ v, hv ⟩ := List.exists_mem_of_ne_nil _ hex
    have hvT := List.mem_of_mem_erase hv
    have hvu : v ≠ u := (hnodup.mem_erase_iff.mp hv).1
    have hpos := hconn T hT (by omega) u v huT hvT (Ne.symm hvu)
    have hz : count g T u v = 0 := count_zero_no_neighbors g T u v hvT (by
      intro x hx
      have hh := (List.mem_filter.mp hx).2
      simpa using hh)
    omega

theorem connected_erase {g : V -> V -> Bool} {r : Nat} {S : List V}
    (hc : connected g (r+1) S) {u : V} (hu : u ∈ S) :
    connected g r (S.erase u) := by
  rcases hc with ⟨ hn, hs, hconn ⟩
  have he := List.length_erase_of_mem hu
  refine ⟨ hn.erase u, by omega, ?_ ⟩
  intro T hT hd x y hx hy hxy
  have hle := hT.length_le
  exact hconn T (hT.trans List.erase_sublist) (by omega) x y hx hy hxy

theorem length_flatMap_lower {A B : Type} (l : List A) (f : A -> List B) (m : Nat)
    (h : forall a, a ∈ l -> m <= (f a).length) : m * l.length <= (l.flatMap f).length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun x hx => h x (by simp [hx]))
    simp only [List.flatMap_cons, List.length_append, List.length_cons, Nat.mul_succ]
    omega

theorem branch_length (g : V -> V -> Bool) {S : List V} {u v : V}
    (hv : v ∈ S) :
    ((S.filter (g u)).erase v).length + (if g u v then 1 else 0) =
      (S.filter (g u)).length := by
  cases hg : g u v with
  | false =>
    have h : v ∉ S.filter (g u) := by simp [hg]
    simp [hg, List.erase_of_not_mem h]
  | true =>
    have h : v ∈ S.filter (g u) := by simp [hv, hg]
    have hlen := List.length_erase_of_mem h
    have hpos : 0 < (S.filter (g u)).length := List.length_pos_of_mem h
    simp [hg]
    omega

theorem path_lower (g : V -> V -> Bool) (hloop : forall x, g x x = false)
    (r : Nat) (S : List V) (hc : connected g (r+1) S)
    (u v : V) (hu : u ∈ S) (hv : v ∈ S) (huv : u ≠ v) :
    P r <= count g S u v := by
  induction r generalizing S u v with
  | zero =>
    have h := hc.2.2 S (List.Sublist.refl _) (by omega) u v hu hv huv
    unfold P
    omega
  | succ r ih =>
    have hd := degree_ge g hloop hc hu
    have he := List.length_erase_of_mem hu
    have hc' := connected_erase hc hu
    let L := (S.filter (g u)).erase v
    have hbr := branch_length g (u := u) hv
    have hnodup : (S.filter (g u)).Nodup := hc.1.filter _
    have hb : forall w, w ∈ L -> P r <= (paths g (S.length-1) (S.erase u) w v).length := by
      intro w hw
      have hw' := hnodup.mem_erase_iff.mp hw
      have hw'' := List.mem_filter.mp hw'.2
      have hwu : w ≠ u := by
        intro h
        subst w
        rw [hloop] at hw''
        simp at hw''
      have hwE : w ∈ S.erase u := (hc.1.mem_erase_iff).mpr ⟨ hwu, hw''.1 ⟩
      have hvE : v ∈ S.erase u := (hc.1.mem_erase_iff).mpr ⟨ Ne.symm huv, hv ⟩
      have h := ih (S.erase u) hc' w v hwE hvE hw'.1
      simpa [count, he] using h
    have hflat := length_flatMap_lower L
      (fun w => (paths g (S.length-1) (S.erase u) w v).map (fun p => w :: p)) (P r)
      (by intro w hw; simpa using hb w hw)
    have hcount : count g S u v = (if g u v then 1 else 0) +
        (L.flatMap (fun w => (paths g (S.length-1) (S.erase u) w v).map (fun p => w :: p))).length := by
      unfold count
      have hs := hc.2.1
      have hn : S.length ≠ 0 := by omega
      cases hlen : S.length with
      | zero => omega
      | succ n =>
        cases hg : g u v <;> simp [paths, L, hg, Nat.add_comm]
    have hp := P_pos r
    change L.length + (if g u v then 1 else 0) = _ at hbr
    cases hg : g u v with
    | false =>
      simp only [hg, Bool.false_eq_true, if_false, Nat.add_zero, Nat.zero_add] at hbr hcount
      have hm : r+2 <= L.length := by omega
      have hmul := Nat.mul_le_mul_right (P r) hm
      rw [Nat.mul_comm L.length (P r)] at hmul
      have heq : (r+2) * P r = (r+1) * P r + P r := by
        change ((r+1)+1) * P r = _
        rw [Nat.add_mul, Nat.one_mul]
      rw [heq] at hmul
      simp only [P]
      omega
    | true =>
      simp only [hg, if_true] at hbr hcount
      have hm : r+1 <= L.length := by omega
      have hmul := Nat.mul_le_mul_right (P r) hm
      rw [Nat.mul_comm L.length (P r)] at hmul
      simp only [P]
      omega


def Chain (g : V -> V -> Bool) (u v : V) : List V -> Prop
  | [] => g u v = true
  | w :: p => g u w = true /\ Chain g w v p

-- The internal vertices are distinct, avoid both endpoints and belong to S.
def Valid (g : V -> V -> Bool) (S : List V) (u v : V) (p : List V) : Prop :=
  p.Nodup /\ (forall x, x ∈ p -> x ∈ S /\ x ≠ u /\ x ≠ v) /\ Chain g u v p

theorem nil_mem_paths (g : V -> V -> Bool) (n : Nat) (S : List V) (u v : V) :
    [] ∈ paths g n S u v ↔ g u v = true := by
  cases n <;> cases hg : g u v <;> simp [paths, hg]

theorem cons_mem_paths_succ (g : V -> V -> Bool) (n : Nat) (S : List V) (u v w : V) (p : List V) :
    w :: p ∈ paths g (n+1) S u v ↔
      w ∈ (S.filter (g u)).erase v /\ p ∈ paths g n (S.erase u) w v := by
  cases hg : g u v <;> simp [paths, hg, List.mem_flatMap, List.mem_map]

theorem mem_paths_iff (g : V -> V -> Bool) (hloop : forall x, g x x = false)
    (n : Nat) (S : List V) (hn : S.Nodup) (u v : V) (p : List V) :
    p ∈ paths g n S u v ↔ p.length <= n /\ Valid g S u v p := by
  induction n generalizing S u v p with
  | zero =>
    cases p with
    | nil => simp [Valid, Chain, paths]
    | cons w p => cases hg : g u v <;> simp [paths, hg]
  | succ n ih =>
    cases p with
    | nil => simp [nil_mem_paths, Valid, Chain]
    | cons w p =>
      have hnF : (S.filter (g u)).Nodup := hn.filter _
      rw [cons_mem_paths_succ, ih (S.erase u) (hn.erase u) w v p]
      constructor
      · rintro ⟨ hw, hlen, hp ⟩
        have hw' := hnF.mem_erase_iff.mp hw
        have hw'' := List.mem_filter.mp hw'.2
        have hwu : w ≠ u := by
          intro h
          subst w
          rw [hloop] at hw''
          simp at hw''
        rcases hp with ⟨ hnp, hmem, hchain ⟩
        refine ⟨ by simp; omega, ?_, ?_, ?_ ⟩
        · exact List.nodup_cons.mpr ⟨ (fun hx => (hmem w hx).2.1 rfl), hnp ⟩
        · intro x hx
          rcases List.mem_cons.mp hx with hx | hx
          · subst x
            exact ⟨ hw''.1, hwu, hw'.1 ⟩
          · have h := hmem x hx
            have h' := hn.mem_erase_iff.mp h.1
            exact ⟨ h'.2, h'.1, h.2.2 ⟩
        · exact ⟨ hw''.2, hchain ⟩
      · rintro ⟨ hlen, hnp, hmem, hchain ⟩
        have hw := hmem w (by simp)
        have hn' := List.nodup_cons.mp hnp
        have hchain' : g u w = true /\ Chain g w v p := hchain
        refine ⟨ ?_, by simp at hlen; omega, hn'.2, ?_, hchain'.2 ⟩
        · exact hnF.mem_erase_iff.mpr ⟨ hw.2.2, List.mem_filter.mpr ⟨ hw.1,hchain'.1 ⟩ ⟩
        · intro x hx
          have hh := hmem x (by simp [hx])
          refine ⟨ hn.mem_erase_iff.mpr ⟨ hh.2.1, hh.1 ⟩, ?_, hh.2.2 ⟩
          intro h
          subst x
          exact hn'.1 hx

theorem paths_nodup (g : V -> V -> Bool) (n : Nat) (S : List V) (hn : S.Nodup) (u v : V) :
    (paths g n S u v).Nodup := by
  induction n generalizing S u v with
  | zero => cases hg : g u v <;> simp [paths, hg]
  | succ n ih =>
    simp only [paths, List.nodup_append]
    refine ⟨ ?_, ?_, ?_ ⟩
    · cases hg : g u v <;> simp [hg]
    · change List.Pairwise (fun a b => a ≠ b) _
      rw [List.pairwise_flatMap]
      constructor
      · intro w hw
        exact List.Pairwise.map (fun p => w :: p) (by intro a b hab he; exact hab (List.cons.inj he).2)
          (ih (S.erase u) (hn.erase u) w v)
      · have hnd := (hn.filter (g u)).erase v
        apply hnd.imp
        intro a b hab x hx y hy he
        obtain ⟨ p, hp, rfl ⟩ := List.mem_map.mp hx
        obtain ⟨ q, hq, rfl ⟩ := List.mem_map.mp hy
        exact hab (List.cons.inj he).1
    · intro a ha b hb he
      cases hg : g u v with
      | false => simp [hg] at ha
      | true =>
        have hanil : a = [] := by simpa [hg] using ha
        rw [hanil] at he
        obtain ⟨ w, hw, hw' ⟩ := List.mem_flatMap.mp hb
        obtain ⟨ p, hp, hpEq ⟩ := List.mem_map.mp hw'
        rw [← hpEq] at he
        simp at he

theorem count_mem_iff (g : V -> V -> Bool) (hloop : forall x, g x x = false)
    (S : List V) (hn : S.Nodup) (u v : V) (p : List V) :
    p ∈ paths g S.length S u v ↔ Valid g S u v p := by
  rw [mem_paths_iff g hloop _ S hn]
  constructor
  · exact And.right
  · intro h
    exact ⟨ h.1.length_le_of_subset (fun x hx => (h.2.1 x hx).1), h ⟩

-- A cycle through the specified edge is represented uniquely by the internal
-- list of its other u-v arc, with fixed traversal from u to v (nonempty).
def cycles (g : V -> V -> Bool) (S : List V) (u v : V) : List (List V) :=
  (paths g S.length S u v).filter (fun p => !p.isEmpty)

theorem cycle_count (g : V -> V -> Bool) (S : List V) (u v : V) (hn : S.Nodup)
    (he : g u v = true) : (cycles g S u v).length + 1 = count g S u v := by
  have hnd := paths_nodup g S.length S hn u v
  have hmem : [] ∈ paths g S.length S u v := (nil_mem_paths g _ _ _ _).mpr he
  have hfilter : cycles g S u v = (paths g S.length S u v).erase [] := by
    rw [hnd.erase_eq_filter]
    unfold cycles
    congr
    funext p
    cases p <;> simp
  rw [hfilter, List.length_erase_of_mem hmem]
  have hpos := List.length_pos_of_mem hmem
  unfold count
  omega

theorem cycle_lower (g : V -> V -> Bool) (hloop : forall x, g x x = false)
    (r : Nat) (S : List V) (hc : connected g (r+1) S)
    (u v : V) (hu : u ∈ S) (hv : v ∈ S) (he : g u v = true) :
    P r - 1 <= (cycles g S u v).length := by
  have huv : u ≠ v := by
    intro h
    subst v
    rw [hloop] at he
    simp at he
  have h1 := path_lower g hloop r S hc u v hu hv huv
  have h2 := cycle_count g S u v hc.1 he
  omega


theorem valid_tail {g : V -> V -> Bool} {S : List V} {u v w : V} {p : List V}
    (h : Valid g S u v (w :: p)) : Valid g S w v p := by
  rcases h with ⟨ hn, hm, hc ⟩
  have hn' := List.nodup_cons.mp hn
  refine ⟨ hn'.2, ?_, hc.2 ⟩
  intro x hx
  have hh := hm x (by simp [hx])
  refine ⟨ hh.1, ?_, hh.2.2 ⟩
  intro he
  subst x
  exact hn'.1 hx

theorem valid_suffix {g : V -> V -> Bool} {S : List V} {u v y : V} {p : List V}
    (h : Valid g S u v p) (hy : y ∈ p) : Exists (fun q => Valid g S y v q) := by
  induction p generalizing u with
  | nil => simp at hy
  | cons w p ih =>
    have ht := valid_tail h
    rcases List.mem_cons.mp hy with he | hy
    · subst y
      exact ⟨ p, ht ⟩
    · exact ih ht hy

def reachable (g : V -> V -> Bool) (S : List V) (root x : V) : Bool :=
  (x == root) || decide (0 < count g S x root)

theorem reachable_spec {g : V -> V -> Bool} (hloop : forall x, g x x = false)
    {S : List V} (hn : S.Nodup) {root x : V} :
    reachable g S root x = true ↔ x = root \/ Exists (fun p => Valid g S x root p) := by
  simp only [reachable, Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq]
  constructor
  · intro h
    rcases h with h | h
    · exact Or.inl h
    · right
      unfold count at h
      have hne : paths g S.length S x root ≠ [] := by
        intro he
        simp [he] at h
      obtain ⟨ p, hp ⟩ := List.exists_mem_of_ne_nil _ hne
      exact ⟨ p, (count_mem_iff g hloop S hn x root p).mp hp ⟩
  · intro h
    rcases h with h | ⟨ p, hp ⟩
    · exact Or.inl h
    · right
      exact List.length_pos_of_mem ((count_mem_iff g hloop S hn x root p).mpr hp)

theorem reachable_closed {g : V -> V -> Bool} (hloop : forall x, g x x = false)
    {S : List V} (hn : S.Nodup) {root x y : V} (hx : x ∈ S)
    (hR : reachable g S root x = true) (hE : g y x = true) :
    reachable g S root y = true := by
  apply (reachable_spec hloop hn).mpr
  by_cases hyr : y = root
  · exact Or.inl hyr
  right
  by_cases hxr : x = root
  · subst x
    exact ⟨ [], by simp [Valid, Chain, hE] ⟩
  · obtain ⟨p,hp⟩ := ((reachable_spec hloop hn).mp hR).resolve_left hxr
    by_cases hyx : y = x
    · subst y
      exact ⟨ p, hp ⟩
    · by_cases hyp : y ∈ p
      · exact valid_suffix hp hyp
      · refine ⟨ x :: p, ?_ ⟩
        rcases hp with ⟨ hnp, hmem, hchain ⟩
        refine ⟨ List.nodup_cons.mpr ⟨ fun h => (hmem x h).2.1 rfl, hnp ⟩, ?_, hE, hchain ⟩
        intro a ha
        rcases List.mem_cons.mp ha with he | ha
        · subst a
          exact ⟨ hx, Ne.symm hyx, hxr ⟩
        · have hh := hmem a ha
          refine ⟨ hh.1, ?_, hh.2.2 ⟩
          intro h
          subst a
          exact hyp ha

theorem cycles_nodup (g : V -> V -> Bool) (S : List V) (hn : S.Nodup) (u v : V) :
    (cycles g S u v).Nodup := (paths_nodup g S.length S hn u v).filter _

theorem mem_cycles_iff (g : V -> V -> Bool) (hloop : forall x, g x x = false)
    (S : List V) (hn : S.Nodup) (u v : V) (p : List V) :
    p ∈ cycles g S u v ↔ Valid g S u v p /\ p ≠ [] := by
  unfold cycles
  rw [List.mem_filter, count_mem_iff g hloop S hn]
  cases p <;> simp

theorem cycle_mono (g : V -> V -> Bool) (hloop : forall x, g x x = false)
    {S T : List V} (hS : S.Nodup) (hT : T.Nodup)
    (hsub : forall x, x ∈ T -> x ∈ S) (u v : V) :
    (cycles g T u v).length <= (cycles g S u v).length := by
  apply (cycles_nodup g T hT u v).length_le_of_subset
  intro p hp
  rw [mem_cycles_iff g hloop T hT] at hp
  rw [mem_cycles_iff g hloop S hS]
  rcases hp with ⟨ ⟨ hn, hm, hc ⟩, hne ⟩
  exact ⟨ ⟨ hn, fun x hx => ⟨ hsub x (hm x hx).1, (hm x hx).2 ⟩, hc ⟩, hne ⟩

def Cactus (g : V -> V -> Bool) (k : Nat) (S : List V) : Prop :=
  S.Nodup /\ forall u v : V, u ∈ S -> v ∈ S -> g u v = true -> (cycles g S u v).length <= k

theorem cactus_excludes_connected (g : V -> V -> Bool) (hloop : forall x, g x x = false)
    (k r : Nat) (S : List V) (hC : Cactus g k S) (hP : k < P r - 1) :
    forall T : List V, List.Sublist T S -> Not (connected g (r+1) T) := by
  intro T hsub hc
  have hlen := hc.2.1
  have hne : T ≠ [] := by intro he; simp [he] at hlen
  obtain ⟨ u, hu ⟩ := List.exists_mem_of_ne_nil T hne
  have hd := degree_ge g hloop hc hu
  have hne' : T.filter (g u) ≠ [] := by intro he; simp [he] at hd
  obtain ⟨ v, hv ⟩ := List.exists_mem_of_ne_nil _ hne'
  have hv' := List.mem_filter.mp hv
  have hl := cycle_lower g hloop r T hc u v hu hv'.1 hv'.2
  have hm := cycle_mono g hloop hC.1 hc.1 (fun _ hx => hsub.subset hx) u v
  have hU := hC.2 u v (hsub.subset hu) (hsub.subset hv'.1) hv'.2
  omega

-- Oriented edge list (each unordered edge is represented twice for a
-- symmetric loopless graph). All density estimates use this doubled count.
def arcs (g : V -> V -> Bool) (S : List V) : List (V × V) :=
  S.flatMap (fun x => (S.filter (g x)).map (fun y => (x,y)))

theorem mem_arcs_iff (g : V -> V -> Bool) (S : List V) (x y : V) :
    (x,y) ∈ arcs g S ↔ x ∈ S /\ y ∈ S /\ g x y = true := by
  simp [arcs, List.mem_flatMap, List.mem_map, List.mem_filter]

theorem arcs_nodup (g : V -> V -> Bool) (S : List V) (hn : S.Nodup) :
    (arcs g S).Nodup := by
  unfold arcs
  change List.Pairwise (fun a b => a ≠ b) _
  rw [List.pairwise_flatMap]
  constructor
  · intro x hx
    exact List.Pairwise.map (fun y => (x,y)) (by intro a b hab he; exact hab (Prod.mk.inj he).2)
      (hn.filter (g x))
  · apply hn.imp
    intro a b hab x hx y hy he
    obtain ⟨ p, hp, rfl ⟩ := List.mem_map.mp hx
    obtain ⟨ q, hq, rfl ⟩ := List.mem_map.mp hy
    exact hab (Prod.mk.inj he).1

theorem length_flatMap_eq {A B : Type} (l : List A) (f : A -> List B) (m : Nat)
    (h : forall a, a ∈ l -> (f a).length = m) : (l.flatMap f).length = l.length * m := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun x hx => h x (by simp [hx]))
    simp only [List.flatMap_cons, List.length_append, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

def clique (x y : V) : Bool := x != y

theorem clique_arcs (S : List V) (hn : S.Nodup) :
    (arcs clique S).length = S.length * (S.length-1) := by
  apply length_flatMap_eq
  intro x hx
  simp only [List.length_map, clique]
  have he := List.length_erase_of_mem hx
  rw [hn.erase_eq_filter] at he
  rw [show (S.filter (clique x)) = S.filter (fun y => y != x) from by
    apply List.filter_congr; intro y hy
    by_cases h : x = y
    · subst y; rfl
    · have h1 : (x != y) = true := by simpa using h
      have h2 : (y != x) = true := by simpa using Ne.symm h
      unfold clique
      rw [h1,h2]]
  exact he

theorem arcs_subset_clique (g : V -> V -> Bool) (hloop : forall x, g x x = false)
    (S : List V) : forall p, p ∈ arcs g S -> p ∈ arcs clique S := by
  intro p hp
  obtain ⟨ x,y ⟩ := p
  rw [mem_arcs_iff] at hp ⊢
  have hn : x ≠ y := by intro he; subst y; simp [hloop] at hp
  exact ⟨hp.1, hp.2.1, by simp [clique, hn]⟩

theorem arcs_bound (g : V -> V -> Bool) (hloop : forall x, g x x = false)
    (S : List V) (hn : S.Nodup) : (arcs g S).length <= S.length * (S.length-1) := by
  rw [← clique_arcs S hn]
  exact (arcs_nodup g S hn).length_le_of_subset (fun p hp => arcs_subset_clique g hloop S p hp)

theorem arcs_missing (g : V -> V -> Bool) (hloop : forall x, g x x = false)
    (hsym : forall x y, g x y = g y x) (S : List V) (hn : S.Nodup)
    (u v : V) (hu : u ∈ S) (hv : v ∈ S) (huv : u ≠ v) (he : g u v = false) :
    (arcs g S).length + 2 <= S.length * (S.length-1) := by
  let E := arcs clique S
  have hE := arcs_nodup clique S hn
  have huvE : (u,v) ∈ E := (mem_arcs_iff clique S u v).mpr ⟨hu,hv,by simp [clique, huv]⟩
  have hvuE : (v,u) ∈ E := (mem_arcs_iff clique S v u).mpr ⟨hv,hu,by simp [clique, Ne.symm huv]⟩
  have hne : (v,u) ≠ (u,v) := by intro hh; exact huv (Prod.mk.inj hh).2
  have hvuE' := (hE.mem_erase_iff).mpr ⟨hne,hvuE⟩
  have hsub : forall p, p ∈ arcs g S -> p ∈ (E.erase (u,v)).erase (v,u) := by
    intro p hp
    have hpc := arcs_subset_clique g hloop S p hp
    have h1 : p ≠ (u,v) := by intro hh; subst p; simp [mem_arcs_iff, he] at hp
    have h2 : p ≠ (v,u) := by intro hh; subst p; simp [mem_arcs_iff, ← hsym u v, he] at hp
    exact ((hE.erase _).mem_erase_iff).mpr ⟨h2,hE.mem_erase_iff.mpr ⟨h1,hpc⟩⟩
  have hlen := (arcs_nodup g S hn).length_le_of_subset (fun p hp => hsub p hp)
  have hlen1 := List.length_erase_of_mem huvE
  have hlen2 := List.length_erase_of_mem hvuE'
  have hpos := List.length_pos_of_mem hvuE'
  have hcl := clique_arcs S hn
  change E.length = _ at hcl
  change (E.erase (u,v)).length = E.length - 1 at hlen1
  change ((E.erase (u,v)).erase (v,u)).length = (E.erase (u,v)).length - 1 at hlen2
  change 0 < (E.erase (u,v)).length at hpos
  omega

theorem arcs_delete_upper (g : V -> V -> Bool) (hloop : forall x, g x x = false)
    (hsym : forall x y, g x y = g y x) (S : List V) (hn : S.Nodup) (u : V) :
    (arcs g S).length <= (arcs g (S.erase u)).length + 2*(S.filter (g u)).length := by
  let N := S.filter (g u)
  have hsub : forall p, p ∈ arcs g S ->
      p ∈ arcs g (S.erase u) ++ (N.map (fun y => (u,y))) ++ (N.map (fun x => (x,u))) := by
    intro p hp
    obtain ⟨ x,y ⟩ := p
    rw [mem_arcs_iff] at hp
    rcases hp with ⟨hx,hy,hxy⟩
    by_cases hxu : x = u
    · subst x
      simp [N,hy,hxy]
    by_cases hyu : y = u
    · subst y
      simp [N,hx,← hsym x u,hxy]
    · have h : (x,y) ∈ arcs g (S.erase u) :=
        (mem_arcs_iff _ _ _ _).mpr ⟨hn.mem_erase_iff.mpr ⟨hxu,hx⟩,hn.mem_erase_iff.mpr ⟨hyu,hy⟩,hxy⟩
      simp [h]
  have hlen := (arcs_nodup g S hn).length_le_of_subset (fun p hp => hsub p hp)
  simp only [List.length_append, List.length_map, N] at hlen
  omega

theorem arcs_split_upper (g : V -> V -> Bool) (S U W : List V) (hn : S.Nodup)
    (hcover : forall x y, x ∈ S -> y ∈ S -> g x y = true ->
      (x ∈ U /\ y ∈ U) \/ (x ∈ W /\ y ∈ W)) :
    (arcs g S).length <= (arcs g U).length + (arcs g W).length := by
  have h := (arcs_nodup g S hn).length_le_of_subset (l₂ := arcs g U ++ arcs g W) (by
    intro p hp
    obtain ⟨x,y⟩ := p
    rw [mem_arcs_iff] at hp
    rcases hp with ⟨hx,hy,he⟩
    rcases hcover x y hx hy he with h | h
    · exact List.mem_append_left _ ((mem_arcs_iff _ _ _ _).mpr ⟨h.1,h.2,he⟩)
    · exact List.mem_append_right _ ((mem_arcs_iff _ _ _ _).mpr ⟨h.1,h.2,he⟩))
  simpa using h

-- A nonconnected graph of sufficient order has a deletion witness.
theorem nonconnected_witness (g : V -> V -> Bool) (r : Nat) (S : List V)
    (hn : S.Nodup) (hs : r+1 <= S.length) (hc : Not (connected g r S)) :
    Exists (fun T : List V => List.Sublist T S /\ S.length - T.length < r /\
      Exists (fun u : V => Exists (fun v : V => u ∈ T /\ v ∈ T /\ v ≠ u /\ count g T v u = 0))) := by
  classical
  apply Classical.byContradiction
  intro h
  apply hc
  refine ⟨hn,hs,?_⟩
  intro T hT hd v u hv hu hvu
  by_cases hh : count g T v u = 0
  · exact False.elim (h ⟨T,hT,hd,u,v,hu,hv,hvu,hh⟩)
  · omega

theorem filter_contains_length (S B : List V) (hs : S.Nodup) (hb : B.Nodup)
    (hsub : forall x, x ∈ B -> x ∈ S) : (S.filter (fun x => B.contains x)).length = B.length := by
  apply Nat.le_antisymm
  · exact List.Nodup.length_le_of_subset (hs.filter _) (fun x hx => List.contains_iff_mem.mp (List.mem_filter.mp hx).2)
  · exact hb.length_le_of_subset (fun x hx => List.mem_filter.mpr ⟨hsub x hx,List.contains_iff_mem.mpr hx⟩)

theorem filter_avoiding_length (S B : List V) (hs : S.Nodup) (hb : B.Nodup)
    (hsub : forall x, x ∈ B -> x ∈ S) : (S.filter (fun x => !B.contains x)).length + B.length = S.length := by
  have h := length_filter_complement (fun x => B.contains x) S
  rw [filter_contains_length S B hs hb hsub] at h
  omega

theorem mem_filter_avoiding (S B : List V) (x : V) :
    x ∈ S.filter (fun x => !B.contains x) ↔ x ∈ S /\ x ∉ B := by
  simp [List.mem_filter, Bool.not_eq_true]

theorem clique_connected (g : V -> V -> Bool) (r : Nat) (S : List V)
    (hn : S.Nodup) (hs : r+1 <= S.length)
    (hcomplete : forall x y, x ∈ S -> y ∈ S -> x ≠ y -> g x y = true) : connected g r S := by
  refine ⟨hn,hs,?_⟩
  intro T hT hd u v hu hv huv
  have he := hcomplete u v (hT.subset hu) (hT.subset hv) huv
  unfold count
  exact List.length_pos_of_mem ((nil_mem_paths g T.length T u v).mpr he)

theorem degree_retained (g : V -> V -> Bool) (hloop : forall x, g x x = false)
    (S U : List V) (hU : U.Nodup) (u : V) (hu : u ∈ U) (hn : S.Nodup)
    (hret : forall x, x ∈ S -> g u x = true -> x ∈ U) :
    (S.filter (g u)).length + 1 <= U.length := by
  have hsub : forall x, x ∈ S.filter (g u) -> x ∈ U.erase u := by
    intro x hx
    rcases List.mem_filter.mp hx with ⟨hx,hg⟩
    have hxu : x ≠ u := by intro he; subst x; simp [hloop] at hg
    exact hU.mem_erase_iff.mpr ⟨hxu,hret x hx hg⟩
  have hlen := List.Nodup.length_le_of_subset (hn.filter _) (fun x hx => hsub x hx)
  have he := List.length_erase_of_mem hu
  have hpos := List.length_pos_of_mem hu
  omega

theorem separator_split (g : V -> V -> Bool) (hloop : forall x, g x x = false)
    (hsym : forall x y, g x y = g y x) (S T : List V) (hn : S.Nodup)
    (hsub : List.Sublist T S) (u v : V) (hu : u ∈ T) (hv : v ∈ T) (hvu : v ≠ u)
    (hz : count g T v u = 0) :
    Exists (fun U : List V => Exists (fun W : List V =>
      List.Sublist U S /\ List.Sublist W S /\ U.length < S.length /\ W.length < S.length /\
      U.length + W.length = S.length + (S.length-T.length) /\
      (arcs g S).length <= (arcs g U).length + (arcs g W).length /\
      (S.filter (g u)).length + 1 <= U.length /\ (S.filter (g v)).length + 1 <= W.length)) := by
  let A := T.filter (reachable g T u)
  let B := T.filter (fun x => !(reachable g T u x))
  let U := S.filter (fun x => !B.contains x)
  let W := S.filter (fun x => !A.contains x)
  have hT := hn.sublist hsub
  have hA : A.Nodup := hT.filter _
  have hB : B.Nodup := hT.filter _
  have hAs : forall x, x ∈ A -> x ∈ S := fun x hx => hsub.subset (List.mem_filter.mp hx).1
  have hBs : forall x, x ∈ B -> x ∈ S := fun x hx => hsub.subset (List.mem_filter.mp hx).1
  have huA : u ∈ A := by simp [A,reachable,hu]
  have hvB : v ∈ B := by
    have hb : (v == u) = false := by simpa using hvu
    simp [B,reachable,hb,hv,hz]
  have hab : forall x, x ∈ A -> x ∉ B := by
    intro x ha hb
    have ha' := (List.mem_filter.mp ha).2
    have hb' := (List.mem_filter.mp hb).2
    simp [ha'] at hb'
  have hno : forall x y, x ∈ A -> y ∈ B -> g x y = false := by
    intro x y hx hy
    have hx' := List.mem_filter.mp hx
    have hy' := List.mem_filter.mp hy
    by_cases h : g x y = true
    · have h' := reachable_closed hloop hT hx'.1 hx'.2 (by rw [← hsym x y]; exact h)
      simp [h'] at hy'
    · exact (Bool.not_eq_true _).mp h
  have hUn : U.Nodup := hn.filter _
  have hWn : W.Nodup := hn.filter _
  have huU : u ∈ U := (mem_filter_avoiding S B u).mpr ⟨hAs u huA,hab u huA⟩
  have hvW : v ∈ W := (mem_filter_avoiding S A v).mpr ⟨hBs v hvB,fun h => hab v h hvB⟩
  have hUlen := filter_avoiding_length S B hn hB hBs
  have hWlen := filter_avoiding_length S A hn hA hAs
  have hAlen := length_filter_complement (reachable g T u) T
  have hAlenpos := List.length_pos_of_mem huA
  have hBlenpos := List.length_pos_of_mem hvB
  have hTlen := hsub.length_le
  change U.length + B.length = S.length at hUlen
  change W.length + A.length = S.length at hWlen
  change A.length + B.length = T.length at hAlen
  refine ⟨U,W,List.filter_sublist,List.filter_sublist,by omega,by omega,by omega,?_,?_,?_⟩
  · apply arcs_split_upper g S U W hn
    intro x y hx hy he
    by_cases hxB : x ∈ B
    · right
      refine ⟨(mem_filter_avoiding _ _ _).mpr ⟨hx,fun h => hab x h hxB⟩, ?_⟩
      apply (mem_filter_avoiding _ _ _).mpr
      refine ⟨hy,?_⟩
      intro hyA
      have hh := hno y x hyA hxB
      rw [← hsym x y,he] at hh
      contradiction
    · by_cases hyB : y ∈ B
      · right
        refine ⟨?_,(mem_filter_avoiding _ _ _).mpr ⟨hy,fun h => hab y h hyB⟩⟩
        apply (mem_filter_avoiding _ _ _).mpr
        refine ⟨hx,?_⟩
        intro hxA
        have hh := hno x y hxA hyB
        rw [he] at hh
        contradiction
      · exact Or.inl ⟨(mem_filter_avoiding _ _ _).mpr ⟨hx,hxB⟩,(mem_filter_avoiding _ _ _).mpr ⟨hy,hyB⟩⟩
  · apply degree_retained g hloop S U hUn u huU hn
    intro x hx he
    apply (mem_filter_avoiding _ _ _).mpr
    refine ⟨hx,?_⟩
    intro hxB
    have hh := hno u x huA hxB
    rw [he] at hh
    contradiction
  · apply degree_retained g hloop S W hWn v hvW hn
    intro x hx he
    apply (mem_filter_avoiding _ _ _).mpr
    refine ⟨hx,?_⟩
    intro hxA
    have hh := hno x v hxA hvB
    rw [← hsym v x,he] at hh
    contradiction

-- Mader bound, with t+2 the excluded connectivity. Use twice the
-- edge count so no division or rounding enters the induction.
def threshold (t n : Nat) : Nat := 2*(2*t+1)*(n-t-1)

theorem threshold_base (t : Nat) : (2*t+3)*(2*t+3-1) = threshold t (2*t+3)+2 := by
  have h : 2*t+3-t-1 = t+2 := by omega
  have h' : 2*t+3-1 = 2*t+2 := by omega
  unfold threshold
  rw [h,h']
  grind

theorem threshold_delete (t n : Nat) (hn : 2*t+4 <= n) :
    threshold t (n-1)+2*(2*t+1) = threshold t n := by
  unfold threshold
  rw [← Nat.mul_succ]
  congr 1
  omega

theorem threshold_split (t n a b s : Nat) (ha : 2*t+3 <= a) (hb : 2*t+3 <= b)
    (hs : s <= t+1) (hab : a+b = n+s) :
    threshold t a + threshold t b <= threshold t n := by
  unfold threshold
  rw [← Nat.mul_add]
  apply Nat.mul_le_mul_left
  omega

theorem mader_aux (g : V -> V -> Bool) (hloop : forall x, g x x = false)
    (hsym : forall x y, g x y = g y x) (t n : Nat) :
    forall S : List V, S.length = n -> S.Nodup -> 2*t+3 <= n ->
    (forall T : List V, List.Sublist T S -> Not (connected g (t+2) T)) ->
    (arcs g S).length <= threshold t n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro S hnS hn hs hno
    have hnc := hno S (List.Sublist.refl _)
    by_cases hbase : n = 2*t+3
    · have hnot : Not (forall x y, x ∈ S -> y ∈ S -> x ≠ y -> g x y = true) := by
        intro h
        exact hnc (clique_connected g (t+2) S hn (by omega) h)
      classical
      obtain ⟨u,hu⟩ := Classical.not_forall.mp hnot
      obtain ⟨v,hv⟩ := Classical.not_forall.mp hu
      have hh := not_imp.mp hv
      have hh' := not_imp.mp hh.2
      have hh'' := not_imp.mp hh'.2
      have he : g u v = false := (Bool.not_eq_true _).mp hh''.2
      have h := arcs_missing g hloop hsym S hn u v hh.1 hh'.1 hh''.1 he
      rw [hnS,hbase,threshold_base] at h
      rw [hbase]
      omega
    · by_cases hlow : Exists (fun u : V => u ∈ S /\ (S.filter (g u)).length <= 2*t+1)
      · obtain ⟨u,hu,hd⟩ := hlow
        have hlen : (S.erase u).length = n-1 := by rw [List.length_erase_of_mem hu,hnS]
        have hrec := ih (n-1) (by omega) (S.erase u) hlen (hn.erase u) (by omega)
          (fun T hT => hno T (hT.trans List.erase_sublist))
        have hdeg := Nat.mul_le_mul_left 2 hd
        have hde := arcs_delete_upper g hloop hsym S hn u
        have hth := threshold_delete t n (by omega)
        omega
      · have hhigh : forall u, u ∈ S -> 2*t+2 <= (S.filter (g u)).length := by
          intro u hu
          by_cases h : (S.filter (g u)).length <= 2*t+1
          · exact False.elim (hlow ⟨u,hu,h⟩)
          · omega
        obtain ⟨T,hT,hd,u,v,hu,hv,hvu,hz⟩ := nonconnected_witness g (t+2) S hn (by omega) hnc
        obtain ⟨U,W,hU,hW,hUl,hWl,hsum,harc,hdu,hdv⟩ := separator_split g hloop hsym S T hn hT u v hu hv hvu hz
        have h1 := hhigh u (hT.subset hu)
        have h2 := hhigh v (hT.subset hv)
        have hUsize : 2*t+3 <= U.length := by omega
        have hWsize : 2*t+3 <= W.length := by omega
        have hrecU := ih U.length (by omega) U rfl (hn.sublist hU) hUsize
          (fun Z hZ => hno Z (hZ.trans hU))
        have hrecW := ih W.length (by omega) W rfl (hn.sublist hW) hWsize
          (fun Z hZ => hno Z (hZ.trans hW))
        have hth := threshold_split t n U.length W.length (S.length-T.length) hUsize hWsize
          (by omega) (by omega)
        omega

theorem mader_bound (g : V -> V -> Bool) (hloop : forall x, g x x = false)
    (hsym : forall x y, g x y = g y x) (t : Nat) (S : List V)
    (hn : S.Nodup) (hs : 2*t+3 <= S.length)
    (hno : forall T : List V, List.Sublist T S -> Not (connected g (t+2) T)) :
    (arcs g S).length <= threshold t S.length :=
  mader_aux g hloop hsym t S.length S rfl hn hs hno

theorem cactus_density_large (g : V -> V -> Bool) (hloop : forall x, g x x = false)
    (hsym : forall x y, g x y = g y x) (k t : Nat) (S : List V)
    (hC : Cactus g k S) (hP : k < P (t+1) - 1) (hs : 2*t+3 <= S.length) :
    (arcs g S).length <= threshold t S.length :=
  mader_bound g hloop hsym t S hC.1 hs (cactus_excludes_connected g hloop k (t+1) S hC hP)

theorem cactus_density (g : V -> V -> Bool) (hloop : forall x, g x x = false)
    (hsym : forall x y, g x y = g y x) (k t : Nat) (S : List V)
    (hC : Cactus g k S) (hP : k < P (t+1) - 1) :
    (arcs g S).length <= 2*(2*t+1)*(S.length-1) := by
  by_cases hs : 2*t+3 <= S.length
  · have h := cactus_density_large g hloop hsym k t S hC hP hs
    apply Nat.le_trans h
    unfold threshold
    apply Nat.mul_le_mul_left
    omega
  · have h := arcs_bound g hloop S hC.1
    apply Nat.le_trans h
    apply Nat.mul_le_mul_right
    omega

#print axioms degree_ge
#print axioms connected_erase
#print axioms path_lower
#print axioms mem_paths_iff
#print axioms paths_nodup
#print axioms count_mem_iff
#print axioms cycle_count
#print axioms cycle_lower
#print axioms cycles_nodup
#print axioms mem_cycles_iff
#print axioms cycle_mono
#print axioms reachable_closed
#print axioms cactus_excludes_connected
#print axioms mem_arcs_iff
#print axioms arcs_nodup
#print axioms arcs_missing
#print axioms arcs_delete_upper
#print axioms separator_split
#print axioms mader_bound
#print axioms cactus_density_large
#print axioms cactus_density

end KCactus42
