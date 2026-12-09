#!/usr/bin/env python3
"""Exact order-16 exclusion for irrational purely imaginary independence roots.
Run alongside the earlier certificates. Requires Python 3, GNU C++17 and Boost headers.
"""
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import run
from math import isqrt, comb
from minimum_imaginary import gcd_degree_Q
from replay_irrational_bounds import replace_once, invoke
from ffk_filter import upper, check

HERE=Path(__file__).resolve().parent

def compile_source(tmp,name,s):
    p=tmp/(name+'.cpp');p.write_text(s)
    run(['g++','-std=c++17','-O3','-iquote',str(HERE),str(p),'-o',str(tmp/name)],check=True)

def improve(s, r, multiprecision=False):
    if multiprecision:
        s=replace_once(s,'#include <bits/stdc++.h>','#include <bits/stdc++.h>\n#include <boost/multiprecision/cpp_int.hpp>')
        s=replace_once(s,'using I=__int128_t','using I=boost::multiprecision::cpp_int')
        s=replace_once(s,f'U[k]=C[{r}][k]*pw(n,k)/pw({r},k);',f'U[k]=(C[{r}][k]*pw(n,k)/pw({r},k)).convert_to<int>();')
    s=replace_once(s,'ll C[40][40];','#include "ffk.h"\nll C[40][40];')
    tag=f'for(int k=1;k<{r};k++){{M[k].resize'
    s=replace_once(s,tag,'auto caps=ffk_caps(n,r);'+tag)
    s=replace_once(s,'while(b+1<=U[k+1]&&','while(b+1<=U[k+1]&&b+1<=caps[k][a]&&')
    s=replace_once(s,'if(3*n*t<e*(4*e-n*n))return false;', 'int q=2*e/n,z=2*e%n;if(3*t<(n-z)*q*q+z*(q+1)*(q+1)-n*e+n-2)return false;')
    return s

