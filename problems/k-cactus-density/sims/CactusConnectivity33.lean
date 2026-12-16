import Std

namespace CactusConnectivity33

set_option linter.unusedSectionVars false

variable {V : Type} [DecidableEq V]

-- Q(d) is the number of ordered lists of distinct elements of a d-set.
def Q : Nat → Nat
  | 0 => 1
  | d+1 => 1 + (d+1) * Q d

def chain (adj : V → V → Bool) : List V → Prop
  | [] => True
  | [_] => True
  | x :: y :: xs => adj x y = true ∧ chain adj (y :: xs)

def valid (adj : V → V → Bool) (S : List V) (x : V) (p : List V) : Prop :=
  p.head? = some x ∧ p.Nodup ∧ (∀ z ∈ p, z ∈ S) ∧ chain adj p

 theorem sum_lb (l : List V) (f : V → Nat) (q : Nat)
    (h : ∀ x ∈ l, q ≤ f x) : l.length * q ≤ (l.map f).sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have h₁ := h a (by simp)
    have h₂ := ih (fun x hx => h x (by simp [hx]))
    simp only [List.length_cons, List.map_cons, List.sum_cons, Nat.add_mul, Nat.one_mul]
    omega

 theorem pairwise_imp_mem {R T : V → V → Prop} (l : List V)
    (hp : List.Pairwise R l)
    (h : ∀ a ∈ l, ∀ b ∈ l, R a b → T a b) : List.Pairwise T l := by
  induction l with
  | nil => simp
  | cons a t ih =>
    rw [List.pairwise_cons] at hp ⊢
    constructor
    · intro b hb
      exact h a (by simp) b (by simp [hb]) (hp.1 b hb)
    · apply ih hp.2
      intro b hb c hc
      exact h b (by simp [hb]) c (by simp [hc])

def edgeCycle (adj : V → V → Bool) (v u : V) (p : List V) : Prop :=
  (∃ t, t ≠ [] ∧ p = v :: u :: t) ∧ p.Nodup ∧ chain adj p ∧
  ∃ w, p.getLast? = some w ∧ adj w v = true

-- Vertex connectivity, with deletions expressed as sublists of a
-- duplicate-free vertex enumeration. Paths are concrete simple vertex lists.
def connected (adj : V → V → Bool) (S : List V) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, ∃ p, valid adj S x p ∧ p.getLast? = some y

