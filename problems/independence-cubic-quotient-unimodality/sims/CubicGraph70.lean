import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 1000000

namespace CubicGraph70

abbrev V (h r : Nat) := Sum (Fin h) (Fin 4 × Fin r)

def Adj {h r : Nat} (u v : V h r) : Prop :=
  u ≠ v ∧ match u,v with
  | .inr a,.inr b => a.1=b.1
  | _,_ => True

def Independent {h r : Nat} (s : V h r → Bool) : Prop :=
  ∀ u v, s u=true → s v=true → ¬ Adj u v

abbrev Choice (h r : Nat) := Sum (Fin h) (Fin 4 → Option (Fin r))

def encode {h r : Nat} (c : Choice h r) (v : V h r) : Bool :=
  match c,v with
  | .inl a,.inl b => decide (a=b)
  | .inr f,.inr (i,j) => decide (f i=some j)
  | _,_ => false

theorem encoded_independent {h r : Nat} (c : Choice h r) : Independent (encode c) := by
  intro u v hu hv hadj
  cases c <;> cases u <;> cases v <;> simp [encode,Adj] at hu hv hadj ⊢
  · exact hadj (hu.symm.trans hv)
  · rename_i f a b
    obtain ⟨hne,hi⟩ := hadj
    have he : a.2=b.2 := by
      rw [hi] at hu
      exact Option.some.inj (hu.symm.trans hv)
    exact hne (Prod.ext hi he)

theorem all_independent_encoded {h r : Nat} (s : V h r → Bool) (hs : Independent s) :
    ∃ c : Choice h r, encode c = s := by
  classical
  by_cases hex : ∃ a : Fin h, s (.inl a)=true
  · obtain ⟨a,ha⟩ := hex
    refine ⟨.inl a, ?_⟩
    funext v
    cases v with
    | inl b =>
      by_cases hab : a=b
      · subst b; simp [encode,ha]
      · have hb : s (.inl b)=false := by
          cases he : s (.inl b) with
          | false => rfl
          | true => exact False.elim (hs (.inl a) (.inl b) ha he ⟨by simpa using hab, trivial⟩)
        simp [encode,hab,hb]
    | inr b =>
      have hb : s (.inr b)=false := by
        cases he : s (.inr b) with
        | false => rfl
        | true => exact False.elim (hs (.inl a) (.inr b) ha he ⟨by simp, trivial⟩)
      simp [encode,hb]
  · let f : Fin 4 → Option (Fin r) := fun i =>
      if h : ∃ j : Fin r, s (.inr (i,j))=true then some (Classical.choose h) else none
    refine ⟨.inr f, ?_⟩
    funext v
    cases v with
    | inl a =>
      have ha : s (.inl a)=false := by
        cases he : s (.inl a) with
        | false => rfl
        | true => exact False.elim (hex ⟨a,he⟩)
      simp [encode,ha]
    | inr p =>
      obtain ⟨i,j⟩ := p
      by_cases hj : ∃ k : Fin r, s (.inr (i,k))=true
      · have hk := Classical.choose_spec hj
        by_cases he : Classical.choose hj = j
        · simpa [encode,f,hj,he] using hk.symm
        · have hz : s (.inr (i,j))=false := by
            cases hb : s (.inr (i,j)) with
            | false => rfl
            | true =>
              exact False.elim (hs (.inr (i,Classical.choose hj)) (.inr (i,j)) hk hb
                ⟨by simpa using he, rfl⟩)
          simp [encode,f,hj,he,hz]
      · have hz : s (.inr (i,j))=false := by
          cases hb : s (.inr (i,j)) with
          | false => rfl
          | true => exact False.elim (hj ⟨j,hb⟩)
        simp [encode,f,hj,hz]

theorem encode_injective {h r : Nat} {c d : Choice h r} (he : encode c = encode d) : c=d := by
  cases c with
  | inl a =>
    cases d with
    | inl b =>
      have hh := congrFun he (.inl a)
      simp [encode] at hh
      exact congrArg Sum.inl hh.symm
    | inr g =>
      have hh := congrFun he (.inl a)
      simp [encode] at hh
  | inr f =>
    cases d with
    | inl b =>
      have hh := congrFun he (.inl b)
      simp [encode] at hh
    | inr g =>
      congr 1
      funext i
      cases hf : f i with
      | none =>
        cases hg : g i with
        | none => rfl
        | some j =>
          have hh := congrFun he (.inr (i,j))
          simp [encode,hf,hg] at hh
      | some j =>
        have hh := congrFun he (.inr (i,j))
        simp [encode,hf] at hh
        exact hh.symm

