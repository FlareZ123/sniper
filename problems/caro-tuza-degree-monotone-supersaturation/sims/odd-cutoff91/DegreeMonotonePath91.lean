/-! Literal finite-simple-graph model for the Agent 91 odd-cutoff manuscript.
Paths have three distinct vertices, ambient weakly monotone degrees, and
unoriented endpoints. They need not be induced. The final candidate is a
proposition, not a claimed theorem. Only the displayed counting bridge is proved.
-/
namespace DegreeMonotonePath91

structure Graph (n : Nat) where
  adj : Fin n → Fin n → Bool
  loopless : ∀ v, adj v v = false
  symmetric : ∀ u v, adj u v = adj v u

def degree {n : Nat} (G : Graph n) (v : Fin n) : Nat :=
  ((List.finRange n).filter (fun w => G.adj v w)).length

def Between (a b c : Nat) : Prop :=
  (a ≤ b ∧ b ≤ c) ∨ (c ≤ b ∧ b ≤ a)

instance (a b c : Nat) : Decidable (Between a b c) := inferInstanceAs
  (Decidable ((a ≤ b ∧ b ≤ c) ∨ (c ≤ b ∧ b ≤ a)))

def mark (p : Prop) [Decidable p] : Nat := if p then 1 else 0

/-- Endpoints u,w are ordered; v is the middle. There is deliberately no
condition on adjacency of u and w. -/
def IsPath {n : Nat} (G : Graph n) (u v w : Fin n) : Prop :=
  u.val < w.val ∧ u ≠ v ∧ v ≠ w ∧
  G.adj u v = true ∧ G.adj v w = true ∧
  Between (degree G u) (degree G v) (degree G w)

instance {n : Nat} (G : Graph n) (u v w : Fin n) : Decidable (IsPath G u v w) :=
  inferInstanceAs (Decidable (u.val < w.val ∧ u ≠ v ∧ v ≠ w ∧
    G.adj u v = true ∧ G.adj v w = true ∧
    Between (degree G u) (degree G v) (degree G w)))

structure Triple (n : Nat) where
  x : Fin n
  y : Fin n
  z : Fin n

def triples (n : Nat) : List (Triple n) :=
  (List.finRange n).flatMap fun x =>
    (List.finRange n).flatMap fun y =>
      ((List.finRange n).filter fun z => decide (x.val < y.val ∧ y.val < z.val)).map
        fun z => ⟨x,y,z⟩

/-- For each sorted vertex set, exactly one term represents each possible
middle vertex. The corresponding endpoints are always in increasing order. -/
def pathsOn {n : Nat} (G : Graph n) (s : Triple n) : Nat :=
  mark (G.adj s.x s.y = true ∧ G.adj s.y s.z = true ∧
      Between (degree G s.x) (degree G s.y) (degree G s.z)) +
  mark (G.adj s.x s.z = true ∧ G.adj s.z s.y = true ∧
      Between (degree G s.x) (degree G s.z) (degree G s.y)) +
  mark (G.adj s.y s.x = true ∧ G.adj s.x s.z = true ∧
      Between (degree G s.y) (degree G s.x) (degree G s.z))

def Triangle {n : Nat} (G : Graph n) (s : Triple n) : Prop :=
  G.adj s.x s.y = true ∧ G.adj s.y s.z = true ∧ G.adj s.x s.z = true

instance {n : Nat} (G : Graph n) (s : Triple n) : Decidable (Triangle G s) :=
  inferInstanceAs (Decidable (G.adj s.x s.y = true ∧
    G.adj s.y s.z = true ∧ G.adj s.x s.z = true))

def Tied {n : Nat} (G : Graph n) (s : Triple n) : Prop :=
  degree G s.x = degree G s.y ∨ degree G s.y = degree G s.z ∨
  degree G s.x = degree G s.z

instance {n : Nat} (G : Graph n) (s : Triple n) : Decidable (Tied G s) :=
  inferInstanceAs (Decidable (degree G s.x = degree G s.y ∨
    degree G s.y = degree G s.z ∨ degree G s.x = degree G s.z))

