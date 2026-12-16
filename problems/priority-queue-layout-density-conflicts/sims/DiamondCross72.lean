import Std

namespace DiamondCross72

def Edge (r l h : Fin 8 -> Nat) (u v : Fin 8) : Prop :=
  (r u < r v ∧ l v < r u ∧ h v < h u) ∨
  (r v < r u ∧ l u < r v ∧ h u < h v)

def mandatory (u v : Fin 8) : Bool :=
  let a := min u v
  let b := max u v
  ((a == 0 || a == 1) && (b == 2 || b == 3)) ||
  (a == 2 && b == 3) ||
  ((a == 4 || a == 5) && (b == 6 || b == 7)) ||
  (a == 6 && b == 7)

def phi (u : Fin 8) : Nat := if u == 2 || u == 6 then 1 else if u == 3 || u == 7 then 2 else 0

def psi (p0 p1 p2 : Nat) (u : Fin 8) : Nat :=
  if u < 4 then phi u else if phi u == 0 then p0 else if phi u == 1 then p1 else p2

def forbidden (p0 p1 p2 : Nat) (u v : Fin 8) : Bool :=
  phi u == phi v || psi p0 p1 p2 u == psi p0 p1 p2 v

theorem edge_down (r l h : Fin 8 -> Nat) (u v : Fin 8)
    (ord : r u < r v) (e : Edge r l h u v) : h v < h u := by
  rcases e with e | e <;> omega

theorem nonedge_up (r l h : Fin 8 -> Nat) (t v u : Fin 8)
    (ord1 : r t < r v) (ord2 : r v < r u)
    (e : Edge r l h t u) (no : Not (Edge r l h v u)) : h v ≤ h u := by
  rcases e with e | e
  · by_cases hn : h v ≤ h u
    · exact hn
    · exact False.elim (no (Or.inl ⟨ord2, by omega, by omega⟩))
  · omega