theorem independent_iff {h r : Nat} (s : V h r → Bool) :
    Independent s ↔ ∃ c : Choice h r, encode c = s := by
  constructor
  · exact all_independent_encoded s
  · rintro ⟨c,rfl⟩; exact encoded_independent c

-- The right choice has four coordinates; enumerate using literal 4-tuples.
abbrev Four (r : Nat) := Option (Fin r) × Option (Fin r) × Option (Fin r) × Option (Fin r)

def tupleFn {r : Nat} (t : Four r) (i : Fin 4) : Option (Fin r) :=
  if i.val=0 then t.1 else if i.val=1 then t.2.1 else if i.val=2 then t.2.2.1 else t.2.2.2

def fnTuple {r : Nat} (f : Fin 4 → Option (Fin r)) : Four r := (f 0, f 1, f 2, f 3)

theorem tuple_inverse1 {r : Nat} (t : Four r) : fnTuple (tupleFn t)=t := by
  rcases t with ⟨a,b,c,d⟩; rfl

theorem tuple_inverse2 {r : Nat} (f : Fin 4 → Option (Fin r)) : tupleFn (fnTuple f)=f := by
  funext i
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by omega
  rcases hi with h|h|h|h <;> subst i <;> rfl

def options (r : Nat) : List (Option (Fin r)) := none :: (List.finRange r).map some

def tuples (r : Nat) : List (Four r) := (options r).flatMap fun a =>
  (options r).flatMap fun b => (options r).flatMap fun c =>
    (options r).map fun d => (a,b,c,d)

def optWeight {r : Nat} (o : Option (Fin r)) : Nat := if o.isSome then 1 else 0

def tupleWeight {r : Nat} (t : Four r) : Nat :=
  optWeight t.1+optWeight t.2.1+optWeight t.2.2.1+optWeight t.2.2.2

def coefficients (h r : Nat) : List Nat := (List.range 5).map fun k =>
  (if k=1 then h else 0) + ((tuples r).filter (fun t => decide (tupleWeight t=k))).length

theorem option_mem {r : Nat} (o : Option (Fin r)) : o ∈ options r := by
  cases o <;> simp [options,List.mem_finRange]

theorem tuple_mem {r : Nat} (t : Four r) : t ∈ tuples r := by
  rcases t with ⟨a,b,c,d⟩
  simp only [tuples,List.mem_flatMap,List.mem_map]
  exact ⟨a,option_mem a,b,option_mem b,c,option_mem c,d,option_mem d,rfl⟩

theorem options_nodup (r : Nat) : (options r).Nodup := by
  rw [options,List.nodup_cons]
  constructor
  · simp
  · rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
    exact (List.nodup_iff_pairwise_ne.mp (List.nodup_finRange r)).imp (by simp)

theorem tuples_nodup (r : Nat) : (tuples r).Nodup := by
  rw [List.nodup_iff_pairwise_ne,tuples,List.pairwise_flatMap]
  constructor
  · intro a _
    rw [List.pairwise_flatMap]
    constructor
    · intro b _
      rw [List.pairwise_flatMap]
      constructor
      · intro c _
        rw [List.pairwise_map]
        exact (List.nodup_iff_pairwise_ne.mp (options_nodup r)).imp (by simp)
      · apply (List.nodup_iff_pairwise_ne.mp (options_nodup r)).imp
        intro c c' hcc x hx y hy he
        simp [List.mem_map] at hx hy
        obtain ⟨d,_,rfl⟩ := hx
        obtain ⟨d',_,rfl⟩ := hy
        exact hcc (congrArg (fun t : Four r => t.2.2.1) he)
    · apply (List.nodup_iff_pairwise_ne.mp (options_nodup r)).imp
      intro b b' hbb x hx y hy he
      simp [List.mem_flatMap,List.mem_map] at hx hy
      obtain ⟨c,_,d,_,rfl⟩ := hx
      obtain ⟨c',_,d',_,rfl⟩ := hy
      exact hbb (congrArg (fun t : Four r => t.2.1) he)
  · apply (List.nodup_iff_pairwise_ne.mp (options_nodup r)).imp
    intro a a' haa x hx y hy he
    simp [List.mem_flatMap,List.mem_map] at hx hy
    obtain ⟨b,_,c,_,d,_,rfl⟩ := hx
    obtain ⟨b',_,c',_,d',_,rfl⟩ := hy
    exact haa (congrArg (fun t : Four r => t.1) he)

-- A literal enumeration of the vertices, with no repetitions.
def vertices (h r : Nat) : List (V h r) :=
  (List.finRange h).map Sum.inl ++
    (List.finRange 4).flatMap (fun i => (List.finRange r).map (fun j => Sum.inr (i,j)))

