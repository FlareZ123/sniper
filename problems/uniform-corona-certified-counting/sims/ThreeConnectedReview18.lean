import Std

/-! Independent all-order edge-cut verification of three-terminal substitution.
An edge list has one entry for each undirected edge; crossing counts do not
use a graph-library connectivity oracle.  The theorem also works for
multigraphs, counting edge occurrences. -/
namespace ThreeConnectedReview18

abbrev Edges (V : Type) := List (V × V)

def diff (a b : Bool) : Nat := if a = b then 0 else 1

def cut {V : Type} (es : Edges V) (f : V → Bool) : Nat :=
  (es.map fun e => diff (f e.1) (f e.2)).sum

def split {V : Type} (f : V → Bool) : Prop := ∃ x y, f x ≠ f y

def cut3 {V : Type} (es : Edges V) : Prop :=
  ∀ f : V → Bool, split f → 3 ≤ cut es f

def emap {V W : Type} (g : V → W) (es : Edges V) : Edges W :=
  es.map fun (a,b) => (g a,g b)

@[simp] theorem cut_nil {V : Type} (f : V → Bool) : cut [] f = 0 := rfl
@[simp] theorem cut_cons {V : Type} (e : V × V) (es : Edges V) (f : V → Bool) :
    cut (e :: es) f = diff (f e.1) (f e.2) + cut es f := rfl
@[simp] theorem cut_append {V : Type} (es fs : Edges V) (f : V → Bool) :
    cut (es ++ fs) f = cut es f + cut fs f := by simp [cut,List.map_append,List.sum_append]
@[simp] theorem cut_emap {V W : Type} (es : Edges V) (g : V → W) (f : W → Bool) :
    cut (emap g es) f = cut es (f ∘ g) := by simp [cut,emap,List.map_map,Function.comp_def]

@[simp] theorem diff_self (a : Bool) : diff a a = 0 := by simp [diff]
theorem diff_symm (a b : Bool) : diff a b = diff b a := by cases a <;> cases b <;> decide

def apex {V : Type} (f : V → Bool) (x : Bool) : V ⊕ Unit → Bool
  | .inl v => f v
  | .inr _ => x

def cone {V : Type} (es : Edges V) (a b c : V) : Edges (V ⊕ Unit) :=
  emap Sum.inl es ++ [(.inl a,.inr ()),(.inl b,.inr ()),(.inl c,.inr ())]

def glue {V U : Type} (es : Edges V) (fs : Edges U)
    (a b c : V) (x y z : U) : Edges (V ⊕ U) :=
  emap Sum.inl es ++ emap Sum.inr fs ++
  [(.inl a,.inr x),(.inl b,.inr y),(.inl c,.inr z)]

@[simp] theorem cone_cut {V : Type} (es : Edges V) (a b c : V) (f : V → Bool) (q : Bool) :
    cut (cone es a b c) (apex f q) =
      cut es f + (diff (f a) q + diff (f b) q + diff (f c) q) := by
  simp [cone,apex,Function.comp_def]; omega

@[simp] theorem glue_cut {V U : Type} (es : Edges V) (fs : Edges U)
    (a b c : V) (x y z : U) (h : V ⊕ U → Bool) :
    cut (glue es fs a b c x y z) h =
      cut es (h ∘ Sum.inl) + cut fs (h ∘ Sum.inr) +
      (diff (h (.inl a)) (h (.inr x)) + diff (h (.inl b)) (h (.inr y)) +
       diff (h (.inl c)) (h (.inr z))) := by
  simp [glue,Function.comp_def]; omega

theorem split_apex {V : Type} (f : V → Bool) (q : Bool) (hs : split f) : split (apex f q) := by
  obtain ⟨x,y,h⟩ := hs
  exact ⟨.inl x,.inl y,h⟩

theorem no_split_const {V : Type} {f : V → Bool} (h : ¬ split f) (a x : V) : f x = f a := by
  by_cases hn : f x = f a
  · exact hn
  · exact False.elim (h ⟨x,a,hn⟩)

