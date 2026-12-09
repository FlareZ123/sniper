import Std

namespace ExchangeOneRepeat

abbrev Row := Nat
abbrev State := List Row
abbrev Move := Nat × Nat × Nat × Nat

def bit (x : Nat) : Nat := 2^x
def mask (xs : List Nat) : Row := xs.foldl (fun r x => r ||| bit x) 0
def compatible (a b : Row) : Bool :=
  let c := a &&& b
  c &&& (c-1) == 0

def step (s : State) (m : Move) : Option (State × List Row) := do
  let (i,j,x,y) := m
  let a ← s[i]?
  let b ← s[j]?
  if i == j || !(a.testBit x) || b.testBit x || !(b.testBit y) || a.testBit y then none
  else
    let p := (a ^^^ bit x) ||| bit y
    let q := (b ^^^ bit y) ||| bit x
    some ((s.set i p).set j q, [p,q])

def run (s : State) : List Move → Option (State × List Row)
  | [] => some (s,[])
  | m::ms => do
    let (t,rs) ← step s m
    let (u,us) ← run t ms
    return (u,rs++us)

abbrev Targets := List (Nat × Row)
def goal (t : Targets) (s : State) : Bool := t.all (fun (i,r) => s[i]? == some r)

def candidates (known f rs : List Row) : List Row :=
  (rs.filter (fun r => !(known.contains r) && !(f.contains r) && f.all (compatible r))).eraseDups

def decode (m : Nat) : Move := (m % 8, m / 8 % 8, m / 64 % 32, m / 2048)

inductive Outcome where
  | fix (t : Targets) (budget : Nat)
  | hard (fs : List Row)

def replay (s : State) (opts : List Outcome) (known f : List Row) :
    Nat → List (List Nat) → Option (List (List Nat))
  | 0, _ => none
  | _+1, [] => none
  | _+1, []::_ => none
  | fuel+1, (k::p)::ps =>
    match opts[k]? with
    | none => none
    | some (.hard fs) => if p.isEmpty && fs.all (fun r => f.contains r) then some ps else none
    | some (.fix t budget) =>
      match run s (p.map decode) with
      | none => none
      | some (u,rs) =>
        if p.length <= budget && goal t u && !(rs.any (fun r => f.contains r)) then
          (candidates known f rs).foldlM (fun rem r => replay s opts known (r::f) fuel rem) ps
        else none

theorem foldlM_success {α β : Type} (g : β → α → Option β) (xs : List α) (a b : β)
    (h : xs.foldlM g a = some b) : ∀ x ∈ xs, ∃ u v, g u x = some v := by
  induction xs generalizing a with
  | nil => simp
  | cons y ys ih =>
    simp only [List.foldlM_cons] at h
    cases hg : g a y with
    | none => simp [hg] at h
    | some c =>
      simp only [hg] at h
      intro x hx
      simp only [List.mem_cons] at hx
      rcases hx with rfl|hx
      · exact ⟨a,c,hg⟩
      · exact ih c h x hx

-- Actual rank-three sparse-paving forbidden triples satisfy this packing law.
structure Packing where
  bad : Row → Bool
  law : ∀ a b, bad a = true → bad b = true → a ≠ b → compatible a b = true

def Reach (M : Packing) (s : State) (t : Targets) (budget : Nat) : Prop :=
  ∃ (p : List Move) (u : State) (rs : List Row),
    run s p = some (u,rs) ∧ p.length ≤ budget ∧ goal t u = true ∧
      ∀ r ∈ rs, M.bad r = false

def Holds (M : Packing) (s : State) : Outcome → Prop
  | .fix t b => Reach M s t b
  | .hard fs => ∀ r ∈ fs, M.bad r = true

