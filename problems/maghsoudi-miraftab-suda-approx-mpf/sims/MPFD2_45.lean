import Std.Tactic.BVDecide
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace MPFD2_45

theorem no_order_2 (a b c : BitVec 1) :
  (((b &&& c) == (0 : BitVec 1)) &&
    ((1 : BitVec 4) <= ((if a.getLsbD 0 then (1 : BitVec 4) else 0))) &&
    ((1 : BitVec 4) <= ((if a.getLsbD 0 then (1 : BitVec 4) else 0))) &&
    (((0 : BitVec 4)) != (if a.getLsbD 0 then (1 : BitVec 4) else 0)) &&
    (((0 : BitVec 4)) == (if a.getLsbD 0 then (1 : BitVec 4) else 0))) = false := by
  bv_decide

#print axioms no_order_2

theorem no_order_3 (a b c : BitVec 3) :
  (((b &&& c) == (0 : BitVec 3)) &&
    ((1 : BitVec 4) <= ((if a.getLsbD 0 then (1 : BitVec 4) else 0) + (if a.getLsbD 1 then (1 : BitVec 4) else 0))) &&
    ((1 : BitVec 4) <= ((if a.getLsbD 0 then (1 : BitVec 4) else 0) + (if a.getLsbD 2 then (1 : BitVec 4) else 0))) &&
    ((1 : BitVec 4) <= ((if a.getLsbD 1 then (1 : BitVec 4) else 0) + (if a.getLsbD 2 then (1 : BitVec 4) else 0))) &&
    (((if b.getLsbD 1 && c.getLsbD 2 then (1 : BitVec 4) else 0)) != (if a.getLsbD 0 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 0 && c.getLsbD 2 then (1 : BitVec 4) else 0)) == (if a.getLsbD 1 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 2 && c.getLsbD 1 then (1 : BitVec 4) else 0)) == (if a.getLsbD 0 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 0 && c.getLsbD 1 then (1 : BitVec 4) else 0)) == (if a.getLsbD 2 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 2 && c.getLsbD 0 then (1 : BitVec 4) else 0)) == (if a.getLsbD 1 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 1 && c.getLsbD 0 then (1 : BitVec 4) else 0)) == (if a.getLsbD 2 then (1 : BitVec 4) else 0))) = false := by
  bv_decide

#print axioms no_order_3

