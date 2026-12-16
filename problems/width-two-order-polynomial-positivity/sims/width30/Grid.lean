import Count
namespace Width30

abbrev Grid := List (List Nat)
def vec (n : Nat) (f : Nat -> Nat) : List Nat := (List.range n).map f
def grid (m n : Nat) (f : Nat -> Nat -> Nat) : Grid := (List.range m).map (fun i => vec n (f i))

theorem zip_vec (n : Nat) (f g : Nat -> Nat) :
    List.zipWith (·+·) (vec n f) (vec n g) = vec n (fun j => f j+g j) := by
  apply List.ext_getElem
  · simp [vec]
  · intro j h1 h2
    simp [vec,List.getElem_map,List.getElem_range]

def rowPrefix (xs : List Nat) : List Nat := (xs.scanl (·+·) 0).tail

theorem rowPrefix_vec (n : Nat) (f : Nat -> Nat) :
    rowPrefix (vec n f) = vec n (fun j => (vec (j+1) f).sum) := by
  apply List.ext_getElem
  · simp [rowPrefix,vec,List.length_tail,List.length_scanl]
  · intro j h1 h2
    have hj : j<n := by simpa [vec] using h2
    simp only [rowPrefix,vec,List.getElem_tail,List.getElem_scanl,List.getElem_map,List.getElem_range]
    rw [←List.map_take,List.take_range,Nat.min_eq_left (by omega),List.sum_eq_foldl]

def prefixGrid (n : Nat) (xs : Grid) : Grid :=
  (xs.scanl (fun a b => List.zipWith (·+·) a (rowPrefix b)) (vec n (fun _=>0))).tail

theorem fold_vecs (n : Nat) (is : List Nat) (a : Nat -> Nat) (f : Nat -> Nat -> Nat) :
    is.foldl (fun v i => List.zipWith (·+·) v (vec n (f i))) (vec n a) =
    vec n (fun j => a j + (is.map (fun i => f i j)).sum) := by
  induction is generalizing a with
  | nil => simp [vec]
  | cons i is ih =>
    rw [List.foldl_cons,zip_vec,ih]
    simp [List.sum_cons,Nat.add_assoc]

theorem prefixGrid_grid (m n : Nat) (f : Nat -> Nat -> Nat) :
    prefixGrid n (grid m n f) = grid m n (fun i j => (vec (i+1) (fun u => (vec (j+1) (f u)).sum)).sum) := by
  apply List.ext_getElem
  · simp [prefixGrid,grid,List.length_tail,List.length_scanl]
  · intro i h1 h2
    have hi : i<m := by simpa [grid] using h2
    simp only [prefixGrid,grid,List.getElem_tail,List.getElem_scanl,List.getElem_map,List.getElem_range]
    rw [←List.map_take,List.take_range,Nat.min_eq_left (by omega),List.foldl_map]
    simp only [rowPrefix_vec]
    rw [fold_vecs]
    simp [vec]

def mask (P : Spec) (g : Grid) : Grid :=
  List.zipWith (fun i xs => List.zipWith (fun j x => if valid P (i,j) then x else 0) (List.range (P.n+1)) xs)
    (List.range (P.m+1)) g

theorem mask_grid (P : Spec) (f : Nat -> Nat -> Nat) :
    mask P (grid (P.m+1) (P.n+1) f) = grid (P.m+1) (P.n+1) (fun i j => if valid P (i,j) then f i j else 0) := by
  apply List.ext_getElem
  · simp [mask,grid,List.length_zipWith]
  · intro i h1 h2
    simp only [mask,grid,List.getElem_zipWith,List.getElem_map,List.getElem_range]
    apply List.ext_getElem
    · simp [vec]
    · intro j hj1 hj2
      simp [vec,List.getElem_map,List.getElem_range]

def initial (P : Spec) : Grid := grid (P.m+1) (P.n+1) (fun i j => if (i,j)=(0,0) then 1 else 0)
def advance (P : Spec) (g : Grid) : Grid := mask P (prefixGrid (P.n+1) g)
def table (P : Spec) : Nat -> Grid
  | 0 => initial P
  | t+1 => advance P (table P t)

theorem table_correct (P : Spec) (t : Nat) :
    table P t = grid (P.m+1) (P.n+1) (fun i j => count P t (i,j)) := by
  induction t with
  | zero => simp [table,initial,count_zero]
  | succ t ih =>
    rw [table,advance,ih,prefixGrid_grid,mask_grid]
    simp only [count_step,vec]

def terminal (P : Spec) (g : Grid) : Nat := g[P.m]![P.n]!

theorem get_vec (n j : Nat) (f : Nat -> Nat) (hj : j<n) : (vec n f)[j]! = f j := by
  apply List.getElem!_of_getElem?
  simp [vec,List.getElem?_map,List.getElem?_range hj]

theorem terminal_table (P : Spec) (t : Nat) : terminal P (table P t) = count P t (P.m,P.n) := by
  rw [table_correct,terminal]
  have he : (grid (P.m+1) (P.n+1) (fun i j => count P t (i,j)))[P.m]! = vec (P.n+1) (fun j => count P t (P.m,j)) := by
    apply List.getElem!_of_getElem?
    simp [grid]
  rw [he,get_vec _ _ _ (by omega)]

-- Generate all counts in a single traversal (no exponential enumeration).
def countSeq (P : Spec) : Nat -> Grid -> List Nat
  | 0, g => [terminal P g]
  | n+1, g => terminal P g :: countSeq P n (advance P g)

theorem countSeq_len (P : Spec) (n : Nat) (g : Grid) : (countSeq P n g).length = n+1 := by
  induction n generalizing g with
  | zero => rfl
  | succ n ih => simp [countSeq,ih]

theorem countSeq_entry (P : Spec) (n s i : Nat) (hi : i<=n) :
    (countSeq P n (table P s))[i]? = some (count P (s+i) (P.m,P.n)) := by
  induction n generalizing s i with
  | zero =>
    have he : i=0 := by omega
    subst i
    simp [countSeq,terminal_table]
  | succ n ih =>
    cases i with
    | zero => simp [countSeq,terminal_table]
    | succ i =>
      simp only [countSeq,List.getElem?_cons_succ]
      change (countSeq P n (table P (s+1)))[i]? = _
      rw [ih (s+1) i (by omega)]
      congr 2
      omega

theorem countSeq_correct (P : Spec) (n : Nat) :
    countSeq P n (initial P) = (List.range (n+1)).map (fun i => count P i (P.m,P.n)) := by
  apply List.ext_getElem?
  intro i
  by_cases hi : i<=n
  · have he := countSeq_entry P n 0 i hi
    rw [Nat.zero_add] at he
    rw [←show table P 0=initial P by rfl,he,List.getElem?_map,List.getElem?_range (by omega)]
    rfl
  · rw [List.getElem?_eq_none (by rw [countSeq_len]; omega),List.getElem?_eq_none (by simp; omega)]

end Width30
