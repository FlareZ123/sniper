import Std

/- A self-contained certificate using finite edge lists.  No compiler-reflection
axioms, graph-library assumptions, or admitted lemmas. -/
namespace LocallyLinear40
abbrev Edge := Nat × Nat

def Adj (E : List Edge) (u v : Nat) : Prop := (u,v) ∈ E ∨ (v,u) ∈ E
instance (E : List Edge) (u v : Nat) : Decidable (Adj E u v) := by unfold Adj; infer_instance

theorem adj_symm {E : List Edge} {u v : Nat} : Adj E u v → Adj E v u := Or.symm

def Valid (n : Nat) (E : List Edge) : Prop :=
  E.Nodup ∧ ∀ e ∈ E, e.1 < e.2 ∧ e.2 < n

theorem adj_bound {n : Nat} {E : List Edge} (h : Valid n E) {u v : Nat}
    (ha : Adj E u v) : u < n ∧ v < n ∧ u ≠ v := by
  rcases ha with ha | ha
  · have hh := h.2 (u,v) ha
    simp only [Prod.fst, Prod.snd] at hh
    omega
  · have hh := h.2 (v,u) ha
    simp only [Prod.fst, Prod.snd] at hh
    omega

def pairs : List Nat → List Edge
  | [] => []
  | [_] => []
  | a::b::t => (a,b) :: pairs (b::t)

def Link (E : List Edge) (v : Nat) (p : List Nat) : Prop :=
  p.Nodup ∧ p ≠ [] ∧ (∀ w, w ∈ p ↔ Adj E v w) ∧
  ∀ x ∈ p, ∀ y ∈ p, Adj E x y ↔ Adj (pairs p) x y

def LocallyLinear (n : Nat) (E : List Edge) : Prop :=
  ∀ v, v < n → ∃ p, Link E v p

inductive Reach (E : List Edge) : Nat → Nat → Prop where
  | refl (a : Nat) : Reach E a a
  | step {a b c : Nat} : Reach E a b → Adj E b c → Reach E a c

def Connected (n : Nat) (E : List Edge) : Prop := ∀ v, v < n → Reach E 0 v

def ChainFrom (E : List Edge) (a : Nat) : List Nat → Prop
  | [] => True
  | b::t => Adj E a b ∧ ChainFrom E b t

def Chain (E : List Edge) : List Nat → Prop
  | [] => True
  | a::t => ChainFrom E a t

def HamiltonPath (n : Nat) (E : List Edge) : Prop :=
  ∃ p : List Nat, p.Nodup ∧ (∀ v, v ∈ p ↔ v < n) ∧ Chain E p

-- A separator component bound, proved directly on any ordering of the vertices.
def Good (a b : Nat) : Prop := a = 0 ∨ b = 0 ∨ a = b

def GoodFrom (a : Nat) : List Nat → Prop
  | [] => True
  | b::t => Good a b ∧ GoodFrom b t

def starts (prev : Nat) : List Nat → List Nat
  | [] => []
  | x::xs => if x ≠ 0 ∧ prev = 0 then x::starts x xs else starts x xs

theorem starts_bound (l : List Nat) (a : Nat) :
    (starts a l).length ≤ l.count 0 + (if a = 0 then 1 else 0) := by
  induction l generalizing a with
  | nil => simp [starts]
  | cons x xs ih =>
    have h := ih x
    by_cases hx : x = 0 <;> by_cases ha : a = 0 <;>
      simp [starts, List.count_cons, hx, ha] at h ⊢ <;> omega

theorem starts_cover (l : List Nat) (a c : Nat) (hc : c ≠ 0)
    (hca : c ≠ a) (hm : c ∈ l) (hg : GoodFrom a l) : c ∈ starts a l := by
  induction l generalizing a with
  | nil => simp at hm
  | cons x xs ih =>
    simp only [GoodFrom] at hg
    rcases List.mem_cons.mp hm with he | ht
    · subst x
      have ha : a = 0 := by rcases hg.1 with h | h | h <;> simp_all
      simp [starts, hc, ha]
    · by_cases he : c = x
      · subst x
        have ha : a = 0 := by rcases hg.1 with h | h | h <;> simp_all
        simp [starts, hc, ha]
      · have hh := ih x he ht hg.2
        by_cases h : x ≠ 0 ∧ a = 0
        · simp [starts, h, hh]
        · simpa [starts, h] using hh

