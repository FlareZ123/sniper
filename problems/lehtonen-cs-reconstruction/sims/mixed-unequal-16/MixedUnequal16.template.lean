import Std
set_option maxRecDepth 8192
set_option maxHeartbeats 0
namespace MixedUnequal16
abbrev State := List Nat × List Nat
abbrev Vertex := Bool × State
abbrev Pairing := List (Nat × Nat)
abbrev Core := Nat × Nat × Nat × Nat × Bool

def pairings (a b : Nat) : List Pairing :=
  [[(a,a),(b,b)],[(a,b),(b,a)],[(a,1),(1,a),(b,b)],[(b,1),(1,b),(a,a)],
   [(a,b),(b,1),(1,a)],[(a,1),(b,a),(1,b)],[(a,1),(b,1),(1,a),(1,b)]]
def pCore (a b typ : Nat) : Pairing := (pairings a b)[typ]?.getD []
def r (a b typ : Nat) : Nat := (pCore a b typ).length-2
def pairing (a b T typ : Nat) : Pairing := pCore a b typ ++ List.replicate (T-a-b-r a b typ) (1,1)
def exclusive (a b typ : Nat) (right : Bool) : List Nat :=
  if right && typ == 6 then [0,1] else
  ((pCore a b typ).zipIdx.filter (fun (uv,_) => (if right then uv.2 else uv.1) == 1)).map Prod.snd

def digits (q : Nat) : Nat → Nat → List Nat
  | 0,_ => []
  | n+1,w => w%q :: digits q n (w/q)
def count (p : Pairing) (labels : List Nat) (i : Nat) (right : Bool) : Nat :=
  (p.zip labels).foldl (fun s (uv,j) => if j == i then s+(if right then uv.2 else uv.1) else s) 0
def state (a b q T typ w : Nat) (right : Bool) : State :=
  let p := pairing a b T typ
  let ds := digits q p.length w
  let c := (List.range q).map (fun i => count p ds i right)
  let s := (exclusive a b typ right).map (fun j => let i := ds[j]?.getD q; if c[i]?.getD 0 == 1 then i else q)
  (c,s)
def edge (a b q T typ w : Nat) : Vertex × Vertex :=
  ((false,state a b q T typ w false),(true,state a b q T typ w true))
def good (q : Nat) (s : State) : Bool :=
  s.1.all (· > 0) && s.2.all (fun i => i == q || (i < q && s.1[i]?.getD 0 == 1)) &&
  (List.range q).all (fun i => s.2.count i == (if s.1[i]?.getD 0 == 1 then 1 else 0))
def valid (a b q T typ w : Nat) : Bool :=
  w < q^(pairing a b T typ).length && good q (edge a b q T typ w).1.2 && good q (edge a b q T typ w).2.2
def walk (a b q T typ : Nat) (x y : Vertex) : List Nat → Bool
  | [] => x == y
  | w::ws => if valid a b q T typ w then
      if x == (edge a b q T typ w).1 then walk a b q T typ (edge a b q T typ w).2 y ws
      else if x == (edge a b q T typ w).2 then walk a b q T typ (edge a b q T typ w).1 y ws
      else false
    else false

theorem walk_sound {R : Vertex → Vertex → Prop} (hR : Equivalence R)
    {a b q T typ : Nat} (hEdge : ∀ w, valid a b q T typ w = true → R (edge a b q T typ w).1 (edge a b q T typ w).2)
    (ws : List Nat) (x y : Vertex) (h : walk a b q T typ x y ws = true) : R x y := by
  induction ws generalizing x y with
  | nil =>
    simp [walk] at h
    subst y
    exact hR.refl _
  | cons w ws ih =>
    by_cases hv : valid a b q T typ w = true
    · by_cases ha : x = (edge a b q T typ w).1
      · have ht : walk a b q T typ (edge a b q T typ w).2 y ws = true := by simpa [walk, hv, ha] using h
        rw [ha]
        exact hR.trans (hEdge w hv) (ih _ _ ht)
      · by_cases hb : x = (edge a b q T typ w).2
        · have ht : walk a b q T typ (edge a b q T typ w).1 y ws = true := by
            simp only [walk, hv, if_true, beq_iff_eq, if_neg ha, if_pos hb] at h
            exact h
          rw [hb]
          exact hR.trans (hR.symm (hEdge w hv)) (ih _ _ ht)
        · simp [walk,hv,ha,hb] at h
    · simp [walk,hv] at h

