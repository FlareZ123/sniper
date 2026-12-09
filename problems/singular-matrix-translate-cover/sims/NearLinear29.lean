import Std

namespace NearLinear29

-- All quantities below are literal finite list and integer statements.
-- The matrix rank identities and probability argument are proved in the manuscript.

def Path {α : Type} (E : α → α → Prop) (xs : List α) : Prop :=
  ∀ i (hi : i+1 < xs.length), E (xs[i]'(by omega)) xs[i+1]

def NoLongCycle {α : Type} (E : α → α → Prop) (V : List α) (k : Nat) : Prop :=
  ∀ v vs, (v::vs).Nodup → (v::vs) ⊆ V → Path E (v::vs) →
    ∀ j (hj : j < vs.length), E vs[j] v → j+2 < k

 theorem path_single {α : Type} (E : α → α → Prop) (a : α) : Path E [a] := by
  intro i hi
  simp at hi

 theorem path_cons {α : Type} {E : α → α → Prop} {a b : α} {xs : List α}
    (h : E a b) (p : Path E (b::xs)) : Path E (a::b::xs) := by
  intro i hi
  cases i with
  | zero => simpa using h
  | succ i =>
    have hp := p i (by simp at hi ⊢; omega)
    simpa using hp

 theorem exists_max_le (P : Nat → Prop) (b : Nat) (ex : ∃ n, n ≤ b ∧ P n) :
    ∃ n, n ≤ b ∧ P n ∧ ∀ j, j ≤ b → P j → j ≤ n := by
  classical
  induction b with
  | zero =>
    obtain ⟨n, hn, hP⟩ := ex
    exact ⟨n, hn, hP, fun j hj _ => by omega⟩
  | succ b ih =>
    by_cases h : P (b+1)
    · exact ⟨b+1, by omega, h, fun j hj _ => hj⟩
    · have ex' : ∃ n, n ≤ b ∧ P n := by
        obtain ⟨n, hn, hP⟩ := ex
        exact ⟨n, by have : n ≠ b+1 := fun e => h (e ▸ hP); omega, hP⟩
      obtain ⟨n, hn, hp, hm⟩ := ih ex'
      refine ⟨n, by omega, hp, ?_⟩
      intro j hj hjp
      apply hm j _ hjp
      have : j ≠ b+1 := fun e => h (e ▸ hjp)
      omega

-- Longest path argument: every nonempty induced subgraph has a vertex with
-- at most k-2 neighbors, because a more distant neighbor closes a long cycle.
 theorem endpoint_degree {α : Type} [DecidableEq α] (E : α → α → Prop)
    [DecidableRel E] (V : List α) (k : Nat)
    (nd : V.Nodup) (hne : V ≠ []) (loopless : ∀ a, ¬ E a a)
    (hc : NoLongCycle E V k) :
    ∃ v ∈ V, (V.filter (fun w => decide (E w v))).length ≤ k-2 := by
  let P := fun n => ∃ xs : List α, xs.length = n ∧ xs.Nodup ∧ xs ⊆ V ∧ Path E xs
  have ex : ∃ n, n ≤ V.length ∧ P n := by
    cases V with
    | nil => contradiction
    | cons a as =>
      refine ⟨1, by simp, [a], rfl, by simp, ?_, path_single E a⟩
      intro w hw
      simp at hw
      simp [hw]
  obtain ⟨n, hn, hp, hm⟩ := exists_max_le P V.length ex
  obtain ⟨xs, heq, ndx, hxsub, hp⟩ := hp
  have hnpos : 1 ≤ n := by
    cases V with
    | nil => contradiction
    | cons a as =>
      apply hm 1 (by simp)
      refine ⟨[a], rfl, by simp, ?_, path_single E a⟩
      intro w hw
      simp at hw
      simp [hw]
  cases xs with
  | nil => simp at heq; omega
  | cons v vs =>
    refine ⟨v, hxsub (by simp), ?_⟩
    have hsub : V.filter (fun w => decide (E w v)) ⊆ vs.take (k-2) := by
      intro w hw
      have hwV := (List.mem_filter.mp hw).1
      have hE := of_decide_eq_true (List.mem_filter.mp hw).2
      have hne' : w ≠ v := fun h => loopless v (h ▸ hE)
      have hwxs : w ∈ v::vs := by
        by_cases hnmem : w ∈ v::vs
        · exact hnmem
        · exfalso
          have ndnew : (w::v::vs).Nodup := List.nodup_cons.mpr ⟨hnmem, ndx⟩
          have hnewsub : w::v::vs ⊆ V := by
            intro a ha
            rcases List.mem_cons.mp ha with e | e
            · simpa [e] using hwV
            · exact hxsub e
          have hlen := ndnew.length_le_of_subset hnewsub
          have hpath := path_cons hE hp
          have hmax := hm (w::v::vs).length hlen ⟨w::v::vs, rfl, ndnew, hnewsub, hpath⟩
          simp at heq hmax
          omega
      have hwvs : w ∈ vs := (List.mem_cons.mp hwxs).resolve_left hne'
      have hj := List.idxOf_lt_length_iff.mpr hwvs
      have hwj := List.getElem_idxOf hj
      have hshort := hc v vs ndx hxsub hp (vs.idxOf w) hj (by simpa [hwj] using hE)
      apply List.mem_take_iff_getElem.mpr
      refine ⟨vs.idxOf w, ?_, hwj⟩
      omega
    have ndf : (V.filter (fun w => decide (E w v))).Nodup := nd.filter _
    have hlen := ndf.length_le_of_subset hsub
    rw [List.length_take] at hlen
    exact Nat.le_trans hlen (Nat.min_le_left ..)

-- Existence of an elimination ordering, not just a single low-degree vertex.
def BoundedOrder {α : Type} (E : α → α → Prop) [DecidableRel E]
    (D : Nat) : List α → Prop
  | [] => True
  | v::vs => (vs.filter (fun w => decide (E w v))).length ≤ D ∧ BoundedOrder E D vs

 theorem noLongCycle_subset {α : Type} {E : α → α → Prop} {V W : List α}
    {k : Nat} (hs : W ⊆ V) (hc : NoLongCycle E V k) : NoLongCycle E W k := by
  intro v vs nd hsub hp j hj he
  exact hc v vs nd (fun _ hw => hs (hsub hw)) hp j hj he

 theorem elimination {α : Type} [DecidableEq α] (E : α → α → Prop)
    [DecidableRel E] (V : List α) (k : Nat)
    (nd : V.Nodup) (loopless : ∀ a, ¬ E a a)
    (hc : NoLongCycle E V k) : ∃ W, W.Perm V ∧ BoundedOrder E (k-2) W := by
  let P := fun n => ∀ U : List α, U.length = n → U.Nodup → NoLongCycle E U k →
    ∃ W, W.Perm U ∧ BoundedOrder E (k-2) W
  have hh : ∀ n, P n := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro U heq hnd hcU
      by_cases hnil : U = []
      · subst U
        exact ⟨[], List.Perm.refl [], trivial⟩
      obtain ⟨v,hv,hdegree⟩ := endpoint_degree E U k hnd hnil loopless hcU
      let Us := U.erase v
      have hs : Us ⊆ U := List.erase_subset
      have hlen : Us.length < n := by
        simp [Us,List.length_erase_of_mem hv]
        have hp : U.length > 0 := by
          cases U <;> simp_all <;> omega
        omega
      obtain ⟨W,hperm,horder⟩ := ih Us.length hlen Us rfl (hnd.erase v) (noLongCycle_subset hs hcU)
      have hperm2 := (hperm.cons v).trans (List.perm_cons_erase hv).symm
      refine ⟨v::W,hperm2,?_⟩
      have hfilter := (hperm.filter (fun w => decide (E w v))).length_eq
      have hsub : Us.filter (fun w => decide (E w v)) ⊆ U.filter (fun w => decide (E w v)) := by
        intro w hw
        have ha := List.mem_filter.mp hw
        exact List.mem_filter.mpr ⟨hs ha.1,ha.2⟩
      have hn : (Us.filter (fun w => decide (E w v))).Nodup := (hnd.erase v).filter _
      have hle := hn.length_le_of_subset hsub
      exact ⟨by omega,horder⟩
  exact hh V.length V rfl nd hc

-- Count candidate lists for cliques by their first vertex in the elimination
-- order. Repetitions in the tail enumeration only enlarge the upper bound.
def words {α : Type} (V : List α) : Nat → List (List α)
  | 0 => [[]]
  | n+1 => V.flatMap (fun x => (words V n).map (fun xs => x::xs))

 theorem flatMap_const_length {α β : Type} (V : List α) (f : α → List β)
    (n : Nat) (h : ∀ a ∈ V, (f a).length = n) :
    (V.flatMap f).length = V.length*n := by
  induction V with
  | nil => simp
  | cons a vs ih =>
    simp only [List.flatMap_cons, List.length_append, List.length_cons]
    rw [h a (by simp),ih (fun a ha => h a (by simp [ha])), Nat.add_mul, Nat.one_mul]
    omega

 theorem words_length {α : Type} (V : List α) (n : Nat) :
    (words V n).length = V.length^n := by
  induction n with
  | zero => simp [words]
  | succ n ih =>
    simp only [words]
    rw [flatMap_const_length V _ (V.length^n) (fun _ _ => by simp [ih])]
    rw [Nat.pow_succ,Nat.mul_comm]

 theorem mem_words {α : Type} (V : List α) (xs : List α) (hs : xs ⊆ V) :
    xs ∈ words V xs.length := by
  induction xs with
  | nil => simp [words]
  | cons a xs ih =>
    simp only [List.length_cons, words,List.mem_flatMap,List.mem_map]
    exact ⟨a,hs (by simp),xs,ih (fun _ h => hs (by simp [h])),rfl⟩

 def cliqueCandidates {α : Type} (E : α → α → Prop) [DecidableRel E]
    (h : Nat) : List α → List (List α)
  | [] => []
  | v::vs => ((words (vs.filter (fun w => decide (E w v))) (h-1)).map (fun xs => v::xs)) ++
             cliqueCandidates E h vs

 theorem cliqueCandidates_length {α : Type} (E : α → α → Prop) [DecidableRel E]
    (D h : Nat) (V : List α) (ho : BoundedOrder E D V) :
    (cliqueCandidates E h V).length ≤ V.length * D^(h-1) := by
  induction V with
  | nil => simp [cliqueCandidates]
  | cons v vs ih =>
    obtain ⟨hv,hvs⟩ := ho
    have hl := Nat.pow_le_pow_left hv (h-1)
    have hrest := ih hvs
    simp only [cliqueCandidates,List.length_append,List.length_map,words_length,List.length_cons,Nat.add_mul,Nat.one_mul]
    omega

 theorem clique_mem_candidates {α : Type} (E : α → α → Prop) [DecidableRel E]
    (V S : List α) (h : Nat) (hpos : 1 ≤ h) (hs : S.length=h)
    (hsub : S.Sublist V) (hp : S.Pairwise (fun a b => E b a)) :
    S ∈ cliqueCandidates E h V := by
  induction V generalizing S with
  | nil =>
    have he := hsub.length_le
    simp only [List.length_nil] at he
    omega
  | cons v vs ih =>
    rcases List.sublist_cons_iff.mp hsub with hskip | ⟨ss,rfl,hss⟩
    · exact List.mem_append.mpr (Or.inr (ih S hs hskip hp))
    · have htail : ss ⊆ vs.filter (fun w => decide (E w v)) := by
        intro w hw
        exact List.mem_filter.mpr ⟨hss.subset hw,decide_eq_true ((List.pairwise_cons.mp hp).1 w hw)⟩
      have hlen : ss.length=h-1 := by simp at hs; omega
      have hm := mem_words _ ss htail
      rw [hlen] at hm
      apply List.mem_append.mpr
      exact Or.inl (List.mem_map.mpr ⟨ss,hm,rfl⟩)

 theorem clique_count {α : Type} (E : α → α → Prop) [DecidableRel E]
    (D h : Nat) (V : List α) (ho : BoundedOrder E D V) (hpos : 1 ≤ h)
    (F : List (List α)) (nd : F.Nodup)
    (hf : ∀ S ∈ F, S.length=h ∧ S.Sublist V ∧ S.Pairwise (fun a b => E b a)) :
    F.length ≤ V.length*D^(h-1) := by
  have hsub : F ⊆ cliqueCandidates E h V := by
    intro S hS
    obtain ⟨hl,hs,hp⟩ := hf S hS
    exact clique_mem_candidates E V S h hpos hl hs hp
  exact Nat.le_trans (nd.length_le_of_subset hsub) (cliqueCandidates_length E D h V ho)

-- A support is canonically represented by its subsequence in the chosen
-- vertex order. This prevents counting the same set in multiple orders.
 theorem canonical_filter {α : Type} [DecidableEq α] (V S : List α)
    (nd : V.Nodup) (hs : S.Sublist V) : V.filter (fun x => decide (x ∈ S)) = S := by
  induction V generalizing S with
  | nil => simp [List.sublist_nil.mp hs]
  | cons v vs ih =>
    obtain ⟨hv,hnd⟩ := List.nodup_cons.mp nd
    rcases List.sublist_cons_iff.mp hs with hskip | ⟨ss,rfl,hss⟩
    · have hnot : v ∉ S := fun h => hv (hskip.subset h)
      simp [hnot,ih S hnd hskip]
    · have he : vs.filter (fun x => decide (x ∈ v::ss)) = vs.filter (fun x => decide (x ∈ ss)) := by
        apply List.filter_congr
        intro x hx
        have hn : x ≠ v := fun h => hv (h ▸ hx)
        simp [List.mem_cons,hn]
      rw [List.filter_cons]
      rw [if_pos (decide_eq_true (by simp : v ∈ v::ss)),he,ih ss hnd hss]

 def tripleCandidates {α : Type} [DecidableEq α] (V W : List α) (a b : α) (h : Nat) : List (List α) :=
    W.flatMap (fun w => (words V (h-3)).map (fun T =>
      V.filter (fun x => decide (x=a ∨ x=b ∨ x=w ∨ x∈T))))

 theorem tripleCandidates_length {α : Type} [DecidableEq α] (V W : List α) (a b : α) (h : Nat) :
    (tripleCandidates V W a b h).length = W.length * V.length^(h-3) := by
  exact flatMap_const_length W _ _ (fun _ _ => by simp [words_length])

 theorem triple_cover {α : Type} [DecidableEq α] (V W S : List α) (a b w : α) (h : Nat)
    (nd : V.Nodup) (hs : S.Sublist V) (hl : S.length=h)
    (hab : a ≠ b) (hwa : w ≠ a) (hwb : w ≠ b)
    (ha : a ∈ S) (hb : b ∈ S) (hw : w ∈ S) (hwW : w ∈ W) :
    S ∈ tripleCandidates V W a b h := by
  have ndS := nd.sublist hs
  let T := ((S.erase a).erase b).erase w
  have hb' : b ∈ S.erase a := (ndS.mem_erase_iff).mpr ⟨Ne.symm hab,hb⟩
  have hw' : w ∈ (S.erase a).erase b := ((ndS.erase a).mem_erase_iff).mpr
    ⟨hwb, ndS.mem_erase_iff.mpr ⟨hwa,hw⟩⟩
  have hlen : T.length=h-3 := by
    simp only [T,List.length_erase_of_mem hw',List.length_erase_of_mem hb',List.length_erase_of_mem ha,hl]
    omega
  have hsub : T ⊆ V := fun x hx => hs.subset (List.mem_of_mem_erase (List.mem_of_mem_erase (List.mem_of_mem_erase hx)))
  have ht := mem_words V T hsub
  rw [hlen] at ht
  have he : V.filter (fun x => decide (x=a ∨ x=b ∨ x=w ∨ x∈T)) = S := by
    rw [← canonical_filter V S nd hs]
    -- Avoid rewriting the occurrence of S in T: T is a local definition.
    apply List.filter_congr
    intro x hx
    have hmem : x ∈ T ↔ x ≠ w ∧ x ≠ b ∧ x ≠ a ∧ x ∈ S := by
      simp only [T,((ndS.erase a).erase b).mem_erase_iff,(ndS.erase a).mem_erase_iff,ndS.mem_erase_iff]
    by_cases hxa : x=a
    · subst x; simp [ha]
    · by_cases hxb : x=b
      · subst x; simp [hb]
      · by_cases hxw : x=w
        · subst x; simp [hw]
        · simp [hxa,hxb,hxw,hmem]
  apply List.mem_flatMap.mpr
  exact ⟨w,hwW,List.mem_map.mpr ⟨T,ht,he⟩⟩

 theorem high_pair_cover_count {α : Type} [DecidableEq α] (V F0 : List α)
    (F : List (List α)) (a b : α) (h : Nat) (nd : V.Nodup)
    (ndF : F.Nodup) (hs0 : F0.Sublist V) (hl0 : F0.length=h)
    (ha0 : a ∈ F0) (hb0 : b ∈ F0) (hab : a ≠ b)
    (hf : ∀ S ∈ F, S.Sublist V ∧ S.length=h ∧ a ∈ S ∧ b ∈ S ∧
      ∃ w, w ∈ S ∧ w ∈ F0 ∧ w ≠ a ∧ w ≠ b) :
    F.length ≤ (h-2)*V.length^(h-3) := by
  let W := (F0.erase a).erase b
  have nd0 := nd.sublist hs0
  have hb0' : b ∈ F0.erase a := nd0.mem_erase_iff.mpr ⟨Ne.symm hab,hb0⟩
  have hl : W.length=h-2 := by
    simp only [W,List.length_erase_of_mem hb0',List.length_erase_of_mem ha0,hl0]
    omega
  have hsub : F ⊆ tripleCandidates V W a b h := by
    intro S hS
    obtain ⟨hsub,hls,ha,hb,w,hw,hw0,hwa,hwb⟩ := hf S hS
    have hwW : w ∈ W := (nd0.erase a).mem_erase_iff.mpr ⟨hwb,nd0.mem_erase_iff.mpr ⟨hwa,hw0⟩⟩
    exact triple_cover V W S a b w h nd hsub hls hab hwa hwb ha hb hw hwW
  have hle := ndF.length_le_of_subset hsub
  simpa only [tripleCandidates_length,hl] using hle

-- Rank budget obstruction for two low-rank supports intersecting in a high pair.
 theorem pair_overlap_impossible (K δ h r s t u : Int)
    (hs : s ≤ K*(h-1)+δ) (ht : t ≤ K*(h-1)+δ)
    (hr : K+2*δ < r) (hu : u+r ≤ s+t)
    (hirr : K*(2*h-3) < u) : False := by
  have he : K*(2*h-3) = 2*(K*(h-1))-K := by
    simp only [Int.mul_sub, Int.mul_comm K (2*h), Int.mul_assoc, Int.mul_comm h K]
    omega
  omega

-- A long low-rank cycle contradicts the strict two-sided collapse bound.
 theorem cycle_budget_large (K l σ τ : Int)
    (hl : K ≤ l) (hr : σ+τ ≤ l*(2*K-2))
    (hs : K*(l-1)<σ) (ht : K*(l-1)<τ) : False := by
  have he : l*(2*K-2) = 2*(K*(l-1))+2*K-2*l := by
    simp only [Int.mul_sub, Int.mul_comm l (2*K), Int.mul_assoc]
    omega
  omega

 theorem cycle_budget_small (K B l σ τ : Int)
    (hl : 4 ≤ l) (hk : 0 ≤ K) (hB : 2*B ≤ 3*K)
    (hr : σ+τ ≤ l*B) (hs : K*(l-1)<σ) (ht : K*(l-1)<τ) : False := by
  have h1 := Int.mul_le_mul_of_nonneg_left hB (show 0 ≤ l by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right hl hk
  have e1 : l*(2*B) = 2*(l*B) := by grind
  have e2 : l*(3*K) = 3*(l*K) := by grind
  rw [e1,e2] at h1
  have e3 : K*(l-1)=l*K-K := by rw [Int.mul_sub,Int.mul_comm K l]; simp
  rw [e3] at hs ht
  omega

 theorem square_le_exp (d : Nat) (hd : 1 ≤ d) : d*d ≤ 4*2^(d-1) := by
  induction d with
  | zero => omega
  | succ d ih =>
    by_cases h : d < 3
    · have hh : d=0 ∨ d=1 ∨ d=2 := by omega
      rcases hh with rfl | rfl | rfl <;> decide
    · have h' : 1 ≤ d := by omega
      have hm := Nat.mul_le_mul_left d (show 3 ≤ d by omega)
      have hm' : (d+1)*(d+1) ≤ 2*(d*d) := by
        rw [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
        omega
      have hh := Nat.mul_le_mul_left 2 (ih h')
      have ee : d = d-1+1 := by omega
      have hpow : 2^d = 2^(d-1)*2 := by conv => lhs; rw [ee,Nat.pow_succ]
      simp only [Nat.add_sub_cancel]
      rw [hpow]
      omega

-- Bounds used in the geometric-series estimate. Here A=1/a in the proof.
 theorem parameter_bounds (q d m : Nat) (hq : 2 ≤ q) (hd : 1 ≤ d) (hm : 2 ≤ m)
    (hmin : q^(d-1)<8*m) (hmax : 8*m≤q^d) :
    let A := q^d*q^4
    let D := 2*d+2
    128*m≤A ∧ 16*m≤q^(d+1) ∧ D*D≤512*m ∧ D≤16*m ∧ 8*D≤A := by
  dsimp
  have hq4 : 16 ≤ q^4 := Nat.pow_le_pow_left hq 4
  have hA := Nat.mul_le_mul hmax hq4
  have hA' : 128*m ≤ q^d*q^4 := by
    have he : (8*m)*16=128*m := by omega
    rw [he] at hA
    exact hA
  have hq1 := Nat.mul_le_mul hmax hq
  rw [← Nat.pow_succ] at hq1
  have hq1' : 16*m ≤ q^(d+1) := by
    simp only [Nat.succ_eq_add_one] at hq1
    omega
  have hd1 := square_le_exp d hd
  have hd2 := Nat.pow_le_pow_left hq (d-1)
  have hd3 := Nat.mul_le_mul_left 4 hd2
  have hdsq : d*d≤32*m := by omega
  have hD1 := Nat.mul_self_le_mul_self (show 2*d+2≤4*d by omega)
  have hD2 : (4*d)*(4*d)=16*(d*d) := by grind
  have hD3 : (2*d+2)*(2*d+2)≤512*m := by omega
  have hm2 := Nat.mul_le_mul_left m hm
  have hD4 : (2*d+2)*(2*d+2) ≤ (16*m)*(16*m) := by
    have he : (16*m)*(16*m)=256*(m*m) := by grind
    omega
  have hD5 := Nat.mul_self_le_mul_self_iff.mp hD4
  exact ⟨hA',hq1',hD3,hD5,by omega⟩

-- Cross-multiplied clique-series bound: s D^2/(A(A-D)) ≤ 1/28.
 theorem clique_budget (m s A D : Nat) (hs : s≤m)
    (hA : 128*m≤A) (hD : D*D≤512*m) (hDA : 8*D≤A) :
    28*(s*(D*D)) ≤ A*(A-D) := by
  have h1 := Nat.mul_le_mul hs hD
  have h2 := Nat.mul_self_le_mul_self hA
  have h3 := Nat.mul_le_mul_left A hDA
  have e1 : m*(512*m)=512*(m*m) := by grind
  have e2 : (128*m)*(128*m)=16384*(m*m) := by grind
  have e3 : A*(8*D)=8*(A*D) := by grind
  rw [e1] at h1
  rw [e2] at h2
  rw [e3] at h3
  rw [Nat.mul_sub_left_distrib]
  omega

#print axioms endpoint_degree
#print axioms elimination
#print axioms clique_count
#print axioms high_pair_cover_count
#print axioms pair_overlap_impossible
#print axioms cycle_budget_large
#print axioms cycle_budget_small
#print axioms square_le_exp
#print axioms parameter_bounds
#print axioms clique_budget

end NearLinear29
