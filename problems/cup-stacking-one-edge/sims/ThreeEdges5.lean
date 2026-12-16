import Std
namespace ThreeEdges5

-- Actual occupied-vertex whole-pile semantics; generic forest argument
-- adapted from Agent 6's CupGroups6.lean, exact blob 3d1c985b82e293d1d948a33fb43992c2dcc6e403.
abbrev Stack (V : Type u) := V × Nat
abbrev State (V : Type u) := List (Stack V)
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
  | merge x y a b rest hxy ha hb hd => exact .merge x y a b (rest++ctx) hxy ha hb hd
  | trans _ _ ih1 ih2 => exact .trans ih1 ih2

theorem append_left {s t : State V} (h : Reach d s t) (ctx : State V) :
    Reach d (ctx++s) (ctx++t) :=
  .trans (.perm List.perm_append_comm) (.trans (append_right h ctx) (.perm List.perm_append_comm))

inductive Group (V : Type u) where
  | leaf (v : V)
  | join (src dst : Group V)

def root : Group V → V
  | .leaf v => v
  | .join _ b => root b

def size : Group V → Nat
  | .leaf _ => 1
  | .join a b => size a + size b

def labels : Group V → List V
  | .leaf v => [v]
  | .join a b => labels a ++ labels b

def start (g : Group V) : State V := (labels g).map fun v => (v,1)

def Good (d : V → V → Nat) : Group V → Prop
  | .leaf _ => True
  | .join a b => Good d a ∧ Good d b ∧ root a ≠ root b ∧ d (root a) (root b) = size a

def goodDec [DecidableEq V] (d : V → V → Nat) : (g : Group V) → Decidable (Good d g)
  | .leaf _ => isTrue True.intro
  | .join a b => by
    letI := goodDec d a
    letI := goodDec d b
    unfold Good
    infer_instance
instance [DecidableEq V] (d : V → V → Nat) (g : Group V) : Decidable (Good d g) := goodDec d g

def Final (d : V → V → Nat) (t : V) (g : Group V) : Prop :=
  Good d g ∧ root g ≠ t ∧ d (root g) t = size g
instance [DecidableEq V] (d : V → V → Nat) (t : V) (g : Group V) : Decidable (Final d t g) := by
  unfold Final
  infer_instance

theorem size_pos (g : Group V) : 0 < size g := by
  induction g with
  | leaf v => simp [size]
  | join a b ia ib => simp only [size]; omega

theorem labels_length (g : Group V) : (labels g).length = size g := by
  induction g with
  | leaf v => rfl
  | join a b ia ib => simp [labels,size,ia,ib]

theorem start_length (g : Group V) : (start g).length = size g := by simp [start,labels_length]

theorem gather (g : Group V) (h : Good d g) : Reach d (start g) [(root g,size g)] := by
  induction g with
  | leaf v => exact .refl _
  | join a b ia ib =>
    obtain ⟨ha,hb,hne,hd⟩ := h
    have hr := Reach.trans (append_right (ia ha) (start b))
      (Reach.trans (append_left (ib hb) [(root a,size a)])
        (Reach.merge (d:=d) (root a) (root b) (size a) (size b) [] hne (size_pos a) (size_pos b) hd))
    simpa [start,labels,root,size,List.map_append] using hr

def starts (gs : List (Group V)) : State V := gs.flatMap start

def allLabels (gs : List (Group V)) : List V := gs.flatMap labels

def mass : List (Group V) → Nat
  | [] => 0
  | g::gs => size g + mass gs

theorem starts_length (gs : List (Group V)) : (starts gs).length = mass gs := by
  induction gs with
  | nil => rfl
  | cons g gs ih =>
    change (start g ++ starts gs).length = size g + mass gs
    simp [start_length,ih]

theorem starts_map (gs : List (Group V)) : starts gs = (allLabels gs).map fun v => (v,1) := by
  induction gs with
  | nil => rfl
  | cons g gs ih =>
    change start g ++ starts gs = ((labels g) ++ allLabels gs).map (fun v => (v,1))
    rw [List.map_append, ← ih]
    rfl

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
    simp only [starts,List.flatMap_cons,mass,List.append_assoc]
    have h0 := Reach.trans hr (Reach.trans ha hm)
    simpa [starts,Nat.add_assoc] using h0

