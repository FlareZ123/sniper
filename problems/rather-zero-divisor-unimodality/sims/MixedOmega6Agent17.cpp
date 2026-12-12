// Exact finite proof for p^2 q^2 r^2, p^3 q r s and p^2 q^2 r s.
// g++ -O3 -std=c++17 -Wall -Wextra -Werror MixedOmega6Agent17.cpp -lgmpxx -lgmp -o mixed6
// ./mixed6 residual.txt    (assertions must be enabled)
#include <algorithm>
#include <cassert>
#include <climits>
#include <cstdint>
#include <fstream>
#include <gmpxx.h>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using u64=uint64_t; using u128=__uint128_t; using u32=uint32_t;
using Mask=u64; using Rows=map<Mask,int>;
static_assert(ULONG_MAX>=0xffffffffffffffffull,"GMP needs uint64_t limbs");
constexpr u64 SCALE=1ull<<32;
u64 divceil(u128 a,u128 b){assert(b);return (a+b-1)/b;}
u64 mulceil(u64 a,u64 b){return divceil((u128)a*b,SCALE);}
u64 powceil(u64 a,unsigned n){u64 r=SCALE;while(n){if(n&1)r=mulceil(r,a);n>>=1;if(n)a=mulceil(a,a);}return r;}
u64 powint(u64 p,unsigned a){u64 r=1;while(a--)r*=p;return r;}
u64 phi_power(u64 p,unsigned a){return a?(p-1)*powint(p,a-1):1;}
struct Model{
 vector<unsigned> exp; vector<vector<unsigned>> V; vector<Mask> adj; vector<unsigned> clique,comp;
 map<Mask,Rows> memo; vector<pair<int,Rows>> branches;
 unsigned K,T;u64 C,A;int center=-1;
 explicit Model(vector<unsigned> e):exp(move(e)){
  vector<unsigned> v(exp.size()); gen(v,0); assert(V.size()<64);
  unsigned n=V.size();adj.assign(n,0);comp.resize(n);Mask F=0;
  for(unsigned i=0;i<n;++i){bool sq=true;vector<unsigned> c(exp.size());
   for(unsigned j=0;j<exp.size();++j){sq&=2*V[i][j]>=exp[j];c[j]=exp[j]-V[i][j];}
   auto it=find(V.begin(),V.end(),c);assert(it!=V.end());comp[i]=it-V.begin();if(comp[i]==i)center=i;
   if(sq)clique.push_back(i);else F|=1ull<<i;
   for(unsigned j=0;j<n;++j)if(i!=j){bool edge=true;for(unsigned k=0;k<exp.size();++k)edge&=V[i][k]+V[j][k]>=exp[k];if(edge)adj[i]|=1ull<<j;}
  }
  branches.push_back({-1,recurse(F)});for(auto i:clique)branches.push_back({(int)i,recurse(F&~adj[i])});
  vector<pair<unsigned,unsigned>> counts;
  for(auto &br:branches){unsigned p=0,m=0;for(auto [s,c]:br.second){assert(c);assert(!(s&~F));if(c>0)p+=c;else m-=c;}counts.push_back({p,m});}
  T=1;for(auto a:exp)T*=a+1;
  if(exp==vector<unsigned>{2,2,2}){assert((counts==vector<pair<unsigned,unsigned>>{{23,22},{23,22},{4,3},{4,3},{1,0},{4,3},{1,0},{1,0}}));assert(center==12&&branches[0].second==branches[1].second);K=200;A=22;}
  else if(exp==vector<unsigned>{3,1,1,1}){assert((counts==vector<pair<unsigned,unsigned>>{{127,126},{1,0}}));assert(center<0);K=175;A=126;}
  else{assert((counts==vector<pair<unsigned,unsigned>>{{249,248},{7,6},{1,0},{1,0}}));assert(center<0);K=425;A=248;}
  C=(2ull*(T-2)+1)*K*K;
 }
 void gen(vector<unsigned>&v,unsigned i){if(i==exp.size()){if(v!=vector<unsigned>(exp.size(),0)&&v!=exp)V.push_back(v);return;}for(unsigned x=0;x<=exp[i];++x){v[i]=x;gen(v,i+1);}}
 Rows recurse(Mask m){auto it=memo.find(m);if(it!=memo.end())return it->second;Rows r;
  if(!m)r[0]=1;else{Mask iso=0;unsigned v=0,best=0;
   for(Mask a=m;a;a&=a-1){unsigned i=__builtin_ctzll(a),d=__builtin_popcountll(adj[i]&m);if(!d)iso|=1ull<<i;if(d>best){v=i;best=d;}}
   if(iso){for(auto [s,c]:recurse(m&~iso))r[s|iso]=c;}
   else{assert(best);r=recurse(m&~(1ull<<v));for(auto [s,c]:recurse(m&~(adj[v]|(1ull<<v)))){r[s|1ull<<v]+=c;r[s]-=c;}}
  }
  for(auto it2=r.begin();it2!=r.end();){if(!it2->second)it2=r.erase(it2);else ++it2;}return memo[m]=r;
 }
 vector<u64> weights(const vector<u64>&P)const{vector<u64>w;for(auto &v:V){u64 a=1;for(unsigned i=0;i<exp.size();++i)a*=phi_power(P[i],exp[i]-v[i]);w.push_back(a);}return w;}
 u64 degree(const vector<u64>&w)const{u64 D=center>=0;for(unsigned i=0;i<w.size();++i)if(i<comp[i])D+=max(w[i],w[comp[i]]);return D;}
 u64 weight(Mask m,const vector<u64>&w)const{u64 s=0;for(;m;m&=m-1)s+=w[__builtin_ctzll(m)];return s;}
};
u64 upper(u64 D,u64 z,unsigned k){ // A99 uniform low-half tail bound for unshifted row.
 if(z<2||D-z<k-1)return 0;
 u64 b=min(divceil((u128)SCALE*z,2*D),divceil(SCALE,2*(k+1)));
 if((u128)(z-1)*(k+1)>D){u64 a=divceil((u128)SCALE*(D-z),D-2),t=powceil(a,k-1);b=min(b,divceil((u128)t*k*z*(z-1),2*(u128)D*(D-1)));}return b;
}
bool early(u64 N,u64 E2,unsigned j){return (u128)(j-1)*(2*N+4*E2)<=(u128)N*N && (u128)2*E2*((u64)j*j-1)<(u128)N*(N+1);}
unsigned earlymax(u64 N,u64 E2,unsigned K){unsigned lo=1,hi=K-1;while(lo<hi){unsigned mid=(lo+hi+1)/2;if(early(N,E2,mid))lo=mid;else hi=mid-1;}return lo;}
struct Eval{
 const Model&M;vector<u64>w,zs;u64 D,N,E2,Bp=0,Bm=0,M0=0; map<pair<u64,unsigned>,long> terms;
 Eval(const Model&m,const vector<u64>&P,u64 n,u64 N_,u64 E2_):M(m),w(M.weights(P)),D(M.degree(w)),N(N_),E2(E2_){
  M0=M.center>=0?w[M.center]-1:0;assert(2*D+M0>=N);assert(accumulate(w.begin(),w.end(),0ull)==N);
  u64 edges2=0;for(unsigned i=0;i<w.size();++i){u64 d=1;for(unsigned j=0;j<P.size();++j)d*=powint(P[j],M.V[i][j]);bool sq=find(M.clique.begin(),M.clique.end(),i)!=M.clique.end();edges2+=w[i]*(d-1-sq);}assert(edges2==E2&&n>=N);
  // Split self-complement clique factor (1+w*x) into t+(w-1)*x.
  for(auto &br:M.branches){if(br.first>=0&&br.first==M.center)continue;unsigned sh=br.first>=0;u64 factor=sh?w[br.first]:1;
   for(auto [mask,c]:br.second){u64 d=M.weight(mask,w);
    if(!sh&&M.center>=0){terms[{d+1,0}]+=c;terms[{d,1}]+=(long)M0*c;}else terms[{d,sh}]+=(long)factor*c;
   }
  }
  bool top=false;
  for(auto [ds,c]:terms){auto [d,sh]=ds;assert(d+sh<=D);
    if(!sh&&c>0){if(d==D)top=true;if(D-d>=2)for(long j=0;j<c;++j)zs.push_back(D-d);}
    if(sh&&d+1<D){if(c>0)Bp+=c;else Bm-=c;}
  }
  assert(top&&zs.size()<=M.A);
  if(M.center>=0){u64 a=P[0]-1,b=P[1]-1,c=P[2]-1;assert(3*(7*(a*b+a*c+b*c)+a+b+c)<=D);assert(Bp+Bm<=44*M0+7*(a*b+a*c+b*c)+a+b+c);}
  else if(M.exp[0]==3)assert(81*(Bp+Bm)<=D);
  else assert(81*(Bp+Bm)<=13*D);
  long i0=0;__int128 i1=0;for(auto [ds,c]:terms){auto [d,s]=ds;if(!s){i0+=c;i1+=(__int128)c*d;}else i1+=c;}assert(i0==1&&i1==N);
 }
 bool gate(unsigned k)const{
  assert(k>=6);u64 j=max<u64>(k,D/2),A=0;for(u64 z:zs)if(D-z>=j-1)++A;
  if(4*((u128)A*D+(u128)(Bp+Bm)*(j+1))>3*(u128)((u128)D+(u128)M0*j)*(j+1))return false;
  if(D<2ull*(k+1))return true;
  u64 sum=divceil((u128)SCALE*(Bp+2*Bm),2*D);for(auto z:zs){sum+=upper(D,z,k);if(21*(u128)sum*D>10*(u128)SCALE*((u128)D+(u128)M0*k))return false;}return 21*(u128)sum*D<=10*(u128)SCALE*((u128)D+(u128)M0*k);
 }
 void verify(unsigned lo,unsigned hi)const{
  assert(lo>=2&&lo<=hi&&hi<D);unsigned L=lo-1,H=hi+1;vector<mpz_class> coef(H-L+1);
  for(auto [ds,c]:terms){auto [d,s]=ds;if(!c||d+s<L)continue;unsigned start=max(L,s);mpz_class term;mpz_bin_uiui(term.get_mpz_t(),d,start-s);
   for(unsigned k=start;k<=H;++k){if(c>0)mpz_addmul_ui(coef[k-L].get_mpz_t(),term.get_mpz_t(),c);else mpz_submul_ui(coef[k-L].get_mpz_t(),term.get_mpz_t(),-c);
    if(k==H||k>=d+s)break;
    mpz_mul_ui(term.get_mpz_t(),term.get_mpz_t(),d-k+s);mpz_divexact_ui(term.get_mpz_t(),term.get_mpz_t(),k+1-s);
   }
  }
  for(auto &a:coef)assert(a>0);
  for(unsigned k=lo;k<=hi;++k){unsigned j=k-L;if(coef[j]*coef[j]<=coef[j-1]*coef[j+1]){cerr<<"LC FAIL at "<<k<<" D="<<D<<" N="<<N<<'\n';exit(1);}}
 }
};
vector<u64> primes(unsigned maxprime){vector<bool> a(maxprime+1,true);a[0]=a[1]=false;for(unsigned p=2;(u64)p*p<=maxprime;++p)if(a[p])for(unsigned j=p*p;j<=maxprime;j+=p)a[j]=false;vector<u64> ps;for(unsigned p=2;p<=maxprime;++p)if(a[p])ps.push_back(p);return ps;}
struct Run{
 const Model&M; const vector<u64>&ps;ofstream &out;vector<unsigned> perm;vector<u64>sorted;
 u64 total=0,ef=0,fast=0,res=0,checks=0,maxn=0,maxwin=0,maxEnumerated=0;
 Run(const Model&m,const vector<u64>&p,ofstream&o):M(m),ps(p),out(o),perm(m.exp),sorted(m.exp.size()){}
 void process(u64 n){vector<u64>P;for(unsigned e=3;e>=1;--e)for(unsigned j=0;j<perm.size();++j)if(perm[j]==e)P.push_back(sorted[j]);assert(P.size()==perm.size());
  u64 phi=1,a=1,Q=1,checkn=1;for(unsigned j=0;j<P.size();++j){u64 p=P[j];unsigned e=M.exp[j];phi*=phi_power(p,e);a*=powint(p,e)+(u64)e*phi_power(p,e);Q*=powint(p,e/2);checkn*=powint(p,e);}assert(checkn==n);u64 N=n-phi-1,E2=a-2*n+1-(Q-1);assert(E2<=(M.T-2)*n);total++;maxEnumerated=max(maxEnumerated,n);
  if(early(N,E2,M.K-1)){ef++;return;}unsigned J=earlymax(N,E2,M.K),lo=max(6u,J+1),hi=M.K;Eval ev(M,P,n,N,E2);if(J+1>=ev.D){ef++;return;}hi=min<u64>(hi,ev.D);lo=min(lo,hi);
  if(ev.gate(lo)){hi=lo;fast++;}else{while(lo+1<hi){unsigned mid=(lo+hi)/2;if(ev.gate(mid))hi=mid;else lo=mid;}}
  if(J+1<hi){res++;unsigned w=hi-J-1;checks+=w;maxn=max(maxn,n);maxwin=max(maxwin,(u64)w);ev.verify(J+1,hi-1);out<<M.exp.size()<<' ';for(auto p:P)out<<p<<' ';out<<J+1<<' '<<hi-1<<'\n';}
 }
 void rec(unsigned i,unsigned start,u64 partial,u64 lim){if(i==perm.size()){process(partial);return;}unsigned remaining=accumulate(perm.begin()+i,perm.end(),0u);
  for(unsigned j=start;j<ps.size();++j){u64 p=ps[j];u128 bound=partial;for(unsigned a=0;a<remaining&&bound<lim;++a)bound*=p;if(bound>=lim)break;sorted[i]=p;rec(i+1,j+1,partial*powint(p,perm[i]),lim);}
 }
 void run(){sort(perm.begin(),perm.end());do{
  u64 before=total;for(unsigned i=0;i<ps.size();++i){u64 p=ps[i];if(p*p*p*p>=M.C)break;sorted[0]=p;rec(1,i+1,powint(p,perm[0]),M.C*p*p);}
  cerr<<"shape ";for(auto e:perm)cerr<<e;cerr<<" new="<<total-before<<" total="<<total<<" early="<<ef<<" gate="<<fast<<" residual="<<res<<" checks="<<checks<<"\n";
 }while(next_permutation(perm.begin(),perm.end()));cout<<"SHAPE "<<M.exp.size()<<" K "<<M.K<<" C "<<M.C<<" TOTAL "<<total<<" EARLY "<<ef<<" GATE "<<fast<<" RESIDUAL "<<res<<" CHECKS "<<checks<<" MAXWIN "<<maxwin<<" MAXRESN "<<maxn<<" MAXENUMN "<<maxEnumerated<<'\n';}
};
int main(int argc,char**argv){Model m3({2,2,2}),m4({3,1,1,1}),m42({2,2,1,1});auto ps=primes(max({m3.C,m4.C,m42.C})/8+1);ofstream out(argc>1?argv[1]:"mixed6-residual.txt");assert(out);
 for(vector<u64>P:vector<vector<u64>>{{2,3,5},{2,3,7}}){u64 a=P[0]-1,b=P[1]-1,c=P[2]-1;assert(m3.degree(m3.weights(P))>=3*(7*(a*b+a*c+b*c)+a+b+c));}
 Run(m3,ps,out).run();Run(m4,ps,out).run();Run(m42,ps,out).run();
}
