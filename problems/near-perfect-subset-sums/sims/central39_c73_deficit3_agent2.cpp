// A2: exhaustive C73 scalar central deficit-three sieve, m=78,r=39.
// Sorted 4+4 split, exact conjugate sign mask, finite-field pole identities.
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
using namespace std; using U=uint64_t; using I=__int128_t;
constexpr int P=73,R=39,H=36,F=5; constexpr U ALL=(U(1)<<H)-1;
using D=array<int,3>; using E=array<int,8>; using Half=array<int,4>;
int mod(int x,int q=P){x%=q;return x<0?x+q:x;}
int power(int x,int n,int q){int a=1;for(;n;n>>=1,x=int(U(x)*x%q))if(n&1)a=int(U(a)*x%q);return a;}
int inv(int x,int q){assert(x);return power(x,q-2,q);}
vector<D> shapes(){set<D>s;for(int t=2;t<P;t++){D d{0,1,t},b=d;for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j){D c;for(int k=0;k<3;k++)c[k]=mod((d[k]-d[i])*inv(mod(d[j]-d[i]),P));sort(c.begin(),c.end());b=min(b,c);}s.insert(b);}return {s.begin(),s.end()};}
struct Field{int q,w,c[2];array<array<int,2>,P> ratio{};};
Field field(int q,D d){for(int i=2;i*i<=q;i++)assert(q%i);assert((q-1)%P==0);int w=1;for(int a=2;w==1;a++)w=power(a,(q-1)/P,q);assert(w!=1&&power(w,P,q)==1);array<int,P> wp{};wp[0]=1;for(int x=1;x<P;x++)wp[x]=wp[x-1]*w%q;int den[3]={1,1,1};for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j)den[i]=den[i]*mod(1-wp[mod(d[j]-d[i])],q)%q;Field f;f.q=q;f.w=w;for(int i=1;i<3;i++)f.c[i-1]=wp[mod(R*(d[i]-d[0]))]*den[0]%q*inv(den[i],q)%q;for(int x=0;x<P;x++)if(find(d.begin(),d.end(),x)==d.end())for(int i=1;i<3;i++)f.ratio[x][i-1]=mod(1-wp[mod(x-d[i])],q)*inv(mod(1-wp[mod(x-d[0])],q),q)%q;return f;}
struct Counts{U sign=0;array<U,F> pass{};U exact=0;};
bool exact(D d,E e){array<int,P> n{};n.fill(1);for(int x:d)n[x]--;for(int x:e)n[x]++;array<array<I,P>,R+1> f{};f[0][0]=1;int done=0;for(int x=0;x<P;x++)for(int i=0;i<n[x];i++){done++;for(int k=min(R,done);k>0;k--)for(int y=0;y<P;y++)f[k][y]+=f[k-1][mod(y-x)];}return all_of(f[R].begin(),f[R].end(),[&](I a){return a==f[R][0];});}
struct Search{
 D d;vector<int> labels;array<U,P> A{},B{};U ca=0,cb=0;array<Field,F> fields;
 vector<Half> halves;vector<U> aa,bb;vector<array<array<uint16_t,2>,F>> prod;array<int,P> start{};
 Search(D dd):d(dd){for(int x=0;x<P;x++)if(find(d.begin(),d.end(),x)==d.end())labels.push_back(x);assert(labels.size()==70);
  for(int t=1;t<=H;t++){D a=d;for(int&x:a)x=mod(t*x);sort(a.begin(),a.end());U m=U(1)<<(t-1);if((a[1]-a[0]-1)&1)ca|=m;if((a[2]-a[1]-1)&1)cb|=m;for(int x:labels){int y=mod(t*x);if(a[0]<y&&y<a[1])A[x]|=m;if(a[1]<y&&y<a[2])B[x]|=m;}}
  int primes[F]={293,439,877,1607,1753};for(int k=0;k<F;k++)fields[k]=field(primes[k],d);
  for(int a:labels)for(int b:labels)if(b>=a)for(int c:labels)if(c>=b)for(int e:labels)if(e>=c){Half x{a,b,c,e};halves.push_back(x);aa.push_back(A[a]^A[b]^A[c]^A[e]);bb.push_back(B[a]^B[b]^B[c]^B[e]);array<array<uint16_t,2>,F> p{};for(int k=0;k<F;k++)for(int j=0;j<2;j++){int q=fields[k].q,z=1;for(int y:x)z=z*fields[k].ratio[y][j]%q;p[k][j]=z;}prod.push_back(p);}
  // C(73,4): four indexed extra labels in nondecreasing order from 70 choices.
  assert(halves.size()==1088430);int i=0;for(int x=0;x<P;x++){while(i<(int)halves.size()&&halves[i][0]<x)i++;start[x]=i;}
 }
 void candidate(int l,int r,Counts&c)const{c.sign++;for(int k=0;k<F;k++){int q=fields[k].q;U x=U(fields[k].c[0])*prod[l][k][0]*prod[r][k][0]%q,y=U(fields[k].c[1])*prod[l][k][1]*prod[r][k][1]%q;if((1+x+y)%q)return;c.pass[k]++;}E e;copy(halves[l].begin(),halves[l].end(),e.begin());copy(halves[r].begin(),halves[r].end(),e.begin()+4);assert(is_sorted(e.begin(),e.end()));if(exact(d,e)){c.exact++;
   #pragma omp critical
   {cerr<<"UNIFORM D";for(int x:d)cerr<<' '<<x;cerr<<" E";for(int x:e)cerr<<' '<<x;cerr<<'\n';}
  }}
 Counts run()const{Counts out;U total=0;for(auto&h:halves)total+=halves.size()-start[h[3]];assert(total==21042072975ULL);
  #pragma omp parallel
  {Counts c;
   #pragma omp for schedule(dynamic,32)
   for(int l=0;l<(int)halves.size();l++){U a=aa[l]^ca,b=bb[l]^cb;int r=start[halves[l][3]],n=halves.size();
#ifdef __AVX512F__
    __m512i va=_mm512_set1_epi64(a),vb=_mm512_set1_epi64(b),all=_mm512_set1_epi64(ALL);for(;r+8<=n;r+=8){auto xa=_mm512_xor_si512(va,_mm512_loadu_si512(aa.data()+r)),xb=_mm512_xor_si512(vb,_mm512_loadu_si512(bb.data()+r));unsigned mask=_mm512_cmpeq_epi64_mask(_mm512_or_si512(xa,xb),all);for(;mask;mask&=mask-1)candidate(l,r+__builtin_ctz(mask),c);}
#endif
    for(;r<n;r++)if(((a^aa[r])|(b^bb[r]))==ALL)candidate(l,r,c);
   }
   #pragma omp critical
   {out.sign+=c.sign;for(int k=0;k<F;k++)out.pass[k]+=c.pass[k];out.exact+=c.exact;}
  }return out;
 }
};
int main(int argc,char**argv){auto ds=shapes();cerr<<"shapes "<<ds.size()<<'\n';int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):ds.size();assert(0<=lo&&lo<=hi&&hi<=(int)ds.size());for(int i=lo;i<hi;i++){auto t0=chrono::steady_clock::now();Search s(ds[i]);auto c=s.run();double sec=chrono::duration<double>(chrono::steady_clock::now()-t0).count();cout<<i;for(int x:ds[i])cout<<' '<<x;cout<<" sign "<<c.sign<<" field";for(auto x:c.pass)cout<<' '<<x;cout<<" exact "<<c.exact<<" sec "<<sec<<endl;}}