theorem no_order_4 (a b c : BitVec 6) :
  (((b &&& c) == (0 : BitVec 6)) &&
    ((1 : BitVec 4) <= ((if a.getLsbD 0 then (1 : BitVec 4) else 0) + (if a.getLsbD 1 then (1 : BitVec 4) else 0) + (if a.getLsbD 2 then (1 : BitVec 4) else 0))) &&
    ((1 : BitVec 4) <= ((if a.getLsbD 0 then (1 : BitVec 4) else 0) + (if a.getLsbD 3 then (1 : BitVec 4) else 0) + (if a.getLsbD 4 then (1 : BitVec 4) else 0))) &&
    ((1 : BitVec 4) <= ((if a.getLsbD 1 then (1 : BitVec 4) else 0) + (if a.getLsbD 3 then (1 : BitVec 4) else 0) + (if a.getLsbD 5 then (1 : BitVec 4) else 0))) &&
    ((1 : BitVec 4) <= ((if a.getLsbD 2 then (1 : BitVec 4) else 0) + (if a.getLsbD 4 then (1 : BitVec 4) else 0) + (if a.getLsbD 5 then (1 : BitVec 4) else 0))) &&
    (((if b.getLsbD 1 && c.getLsbD 3 then (1 : BitVec 4) else 0) + (if b.getLsbD 2 && c.getLsbD 4 then (1 : BitVec 4) else 0)) != (if a.getLsbD 0 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 0 && c.getLsbD 3 then (1 : BitVec 4) else 0) + (if b.getLsbD 2 && c.getLsbD 5 then (1 : BitVec 4) else 0)) == (if a.getLsbD 1 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 0 && c.getLsbD 4 then (1 : BitVec 4) else 0) + (if b.getLsbD 1 && c.getLsbD 5 then (1 : BitVec 4) else 0)) == (if a.getLsbD 2 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 3 && c.getLsbD 1 then (1 : BitVec 4) else 0) + (if b.getLsbD 4 && c.getLsbD 2 then (1 : BitVec 4) else 0)) == (if a.getLsbD 0 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 0 && c.getLsbD 1 then (1 : BitVec 4) else 0) + (if b.getLsbD 4 && c.getLsbD 5 then (1 : BitVec 4) else 0)) == (if a.getLsbD 3 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 0 && c.getLsbD 2 then (1 : BitVec 4) else 0) + (if b.getLsbD 3 && c.getLsbD 5 then (1 : BitVec 4) else 0)) == (if a.getLsbD 4 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 3 && c.getLsbD 0 then (1 : BitVec 4) else 0) + (if b.getLsbD 5 && c.getLsbD 2 then (1 : BitVec 4) else 0)) == (if a.getLsbD 1 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 1 && c.getLsbD 0 then (1 : BitVec 4) else 0) + (if b.getLsbD 5 && c.getLsbD 4 then (1 : BitVec 4) else 0)) == (if a.getLsbD 3 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 1 && c.getLsbD 2 then (1 : BitVec 4) else 0) + (if b.getLsbD 3 && c.getLsbD 4 then (1 : BitVec 4) else 0)) == (if a.getLsbD 5 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 4 && c.getLsbD 0 then (1 : BitVec 4) else 0) + (if b.getLsbD 5 && c.getLsbD 1 then (1 : BitVec 4) else 0)) == (if a.getLsbD 2 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 2 && c.getLsbD 0 then (1 : BitVec 4) else 0) + (if b.getLsbD 5 && c.getLsbD 3 then (1 : BitVec 4) else 0)) == (if a.getLsbD 4 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 2 && c.getLsbD 1 then (1 : BitVec 4) else 0) + (if b.getLsbD 4 && c.getLsbD 3 then (1 : BitVec 4) else 0)) == (if a.getLsbD 5 then (1 : BitVec 4) else 0))) = false := by
  bv_decide

#print axioms no_order_4

