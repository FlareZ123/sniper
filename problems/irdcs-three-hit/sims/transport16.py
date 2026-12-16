from fractions import Fraction as F
from math import lcm
# (lower,upper,cardinality,target-index,left-parent,right-parent...,steps at endpoints)
rows=[(1,'481/1000','519/1000',3,1,['0,1/25','*','24/25,1'],'12/25','12/25'),
(2,'1/25','3/40',3,0,['*','481/1000,519/1000','24/25,1'],'1877/4000','443/1000'),
(3,'3/40','11/100',3,0,['*','481/1000,519/1000','37/40,1'],'1737/4000','51/125'),
(3,'927/2000','1073/2000',3,1,['0,3/40','*','37/40,1'],'37/80','37/80'),
(4,'11/100','9/50',3,0,['*','927/2000,1073/2000','89/100,1'],'51/125','711/2000'),
(4,'223/500','277/500',3,1,['0,11/100','*','89/100,1'],'89/200','89/200'),
(5,'9/50','69/250',3,0,['*','223/500,277/500','41/50,1'],'1387/4000','277/1000'),
(5,'11/40','57/200',4,1,['0,9/50','*','223/500,277/500','41/50,1'],'547/2000','67/250'),
(5,'411/1000','589/1000',3,1,['0,9/50','*','41/50,1'],'41/100','41/100'),
(6,'57/200','763/2000',4,1,['0,57/200','*','411/1000,589/1000','143/200,1'],'98/375','413/2000'),
(6,'717/2000','1283/2000',3,1,['0,57/200','*','143/200,1'],'143/400','143/400')]
def merge(intervals):
    out=[]
    for lo,hi in sorted(intervals):
        if out and out[-1][1]>=lo: out[-1]=(out[-1][0],max(out[-1][1],hi))
        else: out.append((lo,hi))
    return out
S=[[(F(0),F(1,25)),(F(24,25),F(1))]]
normalized=[]
for level in range(1,7):
    current=S[-1].copy()
    for l,a,b,k,j,parents,dl,dh in rows:
        if l!=level: continue
        a,b,dl,dh=map(F,(a,b,dl,dh)); parents=[None if p=='*' else tuple(map(F,p.split(','))) for p in parents]
        for p in parents:
            if p: assert any(lo<=p[0] and p[1]<=hi for lo,hi in S[-1])
        current.extend([(a,b),(1-b,1-a)])
        for refl in (False,True):
            if refl:
                ar,br=1-b,1-a; jr=k-1-j; pl=[None if p is None else (1-p[1],1-p[0]) for p in parents[::-1]]; drl,drh=dh,dl
            else: ar,br,jr,pl,drl,drh=a,b,j,parents,dl,dh
            for x,d in ((ar,drl),(br,drh)):
                aa=x-jr*d
                margins=[aa,d-aa,1-aa-(k-1)*d,aa+k*d-1]
                for i,p in enumerate(pl):
                    if p:
                        y=x+(i-jr)*d; margins.extend([y-p[0],p[1]-y])
                assert min(margins)>=F(1,1000),(level,refl,x,d,margins)
            normalized.append((level,ar,br,k,jr,pl,drl,drh))
    S.append(merge(current))
assert S[-1]==[(F(0),F(1))]
print('import Std\n\nnamespace IRDCSTransport16')
for t,(level,lo,hi,k,j,par,dl,dh) in enumerate(normalized):
    m=(dh-dl)/(hi-lo); b=dl-m*lo; den=lcm(m.denominator,b.denominator); slope=int(m*den); offset=int(b*den)
    H=[f'5000 ≤ n',f'{lo.numerator}*n ≤ {lo.denominator}*x',f'{hi.denominator}*x ≤ {hi.numerator}*n',f'8000*({den}*d - ({slope})*x - ({offset})*n) ≤ {den}*n',f'8000*(({slope})*x + ({offset})*n - {den}*d) ≤ {den}*n']
    aa=f'(x-{j}*d)'
    G=[f'1 ≤ {aa}',f'{aa} ≤ d',f'1 < d',f'{aa}+{k-1}*d ≤ n',f'n < {aa}+{k}*d',f'10000*d ≥ 2001*n']
    for i,p in enumerate(par):
        if p:
            lo,hi=p; y=f'(x+({i-j})*d)'; G.extend([f'{lo.numerator}*n ≤ {lo.denominator}*{y}',f'{hi.denominator}*{y} ≤ {hi.numerator}*n'])
    print(f'theorem t{t:02d} (n x d : Int)')
    for i,h in enumerate(H): print(f'  (h{i} : {h})')
    print('  : '+' ∧\n    '.join(G)+' := by\n  repeat\' apply And.intro\n  all_goals omega\n')
print('\n'.join(f'#print axioms t{t:02d}' for t in range(len(normalized))))
print('end IRDCSTransport16')