theorem good_map_from {E : List Edge} (f : Nat → Nat)
    (hf : ∀ u v, Adj E u v → Good (f u) (f v)) (a : Nat) (p : List Nat)
    (h : ChainFrom E a p) : GoodFrom (f a) (p.map f) := by
  induction p generalizing a with
  | nil => trivial
  | cons b t ih => exact ⟨hf a b h.1, ih b h.2⟩

theorem good_map {E : List Edge} (f : Nat → Nat)
    (hf : ∀ u v, Adj E u v → Good (f u) (f v)) (p : List Nat)
    (h : Chain E p) : GoodFrom 0 (p.map f) := by
  cases p with
  | nil => trivial
  | cons a t => exact ⟨Or.inl rfl, good_map_from f hf a t h⟩

theorem separator_obstruction {n : Nat} {E : List Edge} (f : Nat → Nat)
    (hf : ∀ u v, Adj E u v → Good (f u) (f v))
    (colors : List Nat) (hd : colors.Nodup)
    (hc : ∀ c ∈ colors, c ≠ 0 ∧ ∃ v, v < n ∧ f v = c)
    (hgt : (List.range n |>.map f |>.count 0) + 1 < colors.length) :
    ¬ HamiltonPath n E := by
  rintro ⟨p,hp,hm,hchain⟩
  have perm : p.Perm (List.range n) :=
    (List.perm_ext_iff_of_nodup hp List.nodup_range).2 (fun v => (hm v).trans List.mem_range.symm)
  have hcount := (perm.map f).count_eq 0
  have hgood := good_map f hf p hchain
  have hs : colors ⊆ starts 0 (p.map f) := by
    intro c hmem
    obtain ⟨hnz,v,hv,heq⟩ := hc c hmem
    apply starts_cover (p.map f) 0 c hnz hnz _ hgood
    exact List.mem_map.mpr ⟨v,(hm v).2 hv,heq⟩
  have hlen := hd.length_le_of_subset hs
  have hb := starts_bound (p.map f) 0
  simp at hb
  omega

-- Appending an ear on a boundary edge preserves an explicit ordered-link certificate.
theorem pairs_append_one (p : List Nat) (b x : Nat) (hl : p.getLast? = some b) :
    pairs (p ++ [x]) = pairs p ++ [(b,x)] := by
  induction p with
  | nil => simp at hl
  | cons a t ih =>
    cases t with
    | nil => simp at hl; subst b; rfl
    | cons c s =>
      have ht : (c::s).getLast? = some b := by
        rw [List.getLast?_cons] at hl
        cases h : (c::s).getLast? with
        | none => have := List.getLast?_eq_none_iff.mp h; simp at this
        | some z => simpa [h] using hl
      simp only [List.cons_append, pairs, List.cons.injEq, true_and]
      exact ih ht

def ear (E : List Edge) (n a b : Nat) : List Edge := E ++ [(a,n),(b,n)]

theorem ear_adj {E : List Edge} {n a b u v : Nat} :
    Adj (ear E n a b) u v ↔ Adj E u v ∨
    ((u = a ∨ u = b) ∧ v = n) ∨ (u = n ∧ (v = a ∨ v = b)) := by
  simp only [Adj, ear, List.mem_append, List.mem_cons, List.not_mem_nil, or_false,
    Prod.mk.injEq]
  grind

theorem ear_valid {E : List Edge} {n a b : Nat} (h : Valid n E)
    (ha : a < n) (hb : b < n) (hab : a ≠ b) : Valid (n+1) (ear E n a b) := by
  constructor
  · apply List.nodup_append.mpr
    refine ⟨h.1, ?_, ?_⟩
    · simpa using hab
    · intro p hp q hq hpeq
      subst q
      have hh := h.2 p hp
      simp at hq
      rcases hq with hq | hq <;> subst p <;> simp at hh
  · intro p hp
    rcases List.mem_append.mp hp with he | he
    · have h' := h.2 p he; omega
    · simp at he
      rcases he with he | he <;> subst p <;> simp <;> omega

