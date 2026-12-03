import Lean

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace FiveDivisible

abbrev Row := Nat × Nat

def lane1 : List Row := [
  (2, 1), (4, 4), (8, 6), (16, 10), (64, 50), (80, 66), (112, 82), (144, 130),
  (160, 2), (176, 34), (192, 98), (240, 18)]

def lane2 : List Row := [
  (3, 1), (6, 3), (9, 2), (12, 12), (18, 14), (24, 6), (27, 8), (36, 5),
  (48, 42), (54, 26), (72, 59), (81, 71), (108, 53), (111, 95), (117, 98), (125, 114),
  (133, 125), (135, 44), (139, 23), (149, 18), (180, 107), (193, 17), (194, 66)]

def lane3 : List Row := [
  (5, 3), (10, 5), (15, 6), (20, 10), (30, 19), (40, 14), (45, 11), (50, 27),
  (55, 52), (60, 2), (65, 7), (70, 47), (75, 44), (78, 76), (86, 80), (88, 61),
  (90, 67), (91, 69), (92, 60), (94, 46), (96, 20), (97, 32), (100, 64), (102, 82),
  (104, 102), (105, 92), (113, 34), (114, 106), (115, 89), (116, 84), (118, 26), (120, 99),
  (121, 40), (122, 57), (124, 100), (127, 114), (128, 121), (129, 22), (130, 42), (132, 124),
  (134, 132), (137, 59), (142, 142), (143, 16), (147, 74), (152, 29), (156, 131), (159, 120),
  (161, 136), (162, 112), (163, 4), (164, 12), (168, 24), (169, 71), (170, 41), (171, 9),
  (178, 31), (183, 39), (184, 87), (188, 1), (190, 17), (196, 104), (199, 97), (201, 91),
  (202, 37), (213, 86)]

def lane4 : List Row := [
  (7, 5), (14, 2), (21, 10), (28, 15), (35, 11), (42, 24), (51, 42), (53, 37),
  (56, 41), (57, 20), (58, 49), (59, 53), (61, 17), (62, 39), (63, 28), (66, 8),
  (67, 51), (68, 38), (71, 34), (73, 56), (74, 13), (76, 45), (77, 6), (79, 69),
  (82, 80), (83, 9), (84, 48), (85, 62), (87, 59), (89, 60), (93, 32), (95, 63),
  (98, 35), (99, 65), (101, 22), (103, 64), (106, 76), (107, 98), (109, 104), (110, 25),
  (119, 95), (123, 84), (126, 102), (131, 88), (138, 50), (140, 137), (141, 27), (145, 141),
  (146, 120), (148, 21), (150, 29), (151, 109), (153, 126), (154, 130), (155, 55), (157, 36),
  (158, 111), (165, 7), (166, 23), (167, 14), (172, 122), (173, 4), (174, 85), (177, 113),
  (179, 119), (181, 70), (185, 18), (187, 3), (198, 57), (203, 1), (207, 67), (214, 79)]

def lane5 : List Row := [
  (1, 1)]

def lanes : List (List Row) := [lane1, lane2, lane3, lane4, lane5]

def validRow (r : Row) : Bool :=
  decide (0 < r.1 ∧ 1 ≤ r.2 ∧ r.2 ≤ r.1 ∧ r.2 + r.1 ≤ 300)

def occupancy (rs : List Row) (x : Nat) : Nat :=
  rs.countP (fun r => decide (x % r.1 = r.2 % r.1))

theorem reducedConditions : ∀ rs ∈ lanes, ∀ r ∈ rs,
    0 < r.1 ∧ 1 ≤ r.2 ∧ r.2 ≤ r.1 ∧ r.2 + r.1 ≤ 300 := by
  have h : lanes.all (fun rs => rs.all validRow) = true := by decide
  intro rs hrs r hr
  have he := (List.all_eq_true.mp (List.all_eq_true.mp h rs hrs)) r hr
  exact of_decide_eq_true he

theorem distinctReducedModuli : (lanes.flatten.map Prod.fst).Nodup := by decide

theorem cover_of_check (rs : List Row)
    (h : (List.range' 1 300).all (fun x => decide (occupancy rs x = 1)) = true) :
    ∀ x : Nat, 1 ≤ x → x ≤ 300 → occupancy rs x = 1 := by
  intro x hx1 hx2
  apply of_decide_eq_true
  apply List.all_eq_true.mp h x
  rw [List.mem_range'_1]
  omega

theorem lane1Cover : ∀ x : Nat, 1 ≤ x → x ≤ 300 → occupancy lane1 x = 1 :=
  cover_of_check lane1 (by decide)

theorem lane2Cover : ∀ x : Nat, 1 ≤ x → x ≤ 300 → occupancy lane2 x = 1 :=
  cover_of_check lane2 (by decide)

theorem lane3Cover : ∀ x : Nat, 1 ≤ x → x ≤ 300 → occupancy lane3 x = 1 :=
  cover_of_check lane3 (by decide)

theorem lane4Cover : ∀ x : Nat, 1 ≤ x → x ≤ 300 → occupancy lane4 x = 1 :=
  cover_of_check lane4 (by decide)

theorem lane5Cover : ∀ x : Nat, 1 ≤ x → x ≤ 300 → occupancy lane5 x = 1 :=
  cover_of_check lane5 (by decide)

theorem everyLaneCover : ∀ rs ∈ lanes, ∀ x : Nat, 1 ≤ x → x ≤ 300 → occupancy rs x = 1 := by
  intro rs hrs
  simp only [lanes, List.mem_cons, List.not_mem_nil, or_false] at hrs
  rcases hrs with h | h | h | h | h
  · subst rs; exact lane1Cover
  · subst rs; exact lane2Cover
  · subst rs; exact lane3Cover
  · subst rs; exact lane4Cover
  · subst rs; exact lane5Cover

#print axioms reducedConditions
#print axioms distinctReducedModuli
#print axioms everyLaneCover
end FiveDivisible
