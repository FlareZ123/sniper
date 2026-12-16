import PortFinal39
namespace PortRigidity39
set_option maxHeartbeats 2000000

def mark (a b : Nat) : Nat := if a=b then 1 else 0

theorem row_five (a b c d e : Nat) (ha : a<2) (hb : b<2) (hc : c<2)
    (hd : d<2) (he : e<2) : 4 ≤ mark a b + mark a c + mark a d + mark a e + mark b c + mark b d + mark b e + mark c d + mark c e + mark d e := by
  have h : ∀ a b c d e : Fin 2, 4 ≤ mark a.val b.val + mark a.val c.val + mark a.val d.val + mark a.val e.val + mark b.val c.val + mark b.val d.val + mark b.val e.val + mark c.val d.val + mark c.val e.val + mark d.val e.val := by decide +kernel
  exact h ⟨a,ha⟩ ⟨b,hb⟩ ⟨c,hc⟩ ⟨d,hd⟩ ⟨e,he⟩

theorem triangle_at_most_one (G : PortGraph) (a b c : Nat)
    (hn : [a,b,c].Nodup) (hab : G.E a b = true) (hbc : G.E b c = true)
    (hca : G.E c a = true) :
    mark (G.P a b) (G.P a c) + mark (G.P b a) (G.P b c) + mark (G.P c a) (G.P c b) ≤ 1 := by
  have hab' : a≠b := by
    intro h
    exact (List.nodup_cons.mp hn).1 (by simp [h])
  have hac' : a≠c := by
    intro h
    exact (List.nodup_cons.mp hn).1 (by simp [h])
  have hbc' : b≠c := by simpa using (List.nodup_cons.mp hn).2
  have hnac : [a,c,b].Nodup := by simp [List.nodup_cons,hab',hac',hbc'.symm]
  have hnbc : [b,c,a].Nodup := by simp [List.nodup_cons,hab'.symm,hbc',hac'.symm]
  by_cases h1 : G.P a b = G.P a c <;> by_cases h2 : G.P b a = G.P b c <;>
    by_cases h3 : G.P c a = G.P c b
  · exact False.elim (G.noTriangleTwo a b c hn hab hbc hca h1 h2)
  · exact False.elim (G.noTriangleTwo a b c hn hab hbc hca h1 h2)
  · exact False.elim (G.noTriangleTwo a c b hnac ((G.sym a c).trans hca)
      ((G.sym c b).trans hbc) ((G.sym b a).trans hab) h1.symm h3)
  · simp [mark,h1,h2,h3]
  · exact False.elim (G.noTriangleTwo b c a hnbc hbc hca hab h2.symm h3.symm)
  · simp [mark,h1,h2,h3]
  · simp [mark,h1,h2,h3]
  · simp [mark,h1,h2,h3]

attribute [local irreducible] mark

/-- K6 is impossible with two ports per block and at most one mark per triangle.
The 6 row inequalities and 20 triangle inequalities count each mark once. -/
theorem no_cubic_clique_six (G : PortGraph) (W : List Nat) (hN : W.Nodup)
    (hL : 6≤W.length) (hC : ∀ u∈W, Cubic G u)
    (hE : ∀ u∈W, ∀ v∈W, u≠v → G.E u v = true) : False := by
  let v (i : Fin 6) := W[i.val]'(by have := i.isLt; omega)
  have hmem (i : Fin 6) : v i∈W := List.getElem_mem _
  have hne (i j : Fin 6) (h : i≠j) : v i≠v j := by
    intro he
    apply h
    exact Fin.ext ((hN.getElem_inj).mp he)
  have hlink (i j : Fin 6) (h : i≠j) : G.E (v i) (v j) = true :=
    hE (v i) (hmem i) (v j) (hmem j) (hne i j h)
  have hport (i j : Fin 6) (h : i≠j) : G.P (v i) (v j) < 2 :=
    hC (v i) (hmem i) (v j) (hlink i j h)
  have hrow0 := row_five (G.P (v 0) (v 1)) (G.P (v 0) (v 2)) (G.P (v 0) (v 3)) (G.P (v 0) (v 4)) (G.P (v 0) (v 5))
    (hport 0 1 (by decide)) (hport 0 2 (by decide)) (hport 0 3 (by decide)) (hport 0 4 (by decide)) (hport 0 5 (by decide))
  have hrow1 := row_five (G.P (v 1) (v 0)) (G.P (v 1) (v 2)) (G.P (v 1) (v 3)) (G.P (v 1) (v 4)) (G.P (v 1) (v 5))
    (hport 1 0 (by decide)) (hport 1 2 (by decide)) (hport 1 3 (by decide)) (hport 1 4 (by decide)) (hport 1 5 (by decide))
  have hrow2 := row_five (G.P (v 2) (v 0)) (G.P (v 2) (v 1)) (G.P (v 2) (v 3)) (G.P (v 2) (v 4)) (G.P (v 2) (v 5))
    (hport 2 0 (by decide)) (hport 2 1 (by decide)) (hport 2 3 (by decide)) (hport 2 4 (by decide)) (hport 2 5 (by decide))
  have hrow3 := row_five (G.P (v 3) (v 0)) (G.P (v 3) (v 1)) (G.P (v 3) (v 2)) (G.P (v 3) (v 4)) (G.P (v 3) (v 5))
    (hport 3 0 (by decide)) (hport 3 1 (by decide)) (hport 3 2 (by decide)) (hport 3 4 (by decide)) (hport 3 5 (by decide))
  have hrow4 := row_five (G.P (v 4) (v 0)) (G.P (v 4) (v 1)) (G.P (v 4) (v 2)) (G.P (v 4) (v 3)) (G.P (v 4) (v 5))
    (hport 4 0 (by decide)) (hport 4 1 (by decide)) (hport 4 2 (by decide)) (hport 4 3 (by decide)) (hport 4 5 (by decide))
  have hrow5 := row_five (G.P (v 5) (v 0)) (G.P (v 5) (v 1)) (G.P (v 5) (v 2)) (G.P (v 5) (v 3)) (G.P (v 5) (v 4))
    (hport 5 0 (by decide)) (hport 5 1 (by decide)) (hport 5 2 (by decide)) (hport 5 3 (by decide)) (hport 5 4 (by decide))
  have hn012 : [v 0,v 1,v 2].Nodup := by
    simp [List.nodup_cons,hne 0 1 (by decide),hne 0 2 (by decide),hne 1 2 (by decide)]
  have ht012 := triangle_at_most_one G (v 0) (v 1) (v 2) hn012
    (hlink 0 1 (by decide)) (hlink 1 2 (by decide)) (hlink 2 0 (by decide))
  have hn013 : [v 0,v 1,v 3].Nodup := by
    simp [List.nodup_cons,hne 0 1 (by decide),hne 0 3 (by decide),hne 1 3 (by decide)]
  have ht013 := triangle_at_most_one G (v 0) (v 1) (v 3) hn013
    (hlink 0 1 (by decide)) (hlink 1 3 (by decide)) (hlink 3 0 (by decide))
  have hn014 : [v 0,v 1,v 4].Nodup := by
    simp [List.nodup_cons,hne 0 1 (by decide),hne 0 4 (by decide),hne 1 4 (by decide)]
  have ht014 := triangle_at_most_one G (v 0) (v 1) (v 4) hn014
    (hlink 0 1 (by decide)) (hlink 1 4 (by decide)) (hlink 4 0 (by decide))
  have hn015 : [v 0,v 1,v 5].Nodup := by
    simp [List.nodup_cons,hne 0 1 (by decide),hne 0 5 (by decide),hne 1 5 (by decide)]
  have ht015 := triangle_at_most_one G (v 0) (v 1) (v 5) hn015
    (hlink 0 1 (by decide)) (hlink 1 5 (by decide)) (hlink 5 0 (by decide))
  have hn023 : [v 0,v 2,v 3].Nodup := by
    simp [List.nodup_cons,hne 0 2 (by decide),hne 0 3 (by decide),hne 2 3 (by decide)]
  have ht023 := triangle_at_most_one G (v 0) (v 2) (v 3) hn023
    (hlink 0 2 (by decide)) (hlink 2 3 (by decide)) (hlink 3 0 (by decide))
  have hn024 : [v 0,v 2,v 4].Nodup := by
    simp [List.nodup_cons,hne 0 2 (by decide),hne 0 4 (by decide),hne 2 4 (by decide)]
  have ht024 := triangle_at_most_one G (v 0) (v 2) (v 4) hn024
    (hlink 0 2 (by decide)) (hlink 2 4 (by decide)) (hlink 4 0 (by decide))
  have hn025 : [v 0,v 2,v 5].Nodup := by
    simp [List.nodup_cons,hne 0 2 (by decide),hne 0 5 (by decide),hne 2 5 (by decide)]
  have ht025 := triangle_at_most_one G (v 0) (v 2) (v 5) hn025
    (hlink 0 2 (by decide)) (hlink 2 5 (by decide)) (hlink 5 0 (by decide))
  have hn034 : [v 0,v 3,v 4].Nodup := by
    simp [List.nodup_cons,hne 0 3 (by decide),hne 0 4 (by decide),hne 3 4 (by decide)]
  have ht034 := triangle_at_most_one G (v 0) (v 3) (v 4) hn034
    (hlink 0 3 (by decide)) (hlink 3 4 (by decide)) (hlink 4 0 (by decide))
  have hn035 : [v 0,v 3,v 5].Nodup := by
    simp [List.nodup_cons,hne 0 3 (by decide),hne 0 5 (by decide),hne 3 5 (by decide)]
  have ht035 := triangle_at_most_one G (v 0) (v 3) (v 5) hn035
    (hlink 0 3 (by decide)) (hlink 3 5 (by decide)) (hlink 5 0 (by decide))
  have hn045 : [v 0,v 4,v 5].Nodup := by
    simp [List.nodup_cons,hne 0 4 (by decide),hne 0 5 (by decide),hne 4 5 (by decide)]
  have ht045 := triangle_at_most_one G (v 0) (v 4) (v 5) hn045
    (hlink 0 4 (by decide)) (hlink 4 5 (by decide)) (hlink 5 0 (by decide))
  have hn123 : [v 1,v 2,v 3].Nodup := by
    simp [List.nodup_cons,hne 1 2 (by decide),hne 1 3 (by decide),hne 2 3 (by decide)]
  have ht123 := triangle_at_most_one G (v 1) (v 2) (v 3) hn123
    (hlink 1 2 (by decide)) (hlink 2 3 (by decide)) (hlink 3 1 (by decide))
  have hn124 : [v 1,v 2,v 4].Nodup := by
    simp [List.nodup_cons,hne 1 2 (by decide),hne 1 4 (by decide),hne 2 4 (by decide)]
  have ht124 := triangle_at_most_one G (v 1) (v 2) (v 4) hn124
    (hlink 1 2 (by decide)) (hlink 2 4 (by decide)) (hlink 4 1 (by decide))
  have hn125 : [v 1,v 2,v 5].Nodup := by
    simp [List.nodup_cons,hne 1 2 (by decide),hne 1 5 (by decide),hne 2 5 (by decide)]
  have ht125 := triangle_at_most_one G (v 1) (v 2) (v 5) hn125
    (hlink 1 2 (by decide)) (hlink 2 5 (by decide)) (hlink 5 1 (by decide))
  have hn134 : [v 1,v 3,v 4].Nodup := by
    simp [List.nodup_cons,hne 1 3 (by decide),hne 1 4 (by decide),hne 3 4 (by decide)]
  have ht134 := triangle_at_most_one G (v 1) (v 3) (v 4) hn134
    (hlink 1 3 (by decide)) (hlink 3 4 (by decide)) (hlink 4 1 (by decide))
  have hn135 : [v 1,v 3,v 5].Nodup := by
    simp [List.nodup_cons,hne 1 3 (by decide),hne 1 5 (by decide),hne 3 5 (by decide)]
  have ht135 := triangle_at_most_one G (v 1) (v 3) (v 5) hn135
    (hlink 1 3 (by decide)) (hlink 3 5 (by decide)) (hlink 5 1 (by decide))
  have hn145 : [v 1,v 4,v 5].Nodup := by
    simp [List.nodup_cons,hne 1 4 (by decide),hne 1 5 (by decide),hne 4 5 (by decide)]
  have ht145 := triangle_at_most_one G (v 1) (v 4) (v 5) hn145
    (hlink 1 4 (by decide)) (hlink 4 5 (by decide)) (hlink 5 1 (by decide))
  have hn234 : [v 2,v 3,v 4].Nodup := by
    simp [List.nodup_cons,hne 2 3 (by decide),hne 2 4 (by decide),hne 3 4 (by decide)]
  have ht234 := triangle_at_most_one G (v 2) (v 3) (v 4) hn234
    (hlink 2 3 (by decide)) (hlink 3 4 (by decide)) (hlink 4 2 (by decide))
  have hn235 : [v 2,v 3,v 5].Nodup := by
    simp [List.nodup_cons,hne 2 3 (by decide),hne 2 5 (by decide),hne 3 5 (by decide)]
  have ht235 := triangle_at_most_one G (v 2) (v 3) (v 5) hn235
    (hlink 2 3 (by decide)) (hlink 3 5 (by decide)) (hlink 5 2 (by decide))
  have hn245 : [v 2,v 4,v 5].Nodup := by
    simp [List.nodup_cons,hne 2 4 (by decide),hne 2 5 (by decide),hne 4 5 (by decide)]
  have ht245 := triangle_at_most_one G (v 2) (v 4) (v 5) hn245
    (hlink 2 4 (by decide)) (hlink 4 5 (by decide)) (hlink 5 2 (by decide))
  have hn345 : [v 3,v 4,v 5].Nodup := by
    simp [List.nodup_cons,hne 3 4 (by decide),hne 3 5 (by decide),hne 4 5 (by decide)]
  have ht345 := triangle_at_most_one G (v 3) (v 4) (v 5) hn345
    (hlink 3 4 (by decide)) (hlink 4 5 (by decide)) (hlink 5 3 (by decide))
  omega

#print axioms row_five
#print axioms no_cubic_clique_six
end PortRigidity39
