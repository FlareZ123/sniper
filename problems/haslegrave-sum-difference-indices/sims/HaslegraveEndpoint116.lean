import Init

/-
Lean 4.36.0-rc2 finite kernel certificate for the 116-vertex endpoint.
Only ordinary `decide` and kernel-checked proof terms are used.
The graph-to-grid lifting theorem is outside this finite certificate.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace HaslegraveEndpoint116

abbrev V4 := Int × Int × Int × Int

def add (a b : V4) : V4 :=
  (a.1 + b.1, a.2.1 + b.2.1, a.2.2.1 + b.2.2.1, a.2.2.2 + b.2.2.2)

def sub (a b : V4) : V4 :=
  (a.1 - b.1, a.2.1 - b.2.1, a.2.2.1 - b.2.2.1, a.2.2.2 - b.2.2.2)

def directions : List V4 := [
  (1, 0, 0, 0),
  (-1, 0, 0, 0),
  (0, 1, 0, 0),
  (0, -1, 0, 0),
  (0, 0, 1, 0),
  (0, 0, -1, 0),
  (0, 0, 0, 1),
  (0, 0, 0, -1)
]

def pairPoints : List V4 := [
  (-2, 0, 0, 0),
  (-1, -1, 0, 0),
  (-1, 0, -1, 0),
  (-1, 0, 0, -1),
  (-1, 0, 0, 1),
  (-1, 0, 1, 0),
  (-1, 1, 0, 0),
  (0, -2, 0, 0),
  (0, -1, -1, 0),
  (0, -1, 0, -1),
  (0, -1, 0, 1),
  (0, -1, 1, 0),
  (0, 0, -2, 0),
  (0, 0, -1, -1),
  (0, 0, -1, 1),
  (0, 0, 0, -2),
  (0, 0, 0, 0),
  (0, 0, 0, 2),
  (0, 0, 1, -1),
  (0, 0, 1, 1),
  (0, 0, 2, 0),
  (0, 1, -1, 0),
  (0, 1, 0, -1),
  (0, 1, 0, 1),
  (0, 1, 1, 0),
  (0, 2, 0, 0),
  (1, -1, 0, 0),
  (1, 0, -1, 0),
  (1, 0, 0, -1),
  (1, 0, 0, 1),
  (1, 0, 1, 0),
  (1, 1, 0, 0),
  (2, 0, 0, 0)
]

