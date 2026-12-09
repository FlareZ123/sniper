import Std.Tactic

/-! A formal local shortcut obstruction for adjacent triangles at minimum
junction depth five. The interfaces are graph-metric consequences explained
in the accompanying manuscript, not assumed global classification results. -/
namespace DepthFive19

structure Metric (V : Type) where
  adj : V → V → Prop
  d : V → V → Nat
  sym : ∀ x y, d x y = d y x
  zero : ∀ x y, d x y = 0 ↔ x = y
  tri : ∀ x y z, d x z ≤ d x y + d y z
  edge : ∀ x y, adj x y ↔ d x y = 1
  step : ∀ x y, x ≠ y → ∃ z, adj x z ∧ d z y + 1 = d x y
  unique : ∀ x y z w, adj x z → adj x w →
    d z y + 1 = d x y → d w y + 1 = d x y → z = w

namespace Metric
variable {V : Type} (M : Metric V)

theorem adj_sym {x y : V} (h : M.adj x y) : M.adj y x := by
  apply (M.edge y x).2
  rw [M.sym y x]
  exact (M.edge x y).1 h

theorem edge_bound {x y : V} (h : M.adj x y) : M.d x y ≤ 1 := by
  have := (M.edge x y).1 h
  omega

theorem two_step {x y : V} (h : M.d x y = 2) : ∃ z, M.adj x z ∧ M.adj z y := by
  have hn : x ≠ y := by
    intro he
    have := (M.zero x y).2 he
    omega
  obtain ⟨z, hz, hd⟩ := M.step x y hn
  exact ⟨z, hz, (M.edge z y).2 (by omega)⟩

-- If two distinct first edges each lead to a length-six walk, geodeticity
-- forces a strict shortcut. The supplied bounds are proved from literal edges.
theorem shortcut {u v p f : V} (hp : M.adj u p) (hf : M.adj u f)
    (hne : p ≠ f) (hpv : M.d p v ≤ 5) (hfv : M.d f v ≤ 5) : M.d u v ≤ 5 := by
  have a := M.tri u p v
  have b := M.tri u f v
  have ap := (M.edge u p).1 hp
  have af := (M.edge u f).1 hf
  by_cases hn : M.d u v ≤ 5
  · exact hn
  · have h1 : M.d p v + 1 = M.d u v := by omega
    have h2 : M.d f v + 1 = M.d u v := by omega
    exact False.elim (hne (M.unique u v p f hp hf h1 h2))

end Metric

/-- Relative to one triangle, `none` is an equidistant junction. Sector labels
are 0,1,2. The minimum junction depth in this file is five. -/
structure Sectors {V : Type} (M : Metric V) where
  sec : V → Option (Fin 3)
  dep : V → Nat
  lip : ∀ x y, dep x ≤ dep y + M.d x y
  minJ : ∀ z, sec z = none → 5 ≤ dep z
  cross : ∀ x y i j, M.adj x y → sec x = some i → sec y = some j → i ≠ j →
    dep x = 0 ∧ dep y = 0
  jneighbor : ∀ z w, sec z = none → M.adj z w →
    (∃ i, sec w = some i) ∧ dep w + 1 = dep z
  jsectorUnique : ∀ z x y i, sec z = none → M.adj z x → M.adj z y →
    sec x = some i → sec y = some i → x = y
  minNeighborUnique : ∀ r e f, M.adj r e → M.adj r f →
    sec e = none → sec f = none → dep e = 5 → dep f = 5 → e = f

namespace Sectors
variable {V : Type} {M : Metric V} (P : Sectors M)

