import Std

/-! Exact finite certificates for the bipartite terminal-factory seed and the
    generic two-color extension template. The selected and residual reachability
    conclusions are proved from checked physical-edge parent certificates. -/
namespace BipartiteFactoryAgent3
set_option maxRecDepth 10000
set_option maxHeartbeats 0

structure Edge where
  u : Nat
  v : Nat
  fixed : Bool
  tree : Bool
  deriving DecidableEq, Repr

def f (u v : Nat) (tree : Bool) : Edge := ⟨u,v,true,tree⟩
def e (u v : Nat) (tree : Bool) : Edge := ⟨u,v,false,tree⟩

def baseEdges : List Edge := [
  f 0 1 true, f 0 3 true, f 0 9 false, f 2 3 false,
  f 5 6 true, f 5 8 true, f 7 8 false, f 4 9 true,
  e 1 2 true, e 1 8 false, e 3 4 true, e 4 5 true,
  e 6 7 true, e 6 9 false]

-- Color c sources w,y; color 1-c sinks a,h,b,d. The only cross-copy
-- edges are the two residual undirected edges a_c--b_(1-c),h_c--d_(1-c).
def extCopy (o c p q : Nat) : List Edge :=
  let a := o+c; let w := o+2+c; let h := o+4+c
  let y := o+6+c; let b := o+8+c; let d := o+10+c
  [f p a true, f q a false, f p h false, f w h true,
   f w b false, f y b true, f w d true, f y d false,
   e a w true, e h y true, e a (o+8+(1-c)) false, e h (o+10+(1-c)) false]

def extEdges (o p0 p1 q0 q1 : Nat) : List Edge :=
  extCopy o 0 p0 q0 ++ extCopy o 1 p1 q1

def bridgeEdges (o r0 r1 s0 s1 : Nat) : List Edge :=
  [f r0 o false, f s0 o true, f r1 (o+1) false, f s1 (o+1) true, e o (o+1) false]

def seedEdges : List Edge := baseEdges ++ extEdges 10 2 7 0 5 ++
  extEdges 22 16 17 12 13 ++ extEdges 34 28 29 24 25 ++
  bridgeEdges 46 4 13 2 7 ++ bridgeEdges 48 4 17 12 5 ++
  bridgeEdges 50 2 7 4 29 ++ bridgeEdges 52 16 5 28 25
def seedColor : Array Bool := #[false, true, false, true, false, true, false, true, false, true, true, false, false, true, true, false, false, true, true, false, true, false, true, false, false, true, true, false, false, true, true, false, true, false, true, false, false, true, true, false, false, true, true, false, true, false, true, false, true, false, true, false, true, false]
def seedSource : Array Bool := #[true, false, true, false, true, true, false, true, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, true, true, false, false, true, true, false, false, false, false, false, false, false, false, false, false, false, false]
def seedBlock : Array Nat := #[0, 1, 1, 3, 3, 3, 6, 6, 1, 6, 10, 11, 10, 11, 14, 15, 14, 15, 11, 10, 15, 14, 22, 23, 22, 23, 26, 27, 26, 27, 23, 22, 27, 26, 34, 35, 34, 35, 38, 39, 38, 39, 35, 34, 39, 38, 46, 46, 48, 48, 50, 50, 52, 52]
def seedTreeParent : Array Nat := #[0, 0, 1, 0, 3, 4, 5, 6, 5, 4, 2, 7, 10, 11, 12, 13, 14, 15, 16, 17, 12, 13, 16, 17, 22, 23, 24, 25, 26, 27, 28, 29, 24, 25, 28, 29, 34, 35, 36, 37, 38, 39, 40, 41, 36, 37, 2, 7, 12, 5, 4, 29, 28, 25]
def seedResParent : Array Nat := #[0, 8, 14, 2, 46, 53, 9, 51, 7, 0, 0, 5, 18, 19, 21, 7, 20, 49, 11, 10, 15, 17, 12, 13, 30, 31, 16, 17, 32, 33, 23, 22, 27, 26, 24, 25, 42, 43, 28, 29, 44, 45, 35, 34, 39, 38, 47, 13, 4, 48, 2, 50, 16, 52]
def seedResRank : Array Nat := #[0, 17, 12, 13, 6, 21, 2, 15, 16, 1, 1, 22, 24, 3, 11, 16, 18, 9, 23, 2, 17, 10, 25, 4, 6, 27, 19, 10, 12, 21, 5, 26, 11, 20, 7, 28, 30, 9, 13, 22, 24, 15, 29, 8, 23, 14, 5, 4, 7, 8, 13, 14, 19, 20]