def make_sources(tmp):
    s=(HERE/'classify_vectors.cpp').read_text()
    s=replace_once(s,'for(int h=1;h<=max(1,c3/n);h++){','for(int h=2;h<=max((n-5)*(n-6)/42+1,c3/n);h++){\n  if(int(sqrt(h))*int(sqrt(h))==h)continue;')
    compile_source(tmp,'irr_vectors',s)
    s=(HERE/'vector9.cpp').read_text()
    a=s.index(' for(int c=1;c<=U[9];c++)');b=s.index(' cerr<<"cubic="',a)
    s=s[:a]+''' for(int c=1;c<=U[9];c++)for(int p=1;c*p<=U[9];p++)for(int q=1;c*q<=U[8];q++)if(B.pair(8,c*q,c*p)){
  for(int t=L[3]+((p-L[3])%n+n)%n;t<=U[3];t+=n){int a=(t-p)/n,e=a+q;if(!B.pair(2,e,t)||!B.tri(e,t))continue;
   for(int c7=L[7]+((n*c-L[7])%p+p)%p;c7<=U[7];c7+=p){int b=(c7-n*c)/p;if(!B.ok({1,n,e,t,b+a*q,n*b+a*p,c+b*q,c7,c*q,c*p}))continue;++cub;cout<<"C 9 "<<a<<" "<<b<<" "<<c<<" "<<e<<" "<<t<<" "<<b+a*q<<" "<<n*b+a*p<<" "<<c+b*q<<" "<<c7<<" "<<c*q<<" "<<c*p<<"\\n";}}}
'''+s[b:]
    s=replace_once(s,'if(U[9]>=L[3]||U[9]>=L[6])cerr<<"warning cubic positivity not justified for n="<<n<<endl;','')
    compile_source(tmp,'vector9',improve(s,'9'))
    compile_source(tmp,'vector10',improve((HERE/'vector10.cpp').read_text(),'10',True))
    compile_source(tmp,'vector11',improve((HERE/'vector11.cpp').read_text(),'r'))
    s=(HERE/'classify_large.cpp').read_text()
    for old,new in [('int n=13,r,m,degree','int n,r,m,degree'),('Search(int r):r(r),m(n-r){}','Search(int n,int r):n(n),r(r),m(n-r){}'),('if(e>66)','if(e>C[n][2]-(n-1))'),('int main(){','int main(int argc,char**argv){int N=atoi(argv[1]);if(N!=16)abort();'),('for(int r=9;r<=13;r++){Search s(r);','for(int r=N-4;r<=N;r++){Search s(N,r);'),('P=10007','P=20011')]:s=replace_once(s,old,new)
    compile_source(tmp,'large16',s)
    s=(HERE/'root_search.cpp').read_text()
    s=replace_once(s,'struct Interval{','#include "outside8.h"\nstruct Interval{')
    s=replace_once(s,'auto g=outside(m);','auto g=outside_fast(m);')
    s=replace_once(s,'n-r>7','n-r>9')
    s=replace_once(s,'vector<int> contain[16],size,mask;','vector<int> contain[16],size,mask,lower[16];')
    s=replace_once(s,'void init(Hgraph &g){H=&g;', '''void init(Hgraph &g){H=&g;
 // A lexicographically least outside-degree vector under Aut(F) exists.
 for(int j=0;j<m;j++)lower[j].clear();vector<vector<int>> cells;for(int j=0;j<m;j++){if(j==0||__builtin_popcount(g.adj[j])!=__builtin_popcount(g.adj[j-1]))cells.push_back({});cells.back().push_back(j);}
 vector<int> p;bool constraint[16][16]={};function<void(int)> aut=[&](int k){if(k==(int)cells.size()){int i=0;while(i<m&&p[i]==i)i++;if(i==m||constraint[i][p[i]])return;for(int a=0;a<m;a++)for(int b=a+1;b<m;b++)if(((g.adj[a]>>b)&1)!=((g.adj[p[a]]>>p[b])&1))return;constraint[i][p[i]]=true;return;}auto& cell=cells[k];do{for(int j:cell)p.push_back(j);aut(k+1);p.resize(p.size()-cell.size());}while(next_permutation(cell.begin(),cell.end()));};aut(0);for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)if(constraint[i][j])lower[j].push_back(i);
''')
    s=replace_once(s,'for(int x=0;x<r;x++){int a=lowe+x','int dlow=0;for(int i:lower[j])dlow=max(dlow,d[i]);\n  for(int x=dlow;x<r;x++){int a=lowe+x')
    compile_source(tmp,'root16',s)
    s=replace_once(s,'constexpr int K=4;const pair<int,int> dirs[K]={{1,0},{0,1},{1,1},{1,-1}};', '''constexpr int K=20;
using Vec=array<L,4>;
const array<Vec,K> dirs={{{1,0,0,0},{0,1,0,0},{0,0,1,0},{0,0,0,1},{1,1,0,0},{1,-1,0,0},{0,0,1,1},{0,0,1,-1},{4,-1,0,0},{0,0,4,-1},{1,-4,0,0},{0,0,1,-4},{1,0,1,0},{1,0,-1,0},{0,1,0,1},{0,1,0,-1},{4,-1,4,-1},{4,-1,-4,1},{1,-4,1,-4},{1,-4,-1,4}}};
L dot(const Vec&a,const Vec&b){L t=0;for(int k=0;k<4;k++)t+=a[k]*b[k];return t;}''')
    s=replace_once(s,'L re[32][32]{},im[32][32]{};','Vec val[32][32]{};')
    a=s.index('  L pw[32]');b=s.index('\n }\n void add',a)
    s=s[:a]+'''  // f(y)=1+a*y+b*y^2 with a=h/100,b=h%100; scale by b^floor(r/2).
  int a=h/100,b=h%100; L pw[32]={1};for(int i=1;i<=r/2;i++)pw[i]=pw[i-1]*b;
  array<L,2> ys[32]={{1,0}};for(int j=1;j<=r/2;j++)ys[j]={-ys[j-1][1],b*ys[j-1][0]-a*ys[j-1][1]};
  for(int s=0;s<=m;s++)for(int k=0;k<=r-s;k++)for(int j=0;j<=k;j++){int d=s+j;L c=C[k][j]*pw[r/2-d/2];for(int u=0;u<2;u++)val[s][k][2*(d%2)+u]+=c*ys[d/2][u];}
  for(int s=0;s<=m;s++)for(int l=0;l<=r-s;l++)for(int u=l;u<=r-s;u++)for(int k=0;k<K;k++){L lo=LLONG_MAX,hi=LLONG_MIN;for(int v=l;v<=u;v++){L z=dot(dirs[k],val[s][v]);lo=min(lo,z);hi=max(hi,z);}B[s][l][u].x[k]={lo,hi};}'''+s[b:]
    for old,new in [('L R=re[0][r],I=im[0][r];','Vec R=val[0][r];'),('R+=re[s][d];I+=im[s][d];','for(int k=0;k<4;k++)R[k]+=val[s][d][k];'),('if(R||I)return;','if(any_of(R.begin(),R.end(),[](L x){return x!=0;}))return;'),('a!=r||degree!=1||m!=h','a!=r||degree!=2||m*100+b!=h')]:s=replace_once(s,old,new)
    compile_source(tmp,'ring2',s)

