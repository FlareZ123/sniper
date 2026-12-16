import Std
namespace CupForest32

abbrev Support := List Int
abbrev State := Support × Nat

def shifted (r : Int) (a : Support) : Support := a.map (r + ·)
def apart (a b : Support) : Bool := a.all (fun x => !b.contains x)
def weight (x : Int) : Nat :=
  let d := x.natAbs
  if d = 0 then 0 else if d ≤ 1 then 2 else if d ≤ 3 then 3
  else if d ≤ 8 then 4 else if d ≤ 20 then 5 else if d ≤ 49 then 6 else 7

def phi (a : Support) : Nat := (a.map weight).sum

/-- Relative supports and costs of an unrestricted forest at an external parent.
    The size index counts all descendant labels. A group is obtained by adding
    its root at signed distance equal to its size. Joining requires disjointness. -/
inductive Forest : Nat → State → Prop where
  | empty : Forest 0 ([], 0)
  | root {n : Nat} {s : State} (h : Forest n s) (r : Int)
      (hr : r = Int.ofNat (n+1) ∨ r = -(Int.ofNat (n+1)))
      (h0 : (r :: shifted r s.1).contains 0 = false) :
      Forest (n+1) (r :: shifted r s.1, s.2+n+1)
  | join {n m : Nat} {s t : State} (h : Forest n s) (g : Forest m t)
      (hn : 0 < n) (hm : 0 < m) (hd : apart s.1 t.1 = true) :
      Forest (n+m) (s.1 ++ t.1, s.2+t.2)

def groupList (n : Nat) (xs : List State) : List State :=
  xs.flatMap fun s => [Int.ofNat n, -(Int.ofNat n)].filterMap fun r =>
    let a := r :: shifted r s.1
    if a.contains 0 then none else some (a,s.2+n)

def joinList (xs ys : List State) : List State :=
  xs.flatMap fun s => ys.filterMap fun t =>
    if apart s.1 t.1 then some (s.1 ++ t.1, s.2+t.2) else none

/-- Fuel is an upper bound on the number of labels. Both orders of a join
    are generated, so the completeness result needs no quotient or sorting. -/
def enum : Nat → Nat → List State
  | _, 0 => [([],0)]
  | 0, _+1 => []
  | fuel+1, k+1 =>
      groupList (k+1) (enum fuel k) ++
      (List.range k).flatMap (fun j => joinList (enum fuel (j+1)) (enum fuel (k-j)))

theorem group_mem {n : Nat} {s : State} {xs : List State} {r : Int}
    (hs : s ∈ xs) (hr : r = Int.ofNat n ∨ r = -(Int.ofNat n))
    (h0 : (r :: shifted r s.1).contains 0 = false) :
    (r :: shifted r s.1,s.2+n) ∈ groupList n xs := by
  unfold groupList
  apply List.mem_flatMap.mpr
  refine ⟨s,hs,?_⟩
  apply List.mem_filterMap.mpr
  refine ⟨r,?_,?_⟩
  · rcases hr with h | h <;> simp [h]
  · change (if (r :: shifted r s.1).contains 0 then none else some (r :: shifted r s.1, s.2+n)) = some (r :: shifted r s.1,s.2+n)
    rw [h0]
    rfl

theorem join_mem {s t : State} {xs ys : List State}
    (hs : s ∈ xs) (ht : t ∈ ys) (hd : apart s.1 t.1 = true) :
    (s.1 ++ t.1,s.2+t.2) ∈ joinList xs ys := by
  unfold joinList
  apply List.mem_flatMap.mpr
  refine ⟨s,hs,?_⟩
  apply List.mem_filterMap.mpr
  exact ⟨t,ht,by simp [hd]⟩

theorem forest_size {n : Nat} {s : State} (h : Forest n s) : s.1.length = n := by
  induction h with
  | empty => rfl
  | root h r hr h0 ih => simp [shifted,ih]
  | join h g hn hm hd ih jh => simp [ih,jh]

