import Lean

/- Arithmetic kernel for the parity-overlap hole-charge proof (Agent31).
   This checks the scalar bounds only, not the additive-combinatorial lemmas. -/
namespace ParityOverlapAgent31

theorem overlap_bounds (q k c u lam : Int)
    (hc : 1 <= c) (hu : 0 <= u) (hb : k + c <= q + 2)
    (hl : lam = 2*k - 2 - 2*u) (hq : q <= lam) :
    k - 1 <= lam ∧ q + 2 <= 2*k ∧ 2*c <= q + 2 := by
  omega

theorem large_fibers_from_overlap (m q k c ki kj : Int)
    (hm : q + 2 <= m) (hk : k = ki + kj)
    (hi : 0 <= ki) (hj : 0 <= kj) (hic : ki <= c) (hjc : kj <= c)
    (hb : k + c <= q + 2) :
    k + ki <= m ∧ 2*k <= m + ki := by
  omega

theorem large_fibers_from_cross (m k c ki kj : Int)
    (hm : 3*c <= m) (hk : k = ki + kj)
    (hi : 0 <= ki) (hj : 0 <= kj) (hic : ki <= c) (hjc : kj <= c) :
    k + ki <= m ∧ 2*k <= m + ki := by
  omega

theorem opposite_end_collision (m k ki n n' : Int)
    (hm : k + ki <= m) (hn : n <= k - 1) (hn' : n' <= 2*ki)
    (hL : n + n' = m + ki - 1) :
    m = k + ki ∧ n = k - 1 ∧ n' = 2*ki := by
  omega

theorem cross_collision_impossible (k lam n n' : Int)
    (hl : k - 1 <= lam) (hn : n+n' = lam+1)
    (hh : n+n'+2 <= k) : False := by
  omega

theorem saturate_anchor (t k u mu mc anchor : Int)
    (hu : 0 <= u) (hinj : mu+mc <= k)
    (ha : anchor = 3*t-5+2*u+k-mu-mc)
    (hp : anchor <= 3*t-5) :
    u = 0 ∧ mu+mc = k ∧ anchor = 3*t-5 := by
  omega

theorem two_half_phases_impossible (t k a b : Int)
    (ht : k+7 < t) (ha : t-4 <= a) (hb : t-4 <= b)
    (hcap : a+b <= t+k-1) : False := by
  omega

theorem force_all_exteriors (t inner el ol eh oh : Int)
    (hinner : inner <= t-4) (hel : el <= 1) (hol : ol <= 1)
    (heh : eh <= 1) (hoh : oh <= 1)
    (ht : t = inner+el+ol+eh+oh) :
    inner = t-4 ∧ el=1 ∧ ol=1 ∧ eh=1 ∧ oh=1 := by
  omega

theorem different_step_half_pair (r k e : Int)
    (hr : 10 <= r) (hk : 0 <= k) (he : 0 <= e) (hke : k+e <= 1)
    (hpack : r <= k+4+2*e) : False := by
  omega

theorem different_step_integral_pair (t n k e vE vO : Int)
    (hn : 10 <= n) (hk : 0 <= k) (he : 0 <= e) (hke : k+e <= 1)
    (hE : vE <= t+k-n+2+e) (hO : vO <= k+3+3*e)
    (ht : t = vE+vO) : False := by
  omega

end ParityOverlapAgent31
