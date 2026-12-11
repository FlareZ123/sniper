import Std

/-! Independent compressed-grid certificate for Agent 113's 32-piece
perfect hexagon. The coordinates are integer support bounds; the proof
covers every triangular-cell centroid, not a sampled grid. -/
namespace Perfect32Agent90
set_option maxHeartbeats 0
set_option maxRecDepth 100000

structure Box where
  xl : Int
  xh : Int
  yl : Int
  yh : Int
  zl : Int
  zh : Int
  deriving DecidableEq, Repr

def w (b : Box) : Int := b.xh-b.xl
def h (b : Box) : Int := b.yh-b.yl
def c (b : Box) : Int := b.zl-b.xl-b.yl
def d (b : Box) : Int := b.xh+b.yh-b.zh
def area (b : Box) : Int := 2*w b*h b-c b*c b-d b*d b

def sides (b : Box) : List Int :=
  [w b-c b,h b-d b,d b,w b-d b,h b-c b,c b]

def invariant (b : Box) : Nat × Int :=
  ((sides b).countP (fun x => 0<x),(sides b).foldl max 0)

-- Coordinates of a centroid multiplied by 3. Boundaries are lattice lines.
def Inside (b : Box) (u v : Int) : Prop :=
  3*b.xl<u ∧ u<3*b.xh ∧ 3*b.yl<v ∧ v<3*b.yh ∧
  3*b.zl<u+v ∧ u+v<3*b.zh

