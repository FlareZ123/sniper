import Std

namespace StrongArboricity42

/-- A finite pigeonhole argument using the actual finite ordinal. -/
theorem fin_injection_bound {m n : Nat} (f : Fin m → Fin n)
    (hf : Function.Injective f) : m ≤ n := by
  have h : ((List.finRange m).map f).Nodup :=
    (List.nodup_finRange m).map f (fun a b hn he => hn (hf he))
  have hs : (List.finRange m).map f ⊆ List.finRange n := by
    intro x hx
    exact List.mem_finRange x
  have hh := h.length_le_of_subset hs
  simpa using hh

/-- Base-q code for an ordered finite tuple. -/
def tupleCode {q : Nat} : (k : Nat) → (Fin k → Fin q) → Fin (q^k)
  | 0, _ => ⟨0, by simp⟩
  | k+1, f =>
    let r := tupleCode k (fun i => f i.succ)
    ⟨(f 0).val + q * r.val, by
      have hf := (f 0).isLt
      have hr := r.isLt
      rw [Nat.pow_succ, Nat.mul_comm (q^k) q]
      calc
        (f 0).val + q * r.val < q + q * r.val := Nat.add_lt_add_right hf _
        _ = q * (r.val + 1) := by rw [Nat.mul_add]; omega
        _ ≤ q * q^k := Nat.mul_le_mul_left q (by omega)⟩

theorem tupleCode_inj {q : Nat} (hq : 0 < q) (k : Nat) :
    Function.Injective (tupleCode (q := q) k) := by
  induction k with
  | zero =>
    intro f g h
    funext i
    exact Fin.elim0 i
  | succ k ih =>
    intro f g he
    have hv := congrArg Fin.val he
    change (f 0).val + q * (tupleCode k (fun i => f i.succ)).val =
      (g 0).val + q * (tupleCode k (fun i => g i.succ)).val at hv
    have h0 := congrArg (fun x : Nat => x % q) hv
    simp only [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (f 0).isLt,
      Nat.mod_eq_of_lt (g 0).isLt] at h0
    have ht := congrArg (fun x : Nat => x / q) hv
    simp only [Nat.add_mul_div_left _ _ hq, Nat.div_eq_of_lt (f 0).isLt,
      Nat.div_eq_of_lt (g 0).isLt, Nat.zero_add] at ht
    have hr := ih (Fin.ext ht)
    funext i
    refine Fin.cases ?_ (fun j => congrFun hr j) i
    exact Fin.ext h0

