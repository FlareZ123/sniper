#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
#include <omp.h>
using namespace std;
using U=uint32_t;using W=uint64_t;using P=__uint128_t;
constexpr int Q=23, J=9;
using EType=array<int,J>;
struct Matrix{int n=0;vector<int>L;int a[11][23]{};};
int mod(int a,int m){a%=m;return a<0?a+m:a;}
int inv(int a,int m){for(int i=1;i<m;++i)if(a*i%m==1)return i;assert(false);return 0;}
Matrix make(const EType&E){Matrix T;for(int x=0;x<Q;++x){if(binary_search(E.begin(),E.end(),x))continue;T.L.push_back(x);int v[Q]{},w[Q];v[16*x%Q]=1;for(int e:E){int d=mod(e-x,Q);for(int y=0;y<Q;++y)w[y]=v[y]-v[(y+Q-d)%Q];copy(w,w+Q,v);}assert(v[0]==0);for(int y=1;y<=11;++y){assert(v[y]==-v[Q-y]);T.a[y-1][T.n]=v[y];}++T.n;}return T;}
// U*T*C is diagonal over Z/(p^a), with diagonal entries p^v. A row
// belongs to the row module iff its image under C is divisible by the
// corresponding diagonal entries (or by m in the unused positions).
struct Quot {int n=0,m=0;int C[23][23]{},d[23]{};
 bool contains(U A,U B)const{for(int j=0;j<n;++j){if(d[j]==1)continue;int s=0;for(U u=A;u;u&=u-1)s+=C[__builtin_ctz(u)][j];for(U u=B;u;u&=u-1)s-=C[__builtin_ctz(u)][j];if(s%d[j])return false;}return true;}
};
Quot quotient(const Matrix&T,int p,int m){int B[11][23]{};Quot R;R.n=T.n;R.m=m;for(int i=0;i<T.n;++i){R.C[i][i]=1;R.d[i]=m;}for(int i=0;i<11;++i)for(int j=0;j<T.n;++j)B[i][j]=mod(T.a[i][j],m);
 for(int k=0;k<11&&k<T.n;++k){int a=-1,b=-1,best=m;for(int i=k;i<11;++i)for(int j=k;j<T.n;++j){int x=B[i][j];if(!x)continue;int d=1;while(x%p==0){d*=p;x/=p;}if(d<best){best=d;a=i;b=j;}}if(a<0)break;
  for(int j=0;j<T.n;++j)swap(B[k][j],B[a][j]);for(int i=0;i<11;++i)swap(B[i][k],B[i][b]);for(int i=0;i<T.n;++i)swap(R.C[i][k],R.C[i][b]);
  int t=inv(B[k][k]/best,m/best);for(int j=k;j<T.n;++j)B[k][j]=B[k][j]*t%m;assert(B[k][k]==best);
  for(int i=k+1;i<11;++i){assert(B[i][k]%best==0);int z=B[i][k]/best;for(int j=k;j<T.n;++j)B[i][j]=mod(B[i][j]-z*B[k][j],m);}
  for(int j=k+1;j<T.n;++j){assert(B[k][j]%best==0);int z=B[k][j]/best;for(int i=0;i<11;++i)B[i][j]=mod(B[i][j]-z*B[i][k],m);for(int i=0;i<T.n;++i)R.C[i][j]=mod(R.C[i][j]-z*R.C[i][k],m);}
  R.d[k]=best;
 }return R;}
