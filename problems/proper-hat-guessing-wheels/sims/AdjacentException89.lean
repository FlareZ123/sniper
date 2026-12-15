import Std
namespace AdjacentException89
theorem pairCountBound : ∀ n : Fin 7, 2*n.val ≤ n.val*(n.val-1)/2+3 := by decide
theorem aggregate (missInc pairGaps : Nat) (h1 : 168≤missInc) (h2 : 2*missInc≤pairGaps+3*56) : 168≤pairGaps := by omega
theorem singletonColumns (one others hits : Nat) (hc : one+others=168) (hlo : one+2*others≤hits) (hi : hits≤280) : 56≤one := by omega
theorem oddHeavy (light heavy : Nat) (h1 : 168≤light+heavy) (h2 : light≤144) : 24≤heavy := by omega
theorem evenHeavy (light heavy : Nat) (h1 : 168≤light+heavy) (h2 : light≤96) : 72≤heavy := by omega
theorem oddCols (gaps cols : Nat) (h1 : 24≤gaps) (h2 : gaps≤5*cols) : 5≤cols := by omega
theorem evenCols (gaps cols : Nat) (h1 : 72≤gaps) (h2 : gaps≤5*cols) : 15≤cols := by omega
theorem evenDup (cols dup : Nat) (h1 : 15≤cols) (h2 : cols≤6*dup) : 3≤dup := by omega
end AdjacentException89