theorem link_members_bound {E : List Edge} {n v : Nat} {p : List Nat}
    (h : Valid n E) (hp : Link E v p) {x : Nat} (hx : x ∈ p) : x < n :=
  (adj_bound h ((hp.2.2.1 x).1 hx)).2.1

theorem pairs_mem {p : List Nat} {u v : Nat} (h : (u,v) ∈ pairs p) : u ∈ p ∧ v ∈ p := by
  induction p with
  | nil => simp [pairs] at h
  | cons a t ih =>
    cases t with
    | nil => simp [pairs] at h
    | cons b s =>
      simp only [pairs, List.mem_cons, Prod.mk.injEq] at h
      rcases h with ⟨rfl,rfl⟩ | h
      · simp
      · obtain ⟨hu,hv⟩ := ih h
        exact ⟨List.mem_cons_of_mem _ hu, List.mem_cons_of_mem _ hv⟩

theorem adj_pairs_mem {p : List Nat} {u v : Nat} (h : Adj (pairs p) u v) : u ∈ p ∧ v ∈ p := by
  rcases h with h | h
  · exact pairs_mem h
  · exact (pairs_mem h).symm

theorem adj_append_pair {E : List Edge} {a b u v : Nat} :
    Adj (E ++ [(a,b)]) u v ↔ Adj E u v ∨ (u=a ∧ v=b) ∨ (u=b ∧ v=a) := by
  simp only [Adj, List.mem_append, List.mem_singleton, Prod.mk.injEq]
  grind

theorem ear_link_a {E : List Edge} {n a b : Nat} {p : List Nat}
    (h : Valid n E) (ha : a < n) (hb : b < n) (hab : a ≠ b)
    (hp : Link E a p) (hl : p.getLast? = some b) :
    Link (ear E n a b) a (p ++ [n]) := by
  have hbound : ∀ x ∈ p, x < n := fun x hx => link_members_bound h hp hx
  have hamem : a ∉ p := by
    intro hmem
    exact (adj_bound h ((hp.2.2.1 a).1 hmem)).2.2 rfl
  have hnnot : n ∉ p := fun hm => (Nat.lt_irrefl n) (hbound n hm)
  refine ⟨?_, by simp, ?_, ?_⟩
  · apply List.nodup_append.mpr
    refine ⟨hp.1, by simp, ?_⟩
    intro u hu v hv
    simp at hv; subst v; exact Nat.ne_of_lt (hbound u hu)
  · intro v
    rw [ear_adj]
    simp only [List.mem_append, List.mem_singleton]
    have h' := hp.2.2.1 v
    grind
  · intro u hu v hv
    rw [pairs_append_one p b n hl, ear_adj, adj_append_pair]
    simp only [List.mem_append, List.mem_singleton] at hu hv
    have hua : u ≠ a := by
      intro he; subst u; rcases hu with hu | hu
      · exact hamem hu
      · omega
    have hva : v ≠ a := by
      intro he; subst v; rcases hv with hv | hv
      · exact hamem hv
      · omega
    have heq : Adj E u v ↔ Adj (pairs p) u v := by
      rcases hu with hu | rfl <;> rcases hv with hv | rfl
      · exact hp.2.2.2 u hu v hv
      · constructor
        · intro hh; exact False.elim (Nat.lt_irrefl v (adj_bound h hh).2.1)
        · intro hh; exact False.elim (hnnot (adj_pairs_mem hh).2)
      · constructor
        · intro hh; exact False.elim (Nat.lt_irrefl u (adj_bound h hh).1)
        · intro hh; exact False.elim (hnnot (adj_pairs_mem hh).1)
      · constructor
        · intro hh; exact False.elim (Nat.lt_irrefl v (adj_bound h hh).1)
        · intro hh; exact False.elim (hnnot (adj_pairs_mem hh).1)
    grind


theorem link_congr {E F : List Edge} {v : Nat} {p : List Nat}
    (h : ∀ u w, Adj E u w ↔ Adj F u w) (hp : Link E v p) : Link F v p := by
  refine ⟨hp.1, hp.2.1, ?_, ?_⟩
  · intro w; exact (hp.2.2.1 w).trans (h v w)
  · intro x hx y hy; exact (h x y).symm.trans (hp.2.2.2 x hx y hy)

