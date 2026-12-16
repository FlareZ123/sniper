import Std

/- Abstract rank/lattice core. The finite-dimensional q-matroid facts
   (closure, flat separation and one-step extension) are analytic inputs.
   No axioms beyond those of Lean are declared. -/
namespace C55RankOne

structure Geo (S : Type) where
  le : S -> S -> Prop
  sup : S -> S -> S
  inf : S -> S -> S
  perp : S -> S
  top : S
  bot : S
  rk : S -> Nat
  flat : S -> Prop
  leRefl : ∀ A, le A A
  leTrans : ∀ {A B C}, le A B -> le B C -> le A C
  leAntisymm : ∀ {A B}, le A B -> le B A -> A = B
  leTop : ∀ A, le A top
  botLe : ∀ A, le bot A
  infLeft : ∀ A B, le (inf A B) A
  infRight : ∀ A B, le (inf A B) B
  leInf : ∀ {A B C}, le A B -> le A C -> le A (inf B C)
  perpAnti : ∀ {A B}, le A B -> le (perp B) (perp A)
  perpInv : ∀ A, perp (perp A) = A
  perpInf : ∀ A B, perp (inf A B) = sup (perp A) (perp B)
  perpTop : perp top = bot
  rkBot : rk bot = 0
  rkMono : ∀ {A B}, le A B -> rk A ≤ rk B
  rkSubmod : ∀ A B, rk (sup A B) + rk (inf A B) ≤ rk A + rk B
  flatTop : flat top
  flatInf : ∀ {A B}, flat A -> flat B -> flat (inf A B)
  flatEq : ∀ {A B}, flat A -> le A B -> rk A = rk B -> A = B
  stepFlat : ∀ F, flat F -> rk F < rk top ->
    ∃ B, flat B ∧ le F B ∧ rk B = rk F + 1
  separateFlat : ∀ F B, flat F -> flat B -> le F B -> rk F < rk B ->
    ∃ H, flat H ∧ rk H + 1 = rk top ∧ le F H ∧ ¬ le B H
  extendHyperplane : ∀ U, rk U < rk top ->
    ∃ H, flat H ∧ rk H + 1 = rk top ∧ le U H

variable {S : Type} (G : Geo S)

def Atom (A : S) : Prop := G.flat A ∧ G.rk A = 1

def Cocircuit (D : S) : Prop := G.flat (G.perp D) ∧ G.rk (G.perp D) + 1 = G.rk G.top

/-- The intersection of a one-step extension and a separating hyperplane is the original flat. -/
theorem oneStepIntersection {F B H : S}
    (hF : G.flat F) (hB : G.flat B) (hH : G.flat H)
    (hFB : G.le F B) (hFH : G.le F H)
    (hstep : G.rk B = G.rk F + 1) (hnot : ¬ G.le B H) :
    G.inf B H = F := by
  have hFI : G.le F (G.inf B H) := G.leInf hFB hFH
  have hIB : G.le (G.inf B H) B := G.infLeft B H
  have hlow := G.rkMono hFI
  have hhigh := G.rkMono hIB
  have hne : G.rk (G.inf B H) ≠ G.rk B := by
    intro heq
    have he := G.flatEq (G.flatInf hB hH) hIB heq
    apply hnot
    rw [← he]
    exact G.infRight B H
  have heq : G.rk F = G.rk (G.inf B H) := by omega
  exact (G.flatEq hF hFI heq).symm

/-- If every cocircuit is a rank-one flat, a flat's perpendicular has rank
    at most the complementary rank. The proof uses repeated separation,
    not geometric-hyperplane extension. -/