def sizeOfSelection {h r : Nat} (s : V h r → Bool) : Nat := ((vertices h r).filter s).length

theorem all_vertices {h r : Nat} (v : V h r) : v ∈ vertices h r := by
  cases v with
  | inl a => simp [vertices,List.mem_finRange]
  | inr p =>
    rcases p with ⟨i,j⟩
    simp [vertices,List.mem_finRange,List.mem_flatMap]


theorem vertices_nodup (h r : Nat) : (vertices h r).Nodup := by
  rw [vertices,List.nodup_append]
  refine ⟨?_,?_,?_⟩
  · rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
    exact (List.nodup_iff_pairwise_ne.mp (List.nodup_finRange h)).imp (by simp)
  · rw [List.nodup_iff_pairwise_ne,List.pairwise_flatMap]
    constructor
    · intro i _
      rw [List.pairwise_map]
      exact (List.nodup_iff_pairwise_ne.mp (List.nodup_finRange r)).imp (by simp)
    · apply (List.nodup_iff_pairwise_ne.mp (List.nodup_finRange 4)).imp
      intro i j hij u hu v hv he
      rw [List.mem_map] at hu hv
      obtain ⟨a,_,rfl⟩ := hu
      obtain ⟨b,_,rfl⟩ := hv
      have he' : (i,a)=(j,b) := Sum.inr.inj he
      exact hij (congrArg Prod.fst he')
  · intro a ha b hb
    rw [List.mem_map] at ha
    rw [List.mem_flatMap] at hb
    obtain ⟨a',_,rfl⟩ := ha
    obtain ⟨i,_,hi⟩ := hb
    rw [List.mem_map] at hi
    obtain ⟨j,_,rfl⟩ := hi
    simp

theorem adjacency_symmetric {h r : Nat} (u v : V h r) : Adj u v ↔ Adj v u := by
  constructor <;> intro ha
  all_goals
    obtain ⟨hn,hb⟩ := ha
    refine ⟨Ne.symm hn,?_⟩
    cases u <;> cases v <;> simp_all [Adj]
    all_goals exact hb.symm

theorem adjacency_irreflexive {h r : Nat} (u : V h r) : ¬ Adj u u := by
  simp [Adj]

theorem graph_order97 : (vertices 81 4).length=97 := by decide


def choices (h r : Nat) : List (Sum (Fin h) (Four r)) :=
  (List.finRange h).map Sum.inl ++ (tuples r).map Sum.inr

def choiceFn {h r : Nat} (t : Sum (Fin h) (Four r)) : Choice h r :=
  match t with | .inl a => .inl a | .inr p => .inr (tupleFn p)

def choiceTuple {h r : Nat} (c : Choice h r) : Sum (Fin h) (Four r) :=
  match c with | .inl a => .inl a | .inr f => .inr (fnTuple f)

theorem choice_inverse {h r : Nat} (c : Choice h r) : choiceFn (choiceTuple c)=c := by
  cases c <;> simp [choiceFn,choiceTuple,tuple_inverse2]

theorem all_choices {h r : Nat} (t : Sum (Fin h) (Four r)) : t ∈ choices h r := by
  cases t <;> simp [choices,List.mem_finRange,tuple_mem]

theorem choices_nodup (h r : Nat) : (choices h r).Nodup := by
  rw [choices,List.nodup_append]
  refine ⟨?_,?_,?_⟩
  · rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
    exact (List.nodup_iff_pairwise_ne.mp (List.nodup_finRange h)).imp (by simp)
  · rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
    exact (List.nodup_iff_pairwise_ne.mp (tuples_nodup r)).imp (by simp)
  · intro a ha b hb
    rw [List.mem_map] at ha hb
    obtain ⟨a',_,rfl⟩ := ha
    obtain ⟨b',_,rfl⟩ := hb
    simp

-- Count actual selected vertices without enumerating all Boolean functions.
theorem fin_filter_eq_one {r : Nat} (a : Fin r) :
    ((List.finRange r).filter (fun j => decide (a=j))).length=1 := by
  have h := List.Nodup.count_of_mem (List.nodup_finRange r) (List.mem_finRange a)
  rw [List.count_eq_length_filter] at h
  rw [← h]
  congr 1
  apply List.filter_congr
  intro j _
  apply Bool.eq_iff_iff.mpr
  simp only [beq_iff_eq,decide_eq_true_eq]
  exact eq_comm

theorem fin_filter_option {r : Nat} (o : Option (Fin r)) :
    ((List.finRange r).filter (fun j => decide (o=some j))).length=optWeight o := by
  cases o with
  | none => simp [optWeight]
  | some a => simpa [optWeight] using fin_filter_eq_one a

theorem emptyFilter {α : Type} (l : List α) : l.filter (fun _ => false)=[] :=
  List.filter_eq_nil_iff.mpr (by simp)

theorem finFour : List.finRange 4 = [0,1,2,3] := by decide

theorem size_left {h r : Nat} (a : Fin h) : sizeOfSelection (r:=r) (encode (.inl a))=1 := by
  simp [sizeOfSelection,vertices,List.filter_append,List.filter_map,encode,Function.comp_def,fin_filter_eq_one,emptyFilter,finFour]

theorem size_right {h r : Nat} (t : Four r) :
    sizeOfSelection (h:=h) (encode (.inr (tupleFn t)))=tupleWeight t := by
  have h0 : tupleFn t 0=t.1 := rfl
  have h1 : tupleFn t 1=t.2.1 := rfl
  have h2 : tupleFn t 2=t.2.2.1 := rfl
  have h3 : tupleFn t 3=t.2.2.2 := rfl
  simp [sizeOfSelection,vertices,List.filter_append,List.filter_map,encode,Function.comp_def,fin_filter_option,emptyFilter,finFour,tupleWeight,h0,h1,h2,h3]
  omega

theorem choice_inverse' {h r : Nat} (t : Sum (Fin h) (Four r)) : choiceTuple (choiceFn t)=t := by
  cases t <;> simp [choiceFn,choiceTuple,tuple_inverse1]

theorem choice_encoded_unique {h r : Nat} (s : V h r → Bool) (hs : Independent s) :
    ∃ t, t ∈ choices h r ∧ encode (choiceFn t)=s ∧
      ∀ t', encode (choiceFn t')=s → t'=t := by
  obtain ⟨c,hc⟩ := all_independent_encoded s hs
  refine ⟨choiceTuple c,all_choices _,?_,?_⟩
  · rw [choice_inverse,hc]
  · intro t' ht'
    have he : choiceFn t'=c := encode_injective (ht'.trans hc.symm)
    rw [← he,choice_inverse']

theorem optWeight_le1 {r : Nat} (o : Option (Fin r)) : optWeight o≤1 := by
  cases o <;> simp [optWeight]

theorem independent_size_le4 {h r : Nat} (s : V h r → Bool) (hs : Independent s) :
    sizeOfSelection s≤4 := by
  obtain ⟨c,hc⟩ := all_independent_encoded s hs
  rw [← hc]
  cases c with
  | inl a => rw [size_left]; decide
  | inr f =>
    rw [← tuple_inverse2 f,size_right]
    unfold tupleWeight
    have h1 := optWeight_le1 (fnTuple f).1
    have h2 := optWeight_le1 (fnTuple f).2.1
    have h3 := optWeight_le1 (fnTuple f).2.2.1
    have h4 := optWeight_le1 (fnTuple f).2.2.2
    omega

def graphCoefficients (h r : Nat) : List Nat := (List.range 5).map fun k =>
  ((choices h r).filter (fun t => decide (sizeOfSelection (encode (choiceFn t))=k))).length

theorem coefficient_bridge (h r : Nat) : graphCoefficients h r=coefficients h r := by
  unfold graphCoefficients coefficients
  apply List.map_congr_left
  intro k _
  simp [choices,List.filter_append,List.filter_map,choiceFn,Function.comp_def,size_left,size_right]
  by_cases hk : k=1
  · subst k
    rw [List.filter_eq_self.mpr (by simp)]
    simp
  · have hne : ¬ 1=k := Ne.symm hk
    simp [hk,hne,emptyFilter]

theorem witness_coefficients : coefficients 81 4 = [1,97,96,256,256] := by decide

#print axioms encoded_independent
#print axioms all_independent_encoded
#print axioms encode_injective
#print axioms independent_iff
#print axioms tuple_inverse1
#print axioms tuple_inverse2
#print axioms tuple_mem
#print axioms tuples_nodup
#print axioms all_vertices
#print axioms choice_inverse
#print axioms all_choices
#print axioms choices_nodup
#print axioms size_left
#print axioms size_right
theorem graph_witness_coefficients : graphCoefficients 81 4=[1,97,96,256,256] := by
  rw [coefficient_bridge,witness_coefficients]

#print axioms choice_encoded_unique
#print axioms independent_size_le4
#print axioms coefficient_bridge
#print axioms vertices_nodup
#print axioms adjacency_symmetric
#print axioms adjacency_irreflexive
#print axioms graph_order97
#print axioms graph_witness_coefficients
#print axioms witness_coefficients
end CubicGraph70