def no_root(tmp,r,h,f='-',name='root16'):
    out,err=invoke(tmp,name,16,r,h,f)
    lines=out.splitlines();assert len(lines)==1 and lines[0].startswith(f'RESULT 16 {r} {h} ') and lines[0].endswith('roots=0'),out
    expected={8:12346,9:1044,10:156,11:34}[r]
    assert f'outside types {expected}\n' in err,err
    print(lines[0],flush=True)

def main():
    with TemporaryDirectory() as d:
        tmp=Path(d);make_sources(tmp)
        n=16;out,err=invoke(tmp,'irr_vectors',n)
        cnt=Counter();passed=Counter();us={};lines=[]
        for l in out.splitlines():
            r,k,a,b,*v=map(int,l.split());key=(r,k,a,b);cnt[key]+=1
            if r not in us:us[r]=upper(n,r)
            if not check(v,us[r]):continue
            e,t=v[2:4];q,z=divmod(2*e,n)
            if 3*t-((n-z)*q*q+z*(q+1)**2)+n*e<n-2:continue
            passed[key]+=1;lines.append(l)
        assert cnt=={(8,1,2,0):174644,(8,1,3,0):3},cnt
        assert passed=={(8,1,2,0):437},passed
        p=tmp/'v8.txt';p.write_text('\n'.join(lines)+'\n');print('r<=8 projected',passed,flush=True);no_root(tmp,8,2,p)
        out,err=invoke(tmp,'vector9',n);assert 'cubic=0' in err and 'quadratic=0' in err,err
        lines=[];cnt=Counter()
        for l in out.splitlines():
            z=l.split();assert z[0]=='R' and z[1]=='9';cnt[int(z[2])]+=1;lines.append(' '.join(['9','1',z[2],'0','1','16']+z[3:]))
        assert cnt=={2:2592},cnt;p=tmp/'v9.txt';p.write_text('\n'.join(lines)+'\n');print('r=9 projected',cnt,flush=True);no_root(tmp,9,2,p)
        out,err=invoke(tmp,'vector10',n);assert not out and all(f'degree{j}=0' in err for j in (2,3,4)),(out,err)
        out,err=invoke(tmp,'vector11',n);assert 'degree4=0' in err and 'degree3=0' in err and 'degree2=4988' in err,err
        lines=[]
        for l in out.splitlines():
            z=l.split();assert z[:3]==['D2','4','1'];lines.append(' '.join(['11','2','4','1','1','16']+z[3:]))
        assert len(lines)==4988;p=tmp/'v11.txt';p.write_text('\n'.join(lines)+'\n');print('r=11 quadratic factor 1+4y+y^2, vectors',len(lines),flush=True);no_root(tmp,11,401,p,'ring2')
        for r in (10,11):
            for h in range(2,31):
                if isqrt(h)**2!=h:no_root(tmp,r,h)
        assert all(20011%d for d in range(2,isqrt(20011)+1)) and 20011>comb(n,n//2)
        out,err=invoke(tmp,'large16',n);mod=0;totals=[]
        for l in out.splitlines():
            if l.startswith('MOD'):
                r,*v=map(int,l.split()[1:]);assert len(v)==r+1 and gcd_degree_Q(v[::2],v[1::2])==0,l;mod+=1
            else:totals.append(l)
        assert mod==14 and len(totals)==5,(mod,totals)
        print('large r:',mod,'modular false positives',*totals,sep='\n',flush=True)
    print('CERTIFICATE PASSED: no order-16 irrational imaginary independence root')

if __name__=='__main__':main()