def sortedComps : Nat → Nat → Nat → List (List Nat)
  | 0,n,_ => if n == 0 then [[]] else []
  | q+1,n,lo => (List.range (n/(q+1)+1)).flatMap (fun i =>
      if lo ≤ i then (sortedComps q (n-i) i).map (fun xs => i::xs) else [])
theorem lower_sum (x : Nat) (xs : List Nat) (h : ∀ y ∈ xs, x≤y) : xs.length*x≤xs.sum := by
  induction xs with
  | nil => simp
  | cons y ys ih =>
    have hy := h y (by simp)
    have ht := ih (fun z hz => h z (by simp [hz]))
    simp [Nat.add_mul]
    omega
theorem sortedComps_cover (xs : List Nat) (lo : Nat)
    (hlo : ∀ x ∈ xs, lo ≤ x) (hord : xs.Pairwise (· ≤ ·)) : xs ∈ sortedComps xs.length xs.sum lo := by
  induction xs generalizing lo with
  | nil => simp [sortedComps]
  | cons x xs ih =>
    have hx : lo ≤ x := hlo x (by simp)
    have horder := List.pairwise_cons.mp hord
    have htail := ih x horder.1 horder.2
    have hsum := lower_sum x xs horder.1
    simp only [List.length_cons,List.sum_cons,sortedComps,List.mem_flatMap,List.mem_range]
    refine ⟨x,?_,?_⟩
    · have hmul : x*(xs.length+1) ≤ x+xs.sum := by rw [Nat.mul_add,Nat.mul_one,Nat.mul_comm x xs.length]; omega
      have hd := (Nat.le_div_iff_mul_le (by omega : 0 < xs.length+1)).mpr hmul
      omega
    · rw [if_pos hx]
      apply List.mem_map.mpr
      exact ⟨xs,by simpa using htail,rfl⟩

