import Poset
import Diff
namespace Width30

-- Literal multichains, stored in reverse time order, omitting time zero.
inductive Path (P : Spec) : Nat -> State -> List State -> Prop where
  | zero : Path P 0 (0,0) []
  | succ {t p q cs} : Path P t q cs -> valid P p -> before q p -> Path P (t+1) p (p::cs)

def rectangle (p : State) : List State :=
  (List.range (p.1+1)).flatMap (fun i => (List.range (p.2+1)).map (fun j => (i,j)))

theorem mem_rectangle (p q : State) : q ∈ rectangle p ↔ before q p := by
  rcases q with ⟨i,j⟩
  simp [rectangle,before,List.mem_flatMap,List.mem_map,List.mem_range]
  omega

def enumerate (P : Spec) : Nat -> State -> List (List State)
  | 0, p => if p=(0,0) then [[]] else []
  | t+1,p => if valid P p then
      (rectangle p).flatMap (fun q => (enumerate P t q).map (fun cs => p::cs))
    else []

theorem mem_enumerate (P : Spec) (t : Nat) (p : State) (cs : List State) :
    cs ∈ enumerate P t p ↔ Path P t p cs := by
  induction t generalizing p cs with
  | zero =>
    simp only [enumerate]
    constructor
    · intro h
      split at h
      · rename_i he; have hc : cs=[] := by simpa using h
        subst p; subst cs; exact Path.zero
      · simp at h
    · intro h; cases h; simp
  | succ t ih =>
    constructor
    · intro h
      simp only [enumerate] at h
      split at h
      · rename_i hv
        rw [List.mem_flatMap] at h
        rcases h with ⟨q,hq,hc⟩
        rw [List.mem_map] at hc
        rcases hc with ⟨tail,ht,he⟩
        subst cs
        exact Path.succ ((ih _ _).1 ht) hv ((mem_rectangle p q).1 hq)
      · simp at h
    · intro h
      cases h with
      | succ hp hv hb =>
        simp only [enumerate,hv,ite_true,List.mem_flatMap,List.mem_map]
        exact ⟨_,(mem_rectangle _ _).2 hb,_,(ih _ _).2 hp,rfl⟩

theorem path_endpoint (P : Spec) (t : Nat) (p : State) (cs : List State) (h : Path P t p cs) :
    cs.head! = p ∨ (t=0 ∧ p=(0,0) ∧ cs=[]) := by
  cases h with
  | zero => right; simp
  | succ hp hv hb => left; rfl

theorem path_unique_end (P : Spec) (t : Nat) (p q : State) (cs : List State)
    (hp : Path P t p cs) (hq : Path P t q cs) : p=q := by
  cases hp <;> cases hq <;> rfl

theorem nodup_map_inj {α β : Type} (f : α -> β) (h : forall a b, f a=f b -> a=b)
    (xs : List α) (hn : xs.Nodup) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.nodup_cons] at hn
    simp only [List.map_cons,List.nodup_cons,List.mem_map]
    refine ⟨?_,ih hn.2⟩
    rintro ⟨b,hb,he⟩
    exact hn.1 ((h b a he) ▸ hb)

theorem nodup_flatMap_disjoint {α β : Type} (f : α -> List β) (xs : List α) (hn : xs.Nodup)
    (hN : forall a, a ∈ xs -> (f a).Nodup)
    (hD : forall a, a∈xs -> forall b, b∈xs -> a≠b -> forall z, z∈f a -> z∉f b) :
    (xs.flatMap f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.nodup_cons] at hn
    rw [List.flatMap_cons,List.nodup_append]
    refine ⟨hN a (by simp),ih hn.2 (fun b hb => hN b (by simp [hb])) (fun b hb c hc => hD b (by simp [hb]) c (by simp [hc])),?_⟩
    intro u hu v hv he
    rw [List.mem_flatMap] at hv
    rcases hv with ⟨b,hb,hvb⟩
    have hne : a≠b := by intro h; exact hn.1 (h ▸ hb)
    exact hD a (by simp) b (by simp [hb]) hne u hu (he ▸ hvb)

