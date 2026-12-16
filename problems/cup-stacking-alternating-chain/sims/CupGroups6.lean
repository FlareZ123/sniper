import Std
namespace CupGroups6

abbrev Stack (V : Type u) := V × Nat
abbrev State (V : Type u) := List (Stack V)

-- A list is an unordered representation of the occupied vertices.
-- Permutation is not a game move. The merge rule is precisely the game rule.
inductive Reach {V : Type u} (d : V → V → Nat) : State V → State V → Prop where
  | refl (s) : Reach d s s
  | perm {s t} : s.Perm t → Reach d s t
  | merge (x y : V) (a b : Nat) (rest : State V) :
      x ≠ y → 0 < a → 0 < b → d x y = a →
      Reach d ((x,a)::(y,b)::rest) ((y,a+b)::rest)
  | trans {s t u} : Reach d s t → Reach d t u → Reach d s u

variable {V : Type u} {d : V → V → Nat}

theorem append_right {s t : State V} (h : Reach d s t) (ctx : State V) :
    Reach d (s++ctx) (t++ctx) := by
  induction h with
  | refl s => exact .refl _
  | perm h => exact .perm (h.append_right ctx)
  | merge x y a b rest hxy ha hb hd =>
    exact .merge x y a b (rest++ctx) hxy ha hb hd
  | trans _ _ ih1 ih2 => exact .trans ih1 ih2

theorem append_left {s t : State V} (h : Reach d s t) (ctx : State V) :
    Reach d (ctx++s) (ctx++t) :=
  .trans (.perm List.perm_append_comm) (.trans (append_right h ctx) (.perm List.perm_append_comm))

def roots (s : State V) : List V := s.map Prod.fst

theorem preserves_nodup {s t : State V} (h : Reach d s t) (hn : (roots s).Nodup) : (roots t).Nodup := by
  induction h with
  | refl s => exact hn
  | perm h => exact (h.map Prod.fst).nodup_iff.mp hn
  | merge x y a b rest hxy ha hb hd =>
    simp only [roots,List.map_cons] at hn ⊢
    exact hn.tail
  | trans _ _ ih1 ih2 => exact ih2 (ih1 hn)

-- Every tree explicitly records the direction of each whole-stack merge.
inductive Group (V : Type u) where
  | leaf (v : V)
  | join (src dst : Group V)

def root : Group V → V
  | .leaf v => v
  | .join _ b => root b

def size : Group V → Nat
  | .leaf _ => 1
  | .join a b => size a + size b

def start : Group V → State V
  | .leaf v => [(v,1)]
  | .join a b => start a ++ start b

def Good (d : V → V → Nat) : Group V → Prop
  | .leaf _ => True
  | .join a b => Good d a ∧ Good d b ∧ root a ≠ root b ∧ d (root a) (root b) = size a

theorem size_pos (g : Group V) : 0 < size g := by
  induction g with
  | leaf v => simp [size]
  | join a b ia ib => simp only [size]; omega

theorem start_length (g : Group V) : (start g).length = size g := by
  induction g with
  | leaf v => rfl
  | join a b ia ib => simp [start,size,ia,ib]

theorem gather (g : Group V) (h : Good d g) : Reach d (start g) [(root g,size g)] := by
  induction g with
  | leaf v => exact .refl _
  | join a b ia ib =>
    obtain ⟨ha,hb,hne,hd⟩ := h
    exact .trans (append_right (ia ha) (start b))
      (.trans (append_left (ib hb) [(root a,size a)])
        (.merge (root a) (root b) (size a) (size b) [] hne (size_pos a) (size_pos b) hd))

def Final (d : V → V → Nat) (t : V) (g : Group V) : Prop :=
  Good d g ∧ root g ≠ t ∧ d (root g) t = size g

def starts : List (Group V) → State V
  | [] => []
  | g::gs => start g ++ starts gs

def mass : List (Group V) → Nat
  | [] => 0
  | g::gs => size g + mass gs

theorem starts_length (gs : List (Group V)) : (starts gs).length = mass gs := by
  induction gs with
  | nil => rfl
  | cons g gs ih => simp [starts,mass,start_length,ih]