def P {n : Nat} (G : Graph n) : Nat := ((triples n).map (pathsOn G)).sum
def T {n : Nat} (G : Graph n) : Nat :=
  ((triples n).map (fun s => mark (Triangle G s))).sum
def tiedTriangles {n : Nat} (G : Graph n) : Nat :=
  ((triples n).map (fun s => mark (Triangle G s ∧ Tied G s))).sum

def pairs (n : Nat) : List (Fin n × Fin n) :=
  (List.finRange n).flatMap fun u =>
    ((List.finRange n).filter fun v => decide (u.val < v.val)).map fun v => (u,v)
def edgeCount {n : Nat} (G : Graph n) : Nat :=
  ((pairs n).filter fun uv => G.adj uv.1 uv.2).length
def R {n : Nat} (G : Graph n) : Nat :=
  ((pairs n).filter fun uv => G.adj uv.1 uv.2 && decide (degree G uv.1 = degree G uv.2)).length

theorem median_exists (a b c : Nat) :
    1 ≤ mark (Between a b c)+mark (Between a c b)+mark (Between b a c) := by
  by_cases h1 : Between a b c <;>
    by_cases h2 : Between a c b <;>
    by_cases h3 : Between b a c <;> simp_all [mark, Between] <;> omega

theorem tied_medians (a b c : Nat) (heq : a=b ∨ b=c ∨ a=c) :
    2 ≤ mark (Between a b c)+mark (Between a c b)+mark (Between b a c) := by
  by_cases h1 : Between a b c <;>
    by_cases h2 : Between a c b <;>
    by_cases h3 : Between b a c <;> simp_all [mark, Between] <;> omega

theorem sorted_paths_are_unoriented {n : Nat} (G : Graph n) (s : Triple n)
    (hxy : s.x.val < s.y.val) (hyz : s.y.val < s.z.val) :
    pathsOn G s = mark (IsPath G s.x s.y s.z)+
      mark (IsPath G s.x s.z s.y)+mark (IsPath G s.y s.x s.z) := by
  have hxz : s.x.val < s.z.val := by omega
  have nxy : s.x ≠ s.y := by intro h; have := congrArg Fin.val h; omega
  have nxz : s.x ≠ s.z := by intro h; have := congrArg Fin.val h; omega
  have nyz : s.y ≠ s.z := by intro h; have := congrArg Fin.val h; omega
  have nyx : s.y ≠ s.x := Ne.symm nxy
  have nzy : s.z ≠ s.y := Ne.symm nyz
  simp [pathsOn, IsPath, hxy,hyz,hxz,nxy,nxz,nyz,nyx,nzy]

/-- Every unoriented three-vertex path has exactly one of the three possible
positions for its middle vertex in the sorted vertex set. -/
theorem ordered_path_positions {n : Nat} (u v w : Fin n)
    (huw : u.val < w.val) (hnuv : u ≠ v) (hnvw : v ≠ w) :
    (u.val < v.val ∧ v.val < w.val) ∨
    (u.val < w.val ∧ w.val < v.val) ∨
    (v.val < u.val ∧ u.val < w.val) := by
  have huv : u.val ≠ v.val := by intro h; exact hnuv (Fin.ext h)
  have hvw : v.val ≠ w.val := by intro h; exact hnvw (Fin.ext h)
  omega

theorem ordered_path_positions_exclusive (a b c : Nat) :
    ¬ ((a < b ∧ b < c) ∧ (a < c ∧ c < b)) ∧
    ¬ ((a < b ∧ b < c) ∧ (b < a ∧ a < c)) ∧
    ¬ ((a < c ∧ c < b) ∧ (b < a ∧ a < c)) := by omega

theorem triangle_paths {n : Nat} (G : Graph n) (s : Triple n)
    (ht : Triangle G s) : 1 ≤ pathsOn G s := by
  rcases ht with ⟨hxy,hyz,hxz⟩
  have hzy : G.adj s.z s.y = true := by rw [G.symmetric]; exact hyz
  have hyx : G.adj s.y s.x = true := by rw [G.symmetric]; exact hxy
  simpa [pathsOn, hxy, hyz, hxz, hzy, hyx] using
    median_exists (degree G s.x) (degree G s.y) (degree G s.z)

