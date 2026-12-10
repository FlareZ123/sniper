import Std
open Lean.Grind

namespace ConnectedTransform111

variable {R : Type} [Field R] [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]
local instance : NatCast R := Semiring.natCast
local instance : Coe Nat R := ⟨NatCast.natCast⟩

-- Polynomial factors, defined without division.
def fall (x : R) : Nat → R
  | 0 => 1
  | n+1 => fall x n * (x - (n : R))

def rise (x : R) : Nat → R
  | 0 => 1
  | n+1 => rise x n * (x + (n : R))

def fac : Nat → R
  | 0 => 1
  | n+1 => fac n * ((n : R)+1)

-- Peeling the first rather than the last factor.
theorem fall_peel (x : R) (n : Nat) : fall x (n+1) = x * fall (x-1) n := by
  induction n with
  | zero => simp [fall]; grind
  | succ n ih =>
    rw [fall, ih, fall]
    grind

theorem rise_peel (x : R) (n : Nat) : rise x (n+1) = x * rise (x+1) n := by
  induction n with
  | zero => simp [rise]; grind
  | succ n ih =>
    rw [rise, ih, rise]
    grind

theorem fac_pos (n : Nat) : (0 : R) < fac n := by
  induction n with
  | zero => simp [fac]; grind
  | succ n ih =>
    rw [fac]
    have hp : (0 : R) < (n : R)+1 := by grind
    exact OrderedRing.mul_pos ih hp

def B (L : Nat) (t : R) : R := rise t L / fac L

-- A backward Euler difference diagonalizes the shifted falling factorials.
def D (f : R → R) (t : R) : R := (t-1)*(f t-f (t-1))
def basis (j : Nat) (t : R) : R := fall (t-1) j

theorem D_basis (j : Nat) (t : R) : D (basis j) t = (j : R) * basis j t := by
  cases j with
  | zero => simp [D,basis,fall]; grind
  | succ n =>
    unfold D basis
    rw [fall_peel (t-1) n]
    simp only [fall]
    grind

theorem B_succ (L : Nat) (t : R) : B (L+1) t = B L t * (t+(L : R))/((L : R)+1) := by
  have hn : fac L ≠ (0 : R) := by have := fac_pos (R:=R) L; grind
  have hL : (L : R)+1 ≠ 0 := by grind
  unfold B
  rw [rise,fac]
  grind

theorem B_shift (L : Nat) (t : R) : B (L+1) (t-1) = B L t * (t-1)/((L : R)+1) := by
  have hn : fac L ≠ (0 : R) := by have := fac_pos (R:=R) L; grind
  have hL : (L : R)+1 ≠ 0 := by grind
  unfold B
  rw [rise_peel,fac]
  have he : t-1+1=t := by grind
  rw [he]
  grind

-- The exact weighted hockey-stick identity in each basis direction.
theorem weighted_basis_diff (L j : Nat) (t : R) :
  B (L+1) t * (((L : R)+1)/((L : R)+1+(j : R)) * basis j t) -
  B (L+1) (t-1) * (((L : R)+1)/((L : R)+1+(j : R)) * basis j (t-1)) =
  B L t * basis j t := by
  rw [B_succ, B_shift]
  have hd := D_basis (R:=R) j t
  unfold D at hd
  have h1 : (L : R)+1 ≠ 0 := by grind
  have h2 : (L : R)+1+(j : R) ≠ 0 := by grind
  grind

abbrev Coeffs (R : Type) := List (Nat × R)

def eval (cs : Coeffs R) (t : R) : R :=
  match cs with
  | [] => 0
  | (j,c)::rest => c*basis j t + eval rest t

def scale (cs : Coeffs R) (w : Nat → R) : Coeffs R := cs.map fun (j,c) => (j,c*w j)

def T (L : Nat) (cs : Coeffs R) (t : R) : R :=
  eval (scale cs fun j => ((L : R)+1)/((L : R)+1+(j : R))) t

theorem T_diff (L : Nat) (cs : Coeffs R) (t : R) :
  B (L+1) t * T L cs t - B (L+1) (t-1) * T L cs (t-1) = B L t * eval cs t := by
  induction cs with
  | nil => simp [T,eval,scale]; grind
  | cons p rest ih =>
    rcases p with ⟨j,c⟩
    simp only [T,scale,List.map_cons,eval] at ih ⊢
    have hb := weighted_basis_diff (R:=R) L j t
    grind

theorem D_eval (cs : Coeffs R) (t : R) : D (eval cs) t = eval (scale cs fun j => (j : R)) t := by
  induction cs with
  | nil => simp [D,eval,scale]; grind
  | cons p rest ih =>
    rcases p with ⟨j,c⟩
    simp only [D,eval,scale,List.map_cons] at ih ⊢
    have hb := D_basis (R:=R) j t
    unfold D at hb
    grind

theorem B_zero (L : Nat) : B (L+1) (0 : R) = 0 := by
  unfold B
  rw [rise_peel]
  grind

def weightedSum (L : Nat) (cs : Coeffs R) : Nat → R
  | 0 => 0
  | n+1 => weightedSum L cs n + B L ((n : R)+1)*eval cs ((n : R)+1)

-- Equality at every nonnegative integer, not just a finite check.
theorem weightedSum_formula (L : Nat) (cs : Coeffs R) (n : Nat) :
    weightedSum L cs n = B (L+1) (n : R) * T L cs (n : R) := by
  induction n with
  | zero =>
    have he : ((0:Nat):R)=0 := by grind
    rw [he, B_zero]
    simp [weightedSum]
    grind
  | succ n ih =>
    rw [weightedSum, ih]
    have h := T_diff (R:=R) L cs ((n : R)+1)
    have he : (n : R)+1-1=(n : R) := by grind
    rw [he] at h
    have hc : ((n+1:Nat):R)=(n : R)+1 := by grind
    rw [hc]
    grind

-- Exact second-order expansion; this is algebraic, not an asymptotic axiom.
def remainder (L : Nat) (cs : Coeffs R) (t : R) : R :=
  eval (scale cs fun j => -(j : R)^3 / (((L : R)+1)^2 * ((L : R)+1+(j : R)))) t

theorem scalar_expansion (l j : R) (hl : l ≠ 0) (hj : l+j ≠ 0) :
  l/(l+j) = 1-j/l+j^2/l^2-j^3/(l^2*(l+j)) := by
  grind

theorem T_expansion (L : Nat) (cs : Coeffs R) (t : R) :
    T L cs t = eval cs t - eval (scale cs fun j => (j : R)) t/((L : R)+1) +
      eval (scale cs fun j => (j : R)^2) t/((L : R)+1)^2 + remainder L cs t := by
  induction cs with
  | nil => simp [T,eval,scale,remainder]; grind
  | cons p rest ih =>
    rcases p with ⟨j,c⟩
    simp only [T,remainder,scale,List.map_cons,eval] at ih ⊢
    have h1 : (L : R)+1 ≠ 0 := by grind
    have h2 : (L : R)+1+(j : R) ≠ 0 := by grind
    have hs := scalar_expansion ((L : R)+1) (j : R) h1 h2
    grind

