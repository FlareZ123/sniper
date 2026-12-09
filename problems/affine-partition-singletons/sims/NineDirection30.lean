import Std

namespace NineDirection30

-- All natural-number guards used in the projection and small-slice arguments.
theorem collinear_guard (e s w : Nat) (he : e <= 8) (hs : 5 <= s)
    (hw : w + 5 <= e) : w*s+(e-w) < 5*s := by
  have hw3 : w <= 3 := by omega
  have hsub : e-w <= 8-w := by omega
  have h1 : w*s <= 3*s := Nat.mul_le_mul_right s hw3
  -- A coarse bound already suffices since 3s+8 < 5s for s>=5.
  omega

theorem row_guard (e b k : Nat) (he : 5 <= e) (he' : e <= 8)
    (hb : b <= 2) (heb : 5+b <= e) (hk : k <= 2)
    (hk1 : e = 6 -> b = 1 -> k <= 1)
    (hk2 : e = 7 -> b = 2 -> k <= 1) (hb0 : 1 <= b) :
    b + 9*k < e*(k+1) := by
  have hr : e=6 ∨ e=7 ∨ e=8 := by omega
  rcases hr with h | h | h <;> subst e <;> omega

theorem three_row_guard : 3 < 4 ∧ 12 < 8*2 ∧ 8*3+2*2 > 9*3 := by decide
theorem graph_degree_guard (d : Nat) (hd : 2 <= d) (hd' : d <= 4) :
    ∃ i j : Nat, i+j <= 4 ∧ i+j*d = 8 ∧ 0 < j := by
  have h : d=2 ∨ d=3 ∨ d=4 := by omega
  rcases h with h | h | h
  · subst d; exact ⟨0,4,by decide,by decide,by decide⟩
  · subst d; exact ⟨2,2,by decide,by decide,by decide⟩
  · subst d; exact ⟨0,2,by decide,by decide,by decide⟩

-- F9 = F3[z]/(z²+1), encoded by a+3b for a,b=0,1,2.
def add (a b : Nat) : Nat := ((a%3+b%3)%3)+3*((a/3+b/3)%3)
def neg (a : Nat) : Nat := ((3-a%3)%3)+3*((3-a/3%3)%3)
def mul (a b : Nat) : Nat :=
  (((a%3)*(b%3)+9-(a/3)*(b/3))%3)+3*((a%3*(b/3)+a/3*(b%3))%3)
def pow (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => mul a (pow a n)
def field : List Nat := List.range 9
def sum9 (xs : List Nat) : Nat := xs.foldl add 0

theorem power_sums :
    (List.range 8).all (fun n => sum9 (field.map (fun x => pow x n)) == 0) = true ∧
    sum9 (field.map (fun x => pow x 8)) = 2 := by decide

theorem third_power_add :
    field.all (fun a => field.all (fun b => pow (add a b) 3 == add (pow a 3) (pow b 3))) = true := by decide

theorem inverse_eighth :
    (List.range 8).all (fun a => pow (a+1) 8 == 1) = true := by decide

theorem zero_sum_triple :
    field.all (fun a => field.all (fun b => field.all (fun c =>
      if a != b && b != c && c != a && add (add a b) c == 0 then
        sum9 [mul a a,mul b b,mul c c] == mul 2 (pow (add a (neg b)) 2)
          && sum9 [mul a a,mul b b,mul c c] != 0
      else true))) = true := by decide

#print axioms collinear_guard
#print axioms row_guard
#print axioms three_row_guard
#print axioms graph_degree_guard
#print axioms power_sums
#print axioms third_power_add
#print axioms inverse_eighth
#print axioms zero_sum_triple

end NineDirection30