theorem cross102 (r l h : Fin 8 -> Nat)
    (distinct : ∀ a b : Fin 8, a ≠ b -> r a ≠ r b)
    (a01 : r 0 < r 4) (a12 : r 4 < r 1) (a23 : r 1 < r 5)
    (E : ∀ u v, mandatory u v = true -> Edge r l h u v)
    (F : ∀ u v, forbidden 1 0 2 u v = true -> Not (Edge r l h u v)) : False := by
  by_cases b0 : r 2 < r 6
  ·
    by_cases b1 : r 2 < r 4
    ·
      by_cases b2 : r 1 < r 6
      ·
        have e0 := nonedge_up r l h 2 4 1 (by omega) (by omega) (E 2 1 (by decide)) (F 4 1 (by decide))
        have e1 := edge_down r l h 4 6 (by omega) (E 4 6 (by decide))
        have e2 := nonedge_up r l h 4 1 6 (by omega) (by omega) (E 4 6 (by decide)) (F 1 6 (by decide))
        omega
      ·
        have c2 : r 6 < r 1 := by
          have d := distinct 1 6 (by decide)
          omega
        have e0 := nonedge_up r l h 2 6 1 (by omega) (by omega) (E 2 1 (by decide)) (F 6 1 (by decide))
        have e1 := edge_down r l h 6 5 (by omega) (E 6 5 (by decide))
        have e2 := nonedge_up r l h 6 1 5 (by omega) (by omega) (E 6 5 (by decide)) (F 1 5 (by decide))
        omega
    ·
      have c1 : r 4 < r 2 := by
        have d := distinct 2 4 (by decide)
        omega
      have e0 := nonedge_up r l h 0 4 2 (by omega) (by omega) (E 0 2 (by decide)) (F 4 2 (by decide))
      have e1 := edge_down r l h 4 6 (by omega) (E 4 6 (by decide))
      have e2 := nonedge_up r l h 4 2 6 (by omega) (by omega) (E 4 6 (by decide)) (F 2 6 (by decide))
      omega
  ·
    have c0 : r 6 < r 2 := by
      have d := distinct 2 6 (by decide)
      omega
    by_cases b1 : r 2 < r 4
    ·
      have e0 := nonedge_up r l h 2 4 1 (by omega) (by omega) (E 2 1 (by decide)) (F 4 1 (by decide))
      have e1 := nonedge_up r l h 6 2 4 (by omega) (by omega) (E 6 4 (by decide)) (F 2 4 (by decide))
      have e2 := edge_down r l h 2 1 (by omega) (E 2 1 (by decide))
      omega
    ·
      have c1 : r 4 < r 2 := by
        have d := distinct 2 4 (by decide)
        omega
      by_cases b2 : r 0 < r 6
      ·
        by_cases b3 : r 2 < r 5
        ·
          have e0 := nonedge_up r l h 0 6 2 (by omega) (by omega) (E 0 2 (by decide)) (F 6 2 (by decide))
          have e1 := edge_down r l h 6 5 (by omega) (E 6 5 (by decide))
          have e2 := nonedge_up r l h 6 2 5 (by omega) (by omega) (E 6 5 (by decide)) (F 2 5 (by decide))
          omega
        ·
          have c3 : r 5 < r 2 := by
            have d := distinct 2 5 (by decide)
            omega
          by_cases b4 : r 1 < r 6
          ·
            have e0 := edge_down r l h 1 2 (by omega) (E 1 2 (by decide))
            have e1 := nonedge_up r l h 0 6 2 (by omega) (by omega) (E 0 2 (by decide)) (F 6 2 (by decide))
            have e2 := nonedge_up r l h 4 1 6 (by omega) (by omega) (E 4 6 (by decide)) (F 1 6 (by decide))
            omega
          ·
            have c4 : r 6 < r 1 := by
              have d := distinct 1 6 (by decide)
              omega
            have e0 := edge_down r l h 1 2 (by omega) (E 1 2 (by decide))
            have e1 := nonedge_up r l h 0 5 2 (by omega) (by omega) (E 0 2 (by decide)) (F 5 2 (by decide))
            have e2 := nonedge_up r l h 6 1 5 (by omega) (by omega) (E 6 5 (by decide)) (F 1 5 (by decide))
            omega
      ·
        have c2 : r 6 < r 0 := by
          have d := distinct 0 6 (by decide)
          omega
        have e0 := edge_down r l h 0 2 (by omega) (E 0 2 (by decide))
        have e1 := nonedge_up r l h 0 4 2 (by omega) (by omega) (E 0 2 (by decide)) (F 4 2 (by decide))
        have e2 := nonedge_up r l h 6 0 4 (by omega) (by omega) (E 6 4 (by decide)) (F 0 4 (by decide))
        omega