theorem ear_link_b {E : List Edge} {n a b : Nat} {p : List Nat}
    (h : Valid n E) (ha : a < n) (hb : b < n) (hab : a ≠ b)
    (hp : Link E b p) (hl : p.getLast? = some a) :
    Link (ear E n a b) b (p ++ [n]) := by
  apply link_congr (E := ear E n b a) _ (ear_link_a h hb ha hab.symm hp hl)
  intro u w; rw [ear_adj, ear_adj]; grind

theorem ear_link_other {E : List Edge} {n a b v : Nat} {p : List Nat}
    (h : Valid n E) (hv : v < n) (ha : v ≠ a) (hb : v ≠ b)
    (hp : Link E v p) : Link (ear E n a b) v p := by
  refine ⟨hp.1,hp.2.1,?_,?_⟩
  · intro w; rw [ear_adj]; have h' := hp.2.2.1 w; grind
  · intro x hx y hy
    have hx' := link_members_bound h hp hx
    have hy' := link_members_bound h hp hy
    rw [ear_adj]; have h' := hp.2.2.2 x hx y hy; grind

theorem ear_link_new {E : List Edge} {n a b : Nat}
    (h : Valid n E) (ha : a < n) (hb : b < n) (hab : a ≠ b)
    (he : Adj E a b) : Link (ear E n a b) n [b,a] := by
  refine ⟨by simp [Ne.symm hab],by simp,?_,?_⟩
  · intro w; rw [ear_adj]
    have hno : ¬ Adj E n w := fun hh => (Nat.lt_irrefl n) (adj_bound h hh).1
    simp only [List.mem_cons, List.not_mem_nil, or_false]; grind
  · intro x hx y hy
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx hy
    rw [ear_adj]
    have haa : ¬ Adj E a a := fun hh => (adj_bound h hh).2.2 rfl
    have hbb : ¬ Adj E b b := fun hh => (adj_bound h hh).2.2 rfl
    have hba := adj_symm he
    simp only [pairs, Adj, List.mem_cons, List.not_mem_nil, or_false, Prod.mk.injEq]
    -- old graph only on the two neighbours; solve four cases
    grind [Adj]

theorem ear_local {E : List Edge} {n a b : Nat} {p q : List Nat}
    (h : Valid n E) (hloc : LocallyLinear n E) (ha : a < n) (hb : b < n) (hab : a ≠ b)
    (hp : Link E a p) (hq : Link E b q)
    (hlp : p.getLast? = some b) (hlq : q.getLast? = some a) :
    LocallyLinear (n+1) (ear E n a b) := by
  intro v hv
  by_cases hvn : v = n
  · subst v
    have hmem : b ∈ p := by
      obtain ⟨r,hr⟩ := List.getLast?_eq_some_iff.mp hlp
      rw [hr]; simp
    exact ⟨[b,a],ear_link_new h ha hb hab ((hp.2.2.1 b).1 hmem)⟩
  by_cases hva : v = a
  · subst v; exact ⟨p++[n],ear_link_a h ha hb hab hp hlp⟩
  by_cases hvb : v = b
  · subst v; exact ⟨q++[n],ear_link_b h ha hb hab hq hlq⟩
  obtain ⟨r,hr⟩ := hloc v (by omega)
  exact ⟨r,ear_link_other h (by omega) hva hvb hr⟩

theorem reach_mono {E F : List Edge} {u v : Nat}
    (h : ∀ a b, Adj E a b → Adj F a b) (hr : Reach E u v) : Reach F u v := by
  induction hr with
  | refl => exact Reach.refl _
  | step h1 h2 ih => exact Reach.step ih (h _ _ h2)

