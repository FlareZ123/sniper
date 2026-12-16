"""Exact finite certificate for 129(|A|+|B|)<=142|G|. Stdlib only."""
from itertools import permutations
F = [(0,0,0),(1,0,0),(0,1,0),(0,0,1)]
def sub(a,b): return tuple(x-y for x,y in zip(a,b))
P = sorted({sub(a,b) for a in F for b in F})
I = {p:i for i,p in enumerate(P)}
zero=(0,0,0)
# Integer potentials; all unlisted values are zero.
S={8:267,9:774,11:451,24:211,25:166,26:142,27:220,56:105,57:156,59:130}
R={0:12,38:-13,69:12,77:12,166:-13,197:12,205:12,254:-13,255:-13}
C={36:12,88:-13,90:13,91:13,92:-13,94:13,95:13,120:-13,124:-13,192:12,193:12,292:12,344:-13,346:13,347:13,348:-13,350:13,351:13,376:-13,380:-13,448:12,449:24,504:13,505:13}
M={0:-12,2:-12,7:-13,8:-12,10:-24,15:-13,16:-12,20:12,24:-12,25:-13,27:-13,32:-12,34:-12,36:-12,39:-13,42:-24,44:-12,47:-13,52:-12,55:-13,60:-12,61:-13,63:-13,64:-12,66:12,74:-24,87:-13,89:-13,91:-13,95:-13,96:-12,97:-13,98:-12,101:-13,103:13,105:13,106:-24,113:-13,117:-13,119:-13,121:13,125:-13,127:-13}
def pack(x, indices): return sum(((x>>j)&1)<<i for i,j in enumerate(indices))
# First/second six-point patches differ by e3.
a=[0,3,5,6,8,11]; b=[1,4,6,7,9,12]
assert all(sub(P[j],P[i])==F[3] for i,j in zip(a,b))
# Seven-point star of the first three labels, same order as in 3x4 patch.
m=[I[p] for p in (zero,F[1],F[2],sub(zero,F[1]),sub(F[2],F[1]),sub(zero,F[2]),sub(F[1],F[2]))]
assert m==[6,12,9,0,2,3,10]
empty_masks=[sum(1<<I[sub(g,f)] for g in F if g!=f) for f in F]
assert empty_masks==[4736,7,1048,2336]
perms=[]
for pi in permutations(range(4)):
    phi={sub(F[j],F[i]):sub(F[pi[j]],F[pi[i]]) for i in range(4) for j in range(4)}
    p=[I[phi[v]] for v in P]
    perms.append(p)
assert len({tuple(p) for p in perms})==24

def reward4(x):
    c=(x>>I[zero])&1
    h=sum((x&t)==0 for t in empty_masks)
    return 4*c+(1-c)*h+4*c*(h>0)

def check_star(x):
    v=0
    for p in perms:
        v+=S.get(pack(x,[p[i] for i in a]),0)-S.get(pack(x,[p[i] for i in b]),0)+M.get(pack(x,[p[i] for i in m]),0)
    return 129*6*reward4(x)<=24*142+v

def check_triple(z):
    r0=z&255; r1=(z>>4)&255
    c0=pack(z,[0,1,2,4,5,6,8,9,10]); c1=pack(z,[1,2,3,5,6,7,9,10,11])
    mm=pack(z,[5,9,6,1,2,4,8])
    return M.get(mm,0)<=R.get(r0,0)-R.get(r1,0)+C.get(c0,0)-C.get(c1,0)

if __name__=='__main__':
    assert all(check_star(x) for x in range(8192))
    assert all(check_triple(z) for z in range(4096))
    print('PASS: all 8192 star and 4096 triple integer inequalities')