theorem D2_eval (cs : Coeffs R) (t : R) : D (D (eval cs)) t = eval (scale cs fun j => (j : R)^2) t := by
  induction cs with
  | nil => simp [D,eval,scale]; grind
  | cons p rest ih =>
    rcases p with ⟨j,c⟩
    simp only [D,eval,scale,List.map_cons] at ih ⊢
    have h1 := D_basis (R:=R) j t
    have h2 := D_basis (R:=R) j (t-1)
    unfold D at h1 h2
    grind

theorem boundary_second (f : R → R) (h0 : f 0 = 0) (h1 : f (-1) = 0) : D (D f) 0 = 2*f (-2) := by
  unfold D
  have e1 : (0:R)-1 = -1 := by grind
  have e2 : (-1:R)-1 = -2 := by grind
  rw [e1,e2,h0,h1]
  grind

end ConnectedTransform111
#print axioms ConnectedTransform111.D_basis
#print axioms ConnectedTransform111.weighted_basis_diff
#print axioms ConnectedTransform111.T_diff
#print axioms ConnectedTransform111.weightedSum_formula
#print axioms ConnectedTransform111.T_expansion
#print axioms ConnectedTransform111.D_eval
#print axioms ConnectedTransform111.D2_eval
#print axioms ConnectedTransform111.boundary_second

namespace TreeMapCounts111

-- All monotone assignments on a labelled n-element chain, values 0,...,t-1.
def chainMaps : (t n : Nat) → List (List Nat)
  | _, 0 => [[]]
  | 0, _+1 => []
  | t+1, n+1 => (chainMaps (t+1) n).map (0 :: ·) ++
      (chainMaps t (n+1)).map (List.map (·+1))
termination_by t n => (t,n)

-- The alternative head-zero/positive dichotomy counts exactly weak chains.
def weakChain (t n : Nat) (xs : List Nat) : Prop :=
  xs.length = n ∧ xs.Pairwise (· ≤ ·) ∧ ∀ x ∈ xs, x < t

theorem shift_injective (xs ys : List Nat) (h : xs.map (·+1) = ys.map (·+1)) : xs = ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all
  | cons x xs ih =>
    cases ys with
    | nil => simp at h
    | cons y ys =>
      simp only [List.map_cons, List.cons.injEq, Nat.add_right_cancel_iff] at h
      obtain ⟨rfl,ht⟩ := h
      rw [ih _ ht]

theorem weakChain_shift (t n : Nat) (xs : List Nat) :
    weakChain (t+1) n (xs.map (·+1)) ↔ weakChain t n xs := by
  simp only [weakChain,List.length_map,List.pairwise_map,List.mem_map]
  constructor
  · rintro ⟨hlen,hpair,hall⟩
    refine ⟨hlen, hpair.imp (fun h => by omega), ?_⟩
    intro x hx
    have h := hall (x+1) ⟨x,hx,rfl⟩
    omega
  · rintro ⟨hlen,hpair,hall⟩
    refine ⟨hlen, hpair.imp (fun h => by omega), ?_⟩
    intro x hx
    rcases hx with ⟨y,hy,rfl⟩
    have h := hall y hy
    omega

theorem weakChain_zero_cons (t n : Nat) (xs : List Nat) :
    weakChain (t+1) (n+1) (0::xs) ↔ weakChain (t+1) n xs := by
  simp [weakChain,List.pairwise_cons]

-- A nonempty monotone list with positive first value has every entry positive.
theorem positive_of_head (a : Nat) (xs : List Nat) (ha : a>0)
    (hp : (a::xs).Pairwise (·≤·)) : ∀ x ∈ a::xs, x>0 := by
  intro x hx
  simp at hx
  rcases hx with rfl | hx
  · exact ha
  · have hh := (List.pairwise_cons.mp hp).1 x hx
    omega

theorem shift_unshift (xs : List Nat) (h : ∀ x ∈ xs, x>0) :
    (xs.map (·-1)).map (·+1) = xs := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons,List.cons.injEq]
    refine ⟨by have hx := h x (by simp); omega, ih ?_⟩
    intro y hy
    exact h y (by simp [hy])

theorem chainMaps_mem (t n : Nat) (xs : List Nat) : xs ∈ chainMaps t n ↔ weakChain t n xs := by
  induction t generalizing n xs with
  | zero =>
    cases n with
    | zero => cases xs <;> simp [chainMaps,weakChain]
    | succ n =>
      cases xs with
      | nil => simp [chainMaps,weakChain]
      | cons x xs =>
        constructor
        · simp [chainMaps]
        · intro h
          have hx := h.2.2 x (by simp)
          omega
  | succ t iht =>
    induction n generalizing xs with
    | zero => cases xs <;> simp [chainMaps,weakChain]
    | succ n ihn =>
      rw [chainMaps]
      simp only [List.mem_append,List.mem_map]
      constructor
      · rintro (⟨ys,hy,rfl⟩ | ⟨ys,hy,rfl⟩)
        · exact (weakChain_zero_cons t n ys).mpr ((ihn ys).mp hy)
        · exact (weakChain_shift t (n+1) ys).mpr ((iht (n+1) ys).mp hy)
      · intro h
        cases xs with
        | nil => simp [weakChain] at h
        | cons a xs =>
          by_cases ha : a=0
          · subst a
            exact Or.inl ⟨xs,(ihn xs).mpr ((weakChain_zero_cons t n xs).mp h),rfl⟩
          · have hp := positive_of_head a xs (by omega) h.2.1
            let ys := (a::xs).map (·-1)
            have he : ys.map (·+1)=a::xs := shift_unshift _ hp
            right
            refine ⟨ys,(iht (n+1) ys).mpr ((weakChain_shift t (n+1) ys).mp ?_),he⟩
            rw [he]
            exact h

theorem nodup_map_inj {f : α → β} (inj : ∀ a b, f a = f b → a = b)
    {xs : List α} (h : xs.Nodup) : (xs.map f).Nodup := by
  exact List.pairwise_map.mpr (h.imp fun hne he => hne (inj _ _ he))

theorem chainMaps_nodup (t n : Nat) : (chainMaps t n).Nodup := by
  induction t generalizing n with
  | zero => cases n <;> simp [chainMaps]
  | succ t iht =>
    induction n with
    | zero => simp [chainMaps]
    | succ n ihn =>
      rw [chainMaps]
      apply List.nodup_append.mpr
      refine ⟨nodup_map_inj (fun a b h => (List.cons.inj h).2) ihn,
        nodup_map_inj shift_injective (iht (n+1)), ?_⟩
      intro a ha b hb eq
      obtain ⟨xs,hx,rfl⟩ := List.mem_map.mp ha
      obtain ⟨ys,hy,rfl⟩ := List.mem_map.mp hb
      cases ys with
      | nil => simp at eq
      | cons y ys => simp at eq

