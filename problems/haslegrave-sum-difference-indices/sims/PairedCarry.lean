import Std

namespace PairedCarry

structure RootedForest (V : Type) where
  parent : V → Option V
  rank : V → Nat
  parent_lt : ∀ v u, parent v = some u → rank u < rank v

variable {V : Type}

def forestBit (F : RootedForest V) (rhs : V → V → Nat) (v : V) : Nat :=
  match h : F.parent v with
  | none => 0
  | some u => (forestBit F rhs u + rhs u v) % 2
termination_by F.rank v
decreasing_by exact F.parent_lt v u h

theorem forestBit_lt (F : RootedForest V) (rhs : V → V → Nat) (v : V) :
    forestBit F rhs v < 2 := by
  rw [forestBit]
  split <;> omega

theorem forestBit_edge (F : RootedForest V) (rhs : V → V → Nat)
    (u v : V) (hp : F.parent v = some u) :
    (forestBit F rhs u + forestBit F rhs v) % 2 = rhs u v % 2 := by
  have h : forestBit F rhs v = (forestBit F rhs u + rhs u v) % 2 := by
    rw [forestBit]
    split <;> rename_i h <;> simp_all
  rw [h]
  omega

def bitAt (x j : Nat) : Nat := (x / 2^j) % 2

def refine (F : RootedForest V) (status : V → V → Nat) (h : V → Nat)
    (j : Nat) (v : V) : Nat :=
  h v + 2^j * forestBit F (fun u v => (status u v + (h u + h v)/2^j)%2) v

theorem carry_bit (a b p x y : Nat) (hp : 0 < p) :
    ((a+p*x+(b+p*y))/p)%2 = ((a+b)/p+x+y)%2 := by
  have he : a+p*x+(b+p*y) = (a+b)+p*(x+y) := by
    rw [Nat.mul_add]
    omega
  rw [he, Nat.add_mul_div_left _ _ hp]
  omega

theorem refine_bound (F : RootedForest V) (status : V → V → Nat)
    (h : V → Nat) (j : Nat) (hh : ∀ v, h v < 2^j) (v : V) :
    refine F status h j v < 2^(j+1) := by
  unfold refine
  have hb := forestBit_lt F (fun u v => (status u v + (h u + h v)/2^j)%2) v
  have hv := hh v
  rw [Nat.pow_succ]
  have he : forestBit F (fun u v => (status u v + (h u + h v)/2^j)%2) v = 0 ∨
    forestBit F (fun u v => (status u v + (h u + h v)/2^j)%2) v = 1 := by omega
  rcases he with he | he <;> rw [he] <;> simp <;> omega

theorem refine_edge (F : RootedForest V) (status : V → V → Nat)
    (h : V → Nat) (j : Nat) (u v : V) (hp : F.parent v = some u) :
    bitAt (refine F status h j u + refine F status h j v) j = status u v % 2 := by
  unfold bitAt refine
  rw [carry_bit _ _ _ _ _ (Nat.pow_pos (by decide))]
  have he := forestBit_edge F (fun u v => (status u v + (h u + h v)/2^j)%2) u v hp
  omega

theorem preserve_bit (a b j i x y : Nat) (hij : i < j) :
    bitAt (a+2^j*x+(b+2^j*y)) i = bitAt (a+b) i := by
  obtain ⟨d,hd⟩ := Nat.pow_dvd_pow 2 (show i+1 ≤ j by omega)
  unfold bitAt
  have he : a+2^j*x+(b+2^j*y) = (a+b)+2^i*(2*(d*(x+y))) := by
    rw [hd, Nat.pow_succ]
    simp only [Nat.mul_add, Nat.mul_assoc]
    omega
  rw [he, Nat.add_mul_div_left _ _ (Nat.pow_pos (by decide))]
  omega

def code (F : Nat → RootedForest V) (status : V → V → Nat) : Nat → V → Nat
  | 0 => fun _ => 0
  | j+1 => refine (F j) status (code F status j) j

theorem code_bound (F : Nat → RootedForest V) (status : V → V → Nat)
    (m : Nat) (v : V) : code F status m v < 2^m := by
  induction m generalizing v with
  | zero => simp [code]
  | succ j ih => exact refine_bound (F j) status (code F status j) j ih v

theorem code_edge (F : Nat → RootedForest V) (status : V → V → Nat)
    (m j : Nat) (hj : j < m) (u v : V) (hp : (F j).parent v = some u) :
    bitAt (code F status m u + code F status m v) j = status u v % 2 := by
  induction m with
  | zero => omega
  | succ k ih =>
    by_cases he : j = k
    · subst k
      exact refine_edge (F j) status (code F status j) j u v hp
    · have hlt : j < k := by omega
      simp only [code]
      unfold refine
      rw [preserve_bit _ _ _ _ _ _ hlt]
      exact ih hlt

