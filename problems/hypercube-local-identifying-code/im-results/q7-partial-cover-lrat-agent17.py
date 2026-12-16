"""Independent Q7 partial-cover DIMACS generation and optional exact LRAT replay.
Run: python q7-partial-cover-lrat-agent17.py /tmp/q7-cert [cadical lean]
With solver and Lean paths, regenerates and checks both refutations.
CaDiCaL 2.1.2 and Lean 4.36.0-rc2 were used originally.
"""
import hashlib
import pathlib
import subprocess
import sys

class CNF:
    def __init__(self,n):
        self.n=n
        self.c=[]
    def new(self):
        self.n+=1
        return self.n
    def add(self,*l):
        self.c.append(tuple(l))
    def totalizer(self,l,k):
        # Output j means at least j+1 input variables are true.
        if len(l)==1:
            return l
        a=self.totalizer(l[:len(l)//2],k)
        b=self.totalizer(l[len(l)//2:],k)
        c=[self.new() for _ in range(min(k,len(a)+len(b)))]
        for i in range(len(a)+1):
            for j in range(len(b)+1):
                if 0<i+j<=len(c):
                    self.add(*([-a[i-1]] if i else []),
                             *([-b[j-1]] if j else []),c[i+j-1])
                if i+j<len(c):
                    self.add(*([a[i]] if i<len(a) else []),
                             *([b[j]] if j<len(b) else []),-c[i+j])
        for i in range(1,len(c)):
            self.add(-c[i],c[i-1])
        return c
    def eq(self,l,k):
        if k==0:
            for v in l:self.add(-v)
            return
        t=self.totalizer(l,k+1)
        self.add(t[k-1])
        if len(t)>k:self.add(-t[k])
    def le(self,l,k):
        if k>=len(l):return
        if k==0:
            for v in l:self.add(-v)
            return
        self.add(-self.totalizer(l,k+1)[k])
    def lex(self,perm):
        # perm is an involutive coordinate transposition, using 1-based IDs.
        # Prefix p is true iff all preceding swapped pairs have equal bits.
        prev=None
        for a,b in enumerate(perm,1):
            if a>=b:continue
            self.add(*([-prev] if prev else []),a,-b)
            p=self.new()
            if prev:self.add(-p,prev)
            self.add(-p,-a,b)
            self.add(-p,a,-b)
            self.add(*([-prev] if prev else []),a,b,p)
            self.add(*([-prev] if prev else []),-a,-b,p)
            prev=p
    def write(self,path):
        path.write_text('p cnf %s %s\n'%(self.n,len(self.c))
            +''.join(' '.join(map(str,c))+' 0\n' for c in self.c))

def covering(n,k,holes,path):
    N=1<<n
    f=CNF(N)
    ne=[[v]+[v^(1<<i) for i in range(n)] for v in range(N)]
    h=[]
    for x in range(N):
        v=f.new();h.append(v)
        f.add(v,*[z+1 for z in ne[x]])
        for z in ne[x]:f.add(-v,-(z+1))
    f.le(h,holes)
    f.eq(list(range(1,N+1)),k)
    # Translate one selected vertex to zero, then choose lex maximum.
    f.add(1)
    for i in range(n-1):
        f.lex([1+(v^((1<<i)|(1<<(i+1))) if ((v>>i)^(v>>(i+1)))&1
                  else v) for v in range(N)])
    f.write(path)

def profiles():
    # Independent integer census with the established overlap and parity bounds.
    n=7;N=64;K=12
    def F(s):
        return 0 if s<=1 else 8 if s==4 else 1+s*(s-1)//2
    def O(s):
        return max((n*s+1)//2,n*s-F(s))
    counts=[]
    for k in range(21,24):
        D3=(3*n-2)*k-6*N
        rows=[]
        for a in range((k+1)//2,k+1):
            b=k-a
            for ip in range(a+1):
                for iq in range(b+1):
                    i=ip+iq
                    if a+iq<K or b+ip<K:continue
                    if (n-1)*b+2*ip<N or (n-1)*a+2*iq<N:continue
                    ap,bp=a-ip,b-iq
                    for t in range(min(ap,bp,(k-i)//3)+1):
                        l=k-i-3*t
                        op,oq=O(iq),O(ip)
                        if 4*l-5*i+3*(op+oq)>D3:continue
                        P=(n-2)*bp+2*t+ip+n*iq-N
                        Q=(n-2)*ap+2*t+iq+n*ip-N
                        if P<op or Q<oq:continue
                        rows.append((a,b,ip,iq,t,l))
                        assert (b<=11 and ip<=2) or (b<=10 and ip<=4)
        counts.append(len(rows))
        print("Q7 profiles",k,len(rows))
    assert counts==[0,1,11],counts

def witness():
    C={0,1,2,5,6,11,27,28,43,55,56,60,75,87,88,92,100,108,109,110,113,114,115,119}
    I=[C&({v}|{v^(1<<j) for j in range(7)}) for v in range(128)]
    assert len(C)==24 and all(I)
    assert all(I[v]!=I[v^(1<<j)] for v in range(128) for j in range(7))
    print("Q7 independent 24-word witness verified")

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

if __name__=='__main__':
    root=pathlib.Path(sys.argv[1]);root.mkdir(parents=True,exist_ok=True)
    profiles();witness()
    for k,h in [(11,2),(10,4)]:
        path=root/f'cov-6-{k}-{h}.cnf'
        covering(6,k,h,path)
        print(path.name,sha(path),flush=True)
        if len(sys.argv)==4:
            proof=path.with_suffix('.cnf.lrat')
            r=subprocess.run([sys.argv[2],'--lrat','--no-binary',str(path),str(proof)])
            assert r.returncode==20,r.returncode
            print(proof.name,sha(proof),flush=True)
            checker=pathlib.Path(__file__).with_name('q7-lrat-check-agent17.lean')
            subprocess.run([sys.argv[3],'--run',str(checker),str(path),str(proof)],check=True)
