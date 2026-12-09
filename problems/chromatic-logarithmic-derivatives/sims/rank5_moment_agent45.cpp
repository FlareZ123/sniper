// Exact moment-envelope chromatic curvature certificate, Agent45.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using I=__int128_t; using U=__uint128_t; using LL=int64_t;
constexpr int MAXM=55, MAXP=12, MAXD=MAXM-5, GRID=4096;
constexpr LL POWS=1LL<<28, MS=1LL<<18;
LL loPow[GRID+1][MAXD+1],hiPow[GRID+1][MAXD+1];
LL CH[56][56];
struct Term{int u,k,c;};
struct Core {int id,p; bool conn; vector<int>S,C,subsets;vector<vector<int>> A;vector<Term>T;};
vector<Core> cores; int L=55; vector<int> l;
uint64_t raw,invalid,skip,tests,nodes,evals,unresolved,witness;
int maxdepth;LL hh[MAXD+1];int d;
struct Mom{LL muLo,muHi,m2Hi;};
Mom moms[GRID+1];uint64_t stamp[GRID+1];uint64_t epoch=0;
void init(){
 for(int n=0;n<=55;n++){CH[n][0]=CH[n][n]=1;for(int j=1;j<n;j++)CH[n][j]=CH[n-1][j-1]+CH[n-1][j];}
 for(int a=0;a<=GRID;a++){
  loPow[a][0]=hiPow[a][0]=POWS;
  for(int j=1;j<=MAXD;j++){
   loPow[a][j]=loPow[a][j-1]*a/GRID;
   hiPow[a][j]=(hiPow[a][j-1]*a+GRID-1)/GRID;
  }
 }
 assert(I(CH[MAXM][5])*MAXD*MAXD*POWS<INT64_MAX);
}
void terms(Core &K){
 int n=1<<K.p; vector<int> count(n);
 for(int a=0;a<32;a++){
  int x=0;for(int j=0;j<K.p;j++)if(__builtin_parity(a&K.S[j]))x|=1<<j;
  K.C.push_back(x);++count[x];
 }
 assert(count[0]==1);for(int x:count)assert(x<=1);
 for(int j=0;j<K.p;j++)for(int x=0;x<n;x++)if(x>>j&1)count[x]+=count[x^(1<<j)];
 vector<array<int,6>> a(n);
 for(int x=0;x<n;x++){assert(count[x]&&!(count[x]&(count[x]-1)));a[x][__builtin_ctz(count[x])]=1;}
 for(int j=0;j<K.p;j++)for(int x=0;x<n;x++)if(x>>j&1)for(int k=0;k<=5;k++)a[x][k]-=a[x^(1<<j)][k];
 int norm=0;
 for(int x=0;x<n;x++){
  bool active=false;
  for(int k=0;k<=5;k++){
   int c=0;for(int j=k;j<=5;j++)c+=((k&1)?-1:1)*CH[j][k]*a[x][j];
   if(c){K.T.push_back({x,k,c});norm+=abs(c);active=true;}
  }
  if(active)K.subsets.push_back(x);
 }
 assert(norm<=742);
}
void read_cores(string path){
 ifstream in(path);int n;in>>n;assert(n==67);
 for(int id=0;id<n;id++){
  Core K;int a;in>>K.id>>K.p>>a>>K.conn;assert(K.id==id&&5<=K.p&&K.p<=12&&a>0);
  K.S.resize(K.p);for(int &x:K.S)in>>x;
  K.A.resize(a,vector<int>(K.p));
  for(auto &P:K.A){int seen=0;for(int &x:P){in>>x;assert(0<=x&&x<K.p&&!(seen>>x&1));seen|=1<<x;}}
  assert(in);terms(K);
  auto C=K.C;sort(C.begin(),C.end());
  for(auto &P:K.A){vector<int>D;for(int x:C){int y=0;for(int j=0;j<K.p;j++)if(x>>j&1)y|=1<<P[j];D.push_back(y);}sort(D.begin(),D.end());assert(C==D);}
  cores.push_back(move(K));
 }
}
bool simple(const Core&K){for(int x:K.C)if(x){int s=0;for(int v=x;v&&s<3;v&=v-1)s+=l[__builtin_ctz(v)];if(s<3)return false;}return true;}
void make_h(const Core&K,int M){
 LL R[MAXM+1]{};int ss[1<<MAXP];
 for(int x:K.subsets){int s=0;for(int v=x;v;v&=v-1)s+=l[__builtin_ctz(v)];ss[x]=s;}
 for(auto t:K.T){int e=ss[t.u]-t.k;assert(0<=e&&e<M);R[e]+=t.c;}
 for(int k=0;k<5;k++)for(int j=1;j<=M;j++)R[j]+=R[j-1];
 d=M-5;assert(R[0]==1);LL total=0;
 for(int j=0;j<=M;j++){if(j>d)assert(R[j]==0);else{assert(R[j]>=0);hh[j]=R[j];total+=R[j];}}
 assert(total<=CH[M][5]);
 ++epoch;assert(epoch!=0);
}
Mom mom(int a){
 if(stamp[a]==epoch)return moms[a];
 ++evals;
 LL Slo=0,Shi=0,Jlo=0,Jhi=0,Khi=0;
 const LL *LP=loPow[a],*HP=hiPow[a];
 for(int j=0;j<=d;j++){
  LL l=hh[j]*LP[j],h=hh[j]*HP[j];
  Slo+=l;Shi+=h;Jlo+=j*l;Jhi+=j*h;Khi+=j*j*h;
 }
 assert(Slo>=POWS&&Shi>=Slo&&Jhi>=Jlo);
 Mom m={(LL)(I(MS)*Jlo/Shi),(LL)((I(MS)*Jhi+Slo-1)/Slo),(LL)((I(MS)*Khi+Slo-1)/Slo)};
 stamp[a]=epoch;moms[a]=m;return m;
}
I val(Mom m){return I(MS)*(m.muHi+m.m2Hi)-I(m.muLo)*m.muLo;}
bool safe_interval(int a,int b,Mom ma,Mom mb){
 // Convex-order upper bound scaled by 4*MS^2.
 I A=val(ma),B=val(mb);LL diff=max<LL>(0,mb.muHi-ma.muLo);
 I U=4*max(A,B)+I(diff)*diff;
 I den=I(GRID-a)*(GRID-a),rhs=4*I(MS)*MS*(I(d)*den+I(GRID)*GRID);
 return U*den<rhs;
}
bool cert(int a,int b,Mom ma,Mom mb,int depth){
 ++nodes;maxdepth=max(maxdepth,depth);
 // Popoviciu upper bound: Var(J)+E(J) <= d^2/4+d.
 I den=I(GRID-a)*(GRID-a);
 if(I(d)*d*den<4*I(GRID)*GRID)return true;
 if(safe_interval(a,b,ma,mb))return true;
 if(b-a==1){++unresolved;return false;}
 int m=(a+b)/2;Mom mm=mom(m);
 return cert(a,m,ma,mm,depth+1)&&cert(m,b,mm,mb,depth+1);
}
void test(const Core&K,int M,bool omitPrior){
 ++raw;
 if(!simple(K)){++invalid;return;}
 if(omitPrior){int mn=*min_element(l.begin(),l.end()),mx=*max_element(l.begin(),l.end());if(mx-mn<=2||mn>=5){++skip;return;}}
 ++tests;make_h(K,M);
 if(!cert(0,GRID,mom(0),mom(GRID),0)){
  ++witness;cout<<"INCONCLUSIVE core "<<K.id<<" M "<<M<<" lengths";for(int v:l)cout<<" "<<v;cout<<endl;
  // Inconclusive is not a counterexample. Stop, preserve exact vector for fallback.
  exit(4);
 }
}
bool prefix(const Core&K,int n){
 for(const auto&A:K.A){for(int j=0;j<n;j++){if(A[j]>=n)break;if(l[A[j]]<l[j])return false;if(l[A[j]]>l[j])break;}}
 return true;
}
void compose(const Core&K,int i,int rem,int M,bool omitPrior,int firstLo,int firstHi){
 if(i==K.p){test(K,M,omitPrior);return;}
 int a=1,b=rem+1;
 if(i==0){a=max(a,firstLo);b=min(b,firstHi);}
 for(int j=a;j<=b;j++){l[i]=j;if(prefix(K,i+1))compose(K,i+1,rem-(j-1),M+j,omitPrior,firstLo,firstHi);}
}
int main(int argc,char**argv){
 assert(argc>=3);init();read_cores(argv[1]);int id=atoi(argv[2]);assert(0<=id&&id<67);auto &K=cores[id];
 L=argc>3?atoi(argv[3]):55;assert(K.p<=L&&L<=MAXM);bool omitPrior=argc>4?atoi(argv[4]):1;
 int firstLo=argc>5?atoi(argv[5]):1,firstHi=argc>6?atoi(argv[6]):L;
 l.resize(K.p);auto t=chrono::steady_clock::now();
 compose(K,0,L-K.p,0,omitPrior,firstLo,firstHi);
 assert(raw==invalid+skip+tests&&unresolved==0&&witness==0);
 cout<<"PASS core "<<id<<" p "<<K.p<<" limit "<<L<<" first "<<firstLo<<" "<<firstHi<<" raw "<<raw<<" invalid "<<invalid<<" skip "<<skip<<" tests "<<tests<<" nodes "<<nodes<<" evals "<<evals<<" depth "<<maxdepth<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<endl;
}