theorem stack_from_groups (vertices : List V) (t : V) (gs : List (Group V))
    (hpart : (vertices.map fun v => (v,1)).Perm (starts gs ++ [(t,1)]))
    (hg : ∀ g ∈ gs, Final d t g) :
    Reach d (vertices.map fun v => (v,1)) [(t,vertices.length)] := by
  have hlen := hpart.length_eq
  simp [starts_length] at hlen
  have h := Reach.trans (.perm hpart) (collect t gs 1 (by decide) hg)
  rw [← hlen] at h
  exact h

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

theorem forest_perm {initial s t : State V} (h : Forest d initial s) (hp : s.Perm t) : Forest d initial t := by
  obtain ⟨fs,hfs,hi,hg⟩ := h
  obtain ⟨zs,hz,hmap⟩ := perm_map_lift groupStack fs t (hfs ▸ hp)
  exact ⟨zs,hmap,hi.trans (hz.flatMap_right start),fun g h => hg g (hz.mem_iff.mpr h)⟩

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
        · simpa [starts,start,labels,List.map_append,List.append_assoc] using hi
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
    | cons v vs ih =>
      change (v,1)::(vs.map fun v => (v,1)) = (v,1)::starts (vs.map Group.leaf)
      exact congrArg (List.cons (v,1)) ih
  · intro g hg
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hg
    trivial

def sideGroups : Group V → List (Group V)
  | .leaf _ => []
  | .join a b => a :: sideGroups b

theorem spine_start (g : Group V) : start g = starts (sideGroups g) ++ [(root g,1)] := by
  induction g with
  | leaf v => rfl
  | join a b ia ib =>
    change (labels a ++ labels b).map (fun v => (v,1)) = (start a ++ starts (sideGroups b)) ++ [(root b,1)]
    rw [List.map_append]
    change start a ++ start b = _
    rw [ib,List.append_assoc]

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

theorem small_shapes (g : Group V) (h : size g ≤ 3) :
    (∃ x, g = .leaf x) ∨ (∃ x y, g = .join (.leaf x) (.leaf y)) ∨
    (∃ x y z, g = .join (.leaf x) (.join (.leaf y) (.leaf z))) ∨
    (∃ x y z, g = .join (.join (.leaf x) (.leaf y)) (.leaf z)) := by
  have hp := size_pos g
  by_cases h1 : size g = 1
  · exact Or.inl (singleton_if_size_one g h1)
  by_cases h2 : size g = 2
  · exact Or.inr (Or.inl (pair_if_size_two g h2))
  cases g with
  | leaf v => exact Or.inl ⟨v,rfl⟩
  | join a b =>
    have ha := size_pos a
    have hb := size_pos b
    simp only [size] at h h1 h2
    by_cases h3 : size a = 1
    · obtain ⟨x,rfl⟩ := singleton_if_size_one a h3
      obtain ⟨y,z,rfl⟩ := pair_if_size_two b (by omega)
      exact Or.inr (Or.inr (Or.inl ⟨x,y,z,rfl⟩))
    · obtain ⟨x,y,rfl⟩ := pair_if_size_two a (by omega)
      obtain ⟨z,rfl⟩ := singleton_if_size_one b (by omega)
      exact Or.inr (Or.inr (Or.inr ⟨x,y,z,rfl⟩))

-- Finite graph metric, with BFS semantics checked against an inductive
-- path-of-length-at-most-k predicate rather than accepting a table as an axiom.
abbrev Vertex := Fin 16
abbrev Edge := Vertex × Vertex

def adjacent (es : List Edge) (u v : Vertex) : Bool := es.contains (u,v) || es.contains (v,u)
inductive Within (es : List Edge) (x : Vertex) : Nat → Vertex → Prop where
  | zero : Within es x 0 x
  | stay {k v} : Within es x k v → Within es x (k+1) v
  | step {k u v} : Within es x k u → adjacent es u v = true → Within es x (k+1) v

def ball (es : List Edge) (x : Vertex) : Nat → List Vertex
  | 0 => [x]
  | k+1 => let old := ball es x k
           (List.finRange 16).filter (fun v => old.contains v || old.any (fun w => adjacent es w v))