def oddPoints : List V4 := [
  (-3, 0, 0, 0),
  (-2, -1, 0, 0),
  (-2, 0, -1, 0),
  (-2, 0, 0, -1),
  (-2, 0, 0, 1),
  (-2, 0, 1, 0),
  (-2, 1, 0, 0),
  (-1, -2, 0, 0),
  (-1, -1, -1, 0),
  (-1, -1, 0, -1),
  (-1, -1, 0, 1),
  (-1, -1, 1, 0),
  (-1, 0, -2, 0),
  (-1, 0, -1, -1),
  (-1, 0, -1, 1),
  (-1, 0, 0, -2),
  (-1, 0, 0, 0),
  (-1, 0, 0, 2),
  (-1, 0, 1, -1),
  (-1, 0, 1, 1),
  (-1, 0, 2, 0),
  (-1, 1, -1, 0),
  (-1, 1, 0, -1),
  (-1, 1, 0, 1),
  (-1, 1, 1, 0),
  (-1, 2, 0, 0),
  (0, -3, 0, 0),
  (0, -2, -1, 0),
  (0, -2, 0, -1),
  (0, -2, 0, 1),
  (0, -2, 1, 0),
  (0, -1, -2, 0),
  (0, -1, -1, -1),
  (0, -1, -1, 1),
  (0, -1, 0, -2),
  (0, -1, 0, 0),
  (0, -1, 0, 2),
  (0, -1, 1, -1),
  (0, -1, 1, 1),
  (0, -1, 2, 0),
  (0, 0, -3, 0),
  (0, 0, -2, -1),
  (0, 0, -2, 1),
  (0, 0, -1, -2),
  (0, 0, -1, 0),
  (0, 0, -1, 2),
  (0, 0, 0, -3),
  (0, 0, 0, -1),
  (0, 0, 0, 1),
  (0, 0, 0, 3),
  (0, 0, 1, -2),
  (0, 0, 1, 0),
  (0, 0, 1, 2),
  (0, 0, 2, -1),
  (0, 0, 2, 1),
  (0, 0, 3, 0),
  (0, 1, -2, 0),
  (0, 1, -1, -1),
  (0, 1, -1, 1),
  (0, 1, 0, -2),
  (0, 1, 0, 0),
  (0, 1, 0, 2),
  (0, 1, 1, -1),
  (0, 1, 1, 1),
  (0, 1, 2, 0),
  (0, 2, -1, 0),
  (0, 2, 0, -1),
  (0, 2, 0, 1),
  (0, 2, 1, 0),
  (0, 3, 0, 0),
  (1, -2, 0, 0),
  (1, -1, -1, 0),
  (1, -1, 0, -1),
  (1, -1, 0, 1),
  (1, -1, 1, 0),
  (1, 0, -2, 0),
  (1, 0, -1, -1),
  (1, 0, -1, 1),
  (1, 0, 0, -2),
  (1, 0, 0, 0),
  (1, 0, 0, 2),
  (1, 0, 1, -1),
  (1, 0, 1, 1),
  (1, 0, 2, 0),
  (1, 1, -1, 0),
  (1, 1, 0, -1),
  (1, 1, 0, 1),
  (1, 1, 1, 0),
  (1, 2, 0, 0),
  (2, -1, 0, 0),
  (2, 0, -1, 0),
  (2, 0, 0, -1),
  (2, 0, 0, 1),
  (2, 0, 1, 0),
  (2, 1, 0, 0),
  (3, 0, 0, 0)
]

def direction (i : Nat) : V4 := directions.getD i (0, 0, 0, 0)

def roots (mask : Nat) : List V4 :=
  ((List.range 8).filter (fun i => mask.testBit i)).map direction

-- Actual two-step reachability from a selected first step, with every
-- occupied first-layer vertex removed. The catalogues are checked below.
def freeHost (mask : Nat) : List V4 :=
  let rs := roots mask
  oddPoints.filter (fun p => !(rs.contains p) &&
    rs.any (fun a => pairPoints.contains (sub p a)))

theorem directions_distinct : directions.Pairwise (· ≠ ·) := by decide
theorem pair_catalogue_size : pairPoints.length = 33 := by decide
theorem odd_catalogue_size : oddPoints.length = 96 := by decide
theorem odd_catalogue_distinct : oddPoints.Pairwise (· ≠ ·) := by decide

theorem two_step_catalogue_complete : ∀ a b : Fin 8,
    pairPoints.contains (add (direction a.val) (direction b.val)) = true := by decide

theorem three_step_catalogue_complete : ∀ a b c : Fin 8,
    oddPoints.contains (add (add (direction a.val) (direction b.val))
      (direction c.val)) = true := by decide

theorem walk_remainder_in_pair_catalogue : ∀ a b c : Fin 8,
    pairPoints.contains (sub
      (add (add (direction a.val) (direction b.val)) (direction c.val))
      (direction a.val)) = true := by decide

-- This quantifies over all 256 masks, not a selected list of representatives.
theorem every_five_direction_host_has_at_most_84 : ∀ mask : Fin 256,
    (roots mask.val).length = 5 → (freeHost mask.val).length ≤ 84 := by decide

theorem masked_root_directions_are_distinct : ∀ mask : Fin 256,
    (roots mask.val).Pairwise (· ≠ ·) := by decide

theorem exactly_56_five_direction_masks :
    ((List.range 256).filter (fun mask => (roots mask).length == 5)).length = 56 := by decide

def walk (a b c : Fin 8) : V4 :=
  add (add (direction a.val) (direction b.val)) (direction c.val)

