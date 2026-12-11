import Std
namespace BallPacking54

def overlap : List Nat → List Nat → Nat
  | x :: xs, y :: ys => min x y + overlap xs ys
  | _, _ => 0

theorem min_triangle (a b c : Nat) : min a c + min b c ≤ c + min a b := by
  rcases Nat.le_total a b with h | h
  · rw [Nat.min_eq_left h]
    have h1 := Nat.min_le_left a c
    have h2 := Nat.min_le_right b c
    omega
  · rw [Nat.min_eq_right h]
    have h1 := Nat.min_le_right a c
    have h2 := Nat.min_le_left b c
    omega

theorem overlap_triangle (u v c : List Nat)
    (hu : u.length = c.length) (hv : v.length = c.length) :
    overlap u c + overlap v c ≤ c.sum + overlap u v := by
  induction c generalizing u v with
  | nil => cases u <;> cases v <;> simp_all [overlap]
  | cons z zs ih =>
    cases u with
    | nil => simp at hu
    | cons x xs =>
      cases v with
      | nil => simp at hv
      | cons y ys =>
        simp at hu hv
        have h1 := min_triangle x y z
        have h2 := ih xs ys hu hv
        simp [overlap]
        omega

theorem ball_incompatible (u v c : List Nat) (t R : Nat)
    (hu : u.length = c.length) (hv : v.length = c.length)
    (ht : c.sum + R < 2*t)
    (huc : t ≤ overlap u c) (hvc : t ≤ overlap v c) :
    R < overlap u v := by
  have h := overlap_triangle u v c hu hv
  omega

def hits (c : List Nat) (t : Nat) (rows : List (List Nat)) : Nat :=
  (rows.map (fun h => if t ≤ overlap h c then 1 else 0)).sum

theorem hits_zero (c : List Nat) (t : Nat) (rows : List (List Nat))
    (hn : ∀ h ∈ rows, overlap h c < t) : hits c t rows = 0 := by
  induction rows with
  | nil => simp [hits]
  | cons a as ih =>
    have ha := hn a (by simp)
    have hb : ∀ h ∈ as, overlap h c < t := by
      intro h hm
      exact hn h (by simp [hm])
    have hz := ih hb
    simp [hits, Nat.not_le_of_lt ha] at hz ⊢
    exact hz

theorem ball_hits_le_one (c : List Nat) (t R : Nat) (rows : List (List Nat))
    (ht : c.sum + R < 2*t)
    (hlen : ∀ h ∈ rows, h.length = c.length)
    (hp : rows.Pairwise (fun u v => overlap u v ≤ R)) : hits c t rows ≤ 1 := by
  induction rows with
  | nil => simp [hits]
  | cons a as ih =>
    rw [List.pairwise_cons] at hp
    have hla := hlen a (by simp)
    have hlb : ∀ h ∈ as, h.length = c.length := by
      intro h hm
      exact hlen h (by simp [hm])
    have hi := ih hlb hp.2
    by_cases h : t ≤ overlap a c
    · have hnot : ∀ b ∈ as, overlap b c < t := by
        intro b hb
        by_cases ht' : t ≤ overlap b c
        · have hbad := ball_incompatible a b c t R hla (hlb b hb) ht h ht'
          have hg := hp.1 b hb
          omega
        · omega
      have hz := hits_zero c t as hnot
      simp [hits, h] at hz ⊢
      omega
    · simp [hits, h] at hi ⊢
      exact hi

-- A threshold anticode includes the lower/upper orthant special cases.
#check ball_incompatible
#print axioms min_triangle
#print axioms overlap_triangle
#print axioms ball_incompatible
#print axioms ball_hits_le_one
end BallPacking54
