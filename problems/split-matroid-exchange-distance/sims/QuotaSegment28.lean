import Std

namespace QuotaSegment28

-- In the disjoint long-hyperplane paving model, each colour class has
-- upper capacity r-1. The pivot has r distinct literal labels. Count
-- arguments below classify which reverse present-label segments block.
theorem tail_inner_incompatible (r nc nd : Nat)
    (hr : 4 ≤ r) (hc : nc = r-2) (hd : nd = r-1)
    (hdisj : nc+nd ≤ r) : False := by omega

theorem unique_inner_counts (r nc out : Nat)
    (hr : 3 ≤ r) (hslack : nc ≤ r-2) (hsize : nc+out=r)
    (hremoved : out ≤ 2) : nc=r-2 ∧ out=2 := by omega

theorem double_block_rank (r nc nd : Nat)
    (hr : 3 ≤ r) (hc : nc=r-2) (hd : nd=r-1)
    (hdisj : nc+nd≤r) : r=3 ∧ nc=1 ∧ nd=2 := by omega

-- A reversal's obstructed segment needs both consecutive present labels
-- outside the incoming colour. The list of present positions is injective;
-- two consecutive pairs cannot both be drawn from the same two labels.
theorem pair_unique (p : Nat → Nat) (hinj : Function.Injective p)
    (i j a b : Nat) (_hab : a ≠ b)
    (hi : (p i=a ∨ p i=b) ∧ (p (i+1)=a ∨ p (i+1)=b))
    (hj : (p j=a ∨ p j=b) ∧ (p (j+1)=a ∨ p (j+1)=b)) : i=j := by
  rcases hi with ⟨hi0|hi0,hi1|hi1⟩ <;>
    rcases hj with ⟨hj0|hj0,hj1|hj1⟩
  all_goals
    first
    | exact hinj (hi0.trans hj0.symm)
    | have h := hinj (hi0.trans hi1.symm); omega
    | have h := hinj (hj0.trans hj1.symm); omega
    | have h1 := hinj (hi0.trans hj1.symm)
      have h2 := hinj (hi1.trans hj0.symm)
      omega

-- Literal positions on a simple cycle. Strict increasing order makes
-- the three currently occupied labels distinct. The path moves one
-- position by one per swap, keeping its other two labels fixed.
structure Pos where
  x : Nat
  y : Nat
  z : Nat
  deriving DecidableEq, Repr

def Good (col : Nat → Nat) (p : Pos) : Prop :=
  p.x < p.y ∧ p.y < p.z ∧
  ¬ (col p.x = col p.y ∧ col p.y = col p.z)

inductive Step : Pos → Pos → Prop where
  | first (x y z : Nat) : Step ⟨x,y,z⟩ ⟨x+1,y,z⟩
  | second (x y z : Nat) : Step ⟨x,y,z⟩ ⟨x,y+1,z⟩
  | third (x y z : Nat) : Step ⟨x,y,z⟩ ⟨x,y,z+1⟩

inductive Path (col : Nat → Nat) : Pos → Pos → Nat → Prop where
  | nil (p : Pos) : Good col p → Path col p p 0
  | snoc {a b c : Pos} {n : Nat} :
      Path col a b n → Step b c → Good col c → Path col a c (n+1)

theorem Path.join {col : Nat → Nat} {a b c : Pos} {m n : Nat}
    (h : Path col a b m) (g : Path col b c n) : Path col a c (m+n) := by
  induction g with
  | nil good => simpa using h
  | snoc _ st good ih =>
    simpa [Nat.add_assoc] using Path.snoc ih st good

theorem good_first (col : Nat → Nat) (x y z : Nat)
    (hxy : x<y) (hyz : y<z) (hc : col y ≠ col z) : Good col ⟨x,y,z⟩ := by
  exact ⟨hxy,hyz,fun h => hc h.2⟩

theorem good_second (col : Nat → Nat) (x y z : Nat)
    (hxy : x<y) (hyz : y<z) (hc : col x ≠ col z) : Good col ⟨x,y,z⟩ := by
  exact ⟨hxy,hyz,fun h => hc (h.1.trans h.2)⟩

theorem good_third (col : Nat → Nat) (x y z : Nat)
    (hxy : x<y) (hyz : y<z) (hc : col x ≠ col y) : Good col ⟨x,y,z⟩ := by
  exact ⟨hxy,hyz,fun h => hc h.1⟩

theorem first_run (col : Nat → Nat) (x y z n : Nat)
    (hxy : x+n<y) (hyz : y<z) (hc : col y ≠ col z) :
    Path col ⟨x,y,z⟩ ⟨x+n,y,z⟩ n := by
  induction n with
  | zero => simpa using Path.nil ⟨x,y,z⟩ (good_first col x y z (by omega) hyz hc)
  | succ n ih =>
    have hp := ih (by omega)
    exact Path.snoc hp (Step.first (x+n) y z) (good_first col (x+n+1) y z (by omega) hyz hc)