/-- A shortest route between distinct sectors crosses a root edge or contains
an actual junction on a geodesic. This is proved by distance induction. -/
theorem separator (x y : V) (i j : Fin 3) (hx : P.sec x = some i)
    (hy : P.sec y = some j) (hij : i ≠ j) :
    P.dep x + P.dep y + 1 ≤ M.d x y ∨
    ∃ z, P.sec z = none ∧ M.d x z + M.d z y = M.d x y := by
  have go : ∀ n : Nat, ∀ x y : V, M.d x y = n →
      ∀ i j : Fin 3, P.sec x = some i → P.sec y = some j → i ≠ j →
      P.dep x + P.dep y + 1 ≤ M.d x y ∨
      ∃ z, P.sec z = none ∧ M.d x z + M.d z y = M.d x y := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro x y hd i j hx hy hij
      have hxy : x ≠ y := by
        intro he
        subst y
        have hs : some i = some j := hx.symm.trans hy
        exact hij (Option.some.inj hs)
      obtain ⟨w, hw, hwd⟩ := M.step x y hxy
      have hed := (M.edge x w).1 hw
      have hlt : M.d w y < n := by omega
      cases hs : P.sec w with
      | none =>
        right
        exact ⟨w, hs, by omega⟩
      | some a =>
        by_cases hai : a = i
        · subst a
          obtain h | ⟨z, hz, hdz⟩ := ih (M.d w y) hlt w y rfl i j hs hy hij
          · left
            have lip := P.lip x w
            omega
          · right
            refine ⟨z, hz, ?_⟩
            have t1 := M.tri x w z
            have t2 := M.tri x z y
            omega
        · left
          have hh := P.cross x w i a hw hx hs (Ne.symm hai)
          have lip := P.lip y w
          have sym := M.sym y w
          omega
  exact go (M.d x y) x y rfl i j hx hy hij

/-- Uniform separator lower bound for endpoints of depth sum at most ten. -/
theorem crossBound {x y : V} {i j : Fin 3} (hx : P.sec x = some i)
    (hy : P.sec y = some j) (hij : i ≠ j) (L : Nat)
    (hroot : L ≤ P.dep x + P.dep y + 1)
    (hjunc : L + P.dep x + P.dep y ≤ 10) : L ≤ M.d x y := by
  obtain h | ⟨z, hz, hd⟩ := P.separator x y i j hx hy hij
  · omega
  · have hm := P.minJ z hz
    have l1 := P.lip z x
    have l2 := P.lip z y
    have s := M.sym z x
    omega

/-- A near-shortest route across sectors must pass a depth-five junction. -/
theorem crossNear {x y : V} {i j : Fin 3} (hx : P.sec x = some i)
    (hy : P.sec y = some j) (hij : i ≠ j) (N : Nat)
    (hd : M.d x y ≤ N) (hroot : N < P.dep x + P.dep y + 1)
    (hdepth : N + P.dep x + P.dep y < 12) :
    ∃ z, P.sec z = none ∧ P.dep z = 5 ∧ M.d x z + M.d z y = M.d x y := by
  obtain h | ⟨z, hz, hdz⟩ := P.separator x y i j hx hy hij
  · omega
  · have hm := P.minJ z hz
    have l1 := P.lip z x
    have l2 := P.lip z y
    have s := M.sym z x
    exact ⟨z, hz, by omega, hdz⟩

/-- Any vertex next to a junction and to a positive-depth sector vertex lies
in that same sector, unless it is a root (excluded by the depth premise). -/
theorem commonNeighborSector {e w v : V} {i : Fin 3}
    (he : P.sec e = none) (hew : M.adj e w) (hwv : M.adj w v)
    (hv : P.sec v = some i) (hp : 0 < P.dep v) : P.sec w = some i := by
  obtain ⟨⟨j, hj⟩, _⟩ := P.jneighbor e w he hew
  by_cases hji : j = i
  · simpa [hji] using hj
  · have hc := P.cross w v j i hwv hj hv hji
    omega

end Sectors