theorem chainMaps_length_succ (t n : Nat) :
    (chainMaps (t+1) (n+1)).length = (chainMaps (t+1) n).length + (chainMaps t (n+1)).length := by
  simp [chainMaps]

open ConnectedTransform111
variable {R : Type} [Field R] [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]
local instance : NatCast R := Semiring.natCast
local instance : Coe Nat R := ⟨NatCast.natCast⟩

-- Every chain-map count equals the chain binomial polynomial at integer t.
theorem chain_count_formula (t n : Nat) : ((chainMaps t n).length : R) = B n (t : R) := by
  induction t generalizing n with
  | zero =>
    cases n with
    | zero => simp [chainMaps,B,rise,fac]; grind
    | succ n =>
      have hz : ((0:Nat):R)=0 := by grind
      rw [hz, B_zero]
      simp [chainMaps]
      exact hz
  | succ t iht =>
    induction n with
    | zero => simp [chainMaps,B,rise,fac]; grind
    | succ n ihn =>
      rw [chainMaps_length_succ]
      have hsum : (((chainMaps (t+1) n).length + (chainMaps t (n+1)).length : Nat) : R) =
          ((chainMaps (t+1) n).length : R)+((chainMaps t (n+1)).length : R) := by grind
      rw [hsum,ihn,iht (n+1)]
      have ht : ((t+1:Nat):R)=(t : R)+1 := by grind
      rw [ht, B_succ n ((t : R)+1)]
      have hh := B_shift (R:=R) n ((t : R)+1)
      have he : (t:R)+1-1=(t:R) := by grind
      rw [he] at hh
      rw [hh]
      have hn : (n : R)+1 ≠ 0 := by grind
      grind

end TreeMapCounts111
#print axioms TreeMapCounts111.chainMaps_mem
#print axioms TreeMapCounts111.chainMaps_nodup
#print axioms TreeMapCounts111.chain_count_formula

namespace RootedForest111
open TreeMapCounts111
open ConnectedTransform111

def pairs (xs : List α) (ys : List β) : List (α × β) :=
  xs.flatMap fun x => ys.map fun y => (x,y)

theorem mem_pairs {xs : List α} {ys : List β} {x : α} {y : β} :
    (x,y) ∈ pairs xs ys ↔ x ∈ xs ∧ y ∈ ys := by
  simp [pairs,List.mem_flatMap,List.mem_map]

theorem length_pairs (xs : List α) (ys : List β) :
    (pairs xs ys).length = xs.length * ys.length := by
  induction xs with
  | nil => simp [pairs]
  | cons x xs ih =>
    change (ys.map (fun y => (x,y)) ++ pairs xs ys).length = (xs.length+1)*ys.length
    rw [List.length_append,List.length_map,ih,Nat.succ_mul,Nat.add_comm]

