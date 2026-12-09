// A2: deficit-four scalar C73 marginals, all repeated extra profiles.
// Odd support + doubled multiset; exact conjugate signs and GF(512) last-pair solve.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
#ifdef __AVX512F__
#include <immintrin.h>
#endif
using namespace std;using U=uint64_t;using I=__int128_t;
constexpr int P=73,R=39,H=36,G=511;constexpr U ALL=(U(1)<<H)-1;
using D=array<int,4>;using E=array<int,9>;using L=array<int,8>;
int mod(int x,int q=P){x%=q;return x<0?x+q:x;}
int powmod(int x,int n,int q){int a=1;for(;n;n>>=1,x=x*x%q)if(n&1)a=a*x%q;return a;}
U choose(int n,int k){U a=1;for(int i=1;i<=k;i++)a=a*(n-i+1)/i;return a;}
vector<D> shapes(){set<D>s;for(int a=2;a<P;a++)for(int b=a+1;b<P;b++){D d{0,1,a,b},best=d;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j){D t;int inv=powmod(mod(d[j]-d[i]),P-2,P);for(int k=0;k<4;k++)t[k]=mod((d[k]-d[i])*inv);sort(t.begin(),t.end());best=min(best,t);}s.insert(best);}assert(s.size()==217);return {s.begin(),s.end()};}
struct GF {
 array<int,512> lg{};array<int,4*G> ex{};vector<int> reps;
 GF(){lg.fill(-1);int x=1;for(int i=0;i<G;i++){assert(x>0&&x<512&&lg[x]==-1);lg[x]=i;ex[i]=x;x<<=1;if(x&512)x^=0x211;}assert(x==1);for(int i=G;i<(int)ex.size();i++)ex[i]=ex[i-G];array<bool,P>seen{};for(int t=1;t<P;t++)if(!seen[t]){reps.push_back(t);int a=t,n=0;do{assert(!seen[a]);seen[a]=true;a=2*a%P;n++;}while(a!=t);assert(n==9);}assert(reps.size()==8);}
}gf;
struct Root{int t;array<int,4> base{},shift{};array<array<int,4>,P> f{},twice{};array<int,G> label{};};
Root root(int t,D d){Root z;z.t=t;z.label.fill(-1);for(int x=0;x<P;x++)z.label[mod(14*t*x,G)]=x;for(int i=0;i<4;i++){int b=mod(7*t*R*d[i],G);for(int j=0;j<4;j++)if(j!=i)b-=gf.lg[1^gf.ex[mod(7*t*(d[j]-d[i]),G)]];z.base[i]=mod(b,G);z.shift[i]=mod(-14*t*d[i],G);for(int x=0;x<P;x++)if(find(d.begin(),d.end(),x)==d.end()){int v=gf.lg[1^gf.ex[mod(7*t*(x-d[i]),G)]];assert(v>=0);z.f[x][i]=v;z.twice[x][i]=2*v%G;}}return z;}
struct Counts{U sign=0,root1=0,root2=0,allroots=0,exact=0;void add(Counts c){sign+=c.sign;root1+=c.root1;root2+=c.root2;allroots+=c.allroots;exact+=c.exact;}};
bool exact(D d,E e){array<int,P>n{};n.fill(1);for(int x:d)n[x]--;for(int x:e)n[x]++;array<array<I,P>,R+1>f{};f[0][0]=1;int done=0;for(int x=0;x<P;x++)for(int j=0;j<n[x];j++){done++;for(int k=min(R,done);k>0;k--)for(int y=0;y<P;y++)f[k][y]+=f[k-1][mod(y-x)];}return all_of(f[R].begin(),f[R].end(),[&](I a){return a==f[R][0];});}
struct HalfList{int k;vector<array<uint8_t,4>> lab;array<vector<U>,3> m;vector<array<uint16_t,8>> logs;array<int,P+1>start{};};
struct Search{
 D d;vector<int>labels;array<bool,P>allowed{};array<array<U,P>,3>masks{};array<U,3>consts{};array<Root,8>roots;
 Search(D dd):d(dd){for(int x=0;x<P;x++)if(find(d.begin(),d.end(),x)==d.end()){labels.push_back(x);allowed[x]=true;}assert(labels.size()==69);for(int t=1;t<=H;t++){D a=d;for(int&x:a)x=mod(t*x);sort(a.begin(),a.end());U m=U(1)<<(t-1);for(int j=0;j<3;j++){if((a[j+1]-a[j]-1)&1)consts[j]|=m;for(int x:labels){int y=mod(t*x);if(a[j]<y&&y<a[j+1])masks[j][x]|=m;}}}for(int k=0;k<8;k++)roots[k]=root(gf.reps[k],d);}
 HalfList list(int k)const{assert(0<=k&&k<=4);HalfList h;h.k=k;array<uint8_t,4>a{};array<U,3>m{};L l{};auto rec=[&](auto&&self,int j,int lo,array<U,3>mm,L ll)->void{if(j==k){h.lab.push_back(a);for(int z=0;z<3;z++)h.m[z].push_back(mm[z]);array<uint16_t,8>v{};for(int i=0;i<8;i++)v[i]=ll[i];h.logs.push_back(v);return;}for(int i=lo;i<=(int)labels.size()-(k-j);i++){int x=labels[i];a.at(j)=x;auto z=mm;for(int t=0;t<3;t++)z[t]^=masks[t][x];L w=ll;for(int t=0;t<8;t++)w[t]=(w[t]+roots[t/4].f[x][t%4])%G;self(self,j+1,i+1,z,w);}};rec(rec,0,0,m,l);assert(h.lab.size()==choose(69,k));int i=0;if(k)for(int x=0;x<=P;x++){while(i<(int)h.lab.size()&&h.lab[i][0]<x)i++;h.start[x]=i;}return h;}
 bool rootpass(const E&e,int k)const{int s=0;for(int i=0;i<4;i++){int a=roots[k].base[i];for(int x:e)a+=roots[k].f[x][i];s^=gf.ex[a%G];}return s==0;}
 void finish(const HalfList&left,int li,const HalfList&right,int ri,const array<int,4>&f,int n,int x,const L&l,Counts&c)const{c.root1++;int z=0;for(int i=0;i<4;i++)z^=gf.ex[l[i+4]+roots[1].twice[x][i]];if(z)return;c.root2++;E e;int q=0;for(int i=0;i<left.k;i++)e[q++]=left.lab[li][i];for(int i=0;i<right.k;i++)e[q++]=right.lab[ri][i];for(int i=0;i<n-1;i++){e[q++]=f[i];e[q++]=f[i];}e[q++]=x;e[q++]=x;assert(q==9&&rootpass(e,0)&&rootpass(e,1));for(int k=2;k<8;k++)if(!rootpass(e,k))return;c.allroots++;if(exact(d,e)){c.exact++;sort(e.begin(),e.end());
 #pragma omp critical
 {cerr<<"UNIFORM D";for(int x:d)cerr<<' '<<x;cerr<<" E";for(int x:e)cerr<<' '<<x;cerr<<'\n';}
 }}
 void solve(const HalfList&left,int li,const HalfList&right,int ri,const array<int,4>&f,int n,int lo,const L&l,Counts&c)const{int A=0,B=0;for(int i=0;i<4;i++){A^=gf.ex[l[i]];B^=gf.ex[l[i]+roots[0].shift[i]];}if(B){if(!A)return;int x=roots[0].label[mod(gf.lg[A]-gf.lg[B],G)];if(x>=lo&&x>=0&&allowed[x])finish(left,li,right,ri,f,n,x,l,c);}else if(!A){for(int x:labels)if(x>=lo)finish(left,li,right,ri,f,n,x,l,c);}}
 void handle(const HalfList&left,int li,const HalfList&right,int ri,int k,Counts&c)const{c.sign++;L l;for(int i=0;i<8;i++)l[i]=(roots[i/4].base[i%4]+left.logs[li][i]+right.logs[ri][i])%G;int n=(9-k)/2;array<int,4>f{};auto rec=[&](auto&&self,int j,int lo,L w)->void{if(j==n-1){solve(left,li,right,ri,f,n,lo,w,c);return;}for(int x:labels)if(x>=lo){f[j]=x;L z;for(int i=0;i<8;i++)z[i]=(w[i]+roots[i/4].twice[x][i%4])%G;self(self,j+1,x,z);}};rec(rec,0,0,l);}
 Counts run(int k)const{auto left=list(k/2),right=list(k-k/2);U total=0;for(auto&a:left.lab)total+=right.lab.size()-(left.k?right.start[a[left.k-1]+1]:0);assert(total==choose(69,k));Counts out;
 #pragma omp parallel
 {Counts c;
  #pragma omp for schedule(dynamic,16)
  for(int l=0;l<(int)left.lab.size();l++){U a=left.m[0][l]^consts[0],b=left.m[1][l]^consts[1],v=left.m[2][l]^consts[2];int r=left.k?right.start[left.lab[l][left.k-1]+1]:0,n=right.lab.size();
#ifdef __AVX512F__
   __m512i va=_mm512_set1_epi64(a),vb=_mm512_set1_epi64(b),vv=_mm512_set1_epi64(v),all=_mm512_set1_epi64(ALL);for(;r+8<=n;r+=8){auto xa=_mm512_xor_si512(va,_mm512_loadu_si512(right.m[0].data()+r)),xb=_mm512_xor_si512(vb,_mm512_loadu_si512(right.m[1].data()+r)),xc=_mm512_xor_si512(vv,_mm512_loadu_si512(right.m[2].data()+r));unsigned mask=_mm512_cmpeq_epi64_mask(_mm512_or_si512(_mm512_or_si512(xa,xb),xc),all);for(;mask;mask&=mask-1)handle(left,l,right,r+__builtin_ctz(mask),k,c);}
#endif
   for(;r<n;r++)if(((a^right.m[0][r])|(b^right.m[1][r])|(v^right.m[2][r]))==ALL)handle(left,l,right,r,k,c);
  }
  #pragma omp critical
  {out.add(c);}
 }return out;}
};
int main(int argc,char**argv){auto ds=shapes();int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):ds.size(),klo=argc>3?atoi(argv[3]):1,khi=argc>4?atoi(argv[4]):7;assert(0<=lo&&lo<=hi&&hi<=(int)ds.size()&&klo>=1&&khi<=7&&klo%2&&khi%2);for(int i=lo;i<hi;i++){Search s(ds[i]);for(int k=klo;k<=khi;k+=2){auto t0=chrono::steady_clock::now();auto c=s.run(k);double sec=chrono::duration<double>(chrono::steady_clock::now()-t0).count();cout<<i;for(int x:ds[i])cout<<' '<<x;cout<<" k "<<k<<" sign "<<c.sign<<" root1 "<<c.root1<<" root2 "<<c.root2<<" all "<<c.allroots<<" exact "<<c.exact<<" sec "<<sec<<endl;}}return 0;}