theorem rankPerpBoundFuel
    (hc : ∀ D, Cocircuit G D -> Atom G D) (fuel : Nat) :
    ∀ F, G.flat F -> G.rk G.top - G.rk F ≤ fuel ->
      G.rk (G.perp F) + G.rk F ≤ G.rk G.top := by
  induction fuel with
  | zero =>
    intro F hF hgap
    have hmono := G.rkMono (G.leTop F)
    have heq : G.rk F = G.rk G.top := by omega
    have hFT := G.flatEq hF (G.leTop F) heq
    rw [hFT, G.perpTop, G.rkBot]
    omega
  | succ fuel ih =>
    intro F hF hgap
    have hmono := G.rkMono (G.leTop F)
    by_cases heq : G.rk F = G.rk G.top
    · have hFT := G.flatEq hF (G.leTop F) heq
      rw [hFT, G.perpTop, G.rkBot]
      omega
    · have hlt : G.rk F < G.rk G.top := by omega
      obtain ⟨B, hB, hFB, hstep⟩ := G.stepFlat F hF hlt
      obtain ⟨H, hH, hHR, hFH, hnot⟩ :=
        G.separateFlat F B hF hB hFB (by omega)
      have hI := oneStepIntersection G hF hB hH hFB hFH hstep hnot
      have hDeM : G.perp F = G.sup (G.perp B) (G.perp H) := by
        rw [← hI, G.perpInf]
      have hD : Cocircuit G (G.perp H) := by
        unfold Cocircuit
        rw [G.perpInv]
        exact ⟨hH, hHR⟩
      have hDr := (hc (G.perp H) hD).2
      have hgapB : G.rk G.top - G.rk B ≤ fuel := by omega
      have hrec := ih B hB hgapB
      have hsub := G.rkSubmod (G.perp B) (G.perp H)
      rw [hDeM]
      omega

theorem rankPerpBound
    (hc : ∀ D, Cocircuit G D -> Atom G D) {F : S} (hF : G.flat F) :
    G.rk (G.perp F) + G.rk F ≤ G.rk G.top :=
  rankPerpBoundFuel G hc (G.rk G.top - G.rk F) F hF (Nat.le_refl _)

/-- The converse inclusion follows from the rank bound and an ordinary
    hyperplane extension. This is the core of the new criterion. -/
theorem atomIsCocircuit (hc : ∀ D, Cocircuit G D -> Atom G D)
    {A : S} (hA : Atom G A) : Cocircuit G A := by
  have hb := rankPerpBound G hc hA.1
  have hAr := hA.2
  have hlt : G.rk (G.perp A) < G.rk G.top := by omega
  obtain ⟨H, hH, hHR, hAH⟩ := G.extendHyperplane (G.perp A) hlt
  have hD : Cocircuit G (G.perp H) := by
    unfold Cocircuit
    rw [G.perpInv]
    exact ⟨hH, hHR⟩
  have hDA : G.le (G.perp H) A := by
    have h := G.perpAnti hAH
    rwa [G.perpInv] at h
  have hDa := hc (G.perp H) hD
  have heq : G.perp H = A := G.flatEq hDa.1 hDA (hDa.2.trans hAr.symm)
  simpa only [heq] using hD

theorem atomCocircuitIff (hc : ∀ D, Cocircuit G D -> Atom G D) (A : S) :
    Atom G A ↔ Cocircuit G A := ⟨atomIsCocircuit G hc, hc A⟩

/-- Numerical slack criterion. Each hyperplane contains R-1 independent
    blocks of dimension at least b, and d is its perpendicular dimension. -/
theorem smallCocircuit {n R b h d : Nat} (hR : 0 < R)
    (hn : n < b * (R+1)) (hh : b * (R-1) ≤ h) (hd : h+d = n) : d < 2*b := by
  have he : R+1 = (R-1)+2 := by omega
  rw [he, Nat.mul_add] at hn
  omega

/-- Same-block relation, after the analytic identification of both point relations. -/
theorem sameBlockTrans {P B : Type} (block : P -> B) {x y z : P}
    (hxy : block x = block y) (hyz : block y = block z) : block x = block z :=
  hxy.trans hyz

#print axioms oneStepIntersection
#print axioms rankPerpBoundFuel
#print axioms rankPerpBound
#print axioms atomIsCocircuit
#print axioms atomCocircuitIff
#print axioms smallCocircuit
#print axioms sameBlockTrans
end C55RankOne