theorem nodup_pairs {xs : List α} {ys : List β} (hx : xs.Nodup) (hy : ys.Nodup) :
    (pairs xs ys).Nodup := by
  induction xs with
  | nil => simp [pairs]
  | cons x xs ih =>
    obtain ⟨hn,hs⟩ := List.nodup_cons.mp hx
    rw [pairs,List.flatMap_cons]
    apply List.nodup_append.mpr
    refine ⟨nodup_map_inj (fun a b e => congrArg Prod.snd e) hy,ih hs,?_⟩
    intro a ha b hb eq
    obtain ⟨y,_,rfl⟩ := List.mem_map.mp ha
    subst b
    have hb' : (x,y) ∈ pairs xs ys := hb
    exact hn (mem_pairs.mp hb').1

-- A labelled antichain of m vertices: every tuple of m allowed values.
def tuples (t : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | m+1 => (pairs (List.range t) (tuples t m)).map fun p => p.1::p.2

def weakTuple (t m : Nat) (xs : List Nat) : Prop := xs.length = m ∧ ∀ x ∈ xs, x < t

theorem tuples_mem (t m : Nat) (xs : List Nat) : xs ∈ tuples t m ↔ weakTuple t m xs := by
  induction m generalizing xs with
  | zero => cases xs <;> simp [tuples,weakTuple]
  | succ m ih =>
    cases xs with
    | nil => simp [tuples,weakTuple,List.mem_map]
    | cons x xs =>
      simp only [tuples,List.mem_map]
      constructor
      · rintro ⟨⟨a,b⟩,hp,he⟩
        simp at he
        obtain ⟨rfl,rfl⟩ := he
        obtain ⟨ha,hb⟩ := mem_pairs.mp hp
        obtain ⟨hlen,hall⟩ := (ih b).mp hb
        refine ⟨by simp [hlen],?_⟩
        intro q hq
        simp at hq
        rcases hq with rfl | hq
        · exact List.mem_range.mp ha
        · exact hall q hq
      · rintro ⟨hlen,hall⟩
        refine ⟨(x,xs),mem_pairs.mpr ⟨List.mem_range.mpr (hall x (by simp)),
          (ih xs).mpr ⟨by simpa using hlen,fun q hq => hall q (by simp [hq])⟩⟩,rfl⟩

theorem tuples_nodup (t m : Nat) : (tuples t m).Nodup := by
  induction m with
  | zero => simp [tuples]
  | succ m ih =>
    apply nodup_map_inj _ (nodup_pairs List.nodup_range ih)
    intro a b h
    rcases a with ⟨a,as⟩
    rcases b with ⟨b,bs⟩
    simpa [Prod.mk.injEq] using h

theorem tuples_length (t m : Nat) : (tuples t m).length = t^m := by
  induction m with
  | zero => simp [tuples]
  | succ m ih => simp [tuples,length_pairs,ih,Nat.pow_succ,Nat.mul_comm]

-- A star with m leaves below its own maximum, dual to the manuscript's
-- star with common minimum. Order duality preserves weak map counts.
abbrev StarMap := Nat × List Nat

def starMaps (m : Nat) : Nat → List StarMap
  | 0 => []
  | t+1 => (tuples (t+1) m).map (fun xs => (t,xs)) ++ starMaps m t

def weakStar (m t : Nat) (s : StarMap) : Prop := s.1 < t ∧ weakTuple (s.1+1) m s.2

theorem starMaps_mem (m t : Nat) (s : StarMap) : s ∈ starMaps m t ↔ weakStar m t s := by
  induction t with
  | zero => simp [starMaps,weakStar]
  | succ t ih =>
    rcases s with ⟨a,xs⟩
    simp only [starMaps,List.mem_append,List.mem_map,ih,weakStar,Prod.mk.injEq]
    constructor
    · rintro (⟨ys,hy,rfl,rfl⟩ | h)
      · exact ⟨by omega,(tuples_mem _ _ _).mp hy⟩
      · exact ⟨by omega,h.2⟩
    · rintro ⟨ha,hxs⟩
      by_cases he : a=t
      · subst a
        exact Or.inl ⟨xs,(tuples_mem _ _ _).mpr hxs,rfl,rfl⟩
      · exact Or.inr ⟨by omega,hxs⟩

theorem starMaps_nodup (m t : Nat) : (starMaps m t).Nodup := by
  induction t with
  | zero => simp [starMaps]
  | succ t ih =>
    rw [starMaps]
    apply List.nodup_append.mpr
    refine ⟨nodup_map_inj (fun a b e => congrArg Prod.snd e) (tuples_nodup _ _),ih,?_⟩
    intro a ha b hb eq
    obtain ⟨xs,_,rfl⟩ := List.mem_map.mp ha
    subst b
    have hh := (starMaps_mem _ _ _).mp hb
    exact Nat.lt_irrefl _ hh.1

theorem starMaps_length_succ (m t : Nat) :
    (starMaps m (t+1)).length = (t+1)^m + (starMaps m t).length := by
  simp [starMaps,tuples_length]

def forestMaps (t : Nat) : List Nat → List (List StarMap)
  | [] => [[]]
  | m::ms => (pairs (starMaps m t) (forestMaps t ms)).map (fun p => p.1::p.2)

def weakForest (t : Nat) : List Nat → List StarMap → Prop
  | [],[] => True
  | m::ms,s::ss => weakStar m t s ∧ weakForest t ms ss
  | _,_ => False

theorem forestMaps_mem (t : Nat) (ms : List Nat) (ss : List StarMap) :
    ss ∈ forestMaps t ms ↔ weakForest t ms ss := by
  induction ms generalizing ss with
  | nil => cases ss <;> simp [forestMaps,weakForest]
  | cons m ms ih =>
    cases ss with
    | nil => simp [forestMaps,weakForest,List.mem_map]
    | cons s ss =>
      simp only [forestMaps,weakForest,List.mem_map]
      constructor
      · rintro ⟨⟨a,b⟩,hp,he⟩
        simp at he
        obtain ⟨rfl,rfl⟩ := he
        obtain ⟨ha,hb⟩ := mem_pairs.mp hp
        exact ⟨(starMaps_mem _ _ _).mp ha,(ih _).mp hb⟩
      · rintro ⟨ha,hb⟩
        exact ⟨(s,ss),mem_pairs.mpr ⟨(starMaps_mem _ _ _).mpr ha,(ih _).mpr hb⟩,rfl⟩

theorem forestMaps_nodup (t : Nat) (ms : List Nat) : (forestMaps t ms).Nodup := by
  induction ms with
  | nil => simp [forestMaps]
  | cons m ms ih =>
    apply nodup_map_inj _ (nodup_pairs (starMaps_nodup _ _) ih)
    intro a b h
    rcases a with ⟨a,as⟩
    rcases b with ⟨b,bs⟩
    simpa [Prod.mk.injEq] using h

theorem forestMaps_length_cons (t m : Nat) (ms : List Nat) :
    (forestMaps t (m::ms)).length = (starMaps m t).length*(forestMaps t ms).length := by
  simp [forestMaps,length_pairs]

-- Actual weak maps of the connected poset: a maximum above the forest
-- of stars and the unrelated L-element chain. Values are 0,...,t-1.
abbrev RootMap := Nat × (List Nat × List StarMap)

def rootMaps (L : Nat) (ms : List Nat) : Nat → List RootMap
  | 0 => []
  | t+1 => (pairs (chainMaps (t+1) L) (forestMaps (t+1) ms)).map (fun p => (t,p)) ++ rootMaps L ms t

def weakRoot (L : Nat) (ms : List Nat) (t : Nat) (p : RootMap) : Prop :=
    p.1 < t ∧ weakChain (p.1+1) L p.2.1 ∧ weakForest (p.1+1) ms p.2.2

theorem rootMaps_mem (L : Nat) (ms : List Nat) (t : Nat) (p : RootMap) :
    p ∈ rootMaps L ms t ↔ weakRoot L ms t p := by
  induction t with
  | zero => simp [rootMaps,weakRoot]
  | succ t ih =>
    rcases p with ⟨a,c,f⟩
    simp only [rootMaps,List.mem_append,List.mem_map,ih,weakRoot,Prod.mk.injEq]
    constructor
    · rintro (⟨⟨xs,ys⟩,hy,rfl,rfl,rfl⟩ | h)
      · obtain ⟨hc,hf⟩ := mem_pairs.mp hy
        exact ⟨by omega,(chainMaps_mem _ _ _).mp hc,(forestMaps_mem _ _ _).mp hf⟩
      · exact ⟨by omega,h.2⟩
    · rintro ⟨ha,hc,hf⟩
      by_cases he : a=t
      · subst a
        exact Or.inl ⟨(c,f),mem_pairs.mpr ⟨(chainMaps_mem _ _ _).mpr hc,(forestMaps_mem _ _ _).mpr hf⟩,rfl,rfl⟩
      · exact Or.inr ⟨by omega,hc,hf⟩

theorem rootMaps_nodup (L : Nat) (ms : List Nat) (t : Nat) : (rootMaps L ms t).Nodup := by
  induction t with
  | zero => simp [rootMaps]
  | succ t ih =>
    rw [rootMaps]
    apply List.nodup_append.mpr
    refine ⟨nodup_map_inj (fun a b e => congrArg Prod.snd e) (nodup_pairs (chainMaps_nodup _ _) (forestMaps_nodup _ _)),ih,?_⟩
    intro a ha b hb eq
    obtain ⟨xs,_,rfl⟩ := List.mem_map.mp ha
    subst b
    have hh := (rootMaps_mem _ _ _ _).mp hb
    exact Nat.lt_irrefl _ hh.1

theorem rootMaps_length_succ (L : Nat) (ms : List Nat) (t : Nat) :
    (rootMaps L ms (t+1)).length = (chainMaps (t+1) L).length*(forestMaps (t+1) ms).length + (rootMaps L ms t).length := by
  simp [rootMaps,length_pairs]

variable {R : Type} [Field R] [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]
local instance : NatCast R := Semiring.natCast
local instance : Coe Nat R := ⟨NatCast.natCast⟩

-- The exact order-polynomial transform for every actual connected weak-map
-- count, assuming the input falling-factorial coefficients represent the
-- forest weak-map counts. This premise is the input polynomial identity,
-- not any assumed conclusion about the connected poset.
theorem root_count_formula (L : Nat) (ms : List Nat) (cs : Coeffs R)
    (hF : ∀ t : Nat, eval cs (t : R) = ((forestMaps t ms).length : R)) (t : Nat) :
    ((rootMaps L ms t).length : R) = B (L+1) (t : R) * T L cs (t : R) := by
  rw [← weightedSum_formula]
  induction t with
  | zero => simp [rootMaps,weightedSum]; grind
  | succ t ih =>
    rw [rootMaps_length_succ,weightedSum]
    have he : (((chainMaps (t+1) L).length*(forestMaps (t+1) ms).length + (rootMaps L ms t).length : Nat):R) =
        ((chainMaps (t+1) L).length : R)*((forestMaps (t+1) ms).length : R) + ((rootMaps L ms t).length : R) := by grind
    rw [he,chain_count_formula,← hF,ih]
    have ht : ((t+1:Nat):R)=(t:R)+1 := by grind
    rw [ht]
    grind

end RootedForest111
#print axioms RootedForest111.tuples_mem
#print axioms RootedForest111.tuples_nodup
#print axioms RootedForest111.tuples_length
#print axioms RootedForest111.starMaps_mem
#print axioms RootedForest111.starMaps_nodup
#print axioms RootedForest111.starMaps_length_succ
#print axioms RootedForest111.forestMaps_mem
#print axioms RootedForest111.forestMaps_nodup
#print axioms RootedForest111.forestMaps_length_cons
#print axioms RootedForest111.rootMaps_mem
#print axioms RootedForest111.rootMaps_nodup
#print axioms RootedForest111.root_count_formula

namespace BoundaryBounds111
open ConnectedTransform111
variable {R : Type} [Field R] [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]
local instance : NatCast R := Semiring.natCast
local instance : Coe Nat R := ⟨NatCast.natCast⟩

-- Absolute value in the abstract ordered field, avoiding Mathlib dependencies.
noncomputable def mag (x : R) : R := by
  classical
  exact if 0 ≤ x then x else -x

theorem mag_nonneg (x : R) : 0 ≤ mag x := by
  unfold mag
  split <;> grind

theorem le_mag (x : R) : x ≤ mag x := by
  unfold mag
  split <;> grind

theorem neg_le_mag (x : R) : -x ≤ mag x := by
  unfold mag
  split <;> grind

theorem mag_le_of_bounds (x a : R) (h1 : x ≤ a) (h2 : -x ≤ a) : mag x ≤ a := by
  unfold mag
  split <;> assumption

theorem mag_neg (x : R) : mag (-x) = mag x := by
  unfold mag
  split <;> split <;> grind

theorem mag_add_le (x y : R) : mag (x+y) ≤ mag x+mag y := by
  apply mag_le_of_bounds
  · have := le_mag x; have := le_mag y; grind
  · have := neg_le_mag x; have := neg_le_mag y; grind

theorem mag_mul (x y : R) : mag (x*y) = mag x*mag y := by
  classical
  by_cases hx : 0 ≤ x <;> by_cases hy : 0 ≤ y
  · have hxy := OrderedRing.mul_nonneg hx hy
    simp [mag,hx,hy,hxy]
  · have hxy : x*y ≤ 0 := by
      have := OrderedRing.mul_nonpos_of_nonneg_of_nonpos hx (by grind : y ≤ 0)
      exact this
    by_cases hz : 0 ≤ x*y <;> simp [mag,hx,hy,hz] <;> grind
  · have hxy : x*y ≤ 0 := by
      have := OrderedRing.mul_nonpos_of_nonpos_of_nonneg (by grind : x ≤ 0) hy
      exact this
    by_cases hz : 0 ≤ x*y <;> simp [mag,hx,hy,hz] <;> grind
  · have hxy := OrderedRing.mul_nonneg_of_nonpos_of_nonpos (by grind : x ≤ 0) (by grind : y ≤ 0)
    simp [mag,hx,hy,hxy]
    grind

theorem mag_of_nonneg (x : R) (h : 0 ≤ x) : mag x = x := by simp [mag,h]

theorem mul_bound {x y a b : R} (hx : mag x ≤ a) (hy : mag y ≤ b) : mag (x*y) ≤ a*b := by
  rw [mag_mul]
  have hxn := mag_nonneg x
  have hyn := mag_nonneg y
  have ha : 0 ≤ a := by grind
  have hb : 0 ≤ b := by grind
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hx hyn
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hy ha
  grind

theorem basis_bound (j : Nat) (t : R) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) : mag (basis j t) ≤ fac j := by
  induction j with
  | zero => simp [basis,fall,fac,mag]; grind
  | succ j ih =>
    unfold basis at ih ⊢
    rw [fall,fac]
    apply mul_bound ih
    apply mag_le_of_bounds
    · grind
    · grind

theorem pow_nonneg (x : R) (n : Nat) (hx : 0 ≤ x) : 0 ≤ x^n := by
  induction n with
  | zero => simp [Semiring.pow_zero]; grind
  | succ n ih => rw [Semiring.pow_succ]; exact OrderedRing.mul_nonneg ih hx

theorem pow_pos (x : R) (n : Nat) (hx : 0 < x) : 0 < x^n := by
  induction n with
  | zero => simp [Semiring.pow_zero]; grind
  | succ n ih => rw [Semiring.pow_succ]; exact OrderedRing.mul_pos ih hx

theorem rem_scalar_bound (l j : R) (hl : 0 < l) (hj : 0 ≤ j) :
    mag (-(j^3)/(l^2*(l+j))) ≤ j^3/l^3 := by
  have hp : 0 < l+j := by grind
  have hl2 := pow_pos l 2 hl
  have hl3 := pow_pos l 3 hl
  have hjs := pow_nonneg j 3 hj
  have hd := OrderedRing.mul_pos hl2 hp
  have hc : l^3 ≤ l^2*(l+j) := by
    have hh := OrderedRing.mul_nonneg (by grind : 0 ≤ l^2) hj
    grind
  have hq : j^3/l^3 ≥ 0 := by
    have hi := Field.IsOrdered.inv_nonneg_iff.mpr (by grind : 0 ≤ l^3)
    have hh := OrderedRing.mul_nonneg hjs hi
    grind
  have hqden : 0 ≤ (j^3/l^3)*(l^2*(l+j)) := OrderedRing.mul_nonneg hq (by grind)
  have he : ((-(j^3))/(l^2*(l+j)))*(l^2*(l+j)) = -(j^3) := by grind
  have hmul := OrderedRing.mul_le_mul_of_nonneg_left hc hq
  have he2 : (j^3/l^3)*l^3 = j^3 := by grind
  apply mag_le_of_bounds
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hd).mp
    rw [he]
    grind
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hd).mp
    have he3 : -(-(j^3)/(l^2*(l+j)))*(l^2*(l+j)) = j^3 := by grind
    rw [he3]
    grind