def incident (v : Nat) (x : Edge) : Bool := x.u == v || x.v == v
def degree (xs : List Edge) (v : Nat) : Nat := xs.countP (incident v)
def fixedIn (xs : List Edge) (v : Nat) : Nat := xs.countP (fun x => x.fixed && x.v == v)
def treeIn (xs : List Edge) (v : Nat) : Nat := xs.countP (fun x => x.tree && x.v == v)
def undDegree (xs : List Edge) (v : Nat) : Nat := xs.countP (fun x => !x.fixed && incident v x)
def treeArc (xs : List Edge) (u v : Nat) : Bool := xs.any (fun x => x.tree && x.u == u && x.v == v)
def resEdge (xs : List Edge) (u v : Nat) : Bool := xs.any (fun x => !x.tree && ((x.u == u && x.v == v) || (x.u == v && x.v == u)))

def c (v : Nat) : Bool := seedColor[v]!
def s (v : Nat) : Bool := seedSource[v]!
def block (v : Nat) : Nat := seedBlock[v]!
def tp (v : Nat) : Nat := seedTreeParent[v]!
def rp (v : Nat) : Nat := seedResParent[v]!
def rr (v : Nat) : Nat := seedResRank[v]!

theorem seed_size : seedEdges.length = 106 := by decide

theorem seed_edges : ∀ x ∈ seedEdges,
    x.u < x.v ∧ x.v < 54 ∧ c x.u ≠ c x.v ∧
    (x.fixed = true → s x.u = true ∧ s x.v = false) ∧
    (x.fixed = false → block x.u = block x.v) := by decide

theorem seed_simple : (seedEdges.map (fun x => (x.u,x.v))).Nodup := by decide

theorem seed_degrees : ∀ v : Fin 54,
    degree seedEdges v + (if v.val = 0 then 2 else 0) ≤ 6 ∧
    fixedIn seedEdges v ≤ 2 ∧
    treeIn seedEdges v = (if v.val = 0 then 0 else 1) ∧
    undDegree seedEdges v ≤ 2 ∧
    ((List.range 54).countP (fun u => block u == block v)) ≤ 3 := by decide

theorem seed_root : c 0 = false ∧ s 0 = true ∧ undDegree seedEdges 0 = 0 ∧
    fixedIn seedEdges 0 = 0 ∧ degree seedEdges 0 = 4 := by decide

theorem seed_spares : s 40 = true ∧ s 36 = true ∧ s 41 = true ∧ s 37 = true ∧
    c 40 = false ∧ c 36 = false ∧ c 41 = true ∧ c 37 = true ∧
    degree seedEdges 40 = 3 ∧ degree seedEdges 36 = 4 ∧
    degree seedEdges 41 = 3 ∧ degree seedEdges 37 = 4 := by decide

theorem seed_parent : ∀ v : Fin 54, v.val ≠ 0 →
    tp v < v.val ∧ treeArc seedEdges (tp v) v = true := by decide

theorem seed_res_parent : ∀ v : Fin 54, v.val ≠ 0 →
    rp v < 54 ∧ rr (rp v) < rr v ∧ resEdge seedEdges (rp v) v = true := by decide

inductive Reach (R : Nat → Nat → Prop) (s : Nat) : Nat → Prop
  | refl : Reach R s s
  | step {u v} : Reach R s u → R u v → Reach R s v