theorem ear_connected {E : List Edge} {n a b : Nat} (hc : Connected n E) (ha : a < n) :
    Connected (n+1) (ear E n a b) := by
  intro v hv
  have hsub : ∀ u w, Adj E u w → Adj (ear E n a b) u w := by
    intro u w h; exact ear_adj.mpr (Or.inl h)
  by_cases he : v = n
  · subst v
    exact Reach.step (reach_mono hsub (hc a ha)) (ear_adj.mpr (Or.inr (Or.inl ⟨Or.inl rfl,rfl⟩)))
  · exact reach_mono hsub (hc v (by omega))


-- Finite certificate at order 20.  Vertex labels are 0,...,19.
def E20 : List Edge := [(0, 1), (0, 3), (0, 4), (0, 5), (0, 9), (0, 10), (0, 11), (0, 14), (0, 15), (1, 2), (1, 5), (1, 6), (1, 8), (1, 11), (1, 12), (1, 16), (1, 17), (2, 3), (2, 6), (2, 7), (2, 16), (2, 18), (3, 4), (3, 7), (3, 14), (3, 18), (4, 5), (4, 7), (5, 6), (6, 7), (8, 9), (8, 12), (8, 13), (8, 17), (8, 19), (9, 10), (9, 13), (9, 15), (9, 19), (10, 11), (10, 13), (11, 12), (12, 13)]
def P20 : List (List Nat) := [[15, 9, 10, 11, 1, 5, 4, 3, 14], [16, 2, 6, 5, 0, 11, 12, 8, 17], [16, 1, 6, 7, 3, 18], [14, 0, 4, 7, 2, 18], [5, 0, 3, 7], [4, 0, 1, 6], [5, 1, 2, 7], [4, 3, 2, 6], [17, 1, 12, 13, 9, 19], [15, 0, 10, 13, 8, 19], [11, 0, 9, 13], [10, 0, 1, 12], [11, 1, 8, 13], [10, 9, 8, 12], [3, 0], [0, 9], [1, 2], [1, 8], [2, 3], [8, 9]]
def path20 (v : Nat) : List Nat := (P20[v]?).getD []

theorem valid20 : Valid 20 E20 := by unfold Valid; decide

def FiniteLink (n : Nat) (E : List Edge) (v : Nat) (p : List Nat) : Prop :=
  p.Nodup ∧ p ≠ [] ∧ (∀ w ∈ p, w < n) ∧
  (∀ w ∈ List.range n, w ∈ p ↔ Adj E v w) ∧
  ∀ x ∈ p, ∀ y ∈ p, Adj E x y ↔ Adj (pairs p) x y

instance (n : Nat) (E : List Edge) (v : Nat) (p : List Nat) : Decidable (FiniteLink n E v p) := by
  unfold FiniteLink; infer_instance

theorem finiteLink_to_Link {n : Nat} {E : List Edge} {v : Nat} {p : List Nat}
    (h : Valid n E) (hf : FiniteLink n E v p) : Link E v p := by
  refine ⟨hf.1,hf.2.1,?_,hf.2.2.2.2⟩
  intro w
  by_cases hw : w < n
  · exact hf.2.2.2.1 w (List.mem_range.mpr hw)
  · constructor
    · intro hm; exact False.elim (hw (hf.2.2.1 w hm))
    · intro ha; exact False.elim (hw (adj_bound h ha).2.1)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finite20 : ∀ v ∈ List.range 20, FiniteLink 20 E20 v (path20 v) := by decide

theorem link20 {v : Nat} (hv : v < 20) : Link E20 v (path20 v) :=
  finiteLink_to_Link valid20 (finite20 v (List.mem_range.mpr hv))

theorem local20 : LocallyLinear 20 E20 := fun v hv => ⟨path20 v,link20 hv⟩

