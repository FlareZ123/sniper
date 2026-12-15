import Std
namespace RankOnlyMAK51

def bit (p : Prop) [Decidable p] : Int := if p then 1 else 0
def K (a b u v : Int) : Int := bit (b < a ∧ v < a) + bit (v < u ∧ a < v)
def G (s x u v : Int) : Int := if x = s then 0 else K s x u v

theorem root_endpoint (s u v : Int) (_hsu : s ≠ u) (_hsv : s ≠ v) :
    G s u u v = bit (u < s ∧ v < s) + bit (s < u ∧ s < v ∧ v < u) := by
  unfold G K bit
  repeat' first | split | omega

theorem local_rank_identity (s u v : Int) (_hv : v ≠ s) :
    bit (v < u) + bit (u < s ∧ v < s) - bit (s < u ∧ s < v ∧ v < u) =
      bit (v < s) + bit (u < s ∧ v < s ∧ v < u) := by
  unfold bit
  repeat' first | split | omega

theorem local_rank_sum (s u v : Int) (_hv : v ≠ s) :
    bit (v < u) + bit (u < s ∧ v < s) + bit (s < u ∧ s < v ∧ v < u) =
      bit (v < s) + bit (u < s ∧ v < s ∧ v < u) + 2 * bit (s < u ∧ s < v ∧ v < u) := by
  have h := local_rank_identity s u v _hv
  omega

theorem crossing_lower (s t u v c cost : Int) (L R lam : Int → Int)
    (hr : R s ≤ R u) (hl : t ≤ v → L t ≤ L v)
    (hlam : 0 ≤ lam v) (h1 : c ≤ L t + R s)
    (h2 : v < t → c ≤ lam v + L v + R s)
    (hcost : lam v + L v + R u ≤ cost) : c ≤ cost := by
  by_cases h : t ≤ v
  · have hh := hl h
    omega
  · have hh := h2 (by omega)
    omega

def charge (s c u v e : Int) : Int :=
  e - c * bit (v < s ∧ s ≤ u) + c * bit (u < s ∧ s ≤ v)

theorem gauge_nonneg (s c u v e : Int) (hc : 0 ≤ c) (he : 0 ≤ e)
    (hcross : v < s ∧ s ≤ u → c ≤ e) : 0 ≤ charge s c u v e := by
  unfold charge bit
  split <;> split <;> simp_all <;> omega

def low (s x : Int) : Int := bit (x < s)

theorem gauge_edge (s c u v e : Int) :
    charge s c u v e = e + c * low s u - c * low s v := by
  unfold charge low bit
  split <;> split <;> split <;> split <;> simp_all <;> omega

def pathCost (cost : Int → Int → Int) (s : Int) : List Int → Int
  | [] => 0
  | v :: vs => cost s v + pathCost cost v vs

def endpoint (s : Int) : List Int → Int
  | [] => s
  | v :: vs => endpoint v vs

theorem path_reweight (C : Int → Int → Int) (p : Int → Int) (s : Int) (xs : List Int) :
    pathCost (fun u v => C u v + p u - p v) s xs =
      pathCost C s xs + p s - p (endpoint s xs) := by
  induction xs generalizing s with
  | nil => simp [pathCost, endpoint]
  | cons v vs ih =>
    simp only [pathCost, endpoint, ih]
    omega

theorem gauge_path (C : Int → Int → Int) (s c : Int) (xs : List Int)
    (ht : endpoint s xs < s) :
    pathCost (fun u v => charge s c u v (C u v)) s xs = pathCost C s xs - c := by
  have hfun : (fun u v => charge s c u v (C u v)) =
      (fun u v => C u v + c * low s u - c * low s v) := by
    funext u v
    exact gauge_edge s c u v (C u v)
  rw [hfun, path_reweight]
  simp [low, bit, ht]

#print axioms root_endpoint
#print axioms local_rank_sum
#print axioms crossing_lower
#print axioms gauge_nonneg
#print axioms gauge_edge
#print axioms gauge_path
end RankOnlyMAK51