theorem collect (t : V) (gs : List (Group V)) (n : Nat) (hn : 0<n)
    (h : ∀ g ∈ gs, Final d t g) : Reach d (starts gs ++ [(t,n)]) [(t,mass gs+n)] := by
  induction gs with
  | nil => simpa [starts,mass] using (Reach.refl (d:=d) [(t,n)])
  | cons g gs ih =>
    have hg := h g (by simp)
    have hgs : ∀ z ∈ gs, Final d t z := fun z hz => h z (by simp [hz])
    have hr := append_left (ih hgs) (start g)
    have ha := append_right (gather g hg.1) [(t,mass gs+n)]
    have hm := Reach.merge (d:=d) (root g) t (size g) (mass gs+n) [] hg.2.1 (size_pos g) (by omega) hg.2.2
    simp only [starts,mass,List.append_assoc]
    have h0 := Reach.trans hr (Reach.trans ha hm)
    simpa [Nat.add_assoc] using h0

-- All original labels are distinct, and the specified groups plus target
-- are exactly the one-cup initial state up to list order.
theorem stack_from_groups (vertices : List V) (t : V) (gs : List (Group V))
    (_hnd : vertices.Nodup)
    (hpart : (vertices.map fun v => (v,1)).Perm (starts gs ++ [(t,1)]))
    (hg : ∀ g ∈ gs, Final d t g) :
    Reach d (vertices.map fun v => (v,1)) [(t,vertices.length)] := by
  have hlen := hpart.length_eq
  simp [starts_length] at hlen
  have h := Reach.trans (.perm hpart) (collect t gs 1 (by decide) hg)
  rw [← hlen] at h
  exact h

-- Lift a permutation of mapped elements back to the original list.
theorem perm_map_lift {A : Type u} {B : Type v} (f : A → B) (xs : List A) (ys : List B)
    (h : (xs.map f).Perm ys) : ∃ zs, xs.Perm zs ∧ zs.map f = ys := by
  induction ys generalizing xs with
  | nil =>
    have he := h.length_eq
    simp at he
    subst xs
    exact ⟨[],.nil,rfl⟩
  | cons y ys ih =>
    obtain ⟨x,hx,hfx⟩ := List.mem_map.mp (h.mem_iff.mpr (show y ∈ y::ys by simp))
    obtain ⟨l,r,he⟩ := List.append_of_mem hx
    have hp : xs.Perm (x::(l++r)) := he ▸ List.perm_middle
    have hh := (hp.map f).symm.trans h
    simp only [List.map_cons,hfx] at hh
    obtain ⟨zs,hzs,hf⟩ := ih (l++r) hh.cons_inv
    exact ⟨x::zs,hp.trans (hzs.cons x),by simp [hf,hfx]⟩

def groupStack (g : Group V) : Stack V := (root g,size g)

def Forest (d : V → V → Nat) (initial s : State V) : Prop :=
  ∃ fs : List (Group V), fs.map groupStack = s ∧
    initial.Perm (starts fs) ∧ ∀ g ∈ fs, Good d g

theorem starts_flat (gs : List (Group V)) : starts gs = gs.flatMap start := by
  induction gs with
  | nil => rfl
  | cons g gs ih => simp only [starts,List.flatMap_cons,ih]

theorem forest_perm {initial s t : State V} (h : Forest d initial s) (hp : s.Perm t) : Forest d initial t := by
  obtain ⟨fs,hfs,hi,hg⟩ := h
  obtain ⟨zs,hz,hmap⟩ := perm_map_lift groupStack fs t (hfs ▸ hp)
  refine ⟨zs,hmap,?_,?_⟩
  · rw [starts_flat] at hi ⊢
    exact hi.trans (hz.flatMap_right start)
  · exact fun g h => hg g (hz.mem_iff.mpr h)