/-- The literal local configuration used for one crossed pair. It is not a
finite census: any adjacent-triangle configuration of minimum depth five
contains it, for each row and column of the eight-cycle. -/
structure Config {V : Type} {M : Metric V} (X Y : Sectors M) where
  i : Fin 3
  i' : Fin 3
  j : Fin 3
  k : Fin 3
  b : Fin 3
  ii : i ≠ i'
  jk : j ≠ k
  bj : b ≠ j
  bk : b ≠ k
  u : V
  u' : V
  p : V
  f : V
  f' : V
  g : V
  r : V
  r' : V
  s : V
  s' : V
  t : V
  t' : V
  e : V
  e' : V
  z : V
  z' : V
  xu : X.sec u = some i
  xu' : X.sec u' = some i
  xr : X.sec r = some i
  xr' : X.sec r' = some i
  xs : X.sec s = some i'
  xs' : X.sec s' = some i'
  xe : X.sec e = none
  xe' : X.sec e' = none
  xz : X.sec z = none
  xz' : X.sec z' = none
  xdu : X.dep u = 2
  xds : X.dep s = 4
  xde : X.dep e = 5
  xde' : X.dep e' = 5
  xdz : X.dep z = 5
  xdz' : X.dep z' = 5
  ydu : Y.dep u = 4
  yds : Y.dep s = 4
  ydr' : Y.dep r' = 4
  ydz : Y.dep z = 3
  ydz' : Y.dep z' = 3
  yu : Y.sec u = some b
  yu' : Y.sec u' = some b
  yr : Y.sec r = some j
  yr' : Y.sec r' = some j
  ys : Y.sec s = some j
  yz : Y.sec z = some k
  yz' : Y.sec z' = some k
  yf : Y.sec f = none
  yf' : Y.sec f' = none
  ydf : Y.dep f = 5
  ydf' : Y.dep f' = 5
  allE : ∀ a, X.sec a = none → X.dep a = 5 → a = e ∨ a = e' ∨ a = z ∨ a = z'
  epair : e ≠ e'
  fpair : f ≠ f'
  p_ne_f : p ≠ f
  -- First six-edge route: u,p,u',f',r',e',s.
  up : M.adj u p
  pu' : M.adj p u'
  u'f' : M.adj u' f'
  f'r' : M.adj f' r'
  r'e' : M.adj r' e'
  e's : M.adj e' s
  -- Second six-edge route: u,f,t,z,t',g,s.
  uf : M.adj u f
  ft : M.adj f t
  tz : M.adj t z
  zt' : M.adj z t'
  t'g : M.adj t' g
  gs : M.adj g s
  -- Other two edges of the paired cell matchings.
  fr : M.adj f r
  es' : M.adj e s'

namespace Config
variable {V : Type} {M : Metric V} {X Y : Sectors M} (C : Config X Y)

-- The two explicitly given walks force a shortcut.
theorem forcedShortcut : M.d C.u C.s ≤ 5 := by
  have a1 := M.edge_bound C.pu'
  have a2 := M.edge_bound C.u'f'
  have a3 := M.edge_bound C.f'r'
  have a4 := M.edge_bound C.r'e'
  have a5 := M.edge_bound C.e's
  have a6 := M.tri C.p C.u' C.s
  have a7 := M.tri C.u' C.f' C.s
  have a8 := M.tri C.f' C.r' C.s
  have a9 := M.tri C.r' C.e' C.s
  have b1 := M.edge_bound C.ft
  have b2 := M.edge_bound C.tz
  have b3 := M.edge_bound C.zt'
  have b4 := M.edge_bound C.t'g
  have b5 := M.edge_bound C.gs
  have b6 := M.tri C.f C.t C.s
  have b7 := M.tri C.t C.z C.s
  have b8 := M.tri C.z C.t' C.s
  have b9 := M.tri C.t' C.g C.s
  exact M.shortcut C.up C.uf C.p_ne_f (by omega) (by omega)

-- Every shortcut through the opposite column is too long.
theorem noOtherColumn (a : V) (ha : Y.sec a = some C.k) (hd : Y.dep a = 3) :
    6 ≤ M.d C.u a + M.d a C.s := by
  have l1 := Y.crossBound C.yu ha C.bk 3 (by rw [C.ydu, hd]; decide) (by rw [C.ydu, hd]; decide)
  have l2 := Y.crossBound C.ys ha C.jk 3 (by rw [C.yds, hd]; decide) (by rw [C.yds, hd]; decide)
  have sym := M.sym C.s a
  omega