def robust (adj : V → V → Bool) (r : Nat) (S : List V) : Prop :=
  r+1 ≤ S.length ∧ ∀ T, T.Sublist S → S.length < T.length+r → connected adj T

 theorem filter_complement_length (S : List V) (f : V → Bool) :
    (S.filter f).length + (S.filter (fun x => !(f x))).length = S.length := by
  induction S with
  | nil => rfl
  | cons a t ih =>
    cases h : f a <;> simp [h] <;> omega

 theorem robust_delete (adj : V → V → Bool) (r : Nat) (S : List V) (x : V)
    (hx : x ∈ S) (h : robust adj (r+1) S) : robust adj r (S.erase x) := by
  obtain ⟨hsize,hconn⟩ := h
  have hl := List.length_erase_of_mem hx
  constructor
  · omega
  · intro T hsub hsize'
    apply hconn T (hsub.trans List.erase_sublist)
    omega

 theorem robust_min_degree (adj : V → V → Bool) (r : Nat) (S : List V)
    (hS : S.Nodup) (h : robust adj r S) (loopless : ∀ x, adj x x = false) :
    ∀ x ∈ S, r ≤ (S.filter (adj x)).length := by
  intro x hx
  by_cases hlarge : r ≤ (S.filter (adj x)).length
  · exact hlarge
  exfalso
  have hsmall : (S.filter (adj x)).length < r := by omega
  let T := S.filter (fun z => !(adj x z))
  have hlen : (S.filter (adj x)).length + T.length = S.length := filter_complement_length S (adj x)
  have hT : T.Nodup := List.Nodup.sublist List.filter_sublist hS
  have hTx : x ∈ T := List.mem_filter.mpr ⟨hx,by simp [loopless]⟩
  have h2 : 2 ≤ T.length := by have := h.1; omega
  have her : 0 < (T.erase x).length := by rw [List.length_erase_of_mem hTx]; omega
  obtain ⟨y,ys,hy⟩ := List.length_pos_iff_exists_cons.mp her
  have hyer : y ∈ T.erase x := by rw [hy]; simp
  have hyT := List.mem_of_mem_erase hyer
  have hne : x ≠ y := by intro e; subst y; exact hT.not_mem_erase hyer
  have hc : connected adj T := h.2 T List.filter_sublist (by omega)
  obtain ⟨p,hp,hlast⟩ := hc x hTx y hyT
  obtain ⟨tail,rfl⟩ := List.head?_eq_some_iff.mp hp.1
  cases tail with
  | nil => simp at hlast; exact hne hlast
  | cons z zs =>
    have hzT := hp.2.2.1 z (by simp)
    have hfalse : adj x z = false := by
      have hh := (List.mem_filter.mp hzT).2
      simpa using hh
    have htrue : adj x z = true := hp.2.2.2.1
    rw [hfalse] at htrue
    contradiction

 theorem Q_positive (d : Nat) : 1 ≤ Q d := by
  cases d <;> simp [Q]

 theorem prefix_valid (adj : V → V → Bool) (S : List V) (x w v : V) (p : List V)
    (hS : S.Nodup) (hx : x ∈ S) (hax : adj x w = true)
    (hp : valid adj (S.erase x) w p) (hlast : p.getLast? = some v) :
    valid adj S x (x::p) ∧ (x::p).getLast? = some v := by
  obtain ⟨hh,hn,hs,hc⟩ := hp
  refine ⟨⟨rfl,List.nodup_cons.mpr ⟨?_,hn⟩,?_,?_⟩,?_⟩
  · intro hmem; exact hS.not_mem_erase (hs x hmem)
  · intro z hz
    rcases List.mem_cons.mp hz with rfl | hz
    · exact hx
    · exact List.mem_of_mem_erase (hs z hz)
  · obtain ⟨t,rfl⟩ := List.head?_eq_some_iff.mp hh
    exact ⟨hax,hc⟩
  · rw [List.getLast?_cons,hlast]; rfl

-- A family with distinct concrete simple paths from x to y.
def goodFamily (adj : V → V → Bool) (S : List V) (x y : V)
    (ps : List (List V)) : Prop :=
  ps.Nodup ∧ ∀ p ∈ ps, valid adj S x p ∧ p.getLast? = some y

