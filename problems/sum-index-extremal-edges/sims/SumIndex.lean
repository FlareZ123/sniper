import Std
open List

namespace SumIndex

abbrev Pair := Prod Nat Nat

def span (n t : Nat) : Nat := n - 1 - 2*t

def shellLen (n t : Nat) : Nat := 2 * span n t - 1

def pairAt (n t k : Nat) : Pair :=
  if k < span n t then (t, t+1+k)
  else (t+1+(k-span n t), n-1-t)

def shell (n t : Nat) : List Pair := (List.range (shellLen n t)).map (pairAt n t)

def allPairs (n : Nat) : List Pair := (List.range (n/2)).flatMap (shell n)

def M (n N : Nat) : Nat := ((List.range (n/2)).map (fun t => min N (shellLen n t))).sum

theorem span_pos (ht : t < n/2) : 0 < span n t := by
  unfold span
  omega

theorem shellLen_formula (ht : t < n/2) : shellLen n t = 2*n-3-4*t := by
  unfold shellLen span
  omega

theorem pairAt_bounds (ht : t < n/2) (hk : k < shellLen n t) :
    (pairAt n t k).1 < (pairAt n t k).2 ∧ (pairAt n t k).2 < n := by
  unfold pairAt shellLen span at *
  split <;> simp only [Prod.fst, Prod.snd] <;> omega

theorem pairAt_rank (ht : t < n/2) (hk : k < shellLen n t) :
    (pairAt n t k).1 + (pairAt n t k).2 = 2*t+1+k := by
  unfold pairAt shellLen span at *
  split <;> simp only [Prod.fst, Prod.snd] <;> omega

theorem pairAt_shell (ht : t < n/2) (hk : k < shellLen n t) :
    min (pairAt n t k).1 (n-1-(pairAt n t k).2) = t := by
  unfold pairAt shellLen span at *
  split <;> simp only [Prod.fst, Prod.snd] <;> omega