-- A shortcut through e (the junction paired to f, not to g) forces the
-- horizontal cell edge in the opposite row.
theorem throughE (hd : M.d C.u C.e + M.d C.e C.s ≤ 5) : M.adj C.s C.s' := by
  have h1 := X.lip C.e C.u
  have sym := M.sym C.e C.u
  have d2 : M.d C.e C.s ≤ 2 := by rw [C.xde, C.xdu] at h1; omega
  have dn : M.d C.e C.s ≠ 0 := by
    intro hz
    have he := (M.zero C.e C.s).1 hz
    have hs := C.xe
    rw [he, C.xs] at hs
    contradiction
  have dnot1 : M.d C.e C.s ≠ 1 := by
    intro h
    have he := (M.edge C.e C.s).2 h
    have eq := X.minNeighborUnique C.s C.e C.e' (M.adj_sym he) (M.adj_sym C.e's)
      C.xe C.xe' C.xde C.xde'
    exact C.epair eq
  have dt : M.d C.e C.s = 2 := by omega
  obtain ⟨w, hew, hws⟩ := M.two_step dt
  have hs := X.commonNeighborSector C.xe hew hws C.xs (by rw [C.xds]; decide)
  have heq := X.jsectorUnique C.e w C.s' C.i' C.xe hew C.es' hs C.xs'
  rw [heq] at hws
  exact M.adj_sym hws

