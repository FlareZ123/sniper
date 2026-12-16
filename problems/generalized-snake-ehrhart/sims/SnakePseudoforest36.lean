import Std

/-! Arithmetic core of the pseudoforest width-two order-polynomial lemma.
The graph, matching and order-polynomial identities in the accompanying
manuscript are proved analytically; the exact scalar inequalities below
are independently kernel checked. -/
namespace SnakePseudoforest36

-- Degree counts of a graph with equally many edges and vertices,
-- no isolated vertices, and maximum degree four.
theorem degreePairBudget (d n1 n2 n3 n4 : Int)
    (hv : d = n1+n2+n3+n4) (he : 2*d = n1+2*n2+3*n3+4*n4) :
    n2+3*n3+6*n4 = 2*d-(n2+n3) := by omega

-- Each 4-cycle contributes four vertices; those of degree 2 or 3
-- count in D, and each degree-4 vertex contributes two surplus edges.
theorem coreBudget (c D a2 a3 a4 bonus : Int)
    (ha : a2+a3+a4=4*c) (hD : a2+a3≤D)
    (hbonus : a3+2*a4≤bonus) (h4 : 0≤a4) (h3 : 0≤a3)
    (hc : 1≤c) : c+3≤D+bonus := by omega

-- Pair enumeration + weighted extension count, with C(d-2,2)
-- represented by T. No division in this part.
theorem pairExtension (d c D h2 h3 T bonus : Int)
    (hcount : h2=T+D-c-3)
    (hext : (d-3)*h2-3*h3=h2+bonus)
    (hbudget : c+3≤D+bonus) :
    T≤(d-3)*h2-3*h3 := by omega

-- The exact denominator cancellation in the first four terms.
-- A=(d-1)(d-2)/2, B=(d-3)A/3, T=(d-3)(d-2)/2.
theorem normalizedPair (d h2 h3 A B T : Rat)
    (hd : 3<d) (hA : 0<A) (hB : 0<B)
    (ha : 2*A=(d-1)*(d-2)) (hb : 3*B=(d-3)*A)
    (ht : 2*T=(d-3)*(d-2)) (hext : T≤(d-3)*h2-3*h3) :
    0≤1-d/(d-1)+h2/A-h3/B := by
  have hd1 : 0<d-1 := by grind
  have hd3 : 0<d-3 := by grind
  have hAn : A≠0 := by grind
  have hBn : B≠0 := by grind
  have hdn : d-1≠0 := by grind
  have he : (d-1)*T=(d-3)*A := by grind
  have hb2 := Rat.div_mul_cancel (a := h2) hAn
  have hb3 := Rat.div_mul_cancel (a := h3) hBn
  have hbd := Rat.div_mul_cancel (a := d) hdn
  have hm := Rat.mul_le_mul_of_nonneg_right hext (show 0≤d-1 by grind)
  have heq : ((d-3)*h2-3*h3)*(d-1) = ((h2/A-h3/B)*(d-1))*((d-3)*A) := by grind
  have hq : (d-3)*A≤((h2/A-h3/B)*(d-1))*((d-3)*A) := by grind
  have hcancel : 1≤(h2/A-h3/B)*(d-1) := by
    apply Rat.le_of_mul_le_mul_right (c := (d-3)*A) _ (Rat.mul_pos hd3 hA)
    simpa using hq
  apply Rat.le_of_mul_le_mul_right (c := d-1) _ hd1
  have hfinal : (1-d/(d-1)+h2/A-h3/B)*(d-1) = (h2/A-h3/B)*(d-1)-1 := by grind
  grind

def alt : List Rat → Rat
  | [] => 0
  | x::xs => x-alt xs

theorem altBounds (l : List Rat) (hn : ∀ a ∈ l, 0≤a)
    (hd : l.Pairwise (fun a b => b≤a)) :
    0≤alt l ∧ alt l≤l.headD 0 := by
  induction l with
  | nil => simp [alt]
  | cons a l ih =>
    have hp := List.pairwise_cons.mp hd
    have ha := hn a (by simp)
    have ht := ih (fun x hx => hn x (by simp [hx])) hp.2
    have hh : l.headD 0 ≤ a := by
      cases l with
      | nil => simpa using ha
      | cons b ls => exact hp.1 b (by simp)
    simp only [alt,List.headD_cons]
    grind

theorem fourTermRepair (a b c d : Rat) (l : List Rat)
    (h : 0≤a-b+c-d) (hn : ∀ x ∈ l, 0≤x)
    (hd : l.Pairwise (fun x y => y≤x)) :
    0≤alt (a::b::c::d::l) := by
  have ht := (altBounds l hn hd).1
  simp [alt]
  grind

#print axioms degreePairBudget
#print axioms coreBudget
#print axioms pairExtension
#print axioms normalizedPair
#print axioms altBounds
#print axioms fourTermRepair
end SnakePseudoforest36