theorem ball_iff (es : List Edge) (x v : Vertex) (k : Nat) : v ∈ ball es x k ↔ Within es x k v := by
  induction k generalizing v with
  | zero =>
    simp only [ball,List.mem_singleton]
    constructor
    · intro h; subst v; exact .zero
    · intro h; cases h; rfl
  | succ k ih =>
    simp only [ball,List.mem_filter,List.mem_finRange,true_and,Bool.or_eq_true,List.contains_iff_mem,List.any_eq_true]
    constructor
    · intro h
      rcases h with h | ⟨w,hw,ha⟩
      · exact .stay ((ih v).mp h)
      · exact .step ((ih w).mp hw) ha
    · intro h
      cases h with
      | stay h => exact Or.inl ((ih v).mpr h)
      | step h ha => exact Or.inr ⟨_,(ih _).mpr h,ha⟩

theorem within_mono {es : List Edge} {x v : Vertex} {i j : Nat} (h : Within es x i v) (hij : i ≤ j) : Within es x j v := by
  induction j with
  | zero =>
    have hi : i=0 := by omega
    simpa [hi] using h
  | succ j ih =>
    by_cases he : i=j+1
    · simpa [he] using h
    · exact .stay (ih (by omega))

def exactDist (es : List Edge) (u v : Vertex) (k : Nat) : Bool :=
  (ball es u k).contains v && (if k=0 then true else !(ball es u (k-1)).contains v)

def Shortest (es : List Edge) (u v : Vertex) (k : Nat) : Prop :=
  Within es u k v ∧ ∀ j, j < k → ¬ Within es u j v

theorem exact_shortest (es : List Edge) (u v : Vertex) (k : Nat) (h : exactDist es u v k = true) : Shortest es u v k := by
  simp only [exactDist,Bool.and_eq_true,List.contains_iff_mem] at h
  refine ⟨(ball_iff es u v k).mp h.1,?_⟩
  intro j hj hw
  have hk : k ≠ 0 := by omega
  have hn : (ball es u (k-1)).contains v = false := by simpa [hk] using h.2
  have hm := within_mono hw (show j≤k-1 by omega)
  have hy : (ball es u (k-1)).contains v = true := List.contains_iff_mem.mpr ((ball_iff es u v (k-1)).mpr hm)
  rw [hn] at hy
  contradiction

theorem shortest_unique {es : List Edge} {u v : Vertex} {i j : Nat} (hi : Shortest es u v i) (hj : Shortest es u v j) : i=j := by
  by_cases h : i=j
  · exact h
  · exfalso
    have hlt : i<j ∨ j<i := by omega
    rcases hlt with hlt | hlt
    · exact hj.2 i hlt hi.1
    · exact hi.2 j hlt hj.1

def G : List Edge := [(0,2),(0,3),(0,4),(0,5),(0,6),(0,7),(0,8),(1,6),(1,9),(1,10),(1,13),(1,14),(1,15),(2,6),(3,5),(3,6),(4,5),(6,8),(9,11),(9,13),(10,12),(12,14)]
def extra : List Edge := [(1,12),(0,1),(1,11)]
def H : List Edge := G ++ extra
def matG : Array (Array Nat) := #[#[0,2,1,1,1,1,1,1,1,3,3,4,4,3,3,3],
  #[2,0,2,2,3,3,1,3,2,1,1,2,2,1,1,1],
  #[1,2,0,2,2,2,1,2,2,3,3,4,4,3,3,3],
  #[1,2,2,0,2,1,1,2,2,3,3,4,4,3,3,3],
  #[1,3,2,2,0,1,2,2,2,4,4,5,5,4,4,4],
  #[1,3,2,1,1,0,2,2,2,4,4,5,5,4,4,4],
  #[1,1,1,1,2,2,0,2,1,2,2,3,3,2,2,2],
  #[1,3,2,2,2,2,2,0,2,4,4,5,5,4,4,4],
  #[1,2,2,2,2,2,1,2,0,3,3,4,4,3,3,3],
  #[3,1,3,3,4,4,2,4,3,0,2,1,3,1,2,2],
  #[3,1,3,3,4,4,2,4,3,2,0,3,1,2,2,2],
  #[4,2,4,4,5,5,3,5,4,1,3,0,4,2,3,3],
  #[4,2,4,4,5,5,3,5,4,3,1,4,0,3,1,3],
  #[3,1,3,3,4,4,2,4,3,1,2,2,3,0,2,2],
  #[3,1,3,3,4,4,2,4,3,2,2,3,1,2,0,2],
  #[3,1,3,3,4,4,2,4,3,2,2,3,3,2,2,0]]