theorem enum_complete {n : Nat} {s : State} (h : Forest n s) :
    ∀ fuel, n ≤ fuel → s ∈ enum fuel n := by
  induction h with
  | empty => intro fuel h; simp [enum]
  | @root n s h r hr h0 ih =>
    intro fuel hf
    cases fuel with
    | zero => omega
    | succ f =>
      rw [enum]
      apply List.mem_append.mpr
      left
      have hg := group_mem (ih f (by omega)) hr h0
      simpa [Nat.add_assoc] using hg
  | @join n m s t h g hn hm hd ih jh =>
    intro fuel hf
    cases fuel with
    | zero => omega
    | succ f =>
      have hn' : n-1+1=n := by omega
      have hm' : (n+m-1)-(n-1)=m := by omega
      have hk : n+m-1+1=n+m := by omega
      rw [← hk, enum]
      apply List.mem_append.mpr
      right
      apply List.mem_flatMap.mpr
      refine ⟨n-1,List.mem_range.mpr (by omega),?_⟩
      rw [hn',hm']
      exact join_mem (ih f (by omega)) (jh f (by omega)) hd

def low (n : Nat) (s : State) : Bool :=
  s.1.head? == some (Int.ofNat n) && s.1.any (· < 0) && 2*s.2 ≤ phi s.1+4

def badGroups : List State :=
  (List.range 5).flatMap fun j =>
    let k := j+3
    (groupList k (enum (k-1) (k-1))).filter (low k)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem no_bad_groups : badGroups = [] := by decide +kernel

/-- This conclusion is about every derivation of the forest relation, not
    merely about the output of the finite enumeration. -/