W mix(W x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
struct Key{P sig;int k,s;bool operator==(const Key&o)const{return sig==o.sig&&k==o.k&&s==o.s;}};
struct Hash{size_t operator()(const Key&k)const{return mix(W(k.sig)^mix(W(k.sig>>64)^W(k.k*Q+k.s)));}};
// Detection in the mod-73 quotient. Exact row-module membership in
// all required primary moduli is checked before accepting a relation.
// Exhaustive consistency of the forced nonzero values in C16. The
// bits parametrize all homomorphisms of the diagonal quotient by 2T.
struct NonzeroSystem {
 struct Equation {array<uint8_t,96> c{};P nonzero=0;};
 vector<Equation> eq;int bits=0;long long nodes=0;bool capped=false;
 static int bit(P x){return W(x)?__builtin_ctzll(W(x)):64+__builtin_ctzll(W(x>>64));}
 static int gcd16(int x){return x?1<<__builtin_ctz(x):16;}
 // return 0 infeasible, 1 feasible, 2 not decided within node budget.
 int solve(P assigned,P values){if(++nodes>200000){capped=true;return 2;}P mask=((P(1)<<bits)-1)&~assigned;
  P basis[96]{};int rhs[96]{};bool nonlinear=false;int score[96]{};
  for(const auto&e:eq){int s=0;for(P u=e.nonzero&values;u;u&=u-1)s+=e.c[bit(u)];s&=15;P left=e.nonzero&mask;int g=16;P lin=0;
   for(P u=left;u;u&=u-1){int j=bit(u);g=min(g,gcd16(e.c[j]));if(e.c[j]==8)lin|=P(1)<<j;}
   if(s%g)continue;if(g==16)return 0;
   if(g==8){int r=(s==0);while(lin){int j=bit(lin);if(!basis[j]){basis[j]=lin;rhs[j]=r;break;}lin^=basis[j];r^=rhs[j];}if(!lin&&r)return 0;}
   else{nonlinear=true;for(P u=left;u;u&=u-1)score[bit(u)]+=1+(e.c[bit(u)]==g);}
  }
  if(!nonlinear)return 1;
  // Unit propagation from the current parity equations.
  for(int j=0;j<bits;++j)if(basis[j]==(P(1)<<j))return solve(assigned|(P(1)<<j),values|(rhs[j]?P(1)<<j:0));
  int best=-1;for(int j=0;j<bits;++j)if((mask>>j&1)&&score[j]&&(best<0||score[j]>score[best]))best=j;assert(best>=0);
  P b=P(1)<<best;int a=solve(assigned|b,values);if(a==1)return 1;int c=solve(assigned|b,values|b);if(c==1)return 1;return a==0&&c==0?0:2;
 }
 int run(const Quot&R,const vector<pair<U,U>>&relations){int start[23]{},period[23]{};bits=0;for(int j=0;j<R.n;++j){int k=R.d[j];start[j]=bits;period[j]=k;for(;k>1;k/=2)++bits;}assert(bits<96);
  for(auto [A,B]:relations){Equation e;for(int j=0;j<R.n;++j){if(R.d[j]==1)continue;int s=0;for(U u=A;u;u&=u-1)s+=R.C[__builtin_ctz(u)][j];for(U u=B;u;u&=u-1)s-=R.C[__builtin_ctz(u)][j];s=mod(s,R.d[j])*(16/R.d[j]);int k=start[j];for(int h=1;h<R.d[j];h*=2){int c=s*h%16;e.c[k]=c;if(c)e.nonzero|=P(1)<<k;++k;}}if(!e.nonzero)return 0;eq.push_back(e);}
  return solve(0,0);
 }
};
struct Detector{Matrix T;vector<Quot> tests;vector<pair<U,U>> relations;bool prepared=false;long long candidates=0;int exact=0;int residual=0;bool old=false;long long nodes=0;
 bool check(U A,U B){U a=A&~B,b=B&~A;if(!a||__builtin_popcount(a)!=__builtin_popcount(b))return false;if(a>b)swap(a,b);for(auto [x,y]:relations)if(a==x&&b==y)return false;++candidates;
  if(!prepared){for(auto [p,m]:vector<pair<int,int>>{{5,25},{7,49},{11,11},{41,41},{43,43},{47,47},{53,53},{59,59},{61,61},{67,67},{71,71},{73,73}})tests.push_back(quotient(T,p,m));prepared=true;}
  for(const auto&R:tests)if(!R.contains(a,b))return false;++exact;relations.push_back({a,b});return false;
 }
 bool run(){int n=T.n;auto R=quotient(T,73,73);P add[23]{},sub[23]{};int d=0;P ones=0;for(int j=0;j<n;++j){if(R.d[j]==1)continue;if(d>=16){cerr<<"too many free coordinates\n";abort();}ones|=P(1)<<(8*d);for(int i=0;i<n;++i){add[i]|=P(R.C[i][j])<<(8*d);sub[i]|=P(mod(-R.C[i][j],73))<<(8*d);}++d;}
  P sig=0,threshold=55*ones,high=128*ones;U mask=0;int k=0,s=0;
  unordered_map<Key,U,Hash> seen;seen.reserve((1u<<n)/2+1);unordered_map<Key,vector<U>,Hash> more;
  for(U i=1;i<(1u<<n);++i){int b=__builtin_ctz(i);U bit=1u<<b;bool plus=!(mask&bit);mask^=bit;P u=sig+(plus?add[b]:sub[b]);sig=u-73*((u+threshold&high)>>7);k+=plus?1:-1;s=mod(s+(plus?T.L[b]:-T.L[b]),Q);if(k>n/2)continue;
   Key key{sig,k,s};auto [it,newkey]=seen.emplace(key,mask);if(!newkey){check(it->second,mask);auto &xs=more[key];for(U x:xs)check(x,mask);xs.push_back(mask);}
  }
  if(relations.empty()){residual=1;return false;}
  auto R8=quotient(T,2,8);vector<pair<U,U>> two;for(auto [a,b]:relations)if(R8.contains(a,b)){for(auto[x,y]:two){bool equal=(a&y)==0&&(b&x)==0,opp=(a&x)==0&&(b&y)==0;if(equal||opp)old=true;}two.push_back({a,b});}
  Matrix M=T;for(int y=0;y<11;++y)for(int j=0;j<n;++j)M.a[y][j]*=2;auto R16=quotient(M,2,16);NonzeroSystem ns;residual=ns.run(R16,relations);nodes=ns.nodes;assert(!old||residual==0);return residual==0;
 }
};
vector<EType> allE;long long centered=0;
void gen(EType&E,int j,int lo,int sum){if(j==J){if(sum%Q)return;++centered;for(int u=2;u<Q;++u){EType F;for(int i=0;i<J;++i)F[i]=u*E[i]%Q;sort(F.begin(),F.end());if(F<E)return;}allE.push_back(E);return;}for(int x=lo;x<Q;++x){E[j]=x;gen(E,j+1,x,sum+x);}}
int main(int argc,char**argv){EType E{};gen(E,0,0,0);cout<<"centered "<<centered<<" orbits "<<allE.size()<<endl;array<long long,10>total{},excluded{},one{},can{},ex{},old{},capped{},nodes{};int lim=argc>1?min(int(allE.size()),atoi(argv[1])):int(allE.size());int done=0;double start=omp_get_wtime();
 #pragma omp parallel for schedule(dynamic,1) num_threads(3)
 for(int i=0;i<lim;++i){auto E=allE[i];Detector D;D.T=make(E);int k=23-D.T.n;bool bad=D.run();
  #pragma omp critical
  {++total[k];excluded[k]+=bad;one[k]+=!bad&&!D.relations.empty();can[k]+=D.candidates;ex[k]+=D.exact;old[k]+=D.old;capped[k]+=D.residual==2;nodes[k]+=D.nodes;++done;if(done%1000==0||done==lim)cerr<<done<<"/"<<lim<<" excluded="<<accumulate(excluded.begin(),excluded.end(),0LL)<<" elapsed="<<omp_get_wtime()-start<<endl;}
 }
 for(int k=1;k<=9;++k)cout<<k<<" "<<total[k]<<" "<<excluded[k]<<" "<<one[k]<<" "<<can[k]<<" "<<ex[k]<<" "<<old[k]<<" "<<capped[k]<<" "<<nodes[k]<<endl;
}