theorem free_walk_is_in_host (mask : Nat) (a b c : Fin 8)
    (ha : direction a.val ∈ roots mask)
    (hfree : walk a b c ∉ roots mask) :
    walk a b c ∈ freeHost mask := by
  have hcat : walk a b c ∈ oddPoints :=
    List.contains_iff_mem.mp (three_step_catalogue_complete a b c)
  have hrem : pairPoints.contains (sub (walk a b c) (direction a.val)) = true :=
    walk_remainder_in_pair_catalogue a b c
  have hnot : (roots mask).contains (walk a b c) = false := by
    cases h : (roots mask).contains (walk a b c) with
    | false => rfl
    | true => exact False.elim (hfree (List.contains_iff_mem.mp h))
  have hreach : (roots mask).any
      (fun p => pairPoints.contains (sub (walk a b c) p)) = true :=
    List.any_eq_true.mpr ⟨direction a.val, ha, hrem⟩
  change walk a b c ∈ oddPoints.filter (fun p =>
    !((roots mask).contains p) &&
    (roots mask).any (fun a => pairPoints.contains (sub p a)))
  apply List.mem_filter.mpr
  refine ⟨hcat, ?_⟩
  rw [hnot, hreach]
  rfl

theorem distinct_free_three_step_endpoints_at_most_84
    (mask : Fin 256) (hmask : (roots mask.val).length = 5)
    (endpoints : List V4) (hdistinct : endpoints.Nodup)
    (hwalk : ∀ p, p ∈ endpoints → ∃ a b c : Fin 8,
      direction a.val ∈ roots mask.val ∧ p = walk a b c ∧ p ∉ roots mask.val) :
    endpoints.length ≤ 84 := by
  have hsub : endpoints ⊆ freeHost mask.val := by
    intro p hp
    rcases hwalk p hp with ⟨a, b, c, ha, heq, hfree⟩
    subst p
    exact free_walk_is_in_host mask.val a b c ha hfree
  exact Nat.le_trans (List.Nodup.length_le_of_subset hdistinct hsub)
    (every_five_direction_host_has_at_most_84 mask hmask)

theorem no_85_distinct_free_three_step_endpoints
    (mask : Fin 256) (hmask : (roots mask.val).length = 5)
    (endpoints : List V4) (hdistinct : endpoints.Nodup)
    (hwalk : ∀ p, p ∈ endpoints → ∃ a b c : Fin 8,
      direction a.val ∈ roots mask.val ∧ p = walk a b c ∧ p ∉ roots mask.val)
    (hsize : endpoints.length = 85) : False := by
  have bound := distinct_free_three_step_endpoints_at_most_84
    mask hmask endpoints hdistinct hwalk
  have impossible : ¬ (85 : Nat) ≤ 84 := by decide
  rw [hsize] at bound
  exact impossible bound


def sumLabels : List Int := [
  3125,
  -3125,
  -3124,
  -3120,
  -3100,
  -3000,
  3126,
  3130,
  3150,
  3250,
  3750,
  3124,
  3129,
  3149,
  3249,
  3749,
  3120,
  3121,
  3145,
  3245,
  3745,
  3100,
  3101,
  3105,
  3225,
  3725,
  3000,
  3001,
  3005,
  3025,
  3625,
  -3123,
  -2499,
  -3115,
  -2495,
  -3075,
  -2475,
  -2875,
  -2375,
  -3119,
  -3095,
  -2975,
  -2999,
  -3099,
  -2995,
  -3126,
  -2501,
  -3116,
  -2496,
  -3076,
  -2476,
  -2876,
  -2376,
  -3096,
  -2976,
  -3001,
  -3121,
  -2996,
  -3101,
  -3130,
  -2505,
  -3128,
  -2504,
  -3080,
  -2480,
  -2880,
  -2380,
  -2980,
  -3005,
  -3129,
  -3104,
  -3105,
  -3004,
  -3150,
  -2525,
  -3148,
  -2524,
  -3140,
  -2520,
  -2900,
  -2400,
  -3025,
  -3149,
  -3144,
  -3020,
  -3024,
  -3145,
  -3250,
  -2625,
  -3248,
  -2624,
  -3240,
  -2620,
  -3200,
  -2600,
  -3249,
  -3244,
  -3220,
  -3225,
  -3245,
  -3224,
  -3750,
  -3748,
  -3740,
  -3700,
  -3500,
  -3749,
  -3745,
  -3744,
  -3724,
  -3720,
  -3620,
  -3725,
  -3600,
  -3625,
  -3624
]