theorem reachByRank (n root : Nat) (R : Nat → Nat → Prop) (rank : Nat → Nat)
    (hp : ∀ v, v < n → v ≠ root → ∃ u, u < n ∧ rank u < rank v ∧ R u v) :
    ∀ v, v < n → Reach R root v := by
  have aux : ∀ k v, v < n → rank v = k → Reach R root v := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro v hv hk
      by_cases h : v = root
      · subst v; exact .refl
      · obtain ⟨u, hu, hlt, hstep⟩ := hp v hv h
        rw [hk] at hlt
        exact .step (ih (rank u) hlt u hu rfl) hstep
  intro v hv
  exact aux (rank v) v hv rfl

def Selected (xs : List Edge) (u v : Nat) : Prop :=
  ∃ x ∈ xs, x.tree = true ∧ x.u = u ∧ x.v = v

def Residual (xs : List Edge) (u v : Nat) : Prop :=
  ∃ x ∈ xs, x.tree = false ∧ ((x.u = u ∧ x.v = v) ∨ (x.u = v ∧ x.v = u))

theorem treeArc_sound {xs : List Edge} {u v : Nat} (h : treeArc xs u v = true) : Selected xs u v := by
  unfold treeArc at h
  obtain ⟨x, hx, hc⟩ := List.any_eq_true.mp h
  simp at hc
  exact ⟨x,hx,hc.1.1,hc.1.2,hc.2⟩

theorem resEdge_sound {xs : List Edge} {u v : Nat} (h : resEdge xs u v = true) : Residual xs u v := by
  unfold resEdge at h
  obtain ⟨x,hx,hc⟩ := List.any_eq_true.mp h
  simp at hc
  exact ⟨x,hx,hc.1,hc.2⟩

theorem seed_selected_reaches : ∀ v, v < 54 → Reach (Selected seedEdges) 0 v := by
  apply reachByRank 54 0 (Selected seedEdges) id
  intro v hv hne
  have h := seed_parent ⟨v,hv⟩ hne
  exact ⟨tp v, Nat.lt_trans h.1 hv, h.1, treeArc_sound h.2⟩

theorem seed_residual_reaches : ∀ v, v < 54 → Reach (Residual seedEdges) 0 v := by
  apply reachByRank 54 0 (Residual seedEdges) rr
  intro v hv hne
  have h := seed_res_parent ⟨v,hv⟩ hne
  exact ⟨rp v,h.1,h.2.1,resEdge_sound h.2.2⟩

-- One generic double-extension template: the four old source vertices are
-- numbered p0,p1,q0,q1=0,1,2,3. Translation to distinct old sources is
-- injective and keeps all fresh vertices later; hence no new repeated pair.
def extTemplate := extEdges 4 0 1 2 3
def extColor : Array Bool := #[false,true,false,true,true,false,false,true,true,false,false,true,true,false,true,false]
def extSource : Array Bool := #[true,true,true,true,false,false,true,true,false,false,true,true,false,false,false,false]
def ec (v : Nat) : Bool := extColor[v]!
def es (v : Nat) : Bool := extSource[v]!
-- Template selected parent for each new vertex (4..15); old vertices can
-- already have arbitrary selected parents in the old graph.
def extTP : Array Nat := #[0,0,0,0,0,1,4,5,6,7,8,9,10,11,6,7]
-- Residual parent paths terminate at one of the four old vertices.
def extRP : Array Nat := #[0,0,0,0,2,3,12,13,0,1,14,15,5,4,9,8]
def extRR : Array Nat := #[0,0,0,0,1,1,3,3,1,1,3,3,2,2,2,2]

theorem ext_edges : ∀ x ∈ extTemplate,
    x.u < x.v ∧ x.v < 16 ∧ ec x.u ≠ ec x.v ∧
    (x.fixed = true → es x.u = true ∧ es x.v = false) := by decide

theorem ext_simple : (extTemplate.map (fun x => (x.u,x.v))).Nodup := by decide