theorem conn20 : Connected 20 E20 := by
  have r0 : Reach E20 0 0 := Reach.refl 0
  have r1 : Reach E20 0 1 := Reach.step r0 (show Adj E20 0 1 by decide)
  have r3 : Reach E20 0 3 := Reach.step r0 (show Adj E20 0 3 by decide)
  have r4 : Reach E20 0 4 := Reach.step r0 (show Adj E20 0 4 by decide)
  have r5 : Reach E20 0 5 := Reach.step r0 (show Adj E20 0 5 by decide)
  have r9 : Reach E20 0 9 := Reach.step r0 (show Adj E20 0 9 by decide)
  have r10 : Reach E20 0 10 := Reach.step r0 (show Adj E20 0 10 by decide)
  have r11 : Reach E20 0 11 := Reach.step r0 (show Adj E20 0 11 by decide)
  have r14 : Reach E20 0 14 := Reach.step r0 (show Adj E20 0 14 by decide)
  have r15 : Reach E20 0 15 := Reach.step r0 (show Adj E20 0 15 by decide)
  have r2 : Reach E20 0 2 := Reach.step r1 (show Adj E20 1 2 by decide)
  have r6 : Reach E20 0 6 := Reach.step r1 (show Adj E20 1 6 by decide)
  have r8 : Reach E20 0 8 := Reach.step r1 (show Adj E20 1 8 by decide)
  have r12 : Reach E20 0 12 := Reach.step r1 (show Adj E20 1 12 by decide)
  have r16 : Reach E20 0 16 := Reach.step r1 (show Adj E20 1 16 by decide)
  have r17 : Reach E20 0 17 := Reach.step r1 (show Adj E20 1 17 by decide)
  have r7 : Reach E20 0 7 := Reach.step r3 (show Adj E20 3 7 by decide)
  have r18 : Reach E20 0 18 := Reach.step r3 (show Adj E20 3 18 by decide)
  have r13 : Reach E20 0 13 := Reach.step r9 (show Adj E20 9 13 by decide)
  have r19 : Reach E20 0 19 := Reach.step r9 (show Adj E20 9 19 by decide)
  intro v hv
  have hv' : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 ∨ v = 11 ∨ v = 12 ∨ v = 13 ∨ v = 14 ∨ v = 15 ∨ v = 16 ∨ v = 17 ∨ v = 18 ∨ v = 19 := by omega
  rcases hv' with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption

-- Recursive ear chain, always using the edge from 0 to the last ear.
def endpoint : Nat → Nat
  | 0 => 14
  | k+1 => 20+k

def family : Nat → List Edge
  | 0 => E20
  | k+1 => ear (family k) (20+k) 0 (endpoint k)

def path0 : Nat → List Nat
  | 0 => path20 0
  | k+1 => path0 k ++ [20+k]

def pathEnd : Nat → List Nat
  | 0 => path20 14
  | k+1 => [endpoint k,0]

theorem endpoint_bound (k : Nat) : 0 < endpoint k ∧ endpoint k < 20+k := by
  cases k <;> simp [endpoint] <;> omega

theorem path0_last (k : Nat) : (path0 k).getLast? = some (endpoint k) := by
  cases k with
  | zero => decide
  | succ k => simp [path0, endpoint]

theorem pathEnd_last (k : Nat) : (pathEnd k).getLast? = some 0 := by
  cases k <;> rfl

theorem family_properties (k : Nat) :
    Valid (20+k) (family k) ∧ LocallyLinear (20+k) (family k) ∧
    Connected (20+k) (family k) ∧ Link (family k) 0 (path0 k) ∧
    Link (family k) (endpoint k) (pathEnd k) ∧ (family k).length = 2*(20+k)+3 := by
  induction k with
  | zero => exact ⟨valid20,local20,conn20,link20 (by decide),link20 (by decide),by decide⟩
  | succ k ih =>
    obtain ⟨hv,hl,hc,hp,hq,hlen⟩ := ih
    obtain ⟨hb0,hb⟩ := endpoint_bound k
    have ha : 0 < 20+k := by omega
    have hab : 0 ≠ endpoint k := by omega
    have hlp := path0_last k
    have hlq := pathEnd_last k
    have hem : endpoint k ∈ path0 k := by
      obtain ⟨r,hr⟩ := List.getLast?_eq_some_iff.mp hlp
      rw [hr]; simp
    have he := (hp.2.2.1 (endpoint k)).1 hem
    have hvalid := ear_valid hv ha hb hab
    have hlocal := ear_local hv hl ha hb hab hp hq hlp hlq
    have hconn := ear_connected (b := endpoint k) hc ha
    have hlink0 := ear_link_a hv ha hb hab hp hlp
    have hlinkEnd := ear_link_new hv ha hb hab he
    refine ⟨?_,?_,?_,?_,?_,?_⟩
    · exact hvalid
    · exact hlocal
    · exact hconn
    · exact hlink0
    · exact hlinkEnd
    · simp [family,ear,hlen]; omega