def differenceLabels : List Int := [
  6250,
  6251,
  6249,
  6241,
  6201,
  6001,
  6252,
  6260,
  6300,
  6500,
  7500,
  6248,
  6258,
  6298,
  6498,
  7498,
  6240,
  6242,
  6290,
  6490,
  7490,
  6200,
  6202,
  6210,
  6450,
  7450,
  6000,
  6002,
  6010,
  6050,
  7250,
  6247,
  4999,
  6231,
  4991,
  6151,
  4951,
  5751,
  4751,
  6239,
  6191,
  5951,
  5999,
  6199,
  5991,
  6253,
  5003,
  6233,
  4993,
  6153,
  4953,
  5753,
  4753,
  6193,
  5953,
  6003,
  6243,
  5993,
  6203,
  6261,
  5011,
  6257,
  5009,
  6161,
  4961,
  5761,
  4761,
  5961,
  6011,
  6259,
  6209,
  6211,
  6009,
  6301,
  5051,
  6297,
  5049,
  6281,
  5041,
  5801,
  4801,
  6051,
  6299,
  6289,
  6041,
  6049,
  6291,
  6501,
  5251,
  6497,
  5249,
  6481,
  5241,
  6401,
  5201,
  6499,
  6489,
  6441,
  6451,
  6491,
  6449,
  7501,
  7497,
  7481,
  7401,
  7001,
  7499,
  7491,
  7489,
  7449,
  7441,
  7241,
  7451,
  7201,
  7251,
  7249
]

def edges : List (Nat × Nat) := [
  (0, 1),
  (0, 2),
  (0, 3),
  (0, 4),
  (0, 5),
  (1, 6),
  (1, 7),
  (1, 8),
  (1, 9),
  (1, 10),
  (2, 11),
  (2, 12),
  (2, 13),
  (2, 14),
  (2, 15),
  (3, 16),
  (3, 17),
  (3, 18),
  (3, 19),
  (3, 20),
  (4, 21),
  (4, 22),
  (4, 23),
  (4, 24),
  (4, 25),
  (5, 26),
  (5, 27),
  (5, 28),
  (5, 29),
  (5, 30),
  (11, 31),
  (11, 32),
  (16, 33),
  (16, 34),
  (21, 35),
  (21, 36),
  (26, 37),
  (26, 38),
  (16, 39),
  (21, 40),
  (26, 41),
  (11, 42),
  (11, 43),
  (16, 44),
  (6, 45),
  (6, 46),
  (17, 47),
  (17, 48),
  (22, 49),
  (22, 50),
  (27, 51),
  (27, 52),
  (22, 53),
  (27, 54),
  (6, 55),
  (17, 56),
  (17, 57),
  (22, 58),
  (7, 59),
  (7, 60),
  (12, 61),
  (12, 62),
  (23, 63),
  (23, 64),
  (28, 65),
  (28, 66),
  (28, 67),
  (7, 68),
  (12, 69),
  (23, 70),
  (23, 71),
  (28, 72),
  (8, 73),
  (8, 74),
  (13, 75),
  (13, 76),
  (18, 77),
  (18, 78),
  (29, 79),
  (29, 80),
  (8, 81),
  (13, 82),
  (18, 83),
  (29, 84),
  (29, 85),
  (8, 86),
  (9, 87),
  (9, 88),
  (14, 89),
  (14, 90),
  (19, 91),
  (19, 92),
  (24, 93),
  (24, 94),
  (14, 95),
  (19, 96),
  (24, 97),
  (9, 98),
  (9, 99),
  (14, 100),
  (10, 101),
  (15, 102),
  (20, 103),
  (25, 104),
  (30, 105),
  (15, 106),
  (20, 107),
  (20, 108),
  (25, 109),
  (25, 110),
  (30, 111),
  (10, 112),
  (30, 113),
  (10, 114),
  (15, 115)
]