theorem no_small_mixed_root {n : Nat} {s : State} (h : Forest n s)
    (hn : 2 ≤ n) (hn' : n ≤ 6)
    (h0 : (Int.ofNat (n+1) :: shifted (Int.ofNat (n+1)) s.1).contains 0 = false)
    (hmixed : ∃ x ∈ Int.ofNat (n+1) :: shifted (Int.ofNat (n+1)) s.1, x < 0)
    (hdefect : 2*(s.2+(n+1)) ≤ phi (Int.ofNat (n+1) :: shifted (Int.ofNat (n+1)) s.1)+4) : False := by
  let k := n+1
  let a := Int.ofNat k :: shifted (Int.ofNat k) s.1
  let t : State := (a,s.2+k)
  have hg : t ∈ groupList k (enum n n) := group_mem (enum_complete h n (Nat.le_refl n)) (Or.inl rfl) h0
  have hlow : low k t = true := by
    unfold low t a
    simp only [List.head?_cons, beq_self_eq_true, Bool.true_and, Bool.and_eq_true, decide_eq_true_eq]
    exact ⟨List.any_eq_true.mpr (by simpa [k] using hmixed),hdefect⟩
  have hx : t ∈ badGroups := by
    unfold badGroups
    apply List.mem_flatMap.mpr
    refine ⟨n-2,List.mem_range.mpr (by omega),?_⟩
    have he : n-2+3=k := by dsimp [k]; omega
    rw [he]
    change t ∈ (groupList k (enum (k-1) (k-1))).filter (low k)
    have hf : k-1=n := by dsimp [k]
    rw [hf]
    exact List.mem_filter.mpr ⟨hg,hlow⟩
  rw [no_bad_groups] at hx
  exact List.not_mem_nil hx

#print axioms enum_complete
#print axioms forest_size
#print axioms no_small_mixed_root

def reflectShift (r : Int) (a : Support) : Support := a.map (r - ·)
def inRange (M : Nat) (a : Support) : Bool :=
  a.all (fun x => 0 < x && x ≤ Int.ofNat M)
def insert (x : Int) : Support → Support
  | [] => [x]
  | y::ys => if x ≤ y then x::y::ys else y::insert x ys

def sort : Support → Support
  | [] => []
  | x::xs => insert x (sort xs)

theorem insert_perm (x : Int) (a : Support) : (insert x a).Perm (x::a) := by
  induction a with
  | nil => exact List.Perm.refl _
  | cons y ys ih =>
    unfold insert
    split
    · exact List.Perm.refl _
    · exact (ih.cons y).trans (List.Perm.swap x y ys)

theorem sort_perm (a : Support) : (sort a).Perm a := by
  induction a with
  | nil => exact List.Perm.refl _
  | cons x xs ih => exact (insert_perm x (sort xs)).trans (ih.cons x)
def placed (k : Nat) (a b : Support) : Support :=
  let r := Int.ofNat k
  r :: (reflectShift r a ++ shifted r b)
def isTight (k : Nat) (a : Support) : Prop := phi a = 2*k + phi (shifted (-Int.ofNat k) a)
instance (k : Nat) (a : Support) : Decidable (isTight k a) := inferInstanceAs (Decidable (_ = _))

/-- A positive-side forest in which every move is tight and every descendant
    group lies on its own side of its parent. At each root, negative child
    groups are reflected to a positive forest and then translated back.
    No contiguity assumption is imposed. Lists need not be sorted. -/
inductive Tight (M : Nat) : Nat → Support → Prop where
  | empty : Tight M 0 []
  | root {n m : Nat} {a b : Support} (hl : Tight M n a) (hr : Tight M m b)
      (hR : inRange M (placed (n+m+1) a b) = true)
      (hT : isTight (n+m+1) (placed (n+m+1) a b)) :
      Tight M (n+m+1) (placed (n+m+1) a b)
  | join {n m : Nat} {a b : Support} (ha : Tight M n a) (hb : Tight M m b)
      (hn : 0 < n) (hm : 0 < m) (hd : apart a b = true) :
      Tight M (n+m) (a ++ b)

/-- Permutations preserve all predicates used in the census. -/
theorem phi_perm {a b : Support} (h : a.Perm b) : phi a = phi b := (h.map weight).sum_nat

theorem tight_perm {a b : Support} (h : a.Perm b) (k : Nat) : isTight k a ↔ isTight k b := by
  unfold isTight shifted
  rw [phi_perm h, phi_perm (h.map ((-Int.ofNat k) + ·))]

theorem range_perm {a b : Support} (h : a.Perm b) (M : Nat) : inRange M a = inRange M b := h.all_eq

theorem apart_perm {a b x y : Support} (h : a.Perm x) (g : b.Perm y) : apart a b = apart x y := by
  unfold apart
  rw [h.all_eq]
  congr 1
  funext z
  rw [g.contains_eq]

theorem placed_perm {a b x y : Support} (h : a.Perm x) (g : b.Perm y) (k : Nat) :
    (placed k a b).Perm (placed k x y) :=
  (List.Perm.append (h.map (Int.ofNat k - ·)) (g.map (Int.ofNat k + ·))).cons (Int.ofNat k)

def tightGroups (M k : Nat) (T : Array (List Support)) : List Support :=
  (List.range k).flatMap fun j =>
    T[j]!.flatMap fun a => T[k-1-j]!.filterMap fun b =>
      let A := sort (placed k a b)
      if inRange M A && decide (isTight k A) then some A else none

def tightJoins (xs ys : List Support) : List Support :=
  xs.flatMap fun a => ys.filterMap fun b =>
    if apart a b then some (sort (a ++ b)) else none

def tightNext (M k : Nat) (T : Array (List Support)) : List Support :=
  (tightGroups M k T ++ (List.range (k-1)).flatMap (fun j => tightJoins T[j+1]! T[k-1-j]!)).eraseDups

def levels (M : Nat) : Nat → Array (List Support)
  | 0 => #[[[]]]
  | k+1 => let T := levels M k; T.push (tightNext M (k+1) T)

theorem levels_size (M n : Nat) : (levels M n).size = n+1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [levels,ih]

theorem levels_old (M n k : Nat) (hk : k ≤ n) : (levels M (n+1))[k]! = (levels M n)[k]! := by
  have h : k < (levels M n).size := by rw [levels_size]; omega
  have h' : k < ((levels M n).push (tightNext M (n+1) (levels M n))).size := by simp; omega
  rw [levels, getElem!_pos _ k h', getElem!_pos _ k h, Array.getElem_push_lt h]

theorem levels_new (M n : Nat) : (levels M (n+1))[n+1]! = tightNext M (n+1) (levels M n) := by
  have h : n+1 = (levels M n).size := by rw [levels_size]
  have h' : n+1 < ((levels M n).push (tightNext M (n+1) (levels M n))).size := by rw [Array.size_push,levels_size]; omega
  rw [levels, getElem!_pos _ (n+1) h']
  rw [Array.getElem_push h']
  simp [h]

theorem tight_group_mem {M k j : Nat} {a b : Support} {T : Array (List Support)}
    (hj : j < k) (ha : a ∈ T[j]!) (hb : b ∈ T[k-1-j]!)
    (hR : inRange M (placed k a b) = true) (hT : isTight k (placed k a b)) :
    sort (placed k a b) ∈ tightGroups M k T := by
  unfold tightGroups
  apply List.mem_flatMap.mpr
  refine ⟨j,List.mem_range.mpr hj,?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨a,ha,?_⟩
  apply List.mem_filterMap.mpr
  refine ⟨b,hb,?_⟩
  have hp : (sort (placed k a b)).Perm (placed k a b) := sort_perm _
  have hR' : inRange M (sort (placed k a b)) = true := (range_perm hp M).trans hR
  have hT' : isTight k (sort (placed k a b)) := (tight_perm hp k).mpr hT
  simp [hR',hT']

theorem tight_join_mem {a b : Support} {xs ys : List Support}
    (ha : a ∈ xs) (hb : b ∈ ys) (hd : apart a b = true) : sort (a ++ b) ∈ tightJoins xs ys := by
  unfold tightJoins
  apply List.mem_flatMap.mpr
  refine ⟨a,ha,?_⟩
  apply List.mem_filterMap.mpr
  exact ⟨b,hb,by simp [hd]⟩

theorem levels_stable (M N k : Nat) (hk : k ≤ N) : (levels M N)[k]! = (levels M k)[k]! := by
  induction N with
  | zero =>
    have e : k=0 := by omega
    subst k
    rfl
  | succ N ih =>
    by_cases h : k ≤ N
    · rw [levels_old M N k h, ih h]
    · have e : k=N+1 := by omega
      subst k
      rfl

/-- Every derivation of the tight forest relation has a representative in
    the table, up to arbitrary permutation of its support. The induction
    explicitly covers every root split and every nonempty union. -/
theorem tight_enum_complete {M k : Nat} {a : Support} (h : Tight M k a) :
    ∀ N, k ≤ N → ∃ b ∈ (levels M N)[k]!, b.Perm a := by
  induction h with
  | empty =>
    intro N hN
    rw [levels_stable M N 0 hN]
    exact ⟨[],by simp [levels],List.Perm.refl _⟩
  | @root n m a b hl hr hR hT il ir =>
    intro N hN
    rw [levels_stable M N (n+m+1) hN,levels_new]
    obtain ⟨x,hx,px⟩ := il (n+m) (by omega)
    obtain ⟨y,hy,py⟩ := ir (n+m) (by omega)
    have pp := placed_perm px py (n+m+1)
    have hR' := (range_perm pp M).trans hR
    have hT' := (tight_perm pp (n+m+1)).mpr hT
    refine ⟨sort (placed (n+m+1) x y),?_,(sort_perm _).trans pp⟩
    apply List.mem_eraseDups.mpr
    apply List.mem_append.mpr
    left
    have hm : n+m+1-1-n=m := by omega
    exact tight_group_mem (j:=n) (by omega) hx (by rwa [hm]) hR' hT'
  | @join n m a b ha hb hn hm hd ia ib =>
    intro N hN
    rw [levels_stable M N (n+m) hN]
    have he : n+m-1+1=n+m := by omega
    have htable : (levels M (n+m))[n+m]! = tightNext M (n+m) (levels M (n+m-1)) := by
      calc
        (levels M (n+m))[n+m]! = (levels M (n+m-1+1))[n+m-1+1]! := by rw [he]
        _ = tightNext M (n+m-1+1) (levels M (n+m-1)) := levels_new M (n+m-1)
        _ = _ := by rw [he]
    rw [htable]
    obtain ⟨x,hx,px⟩ := ia (n+m-1) (by omega)
    obtain ⟨y,hy,py⟩ := ib (n+m-1) (by omega)
    have hd' := (apart_perm px py).trans hd
    refine ⟨sort (x++y),?_,(sort_perm _).trans (px.append py)⟩
    apply List.mem_eraseDups.mpr
    apply List.mem_append.mpr
    right
    apply List.mem_flatMap.mpr
    refine ⟨n-1,List.mem_range.mpr (by omega),?_⟩
    have h1 : n-1+1=n := by omega
    have h2 : n+m-1-(n-1)=m := by omega
    rw [h1,h2]
    exact tight_join_mem hx hy hd'

#eval (levels 14 14).map List.length
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem empty_fourteen_bool : (levels 14 14)[14]!.isEmpty = true := by decide +kernel

theorem empty_fourteen : (levels 14 14)[14]! = [] := by
  have h := empty_fourteen_bool
  cases e : (levels 14 14)[14]! with
  | nil => rfl
  | cons a as => rw [e] at h; simp at h

theorem no_tight_fourteen (a : Support) (h : Tight 14 14 a) : False := by
  obtain ⟨b,hb,_⟩ := tight_enum_complete h 14 (Nat.le_refl _)
  rw [empty_fourteen] at hb
  exact List.not_mem_nil hb

#print axioms tight_enum_complete
#print axioms empty_fourteen
#print axioms no_tight_fourteen
end CupForest32