def dG (u v : Vertex) : Nat := matG[u.val]![v.val]!
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem distG_exact : ∀ u v : Vertex, exactDist G u v (dG u v) = true := by decide +kernel
theorem distG_shortest (u v : Vertex) : Shortest G u v (dG u v) := exact_shortest _ _ _ _ (distG_exact u v)
def matH : Array (Array Nat) := #[#[0,1,1,1,1,1,1,1,1,2,2,2,2,2,2,2],
  #[1,0,2,2,2,2,1,2,2,1,1,1,1,1,1,1],
  #[1,2,0,2,2,2,1,2,2,3,3,3,3,3,3,3],
  #[1,2,2,0,2,1,1,2,2,3,3,3,3,3,3,3],
  #[1,2,2,2,0,1,2,2,2,3,3,3,3,3,3,3],
  #[1,2,2,1,1,0,2,2,2,3,3,3,3,3,3,3],
  #[1,1,1,1,2,2,0,2,1,2,2,2,2,2,2,2],
  #[1,2,2,2,2,2,2,0,2,3,3,3,3,3,3,3],
  #[1,2,2,2,2,2,1,2,0,3,3,3,3,3,3,3],
  #[2,1,3,3,3,3,2,3,3,0,2,1,2,1,2,2],
  #[2,1,3,3,3,3,2,3,3,2,0,2,1,2,2,2],
  #[2,1,3,3,3,3,2,3,3,1,2,0,2,2,2,2],
  #[2,1,3,3,3,3,2,3,3,2,1,2,0,2,1,2],
  #[2,1,3,3,3,3,2,3,3,1,2,2,2,0,2,2],
  #[2,1,3,3,3,3,2,3,3,2,2,2,1,2,0,2],
  #[2,1,3,3,3,3,2,3,3,2,2,2,2,2,2,0]]