theorem no_order_5 (a b c : BitVec 10) :
  (((b &&& c) == (0 : BitVec 10)) &&
    ((2 : BitVec 4) <= ((if a.getLsbD 0 then (1 : BitVec 4) else 0) + (if a.getLsbD 1 then (1 : BitVec 4) else 0) + (if a.getLsbD 2 then (1 : BitVec 4) else 0) + (if a.getLsbD 3 then (1 : BitVec 4) else 0))) &&
    ((2 : BitVec 4) <= ((if a.getLsbD 0 then (1 : BitVec 4) else 0) + (if a.getLsbD 4 then (1 : BitVec 4) else 0) + (if a.getLsbD 5 then (1 : BitVec 4) else 0) + (if a.getLsbD 6 then (1 : BitVec 4) else 0))) &&
    ((2 : BitVec 4) <= ((if a.getLsbD 1 then (1 : BitVec 4) else 0) + (if a.getLsbD 4 then (1 : BitVec 4) else 0) + (if a.getLsbD 7 then (1 : BitVec 4) else 0) + (if a.getLsbD 8 then (1 : BitVec 4) else 0))) &&
    ((2 : BitVec 4) <= ((if a.getLsbD 2 then (1 : BitVec 4) else 0) + (if a.getLsbD 5 then (1 : BitVec 4) else 0) + (if a.getLsbD 7 then (1 : BitVec 4) else 0) + (if a.getLsbD 9 then (1 : BitVec 4) else 0))) &&
    ((2 : BitVec 4) <= ((if a.getLsbD 3 then (1 : BitVec 4) else 0) + (if a.getLsbD 6 then (1 : BitVec 4) else 0) + (if a.getLsbD 8 then (1 : BitVec 4) else 0) + (if a.getLsbD 9 then (1 : BitVec 4) else 0))) &&
    (((if b.getLsbD 1 && c.getLsbD 4 then (1 : BitVec 4) else 0) + (if b.getLsbD 2 && c.getLsbD 5 then (1 : BitVec 4) else 0) + (if b.getLsbD 3 && c.getLsbD 6 then (1 : BitVec 4) else 0)) != (if a.getLsbD 0 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 0 && c.getLsbD 4 then (1 : BitVec 4) else 0) + (if b.getLsbD 2 && c.getLsbD 7 then (1 : BitVec 4) else 0) + (if b.getLsbD 3 && c.getLsbD 8 then (1 : BitVec 4) else 0)) == (if a.getLsbD 1 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 0 && c.getLsbD 5 then (1 : BitVec 4) else 0) + (if b.getLsbD 1 && c.getLsbD 7 then (1 : BitVec 4) else 0) + (if b.getLsbD 3 && c.getLsbD 9 then (1 : BitVec 4) else 0)) == (if a.getLsbD 2 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 0 && c.getLsbD 6 then (1 : BitVec 4) else 0) + (if b.getLsbD 1 && c.getLsbD 8 then (1 : BitVec 4) else 0) + (if b.getLsbD 2 && c.getLsbD 9 then (1 : BitVec 4) else 0)) == (if a.getLsbD 3 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 4 && c.getLsbD 1 then (1 : BitVec 4) else 0) + (if b.getLsbD 5 && c.getLsbD 2 then (1 : BitVec 4) else 0) + (if b.getLsbD 6 && c.getLsbD 3 then (1 : BitVec 4) else 0)) == (if a.getLsbD 0 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 0 && c.getLsbD 1 then (1 : BitVec 4) else 0) + (if b.getLsbD 5 && c.getLsbD 7 then (1 : BitVec 4) else 0) + (if b.getLsbD 6 && c.getLsbD 8 then (1 : BitVec 4) else 0)) == (if a.getLsbD 4 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 0 && c.getLsbD 2 then (1 : BitVec 4) else 0) + (if b.getLsbD 4 && c.getLsbD 7 then (1 : BitVec 4) else 0) + (if b.getLsbD 6 && c.getLsbD 9 then (1 : BitVec 4) else 0)) == (if a.getLsbD 5 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 0 && c.getLsbD 3 then (1 : BitVec 4) else 0) + (if b.getLsbD 4 && c.getLsbD 8 then (1 : BitVec 4) else 0) + (if b.getLsbD 5 && c.getLsbD 9 then (1 : BitVec 4) else 0)) == (if a.getLsbD 6 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 4 && c.getLsbD 0 then (1 : BitVec 4) else 0) + (if b.getLsbD 7 && c.getLsbD 2 then (1 : BitVec 4) else 0) + (if b.getLsbD 8 && c.getLsbD 3 then (1 : BitVec 4) else 0)) == (if a.getLsbD 1 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 1 && c.getLsbD 0 then (1 : BitVec 4) else 0) + (if b.getLsbD 7 && c.getLsbD 5 then (1 : BitVec 4) else 0) + (if b.getLsbD 8 && c.getLsbD 6 then (1 : BitVec 4) else 0)) == (if a.getLsbD 4 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 1 && c.getLsbD 2 then (1 : BitVec 4) else 0) + (if b.getLsbD 4 && c.getLsbD 5 then (1 : BitVec 4) else 0) + (if b.getLsbD 8 && c.getLsbD 9 then (1 : BitVec 4) else 0)) == (if a.getLsbD 7 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 1 && c.getLsbD 3 then (1 : BitVec 4) else 0) + (if b.getLsbD 4 && c.getLsbD 6 then (1 : BitVec 4) else 0) + (if b.getLsbD 7 && c.getLsbD 9 then (1 : BitVec 4) else 0)) == (if a.getLsbD 8 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 5 && c.getLsbD 0 then (1 : BitVec 4) else 0) + (if b.getLsbD 7 && c.getLsbD 1 then (1 : BitVec 4) else 0) + (if b.getLsbD 9 && c.getLsbD 3 then (1 : BitVec 4) else 0)) == (if a.getLsbD 2 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 2 && c.getLsbD 0 then (1 : BitVec 4) else 0) + (if b.getLsbD 7 && c.getLsbD 4 then (1 : BitVec 4) else 0) + (if b.getLsbD 9 && c.getLsbD 6 then (1 : BitVec 4) else 0)) == (if a.getLsbD 5 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 2 && c.getLsbD 1 then (1 : BitVec 4) else 0) + (if b.getLsbD 5 && c.getLsbD 4 then (1 : BitVec 4) else 0) + (if b.getLsbD 9 && c.getLsbD 8 then (1 : BitVec 4) else 0)) == (if a.getLsbD 7 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 2 && c.getLsbD 3 then (1 : BitVec 4) else 0) + (if b.getLsbD 5 && c.getLsbD 6 then (1 : BitVec 4) else 0) + (if b.getLsbD 7 && c.getLsbD 8 then (1 : BitVec 4) else 0)) == (if a.getLsbD 9 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 6 && c.getLsbD 0 then (1 : BitVec 4) else 0) + (if b.getLsbD 8 && c.getLsbD 1 then (1 : BitVec 4) else 0) + (if b.getLsbD 9 && c.getLsbD 2 then (1 : BitVec 4) else 0)) == (if a.getLsbD 3 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 3 && c.getLsbD 0 then (1 : BitVec 4) else 0) + (if b.getLsbD 8 && c.getLsbD 4 then (1 : BitVec 4) else 0) + (if b.getLsbD 9 && c.getLsbD 5 then (1 : BitVec 4) else 0)) == (if a.getLsbD 6 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 3 && c.getLsbD 1 then (1 : BitVec 4) else 0) + (if b.getLsbD 6 && c.getLsbD 4 then (1 : BitVec 4) else 0) + (if b.getLsbD 9 && c.getLsbD 7 then (1 : BitVec 4) else 0)) == (if a.getLsbD 8 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 3 && c.getLsbD 2 then (1 : BitVec 4) else 0) + (if b.getLsbD 6 && c.getLsbD 5 then (1 : BitVec 4) else 0) + (if b.getLsbD 8 && c.getLsbD 7 then (1 : BitVec 4) else 0)) == (if a.getLsbD 9 then (1 : BitVec 4) else 0))) = false := by
  bv_decide