-- A shortcut through e' must approach it through its prescribed cell root.
theorem throughEPrime (hd : M.d C.u C.e' + M.d C.e' C.s ≤ 5) :
    M.d C.u C.r' ≤ 3 := by
  have hed := (M.edge C.e' C.s).1 C.e's
  have dn : C.e' ≠ C.u := by
    intro he
    have hs := C.xe'
    rw [he, C.xu] at hs
    contradiction
  obtain ⟨w, hw, hwd⟩ := M.step C.e' C.u dn
  have sw := M.sym w C.u
  have su := M.sym C.e' C.u
  have hdist : M.d C.u w ≤ 3 := by omega
  obtain ⟨⟨a, ha⟩, hdep⟩ := X.jneighbor C.e' w C.xe' hw
  have hdep4 : X.dep w = 4 := by rw [C.xde'] at hdep; omega
  have hai : a = C.i := by
    by_cases hn : a = C.i
    · exact hn
    · have hb := X.crossBound C.xu ha (Ne.symm hn) 4
        (by rw [C.xdu, hdep4]; decide) (by rw [C.xdu, hdep4]; decide)
      omega
  subst a
  have heq := X.jsectorUnique C.e' w C.r' C.i C.xe' hw (M.adj_sym C.r'e') ha C.xr'
  simpa [heq] using hdist

-- The remaining length-three cross-column route either uses f first or f'
-- last. Both force one of the two literal horizontal edges in this row.
theorem shortRow (hd : M.d C.u C.r' ≤ 3) : M.adj C.r C.r' ∨ M.adj C.u C.u' := by
  obtain ⟨a, ha, hdep, hsum⟩ := Y.crossNear C.yu C.yr' C.bj 3 hd
    (by rw [C.ydu, C.ydr']; decide) (by rw [C.ydu, C.ydr']; decide)
  have l1 := Y.lip a C.u
  have l2 := Y.lip a C.r'
  have s1 := M.sym a C.u
  rw [hdep, C.ydu] at l1
  rw [hdep, C.ydr'] at l2
  by_cases hfirst : M.d C.u a = 1
  · have hua := (M.edge C.u a).2 hfirst
    have eq := Y.minNeighborUnique C.u a C.f hua C.uf ha C.yf hdep C.ydf
    subst a
    have hle : M.d C.f C.r' ≤ 2 := by omega
    have hne0 : M.d C.f C.r' ≠ 0 := by omega
    have hne1 : M.d C.f C.r' ≠ 1 := by
      intro h
      have hf := (M.edge C.f C.r').2 h
      have hq := Y.minNeighborUnique C.r' C.f C.f' (M.adj_sym hf) (M.adj_sym C.f'r')
        C.yf C.yf' C.ydf C.ydf'
      exact C.fpair hq
    obtain ⟨w, hfw, hwr⟩ := M.two_step (show M.d C.f C.r' = 2 by omega)
    have hs := Y.commonNeighborSector C.yf hfw hwr C.yr' (by rw [C.ydr']; decide)
    have heq := Y.jsectorUnique C.f w C.r C.j C.yf hfw C.fr hs C.yr
    left
    simpa [heq] using hwr
  · have ha1 : M.d a C.r' = 1 := by omega
    have har := (M.edge a C.r').2 ha1
    have eq := Y.minNeighborUnique C.r' a C.f' (M.adj_sym har) (M.adj_sym C.f'r') ha C.yf' hdep C.ydf'
    subst a
    have h2 : M.d C.u C.f' = 2 := by omega
    obtain ⟨w, huw, hwf⟩ := M.two_step h2
    have hs := Y.commonNeighborSector C.yf' (M.adj_sym hwf) (M.adj_sym huw) C.yu (by rw [C.ydu]; decide)
    have heq := Y.jsectorUnique C.f' w C.u' C.b C.yf' (M.adj_sym hwf) (M.adj_sym C.u'f') hs C.yu'
    right
    simpa [heq] using huw

/-- Main new graph-metric implication: every row-column demand forces an
outward horizontal edge in that row or a horizontal cell in that column. -/
theorem horizontalDemand : M.adj C.u C.u' ∨ M.adj C.r C.r' ∨ M.adj C.s C.s' := by
  have hd := C.forcedShortcut
  obtain ⟨a, ha, hdep, hsum⟩ := X.crossNear C.xu C.xs C.ii 5 hd
    (by rw [C.xdu, C.xds]; decide) (by rw [C.xdu, C.xds]; decide)
  rcases C.allE a ha hdep with h | h | h | h
  · subst a
    exact Or.inr (Or.inr (C.throughE (by omega)))
  · subst a
    obtain hh | hh := C.shortRow (C.throughEPrime (by omega))
    · exact Or.inr (Or.inl hh)
    · exact Or.inl hh
  · subst a
    have := C.noOtherColumn C.z C.yz C.ydz
    omega
  · subst a
    have := C.noOtherColumn C.z' C.yz' C.ydz'
    omega

end Config

/-- Finite horizontal-edge incompatibility. `Cij` are the four cells;
`H0,H1` and `K0,K1` are outward pairs on the two sides. The demands follow
from `horizontalDemand` and its reflected instance. The four constraints
are the previously established crossed-path and uniqueness conditions. -/
theorem impossible (C00 C01 C10 C11 H0 H1 K0 K1 : Prop)
    (dH0a : H0 ∨ C00 ∨ C10) (dH0b : H0 ∨ C01 ∨ C11)
    (dK0a : K0 ∨ C00 ∨ C01) (dK0b : K0 ∨ C10 ∨ C11)
    (one : (C00 → ¬ C01 ∧ ¬ C10 ∧ ¬ C11) ∧
           (C01 → ¬ C10 ∧ ¬ C11) ∧ (C10 → ¬ C11))
    (noOut : (C00 ∨ C01 ∨ C10 ∨ C11) → ¬ H0 ∧ ¬ H1 ∧ ¬ K0 ∧ ¬ K1)
    (cross : H0 → K0 → C00) : False := by
  by_cases hH : H0
  · by_cases hK : K0
    · have hC := cross hH hK
      exact (noOut (Or.inl hC)).1 hH
    · rcases dK0a with hk | c00 | c01
      · exact hK hk
      · exact (noOut (Or.inl c00)).1 hH
      · exact (noOut (Or.inr (Or.inl c01))).1 hH
  · rcases dH0a with hh | c00 | c10
    · exact hH hh
    · rcases dH0b with hh | c01 | c11
      · exact hH hh
      · exact (one.1 c00).1 c01
      · exact (one.1 c00).2.2 c11
    · rcases dH0b with hh | c01 | c11
      · exact hH hh
      · exact (one.2.1 c01).1 c10
      · exact one.2.2 c10 c11

#print axioms Sectors.separator
#print axioms Sectors.crossBound
#print axioms Sectors.crossNear
#print axioms Config.forcedShortcut
#print axioms Config.throughE
#print axioms Config.throughEPrime
#print axioms Config.shortRow
#print axioms Config.horizontalDemand
#print axioms impossible
end DepthFive19