theorem split_internal {V : Type} (es : Edges V) (a b c : V)
    (hc : cut3 (cone es a b c)) (f : V → Bool) (hs : split f) : 2 ≤ cut es f := by
  have h0 := hc (apex f false) (split_apex f false hs)
  have h1 := hc (apex f true) (split_apex f true hs)
  rw [cone_cut] at h0 h1
  cases ha : f a <;> cases hb : f b <;> cases hcc : f c <;>
    simp [ha,hb,hcc,diff] at h0 h1 <;> omega

-- A three-edge-sum across the neighbors of the removed degree-three
-- vertices preserves the literal crossing-edge lower bound. Sequential
-- application replaces any number of vertices by 3-terminal poles.
theorem three_edge_glue {V U : Type} (es : Edges V) (fs : Edges U)
    (a b c : V) (x y z : U)
    (hc : cut3 (cone es a b c)) (hd : cut3 (cone fs x y z)) :
    cut3 (glue es fs a b c x y z) := by
  intro h hs
  let f : V → Bool := h ∘ Sum.inl
  let g : U → Bool := h ∘ Sum.inr
  have he : cut (glue es fs a b c x y z) h =
      cut es f + cut fs g + (diff (f a) (g x) + diff (f b) (g y) + diff (f c) (g z)) := glue_cut es fs a b c x y z h
  rw [he]
  by_cases hf : split f
  · by_cases hg : split g
    · have h1 := split_internal es a b c hc f hf
      have h2 := split_internal fs x y z hd g hg
      omega
    · have h1 := hc (apex f (g x)) (split_apex f (g x) hf)
      rw [cone_cut] at h1
      rw [no_split_const hg x y,no_split_const hg x z]
      omega
  · by_cases hg : split g
    · have h1 := hd (apex g (f a)) (split_apex g (f a) hg)
      rw [cone_cut] at h1
      rw [no_split_const hf a b,no_split_const hf a c]
      rw [diff_symm (f a) (g x),diff_symm (f a) (g y),diff_symm (f a) (g z)]
      omega
    · have hneq : f a ≠ g x := by
        intro hfg
        obtain ⟨v,w,hn⟩ := hs
        have hv : ∀ v : V ⊕ U, h v = f a := by
          intro v
          cases v with
          | inl v => exact no_split_const hf a v
          | inr v => exact (no_split_const hg x v).trans hfg.symm
        exact hn ((hv v).trans (hv w).symm)
      rw [no_split_const hf a b,no_split_const hf a c,no_split_const hg x y,no_split_const hg x z]
      simp [diff,hneq]



-- The literal ring skeleton: arbitrary connected bridgeless core, a cycle
-- of fresh vertices, and spokes incident to every ring vertex and to both
-- shores of each 2-edge cut of the core.
def cut2 {V : Type} (es : Edges V) : Prop :=
  ∀ f : V → Bool, split f → 2 ≤ cut es f

def walk {V : Type} (a : V) : List V → Edges V
  | [] => []
  | b::bs => (a,b) :: walk b bs

theorem diff_triangle (a b c : Bool) : diff a c ≤ diff a b + diff b c := by
  cases a <;> cases b <;> cases c <;> decide

theorem walk_split {V : Type} (a b : V) (l r : List V) :
    walk a (l ++ b::r) = walk a (l ++ [b]) ++ walk b r := by
  induction l generalizing a with
  | nil => simp [walk]
  | cons x xs ih => simp [walk,ih]

theorem walk_between {V : Type} (f : V → Bool) (a b : V) (l : List V) :
    diff (f a) (f b) ≤ cut (walk a (l ++ [b])) f := by
  induction l generalizing a with
  | nil => simp [walk]
  | cons x xs ih =>
    simp [walk]
    have h := ih x
    have ht := diff_triangle (f a) (f x) (f b)
    omega