theorem tied_triangle_paths {n : Nat} (G : Graph n) (s : Triple n)
    (ht : Triangle G s) (heq : Tied G s) : 2 ≤ pathsOn G s := by
  rcases ht with ⟨hxy,hyz,hxz⟩
  have hzy : G.adj s.z s.y = true := by rw [G.symmetric]; exact hyz
  have hyx : G.adj s.y s.x = true := by rw [G.symmetric]; exact hxy
  simpa [pathsOn, hxy, hyz, hxz, hzy, hyx] using
    tied_medians (degree G s.x) (degree G s.y) (degree G s.z) heq

theorem triangle_tie_credit {n : Nat} (G : Graph n) (s : Triple n) :
    mark (Triangle G s)+mark (Triangle G s ∧ Tied G s) ≤ pathsOn G s := by
  by_cases ht : Triangle G s
  · by_cases he : Tied G s
    · simpa [mark,ht,he] using tied_triangle_paths G s ht he
    · simpa [mark,ht,he] using triangle_paths G s ht
  · simp [mark,ht]

theorem sum_credit {n : Nat} (G : Graph n) (ss : List (Triple n)) :
    (ss.map (fun s => mark (Triangle G s))).sum +
    (ss.map (fun s => mark (Triangle G s ∧ Tied G s))).sum ≤
    (ss.map (pathsOn G)).sum := by
  induction ss with
  | nil => simp
  | cons s ss ih =>
    have hs := triangle_tie_credit G s
    simp only [List.map_cons, List.sum_cons]
    omega

/-- An all-equal-degree triangle receives one baseline plus one extra credit,
although it actually contains three degree-monotone paths. No credit is
assigned once per tied edge; that would double-count an all-equal triangle. -/
theorem triangle_and_tie_lower_bound {n : Nat} (G : Graph n) :
    T G+tiedTriangles G ≤ P G := by
  exact sum_credit G (triples n)

theorem triangle_lower_bound {n : Nat} (G : Graph n) : T G ≤ P G := by
  have h := triangle_and_tie_lower_bound G
  omega

/-- A triangle crossing a cut has a unique internal edge. A tied internal
edge provides one extra credit, including when all three degrees are equal. -/
def CrossingTied {n : Nat} (G : Graph n) (side : Fin n → Bool) (s : Triple n) : Prop :=
  Triangle G s ∧
    ((side s.x = side s.y ∧ side s.z ≠ side s.x ∧ degree G s.x = degree G s.y) ∨
     (side s.y = side s.z ∧ side s.x ≠ side s.y ∧ degree G s.y = degree G s.z) ∨
     (side s.x = side s.z ∧ side s.y ≠ side s.x ∧ degree G s.x = degree G s.z))

instance {n : Nat} (G : Graph n) (side : Fin n → Bool) (s : Triple n) :
    Decidable (CrossingTied G side s) := inferInstanceAs
  (Decidable (Triangle G s ∧
    ((side s.x = side s.y ∧ side s.z ≠ side s.x ∧ degree G s.x = degree G s.y) ∨
     (side s.y = side s.z ∧ side s.x ≠ side s.y ∧ degree G s.y = degree G s.z) ∨
     (side s.x = side s.z ∧ side s.y ≠ side s.x ∧ degree G s.x = degree G s.z))))

theorem crossing_tie_credit {n : Nat} (G : Graph n) (side : Fin n → Bool) (s : Triple n) :
    mark (Triangle G s)+mark (CrossingTied G side s) ≤ pathsOn G s := by
  by_cases hc : CrossingTied G side s
  · have ht : Triangle G s := hc.1
    have he : Tied G s := by
      rcases hc.2 with h | h | h
      · exact Or.inl h.2.2
      · exact Or.inr (Or.inl h.2.2)
      · exact Or.inr (Or.inr h.2.2)
    simpa [mark,ht,hc] using tied_triangle_paths G s ht he
  · have ht := triangle_tie_credit G s
    have hb : mark (Triangle G s) ≤ pathsOn G s := by omega
    simpa [mark,hc] using hb