def sumPalette : List Int := [
  0,
  1,
  5,
  25,
  125,
  625
]

def differencePalette : List Nat := [
  1,
  9,
  49,
  249,
  1249
]

def sumAt (v : Nat) : Int := sumLabels.getD v 0
def differenceAt (v : Nat) : Int := differenceLabels.getD v 0
def edgeSums : List Int := edges.map (fun (u, v) => sumAt u + sumAt v)
def edgeDifferences : List Nat :=
  edges.map (fun (u, v) => (differenceAt u - differenceAt v).natAbs)
def degree (v : Nat) : Nat :=
  (edges.filter (fun (a, b) => a == v || b == v)).length
def layers : List Nat :=
  [0] ++ List.replicate 5 1 ++ List.replicate 25 2 ++ List.replicate 85 3

theorem label_lengths : sumLabels.length = 116 ∧ differenceLabels.length = 116 := by decide
theorem sum_labels_injective : sumLabels.Pairwise (· ≠ ·) := by decide
theorem difference_labels_injective : differenceLabels.Pairwise (· ≠ ·) := by decide

theorem exact_six_sum_palette :
    edgeSums.all (fun x => sumPalette.contains x) = true ∧
    sumPalette.all (fun x => edgeSums.contains x) = true ∧
    sumPalette.Pairwise (· ≠ ·) ∧ sumPalette.length = 6 := by decide

theorem exact_five_difference_palette :
    edgeDifferences.all (fun x => differencePalette.contains x) = true ∧
    differencePalette.all (fun x => edgeDifferences.contains x) = true ∧
    differencePalette.Pairwise (· ≠ ·) ∧ differencePalette.length = 5 := by decide

-- Each nonroot vertex has one parent with a smaller index; this data property
-- is a direct finite rooted-tree certificate, not a negative search result.
theorem rooted_tree_parent_data :
    edges.length = 115 ∧
    edges.map Prod.snd = List.range' 1 115 ∧
    edges.all (fun (u, v) => decide (u < v ∧ v < 116)) = true := by decide

theorem root_has_five_neighbors : degree 0 = 5 := by decide
theorem maximum_degree_six : (∀ v : Fin 116, degree v.val ≤ 6) ∧ degree 1 = 6 := by decide

theorem exact_layer_data :
    layers.length = 116 ∧
    (layers.filter (fun level => level == 3)).length = 85 ∧
    edges.all (fun (u, v) => layers.getD v 0 == layers.getD u 0 + 1) = true := by decide

theorem finite_endpoint_certificate :
    sumLabels.length = 116 ∧ differenceLabels.length = 116 ∧
    sumLabels.Pairwise (· ≠ ·) ∧ differenceLabels.Pairwise (· ≠ ·) ∧
    degree 0 = 5 ∧ degree 1 = 6 ∧
    (layers.filter (fun level => level == 3)).length = 85 := by
  exact ⟨label_lengths.1, label_lengths.2, sum_labels_injective,
    difference_labels_injective, root_has_five_neighbors,
    maximum_degree_six.2, exact_layer_data.2.1⟩

#print axioms every_five_direction_host_has_at_most_84
#print axioms distinct_free_three_step_endpoints_at_most_84
#print axioms no_85_distinct_free_three_step_endpoints
#print axioms exactly_56_five_direction_masks
#print axioms three_step_catalogue_complete
#print axioms walk_remainder_in_pair_catalogue
#print axioms exact_six_sum_palette
#print axioms exact_five_difference_palette
#print axioms rooted_tree_parent_data
#print axioms exact_layer_data
#print axioms finite_endpoint_certificate

end HaslegraveEndpoint116