theorem forest_reach {initial s t : State V} (hr : Reach d s t) (h : Forest d initial s) : Forest d initial t := by
  induction hr with
  | refl s => exact h
  | perm hp => exact forest_perm h hp
  | trans _ _ ih1 ih2 => exact ih2 (ih1 h)
  | merge x y a b rest hxy ha hb hdist =>
    obtain ⟨fs,hmap,hi,hg⟩ := h
    cases fs with
    | nil => simp at hmap
    | cons g fs =>
      cases fs with
      | nil => simp at hmap
      | cons g' fs =>
        simp only [List.map_cons,List.cons.injEq,groupStack,Prod.mk.injEq] at hmap
        obtain ⟨⟨hx,ha'⟩,⟨hy,hb'⟩,hrest⟩ := hmap
        refine ⟨.join g g' :: fs,?_,?_,?_⟩
        · simp [groupStack,root,size,ha',hb',hy,hrest]
        · simpa only [starts,start,List.append_assoc] using hi
        · intro z hz
          simp only [List.mem_cons] at hz
          rcases hz with rfl | hz
          · exact ⟨hg g (by simp),hg g' (by simp),by simpa [hx,hy] using hxy,by simpa [hx,hy,ha'] using hdist⟩
          · exact hg z (by simp [hz])

theorem initial_forest (vertices : List V) : Forest d (vertices.map fun v => (v,1)) (vertices.map fun v => (v,1)) := by
  refine ⟨vertices.map Group.leaf,?_,?_,?_⟩
  · simp [List.map_map,Function.comp_def,groupStack,root,size]
  · apply List.Perm.of_eq
    induction vertices with
    | nil => rfl
    | cons v vs ih => simp [starts,start,ih]
  · intro g hg
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hg
    trivial

-- The right spine of the final merge tree records exactly the stacks
-- arriving at its surviving root; each is a valid final group.
def sideGroups : Group V → List (Group V)
  | .leaf _ => []
  | .join a b => a :: sideGroups b

theorem spine_start (g : Group V) : start g = starts (sideGroups g) ++ [(root g,1)] := by
  induction g with
  | leaf v => rfl
  | join a b ia ib => simp [start,starts,root,sideGroups,ib,List.append_assoc]

theorem spine_final (g : Group V) (hg : Good d g) : ∀ a ∈ sideGroups g, Final d (root g) a := by
  induction g with
  | leaf v => simp [sideGroups]
  | join a b ia ib =>
    obtain ⟨ha,hb,hne,hd⟩ := hg
    intro z hz
    simp only [sideGroups,List.mem_cons] at hz
    rcases hz with rfl | hz
    · exact ⟨ha,hne,hd⟩
    · exact ib hb z hz

-- Necessity, complementary to stack_from_groups. It applies to every
-- successful legal play, including those not produced by our construction.
theorem successful_groups (vertices : List V) (t : V) (n : Nat)
    (hr : Reach d (vertices.map fun v => (v,1)) [(t,n)]) :
    ∃ gs : List (Group V), (vertices.map fun v => (v,1)).Perm (starts gs ++ [(t,1)]) ∧
      ∀ g ∈ gs, Final d t g := by
  obtain ⟨fs,hfs,hi,hg⟩ := forest_reach hr (initial_forest vertices)
  cases fs with
  | nil => simp at hfs
  | cons g fs =>
    cases fs with
    | nil =>
      have ht : root g = t := by
        simpa [groupStack] using congrArg (fun l : State V => l.head?.map Prod.fst) hfs
      refine ⟨sideGroups g,?_,?_⟩
      · simpa [starts,spine_start,ht] using hi
      · rw [← ht]
        exact spine_final g (hg g (by simp))
    | cons g' fs => simp at hfs

#print axioms perm_map_lift
#print axioms forest_reach
#print axioms successful_groups

-- Two core labels followed by two module labels. This is the new
-- four-label transfer: merge two cores, jump two to a near label,
-- add another near label, then send all four to the deep target.
def transfer (a b x y : V) : Group V :=
  .join (.leaf y) (.join (.join (.leaf a) (.leaf b)) (.leaf x))

theorem transfer_final (t a b x y : V)
    (hab : a ≠ b) (hbx : b ≠ x) (hyx : y ≠ x) (hxt : x ≠ t)
    (hdab : d a b = 1) (hdbx : d b x = 2) (hdyx : d y x = 1) (hdxt : d x t = 4) :
    Final d t (transfer a b x y) := by
  simp [Final,transfer,Good,root,size,hab,hbx,hyx,hxt,hdab,hdbx,hdyx,hdxt]

