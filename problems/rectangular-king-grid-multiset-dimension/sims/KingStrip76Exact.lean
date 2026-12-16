import KingStrip110Lower
import KingConstruct76

set_option maxHeartbeats 1000000
namespace KingStrip76Exact

-- Both independently written distance functions model the same signed
-- Chebyshev metric; this bridge is valid for every integer coordinate.
theorem metric_eq (p q : Int × Int) :
    KingUpper76.dist p.1 p.2 q.1 q.2 = KingStrip110.distance p q := by
  unfold KingUpper76.dist KingStrip110.distance KingStrip110.absI
  omega

theorem profile_eq (s : List (Int × Int)) (p : Int × Int) :
    KingUpper76.profile s p = KingStrip110.profile s p := by
  unfold KingUpper76.profile KingStrip110.profile
  apply List.map_congr_left
  intro q hq
  exact metric_eq p q

theorem resolves_iff (B L : Int) (s : List (Int × Int)) :
    KingUpper76.resolves B L s ↔ KingStrip110.resolves B L s := by
  unfold KingUpper76.resolves KingStrip110.resolves
  simp only [profile_eq, KingUpper76.box, KingStrip110.box]

/-- Exact optimum for every long/intermediate rectangular king grid of
height at least five, with no upper bound on width or height. The list
is literal and duplicate-free, and every competing literal list is
bounded below. This combines independently established lower and upper
bounds with a checked identification of the distance profiles. -/
theorem exact_long_strip (B L g : Int) (hg : 3≤g) (hgL : g≤L ∧ L≤g+1)
    (hgo : g%2=1) (hheight : 4≤L) (hB : 2*g+2≤B) :
    ∃ s : List (Int × Int), s.Nodup ∧ (∀ a∈s, KingStrip110.box B L a) ∧
      KingStrip110.resolves B L s ∧
      (s.length:Int)=max 5 (B/g+2+(if B%g>0 ∧ B%g%2=0 then 1 else 0)) ∧
      (∀ t : List (Int × Int), t.Nodup → (∀ a∈t, KingStrip110.box B L a) →
        KingStrip110.resolves B L t → s.length≤t.length) := by
  obtain ⟨s,hn,hbox,hres,hlen⟩ :=
    KingUpper76.long_strip_upper B L g hg hgo hgL hheight hB
  have he : (s.length:Int)=max 5 (B/g+2+(if B%g>0 ∧ B%g%2=0 then 1 else 0)) := hlen
  refine ⟨s,hn,hbox,(resolves_iff B L s).mp hres,he,?_⟩
  intro t ht hb hr
  have hlo := KingStrip110.long_strip_lower hg hgL hgo hB ht hb hr
  change max 5 (B/g+2+(if B%g>0 ∧ B%g%2=0 then 1 else 0))≤(t.length:Int) at hlo
  omega

#print axioms metric_eq
#print axioms profile_eq
#print axioms resolves_iff
#print axioms exact_long_strip
end KingStrip76Exact