theorem rectangle_nodup (p : State) : (rectangle p).Nodup := by
  apply nodup_flatMap_disjoint _ _ List.nodup_range
  · intro i _; exact nodup_map_inj _ (by simp) _ List.nodup_range
  · intro a _ b _ hab z hz hz'
    rw [List.mem_map] at hz hz'
    rcases hz with ⟨u,_,hu⟩
    rcases hz' with ⟨v,_,hv⟩
    exact hab (congrArg Prod.fst (hu.trans hv.symm))

theorem enumerate_nodup (P : Spec) (t : Nat) (p : State) : (enumerate P t p).Nodup := by
  induction t generalizing p with
  | zero => simp [enumerate]; split <;> simp
  | succ t ih =>
    simp only [enumerate]
    split
    · apply nodup_flatMap_disjoint _ _ (rectangle_nodup p)
      · intro q _; exact nodup_map_inj _ (by simp) _ (ih q)
      · intro q _ r _ hne z hz hzr
        rw [List.mem_map] at hz hzr
        rcases hz with ⟨a,ha,he⟩
        rcases hzr with ⟨b,hb,hf⟩
        have e : a=b := by injection (he.trans hf.symm)
        subst b
        exact hne (path_unique_end P t q r a ((mem_enumerate _ _ _ _).1 ha) ((mem_enumerate _ _ _ _).1 hb))
    · simp

-- A path is exactly a multichain of lower ideals with the indicated endpoints.
def chain (P : Spec) (t : Nat) (p : State) (C : Nat -> State) : Prop :=
  C 0 = (0,0) ∧ C t = p ∧ (forall s, s<=t -> valid P (C s)) ∧
  (forall s u, s<=u -> u<=t -> before (C s) (C u))

def reverseCuts (C : Nat -> State) : Nat -> List State
  | 0 => []
  | t+1 => C (t+1)::reverseCuts C t

theorem chain_path (P : Spec) (t : Nat) (p : State) (C : Nat -> State)
    (h : chain P t p C) : Path P t p (reverseCuts C t) := by
  induction t generalizing p with
  | zero =>
    have hp : p=(0,0) := h.2.1.symm.trans h.1
    subst p; exact Path.zero
  | succ t ih =>
    have hsub : chain P t (C t) C := ⟨h.1,rfl,fun s hs => h.2.2.1 s (by omega),fun s u hsu hu => h.2.2.2 s u hsu (by omega)⟩
    have hv := h.2.2.1 (t+1) (Nat.le_refl _)
    have hb := h.2.2.2 t (t+1) (by omega) (Nat.le_refl _)
    have hp := h.2.1
    rw [←hp]
    exact Path.succ (ih _ hsub) hv hb

theorem path_chain (P : Spec) (t : Nat) (p : State) (cs : List State) (h : Path P t p cs) :
    ∃ C, chain P t p C ∧ reverseCuts C t=cs := by
  induction h with
  | zero =>
    exact ⟨fun _ => (0,0),⟨rfl,rfl,by intro s _; simp [valid],by intro s u _ _; simp [before]⟩,rfl⟩
  | @succ t p q cs hp hv hb ih =>
    rcases ih with ⟨C,hC,hcs⟩
    let D : Nat -> State := fun s => if s=t+1 then p else C s
    have hD : forall s, s<=t -> D s=C s := by intro s hs; simp [D,show s≠t+1 by omega]
    have ht : D (t+1)=p := by simp [D]
    refine ⟨D,⟨(hD 0 (by omega)).trans hC.1,ht,?_,?_⟩,?_⟩
    · intro s hs
      by_cases he : s=t+1
      · subst s; rw [ht]; exact hv
      · rw [hD s (by omega)]; exact hC.2.2.1 s (by omega)
    · intro s u hsu hu
      by_cases he : u=t+1
      · subst u; rw [ht]
        by_cases hs : s=t+1
        · subst s; rw [ht]; simp [before]
        · rw [hD s (by omega)]
          have hpre := hC.2.2.2 s t (by omega) (Nat.le_refl _)
          rw [hC.2.1] at hpre
          exact ⟨Nat.le_trans hpre.1 hb.1,Nat.le_trans hpre.2 hb.2⟩
      · rw [hD s (by omega),hD u (by omega)]; exact hC.2.2.2 s u hsu (by omega)
    · have hprefix : forall j, j<=t -> reverseCuts D j=reverseCuts C j := by
        intro j hj; induction j with
        | zero => rfl
        | succ j ih => simp only [reverseCuts,hD (j+1) hj,ih (by omega)]
      simp only [reverseCuts,ht,hprefix t (Nat.le_refl _),hcs]