-- Inductive construction of the exact fixed-target path lower bound.
 theorem fixed_target_paths (adj : V → V → Bool) (d : Nat) (S : List V) (x y : V)
    (hS : S.Nodup) (hx : x ∈ S) (hy : y ∈ S) (hxy : x ≠ y)
    (loopless : ∀ z, adj z z = false) (hconn : robust adj (d+1) S) :
    ∃ ps, goodFamily adj S x y ps ∧ Q d ≤ ps.length := by
  classical
  induction d generalizing S x y with
  | zero =>
    have hc := hconn.2 S (List.Sublist.refl _) (by omega)
    obtain ⟨p,hp,hl⟩ := hc x hx y hy
    exact ⟨[p],⟨by simp,by simpa using And.intro hp hl⟩,by simp [Q]⟩
  | succ d ih =>
    let N := (S.filter (adj x)).erase y
    have hN : N.Nodup := (List.Nodup.sublist List.filter_sublist hS).erase y
    have hNsub : ∀ w ∈ N, w ∈ S.erase x ∧ adj x w = true ∧ w ≠ y := by
      intro w hw
      obtain ⟨hwS,hax⟩ := List.mem_filter.mp (List.mem_of_mem_erase hw)
      have hn : w ≠ x := by intro e; subst w; rw [loopless] at hax; contradiction
      have hny : w ≠ y := by
        intro e; subst w
        exact (List.Nodup.sublist List.filter_sublist hS).not_mem_erase hw
      exact ⟨(List.mem_erase_of_ne hn).mpr hwS,hax,hny⟩
    have hconn' := robust_delete adj (d+1) S x hx hconn
    have hye := (List.mem_erase_of_ne (Ne.symm hxy)).mpr hy
    have hchild : ∀ w ∈ N, ∃ ps, goodFamily adj (S.erase x) w y ps ∧ Q d ≤ ps.length := by
      intro w hw
      have hn := hNsub w hw
      exact ih (S.erase x) w y (hS.erase x) hn.1 hye hn.2.2 hconn'
    let F (w : V) : List (List V) := if hw : w ∈ N then Classical.choose (hchild w hw) else []
    have hF : ∀ w ∈ N, goodFamily adj (S.erase x) w y (F w) ∧ Q d ≤ (F w).length := by
      intro w hw
      simp only [F,dite_eq_left hw]
      exact Classical.choose_spec (hchild w hw)
    let B := N.flatMap (fun w => (F w).map (x::·))
    have hBvalid : ∀ p ∈ B, valid adj S x p ∧ p.getLast? = some y := by
      intro p hp
      obtain ⟨w,hw,hp⟩ := List.mem_flatMap.mp hp
      obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp
      obtain ⟨hvalid,hlast⟩ := (hF w hw).1.2 q hq
      exact prefix_valid adj S x w y q hS hx (hNsub w hw).2.1 hvalid hlast
    have hBnodup : B.Nodup := by
      unfold B
      rw [List.nodup_iff_pairwise_ne,List.pairwise_flatMap]
      constructor
      · intro w hw
        rw [List.pairwise_map]
        exact List.Pairwise.imp (fun h e => h (List.cons.inj e).2) (hF w hw).1.1
      · apply pairwise_imp_mem _ hN
        intro a ha b hb hab p hp q hq heq
        obtain ⟨p',hp',rfl⟩ := List.mem_map.mp hp
        obtain ⟨q',hq',rfl⟩ := List.mem_map.mp hq
        have ph := ((hF a ha).1.2 p' hp').1.1
        have qh := ((hF b hb).1.2 q' hq').1.1
        rw [(List.cons.inj heq).2,qh] at ph
        exact hab (Option.some.inj ph.symm)
    have hBsize : N.length * Q d ≤ B.length := by
      unfold B
      rw [List.length_flatMap]
      simp only [List.length_map]
      exact sum_lb N (fun w => (F w).length) (Q d) (fun w hw => (hF w hw).2)
    have hdeg := robust_min_degree adj (d+2) S hS hconn loopless x hx
    by_cases hadj : adj x y = true
    · have hmem : y ∈ S.filter (adj x) := List.mem_filter.mpr ⟨hy,hadj⟩
      have hlen : N.length = (S.filter (adj x)).length - 1 := List.length_erase_of_mem hmem
      have hNsize : d+1 ≤ N.length := by omega
      have hdir : [x,y] ∉ B := by
        intro hp
        obtain ⟨w,hw,hp⟩ := List.mem_flatMap.mp hp
        obtain ⟨q,hq,heq⟩ := List.mem_map.mp hp
        have hh := ((hF w hw).1.2 q hq).1.1
        rw [(List.cons.inj heq).2] at hh
        simp at hh
        exact (hNsub w hw).2.2 hh.symm
      refine ⟨[x,y]::B,⟨List.nodup_cons.mpr ⟨hdir,hBnodup⟩,?_⟩,?_⟩
      · intro p hp
        rcases List.mem_cons.mp hp with rfl | hp
        · simp [valid,chain,hxy,hx,hy,hadj]
        · exact hBvalid p hp
      · have hm := Nat.mul_le_mul_right (Q d) hNsize
        simp only [List.length_cons,Q]
        omega
    · have hmem : y ∉ S.filter (adj x) := by simp [hadj]
      have hlen : N.length = (S.filter (adj x)).length := by
        unfold N; rw [List.erase_of_not_mem hmem]
      have hNsize : d+2 ≤ N.length := by omega
      refine ⟨B,⟨hBnodup,hBvalid⟩,?_⟩
      have hm := Nat.mul_le_mul_right (Q d) hNsize
      rw [show d+2 = (d+1)+1 by omega,Nat.add_mul,Nat.one_mul] at hm
      have hpos := Q_positive d
      simp only [Q]
      omega

 theorem chain_append_last (adj : V → V → Bool) (a : List V) (y : V)
    (hne : a ≠ []) (h : chain adj (a++[y])) :
    chain adj a ∧ ∃ z, a.getLast? = some z ∧ adj z y = true := by
  induction a with
  | nil => contradiction
  | cons x t ih =>
    cases t with
    | nil => exact ⟨True.intro, x, rfl, h.1⟩
    | cons w t =>
      have ht := ih (by simp) h.2
      obtain ⟨hc,z,hz,hzy⟩ := ht
      refine ⟨⟨h.1,hc⟩,z,?_,hzy⟩
      rw [List.getLast?_cons,hz]; rfl

