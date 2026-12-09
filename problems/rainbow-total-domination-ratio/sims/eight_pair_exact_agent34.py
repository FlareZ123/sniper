"""Independent exact eight-pair obstruction (four colors, two matching pairs each).
No SAT solver or external library. A strict counterexample to 7/4 would have
an independent hitting set in the signed-clause conflict system below.
"""
N=256;ALL=(1<<N)-1
# First color is the least significant base-4 digit.
T=[tuple((x>>(2*c))&3 for c in range(4)) for x in range(N)]
MASK=[sum(1<<(4*i+x) for i,x in enumerate(t)) for t in T]
def bits(x):
    while x:
        b=x&-x;yield b.bit_length()-1;x^=b
F=[sum(1<<j for j,u in enumerate(T) if sum((a^b)==1 for a,b in zip(t,u))>=3) for t in T]
assert sum(f.bit_count() for f in F)==3328
C=[]
for d in range(8):
    rest=[p for p in range(8) if p!=d]
    for q in range(128):
        E=(3<<(2*d)) | sum(1<<(2*p+(q>>j&1)) for j,p in enumerate(rest))
        c=sum(1<<i for i,M in enumerate(MASK) if not E&M)
        assert c.bit_count()==8
        C.append(c)
assert len(set(C))==1024
stats=[0,0,0,0]
def search(allowed,chosen,todo,depth=0):
    stats[0]+=1;stats[3]=max(stats[3],depth)
    while True:
        todo=[c for c in todo if not c&chosen]
        if not todo:return chosen
        ps=[c&allowed for c in todo]
        least=min(p.bit_count() for p in ps)
        if least==0:stats[1]+=1;return None
        if least!=1:break
        x=next(bits(next(p for p in ps if p.bit_count()==1)))
        chosen|=1<<x;allowed&=~F[x];stats[2]+=1
    branch=max((p for p in ps if p.bit_count()==least),key=lambda p:sum((F[x]&allowed).bit_count() for x in bits(p)))
    order=sorted(bits(branch),key=lambda x:(sum(bool(c&(1<<x)) for c in todo),x),reverse=True)
    for x in order:
        result=search(allowed&~F[x],chosen|(1<<x),todo,depth+1)
        if result is not None:return result
        allowed&=~(1<<x)
    return None
if __name__=='__main__':
    result=search(ALL&~F[0],1,C)
    print('SAT' if result is not None else 'UNSAT', 'nodes/dead/units/depth',stats)
    assert result is None and stats==[298,162,264,8]