theorem ext_old_degrees : degree extTemplate 0 = 2 ∧ degree extTemplate 1 = 2 ∧
    degree extTemplate 2 = 1 ∧ degree extTemplate 3 = 1 ∧
    (∀ v : Fin 4, undDegree extTemplate v = 0 ∧ fixedIn extTemplate v = 0 ∧ treeIn extTemplate v = 0) := by decide

theorem ext_new_degrees : (∀ v : Fin 16, 4 ≤ v.val → degree extTemplate v ≤ 6 ∧
    fixedIn extTemplate v ≤ 2 ∧ treeIn extTemplate v = 1) ∧
    degree extTemplate 6 = 4 ∧ degree extTemplate 7 = 4 ∧
    degree extTemplate 10 = 3 ∧ degree extTemplate 11 = 3 := by decide

theorem ext_parent : ∀ v : Fin 16, 4 ≤ v.val →
    extTP[v.val]! < v.val ∧ treeArc extTemplate extTP[v.val]! v = true := by decide

theorem ext_res_parent : ∀ v : Fin 16, 4 ≤ v.val →
    extRP[v.val]! < 16 ∧ extRR[extRP[v.val]!]! < extRR[v.val]! ∧
    resEdge extTemplate extRP[v.val]! v = true := by decide

def extBlock : Array Nat := #[0,1,2,3,4,5,4,5,8,9,8,9,5,4,9,8]
theorem ext_und_blocks : (∀ x ∈ extTemplate, x.fixed = false → extBlock[x.u]! = extBlock[x.v]!) ∧
    (∀ v : Fin 16, (List.range 16).countP (fun u => extBlock[u]! == extBlock[v.val]!) ≤ 3) := by decide

/-- The extension attaches every fresh vertex to some old vertex in each of
    the two physical-edge relations; in any old connected residual/tree this
    proves connectivity. -/
theorem reachOldByRank (n old : Nat) (R : Nat → Nat → Prop) (rank : Nat → Nat)
    (hp : ∀ v, v < n → old ≤ v → ∃ u, u < n ∧ rank u < rank v ∧ R u v) :
    ∀ v, v < n → ∃ u, u < old ∧ Reach R u v := by
  have aux : ∀ k v, v < n → rank v = k → ∃ u, u < old ∧ Reach R u v := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro v hv hk
      by_cases h : v < old
      · exact ⟨v,h,.refl⟩
      · obtain ⟨u,hu,hlt,hR⟩ := hp v hv (by omega)
        rw [hk] at hlt
        obtain ⟨w,hw,hreach⟩ := ih (rank u) hlt u hu rfl
        exact ⟨w,hw,.step hreach hR⟩
  exact fun v hv => aux (rank v) v hv rfl

theorem ext_selected_reaches_old : ∀ v, v < 16 → ∃ u, u < 4 ∧ Reach (Selected extTemplate) u v := by
  apply reachOldByRank 16 4 (Selected extTemplate) id
  intro v hv hnew
  have h := ext_parent ⟨v,hv⟩ hnew
  exact ⟨extTP[v]!, Nat.lt_trans h.1 hv, h.1, treeArc_sound h.2⟩

theorem ext_residual_reaches_old : ∀ v, v < 16 → ∃ u, u < 4 ∧ Reach (Residual extTemplate) u v := by
  apply reachOldByRank 16 4 (Residual extTemplate) (fun v => extRR[v]!)
  intro v hv hnew
  have h := ext_res_parent ⟨v,hv⟩ hnew
  exact ⟨extRP[v]!,h.1,h.2.1,resEdge_sound h.2.2⟩

#print axioms seed_size
#print axioms seed_edges
#print axioms seed_simple
#print axioms seed_degrees
#print axioms seed_root
#print axioms seed_spares
#print axioms seed_selected_reaches
#print axioms seed_residual_reaches
#print axioms ext_edges
#print axioms ext_simple
#print axioms ext_old_degrees
#print axioms ext_new_degrees
#print axioms ext_und_blocks
#print axioms ext_selected_reaches_old
#print axioms ext_residual_reaches_old
end BipartiteFactoryAgent3