-- Deleting the direct x-y path, then rotating the remaining paths to
-- start at y,x, yields distinct unoriented cycles through the fixed edge.
 theorem fixed_target_cycles (adj : V → V → Bool) (d : Nat) (S : List V) (x y : V)
    (hS : S.Nodup) (hx : x ∈ S) (hy : y ∈ S) (hxy : x ≠ y)
    (loopless : ∀ z, adj z z = false) (hconn : robust adj (d+1) S)
    (hEdge : adj y x = true) :
    ∃ cs : List (List V), cs.Nodup ∧ Q d - 1 ≤ cs.length ∧
      ∀ p ∈ cs, edgeCycle adj y x p ∧ (∀ z ∈ p, z ∈ S) := by
  obtain ⟨ps,hgood,hsize⟩ := fixed_target_paths adj d S x y hS hx hy hxy loopless hconn
  let rs := ps.erase [x,y]
  let cs := rs.map (fun p => y::p.dropLast)
  have hR : ∀ p ∈ rs, valid adj S x p ∧ p.getLast? = some y ∧ p ≠ [x,y] := by
    intro p hp
    have hv := hgood.2 p (List.mem_of_mem_erase hp)
    refine ⟨hv.1,hv.2,?_⟩
    intro e; subst p; exact hgood.1.not_mem_erase hp
  have hnd : cs.Nodup := by
    unfold cs
    rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
    apply pairwise_imp_mem rs (hgood.1.erase [x,y])
    intro a ha b hb hab he
    obtain ⟨s,hs⟩ := List.getLast?_eq_some_iff.mp (hR a ha).2.1
    obtain ⟨t,ht⟩ := List.getLast?_eq_some_iff.mp (hR b hb).2.1
    have he' := (List.cons.inj he).2
    rw [hs,ht,List.dropLast_concat,List.dropLast_concat] at he'
    exact hab (by rw [hs,ht,he'])
  refine ⟨cs,hnd,?_,?_⟩
  · simp only [cs,List.length_map,rs]
    by_cases h : [x,y] ∈ ps
    · rw [List.length_erase_of_mem h]; omega
    · rw [List.erase_of_not_mem h]; omega
  · intro p hp
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp
    obtain ⟨hvalid,hlast,hqne⟩ := hR q hq
    obtain ⟨a,ha⟩ := List.getLast?_eq_some_iff.mp hlast
    subst q
    rw [List.dropLast_concat]
    have hane : a ≠ [] := by
      intro e; subst a
      have hh := hvalid.1
      simp at hh
      exact hxy hh.symm
    have hah : a.head? = some x := by
      have hh := hvalid.1
      rw [List.head?_append] at hh
      cases a with
      | nil => contradiction
      | cons z zs => simpa using hh
    obtain ⟨t,rfl⟩ := List.head?_eq_some_iff.mp hah
    have htne : t ≠ [] := by intro e; subst t; exact hqne rfl
    have han := (List.nodup_append.mp hvalid.2.1).1
    have hyn : y ∉ x::t := by
      intro hm
      exact (List.nodup_append.mp hvalid.2.1).2.2 y hm y (by simp) rfl
    obtain ⟨hc,z,hz,hzy⟩ := chain_append_last adj (x::t) y (by simp) hvalid.2.2.2
    refine ⟨⟨⟨t,htne,rfl⟩,List.nodup_cons.mpr ⟨hyn,han⟩,⟨hEdge,hc⟩,z,?_,hzy⟩,?_⟩
    · rw [List.getLast?_cons,hz]; rfl
    · intro w hw
      rcases List.mem_cons.mp hw with rfl | hw
      · exact hy
      · exact hvalid.2.2.1 w (List.mem_append.mpr (Or.inl hw))

#print axioms robust_delete
#print axioms robust_min_degree
#print axioms fixed_target_paths
#print axioms fixed_target_cycles
end CactusConnectivity33