-- Reduced module sizes: three anchor labels and nine trigger labels.
-- Number equations for the required clique groups.
theorem module_arithmetic :
    3 = 1+2 ∧ 3+1=4 ∧ 3=3*1 ∧
    9=2+7 ∧ 9=3+3*2 ∧ 9=3*3 ∧ 9=4+5 ∧
    3+9=2+1*2+4*2 ∧ 3+9=3*4 ∧ 3+9=4+2*4 ∧
    9+4=4+4+5 := by decide

-- Residual core after optional absorption: a distance-two center plus f
-- distance-three core labels. All f≥4 cases are covered, using four free
-- labels only in the 0 mod 3 case.
theorem residual_core (f : Nat) (hf : 4≤f) :
    (f%3=2 ∧ ∃ q, f+1=3*q) ∨
    (f%3=1 ∧ ∃ q, f=1+3*q) ∨
    (f%3=0 ∧ 4≤f ∧ ∃ q, f-4+1=3*q) := by
  by_cases h2 : f%3=2
  · left; refine ⟨h2,(f+1)/3,?_⟩; omega
  by_cases h1 : f%3=1
  · right; left; refine ⟨h1,f/3,?_⟩; omega
  right; right; refine ⟨by omega,hf,(f-3)/3,?_⟩; omega

-- At least four dummy core labels; choose odd m≡3 or5 mod6 in
-- [k+4,k+7]. If the only unrepaired gadget is the target's, f=m-1
-- is not 0 modulo 3.
theorem core_size (k : Nat) : ∃ m, k+4≤m ∧ m≤k+7 ∧ m%2=1 ∧ (m-1)%3≠0 := by
  let n := k+4
  have hn : 4≤n := by dsimp [n]; omega
  by_cases h0 : n%6=0
  · exact ⟨n+3,by omega,by omega,by omega,by omega⟩
  by_cases h1 : n%6=1
  · exact ⟨n+2,by omega,by omega,by omega,by omega⟩
  by_cases h2 : n%6=2
  · exact ⟨n+1,by omega,by omega,by omega,by omega⟩
  by_cases h3 : n%6=3
  · exact ⟨n,by omega,by omega,by omega,by omega⟩
  by_cases h4 : n%6=4
  · exact ⟨n+1,by omega,by omega,by omega,by omega⟩
  exact ⟨n,by omega,by omega,by omega,by omega⟩

-- Obstruction for an odd triangle attached to two hubs. The predicate
-- `inM` identifies a triangle, `inB` its boundary hubs. A unit edge
-- whose endpoints avoid the boundary cannot cross the triangle.
def hits (inM : V → Bool) : Group V → Nat
  | .leaf v => if inM v then 1 else 0
  | .join a b => hits inM a + hits inM b

def Avoid (inB : V → Bool) : Group V → Prop
  | .leaf v => inB v = false
  | .join a b => Avoid inB a ∧ Avoid inB b

theorem singleton_if_size_one (g : Group V) (h : size g = 1) : ∃ v, g = .leaf v := by
  cases g with
  | leaf v => exact ⟨v,rfl⟩
  | join a b =>
    have ha := size_pos a
    have hb := size_pos b
    simp only [size] at h
    omega

theorem pair_if_size_two (g : Group V) (h : size g = 2) : ∃ a b, g = .join (.leaf a) (.leaf b) := by
  cases g with
  | leaf v => simp [size] at h
  | join a b =>
    have ha := size_pos a
    have hb := size_pos b
    simp only [size] at h
    obtain ⟨x,rfl⟩ := singleton_if_size_one a (by omega)
    obtain ⟨y,rfl⟩ := singleton_if_size_one b (by omega)
    exact ⟨x,y,rfl⟩

