import Std

set_option warningAsError true
namespace GapSandwich102

variable {M U : Type} (mul : M → M → M)
local infixl:70 " *ₘ " => mul
variable (assoc : ∀ a b c : M, mul (mul a b) c = mul a (mul b c))
include assoc

/-- A global padded word has one product g in a local group. If u is its
    inverse, the two ordered endpoint cross-sandwiches are mutual inverses. -/
theorem global_sandwich (q p m g u : M)
    (hg : q *ₘ m *ₘ p = g) (hu : u *ₘ g *ₘ u = u) :
    let n := p *ₘ u *ₘ q
    let f := (m *ₘ p) *ₘ u *ₘ (q *ₘ m)
    n *ₘ m *ₘ n = n ∧ m *ₘ n *ₘ m = f ∧
      f *ₘ n *ₘ f = f ∧ n *ₘ f *ₘ n = n := by
  dsimp
  have hn : (p *ₘ u *ₘ q) *ₘ m *ₘ (p *ₘ u *ₘ q) = p *ₘ u *ₘ q := by
    calc
      _ = p *ₘ (u *ₘ (q *ₘ m *ₘ p) *ₘ u) *ₘ q := by simp only [assoc]
      _ = _ := by rw [hg,hu]
  have hf : m *ₘ (p *ₘ u *ₘ q) *ₘ m = m *ₘ p *ₘ u *ₘ (q *ₘ m) := by simp only [assoc]
  refine ⟨hn,hf,?_,?_⟩
  · rw [← hf]
    calc
      _ = m *ₘ ((p *ₘ u *ₘ q) *ₘ m *ₘ (p *ₘ u *ₘ q)) *ₘ m *ₘ (p *ₘ u *ₘ q) *ₘ m := by simp only [assoc]
      _ = m *ₘ (p *ₘ u *ₘ q) *ₘ m *ₘ (p *ₘ u *ₘ q) *ₘ m := by rw [hn]
      _ = m *ₘ ((p *ₘ u *ₘ q) *ₘ m *ₘ (p *ₘ u *ₘ q)) *ₘ m := by simp only [assoc]
      _ = _ := by rw [hn]
  · rw [← hf]
    calc
      _ = ((p *ₘ u *ₘ q) *ₘ m *ₘ (p *ₘ u *ₘ q)) *ₘ m *ₘ (p *ₘ u *ₘ q) := by simp only [assoc]
      _ = _ := by rw [hn,hn]

variable (H : M → U → U → Nat)
variable (R : ∀ (r n : M) (s t : U), mul (mul r n) r = r → mul (mul n r) n = n → H r s t = H n t s)
variable (G : ∀ (m n : M) (s t : U), mul (mul n m) n = n → H m s t = H (mul (mul m n) m) s t)
include R G

/-- Direct global CFP formula. The two endpoint types are (q,m*p) and
    (q*m,p); the global inverse u is fixed for the entire input word. -/
theorem global_weight (q p m g u : M) (s t : U)
    (hg : q *ₘ m *ₘ p = g) (hu : u *ₘ g *ₘ u = u) :
    H m s t = H (p *ₘ u *ₘ q) t s ∧
    H (p *ₘ u *ₘ q) t s = H ((m *ₘ p) *ₘ u *ₘ (q *ₘ m)) s t := by
  obtain ⟨hn,hf,hfn,hnf⟩ := global_sandwich mul assoc q p m g u hg hu
  have hr := R ((m *ₘ p) *ₘ u *ₘ (q *ₘ m)) (p *ₘ u *ₘ q) s t hfn hnf
  have hh := G m (p *ₘ u *ₘ q) s t hn
  rw [hf] at hh
  exact ⟨hh.trans hr,hr.symm⟩

/-- Localization to a minimal idempotent e: if u is inverse to e*m*e in
    its local group, then G and R force H(m)=H(e*m*e). -/
theorem local_group_weight (e m u : M) (s t : U)
    (hu : u *ₘ (e *ₘ m *ₘ e) *ₘ u = u)
    (hr : (e *ₘ m *ₘ e) *ₘ u *ₘ (e *ₘ m *ₘ e) = e *ₘ m *ₘ e)
    (heu : e *ₘ u = u) (hue : u *ₘ e = u) :
    H m s t = H (e *ₘ m *ₘ e) s t := by
  have hh := (global_weight mul assoc H R G e e m (e *ₘ m *ₘ e) u s t rfl hu).1
  rw [heu,hue] at hh
  exact hh.trans (R (e *ₘ m *ₘ e) u s t hr hu).symm

#print axioms global_sandwich
#print axioms global_weight
#print axioms local_group_weight
end GapSandwich102
