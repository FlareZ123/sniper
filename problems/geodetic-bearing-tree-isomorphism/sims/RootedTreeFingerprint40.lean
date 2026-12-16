import Std

/-- Rooted unordered binary tree shapes, represented with canonical child order. -/
inductive UTree where
  | leaf
  | unary (child : UTree)
  | binary (left right : UTree)
  deriving DecidableEq, Repr

open UTree

def t1 : UTree := leaf
def t2 : UTree := unary t1
def t3a : UTree := unary t2
def t3b : UTree := binary t1 t1
def t4a : UTree := unary t3a
def t4b : UTree := unary t3b
def t4c : UTree := binary t1 t2
def t5a : UTree := unary t4a
def t5b : UTree := unary t4b
def t5c : UTree := unary t4c
def t5d : UTree := binary t1 t3a
def t5e : UTree := binary t1 t3b
def t5f : UTree := binary t2 t2

/-- The 24 canonical rooted unordered binary shapes with at most six vertices. -/
def shapes : List UTree :=
  [t1, t2, t3a, t3b, t4a, t4b, t4c,
   t5a, t5b, t5c, t5d, t5e, t5f,
   unary t5a, unary t5b, unary t5c, unary t5d, unary t5e, unary t5f,
   binary t1 t4a, binary t1 t4b, binary t1 t4c,
   binary t2 t3a, binary t2 t3b]

def treeSize : UTree -> Nat
  | leaf => 1
  | unary t => 1 + treeSize t
  | binary l r => 1 + treeSize l + treeSize r

def depthCount : Nat -> UTree -> Nat
  | 0, _ => 0
  | 1, _ => 1
  | k + 1, leaf => 0
  | k + 1, unary t => depthCount k t
  | k + 1, binary l r => depthCount k l + depthCount k r

def depthProfile (t : UTree) : List Nat :=
  (List.range (treeSize t)).map (fun i => depthCount (i + 1) t)

/-- For each vertex, record (depth, sum of rooted-subtree sizes on its root path). -/
def pathData : UTree -> Nat -> Nat -> List (Nat × Nat)
  | leaf, depth, ancestors => [(depth, ancestors + 1)]
  | unary t, depth, ancestors =>
      let p := ancestors + treeSize (unary t)
      (depth, p) :: pathData t (depth + 1) p
  | binary l r, depth, ancestors =>
      let p := ancestors + treeSize (binary l r)
      (depth, p) :: (pathData l (depth + 1) p ++ pathData r (depth + 1) p)

def sumP (t : UTree) : Nat :=
  ((pathData t 1 0).map Prod.snd).sum

def sumDepthP (t : UTree) : Nat :=
  ((pathData t 1 0).map (fun x => x.1 * x.2)).sum

def sumP2 (t : UTree) : Nat :=
  ((pathData t 1 0).map (fun x => x.2 * x.2)).sum

/-- Depth profile plus the three subtree-path moments occurring in Q's expansion. -/
def fingerprint (t : UTree) : List Nat :=
  depthProfile t ++ [sumP t, sumDepthP t, sumP2 t]

theorem shapes_length : shapes.length = 24 := by decide

/-- The finite subtree-path fingerprint separates all listed canonical shapes. -/
theorem fingerprint_injective_on_shapes :
    ∀ a ∈ shapes, ∀ b ∈ shapes, fingerprint a = fingerprint b → a = b := by
  decide

#print axioms fingerprint_injective_on_shapes