noncomputable def budget (cs : Coeffs R) : R :=
  match cs with
  | [] => 0
  | (j,c)::rest => mag c * (j : R)^3 * fac j + budget rest

theorem budget_nonneg (cs : Coeffs R) : 0 ≤ budget cs := by
  induction cs with
  | nil => simp [budget]
  | cons p rest ih =>
    rcases p with ⟨j,c⟩
    simp only [budget]
    have hj : (0:R) ≤ (j:R) := by grind
    have hp := pow_nonneg (j:R) 3 hj
    have hc := mag_nonneg c
    have hf := fac_pos (R:=R) j
    have hh := OrderedRing.mul_nonneg hc hp
    have hhh := OrderedRing.mul_nonneg hh (by grind : (0:R) ≤ fac j)
    grind

theorem rem_bound (L : Nat) (cs : Coeffs R) (t : R) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    mag (remainder L cs t) ≤ budget cs/((L:R)+1)^3 := by
  induction cs with
  | nil => simp [remainder,eval,scale,budget,mag]; grind
  | cons p rest ih =>
    rcases p with ⟨j,c⟩
    simp only [remainder,scale,List.map_cons,eval,budget] at ih ⊢
    let l : R := (L:R)+1
    have hl : 0 < l := by dsimp [l]; grind
    have hj : (0:R) ≤ (j:R) := by grind
    have h1 := rem_scalar_bound l (j:R) hl hj
    have h2 := basis_bound j t ht0 ht1
    have h3 := mul_bound (show mag c ≤ mag c by grind) h1
    have h4 := mul_bound h3 h2
    have h5 := mag_add_le (c*(-(j:R)^3/(l^2*(l+(j:R))))*basis j t)
      (eval (List.map (fun (j,c) => (j,c*(-(j:R)^3/(l^2*(l+(j:R)))))) rest) t)
    change mag (eval (List.map (fun (j,c) => (j,c*(-(j:R)^3/(l^2*(l+(j:R)))))) rest) t) ≤ budget rest/l^3 at ih
    change mag (c*(-(j:R)^3/(l^2*(l+(j:R))))*basis j t +
      eval (List.map (fun (j,c) => (j,c*(-(j:R)^3/(l^2*(l+(j:R)))))) rest) t) ≤
      (mag c*(j:R)^3*fac j+budget rest)/l^3
    have he : mag c*((j:R)^3/l^3)*fac j + budget rest/l^3 =
        (mag c*(j:R)^3*fac j+budget rest)/l^3 := by grind
    grind