-- Component labels: 0 is the six-vertex separator; labels 1,2 are
-- the inner cycles, 3,...,8 the six ears.  New ears stay in component 3.
def color (v : Nat) : Nat :=
  if v < 4 ∨ v = 8 ∨ v = 9 then 0
  else if v < 8 then 1
  else if v < 14 then 2
  else if v < 20 then v-11
  else 3

theorem color_big {v : Nat} (hv : 20 ≤ v) : color v = 3 := by
  simp [color, show ¬v < 4 by omega, show v ≠ 8 by omega, show v ≠ 9 by omega,
    show ¬v < 8 by omega, show ¬v < 14 by omega, show ¬v < 20 by omega]

theorem color_endpoint (k : Nat) : color (endpoint k) = 3 := by
  cases k with
  | zero => decide
  | succ k => apply color_big; simp [endpoint]

instance (a b : Nat) : Decidable (Good a b) := by unfold Good; infer_instance

theorem good_symm {a b : Nat} : Good a b → Good b a := by
  unfold Good; grind

theorem good20edges : ∀ e ∈ E20, Good (color e.1) (color e.2) := by decide

theorem good_family (k : Nat) : ∀ u v, Adj (family k) u v → Good (color u) (color v) := by
  induction k with
  | zero =>
    intro u v h
    rcases h with h | h
    · exact good20edges (u,v) h
    · exact good_symm (good20edges (v,u) h)
  | succ k ih =>
    intro u v h
    change Adj (ear (family k) (20+k) 0 (endpoint k)) u v at h
    have hh := ear_adj.mp h
    clear h
    rcases hh with h | ⟨h,rfl⟩ | ⟨rfl,h⟩
    · exact ih u v h
    · rcases h with rfl | rfl
      · exact Or.inl (by decide)
      · have hb : color (endpoint k) = 3 := color_endpoint k
        have hn : color (20+k) = 3 := color_big (by omega)
        exact Or.inr (Or.inr (hb.trans hn.symm))
    · rcases h with rfl | rfl
      · exact Or.inr (Or.inl (by decide))
      · have hb : color (endpoint k) = 3 := color_endpoint k
        have hn : color (20+k) = 3 := color_big (by omega)
        exact Or.inr (Or.inr (hn.trans hb.symm))

theorem zero_count (k : Nat) : (List.range (20+k) |>.map color |>.count 0) = 6 := by
  induction k with
  | zero => decide
  | succ k ih =>
    have hn : color (20+k) = 3 := color_big (by omega)
    rw [show 20+(k+1)=20+k+1 by omega, List.range_succ, List.map_append]
    simp [ih,hn]

def colors : List Nat := [1,2,3,4,5,6,7,8]

theorem color_witness20 : ∀ c ∈ colors, c ≠ 0 ∧ ∃ v ∈ List.range 20, color v = c := by decide

theorem family_nontraceable (k : Nat) : ¬ HamiltonPath (20+k) (family k) := by
  apply separator_obstruction color (good_family k) colors (by decide)
  · intro c hm
    obtain ⟨hnz,v,hv,he⟩ := color_witness20 c hm
    exact ⟨hnz,v,by have := List.mem_range.mp hv; omega,he⟩
  · rw [zero_count]; decide

/-- Source-sharpness theorem: finite simple connected locally linear graphs,
with exactly n vertices and 2n+3 edges, which have no Hamilton path,
exist for every n >= 20. -/
theorem sharpness (n : Nat) (hn : 20 ≤ n) :
    ∃ E : List Edge, Valid n E ∧ Connected n E ∧ LocallyLinear n E ∧
      E.length = 2*n+3 ∧ ¬ HamiltonPath n E := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hn
  obtain ⟨hv,hl,hc,_,_,hm⟩ := family_properties k
  exact ⟨family k,hv,hc,hl,hm,family_nontraceable k⟩

#print axioms sharpness
#print axioms separator_obstruction
#print axioms family_properties
#print axioms family_nontraceable
end LocallyLinear40