theorem ring_cut2 {W : Type} (root : W) (tail : List W)
    (cover : ∀ w : W, w ∈ root :: tail) : cut2 (walk root (tail ++ [root])) := by
  intro f hs
  obtain ⟨x,y,hxy⟩ := hs
  have hw : ∃ w, w ∈ tail ∧ f w ≠ f root := by
    have hcases : f x ≠ f root ∨ f y ≠ f root := by
      by_cases hx : f x = f root
      · right; exact fun hy => hxy (hx.trans hy.symm)
      · exact Or.inl hx
    rcases hcases with hx|hy
    · have hmem := List.mem_cons.mp (cover x)
      rcases hmem with he|hm
      · exact False.elim (hx (congrArg f he))
      · exact ⟨x,hm,hx⟩
    · have hmem := List.mem_cons.mp (cover y)
      rcases hmem with he|hm
      · exact False.elim (hy (congrArg f he))
      · exact ⟨y,hm,hy⟩
  obtain ⟨w,hm,hn⟩ := hw
  obtain ⟨l,r,he⟩ := List.append_of_mem hm
  rw [he]
  simp only [List.append_assoc,List.cons_append]
  rw [walk_split root w l (r ++ [root]), cut_append]
  have h1 := walk_between f root w l
  have h2 := walk_between f w root r
  have hsym : f root ≠ f w := Ne.symm hn
  simp [diff,hn,hsym] at h1 h2
  omega

def spokeCut {V W : Type} (spokes : List (V × W)) (f : V → Bool) (g : W → Bool) : Nat :=
  (spokes.map fun e => diff (f e.1) (g e.2)).sum

def skeleton {V W : Type} (es : Edges V) (root : W) (tail : List W)
    (spokes : List (V × W)) : Edges (V ⊕ W) :=
  emap Sum.inl es ++ emap Sum.inr (walk root (tail ++ [root])) ++
  spokes.map (fun (v,w) => (.inl v,.inr w))

@[simp] theorem skeleton_cut {V W : Type} (es : Edges V) (root : W) (tail : List W)
    (spokes : List (V × W)) (h : V ⊕ W → Bool) :
    cut (skeleton es root tail spokes) h =
      cut es (h ∘ Sum.inl) + cut (walk root (tail ++ [root])) (h ∘ Sum.inr) +
      spokeCut spokes (h ∘ Sum.inl) (h ∘ Sum.inr) := by
  simp [skeleton,cut,spokeCut,emap,List.map_map,Function.comp_def]; omega

theorem spoke_pos {V W : Type} (spokes : List (V × W)) (f : V → Bool) (g : W → Bool)
    (v : V) (w : W) (hm : (v,w) ∈ spokes) (hn : f v ≠ g w) : 1 ≤ spokeCut spokes f g := by
  induction spokes with
  | nil => simp at hm
  | cons a l ih =>
    simp only [spokeCut,List.map_cons,List.sum_cons]
    rcases List.mem_cons.mp hm with he|ht
    · rw [← he]; simp [diff,hn]
    · have hh := ih ht
      unfold spokeCut at hh
      omega

theorem spoke_all {V W : Type} (spokes : List (V × W)) (f : V → Bool) (g : W → Bool)
    (h : ∀ v w, (v,w) ∈ spokes → f v ≠ g w) : spokeCut spokes f g = spokes.length := by
  induction spokes with
  | nil => rfl
  | cons a l ih =>
    obtain ⟨v,w⟩ := a
    have hn := h v w (List.mem_cons_self ..)
    have hl := ih (fun v w hm => h v w (List.mem_cons_of_mem _ hm))
    change diff (f v) (g w) + spokeCut l f g = l.length + 1
    rw [hl]
    simp [diff,hn]
    omega