def placements (q : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (List.range (q+1)).flatMap (fun i => (placements q n).map (fun xs => i::xs))
theorem placements_cover (q : Nat) (xs : List Nat) (h : ∀ x ∈ xs, x ≤ q) : xs ∈ placements q xs.length := by
  induction xs with
  | nil => simp [placements]
  | cons x xs ih =>
    simp only [List.length_cons,placements,List.mem_flatMap,List.mem_range,List.mem_map]
    exact ⟨x,by have := h x (by simp); omega,xs,ih (fun y hy => h y (by simp [hy])),rfl⟩

def bad (a b q typ : Nat) (boundary : Bool) (c : List Nat) : Bool :=
  boundary && (if a==4 && b==2 then typ==2 else ([2,4,5] : List Nat).contains typ) &&
  (c == List.replicate (q-1) (a-1) ++ [a] || c == [1] ++ List.replicate (q-2) (a-1) ++ [2*a-2])
def states (a b q T typ : Nat) (boundary : Bool) : List State :=
  ((sortedComps q T 1).filter (fun c => !bad a b q typ boundary c)).flatMap
  (fun c => ((placements q (r a b typ)).map (fun s => (c,s))).filter (good q))
theorem states_cover {a b q T typ : Nat} {boundary : Bool} (c s : List Nat)
    (hc : c.length=q) (hs : c.sum=T) (hp : ∀ x ∈ c, 0<x) (ho : c.Pairwise (· ≤ ·))
    (hb : bad a b q typ boundary c = false) (hsl : s.length=r a b typ) (hsp : ∀ i ∈ s,i≤q)
    (hg : good q (c,s) = true) : (c,s) ∈ states a b q T typ boundary := by
  have h1 := sortedComps_cover c 1 (fun x hx => hp x hx) ho
  rw [hc,hs] at h1
  have h2 := placements_cover q s hsp
  rw [hsl] at h2
  simp only [states,List.mem_flatMap,List.mem_filter,List.mem_map,Bool.and_eq_true,decide_eq_true_eq,Bool.not_eq_true]
  have hb' : (!bad a b q typ boundary c) = true := by simp [hb]
  exact ⟨c,⟨h1,hb'⟩,⟨s,h2,rfl⟩,hg⟩

def checkPaths (a b q T typ : Nat) : List State → List (List Nat) → Bool
  | [],[] => true
  | s::ss,w::ws => walk a b q T typ (false,s) (true,s) w && checkPaths a b q T typ ss ws
  | _,_ => false

theorem checkPaths_sound {R : Vertex → Vertex → Prop} (hR : Equivalence R)
    {a b q T typ : Nat} (hEdge : ∀ w, valid a b q T typ w = true → R (edge a b q T typ w).1 (edge a b q T typ w).2)
    {ss : List State} {ws : List (List Nat)} (h : checkPaths a b q T typ ss ws = true)
    {s : State} (hm : s ∈ ss) : R (false,s) (true,s) := by
  induction ss generalizing ws with
  | nil => simp at hm
  | cons s' ss ih =>
    cases ws with
    | nil => simp [checkPaths] at h
    | cons w ws =>
      have hh : walk a b q T typ (false,s') (true,s') w = true ∧ checkPaths a b q T typ ss ws = true := by simpa [checkPaths] using h
      simp only [List.mem_cons] at hm
      rcases hm with he | hm
      · subst s'
        exact walk_sound hR hEdge w _ _ hh.1
      · exact ih hh.2 hm

-- This elementary lemma establishes the pigeonhole step for a=4 (or any a).
theorem mass_no_medium (a : Nat) (c : List Nat)
    (h : ∀ x ∈ c, x = 1 ∨ a ≤ x) : a*c.length ≤ c.sum + (a-1)*c.count 1 := by
  induction c with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun z hz => h z (by simp [hz]))
    rcases hx with rfl | hx
    · simp [Nat.mul_add, Nat.add_mul, List.count_cons] at *
      omega
    · by_cases he : x=1
      · subst x
        simp [Nat.mul_add, Nat.add_mul, List.count_cons] at *
        omega
      · have hne : (x == 1) = false := by simp [he]
        simp [Nat.mul_add, Nat.add_mul, List.count_cons, he, hne] at *
        omega

theorem medium42 (c : List Nat) (q : Nat) (hq : 8 ≤ q) (hl : c.length=q)
    (hs : c.sum=3*q+1) (h1 : c.count 1 ≤ 2) (hp : ∀ x ∈ c, 0<x) :
    2 ∈ c ∨ 3 ∈ c := by
  by_cases h2 : 2 ∈ c
  · exact Or.inl h2
  by_cases h3 : 3 ∈ c
  · exact Or.inr h3
  have h := mass_no_medium 4 c (fun x hx => by
    have hpos := hp x hx
    have htwo : x ≠ 2 := by intro he; subst x; exact h2 hx
    have hthree : x ≠ 3 := by intro he; subst x; exact h3 hx
    omega)
  rw [hl,hs] at h
  omega

theorem reduction42 (q h : Nat) (hq : 8 ≤ q) (hh : h=2 ∨ h=3) :
    3*(q-1)+1 ≤ 3*q+1-h ∧ h ≤ 3*q+1-7-2 := by omega

theorem residual42 (k q L n : Nat) (hq : q+L≤k) (hn : max (3*k+1) (k+7) ≤ n) :
    max (3*q+1) (q+7) ≤ n-L := by omega

theorem residual43 (k q L n : Nat) (hq : q+L≤k) (hn : max (3*k+1) (2*k+6) ≤ n) :
    max (3*q+1) (2*q+6) ≤ n-L := by omega

theorem critical_full (k q L n : Nat) (hq : q+L≤k) (hn : 3*k+1≤n)
    (hT : n-L=3*q+1) : L=0 ∧ q=k ∧ n=3*k+1 := by omega

-- DATA AND FINITE THEOREMS GENERATED BELOW.
-- BEGIN GENERATED