theorem second_run (col : Nat → Nat) (x y z n : Nat)
    (hxy : x<y) (hyz : y+n<z) (hc : col x ≠ col z) :
    Path col ⟨x,y,z⟩ ⟨x,y+n,z⟩ n := by
  induction n with
  | zero => simpa using Path.nil ⟨x,y,z⟩ (good_second col x y z hxy (by omega) hc)
  | succ n ih =>
    have hp := ih (by omega)
    exact Path.snoc hp (Step.second x (y+n) z) (good_second col x (y+n+1) z (by omega) (by omega) hc)

theorem third_run (col : Nat → Nat) (x y z n : Nat)
    (hxy : x<y) (hyz : y<z) (hc : col x ≠ col y) :
    Path col ⟨x,y,z⟩ ⟨x,y,z+n⟩ n := by
  induction n with
  | zero => simpa using Path.nil ⟨x,y,z⟩ (good_third col x y z hxy hyz hc)
  | succ n ih =>
    exact Path.snoc ih (Step.third x y (z+n)) (good_third col x y (z+n+1) hxy (by omega) hc)

-- The rank-three double-block exception. Present moving positions are
-- 0,b,c; target incoming position is e. There is an interior colour-c
-- hit h in the head and a colour-d hit t in the tail. Five monotone runs
-- perform precisely e swaps. The Good predicate is the actual rank-three
-- nonmonochromatic basis condition plus literal distinct positions.
theorem double_block_schedule (col : Nat → Nat) (b c e h t C D : Nat)
    (_hh0 : 0<h) (hhb : h<b) (hbc : b<c) (hct : c<t) (hte : t<e)
    (_hD : col 0=D) (hbD : col b=D) (hcC : col c=C)
    (hhC : col h=C) (htD : col t=D) (_heC : col e=C) (hne : C≠D) :
    Path col ⟨0,b,c⟩ ⟨b,c,e⟩ e := by
  have p1 : Path col ⟨0,b,c⟩ ⟨h,b,c⟩ h := by
    simpa using first_run col 0 b c h (by omega) hbc (by rw [hbD,hcC]; exact Ne.symm hne)
  have p2 : Path col ⟨h,b,c⟩ ⟨h,b,t⟩ (t-c) := by
    have g := third_run col h b c (t-c) hhb hbc (by rw [hhC,hbD]; exact hne)
    have eq : c+(t-c)=t := by omega
    rwa [eq] at g
  have p3 : Path col ⟨h,b,t⟩ ⟨h,c,t⟩ (c-b) := by
    have g := second_run col h b t (c-b) hhb (by omega) (by rw [hhC,htD]; exact hne)
    have eq : b+(c-b)=c := by omega
    rwa [eq] at g
  have p4 : Path col ⟨h,c,t⟩ ⟨b,c,t⟩ (b-h) := by
    have g := first_run col h c t (b-h) (by omega) hct (by rw [hcC,htD]; exact hne)
    have eq : h+(b-h)=b := by omega
    rwa [eq] at g
  have p5 : Path col ⟨b,c,t⟩ ⟨b,c,e⟩ (e-t) := by
    have g := third_run col b c t (e-t) hbc hct (by rw [hbD,hcC]; exact Ne.symm hne)
    have eq : t+(e-t)=e := by omega
    rwa [eq] at g
  have g := (((p1.join p2).join p3).join p4).join p5
  have eq : h+(t-c)+(c-b)+(b-h)+(e-t)=e := by omega
  rwa [eq] at g

-- All moves advance exactly one index, so the length e is forced for
-- such a monotone schedule. In particular no skipped/duplicated edge
-- can be hidden in the five-stage arithmetic.
theorem step_sum {a b : Pos} (s : Step a b) : b.x+b.y+b.z=a.x+a.y+a.z+1 := by
  cases s <;> simp <;> omega

theorem path_sum {col : Nat → Nat} {a b : Pos} {n : Nat} (p : Path col a b n) :
    b.x+b.y+b.z=a.x+a.y+a.z+n := by
  induction p with
  | nil hg => omega
  | snoc _ st _ ih => have h:=step_sum st; omega

-- Global accounting. A nonempty cycle of s rows costs <=s; if H of
-- the W corrected memberships are already fixed, W <= r(k-1) when
-- at least r of the rk initial memberships agree.
theorem sharp_if_agreement (r k W A : Nat) (hk : 1≤k)
    (h : W+A=r*k) (ha : r≤A) : W≤r*(k-1) := by
  have h1 : r*(k-1)+r=r*k := by
    calc
      _ = r*(k-1)+r*1 := by simp
      _ = r*((k-1)+1) := by rw [Nat.mul_add]
      _ = r*k := by congr 1; omega
  omega

#print axioms tail_inner_incompatible
#print axioms unique_inner_counts
#print axioms double_block_rank
#print axioms pair_unique
#print axioms Path.join
#print axioms first_run
#print axioms second_run
#print axioms third_run
#print axioms double_block_schedule
#print axioms path_sum
#print axioms sharp_if_agreement
end QuotaSegment28