theorem skeleton_cut3 {V W : Type} (es : Edges V) (a0 : V) (root : W) (tail : List W)
    (spokes : List (V × W))
    (core : cut2 es) (cover : ∀ w : W, w ∈ root :: tail)
    (ports : ∀ f : V → Bool, split f → cut es f = 2 → ∀ b : Bool,
       ∃ v w, (v,w) ∈ spokes ∧ f v = b)
    (ringSpoke : ∀ w : W, ∃ v, (v,w) ∈ spokes)
    (many : 3 ≤ spokes.length) : cut3 (skeleton es root tail spokes) := by
  intro h hs
  let f : V → Bool := h ∘ Sum.inl
  let g : W → Bool := h ∘ Sum.inr
  have he : cut (skeleton es root tail spokes) h =
      cut es f + cut (walk root (tail ++ [root])) g + spokeCut spokes f g := skeleton_cut es root tail spokes h
  rw [he]
  by_cases hf : split f
  · have hcore := core f hf
    by_cases hg : split g
    · have hring := ring_cut2 root tail cover g hg
      omega
    · by_cases h3 : 3 ≤ cut es f
      · omega
      · have h2 : cut es f = 2 := by omega
        obtain ⟨v,w,hm,hv⟩ := ports f hf h2 (!(g root))
        have hgconst := no_split_const hg root w
        have hn : f v ≠ g w := by rw [hv,hgconst]; cases g root <;> decide
        have hsp := spoke_pos spokes f g v w hm hn
        omega
  · by_cases hg : split g
    · have hring := ring_cut2 root tail cover g hg
      obtain ⟨x,y,hn⟩ := hg
      have hw : ∃ w, g w ≠ f a0 := by
        by_cases hx : g x = f a0
        · exact ⟨y,fun hy => hn (hx.trans hy.symm)⟩
        · exact ⟨x,hx⟩
      obtain ⟨w,hw⟩ := hw
      obtain ⟨v,hm⟩ := ringSpoke w
      have hv := no_split_const hf a0 v
      have hsp := spoke_pos spokes f g v w hm (by rw [hv]; exact Ne.symm hw)
      omega
    · have hn : f a0 ≠ g root := by
        intro hfg
        obtain ⟨v,w,hn⟩ := hs
        have hv : ∀ v : V ⊕ W, h v = f a0 := by
          intro v
          cases v with
          | inl v => exact no_split_const hf a0 v
          | inr v => exact (no_split_const hg root v).trans hfg.symm
        exact hn ((hv v).trans (hv w).symm)
      have hsp := spoke_all spokes f g (fun v w _ => by
        rw [no_split_const hf a0 v,no_split_const hg root w]; exact hn)
      omega




-- Literal cap closure: independent edge-disjoint path certificate.
def poleNat : List (Nat × Nat) :=
  [(0,9),(0,13),(0,14),(1,2),(1,12),(1,14),(2,3),(2,9),(3,8),(3,9),
   (4,11),(4,12),(5,6),(5,7),(5,11),(6,10),(6,12),(7,11),(8,10),(8,13),(10,13)]
def restoredNat : List (Nat × Nat) := (4,7) :: poleNat

def pole15 : Edges (Fin 15) := poleNat.map fun e => (Fin.ofNat 15 e.1, Fin.ofNat 15 e.2)
def closed16 : Edges (Fin 16) :=
  (poleNat ++ [(4,15),(7,15),(14,15)]).map fun (e : Nat × Nat) => (Fin.ofNat 16 e.1,Fin.ofNat 16 e.2)

def norm {n : Nat} (e : Fin n × Fin n) : Fin n × Fin n :=
  if e.1 ≤ e.2 then e else (e.2,e.1)

theorem norm_cross {n : Nat} (f : Fin n → Bool) (e : Fin n × Fin n)
    (hn : f e.1 ≠ f e.2) : f (norm e).1 ≠ f (norm e).2 := by
  unfold norm
  split
  · exact hn
  · exact Ne.symm hn

