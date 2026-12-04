from itertools import combinations
E={(0,6),(0,7),(1,5),(1,7),(2,6),(3,5),(3,7),(4,5),(4,6)}
n=8;r=4;V=set(range(n));A={v:{w for w in V if tuple(sorted((v,w))) in E} for v in V}
assert all(a<5<=b<8 for a,b in E)
def conn(S):
 S=set(S)
 if not S:return False
 D={min(S)}
 while True:
  W=D.union(*(A[v]&S for v in D))
  if W==D:return D==S
  D=W
F={frozenset(s) for s in combinations(V,r) if conn(s)}
C={frozenset(s) for s in combinations(V,r) if not conn(s)}
assert (len(F),len(C))==(16,54)
def sets(text):return [frozenset(map(int,s)) for s in text.split()]
witnesses=sets('1345 0246 0137 0246 0137 0267 1357 2456')
assert all(S in F and not S&(A[v]|{v}) for v,S in enumerate(witnesses))
seq=sets('135 145 015 125 345 035 067 235 357 367 157 057 045 025 245 457 567 267 037 347 027 024 012 013 246 023 236 136 346 016 167 047 247 137 234')
nbh=sets('012356 01245 01256 12567 02345 02356 0567 23567 3567 123467 1567 02457 0245 0256 2457 4567 2567 12467 02347 12347 01247 01234 01236 01346 12346 0236 1236 1346 0346 0146 1467 0147 1247 1237 1234')
assert len(seq)==len(nbh)==35
for e,N in zip(seq,nbh):
 inc={s for s in C if e<=s}
 assert len(e)==3 and inc
 U=set().union(*inc)
 assert U==N
 assert all(frozenset(s) in C for s in combinations(U,r))
 C-=inc
assert not C
order=sets('3457 3456 2456 1456 1457 1357 1345 0456 0467 0357 0367 0267 0246 0167 0157 0137')
assert len(order)==len(F) and set(order)==F
for i,g in enumerate(order):
 earlier=order[:i]
 U=set().union(*(h-g for h in earlier if len(h-g)==1))
 assert all((h-g)&U for h in earlier)
print('PASS: 16 connected generators, 54 disconnected circuits, 8 nonshedding witnesses, 35 simplicial deletions, 16 linear-quotient generators')
