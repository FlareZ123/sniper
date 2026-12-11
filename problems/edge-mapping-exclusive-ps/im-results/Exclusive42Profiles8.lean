import Exclusive42Agent8

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace Exclusive42Agent8

def insertBy {α : Type} (le : α → α → Bool) (x : α) : List α → List α
  | [] => [x]
  | y::ys => if le x y then x::y::ys else y :: insertBy le x ys

def sortBy {α : Type} (le : α → α → Bool) : List α → List α
  | [] => []
  | x::xs => insertBy le x (sortBy le xs)

theorem insert_perm {α : Type} (le : α → α → Bool) (x : α) (xs : List α) :
    (insertBy le x xs).Perm (x::xs) := by
  induction xs with
  | nil => simp [insertBy]
  | cons y ys ih =>
    simp only [insertBy]
    split
    · exact List.Perm.refl _
    · exact (ih.cons y).trans (List.Perm.swap x y ys)

theorem sort_perm {α : Type} (le : α → α → Bool) (xs : List α) :
    (sortBy le xs).Perm xs := by
  induction xs with
  | nil => simp [sortBy]
  | cons x xs ih => exact (insert_perm le x (sortBy le xs)).trans (ih.cons x)

def feasibleK (h : Host) : Bool := search ((sortBy (fun a b => (domain h a).length ≤ (domain h b).length) h).map (domain h)) 0

theorem feasibleK_of_map {h : Host} {f : Edge → Edge} (hn : h.Nodup)
    (ha : Active h f) (hc : Closed h f) (hav : Avoids h f) : feasibleK h = true := by
  unfold feasibleK
  have p := sort_perm (fun a b => (domain h a).length ≤ (domain h b).length) h
  exact search_from_map _ h f 0
    (fun _ hx => p.mem_iff.mp hx) (p.nodup_iff.mpr hn) ha hc hav (by simp)