theorem walk_cross {V : Type} (f : V → Bool) (a b : V) (l : List V)
    (hn : f a ≠ f b) : ∃ e ∈ walk a (l ++ [b]), f e.1 ≠ f e.2 := by
  induction l generalizing a with
  | nil => exact ⟨(a,b),by simp [walk],hn⟩
  | cons v l ih =>
    by_cases h : f a = f v
    · obtain ⟨e,hm,hc⟩ := ih v (fun hv => hn (h.trans hv))
      exact ⟨e,List.mem_cons_of_mem _ hm,hc⟩
    · exact ⟨(a,v),by simp [walk],h⟩

theorem length_ge_three {V : Type} (l : List V) (a b c : V)
    (ha : a ∈ l) (hb : b ∈ l) (hc : c ∈ l)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : 3 ≤ l.length := by
  cases l with
  | nil => simp at ha
  | cons x l =>
    cases l with
    | nil => simp at ha hb hc; exact False.elim (hab (ha.trans hb.symm))
    | cons y l =>
      cases l with
      | nil =>
        simp at ha hb hc
        rcases ha with ha|ha <;> rcases hb with hb|hb <;> rcases hc with hc|hc <;> grind
      | cons z l => simp

def crossing {V : Type} (f : V → Bool) (e : V × V) : Bool := f e.1 != f e.2

theorem cut_filter {V : Type} (es : Edges V) (f : V → Bool) :
    cut es f = (es.filter (crossing f)).length := by
  induction es with
  | nil => rfl
  | cons e l ih =>
    simp only [cut_cons,ih,List.filter_cons,crossing,diff]
    by_cases h : f e.1 = f e.2 <;> simp [h,Nat.add_comm]

theorem three_crossings {V : Type} (es : Edges V) (f : V → Bool) (a b c : V × V)
    (ha : a ∈ es) (hb : b ∈ es) (hc : c ∈ es)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (h1 : f a.1 ≠ f a.2) (h2 : f b.1 ≠ f b.2) (h3 : f c.1 ≠ f c.2) : 3 ≤ cut es f := by
  rw [cut_filter]
  apply length_ge_three _ a b c _ _ _ hab hac hbc
  · exact List.mem_filter.mpr ⟨ha,by simp [crossing,h1]⟩
  · exact List.mem_filter.mpr ⟨hb,by simp [crossing,h2]⟩
  · exact List.mem_filter.mpr ⟨hc,by simp [crossing,h3]⟩

-- Middle vertices of the three routes from 15 to each v < 15.
def routeMids : List (List (Fin 16) × List (Fin 16) × List (Fin 16)) :=
 [([14],[4,12,1,2,9],[7,5,6,10,13]),
  ([14],[4,12],[7,5,6,10,8,3,2]),
  ([14,0,9],[4,12,1],[7,5,6,10,8,3]),
  ([14,0,9],[4,12,1,2],[7,5,6,10,8]),
  ([14,1,12],[],[7,11]),
  ([14,1,12,6],[4,11],[7]),
  ([14,0,13,10],[4,12],[7,5]),
  ([14,1,12,6,5],[4,11],[]),
  ([14,0,13],[4,12,1,2,3],[7,5,6,10]),
  ([14,0],[4,12,1,2],[7,5,6,10,8,3]),
  ([14,0,13],[4,12,1,2,3,8],[7,5,6]),
  ([14,1,12,6,5],[4],[7]),
  ([14,1],[4],[7,5,6]),
  ([14,0],[4,12,1,2,3,8],[7,5,6,10]),
  ([],[4,12,1],[7,5,6,10,13,0])]

def routeTriple (i : Fin 15) := routeMids.get ⟨i.val,by simp [routeMids]⟩

def routeEdges (i : Fin 15) (l : List (Fin 16)) : Edges (Fin 16) :=
  (walk (15 : Fin 16) (l ++ [i.castSucc])).map norm