theorem reverseCuts_inj (C D : Nat -> State) (t : Nat) (h : reverseCuts C t=reverseCuts D t)
    (s : Nat) (hs : 0<s) (hst : s<=t) : C s=D s := by
  induction t with
  | zero => omega
  | succ t ih =>
    simp only [reverseCuts,List.cons.injEq] at h
    by_cases he : s=t+1
    · subst s; exact h.1
    · exact ih h.2 (by omega)

-- Exact enumeration of literal weak maps by the reverse lists.
def mapCode (P : Spec) (t : Nat) (f : Vertex P -> Nat) : List State := reverseCuts (cut P f) t

theorem weak_code_mem (P : Spec) (hP : P.good) (t : Nat) (f : Vertex P -> Nat) (h : weak P t f) :
    mapCode P t f ∈ enumerate P t (P.m,P.n) :=
  (mem_enumerate _ _ _ _).2 (chain_path P t _ _ (weak_cuts P hP t f h))

theorem weak_code_inj (P : Spec) (_hP : P.good) (t : Nat) (f g : Vertex P -> Nat)
    (hf : weak P t f) (hg : weak P t g) (he : mapCode P t f=mapCode P t g) : f=g := by
  funext v
  have ef := reverseCuts_inj _ _ t he (f v) (hf.1 v).1 (hf.1 v).2
  have eg := reverseCuts_inj _ _ t he (g v) (hg.1 v).1 (hg.1 v).2
  have h1 := (cut_inside P f (f v) hf.2 v).2 (Nat.le_refl _)
  have h2 := (cut_inside P g (g v) hg.2 v).2 (Nat.le_refl _)
  rw [ef] at h1; rw [←eg] at h2
  exact Nat.le_antisymm ((cut_inside P f _ hf.2 v).1 h2) ((cut_inside P g _ hg.2 v).1 h1)

theorem weak_code_surj (P : Spec) (hP : P.good) (t : Nat) (cs : List State)
    (h : cs ∈ enumerate P t (P.m,P.n)) : ∃ f, weak P t f ∧ mapCode P t f=cs := by
  rcases path_chain P t _ cs ((mem_enumerate _ _ _ _).1 h) with ⟨C,hC,he⟩
  let f := fromCuts P t C
  refine ⟨f,fromCuts_weak P C t hC,?_⟩
  have hpre : forall j, j<=t -> reverseCuts (cut P f) j=reverseCuts C j := by
    intro j hj; induction j with
    | zero => rfl
    | succ j ih => simp only [reverseCuts,cut_inverse P hP t C hC (j+1) hj,ih (by omega),f]
  exact (hpre t (Nat.le_refl _)).trans he

-- Cardinality of a duplicate-free list coding precisely all weak maps.
def count (P : Spec) (t : Nat) (p : State) : Nat := (enumerate P t p).length

theorem count_zero (P : Spec) (p : State) : count P 0 p = if p=(0,0) then 1 else 0 := by
  simp [count,enumerate]; split <;> simp

theorem sum_flatMap {α : Type} (f : α -> List Nat) (xs : List α) :
    (xs.flatMap f).sum = (xs.map (fun x => (f x).sum)).sum := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [List.sum_append,ih]

theorem count_step (P : Spec) (t : Nat) (p : State) :
    count P (t+1) p = if valid P p then
      ((List.range (p.1+1)).map (fun i => ((List.range (p.2+1)).map (fun j => count P t (i,j))).sum)).sum else 0 := by
  simp only [count,enumerate]
  split
  · rw [List.length_flatMap]
    simp [rectangle,List.map_flatMap,List.map_map,sum_flatMap,Function.comp_def]
  · rfl

end Width30
