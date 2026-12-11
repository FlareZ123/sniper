import Std

/-- The binomial identities in the deletion argument reduce to this
    two-sided degree inequality. -/
theorem low_degree_survives (l lp lk d : Nat)
    (hp : l = lp + lk) (hl : d >= lk) (hu : lp + d <= l) :
    d = lk ∧ l - d = lp := by omega

/-- The counting inequality for an acyclic full skeleton with at most
    c-1 top faces in every (c+1)-set excludes n <= c+2. -/
theorem core_size (c n : Nat) (hc : 3 <= c)
    (hn : n <= c + 2)
    (hcount : c * (c + 1) <= (c - 1) * n) : False := by
  let k := c - 1
  have hck : c = k+1 := by dsimp [k]; omega
  have hcp : c+1 = k+2 := by omega
  have hn' : n <= k+3 := by omega
  have h := Nat.mul_le_mul_left k hn'
  have hcount' : (k+1)*(k+2) <= k*n := by
    change c*(c+1) <= k*n at hcount
    rw [← hcp, ← hck]
    exact hcount
  have ha : (k+1)*(k+2) = k*k+3*k+2 := by
    simp [Nat.mul_add, Nat.add_mul]; omega
  have hb : k*(k+3) = k*k+3*k := by
    simp [Nat.mul_add, Nat.mul_comm]
  omega

/-- If the weight is at least three, a high core of size c+3
    bounds the excess of the minimum high weight. -/
theorem high_weight (c n X u : Nat) (hc : c + 3 <= n)
    (hu : 3 <= u)
    (h : (c + 2) * u + 3 * (n - c - 3) <= X) :
    3 * (n - 1) + (c + 2) * (u - 3) <= X := by
  have hn : n - 1 = (c + 2) + (n - c - 3) := by omega
  have hu' : u = 3 + (u - 3) := by omega
  have hm : (c + 2) * u = (c + 2) * 3 + (c + 2) * (u - 3) := by
    conv => lhs; rw [hu']
    rw [Nat.mul_add]
  rw [hn, Nat.mul_add]
  rw [hm] at h
  have hcomm : (c + 2) * 3 = 3 * (c + 2) := Nat.mul_comm _ _
  omega

/-- The average-face bound in the n <= 2c regime.
    Here N=n-1, e=X-3N, and D0=2c+3s-1. -/
theorem rank_small (c s e G D : Nat) (hc : 4 <= c) (hs : 1 <= s)
    (hsc : s <= c)
    (hG : (c+s-1)*G <= (6*s+1)*(c+s-1)+2*s*e)
    (hD : 2*c+3*s-1+e <= D) : 22*G <= 29*D := by
  let N := c+s-1
  let D0 := 2*c+3*s-1
  have hN : 0 < N := by dsimp [N]; omega
  have h1 : 22*(6*s+1) <= 29*D0 := by dsimp [D0]; omega
  have h2 : 22*(2*s) <= 29*N := by dsimp [N]; omega
  have a := Nat.mul_le_mul_right N h1
  have b := Nat.mul_le_mul_right e h2
  have p := Nat.mul_le_mul_left 22 hG
  have d := Nat.mul_le_mul_left 29 hD
  have p' : N*(22*G) <= (22*(6*s+1))*N + (22*(2*s))*e := by
    calc
      N*(22*G) = 22*((c+s-1)*G) := by dsimp [N]; ac_rfl
      _ <= 22*((6*s+1)*(c+s-1)+2*s*e) := p
      _ = (22*(6*s+1))*N + (22*(2*s))*e := by
        dsimp [N]; rw [Nat.mul_add]; ac_rfl
  have q : N*(22*G) <= N*(29*D) := by
    calc
      N*(22*G) <= (22*(6*s+1))*N + (22*(2*s))*e := p'
      _ <= (29*D0)*N + (29*N)*e := Nat.add_le_add a b
      _ = N*(29*(D0+e)) := by rw [Nat.mul_add, Nat.mul_add]; ac_rfl
      _ <= N*(29*D) := Nat.mul_le_mul_left N d
  exact Nat.le_of_mul_le_mul_left q hN

/-- The high-core weight bound in the n >= 2c+1 regime. -/
theorem rank_large (c n e w G D : Nat)
    (hc : 4 <= c) (hn : 2*c+1 <= n)
    (he : 6*w <= e)
    (hG : G <= 3*n+2+e+w)
    (hD : 3*n-c-1+e <= D) : 22*G <= 29*D := by omega

/-- Codimension three outside the six-vertex exception. -/
theorem rank_three_large (n e w G D : Nat) (hn : 8 <= n)
    (he : 5*w <= e)
    (hG : G <= 3*n+2+e+w)
    (hD : 3*n-4+e <= D) : 22*G <= 29*D := by omega

/-- The exact projective-plane cap at n=6,c=3. -/
theorem rank_plane (e G D : Nat)
    (hG : 5*G <= 95+6*e) (hD : 14+e <= D) : 14*G <= 19*D := by omega

/-- Global all-characteristic and odd-characteristic scalar bounds. -/
theorem compare_records (G D : Nat) (h : 22*G <= 29*D) :
    14*G <= 19*D := by omega

#print axioms low_degree_survives
#print axioms core_size
#print axioms high_weight
#print axioms rank_small
#print axioms rank_large
#print axioms rank_three_large
#print axioms rank_plane
#print axioms compare_records