def crossingTiedTriangles {n : Nat} (G : Graph n) (side : Fin n → Bool) : Nat :=
  ((triples n).map (fun s => mark (CrossingTied G side s))).sum

theorem crossing_triangle_and_tie_lower_bound {n : Nat} (G : Graph n)
    (side : Fin n → Bool) : T G+crossingTiedTriangles G side ≤ P G := by
  have allLists (ss : List (Triple n)) :
      (ss.map (fun s => mark (Triangle G s))).sum+
      (ss.map (fun s => mark (CrossingTied G side s))).sum ≤
      (ss.map (pathsOn G)).sum := by
    induction ss with
    | nil => simp
    | cons s ss ih =>
      have hs := crossing_tie_credit G side s
      simp only [List.map_cons,List.sum_cons]
      omega
  exact allLists (triples n)

def complete (n : Nat) : Graph n where
  adj u v := decide (u ≠ v)
  loopless v := by simp
  symmetric u v := by simp [ne_comm]

def pathGraph (n : Nat) : Graph n where
  adj u v := decide (u.val+1=v.val ∨ v.val+1=u.val)
  loopless v := by simp
  symmetric u v := by simp [Or.comm]

theorem K3_counts : P (complete 3)=3 ∧ T (complete 3)=1 ∧ R (complete 3)=3 := by
  decide +kernel

theorem three_vertex_star_counts : P (pathGraph 3)=0 ∧ R (pathGraph 3)=0 := by
  decide +kernel

theorem four_vertex_path_counts : P (pathGraph 4)=2 ∧ R (pathGraph 4)=1 := by
  decide +kernel

/-- Restriction to one part, retaining the ambient vertex type. Outside the
part all vertices are isolated, so its degrees are the internal degrees. -/
def internalGraph {n : Nat} (G : Graph n) (side : Fin n → Bool) : Graph n where
  adj u v := G.adj u v && side u && side v
  loopless v := by simp [G.loopless]
  symmetric u v := by rw [G.symmetric]; simp [Bool.and_comm, Bool.and_left_comm]

/-- Literal canonical smaller-part construction: all cross edges, no edges
in the larger part, and exactly k internal edges in the smaller part whose
own weak degree-monotone P3 and tied-edge counts are zero. -/
def Canonical {M : Nat} (G : Graph (2*M+1)) (k : Nat) : Prop :=
  ∃ side : Fin (2*M+1) → Bool,
    ((List.finRange (2*M+1)).filter side).length = M ∧
    (∀ u v, side u ≠ side v → G.adj u v = true) ∧
    (∀ u v, side u = false → side v = false → G.adj u v = false) ∧
    edgeCount (internalGraph G side) = k ∧
    P (internalGraph G side) = 0 ∧ R (internalGraph G side) = 0

/-- This is an unproved target proposition, provided to fix quantifiers and
graph conventions. The scalar certificates do not prove this proposition.
It includes attainment with R=0 and the full equality classification. The
separate assertion that this threshold is least is not encoded here. -/
def SharpOddCutoff (K : Nat) : Prop :=
  ∀ k : Nat, K ≤ k → ∀ M : Nat, (5*k+3)/6 ≤ M →
    (∀ G : Graph (2*M+1), edgeCount G = M*(M+1)+k → k*(M+1) ≤ P G) ∧
    (∃ G : Graph (2*M+1), edgeCount G = M*(M+1)+k ∧ P G = k*(M+1) ∧ R G = 0) ∧
    (∀ G : Graph (2*M+1), edgeCount G = M*(M+1)+k →
      (P G = k*(M+1) ↔ Canonical G k))

def candidateCutoff200 : Prop := SharpOddCutoff 200
def candidateCutoff140 : Prop := SharpOddCutoff 140

#print axioms sorted_paths_are_unoriented
#print axioms ordered_path_positions
#print axioms triangle_and_tie_lower_bound
#print axioms triangle_lower_bound
#print axioms crossing_triangle_and_tie_lower_bound
#print axioms K3_counts
#print axioms three_vertex_star_counts
#print axioms four_vertex_path_counts
end DegreeMonotonePath91
