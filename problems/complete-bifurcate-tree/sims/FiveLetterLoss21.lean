import InsertionGame21

namespace FiveLetterInsertion

set_option maxHeartbeats 0
set_option maxRecDepth 8192

theorem c0 : Lost 1 [0,1,0,3,4,3,2,3,4,3] :=
  step5 (n := 0) [0,1,0] [3,4,3,2,3,4,3]
    (square_lost 0 [0,1] [0] [3,4,3,2,3,4,3] (by decide) (by decide))
    (square_lost 0 [] [0,1] [3,4,3,2,3,4,3] (by decide) (by decide))
    (square_lost 0 [0,1,0] [2,3,4,3] [] (by decide) (by decide))
    (square_lost 0 [0,1,0] [3] [4,3,2,3,4,3] (by decide) (by decide))
    (square_lost 0 [0,1,0] [4,3] [2,3,4,3] (by decide) (by decide))

theorem c1 : Lost 1 [0,1,0,3,4,3,0,2,3,4,3] :=
  step5 (n := 0) [0,1,0] [3,4,3,0,2,3,4,3]
    (square_lost 0 [0,1] [0] [3,4,3,0,2,3,4,3] (by decide) (by decide))
    (square_lost 0 [] [0,1] [3,4,3,0,2,3,4,3] (by decide) (by decide))
    (square_lost 0 [0,1] [0,2,3,4,3] [] (by decide) (by decide))
    (square_lost 0 [0,1,0] [3] [4,3,0,2,3,4,3] (by decide) (by decide))
    (square_lost 0 [0,1,0] [4,3] [0,2,3,4,3] (by decide) (by decide))

theorem c2 : Lost 1 [0,1,0,3,0,4,3,2,3,0,4,3] :=
  step5 (n := 0) [0,1,0] [3,0,4,3,2,3,0,4,3]
    (square_lost 0 [0,1] [0] [3,0,4,3,2,3,0,4,3] (by decide) (by decide))
    (square_lost 0 [] [0,1] [3,0,4,3,2,3,0,4,3] (by decide) (by decide))
    (square_lost 0 [0,1,0] [2,3,0,4,3] [] (by decide) (by decide))
    (square_lost 0 [0,1,0] [3] [0,4,3,2,3,0,4,3] (by decide) (by decide))
    (square_lost 0 [0,1] [0,4,3] [2,3,0,4,3] (by decide) (by decide))

theorem c3 : Lost 1 [0,1,0,3,4,3,1,2,3,4,3,1] :=
  step5 (n := 0) [0,1,0] [3,4,3,1,2,3,4,3,1]
    (square_lost 0 [0,1] [0] [3,4,3,1,2,3,4,3,1] (by decide) (by decide))
    (square_lost 0 [] [0,1] [3,4,3,1,2,3,4,3,1] (by decide) (by decide))
    (square_lost 0 [0,1,0] [2,3,4,3,1] [] (by decide) (by decide))
    (square_lost 0 [0,1,0] [3] [4,3,1,2,3,4,3,1] (by decide) (by decide))
    (square_lost 0 [0,1,0] [4,3] [1,2,3,4,3,1] (by decide) (by decide))

theorem c4 : Lost 1 [0,1,0,2,0,1,0,4,1,2,4,3,4,1,2,4] :=
  step5 (n := 0) [0,1,0,2,0,1,0] [4,1,2,4,3,4,1,2,4]
    (square_lost 0 [0,1,0,2,0,1] [0] [4,1,2,4,3,4,1,2,4] (by decide) (by decide))
    (square_lost 0 [0,1,0,2] [0,1] [4,1,2,4,3,4,1,2,4] (by decide) (by decide))
    (square_lost 0 [] [0,1,0,2] [4,1,2,4,3,4,1,2,4] (by decide) (by decide))
    (square_lost 0 [0,1,0,2,0,1,0] [3,4,1,2,4] [] (by decide) (by decide))
    (square_lost 0 [0,1,0,2,0,1,0] [4] [1,2,4,3,4,1,2,4] (by decide) (by decide))

theorem c5 : Lost 2 [0,1,0,2,0,1,0,4,3] :=
  step5 (n := 1) [0,1,0,2,0,1,0] [4,3]
    (square_lost 1 [0,1,0,2,0,1] [0] [4,3] (by decide) (by decide))
    (square_lost 1 [0,1,0,2] [0,1] [4,3] (by decide) (by decide))
    (square_lost 1 [] [0,1,0,2] [4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 4 2 0 1) (by decide) (lost_le (by decide : 1 <= 1) (lost_reverse c0))))
    (square_lost 1 [0,1,0,2,0,1,0] [4] [3] (by decide) (by decide))

theorem c6 : Lost 2 [0,1,2,1,3,0,1,2,1,4,0] :=
  step5 (n := 1) [0,1,2,1,3,0,1,2,1] [4,0]
    (lost_context [0] [] (lost_map (table 0 4 3 1 2) (by decide) (lost_le (by decide : 1 <= 1) (lost_reverse c1))))
    (square_lost 1 [0,1,2,1,3,0,1,2] [1] [4,0] (by decide) (by decide))
    (square_lost 1 [0,1,2,1,3,0] [1,2] [4,0] (by decide) (by decide))
    (square_lost 1 [] [0,1,2,1,3] [4,0] (by decide) (by decide))
    (square_lost 1 [0,1,2,1,3,0,1,2,1] [4] [0] (by decide) (by decide))

theorem c7 : Lost 2 [0,1,2,1,3,0,1,2,1,0,4] :=
  step5 (n := 1) [0,1,2,1,3,0,1,2,1] [0,4]
    (square_lost 1 [0,1,2,1,3,0,1,2,1] [0] [4] (by decide) (by decide))
    (square_lost 1 [0,1,2,1,3,0,1,2] [1] [0,4] (by decide) (by decide))
    (square_lost 1 [0,1,2,1,3,0] [1,2] [0,4] (by decide) (by decide))
    (square_lost 1 [] [0,1,2,1,3] [0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 0 3 1 2) (by decide) (lost_le (by decide : 1 <= 1) (lost_reverse c3))))

theorem c8 : Lost 2 [0,1,2,3,2,0,4,2,3,2,1,4,1] :=
  step5 (n := 1) [0,1] [2,3,2,0,4,2,3,2,1,4,1]
    (lost_context [] [1,4,1] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 1 <= 1) c1)))
    (square_lost 1 [0] [1] [2,3,2,0,4,2,3,2,1,4,1] (by decide) (by decide))
    (square_lost 1 [0,1] [2] [3,2,0,4,2,3,2,1,4,1] (by decide) (by decide))
    (square_lost 1 [0,1] [3,2] [0,4,2,3,2,1,4,1] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 1 4 0 2 3) (by decide) (lost_le (by decide : 1 <= 1) (lost_reverse c3))))

theorem c9 : Lost 2 [0,1,2,0,1,4,0,2,4,3,4,0,2,4] :=
  step5 (n := 1) [0,1,2,0,1] [4,0,2,4,3,4,0,2,4]
    (lost_context [0,1,2] [] (lost_map (table 0 1 3 4 2) (by decide) (lost_le (by decide : 1 <= 1) c2)))
    (square_lost 1 [0,1,2,0] [1] [4,0,2,4,3,4,0,2,4] (by decide) (by decide))
    (square_lost 1 [] [0,1,2] [4,0,2,4,3,4,0,2,4] (by decide) (by decide))
    (square_lost 1 [0,1,2,0,1] [3,4,0,2,4] [] (by decide) (by decide))
    (square_lost 1 [0,1,2,0,1] [4] [0,2,4,3,4,0,2,4] (by decide) (by decide))

theorem c10 : Lost 2 [0,1,2,0,3,0,1,2,0,2,4,1,4,2,4] :=
  step5 (n := 1) [0,1,2,0,3,0,1,2,0] [2,4,1,4,2,4]
    (square_lost 1 [0,1,2,0,3,0,1,2] [0] [2,4,1,4,2,4] (by decide) (by decide))
    (square_lost 1 [0,1,2,0,3] [0,1,2] [4,1,4,2,4] (by decide) (by decide))
    (square_lost 1 [0,1,2,0,3,0,1,2,0] [2] [4,1,4,2,4] (by decide) (by decide))
    (square_lost 1 [] [0,1,2,0,3] [2,4,1,4,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 2 1 3 0) (by decide) (lost_le (by decide : 1 <= 1) (lost_reverse c4))))

theorem c11 : Lost 3 [0,2,3,2,1,2,3,2] :=
  step5 (n := 2) [0] [2,3,2,1,2,3,2]
    (square_lost 2 [] [0] [2,3,2,1,2,3,2] (by decide) (by decide))
    (square_lost 2 [0] [1,2,3,2] [] (by decide) (by decide))
    (square_lost 2 [0] [2] [3,2,1,2,3,2] (by decide) (by decide))
    (square_lost 2 [0] [3,2] [1,2,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 3 1 0 4) (by decide) (lost_le (by decide : 2 <= 2) (lost_reverse c5))))

theorem c12 : Lost 3 [0,2,3,2,0,1,2,3,2,0] :=
  step5 (n := 2) [0] [2,3,2,0,1,2,3,2,0]
    (square_lost 2 [] [0] [2,3,2,0,1,2,3,2,0] (by decide) (by decide))
    (square_lost 2 [] [0,1,2,3,2] [0] (by decide) (by decide))
    (square_lost 2 [0] [2] [3,2,0,1,2,3,2,0] (by decide) (by decide))
    (square_lost 2 [0] [3,2] [0,1,2,3,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 3 1 4) (by decide) (lost_le (by decide : 2 <= 2) (lost_reverse c6))))

theorem c13 : Lost 3 [0,2,3,2,4,1,2,3,2,4] :=
  step5 (n := 2) [0] [2,3,2,4,1,2,3,2,4]
    (square_lost 2 [] [0] [2,3,2,4,1,2,3,2,4] (by decide) (by decide))
    (square_lost 2 [0] [1,2,3,2,4] [] (by decide) (by decide))
    (square_lost 2 [0] [2] [3,2,4,1,2,3,2,4] (by decide) (by decide))
    (square_lost 2 [0] [3,2] [4,1,2,3,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 2 3 1 0) (by decide) (lost_le (by decide : 2 <= 2) (lost_reverse c7))))

theorem c14 : Lost 3 [0,1,2,3,2,0,4,2,3,2,1,4] :=
  step5 (n := 2) [0,1,2,3,2,0,4,2,3,2] [1,4]
    (lost_context [] [1,4] (lost_map (table 0 2 3 4 1) (by decide) (lost_le (by decide : 2 <= 2) (lost_reverse c6))))
    (square_lost 2 [0,1,2,3,2,0,4,2,3,2] [1] [4] (by decide) (by decide))
    (square_lost 2 [0,1,2,3,2,0,4,2,3] [2] [1,4] (by decide) (by decide))
    (square_lost 2 [0,1,2,3,2,0,4] [2,3] [1,4] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 4 1 0 2 3) (by decide) (lost_le (by decide : 1 <= 2) (lost_reverse c1))))

theorem c15 : Lost 3 [0,1,2,3,2,0,4,2,3,2,4,1] :=
  step5 (n := 2) [0,1,2,3,2,0,4,2,3,2] [4,1]
    (square_lost 2 [0,1] [2,3,2,0,4] [1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 2 <= 2) c8)))
    (square_lost 2 [0,1,2,3,2,0,4,2,3] [2] [4,1] (by decide) (by decide))
    (square_lost 2 [0,1,2,3,2,0,4] [2,3] [4,1] (by decide) (by decide))
    (square_lost 2 [0,1,2,3,2,0,4,2,3,2] [4] [1] (by decide) (by decide))

theorem c16 : Lost 3 [0,1,2,0,3,0,1,2,0,2,1,4,2] :=
  step5 (n := 2) [0,1,2,0,3,0,1,2,0] [2,1,4,2]
    (square_lost 2 [0,1,2,0,3,0,1,2] [0] [2,1,4,2] (by decide) (by decide))
    (square_lost 2 [0,1,2,0,3] [0,1,2] [1,4,2] (by decide) (by decide))
    (square_lost 2 [0,1,2,0,3,0,1,2,0] [2] [1,4,2] (by decide) (by decide))
    (square_lost 2 [] [0,1,2,0,3] [2,1,4,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 4 1 3 0) (by decide) (lost_le (by decide : 2 <= 2) (lost_reverse c9))))

theorem c17 : Lost 3 [0,1,2,0,3,0,1,2,0,4,1,4,2,4] :=
  step5 (n := 2) [0,1,2,0,3,0,1,2,0] [4,1,4,2,4]
    (square_lost 2 [0,1,2,0,3,0,1,2] [0] [4,1,4,2,4] (by decide) (by decide))
    (square_lost 2 [0,1,2,0,3,0,1,2,0] [1,4] [2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 2 <= 2) c10)))
    (square_lost 2 [] [0,1,2,0,3] [4,1,4,2,4] (by decide) (by decide))
    (square_lost 2 [0,1,2,0,3,0,1,2,0] [4] [1,4,2,4] (by decide) (by decide))

theorem c18 : Lost 4 [0,2,3,2,0,4,2,3,2,4,1] :=
  step5 (n := 3) [0] [2,3,2,0,4,2,3,2,4,1]
    (square_lost 3 [] [0] [2,3,2,0,4,2,3,2,4,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 3 <= 3) c15)))
    (square_lost 3 [0] [2] [3,2,0,4,2,3,2,4,1] (by decide) (by decide))
    (square_lost 3 [0] [3,2] [0,4,2,3,2,4,1] (by decide) (by decide))
    (square_lost 3 [] [0,4,2,3,2] [4,1] (by decide) (by decide))

theorem c19 : Lost 4 [0,2,3,2,1,4,2,3,2,0,4] :=
  step5 (n := 3) [0] [2,3,2,1,4,2,3,2,0,4]
    (square_lost 3 [] [0] [2,3,2,1,4,2,3,2,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 0 2 3 1) (by decide) (lost_le (by decide : 3 <= 3) (lost_reverse c15))))
    (square_lost 3 [0] [2] [3,2,1,4,2,3,2,0,4] (by decide) (by decide))
    (square_lost 3 [0] [3,2] [1,4,2,3,2,0,4] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 4 2 3 1 0) (by decide) (lost_le (by decide : 2 <= 3) c6)))

theorem c20 : Lost 4 [0,2,3,2,0,4,2,3,2,1,4] :=
  step5 (n := 3) [0] [2,3,2,0,4,2,3,2,1,4]
    (square_lost 3 [] [0] [2,3,2,0,4,2,3,2,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 3 <= 3) c14)))
    (square_lost 3 [0] [2] [3,2,0,4,2,3,2,1,4] (by decide) (by decide))
    (square_lost 3 [0] [3,2] [0,4,2,3,2,1,4] (by decide) (by decide))
    (square_lost 3 [] [0,4,2,3,2] [1,4] (by decide) (by decide))

theorem c21 : Lost 4 [0,1,2,0,3,0,1,2,0,1,4,2,4] :=
  step5 (n := 3) [0,1,2,0,3,0,1,2,0] [1,4,2,4]
    (square_lost 3 [0,1,2,0,3,0,1,2] [0] [1,4,2,4] (by decide) (by decide))
    (square_lost 3 [0,1,2,0,3,0,1,2,0] [1] [4,2,4] (by decide) (by decide))
    (lost_context [] [4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 3 <= 3) c16)))
    (square_lost 3 [] [0,1,2,0,3] [1,4,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 3 <= 3) c17)))

theorem c22 : Lost 5 [0,2,3,2,1,4,2,3,2,4] :=
  step5 (n := 4) [0] [2,3,2,1,4,2,3,2,4]
    (square_lost 4 [] [0] [2,3,2,1,4,2,3,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 0 2 3 1) (by decide) (lost_le (by decide : 4 <= 4) (lost_reverse c18))))
    (square_lost 4 [0] [2] [3,2,1,4,2,3,2,4] (by decide) (by decide))
    (square_lost 4 [0] [3,2] [1,4,2,3,2,4] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 3 <= 4) (lost_reverse c12))))

theorem c23 : Lost 5 [0,1,0,3,1,4,3,2,3,1,4,3] :=
  step5 (n := 4) [0,1,0] [3,1,4,3,2,3,1,4,3]
    (square_lost 4 [0,1] [0] [3,1,4,3,2,3,1,4,3] (by decide) (by decide))
    (square_lost 4 [] [0,1] [3,1,4,3,2,3,1,4,3] (by decide) (by decide))
    (square_lost 4 [0,1,0] [2,3,1,4,3] [] (by decide) (by decide))
    (square_lost 4 [0,1,0] [3] [1,4,3,2,3,1,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 4 1 2 0) (by decide) (lost_le (by decide : 4 <= 4) (lost_reverse c21))))

theorem c24 : Lost 6 [0,2,3,2,1,4,2,3,2,0] :=
  step5 (n := 5) [0] [2,3,2,1,4,2,3,2,0]
    (square_lost 5 [] [0] [2,3,2,1,4,2,3,2,0] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 0 4 2 3 1) (by decide) (lost_le (by decide : 5 <= 5) (lost_reverse c22))))
    (square_lost 5 [0] [2] [3,2,1,4,2,3,2,0] (by decide) (by decide))
    (square_lost 5 [0] [3,2] [1,4,2,3,2,0] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 3 <= 5) (lost_reverse c13))))

theorem c25 : Lost 6 [0,1,2,0,3,0,1,2,0,2,4] :=
  step5 (n := 5) [0,1,2,0,3,0,1,2,0] [2,4]
    (square_lost 5 [0,1,2,0,3,0,1,2] [0] [2,4] (by decide) (by decide))
    (square_lost 5 [0,1,2,0,3] [0,1,2] [4] (by decide) (by decide))
    (square_lost 5 [0,1,2,0,3,0,1,2,0] [2] [4] (by decide) (by decide))
    (square_lost 5 [] [0,1,2,0,3] [2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 2 3 0 1) (by decide) (lost_le (by decide : 5 <= 5) (lost_reverse c23))))

theorem c26 : Lost 7 [0,2,0,3,4,0,2,0,1] :=
  step5 (n := 6) [] [0,2,0,3,4,0,2,0,1]
    (square_lost 6 [] [0] [2,0,3,4,0,2,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 3 0 2 4) (by decide) (lost_le (by decide : 6 <= 6) c24)))
    (square_lost 6 [] [2,0] [3,4,0,2,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 4 0 2 3) (by decide) (lost_le (by decide : 5 <= 6) (lost_reverse c22))))
    (lost_context [] [] (lost_map (table 1 3 0 2 4) (by decide) (lost_le (by decide : 3 <= 6) (lost_reverse c13))))

theorem c27 : Lost 7 [0,1,0,3,4,1,3,2,3,4,1,3] :=
  step5 (n := 6) [0,1,0] [3,4,1,3,2,3,4,1,3]
    (square_lost 6 [0,1] [0] [3,4,1,3,2,3,4,1,3] (by decide) (by decide))
    (square_lost 6 [] [0,1] [3,4,1,3,2,3,4,1,3] (by decide) (by decide))
    (square_lost 6 [0,1,0] [2,3,4,1,3] [] (by decide) (by decide))
    (square_lost 6 [0,1,0] [3] [4,1,3,2,3,4,1,3] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 3 1 4 2 0) (by decide) (lost_le (by decide : 6 <= 6) (lost_reverse c25))))

theorem c28 : Lost 7 [0,1,0,3,4,3,0,4,1,4,3,0,4] :=
  step5 (n := 6) [0,1,0] [3,4,3,0,4,1,4,3,0,4]
    (square_lost 6 [0,1] [0] [3,4,3,0,4,1,4,3,0,4] (by decide) (by decide))
    (square_lost 6 [] [0,1] [3,4,3,0,4,1,4,3,0,4] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 4 0 3 1 2) (by decide) (lost_le (by decide : 6 <= 6) (lost_reverse c25))))
    (square_lost 6 [0,1,0] [3] [4,3,0,4,1,4,3,0,4] (by decide) (by decide))
    (square_lost 6 [0,1,0] [4,3] [0,4,1,4,3,0,4] (by decide) (by decide))

theorem c29 : Lost 8 [0,1,2,0,3,0,1,2,0,2,3,1] :=
  step5 (n := 7) [0,1,2,0,3,0,1,2,0,2] [3,1]
    (square_lost 7 [0,1,2,0,3,0,1] [2,0] [3,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 3 4 2 0) (by decide) (lost_le (by decide : 7 <= 7) (lost_reverse c28))))
    (square_lost 7 [0,1,2,0,3,0,1,2,0] [2] [3,1] (by decide) (by decide))
    (square_lost 7 [0,1,2,0,3,0,1,2,0,2] [3] [1] (by decide) (by decide))
    (lost_context [] [3,1] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 6 <= 7) c25)))

theorem c30 : Lost 9 [0,2,3,2,0,3,4,3,2,0,3] :=
  step5 (n := 8) [0] [2,3,2,0,3,4,3,2,0,3]
    (square_lost 8 [] [0] [2,3,2,0,3,4,3,2,0,3] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 0 2 4 1) (by decide) (lost_le (by decide : 6 <= 8) (lost_reverse c25))))
    (square_lost 8 [0] [2] [3,2,0,3,4,3,2,0,3] (by decide) (by decide))
    (square_lost 8 [0] [3,2] [0,3,4,3,2,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 0 2 4 1) (by decide) (lost_le (by decide : 8 <= 8) (lost_reverse c29))))

theorem c31 : Lost 10 [0,1,2,0,3,0,1,2,0,1,4] :=
  step5 (n := 9) [0,1,2,0,3,0,1,2,0] [1,4]
    (square_lost 9 [0,1,2,0,3,0,1,2] [0] [1,4] (by decide) (by decide))
    (square_lost 9 [0,1,2,0,3,0,1,2,0] [1] [4] (by decide) (by decide))
    (lost_context [] [4] (lost_map (table 1 4 2 0 3) (by decide) (lost_le (by decide : 9 <= 9) (lost_reverse c30))))
    (square_lost 9 [] [0,1,2,0,3] [1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 1 3 0 2) (by decide) (lost_le (by decide : 7 <= 9) (lost_reverse c27))))

theorem c32 : Lost 11 [0,2,3,4,2,1,2,3,4,2] :=
  step5 (n := 10) [0] [2,3,4,2,1,2,3,4,2]
    (square_lost 10 [] [0] [2,3,4,2,1,2,3,4,2] (by decide) (by decide))
    (square_lost 10 [0] [1,2,3,4,2] [] (by decide) (by decide))
    (square_lost 10 [0] [2] [3,4,2,1,2,3,4,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 4 3 1 0) (by decide) (lost_le (by decide : 6 <= 10) (lost_reverse c25))))
    (lost_context [] [] (lost_map (table 2 4 3 1 0) (by decide) (lost_le (by decide : 10 <= 10) (lost_reverse c31))))

theorem c33 : Lost 1 [0,1,2,0,1,4,0,4,3,4,0,4] :=
  step5 (n := 0) [0,1,2,0,1] [4,0,4,3,4,0,4]
    (square_lost 0 [0,1,2,0,1] [0,4] [3,4,0,4] (by decide) (by decide))
    (square_lost 0 [0,1,2,0] [1] [4,0,4,3,4,0,4] (by decide) (by decide))
    (square_lost 0 [] [0,1,2] [4,0,4,3,4,0,4] (by decide) (by decide))
    (square_lost 0 [0,1,2,0,1] [3,4,0,4] [] (by decide) (by decide))
    (square_lost 0 [0,1,2,0,1] [4] [0,4,3,4,0,4] (by decide) (by decide))

theorem c34 : Lost 1 [0,1,0,3,0,4,3,0,2,3,0,4,3] :=
  step5 (n := 0) [0,1,0] [3,0,4,3,0,2,3,0,4,3]
    (square_lost 0 [0,1] [0] [3,0,4,3,0,2,3,0,4,3] (by decide) (by decide))
    (square_lost 0 [] [0,1] [3,0,4,3,0,2,3,0,4,3] (by decide) (by decide))
    (square_lost 0 [0,1] [0,2,3,0,4,3] [] (by decide) (by decide))
    (square_lost 0 [0,1,0] [3] [0,4,3,0,2,3,0,4,3] (by decide) (by decide))
    (square_lost 0 [0,1] [0,4,3] [0,2,3,0,4,3] (by decide) (by decide))

theorem c35 : Lost 1 [0,1,0,3,4,3,2,1,2,3,4,3,2,1] :=
  step5 (n := 0) [0,1,0] [3,4,3,2,1,2,3,4,3,2,1]
    (square_lost 0 [0,1] [0] [3,4,3,2,1,2,3,4,3,2,1] (by decide) (by decide))
    (square_lost 0 [] [0,1] [3,4,3,2,1,2,3,4,3,2,1] (by decide) (by decide))
    (square_lost 0 [0,1,0] [2,3,4,3,2,1] [] (by decide) (by decide))
    (square_lost 0 [0,1,0] [3] [4,3,2,1,2,3,4,3,2,1] (by decide) (by decide))
    (square_lost 0 [0,1,0] [4,3] [2,1,2,3,4,3,2,1] (by decide) (by decide))

theorem c36 : Lost 2 [0,1,2,3,2,1,0,1,2,3,2,0,4] :=
  step5 (n := 1) [0,1,2,3,2,1,0,1,2,3,2] [0,4]
    (square_lost 1 [0,1,2,3,2,1,0,1,2,3,2] [0] [4] (by decide) (by decide))
    (square_lost 1 [] [0,1,2,3,2,1] [0,4] (by decide) (by decide))
    (square_lost 1 [0,1,2,3,2,1,0,1,2,3] [2] [0,4] (by decide) (by decide))
    (square_lost 1 [0,1,2,3,2,1,0,1] [2,3] [0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 1 <= 1) (lost_reverse c35))))

theorem c37 : Lost 3 [0,2,3,2,1,4,1,2,3,2,1,4] :=
  step5 (n := 2) [0] [2,3,2,1,4,1,2,3,2,1,4]
    (square_lost 2 [] [0] [2,3,2,1,4,1,2,3,2,1,4] (by decide) (by decide))
    (square_lost 2 [0] [1,2,3,2,1,4] [] (by decide) (by decide))
    (square_lost 2 [0] [2] [3,2,1,4,1,2,3,2,1,4] (by decide) (by decide))
    (square_lost 2 [0] [3,2] [1,4,1,2,3,2,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 2 <= 2) (lost_reverse c36))))

theorem c38 : Lost 4 [0,1,2,0,1,3,4,3,0,1,0,3,4] :=
  step5 (n := 3) [0,1,2,0,1] [3,4,3,0,1,0,3,4]
    (lost_context [0,1] [] (lost_map (table 2 3 0 1 4) (by decide) (lost_le (by decide : 3 <= 3) c37)))
    (square_lost 3 [0,1,2,0] [1] [3,4,3,0,1,0,3,4] (by decide) (by decide))
    (square_lost 3 [] [0,1,2] [3,4,3,0,1,0,3,4] (by decide) (by decide))
    (square_lost 3 [0,1,2,0,1] [3] [4,3,0,1,0,3,4] (by decide) (by decide))
    (square_lost 3 [0,1,2,0,1] [4,3] [0,1,0,3,4] (by decide) (by decide))

theorem c39 : Lost 5 [0,1,0,3,4,3,2,0,2,4,3,1,4,3] :=
  step5 (n := 4) [0,1,0] [3,4,3,2,0,2,4,3,1,4,3]
    (square_lost 4 [0,1] [0] [3,4,3,2,0,2,4,3,1,4,3] (by decide) (by decide))
    (square_lost 4 [] [0,1] [3,4,3,2,0,2,4,3,1,4,3] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 3 4 1 2 0) (by decide) (lost_le (by decide : 4 <= 4) (lost_reverse c38))))
    (square_lost 4 [0,1,0] [3] [4,3,2,0,2,4,3,1,4,3] (by decide) (by decide))
    (square_lost 4 [0,1,0] [4,3] [2,0,2,4,3,1,4,3] (by decide) (by decide))

theorem c40 : Lost 6 [0,1,2,0,1,4,3,0,1,0,3,4] :=
  step5 (n := 5) [0,1,2,0,1] [4,3,0,1,0,3,4]
    (lost_context [0,1] [4] (lost_map (table 2 4 0 1 3) (by decide) (lost_le (by decide : 5 <= 5) c22)))
    (square_lost 5 [0,1,2,0] [1] [4,3,0,1,0,3,4] (by decide) (by decide))
    (square_lost 5 [] [0,1,2] [4,3,0,1,0,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 4 <= 5) c38)))
    (square_lost 5 [0,1,2,0,1] [4] [3,0,1,0,3,4] (by decide) (by decide))

theorem c41 : Lost 6 [0,1,2,0,1,4,3,0,1,0,4,2,4] :=
  step5 (n := 5) [0,1,2,0,1] [4,3,0,1,0,4,2,4]
    (lost_context [0,1] [2,4] (lost_map (table 2 3 0 1 4) (by decide) (lost_le (by decide : 3 <= 5) c13)))
    (square_lost 5 [0,1,2,0] [1] [4,3,0,1,0,4,2,4] (by decide) (by decide))
    (square_lost 5 [] [0,1,2] [4,3,0,1,0,4,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 2 3 0 1) (by decide) (lost_le (by decide : 5 <= 5) (lost_reverse c39))))
    (square_lost 5 [0,1,2,0,1] [4] [3,0,1,0,4,2,4] (by decide) (by decide))

theorem c42 : Lost 7 [0,1,2,0,1,4,0,1,0,4,3] :=
  step5 (n := 6) [0,1,2,0,1] [4,0,1,0,4,3]
    (square_lost 6 [0,1,2] [0,1,0,4] [3] (by decide) (by decide))
    (square_lost 6 [0,1,2,0] [1] [4,0,1,0,4,3] (by decide) (by decide))
    (square_lost 6 [] [0,1,2] [4,0,1,0,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 6 <= 6) c40)))
    (square_lost 6 [0,1,2,0,1] [4] [0,1,0,4,3] (by decide) (by decide))

theorem c43 : Lost 7 [0,1,2,0,1,4,0,1,0,3,2,3] :=
  step5 (n := 6) [0,1,2,0,1] [4,0,1,0,3,2,3]
    (lost_context [0,1,2] [] (lost_map (table 3 2 4 0 1) (by decide) (lost_le (by decide : 1 <= 6) (lost_reverse c0))))
    (square_lost 6 [0,1,2,0] [1] [4,0,1,0,3,2,3] (by decide) (by decide))
    (square_lost 6 [] [0,1,2] [4,0,1,0,3,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 6 <= 6) c41)))
    (square_lost 6 [0,1,2,0,1] [4] [0,1,0,3,2,3] (by decide) (by decide))

theorem c44 : Lost 8 [0,1,0,3,2,4,3,2,1,3,2] :=
  step5 (n := 7) [0,1,0] [3,2,4,3,2,1,3,2]
    (square_lost 7 [0,1] [0] [3,2,4,3,2,1,3,2] (by decide) (by decide))
    (square_lost 7 [] [0,1] [3,2,4,3,2,1,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 3 1 0 4) (by decide) (lost_le (by decide : 7 <= 7) (lost_reverse c43))))
    (square_lost 7 [0,1,0] [3] [2,4,3,2,1,3,2] (by decide) (by decide))
    (square_lost 7 [0,1,0] [4,3,2] [1,3,2] (by decide) (by decide))

theorem c45 : Lost 8 [0,1,2,0,2,4,2,3,4,2,1,4,2] :=
  step5 (n := 7) [0,1,2,0] [2,4,2,3,4,2,1,4,2]
    (square_lost 7 [0,1,2] [0] [2,4,2,3,4,2,1,4,2] (by decide) (by decide))
    (square_lost 7 [] [0,1,2] [4,2,3,4,2,1,4,2] (by decide) (by decide))
    (square_lost 7 [0,1,2,0] [2] [4,2,3,4,2,1,4,2] (by decide) (by decide))
    (lost_context [0,1,2] [] (lost_map (table 2 4 1 0 3) (by decide) (lost_le (by decide : 7 <= 7) (lost_reverse c42))))
    (square_lost 7 [0,1,2,0] [4,2] [3,4,2,1,4,2] (by decide) (by decide))

theorem c46 : Lost 9 [0,1,2,0,1,3,2,4,3,2,1,3,2] :=
  step5 (n := 8) [0,1,2,0,1] [3,2,4,3,2,1,3,2]
    (lost_context [0,1,2] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 8 <= 8) c44)))
    (square_lost 8 [0,1,2,0] [1] [3,2,4,3,2,1,3,2] (by decide) (by decide))
    (square_lost 8 [] [0,1,2] [3,2,4,3,2,1,3,2] (by decide) (by decide))
    (square_lost 8 [0,1,2,0,1] [3] [2,4,3,2,1,3,2] (by decide) (by decide))
    (square_lost 8 [0,1,2,0,1] [4,3,2] [1,3,2] (by decide) (by decide))

theorem c47 : Lost 9 [0,1,2,0,1,3,0,4,3,0,2,3,0] :=
  step5 (n := 8) [0,1,2,0,1] [3,0,4,3,0,2,3,0]
    (lost_context [0] [] (lost_map (table 1 2 0 4 3) (by decide) (lost_le (by decide : 8 <= 8) c45)))
    (square_lost 8 [0,1,2,0] [1] [3,0,4,3,0,2,3,0] (by decide) (by decide))
    (square_lost 8 [] [0,1,2] [3,0,4,3,0,2,3,0] (by decide) (by decide))
    (square_lost 8 [0,1,2,0,1] [3] [0,4,3,0,2,3,0] (by decide) (by decide))
    (square_lost 8 [0,1,2,0,1] [4,3,0] [2,3,0] (by decide) (by decide))

theorem c48 : Lost 10 [0,1,2,0,3,2,4,3,2,1,3,2] :=
  step5 (n := 9) [0,1,2,0] [3,2,4,3,2,1,3,2]
    (square_lost 9 [0,1,2] [0] [3,2,4,3,2,1,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 9 <= 9) c46)))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 8 <= 9) c45)))
    (square_lost 9 [0,1,2,0] [3] [2,4,3,2,1,3,2] (by decide) (by decide))
    (square_lost 9 [0,1,2,0] [4,3,2] [1,3,2] (by decide) (by decide))

theorem c49 : Lost 10 [0,1,2,0,3,2,0,1,2,0,2,3,4,2] :=
  step5 (n := 9) [0,1,2,0,3,2,0,1,2,0] [2,3,4,2]
    (square_lost 9 [0,1,2,0,3,2,0,1,2] [0] [2,3,4,2] (by decide) (by decide))
    (square_lost 9 [0,1,2,0,3] [2,0,1] [2,3,4,2] (by decide) (by decide))
    (square_lost 9 [0,1,2,0,3,2,0,1,2,0] [2] [3,4,2] (by decide) (by decide))
    (square_lost 9 [] [0,1,2,0,3,2] [3,4,2] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 2 4 3 0 1) (by decide) (lost_le (by decide : 9 <= 9) (lost_reverse c47))))

theorem c50 : Lost 11 [0,1,2,0,3,2,0,1,2,0,2,3,4] :=
  step5 (n := 10) [0,1,2,0,3,2,0,1,2,0] [2,3,4]
    (square_lost 10 [0,1,2,0,3,2,0,1,2] [0] [2,3,4] (by decide) (by decide))
    (square_lost 10 [0,1,2,0,3] [2,0,1] [2,3,4] (by decide) (by decide))
    (square_lost 10 [0,1,2,0,3,2,0,1,2,0] [2] [3,4] (by decide) (by decide))
    (square_lost 10 [] [0,1,2,0,3,2] [3,4] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 4 3 2 0 1) (by decide) (lost_le (by decide : 10 <= 10) (lost_reverse c48))))

theorem c51 : Lost 11 [0,1,2,0,3,2,0,1,2,0,3,4,2] :=
  step5 (n := 10) [0,1,2,0,3,2,0,1,2,0] [3,4,2]
    (square_lost 10 [0,1,2,0,3,2,0,1,2] [0] [3,4,2] (by decide) (by decide))
    (square_lost 10 [0,1,2,0,3] [2,0,1] [3,4,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 10 <= 10) c49)))
    (square_lost 10 [0,1,2,0,3,2,0,1,2,0] [3] [4,2] (by decide) (by decide))
    (lost_context [0,1] [2] (lost_map (table 4 3 2 0 1) (by decide) (lost_le (by decide : 8 <= 10) (lost_reverse c44))))

theorem c52 : Lost 11 [0,1,0,2,0,1,3,1,4,3,1,0,3,1] :=
  step5 (n := 10) [0,1,0,2,0,1] [3,1,4,3,1,0,3,1]
    (lost_context [] [0,3,1] (lost_map (table 1 3 4 2 0) (by decide) (lost_le (by decide : 1 <= 10) (lost_reverse c33))))
    (square_lost 10 [0,1,0,2,0] [1] [3,1,4,3,1,0,3,1] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 10 <= 10) c48)))
    (square_lost 10 [0,1,0,2,0,1] [3] [1,4,3,1,0,3,1] (by decide) (by decide))
    (square_lost 10 [0,1,0,2,0] [1,4,3] [1,0,3,1] (by decide) (by decide))

theorem c53 : Lost 12 [0,2,3,2,4,3,2,1,3,2,4,3] :=
  step5 (n := 11) [0] [2,3,2,4,3,2,1,3,2,4,3]
    (square_lost 11 [] [0] [2,3,2,4,3,2,1,3,2,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 4 2 1 0) (by decide) (lost_le (by decide : 11 <= 11) (lost_reverse c50))))
    (square_lost 11 [0] [2] [3,2,4,3,2,1,3,2,4,3] (by decide) (by decide))
    (square_lost 11 [0] [3,2] [4,3,2,1,3,2,4,3] (by decide) (by decide))
    (lost_context [] [4,3] (lost_map (table 2 3 1 0 4) (by decide) (lost_le (by decide : 7 <= 11) (lost_reverse c42))))

theorem c54 : Lost 12 [0,1,2,3,4,2,3,1,2,3,4,2] :=
  step5 (n := 11) [0,1] [2,3,4,2,3,1,2,3,4,2]
    (lost_context [] [4,2] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 8 <= 11) c44)))
    (square_lost 11 [0] [1] [2,3,4,2,3,1,2,3,4,2] (by decide) (by decide))
    (square_lost 11 [0,1] [2] [3,4,2,3,1,2,3,4,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 4 3 1 0) (by decide) (lost_le (by decide : 11 <= 11) (lost_reverse c50))))
    (square_lost 11 [0,1] [4,2,3] [1,2,3,4,2] (by decide) (by decide))

theorem c55 : Lost 12 [0,1,2,0,3,2,0,4,2,0,3,2] :=
  step5 (n := 11) [0,1] [2,0,3,2,0,4,2,0,3,2]
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 1 <= 11) c34)))
    (square_lost 11 [0] [1] [2,0,3,2,0,4,2,0,3,2] (by decide) (by decide))
    (square_lost 11 [0,1] [2] [0,3,2,0,4,2,0,3,2] (by decide) (by decide))
    (square_lost 11 [0,1] [3,2,0] [4,2,0,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 3 0 4 1) (by decide) (lost_le (by decide : 11 <= 11) (lost_reverse c51))))

theorem c56 : Lost 12 [0,1,2,0,1,3,0,1,2,4,2,0,2] :=
  step5 (n := 11) [0,1,2,0,1,3,0,1] [2,4,2,0,2]
    (lost_context [] [] (lost_map (table 2 0 4 1 3) (by decide) (lost_le (by decide : 11 <= 11) (lost_reverse c52))))
    (square_lost 11 [0,1,2,0,1,3,0] [1] [2,4,2,0,2] (by decide) (by decide))
    (square_lost 11 [0,1,2,0,1,3,0,1] [2] [4,2,0,2] (by decide) (by decide))
    (square_lost 11 [0,1,2] [0,1,3] [2,4,2,0,2] (by decide) (by decide))
    (square_lost 11 [0,1,2,0,1,3,0,1] [4,2] [0,2] (by decide) (by decide))

theorem c57 : Lost 12 [0,1,2,0,1,3,0,1,0,4,2,0,2] :=
  step5 (n := 11) [0,1,2,0,1,3,0,1,0] [4,2,0,2]
    (square_lost 11 [0,1,2,0,1,3,0,1] [0] [4,2,0,2] (by decide) (by decide))
    (square_lost 11 [0,1,2,0,1,3] [0,1] [4,2,0,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 0 4 1 3) (by decide) (lost_le (by decide : 11 <= 11) (lost_reverse c52))))
    (lost_context [] [2,0,2] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 7 <= 11) c42)))
    (square_lost 11 [0,1,2,0,1,3,0,1,0] [4] [2,0,2] (by decide) (by decide))

theorem c58 : Lost 13 [0,2,0,3,2,0,1,2,0,3,2] :=
  step5 (n := 12) [0] [2,0,3,2,0,1,2,0,3,2]
    (square_lost 12 [] [0] [2,0,3,2,0,1,2,0,3,2] (by decide) (by decide))
    (square_lost 12 [] [0,1,2,0,3,2] [] (by decide) (by decide))
    (square_lost 12 [0] [2] [0,3,2,0,1,2,0,3,2] (by decide) (by decide))
    (square_lost 12 [] [0,3,2] [0,1,2,0,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 4 2 3 1) (by decide) (lost_le (by decide : 12 <= 12) c55)))

theorem c59 : Lost 13 [0,2,1,3,2,1,4,2,1,3,2] :=
  step5 (n := 12) [0] [2,1,3,2,1,4,2,1,3,2]
    (square_lost 12 [] [0] [2,1,3,2,1,4,2,1,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 12 <= 12) c53)))
    (square_lost 12 [0] [2] [1,3,2,1,4,2,1,3,2] (by decide) (by decide))
    (square_lost 12 [0] [3,2,1] [4,2,1,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 4 2 1 3) (by decide) (lost_le (by decide : 12 <= 12) c54)))

theorem c60 : Lost 13 [0,1,0,2,3,1,4,3,1,0,3,1] :=
  step5 (n := 12) [0,1,0,2] [3,1,4,3,1,0,3,1]
    (lost_context [] [] (lost_map (table 1 3 0 4 2) (by decide) (lost_le (by decide : 12 <= 12) (lost_reverse c56))))
    (lost_context [] [] (lost_map (table 1 3 0 4 2) (by decide) (lost_le (by decide : 12 <= 12) (lost_reverse c57))))
    (square_lost 12 [0,1,0] [2] [3,1,4,3,1,0,3,1] (by decide) (by decide))
    (square_lost 12 [0,1,0,2] [3] [1,4,3,1,0,3,1] (by decide) (by decide))
    (square_lost 12 [0,1,0,2] [4,3,1] [0,3,1] (by decide) (by decide))

theorem c61 : Lost 14 [0,2,1,3,2,1,0,2,1,3,2] :=
  step5 (n := 13) [0] [2,1,3,2,1,0,2,1,3,2]
    (square_lost 13 [] [0] [2,1,3,2,1,0,2,1,3,2] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 13 <= 13) c58)))
    (square_lost 13 [0] [2] [1,3,2,1,0,2,1,3,2] (by decide) (by decide))
    (square_lost 13 [0] [3,2,1] [0,2,1,3,2] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 13 <= 13) c59)))

theorem c62 : Lost 14 [0,1,0,3,1,4,3,1,0,3,1] :=
  step5 (n := 13) [0,1,0] [3,1,4,3,1,0,3,1]
    (square_lost 13 [0,1] [0] [3,1,4,3,1,0,3,1] (by decide) (by decide))
    (square_lost 13 [] [0,1] [3,1,4,3,1,0,3,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 13 <= 13) c60)))
    (square_lost 13 [0,1,0] [3] [1,4,3,1,0,3,1] (by decide) (by decide))
    (square_lost 13 [0,1,0] [4,3,1] [0,3,1] (by decide) (by decide))

theorem c63 : Lost 15 [0,2,3,0,2,4,0,2,3,0] :=
  step5 (n := 14) [] [0,2,3,0,2,4,0,2,3,0]
    (square_lost 14 [] [0] [2,3,0,2,4,0,2,3,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 13 <= 14) c59)))
    (lost_context [] [] (lost_map (table 2 4 0 3 1) (by decide) (lost_le (by decide : 13 <= 14) c58)))
    (square_lost 14 [] [3,0,2] [4,0,2,3,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 2 0 3 1) (by decide) (lost_le (by decide : 14 <= 14) c61)))

theorem c64 : Lost 15 [0,1,2,0,1,3,0,1,0,2,4] :=
  step5 (n := 14) [0,1,2,0,1,3,0,1] [0,2,4]
    (square_lost 14 [0,1,2,0,1,3,0,1] [0] [2,4] (by decide) (by decide))
    (square_lost 14 [0,1,2,0,1,3,0] [1] [0,2,4] (by decide) (by decide))
    (lost_context [] [4] (lost_map (table 2 0 4 1 3) (by decide) (lost_le (by decide : 14 <= 14) (lost_reverse c62))))
    (square_lost 14 [0,1,2] [0,1,3] [0,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 2 0 1 3) (by decide) (lost_le (by decide : 10 <= 14) (lost_reverse c48))))

theorem c65 : Lost 16 [0,2,3,2,4,3,2,1,3,2] :=
  step5 (n := 15) [0] [2,3,2,4,3,2,1,3,2]
    (square_lost 15 [] [0] [2,3,2,4,3,2,1,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 3 1 4 0) (by decide) (lost_le (by decide : 15 <= 15) (lost_reverse c64))))
    (square_lost 15 [0] [2] [3,2,4,3,2,1,3,2] (by decide) (by decide))
    (square_lost 15 [0] [3,2] [4,3,2,1,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 3 1 0 4) (by decide) (lost_le (by decide : 7 <= 15) (lost_reverse c42))))

theorem c66 : Lost 16 [0,1,3,2,4,3,2,1,3,2] :=
  step5 (n := 15) [0,1] [3,2,4,3,2,1,3,2]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 8 <= 15) c44)))
    (square_lost 15 [0] [1] [3,2,4,3,2,1,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 3 1 4 0) (by decide) (lost_le (by decide : 15 <= 15) (lost_reverse c64))))
    (square_lost 15 [0,1] [3] [2,4,3,2,1,3,2] (by decide) (by decide))
    (square_lost 15 [0,1] [4,3,2] [1,3,2] (by decide) (by decide))

theorem c67 : Lost 17 [0,2,1,3,2,1,4,2,1] :=
  step5 (n := 16) [0] [2,1,3,2,1,4,2,1]
    (square_lost 16 [] [0] [2,1,3,2,1,4,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 16 <= 16) c65)))
    (square_lost 16 [0] [2] [1,3,2,1,4,2,1] (by decide) (by decide))
    (square_lost 16 [0] [3,2,1] [4,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 16 <= 16) c66)))

theorem c68 : Lost 18 [0,2,0,3,2,0,4,2,0] :=
  step5 (n := 17) [0] [2,0,3,2,0,4,2,0]
    (square_lost 17 [] [0] [2,0,3,2,0,4,2,0] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 17 <= 17) c67)))
    (square_lost 17 [0] [2] [0,3,2,0,4,2,0] (by decide) (by decide))
    (square_lost 17 [] [0,3,2] [0,4,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 15 <= 17) (lost_reverse c63))))

theorem c69 : Lost 19 [0,2,1,3,2,1,0,2,1] :=
  step5 (n := 18) [0] [2,1,3,2,1,0,2,1]
    (square_lost 18 [] [0] [2,1,3,2,1,0,2,1] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 4 2 3 0) (by decide) (lost_le (by decide : 18 <= 18) c68)))
    (square_lost 18 [0] [2] [1,3,2,1,0,2,1] (by decide) (by decide))
    (square_lost 18 [0] [3,2,1] [0,2,1] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 17 <= 18) c67)))

theorem c70 : Lost 4 [0,1,2,1,3,0,3,1,2,1,3,0] :=
  step5 (n := 3) [0] [1,2,1,3,0,3,1,2,1,3,0]
    (square_lost 3 [] [0] [1,2,1,3,0,3,1,2,1,3,0] (by decide) (by decide))
    (square_lost 3 [0] [1] [2,1,3,0,3,1,2,1,3,0] (by decide) (by decide))
    (square_lost 3 [0] [2,1] [3,0,3,1,2,1,3,0] (by decide) (by decide))
    (square_lost 3 [] [0,3,1,2,1,3] [0] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 4 3 1 2 0) (by decide) (lost_le (by decide : 3 <= 3) c37)))

theorem c71 : Lost 4 [0,1,0,2,3,2,4,0,4,2,3,2,1] :=
  step5 (n := 3) [0,1,0] [2,3,2,4,0,4,2,3,2,1]
    (square_lost 3 [0,1] [0] [2,3,2,4,0,4,2,3,2,1] (by decide) (by decide))
    (square_lost 3 [] [0,1] [2,3,2,4,0,4,2,3,2,1] (by decide) (by decide))
    (square_lost 3 [0,1,0] [2] [3,2,4,0,4,2,3,2,1] (by decide) (by decide))
    (square_lost 3 [0,1,0] [3,2] [4,0,4,2,3,2,1] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 1 4 2 3 0) (by decide) (lost_le (by decide : 3 <= 3) (lost_reverse c37))))

theorem c72 : Lost 1 [0,1,0,2,3,2,4,0,4,2,3,2,4] :=
  step5 (n := 0) [0,1,0] [2,3,2,4,0,4,2,3,2,4]
    (square_lost 0 [0,1] [0] [2,3,2,4,0,4,2,3,2,4] (by decide) (by decide))
    (square_lost 0 [] [0,1] [2,3,2,4,0,4,2,3,2,4] (by decide) (by decide))
    (square_lost 0 [0,1,0] [2] [3,2,4,0,4,2,3,2,4] (by decide) (by decide))
    (square_lost 0 [0,1,0] [3,2] [4,0,4,2,3,2,4] (by decide) (by decide))
    (square_lost 0 [0,1] [0,4,2,3,2,4] [] (by decide) (by decide))

theorem c73 : Lost 3 [0,1,0,2,3,2,4,0,4,2,3,2,0,1] :=
  step5 (n := 2) [0,1,0] [2,3,2,4,0,4,2,3,2,0,1]
    (square_lost 2 [0,1] [0] [2,3,2,4,0,4,2,3,2,0,1] (by decide) (by decide))
    (square_lost 2 [] [0,1] [2,3,2,4,0,4,2,3,2,0,1] (by decide) (by decide))
    (square_lost 2 [0,1,0] [2] [3,2,4,0,4,2,3,2,0,1] (by decide) (by decide))
    (square_lost 2 [0,1,0] [3,2] [4,0,4,2,3,2,0,1] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 0 4 2 3 1) (by decide) (lost_le (by decide : 2 <= 2) c36)))

theorem c74 : Lost 1 [0,1,0,2,3,2,4,3,4,2,3,2,4,3] :=
  step5 (n := 0) [0,1,0] [2,3,2,4,3,4,2,3,2,4,3]
    (square_lost 0 [0,1] [0] [2,3,2,4,3,4,2,3,2,4,3] (by decide) (by decide))
    (square_lost 0 [] [0,1] [2,3,2,4,3,4,2,3,2,4,3] (by decide) (by decide))
    (square_lost 0 [0,1,0] [2] [3,2,4,3,4,2,3,2,4,3] (by decide) (by decide))
    (square_lost 0 [0,1,0] [3,2] [4,3,4,2,3,2,4,3] (by decide) (by decide))
    (square_lost 0 [0,1,0] [4,2,3,2,4,3] [] (by decide) (by decide))

theorem c75 : Lost 7 [0,1,2,0,1,3,4,0,1,0,2,3,4,2,3] :=
  step5 (n := 6) [0,1,2,0,1,3,4,0,1,0] [2,3,4,2,3]
    (square_lost 6 [0,1,2,0,1,3,4,0,1] [0] [2,3,4,2,3] (by decide) (by decide))
    (square_lost 6 [0,1,2,0,1,3,4] [0,1] [2,3,4,2,3] (by decide) (by decide))
    (square_lost 6 [0,1,2,0,1,3,4,0,1,0] [2] [3,4,2,3] (by decide) (by decide))
    (lost_context [] [4,2,3] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 6 <= 6) c41)))
    (square_lost 6 [0,1,2,0,1,3,4,0,1,0] [4,2,3] [] (by decide) (by decide))

theorem c76 : Lost 3 [0,1,2,3,0,1,2,4,0,4,1,2,1,4,0] :=
  step5 (n := 2) [0,1,2,3,0,1,2] [4,0,4,1,2,1,4,0]
    (square_lost 2 [0,1,2,3,0,1,2] [0,4] [1,2,1,4,0] (by decide) (by decide))
    (lost_context [0,1,2] [] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 2 <= 2) (lost_reverse c36))))
    (square_lost 2 [0,1,2,3,0,1] [2] [4,0,4,1,2,1,4,0] (by decide) (by decide))
    (square_lost 2 [] [0,1,2,3] [4,0,4,1,2,1,4,0] (by decide) (by decide))
    (square_lost 2 [0,1,2,3,0,1,2] [4] [0,4,1,2,1,4,0] (by decide) (by decide))

theorem c77 : Lost 4 [0,1,0,2,0,1,3,4,3,2,1,2,3,4,3,0] :=
  step5 (n := 3) [0,1,0,2,0,1] [3,4,3,2,1,2,3,4,3,0]
    (lost_context [] [2,1,2,3,4,3,0] (lost_map (table 3 4 2 0 1) (by decide) (lost_le (by decide : 1 <= 3) (lost_reverse c0))))
    (square_lost 3 [0,1,0,2,0] [1] [3,4,3,2,1,2,3,4,3,0] (by decide) (by decide))
    (lost_context [0,1,0,2,0] [] (lost_map (table 0 2 3 4 1) (by decide) (lost_le (by decide : 3 <= 3) (lost_reverse c37))))
    (square_lost 3 [0,1,0,2,0,1] [3] [4,3,2,1,2,3,4,3,0] (by decide) (by decide))
    (square_lost 3 [0,1,0,2,0,1] [4,3] [2,1,2,3,4,3,0] (by decide) (by decide))

theorem c78 : Lost 2 [0,1,0,2,0,1,3,4,3,2,1,2,3,4,3,2] :=
  step5 (n := 1) [0,1,0,2,0,1] [3,4,3,2,1,2,3,4,3,2]
    (lost_context [] [2,1,2,3,4,3,2] (lost_map (table 3 4 2 0 1) (by decide) (lost_le (by decide : 1 <= 1) (lost_reverse c0))))
    (square_lost 1 [0,1,0,2,0] [1] [3,4,3,2,1,2,3,4,3,2] (by decide) (by decide))
    (square_lost 1 [0,1,0,2,0] [1,2,3,4,3,2] [] (by decide) (by decide))
    (square_lost 1 [0,1,0,2,0,1] [3] [4,3,2,1,2,3,4,3,2] (by decide) (by decide))
    (square_lost 1 [0,1,0,2,0,1] [4,3] [2,1,2,3,4,3,2] (by decide) (by decide))

theorem c79 : Lost 7 [0,1,0,2,0,1,3,4,3,2,1,4,3,0,4,3] :=
  step5 (n := 6) [0,1,0,2,0,1] [3,4,3,2,1,4,3,0,4,3]
    (lost_context [] [2,1,4,3,0,4,3] (lost_map (table 3 4 2 0 1) (by decide) (lost_le (by decide : 1 <= 6) (lost_reverse c0))))
    (square_lost 6 [0,1,0,2,0] [1] [3,4,3,2,1,4,3,0,4,3] (by decide) (by decide))
    (lost_context [0,1,0,2,0] [] (lost_map (table 3 4 0 2 1) (by decide) (lost_le (by decide : 6 <= 6) (lost_reverse c40))))
    (square_lost 6 [0,1,0,2,0,1] [3] [4,3,2,1,4,3,0,4,3] (by decide) (by decide))
    (square_lost 6 [0,1,0,2,0,1] [4,3] [2,1,4,3,0,4,3] (by decide) (by decide))

theorem c80 : Lost 6 [0,1,2,0,1,3,4,3,0,1,0,2,4,3,2,4] :=
  step5 (n := 5) [0,1,2,0,1,3,4,3,0,1,0] [2,4,3,2,4]
    (square_lost 5 [0,1,2,0,1,3,4,3,0,1] [0] [2,4,3,2,4] (by decide) (by decide))
    (square_lost 5 [0,1,2,0,1,3,4,3] [0,1] [2,4,3,2,4] (by decide) (by decide))
    (square_lost 5 [0,1,2,0,1,3,4,3,0,1,0] [2] [4,3,2,4] (by decide) (by decide))
    (square_lost 5 [0,1,2,0,1,3,4,3,0,1,0] [3,2,4] [] (by decide) (by decide))
    (lost_context [] [3,2,4] (lost_map (table 4 2 3 0 1) (by decide) (lost_le (by decide : 5 <= 5) (lost_reverse c39))))

theorem c81 : Lost 12 [0,1,2,0,3,0,1,2,4,3,4,1,2,1,4,3] :=
  step5 (n := 11) [0,1,2,0,3,0,1,2] [4,3,4,1,2,1,4,3]
    (lost_context [] [3,4,1,2,1,4,3] (lost_map (table 4 3 0 2 1) (by decide) (lost_le (by decide : 11 <= 11) (lost_reverse c32))))
    (lost_context [0,1,2] [] (lost_map (table 0 3 4 1 2) (by decide) (lost_le (by decide : 1 <= 11) c35)))
    (square_lost 11 [0,1,2,0,3,0,1] [2] [4,3,4,1,2,1,4,3] (by decide) (by decide))
    (square_lost 11 [0,1,2,0,3,0,1,2] [3,4] [1,2,1,4,3] (by decide) (by decide))
    (square_lost 11 [0,1,2,0,3,0,1,2] [4] [3,4,1,2,1,4,3] (by decide) (by decide))

theorem c82 : Lost 5 [0,1,0,2,3,2,4,0,4,2,3,2,0] :=
  step5 (n := 4) [0,1,0] [2,3,2,4,0,4,2,3,2,0]
    (square_lost 4 [0,1] [0] [2,3,2,4,0,4,2,3,2,0] (by decide) (by decide))
    (square_lost 4 [] [0,1] [2,3,2,4,0,4,2,3,2,0] (by decide) (by decide))
    (square_lost 4 [0,1,0] [2] [3,2,4,0,4,2,3,2,0] (by decide) (by decide))
    (square_lost 4 [0,1,0] [3,2] [4,0,4,2,3,2,0] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 0 2 3 4 1) (by decide) (lost_le (by decide : 4 <= 4) (lost_reverse c70))))

theorem c83 : Lost 2 [0,1,2,0,2,1,0,1,2,0,2,3,4] :=
  step5 (n := 1) [0,1,2,0,2,1,0,1,2,0,2] [3,4]
    (square_lost 1 [0,1,2,0,2,1,0,1] [2,0] [3,4] (by decide) (by decide))
    (square_lost 1 [] [0,1,2,0,2,1] [3,4] (by decide) (by decide))
    (square_lost 1 [0,1,2,0,2,1,0,1,2,0] [2] [3,4] (by decide) (by decide))
    (square_lost 1 [0,1,2,0,2,1,0,1,2,0,2] [3] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 3 2 0 1) (by decide) (lost_le (by decide : 1 <= 1) (lost_reverse c74))))

theorem c84 : Lost 8 [0,1,2,0,1,3,4,0,1,0,3,4,2,3] :=
  step5 (n := 7) [0,1,2,0,1,3,4,0,1,0] [3,4,2,3]
    (square_lost 7 [0,1,2,0,1,3,4,0,1] [0] [3,4,2,3] (by decide) (by decide))
    (square_lost 7 [0,1,2,0,1,3,4] [0,1] [3,4,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 7 <= 7) c75)))
    (square_lost 7 [0,1,2,0,1,3,4,0,1,0] [3] [4,2,3] (by decide) (by decide))
    (lost_context [] [4,2,3] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 6 <= 7) c40)))

theorem c85 : Lost 5 [0,1,2,3,0,1,2,0,4,1,2,1,4,0] :=
  step5 (n := 4) [0,1,2,3,0,1,2] [0,4,1,2,1,4,0]
    (square_lost 4 [0,1,2,3,0,1,2] [0] [4,1,2,1,4,0] (by decide) (by decide))
    (lost_context [0,1,2] [0] (lost_map (table 4 3 1 2 0) (by decide) (lost_le (by decide : 4 <= 4) (lost_reverse c18))))
    (square_lost 4 [0,1,2,3,0,1] [2] [0,4,1,2,1,4,0] (by decide) (by decide))
    (square_lost 4 [] [0,1,2,3] [0,4,1,2,1,4,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 3 <= 4) c76)))

theorem c86 : Lost 5 [0,1,0,2,0,3,4,3,2,1,2,3,4,3,0] :=
  step5 (n := 4) [0,1,0,2,0] [3,4,3,2,1,2,3,4,3,0]
    (square_lost 4 [0,1,0,2] [0] [3,4,3,2,1,2,3,4,3,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 4 <= 4) c77)))
    (square_lost 4 [0,1] [0,2] [3,4,3,2,1,2,3,4,3,0] (by decide) (by decide))
    (square_lost 4 [0,1,0,2,0] [3] [4,3,2,1,2,3,4,3,0] (by decide) (by decide))
    (square_lost 4 [0,1,0,2,0] [4,3] [2,1,2,3,4,3,0] (by decide) (by decide))

theorem c87 : Lost 3 [0,1,0,2,0,3,4,3,2,1,2,3,4,3,2] :=
  step5 (n := 2) [0,1,0,2,0] [3,4,3,2,1,2,3,4,3,2]
    (square_lost 2 [0,1,0,2] [0] [3,4,3,2,1,2,3,4,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 2 <= 2) c78)))
    (square_lost 2 [0,1] [0,2] [3,4,3,2,1,2,3,4,3,2] (by decide) (by decide))
    (square_lost 2 [0,1,0,2,0] [3] [4,3,2,1,2,3,4,3,2] (by decide) (by decide))
    (square_lost 2 [0,1,0,2,0] [4,3] [2,1,2,3,4,3,2] (by decide) (by decide))

theorem c88 : Lost 8 [0,1,0,2,0,3,4,3,2,1,4,3,0,4,3] :=
  step5 (n := 7) [0,1,0,2,0] [3,4,3,2,1,4,3,0,4,3]
    (square_lost 7 [0,1,0,2] [0] [3,4,3,2,1,4,3,0,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 7 <= 7) c79)))
    (square_lost 7 [0,1] [0,2] [3,4,3,2,1,4,3,0,4,3] (by decide) (by decide))
    (square_lost 7 [0,1,0,2,0] [3] [4,3,2,1,4,3,0,4,3] (by decide) (by decide))
    (square_lost 7 [0,1,0,2,0] [4,3] [2,1,4,3,0,4,3] (by decide) (by decide))

theorem c89 : Lost 7 [0,1,2,0,1,3,4,3,0,1,0,4,3,2,4] :=
  step5 (n := 6) [0,1,2,0,1,3,4,3,0,1,0] [4,3,2,4]
    (square_lost 6 [0,1,2,0,1,3,4,3,0,1] [0] [4,3,2,4] (by decide) (by decide))
    (square_lost 6 [0,1,2,0,1,3,4,3] [0,1] [4,3,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 6 <= 6) c80)))
    (lost_context [] [3,2,4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 4 <= 6) c38)))
    (square_lost 6 [0,1,2,0,1,3,4,3,0,1,0] [4] [3,2,4] (by decide) (by decide))

theorem c90 : Lost 5 [0,1,2,0,1,3,4,3,2,0,2,3,4,3,1] :=
  step5 (n := 4) [0,1,2,0,1] [3,4,3,2,0,2,3,4,3,1]
    (lost_context [0,1,2] [] (lost_map (table 0 1 3 4 2) (by decide) (lost_le (by decide : 4 <= 4) c71)))
    (square_lost 4 [0,1,2,0] [1] [3,4,3,2,0,2,3,4,3,1] (by decide) (by decide))
    (square_lost 4 [] [0,1,2] [3,4,3,2,0,2,3,4,3,1] (by decide) (by decide))
    (square_lost 4 [0,1,2,0,1] [3] [4,3,2,0,2,3,4,3,1] (by decide) (by decide))
    (square_lost 4 [0,1,2,0,1] [4,3] [2,0,2,3,4,3,1] (by decide) (by decide))

theorem c91 : Lost 2 [0,1,2,0,1,3,4,3,2,0,2,3,4,3,2] :=
  step5 (n := 1) [0,1,2,0,1] [3,4,3,2,0,2,3,4,3,2]
    (lost_context [0,1,2] [] (lost_map (table 0 1 3 4 2) (by decide) (lost_le (by decide : 1 <= 1) c72)))
    (square_lost 1 [0,1,2,0] [1] [3,4,3,2,0,2,3,4,3,2] (by decide) (by decide))
    (square_lost 1 [] [0,1,2] [3,4,3,2,0,2,3,4,3,2] (by decide) (by decide))
    (square_lost 1 [0,1,2,0,1] [3] [4,3,2,0,2,3,4,3,2] (by decide) (by decide))
    (square_lost 1 [0,1,2,0,1] [4,3] [2,0,2,3,4,3,2] (by decide) (by decide))

theorem c92 : Lost 13 [0,1,2,0,3,0,1,2,3,4,1,2,1,4,3] :=
  step5 (n := 12) [0,1,2,0,3,0,1,2] [3,4,1,2,1,4,3]
    (square_lost 12 [] [0,1,2,0,3] [4,1,2,1,4,3] (by decide) (by decide))
    (lost_context [0,1,2,0] [3] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 4 <= 12) (lost_reverse c20))))
    (square_lost 12 [0,1,2,0,3,0,1] [2] [3,4,1,2,1,4,3] (by decide) (by decide))
    (square_lost 12 [0,1,2,0,3,0,1,2] [3] [4,1,2,1,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 12 <= 12) c81)))

theorem c93 : Lost 5 [0,1,0,2,0,1,3,4,3,2,1,2,3,4,3,1] :=
  step5 (n := 4) [0,1,0,2,0,1] [3,4,3,2,1,2,3,4,3,1]
    (lost_context [] [2,1,2,3,4,3,1] (lost_map (table 3 4 2 0 1) (by decide) (lost_le (by decide : 1 <= 4) (lost_reverse c0))))
    (square_lost 4 [0,1,0,2,0] [1] [3,4,3,2,1,2,3,4,3,1] (by decide) (by decide))
    (lost_context [0,1,0,2,0] [] (lost_map (table 1 3 4 2 0) (by decide) (lost_le (by decide : 4 <= 4) (lost_reverse c70))))
    (square_lost 4 [0,1,0,2,0,1] [3] [4,3,2,1,2,3,4,3,1] (by decide) (by decide))
    (square_lost 4 [0,1,0,2,0,1] [4,3] [2,1,2,3,4,3,1] (by decide) (by decide))

theorem c94 : Lost 4 [0,1,2,0,1,3,4,3,2,0,2,3,4,3,0,1] :=
  step5 (n := 3) [0,1,2,0,1] [3,4,3,2,0,2,3,4,3,0,1]
    (lost_context [0,1,2] [] (lost_map (table 0 1 3 4 2) (by decide) (lost_le (by decide : 3 <= 3) c73)))
    (square_lost 3 [0,1,2,0] [1] [3,4,3,2,0,2,3,4,3,0,1] (by decide) (by decide))
    (square_lost 3 [] [0,1,2] [3,4,3,2,0,2,3,4,3,0,1] (by decide) (by decide))
    (square_lost 3 [0,1,2,0,1] [3] [4,3,2,0,2,3,4,3,0,1] (by decide) (by decide))
    (square_lost 3 [0,1,2,0,1] [4,3] [2,0,2,3,4,3,0,1] (by decide) (by decide))

theorem c95 : Lost 3 [0,1,2,0,2,1,0,1,2,0,2,3] :=
  step5 (n := 2) [0,1,2,0,2,1,0,1,2,0,2] [3]
    (square_lost 2 [0,1,2,0,2,1,0,1] [2,0] [3] (by decide) (by decide))
    (square_lost 2 [] [0,1,2,0,2,1] [3] (by decide) (by decide))
    (square_lost 2 [0,1,2,0,2,1,0,1,2,0] [2] [3] (by decide) (by decide))
    (square_lost 2 [0,1,2,0,2,1,0,1,2,0,2] [3] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 2 <= 2) c83)))

theorem c96 : Lost 6 [0,1,2,3,0,1,2,4,1,2,1,4,0] :=
  step5 (n := 5) [0,1,2,3,0,1,2] [4,1,2,1,4,0]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 5 <= 5) c85)))
    (square_lost 5 [0,1,2,3,0] [1,2,1,4] [0] (by decide) (by decide))
    (square_lost 5 [0,1,2,3,0,1] [2] [4,1,2,1,4,0] (by decide) (by decide))
    (square_lost 5 [] [0,1,2,3] [4,1,2,1,4,0] (by decide) (by decide))
    (square_lost 5 [0,1,2,3,0,1,2] [4] [1,2,1,4,0] (by decide) (by decide))

theorem c97 : Lost 9 [0,1,0,2,3,4,3,2,1,4,3,0,4,3] :=
  step5 (n := 8) [0,1,0,2] [3,4,3,2,1,4,3,0,4,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 8 <= 8) c88)))
    (lost_context [0] [] (lost_map (table 3 4 0 1 2) (by decide) (lost_le (by decide : 8 <= 8) (lost_reverse c84))))
    (square_lost 8 [0,1,0] [2] [3,4,3,2,1,4,3,0,4,3] (by decide) (by decide))
    (square_lost 8 [0,1,0,2] [3] [4,3,2,1,4,3,0,4,3] (by decide) (by decide))
    (square_lost 8 [0,1,0,2] [4,3] [2,1,4,3,0,4,3] (by decide) (by decide))

theorem c98 : Lost 14 [0,1,2,0,3,0,1,2,4,1,2,1,4,3] :=
  step5 (n := 13) [0,1,2,0,3,0,1,2] [4,1,2,1,4,3]
    (lost_context [] [1,2,1,4,3] (lost_map (table 4 3 0 2 1) (by decide) (lost_le (by decide : 11 <= 13) (lost_reverse c32))))
    (square_lost 13 [0,1,2,0,3,0] [1,2,1,4] [3] (by decide) (by decide))
    (square_lost 13 [0,1,2,0,3,0,1] [2] [4,1,2,1,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 13 <= 13) c92)))
    (square_lost 13 [0,1,2,0,3,0,1,2] [4] [1,2,1,4,3] (by decide) (by decide))

theorem c99 : Lost 6 [0,1,2,0,3,4,3,2,0,2,3,4,3,1] :=
  step5 (n := 5) [0,1,2,0] [3,4,3,2,0,2,3,4,3,1]
    (square_lost 5 [0,1,2] [0] [3,4,3,2,0,2,3,4,3,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 5 <= 5) c90)))
    (square_lost 5 [0,1] [2,0,2,3,4,3] [1] (by decide) (by decide))
    (square_lost 5 [0,1,2,0] [3] [4,3,2,0,2,3,4,3,1] (by decide) (by decide))
    (square_lost 5 [0,1,2,0] [4,3] [2,0,2,3,4,3,1] (by decide) (by decide))

theorem c100 : Lost 3 [0,1,2,0,3,4,3,2,0,2,3,4,3,2] :=
  step5 (n := 2) [0,1,2,0] [3,4,3,2,0,2,3,4,3,2]
    (square_lost 2 [0,1,2] [0] [3,4,3,2,0,2,3,4,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 2 <= 2) c91)))
    (square_lost 2 [0,1] [2,0,2,3,4,3] [2] (by decide) (by decide))
    (square_lost 2 [0,1,2,0] [3] [4,3,2,0,2,3,4,3,2] (by decide) (by decide))
    (square_lost 2 [0,1,2,0] [4,3] [2,0,2,3,4,3,2] (by decide) (by decide))

theorem c101 : Lost 6 [0,1,0,2,0,3,4,3,2,1,2,3,4,3,1] :=
  step5 (n := 5) [0,1,0,2,0] [3,4,3,2,1,2,3,4,3,1]
    (square_lost 5 [0,1,0,2] [0] [3,4,3,2,1,2,3,4,3,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 5 <= 5) c93)))
    (square_lost 5 [0,1] [0,2] [3,4,3,2,1,2,3,4,3,1] (by decide) (by decide))
    (square_lost 5 [0,1,0,2,0] [3] [4,3,2,1,2,3,4,3,1] (by decide) (by decide))
    (square_lost 5 [0,1,0,2,0] [4,3] [2,1,2,3,4,3,1] (by decide) (by decide))

theorem c102 : Lost 6 [0,1,2,0,1,3,4,3,2,0,2,3,4,3,0] :=
  step5 (n := 5) [0,1,2,0,1] [3,4,3,2,0,2,3,4,3,0]
    (lost_context [0,1,2] [] (lost_map (table 0 1 3 4 2) (by decide) (lost_le (by decide : 5 <= 5) c82)))
    (square_lost 5 [0,1,2,0] [1] [3,4,3,2,0,2,3,4,3,0] (by decide) (by decide))
    (square_lost 5 [] [0,1,2] [3,4,3,2,0,2,3,4,3,0] (by decide) (by decide))
    (square_lost 5 [0,1,2,0,1] [3] [4,3,2,0,2,3,4,3,0] (by decide) (by decide))
    (square_lost 5 [0,1,2,0,1] [4,3] [2,0,2,3,4,3,0] (by decide) (by decide))

theorem c103 : Lost 5 [0,1,2,0,3,4,3,2,0,2,3,4,3,0,1] :=
  step5 (n := 4) [0,1,2,0] [3,4,3,2,0,2,3,4,3,0,1]
    (square_lost 4 [0,1,2] [0] [3,4,3,2,0,2,3,4,3,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 4 <= 4) c94)))
    (square_lost 4 [0,1] [2,0,2,3,4,3] [0,1] (by decide) (by decide))
    (square_lost 4 [0,1,2,0] [3] [4,3,2,0,2,3,4,3,0,1] (by decide) (by decide))
    (square_lost 4 [0,1,2,0] [4,3] [2,0,2,3,4,3,0,1] (by decide) (by decide))

theorem c104 : Lost 6 [0,1,0,2,0,3,4,3,2,1,2,4,3,0,4,3] :=
  step5 (n := 5) [0,1,0,2,0,3,4,3,2,1,2] [4,3,0,4,3]
    (square_lost 5 [0,1,0,2,0,3,4,3,2,1,2] [0,4,3] [] (by decide) (by decide))
    (square_lost 5 [0,1,0,2,0,3,4,3] [2,1] [4,3,0,4,3] (by decide) (by decide))
    (square_lost 5 [0,1,0,2,0,3,4,3,2,1] [2] [4,3,0,4,3] (by decide) (by decide))
    (lost_context [] [4,3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 5 <= 5) c86)))
    (square_lost 5 [0,1,0,2,0,3,4,3,2,1,2] [4] [3,0,4,3] (by decide) (by decide))

theorem c105 : Lost 4 [0,1,0,2,1,2,0,1,0,2,1] :=
  step5 (n := 3) [] [0,1,0,2,1,2,0,1,0,2,1]
    (square_lost 3 [] [0] [1,0,2,1,2,0,1,0,2,1] (by decide) (by decide))
    (square_lost 3 [] [1,0] [2,1,2,0,1,0,2,1] (by decide) (by decide))
    (square_lost 3 [] [2,0,1,0,2,1] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 3 <= 3) (lost_reverse c95))))
    (lost_context [] [] (lost_map (table 1 2 0 4 3) (by decide) (lost_le (by decide : 3 <= 3) (lost_reverse c95))))

theorem c106 : Lost 10 [0,1,0,2,3,2,4,1,3,2,0,3,2] :=
  step5 (n := 9) [0,1,0] [2,3,2,4,1,3,2,0,3,2]
    (square_lost 9 [0,1] [0] [2,3,2,4,1,3,2,0,3,2] (by decide) (by decide))
    (square_lost 9 [] [0,1] [2,3,2,4,1,3,2,0,3,2] (by decide) (by decide))
    (square_lost 9 [0,1,0] [2] [3,2,4,1,3,2,0,3,2] (by decide) (by decide))
    (square_lost 9 [0,1,0] [3,2] [4,1,3,2,0,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 9 <= 9) c97)))

theorem c107 : Lost 7 [0,1,0,2,3,2,4,3,2,0,1,3,2,0] :=
  step5 (n := 6) [0,1,0] [2,3,2,4,3,2,0,1,3,2,0]
    (square_lost 6 [0,1] [0] [2,3,2,4,3,2,0,1,3,2,0] (by decide) (by decide))
    (square_lost 6 [] [0,1] [2,3,2,4,3,2,0,1,3,2,0] (by decide) (by decide))
    (square_lost 6 [0,1,0] [2] [3,2,4,3,2,0,1,3,2,0] (by decide) (by decide))
    (square_lost 6 [0,1,0] [3,2] [4,3,2,0,1,3,2,0] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 0 2 3 1 4) (by decide) (lost_le (by decide : 6 <= 6) (lost_reverse c96))))

theorem c108 : Lost 7 [0,1,0,2,3,4,3,2,1,2,3,4,3,0] :=
  step5 (n := 6) [0,1,0,2] [3,4,3,2,1,2,3,4,3,0]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 5 <= 6) c86)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 6 <= 6) c99)))
    (square_lost 6 [0,1,0] [2] [3,4,3,2,1,2,3,4,3,0] (by decide) (by decide))
    (square_lost 6 [0,1,0,2] [3] [4,3,2,1,2,3,4,3,0] (by decide) (by decide))
    (square_lost 6 [0,1,0,2] [4,3] [2,1,2,3,4,3,0] (by decide) (by decide))

theorem c109 : Lost 4 [0,1,0,2,3,4,3,2,1,2,3,4,3,2] :=
  step5 (n := 3) [0,1,0,2] [3,4,3,2,1,2,3,4,3,2]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 3 <= 3) c87)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 3 <= 3) c100)))
    (square_lost 3 [0,1,0] [2] [3,4,3,2,1,2,3,4,3,2] (by decide) (by decide))
    (square_lost 3 [0,1,0,2] [3] [4,3,2,1,2,3,4,3,2] (by decide) (by decide))
    (square_lost 3 [0,1,0,2] [4,3] [2,1,2,3,4,3,2] (by decide) (by decide))

theorem c110 : Lost 7 [0,1,2,0,3,4,3,2,0,2,3,4,3,0] :=
  step5 (n := 6) [0,1,2,0] [3,4,3,2,0,2,3,4,3,0]
    (square_lost 6 [0,1,2] [0] [3,4,3,2,0,2,3,4,3,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 6 <= 6) c102)))
    (square_lost 6 [0,1] [2,0,2,3,4,3] [0] (by decide) (by decide))
    (square_lost 6 [0,1,2,0] [3] [4,3,2,0,2,3,4,3,0] (by decide) (by decide))
    (square_lost 6 [0,1,2,0] [4,3] [2,0,2,3,4,3,0] (by decide) (by decide))

theorem c111 : Lost 15 [0,1,0,2,3,2,4,3,2,1,0,1,3,2,1] :=
  step5 (n := 14) [0,1,0] [2,3,2,4,3,2,1,0,1,3,2,1]
    (square_lost 14 [0,1] [0] [2,3,2,4,3,2,1,0,1,3,2,1] (by decide) (by decide))
    (square_lost 14 [] [0,1] [2,3,2,4,3,2,1,0,1,3,2,1] (by decide) (by decide))
    (square_lost 14 [0,1,0] [2] [3,2,4,3,2,1,0,1,3,2,1] (by decide) (by decide))
    (square_lost 14 [0,1,0] [3,2] [4,3,2,1,0,1,3,2,1] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 1 2 3 0 4) (by decide) (lost_le (by decide : 14 <= 14) (lost_reverse c98))))

theorem c112 : Lost 7 [0,1,0,2,3,4,3,2,1,2,3,4,3,1,0] :=
  step5 (n := 6) [0,1,0,2] [3,4,3,2,1,2,3,4,3,1,0]
    (lost_context [] [0] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 6 <= 6) c101)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 5 <= 6) c103)))
    (square_lost 6 [0,1,0] [2] [3,4,3,2,1,2,3,4,3,1,0] (by decide) (by decide))
    (square_lost 6 [0,1,0,2] [3] [4,3,2,1,2,3,4,3,1,0] (by decide) (by decide))
    (square_lost 6 [0,1,0,2] [4,3] [2,1,2,3,4,3,1,0] (by decide) (by decide))

theorem c113 : Lost 8 [0,1,0,2,3,4,3,2,1,2,4,3,0,4,3] :=
  step5 (n := 7) [0,1,0,2] [3,4,3,2,1,2,4,3,0,4,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 6 <= 7) c104)))
    (lost_context [0] [] (lost_map (table 3 4 0 2 1) (by decide) (lost_le (by decide : 7 <= 7) (lost_reverse c89))))
    (square_lost 7 [0,1,0] [2] [3,4,3,2,1,2,4,3,0,4,3] (by decide) (by decide))
    (square_lost 7 [0,1,0,2] [3] [4,3,2,1,2,4,3,0,4,3] (by decide) (by decide))
    (square_lost 7 [0,1,0,2] [4,3] [2,1,2,4,3,0,4,3] (by decide) (by decide))

theorem c114 : Lost 11 [0,1,2,0,1,3,4,0,1,0,3,2] :=
  step5 (n := 10) [0,1,2,0,1,3,4,0,1,0] [3,2]
    (square_lost 10 [0,1,2,0,1,3,4,0,1] [0] [3,2] (by decide) (by decide))
    (square_lost 10 [0,1,2,0,1,3,4] [0,1] [3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 3 0 1 4) (by decide) (lost_le (by decide : 10 <= 10) (lost_reverse c106))))
    (square_lost 10 [0,1,2,0,1,3,4,0,1,0] [3] [2] (by decide) (by decide))
    (lost_context [] [2] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 6 <= 10) c40)))

theorem c115 : Lost 8 [0,1,0,2,3,2,4,1,4,2,3,2,0] :=
  step5 (n := 7) [0,1,0] [2,3,2,4,1,4,2,3,2,0]
    (square_lost 7 [0,1] [0] [2,3,2,4,1,4,2,3,2,0] (by decide) (by decide))
    (square_lost 7 [] [0,1] [2,3,2,4,1,4,2,3,2,0] (by decide) (by decide))
    (square_lost 7 [0,1,0] [2] [3,2,4,1,4,2,3,2,0] (by decide) (by decide))
    (square_lost 7 [0,1,0] [3,2] [4,1,4,2,3,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 7 <= 7) c108)))

theorem c116 : Lost 5 [0,1,0,2,3,2,4,1,4,2,3,2,4] :=
  step5 (n := 4) [0,1,0] [2,3,2,4,1,4,2,3,2,4]
    (square_lost 4 [0,1] [0] [2,3,2,4,1,4,2,3,2,4] (by decide) (by decide))
    (square_lost 4 [] [0,1] [2,3,2,4,1,4,2,3,2,4] (by decide) (by decide))
    (square_lost 4 [0,1,0] [2] [3,2,4,1,4,2,3,2,4] (by decide) (by decide))
    (square_lost 4 [0,1,0] [3,2] [4,1,4,2,3,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 4 <= 4) c109)))

theorem c117 : Lost 8 [0,1,0,2,3,4,2,3,0,1,2,3,0] :=
  step5 (n := 7) [0,1,0] [2,3,4,2,3,0,1,2,3,0]
    (square_lost 7 [0,1] [0] [2,3,4,2,3,0,1,2,3,0] (by decide) (by decide))
    (square_lost 7 [] [0,1] [2,3,4,2,3,0,1,2,3,0] (by decide) (by decide))
    (square_lost 7 [0,1,0] [2] [3,4,2,3,0,1,2,3,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 7 <= 7) c107)))
    (square_lost 7 [0,1,0] [4,2,3] [0,1,2,3,0] (by decide) (by decide))

theorem c118 : Lost 8 [0,1,0,2,3,2,4,1,4,2,3,2,1,0] :=
  step5 (n := 7) [0,1,0] [2,3,2,4,1,4,2,3,2,1,0]
    (square_lost 7 [0,1] [0] [2,3,2,4,1,4,2,3,2,1,0] (by decide) (by decide))
    (square_lost 7 [] [0,1] [2,3,2,4,1,4,2,3,2,1,0] (by decide) (by decide))
    (square_lost 7 [0,1,0] [2] [3,2,4,1,4,2,3,2,1,0] (by decide) (by decide))
    (square_lost 7 [0,1,0] [3,2] [4,1,4,2,3,2,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 7 <= 7) c112)))

theorem c119 : Lost 9 [0,1,0,2,3,2,4,1,4,3,2,0,3,2] :=
  step5 (n := 8) [0,1,0] [2,3,2,4,1,4,3,2,0,3,2]
    (square_lost 8 [0,1] [0] [2,3,2,4,1,4,3,2,0,3,2] (by decide) (by decide))
    (square_lost 8 [] [0,1] [2,3,2,4,1,4,3,2,0,3,2] (by decide) (by decide))
    (square_lost 8 [0,1,0] [2] [3,2,4,1,4,3,2,0,3,2] (by decide) (by decide))
    (square_lost 8 [0,1,0] [3,2] [4,1,4,3,2,0,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 8 <= 8) c113)))

theorem c120 : Lost 16 [0,1,0,2,3,4,2,3,1,0,1,2,3,1] :=
  step5 (n := 15) [0,1,0] [2,3,4,2,3,1,0,1,2,3,1]
    (square_lost 15 [0,1] [0] [2,3,4,2,3,1,0,1,2,3,1] (by decide) (by decide))
    (square_lost 15 [] [0,1] [2,3,4,2,3,1,0,1,2,3,1] (by decide) (by decide))
    (square_lost 15 [0,1,0] [2] [3,4,2,3,1,0,1,2,3,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 15 <= 15) c111)))
    (square_lost 15 [0,1,0] [4,2,3] [1,0,1,2,3,1] (by decide) (by decide))

theorem c121 : Lost 8 [0,1,0,2,3,4,3,2,1,2,3,4,3,1] :=
  step5 (n := 7) [0,1,0,2] [3,4,3,2,1,2,3,4,3,1]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 6 <= 7) c101)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 7 <= 7) c110)))
    (square_lost 7 [0,1,0] [2] [3,4,3,2,1,2,3,4,3,1] (by decide) (by decide))
    (square_lost 7 [0,1,0,2] [3] [4,3,2,1,2,3,4,3,1] (by decide) (by decide))
    (square_lost 7 [0,1,0,2] [4,3] [2,1,2,3,4,3,1] (by decide) (by decide))

theorem c122 : Lost 6 [0,1,2,1,0,3,0,1,2,1,3,4] :=
  step5 (n := 5) [0,1,2,1,0,3,0,1,2,1] [3,4]
    (square_lost 5 [] [0,1,2,1,0,3] [4] (by decide) (by decide))
    (square_lost 5 [0,1,2,1,0,3,0,1,2] [1] [3,4] (by decide) (by decide))
    (square_lost 5 [0,1,2,1,0,3,0] [1,2] [3,4] (by decide) (by decide))
    (square_lost 5 [0,1,2,1,0,3,0,1,2,1] [3] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 3 1 2 0) (by decide) (lost_le (by decide : 5 <= 5) (lost_reverse c116))))

theorem c123 : Lost 9 [0,1,2,1,3,4,3,1,2,1,4,0] :=
  step5 (n := 8) [0,1,2,1,3,4,3,1,2,1] [4,0]
    (lost_context [] [] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 8 <= 8) (lost_reverse c115))))
    (square_lost 8 [0,1,2,1,3,4,3,1,2] [1] [4,0] (by decide) (by decide))
    (square_lost 8 [0,1,2,1,3,4,3] [1,2] [4,0] (by decide) (by decide))
    (lost_context [] [0] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 3 <= 8) c37)))
    (square_lost 8 [0,1,2,1,3,4,3,1,2,1] [4] [0] (by decide) (by decide))

theorem c124 : Lost 12 [0,1,0,2,3,2,1,4,3,2,0,3,2] :=
  step5 (n := 11) [0,1,0] [2,3,2,1,4,3,2,0,3,2]
    (square_lost 11 [0,1] [0] [2,3,2,1,4,3,2,0,3,2] (by decide) (by decide))
    (square_lost 11 [] [0,1] [2,3,2,1,4,3,2,0,3,2] (by decide) (by decide))
    (square_lost 11 [0,1,0] [2] [3,2,1,4,3,2,0,3,2] (by decide) (by decide))
    (square_lost 11 [0,1,0] [3,2] [1,4,3,2,0,3,2] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 2 3 0 4 1) (by decide) (lost_le (by decide : 11 <= 11) (lost_reverse c114))))

theorem c125 : Lost 9 [0,1,0,2,3,2,4,1,4,2,3,2,1] :=
  step5 (n := 8) [0,1,0] [2,3,2,4,1,4,2,3,2,1]
    (square_lost 8 [0,1] [0] [2,3,2,4,1,4,2,3,2,1] (by decide) (by decide))
    (square_lost 8 [] [0,1] [2,3,2,4,1,4,2,3,2,1] (by decide) (by decide))
    (square_lost 8 [0,1,0] [2] [3,2,4,1,4,2,3,2,1] (by decide) (by decide))
    (square_lost 8 [0,1,0] [3,2] [4,1,4,2,3,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 8 <= 8) c121)))

theorem c126 : Lost 10 [0,1,2,0,1,3,4,3,0,1,0,4,2] :=
  step5 (n := 9) [0,1,2,0,1,3,4,3,0,1,0] [4,2]
    (square_lost 9 [0,1,2,0,1,3,4,3,0,1] [0] [4,2] (by decide) (by decide))
    (square_lost 9 [0,1,2,0,1,3,4,3] [0,1] [4,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 4 0 1 3) (by decide) (lost_le (by decide : 9 <= 9) (lost_reverse c119))))
    (lost_context [] [2] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 4 <= 9) c38)))
    (square_lost 9 [0,1,2,0,1,3,4,3,0,1,0] [4] [2] (by decide) (by decide))

theorem c127 : Lost 9 [0,1,2,3,2,4,1,4,2,3,2,1,0] :=
  step5 (n := 8) [0,1] [2,3,2,4,1,4,2,3,2,1,0]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 8 <= 8) c118)))
    (square_lost 8 [0] [1] [2,3,2,4,1,4,2,3,2,1,0] (by decide) (by decide))
    (square_lost 8 [0,1] [2] [3,2,4,1,4,2,3,2,1,0] (by decide) (by decide))
    (square_lost 8 [0,1] [3,2] [4,1,4,2,3,2,1,0] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 4 2 3 0) (by decide) (lost_le (by decide : 2 <= 8) c36)))

theorem c128 : Lost 12 [0,1,2,0,3,0,1,2,4,3,4,1,2,1,0] :=
  step5 (n := 11) [0,1,2,0,3,0,1,2] [4,3,4,1,2,1,0]
    (lost_context [] [3,4,1,2,1,0] (lost_map (table 4 3 0 2 1) (by decide) (lost_le (by decide : 11 <= 11) (lost_reverse c32))))
    (lost_context [0,1,2] [] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 8 <= 11) c115)))
    (square_lost 11 [0,1,2,0,3,0,1] [2] [4,3,4,1,2,1,0] (by decide) (by decide))
    (square_lost 11 [0,1,2,0,3,0,1,2] [3,4] [1,2,1,0] (by decide) (by decide))
    (square_lost 11 [0,1,2,0,3,0,1,2] [4] [3,4,1,2,1,0] (by decide) (by decide))

theorem c129 : Lost 12 [0,1,2,0,3,0,1,2,4,3,4,1,2,1,4] :=
  step5 (n := 11) [0,1,2,0,3,0,1,2] [4,3,4,1,2,1,4]
    (lost_context [] [3,4,1,2,1,4] (lost_map (table 4 3 0 2 1) (by decide) (lost_le (by decide : 11 <= 11) (lost_reverse c32))))
    (lost_context [0,1,2] [] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 5 <= 11) c116)))
    (square_lost 11 [0,1,2,0,3,0,1] [2] [4,3,4,1,2,1,4] (by decide) (by decide))
    (square_lost 11 [0,1,2,0,3,0,1,2] [3,4] [1,2,1,4] (by decide) (by decide))
    (square_lost 11 [0,1,2,0,3,0,1,2] [4] [3,4,1,2,1,4] (by decide) (by decide))

theorem c130 : Lost 9 [0,1,0,2,3,2,4,1,4,3,2,1,0,3,2,1] :=
  step5 (n := 8) [0,1,0,2,3,2,4,1,4] [3,2,1,0,3,2,1]
    (square_lost 8 [0,1,0,2,3,2,4,1,4] [0,3,2,1] [] (by decide) (by decide))
    (square_lost 8 [0,1,0,2,3,2] [4,1] [3,2,1,0,3,2,1] (by decide) (by decide))
    (lost_context [] [3,2,1] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 8 <= 8) c118)))
    (square_lost 8 [0,1,0,2,3,2,4,1,4] [3] [2,1,0,3,2,1] (by decide) (by decide))
    (square_lost 8 [0,1,0,2,3,2,4,1] [4] [3,2,1,0,3,2,1] (by decide) (by decide))

theorem c131 : Lost 10 [0,1,0,2,3,2,1,4,1,2,3,2,0] :=
  step5 (n := 9) [0,1,0] [2,3,2,1,4,1,2,3,2,0]
    (square_lost 9 [0,1] [0] [2,3,2,1,4,1,2,3,2,0] (by decide) (by decide))
    (square_lost 9 [] [0,1] [2,3,2,1,4,1,2,3,2,0] (by decide) (by decide))
    (square_lost 9 [0,1,0] [2] [3,2,1,4,1,2,3,2,0] (by decide) (by decide))
    (square_lost 9 [0,1,0] [3,2] [1,4,1,2,3,2,0] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 0 2 3 1 4) (by decide) (lost_le (by decide : 9 <= 9) (lost_reverse c123))))

theorem c132 : Lost 7 [0,1,0,2,3,2,1,4,1,2,3,2,1] :=
  step5 (n := 6) [0,1,0] [2,3,2,1,4,1,2,3,2,1]
    (square_lost 6 [0,1] [0] [2,3,2,1,4,1,2,3,2,1] (by decide) (by decide))
    (square_lost 6 [] [0,1] [2,3,2,1,4,1,2,3,2,1] (by decide) (by decide))
    (square_lost 6 [0,1,0] [2] [3,2,1,4,1,2,3,2,1] (by decide) (by decide))
    (square_lost 6 [0,1,0] [3,2] [1,4,1,2,3,2,1] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 1 2 3 4 0) (by decide) (lost_le (by decide : 6 <= 6) (lost_reverse c122))))

theorem c133 : Lost 13 [0,1,2,0,1,3,4,0,1,0,4,2,3] :=
  step5 (n := 12) [0,1,2,0,1,3,4,0,1,0] [4,2,3]
    (square_lost 12 [0,1,2,0,1,3,4,0,1] [0] [4,2,3] (by decide) (by decide))
    (square_lost 12 [0,1,2,0,1,3,4] [0,1] [4,2,3] (by decide) (by decide))
    (lost_context [] [3] (lost_map (table 2 4 0 1 3) (by decide) (lost_le (by decide : 12 <= 12) (lost_reverse c124))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 8 <= 12) c84)))
    (square_lost 12 [0,1,2,0,1,3,4,0,1,0] [4] [2,3] (by decide) (by decide))

theorem c134 : Lost 11 [0,1,0,2,3,2,1,4,1,3,2,0,3,2] :=
  step5 (n := 10) [0,1,0] [2,3,2,1,4,1,3,2,0,3,2]
    (square_lost 10 [0,1] [0] [2,3,2,1,4,1,3,2,0,3,2] (by decide) (by decide))
    (square_lost 10 [] [0,1] [2,3,2,1,4,1,3,2,0,3,2] (by decide) (by decide))
    (square_lost 10 [0,1,0] [2] [3,2,1,4,1,3,2,0,3,2] (by decide) (by decide))
    (square_lost 10 [0,1,0] [3,2] [1,4,1,3,2,0,3,2] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 2 3 0 1 4) (by decide) (lost_le (by decide : 10 <= 10) (lost_reverse c126))))

theorem c135 : Lost 13 [0,1,2,0,3,0,1,2,3,4,1,2,1,0] :=
  step5 (n := 12) [0,1,2,0,3,0,1,2] [3,4,1,2,1,0]
    (square_lost 12 [] [0,1,2,0,3] [4,1,2,1,0] (by decide) (by decide))
    (lost_context [0,1,2,0] [] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 4 <= 12) (lost_reverse c19))))
    (square_lost 12 [0,1,2,0,3,0,1] [2] [3,4,1,2,1,0] (by decide) (by decide))
    (square_lost 12 [0,1,2,0,3,0,1,2] [3] [4,1,2,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 12 <= 12) c128)))

theorem c136 : Lost 13 [0,1,2,0,3,0,1,2,3,4,1,2,1,4] :=
  step5 (n := 12) [0,1,2,0,3,0,1,2] [3,4,1,2,1,4]
    (square_lost 12 [] [0,1,2,0,3] [4,1,2,1,4] (by decide) (by decide))
    (lost_context [0,1,2,0] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 4 <= 12) (lost_reverse c20))))
    (square_lost 12 [0,1,2,0,3,0,1] [2] [3,4,1,2,1,4] (by decide) (by decide))
    (square_lost 12 [0,1,2,0,3,0,1,2] [3] [4,1,2,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 12 <= 12) c129)))

theorem c137 : Lost 7 [0,1,2,1,0,3,0,2,1,3,4,2,1,3] :=
  step5 (n := 6) [0,1,2,1,0,3,0] [2,1,3,4,2,1,3]
    (square_lost 6 [0,1,2,1,0,3] [0] [2,1,3,4,2,1,3] (by decide) (by decide))
    (lost_context [] [2,1,3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 6 <= 6) c122)))
    (square_lost 6 [0,1,2,1,0,3,0] [2] [1,3,4,2,1,3] (by decide) (by decide))
    (square_lost 6 [0,1,2,1] [0,3] [2,1,3,4,2,1,3] (by decide) (by decide))
    (square_lost 6 [0,1,2,1,0,3,0] [4,2,1,3] [] (by decide) (by decide))

theorem c138 : Lost 10 [0,1,2,1,3,4,3,2,1,4,0,2,1,4] :=
  step5 (n := 9) [0,1,2,1,3,4,3] [2,1,4,0,2,1,4]
    (square_lost 9 [0,1,2,1,3,4,3] [0,2,1,4] [] (by decide) (by decide))
    (lost_context [] [2,1,4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 9 <= 9) c123)))
    (square_lost 9 [0,1,2,1,3,4,3] [2] [1,4,0,2,1,4] (by decide) (by decide))
    (square_lost 9 [0,1,2,1,3,4] [3] [2,1,4,0,2,1,4] (by decide) (by decide))
    (square_lost 9 [0,1,2,1] [3,4] [2,1,4,0,2,1,4] (by decide) (by decide))

theorem c139 : Lost 10 [0,1,0,2,3,2,4,1,3,2,1,0,3,2,1] :=
  step5 (n := 9) [0,1,0,2,3,2,4,1] [3,2,1,0,3,2,1]
    (square_lost 9 [0,1,0,2,3,2,4] [1,0,3,2] [1] (by decide) (by decide))
    (square_lost 9 [0,1,0,2,3,2,4] [1] [3,2,1,0,3,2,1] (by decide) (by decide))
    (lost_context [0,1] [0,3,2,1] (lost_map (table 0 4 2 3 1) (by decide) (lost_le (by decide : 5 <= 9) c22)))
    (square_lost 9 [0,1,0,2,3,2,4,1] [3] [2,1,0,3,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 9 <= 9) c130)))

theorem c140 : Lost 12 [0,1,2,0,3,0,1,2,4,3,4,1,2,1,3] :=
  step5 (n := 11) [0,1,2,0,3,0,1,2] [4,3,4,1,2,1,3]
    (lost_context [] [3,4,1,2,1,3] (lost_map (table 4 3 0 2 1) (by decide) (lost_le (by decide : 11 <= 11) (lost_reverse c32))))
    (lost_context [0,1,2] [] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 9 <= 11) c125)))
    (square_lost 11 [0,1,2,0,3,0,1] [2] [4,3,4,1,2,1,3] (by decide) (by decide))
    (square_lost 11 [0,1,2,0,3,0,1,2] [3,4] [1,2,1,3] (by decide) (by decide))
    (square_lost 11 [0,1,2,0,3,0,1,2] [4] [3,4,1,2,1,3] (by decide) (by decide))

theorem c141 : Lost 10 [0,1,2,3,0,1,2,4,0,4,1,2,1,0,3] :=
  step5 (n := 9) [0,1,2,3,0,1,2] [4,0,4,1,2,1,0,3]
    (square_lost 9 [0,1,2,3,0,1,2] [0,4] [1,2,1,0,3] (by decide) (by decide))
    (lost_context [0,1,2] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 9 <= 9) c127)))
    (square_lost 9 [0,1,2,3,0,1] [2] [4,0,4,1,2,1,0,3] (by decide) (by decide))
    (square_lost 9 [] [0,1,2,3] [4,0,4,1,2,1,0,3] (by decide) (by decide))
    (square_lost 9 [0,1,2,3,0,1,2] [4] [0,4,1,2,1,0,3] (by decide) (by decide))

theorem c142 : Lost 14 [0,1,2,0,1,3,4,0,1,0,2,3] :=
  step5 (n := 13) [0,1,2,0,1,3,4,0,1,0] [2,3]
    (square_lost 13 [0,1,2,0,1,3,4,0,1] [0] [2,3] (by decide) (by decide))
    (square_lost 13 [0,1,2,0,1,3,4] [0,1] [2,3] (by decide) (by decide))
    (square_lost 13 [0,1,2,0,1,3,4,0,1,0] [2] [3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 6 <= 13) c41)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 13 <= 13) c133)))

theorem c143 : Lost 14 [0,1,2,0,3,0,1,2,4,1,2,1,0] :=
  step5 (n := 13) [0,1,2,0,3,0,1,2] [4,1,2,1,0]
    (lost_context [] [1,2,1,0] (lost_map (table 4 3 0 2 1) (by decide) (lost_le (by decide : 11 <= 13) (lost_reverse c32))))
    (lost_context [0,1,2] [0] (lost_map (table 0 3 4 1 2) (by decide) (lost_le (by decide : 1 <= 13) c0)))
    (square_lost 13 [0,1,2,0,3,0,1] [2] [4,1,2,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 13 <= 13) c135)))
    (square_lost 13 [0,1,2,0,3,0,1,2] [4] [1,2,1,0] (by decide) (by decide))

theorem c144 : Lost 14 [0,1,2,0,3,0,1,2,4,1,2,1,4] :=
  step5 (n := 13) [0,1,2,0,3,0,1,2] [4,1,2,1,4]
    (lost_context [] [1,2,1,4] (lost_map (table 4 3 0 2 1) (by decide) (lost_le (by decide : 11 <= 13) (lost_reverse c32))))
    (square_lost 13 [0,1,2,0,3,0] [1,2,1,4] [] (by decide) (by decide))
    (square_lost 13 [0,1,2,0,3,0,1] [2] [4,1,2,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 13 <= 13) c136)))
    (square_lost 13 [0,1,2,0,3,0,1,2] [4] [1,2,1,4] (by decide) (by decide))

theorem c145 : Lost 8 [0,1,2,1,0,3,0,1,2,1,0,4,3] :=
  step5 (n := 7) [0,1,2,1,0,3,0,1,2,1] [0,4,3]
    (square_lost 7 [0,1,2,1,0,3,0,1,2,1] [0] [4,3] (by decide) (by decide))
    (square_lost 7 [0,1,2,1,0,3,0,1,2] [1] [0,4,3] (by decide) (by decide))
    (square_lost 7 [0,1,2,1,0,3,0] [1,2] [0,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 4 0 1 2) (by decide) (lost_le (by decide : 3 <= 7) (lost_reverse c100))))
    (lost_context [] [3] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 7 <= 7) (lost_reverse c132))))

theorem c146 : Lost 8 [0,1,2,1,0,3,2,1,3,4,2,1,3] :=
  step5 (n := 7) [0,1,2,1,0,3] [2,1,3,4,2,1,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 7 <= 7) c137)))
    (lost_context [] [2,1,3] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 4 <= 7) c18)))
    (square_lost 7 [0,1,2,1,0,3] [2] [1,3,4,2,1,3] (by decide) (by decide))
    (square_lost 7 [0,1,2,1,0] [3] [2,1,3,4,2,1,3] (by decide) (by decide))
    (square_lost 7 [0,1,2,1,0] [3,4,2,1] [3] (by decide) (by decide))

theorem c147 : Lost 11 [0,1,2,1,3,4,2,1,4,0,2,1,4] :=
  step5 (n := 10) [0,1,2,1,3,4] [2,1,4,0,2,1,4]
    (square_lost 10 [0,1,2,1,3] [4,0,2,1] [4] (by decide) (by decide))
    (lost_context [] [0,2,1,4] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 5 <= 10) c22)))
    (square_lost 10 [0,1,2,1,3,4] [2] [1,4,0,2,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 10 <= 10) c138)))
    (square_lost 10 [0,1,2,1,3] [4] [2,1,4,0,2,1,4] (by decide) (by decide))

theorem c148 : Lost 11 [0,1,2,1,3,4,3,1,2,1,3,0,4] :=
  step5 (n := 10) [0,1,2,1,3,4,3,1,2,1] [3,0,4]
    (lost_context [] [4] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 10 <= 10) (lost_reverse c131))))
    (square_lost 10 [0,1,2,1,3,4,3,1,2] [1] [3,0,4] (by decide) (by decide))
    (square_lost 10 [0,1,2,1,3,4,3] [1,2] [3,0,4] (by decide) (by decide))
    (square_lost 10 [0,1,2,1,3,4,3,1,2,1] [3] [0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 0 3 1 2) (by decide) (lost_le (by decide : 6 <= 10) (lost_reverse c99))))

theorem c149 : Lost 11 [0,1,0,2,3,2,4,3,2,1,0,3,2,1] :=
  step5 (n := 10) [0,1,0,2,3,2,4] [3,2,1,0,3,2,1]
    (square_lost 10 [0,1,0,2,3,2,4] [0,3,2,1] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 10 <= 10) c139)))
    (lost_context [] [1,0,3,2,1] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 1 <= 10) c0)))
    (square_lost 10 [0,1,0,2,3,2,4] [3] [2,1,0,3,2,1] (by decide) (by decide))
    (square_lost 10 [0,1,0,2,3,2] [4] [3,2,1,0,3,2,1] (by decide) (by decide))

theorem c150 : Lost 12 [0,1,2,0,1,3,4,3,0,1,0,3,2,4] :=
  step5 (n := 11) [0,1,2,0,1,3,4,3,0,1,0] [3,2,4]
    (square_lost 11 [0,1,2,0,1,3,4,3,0,1] [0] [3,2,4] (by decide) (by decide))
    (square_lost 11 [0,1,2,0,1,3,4,3] [0,1] [3,2,4] (by decide) (by decide))
    (lost_context [] [4] (lost_map (table 2 3 0 1 4) (by decide) (lost_le (by decide : 11 <= 11) (lost_reverse c134))))
    (square_lost 11 [0,1,2,0,1,3,4,3,0,1,0] [3] [2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 7 <= 11) c89)))

theorem c151 : Lost 13 [0,1,2,0,3,0,1,2,3,4,1,2,1,3] :=
  step5 (n := 12) [0,1,2,0,3,0,1,2] [3,4,1,2,1,3]
    (square_lost 12 [] [0,1,2,0,3] [4,1,2,1,3] (by decide) (by decide))
    (lost_context [0,1,2] [] (lost_map (table 0 3 4 1 2) (by decide) (lost_le (by decide : 1 <= 12) c3)))
    (square_lost 12 [0,1,2,0,3,0,1] [2] [3,4,1,2,1,3] (by decide) (by decide))
    (square_lost 12 [0,1,2,0,3,0,1,2] [3] [4,1,2,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 12 <= 12) c140)))

theorem c152 : Lost 11 [0,1,2,3,0,1,2,0,4,1,2,1,0,3] :=
  step5 (n := 10) [0,1,2,3,0,1,2] [0,4,1,2,1,0,3]
    (square_lost 10 [0,1,2,3,0,1,2] [0] [4,1,2,1,0,3] (by decide) (by decide))
    (lost_context [0,1,2] [3] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 2 <= 10) (lost_reverse c7))))
    (square_lost 10 [0,1,2,3,0,1] [2] [0,4,1,2,1,0,3] (by decide) (by decide))
    (square_lost 10 [] [0,1,2,3] [0,4,1,2,1,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 10 <= 10) c141)))

theorem c153 : Lost 15 [0,1,2,0,1,3,4,0,1,0,3] :=
  step5 (n := 14) [0,1,2,0,1,3,4,0,1,0] [3]
    (square_lost 14 [0,1,2,0,1,3,4,0,1] [0] [3] (by decide) (by decide))
    (square_lost 14 [0,1,2,0,1,3,4] [0,1] [3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 14 <= 14) c142)))
    (square_lost 14 [0,1,2,0,1,3,4,0,1,0] [3] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 6 <= 14) c40)))

theorem c154 : Lost 9 [0,1,2,1,0,2,1,3,4,2,1,3] :=
  step5 (n := 8) [0,1,2,1,0] [2,1,3,4,2,1,3]
    (square_lost 8 [0,1,2,1] [0] [2,1,3,4,2,1,3] (by decide) (by decide))
    (square_lost 8 [] [0,1,2,1] [3,4,2,1,3] (by decide) (by decide))
    (square_lost 8 [0,1,2,1,0] [2] [1,3,4,2,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 8 <= 8) c146)))
    (square_lost 8 [0,1,2,1,0] [4,2,1,3] [] (by decide) (by decide))

theorem c155 : Lost 9 [0,1,2,1,0,3,0,1,2,1,4,3] :=
  step5 (n := 8) [0,1,2,1,0,3,0,1,2,1] [4,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 8 <= 8) c145)))
    (square_lost 8 [0,1,2,1,0,3,0,1,2] [1] [4,3] (by decide) (by decide))
    (square_lost 8 [0,1,2,1,0,3,0] [1,2] [4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 4 1 2 0) (by decide) (lost_le (by decide : 1 <= 8) (lost_reverse c72))))
    (square_lost 8 [0,1,2,1,0,3,0,1,2,1] [4] [3] (by decide) (by decide))

theorem c156 : Lost 12 [0,1,2,1,3,2,1,4,0,2,1,4] :=
  step5 (n := 11) [0,1,2,1,3] [2,1,4,0,2,1,4]
    (square_lost 11 [0,1,2,1,3] [0,2,1,4] [] (by decide) (by decide))
    (lost_context [0] [2,1,4] (lost_map (table 1 2 3 0 4) (by decide) (lost_le (by decide : 2 <= 11) c5)))
    (square_lost 11 [0,1,2,1,3] [2] [1,4,0,2,1,4] (by decide) (by decide))
    (square_lost 11 [0,1,2,1] [3] [2,1,4,0,2,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 11 <= 11) c147)))

theorem c157 : Lost 12 [0,1,2,1,3,4,3,1,2,1,0,4] :=
  step5 (n := 11) [0,1,2,1,3,4,3,1,2,1] [0,4]
    (square_lost 11 [0,1,2,1,3,4,3,1,2,1] [0] [4] (by decide) (by decide))
    (square_lost 11 [0,1,2,1,3,4,3,1,2] [1] [0,4] (by decide) (by decide))
    (square_lost 11 [0,1,2,1,3,4,3] [1,2] [0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 11 <= 11) c148)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 4 <= 11) (lost_reverse c71))))

theorem c158 : Lost 12 [0,1,0,2,3,4,2,3,1,0,2,3,1] :=
  step5 (n := 11) [0,1,0] [2,3,4,2,3,1,0,2,3,1]
    (square_lost 11 [0,1] [0] [2,3,4,2,3,1,0,2,3,1] (by decide) (by decide))
    (square_lost 11 [] [0,1] [2,3,4,2,3,1,0,2,3,1] (by decide) (by decide))
    (square_lost 11 [0,1,0] [2] [3,4,2,3,1,0,2,3,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 11 <= 11) c149)))
    (square_lost 11 [0,1,0] [4,2,3] [1,0,2,3,1] (by decide) (by decide))

theorem c159 : Lost 13 [0,1,2,0,1,3,4,3,0,1,0,2,4] :=
  step5 (n := 12) [0,1,2,0,1,3,4,3,0,1,0] [2,4]
    (square_lost 12 [0,1,2,0,1,3,4,3,0,1] [0] [2,4] (by decide) (by decide))
    (square_lost 12 [0,1,2,0,1,3,4,3] [0,1] [2,4] (by decide) (by decide))
    (square_lost 12 [0,1,2,0,1,3,4,3,0,1,0] [2] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 12 <= 12) c150)))
    (lost_context [] [] (lost_map (table 4 2 3 0 1) (by decide) (lost_le (by decide : 5 <= 12) (lost_reverse c39))))

theorem c160 : Lost 17 [0,1,2,0,3,0,1,2,4,1,2,0,3] :=
  step5 (n := 16) [0,1,2,0,3,0,1,2,4,1,2] [0,3]
    (square_lost 16 [0,1,2,0,3,0,1,2,4,1,2] [0] [3] (by decide) (by decide))
    (lost_context [] [3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 14 <= 16) c143)))
    (square_lost 16 [0,1,2,0,3,0,1,2,4,1] [2] [0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 0 2 1 4) (by decide) (lost_le (by decide : 16 <= 16) (lost_reverse c120))))
    (square_lost 16 [0,1,2,0,3,0] [1,2,4] [0,3] (by decide) (by decide))

theorem c161 : Lost 14 [0,1,2,0,3,0,1,2,4,1,2,1,3] :=
  step5 (n := 13) [0,1,2,0,3,0,1,2] [4,1,2,1,3]
    (lost_context [] [1,2,1,3] (lost_map (table 4 3 0 2 1) (by decide) (lost_le (by decide : 11 <= 13) (lost_reverse c32))))
    (lost_context [0,1,2] [3] (lost_map (table 0 3 4 1 2) (by decide) (lost_le (by decide : 1 <= 13) c0)))
    (square_lost 13 [0,1,2,0,3,0,1] [2] [4,1,2,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 13 <= 13) c151)))
    (square_lost 13 [0,1,2,0,3,0,1,2] [4] [1,2,1,3] (by decide) (by decide))

theorem c162 : Lost 12 [0,1,2,3,0,1,2,4,1,2,1,0,3] :=
  step5 (n := 11) [0,1,2,3,0,1,2] [4,1,2,1,0,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 11 <= 11) c152)))
    (lost_context [0,1,2] [0,3] (lost_map (table 1 2 4 3 0) (by decide) (lost_le (by decide : 2 <= 11) (lost_reverse c5))))
    (square_lost 11 [0,1,2,3,0,1] [2] [4,1,2,1,0,3] (by decide) (by decide))
    (square_lost 11 [] [0,1,2,3] [4,1,2,1,0,3] (by decide) (by decide))
    (square_lost 11 [0,1,2,3,0,1,2] [4] [1,2,1,0,3] (by decide) (by decide))

theorem c163 : Lost 15 [0,1,0,2,3,4,0,4,2,3,1,2,3,2,1] :=
  step5 (n := 14) [0,1,0] [2,3,4,0,4,2,3,1,2,3,2,1]
    (square_lost 14 [0,1] [0] [2,3,4,0,4,2,3,1,2,3,2,1] (by decide) (by decide))
    (square_lost 14 [] [0,1] [2,3,4,0,4,2,3,1,2,3,2,1] (by decide) (by decide))
    (square_lost 14 [0,1,0] [2] [3,4,0,4,2,3,1,2,3,2,1] (by decide) (by decide))
    (lost_context [] [2,1] (lost_map (table 0 1 4 3 2) (by decide) (lost_le (by decide : 5 <= 14) c39)))
    (lost_context [0,1,0] [] (lost_map (table 4 2 3 0 1) (by decide) (lost_le (by decide : 14 <= 14) c144)))

theorem c164 : Lost 15 [0,1,0,2,3,4,0,4,2,3,1,2,3,2,4] :=
  step5 (n := 14) [0,1,0] [2,3,4,0,4,2,3,1,2,3,2,4]
    (square_lost 14 [0,1] [0] [2,3,4,0,4,2,3,1,2,3,2,4] (by decide) (by decide))
    (square_lost 14 [] [0,1] [2,3,4,0,4,2,3,1,2,3,2,4] (by decide) (by decide))
    (square_lost 14 [0,1,0] [2] [3,4,0,4,2,3,1,2,3,2,4] (by decide) (by decide))
    (lost_context [] [2,4] (lost_map (table 0 1 4 3 2) (by decide) (lost_le (by decide : 5 <= 14) c39)))
    (lost_context [0,1,0] [] (lost_map (table 4 2 3 0 1) (by decide) (lost_le (by decide : 14 <= 14) c143)))

theorem c165 : Lost 15 [0,1,0,2,3,4,1,4,2,3,0,2,3,2,0] :=
  step5 (n := 14) [0,1,0] [2,3,4,1,4,2,3,0,2,3,2,0]
    (square_lost 14 [0,1] [0] [2,3,4,1,4,2,3,0,2,3,2,0] (by decide) (by decide))
    (square_lost 14 [] [0,1] [2,3,4,1,4,2,3,0,2,3,2,0] (by decide) (by decide))
    (square_lost 14 [0,1,0] [2] [3,4,1,4,2,3,0,2,3,2,0] (by decide) (by decide))
    (lost_context [] [2,0] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 9 <= 14) c119)))
    (lost_context [0,1,0] [] (lost_map (table 4 2 3 1 0) (by decide) (lost_le (by decide : 14 <= 14) c144)))

theorem c166 : Lost 15 [0,1,0,2,3,4,1,4,2,3,0,2,3,2,4] :=
  step5 (n := 14) [0,1,0] [2,3,4,1,4,2,3,0,2,3,2,4]
    (square_lost 14 [0,1] [0] [2,3,4,1,4,2,3,0,2,3,2,4] (by decide) (by decide))
    (square_lost 14 [] [0,1] [2,3,4,1,4,2,3,0,2,3,2,4] (by decide) (by decide))
    (square_lost 14 [0,1,0] [2] [3,4,1,4,2,3,0,2,3,2,4] (by decide) (by decide))
    (lost_context [] [2,4] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 9 <= 14) c119)))
    (lost_context [0,1,0] [] (lost_map (table 4 2 3 1 0) (by decide) (lost_le (by decide : 14 <= 14) c143)))

theorem c167 : Lost 10 [0,1,2,1,0,3,0,1,2,1,3] :=
  step5 (n := 9) [0,1,2,1,0,3,0,1,2,1] [3]
    (square_lost 9 [] [0,1,2,1,0,3] [] (by decide) (by decide))
    (square_lost 9 [0,1,2,1,0,3,0,1,2] [1] [3] (by decide) (by decide))
    (square_lost 9 [0,1,2,1,0,3,0] [1,2] [3] (by decide) (by decide))
    (square_lost 9 [0,1,2,1,0,3,0,1,2,1] [3] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 9 <= 9) c155)))

theorem c168 : Lost 13 [0,1,2,1,3,0,3,1,2,1,4] :=
  step5 (n := 12) [0] [1,2,1,3,0,3,1,2,1,4]
    (square_lost 12 [] [0] [1,2,1,3,0,3,1,2,1,4] (by decide) (by decide))
    (square_lost 12 [0] [1] [2,1,3,0,3,1,2,1,4] (by decide) (by decide))
    (square_lost 12 [0] [2,1] [3,0,3,1,2,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 3 1 2 0) (by decide) (lost_le (by decide : 3 <= 12) (lost_reverse c37))))
    (lost_context [] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 12 <= 12) (lost_reverse c157))))

theorem c169 : Lost 15 [0,1,0,2,1,0,3,4,3,1,0,3] :=
  step5 (n := 14) [] [0,1,0,2,1,0,3,4,3,1,0,3]
    (square_lost 14 [] [0] [1,0,2,1,0,3,4,3,1,0,3] (by decide) (by decide))
    (square_lost 14 [] [1,0] [2,1,0,3,4,3,1,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 0 1 4 2) (by decide) (lost_le (by decide : 14 <= 14) (lost_reverse c144))))
    (lost_context [] [] (lost_map (table 3 0 1 4 2) (by decide) (lost_le (by decide : 14 <= 14) (lost_reverse c143))))
    (lost_context [] [] (lost_map (table 3 0 1 4 2) (by decide) (lost_le (by decide : 14 <= 14) (lost_reverse c161))))

theorem c170 : Lost 16 [0,1,2,0,1,3,4,0,1,0,4,2] :=
  step5 (n := 15) [0,1,2,0,1,3,4,0,1,0] [4,2]
    (square_lost 15 [0,1,2,0,1,3,4,0,1] [0] [4,2] (by decide) (by decide))
    (square_lost 15 [0,1,2,0,1,3,4] [0,1] [4,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 4 0 1 3) (by decide) (lost_le (by decide : 12 <= 15) (lost_reverse c124))))
    (lost_context [] [4,2] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 15 <= 15) c153)))
    (square_lost 15 [0,1,2,0,1,3,4,0,1,0] [4] [2] (by decide) (by decide))

theorem c171 : Lost 14 [0,1,2,0,1,3,4,3,0,1,0,4] :=
  step5 (n := 13) [0,1,2,0,1,3,4,3,0,1,0] [4]
    (square_lost 13 [0,1,2,0,1,3,4,3,0,1] [0] [4] (by decide) (by decide))
    (square_lost 13 [0,1,2,0,1,3,4,3] [0,1] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 13 <= 13) c159)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 4 <= 13) c38)))
    (square_lost 13 [0,1,2,0,1,3,4,3,0,1,0] [4] [] (by decide) (by decide))

theorem c172 : Lost 18 [0,1,2,0,3,0,1,2,4,1,2,3] :=
  step5 (n := 17) [0,1,2,0,3,0,1,2,4,1,2] [3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 17 <= 17) c160)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 14 <= 17) c161)))
    (square_lost 17 [0,1,2,0,3,0,1,2,4,1] [2] [3] (by decide) (by decide))
    (square_lost 17 [0,1,2,0,3,0,1,2,4,1,2] [3] [] (by decide) (by decide))
    (square_lost 17 [0,1,2,0,3,0] [1,2,4] [3] (by decide) (by decide))

theorem c173 : Lost 13 [0,1,2,1,3,2,1,0,4,2,1,0] :=
  step5 (n := 12) [0] [1,2,1,3,2,1,0,4,2,1,0]
    (square_lost 12 [] [0] [1,2,1,3,2,1,0,4,2,1,0] (by decide) (by decide))
    (square_lost 12 [0] [1] [2,1,3,2,1,0,4,2,1,0] (by decide) (by decide))
    (square_lost 12 [0] [2,1] [3,2,1,0,4,2,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 6 <= 12) (lost_reverse c96))))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 12 <= 12) c156)))

theorem c174 : Lost 13 [0,1,2,3,0,1,2,4,1,2,0,3] :=
  step5 (n := 12) [0,1,2,3,0,1,2,4,1,2] [0,3]
    (square_lost 12 [0,1,2,3,0,1,2,4,1,2] [0] [3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 12 <= 12) c162)))
    (square_lost 12 [0,1,2,3,0,1,2,4,1] [2] [0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 0 2 1 4) (by decide) (lost_le (by decide : 12 <= 12) (lost_reverse c158))))
    (square_lost 12 [0,1,2,3,0] [1,2,4] [0,3] (by decide) (by decide))

theorem c175 : Lost 13 [0,1,2,3,0,1,2,4,1,2,3,0] :=
  step5 (n := 12) [0,1,2,3,0,1,2,4,1,2] [3,0]
    (lost_context [] [] (lost_map (table 0 3 2 1 4) (by decide) (lost_le (by decide : 8 <= 12) (lost_reverse c117))))
    (lost_context [] [0] (lost_map (table 3 1 2 4 0) (by decide) (lost_le (by decide : 12 <= 12) (lost_reverse c156))))
    (square_lost 12 [0,1,2,3,0,1,2,4,1] [2] [3,0] (by decide) (by decide))
    (square_lost 12 [0,1,2,3,0,1,2,4,1,2] [3] [0] (by decide) (by decide))
    (square_lost 12 [0,1,2,3,0] [1,2,4] [3,0] (by decide) (by decide))

theorem c176 : Lost 13 [0,1,0,2,3,1,4,2,3,0,2,3,2,0] :=
  step5 (n := 12) [0,1,0] [2,3,1,4,2,3,0,2,3,2,0]
    (square_lost 12 [0,1] [0] [2,3,1,4,2,3,0,2,3,2,0] (by decide) (by decide))
    (square_lost 12 [] [0,1] [2,3,1,4,2,3,0,2,3,2,0] (by decide) (by decide))
    (square_lost 12 [0,1,0] [2] [3,1,4,2,3,0,2,3,2,0] (by decide) (by decide))
    (lost_context [] [2,0] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 12 <= 12) c124)))
    (lost_context [0,1,0] [] (lost_map (table 0 2 3 4 1) (by decide) (lost_le (by decide : 9 <= 12) (lost_reverse c154))))

theorem c177 : Lost 13 [0,1,0,2,3,1,4,2,3,0,2,3,2,1] :=
  step5 (n := 12) [0,1,0] [2,3,1,4,2,3,0,2,3,2,1]
    (square_lost 12 [0,1] [0] [2,3,1,4,2,3,0,2,3,2,1] (by decide) (by decide))
    (square_lost 12 [] [0,1] [2,3,1,4,2,3,0,2,3,2,1] (by decide) (by decide))
    (square_lost 12 [0,1,0] [2] [3,1,4,2,3,0,2,3,2,1] (by decide) (by decide))
    (lost_context [] [2,1] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 12 <= 12) c124)))
    (lost_context [0,1,0] [] (lost_map (table 1 2 3 0 4) (by decide) (lost_le (by decide : 12 <= 12) (lost_reverse c156))))

theorem c178 : Lost 16 [0,1,2,1,0,2,1,3,4,3,2,1,0,4] :=
  step5 (n := 15) [0,1,2,1,0,2,1,3,4,3,2,1] [0,4]
    (square_lost 15 [0,1,2,1,0,2,1,3,4,3,2,1] [0] [4] (by decide) (by decide))
    (square_lost 15 [0,1,2,1,0,2,1,3,4,3,2] [1] [0,4] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 13 <= 15) c159)))
    (lost_context [] [0,4] (lost_map (table 3 1 2 4 0) (by decide) (lost_le (by decide : 14 <= 15) (lost_reverse c144))))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 15 <= 15) (lost_reverse c163))))

theorem c179 : Lost 16 [0,1,2,1,0,2,1,3,4,3,2,1,4,0] :=
  step5 (n := 15) [0,1,2,1,0,2,1,3,4,3,2,1] [4,0]
    (lost_context [] [] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 15 <= 15) (lost_reverse c165))))
    (square_lost 15 [0,1,2,1,0,2,1,3,4,3,2] [1] [4,0] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 10 <= 15) c126)))
    (lost_context [] [4,0] (lost_map (table 3 1 2 4 0) (by decide) (lost_le (by decide : 14 <= 15) (lost_reverse c144))))
    (square_lost 15 [0,1,2,1,0,2,1,3,4,3,2,1] [4] [0] (by decide) (by decide))

theorem c180 : Lost 16 [0,1,2,1,3,2,1,0,4,0,2,1,3,4] :=
  step5 (n := 15) [0,1,2,1,3,2,1,0,4,0,2,1] [3,4]
    (lost_context [] [3,4] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 14 <= 15) (lost_reverse c143))))
    (square_lost 15 [0,1,2,1,3,2,1,0,4,0,2] [1] [3,4] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 2 1 3 0 4) (by decide) (lost_le (by decide : 13 <= 15) c159)))
    (square_lost 15 [0,1,2,1,3,2,1,0,4,0,2,1] [3] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 3 1 2 0) (by decide) (lost_le (by decide : 15 <= 15) (lost_reverse c164))))

theorem c181 : Lost 16 [0,1,2,1,3,2,1,0,4,0,2,1,4,3] :=
  step5 (n := 15) [0,1,2,1,3,2,1,0,4,0,2,1] [4,3]
    (lost_context [] [4,3] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 14 <= 15) (lost_reverse c143))))
    (square_lost 15 [0,1,2,1,3,2,1,0,4,0,2] [1] [4,3] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 2 1 3 0 4) (by decide) (lost_le (by decide : 10 <= 15) c126)))
    (lost_context [] [] (lost_map (table 3 4 1 2 0) (by decide) (lost_le (by decide : 15 <= 15) (lost_reverse c166))))
    (square_lost 15 [0,1,2,1,3,2,1,0,4,0,2,1] [4] [3] (by decide) (by decide))

theorem c182 : Lost 13 [0,1,0,2,3,1,4,2,3,0,2,3,2,4,1] :=
  step5 (n := 12) [0,1,0] [2,3,1,4,2,3,0,2,3,2,4,1]
    (square_lost 12 [0,1] [0] [2,3,1,4,2,3,0,2,3,2,4,1] (by decide) (by decide))
    (square_lost 12 [] [0,1] [2,3,1,4,2,3,0,2,3,2,4,1] (by decide) (by decide))
    (square_lost 12 [0,1,0] [2] [3,1,4,2,3,0,2,3,2,4,1] (by decide) (by decide))
    (lost_context [] [2,4,1] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 12 <= 12) c124)))
    (lost_context [0,1,0] [] (lost_map (table 4 2 3 1 0) (by decide) (lost_le (by decide : 12 <= 12) c162)))

theorem c183 : Lost 18 [0,1,0,2,3,4,0,4,2,3,1,2,3,4,0] :=
  step5 (n := 17) [0,1,0] [2,3,4,0,4,2,3,1,2,3,4,0]
    (square_lost 17 [0,1] [0] [2,3,4,0,4,2,3,1,2,3,4,0] (by decide) (by decide))
    (square_lost 17 [] [0,1] [2,3,4,0,4,2,3,1,2,3,4,0] (by decide) (by decide))
    (square_lost 17 [0,1,0] [2] [3,4,0,4,2,3,1,2,3,4,0] (by decide) (by decide))
    (lost_context [] [4,0] (lost_map (table 0 1 4 3 2) (by decide) (lost_le (by decide : 5 <= 17) c39)))
    (lost_context [0,1,0] [] (lost_map (table 4 2 3 0 1) (by decide) (lost_le (by decide : 17 <= 17) c160)))

theorem c184 : Lost 18 [0,1,0,2,3,4,1,4,2,3,0,2,3,4,1] :=
  step5 (n := 17) [0,1,0] [2,3,4,1,4,2,3,0,2,3,4,1]
    (square_lost 17 [0,1] [0] [2,3,4,1,4,2,3,0,2,3,4,1] (by decide) (by decide))
    (square_lost 17 [] [0,1] [2,3,4,1,4,2,3,0,2,3,4,1] (by decide) (by decide))
    (square_lost 17 [0,1,0] [2] [3,4,1,4,2,3,0,2,3,4,1] (by decide) (by decide))
    (lost_context [] [4,1] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 9 <= 17) c119)))
    (lost_context [0,1,0] [] (lost_map (table 4 2 3 1 0) (by decide) (lost_le (by decide : 17 <= 17) c160)))

theorem c185 : Lost 14 [0,1,0,2,1,0,3,4,1,0,3] :=
  step5 (n := 13) [] [0,1,0,2,1,0,3,4,1,0,3]
    (square_lost 13 [] [0] [1,0,2,1,0,3,4,1,0,3] (by decide) (by decide))
    (square_lost 13 [] [1,0] [2,1,0,3,4,1,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 9 <= 13) c154)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 13 <= 13) c173)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 12 <= 13) c156)))

theorem c186 : Lost 17 [0,1,2,0,1,3,4,0,1,0,2] :=
  step5 (n := 16) [0,1,2,0,1,3,4,0,1,0] [2]
    (square_lost 16 [0,1,2,0,1,3,4,0,1] [0] [2] (by decide) (by decide))
    (square_lost 16 [0,1,2,0,1,3,4] [0,1] [2] (by decide) (by decide))
    (square_lost 16 [0,1,2,0,1,3,4,0,1,0] [2] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 11 <= 16) c114)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 16 <= 16) c170)))

theorem c187 : Lost 14 [0,1,2,3,0,1,2,4,1,2,0] :=
  step5 (n := 13) [0,1,2,3,0,1,2,4,1,2] [0]
    (square_lost 13 [0,1,2,3,0,1,2,4,1,2] [0] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 13 <= 13) (lost_reverse c173))))
    (square_lost 13 [0,1,2,3,0,1,2,4,1] [2] [0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 13 <= 13) c175)))
    (square_lost 13 [0,1,2,3,0] [1,2,4] [0] (by decide) (by decide))

theorem c188 : Lost 14 [0,1,2,3,0,1,2,4,1,2,3] :=
  step5 (n := 13) [0,1,2,3,0,1,2,4,1,2] [3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 13 <= 13) c174)))
    (lost_context [] [] (lost_map (table 3 1 2 4 0) (by decide) (lost_le (by decide : 12 <= 13) (lost_reverse c156))))
    (square_lost 13 [0,1,2,3,0,1,2,4,1] [2] [3] (by decide) (by decide))
    (square_lost 13 [0,1,2,3,0,1,2,4,1,2] [3] [] (by decide) (by decide))
    (square_lost 13 [0,1,2,3,0] [1,2,4] [3] (by decide) (by decide))

theorem c189 : Lost 17 [0,1,0,2,3,0,4,2,3,1,2,3] :=
  step5 (n := 16) [0,1,0] [2,3,0,4,2,3,1,2,3]
    (square_lost 16 [0,1] [0] [2,3,0,4,2,3,1,2,3] (by decide) (by decide))
    (square_lost 16 [] [0,1] [2,3,0,4,2,3,1,2,3] (by decide) (by decide))
    (square_lost 16 [0,1,0] [2] [3,0,4,2,3,1,2,3] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 2 1 4 0) (by decide) (lost_le (by decide : 16 <= 16) (lost_reverse c170))))
    (square_lost 16 [0,1] [0,4,2,3] [1,2,3] (by decide) (by decide))

theorem c190 : Lost 19 [0,1,2,0,3,0,1,2,4,1,2,0] :=
  step5 (n := 18) [0,1,2,0,3,0,1,2,4,1,2] [0]
    (square_lost 18 [0,1,2,0,3,0,1,2,4,1,2] [0] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 14 <= 18) c143)))
    (square_lost 18 [0,1,2,0,3,0,1,2,4,1] [2] [0] (by decide) (by decide))
    (lost_context [] [0] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 18 <= 18) c172)))
    (square_lost 18 [0,1,2,0,3,0] [1,2,4] [0] (by decide) (by decide))

theorem c191 : Lost 11 [0,1,2,1,0,3,0,1,2,1,0,4] :=
  step5 (n := 10) [0,1,2,1,0,3,0,1,2,1] [0,4]
    (square_lost 10 [0,1,2,1,0,3,0,1,2,1] [0] [4] (by decide) (by decide))
    (square_lost 10 [0,1,2,1,0,3,0,1,2] [1] [0,4] (by decide) (by decide))
    (square_lost 10 [0,1,2,1,0,3,0] [1,2] [0,4] (by decide) (by decide))
    (lost_context [] [0,4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 10 <= 10) c167)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 7 <= 10) (lost_reverse c132))))

theorem c192 : Lost 15 [0,1,2,0,1,3,4,3,0,1,0,3,2] :=
  step5 (n := 14) [0,1,2,0,1,3,4,3,0,1,0] [3,2]
    (square_lost 14 [0,1,2,0,1,3,4,3,0,1] [0] [3,2] (by decide) (by decide))
    (square_lost 14 [0,1,2,0,1,3,4,3] [0,1] [3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 3 0 1 4) (by decide) (lost_le (by decide : 11 <= 14) (lost_reverse c134))))
    (square_lost 14 [0,1,2,0,1,3,4,3,0,1,0] [3] [2] (by decide) (by decide))
    (lost_context [] [3,2] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 14 <= 14) c171)))

theorem c193 : Lost 17 [0,1,2,1,0,2,1,3,4,2,1,4,0] :=
  step5 (n := 16) [0,1,2,1,0,2,1,3,4,2,1] [4,0]
    (lost_context [] [] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 13 <= 16) (lost_reverse c176))))
    (square_lost 16 [0,1,2,1,0,2,1,3,4,2] [1] [4,0] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 16 <= 16) c170)))
    (square_lost 16 [0,1,2,1,0] [2,1,3,4] [0] (by decide) (by decide))
    (square_lost 16 [0,1,2,1,0,2,1,3,4,2,1] [4] [0] (by decide) (by decide))

theorem c194 : Lost 17 [0,1,2,1,0,2,1,3,4,3,2,1,4] :=
  step5 (n := 16) [0,1,2,1,0,2,1,3,4,3,2,1] [4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 16 <= 16) c178)))
    (square_lost 16 [0,1,2,1,0,2,1,3,4,3,2] [1] [4] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 14 <= 16) c171)))
    (lost_context [] [4] (lost_map (table 3 1 2 4 0) (by decide) (lost_le (by decide : 14 <= 16) (lost_reverse c144))))
    (square_lost 16 [0,1,2,1,0,2,1,3,4,3,2,1] [4] [] (by decide) (by decide))

theorem c195 : Lost 17 [0,1,2,1,3,2,1,0,4,0,2,1,4] :=
  step5 (n := 16) [0,1,2,1,3,2,1,0,4,0,2,1] [4]
    (lost_context [] [4] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 14 <= 16) (lost_reverse c143))))
    (square_lost 16 [0,1,2,1,3,2,1,0,4,0,2] [1] [4] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 2 1 3 0 4) (by decide) (lost_le (by decide : 14 <= 16) c171)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 16 <= 16) c180)))
    (square_lost 16 [0,1,2,1,3,2,1,0,4,0,2,1] [4] [] (by decide) (by decide))

theorem c196 : Lost 17 [0,1,2,1,3,2,1,4,0,2,1,0,3] :=
  step5 (n := 16) [0,1,2,1,3,2,1,4,0,2,1] [0,3]
    (square_lost 16 [0,1,2,1,3,2,1,4,0,2,1] [0] [3] (by decide) (by decide))
    (square_lost 16 [0,1,2,1,3,2,1,4,0,2] [1] [0,3] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 2 1 3 4 0) (by decide) (lost_le (by decide : 16 <= 16) c170)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 13 <= 16) (lost_reverse c177))))
    (square_lost 16 [0,1,2,1,3] [2,1,4,0] [3] (by decide) (by decide))

theorem c197 : Lost 14 [0,1,0,2,3,1,4,2,3,0,2,3,1,4] :=
  step5 (n := 13) [0,1,0] [2,3,1,4,2,3,0,2,3,1,4]
    (square_lost 13 [0,1] [0] [2,3,1,4,2,3,0,2,3,1,4] (by decide) (by decide))
    (square_lost 13 [] [0,1] [2,3,1,4,2,3,0,2,3,1,4] (by decide) (by decide))
    (square_lost 13 [0,1,0] [2] [3,1,4,2,3,0,2,3,1,4] (by decide) (by decide))
    (lost_context [] [1,4] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 12 <= 13) c124)))
    (lost_context [0,1,0] [] (lost_map (table 4 2 3 1 0) (by decide) (lost_le (by decide : 13 <= 13) c175)))

theorem c198 : Lost 14 [0,1,0,2,3,1,4,2,3,0,2,3,4,1] :=
  step5 (n := 13) [0,1,0] [2,3,1,4,2,3,0,2,3,4,1]
    (square_lost 13 [0,1] [0] [2,3,1,4,2,3,0,2,3,4,1] (by decide) (by decide))
    (square_lost 13 [] [0,1] [2,3,1,4,2,3,0,2,3,4,1] (by decide) (by decide))
    (square_lost 13 [0,1,0] [2] [3,1,4,2,3,0,2,3,4,1] (by decide) (by decide))
    (lost_context [] [4,1] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 12 <= 13) c124)))
    (lost_context [0,1,0] [] (lost_map (table 4 2 3 1 0) (by decide) (lost_le (by decide : 13 <= 13) c174)))

theorem c199 : Lost 17 [0,1,2,1,3,2,1,4,0,4,2,1,0,3] :=
  step5 (n := 16) [0] [1,2,1,3,2,1,4,0,4,2,1,0,3]
    (square_lost 16 [] [0] [1,2,1,3,2,1,4,0,4,2,1,0,3] (by decide) (by decide))
    (square_lost 16 [0] [1] [2,1,3,2,1,4,0,4,2,1,0,3] (by decide) (by decide))
    (square_lost 16 [0] [2,1] [3,2,1,4,0,4,2,1,0,3] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 1 2 4 0) (by decide) (lost_le (by decide : 16 <= 16) c179)))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 16 <= 16) c181)))

theorem c200 : Lost 17 [0,1,2,1,3,2,1,4,0,4,2,1,3,0] :=
  step5 (n := 16) [0] [1,2,1,3,2,1,4,0,4,2,1,3,0]
    (square_lost 16 [] [0] [1,2,1,3,2,1,4,0,4,2,1,3,0] (by decide) (by decide))
    (square_lost 16 [0] [1] [2,1,3,2,1,4,0,4,2,1,3,0] (by decide) (by decide))
    (square_lost 16 [0] [2,1] [3,2,1,4,0,4,2,1,3,0] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 1 2 4 0) (by decide) (lost_le (by decide : 16 <= 16) c178)))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 16 <= 16) c180)))

theorem c201 : Lost 17 [0,1,2,3,1,4,2,3,0,2,3,2,4,1] :=
  step5 (n := 16) [0,1] [2,3,1,4,2,3,0,2,3,2,4,1]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 13 <= 16) c182)))
    (square_lost 16 [0] [1] [2,3,1,4,2,3,0,2,3,2,4,1] (by decide) (by decide))
    (square_lost 16 [0,1] [2] [3,1,4,2,3,0,2,3,2,4,1] (by decide) (by decide))
    (lost_context [] [2,4,1] (lost_map (table 3 2 0 4 1) (by decide) (lost_le (by decide : 16 <= 16) (lost_reverse c170))))
    (square_lost 16 [0] [1,4,2,3] [0,2,3,2,4,1] (by decide) (by decide))

theorem c202 : Lost 19 [0,1,2,3,4,0,4,2,3,1,2,3,4,0] :=
  step5 (n := 18) [0,1] [2,3,4,0,4,2,3,1,2,3,4,0]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 18 <= 18) c183)))
    (square_lost 18 [0] [1] [2,3,4,0,4,2,3,1,2,3,4,0] (by decide) (by decide))
    (square_lost 18 [0,1] [2] [3,4,0,4,2,3,1,2,3,4,0] (by decide) (by decide))
    (lost_context [] [4,0] (lost_map (table 3 2 1 4 0) (by decide) (lost_le (by decide : 13 <= 18) (lost_reverse c159))))
    (lost_context [0,1] [] (lost_map (table 4 2 3 0 1) (by decide) (lost_le (by decide : 17 <= 18) c160)))

theorem c203 : Lost 19 [0,1,2,3,4,1,4,2,3,0,2,3,4,1] :=
  step5 (n := 18) [0,1] [2,3,4,1,4,2,3,0,2,3,4,1]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 18 <= 18) c184)))
    (square_lost 18 [0] [1] [2,3,4,1,4,2,3,0,2,3,4,1] (by decide) (by decide))
    (square_lost 18 [0,1] [2] [3,4,1,4,2,3,0,2,3,4,1] (by decide) (by decide))
    (lost_context [] [4,1] (lost_map (table 3 2 0 4 1) (by decide) (lost_le (by decide : 10 <= 18) (lost_reverse c126))))
    (lost_context [0,1] [] (lost_map (table 4 2 3 1 0) (by decide) (lost_le (by decide : 17 <= 18) c160)))

theorem c204 : Lost 17 [0,1,0,2,1,3,4,3,2,1,0,2,1,2,0] :=
  step5 (n := 16) [0,1,0] [2,1,3,4,3,2,1,0,2,1,2,0]
    (square_lost 16 [0,1] [0] [2,1,3,4,3,2,1,0,2,1,2,0] (by decide) (by decide))
    (square_lost 16 [] [0,1] [2,1,3,4,3,2,1,0,2,1,2,0] (by decide) (by decide))
    (square_lost 16 [0,1,0] [2] [1,3,4,3,2,1,0,2,1,2,0] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 3 2 1 4 0) (by decide) (lost_le (by decide : 14 <= 16) c144)))
    (lost_context [0,1] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 16 <= 16) (lost_reverse c179))))

theorem c205 : Lost 17 [0,1,0,2,1,3,4,3,2,1,0,2,1,2,3] :=
  step5 (n := 16) [0,1,0] [2,1,3,4,3,2,1,0,2,1,2,3]
    (square_lost 16 [0,1] [0] [2,1,3,4,3,2,1,0,2,1,2,3] (by decide) (by decide))
    (square_lost 16 [] [0,1] [2,1,3,4,3,2,1,0,2,1,2,3] (by decide) (by decide))
    (square_lost 16 [0,1,0] [2] [1,3,4,3,2,1,0,2,1,2,3] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 3 2 1 4 0) (by decide) (lost_le (by decide : 14 <= 16) c143)))
    (lost_context [0,1] [] (lost_map (table 3 2 1 0 4) (by decide) (lost_le (by decide : 16 <= 16) (lost_reverse c181))))

theorem c206 : Lost 17 [0,1,2,0,2,1,3,4,3,2,1,0,2,1,2,0] :=
  step5 (n := 16) [0,1,2,0] [2,1,3,4,3,2,1,0,2,1,2,0]
    (square_lost 16 [0,1,2] [0] [2,1,3,4,3,2,1,0,2,1,2,0] (by decide) (by decide))
    (square_lost 16 [] [0,1,2] [1,3,4,3,2,1,0,2,1,2,0] (by decide) (by decide))
    (square_lost 16 [0,1,2,0] [2] [1,3,4,3,2,1,0,2,1,2,0] (by decide) (by decide))
    (lost_context [0,1,2,0] [] (lost_map (table 3 2 1 4 0) (by decide) (lost_le (by decide : 14 <= 16) c144)))
    (lost_context [0,1,2] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 16 <= 16) (lost_reverse c179))))

theorem c207 : Lost 17 [0,1,2,0,2,1,3,4,3,2,1,0,2,1,2,3] :=
  step5 (n := 16) [0,1,2,0] [2,1,3,4,3,2,1,0,2,1,2,3]
    (square_lost 16 [0,1,2] [0] [2,1,3,4,3,2,1,0,2,1,2,3] (by decide) (by decide))
    (square_lost 16 [] [0,1,2] [1,3,4,3,2,1,0,2,1,2,3] (by decide) (by decide))
    (square_lost 16 [0,1,2,0] [2] [1,3,4,3,2,1,0,2,1,2,3] (by decide) (by decide))
    (lost_context [0,1,2,0] [] (lost_map (table 3 2 1 4 0) (by decide) (lost_le (by decide : 14 <= 16) c143)))
    (lost_context [0,1,2] [] (lost_map (table 3 2 1 0 4) (by decide) (lost_le (by decide : 16 <= 16) (lost_reverse c181))))

theorem c208 : Lost 18 [0,1,2,0,1,3,4,0,1,0,4] :=
  step5 (n := 17) [0,1,2,0,1,3,4,0,1,0] [4]
    (square_lost 17 [0,1,2,0,1,3,4,0,1] [0] [4] (by decide) (by decide))
    (square_lost 17 [0,1,2,0,1,3,4] [0,1] [4] (by decide) (by decide))
    (lost_context [] [4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 17 <= 17) c186)))
    (lost_context [] [4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 15 <= 17) c153)))
    (square_lost 17 [0,1,2,0,1,3,4,0,1,0] [4] [] (by decide) (by decide))

theorem c209 : Lost 12 [0,1,2,1,0,3,0,1,2,1,4] :=
  step5 (n := 11) [0,1,2,1,0,3,0,1,2,1] [4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 11 <= 11) c191)))
    (square_lost 11 [0,1,2,1,0,3,0,1,2] [1] [4] (by decide) (by decide))
    (square_lost 11 [0,1,2,1,0,3,0] [1,2] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 6 <= 11) c122)))
    (square_lost 11 [0,1,2,1,0,3,0,1,2,1] [4] [] (by decide) (by decide))

theorem c210 : Lost 13 [0,1,2,1,3,4,3,1,2,1,0] :=
  step5 (n := 12) [0] [1,2,1,3,4,3,1,2,1,0]
    (square_lost 12 [] [0] [1,2,1,3,4,3,1,2,1,0] (by decide) (by decide))
    (square_lost 12 [0] [1] [2,1,3,4,3,1,2,1,0] (by decide) (by decide))
    (square_lost 12 [0] [2,1] [3,4,3,1,2,1,0] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 1 2 4 0) (by decide) (lost_le (by decide : 12 <= 12) c209)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 9 <= 12) (lost_reverse c123))))

theorem c211 : Lost 18 [0,1,0,2,1,0,3,4,1,0,2,4] :=
  step5 (n := 17) [0,1,0,2,1,0,3,4,1,0] [2,4]
    (square_lost 17 [0,1,0,2,1,0,3,4,1] [0] [2,4] (by decide) (by decide))
    (lost_context [0] [4] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 17 <= 17) c186)))
    (square_lost 17 [0,1,0,2,1,0,3,4,1,0] [2] [4] (by decide) (by decide))
    (lost_context [] [2,4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 14 <= 17) c185)))
    (lost_context [0] [] (lost_map (table 4 2 0 1 3) (by decide) (lost_le (by decide : 17 <= 17) (lost_reverse c189))))

theorem c212 : Lost 16 [0,1,2,0,1,3,4,3,0,1,0,2] :=
  step5 (n := 15) [0,1,2,0,1,3,4,3,0,1,0] [2]
    (square_lost 15 [0,1,2,0,1,3,4,3,0,1] [0] [2] (by decide) (by decide))
    (square_lost 15 [0,1,2,0,1,3,4,3] [0,1] [2] (by decide) (by decide))
    (square_lost 15 [0,1,2,0,1,3,4,3,0,1,0] [2] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 15 <= 15) c192)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 10 <= 15) c126)))

theorem c213 : Lost 18 [0,1,2,1,0,2,1,3,4,2,1,0] :=
  step5 (n := 17) [0,1,2,1,0,2,1,3,4,2,1] [0]
    (square_lost 17 [0,1,2,1,0,2,1,3,4,2,1] [0] [] (by decide) (by decide))
    (square_lost 17 [0,1,2,1,0,2,1,3,4,2] [1] [0] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 17 <= 17) c186)))
    (lost_context [] [0] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 9 <= 17) c154)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 17 <= 17) c193)))

theorem c214 : Lost 18 [0,1,2,1,3,2,1,4,0,2,1,3] :=
  step5 (n := 17) [0,1,2,1,3,2,1,4,0,2,1] [3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 17 <= 17) c196)))
    (square_lost 17 [0,1,2,1,3,2,1,4,0,2] [1] [3] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 2 1 3 4 0) (by decide) (lost_le (by decide : 17 <= 17) c186)))
    (square_lost 17 [0,1,2,1,3,2,1,4,0,2,1] [3] [] (by decide) (by decide))
    (lost_context [] [3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 12 <= 17) c156)))

theorem c215 : Lost 18 [0,1,2,3,0,4,2,3,1,2,3,0] :=
  step5 (n := 17) [0,1] [2,3,0,4,2,3,1,2,3,0]
    (lost_context [] [0] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 17 <= 17) c189)))
    (square_lost 17 [0] [1] [2,3,0,4,2,3,1,2,3,0] (by decide) (by decide))
    (square_lost 17 [0,1] [2] [3,0,4,2,3,1,2,3,0] (by decide) (by decide))
    (lost_context [0] [0] (lost_map (table 3 2 1 4 0) (by decide) (lost_le (by decide : 17 <= 17) (lost_reverse c186))))
    (lost_context [0,1] [] (lost_map (table 4 2 3 0 1) (by decide) (lost_le (by decide : 14 <= 17) c188)))

theorem c216 : Lost 18 [0,1,2,3,0,4,2,3,1,2,3,4] :=
  step5 (n := 17) [0,1] [2,3,0,4,2,3,1,2,3,4]
    (lost_context [] [4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 17 <= 17) c189)))
    (square_lost 17 [0] [1] [2,3,0,4,2,3,1,2,3,4] (by decide) (by decide))
    (square_lost 17 [0,1] [2] [3,0,4,2,3,1,2,3,4] (by decide) (by decide))
    (lost_context [0] [4] (lost_map (table 3 2 1 4 0) (by decide) (lost_le (by decide : 17 <= 17) (lost_reverse c186))))
    (lost_context [0,1] [] (lost_map (table 4 2 3 0 1) (by decide) (lost_le (by decide : 14 <= 17) c187)))

theorem c217 : Lost 18 [0,1,0,2,1,0,3,4,3,1,0,4,2] :=
  step5 (n := 17) [] [0,1,0,2,1,0,3,4,3,1,0,4,2]
    (square_lost 17 [] [0] [1,0,2,1,0,3,4,3,1,0,4,2] (by decide) (by decide))
    (square_lost 17 [] [1,0] [2,1,0,3,4,3,1,0,4,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 16 <= 17) c179)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 16 <= 17) c181)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 17 <= 17) c199)))

theorem c218 : Lost 18 [0,1,2,1,3,2,1,4,0,4,2,1,0] :=
  step5 (n := 17) [0] [1,2,1,3,2,1,4,0,4,2,1,0]
    (square_lost 17 [] [0] [1,2,1,3,2,1,4,0,4,2,1,0] (by decide) (by decide))
    (square_lost 17 [0] [1] [2,1,3,2,1,4,0,4,2,1,0] (by decide) (by decide))
    (square_lost 17 [0] [2,1] [3,2,1,4,0,4,2,1,0] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 1 2 4 0) (by decide) (lost_le (by decide : 17 <= 17) c194)))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 17 <= 17) c195)))

theorem c219 : Lost 20 [0,1,2,3,0,3,1,2,4,1,2,3,0] :=
  step5 (n := 19) [0] [1,2,3,0,3,1,2,4,1,2,3,0]
    (square_lost 19 [] [0] [1,2,3,0,3,1,2,4,1,2,3,0] (by decide) (by decide))
    (square_lost 19 [0] [1] [2,3,0,3,1,2,4,1,2,3,0] (by decide) (by decide))
    (lost_context [] [3,0] (lost_map (table 2 1 4 3 0) (by decide) (lost_le (by decide : 14 <= 19) (lost_reverse c171))))
    (lost_context [0] [] (lost_map (table 3 1 2 0 4) (by decide) (lost_le (by decide : 17 <= 19) c160)))
    (lost_context [] [] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 19 <= 19) c202)))

theorem c220 : Lost 20 [0,1,2,3,1,2,4,0,4,1,2,0,3] :=
  step5 (n := 19) [0] [1,2,3,1,2,4,0,4,1,2,0,3]
    (square_lost 19 [] [0] [1,2,3,1,2,4,0,4,1,2,0,3] (by decide) (by decide))
    (square_lost 19 [0] [1] [2,3,1,2,4,0,4,1,2,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 17 <= 19) c199)))
    (square_lost 19 [0] [3,1,2] [4,0,4,1,2,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 0 2 1 4) (by decide) (lost_le (by decide : 19 <= 19) (lost_reverse c203))))

theorem c221 : Lost 20 [0,1,2,3,1,2,4,0,4,1,2,3,0] :=
  step5 (n := 19) [0] [1,2,3,1,2,4,0,4,1,2,3,0]
    (square_lost 19 [] [0] [1,2,3,1,2,4,0,4,1,2,3,0] (by decide) (by decide))
    (square_lost 19 [0] [1] [2,3,1,2,4,0,4,1,2,3,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 17 <= 19) c200)))
    (square_lost 19 [0] [3,1,2] [4,0,4,1,2,3,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 3 2 1 4) (by decide) (lost_le (by decide : 19 <= 19) (lost_reverse c202))))

theorem c222 : Lost 17 [0,1,2,3,1,4,2,3,0,2,3,1,4] :=
  step5 (n := 16) [0,1] [2,3,1,4,2,3,0,2,3,1,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 14 <= 16) c197)))
    (square_lost 16 [0] [1] [2,3,1,4,2,3,0,2,3,1,4] (by decide) (by decide))
    (square_lost 16 [0,1] [2] [3,1,4,2,3,0,2,3,1,4] (by decide) (by decide))
    (lost_context [] [1,4] (lost_map (table 3 2 0 4 1) (by decide) (lost_le (by decide : 16 <= 16) (lost_reverse c170))))
    (square_lost 16 [0] [1,4,2,3] [0,2,3,1,4] (by decide) (by decide))

theorem c223 : Lost 17 [0,1,2,3,1,4,2,3,0,2,3,4,1] :=
  step5 (n := 16) [0,1] [2,3,1,4,2,3,0,2,3,4,1]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 14 <= 16) c198)))
    (square_lost 16 [0] [1] [2,3,1,4,2,3,0,2,3,4,1] (by decide) (by decide))
    (square_lost 16 [0,1] [2] [3,1,4,2,3,0,2,3,4,1] (by decide) (by decide))
    (lost_context [] [4,1] (lost_map (table 3 2 0 4 1) (by decide) (lost_le (by decide : 16 <= 16) (lost_reverse c170))))
    (square_lost 16 [0] [1,4,2,3] [0,2,3,4,1] (by decide) (by decide))

theorem c224 : Lost 18 [0,1,2,3,2,4,3,2,1,0,3,2,4] :=
  step5 (n := 17) [0,1,2,3,2,4,3,2,1,0,3,2] [4]
    (lost_context [] [] (lost_map (table 4 0 2 3 1) (by decide) (lost_le (by decide : 17 <= 17) (lost_reverse c201))))
    (lost_context [] [4] (lost_map (table 1 2 3 0 4) (by decide) (lost_le (by decide : 12 <= 17) (lost_reverse c162))))
    (square_lost 17 [0,1,2,3,2,4,3,2,1,0,3] [2] [4] (by decide) (by decide))
    (lost_context [0,1,2] [] (lost_map (table 3 2 4 1 0) (by decide) (lost_le (by decide : 17 <= 17) c186)))
    (square_lost 17 [0,1,2,3,2,4,3,2,1,0,3,2] [4] [] (by decide) (by decide))

theorem c225 : Lost 18 [0,1,0,2,1,3,4,3,2,1,0,2,1,2,4] :=
  step5 (n := 17) [0,1,0] [2,1,3,4,3,2,1,0,2,1,2,4]
    (square_lost 17 [0,1] [0] [2,1,3,4,3,2,1,0,2,1,2,4] (by decide) (by decide))
    (square_lost 17 [] [0,1] [2,1,3,4,3,2,1,0,2,1,2,4] (by decide) (by decide))
    (square_lost 17 [0,1,0] [2] [1,3,4,3,2,1,0,2,1,2,4] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 3 2 1 4 0) (by decide) (lost_le (by decide : 14 <= 17) c161)))
    (lost_context [0,1] [] (lost_map (table 4 2 1 0 3) (by decide) (lost_le (by decide : 17 <= 17) (lost_reverse c199))))

theorem c226 : Lost 18 [0,1,2,0,2,3,4,3,2,1,0,2,1,2,0] :=
  step5 (n := 17) [0,1,2,0,2] [3,4,3,2,1,0,2,1,2,0]
    (square_lost 17 [0,1] [2,0] [3,4,3,2,1,0,2,1,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 17 <= 17) c206)))
    (square_lost 17 [0,1,2,0] [2] [3,4,3,2,1,0,2,1,2,0] (by decide) (by decide))
    (square_lost 17 [0,1,2,0,2] [3] [4,3,2,1,0,2,1,2,0] (by decide) (by decide))
    (square_lost 17 [0,1,2,0,2] [4,3] [2,1,0,2,1,2,0] (by decide) (by decide))

theorem c227 : Lost 18 [0,1,2,0,2,3,4,3,2,1,0,2,1,2,3] :=
  step5 (n := 17) [0,1,2,0,2] [3,4,3,2,1,0,2,1,2,3]
    (square_lost 17 [0,1] [2,0] [3,4,3,2,1,0,2,1,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 17 <= 17) c207)))
    (square_lost 17 [0,1,2,0] [2] [3,4,3,2,1,0,2,1,2,3] (by decide) (by decide))
    (square_lost 17 [0,1,2,0,2] [3] [4,3,2,1,0,2,1,2,3] (by decide) (by decide))
    (square_lost 17 [0,1,2,0,2] [4,3] [2,1,0,2,1,2,3] (by decide) (by decide))

theorem c228 : Lost 18 [0,1,0,2,0,1,3,4,3,1,2,0,1,2,1,0] :=
  step5 (n := 17) [0,1,0,2,0,1] [3,4,3,1,2,0,1,2,1,0]
    (lost_context [] [1,2,0,1,2,1,0] (lost_map (table 3 4 2 0 1) (by decide) (lost_le (by decide : 1 <= 17) (lost_reverse c0))))
    (square_lost 17 [0,1,0,2,0] [1] [3,4,3,1,2,0,1,2,1,0] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 17 <= 17) c204)))
    (square_lost 17 [0,1,0,2,0,1] [3] [4,3,1,2,0,1,2,1,0] (by decide) (by decide))
    (square_lost 17 [0,1,0,2,0,1] [4,3] [1,2,0,1,2,1,0] (by decide) (by decide))

theorem c229 : Lost 18 [0,1,0,2,0,1,3,4,3,1,2,0,1,2,1,3] :=
  step5 (n := 17) [0,1,0,2,0,1] [3,4,3,1,2,0,1,2,1,3]
    (lost_context [] [1,2,0,1,2,1,3] (lost_map (table 3 4 2 0 1) (by decide) (lost_le (by decide : 1 <= 17) (lost_reverse c0))))
    (square_lost 17 [0,1,0,2,0] [1] [3,4,3,1,2,0,1,2,1,3] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 17 <= 17) c205)))
    (square_lost 17 [0,1,0,2,0,1] [3] [4,3,1,2,0,1,2,1,3] (by decide) (by decide))
    (square_lost 17 [0,1,0,2,0,1] [4,3] [1,2,0,1,2,1,3] (by decide) (by decide))

theorem c230 : Lost 18 [0,1,2,0,2,1,3,4,3,2,1,0,2,1,2,4] :=
  step5 (n := 17) [0,1,2,0] [2,1,3,4,3,2,1,0,2,1,2,4]
    (square_lost 17 [0,1,2] [0] [2,1,3,4,3,2,1,0,2,1,2,4] (by decide) (by decide))
    (square_lost 17 [] [0,1,2] [1,3,4,3,2,1,0,2,1,2,4] (by decide) (by decide))
    (square_lost 17 [0,1,2,0] [2] [1,3,4,3,2,1,0,2,1,2,4] (by decide) (by decide))
    (lost_context [0,1,2,0] [] (lost_map (table 3 2 1 4 0) (by decide) (lost_le (by decide : 14 <= 17) c161)))
    (lost_context [0,1,2] [] (lost_map (table 4 2 1 0 3) (by decide) (lost_le (by decide : 17 <= 17) (lost_reverse c199))))

theorem c231 : Lost 19 [0,1,0,2,3,1,0,4,1,0] :=
  step5 (n := 18) [] [0,1,0,2,3,1,0,4,1,0]
    (square_lost 18 [] [0] [1,0,2,3,1,0,4,1,0] (by decide) (by decide))
    (square_lost 18 [] [1,0] [2,3,1,0,4,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 3 2) (by decide) (lost_le (by decide : 18 <= 18) (lost_reverse c208))))
    (lost_context [] [] (lost_map (table 0 1 4 3 2) (by decide) (lost_le (by decide : 15 <= 18) (lost_reverse c153))))
    (lost_context [] [] (lost_map (table 0 1 4 3 2) (by decide) (lost_le (by decide : 17 <= 18) (lost_reverse c186))))

theorem c232 : Lost 14 [0,1,0,2,3,2,0,1,0,4] :=
  step5 (n := 13) [] [0,1,0,2,3,2,0,1,0,4]
    (square_lost 13 [] [0] [1,0,2,3,2,0,1,0,4] (by decide) (by decide))
    (square_lost 13 [] [1,0] [2,3,2,0,1,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 12 <= 13) c209)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 13 <= 13) c168)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 13 <= 13) c210)))

theorem c233 : Lost 19 [0,1,0,2,1,0,3,4,1,0,4] :=
  step5 (n := 18) [0,1,0,2,1,0,3,4,1,0] [4]
    (square_lost 18 [0,1,0,2,1,0,3,4,1] [0] [4] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 18 <= 18) c208)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 18 <= 18) c211)))
    (square_lost 18 [0,1,0,2] [1,0,3,4] [] (by decide) (by decide))
    (square_lost 18 [0,1,0,2,1,0,3,4,1,0] [4] [] (by decide) (by decide))

theorem c234 : Lost 19 [0,1,2,0,3,1,2,4,1,2,0] :=
  step5 (n := 18) [0] [1,2,0,3,1,2,4,1,2,0]
    (square_lost 18 [] [0] [1,2,0,3,1,2,4,1,2,0] (by decide) (by decide))
    (square_lost 18 [0] [1] [2,0,3,1,2,4,1,2,0] (by decide) (by decide))
    (lost_context [] [0] (lost_map (table 2 1 4 3 0) (by decide) (lost_le (by decide : 18 <= 18) (lost_reverse c208))))
    (square_lost 18 [] [0,3,1,2] [4,1,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 18 <= 18) c215)))

theorem c235 : Lost 19 [0,1,2,0,3,1,2,4,1,2,3] :=
  step5 (n := 18) [0] [1,2,0,3,1,2,4,1,2,3]
    (square_lost 18 [] [0] [1,2,0,3,1,2,4,1,2,3] (by decide) (by decide))
    (square_lost 18 [0] [1] [2,0,3,1,2,4,1,2,3] (by decide) (by decide))
    (lost_context [] [3] (lost_map (table 2 1 4 3 0) (by decide) (lost_le (by decide : 18 <= 18) (lost_reverse c208))))
    (square_lost 18 [] [0,3,1,2] [4,1,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 18 <= 18) c216)))

theorem c236 : Lost 19 [0,1,0,2,1,0,3,4,3,1,0,2] :=
  step5 (n := 18) [0,1,0,2,1,0,3,4,3,1,0] [2]
    (square_lost 18 [0,1,0,2,1,0,3,4,3,1] [0] [2] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 16 <= 18) c212)))
    (square_lost 18 [0,1,0,2,1,0,3,4,3,1,0] [2] [] (by decide) (by decide))
    (lost_context [] [2] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 15 <= 18) c169)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 18 <= 18) c217)))

theorem c237 : Lost 19 [0,1,0,2,1,0,3,4,3,1,0,4] :=
  step5 (n := 18) [] [0,1,0,2,1,0,3,4,3,1,0,4]
    (square_lost 18 [] [0] [1,0,2,1,0,3,4,3,1,0,4] (by decide) (by decide))
    (square_lost 18 [] [1,0] [2,1,0,3,4,3,1,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 17 <= 18) c194)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 17 <= 18) c195)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 18 <= 18) c218)))

theorem c238 : Lost 13 [0,1,2,0,1,3,4,3,0,1,0,3] :=
  step5 (n := 12) [0,1,2,0,1] [3,4,3,0,1,0,3]
    (lost_context [0,1] [] (lost_map (table 3 0 1 4 2) (by decide) (lost_le (by decide : 12 <= 12) (lost_reverse c209))))
    (square_lost 12 [0,1,2,0] [1] [3,4,3,0,1,0,3] (by decide) (by decide))
    (square_lost 12 [] [0,1,2] [3,4,3,0,1,0,3] (by decide) (by decide))
    (square_lost 12 [0,1,2,0,1] [3] [4,3,0,1,0,3] (by decide) (by decide))
    (square_lost 12 [0,1,2,0,1] [4,3] [0,1,0,3] (by decide) (by decide))

theorem c239 : Lost 19 [0,1,2,1,3,2,1,0,4,2,1,3] :=
  step5 (n := 18) [0] [1,2,1,3,2,1,0,4,2,1,3]
    (square_lost 18 [] [0] [1,2,1,3,2,1,0,4,2,1,3] (by decide) (by decide))
    (square_lost 18 [0] [1] [2,1,3,2,1,0,4,2,1,3] (by decide) (by decide))
    (square_lost 18 [0] [2,1] [3,2,1,0,4,2,1,3] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 1 2 0 4) (by decide) (lost_le (by decide : 18 <= 18) c213)))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 18 <= 18) c214)))

theorem c240 : Lost 21 [0,1,2,3,0,3,1,2,4,1,2,0] :=
  step5 (n := 20) [0] [1,2,3,0,3,1,2,4,1,2,0]
    (square_lost 20 [] [0] [1,2,3,0,3,1,2,4,1,2,0] (by decide) (by decide))
    (square_lost 20 [0] [1] [2,3,0,3,1,2,4,1,2,0] (by decide) (by decide))
    (lost_context [] [0] (lost_map (table 2 1 4 3 0) (by decide) (lost_le (by decide : 14 <= 20) (lost_reverse c171))))
    (lost_context [0] [] (lost_map (table 3 1 2 0 4) (by decide) (lost_le (by decide : 18 <= 20) c172)))
    (lost_context [] [] (lost_map (table 0 2 1 4 3) (by decide) (lost_le (by decide : 20 <= 20) (lost_reverse c221))))

theorem c241 : Lost 21 [0,1,2,3,1,2,4,0,4,1,2,3] :=
  step5 (n := 20) [0,1,2,3,1,2,4,0,4,1,2] [3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c220)))
    (lost_context [0] [] (lost_map (table 1 2 3 4 0) (by decide) (lost_le (by decide : 16 <= 20) c212)))
    (square_lost 20 [0,1,2,3,1,2,4,0,4,1] [2] [3] (by decide) (by decide))
    (square_lost 20 [0,1,2,3,1,2,4,0,4,1,2] [3] [] (by decide) (by decide))
    (lost_context [] [3] (lost_map (table 4 2 1 0 3) (by decide) (lost_le (by decide : 18 <= 20) (lost_reverse c172))))

theorem c242 : Lost 18 [0,1,2,3,4,1,2,0,1,2,3,4] :=
  step5 (n := 17) [0] [1,2,3,4,1,2,0,1,2,3,4]
    (square_lost 17 [] [0] [1,2,3,4,1,2,0,1,2,3,4] (by decide) (by decide))
    (square_lost 17 [0] [1] [2,3,4,1,2,0,1,2,3,4] (by decide) (by decide))
    (lost_context [] [3,4] (lost_map (table 2 1 0 4 3) (by decide) (lost_le (by decide : 17 <= 17) (lost_reverse c186))))
    (lost_context [] [] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 17 <= 17) c222)))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 13 <= 17) c175)))

theorem c243 : Lost 18 [0,1,2,3,4,1,2,0,1,2,4,3] :=
  step5 (n := 17) [0] [1,2,3,4,1,2,0,1,2,4,3]
    (square_lost 17 [] [0] [1,2,3,4,1,2,0,1,2,4,3] (by decide) (by decide))
    (square_lost 17 [0] [1] [2,3,4,1,2,0,1,2,4,3] (by decide) (by decide))
    (lost_context [] [4,3] (lost_map (table 2 1 0 4 3) (by decide) (lost_le (by decide : 17 <= 17) (lost_reverse c186))))
    (lost_context [] [] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 17 <= 17) c223)))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 13 <= 17) c174)))

theorem c244 : Lost 21 [0,1,2,3,1,2,0,4,0,1,2,3,4] :=
  step5 (n := 20) [0] [1,2,3,1,2,0,4,0,1,2,3,4]
    (square_lost 20 [] [0] [1,2,3,1,2,0,4,0,1,2,3,4] (by decide) (by decide))
    (square_lost 20 [0] [1] [2,3,1,2,0,4,0,1,2,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 16 <= 20) c180)))
    (square_lost 20 [0] [3,1,2] [0,4,0,1,2,3,4] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 20 <= 20) c221)))

theorem c245 : Lost 20 [0,1,2,3,4,2,3,1,0,1,2,3,4] :=
  step5 (n := 19) [0,1,2,3,4,2,3,1,0,1,2,3] [4]
    (lost_context [] [] (lost_map (table 4 0 3 2 1) (by decide) (lost_le (by decide : 19 <= 19) (lost_reverse c203))))
    (lost_context [] [4] (lost_map (table 1 3 2 0 4) (by decide) (lost_le (by decide : 17 <= 19) (lost_reverse c160))))
    (lost_context [0,1] [] (lost_map (table 2 3 4 1 0) (by decide) (lost_le (by decide : 16 <= 19) c212)))
    (square_lost 19 [0,1,2,3,4,2,3,1,0,1,2] [3] [4] (by decide) (by decide))
    (square_lost 19 [0,1,2,3,4,2,3,1,0,1,2,3] [4] [] (by decide) (by decide))

theorem c246 : Lost 19 [0,1,2,0,2,3,4,2,1,0,2,1,2,0] :=
  step5 (n := 18) [0,1,2,0,2] [3,4,2,1,0,2,1,2,0]
    (square_lost 18 [0,1] [2,0] [3,4,2,1,0,2,1,2,0] (by decide) (by decide))
    (lost_context [0,1,2] [] (lost_map (table 0 2 1 4 3) (by decide) (lost_le (by decide : 18 <= 18) (lost_reverse c213))))
    (square_lost 18 [0,1,2,0] [2] [3,4,2,1,0,2,1,2,0] (by decide) (by decide))
    (square_lost 18 [0,1,2,0,2] [3] [4,2,1,0,2,1,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 18 <= 18) c226)))

theorem c247 : Lost 19 [0,1,0,2,0,1,3,4,1,2,0,1,2,1,0] :=
  step5 (n := 18) [0,1,0,2,0,1] [3,4,1,2,0,1,2,1,0]
    (lost_context [] [1,2,0,1,2,1,0] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 2 <= 18) c5)))
    (square_lost 18 [0,1,0,2,0] [1] [3,4,1,2,0,1,2,1,0] (by decide) (by decide))
    (lost_context [0,1,0,2] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 18 <= 18) (lost_reverse c213))))
    (square_lost 18 [0,1,0,2,0,1] [3] [4,1,2,0,1,2,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 18 <= 18) c228)))

theorem c248 : Lost 19 [0,1,0,2,0,3,4,3,1,2,0,1,2,1,0] :=
  step5 (n := 18) [0,1,0,2,0] [3,4,3,1,2,0,1,2,1,0]
    (square_lost 18 [0,1,0,2] [0] [3,4,3,1,2,0,1,2,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 18 <= 18) c228)))
    (square_lost 18 [0,1] [0,2] [3,4,3,1,2,0,1,2,1,0] (by decide) (by decide))
    (square_lost 18 [0,1,0,2,0] [3] [4,3,1,2,0,1,2,1,0] (by decide) (by decide))
    (square_lost 18 [0,1,0,2,0] [4,3] [1,2,0,1,2,1,0] (by decide) (by decide))

theorem c249 : Lost 19 [0,1,0,2,0,3,4,3,1,2,0,1,2,1,3] :=
  step5 (n := 18) [0,1,0,2,0] [3,4,3,1,2,0,1,2,1,3]
    (square_lost 18 [0,1,0,2] [0] [3,4,3,1,2,0,1,2,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 18 <= 18) c229)))
    (square_lost 18 [0,1] [0,2] [3,4,3,1,2,0,1,2,1,3] (by decide) (by decide))
    (square_lost 18 [0,1,0,2,0] [3] [4,3,1,2,0,1,2,1,3] (by decide) (by decide))
    (square_lost 18 [0,1,0,2,0] [4,3] [1,2,0,1,2,1,3] (by decide) (by decide))

theorem c250 : Lost 19 [0,1,2,0,1,3,4,3,0,2,1,0,2,0,1] :=
  step5 (n := 18) [0,1,2,0,1] [3,4,3,0,2,1,0,2,0,1]
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 18 <= 18) c226)))
    (square_lost 18 [0,1,2,0] [1] [3,4,3,0,2,1,0,2,0,1] (by decide) (by decide))
    (square_lost 18 [] [0,1,2] [3,4,3,0,2,1,0,2,0,1] (by decide) (by decide))
    (square_lost 18 [0,1,2,0,1] [3] [4,3,0,2,1,0,2,0,1] (by decide) (by decide))
    (square_lost 18 [0,1,2,0,1] [4,3] [0,2,1,0,2,0,1] (by decide) (by decide))

theorem c251 : Lost 19 [0,1,2,0,1,3,4,3,0,2,1,0,2,0,3] :=
  step5 (n := 18) [0,1,2,0,1] [3,4,3,0,2,1,0,2,0,3]
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 18 <= 18) c227)))
    (square_lost 18 [0,1,2,0] [1] [3,4,3,0,2,1,0,2,0,3] (by decide) (by decide))
    (square_lost 18 [] [0,1,2] [3,4,3,0,2,1,0,2,0,3] (by decide) (by decide))
    (square_lost 18 [0,1,2,0,1] [3] [4,3,0,2,1,0,2,0,3] (by decide) (by decide))
    (square_lost 18 [0,1,2,0,1] [4,3] [0,2,1,0,2,0,3] (by decide) (by decide))

theorem c252 : Lost 19 [0,1,2,0,2,3,4,2,1,0,2,1,2,4,3] :=
  step5 (n := 18) [0,1,2,0,2] [3,4,2,1,0,2,1,2,4,3]
    (square_lost 18 [0,1] [2,0] [3,4,2,1,0,2,1,2,4,3] (by decide) (by decide))
    (lost_context [0,1,2] [] (lost_map (table 3 4 2 1 0) (by decide) (lost_le (by decide : 18 <= 18) (lost_reverse c224))))
    (square_lost 18 [0,1,2,0] [2] [3,4,2,1,0,2,1,2,4,3] (by decide) (by decide))
    (square_lost 18 [0,1,2,0,2] [3] [4,2,1,0,2,1,2,4,3] (by decide) (by decide))
    (lost_context [] [3] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 18 <= 18) c227)))

theorem c253 : Lost 19 [0,1,2,0,2,3,4,3,2,1,0,2,1,2,4] :=
  step5 (n := 18) [0,1,2,0,2] [3,4,3,2,1,0,2,1,2,4]
    (square_lost 18 [0,1] [2,0] [3,4,3,2,1,0,2,1,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 18 <= 18) c230)))
    (square_lost 18 [0,1,2,0] [2] [3,4,3,2,1,0,2,1,2,4] (by decide) (by decide))
    (square_lost 18 [0,1,2,0,2] [3] [4,3,2,1,0,2,1,2,4] (by decide) (by decide))
    (square_lost 18 [0,1,2,0,2] [4,3] [2,1,0,2,1,2,4] (by decide) (by decide))

theorem c254 : Lost 19 [0,1,0,2,0,1,3,4,1,2,0,1,2,1,4,3] :=
  step5 (n := 18) [0,1,0,2,0,1] [3,4,1,2,0,1,2,1,4,3]
    (lost_context [] [1,2,0,1,2,1,4,3] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 2 <= 18) c5)))
    (square_lost 18 [0,1,0,2,0] [1] [3,4,1,2,0,1,2,1,4,3] (by decide) (by decide))
    (lost_context [0,1,0,2] [] (lost_map (table 3 4 1 2 0) (by decide) (lost_le (by decide : 18 <= 18) (lost_reverse c224))))
    (square_lost 18 [0,1,0,2,0,1] [3] [4,1,2,0,1,2,1,4,3] (by decide) (by decide))
    (lost_context [] [3] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 18 <= 18) c229)))

theorem c255 : Lost 19 [0,1,0,2,0,1,3,4,3,1,2,0,1,2,1,4] :=
  step5 (n := 18) [0,1,0,2,0,1] [3,4,3,1,2,0,1,2,1,4]
    (lost_context [] [1,2,0,1,2,1,4] (lost_map (table 3 4 2 0 1) (by decide) (lost_le (by decide : 1 <= 18) (lost_reverse c0))))
    (square_lost 18 [0,1,0,2,0] [1] [3,4,3,1,2,0,1,2,1,4] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 18 <= 18) c225)))
    (square_lost 18 [0,1,0,2,0,1] [3] [4,3,1,2,0,1,2,1,4] (by decide) (by decide))
    (square_lost 18 [0,1,0,2,0,1] [4,3] [1,2,0,1,2,1,4] (by decide) (by decide))

theorem c256 : Lost 21 [0,1,0,2,0,1,3,4,3,1,2,0,1,2,3,4] :=
  step5 (n := 20) [0,1,0,2,0,1] [3,4,3,1,2,0,1,2,3,4]
    (lost_context [] [1,2,0,1,2,3,4] (lost_map (table 3 4 2 0 1) (by decide) (lost_le (by decide : 1 <= 20) (lost_reverse c0))))
    (square_lost 20 [0,1,0,2,0] [1] [3,4,3,1,2,0,1,2,3,4] (by decide) (by decide))
    (lost_context [0,1,0,2] [] (lost_map (table 4 3 2 1 0) (by decide) (lost_le (by decide : 20 <= 20) (lost_reverse c245))))
    (square_lost 20 [0,1,0,2,0,1] [3] [4,3,1,2,0,1,2,3,4] (by decide) (by decide))
    (square_lost 20 [0,1,0,2,0,1] [4,3] [1,2,0,1,2,3,4] (by decide) (by decide))

theorem c257 : Lost 20 [0,1,0,2,1,0,3,4,1,0,2] :=
  step5 (n := 19) [] [0,1,0,2,1,0,3,4,1,0,2]
    (square_lost 19 [] [0] [1,0,2,1,0,3,4,1,0,2] (by decide) (by decide))
    (square_lost 19 [] [1,0] [2,1,0,3,4,1,0,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 18 <= 19) c213)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 19 <= 19) c239)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 18 <= 19) c214)))

theorem c258 : Lost 17 [0,1,0,2,3,2,1,0,4,1,0] :=
  step5 (n := 16) [] [0,1,0,2,3,2,1,0,4,1,0]
    (square_lost 16 [] [0] [1,0,2,3,2,1,0,4,1,0] (by decide) (by decide))
    (square_lost 16 [] [1,0] [2,3,2,1,0,4,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 13 <= 16) (lost_reverse c238))))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 14 <= 16) (lost_reverse c171))))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 16 <= 16) (lost_reverse c212))))

theorem c259 : Lost 20 [0,1,2,3,0,1,4,0,1,3,2] :=
  step5 (n := 19) [] [0,1,2,3,0,1,4,0,1,3,2]
    (square_lost 19 [] [0] [1,2,3,0,1,4,0,1,3,2] (by decide) (by decide))
    (lost_context [] [3,2] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 19 <= 19) c231)))
    (lost_context [] [2] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 19 <= 19) c235)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 13 <= 19) c174)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 18 <= 19) c243)))

theorem c260 : Lost 20 [0,1,2,3,1,2,0,4,1,2,3] :=
  step5 (n := 19) [0] [1,2,3,1,2,0,4,1,2,3]
    (square_lost 19 [] [0] [1,2,3,1,2,0,4,1,2,3] (by decide) (by decide))
    (square_lost 19 [0] [1] [2,3,1,2,0,4,1,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 19 <= 19) c239)))
    (square_lost 19 [0] [3,1,2] [0,4,1,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 2 1 4 0) (by decide) (lost_le (by decide : 18 <= 19) (lost_reverse c242))))

theorem c261 : Lost 19 [0,1,2,3,1,2,4,0,1,2,3] :=
  step5 (n := 18) [0] [1,2,3,1,2,4,0,1,2,3]
    (square_lost 18 [] [0] [1,2,3,1,2,4,0,1,2,3] (by decide) (by decide))
    (square_lost 18 [0] [1] [2,3,1,2,4,0,1,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 18 <= 18) c214)))
    (square_lost 18 [0] [3,1,2] [4,0,1,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 2 1 0 4) (by decide) (lost_le (by decide : 18 <= 18) (lost_reverse c243))))

theorem c262 : Lost 20 [0,1,0,2,1,0,3,4,3,0,2,0] :=
  step5 (n := 19) [0,1,0,2,1,0,3,4,3] [0,2,0]
    (square_lost 19 [0,1,0,2,1,0,3,4,3] [0] [2,0] (by decide) (by decide))
    (lost_context [] [0] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 19 <= 19) c236)))
    (square_lost 19 [0,1,0,2,1,0,3,4,3] [2,0] [] (by decide) (by decide))
    (square_lost 19 [0,1,0,2,1,0,3,4] [3] [0,2,0] (by decide) (by decide))
    (square_lost 19 [0,1,0,2,1,0] [3,4] [0,2,0] (by decide) (by decide))

theorem c263 : Lost 22 [0,1,0,2,3,2,0,4,1,0,4,3] :=
  step5 (n := 21) [0,1,0] [2,3,2,0,4,1,0,4,3]
    (square_lost 21 [0,1] [0] [2,3,2,0,4,1,0,4,3] (by decide) (by decide))
    (square_lost 21 [] [0,1] [2,3,2,0,4,1,0,4,3] (by decide) (by decide))
    (square_lost 21 [0,1,0] [2] [3,2,0,4,1,0,4,3] (by decide) (by decide))
    (square_lost 21 [0,1,0] [3,2] [0,4,1,0,4,3] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 4 0 1 2) (by decide) (lost_le (by decide : 21 <= 21) (lost_reverse c241))))

theorem c264 : Lost 22 [0,1,2,3,0,3,1,2,4,1,2,3] :=
  step5 (n := 21) [0] [1,2,3,0,3,1,2,4,1,2,3]
    (square_lost 21 [] [0] [1,2,3,0,3,1,2,4,1,2,3] (by decide) (by decide))
    (square_lost 21 [0] [1] [2,3,0,3,1,2,4,1,2,3] (by decide) (by decide))
    (lost_context [] [3] (lost_map (table 2 1 4 3 0) (by decide) (lost_le (by decide : 14 <= 21) (lost_reverse c171))))
    (lost_context [0] [] (lost_map (table 3 1 2 0 4) (by decide) (lost_le (by decide : 19 <= 21) c190)))
    (lost_context [] [] (lost_map (table 3 2 1 4 0) (by decide) (lost_le (by decide : 21 <= 21) (lost_reverse c244))))

theorem c265 : Lost 22 [0,1,2,3,1,2,0,4,0,1,2,3] :=
  step5 (n := 21) [0] [1,2,3,1,2,0,4,0,1,2,3]
    (square_lost 21 [] [0] [1,2,3,1,2,0,4,0,1,2,3] (by decide) (by decide))
    (square_lost 21 [0] [1] [2,3,1,2,0,4,0,1,2,3] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 2 1 3 0 4) (by decide) (lost_le (by decide : 19 <= 21) c236)))
    (square_lost 21 [0] [3,1,2] [0,4,0,1,2,3] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 21 <= 21) c241)))

theorem c266 : Lost 21 [0,1,0,2,3,2,0,4,1,0,4,2,3] :=
  step5 (n := 20) [0,1,0] [2,3,2,0,4,1,0,4,2,3]
    (square_lost 20 [0,1] [0] [2,3,2,0,4,1,0,4,2,3] (by decide) (by decide))
    (square_lost 20 [] [0,1] [2,3,2,0,4,1,0,4,2,3] (by decide) (by decide))
    (square_lost 20 [0,1,0] [2] [3,2,0,4,1,0,4,2,3] (by decide) (by decide))
    (square_lost 20 [0,1,0] [3,2] [0,4,1,0,4,2,3] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 2 4 0 1) (by decide) (lost_le (by decide : 20 <= 20) (lost_reverse c245))))

theorem c267 : Lost 20 [0,1,2,0,2,3,2,1,0,2,1,2,0] :=
  step5 (n := 19) [0,1,2,0,2] [3,2,1,0,2,1,2,0]
    (square_lost 19 [0,1] [2,0] [3,2,1,0,2,1,2,0] (by decide) (by decide))
    (lost_context [0,1,2,0] [0] (lost_map (table 2 4 1 0 3) (by decide) (lost_le (by decide : 18 <= 19) (lost_reverse c68))))
    (square_lost 19 [0,1,2,0] [2] [3,2,1,0,2,1,2,0] (by decide) (by decide))
    (square_lost 19 [0,1,2,0,2] [3] [2,1,0,2,1,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 19 <= 19) c246)))

theorem c268 : Lost 20 [0,1,0,2,0,1,3,1,2,0,1,2,1,0] :=
  step5 (n := 19) [0,1,0,2,0,1] [3,1,2,0,1,2,1,0]
    (lost_context [] [1,2,0,1,2,1,0] (lost_map (table 3 2 0 1 4) (by decide) (lost_le (by decide : 3 <= 19) (lost_reverse c11))))
    (square_lost 19 [0,1,0,2,0] [1] [3,1,2,0,1,2,1,0] (by decide) (by decide))
    (lost_context [0,1,0] [0] (lost_map (table 1 3 2 0 4) (by decide) (lost_le (by decide : 13 <= 19) (lost_reverse c58))))
    (square_lost 19 [0,1,0,2,0,1] [3] [1,2,0,1,2,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 19 <= 19) c247)))

theorem c269 : Lost 20 [0,1,0,2,0,3,4,1,2,0,1,2,1,0] :=
  step5 (n := 19) [0,1,0,2,0] [3,4,1,2,0,1,2,1,0]
    (square_lost 19 [0,1,0,2] [0] [3,4,1,2,0,1,2,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 19 <= 19) c247)))
    (square_lost 19 [0,1] [0,2] [3,4,1,2,0,1,2,1,0] (by decide) (by decide))
    (square_lost 19 [0,1,0,2,0] [3] [4,1,2,0,1,2,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 19 <= 19) c248)))

theorem c270 : Lost 20 [0,1,0,2,0,3,4,3,2,0,1,2,1,0] :=
  step5 (n := 19) [0,1,0,2,0,3,4,3] [2,0,1,2,1,0]
    (lost_context [0] [2,1,0] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 13 <= 19) c210)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 19 <= 19) c248)))
    (square_lost 19 [0,1,0,2,0,3,4,3] [2] [0,1,2,1,0] (by decide) (by decide))
    (square_lost 19 [0,1,0,2,0,3,4] [3] [2,0,1,2,1,0] (by decide) (by decide))
    (square_lost 19 [0,1,0,2,0] [3,4] [2,0,1,2,1,0] (by decide) (by decide))

theorem c271 : Lost 20 [0,1,2,0,1,3,4,0,2,1,0,2,0,1] :=
  step5 (n := 19) [0,1,2,0,1] [3,4,0,2,1,0,2,0,1]
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 19 <= 19) c246)))
    (square_lost 19 [0,1,2,0] [1] [3,4,0,2,1,0,2,0,1] (by decide) (by decide))
    (square_lost 19 [] [0,1,2] [3,4,0,2,1,0,2,0,1] (by decide) (by decide))
    (square_lost 19 [0,1,2,0,1] [3] [4,0,2,1,0,2,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 19 <= 19) c250)))

theorem c272 : Lost 20 [0,1,2,0,2,3,2,1,0,2,1,2,3,4] :=
  step5 (n := 19) [0,1,2,0,2] [3,2,1,0,2,1,2,3,4]
    (square_lost 19 [0,1] [2,0] [3,2,1,0,2,1,2,3,4] (by decide) (by decide))
    (lost_context [0,1,2,0] [] (lost_map (table 2 1 3 0 4) (by decide) (lost_le (by decide : 15 <= 19) c64)))
    (square_lost 19 [0,1,2,0] [2] [3,2,1,0,2,1,2,3,4] (by decide) (by decide))
    (square_lost 19 [0,1,2,0,2] [3] [2,1,0,2,1,2,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 19 <= 19) c252)))

theorem c273 : Lost 20 [0,1,2,0,2,3,4,2,1,0,2,1,2,3] :=
  step5 (n := 19) [0,1,2,0,2] [3,4,2,1,0,2,1,2,3]
    (square_lost 19 [0,1] [2,0] [3,4,2,1,0,2,1,2,3] (by decide) (by decide))
    (lost_context [0,1,2] [] (lost_map (table 3 2 1 0 4) (by decide) (lost_le (by decide : 18 <= 19) (lost_reverse c214))))
    (square_lost 19 [0,1,2,0] [2] [3,4,2,1,0,2,1,2,3] (by decide) (by decide))
    (square_lost 19 [0,1,2,0,2] [3] [4,2,1,0,2,1,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 19 <= 19) c253)))

theorem c274 : Lost 20 [0,1,2,0,2,3,4,2,1,0,2,1,2,4] :=
  step5 (n := 19) [0,1,2,0,2] [3,4,2,1,0,2,1,2,4]
    (square_lost 19 [0,1] [2,0] [3,4,2,1,0,2,1,2,4] (by decide) (by decide))
    (lost_context [0,1,2] [] (lost_map (table 4 2 1 0 3) (by decide) (lost_le (by decide : 19 <= 19) (lost_reverse c239))))
    (square_lost 19 [0,1,2,0] [2] [3,4,2,1,0,2,1,2,4] (by decide) (by decide))
    (square_lost 19 [0,1,2,0,2] [3] [4,2,1,0,2,1,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 18 <= 19) c227)))

theorem c275 : Lost 20 [0,1,2,0,3,4,3,0,2,1,0,2,0,1] :=
  step5 (n := 19) [0,1,2,0] [3,4,3,0,2,1,0,2,0,1]
    (square_lost 19 [0,1,2] [0] [3,4,3,0,2,1,0,2,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 19 <= 19) c250)))
    (lost_context [0] [0,1] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 16 <= 19) (lost_reverse c212))))
    (square_lost 19 [0,1,2,0] [3] [4,3,0,2,1,0,2,0,1] (by decide) (by decide))
    (square_lost 19 [0,1,2,0] [4,3] [0,2,1,0,2,0,1] (by decide) (by decide))

theorem c276 : Lost 20 [0,1,2,0,3,4,3,0,2,1,0,2,0,3] :=
  step5 (n := 19) [0,1,2,0] [3,4,3,0,2,1,0,2,0,3]
    (square_lost 19 [0,1,2] [0] [3,4,3,0,2,1,0,2,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 19 <= 19) c251)))
    (lost_context [0] [0,3] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 16 <= 19) (lost_reverse c212))))
    (square_lost 19 [0,1,2,0] [3] [4,3,0,2,1,0,2,0,3] (by decide) (by decide))
    (square_lost 19 [0,1,2,0] [4,3] [0,2,1,0,2,0,3] (by decide) (by decide))

theorem c277 : Lost 20 [0,1,0,2,0,1,3,1,2,0,1,2,1,3,4] :=
  step5 (n := 19) [0,1,0,2,0,1] [3,1,2,0,1,2,1,3,4]
    (lost_context [] [1,2,0,1,2,1,3,4] (lost_map (table 3 2 0 1 4) (by decide) (lost_le (by decide : 3 <= 19) (lost_reverse c11))))
    (square_lost 19 [0,1,0,2,0] [1] [3,1,2,0,1,2,1,3,4] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 11 <= 19) c50)))
    (square_lost 19 [0,1,0,2,0,1] [3] [1,2,0,1,2,1,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 19 <= 19) c254)))

theorem c278 : Lost 20 [0,1,0,2,0,1,3,4,1,2,0,1,2,1,3] :=
  step5 (n := 19) [0,1,0,2,0,1] [3,4,1,2,0,1,2,1,3]
    (lost_context [] [1,2,0,1,2,1,3] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 2 <= 19) c5)))
    (square_lost 19 [0,1,0,2,0] [1] [3,4,1,2,0,1,2,1,3] (by decide) (by decide))
    (lost_context [0,1,0,2] [] (lost_map (table 3 1 2 0 4) (by decide) (lost_le (by decide : 18 <= 19) (lost_reverse c214))))
    (square_lost 19 [0,1,0,2,0,1] [3] [4,1,2,0,1,2,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 19 <= 19) c255)))

theorem c279 : Lost 20 [0,1,0,2,0,1,3,4,1,2,0,1,2,1,4] :=
  step5 (n := 19) [0,1,0,2,0,1] [3,4,1,2,0,1,2,1,4]
    (lost_context [] [1,2,0,1,2,1,4] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 2 <= 19) c5)))
    (square_lost 19 [0,1,0,2,0] [1] [3,4,1,2,0,1,2,1,4] (by decide) (by decide))
    (lost_context [0,1,0,2] [] (lost_map (table 4 1 2 0 3) (by decide) (lost_le (by decide : 19 <= 19) (lost_reverse c239))))
    (square_lost 19 [0,1,0,2,0,1] [3] [4,1,2,0,1,2,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 18 <= 19) c229)))

theorem c280 : Lost 22 [0,1,0,2,0,1,3,4,1,2,0,1,2,4,3] :=
  step5 (n := 21) [0,1,0,2,0,1] [3,4,1,2,0,1,2,4,3]
    (lost_context [] [1,2,0,1,2,4,3] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 2 <= 21) c5)))
    (square_lost 21 [0,1,0,2,0] [1] [3,4,1,2,0,1,2,4,3] (by decide) (by decide))
    (lost_context [0,1,0,2] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 18 <= 21) c243)))
    (square_lost 21 [0,1,0,2,0,1] [3] [4,1,2,0,1,2,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 21 <= 21) c256)))

theorem c281 : Lost 22 [0,1,0,2,0,1,3,4,3,1,2,0,1,2,4] :=
  step5 (n := 21) [0,1,0,2,0,1] [3,4,3,1,2,0,1,2,4]
    (lost_context [] [1,2,0,1,2,4] (lost_map (table 3 4 2 0 1) (by decide) (lost_le (by decide : 1 <= 21) (lost_reverse c0))))
    (square_lost 21 [0,1,0,2,0] [1] [3,4,3,1,2,0,1,2,4] (by decide) (by decide))
    (lost_context [0,1,0,2] [] (lost_map (table 4 2 1 0 3) (by decide) (lost_le (by decide : 21 <= 21) (lost_reverse c241))))
    (square_lost 21 [0,1,0,2,0,1] [3] [4,3,1,2,0,1,2,4] (by decide) (by decide))
    (square_lost 21 [0,1,0,2,0,1] [4,3] [1,2,0,1,2,4] (by decide) (by decide))

theorem c282 : Lost 20 [0,1,0,2,0,3,4,1,2,0,1,2,1,4,3] :=
  step5 (n := 19) [0,1,0,2,0] [3,4,1,2,0,1,2,1,4,3]
    (square_lost 19 [0,1,0,2] [0] [3,4,1,2,0,1,2,1,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 19 <= 19) c254)))
    (square_lost 19 [0,1] [0,2] [3,4,1,2,0,1,2,1,4,3] (by decide) (by decide))
    (square_lost 19 [0,1,0,2,0] [3] [4,1,2,0,1,2,1,4,3] (by decide) (by decide))
    (lost_context [] [3] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 19 <= 19) c249)))

theorem c283 : Lost 20 [0,1,0,2,0,3,4,3,1,2,0,1,2,1,4] :=
  step5 (n := 19) [0,1,0,2,0] [3,4,3,1,2,0,1,2,1,4]
    (square_lost 19 [0,1,0,2] [0] [3,4,3,1,2,0,1,2,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 19 <= 19) c255)))
    (square_lost 19 [0,1] [0,2] [3,4,3,1,2,0,1,2,1,4] (by decide) (by decide))
    (square_lost 19 [0,1,0,2,0] [3] [4,3,1,2,0,1,2,1,4] (by decide) (by decide))
    (square_lost 19 [0,1,0,2,0] [4,3] [1,2,0,1,2,1,4] (by decide) (by decide))

theorem c284 : Lost 22 [0,1,0,2,0,3,4,3,1,2,0,1,2,3,4] :=
  step5 (n := 21) [0,1,0,2,0] [3,4,3,1,2,0,1,2,3,4]
    (square_lost 21 [0,1,0,2] [0] [3,4,3,1,2,0,1,2,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c256)))
    (square_lost 21 [0,1] [0,2] [3,4,3,1,2,0,1,2,3,4] (by decide) (by decide))
    (square_lost 21 [0,1,0,2,0] [3] [4,3,1,2,0,1,2,3,4] (by decide) (by decide))
    (square_lost 21 [0,1,0,2,0] [4,3] [1,2,0,1,2,3,4] (by decide) (by decide))

theorem c285 : Lost 20 [0,1,2,0,1,3,4,0,2,1,0,2,0,4,3] :=
  step5 (n := 19) [0,1,2,0,1] [3,4,0,2,1,0,2,0,4,3]
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 19 <= 19) c252)))
    (square_lost 19 [0,1,2,0] [1] [3,4,0,2,1,0,2,0,4,3] (by decide) (by decide))
    (square_lost 19 [] [0,1,2] [3,4,0,2,1,0,2,0,4,3] (by decide) (by decide))
    (square_lost 19 [0,1,2,0,1] [3] [4,0,2,1,0,2,0,4,3] (by decide) (by decide))
    (lost_context [] [3] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 19 <= 19) c251)))

theorem c286 : Lost 20 [0,1,2,0,1,3,4,3,0,2,1,0,2,0,4] :=
  step5 (n := 19) [0,1,2,0,1] [3,4,3,0,2,1,0,2,0,4]
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 19 <= 19) c253)))
    (square_lost 19 [0,1,2,0] [1] [3,4,3,0,2,1,0,2,0,4] (by decide) (by decide))
    (square_lost 19 [] [0,1,2] [3,4,3,0,2,1,0,2,0,4] (by decide) (by decide))
    (square_lost 19 [0,1,2,0,1] [3] [4,3,0,2,1,0,2,0,4] (by decide) (by decide))
    (square_lost 19 [0,1,2,0,1] [4,3] [0,2,1,0,2,0,4] (by decide) (by decide))

theorem c287 : Lost 22 [0,1,2,0,1,3,4,3,0,2,1,0,2,3,4] :=
  step5 (n := 21) [0,1,2,0,1] [3,4,3,0,2,1,0,2,3,4]
    (lost_context [0,1,2] [] (lost_map (table 0 1 3 4 2) (by decide) (lost_le (by decide : 21 <= 21) c266)))
    (square_lost 21 [0,1,2,0] [1] [3,4,3,0,2,1,0,2,3,4] (by decide) (by decide))
    (square_lost 21 [] [0,1,2] [3,4,3,0,2,1,0,2,3,4] (by decide) (by decide))
    (square_lost 21 [0,1,2,0,1] [3] [4,3,0,2,1,0,2,3,4] (by decide) (by decide))
    (square_lost 21 [0,1,2,0,1] [4,3] [0,2,1,0,2,3,4] (by decide) (by decide))

theorem c288 : Lost 15 [0,1,0,2,1,2,0,1,0,2,3,4,3,0,2,0] :=
  step5 (n := 14) [0,1,0,2,1,2,0,1,0,2] [3,4,3,0,2,0]
    (lost_context [0,1,0,2,1,2,0] [] (lost_map (table 0 2 3 4 1) (by decide) (lost_le (by decide : 14 <= 14) (lost_reverse c232))))
    (lost_context [] [3,4,3,0,2,0] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 4 <= 14) c105)))
    (square_lost 14 [0,1,0,2,1,2,0,1,0] [2] [3,4,3,0,2,0] (by decide) (by decide))
    (square_lost 14 [0,1,0,2,1,2,0,1,0,2] [3] [4,3,0,2,0] (by decide) (by decide))
    (square_lost 14 [0,1,0,2,1,2,0,1,0,2] [4,3] [0,2,0] (by decide) (by decide))

theorem c289 : Lost 20 [0,1,2,0,2,1,0,1,2,0,3,4,3,0,1,2] :=
  step5 (n := 19) [0,1,2,0,2,1,0,1,2,0] [3,4,3,0,1,2]
    (square_lost 19 [0,1,2,0,2,1,0,1,2] [0] [3,4,3,0,1,2] (by decide) (by decide))
    (lost_context [0,1,2,0,2] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 19 <= 19) c236)))
    (lost_context [] [0,1,2] (lost_map (table 3 4 2 0 1) (by decide) (lost_le (by decide : 1 <= 19) (lost_reverse c74))))
    (square_lost 19 [0,1,2,0,2,1,0,1,2,0] [3] [4,3,0,1,2] (by decide) (by decide))
    (square_lost 19 [0,1,2,0,2,1,0,1,2,0] [4,3] [0,1,2] (by decide) (by decide))

theorem c290 : Lost 20 [0,1,2,1,0,2,1,3,4,3,0,1,2,0,2,1] :=
  step5 (n := 19) [0,1,2,1,0,2,1,3,4,3] [0,1,2,0,2,1]
    (square_lost 19 [0,1,2,1,0,2,1,3,4,3] [0] [1,2,0,2,1] (by decide) (by decide))
    (lost_context [] [2,1] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 18 <= 19) (lost_reverse c226))))
    (lost_context [0,1] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 19 <= 19) c250)))
    (square_lost 19 [0,1,2,1,0,2,1,3,4] [3] [0,1,2,0,2,1] (by decide) (by decide))
    (square_lost 19 [0,1,2,1,0,2,1] [3,4] [0,1,2,0,2,1] (by decide) (by decide))

theorem c291 : Lost 20 [0,1,2,1,0,2,1,3,4,3,0,1,2,0,2,3] :=
  step5 (n := 19) [0,1,2,1,0,2,1,3,4,3] [0,1,2,0,2,3]
    (square_lost 19 [0,1,2,1,0,2,1,3,4,3] [0] [1,2,0,2,3] (by decide) (by decide))
    (lost_context [] [2,3] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 18 <= 19) (lost_reverse c226))))
    (lost_context [0,1] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 19 <= 19) c251)))
    (square_lost 19 [0,1,2,1,0,2,1,3,4] [3] [0,1,2,0,2,3] (by decide) (by decide))
    (square_lost 19 [0,1,2,1,0,2,1] [3,4] [0,1,2,0,2,3] (by decide) (by decide))

theorem c292 : Lost 20 [0,1,2,1,0,2,3,4,3,0,1,2,0,1,0,3] :=
  step5 (n := 19) [0,1,2,1,0,2] [3,4,3,0,1,2,0,1,0,3]
    (lost_context [0,1] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 18 <= 19) c227)))
    (lost_context [] [0,3] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 19 <= 19) (lost_reverse c250))))
    (square_lost 19 [0,1,2,1,0] [2] [3,4,3,0,1,2,0,1,0,3] (by decide) (by decide))
    (square_lost 19 [0,1,2,1,0,2] [3] [4,3,0,1,2,0,1,0,3] (by decide) (by decide))
    (square_lost 19 [0,1,2,1,0,2] [4,3] [0,1,2,0,1,0,3] (by decide) (by decide))

theorem c293 : Lost 20 [0,1,2,1,0,2,3,4,3,0,1,2,0,1,0,4] :=
  step5 (n := 19) [0,1,2,1,0,2] [3,4,3,0,1,2,0,1,0,4]
    (lost_context [0,1] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 19 <= 19) c253)))
    (lost_context [] [0,4] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 19 <= 19) (lost_reverse c250))))
    (square_lost 19 [0,1,2,1,0] [2] [3,4,3,0,1,2,0,1,0,4] (by decide) (by decide))
    (square_lost 19 [0,1,2,1,0,2] [3] [4,3,0,1,2,0,1,0,4] (by decide) (by decide))
    (square_lost 19 [0,1,2,1,0,2] [4,3] [0,1,2,0,1,0,4] (by decide) (by decide))

theorem c294 : Lost 20 [0,1,2,1,3,2,0,4,0,3,1,2,3,1,3,0] :=
  step5 (n := 19) [0,1,2,1,3,2] [0,4,0,3,1,2,3,1,3,0]
    (square_lost 19 [0,1,2,1,3,2] [0] [4,0,3,1,2,3,1,3,0] (by decide) (by decide))
    (lost_context [] [3,0] (lost_map (table 1 3 2 0 4) (by decide) (lost_le (by decide : 19 <= 19) (lost_reverse c251))))
    (square_lost 19 [0,1,2,1,3] [2] [0,4,0,3,1,2,3,1,3,0] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 2 1 3 0 4) (by decide) (lost_le (by decide : 18 <= 19) c227)))
    (square_lost 19 [0,1,2,1,3,2] [4,0] [3,1,2,3,1,3,0] (by decide) (by decide))

theorem c295 : Lost 20 [0,1,2,1,3,2,0,4,0,3,1,2,3,1,3,4] :=
  step5 (n := 19) [0,1,2,1,3,2] [0,4,0,3,1,2,3,1,3,4]
    (square_lost 19 [0,1,2,1,3,2] [0] [4,0,3,1,2,3,1,3,4] (by decide) (by decide))
    (lost_context [] [3,4] (lost_map (table 1 3 2 0 4) (by decide) (lost_le (by decide : 19 <= 19) (lost_reverse c251))))
    (square_lost 19 [0,1,2,1,3] [2] [0,4,0,3,1,2,3,1,3,4] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 2 1 3 0 4) (by decide) (lost_le (by decide : 19 <= 19) c253)))
    (square_lost 19 [0,1,2,1,3,2] [4,0] [3,1,2,3,1,3,4] (by decide) (by decide))

theorem c296 : Lost 21 [0,1,2,0,1,3,4,0,1,2] :=
  step5 (n := 20) [] [0,1,2,0,1,3,4,0,1,2]
    (square_lost 20 [] [0] [1,2,0,1,3,4,0,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c257)))
    (square_lost 20 [] [2,0,1] [3,4,0,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 20 <= 20) c260)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 19 <= 20) c261)))

theorem c297 : Lost 20 [0,1,2,3,0,1,4,0,1,2] :=
  step5 (n := 19) [] [0,1,2,3,0,1,4,0,1,2]
    (square_lost 19 [] [0] [1,2,3,0,1,4,0,1,2] (by decide) (by decide))
    (lost_context [] [2] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 19 <= 19) c231)))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 19 <= 19) c234)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 14 <= 19) c188)))
    (lost_context [] [] (lost_map (table 2 1 0 4 3) (by decide) (lost_le (by decide : 19 <= 19) (lost_reverse c261))))

theorem c298 : Lost 21 [0,1,0,2,1,0,3,4,0,2,0] :=
  step5 (n := 20) [0,1,0,2,1,0,3,4] [0,2,0]
    (square_lost 20 [0,1,0,2,1,0,3,4] [0] [2,0] (by decide) (by decide))
    (lost_context [] [0] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c257)))
    (square_lost 20 [0,1,0,2,1,0,3,4] [2,0] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c262)))
    (square_lost 20 [0,1,0,2,1,0,3] [4] [0,2,0] (by decide) (by decide))

theorem c299 : Lost 20 [0,1,0,2,1,0,3,4,3,1,0] :=
  step5 (n := 19) [0,1,0,2,1,0,3,4,3,1,0] []
    (square_lost 19 [0,1,0,2,1,0,3,4,3,1] [0] [] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 0 3 4 2) (by decide) (lost_le (by decide : 17 <= 19) (lost_reverse c258))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 19 <= 19) c236)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 15 <= 19) c169)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 19 <= 19) c237)))

theorem c300 : Lost 23 [0,1,0,2,3,0,4,1,0,4,2] :=
  step5 (n := 22) [0,1,0] [2,3,0,4,1,0,4,2]
    (square_lost 22 [0,1] [0] [2,3,0,4,1,0,4,2] (by decide) (by decide))
    (square_lost 22 [] [0,1] [2,3,0,4,1,0,4,2] (by decide) (by decide))
    (square_lost 22 [0,1,0] [2] [3,0,4,1,0,4,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 22 <= 22) c263)))
    (lost_context [0] [] (lost_map (table 2 4 0 1 3) (by decide) (lost_le (by decide : 19 <= 22) (lost_reverse c261))))

theorem c301 : Lost 23 [0,1,2,0,1,3,4,3,0,1,2] :=
  step5 (n := 22) [] [0,1,2,0,1,3,4,3,0,1,2]
    (square_lost 22 [] [0] [1,2,0,1,3,4,3,0,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 19 <= 22) c236)))
    (square_lost 22 [] [2,0,1] [3,4,3,0,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 22 <= 22) c265)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 21 <= 22) c241)))

theorem c302 : Lost 23 [0,1,2,3,1,2,0,4,0,1,2] :=
  step5 (n := 22) [0,1,2,3,1,2,0,4,0,1,2] []
    (lost_context [] [] (lost_map (table 0 2 1 4 3) (by decide) (lost_le (by decide : 19 <= 22) (lost_reverse c190))))
    (lost_context [0] [] (lost_map (table 1 2 0 4 3) (by decide) (lost_le (by decide : 17 <= 22) (lost_reverse c258))))
    (square_lost 22 [0,1,2,3,1,2,0,4,0,1] [2] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c265)))
    (lost_context [] [] (lost_map (table 4 2 1 0 3) (by decide) (lost_le (by decide : 22 <= 22) (lost_reverse c264))))

theorem c303 : Lost 22 [0,1,2,3,1,2,4,0,4,1,2] :=
  step5 (n := 21) [0,1,2,3,1,2,4,0,4,1,2] []
    (lost_context [] [] (lost_map (table 0 2 1 4 3) (by decide) (lost_le (by decide : 21 <= 21) (lost_reverse c240))))
    (lost_context [0] [] (lost_map (table 1 2 4 0 3) (by decide) (lost_le (by decide : 17 <= 21) (lost_reverse c258))))
    (square_lost 21 [0,1,2,3,1,2,4,0,4,1] [2] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c241)))
    (lost_context [] [] (lost_map (table 4 2 1 0 3) (by decide) (lost_le (by decide : 18 <= 21) (lost_reverse c172))))

theorem c304 : Lost 22 [0,1,0,2,3,0,4,1,0,4,3,2] :=
  step5 (n := 21) [0,1,0] [2,3,0,4,1,0,4,3,2]
    (square_lost 21 [0,1] [0] [2,3,0,4,1,0,4,3,2] (by decide) (by decide))
    (square_lost 21 [] [0,1] [2,3,0,4,1,0,4,3,2] (by decide) (by decide))
    (square_lost 21 [0,1,0] [2] [3,0,4,1,0,4,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 21 <= 21) c266)))
    (lost_context [0] [] (lost_map (table 1 0 4 2 3) (by decide) (lost_le (by decide : 18 <= 21) c243)))

theorem c305 : Lost 23 [0,1,0,2,3,2,0,4,1,0,4,2] :=
  step5 (n := 22) [0,1,0] [2,3,2,0,4,1,0,4,2]
    (square_lost 22 [0,1] [0] [2,3,2,0,4,1,0,4,2] (by decide) (by decide))
    (square_lost 22 [] [0,1] [2,3,2,0,4,1,0,4,2] (by decide) (by decide))
    (square_lost 22 [0,1,0] [2] [3,2,0,4,1,0,4,2] (by decide) (by decide))
    (square_lost 22 [0,1,0] [3,2] [0,4,1,0,4,2] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 2 4 0 1 3) (by decide) (lost_le (by decide : 22 <= 22) (lost_reverse c265))))

theorem c306 : Lost 21 [0,1,0,2,0,3,1,2,0,1,2,1,0] :=
  step5 (n := 20) [0,1,0,2,0] [3,1,2,0,1,2,1,0]
    (square_lost 20 [0,1,0,2] [0] [3,1,2,0,1,2,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c268)))
    (square_lost 20 [0,1] [0,2] [3,1,2,0,1,2,1,0] (by decide) (by decide))
    (square_lost 20 [0,1,0,2,0] [3] [1,2,0,1,2,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 20 <= 20) c269)))

theorem c307 : Lost 21 [0,1,0,2,0,3,4,2,0,1,2,1,0] :=
  step5 (n := 20) [0,1,0,2,0,3,4] [2,0,1,2,1,0]
    (lost_context [0] [2,1,0] (lost_map (table 1 3 0 2 4) (by decide) (lost_le (by decide : 6 <= 20) c24)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c269)))
    (square_lost 20 [0,1,0,2,0,3,4] [2] [0,1,2,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c270)))
    (square_lost 20 [0,1,0,2,0,3] [4] [2,0,1,2,1,0] (by decide) (by decide))

theorem c308 : Lost 21 [0,1,2,0,1,3,0,2,1,0,2,0,1] :=
  step5 (n := 20) [0,1,2,0,1] [3,0,2,1,0,2,0,1]
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 20 <= 20) c267)))
    (square_lost 20 [0,1,2,0] [1] [3,0,2,1,0,2,0,1] (by decide) (by decide))
    (square_lost 20 [] [0,1,2] [3,0,2,1,0,2,0,1] (by decide) (by decide))
    (square_lost 20 [0,1,2,0,1] [3] [0,2,1,0,2,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 20 <= 20) c271)))

theorem c309 : Lost 21 [0,1,2,0,2,3,2,1,0,2,1,2,3] :=
  step5 (n := 20) [0,1,2,0,2] [3,2,1,0,2,1,2,3]
    (square_lost 20 [0,1] [2,0] [3,2,1,0,2,1,2,3] (by decide) (by decide))
    (lost_context [0,1,2,0] [3] (lost_map (table 2 4 1 0 3) (by decide) (lost_le (by decide : 18 <= 20) (lost_reverse c68))))
    (square_lost 20 [0,1,2,0] [2] [3,2,1,0,2,1,2,3] (by decide) (by decide))
    (square_lost 20 [0,1,2,0,2] [3] [2,1,0,2,1,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 20 <= 20) c274)))

theorem c310 : Lost 21 [0,1,2,0,2,3,2,1,0,2,1,2,4] :=
  step5 (n := 20) [0,1,2,0,2] [3,2,1,0,2,1,2,4]
    (square_lost 20 [0,1] [2,0] [3,2,1,0,2,1,2,4] (by decide) (by decide))
    (lost_context [0,1,2,0] [] (lost_map (table 4 3 2 1 0) (by decide) (lost_le (by decide : 16 <= 20) (lost_reverse c65))))
    (square_lost 20 [0,1,2,0] [2] [3,2,1,0,2,1,2,4] (by decide) (by decide))
    (square_lost 20 [0,1,2,0,2] [3] [2,1,0,2,1,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 20 <= 20) c273)))

theorem c311 : Lost 21 [0,1,2,0,3,4,0,2,1,0,2,0,1] :=
  step5 (n := 20) [0,1,2,0] [3,4,0,2,1,0,2,0,1]
    (square_lost 20 [0,1,2] [0] [3,4,0,2,1,0,2,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c271)))
    (lost_context [0] [0,1] (lost_map (table 2 0 1 4 3) (by decide) (lost_le (by decide : 17 <= 20) (lost_reverse c186))))
    (square_lost 20 [0,1,2,0] [3] [4,0,2,1,0,2,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 20 <= 20) c275)))

theorem c312 : Lost 21 [0,1,0,2,0,1,3,1,2,0,1,2,1,3] :=
  step5 (n := 20) [0,1,0,2,0,1] [3,1,2,0,1,2,1,3]
    (lost_context [] [1,2,0,1,2,1,3] (lost_map (table 3 2 0 1 4) (by decide) (lost_le (by decide : 3 <= 20) (lost_reverse c11))))
    (square_lost 20 [0,1,0,2,0] [1] [3,1,2,0,1,2,1,3] (by decide) (by decide))
    (lost_context [0,1,0] [3] (lost_map (table 1 3 2 0 4) (by decide) (lost_le (by decide : 13 <= 20) (lost_reverse c58))))
    (square_lost 20 [0,1,0,2,0,1] [3] [1,2,0,1,2,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 20 <= 20) c279)))

theorem c313 : Lost 21 [0,1,0,2,0,1,3,1,2,0,1,2,1,4] :=
  step5 (n := 20) [0,1,0,2,0,1] [3,1,2,0,1,2,1,4]
    (lost_context [] [1,2,0,1,2,1,4] (lost_map (table 3 2 0 1 4) (by decide) (lost_le (by decide : 3 <= 20) (lost_reverse c11))))
    (square_lost 20 [0,1,0,2,0] [1] [3,1,2,0,1,2,1,4] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 4 3 1 2 0) (by decide) (lost_le (by decide : 12 <= 20) (lost_reverse c53))))
    (square_lost 20 [0,1,0,2,0,1] [3] [1,2,0,1,2,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 20 <= 20) c278)))

theorem c314 : Lost 23 [0,1,0,2,0,1,3,1,2,0,1,2,3,4] :=
  step5 (n := 22) [0,1,0,2,0,1] [3,1,2,0,1,2,3,4]
    (lost_context [] [1,2,0,1,2,3,4] (lost_map (table 3 2 0 1 4) (by decide) (lost_le (by decide : 3 <= 22) (lost_reverse c11))))
    (square_lost 22 [0,1,0,2,0] [1] [3,1,2,0,1,2,3,4] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 4 3 2 1 0) (by decide) (lost_le (by decide : 12 <= 22) (lost_reverse c54))))
    (square_lost 22 [0,1,0,2,0,1] [3] [1,2,0,1,2,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 22 <= 22) c280)))

theorem c315 : Lost 23 [0,1,0,2,0,1,3,4,1,2,0,1,2,3] :=
  step5 (n := 22) [0,1,0,2,0,1] [3,4,1,2,0,1,2,3]
    (lost_context [] [1,2,0,1,2,3] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 2 <= 22) c5)))
    (square_lost 22 [0,1,0,2,0] [1] [3,4,1,2,0,1,2,3] (by decide) (by decide))
    (lost_context [0,1,0,2] [] (lost_map (table 3 2 1 0 4) (by decide) (lost_le (by decide : 19 <= 22) (lost_reverse c261))))
    (square_lost 22 [0,1,0,2,0,1] [3] [4,1,2,0,1,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 22 <= 22) c281)))

theorem c316 : Lost 21 [0,1,0,2,0,1,3,4,3,1,2,1,0,1] :=
  step5 (n := 20) [0,1,0,2,0,1] [3,4,3,1,2,1,0,1]
    (lost_context [] [1,2,1,0,1] (lost_map (table 3 4 2 0 1) (by decide) (lost_le (by decide : 1 <= 20) (lost_reverse c0))))
    (square_lost 20 [0,1,0,2,0] [1] [3,4,3,1,2,1,0,1] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) (lost_reverse c270))))
    (square_lost 20 [0,1,0,2,0,1] [3] [4,3,1,2,1,0,1] (by decide) (by decide))
    (square_lost 20 [0,1,0,2,0,1] [4,3] [1,2,1,0,1] (by decide) (by decide))

theorem c317 : Lost 21 [0,1,0,2,0,3,1,2,0,1,2,1,3,4] :=
  step5 (n := 20) [0,1,0,2,0] [3,1,2,0,1,2,1,3,4]
    (square_lost 20 [0,1,0,2] [0] [3,1,2,0,1,2,1,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c277)))
    (square_lost 20 [0,1] [0,2] [3,1,2,0,1,2,1,3,4] (by decide) (by decide))
    (square_lost 20 [0,1,0,2,0] [3] [1,2,0,1,2,1,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 20 <= 20) c282)))

theorem c318 : Lost 21 [0,1,0,2,0,3,4,1,2,0,1,2,1,3] :=
  step5 (n := 20) [0,1,0,2,0] [3,4,1,2,0,1,2,1,3]
    (square_lost 20 [0,1,0,2] [0] [3,4,1,2,0,1,2,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c278)))
    (square_lost 20 [0,1] [0,2] [3,4,1,2,0,1,2,1,3] (by decide) (by decide))
    (square_lost 20 [0,1,0,2,0] [3] [4,1,2,0,1,2,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 20 <= 20) c283)))

theorem c319 : Lost 21 [0,1,0,2,0,3,4,1,2,0,1,2,1,4] :=
  step5 (n := 20) [0,1,0,2,0] [3,4,1,2,0,1,2,1,4]
    (square_lost 20 [0,1,0,2] [0] [3,4,1,2,0,1,2,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c279)))
    (square_lost 20 [0,1] [0,2] [3,4,1,2,0,1,2,1,4] (by decide) (by decide))
    (square_lost 20 [0,1,0,2,0] [3] [4,1,2,0,1,2,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 19 <= 20) c249)))

theorem c320 : Lost 23 [0,1,0,2,0,3,4,1,2,0,1,2,4,3] :=
  step5 (n := 22) [0,1,0,2,0] [3,4,1,2,0,1,2,4,3]
    (square_lost 22 [0,1,0,2] [0] [3,4,1,2,0,1,2,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c280)))
    (square_lost 22 [0,1] [0,2] [3,4,1,2,0,1,2,4,3] (by decide) (by decide))
    (square_lost 22 [0,1,0,2,0] [3] [4,1,2,0,1,2,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 22 <= 22) c284)))

theorem c321 : Lost 23 [0,1,0,2,0,3,4,3,1,2,0,1,2,4] :=
  step5 (n := 22) [0,1,0,2,0] [3,4,3,1,2,0,1,2,4]
    (square_lost 22 [0,1,0,2] [0] [3,4,3,1,2,0,1,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c281)))
    (square_lost 22 [0,1] [0,2] [3,4,3,1,2,0,1,2,4] (by decide) (by decide))
    (square_lost 22 [0,1,0,2,0] [3] [4,3,1,2,0,1,2,4] (by decide) (by decide))
    (square_lost 22 [0,1,0,2,0] [4,3] [1,2,0,1,2,4] (by decide) (by decide))

theorem c322 : Lost 21 [0,1,0,2,1,0,3,4,3,2,0,1,2,0] :=
  step5 (n := 20) [] [0,1,0,2,1,0,3,4,3,2,0,1,2,0]
    (square_lost 20 [] [0] [1,0,2,1,0,3,4,3,2,0,1,2,0] (by decide) (by decide))
    (square_lost 20 [] [1,0] [2,1,0,3,4,3,2,0,1,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 19 <= 20) (lost_reverse c250))))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 19 <= 20) (lost_reverse c251))))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 20 <= 20) (lost_reverse c286))))

theorem c323 : Lost 21 [0,1,0,2,3,4,3,1,2,0,1,2,1,0] :=
  step5 (n := 20) [0,1,0,2] [3,4,3,1,2,0,1,2,1,0]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 19 <= 20) c248)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c275)))
    (square_lost 20 [0,1,0] [2] [3,4,3,1,2,0,1,2,1,0] (by decide) (by decide))
    (square_lost 20 [0,1,0,2] [3] [4,3,1,2,0,1,2,1,0] (by decide) (by decide))
    (square_lost 20 [0,1,0,2] [4,3] [1,2,0,1,2,1,0] (by decide) (by decide))

theorem c324 : Lost 21 [0,1,0,2,3,4,3,1,2,0,1,2,1,3] :=
  step5 (n := 20) [0,1,0,2] [3,4,3,1,2,0,1,2,1,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 19 <= 20) c249)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c276)))
    (square_lost 20 [0,1,0] [2] [3,4,3,1,2,0,1,2,1,3] (by decide) (by decide))
    (square_lost 20 [0,1,0,2] [3] [4,3,1,2,0,1,2,1,3] (by decide) (by decide))
    (square_lost 20 [0,1,0,2] [4,3] [1,2,0,1,2,1,3] (by decide) (by decide))

theorem c325 : Lost 21 [0,1,2,0,1,3,0,2,1,0,2,0,3,4] :=
  step5 (n := 20) [0,1,2,0,1] [3,0,2,1,0,2,0,3,4]
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 20 <= 20) c272)))
    (square_lost 20 [0,1,2,0] [1] [3,0,2,1,0,2,0,3,4] (by decide) (by decide))
    (square_lost 20 [] [0,1,2] [3,0,2,1,0,2,0,3,4] (by decide) (by decide))
    (square_lost 20 [0,1,2,0,1] [3] [0,2,1,0,2,0,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 20 <= 20) c285)))

theorem c326 : Lost 21 [0,1,2,0,1,3,4,0,2,1,0,2,0,3] :=
  step5 (n := 20) [0,1,2,0,1] [3,4,0,2,1,0,2,0,3]
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 20 <= 20) c273)))
    (square_lost 20 [0,1,2,0] [1] [3,4,0,2,1,0,2,0,3] (by decide) (by decide))
    (square_lost 20 [] [0,1,2] [3,4,0,2,1,0,2,0,3] (by decide) (by decide))
    (square_lost 20 [0,1,2,0,1] [3] [4,0,2,1,0,2,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 20 <= 20) c286)))

theorem c327 : Lost 21 [0,1,2,0,1,3,4,0,2,1,0,2,0,4] :=
  step5 (n := 20) [0,1,2,0,1] [3,4,0,2,1,0,2,0,4]
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 20 <= 20) c274)))
    (square_lost 20 [0,1,2,0] [1] [3,4,0,2,1,0,2,0,4] (by decide) (by decide))
    (square_lost 20 [] [0,1,2] [3,4,0,2,1,0,2,0,4] (by decide) (by decide))
    (square_lost 20 [0,1,2,0,1] [3] [4,0,2,1,0,2,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 19 <= 20) c251)))

theorem c328 : Lost 23 [0,1,2,0,1,3,4,0,2,1,0,2,4,3] :=
  step5 (n := 22) [0,1,2,0,1] [3,4,0,2,1,0,2,4,3]
    (lost_context [0,1,2] [] (lost_map (table 0 1 3 4 2) (by decide) (lost_le (by decide : 22 <= 22) c304)))
    (square_lost 22 [0,1,2,0] [1] [3,4,0,2,1,0,2,4,3] (by decide) (by decide))
    (square_lost 22 [] [0,1,2] [3,4,0,2,1,0,2,4,3] (by decide) (by decide))
    (square_lost 22 [0,1,2,0,1] [3] [4,0,2,1,0,2,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 22 <= 22) c287)))

theorem c329 : Lost 23 [0,1,2,0,1,3,4,3,0,2,1,0,2,4] :=
  step5 (n := 22) [0,1,2,0,1] [3,4,3,0,2,1,0,2,4]
    (lost_context [0,1,2] [] (lost_map (table 0 1 3 4 2) (by decide) (lost_le (by decide : 22 <= 22) c263)))
    (square_lost 22 [0,1,2,0] [1] [3,4,3,0,2,1,0,2,4] (by decide) (by decide))
    (square_lost 22 [] [0,1,2] [3,4,3,0,2,1,0,2,4] (by decide) (by decide))
    (square_lost 22 [0,1,2,0,1] [3] [4,3,0,2,1,0,2,4] (by decide) (by decide))
    (square_lost 22 [0,1,2,0,1] [4,3] [0,2,1,0,2,4] (by decide) (by decide))

theorem c330 : Lost 21 [0,1,2,0,3,4,0,2,1,0,2,0,4,3] :=
  step5 (n := 20) [0,1,2,0] [3,4,0,2,1,0,2,0,4,3]
    (square_lost 20 [0,1,2] [0] [3,4,0,2,1,0,2,0,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c285)))
    (lost_context [0] [0,4,3] (lost_map (table 2 0 1 4 3) (by decide) (lost_le (by decide : 17 <= 20) (lost_reverse c186))))
    (square_lost 20 [0,1,2,0] [3] [4,0,2,1,0,2,0,4,3] (by decide) (by decide))
    (lost_context [] [3] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 20 <= 20) c276)))

theorem c331 : Lost 21 [0,1,2,0,3,4,3,0,2,1,0,2,0,4] :=
  step5 (n := 20) [0,1,2,0] [3,4,3,0,2,1,0,2,0,4]
    (square_lost 20 [0,1,2] [0] [3,4,3,0,2,1,0,2,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c286)))
    (lost_context [0] [0,4] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 16 <= 20) (lost_reverse c212))))
    (square_lost 20 [0,1,2,0] [3] [4,3,0,2,1,0,2,0,4] (by decide) (by decide))
    (square_lost 20 [0,1,2,0] [4,3] [0,2,1,0,2,0,4] (by decide) (by decide))

theorem c332 : Lost 23 [0,1,2,0,3,4,3,0,2,1,0,2,3,4] :=
  step5 (n := 22) [0,1,2,0] [3,4,3,0,2,1,0,2,3,4]
    (square_lost 22 [0,1,2] [0] [3,4,3,0,2,1,0,2,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c287)))
    (lost_context [0] [3,4] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 16 <= 22) (lost_reverse c212))))
    (square_lost 22 [0,1,2,0] [3] [4,3,0,2,1,0,2,3,4] (by decide) (by decide))
    (square_lost 22 [0,1,2,0] [4,3] [0,2,1,0,2,3,4] (by decide) (by decide))

theorem c333 : Lost 23 [0,1,0,2,0,1,3,4,3,1,2,0,1,2,3] :=
  step5 (n := 22) [0,1,0,2,0,1] [3,4,3,1,2,0,1,2,3]
    (lost_context [] [1,2,0,1,2,3] (lost_map (table 3 4 2 0 1) (by decide) (lost_le (by decide : 1 <= 22) (lost_reverse c0))))
    (square_lost 22 [0,1,0,2,0] [1] [3,4,3,1,2,0,1,2,3] (by decide) (by decide))
    (lost_context [0,1,0,2] [] (lost_map (table 3 2 1 0 4) (by decide) (lost_le (by decide : 22 <= 22) (lost_reverse c265))))
    (square_lost 22 [0,1,0,2,0,1] [3] [4,3,1,2,0,1,2,3] (by decide) (by decide))
    (square_lost 22 [0,1,0,2,0,1] [4,3] [1,2,0,1,2,3] (by decide) (by decide))

theorem c334 : Lost 21 [0,1,0,2,1,0,3,4,3,2,0,1,2,1,3] :=
  step5 (n := 20) [] [0,1,0,2,1,0,3,4,3,2,0,1,2,1,3]
    (square_lost 20 [] [0] [1,0,2,1,0,3,4,3,2,0,1,2,1,3] (by decide) (by decide))
    (square_lost 20 [] [1,0] [2,1,0,3,4,3,2,0,1,2,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 20 <= 20) c291)))
    (lost_context [] [] (lost_map (table 3 1 2 0 4) (by decide) (lost_le (by decide : 20 <= 20) (lost_reverse c294))))
    (lost_context [] [] (lost_map (table 3 1 2 0 4) (by decide) (lost_le (by decide : 20 <= 20) (lost_reverse c295))))

theorem c335 : Lost 21 [0,1,0,2,1,0,3,4,3,2,0,1,2,1,4] :=
  step5 (n := 20) [0,1,0,2,1,0,3,4,3] [2,0,1,2,1,4]
    (lost_context [] [1,2,1,4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c262)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c286)))
    (square_lost 20 [0,1,0,2,1,0,3,4,3] [2] [0,1,2,1,4] (by decide) (by decide))
    (square_lost 20 [0,1,0,2,1,0,3,4] [3] [2,0,1,2,1,4] (by decide) (by decide))
    (square_lost 20 [0,1,0,2,1,0] [3,4] [2,0,1,2,1,4] (by decide) (by decide))

theorem c336 : Lost 16 [0,1,0,2,1,2,0,1,0,2,3,4,0,2,0] :=
  step5 (n := 15) [0,1,0,2,1,2,0,1,0,2] [3,4,0,2,0]
    (lost_context [0,1,0,2,1,2,0] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 7 <= 15) (lost_reverse c26))))
    (lost_context [] [3,4,0,2,0] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 4 <= 15) c105)))
    (square_lost 15 [0,1,0,2,1,2,0,1,0] [2] [3,4,0,2,0] (by decide) (by decide))
    (square_lost 15 [0,1,0,2,1,2,0,1,0,2] [3] [4,0,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 15 <= 15) c288)))

theorem c337 : Lost 16 [0,1,0,2,1,2,0,1,0,3,4,3,0,2,0] :=
  step5 (n := 15) [0,1,0,2,1,2,0,1,0] [3,4,3,0,2,0]
    (square_lost 15 [0,1,0,2,1,2,0,1] [0] [3,4,3,0,2,0] (by decide) (by decide))
    (square_lost 15 [0,1,0,2,1,2] [0,1] [3,4,3,0,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 15 <= 15) c288)))
    (square_lost 15 [0,1,0,2,1,2,0,1,0] [3] [4,3,0,2,0] (by decide) (by decide))
    (square_lost 15 [0,1,0,2,1,2,0,1,0] [4,3] [0,2,0] (by decide) (by decide))

theorem c338 : Lost 21 [0,1,2,0,2,1,0,1,2,0,3,4,0,1,2] :=
  step5 (n := 20) [0,1,2,0,2,1,0,1,2,0] [3,4,0,1,2]
    (square_lost 20 [0,1,2,0,2,1,0,1,2] [0] [3,4,0,1,2] (by decide) (by decide))
    (lost_context [0,1,2,0] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 18 <= 20) c213)))
    (lost_context [] [0,1,2] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 2 <= 20) c83)))
    (square_lost 20 [0,1,2,0,2,1,0,1,2,0] [3] [4,0,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 20 <= 20) c289)))

theorem c339 : Lost 21 [0,1,2,1,0,2,1,3,4,0,1,2,0,2,1] :=
  step5 (n := 20) [0,1,2,1,0,2,1,3,4] [0,1,2,0,2,1]
    (square_lost 20 [0,1,2,1,0,2,1,3,4] [0] [1,2,0,2,1] (by decide) (by decide))
    (lost_context [] [2,1] (lost_map (table 0 2 1 4 3) (by decide) (lost_le (by decide : 19 <= 20) (lost_reverse c246))))
    (lost_context [0,1] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 20 <= 20) c271)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c290)))
    (square_lost 20 [0,1,2,1,0,2,1,3] [4] [0,1,2,0,2,1] (by decide) (by decide))

theorem c340 : Lost 21 [0,1,2,1,0,2,1,3,4,3,1,2,0,2,1] :=
  step5 (n := 20) [0,1,2,1,0,2,1,3,4,3] [1,2,0,2,1]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c290)))
    (square_lost 20 [0,1,2,1,0,2,1,3,4,3] [1] [2,0,2,1] (by decide) (by decide))
    (lost_context [0,1] [2,1] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 16 <= 20) c212)))
    (square_lost 20 [0,1,2,1,0,2,1,3,4] [3] [1,2,0,2,1] (by decide) (by decide))
    (square_lost 20 [0,1,2,1,0,2,1] [3,4] [1,2,0,2,1] (by decide) (by decide))

theorem c341 : Lost 21 [0,1,2,1,0,2,1,3,4,3,1,2,0,2,3] :=
  step5 (n := 20) [0,1,2,1,0,2,1,3,4,3] [1,2,0,2,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c291)))
    (square_lost 20 [0,1,2,1,0,2,1,3,4,3] [1] [2,0,2,3] (by decide) (by decide))
    (lost_context [0,1] [2,3] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 16 <= 20) c212)))
    (square_lost 20 [0,1,2,1,0,2,1,3,4] [3] [1,2,0,2,3] (by decide) (by decide))
    (square_lost 20 [0,1,2,1,0,2,1] [3,4] [1,2,0,2,3] (by decide) (by decide))

theorem c342 : Lost 21 [0,1,2,1,0,2,3,4,0,1,2,0,1,0,3] :=
  step5 (n := 20) [0,1,2,1,0,2] [3,4,0,1,2,0,1,0,3]
    (lost_context [0,1] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 20 <= 20) c273)))
    (lost_context [] [0,3] (lost_map (table 1 0 2 4 3) (by decide) (lost_le (by decide : 20 <= 20) (lost_reverse c271))))
    (square_lost 20 [0,1,2,1,0] [2] [3,4,0,1,2,0,1,0,3] (by decide) (by decide))
    (square_lost 20 [0,1,2,1,0,2] [3] [4,0,1,2,0,1,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 20 <= 20) c293)))

theorem c343 : Lost 21 [0,1,2,1,0,2,3,4,0,1,2,0,1,0,4] :=
  step5 (n := 20) [0,1,2,1,0,2] [3,4,0,1,2,0,1,0,4]
    (lost_context [0,1] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 20 <= 20) c274)))
    (lost_context [] [0,4] (lost_map (table 1 0 2 4 3) (by decide) (lost_le (by decide : 20 <= 20) (lost_reverse c271))))
    (square_lost 20 [0,1,2,1,0] [2] [3,4,0,1,2,0,1,0,4] (by decide) (by decide))
    (square_lost 20 [0,1,2,1,0,2] [3] [4,0,1,2,0,1,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 20 <= 20) c292)))

theorem c344 : Lost 23 [0,1,2,1,0,2,3,4,3,0,1,2,0,1,4] :=
  step5 (n := 22) [0,1,2,1,0,2] [3,4,3,0,1,2,0,1,4]
    (lost_context [0,1,2,1] [] (lost_map (table 0 2 3 4 1) (by decide) (lost_le (by decide : 22 <= 22) c263)))
    (lost_context [] [4] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 19 <= 22) (lost_reverse c250))))
    (square_lost 22 [0,1,2,1,0] [2] [3,4,3,0,1,2,0,1,4] (by decide) (by decide))
    (square_lost 22 [0,1,2,1,0,2] [3] [4,3,0,1,2,0,1,4] (by decide) (by decide))
    (square_lost 22 [0,1,2,1,0,2] [4,3] [0,1,2,0,1,4] (by decide) (by decide))

theorem c345 : Lost 21 [0,1,2,1,0,3,4,3,0,1,2,0,1,0,3] :=
  step5 (n := 20) [0,1,2,1,0] [3,4,3,0,1,2,0,1,0,3]
    (square_lost 20 [0,1,2,1] [0] [3,4,3,0,1,2,0,1,0,3] (by decide) (by decide))
    (lost_context [0,1] [0,3] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 16 <= 20) (lost_reverse c212))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c292)))
    (square_lost 20 [0,1,2,1,0] [3] [4,3,0,1,2,0,1,0,3] (by decide) (by decide))
    (square_lost 20 [0,1,2,1,0] [4,3] [0,1,2,0,1,0,3] (by decide) (by decide))

theorem c346 : Lost 21 [0,1,2,1,0,3,4,3,0,1,2,0,1,0,4] :=
  step5 (n := 20) [0,1,2,1,0] [3,4,3,0,1,2,0,1,0,4]
    (square_lost 20 [0,1,2,1] [0] [3,4,3,0,1,2,0,1,0,4] (by decide) (by decide))
    (lost_context [0,1] [0,4] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 16 <= 20) (lost_reverse c212))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c293)))
    (square_lost 20 [0,1,2,1,0] [3] [4,3,0,1,2,0,1,0,4] (by decide) (by decide))
    (square_lost 20 [0,1,2,1,0] [4,3] [0,1,2,0,1,0,4] (by decide) (by decide))

theorem c347 : Lost 21 [0,1,2,1,3,0,4,0,3,1,2,3,1,3,0] :=
  step5 (n := 20) [0,1,2,1,3] [0,4,0,3,1,2,3,1,3,0]
    (square_lost 20 [0,1,2,1,3] [0] [4,0,3,1,2,3,1,3,0] (by decide) (by decide))
    (lost_context [0,1] [3,0] (lost_map (table 1 3 2 0 4) (by decide) (lost_le (by decide : 16 <= 20) (lost_reverse c212))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c294)))
    (square_lost 20 [0,1,2,1] [3] [0,4,0,3,1,2,3,1,3,0] (by decide) (by decide))
    (square_lost 20 [0,1,2,1,3] [4,0] [3,1,2,3,1,3,0] (by decide) (by decide))

theorem c348 : Lost 21 [0,1,2,1,3,0,4,0,3,1,2,3,1,3,4] :=
  step5 (n := 20) [0,1,2,1,3] [0,4,0,3,1,2,3,1,3,4]
    (square_lost 20 [0,1,2,1,3] [0] [4,0,3,1,2,3,1,3,4] (by decide) (by decide))
    (lost_context [0,1] [3,4] (lost_map (table 1 3 2 0 4) (by decide) (lost_le (by decide : 16 <= 20) (lost_reverse c212))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 20) c295)))
    (square_lost 20 [0,1,2,1] [3] [0,4,0,3,1,2,3,1,3,4] (by decide) (by decide))
    (square_lost 20 [0,1,2,1,3] [4,0] [3,1,2,3,1,3,4] (by decide) (by decide))

theorem c349 : Lost 23 [0,1,2,1,3,2,0,4,0,3,1,2,3,1,4] :=
  step5 (n := 22) [0,1,2,1,3,2] [0,4,0,3,1,2,3,1,4]
    (square_lost 22 [0,1,2,1,3,2] [0] [4,0,3,1,2,3,1,4] (by decide) (by decide))
    (lost_context [] [4] (lost_map (table 1 3 2 0 4) (by decide) (lost_le (by decide : 19 <= 22) (lost_reverse c251))))
    (square_lost 22 [0,1,2,1,3] [2] [0,4,0,3,1,2,3,1,4] (by decide) (by decide))
    (lost_context [0,1,2,1] [] (lost_map (table 3 2 0 4 1) (by decide) (lost_le (by decide : 22 <= 22) c263)))
    (square_lost 22 [0,1,2,1,3,2] [4,0] [3,1,2,3,1,4] (by decide) (by decide))

theorem c350 : Lost 23 [0,1,2,1,3,2,4,0,4,3,1,2,3,1,0] :=
  step5 (n := 22) [0,1,2,1,3,2] [4,0,4,3,1,2,3,1,0]
    (square_lost 22 [0,1,2,1,3,2] [0,4] [3,1,2,3,1,0] (by decide) (by decide))
    (lost_context [] [0] (lost_map (table 1 3 2 4 0) (by decide) (lost_le (by decide : 20 <= 22) (lost_reverse c286))))
    (square_lost 22 [0,1,2,1,3] [2] [4,0,4,3,1,2,3,1,0] (by decide) (by decide))
    (lost_context [0,1,2,1] [] (lost_map (table 3 2 4 0 1) (by decide) (lost_le (by decide : 22 <= 22) c263)))
    (square_lost 22 [0,1,2,1,3,2] [4] [0,4,3,1,2,3,1,0] (by decide) (by decide))

theorem c351 : Lost 21 [0,1,0,2,3,2,4,1,0,4,0,1,4,1,0,4] :=
  step5 (n := 20) [0,1,0] [2,3,2,4,1,0,4,0,1,4,1,0,4]
    (square_lost 20 [0,1] [0] [2,3,2,4,1,0,4,0,1,4,1,0,4] (by decide) (by decide))
    (square_lost 20 [] [0,1] [2,3,2,4,1,0,4,0,1,4,1,0,4] (by decide) (by decide))
    (square_lost 20 [0,1,0] [2] [3,2,4,1,0,4,0,1,4,1,0,4] (by decide) (by decide))
    (square_lost 20 [0,1,0] [3,2] [4,1,0,4,0,1,4,1,0,4] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 20 <= 20) (lost_reverse c289))))

theorem c352 : Lost 22 [0,1,0,2,0,3,1,0,3,0] :=
  step5 (n := 21) [0,1,0] [2,0,3,1,0,3,0]
    (square_lost 21 [0,1] [0] [2,0,3,1,0,3,0] (by decide) (by decide))
    (square_lost 21 [] [0,1] [2,0,3,1,0,3,0] (by decide) (by decide))
    (square_lost 21 [0,1,0] [2] [0,3,1,0,3,0] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 0 4 3 1 2) (by decide) (lost_le (by decide : 18 <= 21) (lost_reverse c68))))
    (lost_context [] [] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 21 <= 21) (lost_reverse c298))))

theorem c353 : Lost 24 [0,1,0,2,0,3,1,0,3,4] :=
  step5 (n := 23) [0,1,0] [2,0,3,1,0,3,4]
    (square_lost 23 [0,1] [0] [2,0,3,1,0,3,4] (by decide) (by decide))
    (square_lost 23 [] [0,1] [2,0,3,1,0,3,4] (by decide) (by decide))
    (square_lost 23 [0,1,0] [2] [0,3,1,0,3,4] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 4 0 3 1 2) (by decide) (lost_le (by decide : 17 <= 23) (lost_reverse c67))))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 23 <= 23) c300)))

theorem c354 : Lost 23 [0,1,0,2,0,3,1,0,3,2,4] :=
  step5 (n := 22) [0,1,0] [2,0,3,1,0,3,2,4]
    (square_lost 22 [0,1] [0] [2,0,3,1,0,3,2,4] (by decide) (by decide))
    (square_lost 22 [] [0,1] [2,0,3,1,0,3,2,4] (by decide) (by decide))
    (square_lost 22 [0,1,0] [2] [0,3,1,0,3,2,4] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 4 2 0 3 1) (by decide) (lost_le (by decide : 16 <= 22) (lost_reverse c66))))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 22 <= 22) c304)))

theorem c355 : Lost 24 [0,1,0,2,3,0,4,1,0,4,3] :=
  step5 (n := 23) [0,1,0] [2,3,0,4,1,0,4,3]
    (square_lost 23 [0,1] [0] [2,3,0,4,1,0,4,3] (by decide) (by decide))
    (square_lost 23 [] [0,1] [2,3,0,4,1,0,4,3] (by decide) (by decide))
    (square_lost 23 [0,1,0] [2] [3,0,4,1,0,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 23 <= 23) c305)))
    (lost_context [0] [] (lost_map (table 3 4 0 1 2) (by decide) (lost_le (by decide : 20 <= 23) (lost_reverse c260))))

theorem c356 : Lost 24 [0,1,0,2,3,2,0,4,1,0,4] :=
  step5 (n := 23) [0,1,0] [2,3,2,0,4,1,0,4]
    (square_lost 23 [0,1] [0] [2,3,2,0,4,1,0,4] (by decide) (by decide))
    (square_lost 23 [] [0,1] [2,3,2,0,4,1,0,4] (by decide) (by decide))
    (square_lost 23 [0,1,0] [2] [3,2,0,4,1,0,4] (by decide) (by decide))
    (square_lost 23 [0,1,0] [3,2] [0,4,1,0,4] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 23 <= 23) (lost_reverse c301))))

theorem c357 : Lost 22 [0,1,0,2,0,3,2,0,1,2,1,0] :=
  step5 (n := 21) [0,1,0,2,0,3] [2,0,1,2,1,0]
    (lost_context [0] [1,2,1,0] (lost_map (table 1 3 0 2 4) (by decide) (lost_le (by decide : 3 <= 21) c11)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c306)))
    (square_lost 21 [0,1,0,2,0,3] [2] [0,1,2,1,0] (by decide) (by decide))
    (square_lost 21 [0,1,0,2,0] [3] [2,0,1,2,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c307)))

theorem c358 : Lost 22 [0,1,2,0,3,0,2,1,0,2,0,1] :=
  step5 (n := 21) [0,1,2,0] [3,0,2,1,0,2,0,1]
    (square_lost 21 [0,1,2] [0] [3,0,2,1,0,2,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c308)))
    (lost_context [0,1] [0,1] (lost_map (table 2 4 0 3 1) (by decide) (lost_le (by decide : 18 <= 21) c68)))
    (square_lost 21 [0,1,2,0] [3] [0,2,1,0,2,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 21 <= 21) c311)))

theorem c359 : Lost 24 [0,1,0,2,0,1,3,1,2,0,1,2,4] :=
  step5 (n := 23) [0,1,0,2,0,1] [3,1,2,0,1,2,4]
    (lost_context [] [1,2,0,1,2,4] (lost_map (table 3 2 0 1 4) (by decide) (lost_le (by decide : 3 <= 23) (lost_reverse c11))))
    (square_lost 23 [0,1,0,2,0] [1] [3,1,2,0,1,2,4] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 4 1 2 0 3) (by decide) (lost_le (by decide : 13 <= 23) (lost_reverse c59))))
    (square_lost 23 [0,1,0,2,0,1] [3] [1,2,0,1,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 23 <= 23) c315)))

theorem c360 : Lost 22 [0,1,0,2,0,1,3,4,1,2,1,0,1] :=
  step5 (n := 21) [0,1,0,2,0,1] [3,4,1,2,1,0,1]
    (lost_context [] [1,2,1,0,1] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 2 <= 21) c5)))
    (square_lost 21 [0,1,0,2,0] [1] [3,4,1,2,1,0,1] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 0 2 4 3) (by decide) (lost_le (by decide : 21 <= 21) (lost_reverse c307))))
    (square_lost 21 [0,1,0,2,0,1] [3] [4,1,2,1,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 21 <= 21) c316)))

theorem c361 : Lost 22 [0,1,0,2,0,3,1,2,0,1,2,1,3] :=
  step5 (n := 21) [0,1,0,2,0] [3,1,2,0,1,2,1,3]
    (square_lost 21 [0,1,0,2] [0] [3,1,2,0,1,2,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c312)))
    (square_lost 21 [0,1] [0,2] [3,1,2,0,1,2,1,3] (by decide) (by decide))
    (square_lost 21 [0,1,0,2,0] [3] [1,2,0,1,2,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 21 <= 21) c319)))

theorem c362 : Lost 22 [0,1,0,2,0,3,1,2,0,1,2,1,4] :=
  step5 (n := 21) [0,1,0,2,0] [3,1,2,0,1,2,1,4]
    (square_lost 21 [0,1,0,2] [0] [3,1,2,0,1,2,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c313)))
    (square_lost 21 [0,1] [0,2] [3,1,2,0,1,2,1,4] (by decide) (by decide))
    (square_lost 21 [0,1,0,2,0] [3] [1,2,0,1,2,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 21 <= 21) c318)))

theorem c363 : Lost 24 [0,1,0,2,0,3,1,2,0,1,2,3,4] :=
  step5 (n := 23) [0,1,0,2,0] [3,1,2,0,1,2,3,4]
    (square_lost 23 [0,1,0,2] [0] [3,1,2,0,1,2,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c314)))
    (square_lost 23 [0,1] [0,2] [3,1,2,0,1,2,3,4] (by decide) (by decide))
    (square_lost 23 [0,1,0,2,0] [3] [1,2,0,1,2,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 23 <= 23) c320)))

theorem c364 : Lost 24 [0,1,0,2,0,3,4,1,2,0,1,2,3] :=
  step5 (n := 23) [0,1,0,2,0] [3,4,1,2,0,1,2,3]
    (square_lost 23 [0,1,0,2] [0] [3,4,1,2,0,1,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c315)))
    (square_lost 23 [0,1] [0,2] [3,4,1,2,0,1,2,3] (by decide) (by decide))
    (square_lost 23 [0,1,0,2,0] [3] [4,1,2,0,1,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 23 <= 23) c321)))

theorem c365 : Lost 22 [0,1,0,2,0,3,4,3,1,2,1,0,1] :=
  step5 (n := 21) [0,1,0,2,0] [3,4,3,1,2,1,0,1]
    (square_lost 21 [0,1,0,2] [0] [3,4,3,1,2,1,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c316)))
    (square_lost 21 [0,1] [0,2] [3,4,3,1,2,1,0,1] (by decide) (by decide))
    (square_lost 21 [0,1,0,2,0] [3] [4,3,1,2,1,0,1] (by decide) (by decide))
    (square_lost 21 [0,1,0,2,0] [4,3] [1,2,1,0,1] (by decide) (by decide))

theorem c366 : Lost 22 [0,1,0,2,1,0,3,4,2,0,1,2,0] :=
  step5 (n := 21) [] [0,1,0,2,1,0,3,4,2,0,1,2,0]
    (square_lost 21 [] [0] [1,0,2,1,0,3,4,2,0,1,2,0] (by decide) (by decide))
    (square_lost 21 [] [1,0] [2,1,0,3,4,2,0,1,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 4 3) (by decide) (lost_le (by decide : 20 <= 21) (lost_reverse c271))))
    (lost_context [] [] (lost_map (table 0 2 1 4 3) (by decide) (lost_le (by decide : 21 <= 21) (lost_reverse c327))))
    (lost_context [] [] (lost_map (table 0 2 1 4 3) (by decide) (lost_le (by decide : 21 <= 21) (lost_reverse c326))))

theorem c367 : Lost 22 [0,1,0,2,1,0,3,4,3,0,1,2,0] :=
  step5 (n := 21) [] [0,1,0,2,1,0,3,4,3,0,1,2,0]
    (square_lost 21 [] [0] [1,0,2,1,0,3,4,3,0,1,2,0] (by decide) (by decide))
    (square_lost 21 [] [1,0] [2,1,0,3,4,3,0,1,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 20 <= 21) (lost_reverse c275))))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 20 <= 21) (lost_reverse c276))))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 21 <= 21) (lost_reverse c331))))

theorem c368 : Lost 22 [0,1,0,2,3,2,1,4,0,1,4,1,0] :=
  step5 (n := 21) [0,1,0] [2,3,2,1,4,0,1,4,1,0]
    (square_lost 21 [0,1] [0] [2,3,2,1,4,0,1,4,1,0] (by decide) (by decide))
    (square_lost 21 [] [0,1] [2,3,2,1,4,0,1,4,1,0] (by decide) (by decide))
    (square_lost 21 [0,1,0] [2] [3,2,1,4,0,1,4,1,0] (by decide) (by decide))
    (square_lost 21 [0,1,0] [3,2] [1,4,0,1,4,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 21 <= 21) c323)))

theorem c369 : Lost 22 [0,1,0,2,3,2,1,4,0,1,4,1,2] :=
  step5 (n := 21) [0,1,0] [2,3,2,1,4,0,1,4,1,2]
    (square_lost 21 [0,1] [0] [2,3,2,1,4,0,1,4,1,2] (by decide) (by decide))
    (square_lost 21 [] [0,1] [2,3,2,1,4,0,1,4,1,2] (by decide) (by decide))
    (square_lost 21 [0,1,0] [2] [3,2,1,4,0,1,4,1,2] (by decide) (by decide))
    (square_lost 21 [0,1,0] [3,2] [1,4,0,1,4,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 21 <= 21) c324)))

theorem c370 : Lost 22 [0,1,0,2,3,4,1,2,0,1,2,1,0] :=
  step5 (n := 21) [0,1,0,2] [3,4,1,2,0,1,2,1,0]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 21) c269)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c311)))
    (square_lost 21 [0,1,0] [2] [3,4,1,2,0,1,2,1,0] (by decide) (by decide))
    (square_lost 21 [0,1,0,2] [3] [4,1,2,0,1,2,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 21 <= 21) c323)))

theorem c371 : Lost 22 [0,1,2,0,1,3,0,2,1,0,2,0,3] :=
  step5 (n := 21) [0,1,2,0,1] [3,0,2,1,0,2,0,3]
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 21 <= 21) c309)))
    (square_lost 21 [0,1,2,0] [1] [3,0,2,1,0,2,0,3] (by decide) (by decide))
    (square_lost 21 [] [0,1,2] [3,0,2,1,0,2,0,3] (by decide) (by decide))
    (square_lost 21 [0,1,2,0,1] [3] [0,2,1,0,2,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 21 <= 21) c327)))

theorem c372 : Lost 22 [0,1,2,0,1,3,0,2,1,0,2,0,4] :=
  step5 (n := 21) [0,1,2,0,1] [3,0,2,1,0,2,0,4]
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 21 <= 21) c310)))
    (square_lost 21 [0,1,2,0] [1] [3,0,2,1,0,2,0,4] (by decide) (by decide))
    (square_lost 21 [] [0,1,2] [3,0,2,1,0,2,0,4] (by decide) (by decide))
    (square_lost 21 [0,1,2,0,1] [3] [0,2,1,0,2,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 21 <= 21) c326)))

theorem c373 : Lost 24 [0,1,2,0,1,3,0,2,1,0,2,3,4] :=
  step5 (n := 23) [0,1,2,0,1] [3,0,2,1,0,2,3,4]
    (lost_context [0,1,2] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 23 <= 23) c354)))
    (square_lost 23 [0,1,2,0] [1] [3,0,2,1,0,2,3,4] (by decide) (by decide))
    (square_lost 23 [] [0,1,2] [3,0,2,1,0,2,3,4] (by decide) (by decide))
    (square_lost 23 [0,1,2,0,1] [3] [0,2,1,0,2,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 23 <= 23) c328)))

theorem c374 : Lost 24 [0,1,2,0,1,3,4,0,2,1,0,2,3] :=
  step5 (n := 23) [0,1,2,0,1] [3,4,0,2,1,0,2,3]
    (lost_context [0,1,2] [] (lost_map (table 0 1 3 4 2) (by decide) (lost_le (by decide : 23 <= 23) c300)))
    (square_lost 23 [0,1,2,0] [1] [3,4,0,2,1,0,2,3] (by decide) (by decide))
    (square_lost 23 [] [0,1,2] [3,4,0,2,1,0,2,3] (by decide) (by decide))
    (square_lost 23 [0,1,2,0,1] [3] [4,0,2,1,0,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 23 <= 23) c329)))

theorem c375 : Lost 22 [0,1,2,0,3,0,2,1,0,2,0,3,4] :=
  step5 (n := 21) [0,1,2,0] [3,0,2,1,0,2,0,3,4]
    (square_lost 21 [0,1,2] [0] [3,0,2,1,0,2,0,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c325)))
    (lost_context [0,1,2] [] (lost_map (table 0 2 3 1 4) (by decide) (lost_le (by decide : 15 <= 21) c64)))
    (square_lost 21 [0,1,2,0] [3] [0,2,1,0,2,0,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 21 <= 21) c330)))

theorem c376 : Lost 22 [0,1,2,0,3,4,0,2,1,0,2,0,3] :=
  step5 (n := 21) [0,1,2,0] [3,4,0,2,1,0,2,0,3]
    (square_lost 21 [0,1,2] [0] [3,4,0,2,1,0,2,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c326)))
    (lost_context [0] [0,3] (lost_map (table 2 0 1 4 3) (by decide) (lost_le (by decide : 17 <= 21) (lost_reverse c186))))
    (square_lost 21 [0,1,2,0] [3] [4,0,2,1,0,2,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 21 <= 21) c331)))

theorem c377 : Lost 22 [0,1,2,0,3,4,0,2,1,0,2,0,4] :=
  step5 (n := 21) [0,1,2,0] [3,4,0,2,1,0,2,0,4]
    (square_lost 21 [0,1,2] [0] [3,4,0,2,1,0,2,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c327)))
    (lost_context [0] [0,4] (lost_map (table 2 0 1 4 3) (by decide) (lost_le (by decide : 17 <= 21) (lost_reverse c186))))
    (square_lost 21 [0,1,2,0] [3] [4,0,2,1,0,2,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 20 <= 21) c276)))

theorem c378 : Lost 24 [0,1,2,0,3,4,0,2,1,0,2,4,3] :=
  step5 (n := 23) [0,1,2,0] [3,4,0,2,1,0,2,4,3]
    (square_lost 23 [0,1,2] [0] [3,4,0,2,1,0,2,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c328)))
    (lost_context [0] [4,3] (lost_map (table 2 0 1 4 3) (by decide) (lost_le (by decide : 17 <= 23) (lost_reverse c186))))
    (square_lost 23 [0,1,2,0] [3] [4,0,2,1,0,2,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 23 <= 23) c332)))

theorem c379 : Lost 24 [0,1,2,0,3,4,3,0,2,1,0,2,4] :=
  step5 (n := 23) [0,1,2,0] [3,4,3,0,2,1,0,2,4]
    (square_lost 23 [0,1,2] [0] [3,4,3,0,2,1,0,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c329)))
    (lost_context [0] [4] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 16 <= 23) (lost_reverse c212))))
    (square_lost 23 [0,1,2,0] [3] [4,3,0,2,1,0,2,4] (by decide) (by decide))
    (square_lost 23 [0,1,2,0] [4,3] [0,2,1,0,2,4] (by decide) (by decide))

theorem c380 : Lost 24 [0,1,0,2,0,1,3,4,1,2,0,1,2,4] :=
  step5 (n := 23) [0,1,0,2,0,1] [3,4,1,2,0,1,2,4]
    (lost_context [] [1,2,0,1,2,4] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 2 <= 23) c5)))
    (square_lost 23 [0,1,0,2,0] [1] [3,4,1,2,0,1,2,4] (by decide) (by decide))
    (lost_context [0,1,0,2] [] (lost_map (table 4 2 1 0 3) (by decide) (lost_le (by decide : 20 <= 23) (lost_reverse c260))))
    (square_lost 23 [0,1,0,2,0,1] [3] [4,1,2,0,1,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 23 <= 23) c333)))

theorem c381 : Lost 24 [0,1,0,2,0,1,3,4,3,1,2,0,1,2] :=
  step5 (n := 23) [0,1,0,2,0,1] [3,4,3,1,2,0,1,2]
    (lost_context [] [1,2,0,1,2] (lost_map (table 3 4 2 0 1) (by decide) (lost_le (by decide : 1 <= 23) (lost_reverse c0))))
    (square_lost 23 [0,1,0,2,0] [1] [3,4,3,1,2,0,1,2] (by decide) (by decide))
    (lost_context [0,1,0,2] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 23 <= 23) (lost_reverse c301))))
    (square_lost 23 [0,1,0,2,0,1] [3] [4,3,1,2,0,1,2] (by decide) (by decide))
    (square_lost 23 [0,1,0,2,0,1] [4,3] [1,2,0,1,2] (by decide) (by decide))

theorem c382 : Lost 24 [0,1,0,2,0,3,4,3,1,2,0,1,2,3] :=
  step5 (n := 23) [0,1,0,2,0] [3,4,3,1,2,0,1,2,3]
    (square_lost 23 [0,1,0,2] [0] [3,4,3,1,2,0,1,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c333)))
    (square_lost 23 [0,1] [0,2] [3,4,3,1,2,0,1,2,3] (by decide) (by decide))
    (square_lost 23 [0,1,0,2,0] [3] [4,3,1,2,0,1,2,3] (by decide) (by decide))
    (square_lost 23 [0,1,0,2,0] [4,3] [1,2,0,1,2,3] (by decide) (by decide))

theorem c383 : Lost 17 [0,1,0,2,1,0,3,0,1,3,1,0,3,0] :=
  step5 (n := 16) [0,1,0,2] [1,0,3,0,1,3,1,0,3,0]
    (lost_context [] [0,1,3,1,0,3,0] (lost_map (table 3 2 0 1 4) (by decide) (lost_le (by decide : 3 <= 16) (lost_reverse c11))))
    (square_lost 16 [0,1,0,2] [1] [0,3,0,1,3,1,0,3,0] (by decide) (by decide))
    (square_lost 16 [0,1,0] [2] [1,0,3,0,1,3,1,0,3,0] (by decide) (by decide))
    (lost_context [0,1,0,2] [] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 4 <= 16) (lost_reverse c105))))
    (lost_context [] [] (lost_map (table 0 3 1 4 2) (by decide) (lost_le (by decide : 16 <= 16) (lost_reverse c336))))

theorem c384 : Lost 22 [0,1,0,2,1,0,3,4,2,0,1,2,1,3] :=
  step5 (n := 21) [0,1,0,2,1,0,3,4] [2,0,1,2,1,3]
    (lost_context [] [1,2,1,3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c298)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c326)))
    (square_lost 21 [0,1,0,2,1,0,3,4] [2] [0,1,2,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c334)))
    (square_lost 21 [0,1,0,2,1,0,3] [4] [2,0,1,2,1,3] (by decide) (by decide))

theorem c385 : Lost 22 [0,1,0,2,1,0,3,4,2,0,1,2,1,4] :=
  step5 (n := 21) [0,1,0,2,1,0,3,4] [2,0,1,2,1,4]
    (lost_context [] [1,2,1,4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c298)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c327)))
    (square_lost 21 [0,1,0,2,1,0,3,4] [2] [0,1,2,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c335)))
    (square_lost 21 [0,1,0,2,1,0,3] [4] [2,0,1,2,1,4] (by decide) (by decide))

theorem c386 : Lost 22 [0,1,0,2,1,0,3,4,3,0,1,2,1,3] :=
  step5 (n := 21) [] [0,1,0,2,1,0,3,4,3,0,1,2,1,3]
    (square_lost 21 [] [0] [1,0,2,1,0,3,4,3,0,1,2,1,3] (by decide) (by decide))
    (square_lost 21 [] [1,0] [2,1,0,3,4,3,0,1,2,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 21 <= 21) c341)))
    (lost_context [] [] (lost_map (table 3 1 2 0 4) (by decide) (lost_le (by decide : 21 <= 21) (lost_reverse c347))))
    (lost_context [] [] (lost_map (table 3 1 2 0 4) (by decide) (lost_le (by decide : 21 <= 21) (lost_reverse c348))))

theorem c387 : Lost 22 [0,1,0,2,1,0,3,4,3,0,1,2,1,4] :=
  step5 (n := 21) [0,1,0,2,1,0,3,4,3] [0,1,2,1,4]
    (square_lost 21 [0,1,0,2,1,0,3,4,3] [0] [1,2,1,4] (by decide) (by decide))
    (lost_context [0] [1,4] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 16 <= 21) c212)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c335)))
    (square_lost 21 [0,1,0,2,1,0,3,4] [3] [0,1,2,1,4] (by decide) (by decide))
    (square_lost 21 [0,1,0,2,1,0] [3,4] [0,1,2,1,4] (by decide) (by decide))

theorem c388 : Lost 22 [0,1,0,2,1,0,3,4,3,2,0,1,2,1] :=
  step5 (n := 21) [0,1,0,2,1,0,3,4,3] [2,0,1,2,1]
    (lost_context [] [1,2,1] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 21) c262)))
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 21 <= 21) (lost_reverse c322))))
    (square_lost 21 [0,1,0,2,1,0,3,4,3] [2] [0,1,2,1] (by decide) (by decide))
    (square_lost 21 [0,1,0,2,1,0,3,4] [3] [2,0,1,2,1] (by decide) (by decide))
    (square_lost 21 [0,1,0,2,1,0] [3,4] [2,0,1,2,1] (by decide) (by decide))

theorem c389 : Lost 24 [0,1,0,2,1,0,3,4,3,2,0,1,2,4] :=
  step5 (n := 23) [0,1,0,2,1,0,3,4,3] [2,0,1,2,4]
    (lost_context [] [1,2,4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 23) c262)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c329)))
    (square_lost 23 [0,1,0,2,1,0,3,4,3] [2] [0,1,2,4] (by decide) (by decide))
    (square_lost 23 [0,1,0,2,1,0,3,4] [3] [2,0,1,2,4] (by decide) (by decide))
    (square_lost 23 [0,1,0,2,1,0] [3,4] [2,0,1,2,4] (by decide) (by decide))

theorem c390 : Lost 17 [0,1,0,2,1,2,0,1,0,3,4,0,2,0] :=
  step5 (n := 16) [0,1,0,2,1,2,0,1,0] [3,4,0,2,0]
    (square_lost 16 [0,1,0,2,1,2,0,1] [0] [3,4,0,2,0] (by decide) (by decide))
    (square_lost 16 [0,1,0,2,1,2] [0,1] [3,4,0,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 16 <= 16) c336)))
    (square_lost 16 [0,1,0,2,1,2,0,1,0] [3] [4,0,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 16 <= 16) c337)))

theorem c391 : Lost 24 [0,1,0,2,1,3,4,3,2,0,1,2,0,3] :=
  step5 (n := 23) [0,1,0,2,1] [3,4,3,2,0,1,2,0,3]
    (lost_context [] [3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 23) c322)))
    (square_lost 23 [0,1,0,2] [1] [3,4,3,2,0,1,2,0,3] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 2 1 3 4 0) (by decide) (lost_le (by decide : 23 <= 23) c305)))
    (square_lost 23 [0,1,0,2,1] [3] [4,3,2,0,1,2,0,3] (by decide) (by decide))
    (square_lost 23 [0,1,0,2,1] [4,3] [2,0,1,2,0,3] (by decide) (by decide))

theorem c392 : Lost 22 [0,1,0,2,3,4,1,2,0,1,2,1,4,3] :=
  step5 (n := 21) [0,1,0,2] [3,4,1,2,0,1,2,1,4,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 21) c282)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c330)))
    (square_lost 21 [0,1,0] [2] [3,4,1,2,0,1,2,1,4,3] (by decide) (by decide))
    (square_lost 21 [0,1,0,2] [3] [4,1,2,0,1,2,1,4,3] (by decide) (by decide))
    (lost_context [] [3] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 21 <= 21) c324)))

theorem c393 : Lost 22 [0,1,0,2,3,4,3,1,2,0,1,2,1,4] :=
  step5 (n := 21) [0,1,0,2] [3,4,3,1,2,0,1,2,1,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 20 <= 21) c283)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c331)))
    (square_lost 21 [0,1,0] [2] [3,4,3,1,2,0,1,2,1,4] (by decide) (by decide))
    (square_lost 21 [0,1,0,2] [3] [4,3,1,2,0,1,2,1,4] (by decide) (by decide))
    (square_lost 21 [0,1,0,2] [4,3] [1,2,0,1,2,1,4] (by decide) (by decide))

theorem c394 : Lost 24 [0,1,0,2,3,4,3,1,2,0,1,2,3,4] :=
  step5 (n := 23) [0,1,0,2] [3,4,3,1,2,0,1,2,3,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 23) c284)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c332)))
    (square_lost 23 [0,1,0] [2] [3,4,3,1,2,0,1,2,3,4] (by decide) (by decide))
    (square_lost 23 [0,1,0,2] [3] [4,3,1,2,0,1,2,3,4] (by decide) (by decide))
    (square_lost 23 [0,1,0,2] [4,3] [1,2,0,1,2,3,4] (by decide) (by decide))

theorem c395 : Lost 24 [0,1,2,0,1,3,4,3,0,2,1,0,2,3] :=
  step5 (n := 23) [0,1,2,0,1] [3,4,3,0,2,1,0,2,3]
    (lost_context [0,1,2] [] (lost_map (table 0 1 3 4 2) (by decide) (lost_le (by decide : 23 <= 23) c305)))
    (square_lost 23 [0,1,2,0] [1] [3,4,3,0,2,1,0,2,3] (by decide) (by decide))
    (square_lost 23 [] [0,1,2] [3,4,3,0,2,1,0,2,3] (by decide) (by decide))
    (square_lost 23 [0,1,2,0,1] [3] [4,3,0,2,1,0,2,3] (by decide) (by decide))
    (square_lost 23 [0,1,2,0,1] [4,3] [0,2,1,0,2,3] (by decide) (by decide))

theorem c396 : Lost 22 [0,1,2,0,2,1,0,1,2,0,3,0,1,2] :=
  step5 (n := 21) [0,1,2,0,2,1,0,1,2,0] [3,0,1,2]
    (square_lost 21 [0,1,2,0,2,1,0,1,2] [0] [3,0,1,2] (by decide) (by decide))
    (lost_context [0,1,2,0,2] [2] (lost_map (table 1 4 0 2 3) (by decide) (lost_le (by decide : 18 <= 21) c68)))
    (lost_context [] [0,1,2] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 3 <= 21) c95)))
    (square_lost 21 [0,1,2,0,2,1,0,1,2,0] [3] [0,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 21 <= 21) c338)))

theorem c397 : Lost 22 [0,1,2,1,0,2,1,3,0,1,2,0,2,1] :=
  step5 (n := 21) [0,1,2,1,0,2,1,3] [0,1,2,0,2,1]
    (square_lost 21 [0,1,2,1,0,2,1,3] [0] [1,2,0,2,1] (by decide) (by decide))
    (lost_context [] [2,1] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 20 <= 21) (lost_reverse c267))))
    (lost_context [0,1] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 21 <= 21) c308)))
    (square_lost 21 [0,1,2,1,0,2,1] [3] [0,1,2,0,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c339)))

theorem c398 : Lost 22 [0,1,2,1,0,2,1,3,4,1,2,0,2,1] :=
  step5 (n := 21) [0,1,2,1,0,2,1,3,4] [1,2,0,2,1]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c339)))
    (square_lost 21 [0,1,2,1,0,2,1,3,4] [1] [2,0,2,1] (by decide) (by decide))
    (lost_context [0,1] [2,1] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 17 <= 21) c186)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c340)))
    (square_lost 21 [0,1,2,1,0,2,1,3] [4] [1,2,0,2,1] (by decide) (by decide))

theorem c399 : Lost 22 [0,1,2,1,0,2,1,3,4,3,2,0,2,1] :=
  step5 (n := 21) [0,1,2,1,0,2,1,3,4,3] [2,0,2,1]
    (square_lost 21 [0,1,2,1,0,2,1,3,4,3] [0,2] [1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c340)))
    (square_lost 21 [0,1,2,1,0,2,1,3,4,3] [2] [0,2,1] (by decide) (by decide))
    (square_lost 21 [0,1,2,1,0,2,1,3,4] [3] [2,0,2,1] (by decide) (by decide))
    (square_lost 21 [0,1,2,1,0,2,1] [3,4] [2,0,2,1] (by decide) (by decide))

theorem c400 : Lost 22 [0,1,2,1,0,2,1,3,4,3,2,0,2,3] :=
  step5 (n := 21) [0,1,2,1,0,2,1,3,4,3] [2,0,2,3]
    (square_lost 21 [0,1,2,1,0,2,1,3,4,3] [0,2] [3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c341)))
    (square_lost 21 [0,1,2,1,0,2,1,3,4,3] [2] [0,2,3] (by decide) (by decide))
    (square_lost 21 [0,1,2,1,0,2,1,3,4] [3] [2,0,2,3] (by decide) (by decide))
    (square_lost 21 [0,1,2,1,0,2,1] [3,4] [2,0,2,3] (by decide) (by decide))

theorem c401 : Lost 22 [0,1,2,1,0,2,3,0,1,2,0,1,0,3] :=
  step5 (n := 21) [0,1,2,1,0,2] [3,0,1,2,0,1,0,3]
    (lost_context [0,1] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 21 <= 21) c309)))
    (lost_context [] [0,3] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) (lost_reverse c308))))
    (square_lost 21 [0,1,2,1,0] [2] [3,0,1,2,0,1,0,3] (by decide) (by decide))
    (square_lost 21 [0,1,2,1,0,2] [3] [0,1,2,0,1,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 21 <= 21) c343)))

theorem c402 : Lost 22 [0,1,2,1,0,2,3,0,1,2,0,1,0,4] :=
  step5 (n := 21) [0,1,2,1,0,2] [3,0,1,2,0,1,0,4]
    (lost_context [0,1] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 21 <= 21) c310)))
    (lost_context [] [0,4] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) (lost_reverse c308))))
    (square_lost 21 [0,1,2,1,0] [2] [3,0,1,2,0,1,0,4] (by decide) (by decide))
    (square_lost 21 [0,1,2,1,0,2] [3] [0,1,2,0,1,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 21 <= 21) c342)))

theorem c403 : Lost 24 [0,1,2,1,0,2,3,4,0,1,2,0,1,3] :=
  step5 (n := 23) [0,1,2,1,0,2] [3,4,0,1,2,0,1,3]
    (lost_context [0,1,2,1] [] (lost_map (table 0 2 3 4 1) (by decide) (lost_le (by decide : 23 <= 23) c300)))
    (lost_context [] [3] (lost_map (table 1 0 2 4 3) (by decide) (lost_le (by decide : 20 <= 23) (lost_reverse c271))))
    (square_lost 23 [0,1,2,1,0] [2] [3,4,0,1,2,0,1,3] (by decide) (by decide))
    (square_lost 23 [0,1,2,1,0,2] [3] [4,0,1,2,0,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 23 <= 23) c344)))

theorem c404 : Lost 22 [0,1,2,1,0,3,0,4,1,2,4,1,4,0] :=
  step5 (n := 21) [0,1,2,1] [0,3,0,4,1,2,4,1,4,0]
    (square_lost 21 [0,1,2,1] [0] [3,0,4,1,2,4,1,4,0] (by decide) (by decide))
    (square_lost 21 [0,1,2] [1] [0,3,0,4,1,2,4,1,4,0] (by decide) (by decide))
    (square_lost 21 [0] [1,2] [0,3,0,4,1,2,4,1,4,0] (by decide) (by decide))
    (square_lost 21 [0,1,2,1] [3,0] [4,1,2,4,1,4,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 21 <= 21) c347)))

theorem c405 : Lost 22 [0,1,2,1,0,3,0,4,1,2,4,1,4,3] :=
  step5 (n := 21) [0,1,2,1] [0,3,0,4,1,2,4,1,4,3]
    (square_lost 21 [0,1,2,1] [0] [3,0,4,1,2,4,1,4,3] (by decide) (by decide))
    (square_lost 21 [0,1,2] [1] [0,3,0,4,1,2,4,1,4,3] (by decide) (by decide))
    (square_lost 21 [0] [1,2] [0,3,0,4,1,2,4,1,4,3] (by decide) (by decide))
    (square_lost 21 [0,1,2,1] [3,0] [4,1,2,4,1,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 21 <= 21) c348)))

theorem c406 : Lost 22 [0,1,2,1,0,3,4,0,1,2,0,1,0,3] :=
  step5 (n := 21) [0,1,2,1,0] [3,4,0,1,2,0,1,0,3]
    (square_lost 21 [0,1,2,1] [0] [3,4,0,1,2,0,1,0,3] (by decide) (by decide))
    (lost_context [0,1] [0,3] (lost_map (table 1 0 2 4 3) (by decide) (lost_le (by decide : 17 <= 21) (lost_reverse c186))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c342)))
    (square_lost 21 [0,1,2,1,0] [3] [4,0,1,2,0,1,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 21 <= 21) c346)))

theorem c407 : Lost 22 [0,1,2,1,0,3,4,0,1,2,0,1,0,4] :=
  step5 (n := 21) [0,1,2,1,0] [3,4,0,1,2,0,1,0,4]
    (square_lost 21 [0,1,2,1] [0] [3,4,0,1,2,0,1,0,4] (by decide) (by decide))
    (lost_context [0,1] [0,4] (lost_map (table 1 0 2 4 3) (by decide) (lost_le (by decide : 17 <= 21) (lost_reverse c186))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c343)))
    (square_lost 21 [0,1,2,1,0] [3] [4,0,1,2,0,1,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 21 <= 21) c345)))

theorem c408 : Lost 24 [0,1,2,1,0,3,4,3,0,1,2,0,1,4] :=
  step5 (n := 23) [0,1,2,1,0] [3,4,3,0,1,2,0,1,4]
    (square_lost 23 [0,1,2,1] [0] [3,4,3,0,1,2,0,1,4] (by decide) (by decide))
    (lost_context [0,1] [4] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 16 <= 23) (lost_reverse c212))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c344)))
    (square_lost 23 [0,1,2,1,0] [3] [4,3,0,1,2,0,1,4] (by decide) (by decide))
    (square_lost 23 [0,1,2,1,0] [4,3] [0,1,2,0,1,4] (by decide) (by decide))

theorem c409 : Lost 24 [0,1,2,1,3,0,4,0,3,1,2,3,1,4] :=
  step5 (n := 23) [0,1,2,1,3] [0,4,0,3,1,2,3,1,4]
    (square_lost 23 [0,1,2,1,3] [0] [4,0,3,1,2,3,1,4] (by decide) (by decide))
    (lost_context [0,1] [4] (lost_map (table 1 3 2 0 4) (by decide) (lost_le (by decide : 16 <= 23) (lost_reverse c212))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c349)))
    (square_lost 23 [0,1,2,1] [3] [0,4,0,3,1,2,3,1,4] (by decide) (by decide))
    (square_lost 23 [0,1,2,1,3] [4,0] [3,1,2,3,1,4] (by decide) (by decide))

theorem c410 : Lost 24 [0,1,2,1,3,2,0,4,3,1,2,3,1,0] :=
  step5 (n := 23) [0,1,2,1,3,2] [0,4,3,1,2,3,1,0]
    (square_lost 23 [0,1,2,1,3,2] [0] [4,3,1,2,3,1,0] (by decide) (by decide))
    (lost_context [] [0] (lost_map (table 1 3 2 4 0) (by decide) (lost_le (by decide : 21 <= 23) (lost_reverse c327))))
    (square_lost 23 [0,1,2,1,3] [2] [0,4,3,1,2,3,1,0] (by decide) (by decide))
    (lost_context [0,1,2,1] [] (lost_map (table 3 2 0 4 1) (by decide) (lost_le (by decide : 23 <= 23) c300)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c350)))

theorem c411 : Lost 22 [0,1,2,1,3,2,1,0,4,0,2,3,2,1] :=
  step5 (n := 21) [0,1,2,1,3,2,1,0,4,0] [2,3,2,1]
    (square_lost 21 [0,1,2,1,3,2,1,0,4] [0] [2,3,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 2 3 0 4) (by decide) (lost_le (by decide : 21 <= 21) (lost_reverse c345))))
    (square_lost 21 [0,1,2,1,3,2,1,0,4,0] [2] [3,2,1] (by decide) (by decide))
    (square_lost 21 [0,1,2,1,3,2,1,0,4,0] [3,2] [1] (by decide) (by decide))
    (square_lost 21 [0,1,2,1,3,2,1] [0,4] [2,3,2,1] (by decide) (by decide))

theorem c412 : Lost 22 [0,1,2,1,3,2,1,4,0,4,2,3,2,1] :=
  step5 (n := 21) [0,1,2,1,3,2,1,4,0,4] [2,3,2,1]
    (square_lost 21 [0,1,2,1,3,2,1] [4,0] [2,3,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 2 3 4 0) (by decide) (lost_le (by decide : 21 <= 21) (lost_reverse c346))))
    (square_lost 21 [0,1,2,1,3,2,1,4,0,4] [2] [3,2,1] (by decide) (by decide))
    (square_lost 21 [0,1,2,1,3,2,1,4,0,4] [3,2] [1] (by decide) (by decide))
    (square_lost 21 [0,1,2,1,3,2,1,4,0] [4] [2,3,2,1] (by decide) (by decide))

theorem c413 : Lost 24 [0,1,2,1,3,2,4,0,3,1,2,3,1,4] :=
  step5 (n := 23) [0,1,2,1,3,2] [4,0,3,1,2,3,1,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c349)))
    (lost_context [] [4] (lost_map (table 1 3 2 0 4) (by decide) (lost_le (by decide : 21 <= 23) (lost_reverse c326))))
    (square_lost 23 [0,1,2,1,3] [2] [4,0,3,1,2,3,1,4] (by decide) (by decide))
    (lost_context [0,1,2,1] [] (lost_map (table 3 2 4 0 1) (by decide) (lost_le (by decide : 23 <= 23) c300)))
    (square_lost 23 [0,1,2,1,3,2] [4] [0,3,1,2,3,1,4] (by decide) (by decide))

theorem c414 : Lost 24 [0,1,2,1,3,4,0,4,3,1,2,3,1,0] :=
  step5 (n := 23) [0,1,2,1,3] [4,0,4,3,1,2,3,1,0]
    (square_lost 23 [0,1,2,1,3] [0,4] [3,1,2,3,1,0] (by decide) (by decide))
    (lost_context [0,1] [0] (lost_map (table 1 3 2 4 0) (by decide) (lost_le (by decide : 16 <= 23) (lost_reverse c212))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c350)))
    (square_lost 23 [0,1,2,1] [3] [4,0,4,3,1,2,3,1,0] (by decide) (by decide))
    (square_lost 23 [0,1,2,1,3] [4] [0,4,3,1,2,3,1,0] (by decide) (by decide))

theorem c415 : Lost 24 [0,1,2,3,1,2,0,4,0,3,2,1,3,4] :=
  step5 (n := 23) [0,1,2,3,1,2,0,4,0] [3,2,1,3,4]
    (square_lost 23 [0,1,2,3,1,2,0,4] [0] [3,2,1,3,4] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 2 3 0 4) (by decide) (lost_le (by decide : 23 <= 23) c329)))
    (lost_context [] [1,3,4] (lost_map (table 2 3 0 4 1) (by decide) (lost_le (by decide : 23 <= 23) (lost_reverse c305))))
    (square_lost 23 [0,1,2,3,1,2,0,4,0] [3] [2,1,3,4] (by decide) (by decide))
    (square_lost 23 [0,1,2,3,1,2] [0,4] [3,2,1,3,4] (by decide) (by decide))

theorem c416 : Lost 24 [0,1,2,3,1,2,4,0,4,3,2,1,3,0] :=
  step5 (n := 23) [0,1,2,3,1,2,4,0,4] [3,2,1,3,0]
    (square_lost 23 [0,1,2,3,1,2] [4,0] [3,2,1,3,0] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 2 3 4 0) (by decide) (lost_le (by decide : 23 <= 23) c329)))
    (lost_context [] [1,3,0] (lost_map (table 2 3 4 0 1) (by decide) (lost_le (by decide : 22 <= 23) (lost_reverse c263))))
    (square_lost 23 [0,1,2,3,1,2,4,0,4] [3] [2,1,3,0] (by decide) (by decide))
    (square_lost 23 [0,1,2,3,1,2,4,0] [4] [3,2,1,3,0] (by decide) (by decide))

theorem c417 : Lost 22 [0,1,0,2,3,2,1,0,4,0,1,4,1,0,4] :=
  step5 (n := 21) [0,1,0,2,3,2] [1,0,4,0,1,4,1,0,4]
    (lost_context [] [0,1,4,1,0,4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 14 <= 21) c232)))
    (square_lost 21 [0,1,0,2,3,2] [1] [0,4,0,1,4,1,0,4] (by decide) (by decide))
    (square_lost 21 [0,1,0,2,3] [2] [1,0,4,0,1,4,1,0,4] (by decide) (by decide))
    (square_lost 21 [0,1,0] [2,3] [1,0,4,0,1,4,1,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 21) c351)))

theorem c418 : Lost 22 [0,1,0,2,3,4,1,0,4,0,1,4,1,0,4] :=
  step5 (n := 21) [0,1,0] [2,3,4,1,0,4,0,1,4,1,0,4]
    (square_lost 21 [0,1] [0] [2,3,4,1,0,4,0,1,4,1,0,4] (by decide) (by decide))
    (square_lost 21 [] [0,1] [2,3,4,1,0,4,0,1,4,1,0,4] (by decide) (by decide))
    (square_lost 21 [0,1,0] [2] [3,4,1,0,4,0,1,4,1,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 21 <= 21) c351)))
    (lost_context [0] [] (lost_map (table 4 0 1 3 2) (by decide) (lost_le (by decide : 21 <= 21) (lost_reverse c338))))

theorem c419 : Lost 25 [0,1,0,2,0,3,1,0,3,2] :=
  step5 (n := 24) [0,1,0] [2,0,3,1,0,3,2]
    (square_lost 24 [0,1] [0] [2,0,3,1,0,3,2] (by decide) (by decide))
    (square_lost 24 [] [0,1] [2,0,3,1,0,3,2] (by decide) (by decide))
    (square_lost 24 [0,1,0] [2] [0,3,1,0,3,2] (by decide) (by decide))
    (lost_context [0] [2] (lost_map (table 1 3 0 2 4) (by decide) (lost_le (by decide : 19 <= 24) c69)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 24 <= 24) c355)))

theorem c420 : Lost 25 [0,1,0,2,3,0,4,1,0,4] :=
  step5 (n := 24) [0,1,0] [2,3,0,4,1,0,4]
    (square_lost 24 [0,1] [0] [2,3,0,4,1,0,4] (by decide) (by decide))
    (square_lost 24 [] [0,1] [2,3,0,4,1,0,4] (by decide) (by decide))
    (square_lost 24 [0,1,0] [2] [3,0,4,1,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 24 <= 24) c356)))
    (lost_context [0] [] (lost_map (table 4 0 1 3 2) (by decide) (lost_le (by decide : 21 <= 24) (lost_reverse c296))))

theorem c421 : Lost 23 [0,1,0,2,0,1,3,1,2,1,0,1] :=
  step5 (n := 22) [0,1,0,2,0,1] [3,1,2,1,0,1]
    (lost_context [] [1,2,1,0,1] (lost_map (table 3 2 0 1 4) (by decide) (lost_le (by decide : 3 <= 22) (lost_reverse c11))))
    (square_lost 22 [0,1,0,2,0] [1] [3,1,2,1,0,1] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) (lost_reverse c357))))
    (square_lost 22 [0,1,0,2,0,1] [3] [1,2,1,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 22 <= 22) c360)))

theorem c422 : Lost 25 [0,1,0,2,0,3,1,2,0,1,2,4] :=
  step5 (n := 24) [0,1,0,2,0] [3,1,2,0,1,2,4]
    (square_lost 24 [0,1,0,2] [0] [3,1,2,0,1,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c359)))
    (square_lost 24 [0,1] [0,2] [3,1,2,0,1,2,4] (by decide) (by decide))
    (square_lost 24 [0,1,0,2,0] [3] [1,2,0,1,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 24 <= 24) c364)))

theorem c423 : Lost 23 [0,1,0,2,0,3,4,1,2,1,0,1] :=
  step5 (n := 22) [0,1,0,2,0] [3,4,1,2,1,0,1]
    (square_lost 22 [0,1,0,2] [0] [3,4,1,2,1,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c360)))
    (square_lost 22 [0,1] [0,2] [3,4,1,2,1,0,1] (by decide) (by decide))
    (square_lost 22 [0,1,0,2,0] [3] [4,1,2,1,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 22 <= 22) c365)))

theorem c424 : Lost 23 [0,1,0,2,1,0,3,2,0,1,2,0] :=
  step5 (n := 22) [] [0,1,0,2,1,0,3,2,0,1,2,0]
    (square_lost 22 [] [0] [1,0,2,1,0,3,2,0,1,2,0] (by decide) (by decide))
    (square_lost 22 [] [1,0] [2,1,0,3,2,0,1,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 21 <= 22) (lost_reverse c308))))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 22 <= 22) (lost_reverse c371))))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 22 <= 22) (lost_reverse c372))))

theorem c425 : Lost 23 [0,1,0,2,1,0,3,4,0,1,2,0] :=
  step5 (n := 22) [] [0,1,0,2,1,0,3,4,0,1,2,0]
    (square_lost 22 [] [0] [1,0,2,1,0,3,4,0,1,2,0] (by decide) (by decide))
    (square_lost 22 [] [1,0] [2,1,0,3,4,0,1,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 4 3) (by decide) (lost_le (by decide : 21 <= 22) (lost_reverse c311))))
    (lost_context [] [] (lost_map (table 0 2 1 4 3) (by decide) (lost_le (by decide : 22 <= 22) (lost_reverse c377))))
    (lost_context [] [] (lost_map (table 0 2 1 4 3) (by decide) (lost_le (by decide : 22 <= 22) (lost_reverse c376))))

theorem c426 : Lost 23 [0,1,0,2,3,1,2,0,1,2,1,0] :=
  step5 (n := 22) [0,1,0,2] [3,1,2,0,1,2,1,0]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 22) c306)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c358)))
    (square_lost 22 [0,1,0] [2] [3,1,2,0,1,2,1,0] (by decide) (by decide))
    (square_lost 22 [0,1,0,2] [3] [1,2,0,1,2,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 22 <= 22) c370)))

theorem c427 : Lost 23 [0,1,0,2,3,1,4,0,1,4,1,0] :=
  step5 (n := 22) [0,1,0] [2,3,1,4,0,1,4,1,0]
    (square_lost 22 [0,1] [0] [2,3,1,4,0,1,4,1,0] (by decide) (by decide))
    (square_lost 22 [] [0,1] [2,3,1,4,0,1,4,1,0] (by decide) (by decide))
    (square_lost 22 [0,1,0] [2] [3,1,4,0,1,4,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 22 <= 22) c368)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 22 <= 22) c370)))

theorem c428 : Lost 25 [0,1,2,0,1,3,0,2,1,0,2,4] :=
  step5 (n := 24) [0,1,2,0,1] [3,0,2,1,0,2,4]
    (lost_context [0,1,2] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 24 <= 24) c353)))
    (square_lost 24 [0,1,2,0] [1] [3,0,2,1,0,2,4] (by decide) (by decide))
    (square_lost 24 [] [0,1,2] [3,0,2,1,0,2,4] (by decide) (by decide))
    (square_lost 24 [0,1,2,0,1] [3] [0,2,1,0,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 24 <= 24) c374)))

theorem c429 : Lost 23 [0,1,2,0,3,0,2,1,0,2,0,3] :=
  step5 (n := 22) [0,1,2,0] [3,0,2,1,0,2,0,3]
    (square_lost 22 [0,1,2] [0] [3,0,2,1,0,2,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c371)))
    (lost_context [0,1] [0,3] (lost_map (table 2 4 0 3 1) (by decide) (lost_le (by decide : 18 <= 22) c68)))
    (square_lost 22 [0,1,2,0] [3] [0,2,1,0,2,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 22 <= 22) c377)))

theorem c430 : Lost 23 [0,1,2,0,3,0,2,1,0,2,0,4] :=
  step5 (n := 22) [0,1,2,0] [3,0,2,1,0,2,0,4]
    (square_lost 22 [0,1,2] [0] [3,0,2,1,0,2,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c372)))
    (lost_context [0,1,2] [] (lost_map (table 4 3 0 2 1) (by decide) (lost_le (by decide : 16 <= 22) (lost_reverse c65))))
    (square_lost 22 [0,1,2,0] [3] [0,2,1,0,2,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 22 <= 22) c376)))

theorem c431 : Lost 25 [0,1,2,0,3,0,2,1,0,2,3,4] :=
  step5 (n := 24) [0,1,2,0] [3,0,2,1,0,2,3,4]
    (square_lost 24 [0,1,2] [0] [3,0,2,1,0,2,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c373)))
    (lost_context [0,1,2] [] (lost_map (table 4 3 0 2 1) (by decide) (lost_le (by decide : 16 <= 24) (lost_reverse c66))))
    (square_lost 24 [0,1,2,0] [3] [0,2,1,0,2,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 24 <= 24) c378)))

theorem c432 : Lost 25 [0,1,2,0,3,4,0,2,1,0,2,3] :=
  step5 (n := 24) [0,1,2,0] [3,4,0,2,1,0,2,3]
    (square_lost 24 [0,1,2] [0] [3,4,0,2,1,0,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c374)))
    (lost_context [0] [3] (lost_map (table 2 0 1 4 3) (by decide) (lost_le (by decide : 17 <= 24) (lost_reverse c186))))
    (square_lost 24 [0,1,2,0] [3] [4,0,2,1,0,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 24 <= 24) c379)))

theorem c433 : Lost 23 [0,1,2,1,0,2,1,3,4,3,1,0] :=
  step5 (n := 22) [0,1,2,1,0,2,1,3,4,3] [1,0]
    (lost_context [] [] (lost_map (table 0 1 3 4 2) (by decide) (lost_le (by decide : 22 <= 22) (lost_reverse c368))))
    (square_lost 22 [0,1,2,1,0,2,1,3,4,3] [1] [0] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 19 <= 22) c236)))
    (square_lost 22 [0,1,2,1,0,2,1,3,4] [3] [1,0] (by decide) (by decide))
    (square_lost 22 [0,1,2,1,0,2,1] [3,4] [1,0] (by decide) (by decide))

theorem c434 : Lost 23 [0,1,2,1,3,2,1,0,4,0,1,3] :=
  step5 (n := 22) [0,1,2,1,3,2,1,0,4,0] [1,3]
    (square_lost 22 [0,1,2,1,3,2,1,0,4] [0] [1,3] (by decide) (by decide))
    (square_lost 22 [0,1,2,1,3,2,1,0,4,0] [1] [3] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 2 3 0 4) (by decide) (lost_le (by decide : 19 <= 22) c236)))
    (lost_context [] [] (lost_map (table 3 1 0 4 2) (by decide) (lost_le (by decide : 22 <= 22) (lost_reverse c369))))
    (square_lost 22 [0,1,2,1,3,2,1] [0,4] [1,3] (by decide) (by decide))

theorem c435 : Lost 25 [0,1,0,2,0,1,3,1,2,0,1,2,3] :=
  step5 (n := 24) [0,1,0,2,0,1] [3,1,2,0,1,2,3]
    (lost_context [] [1,2,0,1,2,3] (lost_map (table 3 2 0 1 4) (by decide) (lost_le (by decide : 3 <= 24) (lost_reverse c11))))
    (square_lost 24 [0,1,0,2,0] [1] [3,1,2,0,1,2,3] (by decide) (by decide))
    (lost_context [0,1] [3] (lost_map (table 0 2 4 1 3) (by decide) (lost_le (by decide : 14 <= 24) c62)))
    (square_lost 24 [0,1,0,2,0,1] [3] [1,2,0,1,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 24 <= 24) c380)))

theorem c436 : Lost 25 [0,1,0,2,0,1,3,4,1,2,0,1,2] :=
  step5 (n := 24) [0,1,0,2,0,1] [3,4,1,2,0,1,2]
    (lost_context [] [1,2,0,1,2] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 2 <= 24) c5)))
    (square_lost 24 [0,1,0,2,0] [1] [3,4,1,2,0,1,2] (by decide) (by decide))
    (lost_context [0,1,0,2] [] (lost_map (table 2 1 0 4 3) (by decide) (lost_le (by decide : 21 <= 24) (lost_reverse c296))))
    (square_lost 24 [0,1,0,2,0,1] [3] [4,1,2,0,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 24 <= 24) c381)))

theorem c437 : Lost 18 [0,1,0,2,0,3,0,1,3,1,0,3,0] :=
  step5 (n := 17) [0,1,0,2] [0,3,0,1,3,1,0,3,0]
    (square_lost 17 [0,1,0,2] [0] [3,0,1,3,1,0,3,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 17 <= 17) c383)))
    (square_lost 17 [0,1,0] [2] [0,3,0,1,3,1,0,3,0] (by decide) (by decide))
    (square_lost 17 [0,1,0,2] [3,0] [1,3,1,0,3,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 3 1 4 2) (by decide) (lost_le (by decide : 17 <= 17) (lost_reverse c390))))

theorem c438 : Lost 25 [0,1,0,2,0,3,4,1,2,0,1,2,4] :=
  step5 (n := 24) [0,1,0,2,0] [3,4,1,2,0,1,2,4]
    (square_lost 24 [0,1,0,2] [0] [3,4,1,2,0,1,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c380)))
    (square_lost 24 [0,1] [0,2] [3,4,1,2,0,1,2,4] (by decide) (by decide))
    (square_lost 24 [0,1,0,2,0] [3] [4,1,2,0,1,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 24 <= 24) c382)))

theorem c439 : Lost 25 [0,1,0,2,0,3,4,3,1,2,0,1,2] :=
  step5 (n := 24) [0,1,0,2,0] [3,4,3,1,2,0,1,2]
    (square_lost 24 [0,1,0,2] [0] [3,4,3,1,2,0,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c381)))
    (square_lost 24 [0,1] [0,2] [3,4,3,1,2,0,1,2] (by decide) (by decide))
    (square_lost 24 [0,1,0,2,0] [3] [4,3,1,2,0,1,2] (by decide) (by decide))
    (square_lost 24 [0,1,0,2,0] [4,3] [1,2,0,1,2] (by decide) (by decide))

theorem c440 : Lost 23 [0,1,0,2,1,0,3,2,0,1,2,1,3] :=
  step5 (n := 22) [0,1,0,2,1,0,3] [2,0,1,2,1,3]
    (lost_context [] [1,2,1,3] (lost_map (table 0 2 3 1 4) (by decide) (lost_le (by decide : 22 <= 22) (lost_reverse c352))))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c371)))
    (square_lost 22 [0,1,0,2,1,0,3] [2] [0,1,2,1,3] (by decide) (by decide))
    (square_lost 22 [0,1,0,2,1,0] [3] [2,0,1,2,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c384)))

theorem c441 : Lost 23 [0,1,0,2,1,0,3,2,0,1,2,1,4] :=
  step5 (n := 22) [0,1,0,2,1,0,3] [2,0,1,2,1,4]
    (lost_context [] [1,2,1,4] (lost_map (table 0 2 3 1 4) (by decide) (lost_le (by decide : 22 <= 22) (lost_reverse c352))))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c372)))
    (square_lost 22 [0,1,0,2,1,0,3] [2] [0,1,2,1,4] (by decide) (by decide))
    (square_lost 22 [0,1,0,2,1,0] [3] [2,0,1,2,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c385)))

theorem c442 : Lost 23 [0,1,0,2,1,0,3,4,0,1,2,1,3] :=
  step5 (n := 22) [0,1,0,2,1,0,3,4] [0,1,2,1,3]
    (square_lost 22 [0,1,0,2,1,0,3,4] [0] [1,2,1,3] (by decide) (by decide))
    (lost_context [0] [1,3] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 17 <= 22) c186)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c384)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c386)))
    (square_lost 22 [0,1,0,2,1,0,3] [4] [0,1,2,1,3] (by decide) (by decide))

theorem c443 : Lost 23 [0,1,0,2,1,0,3,4,0,1,2,1,4] :=
  step5 (n := 22) [0,1,0,2,1,0,3,4] [0,1,2,1,4]
    (square_lost 22 [0,1,0,2,1,0,3,4] [0] [1,2,1,4] (by decide) (by decide))
    (lost_context [0] [1,4] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 17 <= 22) c186)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c385)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c387)))
    (square_lost 22 [0,1,0,2,1,0,3] [4] [0,1,2,1,4] (by decide) (by decide))

theorem c444 : Lost 23 [0,1,0,2,1,0,3,4,2,0,1,2,1] :=
  step5 (n := 22) [0,1,0,2,1,0,3,4] [2,0,1,2,1]
    (lost_context [] [1,2,1] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 22) c298)))
    (lost_context [0] [] (lost_map (table 1 2 0 4 3) (by decide) (lost_le (by decide : 22 <= 22) (lost_reverse c366))))
    (square_lost 22 [0,1,0,2,1,0,3,4] [2] [0,1,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c388)))
    (square_lost 22 [0,1,0,2,1,0,3] [4] [2,0,1,2,1] (by decide) (by decide))

theorem c445 : Lost 23 [0,1,0,2,1,0,3,4,3,0,1,2,1] :=
  step5 (n := 22) [0,1,0,2,1,0,3,4,3] [0,1,2,1]
    (square_lost 22 [0,1,0,2,1,0,3,4,3] [0] [1,2,1] (by decide) (by decide))
    (lost_context [0] [1] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 16 <= 22) c212)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c388)))
    (square_lost 22 [0,1,0,2,1,0,3,4] [3] [0,1,2,1] (by decide) (by decide))
    (square_lost 22 [0,1,0,2,1,0] [3,4] [0,1,2,1] (by decide) (by decide))

theorem c446 : Lost 25 [0,1,0,2,1,0,3,4,3,0,1,2,4] :=
  step5 (n := 24) [0,1,0,2,1,0,3,4,3] [0,1,2,4]
    (square_lost 24 [0,1,0,2,1,0,3,4,3] [0] [1,2,4] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 13 <= 24) c159)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c389)))
    (square_lost 24 [0,1,0,2,1,0,3,4] [3] [0,1,2,4] (by decide) (by decide))
    (square_lost 24 [0,1,0,2,1,0] [3,4] [0,1,2,4] (by decide) (by decide))

theorem c447 : Lost 23 [0,1,0,2,1,0,3,4,3,1,2,1,3] :=
  step5 (n := 22) [] [0,1,0,2,1,0,3,4,3,1,2,1,3]
    (square_lost 22 [] [0] [1,0,2,1,0,3,4,3,1,2,1,3] (by decide) (by decide))
    (square_lost 22 [] [1,0] [2,1,0,3,4,3,1,2,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 22 <= 22) c400)))
    (lost_context [] [] (lost_map (table 3 1 2 4 0) (by decide) (lost_le (by decide : 22 <= 22) (lost_reverse c404))))
    (lost_context [] [] (lost_map (table 3 1 2 4 0) (by decide) (lost_le (by decide : 22 <= 22) (lost_reverse c405))))

theorem c448 : Lost 23 [0,1,0,2,1,0,3,4,3,1,2,1,4] :=
  step5 (n := 22) [0,1,0,2,1,0,3,4,3] [1,2,1,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c387)))
    (square_lost 22 [0,1,0,2,1,0,3,4,3] [1] [2,1,4] (by decide) (by decide))
    (square_lost 22 [0,1,0,2,1,0,3,4,3] [2,1] [4] (by decide) (by decide))
    (square_lost 22 [0,1,0,2,1,0,3,4] [3] [1,2,1,4] (by decide) (by decide))
    (square_lost 22 [0,1,0,2,1,0] [3,4] [1,2,1,4] (by decide) (by decide))

theorem c449 : Lost 25 [0,1,0,2,1,3,4,2,0,1,2,0,4] :=
  step5 (n := 24) [0,1,0,2,1] [3,4,2,0,1,2,0,4]
    (lost_context [] [4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 24) c366)))
    (square_lost 24 [0,1,0,2] [1] [3,4,2,0,1,2,0,4] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 2 1 3 4 0) (by decide) (lost_le (by decide : 24 <= 24) c355)))
    (square_lost 24 [0,1,0,2,1] [3] [4,2,0,1,2,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 24 <= 24) c391)))

theorem c450 : Lost 25 [0,1,0,2,1,3,4,3,2,0,1,2,0] :=
  step5 (n := 24) [0,1,0,2,1] [3,4,3,2,0,1,2,0]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 24) c322)))
    (square_lost 24 [0,1,0,2] [1] [3,4,3,2,0,1,2,0] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 2 1 3 4 0) (by decide) (lost_le (by decide : 24 <= 24) c356)))
    (square_lost 24 [0,1,0,2,1] [3] [4,3,2,0,1,2,0] (by decide) (by decide))
    (square_lost 24 [0,1,0,2,1] [4,3] [2,0,1,2,0] (by decide) (by decide))

theorem c451 : Lost 23 [0,1,0,2,3,1,2,0,1,2,1,3,4] :=
  step5 (n := 22) [0,1,0,2] [3,1,2,0,1,2,1,3,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 22) c317)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c375)))
    (square_lost 22 [0,1,0] [2] [3,1,2,0,1,2,1,3,4] (by decide) (by decide))
    (square_lost 22 [0,1,0,2] [3] [1,2,0,1,2,1,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 22 <= 22) c392)))

theorem c452 : Lost 23 [0,1,0,2,3,1,4,0,1,4,1,3,2] :=
  step5 (n := 22) [0,1,0] [2,3,1,4,0,1,4,1,3,2]
    (square_lost 22 [0,1] [0] [2,3,1,4,0,1,4,1,3,2] (by decide) (by decide))
    (square_lost 22 [] [0,1] [2,3,1,4,0,1,4,1,3,2] (by decide) (by decide))
    (square_lost 22 [0,1,0] [2] [3,1,4,0,1,4,1,3,2] (by decide) (by decide))
    (lost_context [] [2] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 22 <= 22) c369)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 22 <= 22) c392)))

theorem c453 : Lost 23 [0,1,0,2,3,2,1,4,0,1,4,1,3] :=
  step5 (n := 22) [0,1,0] [2,3,2,1,4,0,1,4,1,3]
    (square_lost 22 [0,1] [0] [2,3,2,1,4,0,1,4,1,3] (by decide) (by decide))
    (square_lost 22 [] [0,1] [2,3,2,1,4,0,1,4,1,3] (by decide) (by decide))
    (square_lost 22 [0,1,0] [2] [3,2,1,4,0,1,4,1,3] (by decide) (by decide))
    (square_lost 22 [0,1,0] [3,2] [1,4,0,1,4,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 22 <= 22) c393)))

theorem c454 : Lost 25 [0,1,0,2,3,2,1,4,0,1,4,2,3] :=
  step5 (n := 24) [0,1,0] [2,3,2,1,4,0,1,4,2,3]
    (square_lost 24 [0,1] [0] [2,3,2,1,4,0,1,4,2,3] (by decide) (by decide))
    (square_lost 24 [] [0,1] [2,3,2,1,4,0,1,4,2,3] (by decide) (by decide))
    (square_lost 24 [0,1,0] [2] [3,2,1,4,0,1,4,2,3] (by decide) (by decide))
    (square_lost 24 [0,1,0] [3,2] [1,4,0,1,4,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 24 <= 24) c394)))

theorem c455 : Lost 23 [0,1,0,2,3,4,1,2,0,1,2,1,3] :=
  step5 (n := 22) [0,1,0,2] [3,4,1,2,0,1,2,1,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 22) c318)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c376)))
    (square_lost 22 [0,1,0] [2] [3,4,1,2,0,1,2,1,3] (by decide) (by decide))
    (square_lost 22 [0,1,0,2] [3] [4,1,2,0,1,2,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 22 <= 22) c393)))

theorem c456 : Lost 23 [0,1,0,2,3,4,1,2,0,1,2,1,4] :=
  step5 (n := 22) [0,1,0,2] [3,4,1,2,0,1,2,1,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 21 <= 22) c319)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c377)))
    (square_lost 22 [0,1,0] [2] [3,4,1,2,0,1,2,1,4] (by decide) (by decide))
    (square_lost 22 [0,1,0,2] [3] [4,1,2,0,1,2,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 21 <= 22) c324)))

theorem c457 : Lost 25 [0,1,0,2,3,4,1,2,0,1,2,4,3] :=
  step5 (n := 24) [0,1,0,2] [3,4,1,2,0,1,2,4,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 24) c320)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c378)))
    (square_lost 24 [0,1,0] [2] [3,4,1,2,0,1,2,4,3] (by decide) (by decide))
    (square_lost 24 [0,1,0,2] [3] [4,1,2,0,1,2,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 24 <= 24) c394)))

theorem c458 : Lost 25 [0,1,0,2,3,4,3,1,2,0,1,2,4] :=
  step5 (n := 24) [0,1,0,2] [3,4,3,1,2,0,1,2,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 24) c321)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c379)))
    (square_lost 24 [0,1,0] [2] [3,4,3,1,2,0,1,2,4] (by decide) (by decide))
    (square_lost 24 [0,1,0,2] [3] [4,3,1,2,0,1,2,4] (by decide) (by decide))
    (square_lost 24 [0,1,0,2] [4,3] [1,2,0,1,2,4] (by decide) (by decide))

theorem c459 : Lost 25 [0,1,0,2,3,4,3,2,0,1,2,0,3] :=
  step5 (n := 24) [0,1,0,2] [3,4,3,2,0,1,2,0,3]
    (lost_context [0] [3] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 16 <= 24) (lost_reverse c212))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c391)))
    (square_lost 24 [0,1,0] [2] [3,4,3,2,0,1,2,0,3] (by decide) (by decide))
    (square_lost 24 [0,1,0,2] [3] [4,3,2,0,1,2,0,3] (by decide) (by decide))
    (square_lost 24 [0,1,0,2] [4,3] [2,0,1,2,0,3] (by decide) (by decide))

theorem c460 : Lost 25 [0,1,2,0,1,3,4,0,2,1,0,2,4] :=
  step5 (n := 24) [0,1,2,0,1] [3,4,0,2,1,0,2,4]
    (lost_context [0,1,2] [] (lost_map (table 0 1 3 4 2) (by decide) (lost_le (by decide : 24 <= 24) c355)))
    (square_lost 24 [0,1,2,0] [1] [3,4,0,2,1,0,2,4] (by decide) (by decide))
    (square_lost 24 [] [0,1,2] [3,4,0,2,1,0,2,4] (by decide) (by decide))
    (square_lost 24 [0,1,2,0,1] [3] [4,0,2,1,0,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 24 <= 24) c395)))

theorem c461 : Lost 25 [0,1,2,0,1,3,4,3,0,2,1,0,2] :=
  step5 (n := 24) [0,1,2,0,1] [3,4,3,0,2,1,0,2]
    (lost_context [0,1,2] [] (lost_map (table 0 1 3 4 2) (by decide) (lost_le (by decide : 24 <= 24) c356)))
    (square_lost 24 [0,1,2,0] [1] [3,4,3,0,2,1,0,2] (by decide) (by decide))
    (square_lost 24 [] [0,1,2] [3,4,3,0,2,1,0,2] (by decide) (by decide))
    (square_lost 24 [0,1,2,0,1] [3] [4,3,0,2,1,0,2] (by decide) (by decide))
    (square_lost 24 [0,1,2,0,1] [4,3] [0,2,1,0,2] (by decide) (by decide))

theorem c462 : Lost 25 [0,1,2,0,1,3,4,3,2,1,0,2,3] :=
  step5 (n := 24) [0,1,2,0,1,3,4,3] [2,1,0,2,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c395)))
    (lost_context [] [0,2,3] (lost_map (table 1 2 3 4 0) (by decide) (lost_le (by decide : 24 <= 24) (lost_reverse c356))))
    (square_lost 24 [0,1,2,0,1,3,4,3] [2] [1,0,2,3] (by decide) (by decide))
    (square_lost 24 [0,1,2,0,1,3,4] [3] [2,1,0,2,3] (by decide) (by decide))
    (square_lost 24 [0,1,2,0,1] [3,4] [2,1,0,2,3] (by decide) (by decide))

theorem c463 : Lost 25 [0,1,2,0,1,3,4,3,2,1,0,2,4] :=
  step5 (n := 24) [] [0,1,2,0,1,3,4,3,2,1,0,2,4]
    (square_lost 24 [] [0] [1,2,0,1,3,4,3,2,1,0,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c389)))
    (square_lost 24 [] [2,0,1] [3,4,3,2,1,0,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 24 <= 24) c415)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 24 <= 24) c416)))

theorem c464 : Lost 25 [0,1,2,0,3,4,3,0,2,1,0,2,3] :=
  step5 (n := 24) [0,1,2,0] [3,4,3,0,2,1,0,2,3]
    (square_lost 24 [0,1,2] [0] [3,4,3,0,2,1,0,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c395)))
    (lost_context [0] [3] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 16 <= 24) (lost_reverse c212))))
    (square_lost 24 [0,1,2,0] [3] [4,3,0,2,1,0,2,3] (by decide) (by decide))
    (square_lost 24 [0,1,2,0] [4,3] [0,2,1,0,2,3] (by decide) (by decide))

theorem c465 : Lost 23 [0,1,2,1,0,2,1,3,1,2,0,2,1] :=
  step5 (n := 22) [0,1,2,1,0,2,1,3] [1,2,0,2,1]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c397)))
    (square_lost 22 [0,1,2,1,0,2,1,3] [1] [2,0,2,1] (by decide) (by decide))
    (lost_context [0] [2,0,2,1] (lost_map (table 1 4 2 0 3) (by decide) (lost_le (by decide : 18 <= 22) c68)))
    (square_lost 22 [0,1,2,1,0,2,1] [3] [1,2,0,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c398)))

theorem c466 : Lost 23 [0,1,2,1,0,2,1,3,4,2,0,2,1] :=
  step5 (n := 22) [0,1,2,1,0,2,1,3,4] [2,0,2,1]
    (square_lost 22 [0,1,2,1,0,2,1,3,4] [0,2] [1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c398)))
    (square_lost 22 [0,1,2,1,0,2,1,3,4] [2] [0,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c399)))
    (square_lost 22 [0,1,2,1,0,2,1,3] [4] [2,0,2,1] (by decide) (by decide))

theorem c467 : Lost 25 [0,1,2,1,0,2,3,0,1,2,0,1,4] :=
  step5 (n := 24) [0,1,2,1,0,2] [3,0,1,2,0,1,4]
    (lost_context [0,1,2,1] [] (lost_map (table 0 2 3 1 4) (by decide) (lost_le (by decide : 24 <= 24) c353)))
    (lost_context [] [4] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 21 <= 24) (lost_reverse c308))))
    (square_lost 24 [0,1,2,1,0] [2] [3,0,1,2,0,1,4] (by decide) (by decide))
    (square_lost 24 [0,1,2,1,0,2] [3] [0,1,2,0,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 24 <= 24) c403)))

theorem c468 : Lost 23 [0,1,2,1,0,3,0,1,2,0,1,0,3] :=
  step5 (n := 22) [0,1,2,1,0] [3,0,1,2,0,1,0,3]
    (square_lost 22 [0,1,2,1] [0] [3,0,1,2,0,1,0,3] (by decide) (by decide))
    (lost_context [0,1,2] [0,3] (lost_map (table 1 4 0 3 2) (by decide) (lost_le (by decide : 18 <= 22) c68)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c401)))
    (square_lost 22 [0,1,2,1,0] [3] [0,1,2,0,1,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 22 <= 22) c407)))

theorem c469 : Lost 23 [0,1,2,1,0,3,0,1,2,0,1,0,4] :=
  step5 (n := 22) [0,1,2,1,0] [3,0,1,2,0,1,0,4]
    (square_lost 22 [0,1,2,1] [0] [3,0,1,2,0,1,0,4] (by decide) (by decide))
    (lost_context [0,1,2,1] [] (lost_map (table 4 3 0 1 2) (by decide) (lost_le (by decide : 16 <= 22) (lost_reverse c65))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c402)))
    (square_lost 22 [0,1,2,1,0] [3] [0,1,2,0,1,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 22 <= 22) c406)))

theorem c470 : Lost 25 [0,1,2,1,0,3,0,4,1,2,4,1,3] :=
  step5 (n := 24) [0,1,2,1] [0,3,0,4,1,2,4,1,3]
    (square_lost 24 [0,1,2,1] [0] [3,0,4,1,2,4,1,3] (by decide) (by decide))
    (square_lost 24 [0,1,2] [1] [0,3,0,4,1,2,4,1,3] (by decide) (by decide))
    (square_lost 24 [0] [1,2] [0,3,0,4,1,2,4,1,3] (by decide) (by decide))
    (square_lost 24 [0,1,2,1] [3,0] [4,1,2,4,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 24 <= 24) c409)))

theorem c471 : Lost 25 [0,1,2,1,0,3,4,0,1,2,0,1,3] :=
  step5 (n := 24) [0,1,2,1,0] [3,4,0,1,2,0,1,3]
    (square_lost 24 [0,1,2,1] [0] [3,4,0,1,2,0,1,3] (by decide) (by decide))
    (lost_context [0,1] [3] (lost_map (table 1 0 2 4 3) (by decide) (lost_le (by decide : 17 <= 24) (lost_reverse c186))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c403)))
    (square_lost 24 [0,1,2,1,0] [3] [4,0,1,2,0,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 24 <= 24) c408)))

theorem c472 : Lost 25 [0,1,2,1,3,0,3,4,1,2,4,1,0] :=
  step5 (n := 24) [0,1,2,1] [3,0,3,4,1,2,4,1,0]
    (square_lost 24 [0,1,2,1] [0,3] [4,1,2,4,1,0] (by decide) (by decide))
    (square_lost 24 [0,1,2] [1] [3,0,3,4,1,2,4,1,0] (by decide) (by decide))
    (square_lost 24 [0] [1,2] [3,0,3,4,1,2,4,1,0] (by decide) (by decide))
    (square_lost 24 [0,1,2,1] [3] [0,3,4,1,2,4,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 24 <= 24) c414)))

theorem c473 : Lost 25 [0,1,2,1,3,0,4,3,1,2,3,1,0] :=
  step5 (n := 24) [0,1,2,1,3] [0,4,3,1,2,3,1,0]
    (square_lost 24 [0,1,2,1,3] [0] [4,3,1,2,3,1,0] (by decide) (by decide))
    (lost_context [0,1] [0] (lost_map (table 1 3 2 4 0) (by decide) (lost_le (by decide : 17 <= 24) (lost_reverse c186))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c410)))
    (square_lost 24 [0,1,2,1] [3] [0,4,3,1,2,3,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c414)))

theorem c474 : Lost 25 [0,1,2,1,3,2,0,3,1,2,3,1,4] :=
  step5 (n := 24) [0,1,2,1,3,2] [0,3,1,2,3,1,4]
    (square_lost 24 [0,1,2,1,3,2] [0] [3,1,2,3,1,4] (by decide) (by decide))
    (lost_context [] [4] (lost_map (table 1 3 2 0 4) (by decide) (lost_le (by decide : 22 <= 24) (lost_reverse c371))))
    (square_lost 24 [0,1,2,1,3] [2] [0,3,1,2,3,1,4] (by decide) (by decide))
    (lost_context [0,1,2,1] [] (lost_map (table 3 2 0 1 4) (by decide) (lost_le (by decide : 24 <= 24) c353)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c413)))

theorem c475 : Lost 23 [0,1,2,1,3,2,1,0,4,2,3,2,1] :=
  step5 (n := 22) [0,1,2,1,3,2,1,0,4] [2,3,2,1]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c411)))
    (lost_context [] [] (lost_map (table 1 2 3 4 0) (by decide) (lost_le (by decide : 22 <= 22) (lost_reverse c407))))
    (square_lost 22 [0,1,2,1,3,2,1,0,4] [2] [3,2,1] (by decide) (by decide))
    (square_lost 22 [0,1,2,1,3,2,1,0,4] [3,2] [1] (by decide) (by decide))
    (square_lost 22 [0,1,2,1,3,2,1,0] [4] [2,3,2,1] (by decide) (by decide))

theorem c476 : Lost 23 [0,1,2,1,3,2,1,4,0,2,3,2,1] :=
  step5 (n := 22) [0,1,2,1,3,2,1,4,0] [2,3,2,1]
    (square_lost 22 [0,1,2,1,3,2,1,4] [0] [2,3,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 2 3 0 4) (by decide) (lost_le (by decide : 22 <= 22) (lost_reverse c406))))
    (square_lost 22 [0,1,2,1,3,2,1,4,0] [2] [3,2,1] (by decide) (by decide))
    (square_lost 22 [0,1,2,1,3,2,1,4,0] [3,2] [1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c412)))

theorem c477 : Lost 25 [0,1,2,1,3,2,4,3,1,2,3,1,0] :=
  step5 (n := 24) [0,1,2,1,3,2] [4,3,1,2,3,1,0]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c410)))
    (lost_context [] [0] (lost_map (table 1 3 2 4 0) (by decide) (lost_le (by decide : 22 <= 24) (lost_reverse c372))))
    (square_lost 24 [0,1,2,1,3] [2] [4,3,1,2,3,1,0] (by decide) (by decide))
    (lost_context [0,1,2,1] [] (lost_map (table 3 2 4 1 0) (by decide) (lost_le (by decide : 24 <= 24) c353)))
    (square_lost 24 [0,1,2,1,3,2] [4] [3,1,2,3,1,0] (by decide) (by decide))

theorem c478 : Lost 25 [0,1,2,1,3,4,0,3,1,2,3,1,4] :=
  step5 (n := 24) [0,1,2,1,3] [4,0,3,1,2,3,1,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c409)))
    (lost_context [0,1] [4] (lost_map (table 1 3 2 0 4) (by decide) (lost_le (by decide : 17 <= 24) (lost_reverse c186))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c413)))
    (square_lost 24 [0,1,2,1] [3] [4,0,3,1,2,3,1,4] (by decide) (by decide))
    (square_lost 24 [0,1,2,1,3] [4] [0,3,1,2,3,1,4] (by decide) (by decide))

theorem c479 : Lost 25 [0,1,2,1,3,4,3,0,1,2,0,1,4] :=
  step5 (n := 24) [0,1,2,1] [3,4,3,0,1,2,0,1,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c408)))
    (square_lost 24 [0,1,2] [1] [3,4,3,0,1,2,0,1,4] (by decide) (by decide))
    (square_lost 24 [0] [1,2] [3,4,3,0,1,2,0,1,4] (by decide) (by decide))
    (square_lost 24 [0,1,2,1] [3] [4,3,0,1,2,0,1,4] (by decide) (by decide))
    (square_lost 24 [0,1,2,1] [4,3] [0,1,2,0,1,4] (by decide) (by decide))

theorem c480 : Lost 25 [0,1,2,3,1,2,0,4,0,2,1,3,4] :=
  step5 (n := 24) [0,1,2,3,1,2,0,4,0] [2,1,3,4]
    (square_lost 24 [0,1,2,3,1,2,0,4] [0] [2,1,3,4] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 2 3 0 4) (by decide) (lost_le (by decide : 13 <= 24) c159)))
    (square_lost 24 [0,1,2,3,1,2,0,4,0] [2] [1,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c415)))
    (square_lost 24 [0,1,2,3,1,2] [0,4] [2,1,3,4] (by decide) (by decide))

theorem c481 : Lost 25 [0,1,2,3,1,2,4,0,4,2,1,3,0] :=
  step5 (n := 24) [0,1,2,3,1,2,4,0,4] [2,1,3,0]
    (square_lost 24 [0,1,2,3,1,2] [4,0] [2,1,3,0] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 2 3 4 0) (by decide) (lost_le (by decide : 13 <= 24) c159)))
    (square_lost 24 [0,1,2,3,1,2,4,0,4] [2] [1,3,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c416)))
    (square_lost 24 [0,1,2,3,1,2,4,0] [4] [2,1,3,0] (by decide) (by decide))

theorem c482 : Lost 23 [0,1,0,2,1,2,0,1,3,4,3,0,2,0] :=
  step5 (n := 22) [0,1,0,2,1,2,0,1] [3,4,3,0,2,0]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 16 <= 22) c337)))
    (square_lost 22 [0,1,0,2,1,2,0] [1] [3,4,3,0,2,0] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 0 2 3 4 1) (by decide) (lost_le (by decide : 22 <= 22) (lost_reverse c368))))
    (square_lost 22 [0,1,0,2,1,2,0,1] [3] [4,3,0,2,0] (by decide) (by decide))
    (square_lost 22 [0,1,0,2,1,2,0,1] [4,3] [0,2,0] (by decide) (by decide))

theorem c483 : Lost 23 [0,1,0,2,3,1,0,3,0,1,3,1,0,3] :=
  step5 (n := 22) [0,1,0] [2,3,1,0,3,0,1,3,1,0,3]
    (square_lost 22 [0,1] [0] [2,3,1,0,3,0,1,3,1,0,3] (by decide) (by decide))
    (square_lost 22 [] [0,1] [2,3,1,0,3,0,1,3,1,0,3] (by decide) (by decide))
    (square_lost 22 [0,1,0] [2] [3,1,0,3,0,1,3,1,0,3] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 22 <= 22) (lost_reverse c396))))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 22 <= 22) c418)))

theorem c484 : Lost 23 [0,1,0,2,3,1,0,4,0,1,4,1,0,4] :=
  step5 (n := 22) [0,1,0,2,3] [1,0,4,0,1,4,1,0,4]
    (lost_context [] [0,1,4,1,0,4] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 7 <= 22) c26)))
    (square_lost 22 [0,1,0,2,3] [1] [0,4,0,1,4,1,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c417)))
    (square_lost 22 [0,1,0,2] [3] [1,0,4,0,1,4,1,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c418)))

theorem c485 : Lost 23 [0,1,0,2,3,2,0,4,0,1,4,1,0,4] :=
  step5 (n := 22) [0,1,0,2,3,2] [0,4,0,1,4,1,0,4]
    (square_lost 22 [0,1,0,2,3,2] [0] [4,0,1,4,1,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 22) c417)))
    (square_lost 22 [0,1,0,2,3] [2] [0,4,0,1,4,1,0,4] (by decide) (by decide))
    (square_lost 22 [0,1,0] [2,3] [0,4,0,1,4,1,0,4] (by decide) (by decide))
    (square_lost 22 [0,1,0,2,3,2] [4,0] [1,4,1,0,4] (by decide) (by decide))

theorem c486 : Lost 26 [0,1,0,2,0,3,1,0,3] :=
  step5 (n := 25) [0,1,0] [2,0,3,1,0,3]
    (square_lost 25 [0,1] [0] [2,0,3,1,0,3] (by decide) (by decide))
    (square_lost 25 [] [0,1] [2,0,3,1,0,3] (by decide) (by decide))
    (square_lost 25 [0,1,0] [2] [0,3,1,0,3] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 3 0 2 4) (by decide) (lost_le (by decide : 19 <= 25) c69)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 25 <= 25) c420)))

theorem c487 : Lost 24 [0,1,0,2,0,3,1,2,1,0,1] :=
  step5 (n := 23) [0,1,0,2,0] [3,1,2,1,0,1]
    (square_lost 23 [0,1,0,2] [0] [3,1,2,1,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c421)))
    (square_lost 23 [0,1] [0,2] [3,1,2,1,0,1] (by decide) (by decide))
    (square_lost 23 [0,1,0,2,0] [3] [1,2,1,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 23 <= 23) c423)))

theorem c488 : Lost 24 [0,1,0,2,1,0,3,0,1,2,0] :=
  step5 (n := 23) [] [0,1,0,2,1,0,3,0,1,2,0]
    (square_lost 23 [] [0] [1,0,2,1,0,3,0,1,2,0] (by decide) (by decide))
    (square_lost 23 [] [1,0] [2,1,0,3,0,1,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 22 <= 23) (lost_reverse c358))))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 23 <= 23) (lost_reverse c429))))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 23 <= 23) (lost_reverse c430))))

theorem c489 : Lost 24 [0,1,0,2,1,3,0,1,3,1,0] :=
  step5 (n := 23) [0,1,0] [2,1,3,0,1,3,1,0]
    (square_lost 23 [0,1] [0] [2,1,3,0,1,3,1,0] (by decide) (by decide))
    (square_lost 23 [] [0,1] [2,1,3,0,1,3,1,0] (by decide) (by decide))
    (square_lost 23 [0,1,0] [2] [1,3,0,1,3,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 23 <= 23) c426)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 23 <= 23) c427)))

theorem c490 : Lost 26 [0,1,2,0,3,0,2,1,0,2,4] :=
  step5 (n := 25) [0,1,2,0] [3,0,2,1,0,2,4]
    (square_lost 25 [0,1,2] [0] [3,0,2,1,0,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c428)))
    (lost_context [0,1,2] [] (lost_map (table 4 0 2 1 3) (by decide) (lost_le (by decide : 17 <= 25) (lost_reverse c67))))
    (square_lost 25 [0,1,2,0] [3] [0,2,1,0,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 25 <= 25) c432)))

theorem c491 : Lost 24 [0,1,2,1,0,2,1,3,4,1,0] :=
  step5 (n := 23) [0,1,2,1,0,2,1,3,4] [1,0]
    (lost_context [] [] (lost_map (table 0 1 4 3 2) (by decide) (lost_le (by decide : 23 <= 23) (lost_reverse c427))))
    (square_lost 23 [0,1,2,1,0,2,1,3,4] [1] [0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 18 <= 23) c213)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c433)))
    (square_lost 23 [0,1,2,1,0,2,1,3] [4] [1,0] (by decide) (by decide))

theorem c492 : Lost 26 [0,1,0,2,0,1,3,1,2,0,1,2] :=
  step5 (n := 25) [0,1,0,2,0,1] [3,1,2,0,1,2]
    (lost_context [] [1,2,0,1,2] (lost_map (table 3 2 0 1 4) (by decide) (lost_le (by decide : 3 <= 25) (lost_reverse c11))))
    (square_lost 25 [0,1,0,2,0] [1] [3,1,2,0,1,2] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 0 2 4 1 3) (by decide) (lost_le (by decide : 14 <= 25) c62)))
    (square_lost 25 [0,1,0,2,0,1] [3] [1,2,0,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 25 <= 25) c436)))

theorem c493 : Lost 26 [0,1,0,2,0,3,1,2,0,1,2,3] :=
  step5 (n := 25) [0,1,0,2,0] [3,1,2,0,1,2,3]
    (square_lost 25 [0,1,0,2] [0] [3,1,2,0,1,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c435)))
    (square_lost 25 [0,1] [0,2] [3,1,2,0,1,2,3] (by decide) (by decide))
    (square_lost 25 [0,1,0,2,0] [3] [1,2,0,1,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 25 <= 25) c438)))

theorem c494 : Lost 26 [0,1,0,2,0,3,4,1,2,0,1,2] :=
  step5 (n := 25) [0,1,0,2,0] [3,4,1,2,0,1,2]
    (square_lost 25 [0,1,0,2] [0] [3,4,1,2,0,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c436)))
    (square_lost 25 [0,1] [0,2] [3,4,1,2,0,1,2] (by decide) (by decide))
    (square_lost 25 [0,1,0,2,0] [3] [4,1,2,0,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 25 <= 25) c439)))

theorem c495 : Lost 24 [0,1,0,2,1,0,3,0,1,2,1,3] :=
  step5 (n := 23) [0,1,0,2,1,0,3] [0,1,2,1,3]
    (square_lost 23 [0,1,0,2,1,0,3] [0] [1,2,1,3] (by decide) (by decide))
    (lost_context [] [1,2,1,3] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 18 <= 23) c68)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c440)))
    (square_lost 23 [0,1,0,2,1,0] [3] [0,1,2,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c442)))

theorem c496 : Lost 24 [0,1,0,2,1,0,3,0,1,2,1,4] :=
  step5 (n := 23) [0,1,0,2,1,0,3] [0,1,2,1,4]
    (square_lost 23 [0,1,0,2,1,0,3] [0] [1,2,1,4] (by decide) (by decide))
    (lost_context [] [1,2,1,4] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 18 <= 23) c68)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c441)))
    (square_lost 23 [0,1,0,2,1,0] [3] [0,1,2,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c443)))

theorem c497 : Lost 24 [0,1,0,2,1,0,3,2,0,1,2,1] :=
  step5 (n := 23) [0,1,0,2,1,0,3] [2,0,1,2,1]
    (lost_context [] [1,2,1] (lost_map (table 0 2 3 1 4) (by decide) (lost_le (by decide : 22 <= 23) (lost_reverse c352))))
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 23 <= 23) (lost_reverse c424))))
    (square_lost 23 [0,1,0,2,1,0,3] [2] [0,1,2,1] (by decide) (by decide))
    (square_lost 23 [0,1,0,2,1,0] [3] [2,0,1,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c444)))

theorem c498 : Lost 24 [0,1,0,2,1,0,3,4,0,1,2,1] :=
  step5 (n := 23) [0,1,0,2,1,0,3,4] [0,1,2,1]
    (square_lost 23 [0,1,0,2,1,0,3,4] [0] [1,2,1] (by decide) (by decide))
    (lost_context [0] [1] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 17 <= 23) c186)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c444)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c445)))
    (square_lost 23 [0,1,0,2,1,0,3] [4] [0,1,2,1] (by decide) (by decide))

theorem c499 : Lost 24 [0,1,0,2,1,0,3,4,1,2,1,3] :=
  step5 (n := 23) [0,1,0,2,1,0,3,4] [1,2,1,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c442)))
    (square_lost 23 [0,1,0,2,1,0,3,4] [1] [2,1,3] (by decide) (by decide))
    (square_lost 23 [0,1,0,2,1,0,3,4] [2,1] [3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c447)))
    (square_lost 23 [0,1,0,2,1,0,3] [4] [1,2,1,3] (by decide) (by decide))

theorem c500 : Lost 24 [0,1,0,2,1,0,3,4,1,2,1,4] :=
  step5 (n := 23) [0,1,0,2,1,0,3,4] [1,2,1,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c443)))
    (square_lost 23 [0,1,0,2,1,0,3,4] [1] [2,1,4] (by decide) (by decide))
    (square_lost 23 [0,1,0,2,1,0,3,4] [2,1] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c448)))
    (square_lost 23 [0,1,0,2,1,0,3] [4] [1,2,1,4] (by decide) (by decide))

theorem c501 : Lost 24 [0,1,0,2,1,0,3,4,3,1,2,1] :=
  step5 (n := 23) [0,1,0,2,1,0,3,4,3] [1,2,1]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c445)))
    (square_lost 23 [0,1,0,2,1,0,3,4,3] [1] [2,1] (by decide) (by decide))
    (square_lost 23 [0,1,0,2,1,0,3,4,3] [2,1] [] (by decide) (by decide))
    (square_lost 23 [0,1,0,2,1,0,3,4] [3] [1,2,1] (by decide) (by decide))
    (square_lost 23 [0,1,0,2,1,0] [3,4] [1,2,1] (by decide) (by decide))

theorem c502 : Lost 24 [0,1,0,2,1,3,0,1,3,1,2,4] :=
  step5 (n := 23) [0,1,0] [2,1,3,0,1,3,1,2,4]
    (square_lost 23 [0,1] [0] [2,1,3,0,1,3,1,2,4] (by decide) (by decide))
    (square_lost 23 [] [0,1] [2,1,3,0,1,3,1,2,4] (by decide) (by decide))
    (square_lost 23 [0,1,0] [2] [1,3,0,1,3,1,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 23 <= 23) c451)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 23 <= 23) c452)))

theorem c503 : Lost 26 [0,1,0,2,1,3,2,0,1,2,0,3] :=
  step5 (n := 25) [0,1,0,2,1] [3,2,0,1,2,0,3]
    (lost_context [] [3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 25) c424)))
    (square_lost 25 [0,1,0,2] [1] [3,2,0,1,2,0,3] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 2 1 3 0 4) (by decide) (lost_le (by decide : 25 <= 25) c419)))
    (square_lost 25 [0,1,0,2,1] [3] [2,0,1,2,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 25 <= 25) c449)))

theorem c504 : Lost 26 [0,1,0,2,1,3,4,2,0,1,2,0] :=
  step5 (n := 25) [0,1,0,2,1] [3,4,2,0,1,2,0]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 25) c366)))
    (square_lost 25 [0,1,0,2] [1] [3,4,2,0,1,2,0] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 2 1 3 4 0) (by decide) (lost_le (by decide : 25 <= 25) c420)))
    (square_lost 25 [0,1,0,2,1] [3] [4,2,0,1,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 25 <= 25) c450)))

theorem c505 : Lost 24 [0,1,0,2,3,1,2,0,1,2,1,3] :=
  step5 (n := 23) [0,1,0,2] [3,1,2,0,1,2,1,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 23) c361)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c429)))
    (square_lost 23 [0,1,0] [2] [3,1,2,0,1,2,1,3] (by decide) (by decide))
    (square_lost 23 [0,1,0,2] [3] [1,2,0,1,2,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 23 <= 23) c456)))

theorem c506 : Lost 24 [0,1,0,2,3,1,2,0,1,2,1,4] :=
  step5 (n := 23) [0,1,0,2] [3,1,2,0,1,2,1,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 23) c362)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c430)))
    (square_lost 23 [0,1,0] [2] [3,1,2,0,1,2,1,4] (by decide) (by decide))
    (square_lost 23 [0,1,0,2] [3] [1,2,0,1,2,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 23 <= 23) c455)))

theorem c507 : Lost 26 [0,1,0,2,3,1,2,0,1,2,3,4] :=
  step5 (n := 25) [0,1,0,2] [3,1,2,0,1,2,3,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 25) c363)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c431)))
    (square_lost 25 [0,1,0] [2] [3,1,2,0,1,2,3,4] (by decide) (by decide))
    (square_lost 25 [0,1,0,2] [3] [1,2,0,1,2,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 25 <= 25) c457)))

theorem c508 : Lost 24 [0,1,0,2,3,1,4,0,1,4,1,2] :=
  step5 (n := 23) [0,1,0] [2,3,1,4,0,1,4,1,2]
    (square_lost 23 [0,1] [0] [2,3,1,4,0,1,4,1,2] (by decide) (by decide))
    (square_lost 23 [] [0,1] [2,3,1,4,0,1,4,1,2] (by decide) (by decide))
    (square_lost 23 [0,1,0] [2] [3,1,4,0,1,4,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 23 <= 23) c453)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 23 <= 23) c455)))

theorem c509 : Lost 24 [0,1,0,2,3,1,4,0,1,4,1,3] :=
  step5 (n := 23) [0,1,0] [2,3,1,4,0,1,4,1,3]
    (square_lost 23 [0,1] [0] [2,3,1,4,0,1,4,1,3] (by decide) (by decide))
    (square_lost 23 [] [0,1] [2,3,1,4,0,1,4,1,3] (by decide) (by decide))
    (square_lost 23 [0,1,0] [2] [3,1,4,0,1,4,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 22 <= 23) c369)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 23 <= 23) c456)))

theorem c510 : Lost 26 [0,1,0,2,3,1,4,0,1,4,3,2] :=
  step5 (n := 25) [0,1,0] [2,3,1,4,0,1,4,3,2]
    (square_lost 25 [0,1] [0] [2,3,1,4,0,1,4,3,2] (by decide) (by decide))
    (square_lost 25 [] [0,1] [2,3,1,4,0,1,4,3,2] (by decide) (by decide))
    (square_lost 25 [0,1,0] [2] [3,1,4,0,1,4,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 25 <= 25) c454)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 25 <= 25) c457)))

theorem c511 : Lost 26 [0,1,0,2,3,2,1,4,0,1,4,3] :=
  step5 (n := 25) [0,1,0] [2,3,2,1,4,0,1,4,3]
    (square_lost 25 [0,1] [0] [2,3,2,1,4,0,1,4,3] (by decide) (by decide))
    (square_lost 25 [] [0,1] [2,3,2,1,4,0,1,4,3] (by decide) (by decide))
    (square_lost 25 [0,1,0] [2] [3,2,1,4,0,1,4,3] (by decide) (by decide))
    (square_lost 25 [0,1,0] [3,2] [1,4,0,1,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 25 <= 25) c458)))

theorem c512 : Lost 26 [0,1,0,2,3,2,4,0,1,4,0,2] :=
  step5 (n := 25) [0,1,0] [2,3,2,4,0,1,4,0,2]
    (square_lost 25 [0,1] [0] [2,3,2,4,0,1,4,0,2] (by decide) (by decide))
    (square_lost 25 [] [0,1] [2,3,2,4,0,1,4,0,2] (by decide) (by decide))
    (square_lost 25 [0,1,0] [2] [3,2,4,0,1,4,0,2] (by decide) (by decide))
    (square_lost 25 [0,1,0] [3,2] [4,0,1,4,0,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 25 <= 25) c459)))

theorem c513 : Lost 26 [0,1,0,2,3,4,1,2,0,1,2,3] :=
  step5 (n := 25) [0,1,0,2] [3,4,1,2,0,1,2,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 25) c364)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c432)))
    (square_lost 25 [0,1,0] [2] [3,4,1,2,0,1,2,3] (by decide) (by decide))
    (square_lost 25 [0,1,0,2] [3] [4,1,2,0,1,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 25 <= 25) c458)))

theorem c514 : Lost 26 [0,1,0,2,3,4,2,0,1,2,0,4] :=
  step5 (n := 25) [0,1,0,2] [3,4,2,0,1,2,0,4]
    (lost_context [0] [4] (lost_map (table 0 2 1 4 3) (by decide) (lost_le (by decide : 17 <= 25) (lost_reverse c186))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c449)))
    (square_lost 25 [0,1,0] [2] [3,4,2,0,1,2,0,4] (by decide) (by decide))
    (square_lost 25 [0,1,0,2] [3] [4,2,0,1,2,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 25 <= 25) c459)))

theorem c515 : Lost 26 [0,1,0,2,3,4,3,2,0,1,2,0] :=
  step5 (n := 25) [0,1,0,2] [3,4,3,2,0,1,2,0]
    (lost_context [0] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 16 <= 25) (lost_reverse c212))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c450)))
    (square_lost 25 [0,1,0] [2] [3,4,3,2,0,1,2,0] (by decide) (by decide))
    (square_lost 25 [0,1,0,2] [3] [4,3,2,0,1,2,0] (by decide) (by decide))
    (square_lost 25 [0,1,0,2] [4,3] [2,0,1,2,0] (by decide) (by decide))

theorem c516 : Lost 26 [0,1,2,0,1,3,0,2,1,0,2,3] :=
  step5 (n := 25) [0,1,2,0,1] [3,0,2,1,0,2,3]
    (lost_context [0,1,2] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 25 <= 25) c419)))
    (square_lost 25 [0,1,2,0] [1] [3,0,2,1,0,2,3] (by decide) (by decide))
    (square_lost 25 [] [0,1,2] [3,0,2,1,0,2,3] (by decide) (by decide))
    (square_lost 25 [0,1,2,0,1] [3] [0,2,1,0,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 25 <= 25) c460)))

theorem c517 : Lost 26 [0,1,2,0,1,3,4,0,2,1,0,2] :=
  step5 (n := 25) [0,1,2,0,1] [3,4,0,2,1,0,2]
    (lost_context [0,1,2] [] (lost_map (table 0 1 3 4 2) (by decide) (lost_le (by decide : 25 <= 25) c420)))
    (square_lost 25 [0,1,2,0] [1] [3,4,0,2,1,0,2] (by decide) (by decide))
    (square_lost 25 [] [0,1,2] [3,4,0,2,1,0,2] (by decide) (by decide))
    (square_lost 25 [0,1,2,0,1] [3] [4,0,2,1,0,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 25 <= 25) c461)))

theorem c518 : Lost 26 [0,1,2,0,1,3,4,2,1,0,2,3] :=
  step5 (n := 25) [0,1,2,0,1,3,4] [2,1,0,2,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 25) c374)))
    (lost_context [] [0,2,3] (lost_map (table 1 2 4 3 0) (by decide) (lost_le (by decide : 25 <= 25) (lost_reverse c420))))
    (square_lost 25 [0,1,2,0,1,3,4] [2] [1,0,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c462)))
    (square_lost 25 [0,1,2,0,1,3] [4] [2,1,0,2,3] (by decide) (by decide))

theorem c519 : Lost 26 [0,1,2,0,1,3,4,2,1,0,2,4] :=
  step5 (n := 25) [0,1,2,0,1,3,4] [2,1,0,2,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c460)))
    (lost_context [] [0,2,4] (lost_map (table 1 2 4 3 0) (by decide) (lost_le (by decide : 25 <= 25) (lost_reverse c420))))
    (square_lost 25 [0,1,2,0,1,3,4] [2] [1,0,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c463)))
    (square_lost 25 [0,1,2,0,1,3] [4] [2,1,0,2,4] (by decide) (by decide))

theorem c520 : Lost 26 [0,1,2,0,1,3,4,3,1,0,2,1] :=
  step5 (n := 25) [] [0,1,2,0,1,3,4,3,1,0,2,1]
    (square_lost 25 [] [0] [1,2,0,1,3,4,3,1,0,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 22 <= 25) c367)))
    (square_lost 25 [] [2,0,1] [3,4,3,1,0,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 25 <= 25) (lost_reverse c464))))
    (lost_context [] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 24 <= 25) (lost_reverse c379))))

theorem c521 : Lost 26 [0,1,2,0,1,3,4,3,1,0,2,3] :=
  step5 (n := 25) [0,1,2,0,1,3,4,3] [1,0,2,3]
    (lost_context [] [3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 16 <= 25) c212)))
    (square_lost 25 [0,1,2,0,1,3,4,3] [1] [0,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c462)))
    (square_lost 25 [0,1,2,0,1,3,4] [3] [1,0,2,3] (by decide) (by decide))
    (square_lost 25 [0,1,2,0,1] [3,4] [1,0,2,3] (by decide) (by decide))

theorem c522 : Lost 26 [0,1,2,0,1,3,4,3,1,0,2,4] :=
  step5 (n := 25) [] [0,1,2,0,1,3,4,3,1,0,2,4]
    (square_lost 25 [] [0] [1,2,0,1,3,4,3,1,0,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c446)))
    (square_lost 25 [] [2,0,1] [3,4,3,1,0,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 25 <= 25) c480)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 25 <= 25) c481)))

theorem c523 : Lost 26 [0,1,2,0,1,3,4,3,2,1,0,2] :=
  step5 (n := 25) [0,1,2,0,1,3,4,3] [2,1,0,2]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c461)))
    (lost_context [] [0,2] (lost_map (table 1 2 3 4 0) (by decide) (lost_le (by decide : 24 <= 25) (lost_reverse c356))))
    (square_lost 25 [0,1,2,0,1,3,4,3] [2] [1,0,2] (by decide) (by decide))
    (square_lost 25 [0,1,2,0,1,3,4] [3] [2,1,0,2] (by decide) (by decide))
    (square_lost 25 [0,1,2,0,1] [3,4] [2,1,0,2] (by decide) (by decide))

theorem c524 : Lost 26 [0,1,2,0,3,4,0,2,1,0,2,4] :=
  step5 (n := 25) [0,1,2,0] [3,4,0,2,1,0,2,4]
    (square_lost 25 [0,1,2] [0] [3,4,0,2,1,0,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c460)))
    (lost_context [0] [4] (lost_map (table 2 0 1 4 3) (by decide) (lost_le (by decide : 17 <= 25) (lost_reverse c186))))
    (square_lost 25 [0,1,2,0] [3] [4,0,2,1,0,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 25 <= 25) c464)))

theorem c525 : Lost 24 [0,1,2,1,0,2,1,3,2,0,2,1] :=
  step5 (n := 23) [0,1,2,1,0,2,1,3] [2,0,2,1]
    (square_lost 23 [0,1,2,1,0,2,1,3] [0,2] [1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c465)))
    (square_lost 23 [0,1,2,1,0,2,1,3] [2] [0,2,1] (by decide) (by decide))
    (square_lost 23 [0,1,2,1,0,2,1] [3] [2,0,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c466)))

theorem c526 : Lost 26 [0,1,2,1,0,3,0,1,2,0,1,4] :=
  step5 (n := 25) [0,1,2,1,0] [3,0,1,2,0,1,4]
    (square_lost 25 [0,1,2,1] [0] [3,0,1,2,0,1,4] (by decide) (by decide))
    (lost_context [0,1,2,1] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 17 <= 25) (lost_reverse c67))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c467)))
    (square_lost 25 [0,1,2,1,0] [3] [0,1,2,0,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 25 <= 25) c471)))

theorem c527 : Lost 26 [0,1,2,1,0,3,4,1,2,4,1,0] :=
  step5 (n := 25) [0,1,2,1] [0,3,4,1,2,4,1,0]
    (square_lost 25 [0,1,2,1] [0] [3,4,1,2,4,1,0] (by decide) (by decide))
    (square_lost 25 [0,1,2] [1] [0,3,4,1,2,4,1,0] (by decide) (by decide))
    (square_lost 25 [0] [1,2] [0,3,4,1,2,4,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c472)))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 25 <= 25) c473)))

theorem c528 : Lost 24 [0,1,2,1,3,0,1,2,0,1,0,3] :=
  step5 (n := 23) [0,1,2,1] [3,0,1,2,0,1,0,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c468)))
    (square_lost 23 [0,1,2] [1] [3,0,1,2,0,1,0,3] (by decide) (by decide))
    (square_lost 23 [0] [1,2] [3,0,1,2,0,1,0,3] (by decide) (by decide))
    (square_lost 23 [0,1,2,1] [3] [0,1,2,0,1,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 23 <= 23) (lost_reverse c475))))

theorem c529 : Lost 24 [0,1,2,1,3,0,1,2,0,1,0,4] :=
  step5 (n := 23) [0,1,2,1] [3,0,1,2,0,1,0,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c469)))
    (square_lost 23 [0,1,2] [1] [3,0,1,2,0,1,0,4] (by decide) (by decide))
    (square_lost 23 [0] [1,2] [3,0,1,2,0,1,0,4] (by decide) (by decide))
    (square_lost 23 [0,1,2,1] [3] [0,1,2,0,1,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 23 <= 23) (lost_reverse c476))))

theorem c530 : Lost 26 [0,1,2,1,3,0,3,1,2,3,1,4] :=
  step5 (n := 25) [0,1,2,1,3] [0,3,1,2,3,1,4]
    (square_lost 25 [0,1,2,1,3] [0] [3,1,2,3,1,4] (by decide) (by decide))
    (lost_context [0,1,2,1] [] (lost_map (table 4 3 1 2 0) (by decide) (lost_le (by decide : 17 <= 25) (lost_reverse c67))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c474)))
    (square_lost 25 [0,1,2,1] [3] [0,3,1,2,3,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c478)))

theorem c531 : Lost 26 [0,1,2,1,3,0,4,1,2,4,1,3] :=
  step5 (n := 25) [0,1,2,1] [3,0,4,1,2,4,1,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c470)))
    (square_lost 25 [0,1,2] [1] [3,0,4,1,2,4,1,3] (by decide) (by decide))
    (square_lost 25 [0] [1,2] [3,0,4,1,2,4,1,3] (by decide) (by decide))
    (square_lost 25 [0,1,2,1] [3] [0,4,1,2,4,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 25 <= 25) c478)))

theorem c532 : Lost 24 [0,1,2,1,3,2,1,4,0,4,1,3] :=
  step5 (n := 23) [0] [1,2,1,3,2,1,4,0,4,1,3]
    (square_lost 23 [] [0] [1,2,1,3,2,1,4,0,4,1,3] (by decide) (by decide))
    (square_lost 23 [0] [1] [2,1,3,2,1,4,0,4,1,3] (by decide) (by decide))
    (square_lost 23 [0] [2,1] [3,2,1,4,0,4,1,3] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 1 2 4 0) (by decide) (lost_le (by decide : 23 <= 23) c433)))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 23 <= 23) c434)))

theorem c533 : Lost 26 [0,1,2,1,3,4,0,1,2,0,1,3] :=
  step5 (n := 25) [0,1,2,1] [3,4,0,1,2,0,1,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c471)))
    (square_lost 25 [0,1,2] [1] [3,4,0,1,2,0,1,3] (by decide) (by decide))
    (square_lost 25 [0] [1,2] [3,4,0,1,2,0,1,3] (by decide) (by decide))
    (square_lost 25 [0,1,2,1] [3] [4,0,1,2,0,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 25 <= 25) c479)))

theorem c534 : Lost 26 [0,1,2,1,3,4,3,1,2,3,1,0] :=
  step5 (n := 25) [0,1,2,1,3] [4,3,1,2,3,1,0]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c473)))
    (lost_context [0,1,2,1] [] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 17 <= 25) (lost_reverse c67))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c477)))
    (square_lost 25 [0,1,2,1] [3] [4,3,1,2,3,1,0] (by decide) (by decide))
    (square_lost 25 [0,1,2,1,3] [4] [3,1,2,3,1,0] (by decide) (by decide))

theorem c535 : Lost 24 [0,1,2,3,1,4,0,1,4,1,3,2] :=
  step5 (n := 23) [0,1] [2,3,1,4,0,1,4,1,3,2]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c452)))
    (square_lost 23 [0] [1] [2,3,1,4,0,1,4,1,3,2] (by decide) (by decide))
    (square_lost 23 [0,1] [2] [3,1,4,0,1,4,1,3,2] (by decide) (by decide))
    (lost_context [] [2] (lost_map (table 3 1 4 0 2) (by decide) (lost_le (by decide : 23 <= 23) (lost_reverse c434))))
    (lost_context [] [] (lost_map (table 2 3 1 4 0) (by decide) (lost_le (by decide : 18 <= 23) (lost_reverse c224))))

theorem c536 : Lost 26 [0,1,2,3,2,1,4,0,1,4,2,3] :=
  step5 (n := 25) [0,1] [2,3,2,1,4,0,1,4,2,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c454)))
    (square_lost 25 [0] [1] [2,3,2,1,4,0,1,4,2,3] (by decide) (by decide))
    (square_lost 25 [0,1] [2] [3,2,1,4,0,1,4,2,3] (by decide) (by decide))
    (square_lost 25 [0,1] [3,2] [1,4,0,1,4,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 2 4 1 0) (by decide) (lost_le (by decide : 20 <= 25) (lost_reverse c245))))

theorem c537 : Lost 24 [0,1,0,2,1,0,3,0,1,3,1,0,3] :=
  step5 (n := 23) [0,1,0,2] [1,0,3,0,1,3,1,0,3]
    (lost_context [] [0,1,3,1,0,3] (lost_map (table 3 2 0 1 4) (by decide) (lost_le (by decide : 3 <= 23) (lost_reverse c11))))
    (square_lost 23 [0,1,0,2] [1] [0,3,0,1,3,1,0,3] (by decide) (by decide))
    (square_lost 23 [0,1,0] [2] [1,0,3,0,1,3,1,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c483)))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 23 <= 23) c484)))

theorem c538 : Lost 24 [0,1,0,2,1,2,0,1,3,4,0,2,0] :=
  step5 (n := 23) [0,1,0,2,1,2,0,1] [3,4,0,2,0]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 17 <= 23) c390)))
    (square_lost 23 [0,1,0,2,1,2,0] [1] [3,4,0,2,0] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 0 2 4 3 1) (by decide) (lost_le (by decide : 23 <= 23) (lost_reverse c427))))
    (square_lost 23 [0,1,0,2,1,2,0,1] [3] [4,0,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 23 <= 23) c482)))

theorem c539 : Lost 24 [0,1,0,2,3,0,4,0,1,4,1,0,4] :=
  step5 (n := 23) [0,1,0,2,3] [0,4,0,1,4,1,0,4]
    (square_lost 23 [0,1,0,2,3] [0] [4,0,1,4,1,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c484)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c485)))
    (square_lost 23 [0,1,0,2] [3] [0,4,0,1,4,1,0,4] (by decide) (by decide))
    (square_lost 23 [0,1,0,2,3] [4,0] [1,4,1,0,4] (by decide) (by decide))

theorem c540 : Lost 24 [0,1,0,2,3,2,4,0,1,4,1,0,4] :=
  step5 (n := 23) [0,1,0,2,3,2] [4,0,1,4,1,0,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 23) c485)))
    (lost_context [] [4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 22 <= 23) c368)))
    (square_lost 23 [0,1,0,2,3] [2] [4,0,1,4,1,0,4] (by decide) (by decide))
    (square_lost 23 [0,1,0] [2,3] [4,0,1,4,1,0,4] (by decide) (by decide))
    (square_lost 23 [0,1,0,2,3,2] [4] [0,1,4,1,0,4] (by decide) (by decide))

theorem c541 : Lost 24 [0,1,0,2,3,2,4,1,0,4,1,4,0] :=
  step5 (n := 23) [0,1,0] [2,3,2,4,1,0,4,1,4,0]
    (square_lost 23 [0,1] [0] [2,3,2,4,1,0,4,1,4,0] (by decide) (by decide))
    (square_lost 23 [] [0,1] [2,3,2,4,1,0,4,1,4,0] (by decide) (by decide))
    (square_lost 23 [0,1,0] [2] [3,2,4,1,0,4,1,4,0] (by decide) (by decide))
    (square_lost 23 [0,1,0] [3,2] [4,1,0,4,1,4,0] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 23 <= 23) (lost_reverse c433))))

theorem c542 : Lost 24 [0,1,0,2,3,2,4,1,0,4,1,4,2] :=
  step5 (n := 23) [0,1,0] [2,3,2,4,1,0,4,1,4,2]
    (square_lost 23 [0,1] [0] [2,3,2,4,1,0,4,1,4,2] (by decide) (by decide))
    (square_lost 23 [] [0,1] [2,3,2,4,1,0,4,1,4,2] (by decide) (by decide))
    (square_lost 23 [0,1,0] [2] [3,2,4,1,0,4,1,4,2] (by decide) (by decide))
    (square_lost 23 [0,1,0] [3,2] [4,1,0,4,1,4,2] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 2 4 1 0 3) (by decide) (lost_le (by decide : 23 <= 23) (lost_reverse c434))))

theorem c543 : Lost 26 [0,1,0,2,3,4,3,1,2,0,1,2,3] :=
  step5 (n := 25) [0,1,0,2] [3,4,3,1,2,0,1,2,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 25) c382)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c464)))
    (square_lost 25 [0,1,0] [2] [3,4,3,1,2,0,1,2,3] (by decide) (by decide))
    (square_lost 25 [0,1,0,2] [3] [4,3,1,2,0,1,2,3] (by decide) (by decide))
    (square_lost 25 [0,1,0,2] [4,3] [1,2,0,1,2,3] (by decide) (by decide))

theorem c544 : Lost 25 [0,1,0,2,0,1,2,1,0,1] :=
  step5 (n := 24) [0,1,0,2,0] [1,2,1,0,1]
    (square_lost 24 [0,1,0,2] [0] [1,2,1,0,1] (by decide) (by decide))
    (square_lost 24 [0,1,0,2,0] [1] [2,1,0,1] (by decide) (by decide))
    (square_lost 24 [0,1] [0,2] [1,2,1,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c487)))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 24 <= 24) c487)))

theorem c545 : Lost 25 [0,1,2,1,0,2,1,3,1,0] :=
  step5 (n := 24) [0,1,2,1,0,2,1,3] [1,0]
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 24 <= 24) (lost_reverse c489))))
    (square_lost 24 [0,1,2,1,0,2,1,3] [1] [0] (by decide) (by decide))
    (lost_context [0] [0] (lost_map (table 1 4 2 0 3) (by decide) (lost_le (by decide : 18 <= 24) c68)))
    (square_lost 24 [0,1,2,1,0,2,1] [3] [1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c491)))

theorem c546 : Lost 27 [0,1,0,2,0,3,1,2,0,1,2] :=
  step5 (n := 26) [0,1,0,2,0] [3,1,2,0,1,2]
    (square_lost 26 [0,1,0,2] [0] [3,1,2,0,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c492)))
    (square_lost 26 [0,1] [0,2] [3,1,2,0,1,2] (by decide) (by decide))
    (square_lost 26 [0,1,0,2,0] [3] [1,2,0,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 26 <= 26) c494)))

theorem c547 : Lost 25 [0,1,0,2,1,0,3,0,1,2,1] :=
  step5 (n := 24) [0,1,0,2,1,0,3] [0,1,2,1]
    (square_lost 24 [0,1,0,2,1,0,3] [0] [1,2,1] (by decide) (by decide))
    (lost_context [] [1,2,1] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 18 <= 24) c68)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c497)))
    (square_lost 24 [0,1,0,2,1,0] [3] [0,1,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c498)))

theorem c548 : Lost 25 [0,1,0,2,1,0,3,1,2,1,3] :=
  step5 (n := 24) [0,1,0,2,1,0,3] [1,2,1,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c495)))
    (square_lost 24 [0,1,0,2,1,0,3] [1] [2,1,3] (by decide) (by decide))
    (square_lost 24 [0,1,0,2,1,0,3] [2,1] [3] (by decide) (by decide))
    (square_lost 24 [0,1,0,2,1,0] [3] [1,2,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c499)))

theorem c549 : Lost 25 [0,1,0,2,1,0,3,1,2,1,4] :=
  step5 (n := 24) [0,1,0,2,1,0,3] [1,2,1,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c496)))
    (square_lost 24 [0,1,0,2,1,0,3] [1] [2,1,4] (by decide) (by decide))
    (square_lost 24 [0,1,0,2,1,0,3] [2,1] [4] (by decide) (by decide))
    (square_lost 24 [0,1,0,2,1,0] [3] [1,2,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c500)))

theorem c550 : Lost 25 [0,1,0,2,1,0,3,4,1,2,1] :=
  step5 (n := 24) [0,1,0,2,1,0,3,4] [1,2,1]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c498)))
    (square_lost 24 [0,1,0,2,1,0,3,4] [1] [2,1] (by decide) (by decide))
    (square_lost 24 [0,1,0,2,1,0,3,4] [2,1] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c501)))
    (square_lost 24 [0,1,0,2,1,0,3] [4] [1,2,1] (by decide) (by decide))

theorem c551 : Lost 25 [0,1,0,2,1,3,0,1,3,1,2] :=
  step5 (n := 24) [0,1,0] [2,1,3,0,1,3,1,2]
    (square_lost 24 [0,1] [0] [2,1,3,0,1,3,1,2] (by decide) (by decide))
    (square_lost 24 [] [0,1] [2,1,3,0,1,3,1,2] (by decide) (by decide))
    (square_lost 24 [0,1,0] [2] [1,3,0,1,3,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 24 <= 24) c505)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 24 <= 24) c509)))

theorem c552 : Lost 25 [0,1,0,2,1,3,0,1,3,1,4] :=
  step5 (n := 24) [0,1,0] [2,1,3,0,1,3,1,4]
    (square_lost 24 [0,1] [0] [2,1,3,0,1,3,1,4] (by decide) (by decide))
    (square_lost 24 [] [0,1] [2,1,3,0,1,3,1,4] (by decide) (by decide))
    (square_lost 24 [0,1,0] [2] [1,3,0,1,3,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 24 <= 24) c506)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 24 <= 24) c508)))

theorem c553 : Lost 27 [0,1,0,2,1,3,0,1,3,2,4] :=
  step5 (n := 26) [0,1,0] [2,1,3,0,1,3,2,4]
    (square_lost 26 [0,1] [0] [2,1,3,0,1,3,2,4] (by decide) (by decide))
    (square_lost 26 [] [0,1] [2,1,3,0,1,3,2,4] (by decide) (by decide))
    (square_lost 26 [0,1,0] [2] [1,3,0,1,3,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 26 <= 26) c507)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 26 <= 26) c510)))

theorem c554 : Lost 27 [0,1,0,2,1,3,2,0,1,2,0] :=
  step5 (n := 26) [0,1,0,2,1] [3,2,0,1,2,0]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 26) c424)))
    (square_lost 26 [0,1,0,2] [1] [3,2,0,1,2,0] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 2 1 3 0 4) (by decide) (lost_le (by decide : 26 <= 26) c486)))
    (square_lost 26 [0,1,0,2,1] [3] [2,0,1,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 26 <= 26) c504)))

theorem c555 : Lost 27 [0,1,0,2,3,1,2,0,1,2,4] :=
  step5 (n := 26) [0,1,0,2] [3,1,2,0,1,2,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 26) c422)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c490)))
    (square_lost 26 [0,1,0] [2] [3,1,2,0,1,2,4] (by decide) (by decide))
    (square_lost 26 [0,1,0,2] [3] [1,2,0,1,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 26 <= 26) c513)))

theorem c556 : Lost 27 [0,1,0,2,3,1,4,0,1,4,2] :=
  step5 (n := 26) [0,1,0] [2,3,1,4,0,1,4,2]
    (square_lost 26 [0,1] [0] [2,3,1,4,0,1,4,2] (by decide) (by decide))
    (square_lost 26 [] [0,1] [2,3,1,4,0,1,4,2] (by decide) (by decide))
    (square_lost 26 [0,1,0] [2] [3,1,4,0,1,4,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 26 <= 26) c511)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 26 <= 26) c513)))

theorem c557 : Lost 27 [0,1,0,2,3,2,0,1,2,0,3] :=
  step5 (n := 26) [0,1,0,2] [3,2,0,1,2,0,3]
    (lost_context [0,1] [3] (lost_map (table 0 4 2 3 1) (by decide) (lost_le (by decide : 18 <= 26) c68)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c503)))
    (square_lost 26 [0,1,0] [2] [3,2,0,1,2,0,3] (by decide) (by decide))
    (square_lost 26 [0,1,0,2] [3] [2,0,1,2,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 26 <= 26) c514)))

theorem c558 : Lost 27 [0,1,0,2,3,2,4,0,1,4,0] :=
  step5 (n := 26) [0,1,0] [2,3,2,4,0,1,4,0]
    (square_lost 26 [0,1] [0] [2,3,2,4,0,1,4,0] (by decide) (by decide))
    (square_lost 26 [] [0,1] [2,3,2,4,0,1,4,0] (by decide) (by decide))
    (square_lost 26 [0,1,0] [2] [3,2,4,0,1,4,0] (by decide) (by decide))
    (square_lost 26 [0,1,0] [3,2] [4,0,1,4,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 26 <= 26) c515)))

theorem c559 : Lost 27 [0,1,0,2,3,4,0,1,4,0,3] :=
  step5 (n := 26) [0,1,0] [2,3,4,0,1,4,0,3]
    (square_lost 26 [0,1] [0] [2,3,4,0,1,4,0,3] (by decide) (by decide))
    (square_lost 26 [] [0,1] [2,3,4,0,1,4,0,3] (by decide) (by decide))
    (square_lost 26 [0,1,0] [2] [3,4,0,1,4,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 26 <= 26) c512)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 26 <= 26) c514)))

theorem c560 : Lost 27 [0,1,0,2,3,4,2,0,1,2,0] :=
  step5 (n := 26) [0,1,0,2] [3,4,2,0,1,2,0]
    (lost_context [0] [] (lost_map (table 0 2 1 4 3) (by decide) (lost_le (by decide : 17 <= 26) (lost_reverse c186))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c504)))
    (square_lost 26 [0,1,0] [2] [3,4,2,0,1,2,0] (by decide) (by decide))
    (square_lost 26 [0,1,0,2] [3] [4,2,0,1,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 26 <= 26) c515)))

theorem c561 : Lost 27 [0,1,2,0,1,3,0,2,1,0,2] :=
  step5 (n := 26) [0,1,2,0,1] [3,0,2,1,0,2]
    (lost_context [0,1,2] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 26 <= 26) c486)))
    (square_lost 26 [0,1,2,0] [1] [3,0,2,1,0,2] (by decide) (by decide))
    (square_lost 26 [] [0,1,2] [3,0,2,1,0,2] (by decide) (by decide))
    (square_lost 26 [0,1,2,0,1] [3] [0,2,1,0,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 26 <= 26) c517)))

theorem c562 : Lost 27 [0,1,2,0,1,3,2,1,0,2,3] :=
  step5 (n := 26) [0,1,2,0,1,3] [2,1,0,2,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c516)))
    (lost_context [] [0,2,3] (lost_map (table 1 2 3 0 4) (by decide) (lost_le (by decide : 26 <= 26) (lost_reverse c486))))
    (square_lost 26 [0,1,2,0,1,3] [2] [1,0,2,3] (by decide) (by decide))
    (square_lost 26 [0,1,2,0,1] [3] [2,1,0,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c518)))

theorem c563 : Lost 27 [0,1,2,0,1,3,2,1,0,2,4] :=
  step5 (n := 26) [0,1,2,0,1,3] [2,1,0,2,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 26) c428)))
    (lost_context [] [0,2,4] (lost_map (table 1 2 3 0 4) (by decide) (lost_le (by decide : 26 <= 26) (lost_reverse c486))))
    (square_lost 26 [0,1,2,0,1,3] [2] [1,0,2,4] (by decide) (by decide))
    (square_lost 26 [0,1,2,0,1] [3] [2,1,0,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c519)))

theorem c564 : Lost 27 [0,1,2,0,1,3,4,1,0,2,1] :=
  step5 (n := 26) [] [0,1,2,0,1,3,4,1,0,2,1]
    (square_lost 26 [] [0] [1,2,0,1,3,4,1,0,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 23 <= 26) c425)))
    (square_lost 26 [] [2,0,1] [3,4,1,0,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 2 0 4 3) (by decide) (lost_le (by decide : 26 <= 26) (lost_reverse c524))))
    (lost_context [] [] (lost_map (table 1 2 0 4 3) (by decide) (lost_le (by decide : 25 <= 26) (lost_reverse c432))))

theorem c565 : Lost 27 [0,1,2,0,1,3,4,1,0,2,3] :=
  step5 (n := 26) [0,1,2,0,1,3,4] [1,0,2,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 14 <= 26) c142)))
    (square_lost 26 [0,1,2,0,1,3,4] [1] [0,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c518)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c521)))
    (square_lost 26 [0,1,2,0,1,3] [4] [1,0,2,3] (by decide) (by decide))

theorem c566 : Lost 27 [0,1,2,0,1,3,4,1,0,2,4] :=
  step5 (n := 26) [0,1,2,0,1,3,4] [1,0,2,4]
    (lost_context [] [4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 17 <= 26) c186)))
    (square_lost 26 [0,1,2,0,1,3,4] [1] [0,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c519)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c522)))
    (square_lost 26 [0,1,2,0,1,3] [4] [1,0,2,4] (by decide) (by decide))

theorem c567 : Lost 27 [0,1,2,0,1,3,4,2,1,0,2] :=
  step5 (n := 26) [0,1,2,0,1,3,4] [2,1,0,2]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c517)))
    (lost_context [] [0,2] (lost_map (table 1 2 4 3 0) (by decide) (lost_le (by decide : 25 <= 26) (lost_reverse c420))))
    (square_lost 26 [0,1,2,0,1,3,4] [2] [1,0,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c523)))
    (square_lost 26 [0,1,2,0,1,3] [4] [2,1,0,2] (by decide) (by decide))

theorem c568 : Lost 27 [0,1,2,0,1,3,4,3,1,0,2] :=
  step5 (n := 26) [0,1,2,0,1,3,4,3] [1,0,2]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 16 <= 26) c212)))
    (square_lost 26 [0,1,2,0,1,3,4,3] [1] [0,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c523)))
    (square_lost 26 [0,1,2,0,1,3,4] [3] [1,0,2] (by decide) (by decide))
    (square_lost 26 [0,1,2,0,1] [3,4] [1,0,2] (by decide) (by decide))

theorem c569 : Lost 27 [0,1,2,0,3,0,2,1,0,2,3] :=
  step5 (n := 26) [0,1,2,0] [3,0,2,1,0,2,3]
    (square_lost 26 [0,1,2] [0] [3,0,2,1,0,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c516)))
    (lost_context [0,1] [3] (lost_map (table 2 4 0 3 1) (by decide) (lost_le (by decide : 18 <= 26) c68)))
    (square_lost 26 [0,1,2,0] [3] [0,2,1,0,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 26 <= 26) c524)))

theorem c570 : Lost 25 [0,1,2,1,0,1,2,0,1,0,2] :=
  step5 (n := 24) [0,1,2,1] [0,1,2,0,1,0,2]
    (square_lost 24 [0,1,2,1] [0] [1,2,0,1,0,2] (by decide) (by decide))
    (square_lost 24 [0,1,2] [1] [0,1,2,0,1,0,2] (by decide) (by decide))
    (square_lost 24 [0] [1,2] [0,1,2,0,1,0,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 24 <= 24) (lost_reverse c525))))
    (lost_context [] [] (lost_map (table 2 0 1 4 3) (by decide) (lost_le (by decide : 24 <= 24) (lost_reverse c525))))

theorem c571 : Lost 25 [0,1,2,1,0,1,2,0,1,0,3] :=
  step5 (n := 24) [0,1,2,1] [0,1,2,0,1,0,3]
    (square_lost 24 [0,1,2,1] [0] [1,2,0,1,0,3] (by decide) (by decide))
    (square_lost 24 [0,1,2] [1] [0,1,2,0,1,0,3] (by decide) (by decide))
    (square_lost 24 [0] [1,2] [0,1,2,0,1,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c528)))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 24 <= 24) c529)))

theorem c572 : Lost 27 [0,1,2,1,0,3,1,2,3,1,4] :=
  step5 (n := 26) [0,1,2,1] [0,3,1,2,3,1,4]
    (square_lost 26 [0,1,2,1] [0] [3,1,2,3,1,4] (by decide) (by decide))
    (square_lost 26 [0,1,2] [1] [0,3,1,2,3,1,4] (by decide) (by decide))
    (square_lost 26 [0] [1,2] [0,3,1,2,3,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c530)))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 26 <= 26) c531)))

theorem c573 : Lost 27 [0,1,2,1,3,0,1,2,0,1,4] :=
  step5 (n := 26) [0,1,2,1] [3,0,1,2,0,1,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c526)))
    (square_lost 26 [0,1,2] [1] [3,0,1,2,0,1,4] (by decide) (by decide))
    (square_lost 26 [0] [1,2] [3,0,1,2,0,1,4] (by decide) (by decide))
    (square_lost 26 [0,1,2,1] [3] [0,1,2,0,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 26 <= 26) c533)))

theorem c574 : Lost 25 [0,1,2,1,3,0,1,3,1,2,4] :=
  step5 (n := 24) [0,1] [2,1,3,0,1,3,1,2,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c502)))
    (square_lost 24 [0] [1] [2,1,3,0,1,3,1,2,4] (by decide) (by decide))
    (square_lost 24 [0,1] [2] [1,3,0,1,3,1,2,4] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 3 2 0 4) (by decide) (lost_le (by decide : 15 <= 24) c64)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 24 <= 24) c535)))

theorem c575 : Lost 25 [0,1,2,1,3,2,1,0,4,1,3] :=
  step5 (n := 24) [0,1,2,1,3,2,1,0,4] [1,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 24) c434)))
    (square_lost 24 [0,1,2,1,3,2,1,0,4] [1] [3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 19 <= 24) c239)))
    (lost_context [] [] (lost_map (table 3 1 4 0 2) (by decide) (lost_le (by decide : 24 <= 24) (lost_reverse c509))))
    (square_lost 24 [0,1,2,1,3,2,1,0] [4] [1,3] (by decide) (by decide))

theorem c576 : Lost 25 [0,1,2,1,3,2,1,4,0,1,3] :=
  step5 (n := 24) [0] [1,2,1,3,2,1,4,0,1,3]
    (square_lost 24 [] [0] [1,2,1,3,2,1,4,0,1,3] (by decide) (by decide))
    (square_lost 24 [0] [1] [2,1,3,2,1,4,0,1,3] (by decide) (by decide))
    (square_lost 24 [0] [2,1] [3,2,1,4,0,1,3] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 1 2 4 0) (by decide) (lost_le (by decide : 24 <= 24) c491)))
    (lost_context [] [] (lost_map (table 3 1 0 4 2) (by decide) (lost_le (by decide : 24 <= 24) (lost_reverse c535))))

theorem c577 : Lost 27 [0,1,2,1,3,4,1,2,4,1,0] :=
  step5 (n := 26) [0,1,2,1] [3,4,1,2,4,1,0]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c527)))
    (square_lost 26 [0,1,2] [1] [3,4,1,2,4,1,0] (by decide) (by decide))
    (square_lost 26 [0] [1,2] [3,4,1,2,4,1,0] (by decide) (by decide))
    (square_lost 26 [0,1,2,1] [3] [4,1,2,4,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 26 <= 26) c534)))

theorem c578 : Lost 27 [0,1,2,3,1,2,4,0,4,2,3] :=
  step5 (n := 26) [0] [1,2,3,1,2,4,0,4,2,3]
    (square_lost 26 [] [0] [1,2,3,1,2,4,0,4,2,3] (by decide) (by decide))
    (square_lost 26 [0] [1] [2,3,1,2,4,0,4,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 24 <= 26) c532)))
    (square_lost 26 [0] [3,1,2] [4,0,4,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 2 4 0 1) (by decide) (lost_le (by decide : 26 <= 26) (lost_reverse c536))))

theorem c579 : Lost 27 [0,1,2,3,1,4,0,1,4,3,2] :=
  step5 (n := 26) [0,1] [2,3,1,4,0,1,4,3,2]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c510)))
    (square_lost 26 [0] [1] [2,3,1,4,0,1,4,3,2] (by decide) (by decide))
    (square_lost 26 [0,1] [2] [3,1,4,0,1,4,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 26 <= 26) c536)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 18 <= 26) c243)))

theorem c580 : Lost 25 [0,1,0,2,0,3,0,1,3,1,0,3] :=
  step5 (n := 24) [0,1,0,2] [0,3,0,1,3,1,0,3]
    (square_lost 24 [0,1,0,2] [0] [3,0,1,3,1,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c537)))
    (square_lost 24 [0,1,0] [2] [0,3,0,1,3,1,0,3] (by decide) (by decide))
    (square_lost 24 [0,1,0,2] [3,0] [1,3,1,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 24 <= 24) c539)))

theorem c581 : Lost 25 [0,1,0,2,1,2,0,1,3,0,2,0] :=
  step5 (n := 24) [0,1,0,2,1,2,0,1] [3,0,2,0]
    (lost_context [] [] (lost_map (table 0 2 3 1 4) (by decide) (lost_le (by decide : 18 <= 24) (lost_reverse c437))))
    (square_lost 24 [0,1,0,2,1,2,0] [1] [3,0,2,0] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 0 2 3 1 4) (by decide) (lost_le (by decide : 24 <= 24) (lost_reverse c489))))
    (square_lost 24 [0,1,0,2,1,2,0,1] [3] [0,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 24 <= 24) c538)))

theorem c582 : Lost 25 [0,1,0,2,3,2,1,0,4,1,4,0] :=
  step5 (n := 24) [0,1,0,2,3,2] [1,0,4,1,4,0]
    (lost_context [] [1,4,0] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 14 <= 24) c232)))
    (square_lost 24 [0,1,0,2,3,2] [1] [0,4,1,4,0] (by decide) (by decide))
    (square_lost 24 [0,1,0,2,3] [2] [1,0,4,1,4,0] (by decide) (by decide))
    (square_lost 24 [0,1,0] [2,3] [1,0,4,1,4,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c541)))

theorem c583 : Lost 25 [0,1,0,2,3,2,1,0,4,1,4,2] :=
  step5 (n := 24) [0,1,0,2,3,2] [1,0,4,1,4,2]
    (lost_context [] [1,4,2] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 14 <= 24) c232)))
    (square_lost 24 [0,1,0,2,3,2] [1] [0,4,1,4,2] (by decide) (by decide))
    (square_lost 24 [0,1,0,2,3] [2] [1,0,4,1,4,2] (by decide) (by decide))
    (square_lost 24 [0,1,0] [2,3] [1,0,4,1,4,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c542)))

theorem c584 : Lost 27 [0,1,0,2,3,2,1,4,0,1,4,2] :=
  step5 (n := 26) [0,1,0] [2,3,2,1,4,0,1,4,2]
    (square_lost 26 [0,1] [0] [2,3,2,1,4,0,1,4,2] (by decide) (by decide))
    (square_lost 26 [] [0,1] [2,3,2,1,4,0,1,4,2] (by decide) (by decide))
    (square_lost 26 [0,1,0] [2] [3,2,1,4,0,1,4,2] (by decide) (by decide))
    (square_lost 26 [0,1,0] [3,2] [1,4,0,1,4,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 26 <= 26) c543)))

theorem c585 : Lost 25 [0,1,0,2,3,4,0,1,4,1,0,4] :=
  step5 (n := 24) [0,1,0,2,3] [4,0,1,4,1,0,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c539)))
    (lost_context [] [4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 24) c427)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c540)))
    (square_lost 24 [0,1,0,2] [3] [4,0,1,4,1,0,4] (by decide) (by decide))
    (square_lost 24 [0,1,0,2,3] [4] [0,1,4,1,0,4] (by decide) (by decide))

theorem c586 : Lost 25 [0,1,0,2,3,4,1,0,4,1,4,0] :=
  step5 (n := 24) [0,1,0] [2,3,4,1,0,4,1,4,0]
    (square_lost 24 [0,1] [0] [2,3,4,1,0,4,1,4,0] (by decide) (by decide))
    (square_lost 24 [] [0,1] [2,3,4,1,0,4,1,4,0] (by decide) (by decide))
    (square_lost 24 [0,1,0] [2] [3,4,1,0,4,1,4,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 24 <= 24) c541)))
    (lost_context [0,1] [] (lost_map (table 0 4 1 3 2) (by decide) (lost_le (by decide : 24 <= 24) (lost_reverse c491))))

theorem c587 : Lost 27 [0,1,0,2,3,4,1,2,0,1,2,4] :=
  step5 (n := 26) [0,1,0,2] [3,4,1,2,0,1,2,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 26) c438)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c524)))
    (square_lost 26 [0,1,0] [2] [3,4,1,2,0,1,2,4] (by decide) (by decide))
    (square_lost 26 [0,1,0,2] [3] [4,1,2,0,1,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 26 <= 26) c543)))

theorem c588 : Lost 27 [0,1,0,2,3,4,3,1,2,0,1,2] :=
  step5 (n := 26) [0,1,0,2] [3,4,3,1,2,0,1,2]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 26) c439)))
    (lost_context [0] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 26 <= 26) (lost_reverse c520))))
    (square_lost 26 [0,1,0] [2] [3,4,3,1,2,0,1,2] (by decide) (by decide))
    (square_lost 26 [0,1,0,2] [3] [4,3,1,2,0,1,2] (by decide) (by decide))
    (square_lost 26 [0,1,0,2] [4,3] [1,2,0,1,2] (by decide) (by decide))

theorem c589 : Lost 25 [0,1,2,1,0,2,1,3,4,3,0,2] :=
  step5 (n := 24) [0,1,2,1,0,2,1,3,4,3] [0,2]
    (square_lost 24 [0,1,2,1,0,2,1,3,4,3] [0] [2] (by decide) (by decide))
    (lost_context [] [2] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 24) c433)))
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 24 <= 24) c501)))
    (square_lost 24 [0,1,2,1,0,2,1,3,4] [3] [0,2] (by decide) (by decide))
    (square_lost 24 [0,1,2,1,0,2,1] [3,4] [0,2] (by decide) (by decide))

theorem c590 : Lost 25 [0,1,2,1,3,2,1,0,4,0,3,2] :=
  step5 (n := 24) [0,1,2,1,3,2,1,0,4,0] [3,2]
    (square_lost 24 [0,1,2,1,3,2,1,0,4] [0] [3,2] (by decide) (by decide))
    (lost_context [] [2] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 24) c434)))
    (lost_context [0] [] (lost_map (table 1 2 3 0 4) (by decide) (lost_le (by decide : 24 <= 24) c501)))
    (square_lost 24 [0,1,2,1,3,2,1,0,4,0] [3] [2] (by decide) (by decide))
    (square_lost 24 [0,1,2,1,3,2,1] [0,4] [3,2] (by decide) (by decide))

theorem c591 : Lost 25 [0,1,2,1,3,2,1,4,0,4,3,2] :=
  step5 (n := 24) [0,1,2,1,3,2,1,4,0,4] [3,2]
    (square_lost 24 [0,1,2,1,3,2,1] [4,0] [3,2] (by decide) (by decide))
    (lost_context [] [2] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 24) c532)))
    (lost_context [0] [] (lost_map (table 1 2 3 4 0) (by decide) (lost_le (by decide : 24 <= 24) c501)))
    (square_lost 24 [0,1,2,1,3,2,1,4,0,4] [3] [2] (by decide) (by decide))
    (square_lost 24 [0,1,2,1,3,2,1,4,0] [4] [3,2] (by decide) (by decide))

theorem c592 : Lost 27 [0,1,2,3,2,4,0,1,4,0,2,3] :=
  step5 (n := 26) [0,1] [2,3,2,4,0,1,4,0,2,3]
    (lost_context [] [3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c512)))
    (square_lost 26 [0] [1] [2,3,2,4,0,1,4,0,2,3] (by decide) (by decide))
    (square_lost 26 [0,1] [2] [3,2,4,0,1,4,0,2,3] (by decide) (by decide))
    (square_lost 26 [0,1] [3,2] [4,0,1,4,0,2,3] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 4 2 3 0) (by decide) (lost_le (by decide : 26 <= 26) c536)))

theorem c593 : Lost 27 [0,1,2,0,3,0,4,2,1,4,2,4,1] :=
  step5 (n := 26) [0,1,2] [0,3,0,4,2,1,4,2,4,1]
    (square_lost 26 [0,1,2] [0] [3,0,4,2,1,4,2,4,1] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 24 <= 26) c541)))
    (square_lost 26 [0,1] [2] [0,3,0,4,2,1,4,2,4,1] (by decide) (by decide))
    (square_lost 26 [0,1,2] [3,0] [4,2,1,4,2,4,1] (by decide) (by decide))
    (lost_context [] [4,1] (lost_map (table 2 4 1 0 3) (by decide) (lost_le (by decide : 26 <= 26) (lost_reverse c521))))

theorem c594 : Lost 25 [0,1,2,1,0,2,1,3,4,3,2,0,1] :=
  step5 (n := 24) [0,1,2,1,0,2,1,3,4,3] [2,0,1]
    (lost_context [] [1] (lost_map (table 0 2 3 4 1) (by decide) (lost_le (by decide : 24 <= 24) (lost_reverse c541))))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 20 <= 24) (lost_reverse c275))))
    (square_lost 24 [0,1,2,1,0,2,1,3,4,3] [2] [0,1] (by decide) (by decide))
    (square_lost 24 [0,1,2,1,0,2,1,3,4] [3] [2,0,1] (by decide) (by decide))
    (square_lost 24 [0,1,2,1,0,2,1] [3,4] [2,0,1] (by decide) (by decide))

theorem c595 : Lost 26 [0,1,2,1,0,2,1,3,4,3,2,0,4] :=
  step5 (n := 25) [0,1,2,1,0,2,1,3,4,3] [2,0,4]
    (lost_context [] [4] (lost_map (table 0 2 3 4 1) (by decide) (lost_le (by decide : 24 <= 25) (lost_reverse c541))))
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 25 <= 25) c446)))
    (square_lost 25 [0,1,2,1,0,2,1,3,4,3] [2] [0,4] (by decide) (by decide))
    (square_lost 25 [0,1,2,1,0,2,1,3,4] [3] [2,0,4] (by decide) (by decide))
    (square_lost 25 [0,1,2,1,0,2,1] [3,4] [2,0,4] (by decide) (by decide))

theorem c596 : Lost 26 [0,1,2,1,3,2,1,0,4,0,2,3,4] :=
  step5 (n := 25) [0,1,2,1,3,2,1,0,4,0] [2,3,4]
    (square_lost 25 [0,1,2,1,3,2,1,0,4] [0] [2,3,4] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 2 3 0 4) (by decide) (lost_le (by decide : 25 <= 25) c446)))
    (square_lost 25 [0,1,2,1,3,2,1,0,4,0] [2] [3,4] (by decide) (by decide))
    (lost_context [] [4] (lost_map (table 3 2 0 4 1) (by decide) (lost_le (by decide : 24 <= 25) (lost_reverse c542))))
    (square_lost 25 [0,1,2,1,3,2,1] [0,4] [2,3,4] (by decide) (by decide))

theorem c597 : Lost 26 [0,1,0,2,1,0,1,2,1,0] :=
  step5 (n := 25) [] [0,1,0,2,1,0,1,2,1,0]
    (square_lost 25 [] [0] [1,0,2,1,0,1,2,1,0] (by decide) (by decide))
    (square_lost 25 [] [1,0] [2,1,0,1,2,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) (lost_reverse c570))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) (lost_reverse c571))))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 25 <= 25) (lost_reverse c571))))

theorem c598 : Lost 26 [0,1,0,2,1,0,1,2,1,3] :=
  step5 (n := 25) [0,1,0,2,1,0] [1,2,1,3]
    (square_lost 25 [0,1,0,2,1] [0] [1,2,1,3] (by decide) (by decide))
    (square_lost 25 [0,1,0,2,1,0] [1] [2,1,3] (by decide) (by decide))
    (square_lost 25 [0] [1,0,2] [1,2,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c548)))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 25 <= 25) c549)))

theorem c599 : Lost 26 [0,1,0,2,1,0,3,1,2,1] :=
  step5 (n := 25) [0,1,0,2,1,0,3] [1,2,1]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c547)))
    (square_lost 25 [0,1,0,2,1,0,3] [1] [2,1] (by decide) (by decide))
    (square_lost 25 [0,1,0,2,1,0,3] [2,1] [] (by decide) (by decide))
    (square_lost 25 [0,1,0,2,1,0] [3] [1,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c550)))

theorem c600 : Lost 28 [0,1,0,2,1,3,0,1,3,4] :=
  step5 (n := 27) [0,1,0] [2,1,3,0,1,3,4]
    (square_lost 27 [0,1] [0] [2,1,3,0,1,3,4] (by decide) (by decide))
    (square_lost 27 [] [0,1] [2,1,3,0,1,3,4] (by decide) (by decide))
    (square_lost 27 [0,1,0] [2] [1,3,0,1,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 27 <= 27) c555)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 27 <= 27) c556)))

theorem c601 : Lost 28 [0,1,0,2,3,0,1,3,0,2] :=
  step5 (n := 27) [0,1,0] [2,3,0,1,3,0,2]
    (square_lost 27 [0,1] [0] [2,3,0,1,3,0,2] (by decide) (by decide))
    (square_lost 27 [] [0,1] [2,3,0,1,3,0,2] (by decide) (by decide))
    (square_lost 27 [0,1,0] [2] [3,0,1,3,0,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 27 <= 27) c557)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 27 <= 27) c559)))

theorem c602 : Lost 28 [0,1,0,2,3,0,1,3,0,4] :=
  step5 (n := 27) [] [0,1,0,2,3,0,1,3,0,4]
    (square_lost 27 [] [0] [1,0,2,3,0,1,3,0,4] (by decide) (by decide))
    (square_lost 27 [] [1,0] [2,3,0,1,3,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 27 <= 27) c572)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 27 <= 27) c573)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 27 <= 27) c577)))

theorem c603 : Lost 28 [0,1,0,2,3,2,0,1,2,0] :=
  step5 (n := 27) [0,1,0,2] [3,2,0,1,2,0]
    (lost_context [0,1] [] (lost_map (table 0 4 2 3 1) (by decide) (lost_le (by decide : 18 <= 27) c68)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 27 <= 27) c554)))
    (square_lost 27 [0,1,0] [2] [3,2,0,1,2,0] (by decide) (by decide))
    (square_lost 27 [0,1,0,2] [3] [2,0,1,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 27 <= 27) c560)))

theorem c604 : Lost 28 [0,1,0,2,3,4,0,1,4,0] :=
  step5 (n := 27) [0,1,0] [2,3,4,0,1,4,0]
    (square_lost 27 [0,1] [0] [2,3,4,0,1,4,0] (by decide) (by decide))
    (square_lost 27 [] [0,1] [2,3,4,0,1,4,0] (by decide) (by decide))
    (square_lost 27 [0,1,0] [2] [3,4,0,1,4,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 27 <= 27) c558)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 27 <= 27) c560)))

theorem c605 : Lost 28 [0,1,2,0,1,3,1,0,2,1] :=
  step5 (n := 27) [] [0,1,2,0,1,3,1,0,2,1]
    (square_lost 27 [] [0] [1,2,0,1,3,1,0,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 24 <= 27) c488)))
    (square_lost 27 [] [2,0,1] [3,1,0,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 27 <= 27) (lost_reverse c569))))
    (lost_context [] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 26 <= 27) (lost_reverse c490))))

theorem c606 : Lost 28 [0,1,2,0,1,3,1,0,2,3] :=
  step5 (n := 27) [0,1,2,0,1,3] [1,0,2,3]
    (lost_context [] [2,3] (lost_map (table 0 4 1 3 2) (by decide) (lost_le (by decide : 18 <= 27) (lost_reverse c68))))
    (square_lost 27 [0,1,2,0,1,3] [1] [0,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 27 <= 27) c562)))
    (square_lost 27 [0,1,2,0,1] [3] [1,0,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 27 <= 27) c565)))

theorem c607 : Lost 28 [0,1,2,0,1,3,1,0,2,4] :=
  step5 (n := 27) [0,1,2,0,1,3] [1,0,2,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 15 <= 27) c64)))
    (square_lost 27 [0,1,2,0,1,3] [1] [0,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 27 <= 27) c563)))
    (square_lost 27 [0,1,2,0,1] [3] [1,0,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 27 <= 27) c566)))

theorem c608 : Lost 28 [0,1,2,0,1,3,2,1,0,2] :=
  step5 (n := 27) [0,1,2,0,1,3] [2,1,0,2]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 27 <= 27) c561)))
    (lost_context [] [0,2] (lost_map (table 1 2 3 0 4) (by decide) (lost_le (by decide : 26 <= 27) (lost_reverse c486))))
    (square_lost 27 [0,1,2,0,1,3] [2] [1,0,2] (by decide) (by decide))
    (square_lost 27 [0,1,2,0,1] [3] [2,1,0,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 27 <= 27) c567)))

theorem c609 : Lost 28 [0,1,2,0,1,3,4,1,0,2] :=
  step5 (n := 27) [0,1,2,0,1,3,4] [1,0,2]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 17 <= 27) c186)))
    (square_lost 27 [0,1,2,0,1,3,4] [1] [0,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 27 <= 27) c567)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 27 <= 27) c568)))
    (square_lost 27 [0,1,2,0,1,3] [4] [1,0,2] (by decide) (by decide))

theorem c610 : Lost 26 [0,1,2,1,3,0,1,3,1,2] :=
  step5 (n := 25) [0,1] [2,1,3,0,1,3,1,2]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c551)))
    (square_lost 25 [0] [1] [2,1,3,0,1,3,1,2] (by decide) (by decide))
    (square_lost 25 [0,1] [2] [1,3,0,1,3,1,2] (by decide) (by decide))
    (lost_context [0] [2] (lost_map (table 1 4 3 0 2) (by decide) (lost_le (by decide : 18 <= 25) (lost_reverse c68))))
    (lost_context [] [] (lost_map (table 2 1 3 0 4) (by decide) (lost_le (by decide : 25 <= 25) (lost_reverse c575))))

theorem c611 : Lost 26 [0,1,2,1,3,0,1,3,1,4] :=
  step5 (n := 25) [0,1] [2,1,3,0,1,3,1,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c552)))
    (square_lost 25 [0] [1] [2,1,3,0,1,3,1,4] (by decide) (by decide))
    (square_lost 25 [0,1] [2] [1,3,0,1,3,1,4] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 4 2 1 3 0) (by decide) (lost_le (by decide : 16 <= 25) (lost_reverse c65))))
    (lost_context [] [] (lost_map (table 4 1 3 0 2) (by decide) (lost_le (by decide : 25 <= 25) (lost_reverse c576))))

theorem c612 : Lost 28 [0,1,2,1,3,0,1,3,2,4] :=
  step5 (n := 27) [0,1] [2,1,3,0,1,3,2,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 27 <= 27) c553)))
    (square_lost 27 [0] [1] [2,1,3,0,1,3,2,4] (by decide) (by decide))
    (square_lost 27 [0,1] [2] [1,3,0,1,3,2,4] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 4 2 1 3 0) (by decide) (lost_le (by decide : 16 <= 27) (lost_reverse c66))))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 27 <= 27) c579)))

theorem c613 : Lost 28 [0,1,2,3,1,2,4,0,2,3] :=
  step5 (n := 27) [0] [1,2,3,1,2,4,0,2,3]
    (square_lost 27 [] [0] [1,2,3,1,2,4,0,2,3] (by decide) (by decide))
    (square_lost 27 [0] [1] [2,3,1,2,4,0,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 25 <= 27) c576)))
    (square_lost 27 [0] [3,1,2] [4,0,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 2 0 4 1) (by decide) (lost_le (by decide : 27 <= 27) (lost_reverse c579))))

theorem c614 : Lost 26 [0,1,0,2,0,1,2,1,0,2,0] :=
  step5 (n := 25) [0,1,0] [2,0,1,2,1,0,2,0]
    (square_lost 25 [0,1] [0] [2,0,1,2,1,0,2,0] (by decide) (by decide))
    (square_lost 25 [] [0,1] [2,0,1,2,1,0,2,0] (by decide) (by decide))
    (square_lost 25 [0,1,0] [2] [0,1,2,1,0,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 25 <= 25) (lost_reverse c581))))
    (lost_context [] [] (lost_map (table 0 2 1 4 3) (by decide) (lost_le (by decide : 25 <= 25) (lost_reverse c581))))

theorem c615 : Lost 28 [0,1,0,2,1,2,0,1,2,3,4] :=
  step5 (n := 27) [0,1,0,2] [1,2,0,1,2,3,4]
    (square_lost 27 [0,1,0] [2,0,1] [2,3,4] (by decide) (by decide))
    (square_lost 27 [0,1,0,2] [1] [2,0,1,2,3,4] (by decide) (by decide))
    (square_lost 27 [0,1,0] [2] [1,2,0,1,2,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 27) c507)))
    (lost_context [] [4] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 27 <= 27) c555)))

theorem c616 : Lost 26 [0,1,0,2,3,0,1,3,1,0,3] :=
  step5 (n := 25) [0,1,0,2] [3,0,1,3,1,0,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c580)))
    (lost_context [] [3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 25) c489)))
    (square_lost 25 [0,1,0] [2] [3,0,1,3,1,0,3] (by decide) (by decide))
    (square_lost 25 [0,1,0,2] [3] [0,1,3,1,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 25 <= 25) c585)))

theorem c617 : Lost 26 [0,1,0,2,3,1,0,3,1,3,0] :=
  step5 (n := 25) [0,1,0] [2,3,1,0,3,1,3,0]
    (square_lost 25 [0,1] [0] [2,3,1,0,3,1,3,0] (by decide) (by decide))
    (square_lost 25 [] [0,1] [2,3,1,0,3,1,3,0] (by decide) (by decide))
    (square_lost 25 [0,1,0] [2] [3,1,0,3,1,3,0] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 25 <= 25) (lost_reverse c545))))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 25 <= 25) c586)))

theorem c618 : Lost 26 [0,1,0,2,3,1,0,4,1,4,0] :=
  step5 (n := 25) [0,1,0,2,3] [1,0,4,1,4,0]
    (lost_context [] [1,4,0] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 7 <= 25) c26)))
    (square_lost 25 [0,1,0,2,3] [1] [0,4,1,4,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c582)))
    (square_lost 25 [0,1,0,2] [3] [1,0,4,1,4,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c586)))

theorem c619 : Lost 28 [0,1,0,2,3,1,2,0,1,2,3] :=
  step5 (n := 27) [0,1,0,2] [3,1,2,0,1,2,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 27) c493)))
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 27 <= 27) c569)))
    (square_lost 27 [0,1,0] [2] [3,1,2,0,1,2,3] (by decide) (by decide))
    (square_lost 27 [0,1,0,2] [3] [1,2,0,1,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 27 <= 27) c587)))

theorem c620 : Lost 28 [0,1,0,2,3,1,4,0,1,4,3] :=
  step5 (n := 27) [0,1,0] [2,3,1,4,0,1,4,3]
    (square_lost 27 [0,1] [0] [2,3,1,4,0,1,4,3] (by decide) (by decide))
    (square_lost 27 [] [0,1] [2,3,1,4,0,1,4,3] (by decide) (by decide))
    (square_lost 27 [0,1,0] [2] [3,1,4,0,1,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 27 <= 27) c584)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 27 <= 27) c587)))

theorem c621 : Lost 28 [0,1,0,2,3,4,1,2,0,1,2] :=
  step5 (n := 27) [0,1,0,2] [3,4,1,2,0,1,2]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 27) c494)))
    (lost_context [0] [] (lost_map (table 2 1 0 4 3) (by decide) (lost_le (by decide : 27 <= 27) (lost_reverse c564))))
    (square_lost 27 [0,1,0] [2] [3,4,1,2,0,1,2] (by decide) (by decide))
    (square_lost 27 [0,1,0,2] [3] [4,1,2,0,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 27 <= 27) c588)))

theorem c622 : Lost 26 [0,1,2,1,0,2,1,3,4,0,2] :=
  step5 (n := 25) [0,1,2,1,0,2,1,3,4] [0,2]
    (square_lost 25 [0,1,2,1,0,2,1,3,4] [0] [2] (by decide) (by decide))
    (lost_context [] [2] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 25) c491)))
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 25 <= 25) c550)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c589)))
    (square_lost 25 [0,1,2,1,0,2,1,3] [4] [0,2] (by decide) (by decide))

theorem c623 : Lost 26 [0,1,2,1,3,2,1,0,4,3,2] :=
  step5 (n := 25) [0,1,2,1,3,2,1,0,4] [3,2]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c590)))
    (lost_context [] [2] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c575)))
    (lost_context [0] [] (lost_map (table 1 2 3 0 4) (by decide) (lost_le (by decide : 25 <= 25) c550)))
    (square_lost 25 [0,1,2,1,3,2,1,0,4] [3] [2] (by decide) (by decide))
    (square_lost 25 [0,1,2,1,3,2,1,0] [4] [3,2] (by decide) (by decide))

theorem c624 : Lost 26 [0,1,2,1,3,2,1,4,0,3,2] :=
  step5 (n := 25) [0,1,2,1,3,2,1,4,0] [3,2]
    (square_lost 25 [0,1,2,1,3,2,1,4] [0] [3,2] (by decide) (by decide))
    (lost_context [] [2] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c576)))
    (lost_context [0] [] (lost_map (table 1 2 3 4 0) (by decide) (lost_le (by decide : 25 <= 25) c550)))
    (square_lost 25 [0,1,2,1,3,2,1,4,0] [3] [2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c591)))

theorem c625 : Lost 28 [0,1,2,3,1,2,4,0,4,3,1] :=
  step5 (n := 27) [0] [1,2,3,1,2,4,0,4,3,1]
    (square_lost 27 [] [0] [1,2,3,1,2,4,0,4,3,1] (by decide) (by decide))
    (square_lost 27 [0] [1] [2,3,1,2,4,0,4,3,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 25 <= 27) c591)))
    (square_lost 27 [0] [3,1,2] [4,0,4,3,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 3 4 0 2) (by decide) (lost_le (by decide : 27 <= 27) (lost_reverse c592))))

theorem c626 : Lost 28 [0,1,2,3,4,0,1,4,0,3,2] :=
  step5 (n := 27) [0,1] [2,3,4,0,1,4,0,3,2]
    (lost_context [] [2] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 27 <= 27) c559)))
    (square_lost 27 [0] [1] [2,3,4,0,1,4,0,3,2] (by decide) (by decide))
    (square_lost 27 [0,1] [2] [3,4,0,1,4,0,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 27 <= 27) c592)))
    (lost_context [0] [] (lost_map (table 1 4 2 3 0) (by decide) (lost_le (by decide : 27 <= 27) c579)))

theorem c627 : Lost 26 [0,1,0,2,0,1,3,4,3,1,2,1] :=
  step5 (n := 25) [0,1,0,2,0,1] [3,4,3,1,2,1]
    (lost_context [] [1,2,1] (lost_map (table 3 4 2 0 1) (by decide) (lost_le (by decide : 1 <= 25) (lost_reverse c0))))
    (square_lost 25 [0,1,0,2,0] [1] [3,4,3,1,2,1] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 2 3 4 0) (by decide) (lost_le (by decide : 25 <= 25) (lost_reverse c582))))
    (square_lost 25 [0,1,0,2,0,1] [3] [4,3,1,2,1] (by decide) (by decide))
    (square_lost 25 [0,1,0,2,0,1] [4,3] [1,2,1] (by decide) (by decide))

theorem c628 : Lost 26 [0,1,0,2,3,2,0,4,2,0,2,4] :=
  step5 (n := 25) [0,1,0] [2,3,2,0,4,2,0,2,4]
    (square_lost 25 [0,1] [0] [2,3,2,0,4,2,0,2,4] (by decide) (by decide))
    (square_lost 25 [] [0,1] [2,3,2,0,4,2,0,2,4] (by decide) (by decide))
    (square_lost 25 [0,1,0] [2] [3,2,0,4,2,0,2,4] (by decide) (by decide))
    (square_lost 25 [0,1,0] [3,2] [0,4,2,0,2,4] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 4 2 0 3 1) (by decide) (lost_le (by decide : 25 <= 25) (lost_reverse c545))))

theorem c629 : Lost 26 [0,1,0,2,3,2,1,0,4,1,4,3] :=
  step5 (n := 25) [0,1,0,2,3,2] [1,0,4,1,4,3]
    (lost_context [] [1,4,3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 14 <= 25) c232)))
    (square_lost 25 [0,1,0,2,3,2] [1] [0,4,1,4,3] (by decide) (by decide))
    (square_lost 25 [0,1,0,2,3] [2] [1,0,4,1,4,3] (by decide) (by decide))
    (square_lost 25 [0,1,0] [2,3] [1,0,4,1,4,3] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 4 1 0 2) (by decide) (lost_le (by decide : 25 <= 25) (lost_reverse c591))))

theorem c630 : Lost 26 [0,1,0,2,3,2,1,4,2,1,2,4] :=
  step5 (n := 25) [0,1,0] [2,3,2,1,4,2,1,2,4]
    (square_lost 25 [0,1] [0] [2,3,2,1,4,2,1,2,4] (by decide) (by decide))
    (square_lost 25 [] [0,1] [2,3,2,1,4,2,1,2,4] (by decide) (by decide))
    (square_lost 25 [0,1,0] [2] [3,2,1,4,2,1,2,4] (by decide) (by decide))
    (square_lost 25 [0,1,0] [3,2] [1,4,2,1,2,4] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 4 2 1 3 0) (by decide) (lost_le (by decide : 25 <= 25) (lost_reverse c545))))

theorem c631 : Lost 28 [0,1,2,0,3,4,2,1,4,2,4,1] :=
  step5 (n := 27) [0,1,2] [0,3,4,2,1,4,2,4,1]
    (square_lost 27 [0,1,2] [0] [3,4,2,1,4,2,4,1] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 25 <= 27) c586)))
    (square_lost 27 [0,1] [2] [0,3,4,2,1,4,2,4,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 4 2 3 0) (by decide) (lost_le (by decide : 26 <= 27) (lost_reverse c595))))
    (lost_context [] [4,1] (lost_map (table 2 4 1 3 0) (by decide) (lost_le (by decide : 27 <= 27) (lost_reverse c566))))

theorem c632 : Lost 26 [0,1,2,1,0,2,1,3,4,2,0,1] :=
  step5 (n := 25) [0,1,2,1,0,2,1,3,4] [2,0,1]
    (lost_context [] [1] (lost_map (table 0 2 4 3 1) (by decide) (lost_le (by decide : 25 <= 25) (lost_reverse c586))))
    (lost_context [] [] (lost_map (table 1 0 2 4 3) (by decide) (lost_le (by decide : 21 <= 25) (lost_reverse c311))))
    (square_lost 25 [0,1,2,1,0,2,1,3,4] [2] [0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c594)))
    (square_lost 25 [0,1,2,1,0,2,1,3] [4] [2,0,1] (by decide) (by decide))

theorem c633 : Lost 28 [0,1,2,1,0,2,1,3,4,2,0,3] :=
  step5 (n := 27) [0,1,2,1,0,2,1,3,4] [2,0,3]
    (lost_context [] [3] (lost_map (table 0 2 4 3 1) (by decide) (lost_le (by decide : 25 <= 27) (lost_reverse c586))))
    (lost_context [0,1] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 27 <= 27) c565)))
    (square_lost 27 [0,1,2,1,0,2,1,3,4] [2] [0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 0 2 4 1) (by decide) (lost_le (by decide : 27 <= 27) (lost_reverse c593))))
    (square_lost 27 [0,1,2,1,0,2,1,3] [4] [2,0,3] (by decide) (by decide))

theorem c634 : Lost 26 [0,1,2,1,0,2,1,3,4,3,0,1] :=
  step5 (n := 25) [0,1,2,1,0,2,1,3,4,3] [0,1]
    (square_lost 25 [0,1,2,1,0,2,1,3,4,3] [0] [1] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 20 <= 25) c262)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 25) c594)))
    (square_lost 25 [0,1,2,1,0,2,1,3,4] [3] [0,1] (by decide) (by decide))
    (square_lost 25 [0,1,2,1,0,2,1] [3,4] [0,1] (by decide) (by decide))

theorem c635 : Lost 28 [0,1,2,1,0,2,1,3,4,3,2,0] :=
  step5 (n := 27) [0,1,2,1,0,2,1,3,4,3] [2,0]
    (lost_context [] [] (lost_map (table 0 2 3 4 1) (by decide) (lost_le (by decide : 24 <= 27) (lost_reverse c541))))
    (lost_context [0,1] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 27 <= 27) c568)))
    (square_lost 27 [0,1,2,1,0,2,1,3,4,3] [2] [0] (by decide) (by decide))
    (square_lost 27 [0,1,2,1,0,2,1,3,4] [3] [2,0] (by decide) (by decide))
    (square_lost 27 [0,1,2,1,0,2,1] [3,4] [2,0] (by decide) (by decide))

theorem c636 : Lost 28 [0,1,2,1,3,2,1,0,4,0,2,3] :=
  step5 (n := 27) [0,1,2,1,3,2,1,0,4,0] [2,3]
    (square_lost 27 [0,1,2,1,3,2,1,0,4] [0] [2,3] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 2 1 3 0 4) (by decide) (lost_le (by decide : 27 <= 27) c568)))
    (square_lost 27 [0,1,2,1,3,2,1,0,4,0] [2] [3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 2 0 4 1) (by decide) (lost_le (by decide : 24 <= 27) (lost_reverse c542))))
    (square_lost 27 [0,1,2,1,3,2,1] [0,4] [2,3] (by decide) (by decide))

theorem c637 : Lost 28 [0,1,2,1,3,2,1,4,0,4,2,3] :=
  step5 (n := 27) [0,1,2,1,3,2,1,4,0,4] [2,3]
    (square_lost 27 [0,1,2,1,3,2,1] [4,0] [2,3] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 2 1 3 4 0) (by decide) (lost_le (by decide : 27 <= 27) c568)))
    (square_lost 27 [0,1,2,1,3,2,1,4,0,4] [2] [3] (by decide) (by decide))
    (lost_context [] [3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 27) c591)))
    (square_lost 27 [0,1,2,1,3,2,1,4,0] [4] [2,3] (by decide) (by decide))

theorem c638 : Lost 28 [0,1,2,3,2,4,1,0,4,1,2,3] :=
  step5 (n := 27) [0,1] [2,3,2,4,1,0,4,1,2,3]
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 27 <= 27) c592)))
    (square_lost 27 [0] [1] [2,3,2,4,1,0,4,1,2,3] (by decide) (by decide))
    (square_lost 27 [0,1] [2] [3,2,4,1,0,4,1,2,3] (by decide) (by decide))
    (square_lost 27 [0,1] [3,2] [4,1,0,4,1,2,3] (by decide) (by decide))
    (lost_context [] [2,3] (lost_map (table 1 4 0 2 3) (by decide) (lost_le (by decide : 27 <= 27) (lost_reverse c568))))

theorem c639 : Lost 26 [0,1,0,2,3,2,0,4,2,0,2,3,1] :=
  step5 (n := 25) [0,1,0] [2,3,2,0,4,2,0,2,3,1]
    (square_lost 25 [0,1] [0] [2,3,2,0,4,2,0,2,3,1] (by decide) (by decide))
    (square_lost 25 [] [0,1] [2,3,2,0,4,2,0,2,3,1] (by decide) (by decide))
    (square_lost 25 [0,1,0] [2] [3,2,0,4,2,0,2,3,1] (by decide) (by decide))
    (square_lost 25 [0,1,0] [3,2] [0,4,2,0,2,3,1] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 4 2 3 0 1) (by decide) (lost_le (by decide : 25 <= 25) c574)))

theorem c640 : Lost 26 [0,1,0,2,3,2,1,4,2,1,2,3,0] :=
  step5 (n := 25) [0,1,0] [2,3,2,1,4,2,1,2,3,0]
    (square_lost 25 [0,1] [0] [2,3,2,1,4,2,1,2,3,0] (by decide) (by decide))
    (square_lost 25 [] [0,1] [2,3,2,1,4,2,1,2,3,0] (by decide) (by decide))
    (square_lost 25 [0,1,0] [2] [3,2,1,4,2,1,2,3,0] (by decide) (by decide))
    (square_lost 25 [0,1,0] [3,2] [1,4,2,1,2,3,0] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 4 2 3 1 0) (by decide) (lost_le (by decide : 25 <= 25) c574)))

theorem c641 : Lost 27 [0,1,2,0,1,0,3,2,4,3,2,3,0] :=
  step5 (n := 26) [0,1] [2,0,1,0,3,2,4,3,2,3,0]
    (lost_context [] [2,4,3,2,3,0] (lost_map (table 3 2 0 1 4) (by decide) (lost_le (by decide : 3 <= 26) (lost_reverse c11))))
    (square_lost 26 [0] [1] [2,0,1,0,3,2,4,3,2,3,0] (by decide) (by decide))
    (square_lost 26 [0,1] [2] [0,1,0,3,2,4,3,2,3,0] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 0 3 2 4 1) (by decide) (lost_le (by decide : 17 <= 26) (lost_reverse c195))))
    (lost_context [0] [] (lost_map (table 0 3 2 4 1) (by decide) (lost_le (by decide : 26 <= 26) (lost_reverse c596))))

theorem c642 : Lost 27 [0,1,0,2,0,1,2,0,2] :=
  step5 (n := 26) [] [0,1,0,2,0,1,2,0,2]
    (square_lost 26 [] [0] [1,0,2,0,1,2,0,2] (by decide) (by decide))
    (square_lost 26 [] [1,0] [2,0,1,2,0,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 26 <= 26) (lost_reverse c597))))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 26 <= 26) (lost_reverse c598))))
    (lost_context [] [] (lost_map (table 2 0 1 4 3) (by decide) (lost_le (by decide : 26 <= 26) (lost_reverse c598))))

theorem c643 : Lost 29 [0,1,0,2,0,1,2,0,3] :=
  step5 (n := 28) [0,1,0] [2,0,1,2,0,3]
    (square_lost 28 [0,1] [0] [2,0,1,2,0,3] (by decide) (by decide))
    (square_lost 28 [] [0,1] [2,0,1,2,0,3] (by decide) (by decide))
    (square_lost 28 [0,1,0] [2] [0,1,2,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 28 <= 28) c601)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 28 <= 28) c602)))

theorem c644 : Lost 29 [0,1,0,2,3,0,1,3,0] :=
  step5 (n := 28) [0,1,0] [2,3,0,1,3,0]
    (square_lost 28 [0,1] [0] [2,3,0,1,3,0] (by decide) (by decide))
    (square_lost 28 [] [0,1] [2,3,0,1,3,0] (by decide) (by decide))
    (square_lost 28 [0,1,0] [2] [3,0,1,3,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 28 <= 28) c603)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 28 <= 28) c604)))

theorem c645 : Lost 29 [0,1,2,0,1,3,1,0,2] :=
  step5 (n := 28) [0,1,2,0,1,3] [1,0,2]
    (lost_context [] [2] (lost_map (table 0 4 1 3 2) (by decide) (lost_le (by decide : 18 <= 28) (lost_reverse c68))))
    (square_lost 28 [0,1,2,0,1,3] [1] [0,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 28 <= 28) c608)))
    (square_lost 28 [0,1,2,0,1] [3] [1,0,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 28 <= 28) c609)))

theorem c646 : Lost 29 [0,1,2,1,3,0,1,3,4] :=
  step5 (n := 28) [0,1] [2,1,3,0,1,3,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 28 <= 28) c600)))
    (square_lost 28 [0] [1] [2,1,3,0,1,3,4] (by decide) (by decide))
    (square_lost 28 [0,1] [2] [1,3,0,1,3,4] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 4 1 3 0 2) (by decide) (lost_le (by decide : 17 <= 28) (lost_reverse c67))))
    (lost_context [] [] (lost_map (table 4 3 1 0 2) (by decide) (lost_le (by decide : 28 <= 28) (lost_reverse c613))))

theorem c647 : Lost 27 [0,1,0,2,0,1,2,1,0,2] :=
  step5 (n := 26) [0,1,0] [2,0,1,2,1,0,2]
    (square_lost 26 [0,1] [0] [2,0,1,2,1,0,2] (by decide) (by decide))
    (square_lost 26 [] [0,1] [2,0,1,2,1,0,2] (by decide) (by decide))
    (square_lost 26 [0,1,0] [2] [0,1,2,1,0,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 26 <= 26) c616)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 26 <= 26) c616)))

theorem c648 : Lost 27 [0,1,0,2,1,0,3,1,3,0] :=
  step5 (n := 26) [0,1,0,2] [1,0,3,1,3,0]
    (lost_context [] [1,3,0] (lost_map (table 3 2 0 1 4) (by decide) (lost_le (by decide : 3 <= 26) (lost_reverse c11))))
    (square_lost 26 [0,1,0,2] [1] [0,3,1,3,0] (by decide) (by decide))
    (square_lost 26 [0,1,0] [2] [1,0,3,1,3,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c617)))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 26 <= 26) c618)))

theorem c649 : Lost 29 [0,1,0,2,1,2,0,1,2,3] :=
  step5 (n := 28) [0,1,0,2] [1,2,0,1,2,3]
    (square_lost 28 [0,1,0] [2,0,1] [2,3] (by decide) (by decide))
    (square_lost 28 [0,1,0,2] [1] [2,0,1,2,3] (by decide) (by decide))
    (square_lost 28 [0,1,0] [2] [1,2,0,1,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 28 <= 28) c619)))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 27 <= 28) c555)))

theorem c650 : Lost 29 [0,1,0,2,1,3,0,1,3,2] :=
  step5 (n := 28) [0,1,0] [2,1,3,0,1,3,2]
    (square_lost 28 [0,1] [0] [2,1,3,0,1,3,2] (by decide) (by decide))
    (square_lost 28 [] [0,1] [2,1,3,0,1,3,2] (by decide) (by decide))
    (square_lost 28 [0,1,0] [2] [1,3,0,1,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 28 <= 28) c619)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 28 <= 28) c620)))

theorem c651 : Lost 29 [0,1,0,2,3,1,2,0,1,2] :=
  step5 (n := 28) [0,1,0,2] [3,1,2,0,1,2]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 27 <= 28) c546)))
    (lost_context [0] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 28 <= 28) (lost_reverse c605))))
    (square_lost 28 [0,1,0] [2] [3,1,2,0,1,2] (by decide) (by decide))
    (square_lost 28 [0,1,0,2] [3] [1,2,0,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 28 <= 28) c621)))

theorem c652 : Lost 27 [0,1,2,1,0,2,1,3,0,2] :=
  step5 (n := 26) [0,1,2,1,0,2,1,3] [0,2]
    (square_lost 26 [0,1,2,1,0,2,1,3] [0] [2] (by decide) (by decide))
    (lost_context [] [2] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 26) c545)))
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 26 <= 26) c599)))
    (square_lost 26 [0,1,2,1,0,2,1] [3] [0,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c622)))

theorem c653 : Lost 27 [0,1,2,1,3,2,1,0,3,2] :=
  step5 (n := 26) [0,1,2,1,3,2,1,0] [3,2]
    (square_lost 26 [0,1,2,1,3,2,1] [0] [3,2] (by decide) (by decide))
    (lost_context [] [2] (lost_map (table 3 1 0 2 4) (by decide) (lost_le (by decide : 26 <= 26) (lost_reverse c610))))
    (lost_context [0] [] (lost_map (table 1 2 3 0 4) (by decide) (lost_le (by decide : 26 <= 26) c599)))
    (square_lost 26 [0,1,2,1,3,2,1,0] [3] [2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c623)))

theorem c654 : Lost 27 [0,1,2,1,3,2,1,4,3,2] :=
  step5 (n := 26) [0,1,2,1,3,2,1,4] [3,2]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c624)))
    (lost_context [] [2] (lost_map (table 3 1 4 2 0) (by decide) (lost_le (by decide : 26 <= 26) (lost_reverse c611))))
    (lost_context [0] [] (lost_map (table 1 2 3 4 0) (by decide) (lost_le (by decide : 26 <= 26) c599)))
    (square_lost 26 [0,1,2,1,3,2,1,4] [3] [2] (by decide) (by decide))
    (square_lost 26 [0,1,2,1,3,2,1] [4] [3,2] (by decide) (by decide))

theorem c655 : Lost 29 [0,1,2,3,0,1,3,0,2,4] :=
  step5 (n := 28) [0,1] [2,3,0,1,3,0,2,4]
    (lost_context [] [4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 28 <= 28) c601)))
    (square_lost 28 [0] [1] [2,3,0,1,3,0,2,4] (by decide) (by decide))
    (square_lost 28 [0,1] [2] [3,0,1,3,0,2,4] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 3 2 0 4) (by decide) (lost_le (by decide : 28 <= 28) c612)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 28 <= 28) c626)))

theorem c656 : Lost 29 [0,1,2,3,1,2,0,4,2,3] :=
  step5 (n := 28) [0] [1,2,3,1,2,0,4,2,3]
    (square_lost 28 [] [0] [1,2,3,1,2,0,4,2,3] (by decide) (by decide))
    (square_lost 28 [0] [1] [2,3,1,2,0,4,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 25 <= 28) c575)))
    (square_lost 28 [0] [3,1,2] [0,4,2,3] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 28 <= 28) c613)))

theorem c657 : Lost 29 [0,1,2,3,1,2,4,0,3,1] :=
  step5 (n := 28) [0] [1,2,3,1,2,4,0,3,1]
    (square_lost 28 [] [0] [1,2,3,1,2,4,0,3,1] (by decide) (by decide))
    (square_lost 28 [0] [1] [2,3,1,2,4,0,3,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 26 <= 28) c624)))
    (square_lost 28 [0] [3,1,2] [4,0,3,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 3 0 4 2) (by decide) (lost_le (by decide : 28 <= 28) (lost_reverse c626))))

theorem c658 : Lost 27 [0,1,0,2,0,1,3,4,1,2,1] :=
  step5 (n := 26) [0,1,0,2,0,1] [3,4,1,2,1]
    (lost_context [] [1,2,1] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 2 <= 26) c5)))
    (square_lost 26 [0,1,0,2,0] [1] [3,4,1,2,1] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 2 4 3 0) (by decide) (lost_le (by decide : 26 <= 26) (lost_reverse c618))))
    (square_lost 26 [0,1,0,2,0,1] [3] [4,1,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 26 <= 26) c627)))

theorem c659 : Lost 27 [0,1,0,2,0,3,4,3,1,2,1] :=
  step5 (n := 26) [0,1,0,2,0] [3,4,3,1,2,1]
    (square_lost 26 [0,1,0,2] [0] [3,4,3,1,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c627)))
    (square_lost 26 [0,1] [0,2] [3,4,3,1,2,1] (by decide) (by decide))
    (square_lost 26 [0,1,0,2,0] [3] [4,3,1,2,1] (by decide) (by decide))
    (square_lost 26 [0,1,0,2,0] [4,3] [1,2,1] (by decide) (by decide))

theorem c660 : Lost 27 [0,1,0,2,3,1,0,4,1,4,2] :=
  step5 (n := 26) [0,1,0,2,3] [1,0,4,1,4,2]
    (lost_context [] [1,4,2] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 7 <= 26) c26)))
    (square_lost 26 [0,1,0,2,3] [1] [0,4,1,4,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 26) c583)))
    (square_lost 26 [0,1,0,2] [3] [1,0,4,1,4,2] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 2 4 1 0 3) (by decide) (lost_le (by decide : 26 <= 26) (lost_reverse c624))))

theorem c661 : Lost 27 [0,1,0,2,3,1,0,4,1,4,3] :=
  step5 (n := 26) [0,1,0,2,3] [1,0,4,1,4,3]
    (lost_context [] [1,4,3] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 7 <= 26) c26)))
    (square_lost 26 [0,1,0,2,3] [1] [0,4,1,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c629)))
    (square_lost 26 [0,1,0,2] [3] [1,0,4,1,4,3] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 4 1 0 2) (by decide) (lost_le (by decide : 26 <= 26) (lost_reverse c623))))

theorem c662 : Lost 29 [0,1,2,0,3,2,1,3,2,3,1] :=
  step5 (n := 28) [0,1,2] [0,3,2,1,3,2,3,1]
    (square_lost 28 [0,1,2] [0] [3,2,1,3,2,3,1] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 26 <= 28) c617)))
    (square_lost 28 [0,1] [2] [0,3,2,1,3,2,3,1] (by decide) (by decide))
    (lost_context [] [3,1] (lost_map (table 2 3 1 0 4) (by decide) (lost_le (by decide : 28 <= 28) (lost_reverse c606))))
    (lost_context [] [] (lost_map (table 1 3 2 0 4) (by decide) (lost_le (by decide : 28 <= 28) (lost_reverse c633))))

theorem c663 : Lost 27 [0,1,2,1,0,2,1,3,1,2,4] :=
  step5 (n := 26) [0,1,2,1,0,2,1,3,1] [2,4]
    (lost_context [] [2,4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 26) c545)))
    (square_lost 26 [0,1,2,1,0,2,1,3] [1] [2,4] (by decide) (by decide))
    (square_lost 26 [0,1,2,1,0,2,1,3,1] [2] [4] (by decide) (by decide))
    (square_lost 26 [0,1,2,1,0,2] [1,3] [2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 2 1 3 0) (by decide) (lost_le (by decide : 26 <= 26) (lost_reverse c630))))

theorem c664 : Lost 27 [0,1,2,1,0,2,1,3,1,4,2] :=
  step5 (n := 26) [0,1,2,1,0,2,1,3,1] [4,2]
    (lost_context [] [4,2] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 26) c545)))
    (square_lost 26 [0,1,2,1,0,2,1,3] [1] [4,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 4 1 3 0) (by decide) (lost_le (by decide : 26 <= 26) (lost_reverse c628))))
    (square_lost 26 [0,1,2,1,0,2] [1,3] [4,2] (by decide) (by decide))
    (square_lost 26 [0,1,2,1,0,2,1,3,1] [4] [2] (by decide) (by decide))

theorem c665 : Lost 27 [0,1,2,1,0,2,1,3,2,0,1] :=
  step5 (n := 26) [0,1,2,1,0,2,1,3] [2,0,1]
    (lost_context [] [1] (lost_map (table 0 2 3 1 4) (by decide) (lost_le (by decide : 26 <= 26) (lost_reverse c617))))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 22 <= 26) (lost_reverse c358))))
    (square_lost 26 [0,1,2,1,0,2,1,3] [2] [0,1] (by decide) (by decide))
    (square_lost 26 [0,1,2,1,0,2,1] [3] [2,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c632)))

theorem c666 : Lost 29 [0,1,2,1,0,2,1,3,2,0,4] :=
  step5 (n := 28) [0,1,2,1,0,2,1,3] [2,0,4]
    (lost_context [] [4] (lost_map (table 0 2 3 1 4) (by decide) (lost_le (by decide : 26 <= 28) (lost_reverse c617))))
    (lost_context [0,1] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 28 <= 28) c607)))
    (square_lost 28 [0,1,2,1,0,2,1,3] [2] [0,4] (by decide) (by decide))
    (square_lost 28 [0,1,2,1,0,2,1] [3] [2,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 0 2 3 1) (by decide) (lost_le (by decide : 28 <= 28) (lost_reverse c631))))

theorem c667 : Lost 29 [0,1,2,1,0,2,1,3,4,3,0] :=
  step5 (n := 28) [0,1,2,1,0,2,1,3,4,3] [0]
    (square_lost 28 [0,1,2,1,0,2,1,3,4,3] [0] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 28) c433)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 28 <= 28) c635)))
    (square_lost 28 [0,1,2,1,0,2,1,3,4] [3] [0] (by decide) (by decide))
    (square_lost 28 [0,1,2,1,0,2,1] [3,4] [0] (by decide) (by decide))

theorem c668 : Lost 27 [0,1,2,1,0,2,1,3,4,3,1] :=
  step5 (n := 26) [0,1,2,1,0,2,1,3,4,3] [1]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c634)))
    (square_lost 26 [0,1,2,1,0,2,1,3,4,3] [1] [] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 20 <= 26) c299)))
    (square_lost 26 [0,1,2,1,0,2,1,3,4] [3] [1] (by decide) (by decide))
    (square_lost 26 [0,1,2,1,0,2,1] [3,4] [1] (by decide) (by decide))

theorem c669 : Lost 29 [0,1,2,1,3,2,1,0,4,0,3] :=
  step5 (n := 28) [0,1,2,1,3,2,1,0,4,0] [3]
    (square_lost 28 [0,1,2,1,3,2,1,0,4] [0] [3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 23 <= 28) c434)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 28 <= 28) c636)))
    (square_lost 28 [0,1,2,1,3,2,1,0,4,0] [3] [] (by decide) (by decide))
    (square_lost 28 [0,1,2,1,3,2,1] [0,4] [3] (by decide) (by decide))

theorem c670 : Lost 29 [0,1,2,1,3,2,1,0,4,2,3] :=
  step5 (n := 28) [0,1,2,1,3,2,1,0,4] [2,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 28 <= 28) c636)))
    (lost_context [0,1] [] (lost_map (table 2 1 3 0 4) (by decide) (lost_le (by decide : 28 <= 28) c609)))
    (square_lost 28 [0,1,2,1,3,2,1,0,4] [2] [3] (by decide) (by decide))
    (lost_context [] [3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 28) c623)))
    (square_lost 28 [0,1,2,1,3,2,1,0] [4] [2,3] (by decide) (by decide))

theorem c671 : Lost 29 [0,1,2,1,3,2,1,4,0,2,3] :=
  step5 (n := 28) [0,1,2,1,3,2,1,4,0] [2,3]
    (square_lost 28 [0,1,2,1,3,2,1,4] [0] [2,3] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 2 1 3 4 0) (by decide) (lost_le (by decide : 28 <= 28) c609)))
    (square_lost 28 [0,1,2,1,3,2,1,4,0] [2] [3] (by decide) (by decide))
    (lost_context [] [3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 28) c624)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 28 <= 28) c637)))

theorem c672 : Lost 29 [0,1,2,1,3,2,1,4,0,4,3] :=
  step5 (n := 28) [0,1,2,1,3,2,1,4,0,4] [3]
    (square_lost 28 [0,1,2,1,3,2,1] [4,0] [3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 24 <= 28) c532)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 28 <= 28) c637)))
    (square_lost 28 [0,1,2,1,3,2,1,4,0,4] [3] [] (by decide) (by decide))
    (square_lost 28 [0,1,2,1,3,2,1,4,0] [4] [3] (by decide) (by decide))

theorem c673 : Lost 29 [0,1,2,1,3,4,0,3,4,1,2] :=
  step5 (n := 28) [0] [1,2,1,3,4,0,3,4,1,2]
    (square_lost 28 [] [0] [1,2,1,3,4,0,3,4,1,2] (by decide) (by decide))
    (square_lost 28 [0] [1] [2,1,3,4,0,3,4,1,2] (by decide) (by decide))
    (square_lost 28 [0] [2,1] [3,4,0,3,4,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 26 <= 28) c536)))
    (lost_context [] [] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 28 <= 28) c638)))

theorem c674 : Lost 29 [0,1,2,3,1,2,4,0,4,1,3] :=
  step5 (n := 28) [0] [1,2,3,1,2,4,0,4,1,3]
    (square_lost 28 [] [0] [1,2,3,1,2,4,0,4,1,3] (by decide) (by decide))
    (square_lost 28 [0] [1] [2,3,1,2,4,0,4,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 28 <= 28) c637)))
    (square_lost 28 [0] [3,1,2] [4,0,4,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 1 4 0 2) (by decide) (lost_le (by decide : 28 <= 28) (lost_reverse c638))))

theorem c675 : Lost 29 [0,1,2,3,4,1,0,4,1,3,2] :=
  step5 (n := 28) [0,1] [2,3,4,1,0,4,1,3,2]
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 28 <= 28) c626)))
    (square_lost 28 [0] [1] [2,3,4,1,0,4,1,3,2] (by decide) (by decide))
    (square_lost 28 [0,1] [2] [3,4,1,0,4,1,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 28 <= 28) c638)))
    (lost_context [] [3,2] (lost_map (table 1 4 0 3 2) (by decide) (lost_le (by decide : 28 <= 28) (lost_reverse c609))))

theorem c676 : Lost 27 [0,1,0,2,3,2,0,4,2,0,2,3] :=
  step5 (n := 26) [0,1,0] [2,3,2,0,4,2,0,2,3]
    (square_lost 26 [0,1] [0] [2,3,2,0,4,2,0,2,3] (by decide) (by decide))
    (square_lost 26 [] [0,1] [2,3,2,0,4,2,0,2,3] (by decide) (by decide))
    (square_lost 26 [0,1,0] [2] [3,2,0,4,2,0,2,3] (by decide) (by decide))
    (square_lost 26 [0,1,0] [3,2] [0,4,2,0,2,3] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 4 2 3 0 1) (by decide) (lost_le (by decide : 26 <= 26) c610)))

theorem c677 : Lost 29 [0,1,0,2,3,2,0,4,2,0,3,1] :=
  step5 (n := 28) [0,1,0] [2,3,2,0,4,2,0,3,1]
    (square_lost 28 [0,1] [0] [2,3,2,0,4,2,0,3,1] (by decide) (by decide))
    (square_lost 28 [] [0,1] [2,3,2,0,4,2,0,3,1] (by decide) (by decide))
    (square_lost 28 [0,1,0] [2] [3,2,0,4,2,0,3,1] (by decide) (by decide))
    (square_lost 28 [0,1,0] [3,2] [0,4,2,0,3,1] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 4 2 3 0 1) (by decide) (lost_le (by decide : 28 <= 28) c612)))

theorem c678 : Lost 27 [0,1,0,2,3,2,1,4,2,1,2,3] :=
  step5 (n := 26) [0,1,0] [2,3,2,1,4,2,1,2,3]
    (square_lost 26 [0,1] [0] [2,3,2,1,4,2,1,2,3] (by decide) (by decide))
    (square_lost 26 [] [0,1] [2,3,2,1,4,2,1,2,3] (by decide) (by decide))
    (square_lost 26 [0,1,0] [2] [3,2,1,4,2,1,2,3] (by decide) (by decide))
    (square_lost 26 [0,1,0] [3,2] [1,4,2,1,2,3] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 4 2 3 1 0) (by decide) (lost_le (by decide : 26 <= 26) c610)))

theorem c679 : Lost 29 [0,1,0,2,3,2,1,4,2,1,3,0] :=
  step5 (n := 28) [0,1,0] [2,3,2,1,4,2,1,3,0]
    (square_lost 28 [0,1] [0] [2,3,2,1,4,2,1,3,0] (by decide) (by decide))
    (square_lost 28 [] [0,1] [2,3,2,1,4,2,1,3,0] (by decide) (by decide))
    (square_lost 28 [0,1,0] [2] [3,2,1,4,2,1,3,0] (by decide) (by decide))
    (square_lost 28 [0,1,0] [3,2] [1,4,2,1,3,0] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 4 2 3 1 0) (by decide) (lost_le (by decide : 28 <= 28) c612)))

theorem c680 : Lost 28 [0,1,2,0,1,3,2,4,3,2,3,0] :=
  step5 (n := 27) [0,1,2,0,1] [3,2,4,3,2,3,0]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 27 <= 27) c641)))
    (square_lost 27 [0,1,2,0] [1] [3,2,4,3,2,3,0] (by decide) (by decide))
    (square_lost 27 [] [0,1,2] [3,2,4,3,2,3,0] (by decide) (by decide))
    (square_lost 27 [0,1,2,0,1] [3] [2,4,3,2,3,0] (by decide) (by decide))
    (square_lost 27 [0,1,2,0,1] [4,3,2] [3,0] (by decide) (by decide))

theorem c681 : Lost 27 [0,1,2,3,2,0,4,2,0,2,3,1] :=
  step5 (n := 26) [0,1] [2,3,2,0,4,2,0,2,3,1]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c639)))
    (square_lost 26 [0] [1] [2,3,2,0,4,2,0,2,3,1] (by decide) (by decide))
    (square_lost 26 [0,1] [2] [3,2,0,4,2,0,2,3,1] (by decide) (by decide))
    (square_lost 26 [0,1] [3,2] [0,4,2,0,2,3,1] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 4 2 3 0 1) (by decide) (lost_le (by decide : 25 <= 26) c574)))

theorem c682 : Lost 27 [0,1,2,3,2,1,4,2,1,2,3,0] :=
  step5 (n := 26) [0,1] [2,3,2,1,4,2,1,2,3,0]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 26 <= 26) c640)))
    (square_lost 26 [0] [1] [2,3,2,1,4,2,1,2,3,0] (by decide) (by decide))
    (square_lost 26 [0,1] [2] [3,2,1,4,2,1,2,3,0] (by decide) (by decide))
    (square_lost 26 [0,1] [3,2] [1,4,2,1,2,3,0] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 4 2 3 1 0) (by decide) (lost_le (by decide : 25 <= 26) c574)))

theorem c683 : Lost 27 [0,1,0,2,1,2,0,1,0,2,3,4,3] :=
  step5 (n := 26) [0,1,0,2,1,2,0,1,0,2] [3,4,3]
    (lost_context [] [3,4,3] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 26 <= 26) (lost_reverse c614))))
    (lost_context [] [3,4,3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 4 <= 26) c105)))
    (square_lost 26 [0,1,0,2,1,2,0,1,0] [2] [3,4,3] (by decide) (by decide))
    (square_lost 26 [0,1,0,2,1,2,0,1,0,2] [3] [4,3] (by decide) (by decide))
    (square_lost 26 [0,1,0,2,1,2,0,1,0,2] [4,3] [] (by decide) (by decide))

theorem c684 : Lost 29 [0,1,0,2,3,4,2,4,3,2,3,4,2] :=
  step5 (n := 28) [0,1,0] [2,3,4,2,4,3,2,3,4,2]
    (square_lost 28 [0,1] [0] [2,3,4,2,4,3,2,3,4,2] (by decide) (by decide))
    (square_lost 28 [] [0,1] [2,3,4,2,4,3,2,3,4,2] (by decide) (by decide))
    (square_lost 28 [0,1,0] [2] [3,4,2,4,3,2,3,4,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 1 <= 28) c74)))
    (lost_context [0] [4,2] (lost_map (table 3 2 4 0 1) (by decide) (lost_le (by decide : 28 <= 28) (lost_reverse c615))))

theorem c685 : Lost 29 [0,1,2,0,1,0,3,2,4,3,2,0,1] :=
  step5 (n := 28) [0,1] [2,0,1,0,3,2,4,3,2,0,1]
    (lost_context [] [2,4,3,2,0,1] (lost_map (table 3 2 0 1 4) (by decide) (lost_le (by decide : 3 <= 28) (lost_reverse c11))))
    (square_lost 28 [0] [1] [2,0,1,0,3,2,4,3,2,0,1] (by decide) (by decide))
    (square_lost 28 [0,1] [2] [0,1,0,3,2,4,3,2,0,1] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 3 2 0 4) (by decide) (lost_le (by decide : 20 <= 28) c219)))
    (lost_context [0,1] [] (lost_map (table 4 2 0 1 3) (by decide) (lost_le (by decide : 28 <= 28) c638)))

theorem c686 : Lost 30 [0,1,0,2,0,1,2,0] :=
  step5 (n := 29) [0,1,0] [2,0,1,2,0]
    (square_lost 29 [0,1] [0] [2,0,1,2,0] (by decide) (by decide))
    (square_lost 29 [] [0,1] [2,0,1,2,0] (by decide) (by decide))
    (square_lost 29 [0,1,0] [2] [0,1,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 29 <= 29) c644)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 29 <= 29) c644)))

theorem c687 : Lost 28 [0,1,0,2,1,0,3,2,1] :=
  step5 (n := 27) [] [0,1,0,2,1,0,3,2,1]
    (square_lost 27 [] [0] [1,0,2,1,0,3,2,1] (by decide) (by decide))
    (square_lost 27 [] [1,0] [2,1,0,3,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 27 <= 27) c652)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 27 <= 27) c653)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 27 <= 27) c654)))

theorem c688 : Lost 30 [0,1,0,2,1,2,0,1,2] :=
  step5 (n := 29) [0,1,0,2] [1,2,0,1,2]
    (square_lost 29 [0,1,0] [2,0,1] [2] (by decide) (by decide))
    (square_lost 29 [0,1,0,2] [1] [2,0,1,2] (by decide) (by decide))
    (square_lost 29 [0,1,0] [2] [1,2,0,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 29 <= 29) c651)))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 29 <= 29) c651)))

theorem c689 : Lost 30 [0,1,2,1,3,0,1,3,2] :=
  step5 (n := 29) [0,1] [2,1,3,0,1,3,2]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 29 <= 29) c650)))
    (square_lost 29 [0] [1] [2,1,3,0,1,3,2] (by decide) (by decide))
    (square_lost 29 [0,1] [2] [1,3,0,1,3,2] (by decide) (by decide))
    (lost_context [] [2] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 19 <= 29) c69)))
    (lost_context [] [] (lost_map (table 2 3 1 0 4) (by decide) (lost_le (by decide : 29 <= 29) (lost_reverse c656))))

theorem c690 : Lost 30 [0,1,2,3,0,1,3,0,4] :=
  step5 (n := 29) [0,1] [2,3,0,1,3,0,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 28 <= 29) c602)))
    (square_lost 29 [0] [1] [2,3,0,1,3,0,4] (by decide) (by decide))
    (square_lost 29 [0,1] [2] [3,0,1,3,0,4] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 3 2 0 4) (by decide) (lost_le (by decide : 29 <= 29) c646)))
    (lost_context [] [] (lost_map (table 4 0 3 1 2) (by decide) (lost_le (by decide : 29 <= 29) (lost_reverse c657))))

theorem c691 : Lost 28 [0,1,0,2,0,1,3,1,2,1] :=
  step5 (n := 27) [0,1,0,2,0,1] [3,1,2,1]
    (lost_context [] [1,2,1] (lost_map (table 3 2 0 1 4) (by decide) (lost_le (by decide : 3 <= 27) (lost_reverse c11))))
    (square_lost 27 [0,1,0,2,0] [1] [3,1,2,1] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 2 3 0 4) (by decide) (lost_le (by decide : 27 <= 27) (lost_reverse c648))))
    (square_lost 27 [0,1,0,2,0,1] [3] [1,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 27 <= 27) c658)))

theorem c692 : Lost 28 [0,1,0,2,0,3,4,1,2,1] :=
  step5 (n := 27) [0,1,0,2,0] [3,4,1,2,1]
    (square_lost 27 [0,1,0,2] [0] [3,4,1,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 27 <= 27) c658)))
    (square_lost 27 [0,1] [0,2] [3,4,1,2,1] (by decide) (by decide))
    (square_lost 27 [0,1,0,2,0] [3] [4,1,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 27 <= 27) c659)))

theorem c693 : Lost 28 [0,1,0,2,1,0,3,1,3,4] :=
  step5 (n := 27) [0,1,0,2] [1,0,3,1,3,4]
    (lost_context [] [1,3,4] (lost_map (table 3 2 0 1 4) (by decide) (lost_le (by decide : 3 <= 27) (lost_reverse c11))))
    (square_lost 27 [0,1,0,2] [1] [0,3,1,3,4] (by decide) (by decide))
    (square_lost 27 [0,1,0] [2] [1,0,3,1,3,4] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 4 3 1 0 2) (by decide) (lost_le (by decide : 27 <= 27) (lost_reverse c654))))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 27 <= 27) c661)))

theorem c694 : Lost 28 [0,1,0,2,1,3,4,2,1,2] :=
  step5 (n := 27) [] [0,1,0,2,1,3,4,2,1,2]
    (square_lost 27 [] [0] [1,0,2,1,3,4,2,1,2] (by decide) (by decide))
    (square_lost 27 [] [1,0] [2,1,3,4,2,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 1 4 3 0) (by decide) (lost_le (by decide : 26 <= 27) (lost_reverse c618))))
    (lost_context [] [] (lost_map (table 2 1 4 3 0) (by decide) (lost_le (by decide : 27 <= 27) (lost_reverse c661))))
    (lost_context [] [] (lost_map (table 2 1 4 3 0) (by decide) (lost_le (by decide : 27 <= 27) (lost_reverse c660))))

theorem c695 : Lost 28 [0,1,2,0,2,1,0,2,0,1] :=
  step5 (n := 27) [0,1,2] [0,2,1,0,2,0,1]
    (square_lost 27 [0,1,2] [0] [2,1,0,2,0,1] (by decide) (by decide))
    (square_lost 27 [0,1] [2,1,0] [2,0,1] (by decide) (by decide))
    (square_lost 27 [0,1] [2] [0,2,1,0,2,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 27 <= 27) (lost_reverse c665))))
    (lost_context [] [] (lost_map (table 1 0 2 4 3) (by decide) (lost_le (by decide : 27 <= 27) (lost_reverse c665))))

theorem c696 : Lost 30 [0,1,2,1,0,2,1,2,0,3] :=
  step5 (n := 29) [0,1,2,1,0,2,1] [2,0,3]
    (square_lost 29 [0,1] [2,1,0] [2,0,3] (by decide) (by decide))
    (square_lost 29 [0,1,2,1,0,2] [1] [2,0,3] (by decide) (by decide))
    (square_lost 29 [0,1,2,1,0,2,1] [2] [0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 0 2 1 4) (by decide) (lost_le (by decide : 29 <= 29) (lost_reverse c662))))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 29 <= 29) c666)))

theorem c697 : Lost 28 [0,1,2,1,0,2,1,3,1,4] :=
  step5 (n := 27) [0,1,2,1,0,2,1,3,1] [4]
    (lost_context [] [4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 27) c545)))
    (square_lost 27 [0,1,2,1,0,2,1,3] [1] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 27 <= 27) c663)))
    (square_lost 27 [0,1,2,1,0,2] [1,3] [4] (by decide) (by decide))
    (square_lost 27 [0,1,2,1,0,2,1,3,1] [4] [] (by decide) (by decide))

theorem c698 : Lost 30 [0,1,2,1,3,2,1,0,2,3] :=
  step5 (n := 29) [0,1,2,1,3,2,1,0] [2,3]
    (square_lost 29 [0,1,2,1,3,2,1] [0] [2,3] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 2 1 3 0 4) (by decide) (lost_le (by decide : 29 <= 29) c645)))
    (square_lost 29 [0,1,2,1,3,2,1,0] [2] [3] (by decide) (by decide))
    (lost_context [] [3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 27 <= 29) c653)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 29 <= 29) c670)))

theorem c699 : Lost 30 [0,1,2,1,3,2,1,0,4,3] :=
  step5 (n := 29) [0,1,2,1,3,2,1,0,4] [3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 29 <= 29) c669)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 29) c575)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 29 <= 29) c670)))
    (square_lost 29 [0,1,2,1,3,2,1,0,4] [3] [] (by decide) (by decide))
    (square_lost 29 [0,1,2,1,3,2,1,0] [4] [3] (by decide) (by decide))

theorem c700 : Lost 30 [0,1,2,1,3,2,1,4,0,3] :=
  step5 (n := 29) [0,1,2,1,3,2,1,4,0] [3]
    (square_lost 29 [0,1,2,1,3,2,1,4] [0] [3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 29) c576)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 29 <= 29) c671)))
    (square_lost 29 [0,1,2,1,3,2,1,4,0] [3] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 29 <= 29) c672)))

theorem c701 : Lost 30 [0,1,2,1,3,2,1,4,2,3] :=
  step5 (n := 29) [0,1,2,1,3,2,1,4] [2,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 29 <= 29) c671)))
    (lost_context [0,1] [] (lost_map (table 2 1 3 4 0) (by decide) (lost_le (by decide : 29 <= 29) c645)))
    (square_lost 29 [0,1,2,1,3,2,1,4] [2] [3] (by decide) (by decide))
    (lost_context [] [3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 27 <= 29) c654)))
    (square_lost 29 [0,1,2,1,3,2,1] [4] [2,3] (by decide) (by decide))

theorem c702 : Lost 30 [0,1,2,1,3,4,0,3,4,2] :=
  step5 (n := 29) [0] [1,2,1,3,4,0,3,4,2]
    (square_lost 29 [] [0] [1,2,1,3,4,0,3,4,2] (by decide) (by decide))
    (square_lost 29 [0] [1] [2,1,3,4,0,3,4,2] (by decide) (by decide))
    (square_lost 29 [0] [2,1] [3,4,0,3,4,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 4 3 0 1) (by decide) (lost_le (by decide : 27 <= 29) (lost_reverse c578))))
    (lost_context [] [] (lost_map (table 2 4 3 0 1) (by decide) (lost_le (by decide : 29 <= 29) (lost_reverse c674))))

theorem c703 : Lost 30 [0,1,2,3,1,0,3,1,2,4] :=
  step5 (n := 29) [0,1] [2,3,1,0,3,1,2,4]
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 29 <= 29) c655)))
    (square_lost 29 [0] [1] [2,3,1,0,3,1,2,4] (by decide) (by decide))
    (square_lost 29 [0,1] [2] [3,1,0,3,1,2,4] (by decide) (by decide))
    (lost_context [] [2,4] (lost_map (table 1 3 0 2 4) (by decide) (lost_le (by decide : 29 <= 29) (lost_reverse c645))))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 29 <= 29) c675)))

theorem c704 : Lost 30 [0,1,2,3,1,2,0,4,3,1] :=
  step5 (n := 29) [0] [1,2,3,1,2,0,4,3,1]
    (square_lost 29 [] [0] [1,2,3,1,2,0,4,3,1] (by decide) (by decide))
    (square_lost 29 [0] [1] [2,3,1,2,0,4,3,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 26 <= 29) c623)))
    (square_lost 29 [0] [3,1,2] [0,4,3,1] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 29 <= 29) c657)))

theorem c705 : Lost 30 [0,1,2,3,1,2,4,0,1,3] :=
  step5 (n := 29) [0] [1,2,3,1,2,4,0,1,3]
    (square_lost 29 [] [0] [1,2,3,1,2,4,0,1,3] (by decide) (by decide))
    (square_lost 29 [0] [1] [2,3,1,2,4,0,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 29 <= 29) c671)))
    (square_lost 29 [0] [3,1,2] [4,0,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 1 0 4 2) (by decide) (lost_le (by decide : 29 <= 29) (lost_reverse c675))))

theorem c706 : Lost 30 [0,1,2,3,4,0,3,4,2,1] :=
  step5 (n := 29) [0] [1,2,3,4,0,3,4,2,1]
    (square_lost 29 [] [0] [1,2,3,4,0,3,4,2,1] (by decide) (by decide))
    (square_lost 29 [0] [1] [2,3,4,0,3,4,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 29 <= 29) c673)))
    (lost_context [] [] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 27 <= 29) c579)))
    (lost_context [] [] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 29 <= 29) c675)))

theorem c707 : Lost 30 [0,1,0,2,3,0,4,3,0,2,1] :=
  step5 (n := 29) [0,1,0] [2,3,0,4,3,0,2,1]
    (square_lost 29 [0,1] [0] [2,3,0,4,3,0,2,1] (by decide) (by decide))
    (square_lost 29 [] [0,1] [2,3,0,4,3,0,2,1] (by decide) (by decide))
    (square_lost 29 [0,1,0] [2] [3,0,4,3,0,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 29 <= 29) c677)))
    (lost_context [0,1] [] (lost_map (table 0 4 2 3 1) (by decide) (lost_le (by decide : 29 <= 29) c655)))

theorem c708 : Lost 30 [0,1,0,2,3,1,4,3,1,3,0] :=
  step5 (n := 29) [0] [1,0,2,3,1,4,3,1,3,0]
    (square_lost 29 [] [0] [1,0,2,3,1,4,3,1,3,0] (by decide) (by decide))
    (square_lost 29 [0] [1] [0,2,3,1,4,3,1,3,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 28 <= 29) c680)))
    (lost_context [] [0] (lost_map (table 3 1 4 2 0) (by decide) (lost_le (by decide : 19 <= 29) (lost_reverse c233))))
    (lost_context [0] [] (lost_map (table 0 3 1 4 2) (by decide) (lost_le (by decide : 29 <= 29) (lost_reverse c671))))

theorem c709 : Lost 30 [0,1,0,2,3,2,0,4,2,0,1] :=
  step5 (n := 29) [0,1,0] [2,3,2,0,4,2,0,1]
    (square_lost 29 [0,1] [0] [2,3,2,0,4,2,0,1] (by decide) (by decide))
    (square_lost 29 [] [0,1] [2,3,2,0,4,2,0,1] (by decide) (by decide))
    (square_lost 29 [0,1,0] [2] [3,2,0,4,2,0,1] (by decide) (by decide))
    (square_lost 29 [0,1,0] [3,2] [0,4,2,0,1] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 4 2 3 0 1) (by decide) (lost_le (by decide : 29 <= 29) c646)))

theorem c710 : Lost 28 [0,1,2,1,0,2,1,3,4,3,2] :=
  step5 (n := 27) [0,1,2,1,0,2,1,3,4,3] [2]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 27) c589)))
    (lost_context [] [2] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 27 <= 27) c668)))
    (square_lost 27 [0,1,2,1,0,2,1,3,4,3] [2] [] (by decide) (by decide))
    (square_lost 27 [0,1,2,1,0,2,1,3,4] [3] [2] (by decide) (by decide))
    (square_lost 27 [0,1,2,1,0,2,1] [3,4] [2] (by decide) (by decide))

theorem c711 : Lost 30 [0,1,2,1,0,3,4,0,3,1,2] :=
  step5 (n := 29) [0] [1,2,1,0,3,4,0,3,1,2]
    (square_lost 29 [] [0] [1,2,1,0,3,4,0,3,1,2] (by decide) (by decide))
    (square_lost 29 [0] [1] [2,1,0,3,4,0,3,1,2] (by decide) (by decide))
    (square_lost 29 [0] [2,1] [0,3,4,0,3,1,2] (by decide) (by decide))
    (lost_context [] [2] (lost_map (table 1 3 0 4 2) (by decide) (lost_le (by decide : 23 <= 29) (lost_reverse c302))))
    (lost_context [0] [] (lost_map (table 4 1 2 0 3) (by decide) (lost_le (by decide : 29 <= 29) c673)))

theorem c712 : Lost 28 [0,1,2,1,3,2,1,0,1,2,4] :=
  step5 (n := 27) [0,1,2,1,3,2,1,0,1] [2,4]
    (square_lost 27 [0,1,2,1,3,2] [1,0] [2,4] (by decide) (by decide))
    (square_lost 27 [0,1,2,1,3,2,1,0] [1] [2,4] (by decide) (by decide))
    (square_lost 27 [0,1,2,1,3,2,1,0,1] [2] [4] (by decide) (by decide))
    (lost_context [] [2,4] (lost_map (table 3 1 0 2 4) (by decide) (lost_le (by decide : 26 <= 27) (lost_reverse c610))))
    (lost_context [] [] (lost_map (table 4 2 1 0 3) (by decide) (lost_le (by decide : 27 <= 27) (lost_reverse c678))))

theorem c713 : Lost 28 [0,1,2,1,3,2,1,0,1,4,2] :=
  step5 (n := 27) [0,1,2,1,3,2,1,0,1] [4,2]
    (square_lost 27 [0,1,2,1,3,2] [1,0] [4,2] (by decide) (by decide))
    (square_lost 27 [0,1,2,1,3,2,1,0] [1] [4,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 4 1 0 3) (by decide) (lost_le (by decide : 27 <= 27) (lost_reverse c676))))
    (lost_context [] [4,2] (lost_map (table 3 1 0 2 4) (by decide) (lost_le (by decide : 26 <= 27) (lost_reverse c610))))
    (square_lost 27 [0,1,2,1,3,2,1,0,1] [4] [2] (by decide) (by decide))

theorem c714 : Lost 28 [0,1,2,1,3,2,1,4,1,0,2] :=
  step5 (n := 27) [0] [1,2,1,3,2,1,4,1,0,2]
    (square_lost 27 [] [0] [1,2,1,3,2,1,4,1,0,2] (by decide) (by decide))
    (square_lost 27 [0] [1] [2,1,3,2,1,4,1,0,2] (by decide) (by decide))
    (square_lost 27 [0] [2,1] [3,2,1,4,1,0,2] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 1 2 4 0) (by decide) (lost_le (by decide : 27 <= 27) c664)))
    (lost_context [] [] (lost_map (table 2 0 1 4 3) (by decide) (lost_le (by decide : 27 <= 27) (lost_reverse c681))))

theorem c715 : Lost 28 [0,1,2,1,3,2,1,4,1,2,0] :=
  step5 (n := 27) [0] [1,2,1,3,2,1,4,1,2,0]
    (square_lost 27 [] [0] [1,2,1,3,2,1,4,1,2,0] (by decide) (by decide))
    (square_lost 27 [0] [1] [2,1,3,2,1,4,1,2,0] (by decide) (by decide))
    (square_lost 27 [0] [2,1] [3,2,1,4,1,2,0] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 1 2 4 0) (by decide) (lost_le (by decide : 27 <= 27) c663)))
    (lost_context [] [] (lost_map (table 0 2 1 4 3) (by decide) (lost_le (by decide : 27 <= 27) (lost_reverse c682))))

theorem c716 : Lost 28 [0,1,2,1,3,4,1,3,1,2,0] :=
  step5 (n := 27) [0] [1,2,1,3,4,1,3,1,2,0]
    (square_lost 27 [] [0] [1,2,1,3,4,1,3,1,2,0] (by decide) (by decide))
    (square_lost 27 [0] [1] [2,1,3,4,1,3,1,2,0] (by decide) (by decide))
    (square_lost 27 [0] [2,1] [3,4,1,3,1,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 27 <= 27) c682)))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 25 <= 27) c574)))

theorem c717 : Lost 30 [0,1,2,3,2,0,4,2,0,3,1] :=
  step5 (n := 29) [0,1] [2,3,2,0,4,2,0,3,1]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 29 <= 29) c677)))
    (square_lost 29 [0] [1] [2,3,2,0,4,2,0,3,1] (by decide) (by decide))
    (square_lost 29 [0,1] [2] [3,2,0,4,2,0,3,1] (by decide) (by decide))
    (square_lost 29 [0,1] [3,2] [0,4,2,0,3,1] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 4 2 3 0 1) (by decide) (lost_le (by decide : 28 <= 29) c612)))

theorem c718 : Lost 30 [0,1,2,3,2,1,4,2,1,3,0] :=
  step5 (n := 29) [0,1] [2,3,2,1,4,2,1,3,0]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 29 <= 29) c679)))
    (square_lost 29 [0] [1] [2,3,2,1,4,2,1,3,0] (by decide) (by decide))
    (square_lost 29 [0,1] [2] [3,2,1,4,2,1,3,0] (by decide) (by decide))
    (square_lost 29 [0,1] [3,2] [1,4,2,1,3,0] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 4 2 3 1 0) (by decide) (lost_le (by decide : 28 <= 29) c612)))

theorem c719 : Lost 28 [0,1,0,2,0,1,2,1,0,3,4,3] :=
  step5 (n := 27) [0,1,0,2,0,1,2,1,0] [3,4,3]
    (square_lost 27 [0,1,0,2,0,1,2,1] [0] [3,4,3] (by decide) (by decide))
    (lost_context [] [3,4,3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 25 <= 27) c544)))
    (lost_context [] [3,4,3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 27 <= 27) c647)))
    (square_lost 27 [0,1,0,2,0,1,2,1,0] [3] [4,3] (by decide) (by decide))
    (square_lost 27 [0,1,0,2,0,1,2,1,0] [4,3] [] (by decide) (by decide))

theorem c720 : Lost 28 [0,1,0,2,1,2,0,1,0,2,3,4] :=
  step5 (n := 27) [0,1,0,2,1,2,0,1,0,2] [3,4]
    (lost_context [] [3,4] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 26 <= 27) (lost_reverse c614))))
    (lost_context [] [3,4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 4 <= 27) c105)))
    (square_lost 27 [0,1,0,2,1,2,0,1,0] [2] [3,4] (by decide) (by decide))
    (square_lost 27 [0,1,0,2,1,2,0,1,0,2] [3] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 27 <= 27) c683)))

theorem c721 : Lost 28 [0,1,0,2,1,2,0,1,0,3,4,3] :=
  step5 (n := 27) [0,1,0,2,1,2,0,1,0] [3,4,3]
    (square_lost 27 [0,1,0,2,1,2,0,1] [0] [3,4,3] (by decide) (by decide))
    (square_lost 27 [0,1,0,2,1,2] [0,1] [3,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 27 <= 27) c683)))
    (square_lost 27 [0,1,0,2,1,2,0,1,0] [3] [4,3] (by decide) (by decide))
    (square_lost 27 [0,1,0,2,1,2,0,1,0] [4,3] [] (by decide) (by decide))

theorem c722 : Lost 30 [0,1,0,2,3,4,3,2,4,2,3,4] :=
  step5 (n := 29) [0,1,0] [2,3,4,3,2,4,2,3,4]
    (square_lost 29 [0,1] [0] [2,3,4,3,2,4,2,3,4] (by decide) (by decide))
    (square_lost 29 [] [0,1] [2,3,4,3,2,4,2,3,4] (by decide) (by decide))
    (square_lost 29 [0,1,0] [2] [3,4,3,2,4,2,3,4] (by decide) (by decide))
    (lost_context [0,1,0] [] (lost_map (table 3 2 4 0 1) (by decide) (lost_le (by decide : 27 <= 29) c647)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 29 <= 29) c684)))

theorem c723 : Lost 30 [0,1,2,0,1,3,2,4,3,2,0,1] :=
  step5 (n := 29) [0,1,2,0,1] [3,2,4,3,2,0,1]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 29 <= 29) c685)))
    (square_lost 29 [0,1,2,0] [1] [3,2,4,3,2,0,1] (by decide) (by decide))
    (square_lost 29 [] [0,1,2] [3,2,4,3,2,0,1] (by decide) (by decide))
    (square_lost 29 [0,1,2,0,1] [3] [2,4,3,2,0,1] (by decide) (by decide))
    (square_lost 29 [0,1,2,0,1] [4,3,2] [0,1] (by decide) (by decide))

theorem c724 : Lost 30 [0,1,2,0,2,1,0,1,2,0,3,4] :=
  step5 (n := 29) [0,1,2,0,2,1,0,1,2,0] [3,4]
    (square_lost 29 [0,1,2,0,2,1,0,1,2] [0] [3,4] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 28 <= 29) c615)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 2 <= 29) c83)))
    (square_lost 29 [0,1,2,0,2,1,0,1,2,0] [3] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 3 0 2 1) (by decide) (lost_le (by decide : 29 <= 29) (lost_reverse c684))))

theorem c725 : Lost 29 [0,1,0,2,0,3,1,2,1] :=
  step5 (n := 28) [0,1,0,2,0] [3,1,2,1]
    (square_lost 28 [0,1,0,2] [0] [3,1,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 28 <= 28) c691)))
    (square_lost 28 [0,1] [0,2] [3,1,2,1] (by decide) (by decide))
    (square_lost 28 [0,1,0,2,0] [3] [1,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 28 <= 28) c692)))

theorem c726 : Lost 29 [0,1,0,2,1,0,3,1,3] :=
  step5 (n := 28) [0,1,0,2] [1,0,3,1,3]
    (lost_context [] [1,3] (lost_map (table 3 2 0 1 4) (by decide) (lost_le (by decide : 3 <= 28) (lost_reverse c11))))
    (square_lost 28 [0,1,0,2] [1] [0,3,1,3] (by decide) (by decide))
    (square_lost 28 [0,1,0] [2] [1,0,3,1,3] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 1 0 2 4) (by decide) (lost_le (by decide : 28 <= 28) (lost_reverse c687))))
    (lost_context [] [] (lost_map (table 3 1 0 4 2) (by decide) (lost_le (by decide : 28 <= 28) (lost_reverse c694))))

theorem c727 : Lost 31 [0,1,2,1,0,2,1,2,0] :=
  step5 (n := 30) [] [0,1,2,1,0,2,1,2,0]
    (square_lost 30 [] [0] [1,2,1,0,2,1,2,0] (by decide) (by decide))
    (lost_context [] [0] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 27 <= 30) c642)))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 28 <= 30) c695)))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 30 <= 30) (lost_reverse c696))))
    (lost_context [] [] (lost_map (table 0 2 1 4 3) (by decide) (lost_le (by decide : 30 <= 30) (lost_reverse c696))))

theorem c728 : Lost 31 [0,1,2,1,0,2,1,2,3] :=
  step5 (n := 30) [0,1] [2,1,0,2,1,2,3]
    (square_lost 30 [0] [1,0,2] [1,2,3] (by decide) (by decide))
    (square_lost 30 [0] [1] [2,1,0,2,1,2,3] (by decide) (by decide))
    (square_lost 30 [0,1] [2] [1,0,2,1,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 2 1 0 4) (by decide) (lost_le (by decide : 30 <= 30) (lost_reverse c698))))
    (lost_context [] [] (lost_map (table 3 2 1 0 4) (by decide) (lost_le (by decide : 30 <= 30) (lost_reverse c701))))

theorem c729 : Lost 31 [0,1,2,1,3,2,1,0,3] :=
  step5 (n := 30) [0,1,2,1,3,2,1,0] [3]
    (square_lost 30 [0,1,2,1,3,2,1] [0] [3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 1 0 2 4) (by decide) (lost_le (by decide : 26 <= 30) (lost_reverse c610))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 30 <= 30) c698)))
    (square_lost 30 [0,1,2,1,3,2,1,0] [3] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 30 <= 30) c699)))

theorem c730 : Lost 31 [0,1,2,1,3,2,1,4,3] :=
  step5 (n := 30) [0,1,2,1,3,2,1,4] [3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 30 <= 30) c700)))
    (lost_context [] [] (lost_map (table 3 1 4 2 0) (by decide) (lost_le (by decide : 26 <= 30) (lost_reverse c611))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 30 <= 30) c701)))
    (square_lost 30 [0,1,2,1,3,2,1,4] [3] [] (by decide) (by decide))
    (square_lost 30 [0,1,2,1,3,2,1] [4] [3] (by decide) (by decide))

theorem c731 : Lost 31 [0,1,2,3,0,1,3,0,2] :=
  step5 (n := 30) [0,1] [2,3,0,1,3,0,2]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 28 <= 30) c601)))
    (square_lost 30 [0] [1] [2,3,0,1,3,0,2] (by decide) (by decide))
    (square_lost 30 [0,1] [2] [3,0,1,3,0,2] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 1 3 2 0 4) (by decide) (lost_le (by decide : 30 <= 30) c689)))
    (lost_context [] [] (lost_map (table 2 0 3 1 4) (by decide) (lost_le (by decide : 30 <= 30) (lost_reverse c704))))

theorem c732 : Lost 31 [0,1,2,3,0,2,3,1,4] :=
  step5 (n := 30) [0] [1,2,3,0,2,3,1,4]
    (square_lost 30 [] [0] [1,2,3,0,2,3,1,4] (by decide) (by decide))
    (square_lost 30 [0] [1] [2,3,0,2,3,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 28 <= 30) c612)))
    (lost_context [] [] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 30 <= 30) c703)))
    (lost_context [] [] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 30 <= 30) c706)))

theorem c733 : Lost 31 [0,1,2,3,1,0,3,1,4] :=
  step5 (n := 30) [0,1] [2,3,1,0,3,1,4]
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 30 <= 30) c690)))
    (square_lost 30 [0] [1] [2,3,1,0,3,1,4] (by decide) (by decide))
    (square_lost 30 [0,1] [2] [3,1,0,3,1,4] (by decide) (by decide))
    (lost_context [] [4] (lost_map (table 1 3 0 2 4) (by decide) (lost_le (by decide : 29 <= 30) (lost_reverse c645))))
    (lost_context [] [] (lost_map (table 4 1 3 0 2) (by decide) (lost_le (by decide : 30 <= 30) (lost_reverse c705))))

theorem c734 : Lost 31 [0,1,2,3,1,2,4,0,3] :=
  step5 (n := 30) [0] [1,2,3,1,2,4,0,3]
    (square_lost 30 [] [0] [1,2,3,1,2,4,0,3] (by decide) (by decide))
    (square_lost 30 [0] [1] [2,3,1,2,4,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 30 <= 30) c700)))
    (square_lost 30 [0] [3,1,2] [4,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 0 4 2 1) (by decide) (lost_le (by decide : 30 <= 30) (lost_reverse c706))))

theorem c735 : Lost 31 [0,1,0,2,0,3,2,0,4,1] :=
  step5 (n := 30) [0,1,0] [2,0,3,2,0,4,1]
    (square_lost 30 [0,1] [0] [2,0,3,2,0,4,1] (by decide) (by decide))
    (square_lost 30 [] [0,1] [2,0,3,2,0,4,1] (by decide) (by decide))
    (square_lost 30 [0,1,0] [2] [0,3,2,0,4,1] (by decide) (by decide))
    (square_lost 30 [0,1] [0,3,2] [0,4,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 30 <= 30) c707)))

theorem c736 : Lost 31 [0,1,0,2,3,0,4,3,0,1] :=
  step5 (n := 30) [0,1,0] [2,3,0,4,3,0,1]
    (square_lost 30 [0,1] [0] [2,3,0,4,3,0,1] (by decide) (by decide))
    (square_lost 30 [] [0,1] [2,3,0,4,3,0,1] (by decide) (by decide))
    (square_lost 30 [0,1,0] [2] [3,0,4,3,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 30 <= 30) c709)))
    (lost_context [0,1] [] (lost_map (table 0 4 2 3 1) (by decide) (lost_le (by decide : 30 <= 30) c690)))

theorem c737 : Lost 30 [0,1,0,2,3,4,2,3,2,4] :=
  step5 (n := 29) [] [0,1,0,2,3,4,2,3,2,4]
    (square_lost 29 [] [0] [1,0,2,3,4,2,3,2,4] (by decide) (by decide))
    (square_lost 29 [] [1,0] [2,3,4,2,3,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 2 3 0 1) (by decide) (lost_le (by decide : 27 <= 29) (lost_reverse c668))))
    (lost_context [] [] (lost_map (table 4 2 3 0 1) (by decide) (lost_le (by decide : 28 <= 29) (lost_reverse c710))))
    (lost_context [] [] (lost_map (table 4 2 3 0 1) (by decide) (lost_le (by decide : 29 <= 29) (lost_reverse c667))))

theorem c738 : Lost 31 [0,1,2,0,3,4,0,3,2,1] :=
  step5 (n := 30) [0] [1,2,0,3,4,0,3,2,1]
    (square_lost 30 [] [0] [1,2,0,3,4,0,3,2,1] (by decide) (by decide))
    (square_lost 30 [0] [1] [2,0,3,4,0,3,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 30 <= 30) c711)))
    (lost_context [] [] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 20 <= 30) c259)))
    (lost_context [0] [] (lost_map (table 4 1 2 0 3) (by decide) (lost_le (by decide : 30 <= 30) c706)))

theorem c739 : Lost 31 [0,1,2,1,0,3,1,0,2,4] :=
  step5 (n := 30) [0] [1,2,1,0,3,1,0,2,4]
    (square_lost 30 [] [0] [1,2,1,0,3,1,0,2,4] (by decide) (by decide))
    (square_lost 30 [0] [1] [2,1,0,3,1,0,2,4] (by decide) (by decide))
    (square_lost 30 [0] [2,1] [0,3,1,0,2,4] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 1 2 0 4) (by decide) (lost_le (by decide : 28 <= 30) c612)))
    (lost_context [] [] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 30 <= 30) c717)))

theorem c740 : Lost 31 [0,1,2,1,0,3,4,0,3,2] :=
  step5 (n := 30) [0] [1,2,1,0,3,4,0,3,2]
    (square_lost 30 [] [0] [1,2,1,0,3,4,0,3,2] (by decide) (by decide))
    (square_lost 30 [0] [1] [2,1,0,3,4,0,3,2] (by decide) (by decide))
    (square_lost 30 [0] [2,1] [0,3,4,0,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 3 0 4 1) (by decide) (lost_le (by decide : 22 <= 30) (lost_reverse c303))))
    (lost_context [0] [] (lost_map (table 4 1 2 0 3) (by decide) (lost_le (by decide : 30 <= 30) c702)))

theorem c741 : Lost 29 [0,1,2,1,3,2,1,0,1,4] :=
  step5 (n := 28) [0,1,2,1,3,2,1,0,1] [4]
    (square_lost 28 [0,1,2,1,3,2] [1,0] [4] (by decide) (by decide))
    (square_lost 28 [0,1,2,1,3,2,1,0] [1] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 28 <= 28) c712)))
    (lost_context [] [4] (lost_map (table 3 1 0 2 4) (by decide) (lost_le (by decide : 26 <= 28) (lost_reverse c610))))
    (square_lost 28 [0,1,2,1,3,2,1,0,1] [4] [] (by decide) (by decide))

theorem c742 : Lost 31 [0,1,2,1,3,2,1,0,2,4] :=
  step5 (n := 30) [0,1,2,1,3,2,1,0,2] [4]
    (lost_context [0] [] (lost_map (table 1 2 3 0 4) (by decide) (lost_le (by decide : 28 <= 30) c693)))
    (lost_context [0,1] [] (lost_map (table 4 2 1 0 3) (by decide) (lost_le (by decide : 17 <= 30) (lost_reverse c67))))
    (square_lost 30 [0,1,2,1,3,2,1,0] [2] [4] (by decide) (by decide))
    (lost_context [] [4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 30 <= 30) c698)))
    (square_lost 30 [0,1,2,1,3,2,1,0,2] [4] [] (by decide) (by decide))

theorem c743 : Lost 29 [0,1,2,1,3,2,1,4,1,0] :=
  step5 (n := 28) [0] [1,2,1,3,2,1,4,1,0]
    (square_lost 28 [] [0] [1,2,1,3,2,1,4,1,0] (by decide) (by decide))
    (square_lost 28 [0] [1] [2,1,3,2,1,4,1,0] (by decide) (by decide))
    (square_lost 28 [0] [2,1] [3,2,1,4,1,0] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 1 2 4 0) (by decide) (lost_le (by decide : 28 <= 28) c697)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 28 <= 28) (lost_reverse c716))))

theorem c744 : Lost 31 [0,1,2,1,3,2,1,4,2,0] :=
  step5 (n := 30) [0,1,2,1,3,2,1,4] [2,0]
    (lost_context [] [] (lost_map (table 0 2 4 1 3) (by decide) (lost_le (by decide : 30 <= 30) (lost_reverse c708))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 28 <= 30) c715)))
    (square_lost 30 [0,1,2,1,3,2,1,4] [2] [0] (by decide) (by decide))
    (lost_context [] [0] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 27 <= 30) c654)))
    (square_lost 30 [0,1,2,1,3,2,1] [4] [2,0] (by decide) (by decide))

theorem c745 : Lost 31 [0,1,2,1,3,4,1,3,2,0] :=
  step5 (n := 30) [0] [1,2,1,3,4,1,3,2,0]
    (square_lost 30 [] [0] [1,2,1,3,4,1,3,2,0] (by decide) (by decide))
    (square_lost 30 [0] [1] [2,1,3,4,1,3,2,0] (by decide) (by decide))
    (square_lost 30 [0] [2,1] [3,4,1,3,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 30 <= 30) c718)))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 28 <= 30) c612)))

theorem c746 : Lost 31 [0,1,2,3,1,2,0,4,1,3] :=
  step5 (n := 30) [0] [1,2,3,1,2,0,4,1,3]
    (square_lost 30 [] [0] [1,2,3,1,2,0,4,1,3] (by decide) (by decide))
    (square_lost 30 [0] [1] [2,3,1,2,0,4,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 29 <= 30) c670)))
    (square_lost 30 [0] [3,1,2] [0,4,1,3] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 30 <= 30) c705)))

theorem c747 : Lost 31 [0,1,2,3,1,2,4,2,0,1] :=
  step5 (n := 30) [0] [1,2,3,1,2,4,2,0,1]
    (square_lost 30 [] [0] [1,2,3,1,2,4,2,0,1] (by decide) (by decide))
    (square_lost 30 [0] [1] [2,3,1,2,4,2,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 28 <= 30) c714)))
    (square_lost 30 [0] [3,1,2] [4,2,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 4 3) (by decide) (lost_le (by decide : 30 <= 30) (lost_reverse c717))))

theorem c748 : Lost 31 [0,1,2,3,1,2,4,2,1,0] :=
  step5 (n := 30) [0] [1,2,3,1,2,4,2,1,0]
    (square_lost 30 [] [0] [1,2,3,1,2,4,2,1,0] (by decide) (by decide))
    (square_lost 30 [0] [1] [2,3,1,2,4,2,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 28 <= 30) c715)))
    (square_lost 30 [0] [3,1,2] [4,2,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 30 <= 30) (lost_reverse c718))))

theorem c749 : Lost 29 [0,1,0,2,0,1,2,1,3,4,3] :=
  step5 (n := 28) [0,1,0,2,0,1,2,1] [3,4,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 28 <= 28) c719)))
    (square_lost 28 [0,1,0,2,0,1,2] [1] [3,4,3] (by decide) (by decide))
    (square_lost 28 [0,1,0,2,0] [1,2] [3,4,3] (by decide) (by decide))
    (square_lost 28 [0,1,0,2,0,1,2,1] [3] [4,3] (by decide) (by decide))
    (square_lost 28 [0,1,0,2,0,1,2,1] [4,3] [] (by decide) (by decide))

theorem c750 : Lost 29 [0,1,0,2,1,2,0,1,0,2,3] :=
  step5 (n := 28) [0,1,0,2,1,2,0,1,0,2] [3]
    (lost_context [] [3] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 26 <= 28) (lost_reverse c614))))
    (lost_context [] [3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 4 <= 28) c105)))
    (square_lost 28 [0,1,0,2,1,2,0,1,0] [2] [3] (by decide) (by decide))
    (square_lost 28 [0,1,0,2,1,2,0,1,0,2] [3] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 28 <= 28) c720)))

theorem c751 : Lost 29 [0,1,0,2,1,2,0,1,0,3,4] :=
  step5 (n := 28) [0,1,0,2,1,2,0,1,0] [3,4]
    (square_lost 28 [0,1,0,2,1,2,0,1] [0] [3,4] (by decide) (by decide))
    (square_lost 28 [0,1,0,2,1,2] [0,1] [3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 28 <= 28) c720)))
    (square_lost 28 [0,1,0,2,1,2,0,1,0] [3] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 28 <= 28) c721)))

theorem c752 : Lost 29 [0,1,0,2,1,2,0,1,3,4,3] :=
  step5 (n := 28) [0,1,0,2,1,2,0,1] [3,4,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 28 <= 28) c721)))
    (square_lost 28 [0,1,0,2,1,2,0] [1] [3,4,3] (by decide) (by decide))
    (lost_context [] [3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 28 <= 28) c615)))
    (square_lost 28 [0,1,0,2,1,2,0,1] [3] [4,3] (by decide) (by decide))
    (square_lost 28 [0,1,0,2,1,2,0,1] [4,3] [] (by decide) (by decide))

theorem c753 : Lost 31 [0,1,0,2,3,1,4,3,1,0,2] :=
  step5 (n := 30) [0] [1,0,2,3,1,4,3,1,0,2]
    (square_lost 30 [] [0] [1,0,2,3,1,4,3,1,0,2] (by decide) (by decide))
    (square_lost 30 [0] [1] [0,2,3,1,4,3,1,0,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 30 <= 30) c723)))
    (lost_context [] [2] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 19 <= 30) c234)))
    (lost_context [0] [2] (lost_map (table 0 1 3 4 2) (by decide) (lost_le (by decide : 30 <= 30) (lost_reverse c705))))

theorem c754 : Lost 31 [0,1,0,2,3,2,4,3,4,2,3] :=
  step5 (n := 30) [0,1,0] [2,3,2,4,3,4,2,3]
    (square_lost 30 [0,1] [0] [2,3,2,4,3,4,2,3] (by decide) (by decide))
    (square_lost 30 [] [0,1] [2,3,2,4,3,4,2,3] (by decide) (by decide))
    (square_lost 30 [0,1,0] [2] [3,2,4,3,4,2,3] (by decide) (by decide))
    (square_lost 30 [0,1,0] [3,2] [4,3,4,2,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 30 <= 30) c722)))

theorem c755 : Lost 31 [0,1,2,0,2,1,0,1,2,0,3] :=
  step5 (n := 30) [0,1,2,0,2,1,0,1,2,0] [3]
    (square_lost 30 [0,1,2,0,2,1,0,1,2] [0] [3] (by decide) (by decide))
    (lost_context [0,1] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 29 <= 30) c649)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 3 <= 30) c95)))
    (square_lost 30 [0,1,2,0,2,1,0,1,2,0] [3] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 30 <= 30) c724)))

theorem c756 : Lost 31 [0,1,2,0,2,1,0,1,2,3,4] :=
  step5 (n := 30) [0,1,2,0,2,1,0,1,2] [3,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 30 <= 30) c724)))
    (lost_context [] [3,4] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 27 <= 30) (lost_reverse c647))))
    (square_lost 30 [0,1,2,0,2,1,0,1] [2] [3,4] (by decide) (by decide))
    (square_lost 30 [0,1,2,0,2,1,0,1,2] [3] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 3 2 1 0) (by decide) (lost_le (by decide : 30 <= 30) (lost_reverse c722))))

theorem c757 : Lost 31 [0,1,2,1,3,0,4,3,0,1,2] :=
  step5 (n := 30) [0] [1,2,1,3,0,4,3,0,1,2]
    (square_lost 30 [] [0] [1,2,1,3,0,4,3,0,1,2] (by decide) (by decide))
    (square_lost 30 [0] [1] [2,1,3,0,4,3,0,1,2] (by decide) (by decide))
    (square_lost 30 [0] [2,1] [3,0,4,3,0,1,2] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 1 2 0 4) (by decide) (lost_le (by decide : 30 <= 30) c711)))
    (lost_context [] [] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 27 <= 30) c592)))

theorem c758 : Lost 30 [0,1,0,2,0,1,2,1] :=
  step5 (n := 29) [0,1,0,2,0] [1,2,1]
    (square_lost 29 [0,1,0,2] [0] [1,2,1] (by decide) (by decide))
    (square_lost 29 [0,1,0,2,0] [1] [2,1] (by decide) (by decide))
    (square_lost 29 [0,1] [0,2] [1,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 29 <= 29) c725)))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 29 <= 29) c725)))

theorem c759 : Lost 32 [0,1,0,2,1,0,1,2] :=
  step5 (n := 31) [] [0,1,0,2,1,0,1,2]
    (square_lost 31 [] [0] [1,0,2,1,0,1,2] (by decide) (by decide))
    (square_lost 31 [] [1,0] [2,1,0,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 31 <= 31) c727)))
    (lost_context [] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 31 <= 31) (lost_reverse c728))))
    (lost_context [] [] (lost_map (table 2 1 0 4 3) (by decide) (lost_le (by decide : 31 <= 31) (lost_reverse c728))))

theorem c760 : Lost 32 [0,1,2,3,0,2,3,4] :=
  step5 (n := 31) [0] [1,2,3,0,2,3,4]
    (square_lost 31 [] [0] [1,2,3,0,2,3,4] (by decide) (by decide))
    (square_lost 31 [0] [1] [2,3,0,2,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 29 <= 31) c646)))
    (lost_context [] [] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 31 <= 31) c733)))
    (lost_context [] [] (lost_map (table 4 3 2 0 1) (by decide) (lost_le (by decide : 31 <= 31) (lost_reverse c734))))

theorem c761 : Lost 32 [0,1,0,2,0,3,2,0,1] :=
  step5 (n := 31) [0,1,0] [2,0,3,2,0,1]
    (square_lost 31 [0,1] [0] [2,0,3,2,0,1] (by decide) (by decide))
    (square_lost 31 [] [0,1] [2,0,3,2,0,1] (by decide) (by decide))
    (square_lost 31 [0,1,0] [2] [0,3,2,0,1] (by decide) (by decide))
    (square_lost 31 [0,1] [0,3,2] [0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 31 <= 31) c736)))

theorem c762 : Lost 32 [0,1,0,2,3,0,2,1,4] :=
  step5 (n := 31) [] [0,1,0,2,3,0,2,1,4]
    (square_lost 31 [] [0] [1,0,2,3,0,2,1,4] (by decide) (by decide))
    (square_lost 31 [] [1,0] [2,3,0,2,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 31 <= 31) c739)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 28 <= 31) c612)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 31 <= 31) c745)))

theorem c763 : Lost 32 [0,1,2,0,3,4,0,3,1] :=
  step5 (n := 31) [0] [1,2,0,3,4,0,3,1]
    (square_lost 31 [] [0] [1,2,0,3,4,0,3,1] (by decide) (by decide))
    (square_lost 31 [0] [1] [2,0,3,4,0,3,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 31 <= 31) c740)))
    (lost_context [] [] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 20 <= 31) c297)))
    (lost_context [0] [] (lost_map (table 1 3 0 4 2) (by decide) (lost_le (by decide : 31 <= 31) (lost_reverse c734))))

theorem c764 : Lost 32 [0,1,2,1,0,2,1,3,4] :=
  step5 (n := 31) [0,1] [2,1,0,2,1,3,4]
    (square_lost 31 [0] [1,0,2] [1,3,4] (by decide) (by decide))
    (square_lost 31 [0] [1] [2,1,0,2,1,3,4] (by decide) (by decide))
    (square_lost 31 [0,1] [2] [1,0,2,1,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 30 <= 31) c703)))
    (lost_context [] [4] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 31 <= 31) c733)))

theorem c765 : Lost 32 [0,1,2,1,0,3,1,0,4] :=
  step5 (n := 31) [0] [1,2,1,0,3,1,0,4]
    (square_lost 31 [] [0] [1,2,1,0,3,1,0,4] (by decide) (by decide))
    (square_lost 31 [0] [1] [2,1,0,3,1,0,4] (by decide) (by decide))
    (square_lost 31 [0] [2,1] [0,3,1,0,4] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 1 2 0 4) (by decide) (lost_le (by decide : 29 <= 31) c646)))
    (lost_context [] [] (lost_map (table 4 0 1 3 2) (by decide) (lost_le (by decide : 31 <= 31) (lost_reverse c747))))

theorem c766 : Lost 32 [0,1,2,1,3,2,1,0,4] :=
  step5 (n := 31) [0,1,2,1,3,2,1,0] [4]
    (square_lost 31 [0,1,2,1,3,2,1] [0] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 29 <= 31) c741)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 31 <= 31) c742)))
    (lost_context [] [4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 31 <= 31) c729)))
    (square_lost 31 [0,1,2,1,3,2,1,0] [4] [] (by decide) (by decide))

theorem c767 : Lost 32 [0,1,2,1,3,2,1,2,0] :=
  step5 (n := 31) [0,1] [2,1,3,2,1,2,0]
    (lost_context [] [0] (lost_map (table 2 1 3 0 4) (by decide) (lost_le (by decide : 29 <= 31) (lost_reverse c726))))
    (square_lost 31 [0] [1] [2,1,3,2,1,2,0] (by decide) (by decide))
    (square_lost 31 [0,1] [2] [1,3,2,1,2,0] (by decide) (by decide))
    (square_lost 31 [0] [1,3,2] [1,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 31 <= 31) (lost_reverse c744))))

theorem c768 : Lost 32 [0,1,2,1,3,2,1,2,4] :=
  step5 (n := 31) [0,1] [2,1,3,2,1,2,4]
    (lost_context [] [4] (lost_map (table 2 1 3 0 4) (by decide) (lost_le (by decide : 29 <= 31) (lost_reverse c726))))
    (square_lost 31 [0] [1] [2,1,3,2,1,2,4] (by decide) (by decide))
    (square_lost 31 [0,1] [2] [1,3,2,1,2,4] (by decide) (by decide))
    (square_lost 31 [0] [1,3,2] [1,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 2 1 3 0) (by decide) (lost_le (by decide : 31 <= 31) (lost_reverse c742))))

theorem c769 : Lost 32 [0,1,2,1,3,2,1,4,0] :=
  step5 (n := 31) [0,1,2,1,3,2,1,4] [0]
    (square_lost 31 [0,1,2,1,3,2,1,4] [0] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 29 <= 31) c743)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 31 <= 31) c744)))
    (lost_context [] [0] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 31 <= 31) c730)))
    (square_lost 31 [0,1,2,1,3,2,1] [4] [0] (by decide) (by decide))

theorem c770 : Lost 32 [0,1,2,1,3,4,1,3,0] :=
  step5 (n := 31) [0] [1,2,1,3,4,1,3,0]
    (square_lost 31 [] [0] [1,2,1,3,4,1,3,0] (by decide) (by decide))
    (square_lost 31 [0] [1] [2,1,3,4,1,3,0] (by decide) (by decide))
    (square_lost 31 [0] [2,1] [3,4,1,3,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 3 1 4 2) (by decide) (lost_le (by decide : 31 <= 31) (lost_reverse c748))))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 29 <= 31) c646)))

theorem c771 : Lost 32 [0,1,2,3,1,0,3,1,2] :=
  step5 (n := 31) [0,1] [2,3,1,0,3,1,2]
    (lost_context [0] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 31 <= 31) c731)))
    (square_lost 31 [0] [1] [2,3,1,0,3,1,2] (by decide) (by decide))
    (square_lost 31 [0,1] [2] [3,1,0,3,1,2] (by decide) (by decide))
    (lost_context [] [2] (lost_map (table 1 3 0 2 4) (by decide) (lost_le (by decide : 29 <= 31) (lost_reverse c645))))
    (lost_context [] [] (lost_map (table 2 1 3 0 4) (by decide) (lost_le (by decide : 31 <= 31) (lost_reverse c746))))

theorem c772 : Lost 32 [0,1,2,3,1,2,0,4,3] :=
  step5 (n := 31) [0] [1,2,3,1,2,0,4,3]
    (square_lost 31 [] [0] [1,2,3,1,2,0,4,3] (by decide) (by decide))
    (square_lost 31 [0] [1] [2,3,1,2,0,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 30 <= 31) c699)))
    (square_lost 31 [0] [3,1,2] [0,4,3] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 31 <= 31) c734)))

theorem c773 : Lost 30 [0,1,0,2,0,1,2,3,4,3] :=
  step5 (n := 29) [0,1,0,2,0,1,2] [3,4,3]
    (lost_context [] [4,3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 29 <= 29) c643)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 29 <= 29) c749)))
    (square_lost 29 [0,1,0,2,0,1] [2] [3,4,3] (by decide) (by decide))
    (square_lost 29 [0,1,0,2,0,1,2] [3] [4,3] (by decide) (by decide))
    (square_lost 29 [0,1,0,2,0,1,2] [4,3] [] (by decide) (by decide))

theorem c774 : Lost 30 [0,1,0,2,1,2,0,1,0,3] :=
  step5 (n := 29) [0,1,0,2,1,2,0,1,0] [3]
    (square_lost 29 [0,1,0,2,1,2,0,1] [0] [3] (by decide) (by decide))
    (square_lost 29 [0,1,0,2,1,2] [0,1] [3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 29 <= 29) c750)))
    (square_lost 29 [0,1,0,2,1,2,0,1,0] [3] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 29 <= 29) c751)))

theorem c775 : Lost 30 [0,1,0,2,1,2,0,1,3,4] :=
  step5 (n := 29) [0,1,0,2,1,2,0,1] [3,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 29 <= 29) c751)))
    (square_lost 29 [0,1,0,2,1,2,0] [1] [3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 28 <= 29) c615)))
    (square_lost 29 [0,1,0,2,1,2,0,1] [3] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 29 <= 29) c752)))

theorem c776 : Lost 32 [0,1,0,2,3,4,2,3,0,1] :=
  step5 (n := 31) [] [0,1,0,2,3,4,2,3,0,1]
    (square_lost 31 [] [0] [1,0,2,3,4,2,3,0,1] (by decide) (by decide))
    (square_lost 31 [] [1,0] [2,3,4,2,3,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 30 <= 31) c711)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 31 <= 31) c757)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 29 <= 31) c673)))

theorem c777 : Lost 32 [0,1,0,2,3,4,2,4,3,2] :=
  step5 (n := 31) [0,1,0] [2,3,4,2,4,3,2]
    (square_lost 31 [0,1] [0] [2,3,4,2,4,3,2] (by decide) (by decide))
    (square_lost 31 [] [0,1] [2,3,4,2,4,3,2] (by decide) (by decide))
    (square_lost 31 [0,1,0] [2] [3,4,2,4,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 31 <= 31) c754)))
    (lost_context [] [2] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 30 <= 31) c737)))

theorem c778 : Lost 32 [0,1,2,0,2,1,0,1,2,0] :=
  step5 (n := 31) [] [0,1,2,0,2,1,0,1,2,0]
    (square_lost 31 [] [0] [1,2,0,2,1,0,1,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 4 <= 31) c105)))
    (lost_context [] [2,0] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 30 <= 31) (lost_reverse c688))))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 31 <= 31) (lost_reverse c755))))
    (lost_context [] [] (lost_map (table 0 2 1 4 3) (by decide) (lost_le (by decide : 31 <= 31) (lost_reverse c755))))

theorem c779 : Lost 32 [0,1,2,0,2,1,0,1,2,3] :=
  step5 (n := 31) [0,1,2,0,2,1,0,1,2] [3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 31 <= 31) c755)))
    (lost_context [] [3] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 27 <= 31) (lost_reverse c647))))
    (square_lost 31 [0,1,2,0,2,1,0,1] [2] [3] (by decide) (by decide))
    (square_lost 31 [0,1,2,0,2,1,0,1,2] [3] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 31 <= 31) c756)))

theorem c780 : Lost 32 [0,1,2,0,2,1,0,1,3,4] :=
  step5 (n := 31) [0,1,2,0,2,1,0,1] [3,4]
    (square_lost 31 [0,1,2,0,2] [1,0] [3,4] (by decide) (by decide))
    (square_lost 31 [0,1,2,0,2,1,0] [1] [3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 31 <= 31) c756)))
    (square_lost 31 [0,1,2,0,2,1,0,1] [3] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 3 1 0 2) (by decide) (lost_le (by decide : 31 <= 31) (lost_reverse c754))))

theorem c781 : Lost 32 [0,1,2,1,3,0,4,3,0,2] :=
  step5 (n := 31) [0] [1,2,1,3,0,4,3,0,2]
    (square_lost 31 [] [0] [1,2,1,3,0,4,3,0,2] (by decide) (by decide))
    (square_lost 31 [0] [1] [2,1,3,0,4,3,0,2] (by decide) (by decide))
    (square_lost 31 [0] [2,1] [3,0,4,3,0,2] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 1 2 0 4) (by decide) (lost_le (by decide : 31 <= 31) c740)))
    (lost_context [] [] (lost_map (table 2 0 3 4 1) (by decide) (lost_le (by decide : 28 <= 31) (lost_reverse c625))))

theorem c782 : Lost 32 [0,1,2,3,0,4,3,0,2,1] :=
  step5 (n := 31) [0] [1,2,3,0,4,3,0,2,1]
    (square_lost 31 [] [0] [1,2,3,0,4,3,0,2,1] (by decide) (by decide))
    (square_lost 31 [0] [1] [2,3,0,4,3,0,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 31 <= 31) c757)))
    (lost_context [0] [] (lost_map (table 3 1 2 0 4) (by decide) (lost_le (by decide : 31 <= 31) c738)))
    (lost_context [] [] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 28 <= 31) c626)))

theorem c783 : Lost 32 [0,1,2,3,1,2,0,2,1,4] :=
  step5 (n := 31) [0] [1,2,3,1,2,0,2,1,4]
    (square_lost 31 [] [0] [1,2,3,1,2,0,2,1,4] (by decide) (by decide))
    (square_lost 31 [0] [1] [2,3,1,2,0,2,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 28 <= 31) c712)))
    (square_lost 31 [0] [3,1,2] [0,2,1,4] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 31 <= 31) c748)))

theorem c784 : Lost 32 [0,1,2,3,1,2,0,2,4,1] :=
  step5 (n := 31) [0] [1,2,3,1,2,0,2,4,1]
    (square_lost 31 [] [0] [1,2,3,1,2,0,2,4,1] (by decide) (by decide))
    (square_lost 31 [0] [1] [2,3,1,2,0,2,4,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 28 <= 31) c713)))
    (square_lost 31 [0] [3,1,2] [0,2,4,1] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 31 <= 31) c747)))

theorem c785 : Lost 32 [0,1,2,3,1,4,3,1,0,2] :=
  step5 (n := 31) [0,1] [2,3,1,4,3,1,0,2]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 31 <= 31) c753)))
    (square_lost 31 [0] [1] [2,3,1,4,3,1,0,2] (by decide) (by decide))
    (square_lost 31 [0,1] [2] [3,1,4,3,1,0,2] (by decide) (by decide))
    (lost_context [] [2] (lost_map (table 0 1 3 4 2) (by decide) (lost_le (by decide : 31 <= 31) (lost_reverse c748))))
    (lost_context [0] [2] (lost_map (table 1 4 2 3 0) (by decide) (lost_le (by decide : 30 <= 31) c690)))

theorem c786 : Lost 33 [0,1,0,2,1,0,1,3] :=
  step5 (n := 32) [] [0,1,0,2,1,0,1,3]
    (square_lost 32 [] [0] [1,0,2,1,0,1,3] (by decide) (by decide))
    (square_lost 32 [] [1,0] [2,1,0,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 31 <= 32) c728)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 32 <= 32) c767)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 32 <= 32) c768)))

theorem c787 : Lost 33 [0,1,0,2,1,0,3,4] :=
  step5 (n := 32) [] [0,1,0,2,1,0,3,4]
    (square_lost 32 [] [0] [1,0,2,1,0,3,4] (by decide) (by decide))
    (square_lost 32 [] [1,0] [2,1,0,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 32 <= 32) c764)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 32 <= 32) c766)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 32 <= 32) c769)))

theorem c788 : Lost 33 [0,1,0,2,3,0,2,4] :=
  step5 (n := 32) [] [0,1,0,2,3,0,2,4]
    (square_lost 32 [] [0] [1,0,2,3,0,2,4] (by decide) (by decide))
    (square_lost 32 [] [1,0] [2,3,0,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 32 <= 32) c765)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 29 <= 32) c646)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 32 <= 32) c770)))

theorem c789 : Lost 33 [0,1,2,1,0,2,1,3] :=
  step5 (n := 32) [0,1] [2,1,0,2,1,3]
    (square_lost 32 [0] [1,0,2] [1,3] (by decide) (by decide))
    (square_lost 32 [0] [1] [2,1,0,2,1,3] (by decide) (by decide))
    (square_lost 32 [0,1] [2] [1,0,2,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 32 <= 32) c771)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 31 <= 32) c733)))

theorem c790 : Lost 33 [0,1,2,1,3,2,1,0] :=
  step5 (n := 32) [0,1,2,1,3,2,1] [0]
    (square_lost 32 [0,1,2,1,3,2,1] [0] [] (by decide) (by decide))
    (square_lost 32 [0,1,2,1,3,2] [1] [0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 32 <= 32) c767)))
    (square_lost 32 [0,1] [2,1,3] [0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 32 <= 32) c769)))

theorem c791 : Lost 33 [0,1,2,1,3,2,1,4] :=
  step5 (n := 32) [0,1,2,1,3,2,1] [4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 32 <= 32) c766)))
    (square_lost 32 [0,1,2,1,3,2] [1] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 32 <= 32) c768)))
    (square_lost 32 [0,1] [2,1,3] [4] (by decide) (by decide))
    (square_lost 32 [0,1,2,1,3,2,1] [4] [] (by decide) (by decide))

theorem c792 : Lost 33 [0,1,2,3,0,2,3,1] :=
  step5 (n := 32) [0] [1,2,3,0,2,3,1]
    (square_lost 32 [] [0] [1,2,3,0,2,3,1] (by decide) (by decide))
    (square_lost 32 [0] [1] [2,3,0,2,3,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 30 <= 32) c689)))
    (lost_context [] [] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 32 <= 32) c771)))
    (lost_context [] [] (lost_map (table 1 3 2 0 4) (by decide) (lost_le (by decide : 32 <= 32) (lost_reverse c772))))

theorem c793 : Lost 31 [0,1,0,2,0,1,2,3,4] :=
  step5 (n := 30) [0,1,0,2,0,1,2] [3,4]
    (lost_context [] [4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 29 <= 30) c643)))
    (lost_context [] [3,4] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 30 <= 30) c758)))
    (square_lost 30 [0,1,0,2,0,1] [2] [3,4] (by decide) (by decide))
    (square_lost 30 [0,1,0,2,0,1,2] [3] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 30 <= 30) c773)))

theorem c794 : Lost 31 [0,1,0,2,0,1,3,4,3] :=
  step5 (n := 30) [0,1,0,2,0,1] [3,4,3]
    (lost_context [] [] (lost_map (table 3 4 2 0 1) (by decide) (lost_le (by decide : 1 <= 30) (lost_reverse c0))))
    (square_lost 30 [0,1,0,2,0] [1] [3,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 30 <= 30) c773)))
    (square_lost 30 [0,1,0,2,0,1] [3] [4,3] (by decide) (by decide))
    (square_lost 30 [0,1,0,2,0,1] [4,3] [] (by decide) (by decide))

theorem c795 : Lost 31 [0,1,0,2,1,2,0,1,3] :=
  step5 (n := 30) [0,1,0,2,1,2,0,1] [3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 30 <= 30) c774)))
    (square_lost 30 [0,1,0,2,1,2,0] [1] [3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 29 <= 30) c649)))
    (square_lost 30 [0,1,0,2,1,2,0,1] [3] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 30 <= 30) c775)))

theorem c796 : Lost 33 [0,1,2,0,2,1,0,1,2] :=
  step5 (n := 32) [0,1,2,0,2,1,0,1,2] []
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 32 <= 32) c778)))
    (lost_context [] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 27 <= 32) (lost_reverse c647))))
    (square_lost 32 [0,1,2,0,2,1,0,1] [2] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 32 <= 32) c779)))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 32 <= 32) c779)))

theorem c797 : Lost 33 [0,1,2,0,2,1,0,1,3] :=
  step5 (n := 32) [0,1,2,0,2,1,0,1] [3]
    (square_lost 32 [0,1,2,0,2] [1,0] [3] (by decide) (by decide))
    (square_lost 32 [0,1,2,0,2,1,0] [1] [3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 32 <= 32) c779)))
    (square_lost 32 [0,1,2,0,2,1,0,1] [3] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 32 <= 32) c780)))

theorem c798 : Lost 33 [0,1,2,0,2,1,0,3,4] :=
  step5 (n := 32) [0,1,2,0,2,1,0] [3,4]
    (square_lost 32 [0,1,2,0,2,1] [0] [3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 32 <= 32) c780)))
    (lost_context [0] [] (lost_map (table 1 2 0 3 4) (by decide) (lost_le (by decide : 32 <= 32) c764)))
    (square_lost 32 [0,1,2,0,2,1,0] [3] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 3 0 1 2) (by decide) (lost_le (by decide : 32 <= 32) (lost_reverse c777))))

theorem c799 : Lost 33 [0,1,2,0,3,2,0,1,4] :=
  step5 (n := 32) [0] [1,2,0,3,2,0,1,4]
    (square_lost 32 [] [0] [1,2,0,3,2,0,1,4] (by decide) (by decide))
    (square_lost 32 [0] [1] [2,0,3,2,0,1,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 31 <= 32) c739)))
    (lost_context [] [] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 29 <= 32) c655)))
    (lost_context [] [] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 32 <= 32) c782)))

theorem c800 : Lost 33 [0,1,2,0,3,2,0,4,1] :=
  step5 (n := 32) [0,1] [2,0,3,2,0,4,1]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 31 <= 32) c735)))
    (square_lost 32 [0] [1] [2,0,3,2,0,4,1] (by decide) (by decide))
    (square_lost 32 [0,1] [2] [0,3,2,0,4,1] (by decide) (by decide))
    (square_lost 32 [0,1] [3,2,0] [4,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 32 <= 32) c782)))

theorem c801 : Lost 33 [0,1,2,1,0,3,1,0,2] :=
  step5 (n := 32) [0] [1,2,1,0,3,1,0,2]
    (square_lost 32 [] [0] [1,2,1,0,3,1,0,2] (by decide) (by decide))
    (square_lost 32 [0] [1] [2,1,0,3,1,0,2] (by decide) (by decide))
    (square_lost 32 [0] [2,1] [0,3,1,0,2] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 3 1 2 0 4) (by decide) (lost_le (by decide : 30 <= 32) c689)))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 32 <= 32) (lost_reverse c784))))

theorem c802 : Lost 33 [0,1,2,1,3,4,1,3,2] :=
  step5 (n := 32) [0] [1,2,1,3,4,1,3,2]
    (square_lost 32 [] [0] [1,2,1,3,4,1,3,2] (by decide) (by decide))
    (square_lost 32 [0] [1] [2,1,3,4,1,3,2] (by decide) (by decide))
    (square_lost 32 [0] [2,1] [3,4,1,3,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 3 1 4 0) (by decide) (lost_le (by decide : 32 <= 32) (lost_reverse c783))))
    (lost_context [0] [] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 30 <= 32) c689)))

theorem c803 : Lost 33 [0,1,2,3,0,4,3,0,1] :=
  step5 (n := 32) [0] [1,2,3,0,4,3,0,1]
    (square_lost 32 [] [0] [1,2,3,0,4,3,0,1] (by decide) (by decide))
    (square_lost 32 [0] [1] [2,3,0,4,3,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 32 <= 32) c781)))
    (lost_context [0] [] (lost_map (table 3 1 2 0 4) (by decide) (lost_le (by decide : 32 <= 32) c763)))
    (lost_context [] [] (lost_map (table 1 0 3 4 2) (by decide) (lost_le (by decide : 29 <= 32) (lost_reverse c657))))

theorem c804 : Lost 33 [0,1,2,3,4,2,3,0,1] :=
  step5 (n := 32) [0] [1,2,3,4,2,3,0,1]
    (square_lost 32 [] [0] [1,2,3,4,2,3,0,1] (by decide) (by decide))
    (square_lost 32 [0] [1] [2,3,4,2,3,0,1] (by decide) (by decide))
    (lost_context [] [1] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 32 <= 32) c770)))
    (lost_context [] [] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 32 <= 32) c785)))
    (lost_context [0] [1] (lost_map (table 4 1 2 3 0) (by decide) (lost_le (by decide : 32 <= 32) c760)))

theorem c805 : Lost 33 [0,1,2,3,4,2,3,1,0] :=
  step5 (n := 32) [] [0,1,2,3,4,2,3,1,0]
    (square_lost 32 [] [0] [1,2,3,4,2,3,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 32 <= 32) c776)))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 31 <= 32) c738)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 32 <= 32) c782)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 30 <= 32) c706)))

theorem c806 : Lost 31 [0,1,0,2,1,2,0,3,4,3] :=
  step5 (n := 30) [0,1,0,2,1,2,0] [3,4,3]
    (square_lost 30 [0,1,0,2,1,2] [0] [3,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 29 <= 30) c752)))
    (lost_context [] [3,4,3] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 30 <= 30) (lost_reverse c758))))
    (square_lost 30 [0,1,0,2,1,2,0] [3] [4,3] (by decide) (by decide))
    (square_lost 30 [0,1,0,2,1,2,0] [4,3] [] (by decide) (by decide))

theorem c807 : Lost 34 [0,1,0,2,1,0,3] :=
  step5 (n := 33) [] [0,1,0,2,1,0,3]
    (square_lost 33 [] [0] [1,0,2,1,0,3] (by decide) (by decide))
    (square_lost 33 [] [1,0] [2,1,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 33 <= 33) c789)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 33 <= 33) c790)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 33 <= 33) c791)))

theorem c808 : Lost 34 [0,1,2,0,1,0,2] :=
  step5 (n := 33) [] [0,1,2,0,1,0,2]
    (square_lost 33 [] [0] [1,2,0,1,0,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 32 <= 33) c759)))
    (square_lost 33 [] [2,0,1] [0,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 33 <= 33) (lost_reverse c789))))
    (lost_context [] [] (lost_map (table 2 0 1 4 3) (by decide) (lost_le (by decide : 33 <= 33) (lost_reverse c789))))

theorem c809 : Lost 34 [0,1,2,0,1,0,3] :=
  step5 (n := 33) [] [0,1,2,0,1,0,3]
    (square_lost 33 [] [0] [1,2,0,1,0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 33 <= 33) c786)))
    (square_lost 33 [] [2,0,1] [0,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 33 <= 33) (lost_reverse c790))))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 33 <= 33) (lost_reverse c791))))

theorem c810 : Lost 32 [0,1,0,2,0,1,2,3] :=
  step5 (n := 31) [0,1,0,2,0,1,2] [3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 29 <= 31) c643)))
    (lost_context [] [3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 30 <= 31) c758)))
    (square_lost 31 [0,1,0,2,0,1] [2] [3] (by decide) (by decide))
    (square_lost 31 [0,1,0,2,0,1,2] [3] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 31 <= 31) c793)))

theorem c811 : Lost 32 [0,1,0,2,0,1,3,4] :=
  step5 (n := 31) [0,1,0,2,0,1] [3,4]
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 2 <= 31) c5)))
    (square_lost 31 [0,1,0,2,0] [1] [3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 31 <= 31) c793)))
    (square_lost 31 [0,1,0,2,0,1] [3] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 31 <= 31) c794)))

theorem c812 : Lost 32 [0,1,0,2,0,3,4,3] :=
  step5 (n := 31) [0,1,0,2,0] [3,4,3]
    (square_lost 31 [0,1,0,2] [0] [3,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 31 <= 31) c794)))
    (square_lost 31 [0,1] [0,2] [3,4,3] (by decide) (by decide))
    (square_lost 31 [0,1,0,2,0] [3] [4,3] (by decide) (by decide))
    (square_lost 31 [0,1,0,2,0] [4,3] [] (by decide) (by decide))

theorem c813 : Lost 34 [0,1,0,2,1,2,0,1] :=
  step5 (n := 33) [] [0,1,0,2,1,2,0,1]
    (square_lost 33 [] [0] [1,0,2,1,2,0,1] (by decide) (by decide))
    (square_lost 33 [] [1,0] [2,1,2,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 33 <= 33) (lost_reverse c796))))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 33 <= 33) (lost_reverse c797))))
    (lost_context [] [] (lost_map (table 1 0 2 4 3) (by decide) (lost_le (by decide : 33 <= 33) (lost_reverse c797))))

theorem c814 : Lost 34 [0,1,0,2,3,0,2,1] :=
  step5 (n := 33) [] [0,1,0,2,3,0,2,1]
    (square_lost 33 [] [0] [1,0,2,3,0,2,1] (by decide) (by decide))
    (square_lost 33 [] [1,0] [2,3,0,2,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 33 <= 33) c801)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 30 <= 33) c689)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 33 <= 33) c802)))

theorem c815 : Lost 34 [0,1,2,0,3,2,0,1] :=
  step5 (n := 33) [0,1] [2,0,3,2,0,1]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 32 <= 33) c761)))
    (square_lost 33 [0] [1] [2,0,3,2,0,1] (by decide) (by decide))
    (square_lost 33 [0,1] [2] [0,3,2,0,1] (by decide) (by decide))
    (square_lost 33 [0,1] [3,2,0] [1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 33 <= 33) c803)))

theorem c816 : Lost 34 [0,1,2,0,3,2,0,4] :=
  step5 (n := 33) [0] [1,2,0,3,2,0,4]
    (square_lost 33 [] [0] [1,2,0,3,2,0,4] (by decide) (by decide))
    (square_lost 33 [0] [1] [2,0,3,2,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 32 <= 33) c765)))
    (lost_context [] [] (lost_map (table 0 3 1 2 4) (by decide) (lost_le (by decide : 30 <= 33) c690)))
    (lost_context [] [] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 33 <= 33) c803)))

theorem c817 : Lost 34 [0,1,2,3,1,2,0,4] :=
  step5 (n := 33) [] [0,1,2,3,1,2,0,4]
    (square_lost 33 [] [0] [1,2,3,1,2,0,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 32 <= 33) c762)))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 33 <= 33) c799)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 31 <= 33) c732)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 33 <= 33) c805)))

theorem c818 : Lost 34 [0,1,2,3,1,2,4,0] :=
  step5 (n := 33) [] [0,1,2,3,1,2,4,0]
    (square_lost 33 [] [0] [1,2,3,1,2,4,0] (by decide) (by decide))
    (lost_context [] [0] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 33 <= 33) c788)))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 33 <= 33) c800)))
    (lost_context [] [0] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 32 <= 33) c760)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 33 <= 33) c804)))

theorem c819 : Lost 32 [0,1,0,2,1,2,0,3,4] :=
  step5 (n := 31) [0,1,0,2,1,2,0] [3,4]
    (square_lost 31 [0,1,0,2,1,2] [0] [3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 30 <= 31) c775)))
    (lost_context [] [3,4] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 30 <= 31) (lost_reverse c758))))
    (square_lost 31 [0,1,0,2,1,2,0] [3] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 31 <= 31) c806)))

theorem c820 : Lost 32 [0,1,0,2,1,2,3,4,3] :=
  step5 (n := 31) [0,1,0,2,1,2] [3,4,3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 31 <= 31) c806)))
    (square_lost 31 [0,1,0] [2,1] [3,4,3] (by decide) (by decide))
    (square_lost 31 [0,1,0,2,1] [2] [3,4,3] (by decide) (by decide))
    (square_lost 31 [0,1,0,2,1,2] [3] [4,3] (by decide) (by decide))
    (square_lost 31 [0,1,0,2,1,2] [4,3] [] (by decide) (by decide))

theorem c821 : Lost 35 [0,1,0,2,1,0] :=
  step5 (n := 34) [] [0,1,0,2,1,0]
    (square_lost 34 [] [0] [1,0,2,1,0] (by decide) (by decide))
    (square_lost 34 [] [1,0] [2,1,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 34 <= 34) (lost_reverse c808))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 34 <= 34) (lost_reverse c809))))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 34 <= 34) (lost_reverse c809))))

theorem c822 : Lost 33 [0,1,0,2,0,1,2] :=
  step5 (n := 32) [0,1,0,2,0,1,2] []
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 30 <= 32) c686)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 30 <= 32) c758)))
    (square_lost 32 [0,1,0,2,0,1] [2] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 32 <= 32) c810)))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 32 <= 32) c810)))

theorem c823 : Lost 33 [0,1,0,2,0,3,4] :=
  step5 (n := 32) [0,1,0,2,0] [3,4]
    (square_lost 32 [0,1,0,2] [0] [3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 32 <= 32) c811)))
    (square_lost 32 [0,1] [0,2] [3,4] (by decide) (by decide))
    (square_lost 32 [0,1,0,2,0] [3] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 32 <= 32) c812)))

theorem c824 : Lost 35 [0,1,2,0,1,3,4] :=
  step5 (n := 34) [] [0,1,2,0,1,3,4]
    (square_lost 34 [] [0] [1,2,0,1,3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 33 <= 34) c787)))
    (square_lost 34 [] [2,0,1] [3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 34 <= 34) c817)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 34 <= 34) c818)))

theorem c825 : Lost 35 [0,1,2,3,1,2,0] :=
  step5 (n := 34) [] [0,1,2,3,1,2,0]
    (square_lost 34 [] [0] [1,2,3,1,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 34 <= 34) c814)))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 34 <= 34) c815)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 33 <= 34) c792)))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 34 <= 34) (lost_reverse c817))))

theorem c826 : Lost 35 [0,1,2,3,1,2,4] :=
  step5 (n := 34) [] [0,1,2,3,1,2,4]
    (square_lost 34 [] [0] [1,2,3,1,2,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 33 <= 34) c788)))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 34 <= 34) c816)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 32 <= 34) c760)))
    (lost_context [] [] (lost_map (table 4 2 1 3 0) (by decide) (lost_le (by decide : 34 <= 34) (lost_reverse c818))))

theorem c827 : Lost 33 [0,1,0,2,1,2,0,3] :=
  step5 (n := 32) [0,1,0,2,1,2,0] [3]
    (square_lost 32 [0,1,0,2,1,2] [0] [3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 31 <= 32) c795)))
    (lost_context [] [3] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 30 <= 32) (lost_reverse c758))))
    (square_lost 32 [0,1,0,2,1,2,0] [3] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 32 <= 32) c819)))

theorem c828 : Lost 33 [0,1,0,2,1,2,3,4] :=
  step5 (n := 32) [0,1,0,2,1,2] [3,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 32 <= 32) c819)))
    (square_lost 32 [0,1,0] [2,1] [3,4] (by decide) (by decide))
    (square_lost 32 [0,1,0,2,1] [2] [3,4] (by decide) (by decide))
    (square_lost 32 [0,1,0,2,1,2] [3] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 32 <= 32) c820)))

theorem c829 : Lost 34 [0,1,0,2,1,3,4,3] :=
  step5 (n := 33) [0,1,0,2,1] [3,4,3]
    (lost_context [] [3] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 33 <= 33) c787)))
    (square_lost 33 [0,1,0,2] [1] [3,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 32 <= 33) c820)))
    (square_lost 33 [0,1,0,2,1] [3] [4,3] (by decide) (by decide))
    (square_lost 33 [0,1,0,2,1] [4,3] [] (by decide) (by decide))

theorem c830 : Lost 33 [0,1,0,2,3,4,3,2,4] :=
  step5 (n := 32) [0,1,0] [2,3,4,3,2,4]
    (square_lost 32 [0,1] [0] [2,3,4,3,2,4] (by decide) (by decide))
    (square_lost 32 [] [0,1] [2,3,4,3,2,4] (by decide) (by decide))
    (square_lost 32 [0,1,0] [2] [3,4,3,2,4] (by decide) (by decide))
    (lost_context [] [2,4] (lost_map (table 3 4 2 0 1) (by decide) (lost_le (by decide : 32 <= 32) (lost_reverse c812))))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 32 <= 32) c777)))

theorem c831 : Lost 36 [0,1,2,0,1,3] :=
  step5 (n := 35) [] [0,1,2,0,1,3]
    (square_lost 35 [] [0] [1,2,0,1,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 34 <= 35) c807)))
    (square_lost 35 [] [2,0,1] [3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 35 <= 35) c825)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 35 <= 35) c826)))

theorem c832 : Lost 35 [0,1,0,2,1,2,0] :=
  step5 (n := 34) [0,1,0,2,1,2,0] []
    (square_lost 34 [0,1,0,2,1,2] [0] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 34 <= 34) c813)))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 30 <= 34) (lost_reverse c758))))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 33 <= 34) c827)))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 33 <= 34) c827)))

theorem c833 : Lost 34 [0,1,0,2,1,2,3] :=
  step5 (n := 33) [0,1,0,2,1,2] [3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 33 <= 33) c827)))
    (square_lost 33 [0,1,0] [2,1] [3] (by decide) (by decide))
    (square_lost 33 [0,1,0,2,1] [2] [3] (by decide) (by decide))
    (square_lost 33 [0,1,0,2,1,2] [3] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 33 <= 33) c828)))

theorem c834 : Lost 35 [0,1,0,2,1,3,4] :=
  step5 (n := 34) [0,1,0,2,1] [3,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 33 <= 34) c787)))
    (square_lost 34 [0,1,0,2] [1] [3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 33 <= 34) c828)))
    (square_lost 34 [0,1,0,2,1] [3] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 34 <= 34) c829)))

theorem c835 : Lost 35 [0,1,0,2,3,4,3] :=
  step5 (n := 34) [0,1,0] [2,3,4,3]
    (square_lost 34 [0,1] [0] [2,3,4,3] (by decide) (by decide))
    (square_lost 34 [] [0,1] [2,3,4,3] (by decide) (by decide))
    (square_lost 34 [0,1,0] [2] [3,4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 3 4 2 0 1) (by decide) (lost_le (by decide : 32 <= 34) (lost_reverse c812))))
    (lost_context [] [] (lost_map (table 3 4 2 0 1) (by decide) (lost_le (by decide : 34 <= 34) (lost_reverse c829))))

theorem c836 : Lost 34 [0,1,0,2,3,2,4,3] :=
  step5 (n := 33) [0,1,0] [2,3,2,4,3]
    (square_lost 33 [0,1] [0] [2,3,2,4,3] (by decide) (by decide))
    (square_lost 33 [] [0,1] [2,3,2,4,3] (by decide) (by decide))
    (square_lost 33 [0,1,0] [2] [3,2,4,3] (by decide) (by decide))
    (square_lost 33 [0,1,0] [3,2] [4,3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 33 <= 33) c830)))

theorem c837 : Lost 34 [0,1,2,0,2,1,3,4] :=
  step5 (n := 33) [0,1,2,0,2,1] [3,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 33 <= 33) c798)))
    (square_lost 33 [0,1,2,0,2] [1] [3,4] (by decide) (by decide))
    (lost_context [] [3,4] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 33 <= 33) (lost_reverse c822))))
    (square_lost 33 [0,1,2,0,2,1] [3] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 3 1 2 0) (by decide) (lost_le (by decide : 33 <= 33) (lost_reverse c830))))

theorem c838 : Lost 37 [0,1,2,0,1] :=
  step5 (n := 36) [] [0,1,2,0,1]
    (square_lost 36 [] [0] [1,2,0,1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 35 <= 36) c821)))
    (square_lost 36 [] [2,0,1] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 36 <= 36) (lost_reverse c831))))
    (lost_context [] [] (lost_map (table 1 0 2 4 3) (by decide) (lost_le (by decide : 36 <= 36) (lost_reverse c831))))

theorem c839 : Lost 36 [0,1,0,2,1,2] :=
  step5 (n := 35) [] [0,1,0,2,1,2]
    (square_lost 35 [] [0] [1,0,2,1,2] (by decide) (by decide))
    (square_lost 35 [] [1,0] [2,1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 35 <= 35) (lost_reverse c832))))
    (lost_context [] [] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 34 <= 35) (lost_reverse c833))))
    (lost_context [] [] (lost_map (table 2 1 0 4 3) (by decide) (lost_le (by decide : 34 <= 35) (lost_reverse c833))))

theorem c840 : Lost 36 [0,1,0,2,1,3] :=
  step5 (n := 35) [0,1,0,2,1] [3]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 34 <= 35) c807)))
    (square_lost 35 [0,1,0,2] [1] [3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 34 <= 35) c833)))
    (square_lost 35 [0,1,0,2,1] [3] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 35 <= 35) c834)))

theorem c841 : Lost 36 [0,1,0,2,3,2] :=
  step5 (n := 35) [0,1,0] [2,3,2]
    (square_lost 35 [0,1] [0] [2,3,2] (by decide) (by decide))
    (square_lost 35 [] [0,1] [2,3,2] (by decide) (by decide))
    (square_lost 35 [0,1,0] [2] [3,2] (by decide) (by decide))
    (square_lost 35 [0,1,0] [3,2] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 35 <= 35) c835)))

theorem c842 : Lost 36 [0,1,0,2,3,4] :=
  step5 (n := 35) [0,1,0,2] [3,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 33 <= 35) c823)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 35 <= 35) c834)))
    (square_lost 35 [0,1,0] [2] [3,4] (by decide) (by decide))
    (square_lost 35 [0,1,0,2] [3] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 35 <= 35) c835)))

theorem c843 : Lost 35 [0,1,2,0,2,3,4] :=
  step5 (n := 34) [0,1,2,0,2] [3,4]
    (square_lost 34 [0,1] [2,0] [3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 34 <= 34) c837)))
    (square_lost 34 [0,1,2,0] [2] [3,4] (by decide) (by decide))
    (square_lost 34 [0,1,2,0,2] [3] [4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 4 3 2 0 1) (by decide) (lost_le (by decide : 34 <= 34) (lost_reverse c836))))

theorem c844 : Lost 37 [0,1,0,2,1] :=
  step5 (n := 36) [0,1,0,2,1] []
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 35 <= 36) c821)))
    (square_lost 36 [0,1,0,2] [1] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 36 <= 36) c839)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 36 <= 36) c840)))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 36 <= 36) c840)))

theorem c845 : Lost 37 [0,1,0,2,3] :=
  step5 (n := 36) [0,1,0] [2,3]
    (square_lost 36 [0,1] [0] [2,3] (by decide) (by decide))
    (square_lost 36 [] [0,1] [2,3] (by decide) (by decide))
    (square_lost 36 [0,1,0] [2] [3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 36 <= 36) c841)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 36 <= 36) c842)))

theorem c846 : Lost 37 [0,1,2,0,3,4] :=
  step5 (n := 36) [0,1,2,0] [3,4]
    (square_lost 36 [0,1,2] [0] [3,4] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 35 <= 36) c824)))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 35 <= 36) c843)))
    (square_lost 36 [0,1,2,0] [3] [4] (by decide) (by decide))
    (lost_context [0] [] (lost_map (table 4 3 0 2 1) (by decide) (lost_le (by decide : 36 <= 36) (lost_reverse c842))))

theorem c847 : Lost 38 [0,1,0,2] :=
  step5 (n := 37) [0,1,0] [2]
    (square_lost 37 [0,1] [0] [2] (by decide) (by decide))
    (square_lost 37 [] [0,1] [2] (by decide) (by decide))
    (square_lost 37 [0,1,0] [2] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 37 <= 37) c845)))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 37 <= 37) c845)))

theorem c848 : Lost 38 [0,1,2,0,3] :=
  step5 (n := 37) [0,1,2,0] [3]
    (square_lost 37 [0,1,2] [0] [3] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 36 <= 37) c831)))
    (lost_context [] [3] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 37 <= 37) (lost_reverse c844))))
    (square_lost 37 [0,1,2,0] [3] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 4 3) (by decide) (lost_le (by decide : 37 <= 37) c846)))

theorem c849 : Lost 38 [0,1,2,3,4] :=
  step5 (n := 37) [0,1] [2,3,4]
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 36 <= 37) c842)))
    (square_lost 37 [0] [1] [2,3,4] (by decide) (by decide))
    (square_lost 37 [0,1] [2] [3,4] (by decide) (by decide))
    (lost_context [] [4] (lost_map (table 3 2 1 0 4) (by decide) (lost_le (by decide : 37 <= 37) (lost_reverse c845))))
    (lost_context [] [] (lost_map (table 4 3 2 1 0) (by decide) (lost_le (by decide : 37 <= 37) (lost_reverse c846))))

theorem c850 : Lost 39 [0,1,0] :=
  step5 (n := 38) [] [0,1,0]
    (square_lost 38 [] [0] [1,0] (by decide) (by decide))
    (square_lost 38 [] [1,0] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 0 1 2 3 4) (by decide) (lost_le (by decide : 38 <= 38) (lost_reverse c847))))
    (lost_context [] [] (lost_map (table 0 1 3 2 4) (by decide) (lost_le (by decide : 38 <= 38) (lost_reverse c847))))
    (lost_context [] [] (lost_map (table 0 1 4 2 3) (by decide) (lost_le (by decide : 38 <= 38) (lost_reverse c847))))

theorem c851 : Lost 39 [0,1,2,0] :=
  step5 (n := 38) [] [0,1,2,0]
    (square_lost 38 [] [0] [1,2,0] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 37 <= 38) c844)))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 37 <= 38) c838)))
    (lost_context [] [] (lost_map (table 0 2 1 3 4) (by decide) (lost_le (by decide : 38 <= 38) (lost_reverse c848))))
    (lost_context [] [] (lost_map (table 0 2 1 4 3) (by decide) (lost_le (by decide : 38 <= 38) (lost_reverse c848))))

theorem c852 : Lost 39 [0,1,2,3] :=
  step5 (n := 38) [0] [1,2,3]
    (square_lost 38 [] [0] [1,2,3] (by decide) (by decide))
    (square_lost 38 [0] [1] [2,3] (by decide) (by decide))
    (lost_context [] [3] (lost_map (table 2 1 0 3 4) (by decide) (lost_le (by decide : 38 <= 38) (lost_reverse c847))))
    (lost_context [] [] (lost_map (table 3 2 1 0 4) (by decide) (lost_le (by decide : 38 <= 38) (lost_reverse c848))))
    (lost_context [] [] (lost_map (table 0 4 1 2 3) (by decide) (lost_le (by decide : 38 <= 38) c849)))

theorem c853 : Lost 40 [0,1,2] :=
  step5 (n := 39) [] [0,1,2]
    (square_lost 39 [] [0] [1,2] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 38 <= 39) c847)))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 39 <= 39) c851)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 39 <= 39) c852)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 39 <= 39) c852)))

theorem c854 : Lost 41 [0,1] :=
  step5 (n := 40) [] [0,1]
    (square_lost 40 [] [0] [1] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 39 <= 40) c850)))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 40 <= 40) c853)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 40 <= 40) c853)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 40 <= 40) c853)))

theorem c855 : Lost 42 [0] :=
  step5 (n := 41) [] [0]
    (square_lost 41 [] [0] [] (by decide) (by decide))
    (lost_context [] [] (lost_map (table 1 0 2 3 4) (by decide) (lost_le (by decide : 41 <= 41) c854)))
    (lost_context [] [] (lost_map (table 2 0 1 3 4) (by decide) (lost_le (by decide : 41 <= 41) c854)))
    (lost_context [] [] (lost_map (table 3 0 1 2 4) (by decide) (lost_le (by decide : 41 <= 41) c854)))
    (lost_context [] [] (lost_map (table 4 0 1 2 3) (by decide) (lost_le (by decide : 41 <= 41) c854)))

theorem five_letter_root_lost : Lost 42 [0] := c855

theorem every_singleton_lost (a : Letter) : Lost 42 [a] := by
  have hs : ∀ b : Letter, ∃ c : Letter, (if c = 0 then a else if c = a then 0 else c) = b := by
    intro b
    by_cases h : b = a
    · subst b; exact ⟨0, by simp⟩
    · by_cases h0 : b = 0
      · subst b; refine ⟨a, ?_⟩; simp [show a ≠ 0 from Ne.symm h]
      · exact ⟨b, by simp [h,h0]⟩
  simpa using lost_map (fun c => if c = 0 then a else if c = a then 0 else c) hs five_letter_root_lost

theorem no_complete_bifurcate_tree : ¬ ∃ (P : Word → Prop) (a : Letter), InsertionClosed P ∧ P [a] := by
  rintro ⟨P,a,hc,hroot⟩
  exact lost_excludes_closed hc (every_singleton_lost a) hroot

#print axioms five_letter_root_lost
#print axioms every_singleton_lost
#print axioms no_complete_bifurcate_tree

end FiveLetterInsertion