def dH (u v : Vertex) : Nat := matH[u.val]![v.val]!
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem distH_exact : ∀ u v : Vertex, exactDist H u v (dH u v) = true := by decide +kernel
theorem distH_shortest (u v : Vertex) : Shortest H u v (dH u v) := exact_shortest _ _ _ _ (distH_exact u v)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem H_diam : ∀ u v : Vertex, dH u v ≤ 3 := by decide +kernel
def vertices : List Vertex := List.finRange 16
def initial : State Vertex := vertices.map fun v => (v,1)
def plays : Array (List (Group Vertex)) := #[
  [.join (.join (.leaf 12) (.leaf 14)) (.leaf 13), .join (.join (.leaf 11) (.leaf 9)) (.leaf 10), .join (.leaf 15) (.leaf 1), .leaf 6, .leaf 8, .leaf 3, .leaf 2, .leaf 5, .leaf 4, .leaf 7],
  [.join (.join (.leaf 8) (.leaf 6)) (.leaf 7), .join (.join (.leaf 5) (.leaf 3)) (.leaf 4), .join (.leaf 2) (.leaf 0), .join (.leaf 14) (.leaf 12), .leaf 10, .leaf 15, .leaf 13, .join (.leaf 9) (.leaf 11)],
  [.join (.join (.leaf 14) (.leaf 1)) (.join (.leaf 10) (.leaf 12)), .join (.join (.leaf 13) (.leaf 9)) (.leaf 15), .join (.join (.leaf 8) (.join (.leaf 3) (.leaf 6))) (.leaf 11), .join (.leaf 5) (.leaf 4), .join (.leaf 0) (.leaf 7)],
  [.join (.join (.leaf 14) (.leaf 1)) (.join (.leaf 10) (.leaf 12)), .join (.join (.leaf 13) (.leaf 9)) (.leaf 15), .join (.join (.leaf 8) (.join (.leaf 2) (.leaf 6))) (.leaf 11), .join (.leaf 5) (.leaf 4), .join (.leaf 0) (.leaf 7)],
  [.join (.join (.join (.join (.leaf 1) (.leaf 15)) (.leaf 14)) (.leaf 8)) (.leaf 12), .join (.join (.join (.join (.leaf 13) (.leaf 9)) (.leaf 10)) (.leaf 3)) (.leaf 11), .join (.leaf 6) (.leaf 2), .leaf 5, .join (.leaf 0) (.leaf 7)],
  [.leaf 3, .join (.join (.join (.leaf 12) (.leaf 14)) (.leaf 15)) (.join (.leaf 9) (.leaf 11)), .join (.join (.join (.leaf 13) (.leaf 1)) (.leaf 8)) (.leaf 10), .join (.leaf 6) (.leaf 2), .join (.leaf 0) (.leaf 7), .leaf 4],
  [.join (.join (.leaf 9) (.leaf 13)) (.leaf 11), .join (.leaf 14) (.join (.leaf 10) (.leaf 12)), .join (.leaf 1) (.leaf 15), .leaf 8, .leaf 3, .join (.leaf 5) (.leaf 4), .join (.leaf 0) (.leaf 7), .leaf 2],
  [.join (.join (.leaf 12) (.leaf 14)) (.join (.leaf 11) (.leaf 9)), .join (.join (.join (.leaf 6) (.leaf 8)) (.leaf 2)) (.leaf 13), .join (.leaf 15) (.join (.leaf 10) (.leaf 1)), .join (.leaf 5) (.leaf 3), .join (.leaf 0) (.leaf 4)],
  [.join (.join (.leaf 14) (.leaf 1)) (.join (.leaf 10) (.leaf 12)), .join (.join (.leaf 13) (.leaf 9)) (.leaf 15), .join (.join (.leaf 3) (.join (.leaf 2) (.leaf 6))) (.leaf 11), .join (.leaf 5) (.leaf 4), .join (.leaf 0) (.leaf 7)],
  [.join (.join (.leaf 8) (.leaf 6)) (.join (.leaf 3) (.leaf 5)), .join (.leaf 7) (.join (.leaf 2) (.leaf 0)), .join (.join (.leaf 15) (.join (.leaf 14) (.leaf 1))) (.leaf 4), .leaf 13, .join (.leaf 12) (.leaf 10), .leaf 11],
  [.join (.join (.leaf 8) (.leaf 6)) (.join (.leaf 3) (.leaf 5)), .join (.leaf 7) (.join (.leaf 2) (.leaf 0)), .join (.join (.leaf 15) (.join (.leaf 14) (.leaf 1))) (.leaf 4), .join (.join (.leaf 9) (.leaf 13)) (.leaf 11), .leaf 12],
  [.join (.join (.leaf 0) (.leaf 8)) (.join (.join (.leaf 5) (.leaf 4)) (.leaf 7)), .join (.join (.join (.leaf 13) (.leaf 9)) (.leaf 15)) (.leaf 3), .join (.join (.leaf 2) (.leaf 6)) (.leaf 14), .join (.leaf 12) (.join (.leaf 1) (.leaf 10))],
  [.join (.join (.join (.join (.leaf 6) (.leaf 8)) (.leaf 3)) (.leaf 15)) (.leaf 7), .join (.join (.join (.leaf 5) (.join (.leaf 2) (.leaf 0))) (.leaf 13)) (.leaf 4), .leaf 14, .leaf 10, .join (.leaf 11) (.join (.leaf 1) (.leaf 9))],
  [.join (.join (.leaf 8) (.leaf 6)) (.join (.leaf 3) (.leaf 5)), .join (.leaf 7) (.join (.leaf 2) (.leaf 0)), .join (.join (.leaf 15) (.join (.leaf 14) (.leaf 1))) (.leaf 4), .join (.leaf 12) (.leaf 10), .join (.leaf 9) (.leaf 11)],
  [.join (.join (.leaf 8) (.leaf 6)) (.join (.leaf 3) (.leaf 5)), .join (.leaf 7) (.join (.leaf 2) (.leaf 0)), .join (.join (.leaf 15) (.join (.leaf 10) (.leaf 1))) (.leaf 4), .join (.join (.leaf 9) (.leaf 13)) (.leaf 11), .leaf 12],
  [.join (.join (.leaf 8) (.leaf 6)) (.join (.leaf 3) (.leaf 5)), .join (.leaf 7) (.join (.leaf 2) (.leaf 0)), .join (.join (.leaf 14) (.join (.leaf 13) (.leaf 1))) (.leaf 4), .join (.leaf 12) (.leaf 10), .join (.leaf 11) (.leaf 9)]
]
def groups (t : Vertex) : List (Group Vertex) := plays[t.val]!
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_good_part : ∀ t : Vertex, initial.Perm (starts (groups t) ++ [(t,1)]) := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_good_final : ∀ t : Vertex, ∀ g ∈ groups t, Final dG t g := by decide +kernel
theorem all_good (t : Vertex) : Reach dG initial [(t,16)] := by
  have h := stack_from_groups vertices t (groups t) (all_good_part t) (all_good_final t)
  exact h