/-- A repeated tuple when more than q^k vertices are supplied. -/
theorem twin_exists {q k n : Nat} (hq : 0 < q) (hn : q^k < n)
    (f : Fin n → Fin k → Fin q) :
    ∃ b b' : Fin n, b < b' ∧ ∀ i, f b i = f b' i := by
  classical
  apply Classical.byContradiction
  intro hnopair
  have hinj : Function.Injective (fun b => tupleCode k (f b)) := by
    intro b b' he
    have ht := tupleCode_inj hq k he
    apply Classical.byContradiction
    intro hne
    cases Nat.lt_or_gt_of_ne (show b.val ≠ b'.val from fun h => hne (Fin.ext h)) with
    | inl hlt => exact hnopair ⟨b, b', hlt, fun i => congrFun ht i⟩
    | inr hgt => exact hnopair ⟨b', b, hgt, fun i => (congrFun ht i).symm⟩
  exact Nat.not_le_of_lt hn (fin_injection_bound _ hinj)

/-- The active gadget vertices are x(u,v,j) for u<v. The remaining finitely
many constructor values are isolated, hence irrelevant to both arboricities.
The Boolean parameter joins A into a clique for the smaller-base variant. -/
inductive Vertex (k n t : Nat) where
  | a : Fin k → Vertex k n t
  | b : Fin n → Vertex k n t
  | x : Fin n → Fin n → Fin t → Vertex k n t
  deriving DecidableEq

open Vertex

def Adj {k n t : Nat} (cliqueA : Bool) : Vertex k n t → Vertex k n t → Prop
  | a i, a j => cliqueA = true ∧ i ≠ j
  | a _, b _ | b _, a _ => True
  | b w, x u v _ | x u v _, b w => u < v ∧ (w = u ∨ w = v)
  | x u v i, x u' v' j => u = u' ∧ v = v' ∧ u < v ∧ i ≠ j
  | _, _ => False

theorem adj_symm {k n t : Nat} {s : Bool} (u v : Vertex k n t) :
    Adj s u v → Adj s v u := by
  cases u <;> cases v <;> simp [Adj] <;> grind

theorem adj_irrefl {k n t : Nat} {s : Bool} (u : Vertex k n t) : ¬ Adj s u u := by
  cases u <;> simp [Adj]

/-- An edge colouring is specified symmetrically on ordered adjacent pairs. -/
def SymColor {V : Type} {q : Nat} (A : V → V → Prop) (C : V → V → Fin q) : Prop :=
  ∀ u v, A u v → C u v = C v u

/-- A list of consecutive edges of a relation. -/
def Chain {V : Type} (R : V → V → Prop) : List V → Prop
  | [] | [_] => True
  | u::v::xs => R u v ∧ Chain R (v::xs)

/-- Literal simple monochromatic paths, including the edge condition. -/
def MonoPath {V : Type} {q : Nat} (A : V → V → Prop)
    (C : V → V → Fin q) (c : Fin q) (l : List V) : Prop :=
  Chain (fun u v => A u v ∧ C u v = c) l

/-- Exact source definition: every simple path of length at least two with
adjacent endpoints must not be monochromatic. Such a path is a broken cycle. -/
def Strong {V : Type} {q : Nat} (A : V → V → Prop) (C : V → V → Fin q) : Prop :=
  ∀ (u v : V) (mid : List V) (c : Fin q), mid ≠ [] →
    (u :: mid ++ [v]).Nodup → A u v → ¬ MonoPath A C c (u :: mid ++ [v])

/-- The lower-bound argument on the actual finite graph, for arbitrary k,t,q,n.
It uses only broken triangles and broken four-cycles, and no counting axioms. -/
theorem lower_from_twins {k n t q : Nat} {s : Bool}
    (hkt : q < k+t)
    (C : Vertex k n t → Vertex k n t → Fin q)
    (hSym : SymColor (Adj s) C) (hStrong : Strong (Adj s) C)
    (u v : Fin n) (huv : u < v)
    (htwin : ∀ i : Fin k, C (a i) (Vertex.b u) = C (a i) (Vertex.b v)) : False := by
  have huvne : u ≠ v := fun h => (Nat.lt_irrefl u.val) (by simp [h] at huv)
  have hbase : Function.Injective (fun i : Fin k => C (a i) (Vertex.b u)) := by
    intro i j he
    apply Classical.byContradiction
    intro hij
    -- a_i - b_u - a_j - b_v, closing with a_i-b_v
    apply hStrong (a i) (Vertex.b v) [Vertex.b u, a j] (C (a i) (Vertex.b u))
    · simp
    · simp [hij, huvne]
    · trivial
    · have h1 := (hSym (a j) (Vertex.b u) trivial).symm.trans he.symm
      have h2 := (htwin j).symm.trans he.symm
      simp [MonoPath, Chain, Adj, h1, h2]
  have hspoke : Function.Injective (fun i : Fin t => C (Vertex.b u) (x u v i)) := by
    intro i j he
    apply Classical.byContradiction
    intro hij
    apply hStrong (x u v i) (x u v j) [Vertex.b u] (C (Vertex.b u) (x u v i))
    · simp
    · simp [hij]
    · exact ⟨rfl, rfl, huv, hij⟩
    · have h1 := (hSym (Vertex.b u) (x u v i) ⟨huv, Or.inl rfl⟩).symm
      simp [MonoPath, Chain, Adj, huv, h1, he.symm]
  have hdis : ∀ (i : Fin k) (j : Fin t), C (a i) (Vertex.b u) ≠ C (Vertex.b u) (x u v j) := by
    intro i j he
    apply hStrong (x u v j) (Vertex.b v) [Vertex.b u, a i] (C (a i) (Vertex.b u))
    · simp
    · simp [huvne]
    · exact ⟨huv, Or.inr rfl⟩
    · have h1 := (hSym (Vertex.b u) (x u v j) ⟨huv, Or.inl rfl⟩).symm.trans he.symm
      have h2 := (hSym (a i) (Vertex.b u) trivial).symm
      have h3 := (htwin i).symm
      simp [MonoPath, Chain, Adj, huv, h1, h2, h3]
  let L : List (Fin q) := (List.finRange k).map (fun i => C (a i) (Vertex.b u)) ++
    (List.finRange t).map (fun i => C (Vertex.b u) (x u v i))
  have hL : L.Nodup := by
    unfold L
    rw [List.nodup_iff_pairwise_ne, List.pairwise_append]
    refine ⟨(List.nodup_finRange k).map _ (fun a b hne h => hne (hbase h)),
      (List.nodup_finRange t).map _ (fun a b hne h => hne (hspoke h)), ?_⟩
    intro a ha b hb
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp ha
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp hb
    exact hdis i j
  have hLsub : L ⊆ List.finRange q := fun c _ => List.mem_finRange c
  have hLen := hL.length_le_of_subset hLsub
  have hLen' : k+t ≤ q := by simpa [L] using hLen
  omega

theorem literal_lower {k n t q : Nat} {s : Bool}
    (hq : 0 < q) (hn : q^k < n) (hkt : q < k+t)
    (C : Vertex k n t → Vertex k n t → Fin q)
    (hSym : SymColor (Adj s) C) : ¬ Strong (Adj s) C := by
  intro hStrong
  obtain ⟨u,v,huv,htwin⟩ := twin_exists hq hn (fun b i => C (a i) (Vertex.b b))
  exact lower_from_twins hkt C hSym hStrong u v huv htwin

/-- Literal k=4, t=5, q=8 counterexample lower bound. -/
theorem no_eight_strong (C : Vertex 4 4097 5 → Vertex 4 4097 5 → Fin 8)
    (hC : SymColor (Adj false) C) : ¬ Strong (Adj false) C :=
  literal_lower (by decide) (by decide) (by decide) C hC

#print axioms fin_injection_bound
#print axioms tupleCode_inj
#print axioms twin_exists
#print axioms adj_symm
#print axioms adj_irrefl
#print axioms literal_lower
#print axioms no_eight_strong



/-- The ordinary woody condition: no monochromatic simple cycle. -/
def Woody {V : Type} {q : Nat} (A : V → V → Prop) (C : V → V → Fin q) : Prop :=
  ∀ (u v : V) (mid : List V) (c : Fin q), mid ≠ [] →
    (u :: mid ++ [v]).Nodup → A u v → C u v = c →
    ¬ MonoPath A C c (u :: mid ++ [v])

/-- Every monochromatic edge changes height, and every vertex has at most one
monochromatic neighbor of lower height. This is a rooted-forest certificate. -/
def Ranked {V : Type} {q : Nat} (A : V → V → Prop) (C : V → V → Fin q)
    (rank : Fin q → V → Nat) : Prop :=
  (∀ c u v, A u v → C u v = c → rank c u ≠ rank c v) ∧
  (∀ c u v w, A u v → A u w → C u v = c → C u w = c →
    rank c v < rank c u → rank c w < rank c u → v = w)

private theorem chain_first {V : Type} {R : V → V → Prop} (u v : V) (mid : List V)
    (hc : Chain R (u :: mid ++ [v])) :
    ∃ w, w ∈ mid ++ [v] ∧ R u w := by
  cases mid with
  | nil => exact ⟨v, by simp, hc.1⟩
  | cons a xs => exact ⟨a, by simp, hc.1⟩

private theorem chain_last {V : Type} {R : V → V → Prop} (u v : V) (mid : List V)
    (hc : Chain R (u :: mid ++ [v])) :
    ∃ w, w ∈ u :: mid ∧ R w v := by
  induction mid generalizing u with
  | nil => exact ⟨u, by simp, hc.1⟩
  | cons a xs ih =>
    obtain ⟨w, hw, hr⟩ := ih a hc.2
    exact ⟨w, List.mem_cons_of_mem u hw, hr⟩

private theorem chain_inner {V : Type} {R : V → V → Prop}
    (hSym : ∀ a b, R a b → R b a) (u v : V) (mid : List V) (x : V)
    (hx : x ∈ mid) (hd : (u :: mid ++ [v]).Nodup) (hc : Chain R (u :: mid ++ [v])) :
    ∃ a b, a ≠ b ∧ a ∈ u :: mid ++ [v] ∧ b ∈ u :: mid ++ [v] ∧ R x a ∧ R x b := by
  induction mid generalizing u with
  | nil => simp at hx
  | cons a xs ih =>
    have hd' := List.nodup_cons.mp hd
    rcases List.mem_cons.mp hx with he | hx'
    · subst x
      obtain ⟨b, hb, hr⟩ := chain_first a v xs hc.2
      have hun : u ≠ b := by
        intro e
        apply hd'.1
        rw [e]
        exact List.mem_cons_of_mem a hb
      exact ⟨u, b, hun, by simp, List.mem_cons_of_mem u (List.mem_cons_of_mem a hb), hSym _ _ hc.1, hr⟩
    · obtain ⟨b,c,hne,hb,hc',hxb,hxc⟩ := ih a hx' hd'.2 hc.2
      exact ⟨b,c,hne,List.mem_cons_of_mem u hb,List.mem_cons_of_mem u hc',hxb,hxc⟩

private theorem cycle_neighbors {V : Type} {R : V → V → Prop}
    (hSym : ∀ a b, R a b → R b a) (u v : V) (mid : List V) (x : V)
    (hm : mid ≠ []) (hx : x ∈ u :: mid ++ [v])
    (hd : (u :: mid ++ [v]).Nodup) (hc : Chain R (u :: mid ++ [v]))
    (hclose : R u v) :
    ∃ a b, a ≠ b ∧ a ∈ u :: mid ++ [v] ∧ b ∈ u :: mid ++ [v] ∧ R x a ∧ R x b := by
  rcases List.mem_cons.mp hx with he | hx'
  · subst x
    cases mid with
    | nil => exact False.elim (hm rfl)
    | cons a xs =>
      have hav : a ≠ v := by
        have hd' := List.nodup_cons.mp (List.nodup_cons.mp hd).2
        intro e
        apply hd'.1
        simp [e]
      exact ⟨a,v,hav,by simp,by simp,hc.1,hclose⟩
  · rcases List.mem_append.mp hx' with hmid | hend
    · exact chain_inner hSym u v mid x hmid hd hc
    · have he : x = v := by simpa using hend
      subst x
      cases mid with
      | nil => exact False.elim (hm rfl)
      | cons a xs =>
        obtain ⟨b,hb,hbv⟩ := chain_last a v xs hc.2
        have hub : u ≠ b := by
          intro e
          apply (List.nodup_cons.mp hd).1
          rw [e]
          exact List.mem_append_left _ hb
        exact ⟨u,b,hub,by simp,List.mem_cons_of_mem u (List.mem_append_left _ hb),hSym _ _ hclose,hSym _ _ hbv⟩

/-- The rooted certificate implies the exact ordinary arboricity condition.
Take a vertex of maximal rank on a hypothetical simple monochromatic cycle. -/
theorem ranked_woody {V : Type} {q : Nat} {A : V → V → Prop} {C : V → V → Fin q}
    {rank : Fin q → V → Nat} (hA : ∀ u v, A u v → A v u)
    (hC : SymColor A C) (hRank : Ranked A C rank) : Woody A C := by
  intro u v mid c hm hd hclose hcolor hpath
  let R := fun a b => A a b ∧ C a b = c
  have hs : ∀ a b, R a b → R b a := by
    intro a b h
    exact ⟨hA _ _ h.1, (hC _ _ h.1).symm.trans h.2⟩
  let L := u :: mid ++ [v]
  let x := L.maxOn (rank c) (by simp [L])
  have hx : x ∈ L := List.maxOn_mem
  obtain ⟨a,b,hab,ha,hb,hxa,hxb⟩ := cycle_neighbors hs u v mid x hm hx hd hpath ⟨hclose,hcolor⟩
  have hla : rank c a ≤ rank c x := List.le_apply_maxOn_of_mem ha
  have hlb : rank c b ≤ rank c x := List.le_apply_maxOn_of_mem hb
  have hneA := hRank.1 c x a hxa.1 hxa.2
  have hneB := hRank.1 c x b hxb.1 hxb.2
  exact hab (hRank.2 c x a b hxa.1 hxb.1 hxa.2 hxb.2 (by omega) (by omega))

#print axioms ranked_woody


/-- The seven-vertex local gadget: roots 0,1 and clique vertices 2..6. -/
abbrev LocalAdj (i j : Fin 7) : Prop := i ≠ j ∧ (2 ≤ i.val ∨ 2 ≤ j.val)

def localColor (i j : Fin 7) : Fin 4 :=
  let a := min i.val j.val
  let b := max i.val j.val
  if a = 0 then (if b = 2 then 0 else 2)
  else if a = 1 then (if b = 2 then 1 else 3)
  else if b = a+1 then 0
  else if a = 2 ∧ b = 6 then 2
  else if a = 2 ∧ b = 5 then 3
  else 1

def localHeight (c : Fin 4) (i : Fin 7) : Nat :=
  if i.val < 2 then 1
  else if c.val = 0 then i.val
  else if c.val = 1 then
    if i.val = 2 then 2 else if i.val = 4 then 3 else if i.val = 6 then 4
    else if i.val = 3 then 5 else 6
  else if i.val = 2 then 3 else 2

-- All checks below use kernel reduction, not native_decide.
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem local_change : ∀ (c : Fin 4) (i j : Fin 7), LocalAdj i j →
    localColor i j = c → localHeight c i ≠ localHeight c j := by
  decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem local_parent : ∀ (c : Fin 4) (i j l : Fin 7), LocalAdj i j → LocalAdj i l →
    localColor i j = c → localColor i l = c →
    localHeight c j < localHeight c i → localHeight c l < localHeight c i → j = l := by
  decide

theorem local_color_symm (i j : Fin 7) : localColor i j = localColor j i := by
  simp [localColor, Nat.min_comm, Nat.max_comm]

def xi (i : Fin 5) : Fin 7 := ⟨i.val+2, by omega⟩

theorem xi_inj {i j : Fin 5} (h : xi i = xi j) : i = j := by
  apply Fin.ext
  have hh := congrArg Fin.val h
  simp [xi] at hh
  omega

theorem local_x_height : ∀ (c : Fin 4) (i : Fin 5), 2 ≤ localHeight c (xi i) := by
  decide

/-- Explicit four-forest colouring, valid even when A is made a clique. -/
def color4 {n : Nat} : Vertex 4 n 5 → Vertex 4 n 5 → Fin 4
  | a i, a j => if i.val ≤ j.val then i else j
  | a i, b _ | b _, a i => i
  | b w, x u _ i | x u _ i, b w => localColor (if w = u then 0 else 1) (xi i)
  | x _ _ i, x _ _ j => localColor (xi i) (xi j)
  | _, _ => 0

def rank4 {n : Nat} (c : Fin 4) : Vertex 4 n 5 → Nat
  | a i => if i = c then 0 else 1
  | b _ => 1
  | x _ _ i => localHeight c (xi i)

theorem color4_symm {n : Nat} {s : Bool} : SymColor (Adj s) (@color4 n) := by
  intro u v _
  cases u <;> cases v <;> simp [color4,local_color_symm]
  split <;> split <;> first | rfl | apply Fin.ext <;> omega

/-- Local vertex index for a given pair of hubs. It is injective on the
neighbors of a fixed clique vertex of that gadget. -/
def idx {n : Nat} (u : Fin n) : Vertex 4 n 5 → Fin 7
  | b w => if w = u then 0 else 1
  | x _ _ i => xi i
  | a _ => 0

private theorem neighbor_local {n : Nat} {s : Bool} (u v : Fin n) (i : Fin 5)
    (w : Vertex 4 n 5) (c : Fin 4) (hw : Adj s (x u v i) w) :
    LocalAdj (xi i) (idx u w) ∧
    color4 (x u v i) w = localColor (xi i) (idx u w) ∧
    rank4 c w = localHeight c (idx u w) := by
  cases w with
  | a j => contradiction
  | b z =>
    have hh : u < v ∧ (z = u ∨ z = v) := hw
    have ne : v ≠ u := fun h => (Nat.lt_irrefl u.val) (by simp [h] at hh)
    rcases hh.2 with he | he
    · subst z
      have hx : xi i ≠ (0 : Fin 7) := by intro h; have := congrArg Fin.val h; simp [xi] at this
      refine ⟨?_,?_,?_⟩
      · simpa [idx] using (show LocalAdj (xi i) 0 from ⟨hx,Or.inl (by simp [xi])⟩)
      · simp [color4,idx,local_color_symm]
      · simp [rank4,idx,localHeight]
    · subst z
      have hx : xi i ≠ (1 : Fin 7) := by intro h; have := congrArg Fin.val h; simp [xi] at this
      refine ⟨?_,?_,?_⟩
      · simpa [idx,ne] using (show LocalAdj (xi i) 1 from ⟨hx,Or.inl (by simp [xi])⟩)
      · simp [color4,idx,local_color_symm,ne]
      · simp [rank4,idx,localHeight,ne]
  | x u' v' j =>
    have hh : u = u' ∧ v = v' ∧ u < v ∧ i ≠ j := hw
    have hx : xi i ≠ xi j := fun h => hh.2.2.2 (xi_inj h)
    refine ⟨⟨hx,Or.inl (by simp [xi])⟩,rfl,rfl⟩

private theorem idx_inj_neighbors {n : Nat} {s : Bool} (u v : Fin n) (i : Fin 5)
    (w z : Vertex 4 n 5) (hw : Adj s (x u v i) w) (hz : Adj s (x u v i) z)
    (he : idx u w = idx u z) : w = z := by
  cases w with
  | a j => contradiction
  | b w =>
    have hw' : u < v ∧ (w = u ∨ w = v) := hw
    cases z with
    | a j => contradiction
    | b z =>
      have hz' : u < v ∧ (z = u ∨ z = v) := hz
      have ne : v ≠ u := fun h => (Nat.lt_irrefl u.val) (by simp [h] at hw')
      rcases hw'.2 with hw'' | hw'' <;> rcases hz'.2 with hz'' | hz'' <;>
        simp_all [idx]
    | x u' v' j =>
      have hh := congrArg Fin.val he
      simp [idx,xi] at hh
      split at hh <;> omega
  | x u' v' j =>
    have hw' : u = u' ∧ v = v' ∧ u < v ∧ i ≠ j := hw
    cases z with
    | a l => contradiction
    | b z =>
      have hh := congrArg Fin.val he
      simp [idx,xi] at hh
      split at hh <;> omega
    | x u'' v'' l =>
      have hz' : u = u'' ∧ v = v'' ∧ u < v ∧ i ≠ l := hz
      have hjl : j = l := xi_inj he
      simp_all

private theorem a_lower {n : Nat} {s : Bool} (c i : Fin 4) (w : Vertex 4 n 5)
    (ha : Adj s (a i) w) (hc : color4 (a i) w = c)
    (hr : rank4 c w < rank4 (n := n) c (a i)) : w = a c := by
  cases w with
  | a j =>
    by_cases hj : j = c
    · simp [hj]
    · simp [rank4,hj] at hr
      split at hr <;> omega
  | b j =>
    simp [rank4] at hr
    split at hr <;> omega
  | x u v j => contradiction

private theorem b_lower {n : Nat} {s : Bool} (c : Fin 4) (i : Fin n) (w : Vertex 4 n 5)
    (ha : Adj s (b i) w) (hc : color4 (b i) w = c)
    (hr : rank4 c w < rank4 c (b i)) : w = a c := by
  cases w with
  | a j => simpa [color4] using hc
  | b j => contradiction
  | x u v j =>
    have hh := local_x_height c j
    simp [rank4] at hr
    omega

private theorem base_a_change {n : Nat} {s : Bool} (c i : Fin 4) (w : Vertex 4 n 5)
    (ha : Adj s (a i) w) (hc : color4 (a i) w = c) : rank4 (n := n) c (a i) ≠ rank4 c w := by
  cases w with
  | a j =>
    have hne : i ≠ j := ha.2
    change (if i.val ≤ j.val then i else j) = c at hc
    by_cases hle : i.val ≤ j.val
    · rw [if_pos hle] at hc
      rw [←hc]
      simp [rank4,Ne.symm hne]
    · rw [if_neg hle] at hc
      rw [←hc]
      simp [rank4,hne]
  | b j =>
    change i = c at hc
    subst c
    simp [rank4]
  | x u v j => contradiction

private theorem base_b_change {n : Nat} {s : Bool} (c : Fin 4) (i : Fin n) (w : Vertex 4 n 5)
    (ha : Adj s (b i) w) (hc : color4 (b i) w = c) : rank4 c (b i) ≠ rank4 c w := by
  cases w with
  | a j =>
    change j = c at hc
    subst c
    simp [rank4]
  | b j => contradiction
  | x u v j =>
    have hh := local_x_height c j
    simp [rank4]
    omega

theorem explicit_four_ranked {n : Nat} (s : Bool) : Ranked (Adj s) (@color4 n) rank4 := by
  constructor
  · intro c u w ha hc
    cases u with
    | a i => exact base_a_change c i w ha hc
    | b i => exact base_b_change c i w ha hc
    | x u v i =>
      obtain ⟨he,hcol,hr⟩ := neighbor_local u v i w c ha
      have hh := local_change c (xi i) (idx u w) he (hcol.symm.trans hc)
      rw [hr]
      exact hh
  · intro c u w z hw hz hcw hcz hrw hrz
    cases u with
    | a i => exact (a_lower c i w hw hcw hrw).trans (a_lower c i z hz hcz hrz).symm
    | b i => exact (b_lower c i w hw hcw hrw).trans (b_lower c i z hz hcz hrz).symm
    | x u v i =>
      obtain ⟨hew,hcolw,hrw'⟩ := neighbor_local u v i w c hw
      obtain ⟨hez,hcolz,hrz'⟩ := neighbor_local u v i z c hz
      rw [hrw'] at hrw
      rw [hrz'] at hrz
      have hh := local_parent c (xi i) (idx u w) (idx u z) hew hez
        (hcolw.symm.trans hcw) (hcolz.symm.trans hcz)
        hrw hrz
      exact idx_inj_neighbors u v i w z hw hz hh

/-- The same literal graph admitting a four-colour forest decomposition. -/
theorem literal_four_woody {n : Nat} (s : Bool) :
    ∃ C : Vertex 4 n 5 → Vertex 4 n 5 → Fin 4, SymColor (Adj s) C ∧ Woody (Adj s) C :=
  ⟨color4, color4_symm, ranked_woody adj_symm color4_symm (explicit_four_ranked s)⟩

/-- Direct formal counterexample to the factor-two inequality, no Nash-Williams
assumption and no abstract oracle: a four-colour woody colouring exists and
no eight-colour strongly woody colouring exists. -/
theorem factor_two_counterexample :
    (∃ C : Vertex 4 4097 5 → Vertex 4 4097 5 → Fin 4,
      SymColor (Adj false) C ∧ Woody (Adj false) C) ∧
    (∀ C : Vertex 4 4097 5 → Vertex 4 4097 5 → Fin 8,
      SymColor (Adj false) C → ¬ Strong (Adj false) C) :=
  ⟨literal_four_woody false,no_eight_strong⟩

#print axioms local_change
#print axioms local_parent
#print axioms explicit_four_ranked
#print axioms literal_four_woody
#print axioms factor_two_counterexample
/-- Delete one forbidden digit and compress the remaining alphabet. -/
def dropDigit {q : Nat} (a b : Fin (q+1)) (h : b ≠ a) : Fin q :=
  ⟨if b.val < a.val then b.val else b.val-1, by
    have hb := b.isLt
    have ha := a.isLt
    have hne : b.val ≠ a.val := fun e => h (Fin.ext e)
    split <;> omega⟩

theorem dropDigit_inj {q : Nat} (a b c : Fin (q+1)) (hb : b ≠ a) (hc : c ≠ a)
    (he : dropDigit a b hb = dropDigit a c hc) : b = c := by
  apply Fin.ext
  have hbn : b.val ≠ a.val := fun e => hb (Fin.ext e)
  have hcn : c.val ≠ a.val := fun e => hc (Fin.ext e)
  have hh := congrArg Fin.val he
  simp only [dropDigit] at hh
  split at hh <;> split at hh <;> omega

/-- Avoiding three distinct colours compresses an eight-colour alphabet to five. -/
def avoidThree (a b c x : Fin 8) (hab : b ≠ a) (hac : c ≠ a) (hbc : c ≠ b)
    (hxa : x ≠ a) (hxb : x ≠ b) (hxc : x ≠ c) : Fin 5 :=
  let b' := dropDigit a b hab
  let c' := dropDigit a c hac
  let x' := dropDigit a x hxa
  have hcb' : c' ≠ b' := fun e => hbc (dropDigit_inj a c b hac hab e)
  have hxb' : x' ≠ b' := fun e => hxb (dropDigit_inj a x b hxa hab e)
  have hxc' : x' ≠ c' := fun e => hxc (dropDigit_inj a x c hxa hac e)
  let c'' := dropDigit b' c' hcb'
  let x'' := dropDigit b' x' hxb'
  have hxc'' : x'' ≠ c'' := fun e => hxc' (dropDigit_inj b' x' c' hxb' hcb' e)
  dropDigit c'' x'' hxc''

theorem avoidThree_inj (a b c x y : Fin 8) (hab : b ≠ a) (hac : c ≠ a) (hbc : c ≠ b)
    (hxa : x ≠ a) (hxb : x ≠ b) (hxc : x ≠ c)
    (hya : y ≠ a) (hyb : y ≠ b) (hyc : y ≠ c)
    (he : avoidThree a b c x hab hac hbc hxa hxb hxc =
      avoidThree a b c y hab hac hbc hya hyb hyc) : x = y := by
  unfold avoidThree at he
  apply dropDigit_inj a x y hxa hya
  apply dropDigit_inj (dropDigit a b hab)
  apply dropDigit_inj (dropDigit (dropDigit a b hab) (dropDigit a c hac) _)
  exact he

/-- In a strong colouring, two spokes to adjacent distinct neighbours differ. -/
theorem triangle_different {V : Type} [DecidableEq V] {q : Nat} {A : V → V → Prop}
    {C : V → V → Fin q} (hs : SymColor A C) (h : Strong A C)
    (u v w : V) (huv : u ≠ v) (huw : u ≠ w) (hvw : v ≠ w)
    (av : A u v) (aw : A u w) (ac : A v w) (av' : A v u) : C u v ≠ C u w := by
  intro he
  apply h v w [u] (C u v)
  · simp
  · simp [Ne.symm huv, hvw, huw]
  · exact ac
  · simp [MonoPath, Chain, av', aw, (hs u v av).symm, he]

def nextA (i : Fin 4) (j : Fin 3) : Fin 4 := ⟨(i.val + j.val + 1) % 4, Nat.mod_lt _ (by decide)⟩
private theorem nextA_ne : ∀ i j, nextA i j ≠ i := by decide
private theorem nextA_inj : ∀ i (j l : Fin 3), j ≠ l → nextA i j ≠ nextA i l := by decide

theorem compressed_lower {n : Nat} (hn : 625 < n)
    (C : Vertex 4 n 5 → Vertex 4 n 5 → Fin 8) (hs : SymColor (Adj true) C) :
    ¬ Strong (Adj true) C := by
  intro h
  let forbidden (i : Fin 4) (j : Fin 3) := C (a i) (a (nextA i j))
  have hf : ∀ i (j l : Fin 3), j ≠ l → forbidden i j ≠ forbidden i l := by
    intro i j l hne
    exact triangle_different hs h (a i) (a (nextA i j)) (a (nextA i l))
      (by simp [Ne.symm (nextA_ne i j)]) (by simp [Ne.symm (nextA_ne i l)])
      (by simp [nextA_inj i j l hne]) ⟨rfl, Ne.symm (nextA_ne i j)⟩
      ⟨rfl, Ne.symm (nextA_ne i l)⟩ ⟨rfl,nextA_inj i j l hne⟩ ⟨rfl,nextA_ne i j⟩
  have hg : ∀ (u : Fin n) (i : Fin 4) (j : Fin 3), C (a i) (b u) ≠ forbidden i j := by
    intro u i j
    exact triangle_different hs h (a i) (b u) (a (nextA i j))
      (by simp) (by simp [Ne.symm (nextA_ne i j)]) (by simp)
      trivial ⟨rfl, Ne.symm (nextA_ne i j)⟩ trivial trivial
  let code (u : Fin n) (i : Fin 4) : Fin 5 :=
    avoidThree (forbidden i 0) (forbidden i 1) (forbidden i 2) (C (a i) (b u))
      (hf i 1 0 (by decide)) (hf i 2 0 (by decide)) (hf i 2 1 (by decide))
      (hg u i 0) (hg u i 1) (hg u i 2)
  obtain ⟨u,v,huv,ht⟩ := twin_exists (q := 5) (k := 4) (by decide) (by simpa using hn) code
  apply lower_from_twins (by decide) C hs h u v huv
  intro i
  exact avoidThree_inj _ _ _ _ _ _ _ _ _ _ _ _ _ _ (ht i)

/-- The vertex universe is finite, including the inactive isolated constructors. -/
def allVertices (k n t : Nat) : List (Vertex k n t) :=
  (List.finRange k).map a ++ (List.finRange n).map b ++
  (List.finRange n).flatMap (fun u => (List.finRange n).flatMap (fun v => (List.finRange t).map (x u v)))

theorem mem_allVertices {k n t : Nat} (v : Vertex k n t) : v ∈ allVertices k n t := by
  cases v <;> simp [allVertices, List.mem_finRange]

/-- The clique-anchor improvement: four forests exist but eight strong colours do not. -/
theorem reduced_factor_two_counterexample :
    (∃ C : Vertex 4 626 5 → Vertex 4 626 5 → Fin 4,
      SymColor (Adj true) C ∧ Woody (Adj true) C) ∧
    (∀ C : Vertex 4 626 5 → Vertex 4 626 5 → Fin 8,
      SymColor (Adj true) C → ¬ Strong (Adj true) C) :=
  ⟨literal_four_woody true, compressed_lower (by decide)⟩

#print axioms mem_allVertices
#print axioms compressed_lower
#print axioms reduced_factor_two_counterexample

end StrongArboricity42