theorem cross120 (r l h : Fin 8 -> Nat)
    (distinct : ∀ a b : Fin 8, a ≠ b -> r a ≠ r b)
    (a01 : r 0 < r 4) (a12 : r 4 < r 1) (a23 : r 1 < r 5)
    (E : ∀ u v, mandatory u v = true -> Edge r l h u v)
    (F : ∀ u v, forbidden 1 2 0 u v = true -> Not (Edge r l h u v)) : False := by
  by_cases b0 : r 2 < r 4
  ·
    by_cases b1 : r 1 < r 7
    ·
      have e0 := nonedge_up r l h 2 4 1 (by omega) (by omega) (E 2 1 (by decide)) (F 4 1 (by decide))
      have e1 := edge_down r l h 4 7 (by omega) (E 4 7 (by decide))
      have e2 := nonedge_up r l h 4 1 7 (by omega) (by omega) (E 4 7 (by decide)) (F 1 7 (by decide))
      omega
    ·
      have c1 : r 7 < r 1 := by
        have d := distinct 1 7 (by decide)
        omega
      by_cases b2 : r 2 < r 7
      ·
        have e0 := nonedge_up r l h 2 7 1 (by omega) (by omega) (E 2 1 (by decide)) (F 7 1 (by decide))
        have e1 := edge_down r l h 7 5 (by omega) (E 7 5 (by decide))
        have e2 := nonedge_up r l h 7 1 5 (by omega) (by omega) (E 7 5 (by decide)) (F 1 5 (by decide))
        omega
      ·
        have c2 : r 7 < r 2 := by
          have d := distinct 2 7 (by decide)
          omega
        have e0 := nonedge_up r l h 2 4 1 (by omega) (by omega) (E 2 1 (by decide)) (F 4 1 (by decide))
        have e1 := nonedge_up r l h 7 2 4 (by omega) (by omega) (E 7 4 (by decide)) (F 2 4 (by decide))
        have e2 := edge_down r l h 2 1 (by omega) (E 2 1 (by decide))
        omega
  ·
    have c0 : r 4 < r 2 := by
      have d := distinct 2 4 (by decide)
      omega
    by_cases b1 : r 2 < r 6
    ·
      have e0 := nonedge_up r l h 0 4 2 (by omega) (by omega) (E 0 2 (by decide)) (F 4 2 (by decide))
      have e1 := edge_down r l h 4 6 (by omega) (E 4 6 (by decide))
      have e2 := nonedge_up r l h 4 2 6 (by omega) (by omega) (E 4 6 (by decide)) (F 2 6 (by decide))
      omega
    ·
      have c1 : r 6 < r 2 := by
        have d := distinct 2 6 (by decide)
        omega
      by_cases b2 : r 0 < r 6
      ·
        by_cases b3 : r 2 < r 5
        ·
          have e0 := nonedge_up r l h 0 6 2 (by omega) (by omega) (E 0 2 (by decide)) (F 6 2 (by decide))
          have e1 := edge_down r l h 6 5 (by omega) (E 6 5 (by decide))
          have e2 := nonedge_up r l h 6 2 5 (by omega) (by omega) (E 6 5 (by decide)) (F 2 5 (by decide))
          omega
        ·
          have c3 : r 5 < r 2 := by
            have d := distinct 2 5 (by decide)
            omega
          by_cases b4 : r 1 < r 7
          ·
            by_cases b5 : r 3 < r 7
            ·
              by_cases b6 : r 3 < r 4
              ·
                have e0 := nonedge_up r l h 3 4 1 (by omega) (by omega) (E 3 1 (by decide)) (F 4 1 (by decide))
                have e1 := edge_down r l h 4 7 (by omega) (E 4 7 (by decide))
                have e2 := nonedge_up r l h 4 1 7 (by omega) (by omega) (E 4 7 (by decide)) (F 1 7 (by decide))
                omega
              ·
                have c6 : r 4 < r 3 := by
                  have d := distinct 3 4 (by decide)
                  omega
                by_cases b7 : r 3 < r 6
                ·
                  have e0 := nonedge_up r l h 0 6 2 (by omega) (by omega) (E 0 2 (by decide)) (F 6 2 (by decide))
                  have e1 := nonedge_up r l h 4 3 6 (by omega) (by omega) (E 4 6 (by decide)) (F 3 6 (by decide))
                  have e2 := edge_down r l h 3 2 (by omega) (E 3 2 (by decide))
                  omega
                ·
                  have c7 : r 6 < r 3 := by
                    have d := distinct 3 6 (by decide)
                    omega
                  have e0 := nonedge_up r l h 0 6 3 (by omega) (by omega) (E 0 3 (by decide)) (F 6 3 (by decide))
                  have e1 := edge_down r l h 6 7 (by omega) (E 6 7 (by decide))
                  have e2 := nonedge_up r l h 4 3 7 (by omega) (by omega) (E 4 7 (by decide)) (F 3 7 (by decide))
                  omega
            ·
              have c5 : r 7 < r 3 := by
                have d := distinct 3 7 (by decide)
                omega
              have e0 := edge_down r l h 1 3 (by omega) (E 1 3 (by decide))
              have e1 := nonedge_up r l h 0 7 3 (by omega) (by omega) (E 0 3 (by decide)) (F 7 3 (by decide))
              have e2 := nonedge_up r l h 4 1 7 (by omega) (by omega) (E 4 7 (by decide)) (F 1 7 (by decide))
              omega
          ·
            have c4 : r 7 < r 1 := by
              have d := distinct 1 7 (by decide)
              omega
            have e0 := edge_down r l h 1 2 (by omega) (E 1 2 (by decide))
            have e1 := nonedge_up r l h 0 5 2 (by omega) (by omega) (E 0 2 (by decide)) (F 5 2 (by decide))
            have e2 := nonedge_up r l h 7 1 5 (by omega) (by omega) (E 7 5 (by decide)) (F 1 5 (by decide))
            omega
      ·
        have c2 : r 6 < r 0 := by
          have d := distinct 0 6 (by decide)
          omega
        have e0 := edge_down r l h 0 2 (by omega) (E 0 2 (by decide))
        have e1 := nonedge_up r l h 0 4 2 (by omega) (by omega) (E 0 2 (by decide)) (F 4 2 (by decide))
        have e2 := nonedge_up r l h 6 0 4 (by omega) (by omega) (E 6 4 (by decide)) (F 0 4 (by decide))
        omega

