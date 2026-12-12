import Std

/- Arithmetic cores for the protected-cluster adversary.  The path embedding,
   reveal strategy, and cardinality inequalities are in the manuscript. -/
namespace ClusterLoss

theorem endpoint_loss (r R d c : Int) (hR : R <= r)
    (hc : c <= R-d+1) : d <= r-c+1 := by omega

theorem overlap_loss (R d u v : Int) (_huv : u <= v)
    (hd : v-u <= 2*R-d) : d+1 <= (u+R)-(v-R)+1 := by omega

theorem fresh_pool (q h L k t : Nat) (ht : 1 <= t)
    (hth : t <= h) (_hhq : h <= q)
    (hpool : k*h+h*h <= (q-h+1)*L) :
    k*(t-1)+t*t+k <= (q-h+1)*L := by
  have ht' : (t-1).succ=t := by omega
  have hk : k*t <= k*h := Nat.mul_le_mul_left k hth
  have hb : t*t <= h*h := Nat.mul_le_mul hth hth
  have he : k*(t-1)+k=k*t := by
    rw [<- Nat.mul_succ, ht']
  omega

theorem last_deficit (e p k u g B : Int)
    (hp : 0 <= p) (hgood : u-1-B <= g)
    (hdef : 2*e+p*g <= k*u+u*u-2) :
    (p-k)*u-u*u+2*e-p+2 <= p*B := by
  have hm := Int.mul_le_mul_of_nonneg_left hgood hp
  rw [Int.mul_sub, Int.mul_sub] at hm
  rw [Int.sub_mul]
  omega

theorem deficit_coarse (e p k u h B : Int)
    (hu : 0 <= u) (huh : u <= h) (he : 0 <= e)
    (hdef : (p-k)*u-u*u+2*e-p+2 <= p*B) :
    (p-k-h)*u <= p*(B+1) := by
  have hm := Int.mul_le_mul_of_nonneg_right huh hu
  rw [Int.sub_mul, Int.sub_mul, Int.mul_add, Int.mul_one]
  rw [Int.sub_mul] at hdef
  rw [Int.mul_comm h u]
  rw [Int.mul_comm h u] at hm
  omega

theorem opened_coarse (L k u h B g C : Int)
    (hL : 0 <= L) (hu : 0 <= u) (huh : u <= h)
    (hcount : L*C <= L*u+k*u+u*u)
    (hgood : g <= C) (htot : h <= g+B) :
    L*h <= L*B+(L+k+h)*u := by
  have hm := Int.mul_le_mul_of_nonneg_left hgood hL
  have hg := Int.mul_le_mul_of_nonneg_left htot hL
  have hsq := Int.mul_le_mul_of_nonneg_right huh hu
  rw [Int.mul_add] at hg
  rw [Int.add_mul, Int.add_mul]
  rw [Int.mul_comm h u]
  rw [Int.mul_comm h u] at hsq
  omega

theorem combine_counts (L d0 C0 p h B u : Int)
    (hd : 0 <= d0) (hc : 0 <= C0)
    (h1 : L*h <= L*B+C0*u) (h2 : d0*u <= p*(B+1)) :
    (L*d0)*h <= (L*d0+p*C0)*B+p*C0 := by
  have h3 := Int.mul_le_mul_of_nonneg_left h1 hd
  have h4 := Int.mul_le_mul_of_nonneg_left h2 hc
  calc
    (L*d0)*h = d0*(L*h) := by ac_rfl
    _ <= d0*(L*B+C0*u) := h3
    _ = (L*d0)*B+C0*(d0*u) := by rw [Int.mul_add]; congr 1 <;> ac_rfl
    _ <= (L*d0)*B+C0*(p*(B+1)) := Int.add_le_add_left h4 _
    _ = (L*d0+p*C0)*B+p*C0 := by
      rw [Int.mul_add, Int.mul_one, Int.mul_add, Int.add_mul]
      rw [Int.mul_comm C0 p]
      ac_rfl

theorem no_open (A C h : Int) (hc : 0 <= C) (hh : 0 <= h) :
    A*h <= (A+C)*h+C := by
  rw [Int.add_mul]
  have := Int.mul_nonneg hc hh
  omega

theorem loss_sum (d : Nat) (xs : List (Nat × Nat × Nat))
    (h : forall x, x ∈ xs -> x.1 + d*x.2.2 <= x.2.1) :
    (xs.map (fun x => x.1)).sum + d*(xs.map (fun x => x.2.2)).sum
      <= (xs.map (fun x => x.2.1)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hrest := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    omega

#print axioms endpoint_loss
#print axioms overlap_loss
#print axioms fresh_pool
#print axioms last_deficit
#print axioms deficit_coarse
#print axioms opened_coarse
#print axioms combine_counts
#print axioms no_open
#print axioms loss_sum
end ClusterLoss
