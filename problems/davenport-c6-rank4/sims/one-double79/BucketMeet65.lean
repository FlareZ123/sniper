import FastMeet65

/-! Total-indexed buckets, with exact finite search equivalence. -/
namespace BucketMeet65
open MeetPairs79 SortedMeet65 FastMask65 FastMeet65

abbrev Buckets := Vector (List State) 625

def lookup (B : Buckets) (v : V) : List State := B[code v]'(code_lt v)

def insert (B : Buckets) (s : State) : Buckets :=
  B.set (code s.tot) (s :: lookup B s.tot) (code_lt s.tot)

theorem mem_insert (B : Buckets) (s t : State) (v : V) :
    t ∈ lookup (insert B s) v ↔ t ∈ lookup B v ∨ (t = s ∧ s.tot = v) := by
  unfold lookup insert
  rw [Vector.getElem_set]
  by_cases h : s.tot = v
  · subst v; simp [lookup,or_comm]
  · have hc : code s.tot ≠ code v := fun h' => h (code_inj h')
    simp [hc,h]

def emptyBuckets : Buckets := Vector.replicate 625 []

theorem lookup_empty (v : V) : lookup emptyBuckets v = [] := by
  simp [lookup,emptyBuckets]

def bucketize (L : List State) : Buckets := L.foldl insert emptyBuckets

theorem mem_foldBuckets (B : Buckets) (L : List State) (t : State) (v : V) :
    t ∈ lookup (L.foldl insert B) v ↔ t ∈ lookup B v ∨ (t ∈ L ∧ t.tot = v) := by
  induction L generalizing B with
  | nil => simp
  | cons s L ih =>
    simp only [List.foldl_cons,ih,mem_insert,List.mem_cons]
    constructor
    · rintro ((h|⟨rfl,h⟩)|⟨h,hv⟩)
      · exact Or.inl h
      · exact Or.inr ⟨Or.inl rfl,h⟩
      · exact Or.inr ⟨Or.inr h,hv⟩
    · rintro (h|⟨(rfl|h),hv⟩)
      · exact Or.inl (Or.inl h)
      · exact Or.inl (Or.inr ⟨rfl,hv⟩)
      · exact Or.inr ⟨h,hv⟩

theorem mem_bucketize (L : List State) (t : State) (v : V) :
    t ∈ lookup (bucketize L) v ↔ t ∈ L ∧ t.tot = v := by
  simp [bucketize,mem_foldBuckets,lookup_empty]

def need (S t : V) : V := add S (neg t)

theorem need_iff (S l r : V) : l = need S r ↔ add l r = S := by
  constructor
  · intro h; rw [h,need,add_assoc,add_neg_left,add_zero]
  · intro h; rw [need,←h,add_assoc,add_neg,add_zero]

def joinWithoutTotal (l r : State) : Bool :=
  decide (l.last.getD 0 ≤ r.first.getD 0) && crossFast l r

def searchBuckets (S : V) (L R : List State) : Bool :=
  let B := bucketize L
  R.any fun r => (lookup B (need S r.tot)).any fun l => joinWithoutTotal l r

theorem searchBuckets_correct (S : V) (L R : List State) :
    searchBuckets S L R = L.any (fun l => R.any (joinFast S l)) := by
  apply Bool.eq_iff_iff.mpr
  simp only [searchBuckets,List.any_eq_true,mem_bucketize,need_iff,
    joinWithoutTotal,joinFast,Bool.and_eq_true,decide_eq_true_eq]
  constructor
  · rintro ⟨r,hr,l,⟨hl,ht⟩,ho,hc⟩
    exact ⟨l,hl,r,hr,⟨ht,ho⟩,hc⟩
  · rintro ⟨l,hl,r,hr,⟨ht,ho⟩,hc⟩
    exact ⟨r,hr,l,⟨hl,ht⟩,ho,hc⟩

def fastSurvivor (D : List V) (f : V → Bool) (S : V) : Bool :=
  let h := maskOf (halfForbidden f S)
  let init := initial f
  let L := enumerateStates D h 6 0 init
  let R := enumerateStates D h 7 0 init
  searchBuckets S L R

theorem fastSurvivor_correct (D : List V) (f : V → Bool) (S : V) :
    fastSurvivor D f S = survivor D f S := by
  simp only [fastSurvivor,initial_correct D f,enumerateStates_correct,searchBuckets_correct,
    List.any_map,Function.comp_def,joinFast_correct,survivor]

theorem fastSurvivor_iff (D : List V) (f : V → Bool) (S : V) (h0 : f zero = false) :
    fastSurvivor D f S = true ↔ ∃ l : List V, l.length = 13 ∧
      (∀ v ∈ l, v ∈ D) ∧ total l = S ∧ Good l (fun x => f x = true) := by
  rw [fastSurvivor_correct,survivor_iff D f S h0]

theorem fast_no_survivor (D : List V) (f : V → Bool) (S : V) (h0 : f zero = false)
    (h : fastSurvivor D f S = false) : ∀ l : List V, l.length = 13 →
      (∀ v ∈ l, v ∈ D) → total l = S → ¬Good l (fun x => f x = true) := by
  exact no_survivor D f S h0 (by rw [←fastSurvivor_correct]; exact h)

#print axioms mem_bucketize
#print axioms searchBuckets_correct
#print axioms fastSurvivor_correct
#print axioms fastSurvivor_iff
#print axioms fast_no_survivor
end BucketMeet65