theorem cross201 (r l h : Fin 8 -> Nat)
    (distinct : ∀ a b : Fin 8, a ≠ b -> r a ≠ r b)
    (a01 : r 0 < r 4) (a12 : r 4 < r 1) (a23 : r 1 < r 5)
    (E : ∀ u v, mandatory u v = true -> Edge r l h u v)
    (F : ∀ u v, forbidden 2 0 1 u v = true -> Not (Edge r l h u v)) : False := by
  by_cases b0 : r 3 < r 4
  ·
    by_cases b1 : r 1 < r 6
    ·
      have e0 := nonedge_up r l h 3 4 1 (by omega) (by omega) (E 3 1 (by decide)) (F 4 1 (by decide))
      have e1 := edge_down r l h 4 6 (by omega) (E 4 6 (by decide))
      have e2 := nonedge_up r l h 4 1 6 (by omega) (by omega) (E 4 6 (by decide)) (F 1 6 (by decide))
      omega
    ·
      have c1 : r 6 < r 1 := by
        have d := distinct 1 6 (by decide)
        omega
      by_cases b2 : r 3 < r 6
      ·
        have e0 := nonedge_up r l h 3 6 1 (by omega) (by omega) (E 3 1 (by decide)) (F 6 1 (by decide))
        have e1 := edge_down r l h 6 5 (by omega) (E 6 5 (by decide))
        have e2 := nonedge_up r l h 6 1 5 (by omega) (by omega) (E 6 5 (by decide)) (F 1 5 (by decide))
        omega
      ·
        have c2 : r 6 < r 3 := by
          have d := distinct 3 6 (by decide)
          omega
        have e0 := nonedge_up r l h 3 4 1 (by omega) (by omega) (E 3 1 (by decide)) (F 4 1 (by decide))
        have e1 := nonedge_up r l h 6 3 4 (by omega) (by omega) (E 6 4 (by decide)) (F 3 4 (by decide))
        have e2 := edge_down r l h 3 1 (by omega) (E 3 1 (by decide))
        omega
  ·
    have c0 : r 4 < r 3 := by
      have d := distinct 3 4 (by decide)
      omega
    by_cases b1 : r 3 < r 7
    ·
      have e0 := nonedge_up r l h 0 4 3 (by omega) (by omega) (E 0 3 (by decide)) (F 4 3 (by decide))
      have e1 := edge_down r l h 4 7 (by omega) (E 4 7 (by decide))
      have e2 := nonedge_up r l h 4 3 7 (by omega) (by omega) (E 4 7 (by decide)) (F 3 7 (by decide))
      omega
    ·
      have c1 : r 7 < r 3 := by
        have d := distinct 3 7 (by decide)
        omega
      by_cases b2 : r 0 < r 7
      ·
        by_cases b3 : r 3 < r 5
        ·
          have e0 := nonedge_up r l h 0 7 3 (by omega) (by omega) (E 0 3 (by decide)) (F 7 3 (by decide))
          have e1 := edge_down r l h 7 5 (by omega) (E 7 5 (by decide))
          have e2 := nonedge_up r l h 7 3 5 (by omega) (by omega) (E 7 5 (by decide)) (F 3 5 (by decide))
          omega
        ·
          have c3 : r 5 < r 3 := by
            have d := distinct 3 5 (by decide)
            omega
          by_cases b4 : r 1 < r 6
          ·
            by_cases b5 : r 2 < r 6
            ·
              by_cases b6 : r 2 < r 4
              ·
                have e0 := nonedge_up r l h 2 4 1 (by omega) (by omega) (E 2 1 (by decide)) (F 4 1 (by decide))
                have e1 := edge_down r l h 4 6 (by omega) (E 4 6 (by decide))
                have e2 := nonedge_up r l h 4 1 6 (by omega) (by omega) (E 4 6 (by decide)) (F 1 6 (by decide))
                omega
              ·
                have c6 : r 4 < r 2 := by
                  have d := distinct 2 4 (by decide)
                  omega
                by_cases b7 : r 2 < r 7
                ·
                  have e0 := edge_down r l h 2 3 (by omega) (E 2 3 (by decide))
                  have e1 := nonedge_up r l h 0 7 3 (by omega) (by omega) (E 0 3 (by decide)) (F 7 3 (by decide))
                  have e2 := nonedge_up r l h 4 2 7 (by omega) (by omega) (E 4 7 (by decide)) (F 2 7 (by decide))
                  omega
                ·
                  have c7 : r 7 < r 2 := by
                    have d := distinct 2 7 (by decide)
                    omega
                  have e0 := nonedge_up r l h 0 7 2 (by omega) (by omega) (E 0 2 (by decide)) (F 7 2 (by decide))
                  have e1 := edge_down r l h 7 6 (by omega) (E 7 6 (by decide))
                  have e2 := nonedge_up r l h 4 2 6 (by omega) (by omega) (E 4 6 (by decide)) (F 2 6 (by decide))
                  omega
            ·
              have c5 : r 6 < r 2 := by
                have d := distinct 2 6 (by decide)
                omega
              have e0 := edge_down r l h 1 2 (by omega) (E 1 2 (by decide))
              have e1 := nonedge_up r l h 0 6 2 (by omega) (by omega) (E 0 2 (by decide)) (F 6 2 (by decide))
              have e2 := nonedge_up r l h 4 1 6 (by omega) (by omega) (E 4 6 (by decide)) (F 1 6 (by decide))
              omega
          ·
            have c4 : r 6 < r 1 := by
              have d := distinct 1 6 (by decide)
              omega
            have e0 := edge_down r l h 1 3 (by omega) (E 1 3 (by decide))
            have e1 := nonedge_up r l h 0 5 3 (by omega) (by omega) (E 0 3 (by decide)) (F 5 3 (by decide))
            have e2 := nonedge_up r l h 6 1 5 (by omega) (by omega) (E 6 5 (by decide)) (F 1 5 (by decide))
            omega
      ·
        have c2 : r 7 < r 0 := by
          have d := distinct 0 7 (by decide)
          omega
        have e0 := edge_down r l h 0 3 (by omega) (E 0 3 (by decide))
        have e1 := nonedge_up r l h 0 4 3 (by omega) (by omega) (E 0 3 (by decide)) (F 4 3 (by decide))
        have e2 := nonedge_up r l h 7 0 4 (by omega) (by omega) (E 7 4 (by decide)) (F 0 4 (by decide))
        omega