def weights : Array (Array Int) := #[#[0,1,0,0,0,0,0,0,0,1,-1,-1,1,-1,-1,-1],
  #[1,0,-1,-1,-1,1,1,-1,-1,0,0,0,0,0,0,0],
  #[1,0,0,-1,-1,1,1,-1,-1,0,0,0,0,0,0,0],
  #[1,0,-1,0,-1,1,1,-1,-1,0,0,0,0,0,0,0],
  #[1,0,-1,-1,0,1,1,-1,-1,0,0,0,0,0,0,0],
  #[1,0,-1,0,0,0,1,-1,-1,0,0,0,0,0,0,0],
  #[1,1,0,0,-1,1,0,-1,0,1,-1,-1,1,-1,-1,-1],
  #[1,0,-1,-1,-1,1,1,0,-1,0,0,0,0,0,0,0],
  #[1,0,-1,-1,-1,1,1,-1,0,0,0,0,0,0,0,0],
  #[0,1,0,0,0,0,0,0,0,0,-1,0,1,0,-1,-1],
  #[0,1,0,0,0,0,0,0,0,1,0,-1,1,-1,-1,-1],
  #[0,1,0,0,0,0,0,0,0,0,-1,0,1,0,-1,-1],
  #[0,1,0,0,0,0,0,0,0,1,0,-1,0,-1,0,-1],
  #[0,1,0,0,0,0,0,0,0,0,-1,0,1,0,-1,-1],
  #[0,1,0,0,0,0,0,0,0,1,-1,-1,1,-1,0,-1],
  #[0,1,0,0,0,0,0,0,0,1,-1,-1,1,-1,-1,0]]
def weight (t v : Vertex) : Int := weights[t.val]![v.val]!
def bounds : Array (Array Int) := #[#[0,0,0,0,0,0,0,2,0,0,0,0,0,0,0,0],
  #[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2],
  #[0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0],
  #[0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0],
  #[0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0],
  #[0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0],
  #[0,0,1,1,0,0,0,0,1,0,0,0,0,0,0,0],
  #[0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0],
  #[0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0],
  #[0,0,0,0,0,0,0,0,0,0,0,1,0,1,0,0],
  #[0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0],
  #[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
  #[0,0,0,0,0,0,0,0,0,0,1,0,0,0,1,0],
  #[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0],
  #[0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0],
  #[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1]]
def bound (t v : Vertex) : Int := bounds[t.val]![v.val]!

def value (t : Vertex) (xs : List Vertex) : Int := (xs.map (weight t)).sum
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem weight_total : ∀ t : Vertex, value t vertices < 0 ∧ weight t t = 0 := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem leaf_w : ∀ t x : Vertex, x ≠ t → dH x t = 1 → 0 ≤ weight t x := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pair_w : ∀ t x y : Vertex, x ≠ t → y ≠ t → dH x y = 1 → dH y t = 2 → 0 ≤ weight t x + weight t y := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem star_w : ∀ t x z : Vertex, x ≠ t → z ≠ t → dH x z = 1 → dH z t = 3 → 0 ≤ 2 * weight t x + weight t z := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chain_w1 : ∀ t x y : Vertex, x ≠ t → dH x y = 1 → bound t y ≤ weight t x + weight t y := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem chain_w2 : ∀ t y z : Vertex, y ≠ t → z ≠ t → dH y z = 2 → dH z t = 3 → 0 ≤ bound t y + weight t z := by decide +kernel