#print axioms code_bound
#print axioms code_edge

end PairedCarry

namespace PairedCarry

def reflect (a x : Int) : Int := a-x

def pairWalk (a b x : Int) : Nat → Int
  | 0 => x
  | k+1 => reflect b (reflect a (pairWalk a b x k))

theorem pairWalk_eq (a b x : Int) (k : Nat) :
    pairWalk a b x k = x+(k:Int)*(b-a) := by
  induction k with
  | zero => simp [pairWalk]
  | succ k ih =>
    simp only [pairWalk, reflect, ih, Int.natCast_succ, Int.add_mul]
    omega

theorem pairWalk_not_closed (a b x : Int) (k : Nat) (hab : a ≠ b) (hk : k ≠ 0) :
    pairWalk a b x k ≠ x := by
  rw [pairWalk_eq]
  intro he
  have hz : (k:Int)*(b-a) = 0 := by omega
  rcases Int.mul_eq_zero.mp hz with h | h <;> omega

-- A second construction translates the forest-coded labels back into integers.
def combined (f : V → Int) (h : V → Nat) (m : Nat) (v : V) : Int :=
  (2:Int)^(m+1)*f v+(h v:Int)

theorem combined_injective (f : V → Int) (h : V → Nat) (m : Nat)
    (hf : ∀ u v, f u = f v → u = v) (hh : ∀ v, h v < 2^m) :
    ∀ u v, combined f h m u = combined f h m v → u = v := by
  intro u v he
  let M : Int := 2^(m+1)
  have hM : 0 < M := by dsimp [M]; exact Int.pow_pos (by decide)
  have hbound : ∀ w, (h w:Int) < M := by
    intro w
    have hb := hh w
    dsimp [M]
    rw [Int.pow_succ]
    have hb' : (h w:Int) < (2:Int)^m := by exact_mod_cast hb
    omega
  have hd : ∀ w, combined f h m w / M = f w := by
    intro w
    apply (Int.ediv_emod_unique hM).2
      (show (h w:Int)+M*f w=combined f h m w ∧ 0 ≤ (h w:Int) ∧ (h w:Int)<M from
        ⟨by unfold combined M; omega, by omega, hbound w⟩) |>.1
  apply hf u v
  rw [← hd u, ← hd v, he]

#print axioms pairWalk_not_closed
#print axioms combined_injective

end PairedCarry

namespace PairedCarry

theorem combined_pair_components (f : V → Int) (h : V → Nat) (m : Nat)
    (hh : ∀ v, h v < 2^m) (u v x y : V)
    (he : combined f h m u + combined f h m v =
          combined f h m x + combined f h m y) :
    f u + f v = f x + f y ∧ h u + h v = h x + h y := by
  let M : Int := 2^(m+1)
  have hM : 0 < M := by dsimp [M]; exact Int.pow_pos (by decide)
  have hbound : ∀ a b, (h a:Int)+(h b:Int) < M := by
    intro a b
    have ha : (h a:Int) < (2:Int)^m := by exact_mod_cast hh a
    have hb : (h b:Int) < (2:Int)^m := by exact_mod_cast hh b
    dsimp [M]
    rw [Int.pow_succ]
    omega
  have hd : ∀ a b, (combined f h m a + combined f h m b) / M = f a+f b ∧
      (combined f h m a + combined f h m b) % M = (h a:Int)+(h b:Int) := by
    intro a b
    apply (Int.ediv_emod_unique hM).2
    refine ⟨?_, by omega, hbound a b⟩
    unfold combined M
    rw [Int.mul_add]
    omega
  have huv := hd u v
  have hxy := hd x y
  rw [he] at huv
  constructor
  · omega
  · omega

-- Equal combined pair sums force equal statuses for two potential edges of
-- the same forest (thus for two pairs of the same original sum colour).
theorem separated (F : Nat → RootedForest V) (status : V → V → Nat)
    (f : V → Int) (m j : Nat) (hj : j < m) (u v x y : V)
    (huv : (F j).parent v = some u) (hxy : (F j).parent y = some x)
    (he : combined f (code F status m) m u + combined f (code F status m) m v =
          combined f (code F status m) m x + combined f (code F status m) m y) :
    status u v % 2 = status x y % 2 := by
  have hc := (combined_pair_components f (code F status m) m (code_bound F status m) u v x y he).2
  rw [← code_edge F status m j hj u v huv, ← code_edge F status m j hj x y hxy, hc]

#print axioms combined_pair_components
#print axioms separated

end PairedCarry