def profiles : Nat → Nat → List (List Nat)
  | 0, _ => [[]]
  | k+1, lo => (List.range' lo (8-lo)).flatMap (fun x => (profiles k x).map (x :: ·))

theorem profile_complete (p : List Nat) (lo : Nat)
    (hs : p.Pairwise (· ≤ ·)) (hb : ∀ x ∈ p, lo ≤ x ∧ x < 8) :
    p ∈ profiles p.length lo := by
  induction p generalizing lo with
  | nil => simp [profiles]
  | cons x xs ih =>
    rw [List.pairwise_cons] at hs
    simp only [List.length_cons, profiles, List.mem_flatMap]
    have hx := hb x (by simp)
    refine ⟨x, List.mem_range'_1.mpr ?_, List.mem_map.mpr ⟨xs, ?_, rfl⟩⟩
    · omega
    · exact ih x hs.2 (fun y hy => ⟨hs.1 y hy, (hb y (by simp [hy])).2⟩)

def pc (m : Nat) : Nat := #[0,1,1,2,1,2,2,3][m]!
def baseCost (p : List Nat) : Nat := (p.map (fun m => pc m * (pc m - 1) / 2)).sum
def crossCount (p : List Nat) : Nat := (p.map pc).sum

def profileCode (p : List Nat) : Nat := p.foldl (fun a x => 8*a+x) 0
def permuteMask (a b c m : Nat) : Nat :=
  (if m.testBit 0 then 2^a else 0) + (if m.testBit 1 then 2^b else 0) + (if m.testBit 2 then 2^c else 0)
def perms : List (Nat × Nat × Nat) := [(0,1,2),(0,2,1),(1,0,2),(1,2,0),(2,0,1),(2,1,0)]
def canonical (p : List Nat) : Bool := perms.all (fun (a,b,c) =>
  profileCode p ≤ profileCode (sortBy (· ≤ ·) (p.map (permuteMask a b c))))

def pairs : Array (Nat × Nat) := #[(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)]
def weights (p : List Nat) : List (Nat × Nat) := (List.range 10).map (fun i =>
  (i, pc (p[pairs[i]!.1]! &&& p[pairs[i]!.2]!)))

def chooseWeighted : List (Nat × Nat) → Nat → Nat → List (List Nat)
  | [], k, _ => if k = 0 then [[]] else []
  | (i,c)::xs, k, b => chooseWeighted xs k b ++
      (if 0 < k ∧ c ≤ b then (chooseWeighted xs (k-1) (b-c)).map (i :: ·) else [])

theorem choose_complete (xs : List (Nat × Nat)) (pred : Nat → Bool) (k b : Nat)
    (hk : (xs.filter (fun x => pred x.1)).length = k)
    (hb : ((xs.filter (fun x => pred x.1)).map Prod.snd).sum ≤ b) :
    (xs.filter (fun x => pred x.1)).map Prod.fst ∈ chooseWeighted xs k b := by
  induction xs generalizing k b with
  | nil => simp_all [chooseWeighted]
  | cons x xs ih =>
    obtain ⟨i,c⟩ := x
    cases hp : pred i
    · simp [hp] at hk hb
      simp only [List.filter_cons, hp, Bool.false_eq_true, ite_false, chooseWeighted, List.mem_append]
      exact Or.inl (ih k b hk hb)
    · simp [hp] at hk hb
      have hk' : 0 < k ∧ c ≤ b := by omega
      simp only [List.filter_cons, hp, ite_true, chooseWeighted, hk', List.mem_append, List.map_cons]
      apply Or.inr
      apply List.mem_map.mpr
      exact ⟨_, ih (k-1) (b-c) (by omega) (by omega), rfl⟩

def outTriangles : List (List Nat) := [[0,1,4],[0,2,5],[0,3,6],[1,2,7],[1,3,8],[2,3,9],[4,5,7],[4,6,8],[5,6,9],[7,8,9]]
def outTriangleCount (out : List Nat) : Nat := outTriangles.countP (fun tri => tri.all out.contains)
def cost (p out : List Nat) : Nat := (((weights p).filter (fun x => out.contains x.1)).map Prod.snd).sum

def absent (p out : List Nat) (e : Edge) : Bool :=
  if e.val = 0 ∨ e.val = 1 ∨ e.val = 7 then true
  else if e.val < 7 then p[e.val-2]!.testBit 0
  else if e.val < 13 then p[e.val-8]!.testBit 1
  else if e.val < 18 then p[e.val-13]!.testBit 2
  else out.contains (e.val-18)
def hostOf (p out : List Nat) : Host := edges.filter (fun e => !absent p out e)

def eligible (p : List Nat) : Bool := canonical p && baseCost p ≤ 3 && crossCount p ≤ 12 && 12 ≤ crossCount p + 10

def candidates (p : List Nat) : List (List Nat) :=
  chooseWeighted (weights p) (12-crossCount p) (3-baseCost p)
def liveCandidates (p : List Nat) : List Host := if eligible p then
  ((candidates p).filter (fun out => 1+baseCost p+cost p out+outTriangleCount out ≤ 4)).map (hostOf p)
  else []

def hosts : List Host := (profiles 5 0).flatMap liveCandidates

theorem generated_host_mem (p out : List Nat)
    (hlen : p.length = 5) (hs : p.Pairwise (· ≤ ·)) (hb : ∀ x ∈ p, x < 8)
    (he : eligible p = true)
    (hk : ((weights p).filter (fun x => out.contains x.1)).length = 12-crossCount p)
    (hout : ((weights p).filter (fun x => out.contains x.1)).map Prod.fst = out)
    (ht : 1+baseCost p+cost p out+outTriangleCount out ≤ 4) : hostOf p out ∈ hosts := by
  have hp := profile_complete p 0 hs (fun x hx => ⟨Nat.zero_le _,hb x hx⟩)
  rw [hlen] at hp
  have hcost : ((weights p).filter (fun x => out.contains x.1) |>.map Prod.snd).sum ≤ 3-baseCost p := by
    change cost p out ≤ 3-baseCost p
    omega
  have ho := choose_complete (weights p) out.contains (12-crossCount p) (3-baseCost p) hk hcost
  rw [hout] at ho
  apply List.mem_flatMap.mpr
  refine ⟨p,hp,?_⟩
  simp only [liveCandidates, he, ite_true, List.mem_map, List.mem_filter]
  exact ⟨out, ⟨ho,by simpa using ht⟩, rfl⟩

-- Encode a host by a natural-number bitset of its edge indices.
def hostCode (h : Host) : Nat := bits (h.map Fin.val)
def decodeHost (m : Nat) : Host := edges.filter (fun e => m.testBit e.val)

theorem decode_encode_filter (p : Edge → Bool) :
    decodeHost (hostCode (edges.filter p)) = edges.filter p := by
  unfold decodeHost hostCode
  apply List.filter_congr
  intro e he
  rw [bits_testBit]
  have heq : e.val ∈ (edges.filter p).map Fin.val ↔ p e = true := by
    constructor
    · intro hm
      obtain ⟨k,hk,hke⟩ := List.mem_map.mp hm
      have hke' : k = e := Fin.ext hke
      simpa [hke'] using (List.mem_filter.mp hk).2
    · intro hp
      exact List.mem_map.mpr ⟨e,List.mem_filter.mpr ⟨he,hp⟩,rfl⟩
  cases h : p e <;> simp_all

#eval (profiles 5 0).length
#eval ((profiles 5 0).filter eligible).length
#eval (((profiles 5 0).filter eligible).flatMap candidates).length
#eval hosts.length
#eval hosts.map hostCode
end Exclusive42Agent8
#print axioms Exclusive42Agent8.generated_host_mem
#print axioms Exclusive42Agent8.decode_encode_filter