def Separated (b b' : Box) : Prop :=
  b.xh≤b'.xl ∨ b'.xh≤b.xl ∨ b.yh≤b'.yl ∨ b'.yh≤b.yl ∨
    b.zh≤b'.zl ∨ b'.zh≤b.zl

instance (b b' : Box) : Decidable (Separated b b') := by
  unfold Separated
  infer_instance

theorem separated_disjoint {b b' : Box} {u v : Int}
    (sep : Separated b b') (hb : Inside b u v) (hb' : Inside b' u v) : False := by
  unfold Separated at sep
  unfold Inside at hb hb'
  omega

theorem separated_symm {b b' : Box} (sep : Separated b b') : Separated b' b := by
  unfold Separated at *
  omega

theorem pairwise_separated_mem {ps : List Box} (hp : ps.Pairwise Separated)
    {b b' : Box} (hb : b∈ps) (hb' : b'∈ps) (hne : b≠b') : Separated b b' := by
  induction ps with
  | nil => simp at hb
  | cons p ps ih =>
    rw [List.pairwise_cons] at hp
    rw [List.mem_cons] at hb hb'
    rcases hb with rfl | hb <;> rcases hb' with rfl | hb'
    · exact False.elim (hne rfl)
    · exact hp.1 _ hb'
    · exact separated_symm (hp.1 _ hb)
    · exact ih hp.2 hb hb'

-- Ordered adjacent gaps need not even be sorted for this existential lemma:
-- crossing the point between first and last endpoints guarantees a gap.
def lastFrom (a : Int) : List Int → Int
  | [] => a
  | b::bs => lastFrom b bs

def gapsFrom (a : Int) : List Int → List (Int×Int)
  | [] => []
  | b::bs => (a,b)::gapsFrom b bs

theorem gap_exists (a u : Int) (bs : List Int)
    (ha : 3*a<u) (hl : u<3*lastFrom a bs) (hn : u%3≠0) :
    ∃ g∈gapsFrom a bs, 3*g.1<u ∧ u<3*g.2 := by
  induction bs generalizing a with
  | nil => simp [lastFrom] at hl; omega
  | cons b bs ih =>
    by_cases hlt : u<3*b
    · exact ⟨(a,b),by simp [gapsFrom],ha,hlt⟩
    · have hgt : 3*b<u := by omega
      have hl' : u<3*lastFrom b bs := by simpa [lastFrom] using hl
      obtain ⟨g,hg,hlo,hhi⟩ := ih b hgt hl'
      exact ⟨g,by simp [gapsFrom,hg],hlo,hhi⟩

-- A grid cell in the three coordinates can be nonempty only if both
-- strict interval overlap inequalities hold for z=x+y.
def Possible (i j k : Int×Int) : Bool :=
  decide (i.1+j.1<k.2 ∧ k.1<i.2+j.2)

def Covers (b : Box) (i j k : Int×Int) : Bool :=
  decide (b.xl≤i.1 ∧ i.2≤b.xh ∧ b.yl≤j.1 ∧ j.2≤b.yh ∧ b.zl≤k.1 ∧ k.2≤b.zh)

def Good (ps : List Box) (is js ks : List (Int×Int)) : Bool :=
  is.all fun i => js.all fun j => ks.all fun k =>
    !Possible i j k || ps.any (fun b => Covers b i j k)

-- Generic logical bridge from a finite compressed-grid check to continuous
-- point coverage (scaled integer coordinates; not merely finite samples).
theorem covered_of_good {ps : List Box} {is js ks : List (Int×Int)}
    {i j k : Int×Int} {u v : Int} (hg : Good ps is js ks=true)
    (hi : i∈is) (hj : j∈js) (hk : k∈ks)
    (hx : 3*i.1<u ∧ u<3*i.2) (hy : 3*j.1<v ∧ v<3*j.2)
    (hz : 3*k.1<u+v ∧ u+v<3*k.2) : ∃ b∈ps, Inside b u v := by
  have hp : Possible i j k=true := by
    apply decide_eq_true
    constructor <;> omega
  unfold Good at hg
  have h1 := List.all_eq_true.mp hg i hi
  have h2 := List.all_eq_true.mp h1 j hj
  have h3 := List.all_eq_true.mp h2 k hk
  rw [hp] at h3
  simp only [Bool.not_true, Bool.false_or] at h3
  obtain ⟨b,hb,hcov⟩ := List.any_eq_true.mp h3
  have hcov' := of_decide_eq_true hcov
  change b.xl≤i.1 ∧ i.2≤b.xh ∧ b.yl≤j.1 ∧ j.2≤b.yh ∧ b.zl≤k.1 ∧ k.2≤b.zh at hcov'
  exact ⟨b,hb,by unfold Inside; omega⟩
def N : Int := 151900766617600
def K : Int := 4326345543565234227118080000
def boxes : List Box := [
  ⟨-113925574963200, 18987595827200, 37975191654400, 151900766617600, 37975191654400, 56962787481600⟩,
  ⟨-94937979136000, 22785114992640, 129115651624960, 151900766617600, 56962787481600, 151900766617600⟩,
  ⟨-31465158799360, 37975191654400, 75950383308800, 129115651624960, 97650492825600, 151900766617600⟩,
  ⟨-72152864143360, 21700109516800, 75950383308800, 129115651624960, 56962787481600, 97650492825600⟩,
  ⟨-18987595827200, 75950383308800, 37975191654400, 75950383308800, 56962787481600, 113925574963200⟩,
  ⟨37975191654400, 113925574963200, 37975191654400, 113925574963200, 113925574963200, 151900766617600⟩,
  ⟨-11392557496320, 0, -151900766617600, 49367749150720, -151900766617600, 37975191654400⟩,
  ⟨-151900766617600, -11392557496320, -140508209121280, 15395347968000, -151900766617600, -136505418649600⟩,
  ⟨-23790340654080, -11392557496320, -125112861153280, 61765532308480, -136505418649600, 37975191654400⟩,
  ⟨-151900766617600, -23790340654080, -112715077995520, 32280568320000, -136505418649600, -119620198297600⟩,
  ⟨-37516457721600, -23790340654080, -95829857643520, 75491649376000, -119620198297600, 37975191654400⟩,
  ⟨-151900766617600, -37516457721600, -82103740576000, 51192015114240, -119620198297600, -100708751503360⟩,
  ⟨-53114318025600, -37516457721600, -63192293781760, 91089509680000, -100708751503360, 37975191654400⟩,
  ⟨-151900766617600, -53114318025600, -47594433477760, 73089479823360, -100708751503360, -78811286794240⟩,
  ⟨-71636777136600, -53114318025600, -25696968768640, 109611968791000, -78811286794240, 37975191654400⟩,
  ⟨-151900766617600, -71636777136600, -7174509657640, 100040205619200, -78811286794240, -51860560998400⟩,
  ⟨-95715973980900, -71636777136600, 19776216138200, 133691165635300, -51860560998400, 37975191654400⟩,
  ⟨-151900766617600, -95715973980900, 43855412982500, 138541242470400, -51860560998400, -13359524147200⟩,
  ⟨-151900766617600, -95715973980900, 82356449833700, 151900766617600, -13359524147200, 37975191654400⟩,
  ⟨0, 151900766617600, -151900766617600, -137660069747200, -151900766617600, 14240696870400⟩,
  ⟨0, 12316278374400, -137660069747200, 37975191654400, -137660069747200, 50291470028800⟩,
  ⟨12316278374400, 151900766617600, -137660069747200, -122162840800000, -125343791372800, 29737925817600⟩,
  ⟨12316278374400, 25824454656000, -122162840800000, 37975191654400, -109846562425600, 63799646310400⟩,
  ⟨25824454656000, 151900766617600, -122162840800000, -105005194465600, -96338386144000, 46895572152000⟩,
  ⟨25824454656000, 40953612091392, -105005194465600, 37975191654400, -79180739809600, 78928803745792⟩,
  ⟨40953612091392, 151900766617600, -105005194465600, -85507869085600, -64051582374208, 66392897532000⟩,
  ⟨40953612091392, 58471583858688, -85507869085600, 37975191654400, -44554256994208, 96446775513088⟩,
  ⟨58471583858688, 151900766617600, -85507869085600, -62354795196850, -27036285226912, 89545971420750⟩,
  ⟨58471583858688, 80032164495360, -62354795196850, 37975191654400, -3883211338162, 118007356149760⟩,
  ⟨80032164495360, 151900766617600, -62354795196850, -32255799141475, 17677369298510, 119644967476125⟩,
  ⟨80032164495360, 110832993976320, -32255799141475, 37975191654400, 47776365353885, 148808185630720⟩,
  ⟨110832993976320, 151900766617600, -32255799141475, 37975191654400, 78577194834845, 151900766617600⟩
]
def xs : List Int := [-113925574963200, -95715973980900, -94937979136000, -72152864143360, -71636777136600, -53114318025600, -37516457721600, -31465158799360, -23790340654080, -18987595827200, -11392557496320, 0, 12316278374400, 18987595827200, 21700109516800, 22785114992640, 25824454656000, 37975191654400, 40953612091392, 58471583858688, 75950383308800, 80032164495360, 110832993976320, 113925574963200, 151900766617600]
def ys : List Int := [-140508209121280, -137660069747200, -125112861153280, -122162840800000, -112715077995520, -105005194465600, -95829857643520, -85507869085600, -82103740576000, -63192293781760, -62354795196850, -47594433477760, -32255799141475, -25696968768640, -7174509657640, 15395347968000, 19776216138200, 32280568320000, 37975191654400, 43855412982500, 49367749150720, 51192015114240, 61765532308480, 73089479823360, 75491649376000, 75950383308800, 82356449833700, 91089509680000, 100040205619200, 109611968791000, 113925574963200, 129115651624960, 133691165635300, 138541242470400, 151900766617600]
def zs : List Int := [-137660069747200, -136505418649600, -125343791372800, -119620198297600, -109846562425600, -100708751503360, -96338386144000, -79180739809600, -78811286794240, -64051582374208, -51860560998400, -44554256994208, -27036285226912, -13359524147200, -3883211338162, 14240696870400, 17677369298510, 29737925817600, 37975191654400, 46895572152000, 47776365353885, 50291470028800, 56962787481600, 63799646310400, 66392897532000, 78577194834845, 78928803745792, 89545971420750, 96446775513088, 97650492825600, 113925574963200, 118007356149760, 119644967476125, 148808185630720, 151900766617600]

-- Each of the 30,625 open coordinate triples is tested. For the
-- feasible ones the entire cell is contained in one tile, rather than
-- merely a sample point. This decision is checked by the kernel.
theorem grid_ok : Good boxes (gapsFrom (-N) xs) (gapsFrom (-N) ys) (gapsFrom (-N) zs) = true := by decide

theorem ends : lastFrom (-N) xs=N ∧ lastFrom (-N) ys=N ∧ lastFrom (-N) zs=N := by decide

theorem num_tiles : boxes.length=32 := by decide

theorem sep_ok : boxes.Pairwise Separated := by decide

theorem shape_ok : boxes.Pairwise (fun b b' => invariant b≠invariant b') := by decide

def Valid (b : Box) : Prop :=
  0<w b ∧ 0<h b ∧ 0≤c b ∧ c b≤w b ∧ c b≤h b ∧
  0≤d b ∧ d b≤w b ∧ d b≤h b ∧ 0<area b

def InHex (u v : Int) : Prop :=
  -3*N<u ∧ u<3*N ∧ -3*N<v ∧ v<3*N ∧ -3*N<u+v ∧ u+v<3*N

def Bounds (b : Box) : Prop :=
  -N≤b.xl ∧ b.xh≤N ∧ -N≤b.yl ∧ b.yh≤N ∧ -N≤b.zl ∧ b.zh≤N

instance (b : Box) : Decidable (Valid b) := by unfold Valid; infer_instance
instance (b : Box) : Decidable (Bounds b) := by unfold Bounds; infer_instance

theorem valid_ok : boxes.all (fun b => decide (Valid b ∧ Bounds b ∧ area b=K))=true := by decide

theorem every_tile {b : Box} (hb : b∈boxes) : Valid b ∧ Bounds b ∧ area b=K :=
  of_decide_eq_true (List.all_eq_true.mp valid_ok b hb)

theorem inside_hex {b : Box} (hb : b∈boxes) {u v : Int} (hp : Inside b u v) : InHex u v := by
  have H := (every_tile hb).2.1
  unfold Bounds at H
  unfold Inside at hp
  unfold InHex
  omega

-- For any centroid, none of x,y,z (all multiplied by 3) is divisible
-- by 3. This also covers any other scaled point satisfying that condition.
theorem cover {u v : Int} (hnx : u%3≠0) (hny : v%3≠0)
    (hnz : (u+v)%3≠0) (hp : InHex u v) :
    ∃ b∈boxes, Inside b u v ∧ ∀ b'∈boxes, Inside b' u v → b'=b := by
  rcases hp with ⟨hxl,hxh,hyl,hyh,hzl,hzh⟩
  obtain ⟨i,hi,hil,hih⟩ := gap_exists (-N) u xs (by omega) (by rw [ends.1]; exact hxh) hnx
  obtain ⟨j,hj,hjl,hjh⟩ := gap_exists (-N) v ys (by omega) (by rw [ends.2.1]; exact hyh) hny
  obtain ⟨k,hk,hkl,hkh⟩ := gap_exists (-N) (u+v) zs (by omega) (by rw [ends.2.2]; exact hzh) hnz
  obtain ⟨b,hb,hin⟩ := covered_of_good grid_ok hi hj hk ⟨hil,hih⟩ ⟨hjl,hjh⟩ ⟨hkl,hkh⟩
  refine ⟨b,hb,hin,?_⟩
  intro b' hb' hin'
  by_cases he : b'=b
  · exact he
  · exact False.elim (separated_disjoint (pairwise_separated_mem sep_ok hb' hb he) hin' hin)

-- Literal indexing of every elementary triangle in axial coordinates.
-- The two triangles in [i,i+1] x [j,j+1] have centroids (i+1/3,j+1/3)
-- and (i+2/3,j+2/3), respectively.
def centroid (i j : Int) (upper : Bool) : Int×Int :=
  if upper then (3*i+2,3*j+2) else (3*i+1,3*j+1)

theorem triangle_partition (i j : Int) (upper : Bool) :
    let p := centroid i j upper
    (InHex p.1 p.2 ↔ ∃ b∈boxes, Inside b p.1 p.2 ∧
       ∀ b'∈boxes, Inside b' p.1 p.2 → b'=b) := by
  dsimp
  constructor
  · intro hp
    apply cover <;> try exact hp
    · cases upper <;> simp [centroid] <;> omega
    · cases upper <;> simp [centroid] <;> omega
    · cases upper <;> simp [centroid] <;> omega
  · intro ⟨b,hb,hin,_⟩
    exact inside_hex hb hin

#print axioms grid_ok
#print axioms num_tiles
#print axioms sep_ok
#print axioms shape_ok
#print axioms every_tile
#print axioms cover
#print axioms triangle_partition
end Perfect32Agent90
