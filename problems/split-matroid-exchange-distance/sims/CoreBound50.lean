import Std
namespace CoreBound50
set_option maxHeartbeats 0

/- All variables count actual rows, labels or witness slots. -/
theorem connector_free_core (U N o p j n : Nat)
    (hN : N + 4 ≤ 6*U)
    (hslots : N + 2*j ≤ 2*U + 4*o)
    (hunion : n + 2*o + p ≤ N + j) :
    n + p + 2 ≤ 4*U := by omega

theorem separated_core (U N o p H n : Nat)
    (hN : N + 4 ≤ 6*U) (hH : N = H+o+p)
    (hcore : n ≤ H) (hstable : 4*H ≤ 8*U+3*o) (ho : o ≤ 2*U) :
    7*n + 3*p + 12 ≤ 26*U ∧ 2*n ≤ 7*U := by omega

/- With U=4, if n=12 and singleton holders are separated, the arithmetic
leaves three cases, up to switching endpoints. The geometric proof excludes
all three. Equalities in the N bound force all H rows double-paired;
therefore their count is even and a reverse p-witness is impossible. -/
theorem separated_twelve_cases
    (nx ny ox oy px py jx jy hx hy : Nat)
    (hn : nx ≤ ny) (hord : nx = ny → ox ≤ oy)
    (hNx : nx = hx+ox+px) (hNy : ny=hy+oy+py)
    (hevenx : nx%2=0) (heveny : ny%2=0)
    (hcapx : nx≤10) (hcapy : ny≤10)
    (hox : ox≤4) (hoy : oy≤4)
    (hjx : ox≤jx) (hjy : oy≤jy) (hJx : jx≤4) (hJy : jy≤4)
    (hslotx : nx+2*jx≤4+4*ox) (hsloty : ny+2*jy≤4+4*oy)
    (hcore : 12≤hx+hy) (hstable : 4*(hx+hy)≤32+3*(ox+oy))
    (heqx : nx+2*jx=4+4*ox → hx%2=0 ∧ py=0)
    (heqy : ny+2*jy=4+4*oy → hy%2=0 ∧ px=0) :
    (nx=8 ∧ ny=10 ∧ ox=2 ∧ oy=4 ∧ px=0 ∧ py=0 ∧ jx=2 ∧ jy=4) ∨
    (nx=10 ∧ ny=10 ∧ ox=3 ∧ oy=4 ∧ px=1 ∧ py=0 ∧ jx=3 ∧ jy=4) ∨
    (nx=10 ∧ ny=10 ∧ ox=4 ∧ oy=4 ∧ px=0 ∧ py=0 ∧ jx=4 ∧ jy=4) := by
  have hO : 6 ≤ ox+oy := by omega
  have hP : px+py ≤ 2 := by omega
  have hN : 18 ≤ nx+ny := by omega
  by_cases hn8 : nx=8
  · have hh : ny=10 ∧ px=0 ∧ py=0 ∧ hx+hy=12 ∧ ox+oy=6 := by omega
    obtain ⟨hny,hpx,hpy,hhH,hO6⟩:=hh
    by_cases h3 : oy=3
    · have hEq : ny+2*jy=4+4*oy := by omega
      have he := (heqy hEq).1
      omega
    · have h4 : oy=4 := by omega
      have hEq : nx+2*jx=4+4*ox := by omega
      left
      omega
  · have h10 : nx=10 ∧ ny=10 := by omega
    obtain ⟨hnx,hny⟩:=h10
    have ho3x : 3≤ox := by omega
    have ho3y : 3≤oy := by omega
    by_cases hx3 : ox=3
    · have hEq : nx+2*jx=4+4*ox := by omega
      have ⟨he,hpy⟩ := heqx hEq
      have hpx : px=1 := by omega
      by_cases hy3 : oy=3
      · have hEqY : ny+2*jy=4+4*oy := by omega
        have hh := (heqy hEqY).2
        omega
      · right; left; omega
    · right; right; omega

/- Arithmetic excluding n=12 when at least one endpoint has grouped
singleton holders of type (2,1,1). A type-(2,1,1) endpoint with N=8
must have p>=1, by the separate degree-one/parity lemma in the paper. -/
theorem grouped_twelve_impossible (nx ny ox oy px py jx jy hx hy : Nat)
    (hNx : nx=hx+ox+px) (hNy : ny=hy+oy+py)
    (hevenx : nx%2=0) (heveny : ny%2=0)
    (hcapx : nx≤8) (hcapy : ny≤10)
    (h8x : nx=8 → px≥1)
    (hslotx : nx+2*jx≤4+4*ox) (hsloty : ny+2*jy≤4+4*oy)
    (hcore : 12+2*(ox+oy)+(px+py)≤nx+ny+jx+jy)
    (_hjx : ox≤jx) (hjy : oy≤jy) (_hJx : jx≤4) (hJy : jy≤4)
    (hcase : (ny≤8 ∧ (ny=8 → py≥1)) ∨
      (oy≤4 ∧ (ny+2*jy=4+4*oy → hy%2=0 ∧ px=0))) : False := by
  have hN : 16+2*(px+py)≤nx+ny := by omega
  rcases hcase with ⟨hny,h8y⟩ | ⟨hoy,heqy⟩
  · have h : nx=8 ∧ ny=8 ∧ px=0 ∧ py=0 := by omega
    have hp := h8x h.1
    omega
  · by_cases hp : px+py=0
    · have h8 : nx≠8 := by intro h; have hp1:=h8x h; omega
      have hh : nx=6 ∧ ny=10 := by omega
      have heq : ny+2*jy=4+4*oy := by omega
      have he := (heqy heq).1
      omega
    · have hh : nx=8 ∧ ny=10 ∧ px+py=1 := by omega
      have heq : ny+2*jy=4+4*oy := by omega
      have hpx := (heqy heq).2
      have hp1 := h8x hh.1
      omega

#print axioms connector_free_core
#print axioms separated_core
#print axioms separated_twelve_cases
#print axioms grouped_twelve_impossible
end CoreBound50
