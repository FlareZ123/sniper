"""Read-four arbitrary-component certificate; Python stdlib and g++ C++17."""
from dependency_read122 import *

L4={**L3,7:(Q('.050'),Q('.125')),8:(Q('.040'),Q('.090'))}
_,B=convolution(L4,8)
assert B[8]<=Q('.090')
P={h:[tuple(Q(q,R) for q in v) for v in x] for h,x in profiles(3).items()};P[0]=[(u,)]
def K4(z):
    return max(sum(comb(h,j)*p**j*s**(h-j)*(1+(z-1)*q[j])**4 for j in range(h+1)) for h,qs in P.items() for q in qs)
zs={9:Q('3.5'),10:Q('3.7'),11:Q(4),12:Q('4.3'),13:Q('4.5'),14:Q('4.8'),15:Q(5),16:Q('5.3'),17:Q('5.5'),18:Q('5.8')}
bs={9:Q('.130'),10:Q('.090'),11:Q('.062'),12:Q('.042'),13:Q('.029'),14:Q('.020'),15:Q('.013'),16:Q('.009'),17:Q('.006'),18:Q('.004')}
for c,z in zs.items():assert K4(z)**c<=(bs[c]*z**(c-1))**4
assert K4(zs[18])<zs[18]**4
w={3:Q('.4383'),4:Q('.2291'),5:Q('.0610'),6:Q('-.0958'),7:Q('-.1802'),8:Q('-.1842'),9:Q('-.1688'),10:Q('-.1579'),11:Q('-.1708'),12:Q('-.1797')};tail=Q('-.1848')
for c in range(3,18):
    b=B[c] if c<=8 else min(B[8],bs[c])
    assert p+s*b-gain(c)<=w.get(c,tail)
    if c<=9:assert charge(c,b)<=Q(11,30)
assert p-u+s*bs[18]<=tail and F(17)>=u
margin=w[3]+w[4]+sum(sorted([w[d] for d in range(5,13)]+[tail]*6,reverse=True)[:6])
assert margin==Q(-223,5000)
assert margin+Q(12,100)*Q(11,30)==Q(-3,5000)

def read_patterns(path):
    with path.open() as f:
        n=int(next(f))
        P=set()
        for line in f:
            k,*v=map(int,line.split());assert k==len(v)
            P.add(tuple(v))
        assert n==len(P)
        return P

def replay():
    with tempfile.TemporaryDirectory() as tmp:
        d=Path(tmp);src=Path(__file__).parent
        gen=str(d/'generate');check=str(d/'check')
        for file,exe in [('dependency_read4_patterns122.cpp',gen),('dependency_read122.cpp',check)]:
            subprocess.run(['g++','-O3','-std=c++17',str(src/file),'-o',exe],check=True)
        subprocess.run([gen,tmp,'3','4','7'],check=True)
        # Disjoint ranges of all 54,861 seven-vertex parent patterns.
        for k in range(8):
            subprocess.run([gen,tmp,'3','4','8',str(k),'8'],check=True)
        patterns={}
        for r in range(2,8):
            patterns[r]=read_patterns(d/f'aug122_c3_s4_r{r}.txt')
        patterns[8]=set()
        for k in range(8):
            patterns[8].update(read_patterns(d/f'aug122_c3_s4_r8_chunk{k}.txt'))
        counts=[3,12,71,457,4240,47439,646095]
        assert [len(patterns[r]) for r in range(2,9)]==counts
        print('Connected pattern counts:',counts,flush=True)
        header=['1 4 1000 3 8']
        for h,qs in profiles(3).items():
            header.append(str(len(qs)))
            header.extend(f'{q[0]} {q[1]} {q[-1]}' for q in qs)
        # Fixed caps; each chunk must pass, no untested graph-order range.
        # Check r<=7 once; split r=8 into 16 batches to limit memory.
        rows=header.copy()
        for r in range(2,8):
            a,b=L4[r];P=sorted(patterns[r])
            rows.append(f'{len(P)} {int(R*a)} {int(R*b)}')
            rows.extend(f'{len(x)} '+ ' '.join(map(str,x)) for x in P)
        rows.append('0 40 90')
        subprocess.run([check],input='\n'.join(rows)+'\n',text=True,check=True)
        P=sorted(patterns[8]);batch=(len(P)+15)//16
        for k in range(16):
            rows=header+['0 0 0']*6
            part=P[k*batch:(k+1)*batch]
            rows.append(f'{len(part)} 40 90')
            rows.extend(f'{len(x)} '+ ' '.join(map(str,x)) for x in part)
            subprocess.run([check],input='\n'.join(rows)+'\n',text=True,check=True)
    print('Read-four histogram -223/5000; 100J<=12M leaves -3/5000.')

if __name__=='__main__':replay()