def routeOK (i : Fin 15) : Prop :=
  let (l,m,n) := routeTriple i
  let a := routeEdges i l
  let b := routeEdges i m
  let c := routeEdges i n
  (∀ e ∈ a, e ∈ closed16) ∧ (∀ e ∈ b, e ∈ closed16) ∧ (∀ e ∈ c, e ∈ closed16) ∧
  (∀ e ∈ a, e ∉ b) ∧ (∀ e ∈ a, e ∉ c) ∧ (∀ e ∈ b, e ∉ c)

-- We check the finite list-membership facts via decidable list predicates,
-- not by assuming the correctness of a graph connectivity library.
def routeOKBool (i : Fin 15) : Bool :=
  let (l,m,n) := routeTriple i
  let a := routeEdges i l
  let b := routeEdges i m
  let c := routeEdges i n
  (a.all fun e => closed16.contains e) && (b.all fun e => closed16.contains e) &&
  (c.all fun e => closed16.contains e) && (a.all fun e => !b.contains e) &&
  (a.all fun e => !c.contains e) && (b.all fun e => !c.contains e)

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem route_certificate : ∀ i : Fin 15, routeOKBool i = true := by decide

theorem routes_correct (i : Fin 15) : routeOK i := by
  have h := route_certificate i
  simpa [routeOK,routeOKBool,List.all_eq_true, Bool.and_eq_true,and_assoc] using h

theorem route_cross (f : Fin 16 → Bool) (i : Fin 15) (l : List (Fin 16))
    (hn : f 15 ≠ f i.castSucc) : ∃ e ∈ routeEdges i l, f e.1 ≠ f e.2 := by
  obtain ⟨e,hm,hc⟩ := walk_cross f 15 i.castSucc l hn
  exact ⟨norm e,List.mem_map_of_mem hm,norm_cross f e hc⟩

theorem closure_cut3 : cut3 closed16 := by
  intro f hs
  obtain ⟨x,y,hxy⟩ := hs
  have h : ∃ v : Fin 16, f 15 ≠ f v := by
    by_cases hx : f 15 = f x
    · exact ⟨y,fun hy => hxy (hx.symm.trans hy)⟩
    · exact ⟨x,hx⟩
  obtain ⟨v,hv⟩ := h
  have hlt : v.val < 15 := by
    have hb := v.isLt
    by_cases hh : v.val = 15
    · have he : v = 15 := Fin.ext hh
      subst v; exact False.elim (hv rfl)
    · omega
  let i : Fin 15 := ⟨v.val,hlt⟩
  have he : i.castSucc = v := Fin.ext rfl
  have hn : f 15 ≠ f i.castSucc := by rw [he]; exact hv
  have hh := routes_correct i
  unfold routeOK at hh
  let t := routeTriple i
  change (∀ e ∈ routeEdges i t.1, e ∈ closed16) ∧
    (∀ e ∈ routeEdges i t.2.1, e ∈ closed16) ∧ (∀ e ∈ routeEdges i t.2.2, e ∈ closed16) ∧
    (∀ e ∈ routeEdges i t.1, e ∉ routeEdges i t.2.1) ∧
    (∀ e ∈ routeEdges i t.1, e ∉ routeEdges i t.2.2) ∧
    (∀ e ∈ routeEdges i t.2.1, e ∉ routeEdges i t.2.2) at hh
  obtain ⟨h1,h2,h3,h12,h13,h23⟩ := hh
  obtain ⟨a,ha,ca⟩ := route_cross f i t.1 hn
  obtain ⟨b,hb,cb⟩ := route_cross f i t.2.1 hn
  obtain ⟨c,hc,cc⟩ := route_cross f i t.2.2 hn
  apply three_crossings closed16 f a b c (h1 a ha) (h2 b hb) (h3 c hc) _ _ _ ca cb cc
  · intro h; exact h12 a ha (h ▸ hb)
  · intro h; exact h13 a ha (h ▸ hc)
  · intro h; exact h23 b hb (h ▸ hc)

#print axioms three_edge_glue
#print axioms ring_cut2
#print axioms skeleton_cut3
#print axioms closure_cut3
end ThreeConnectedReview18