theorem pairAt_mono (ht : t < n/2) (hk : k < k') (hk' : k' < shellLen n t) :
    (pairAt n t k).1 <= (pairAt n t k').1 ∧
    (pairAt n t k).2 <= (pairAt n t k').2 := by
  unfold pairAt shellLen span at *
  split <;> split <;> simp only [Prod.fst, Prod.snd] <;> omega

theorem mem_shell_iff (ht : t < n/2) (p : Pair) :
    List.Mem p (shell n t) ↔ p.1 < p.2 ∧ p.2 < n ∧ min p.1 (n-1-p.2) = t := by
  constructor
  . intro hp
    obtain ⟨k,hk,hp⟩ := List.mem_map.mp hp
    subst p
    have hk' := List.mem_range.mp hk
    exact ⟨(pairAt_bounds ht hk').1, (pairAt_bounds ht hk').2, pairAt_shell ht hk'⟩
  . intro hp
    rcases p with ⟨i,j⟩
    simp only [Prod.fst, Prod.snd] at hp
    rcases hp with ⟨hij,hjn,hmin⟩
    by_cases h : i <= n-1-j
    . have he : t = i := by omega
      subst t
      apply List.mem_map.mpr
      refine ⟨j-i-1, List.mem_range.mpr ?_, ?_⟩
      . unfold shellLen span; omega
      . unfold pairAt span
        split <;> simp_all <;> omega
    . have he : t = n-1-j := by omega
      subst t
      apply List.mem_map.mpr
      refine ⟨span n (n-1-j)+(i-(n-1-j)-1), List.mem_range.mpr ?_, ?_⟩
      . unfold shellLen span; omega
      . unfold pairAt span
        split <;> simp_all <;> omega

theorem mem_allPairs_iff (p : Pair) :
    List.Mem p (allPairs n) ↔ p.1 < p.2 ∧ p.2 < n := by
  constructor
  . intro hp
    obtain ⟨t,ht,hm⟩ := List.mem_flatMap.mp hp
    exact ⟨((mem_shell_iff (List.mem_range.mp ht) p).mp hm).1,
      ((mem_shell_iff (List.mem_range.mp ht) p).mp hm).2.1⟩
  . intro hp
    let t := min p.1 (n-1-p.2)
    have ht : t < n/2 := by dsimp [t]; omega
    apply List.mem_flatMap.mpr
    exact ⟨t,List.mem_range.mpr ht,(mem_shell_iff ht p).mpr ⟨hp.1,hp.2,rfl⟩⟩


theorem shell_length : (shell n t).length = shellLen n t := by simp [shell]

theorem shell_nodup (ht : t < n/2) : (shell n t).Nodup := by
  change List.Pairwise (fun a b => a ≠ b) (shell n t)
  apply List.pairwise_iff_getElem.mpr
  intro i j hi hj hij
  have hi' : i < shellLen n t := by simpa [shell] using hi
  have hj' : j < shellLen n t := by simpa [shell] using hj
  simp only [shell, List.getElem_map, List.getElem_range]
  intro he
  have hr := congrArg (fun p : Pair => p.1 + p.2) he
  rw [pairAt_rank ht hi', pairAt_rank ht hj'] at hr
  omega

theorem allPairs_nodup : (allPairs n).Nodup := by
  change List.Pairwise (fun a b => a ≠ b) (allPairs n)
  unfold allPairs
  apply List.pairwise_flatMap.mpr
  constructor
  . intro t ht
    exact shell_nodup (List.mem_range.mp ht)
  . apply List.pairwise_iff_getElem.mpr
    intro i j hi hj hij
    simp only [List.getElem_range]
    have hi' : i < n/2 := by simpa using hi
    have hj' : j < n/2 := by simpa using hj
    intro a ha b hb he
    subst b
    have h1 := ((mem_shell_iff hi' a).mp ha).2.2
    have h2 := ((mem_shell_iff hj' a).mp hb).2.2
    omega

def labelSum (f : Nat -> Int) (p : Pair) : Int := f p.1 + f p.2

def edgeCount (n : Nat) (E : Pair -> Bool) : Nat := ((allPairs n).filter E).length

theorem chain_sums_strict (ht : t < n/2) (f : Nat -> Int)
    (hf : forall i j, i < j -> j < n -> f i < f j) :
    List.Pairwise (fun a b => labelSum f a < labelSum f b) (shell n t) := by
  apply List.pairwise_iff_getElem.mpr
  intro i j hi hj hij
  have hi' : i < shellLen n t := by simpa [shell] using hi
  have hj' : j < shellLen n t := by simpa [shell] using hj
  simp only [shell, List.getElem_map, List.getElem_range]
  have hmono := pairAt_mono ht hij hj'
  have hri := pairAt_rank ht hi'
  have hrj := pairAt_rank ht hj'
  have hbi := pairAt_bounds ht hi'
  have hbj := pairAt_bounds ht hj'
  have h1 : f (pairAt n t i).1 <= f (pairAt n t j).1 := by
    rcases Nat.lt_or_eq_of_le hmono.1 with h | h
    . exact Int.le_of_lt (hf _ _ h (by omega))
    . simp [h]
  have h2 : f (pairAt n t i).2 <= f (pairAt n t j).2 := by
    rcases Nat.lt_or_eq_of_le hmono.2 with h | h
    . exact Int.le_of_lt (hf _ _ h hbj.2)
    . simp [h]
  by_cases h : (pairAt n t i).1 < (pairAt n t j).1
  . have h3 := hf _ _ h (by omega)
    unfold labelSum
    omega
  . have h3 : (pairAt n t i).2 < (pairAt n t j).2 := by omega
    have h4 := hf _ _ h3 hbj.2
    unfold labelSum
    omega

theorem shell_count_bound (ht : t < n/2) (E : Pair -> Bool)
    (f : Nat -> Int) (hf : forall i j, i < j -> j < n -> f i < f j)
    (P : List Int) (hP : forall p, p.1 < p.2 -> p.2 < n -> E p = true -> List.Mem (labelSum f p) P) :
    ((shell n t).filter E).length <= min P.length (shellLen n t) := by
  have hstrict : List.Pairwise (fun a b => labelSum f a < labelSum f b) ((shell n t).filter E) :=
    List.Pairwise.sublist List.filter_sublist (chain_sums_strict ht f hf)
  have hnodup : (((shell n t).filter E).map (labelSum f)).Nodup := by
    change List.Pairwise (fun a b => a ≠ b) (((shell n t).filter E).map (labelSum f))
    apply List.pairwise_map.mpr
    exact hstrict.imp (fun h => Int.ne_of_lt h)
  have hsub : forall x, List.Mem x (((shell n t).filter E).map (labelSum f)) -> List.Mem x P := by
    intro x hx
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hx
    have hp' := List.mem_filter.mp hp
    have hb := (mem_shell_iff ht p).mp hp'.1
    exact hP p hb.1 hb.2.1 hp'.2
  have hb := hnodup.length_le_of_subset (fun {_} h => hsub _ h)
  rw [List.length_map] at hb
  have hc := List.length_filter_le E (shell n t)
  rw [shell_length] at hc
  omega

theorem sum_map_le_of_le {L : List Nat} (f g : Nat -> Nat)
    (h : forall x, List.Mem x L -> f x <= g x) :
    (L.map f).sum <= (L.map g).sum := by
  induction L with
  | nil => simp
  | cons a L ih =>
    simp only [List.map_cons, List.sum_cons]
    have h1 := h a (List.Mem.head _)
    have h2 := ih (fun x hx => h x (List.Mem.tail _ hx))
    omega

theorem edgeCount_by_shell (E : Pair -> Bool) :
    edgeCount n E = ((List.range (n/2)).map (fun t => ((shell n t).filter E).length)).sum := by
  simp only [edgeCount, allPairs, List.filter_flatMap, List.length_flatMap]

theorem extremal_upper (E : Pair -> Bool) (f : Nat -> Int)
    (hf : forall i j, i < j -> j < n -> f i < f j) (P : List Int)
    (hP : forall p, p.1 < p.2 -> p.2 < n -> E p = true -> List.Mem (labelSum f p) P) :
    edgeCount n E <= M n P.length := by
  rw [edgeCount_by_shell]
  unfold M
  apply sum_map_le_of_le
  intro t ht
  exact shell_count_bound (List.mem_range.mp ht) E f hf P hP


def low (n N : Nat) : Nat := n-1-(N-1)/2
def high (n N : Nat) : Nat := n-1+N/2

def central (n N : Nat) (p : Pair) : Bool :=
  decide (0 < N ∧ low n N <= p.1+p.2 ∧ p.1+p.2 <= high n N)

theorem central_shell_length (ht : t < n/2) (hN : N <= 2*n-3) :
    ((shell n t).filter (central n N)).length = min N (shellLen n t) := by
  by_cases h0 : N = 0
  . subst N
    simp [central]
  . have hform := shellLen_formula ht
    have hlh : high n N + 1 = low n N + N := by
      unfold high low
      omega
    by_cases hlarge : shellLen n t <= N
    . rw [Nat.min_eq_right hlarge]
      rw [← shell_length (n:=n) (t:=t)]
      apply List.length_filter_eq_length_iff.mpr
      intro p hp
      obtain ⟨k,hk,hp⟩ := List.mem_map.mp hp
      subst p
      have hk' := List.mem_range.mp hk
      have hr := pairAt_rank ht hk'
      simp only [central, decide_eq_true_eq]
      unfold low high
      omega
    . have hs : N <= shellLen n t := by omega
      rw [Nat.min_eq_left hs]
      let a := low n N - (2*t+1)
      have ha : a + 2*t+1 = low n N := by
        unfold a low
        omega
      have hab : a + N <= shellLen n t := by
        unfold a low
        omega
      let L := (List.range' a N).map (pairAt n t)
      have hlen : L.length = N := by simp [L]
      have hnodup : L.Nodup := by
        change List.Pairwise (fun a b => a ≠ b) L
        apply List.pairwise_iff_getElem.mpr
        intro i j hi hj hij
        have hi' : i < N := by simpa [L] using hi
        have hj' : j < N := by simpa [L] using hj
        simp only [L, List.getElem_map, List.getElem_range', Nat.one_mul]
        intro he
        have hr := congrArg (fun p : Pair => p.1+p.2) he
        rw [pairAt_rank ht (by omega : a+i < shellLen n t),
          pairAt_rank ht (by omega : a+j < shellLen n t)] at hr
        omega
      have hnodup' : ((shell n t).filter (central n N)).Nodup :=
        List.Pairwise.sublist List.filter_sublist (shell_nodup ht)
      have hequiv : forall p, List.Mem p L ↔ List.Mem p ((shell n t).filter (central n N)) := by
        intro p
        constructor
        . intro hp
          obtain ⟨k,hk,hp⟩ := List.mem_map.mp hp
          obtain ⟨i,hi,hk⟩ := List.mem_range'.mp hk
          subst k
          subst p
          simp only [Nat.one_mul] at *
          have hk' : a+i < shellLen n t := by omega
          apply List.mem_filter.mpr
          refine ⟨List.mem_map.mpr ⟨a+i,List.mem_range.mpr hk',rfl⟩,?_⟩
          simp only [central, decide_eq_true_eq, pairAt_rank ht hk']
          omega
        . intro hp
          obtain ⟨hmem,hc⟩ := List.mem_filter.mp hp
          obtain ⟨k,hk,hp⟩ := List.mem_map.mp hmem
          subst p
          have hk' := List.mem_range.mp hk
          simp only [central, decide_eq_true_eq, pairAt_rank ht hk'] at hc
          apply List.mem_map.mpr
          refine ⟨k,List.mem_range'.mpr ⟨k-a,?_,?_⟩,rfl⟩
          . omega
          . simp only [Nat.one_mul]
            omega
      have h1 := hnodup.length_le_of_subset (fun {p} h => (hequiv p).mp h)
      have h2 := hnodup'.length_le_of_subset (fun {p} h => (hequiv p).mpr h)
      omega

theorem extremal_attain (hN : N <= 2*n-3) : edgeCount n (central n N) = M n N := by
  rw [edgeCount_by_shell]
  unfold M
  congr 1
  apply List.map_congr_left
  intro t ht
  exact central_shell_length (List.mem_range.mp ht) hN

theorem sum_map_lt_of_lt_exists {L : List Nat} (f g : Nat -> Nat)
    (h : forall x, List.Mem x L -> f x <= g x)
    (hex : exists x, List.Mem x L ∧ f x < g x) :
    (L.map f).sum < (L.map g).sum := by
  induction L with
  | nil => obtain ⟨x,hx,_⟩ := hex; cases hx
  | cons a L ih =>
    simp only [List.map_cons, List.sum_cons]
    have h1 := h a (List.Mem.head _)
    have h2 := sum_map_le_of_le f g (L:=L) (fun x hx => h x (List.Mem.tail _ hx))
    obtain ⟨x,hx,hlt⟩ := hex
    cases hx with
    | head => omega
    | tail _ hx =>
      have h3 := ih (fun x hx => h x (List.Mem.tail _ hx)) ⟨x,hx,hlt⟩
      omega

theorem strict_increase (hn : 2 <= n) (hN : 0 < N) (hN' : N <= 2*n-3) :
    M n (N-1) < M n N := by
  unfold M
  apply sum_map_lt_of_lt_exists
  . intro x hx
    omega
  . refine ⟨0,List.mem_range.mpr (by omega),?_⟩
    rw [shellLen_formula (t:=0) (n:=n) (by omega)]
    omega

def centralPalette (n N : Nat) : List Int := (List.range' (low n N) N).map Int.ofNat

theorem centralPalette_length : (centralPalette n N).length = N := by simp [centralPalette]

theorem centralPalette_valid (hN : N <= 2*n-3) (p : Pair) (hp : central n N p = true) :
    List.Mem (labelSum Int.ofNat p) (centralPalette n N) := by
  simp only [central, decide_eq_true_eq] at hp
  unfold centralPalette
  apply List.mem_map.mpr
  refine ⟨p.1+p.2,List.mem_range'.mpr ⟨p.1+p.2-low n N,?_,?_⟩,?_⟩
  . unfold low high at *
    omega
  . simp only [Nat.one_mul]
    omega
  . simp [labelSum]

#print axioms extremal_upper
#print axioms extremal_attain
#print axioms strict_increase
#print axioms centralPalette_valid
end SumIndex