-- The exact endpoint positivity implication, with the hypotheses of the
-- manuscript's local polynomial bounds explicitly separated from the algebra.
theorem endpoint_positive (L : Nat) (cs : Coeffs R) (t a b : R) (k : Nat) (eps : R)
    (heps : eps=1 ∨ eps= -1) (ht0 : 0 ≤ t) (ht1 : t ≤ 1)
    (hF : a*t^k ≤ eps*eval cs t) (hD : eps*D (eval cs) t ≤ b*t^k)
    (hD2 : 1 ≤ eps*D (D (eval cs)) t)
    (hL : b ≤ a*((L:R)+1)) (hC : budget cs < (L:R)+1) :
    0 < eps*T L cs t := by
  let l : R := (L:R)+1
  have hl : 0 < l := by dsimp [l]; grind
  have hl2 := pow_pos l 2 hl
  have hl3 := pow_pos l 3 hl
  have hk := pow_nonneg t k ht0
  have hrem := rem_bound L cs t ht0 ht1
  change mag (remainder L cs t) ≤ budget cs/l^3 at hrem
  have hr : -budget cs/l^3 ≤ eps*remainder L cs t := by
    rcases heps with h|h
    · rw [h,Semiring.one_mul]
      have h' := neg_le_mag (remainder L cs t)
      have h'' : -(budget cs/l^3) ≤ remainder L cs t := by grind
      have he : -budget cs/l^3 = -(budget cs/l^3) := by grind
      rwa [he]
    · rw [h]
      have h' := le_mag (remainder L cs t)
      have h'' : -(budget cs/l^3) ≤ -remainder L cs t := by grind
      have he : -budget cs/l^3 = -(budget cs/l^3) := by grind
      rw [he]
      grind
  have h := T_expansion L cs t
  rw [← D_eval cs t, ← D2_eval cs t] at h
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hL hk
  have h2 : b*t^k/l ≤ a*t^k := by
    have hh : (b*t^k/l)*l ≤ (a*t^k)*l := by grind
    exact (Field.IsOrdered.mul_le_mul_iff_of_pos_right hl).mp hh
  have h3 : eps*D (eval cs) t/l ≤ b*t^k/l := by
    have hh : (eps*D (eval cs) t/l)*l ≤ (b*t^k/l)*l := by grind
    exact (Field.IsOrdered.mul_le_mul_iff_of_pos_right hl).mp hh
  have h4 : 1/l^2 ≤ eps*D (D (eval cs)) t/l^2 := by
    have hh : (1/l^2)*l^2 ≤ (eps*D (D (eval cs)) t/l^2)*l^2 := by grind
    exact (Field.IsOrdered.mul_le_mul_iff_of_pos_right hl2).mp hh
  have h5 : 0 < 1/l^2-budget cs/l^3 := by
    have he : (1/l^2-budget cs/l^3)*l^3 = l-budget cs := by grind
    have hh : (0:R)*l^3 < (1/l^2-budget cs/l^3)*l^3 := by
      rw [he]
      change budget cs < l at hC
      grind
    exact (Field.IsOrdered.mul_lt_mul_iff_of_pos_right hl3).mp hh
  have h6 : eps*T L cs t = eps*eval cs t - eps*D (eval cs) t/l +
      eps*D (D (eval cs)) t/l^2 + eps*remainder L cs t := by
    rw [h]
    grind
  have h7 : 0 ≤ eps*eval cs t - eps*D (eval cs) t/l := by grind
  have h8 : 0 < eps*D (D (eval cs)) t/l^2 + eps*remainder L cs t := by grind
  grind

end BoundaryBounds111
#print axioms BoundaryBounds111.basis_bound
#print axioms BoundaryBounds111.rem_bound
#print axioms BoundaryBounds111.endpoint_positive

namespace ForestPolynomial111
open ConnectedTransform111
open RootedForest111
variable {R : Type} [Field R] [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]
local instance : NatCast R := Semiring.natCast
local instance : Coe Nat R := ⟨NatCast.natCast⟩

-- Construct the finite falling-factorial coefficients, rather than assuming
-- their existence or importing an opaque polynomial library.
def timesX (cs : Coeffs R) : Coeffs R :=
  match cs with
  | [] => []
  | (j,c)::rest => (j+1,c)::(j,c*((j:R)+1))::timesX rest

theorem X_basis (j : Nat) (t : R) : t*basis j t = basis (j+1) t + ((j:R)+1)*basis j t := by
  unfold basis
  rw [fall]
  grind

theorem eval_timesX (cs : Coeffs R) (t : R) : eval (timesX cs) t = t*eval cs t := by
  induction cs with
  | nil => simp [timesX,eval]; grind
  | cons p rest ih =>
    rcases p with ⟨j,c⟩
    simp only [timesX,eval] at ih ⊢
    have hb := X_basis j t
    grind

theorem eval_append (cs ds : Coeffs R) (t : R) : eval (cs++ds) t = eval cs t + eval ds t := by
  induction cs with
  | nil => simp [eval]; grind
  | cons p rest ih =>
    rcases p with ⟨j,c⟩
    simp only [List.cons_append,eval,ih]
    grind

theorem eval_scale_const (cs : Coeffs R) (a t : R) : eval (scale cs fun _ => a) t = a*eval cs t := by
  induction cs with
  | nil => simp [eval,scale]; grind
  | cons p rest ih =>
    rcases p with ⟨j,c⟩
    simp only [eval,scale,List.map_cons] at ih ⊢
    grind