theorem small_w (t : Vertex) (g : Group Vertex) (hf : Final dH t g) (ht : t ∉ labels g) : 0 ≤ value t (labels g) := by
  have hs : size g ≤ 3 := hf.2.2 ▸ H_diam (root g) t
  rcases small_shapes g hs with ⟨x,rfl⟩ | ⟨x,y,rfl⟩ | ⟨x,y,z,rfl⟩ | ⟨x,y,z,rfl⟩
  · simp [Final,root,size] at hf
    simp [labels] at ht
    simpa [value,labels] using leaf_w t x (Ne.symm ht) hf.2.2
  · simp [Final,Good,root,size] at hf
    simp [labels] at ht
    simpa [value,labels] using pair_w t x y (Ne.symm ht.1) (Ne.symm ht.2) hf.1.2 hf.2.2
  · simp [Final,Good,root,size] at hf
    simp [labels] at ht
    have hx := star_w t x z (Ne.symm ht.1) (Ne.symm ht.2.2) hf.1.2.2 hf.2.2
    have hy := star_w t y z (Ne.symm ht.2.1) (Ne.symm ht.2.2) hf.1.1.2 hf.2.2
    simp [value,labels]
    omega
  · simp [Final,Good,root,size] at hf
    simp [labels] at ht
    have hx := chain_w1 t x y (Ne.symm ht.1) hf.1.1.2
    have hy := chain_w2 t y z (Ne.symm ht.2.1) (Ne.symm ht.2.2) hf.1.2.2 hf.2.2
    simp [value,labels]
    omega

theorem value_append (t : Vertex) (a b : List Vertex) : value t (a++b) = value t a + value t b := by simp [value,List.sum_append]
theorem value_perm (t : Vertex) {a b : List Vertex} (h : a.Perm b) : value t a = value t b := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [value] at ih ⊢; omega
  | swap x y l => simp [value]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

theorem all_w (t : Vertex) (gs : List (Group Vertex)) (hg : ∀ g ∈ gs, Final dH t g) (ht : t ∉ allLabels gs) : 0 ≤ value t (allLabels gs) := by
  induction gs with
  | nil => simp [allLabels,value]
  | cons g gs ih =>
    change t ∉ labels g ++ allLabels gs at ht
    simp [List.mem_append] at ht
    change 0 ≤ value t (labels g ++ allLabels gs)
    rw [value_append]
    have h1 := small_w t g (hg g (by simp)) ht.1
    have h2 := ih (fun z hz => hg z (by simp [hz])) ht.2
    omega

theorem all_bad (t : Vertex) : ¬ Reach dH initial [(t,16)] := by
  intro hr
  obtain ⟨gs,hpart,hg⟩ := successful_groups vertices t 16 hr
  have hp := hpart.map Prod.fst
  rw [starts_map] at hp
  have hp' : vertices.Perm (allLabels gs ++ [t]) := by
    simpa [List.map_append,List.map_map,Function.comp_def] using hp
  have hnd := hp'.nodup_iff.mp (List.nodup_finRange 16)
  have ht : t ∉ allLabels gs := by
    intro h
    exact (List.nodup_append.mp hnd).2.2 t h t (by simp) rfl
  have hsum := value_perm t hp'
  rw [value_append] at hsum
  have hn := all_w t gs hg ht
  obtain ⟨hw,hwt⟩ := weight_total t
  simp [value,hwt] at hsum
  change (List.map (weight t) vertices).sum < 0 at hw
  change 0 ≤ (List.map (weight t) (allLabels gs)).sum at hn
  omega

def simple (es : List Edge) : Prop := es.Nodup ∧ ∀ e ∈ es, e.1 < e.2
instance (es : List Edge) : Decidable (simple es) := by unfold simple; infer_instance
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem proper_extension : simple G ∧ simple H ∧ extra.length = 3 ∧ (∀ e ∈ extra, e ∉ G) := by decide +kernel

theorem three_edges : simple G ∧ simple H ∧ H = G ++ extra ∧ extra.length = 3 ∧ (∀ e ∈ extra, e ∉ G) ∧ (∀ u v : Vertex, Shortest G u v (dG u v) ∧ Shortest H u v (dH u v)) ∧ (∀ t : Vertex, Reach dG initial [(t,16)] ∧ ¬ Reach dH initial [(t,16)]) := by
  exact ⟨proper_extension.1,proper_extension.2.1,rfl,proper_extension.2.2.1,proper_extension.2.2.2,fun u v => ⟨distG_shortest u v,distH_shortest u v⟩,fun t => ⟨all_good t,all_bad t⟩⟩
#print axioms three_edges
end ThreeEdges5
