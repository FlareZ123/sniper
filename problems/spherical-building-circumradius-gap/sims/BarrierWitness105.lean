import Std

/- Exact finite arithmetic model of A15's 20-representative crossing certificate.
   Coordinates are (branch, nonnegative radius), with branch 4 for zero.
   The statement checked is existence of a positive integer denominator and
   at most three compatible original rays giving the scaled crossing.
   No floating point, native_decide, or extra axioms. -/
namespace Barrier105
abbrev Ray := List (Nat × Nat)
def coords := List.range 4
def coordAt (r : Ray) (i : Nat) : Nat × Nat := r.getD i (4,0)
def br (r : Ray) (i : Nat) : Nat := (coordAt r i).1
def rad (r : Ray) (i : Nat) : Nat := (coordAt r i).2
def mk (b v : List Nat) : Ray := b.zip v
def reps : List Ray := [
 mk [0,0,0,0] [2999,1000,1000,1000],
 mk [0,0,0,4] [500,167,306,0],
 mk [0,0,0,4] [1000,429,530,0],
 mk [0,0,4,4] [1000,897,0,0],
 mk [0,4,4,4] [1,0,0,0],
 mk [0,2,4,4] [200,167,0,0],
 mk [0,2,3,4] [1000,479,388,0],
 mk [0,2,3,4] [1000,279,584,0],
 mk [0,2,3,4] [1000,584,279,0],
 mk [0,2,3,4] [1000,341,526,0],
 mk [0,0,3,4] [1000,650,279,0],
 mk [0,0,3,4] [250,139,91,0],
 mk [0,0,3,4] [1000,771,144,0],
 mk [0,0,3,4] [1000,429,476,0],
 mk [0,0,3,4] [500,367,93,0],
 mk [0,0,1,4] [500,404,47,0],
 mk [0,0,1,4] [1000,650,251,0],
 mk [0,0,1,4] [1000,697,206,0],
 mk [0,2,4,2] [1000,279,0,596],
 mk [0,2,4,2] [250,75,0,144]]

def computedPerms : List (List Nat) :=
 coords.flatMap fun a => coords.flatMap fun b => coords.flatMap fun c =>
 coords.filterMap fun d =>
  if a != b && a != c && a != d && b != c && b != d && c != d
  then some [a,b,c,d] else none

def perms : List (List Nat) := [[0,1,2,3],
 [0,1,3,2],
 [0,2,1,3],
 [0,2,3,1],
 [0,3,1,2],
 [0,3,2,1],
 [1,0,2,3],
 [1,0,3,2],
 [1,2,0,3],
 [1,2,3,0],
 [1,3,0,2],
 [1,3,2,0],
 [2,0,1,3],
 [2,0,3,1],
 [2,1,0,3],
 [2,1,3,0],
 [2,3,0,1],
 [2,3,1,0],
 [3,0,1,2],
 [3,0,2,1],
 [3,1,0,2],
 [3,1,2,0],
 [3,2,0,1],
 [3,2,1,0]]

theorem perms_complete : perms = computedPerms := by decide

def permute (r : Ray) (p : List Nat) : Ray :=
 coords.map fun j =>
  let i := (coords.find? fun i => p.getD i 4 == j).getD 4
  let (b,v) := coordAt r i
  (p.getD b 4, v)

def rays : List Ray := reps.flatMap fun r => perms.map (permute r)

def valid (r : Ray) : Bool := r.length == 4 && coords.any (fun i => rad r i > 0) &&
 coords.all (fun i => br r i <= 4 && ((br r i == 4) == (rad r i == 0)))
def conflict (r s : Ray) (i : Nat) : Bool := br r i != br s i && rad r i > 0 && rad s i > 0

def crossCoord (a b : Nat × Nat) (m n : Nat) : Nat × Nat :=
 let x := a.2*m
 let y := b.2*n
 if a.1 == b.1 then (if x+y==0 then 4 else a.1, x+y)
 else if x > y then (a.1,x-y)
 else if y > x then (b.1,y-x)
 else (4,0)

def cross (r s : Ray) (k : Nat) : Ray :=
 coords.map fun i => crossCoord (coordAt r i) (coordAt s i) (rad s k) (rad r k)

def compatible (q a : Ray) : Bool := coords.all fun i => rad a i == 0 || br a i == br q i


/- A certificate is a positive common denominator and at most three terms.
   Each term gives a nonnegative numerator, representative index, permutation
   index. The checker verifies membership by those indices, and all four
   integer equations directly. No determinant identity is trusted. -/
abbrev Term := Nat × Nat × Nat
abbrev Cert := Nat × List Term
def termRay (t : Term) : Ray :=
 permute (reps.getD t.2.1 []) (perms.getD t.2.2 [])
def termValid (q : Ray) (t : Term) : Bool :=
 t.2.1 < reps.length && t.2.2 < perms.length && compatible q (termRay t)