theorem cross210 (r l h : Fin 8 -> Nat)
    (distinct : ∀ a b : Fin 8, a ≠ b -> r a ≠ r b)
    (a01 : r 0 < r 4) (a12 : r 4 < r 1) (a23 : r 1 < r 5)
    (E : ∀ u v, mandatory u v = true -> Edge r l h u v)
    (F : ∀ u v, forbidden 2 1 0 u v = true -> Not (Edge r l h u v)) : False := by
  by_cases b0 : r 3 < r 7
  ·
    by_cases b1 : r 3 < r 4
    ·
      by_cases b2 : r 1 < r 7
      ·
        have e0 := nonedge_up r l h 3 4 1 (by omega) (by omega) (E 3 1 (by decide)) (F 4 1 (by decide))
        have e1 := edge_down r l h 4 7 (by omega) (E 4 7 (by decide))
        have e2 := nonedge_up r l h 4 1 7 (by omega) (by omega) (E 4 7 (by decide)) (F 1 7 (by decide))
        omega
      ·
        have c2 : r 7 < r 1 := by
          have d := distinct 1 7 (by decide)
          omega
        have e0 := nonedge_up r l h 3 7 1 (by omega) (by omega) (E 3 1 (by decide)) (F 7 1 (by decide))
        have e1 := edge_down r l h 7 5 (by omega) (E 7 5 (by decide))
        have e2 := nonedge_up r l h 7 1 5 (by omega) (by omega) (E 7 5 (by decide)) (F 1 5 (by decide))
        omega
    ·
      have c1 : r 4 < r 3 := by
        have d := distinct 3 4 (by decide)
        omega
      have e0 := nonedge_up r l h 0 4 3 (by omega) (by omega) (E 0 3 (by decide)) (F 4 3 (by decide))
      have e1 := edge_down r l h 4 7 (by omega) (E 4 7 (by decide))
      have e2 := nonedge_up r l h 4 3 7 (by omega) (by omega) (E 4 7 (by decide)) (F 3 7 (by decide))
      omega
  ·
    have c0 : r 7 < r 3 := by
      have d := distinct 3 7 (by decide)
      omega
    by_cases b1 : r 3 < r 4
    ·
      have e0 := nonedge_up r l h 3 4 1 (by omega) (by omega) (E 3 1 (by decide)) (F 4 1 (by decide))
      have e1 := nonedge_up r l h 7 3 4 (by omega) (by omega) (E 7 4 (by decide)) (F 3 4 (by decide))
      have e2 := edge_down r l h 3 1 (by omega) (E 3 1 (by decide))
      omega
    ·
      have c1 : r 4 < r 3 := by
        have d := distinct 3 4 (by decide)
        omega
      by_cases b2 : r 0 < r 7
      ·
        by_cases b3 : r 3 < r 5
        ·
          have e0 := nonedge_up r l h 0 7 3 (by omega) (by omega) (E 0 3 (by decide)) (F 7 3 (by decide))
          have e1 := edge_down r l h 7 5 (by omega) (E 7 5 (by decide))
          have e2 := nonedge_up r l h 7 3 5 (by omega) (by omega) (E 7 5 (by decide)) (F 3 5 (by decide))
          omega
        ·
          have c3 : r 5 < r 3 := by
            have d := distinct 3 5 (by decide)
            omega
          by_cases b4 : r 1 < r 7
          ·
            have e0 := edge_down r l h 1 3 (by omega) (E 1 3 (by decide))
            have e1 := nonedge_up r l h 0 7 3 (by omega) (by omega) (E 0 3 (by decide)) (F 7 3 (by decide))
            have e2 := nonedge_up r l h 4 1 7 (by omega) (by omega) (E 4 7 (by decide)) (F 1 7 (by decide))
            omega
          ·
            have c4 : r 7 < r 1 := by
              have d := distinct 1 7 (by decide)
              omega
            have e0 := edge_down r l h 1 3 (by omega) (E 1 3 (by decide))
            have e1 := nonedge_up r l h 0 5 3 (by omega) (by omega) (E 0 3 (by decide)) (F 5 3 (by decide))
            have e2 := nonedge_up r l h 7 1 5 (by omega) (by omega) (E 7 5 (by decide)) (F 1 5 (by decide))
            omega
      ·
        have c2 : r 7 < r 0 := by
          have d := distinct 0 7 (by decide)
          omega
        have e0 := edge_down r l h 0 3 (by omega) (E 0 3 (by decide))
        have e1 := nonedge_up r l h 0 4 3 (by omega) (by omega) (E 0 3 (by decide)) (F 4 3 (by decide))
        have e2 := nonedge_up r l h 7 0 4 (by omega) (by omega) (E 7 4 (by decide)) (F 0 4 (by decide))
        omega

end DiamondCross72

#print axioms DiamondCross72.cross102
#print axioms DiamondCross72.cross120
#print axioms DiamondCross72.cross201
#print axioms DiamondCross72.cross210