#print axioms no_order_5

theorem no_order_6 (a b c : BitVec 15) :
  (((b &&& c) == (0 : BitVec 15)) &&
    ((3 : BitVec 4) <= ((if a.getLsbD 0 then (1 : BitVec 4) else 0) + (if a.getLsbD 1 then (1 : BitVec 4) else 0) + (if a.getLsbD 2 then (1 : BitVec 4) else 0) + (if a.getLsbD 3 then (1 : BitVec 4) else 0) + (if a.getLsbD 4 then (1 : BitVec 4) else 0))) &&
    ((3 : BitVec 4) <= ((if a.getLsbD 0 then (1 : BitVec 4) else 0) + (if a.getLsbD 5 then (1 : BitVec 4) else 0) + (if a.getLsbD 6 then (1 : BitVec 4) else 0) + (if a.getLsbD 7 then (1 : BitVec 4) else 0) + (if a.getLsbD 8 then (1 : BitVec 4) else 0))) &&
    ((3 : BitVec 4) <= ((if a.getLsbD 1 then (1 : BitVec 4) else 0) + (if a.getLsbD 5 then (1 : BitVec 4) else 0) + (if a.getLsbD 9 then (1 : BitVec 4) else 0) + (if a.getLsbD 10 then (1 : BitVec 4) else 0) + (if a.getLsbD 11 then (1 : BitVec 4) else 0))) &&
    ((3 : BitVec 4) <= ((if a.getLsbD 2 then (1 : BitVec 4) else 0) + (if a.getLsbD 6 then (1 : BitVec 4) else 0) + (if a.getLsbD 9 then (1 : BitVec 4) else 0) + (if a.getLsbD 12 then (1 : BitVec 4) else 0) + (if a.getLsbD 13 then (1 : BitVec 4) else 0))) &&
    ((3 : BitVec 4) <= ((if a.getLsbD 3 then (1 : BitVec 4) else 0) + (if a.getLsbD 7 then (1 : BitVec 4) else 0) + (if a.getLsbD 10 then (1 : BitVec 4) else 0) + (if a.getLsbD 12 then (1 : BitVec 4) else 0) + (if a.getLsbD 14 then (1 : BitVec 4) else 0))) &&
    ((3 : BitVec 4) <= ((if a.getLsbD 4 then (1 : BitVec 4) else 0) + (if a.getLsbD 8 then (1 : BitVec 4) else 0) + (if a.getLsbD 11 then (1 : BitVec 4) else 0) + (if a.getLsbD 13 then (1 : BitVec 4) else 0) + (if a.getLsbD 14 then (1 : BitVec 4) else 0))) &&
    (((if b.getLsbD 1 && c.getLsbD 5 then (1 : BitVec 4) else 0) + (if b.getLsbD 2 && c.getLsbD 6 then (1 : BitVec 4) else 0) + (if b.getLsbD 3 && c.getLsbD 7 then (1 : BitVec 4) else 0) + (if b.getLsbD 4 && c.getLsbD 8 then (1 : BitVec 4) else 0)) != (if a.getLsbD 0 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 0 && c.getLsbD 5 then (1 : BitVec 4) else 0) + (if b.getLsbD 2 && c.getLsbD 9 then (1 : BitVec 4) else 0) + (if b.getLsbD 3 && c.getLsbD 10 then (1 : BitVec 4) else 0) + (if b.getLsbD 4 && c.getLsbD 11 then (1 : BitVec 4) else 0)) == (if a.getLsbD 1 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 0 && c.getLsbD 6 then (1 : BitVec 4) else 0) + (if b.getLsbD 1 && c.getLsbD 9 then (1 : BitVec 4) else 0) + (if b.getLsbD 3 && c.getLsbD 12 then (1 : BitVec 4) else 0) + (if b.getLsbD 4 && c.getLsbD 13 then (1 : BitVec 4) else 0)) == (if a.getLsbD 2 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 0 && c.getLsbD 7 then (1 : BitVec 4) else 0) + (if b.getLsbD 1 && c.getLsbD 10 then (1 : BitVec 4) else 0) + (if b.getLsbD 2 && c.getLsbD 12 then (1 : BitVec 4) else 0) + (if b.getLsbD 4 && c.getLsbD 14 then (1 : BitVec 4) else 0)) == (if a.getLsbD 3 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 0 && c.getLsbD 8 then (1 : BitVec 4) else 0) + (if b.getLsbD 1 && c.getLsbD 11 then (1 : BitVec 4) else 0) + (if b.getLsbD 2 && c.getLsbD 13 then (1 : BitVec 4) else 0) + (if b.getLsbD 3 && c.getLsbD 14 then (1 : BitVec 4) else 0)) == (if a.getLsbD 4 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 5 && c.getLsbD 1 then (1 : BitVec 4) else 0) + (if b.getLsbD 6 && c.getLsbD 2 then (1 : BitVec 4) else 0) + (if b.getLsbD 7 && c.getLsbD 3 then (1 : BitVec 4) else 0) + (if b.getLsbD 8 && c.getLsbD 4 then (1 : BitVec 4) else 0)) == (if a.getLsbD 0 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 0 && c.getLsbD 1 then (1 : BitVec 4) else 0) + (if b.getLsbD 6 && c.getLsbD 9 then (1 : BitVec 4) else 0) + (if b.getLsbD 7 && c.getLsbD 10 then (1 : BitVec 4) else 0) + (if b.getLsbD 8 && c.getLsbD 11 then (1 : BitVec 4) else 0)) == (if a.getLsbD 5 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 0 && c.getLsbD 2 then (1 : BitVec 4) else 0) + (if b.getLsbD 5 && c.getLsbD 9 then (1 : BitVec 4) else 0) + (if b.getLsbD 7 && c.getLsbD 12 then (1 : BitVec 4) else 0) + (if b.getLsbD 8 && c.getLsbD 13 then (1 : BitVec 4) else 0)) == (if a.getLsbD 6 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 0 && c.getLsbD 3 then (1 : BitVec 4) else 0) + (if b.getLsbD 5 && c.getLsbD 10 then (1 : BitVec 4) else 0) + (if b.getLsbD 6 && c.getLsbD 12 then (1 : BitVec 4) else 0) + (if b.getLsbD 8 && c.getLsbD 14 then (1 : BitVec 4) else 0)) == (if a.getLsbD 7 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 0 && c.getLsbD 4 then (1 : BitVec 4) else 0) + (if b.getLsbD 5 && c.getLsbD 11 then (1 : BitVec 4) else 0) + (if b.getLsbD 6 && c.getLsbD 13 then (1 : BitVec 4) else 0) + (if b.getLsbD 7 && c.getLsbD 14 then (1 : BitVec 4) else 0)) == (if a.getLsbD 8 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 5 && c.getLsbD 0 then (1 : BitVec 4) else 0) + (if b.getLsbD 9 && c.getLsbD 2 then (1 : BitVec 4) else 0) + (if b.getLsbD 10 && c.getLsbD 3 then (1 : BitVec 4) else 0) + (if b.getLsbD 11 && c.getLsbD 4 then (1 : BitVec 4) else 0)) == (if a.getLsbD 1 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 1 && c.getLsbD 0 then (1 : BitVec 4) else 0) + (if b.getLsbD 9 && c.getLsbD 6 then (1 : BitVec 4) else 0) + (if b.getLsbD 10 && c.getLsbD 7 then (1 : BitVec 4) else 0) + (if b.getLsbD 11 && c.getLsbD 8 then (1 : BitVec 4) else 0)) == (if a.getLsbD 5 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 1 && c.getLsbD 2 then (1 : BitVec 4) else 0) + (if b.getLsbD 5 && c.getLsbD 6 then (1 : BitVec 4) else 0) + (if b.getLsbD 10 && c.getLsbD 12 then (1 : BitVec 4) else 0) + (if b.getLsbD 11 && c.getLsbD 13 then (1 : BitVec 4) else 0)) == (if a.getLsbD 9 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 1 && c.getLsbD 3 then (1 : BitVec 4) else 0) + (if b.getLsbD 5 && c.getLsbD 7 then (1 : BitVec 4) else 0) + (if b.getLsbD 9 && c.getLsbD 12 then (1 : BitVec 4) else 0) + (if b.getLsbD 11 && c.getLsbD 14 then (1 : BitVec 4) else 0)) == (if a.getLsbD 10 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 1 && c.getLsbD 4 then (1 : BitVec 4) else 0) + (if b.getLsbD 5 && c.getLsbD 8 then (1 : BitVec 4) else 0) + (if b.getLsbD 9 && c.getLsbD 13 then (1 : BitVec 4) else 0) + (if b.getLsbD 10 && c.getLsbD 14 then (1 : BitVec 4) else 0)) == (if a.getLsbD 11 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 6 && c.getLsbD 0 then (1 : BitVec 4) else 0) + (if b.getLsbD 9 && c.getLsbD 1 then (1 : BitVec 4) else 0) + (if b.getLsbD 12 && c.getLsbD 3 then (1 : BitVec 4) else 0) + (if b.getLsbD 13 && c.getLsbD 4 then (1 : BitVec 4) else 0)) == (if a.getLsbD 2 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 2 && c.getLsbD 0 then (1 : BitVec 4) else 0) + (if b.getLsbD 9 && c.getLsbD 5 then (1 : BitVec 4) else 0) + (if b.getLsbD 12 && c.getLsbD 7 then (1 : BitVec 4) else 0) + (if b.getLsbD 13 && c.getLsbD 8 then (1 : BitVec 4) else 0)) == (if a.getLsbD 6 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 2 && c.getLsbD 1 then (1 : BitVec 4) else 0) + (if b.getLsbD 6 && c.getLsbD 5 then (1 : BitVec 4) else 0) + (if b.getLsbD 12 && c.getLsbD 10 then (1 : BitVec 4) else 0) + (if b.getLsbD 13 && c.getLsbD 11 then (1 : BitVec 4) else 0)) == (if a.getLsbD 9 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 2 && c.getLsbD 3 then (1 : BitVec 4) else 0) + (if b.getLsbD 6 && c.getLsbD 7 then (1 : BitVec 4) else 0) + (if b.getLsbD 9 && c.getLsbD 10 then (1 : BitVec 4) else 0) + (if b.getLsbD 13 && c.getLsbD 14 then (1 : BitVec 4) else 0)) == (if a.getLsbD 12 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 2 && c.getLsbD 4 then (1 : BitVec 4) else 0) + (if b.getLsbD 6 && c.getLsbD 8 then (1 : BitVec 4) else 0) + (if b.getLsbD 9 && c.getLsbD 11 then (1 : BitVec 4) else 0) + (if b.getLsbD 12 && c.getLsbD 14 then (1 : BitVec 4) else 0)) == (if a.getLsbD 13 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 7 && c.getLsbD 0 then (1 : BitVec 4) else 0) + (if b.getLsbD 10 && c.getLsbD 1 then (1 : BitVec 4) else 0) + (if b.getLsbD 12 && c.getLsbD 2 then (1 : BitVec 4) else 0) + (if b.getLsbD 14 && c.getLsbD 4 then (1 : BitVec 4) else 0)) == (if a.getLsbD 3 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 3 && c.getLsbD 0 then (1 : BitVec 4) else 0) + (if b.getLsbD 10 && c.getLsbD 5 then (1 : BitVec 4) else 0) + (if b.getLsbD 12 && c.getLsbD 6 then (1 : BitVec 4) else 0) + (if b.getLsbD 14 && c.getLsbD 8 then (1 : BitVec 4) else 0)) == (if a.getLsbD 7 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 3 && c.getLsbD 1 then (1 : BitVec 4) else 0) + (if b.getLsbD 7 && c.getLsbD 5 then (1 : BitVec 4) else 0) + (if b.getLsbD 12 && c.getLsbD 9 then (1 : BitVec 4) else 0) + (if b.getLsbD 14 && c.getLsbD 11 then (1 : BitVec 4) else 0)) == (if a.getLsbD 10 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 3 && c.getLsbD 2 then (1 : BitVec 4) else 0) + (if b.getLsbD 7 && c.getLsbD 6 then (1 : BitVec 4) else 0) + (if b.getLsbD 10 && c.getLsbD 9 then (1 : BitVec 4) else 0) + (if b.getLsbD 14 && c.getLsbD 13 then (1 : BitVec 4) else 0)) == (if a.getLsbD 12 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 3 && c.getLsbD 4 then (1 : BitVec 4) else 0) + (if b.getLsbD 7 && c.getLsbD 8 then (1 : BitVec 4) else 0) + (if b.getLsbD 10 && c.getLsbD 11 then (1 : BitVec 4) else 0) + (if b.getLsbD 12 && c.getLsbD 13 then (1 : BitVec 4) else 0)) == (if a.getLsbD 14 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 8 && c.getLsbD 0 then (1 : BitVec 4) else 0) + (if b.getLsbD 11 && c.getLsbD 1 then (1 : BitVec 4) else 0) + (if b.getLsbD 13 && c.getLsbD 2 then (1 : BitVec 4) else 0) + (if b.getLsbD 14 && c.getLsbD 3 then (1 : BitVec 4) else 0)) == (if a.getLsbD 4 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 4 && c.getLsbD 0 then (1 : BitVec 4) else 0) + (if b.getLsbD 11 && c.getLsbD 5 then (1 : BitVec 4) else 0) + (if b.getLsbD 13 && c.getLsbD 6 then (1 : BitVec 4) else 0) + (if b.getLsbD 14 && c.getLsbD 7 then (1 : BitVec 4) else 0)) == (if a.getLsbD 8 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 4 && c.getLsbD 1 then (1 : BitVec 4) else 0) + (if b.getLsbD 8 && c.getLsbD 5 then (1 : BitVec 4) else 0) + (if b.getLsbD 13 && c.getLsbD 9 then (1 : BitVec 4) else 0) + (if b.getLsbD 14 && c.getLsbD 10 then (1 : BitVec 4) else 0)) == (if a.getLsbD 11 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 4 && c.getLsbD 2 then (1 : BitVec 4) else 0) + (if b.getLsbD 8 && c.getLsbD 6 then (1 : BitVec 4) else 0) + (if b.getLsbD 11 && c.getLsbD 9 then (1 : BitVec 4) else 0) + (if b.getLsbD 14 && c.getLsbD 12 then (1 : BitVec 4) else 0)) == (if a.getLsbD 13 then (1 : BitVec 4) else 0)) &&
    (((if b.getLsbD 4 && c.getLsbD 3 then (1 : BitVec 4) else 0) + (if b.getLsbD 8 && c.getLsbD 7 then (1 : BitVec 4) else 0) + (if b.getLsbD 11 && c.getLsbD 10 then (1 : BitVec 4) else 0) + (if b.getLsbD 13 && c.getLsbD 12 then (1 : BitVec 4) else 0)) == (if a.getLsbD 14 then (1 : BitVec 4) else 0))) = false := by
  bv_decide

#print axioms no_order_6

end MPFD2_45
