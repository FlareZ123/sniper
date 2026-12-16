// Exact wider rank-five chromatic curvature certificate.
// Input: 67 core signature sets and their complete column automorphism groups.
// Modes: spread2 (exact spread two), min5 (all min>=5, excluding spread<=2),
// min4hi (p>=11, min>=4, excluding already covered cases),
// one-short (p=12, one length in 1..3, others >=4, spread>2),
// fullsmall (p<=7 unrestricted residual), full8 (p=8 unrestricted residual),
// min4mid (p=9,10 min=4 residual), min3top (p=12 min=3 residual),
// min3p9/min3p10/min3p11 (respective p, min=3 residual).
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
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using I=__int128_t;
using U=__uint128_t;
using LL=int64_t;
constexpr int MAXM=56,MAXP=12,MAXD=2*MAXM-10;
LL choose[MAXM+1][MAXM+1]{};
I choosebig[2*MAXM+1][2*MAXM+1]{};
cpp_int fact[MAXD+1];
struct Term{int u,k,c;};
struct Core{
 int id,p;vector<int>S;vector<vector<int>> A;vector<int>C;vector<Term>T;
 vector<int> subsets;
};
vector<Core> cores;
uint64_t tested=0,invalid=0,raw=0,orbit=0,quick=0,subdiv=0,subnodes=0,witness=0;
array<uint64_t,MAXM+1> byM{};
vector<int> l;
string mode;
int limit=55,limitDepth=24;
vector<LL> baseg;
void init(){
 for(int n=0;n<=2*MAXM;n++){
  choosebig[n][0]=choosebig[n][n]=1;
  for(int j=1;j<n;j++)choosebig[n][j]=choosebig[n-1][j-1]+choosebig[n-1][j];
  if(n<=MAXM)for(int j=0;j<=n;j++){assert(choosebig[n][j]<=INT64_MAX);choose[n][j]=(LL)choosebig[n][j];}
 }
 fact[0]=1;for(int j=1;j<=MAXD;j++)fact[j]=fact[j-1]*j;
}
void terms(Core &K){
 int n=1<<K.p;
 vector<int> count(n);
 for(int a=0;a<32;a++){
  int x=0;for(int j=0;j<K.p;j++)if(__builtin_parity(a&K.S[j]))x|=1<<j;
  K.C.push_back(x);++count[x];
 }
 assert(count[0]==1);
 for(int x:count)assert(x<=1);
 for(int j=0;j<K.p;j++)for(int x=0;x<n;x++)if(x>>j&1)count[x]+=count[x^(1<<j)];
 vector<array<int,6>> a(n);
 for(int x=0;x<n;x++){
  assert(count[x]==1||count[x]==2||count[x]==4||count[x]==8||count[x]==16||count[x]==32);
  a[x][__builtin_ctz(count[x])]=1;
 }
 for(int j=0;j<K.p;j++)for(int x=0;x<n;x++)if(x>>j&1)for(int k=0;k<=5;k++)a[x][k]-=a[x^(1<<j)][k];
 int norm=0;
 for(int x=0;x<n;x++){
  bool active=false;
  for(int k=0;k<=5;k++){
   int c=0;for(int j=k;j<=5;j++)c+=((k&1)?-1:1)*choose[j][k]*a[x][j];
   if(c){K.T.push_back({x,k,c});norm+=abs(c);active=true;}
  }
  if(active)K.subsets.push_back(x);
 }
 assert(norm<=742); // exact bound verified per core
}
void read_cores(const string &path){
 ifstream in(path);int n;in>>n;assert(n==67);
 array<int,13> cnt{};
 for(int id=0;id<n;id++){
  Core K;int a;in>>K.id>>K.p>>a;assert(K.id==id&&5<=K.p&&K.p<=12&&a>0);
  ++cnt[K.p];K.S.resize(K.p);for(int &x:K.S)in>>x;
  K.A.resize(a,vector<int>(K.p));
  for(auto &P:K.A){int seen=0;for(int &x:P){in>>x;assert(0<=x&&x<K.p&&!(seen>>x&1));seen|=1<<x;}}
  assert(in);terms(K);
  // Check each supplied permutation preserves the code. Completeness of
  // groups follows from generator; a subgroup would only over-enumerate.
  auto C=K.C;sort(C.begin(),C.end());
  for(auto &P:K.A){vector<int>D;for(int x:C){int y=0;for(int j=0;j<K.p;j++)if(x>>j&1)y|=1<<P[j];D.push_back(y);}sort(D.begin(),D.end());assert(C==D);}
  cores.push_back(move(K));
 }
 assert(cnt[5]==1&&cnt[6]==4&&cnt[7]==8&&cnt[8]==13&&cnt[9]==15&&cnt[10]==15&&cnt[11]==7&&cnt[12]==4);
}
bool simple(const Core&K){
 for(int x:K.C)if(x){
  int s=0;for(int v=x;v&&s<3;v&=v-1)s+=l[__builtin_ctz(v)];
  if(s<3)return false;
 }
 return true;
}
bool canonical(const Core&K){
 // Lexicographic minimum under code-preserving permutations.
 for(const auto&A:K.A){
  for(int i=0;i<K.p;i++){
   if(l[A[i]]<l[i])return false;
   if(l[A[i]]>l[i])break;
  }
 }
 return true;
}
cpp_int tobig(I x){ // avoid implementation-defined signed conversion
 bool neg=x<0;U u=neg?U(-(x+1))+1:U(x);
 cpp_int a=uint64_t(u>>64);a<<=64;a+=uint64_t(u);
 return neg?-a:a;
}
struct CertResult{bool pass;int num,den;};
CertResult bern(vector<cpp_int> B,int left,int depth){
 ++subnodes;
 bool all=true,positive=false;for(auto &x:B){all&=x>=0;positive|=x>0;}
 if(all&&positive)return {true,0,0};
 int D=B.size()-1;
 if(depth==limitDepth){cerr<<"UNRESOLVED depth "<<depth<<endl;exit(4);}
 vector<cpp_int>L(D+1),R(D+1);
 L[0]=B[0]<<D;R[D]=B[D]<<D;
 for(int k=1;k<=D;k++){
  for(int i=0;i<=D-k;i++)B[i]+=B[i+1];
  L[k]=B[0]<<(D-k);R[D-k]=B[D-k]<<(D-k);
 }
 if(L[D]<=0)return {false,2*left+1,1<<(depth+1)};
 auto a=bern(move(L),2*left,depth+1);if(!a.pass)return a;
 return bern(move(R),2*left+1,depth+1);
}
CertResult sign(const Core&K,int M){
 // R(z)=sum c z^(sum_U l - k), using cycle-signature Mobius terms.
 int ss[1<<MAXP];
 LL R[MAXM+1]{};
 for(int x:K.subsets){
  int s=0;for(int v=x;v;v&=v-1)s+=l[__builtin_ctz(v)];
  ss[x]=s;
 }
 for(auto t:K.T){int e=ss[t.u]-t.k;assert(0<=e&&e<M);R[e]+=t.c;}
 LL rnorm=0;for(int j=0;j<=M;j++)rnorm+=llabs(R[j]);assert(rnorm<=742);
 // F(y)=sum R_j (1+y)^(M-j) = y^5 g(y).
 // |F coefficient accumulation| <= 742*binom(56,28) < 2^63.
 LL g[MAXM+1]{};int n=M-5;
 LL F[MAXM+1]{};
 for(int j=0;j<M;j++)if(R[j]){
  int h=M-j;LL r=R[j];
  for(int k=0;k<=h;k++)F[k]+=r*choose[h][k];
 }
 for(int j=0;j<5;j++)assert(F[j]==0);
 for(int j=0;j<=n;j++){g[j]=F[j+5];assert(0<g[j]&&g[j]<=choose[M][j+5]);}
 assert(g[n]==1);
 // Q(y)=g^2-y^2(gg''-g'^2), exact coefficients.
 // Vandermonde and NBC coefficient bounds imply |Q_i| < 2^127.
 I Q[MAXD+1]{};
 for(int j=0;j<=n;j++){
  Q[2*j]+=I(1+j)*g[j]*g[j];
  for(int k=j+1;k<=n;k++){
   int w=2+j+k-(j-k)*(j-k);
   Q[j+k]+=I(w)*g[j]*g[k];
  }
 }
 int D=2*n;bool all=true;
 for(int i=0;i<=D;i++)if(Q[i]<0){all=false;break;}
 assert(Q[0]>0&&Q[D]>0);
 if(all){++quick;return {true,0,0};}
 ++subdiv;
 // z=1/(1+y). The degree-D Bernstein coefficients of z^D Q((1-z)/z)
 // are Q[D-i]/binom(D,i); multiply by D! for exact integer subdivision.
 vector<cpp_int>B(D+1);
 for(int i=0;i<=D;i++)B[i]=tobig(Q[D-i])*fact[i]*fact[D-i];
 auto res=bern(move(B),0,0);
 if(!res.pass){
  cpp_int z=res.num,den=res.den,y=den-z;
  cpp_int v=0;
  // Direct homogeneous evaluation of Q_y at y=(den-z)/z.
  vector<cpp_int>YP(D+1),ZP(D+1);YP[0]=ZP[0]=1;
  for(int i=1;i<=D;i++){YP[i]=YP[i-1]*y;ZP[i]=ZP[i-1]*z;}
  for(int i=0;i<=D;i++)v+=tobig(Q[i])*YP[i]*ZP[D-i];
  assert(v<=0);
 }
 return res;
}
void test(const Core&K,int M){
 ++orbit;if(!simple(K)){++invalid;return;}
 ++tested;++byM[M];
 auto r=sign(K,M);
 if(!r.pass){
  ++witness;cout<<"WIT core "<<K.id<<" M "<<M<<" z "<<r.num<<"/"<<r.den<<" lengths";for(int x:l)cout<<" "<<x;cout<<endl;
 }
}
void spread(const Core&K){
 int p=K.p;vector<int>pow3(p+1,1);for(int i=1;i<=p;i++)pow3[i]=pow3[i-1]*3;
 vector<unsigned char>seen(pow3[p]);
 vector<int>d(p);
 for(int c=0;c<pow3[p];c++){
  if(seen[c])continue;
  int x=c,sum=0,mn=2,mx=0;
  for(int i=0;i<p;i++){d[i]=x%3;x/=3;sum+=d[i];mn=min(mn,d[i]);mx=max(mx,d[i]);}
  for(const auto&A:K.A){int v=0;for(int i=0;i<p;i++)v+=d[i]*pow3[A[i]];seen[v]=1;}
  assert(seen[c]);
  if(mn!=0||mx!=2)continue;
  for(int s=1;s*p+sum<=limit;s++){
   int M=s*p+sum;for(int j=0;j<p;j++)l[j]=s+d[j];test(K,M);
  }
 }
}
bool prefix_canonical(const Core&K,int n){
 for(const auto&A:K.A){
  for(int j=0;j<n;j++){
   if(A[j]>=n)break;
   if(l[A[j]]<l[j])return false;
   if(l[A[j]]>l[j])break;
  }
 }
 return true;
}
void fullcompose(const Core&K,int i,int rem,int base=1){
 if(i==K.p){
  ++raw; // number of canonical positive-length vectors through limit
  int mn=*min_element(l.begin(),l.end()),mx=*max_element(l.begin(),l.end());
  if(mx-mn<=2||mn>=5)return; // previously certified
  if(mode=="min4mid"&&mn>=5)return;
  if(mode=="min3top"&&(mn>=4||count(l.begin(),l.end(),3)<2))return;
  if(mode=="min3p9"&&mn>=4)return;
  if(mode=="min3p10"&&mn>=4)return;
  if(mode=="min3p11"&&mn>=4)return;
  test(K,accumulate(l.begin(),l.end(),0));return;
 }
 for(int j=0;j<=rem;j++){
  l[i]=base+j;
  if(prefix_canonical(K,i+1))fullcompose(K,i+1,rem-j,base);
 }
}
void compose(const Core&K,int i,int rem,int base,int shortidx=-1){
 if(i==K.p){
  ++raw;int mn=*min_element(l.begin(),l.end()),mx=*max_element(l.begin(),l.end());
  if(mx-mn<=2)return;
  if(mode=="min4hi"&&mn>=5)return;
  if(!canonical(K))return;
  test(K,accumulate(l.begin(),l.end(),0));return;
 }
 if(i==shortidx){compose(K,i+1,rem,base,shortidx);return;}
 for(int j=0;j<=rem;j++){l[i]=base+j;compose(K,i+1,rem-j,base,shortidx);}
}
int main(int argc,char**argv){
 assert(argc>=3);init();read_cores(argv[1]);mode=argv[2];
 int lo=argc>3?atoi(argv[3]):0,hi=argc>4?atoi(argv[4]):67;
 limit=argc>5?atoi(argv[5]):55;
 assert(0<=lo&&lo<hi&&hi<=67&&limit<=MAXM);
 for(int id=lo;id<hi;id++){
  auto &K=cores[id];int p=K.p;l.resize(p);
  tested=invalid=raw=orbit=quick=subdiv=subnodes=witness=0;byM.fill(0);
  auto t=chrono::steady_clock::now();
  if(mode=="spread2")spread(K);
  else if(mode=="fullsmall"&&p<=7&&limit>=p)fullcompose(K,0,limit-p);
  else if(mode=="full8"&&p==8&&limit>=p)fullcompose(K,0,limit-p);
  else if(mode=="min4mid"&&p>=9&&p<=10&&limit>=4*p)fullcompose(K,0,limit-4*p,4);
  else if(mode=="min3top"&&p==12&&limit>=3*p)fullcompose(K,0,limit-3*p,3);
  else if(mode=="min3p9"&&p==9&&limit>=3*p)fullcompose(K,0,limit-3*p,3);
  else if(mode=="min3p10"&&p==10&&limit>=3*p)fullcompose(K,0,limit-3*p,3);
  else if(mode=="min3p11"&&p==11&&limit>=3*p)fullcompose(K,0,limit-3*p,3);
  else if(mode=="min5"&&limit>=5*p)compose(K,0,limit-5*p,5);
  else if(mode=="min4hi"&&p>=11&&limit>=4*p)compose(K,0,limit-4*p,4);
  else if(mode=="one-short"&&p==12){
   for(int i=0;i<p;i++)for(int s=1;s<=3;s++)if(limit>=s+4*(p-1)){
    l[i]=s;compose(K,0,limit-s-4*(p-1),4,i);
   }
  }else if(mode!="min5"&&mode!="min4hi"&&mode!="one-short"&&mode!="fullsmall"&&mode!="full8"&&mode!="min4mid"&&mode!="min3top"&&mode!="min3p9"&&mode!="min3p10"&&mode!="min3p11"){cerr<<"bad mode"<<endl;return 5;}
  assert(tested==quick+subdiv);
  cout<<"CORE "<<id<<" p "<<p<<" raw "<<raw<<" orbit "<<orbit<<" invalid "<<invalid<<" tested "<<tested<<" quick "<<quick<<" fallback "<<subdiv<<" nodes "<<subnodes<<" witnesses "<<witness<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<" byM";
  for(int M=0;M<=limit;M++)if(byM[M])cout<<" "<<M<<":"<<byM[M];
  cout<<endl;
 }
 cout<<"PASS mode "<<mode<<" cores ["<<lo<<","<<hi<<") limit "<<limit<<endl;
}