theorem small_group_even (t : V) (inM inB : V → Bool)
    (boundary : ∀ x y, inB x = false → inB y = false → d x y = 1 → inM x = inM y)
    (distTwo : ∀ x, inM x = true → d x t = 2)
    (g : Group V) (hf : Final d t g) (ha : Avoid inB g) (hs : size g ≤ 3) :
    hits inM g % 2 = 0 := by
  obtain ⟨hg,_,hd⟩ := hf
  cases g with
  | leaf v =>
    have hm : inM v = false := by
      cases h : inM v with
      | false => rfl
      | true => have := distTwo v h; simp [root,size] at hd; omega
    simp [hits,hm]
  | join a b =>
    have hap := size_pos a
    have hbp := size_pos b
    simp only [size] at hs hd
    obtain ⟨hga,hgb,_,hab⟩ := hg
    obtain ⟨hab1,hab2⟩ := ha
    by_cases h1 : size a = 1
    · obtain ⟨x,rfl⟩ := singleton_if_size_one a h1
      by_cases h2 : size b = 1
      · obtain ⟨y,rfl⟩ := singleton_if_size_one b h2
        have he := boundary x y hab1 hab2 hab
        simp [hits,he]
        split <;> decide
      · have hb2 : size b = 2 := by simp [size] at hs; omega
        obtain ⟨y,z,rfl⟩ := pair_if_size_two b hb2
        obtain ⟨_,_,_,hyz⟩ := hgb
        obtain ⟨hby,hbz⟩ := hab2
        have hxz := boundary x z hab1 hbz hab
        have hyz' := boundary y z hby hbz hyz
        have hz : inM z = false := by
          cases h : inM z with
          | false => rfl
          | true => have := distTwo z h; simp [root,size] at hd; omega
        simp [hits,hxz,hyz',hz]
    · have ha2 : size a = 2 := by omega
      have hb1 : size b = 1 := by omega
      obtain ⟨x,y,rfl⟩ := pair_if_size_two a ha2
      obtain ⟨z,rfl⟩ := singleton_if_size_one b hb1
      obtain ⟨_,_,_,hxy⟩ := hga
      obtain ⟨hbx,hby⟩ := hab1
      have hxy' := boundary x y hbx hby hxy
      have hz : inM z = false := by
        cases h : inM z with
        | false => rfl
        | true => have := distTwo z h; simp [root,size] at hd; omega
      simp [hits,hxy',hz]
      split <;> decide

-- A covering of n different triangles by at most 2+f exceptional groups,
-- each meeting at most four triangles, is impossible at the chosen scale.
theorem flat_length_bound (xs : List (List Nat)) (h : ∀ s ∈ xs, s.length ≤ 4) :
    (xs.flatMap id).length ≤ 4*xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hx := ih (fun s hs => h s (by simp [hs]))
    simp only [List.flatMap_cons, List.length_append, List.length_cons, id_eq] at ⊢
    omega

theorem strong_count (f n : Nat) (xs : List (List Nat))
    (hN : 4*f+9 ≤ n) (hG : xs.length ≤ f+2)
    (h4 : ∀ s ∈ xs, s.length ≤ 4)
    (hcover : ∀ i ∈ List.range n, i ∈ xs.flatMap id) : False := by
  have hlen := (List.nodup_range (n:=n)).length_le_of_subset hcover
  simp only [List.length_range] at hlen
  have hx := flat_length_bound xs h4
  omega

-- Backward batch choice is even, and deleting the possible target's
-- triangle leaves strictly more than the maximum exceptional coverage.
theorem batch_arithmetic (f : Nat) : (4*f+10)%2=0 ∧ 4*f+9>4*(f+2) := by omega

-- Bipartite core completions: for an attached-one-hub target, reserve
-- a distance-three core and two opposite-side cores for a triple.
theorem bipartite_core (n : Nat) (hn : 2≤n) :
    n-1=1+(n-2) ∧ n=2+(n-2) ∧ 2*n=1+3+2*(n-2) := by omega

#print axioms small_group_even
#print axioms flat_length_bound
#print axioms strong_count
#print axioms batch_arithmetic
#print axioms bipartite_core

#print axioms append_right
#print axioms append_left
#print axioms preserves_nodup
#print axioms gather
#print axioms collect
#print axioms stack_from_groups
#print axioms transfer_final
#print axioms module_arithmetic
#print axioms residual_core
#print axioms core_size
end CupGroups6