theorem replay_sound (M : Packing) (s : State) (opts : List Outcome)
    (known : List Row) (f : List Row) (fuel : Nat) (cert tail : List (List Nat))
    (hk : ∀ r ∈ known, M.bad r = false)
    (hf : ∀ r ∈ f, M.bad r = true)
    (hc : replay s opts known f fuel cert = some tail) : ∃ o ∈ opts, Holds M s o := by
  induction fuel generalizing f cert tail with
  | zero => simp [replay] at hc
  | succ fuel ih =>
    cases cert with
    | nil => simp [replay] at hc
    | cons h ps =>
      cases h with
      | nil => simp [replay] at hc
      | cons k p =>
        unfold replay at hc
        cases ho : opts[k]? with
        | none => simp [ho] at hc
        | some o =>
          have hom : o ∈ opts := List.mem_of_getElem? ho
          cases o with
          | hard fs =>
            simp only [ho] at hc
            split at hc
            next hgood =>
              simp only [Bool.and_eq_true] at hgood
              have hall : fs.all (fun r => f.contains r) = true := hgood.2
              refine ⟨.hard fs,hom,?_⟩
              intro r hr
              exact hf r (by simpa using List.all_eq_true.mp hall r hr)
            next => simp at hc
          | fix t budget =>
            simp only [ho] at hc
            cases hr : run s (p.map decode) with
            | none => simp [hr] at hc
            | some pair =>
              obtain ⟨u,rs⟩ := pair
              simp only [hr] at hc
              split at hc
              next hvalid =>
                simp only [Bool.and_eq_true, decide_eq_true_eq] at hvalid
                obtain ⟨⟨hl,hg⟩,havoid⟩ := hvalid
                by_cases h : ∃ r ∈ rs, M.bad r = true
                · obtain ⟨r,hm,hbad⟩ := h
                  have hnk : r ∉ known := by
                    intro hm'
                    have := hk r hm'
                    simp [hbad] at this
                  have hav : ∀ q ∈ rs, q ∉ f := by simpa using havoid
                  have hnf : r ∉ f := hav r hm
                  have hcomp : f.all (compatible r) = true := by
                    apply List.all_eq_true.mpr
                    intro b hb
                    apply M.law r b hbad (hf b hb)
                    intro he
                    subst b
                    exact hnf hb
                  have hcan : r ∈ candidates known f rs := by
                    simp [candidates,hm,hnk,hnf,hcomp]
                  obtain ⟨c,d,hcd⟩ := foldlM_success _ _ _ _ hc r hcan
                  exact ih (r::f) c d (by intro a ha; simp only [List.mem_cons] at ha; rcases ha with rfl|ha; exact hbad; exact hf a ha) hcd
                · refine ⟨.fix t budget,hom,p.map decode,u,rs,hr,by simpa using hl,hg,?_⟩
                  intro r hm
                  cases hb : M.bad r with
                  | false => rfl
                  | true => exact False.elim (h ⟨r,hm,hb⟩)
              next => simp at hc

structure Profile where
  rows : State
  opts : List Outcome
  known : List Row
  forced : List Row
  cert : List (List Nat)

def profile (xs : List (List Nat)) (opts : List Outcome) (ks fs : List (List Nat))
    (cert : List (List Nat)) : Profile := ⟨xs.map mask, opts, ks.map mask, fs.map mask, cert⟩

def fix (ts : List (Nat × List Nat)) (b : Nat) : Outcome := .fix (ts.map (fun (i,r) => (i,mask r))) b
def hard (rs : List (List Nat)) : Outcome := .hard (rs.map mask)

def check (p : Profile) : Bool := replay p.rows p.opts p.known p.forced 64 p.cert == some []

theorem profile_sound (M : Packing) (p : Profile)
    (h : check p = true) (hk : ∀ r ∈ p.known, M.bad r = false)
    (hf : ∀ r ∈ p.forced, M.bad r = true) : ∃ o ∈ p.opts, Holds M p.rows o := by
  unfold check at h
  have hh : replay p.rows p.opts p.known p.forced 64 p.cert = some [] := by simpa using h
  exact replay_sound M p.rows p.opts p.known p.forced 64 p.cert [] hk hf hh

#print axioms profile_sound
end ExchangeOneRepeat
