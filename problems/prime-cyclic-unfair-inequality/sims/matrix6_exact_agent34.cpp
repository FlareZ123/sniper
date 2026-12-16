// A34: exact canonical row-inclusion enumeration and GCD filter.
// g++ -O3 -std=c++17 -DDIM=6 matrix6_exact_agent34.cpp -lgmpxx -lgmp -o matrix6_exact
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <gmpxx.h>
#include <limits>
#include <set>
#include <vector>
using namespace std;
#ifndef DIM
#define DIM 6
#endif
constexpr int M=DIM, K=M+3, ALL=1<<M;
using Rows=array<unsigned,M>;
struct Perm{array<int,M> p;array<unsigned,ALL> map;};
vector<Perm> perms;
vector<unsigned> opts[M][M];
array<int,M> degrees;
Rows rows;
uint64_t sorted_good=0, labeled_good=0, classes=0, pass1=0, pass2=0, singpass=0, tuples=0;
using IP=array<int64_t,K>;
int deg(const IP&a){for(int i=K-1;i>=0;--i)if(a[i])return i;return -1;}
// All roots removed here are rational integers; an irreducible degree>=2
// monic integral minimal polynomial is coprime to every removed factor.
IP strip(IP a){
 for(int x: {0,1,-1,2,-2,3,-3,4,-4,5,-5}){
  int d=deg(a);while(d>0){
   IP q{};q[d-1]=a[d];for(int i=d-1;i>=1;--i)q[i-1]=a[i]+x*q[i];
   if(a[0]+x*q[0])break;
   a=q;--d;
  }
 }
 return a;
}
void cramer(const Rows&R,IP&H,array<IP,M>&N){
 int A[M][M]{}, B[M][M]{}, traces[M+1]{};
 for(int i=0;i<M;i++)A[i][i]=1;
 // A=E^k; traces for Newton identities det(xI+E).
 for(int k=1;k<=M;k++){
  for(int i=0;i<M;i++)for(int j=0;j<M;j++){
   int v=0;unsigned t=R[i];while(t){int l=__builtin_ctz(t);t&=t-1;v+=A[l][j];}B[i][j]=v;
  }
  for(int i=0;i<M;i++)for(int j=0;j<M;j++)A[i][j]=B[i][j];
  for(int i=0;i<M;i++)traces[k]+=A[i][i];
 }
 H={};H[M]=1;
 for(int k=1;k<=M;k++){
  int64_t a=0;for(int i=1;i<=k;i++)a+=(i&1?1:-1)*H[M-(k-i)]*traces[i];
  assert(a%k==0);H[M-k]=a/k;
 }
 for(int i=0;i<M;i++){N[i]={};N[i][M-1]=1;}
 for(int k=M-1;k>=1;k--){for(int i=0;i<M;i++){
  int64_t v=H[k];unsigned t=R[i];while(t){int l=__builtin_ctz(t);t&=t-1;v-=N[l][k];}N[i][k-1]=v;
 }}
 for(int i=0;i<M;i++){int64_t v=0;unsigned t=R[i];while(t){int l=__builtin_ctz(t);t&=t-1;v+=N[l][0];}assert(v==H[0]);}
}
template<int P> struct Mod{
 struct Pol {array<int,K> c{};int d=-1;};
 static int inv[P];
 static void init(){inv[1]=1;for(int a=2;a<P;a++)inv[a]=P-(P/a)*inv[P%a]%P;}
 static int norm(int64_t x){x%=P;return x<0?x+P:x;}
 static void trim(Pol&a){while(a.d>=0&&!a.c[a.d])--a.d;}
 static Pol from(const IP&a){Pol x;for(int i=0;i<K;i++)x.c[i]=norm(a[i]);x.d=K-1;trim(x);return x;}
 static Pol gcd2(Pol a,Pol b){
  if(a.d<b.d)swap(a,b);
  while(b.d>=2){int z=inv[b.c[b.d]];for(int k=a.d;k>=b.d;--k){
    int t=a.c[k]*z%P;if(!t)continue;
    for(int j=0;j<=b.d;j++)a.c[k-b.d+j]=norm(a.c[k-b.d+j]-t*b.c[j]);
   }trim(a);swap(a,b);
  }
  if(b.d>=0||a.d<2){Pol t;t.d=0;t.c[0]=1;return t;}
  int z=inv[a.c[a.d]];for(int j=0;j<=a.d;j++)a.c[j]=a.c[j]*z%P;return a;
 }

};
template<int P>int Mod<P>::inv[P]{};
uint64_t key(const Rows&r){uint64_t k=0;int t=0;for(int i=0;i<M;i++)for(int j=0;j<M;j++)if(i!=j){if(r[i]>>j&1)k|=uint64_t(1)<<t;++t;}return k;}
// Exact primitive pseudo-remainder GCD over Q[x].  GMP prevents any
// intermediate overflow; inputs and final monic divisors have small degree.
using ZP=vector<mpz_class>;
void trimz(ZP&a){while(!a.empty()&&a.back()==0)a.pop_back();}
void primitive(ZP&a){trimz(a);if(a.empty())return;mpz_class g=0;for(auto&c:a){mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),c.get_mpz_t());if(g==1)break;}if(a.back()<0)g=-g;if(g!=1)for(auto&c:a)c/=g;}
ZP toz(const IP&a){ZP z;for(int i=0;i<=deg(a);i++)z.emplace_back(a[i]);return z;}
IP fromz(const ZP&a){IP z{};for(size_t i=0;i<a.size();i++){assert(a[i].fits_slong_p());z[i]=a[i].get_si();}return z;}
IP gcdz(const IP&a,const IP&b){
 ZP A=toz(a),B=toz(b);primitive(A);primitive(B);
 if(A.size()<B.size())swap(A,B);
 while(!B.empty()){
  if(B.size()==1){IP t{};t[0]=1;return t;}
  while(A.size()>=B.size()){
   size_t k=A.size()-B.size();mpz_class c=A.back(),d=B.back();
   for(auto&z:A)z*=d;for(size_t j=0;j<B.size();j++)A[k+j]-=c*B[j];primitive(A);
  }
  swap(A,B);
 }
 return fromz(A);
}
IP divz(IP a,const IP&b){IP q{};int d=deg(b);assert(d>=0&&b[d]==1);for(int k=deg(a);k>=d;k--){int64_t t=a[k];q[k-d]=t;for(int j=0;j<=d;j++)a[k-d+j]-=t*b[j];}assert(deg(a)==-1);return q;}
int binom(int n,int k){int b=1;for(int j=1;j<=k;j++)b=b*(n-j+1)/j;return b;}
bool unit_root_possible(const IP&a){
 // Descartes on (1+t)^d a(t/(1+t)).  Positive root necessary.
 int d=deg(a);if(d<2)return false;bool pos=false,neg=false;
 for(int k=0;k<=d;k++){int64_t c=0;for(int i=0;i<=k;i++)c+=int64_t(a[i])*binom(d-i,k-i);pos|=c>0;neg|=c<0;}
 return pos&&neg;
}
void print_candidate(uint64_t k,char kind,const IP&p){cout<<k<<' '<<kind;for(int j=0;j<=deg(p);j++)cout<<' '<<p[j];cout<<'\n';++tuples;}
void algebra_filter(const Rows&R){
 IP H;array<IP,M>N;cramer(R,H,N);uint64_t kkey=key(R);
 array<IP,M> cg;IP g0=H;
 for(int i=0;i<M;i++){cg[i]=gcdz(H,N[i]);assert(cg[i][deg(cg[i])]==1);g0=gcdz(g0,cg[i]);}
 g0=strip(g0);if(unit_root_possible(g0)){print_candidate(kkey,'S',g0);++singpass;}
 array<array<IP,3>,M> G;IP TH{};
 for(int i=0;i<K;i++)TH[i]=H[i]-(i>=1?H[i-1]:0)+(i>=2?H[i-2]:0);
 array<array<Mod<101>::Pol,3>,M> gmod;
 for(int i=0;i<M;i++){
  for(int k=0;k<K;k++){
   G[i][0][k]=N[i][k]-(k>=1?H[k-1]:0);
   G[i][1][k]=N[i][k]-H[k]+(k>=1?H[k-1]:0);
   G[i][2][k]=N[i][k]-TH[k];
  }
  for(int f=0;f<3;f++){
   G[i][f]=strip(divz(G[i][f],cg[i]));
   if(!unit_root_possible(G[i][f]))G[i][f]={1};
   gmod[i][f]=Mod<101>::from(G[i][f]);
  }
 }
 set<IP> cand;
 for(int i=0;i<M;i++)for(int j=0;j<i;j++)for(int f=0;f<3;f++)for(int h=0;h<3;h++){
  if(gmod[i][f].d<2||gmod[j][h].d<2)continue;
  if(Mod<101>::gcd2(gmod[i][f],gmod[j][h]).d<2)continue;
  IP q=gcdz(G[i][f],G[j][h]);if(unit_root_possible(q))cand.insert(q);
 }
 if(cand.empty())return;++pass1;
 array<IP,ALL> subs;for(int k=0;k<K;k++)subs[0][k]=-TH[k];
 for(int s=1;s<ALL;s++){int i=__builtin_ctz(unsigned(s));for(int k=0;k<K;k++)subs[s][k]=subs[s&(s-1)][k]+N[i][k];}
 set<IP> final;
 for(const IP&c:cand){auto cm=Mod<101>::from(c);for(int s=1;s<ALL;s++){
  if(Mod<101>::gcd2(cm,Mod<101>::from(subs[s])).d<2)continue;
  IP q=gcdz(c,subs[s]);if(unit_root_possible(q))final.insert(q);
 }}
 if(!final.empty())++pass2;for(auto&q:final)print_candidate(kkey,'N',q);
}
vector<const Perm*> subgroup;
int mult;
void leaf(){
 ++sorted_good;labeled_good+=mult;
 // Canonical key is full row mask array compared from last row to first.
 // Only permutations preserving the nondecreasing outdegree tuple are needed.
 for(auto pp:subgroup){bool smaller=false;for(int i=M-1;i>=0;i--){unsigned v=pp->map[rows[pp->p[i]]];if(v<rows[i]){smaller=true;break;}if(v>rows[i])break;}if(smaller)return;}
 ++classes;algebra_filter(rows);
}
void choose_rows(int i){if(i==M){leaf();return;}for(unsigned x:opts[i][degrees[i]]){
 bool good=true;for(int j=0;j<i;j++){
  unsigned y=rows[j];if(((x>>j&1)&&((y&x)==y))||((y>>i&1)&&((x&y)==x))){good=false;break;}
 }if(good){rows[i]=x;choose_rows(i+1);}
}}
void choose_degrees(int i,int low){
 if(i==M){
  subgroup.clear();for(auto&pp:perms){bool ok=true;for(int j=0;j<M;j++)if(degrees[j]!=degrees[pp.p[j]]){ok=false;break;}if(ok)subgroup.push_back(&pp);}
  assert(perms.size()%subgroup.size()==0);mult=perms.size()/subgroup.size();choose_rows(0);return;
 }
 for(int k=low;k<M;k++){degrees[i]=k;choose_degrees(i+1,k);}
}
int main(){
 array<int,M> p; iota(p.begin(),p.end(),0);do{Perm pp;pp.p=p;for(int v=0;v<ALL;v++){unsigned u=0;for(int i=0;i<M;i++)if(v>>p[i]&1)u|=1u<<i;pp.map[v]=u;}perms.push_back(pp);}while(next_permutation(p.begin(),p.end()));
 for(int i=0;i<M;i++)for(unsigned v=1;v<ALL;v++)if(!(v>>i&1))opts[i][__builtin_popcount(v)].push_back(v);
 Mod<101>::init();choose_degrees(0,1);
 cerr<<"DIM="<<M<<" sorted good="<<sorted_good<<" labeled good="<<labeled_good<<" classes="<<classes<<" boundary graphs="<<pass1<<" subset graphs="<<pass2<<" singular graphs="<<singpass<<" output tuples="<<tuples<<'\n';
 if(M==5)assert(classes==1387);
 if(M==6)assert(sorted_good==8379162 && labeled_good==140649421 && classes==202944 && pass1==118313 && pass2==104422 && singpass==384 && tuples==150920);
}