def powerCoeffs (R : Type) [Field R] : Nat → Coeffs R
  | 0 => [(0,1)]
  | m+1 => timesX (powerCoeffs R m)

-- The preceding definition uses natural casts through the field; ordering is
-- not needed for computing coefficients.
theorem eval_power (m : Nat) (t : R) : eval (powerCoeffs R m) t = t^m := by
  induction m with
  | zero => simp [powerCoeffs,eval,basis,fall,Semiring.pow_zero]; grind
  | succ m ih => rw [powerCoeffs,eval_timesX,ih,Semiring.pow_succ]; grind

def starCoeffs (R : Type) [Field R] (m : Nat) : Coeffs R :=
  timesX (scale (powerCoeffs R m) fun j => 1/(1+(j:R)))

theorem B0 (t : R) : B 0 t = 1 := by
  simp [B,rise,fac]
  grind

theorem B1 (t : R) : B 1 t = t := by
  simp [B,rise,fac]
  grind

theorem eval_starCoeffs (m : Nat) (t : R) : eval (starCoeffs R m) t = B 1 t*T 0 (powerCoeffs R m) t := by
  unfold starCoeffs T
  rw [eval_timesX,B1]
  have he : (((0:Nat):R)+1)=1 := by grind
  rw [he]

theorem star_poly_diff (m : Nat) (t : R) :
    eval (starCoeffs R m) t - eval (starCoeffs R m) (t-1) = t^m := by
  rw [eval_starCoeffs,eval_starCoeffs,T_diff,B0,eval_power]
  grind

theorem star_poly_zero (m : Nat) : eval (starCoeffs R m) (0:R) = 0 := by
  rw [eval_starCoeffs,B1]
  grind

theorem star_count_formula (m t : Nat) : eval (starCoeffs R m) (t:R) = ((starMaps m t).length:R) := by
  induction t with
  | zero =>
    have he : ((0:Nat):R)=0 := by grind
    rw [he,star_poly_zero]
    simp [starMaps]
    exact he.symm
  | succ t ih =>
    have ht : ((t+1:Nat):R)=(t:R)+1 := by grind
    have hd := star_poly_diff m ((t:R)+1)
    have he : (t:R)+1-1=(t:R) := by grind
    rw [he,ih] at hd
    rw [starMaps_length_succ,ht]
    have hcast : ((((t+1)^m+(starMaps m t).length):Nat):R) = ((t:R)+1)^m+((starMaps m t).length:R) := by grind
    rw [hcast]
    grind

-- Multiplication of finite coefficient lists via the basis product.
def mulLinear (a : R) (cs : Coeffs R) : Coeffs R := timesX cs ++ scale cs (fun _ => -a)

theorem eval_mulLinear (a t : R) (cs : Coeffs R) : eval (mulLinear a cs) t = (t-a)*eval cs t := by
  unfold mulLinear
  rw [eval_append,eval_timesX,eval_scale_const]
  grind

def mulBasis (j : Nat) (cs : Coeffs R) : Coeffs R :=
  match j with
  | 0 => cs
  | n+1 => mulLinear ((n:R)+1) (mulBasis n cs)

theorem eval_mulBasis (j : Nat) (cs : Coeffs R) (t : R) : eval (mulBasis j cs) t = basis j t*eval cs t := by
  induction j with
  | zero => simp [mulBasis,basis,fall]; grind
  | succ j ih =>
    rw [mulBasis,eval_mulLinear,ih]
    unfold basis
    rw [fall]
    grind

def mulCoeffs (cs ds : Coeffs R) : Coeffs R :=
  match cs with
  | [] => []
  | (j,c)::rest => scale (mulBasis j ds) (fun _ => c) ++ mulCoeffs rest ds

theorem eval_mulCoeffs (cs ds : Coeffs R) (t : R) : eval (mulCoeffs cs ds) t = eval cs t*eval ds t := by
  induction cs with
  | nil => simp [mulCoeffs,eval]; grind
  | cons p rest ih =>
    rcases p with ⟨j,c⟩
    rw [mulCoeffs,eval_append,eval_scale_const,eval_mulBasis,ih,eval]
    grind

def forestCoeffs (R : Type) [Field R] : List Nat → Coeffs R
  | [] => [(0,1)]
  | m::ms => mulCoeffs (starCoeffs R m) (forestCoeffs R ms)

theorem forest_count_formula (ms : List Nat) (t : Nat) :
    eval (forestCoeffs R ms) (t:R) = ((forestMaps t ms).length:R) := by
  induction ms with
  | nil => simp [forestCoeffs,forestMaps,eval,basis,fall]; grind
  | cons m ms ih =>
    rw [forestCoeffs,eval_mulCoeffs,star_count_formula,ih,forestMaps_length_cons]
    grind

-- No input-coefficient hypothesis remains: the exact coefficients are
-- constructed for every finite list of arbitrary star sizes.
theorem connected_count_exact (L : Nat) (ms : List Nat) (t : Nat) :
    ((rootMaps L ms t).length:R) = B (L+1) (t:R)*T L (forestCoeffs R ms) (t:R) :=
  root_count_formula L ms (forestCoeffs R ms) (forest_count_formula ms) t

-- Additional endpoint identities for every positive even leaf count.
theorem star_neg_one (m : Nat) (hm : m>0) : eval (starCoeffs R m) (-1:R) = 0 := by
  have hd := star_poly_diff (R:=R) m 0
  have he : (0:R)-1 = -1 := by grind
  rw [he,star_poly_zero] at hd
  cases m with
  | zero => omega
  | succ m => rw [Semiring.pow_succ] at hd; grind

theorem neg_one_even_power (n : Nat) : (-1:R)^(2*n)=1 := by
  induction n with
  | zero => simp [Semiring.pow_zero]
  | succ n ih =>
    have he : 2*(n+1)=2*n+1+1 := by omega
    rw [he,Semiring.pow_succ,Semiring.pow_succ,ih]
    grind

theorem star_neg_two (n : Nat) (hn : n>0) : eval (starCoeffs R (2*n)) (-2:R) = -1 := by
  have hd := star_poly_diff (R:=R) (2*n) (-1)
  have he : (-1:R)-1= -2 := by grind
  rw [he,star_neg_one (2*n) (by omega),neg_one_even_power] at hd
  grind

end ForestPolynomial111
#print axioms ForestPolynomial111.eval_power
#print axioms ForestPolynomial111.star_poly_diff
#print axioms ForestPolynomial111.star_count_formula
#print axioms ForestPolynomial111.eval_mulCoeffs
#print axioms ForestPolynomial111.forest_count_formula
#print axioms ForestPolynomial111.connected_count_exact
#print axioms ForestPolynomial111.star_neg_one
#print axioms ForestPolynomial111.star_neg_two

namespace ForestEndpoint111
open ConnectedTransform111 ForestPolynomial111 BoundaryBounds111
variable {R : Type} [Field R] [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]
local instance : NatCast R := Semiring.natCast
local instance : Coe Nat R := ⟨NatCast.natCast⟩