def checkCert (q : Ray) (c : Cert) : Bool :=
 c.1 > 0 && coords.any (fun i => rad q i > 0) && c.2.length <= 3 &&
 c.2.all (termValid q) &&
 coords.all (fun i => c.1 * rad q i == (c.2.map fun t => t.1 * rad (termRay t) i).sum)

def ConeWitness (q : Ray) : Prop :=
 (∃ i ∈ coords, 0 < rad q i) ∧
 ∃ d : Nat, 0 < d ∧ ∃ ws : List (Nat × Ray), ws.length <= 3 ∧
 (∀ t ∈ ws, t.2 ∈ rays ∧ ∀ i ∈ coords, rad t.2 i = 0 ∨ br t.2 i = br q i) ∧
 ∀ i ∈ coords, d * rad q i = (ws.map fun t => t.1 * rad t.2 i).sum

private theorem getD_mem {α : Type} {l : List α} {i : Nat} {fallback : α}
 (h : i < l.length) : l.getD i fallback ∈ l := by
 rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem h]
 exact List.getElem_mem h

theorem termValid_sound {q : Ray} {t : Term} (h : termValid q t = true) :
 termRay t ∈ rays ∧ ∀ i ∈ coords, rad (termRay t) i = 0 ∨ br (termRay t) i = br q i := by
 simp only [termValid, Bool.and_eq_true, decide_eq_true_eq] at h
 obtain ⟨⟨hr,hp⟩,hc⟩ := h
 constructor
 · apply List.mem_flatMap.mpr
   refine ⟨reps.getD t.2.1 [], getD_mem hr, ?_⟩
   apply List.mem_map.mpr
   exact ⟨perms.getD t.2.2 [], getD_mem hp, rfl⟩
 · intro i hi
   have hh := List.all_eq_true.mp hc i hi
   simpa only [Bool.or_eq_true, beq_iff_eq] using hh

theorem checkCert_sound {q : Ray} {c : Cert} (h : checkCert q c = true) : ConeWitness q := by
 simp only [checkCert, Bool.and_eq_true, decide_eq_true_eq] at h
 obtain ⟨⟨⟨⟨hd,hq⟩,hl⟩,ht⟩,he⟩ := h
 refine ⟨?_, c.1, hd, c.2.map (fun t => (t.1, termRay t)), ?_, ?_, ?_⟩
 · obtain ⟨i,hi,hr⟩ := List.any_eq_true.mp hq
   exact ⟨i,hi,of_decide_eq_true hr⟩
 · simpa only [List.length_map] using hl
 · intro t hmem
   obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hmem
   exact termValid_sound (List.all_eq_true.mp ht u hu)
 · intro i hi
   rw [List.map_map]; exact beq_iff_eq.mp (List.all_eq_true.mp he i hi)

abbrev Case := List Nat × Nat
def cases : List Case := perms.flatMap fun p => coords.map fun k => (p,k)
def checkCase (r s : Ray) (x : Case) (c : Cert) : Bool :=
 let ss := permute s x.1
 if conflict r ss x.2 then checkCert (cross r ss x.2) c else true

def checkCases (r s : Ray) : List Case → List Cert → Bool
 | [], [] => true
 | x::xs, c::cs => checkCase r s x c && checkCases r s xs cs
 | _,_ => false

theorem checkCases_sound (r s : Ray) (xs : List Case) (cs : List Cert)
 (h : checkCases r s xs cs = true) :
 ∀ x ∈ xs, conflict r (permute s x.1) x.2 = true → ConeWitness (cross r (permute s x.1) x.2) := by
 induction xs generalizing cs with
 | nil => simp
 | cons x xs ih =>
   cases cs with
   | nil => simp [checkCases] at h
   | cons c cs =>
     have hh : checkCase r s x c = true ∧ checkCases r s xs cs = true := by
       simpa only [checkCases, Bool.and_eq_true] using h
     intro y hy hc
     rcases List.mem_cons.mp hy with rfl | hy
     · apply checkCert_sound (c := c)
       simpa only [checkCase, hc, ite_true] using hh.1
     · exact ih cs hh.2 y hy hc

def GroupSpec (r s : Ray) : Prop :=
 ∀ p ∈ perms, ∀ k ∈ coords, conflict r (permute s p) k = true → ConeWitness (cross r (permute s p) k)

theorem group_sound {r s : Ray} {cs : List Cert} (h : checkCases r s cases cs = true) : GroupSpec r s := by
 intro p hp k hk hc
 have hm : (p,k) ∈ cases := by
   apply List.mem_flatMap.mpr
   exact ⟨p,hp,List.mem_map.mpr ⟨k,hk,rfl⟩⟩
 exact checkCases_sound r s cases cs h (p,k) hm hc

end Barrier105
