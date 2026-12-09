import Std

namespace PointedBasis5

open List

def triples (l : List Nat) (test : Nat → Nat → Nat → Bool) : Bool :=
  match l with
  | [] => false
  | a::as =>
    let rec pairs : List Nat → Bool
      | [] => false
      | b::bs => bs.any (test a b) || pairs bs
    pairs as || triples as test

def pat231 (a b c : Nat) : Bool := decide (c<a ∧ a<b)
def pat213 (a b c : Nat) : Bool := decide (b<a ∧ a<c)

def pointed (sg : Bool) (p : List Nat) : Bool :=
  !(triples p.dropLast (if sg then pat231 else pat213))

def isCut (p : List Nat) (k : Nat) : Bool := (p.take k).all (· < k)

def sumCuts (p : List Nat) : List Nat := (List.range (p.length+1)).filter (isCut p)

def adjacent : List Nat → List (Nat × Nat)
  | [] => []
  | [_] => []
  | a::b::cs => (a,b)::adjacent (b::cs)

def closureMember (sg : Bool) (p : List Nat) : Bool :=
  (adjacent (sumCuts p)).all (fun (i,j) => pointed sg ((p.drop i).take (j-i)))

def standard (p : List Nat) : List Nat := p.map (fun x => (p.filter (· < x)).length)
def deleteAt (p : List Nat) (k : Nat) : List Nat := standard (p.take k ++ p.drop (k+1))
def basisMember (sg : Bool) (p : List Nat) : Bool :=
  !closureMember sg p && (List.range p.length).all (fun k => closureMember sg (deleteAt p k))

-- Generate every permutation by choosing a new first rank, then lifting the
-- suffix. The finite theorem below uses this fully exhaustive generator.
def liftRank (r x : Nat) : Nat := if r ≤ x then x+1 else x

def perms : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (List.range (n+1)).flatMap (fun r => (perms n).map (fun q => r :: q.map (liftRank r)))

def isPerm (n : Nat) (p : List Nat) : Prop := p.length = n ∧ p.Nodup ∧ ∀ x ∈ p, x < n

def dropRank (r x : Nat) : Nat := if r < x then x-1 else x

theorem lift_drop {r x : Nat} (h : x ≠ r) : liftRank r (dropRank r x) = x := by
  unfold liftRank dropRank
  split <;> (try split) <;> omega

theorem drop_inj {r x y : Nat} (hx : x ≠ r) (hy : y ≠ r) (h : dropRank r x = dropRank r y) : x = y := by
  have h' := congrArg (liftRank r) h
  simpa [lift_drop hx,lift_drop hy] using h'

theorem drop_bound {n r x : Nat} (hr : r < n+1) (hx : x < n+1) (h : x ≠ r) : dropRank r x < n := by
  unfold dropRank
  split <;> omega

theorem map_lift_drop {r : Nat} {xs : List Nat} (h : r ∉ xs) :
    (xs.map (dropRank r)).map (liftRank r) = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx : x ≠ r := by intro he; subst x; exact h (by simp)
    have ht : r ∉ xs := by intro hr; exact h (by simp [hr])
    simp [lift_drop hx,ih ht]

theorem perms_complete : ∀ n p, isPerm n p → p ∈ perms n := by
  intro n
  induction n with
  | zero =>
    intro p h
    have hp : p = [] := List.length_eq_zero_iff.mp h.1
    simp [hp,perms]
  | succ n ih =>
    intro p hp
    cases p with
    | nil => simp [isPerm] at hp
    | cons r xs =>
      have hr : r < n+1 := hp.2.2 r (by simp)
      have hn : xs.length = n := by have := hp.1; simp at this; omega
      have hd : r ∉ xs ∧ xs.Nodup := List.nodup_cons.mp hp.2.1
      let q := xs.map (dropRank r)
      have hq : isPerm n q := by
        refine ⟨by simp [q,hn],?_,?_⟩
        · unfold q
          rw [List.nodup_iff_pairwise_ne, List.pairwise_map]
          exact (List.nodup_iff_pairwise_ne.mp hd.2).imp_of_mem (by
            intro a b ha hb hne he
            have har : a ≠ r := by intro h; subst a; exact hd.1 ha
            have hbr : b ≠ r := by intro h; subst b; exact hd.1 hb
            exact hne (drop_inj har hbr he))
        · intro y hy
          obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hy
          exact drop_bound hr (hp.2.2 x (by simp [hx])) (by intro h; subst x; exact hd.1 hx)
      have hqm := ih q hq
      simp only [perms,List.mem_flatMap,List.mem_range,List.mem_map]
      exact ⟨r,hr,q,hqm,by simp [q,map_lift_drop hd.1]⟩

def localBasis (sg : Bool) : List (List Nat) := (List.range 7).flatMap (fun n => (perms n).filter (basisMember sg))

-- Compare as sets, independently of generator ordering.
def sameSet (a b : List (List Nat)) : Bool := a.all (fun p => b.contains p) && b.all (fun p => a.contains p)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem exact_plus_local : sameSet (localBasis true)
    [[1,3,0,2],[2,3,0,1],[2,3,1,0],[4,1,2,0,3]] = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem exact_minus_local : sameSet (localBasis false)
    [[2,0,3,1],[2,1,3,0],[1,4,0,2,3],[1,4,0,3,2],[4,1,0,2,3],[4,1,0,3,2]] = true := by decide

#print axioms perms_complete
#print axioms exact_plus_local
#print axioms exact_minus_local

end PointedBasis5
