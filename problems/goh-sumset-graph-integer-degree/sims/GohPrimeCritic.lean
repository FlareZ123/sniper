import Std

namespace GohPrimeCritic

-- All inputs are necessary conditions of a counterexample over a prime field.
-- The analytic Cauchy-Davenport, Vosper, restricted-sumset and reflection
-- bridges are proved/cited in the accompanying manuscript, not assumed as axioms.
theorem small_parameters (p m n d s : Nat)
    (hp : p ≤ 19) (hm : 2 ≤ m) (hd : 3 ≤ d) (hn : d < n)
    (hbase : 2*m+n ≤ s) (hbad : s < m*d) (hcomp : s+d+1 ≤ p)
    (hover : m+n+d ≤ s ∨ 3*m+n-2 ≤ s)
    (hclique : d=n-1 → s+2*n-3 ≤ p)
    (hmatch : n%2=0 → n*d ≤ (p-s)*(n-2)+2) :
    p=19 ∧ m=5 ∧ n=4 ∧ d=3 ∧ s=14 := by
  have hmd : m+d≤8 := by omega
  have casesM : m=2 ∨ m=3 ∨ m=4 ∨ m=5 := by omega
  rcases casesM with h|h|h|h
  · subst m
    have he : d=6 ∧ n=7 ∧ s=11 := by omega
    obtain ⟨rfl,rfl,rfl⟩ := he
    have hh := hclique rfl
    omega
  · subst m
    have hD : d=4 ∨ d=5 := by omega
    rcases hD with hD|hD
    · subst d; omega
    · subst d
      have he : n=6 ∧ s=13 := by omega
      obtain ⟨rfl,rfl⟩ := he
      have hh := hclique rfl
      omega
  · subst m
    have he : d=4 ∧ (n=5 ∨ n=6) := by omega
    obtain ⟨rfl,hn'⟩ := he
    rcases hn' with hn'|hn'
    · subst n
      have hh := hclique rfl
      omega
    · subst n
      have hs : s=14 := by omega
      subst s
      have hh := hmatch rfl
      omega
  · subst m
    have he : d=3 ∧ n=4 ∧ s=14 := by omega
    obtain ⟨rfl,rfl,rfl⟩ := he
    have hh := hclique rfl
    omega

theorem order_lower (m n d s : Nat)
    (hm : 2≤m) (hd : 3≤d) (hn : d<n)
    (hbase : 2*m+n≤s) (hbad : s<m*d)
    (hover : m+n+d≤s ∨ 3*m+n-2≤s) : 9≤m+n := by
  by_cases h : 9≤m+n
  · exact h
  have casesM : m=2 ∨ m=3 ∨ m=4 := by omega
  rcases casesM with hM|hM|hM <;> subst m <;> omega

-- Normalized 4-clique {0,1,v,1+v} in Z/19.  Its five distinct
-- restricted sums must be the entire complement T (analytic proof).
def vertices (v : Nat) : List Nat := [0,1,v,(1+v)%19]
def colors (v : Nat) : List Nat := [1,v,(1+v)%19,(2+v)%19,(1+2*v)%19]
def pool (v : Nat) : List Nat :=
  (List.range 19).filter (fun b => !(colors v).contains ((2*b)%19) &&
    (vertices v).all (fun c => !(colors v).contains ((b+c)%19)))
def pairs (v : Nat) : List (Nat×Nat) :=
  if v=2 then [(6,14),(7,13),(8,16),(9,15)]
  else if v=9 then [(3,6),(4,7),(12,16),(13,17)]
  else if v=10 then [(3,7),(4,8),(13,16),(14,17)]
  else if v=17 then [(4,12),(5,11),(6,14),(7,13)] else []
def label (v b : Nat) : Nat := (pairs v).findIdx (fun z => z.1==b || z.2==b)

def checkPool (v : Nat) : Prop :=
  (pool v).length≤4 ∨
    ((pool v).all (fun b => decide (label v b<4)) = true ∧
     (pool v).all (fun b => (pool v).all (fun c =>
       b==c || label v b != label v c || (colors v).contains ((b+c)%19))) = true)

instance (v : Nat) : Decidable (checkPool v) := by unfold checkPool; infer_instance

theorem pool_certificate : ∀ v : Fin 19, 2≤v.val → v.val≤17 → checkPool v.val := by decide

theorem clique19_B_bound (v : Fin 19) (hv : 2≤v.val) (hv' : v.val≤17)
    (B : List Nat) (hB : B.Nodup) (hsub : B ⊆ pool v.val)
    (hpair : ∀ b∈B, ∀ c∈B, b≠c → (b+c)%19 ∉ colors v.val) :
    B.length≤4 := by
  rcases pool_certificate v hv hv' with h|⟨hc,he⟩
  · exact Nat.le_trans (hB.length_le_of_subset hsub) h
  · let f := label v.val
    have hmap : (B.map f).Nodup := by
      apply List.pairwise_map.mpr
      apply hB.imp_of_mem
      intro b c hb hcc hne heq
      have he' := List.all_eq_true.mp (List.all_eq_true.mp he b (hsub hb)) c (hsub hcc)
      have hn := hpair b hb c hcc hne
      simp [f] at heq
      simp [hne, heq, hn] at he'
    have hRange : B.map f ⊆ List.range 4 := by
      intro x hx
      obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hx
      have h := List.all_eq_true.mp hc b (hsub hb)
      exact List.mem_range.mpr (of_decide_eq_true h)
    simpa using hmap.length_le_of_subset hRange

-- Literal prime-23 witness, including distinct-vertex convention.
def sumMod (p : Nat) (A B : List Nat) : List Nat :=
  (A.flatMap (fun a => B.map (fun b => (a+b)%p))).eraseDups

def degMod (p : Nat) (A B C : List Nat) (c : Nat) : Nat :=
  (C.filter (fun y => y != c && !(sumMod p A B).contains ((c+y)%p))).length

def B23 : List Nat := [0,1,2,3]
def C23 : List Nat := [7,8,9,10,11]

theorem literal23 : (sumMod 23 (B23++C23) B23).length=15 ∧
    C23.map (degMod 23 (B23++C23) B23 C23)=[4,4,4,4,4] := by decide

#print axioms small_parameters
#print axioms order_lower
#print axioms pool_certificate
#print axioms clique19_B_bound
#print axioms literal23
end GohPrimeCritic