-- All positive even leaf counts, with an explicit positive half.
def evenForest (ms : List Nat) : Prop := ∀ m ∈ ms, ∃ n : Nat, n>0 ∧ m=2*n

theorem forest_zero (m : Nat) (ms : List Nat) : eval (forestCoeffs R (m::ms)) (0:R) = 0 := by
  rw [forestCoeffs,eval_mulCoeffs,star_poly_zero]
  grind

theorem forest_neg_one (m : Nat) (ms : List Nat) (hm : m>0) :
    eval (forestCoeffs R (m::ms)) (-1:R) = 0 := by
  rw [forestCoeffs,eval_mulCoeffs,star_neg_one m hm]
  grind

theorem forest_neg_two (ms : List Nat) (h : evenForest ms) :
    eval (forestCoeffs R ms) (-2:R) = (-1:R)^ms.length := by
  induction ms with
  | nil => simp [forestCoeffs,eval,basis,fall,Semiring.pow_zero]; grind
  | cons m ms ih =>
    obtain ⟨n,hn,he⟩ := h m (by simp)
    have ht : evenForest ms := fun x hx => h x (by simp [hx])
    rw [forestCoeffs,eval_mulCoeffs,ih ht,he,star_neg_two n hn]
    simp only [List.length_cons,Semiring.pow_succ]
    grind

theorem forest_D2_zero (m : Nat) (ms : List Nat) (h : evenForest (m::ms)) :
    D (D (eval (forestCoeffs R (m::ms)))) (0:R) = 2*(-1:R)^(m::ms).length := by
  obtain ⟨n,hn,he⟩ := h m (by simp)
  have hm : m>0 := by omega
  rw [boundary_second _ (forest_zero m ms) (forest_neg_one m ms hm),forest_neg_two _ h]

-- Explicit cofactor functions for the two boundary divisibilities. They are
-- finite polynomial expressions (products of normalized star polynomials).
def zeroCofactor (ms : List Nat) (t : R) : R :=
  match ms with
  | [] => 1
  | m::ms => T 0 (powerCoeffs R m) t * zeroCofactor ms t

def shiftCofactor (ms : List Nat) (t : R) : R :=
  match ms with
  | [] => 1
  | m::ms => (T 0 (powerCoeffs R m) t - t^(m-1))*shiftCofactor ms t

theorem forest_factor_zero (ms : List Nat) (t : R) :
    eval (forestCoeffs R ms) t = t^ms.length * zeroCofactor ms t := by
  induction ms with
  | nil => simp [forestCoeffs,zeroCofactor,eval,basis,fall,Semiring.pow_zero]; grind
  | cons m ms ih =>
    rw [forestCoeffs,eval_mulCoeffs,eval_starCoeffs,B1,ih,zeroCofactor]
    simp only [List.length_cons,Semiring.pow_succ]
    grind

theorem star_shift_factor (m : Nat) (hm : m>0) (t : R) :
    eval (starCoeffs R m) (t-1) = t*(T 0 (powerCoeffs R m) t-t^(m-1)) := by
  have hd := star_poly_diff m t
  rw [eval_starCoeffs,B1] at hd
  cases m with
  | zero => omega
  | succ n =>
    simp only [Nat.succ_sub_one]
    rw [Semiring.pow_succ] at hd
    grind

theorem forest_factor_shift (ms : List Nat) (h : ∀ m ∈ ms, m>0) (t : R) :
    eval (forestCoeffs R ms) (t-1) = t^ms.length*shiftCofactor ms t := by
  induction ms with
  | nil => simp [forestCoeffs,shiftCofactor,eval,basis,fall,Semiring.pow_zero]; grind
  | cons m ms ih =>
    have hm := h m (by simp)
    have ht : ∀ x ∈ ms, x>0 := fun x hx => h x (by simp [hx])
    rw [forestCoeffs,eval_mulCoeffs,star_shift_factor m hm,ih ht,shiftCofactor]
    simp only [List.length_cons,Semiring.pow_succ]
    grind

theorem forest_D_factor (ms : List Nat) (h : ∀ m ∈ ms, m>0) (t : R) :
    D (eval (forestCoeffs R ms)) t = t^ms.length * ((t-1)*(zeroCofactor ms t-shiftCofactor ms t)) := by
  unfold D
  rw [forest_factor_zero,forest_factor_shift ms h]
  grind

theorem rise_pos (t : R) (n : Nat) (ht : 0<t) : 0<rise t n := by
  induction n with
  | zero => simp [rise]; grind
  | succ n ih =>
    rw [rise]
    exact OrderedRing.mul_pos ih (by grind)

theorem B_pos (L : Nat) (t : R) (ht : 0<t) : 0<B L t := by
  unfold B
  have h1 := rise_pos t L ht
  have h2 := fac_pos (R:=R) L
  have hi := Field.IsOrdered.inv_pos_iff.mpr h2
  have hh := OrderedRing.mul_pos h1 hi
  grind

theorem rise_one (L : Nat) : rise (1:R) L = fac L := by
  induction L with
  | zero => simp [rise,fac]
  | succ n ih => rw [rise,fac,ih]; grind

def Bcofactor (L : Nat) (t : R) : R := rise (t+1) L/fac (L+1)

theorem B_factor (L : Nat) (t : R) : B (L+1) t = t*Bcofactor L t := by
  unfold B Bcofactor
  rw [rise_peel]
  grind

theorem Bcofactor_zero (L : Nat) : Bcofactor L (0:R) = 1/((L:R)+1) := by
  unfold Bcofactor
  have he : (0:R)+1=1 := by grind
  rw [he,rise_one,fac]
  have hf := fac_pos (R:=R) L
  have hL : (L:R)+1≠0 := by grind
  grind

-- The algebraic cofactor at zero is exactly the linear coefficient of the
-- connected polynomial; positive B gives identical interior zero sets.
theorem connected_zero_iff (L : Nat) (ms : List Nat) (t : R) (ht : 0<t) :
    B (L+1) t*T L (forestCoeffs R ms) t = 0 ↔ T L (forestCoeffs R ms) t = 0 := by
  have hp := B_pos (L+1) t ht
  grind

theorem connected_linear_factor (L : Nat) (ms : List Nat) (t : R) :
    B (L+1) t*T L (forestCoeffs R ms) t = t*(Bcofactor L t*T L (forestCoeffs R ms) t) := by
  rw [B_factor]
  grind

theorem connected_linear_coefficient (L : Nat) (ms : List Nat) :
    Bcofactor L (0:R)*T L (forestCoeffs R ms) 0 = T L (forestCoeffs R ms) 0/((L:R)+1) := by
  rw [Bcofactor_zero]
  grind

end ForestEndpoint111
#print axioms ForestEndpoint111.forest_D2_zero
#print axioms ForestEndpoint111.forest_factor_zero
#print axioms ForestEndpoint111.forest_factor_shift
#print axioms ForestEndpoint111.forest_D_factor
#print axioms ForestEndpoint111.connected_zero_iff
#print axioms ForestEndpoint111.connected_linear_coefficient
