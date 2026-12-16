import Std

namespace ForestAndBias2

-- Forest-height support and the two-envelope collision argument.
theorem width_one (lo hi h dl du hl hu : Int)
    (loBound : hu-du <= lo) (hiBound : hi <= hl+dl)
    (loH : lo <= h) (hHi : h <= hi)
    (slack : dl+du <= hu-hl+1) : 0 <= hi-lo ∧ hi-lo <= 1 := by omega

theorem offset_elimination (lo hi lo' hi' j : Int)
    (w1 : 0 <= hi-lo ∧ hi-lo <= 1)
    (w2 : 0 <= hi'-lo' ∧ hi'-lo' <= 1)
    (hlo : lo = lo'-j) (hhi : hi = hi'+j) : j = 0 := by omega

theorem unequal_height_opposite (lo hi x y : Int)
    (hx : lo <= x ∧ x <= hi) (hy : lo <= y ∧ y <= hi)
    (hw : hi-lo <= 1) (hlt : x<y) : y=x+1 ∧ x=lo ∧ y=hi := by omega

theorem slack_marker_becomes_tight (x y m dx dy : Int)
    (hxy : y=x+1) (hslack : dx=x-m+1)
    (hcode : dx=dy) : dy=y-m := by omega

theorem parent_depth_impossible (dx dy : Nat)
    (h1 : dx=dy+1) (h2 : dy=dx+1) : False := by omega

theorem projection_double_resolution (rx ry dx dy : Int)
    (h : rx+dx = ry+dy) : rx-ry = dy-dx := by omega

theorem active_hair_count (d c q : Nat)
    (hd : d <= 2*c) (hq : q <= c) : d+q <= 3*c := by omega

-- Port-biased normalized-code reconstruction.
theorem edge_coordinate (t L a v : Int)
    (ht : t <= L) (hv : L+a <= v) : min (t+a) (L-t+v) = t+a := by
  apply Int.min_eq_left
  omega

theorem strict_nearest (t s a b v w : Int)
    (hv : a < v) (hw : b < w) : min (t+a) (s+b) < min (t+v) (s+w) := by omega

theorem interior_cluster_separation (L t b a r e : Int)
    (ht : 1 <= t) (ha : 0 <= a) (hr : 0 <= r) (he : e <= 1) :
    L-2*t+b-a < L+b+2*r-e := by omega

theorem distinct_edge_first_exit (L s a a' b q : Int)
    (hs : 1 <= s) (ha : 0 <= a ∧ a <= 1) (ha' : 0 <= a' ∧ a' <= 1)
    (hq : q = L-2*s+b-a') : q < L+b-a := by omega

theorem distinct_edge_second_exit (L t a b w p : Int)
    (hw : b < w) (hp : p=L-2*t+b-a) : p < L-2*t+w-a := by omega

theorem distinct_edges_impossible (p q : Int) (hp : p<q) (hq : q<p) : False := by omega

theorem two_zero_position (t L a b : Int) (h : t+a=L-t+b) : 2*t=L+b-a := by omega

theorem radius_bias_unique (r s e f : Int)
    (he : 0 <= e ∧ e <= 1) (hf : 0 <= f ∧ f <= 1)
    (h : 2*r-e=2*s-f) : r=s ∧ e=f := by omega

theorem far_port_longer (r L a L' b w : Int)
    (hr : 0 < r) (hmin : L+a <= L'+b) (hw : b < w) :
    L+a < r+L+a ∧ L+a < L'+w := by omega

theorem unit_bias_port_bound (dist e beta : Int)
    (hb : e=beta)
    (hd : 1+beta <= dist) : e < dist := by omega

theorem alt_path_bias_bound (dist L bias : Int)
    (h : L+1 <= dist) (hb : bias <= 1) : L+bias <= dist := by omega

end ForestAndBias2

#print axioms ForestAndBias2.width_one
#print axioms ForestAndBias2.offset_elimination
#print axioms ForestAndBias2.unequal_height_opposite
#print axioms ForestAndBias2.slack_marker_becomes_tight
#print axioms ForestAndBias2.parent_depth_impossible
#print axioms ForestAndBias2.projection_double_resolution
#print axioms ForestAndBias2.active_hair_count
#print axioms ForestAndBias2.edge_coordinate
#print axioms ForestAndBias2.strict_nearest
#print axioms ForestAndBias2.interior_cluster_separation
#print axioms ForestAndBias2.distinct_edge_first_exit
#print axioms ForestAndBias2.distinct_edge_second_exit
#print axioms ForestAndBias2.distinct_edges_impossible
#print axioms ForestAndBias2.two_zero_position
#print axioms ForestAndBias2.radius_bias_unique
#print axioms ForestAndBias2.far_port_longer
#print axioms ForestAndBias2.unit_bias_port_bound
#print axioms ForestAndBias2.alt_path_bias_bound
