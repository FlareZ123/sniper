#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <string>
#include <tuple>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int;
using I=__int128_t;using L=int64_t;const int Q=4096,T=256,r=6;const L NEG=LLONG_MIN;L C[61][61];
int pc(unsigned m){return __builtin_popcount(m);} L narrow(I x){if(x<=LLONG_MIN||x>LLONG_MAX){cerr<<"integer overflow\n";exit(2);}return (L)x;}
struct Edge{int u,v;};struct Term{int a,j,c;};
struct Kernel{
 int n,p,B;vector<Edge>E;vector<Term>terms;
 Kernel(int n_,vector<Edge>e):n(n_),p(e.size()),B(1<<p),E(e){assert(p-n+1==r&&p<=15);vector<array<int,r+1>>f(B);
  for(int m=0;m<B;m++){int par[16];iota(par,par+n,0);auto root=[&](int a){while(a!=par[a])a=par[a];return a;};int c=0;for(int i=0;i<p;i++)if(m>>i&1){int a=root(E[i].u),b=root(E[i].v);if(a==b)c++;else par[a]=b;}for(int j=0;j<=c;j++)f[m][j]=((j&1)?-1:1)*C[c][j];}
  for(int j=0;j<p;j++)for(int m=0;m<B;m++)if(m>>j&1)for(int k=0;k<=r;k++)f[m][k]-=f[m^(1<<j)][k];
  for(int m=0;m<B;m++)for(int j=0;j<=r;j++)if(f[m][j]){assert(pc(m)>=j);terms.push_back({m,j,f[m][j]});}}
 vector<int>sums(const vector<int>&l)const{vector<int>s(B);for(int m=1;m<B;m++)s[m]=s[m&(m-1)]+l[__builtin_ctz(m)];return s;}
 int pivot(const vector<int>&l,int z)const{auto s=sums(l);long double v=(long double)z/Q,R=0,DR=0,Z[61];Z[0]=1;for(int e=1;e<=60;e++)Z[e]=Z[e-1]*v;for(auto a:terms){int e=s[a.a]-a.j;long double q=a.c*Z[e];R+=q;DR+=e*q;}long double mu=DR/R+r*v/(1-v);if(!isfinite(mu))mu=0;mu=max(0.L,min((long double)(accumulate(l.begin(),l.end(),0)-r),mu));return (int)llround(mu*T);}
};
struct BoxTerm{int a,e,dir,c;};
struct Box{
 int M,N,p,B,norm=0,maxe=0;vector<int>lo,hi,cap,cs,center;vector<BoxTerm>terms;bool feasible=true;
 Box(const Kernel&K,vector<int>l,vector<int>h,int M_,bool pair=true):M(M_),lo(l),hi(h){
  // Necessary interval propagation at fixed total.
  int L0=accumulate(lo.begin(),lo.end(),0),H0=accumulate(hi.begin(),hi.end(),0);
  if(M<L0||M>H0){feasible=false;return;}
  for(int i=0;i<K.p;i++){int x=max(lo[i],M-(H0-hi[i])),y=min(hi[i],M-(L0-lo[i]));if(x>y){feasible=false;return;}L0+=x-lo[i];H0+=y-hi[i];lo[i]=x;hi[i]=y;}
  int dir=(M-L0<=H0-M)?1:-1;N=dir==1?M-L0:H0-M;
  vector<int>base=dir==1?lo:hi;auto ss=K.sums(base);vector<int>active(K.p,-1);
  for(int i=0;i<K.p;i++)if(hi[i]>lo[i]){active[i]=cap.size();cap.push_back(hi[i]-lo[i]);}
  p=cap.size();B=1<<p;cs.resize(B);for(int m=1;m<B;m++)cs[m]=cs[m&(m-1)]+cap[__builtin_ctz(m)];
  map<tuple<int,int,int>,int>f;
  for(auto q:K.terms){int a=0,e=ss[q.a]-q.j,dd=dir;for(int j=0;j<K.p;j++)if((q.a>>j&1)&&active[j]>=0)a|=1<<active[j];int b=(B-1)^a;
   if(pair&&(cs[a]>cs[b]||(cs[a]==cs[b]&&pc(a)>pc(b)))){a=b;e+=dir*N;dd=-dir;}
   if(!a)dd=1;assert(e>=0);f[{a,e,dd}]+=q.c;}
  for(auto [k,c]:f)if(c){auto[a,e,dir]=k;terms.push_back({a,e,dir,c});norm+=abs(c);maxe=max(maxe,e);assert(e+dir*min(N,cs[a])>=0);}
  center=lo;int n=M-L0;while(n){bool done=false;for(int i=0;i<K.p&&n;i++)if(center[i]<hi[i]){center[i]++;n--;done=true;}assert(done);}
 }
};
struct Sample{vector<int>sup;};map<pair<int,int>,vector<Sample>>cache;
const vector<Sample>&samples(int p,int k){auto key=make_pair(p,k);auto it=cache.find(key);if(it!=cache.end())return it->second;auto&out=cache[key];vector<int>x(k);auto rec=[&](auto&&rec,int i,int lo)->void{if(i==k){Sample s;s.sup.resize(1<<k);for(int j=0;j<k;j++)for(int a=0;a<(1<<j);a++)s.sup[a+(1<<j)]=s.sup[a]|(1<<x[j]);out.push_back(move(s));return;}for(int j=lo;j<p;j++){x[i]=j;rec(rec,i+1,j);}};rec(rec,0,0);return out;}
// All necessary rational differences computed with arbitrary precision, then scaled/truncated.
struct Weights{vector<vector<L>>w[2];bool ok=true;};
Weights weights(const Box&B,int z,int a,int pivot,int shift){int N=B.N,M=B.M;int E=B.maxe+N;
 cpp_int den=cpp_int(Q)*Q*T*T*(Q-a)*(Q-a);vector<cpp_int>pn(E+1),qn(E+1),v(E+1);pn[0]=qn[0]=1;for(int e=1;e<=E;e++){pn[e]=pn[e-1]*z;qn[e]=qn[e-1]*Q;}
 for(int e=0;e<=E;e++){cpp_int b=cpp_int(Q-z)*(e*T-pivot)+r*z*T;cpp_int num=r*den+b*b*(Q-a)*(Q-a)+cpp_int(Q-z)*(Q-z)*T*T*(cpp_int(e-M)*(Q-a)*(Q-a)-Q*Q);v[e]=pn[e]*num;}
 Weights out;vector<vector<char>>needed[2];for(int dir=0;dir<2;dir++){out.w[dir].assign(N+1,vector<L>(B.maxe+1));needed[dir].assign(N+1,vector<char>(B.maxe+1));}
 for(auto q:B.terms)for(int t=0;t<=min(N,B.cs[q.a]);t++)needed[q.dir<0][t][q.e]=1;
 for(int dir=0;dir<2;dir++)for(int t=0;t<=N;t++)for(int e=0;e<=B.maxe;e++)if(needed[dir][t][e]){cpp_int b=0;int last=e+(dir?0:t);for(int j=0;j<=t;j++){int f=e+(dir?-j:j);assert(f>=0&&f<=E);cpp_int g=cpp_int(C[t][j])*v[f]*qn[last-f];if((t-j)&1)b-=g;else b+=g;}cpp_int ans=(b*C[N][t]*(cpp_int(1)<<shift))/(den*qn[last]);if(ans<=LLONG_MIN||ans>LLONG_MAX){out.ok=false;return out;}out.w[dir][t][e]=ans.convert_to<L>();}
 return out;}
struct Test{bool ok;int k;L slack;};
Test test(const Box&X,int z,int a,int pivot,int maxk){int p=X.p,B=X.B,N=X.N;
 for(int shift=48;shift>=30;shift-=4){auto w=weights(X,z,a,pivot,shift);if(!w.ok)continue;
  vector<vector<L>>D(N+1,vector<L>(B)),tail(N+1,vector<L>(B,NEG));bool badarith=false;
  for(int t=0;t<=N;t++){I absbound=0;for(auto q:X.terms)if(t<=X.cs[q.a]){I v=(I)q.c*w.w[q.dir<0][t][q.e];absbound+=v<0?-v:v;}if(absbound>LLONG_MAX){badarith=true;break;}auto&d=D[t];for(auto q:X.terms)if(t<=X.cs[q.a])d[q.a]+=(L)q.c*w.w[q.dir<0][t][q.e];for(int j=0;j<p;j++)for(int m=0;m<B;m+=2<<j)for(int u=m;u<m+(1<<j);u++)d[u]+=d[u+(1<<j)];}
  if(badarith)continue;
  // Exact support path upper bound, retaining feasible support size and aggregate capacity.
  vector<int>pcs(B);for(int m=1;m<B;m++)pcs[m]=pcs[m&(m-1)]+1;
  for(int m=0;m<B;m++)if(pcs[m]<=N&&X.cs[m]>=N)tail[N][m]=0;
  vector<L>v(B);for(int t=N;t>=1;t--){for(int m=0;m<B;m++){if(tail[t][m]==NEG){v[m]=NEG;continue;}I q=(I)D[t][m]+tail[t][m];if(q<=LLONG_MIN||q>LLONG_MAX){badarith=true;break;}v[m]=(L)q;}if(badarith)break;
   auto&h=tail[t-1];h=v;for(int j=0;j<p;j++)for(int m=0;m<B;m+=2<<j)for(int u=m;u<m+(1<<j);u++)h[u]=max(h[u],v[u+(1<<j)]);
   for(int m=0;m<B;m++)if(pcs[m]>t-1||X.cs[m]<t-1)h[m]=NEG;}
  if(badarith)continue;
  L err=(L)(N+1)*X.norm;int kmax=min(maxk,N);
  for(int k=0;k<=kmax;k++){L den=1;for(int t=0;t<=k;t++)den=lcm(den,C[k][t]);L mul[16];for(int t=0;t<=k;t++)mul[t]=den/C[k][t];I largest=-((I)1<<126);bool bad=false,any=false;vector<int>bitcount(1<<k);for(int m=0;m<(1<<k);m++)bitcount[m]=pc(m);vector<int>cnt(p);
   for(auto&s:samples(p,k)){if(k){fill(cnt.begin(),cnt.end(),0);bool skip=false;for(int j=0;j<k;j++){int i=__builtin_ctz(s.sup[1<<j]);if(++cnt[i]>X.cap[i]){skip=true;break;}}if(skip)continue;}if(tail[k][s.sup.back()]==NEG){cerr<<"missing feasible continuation\n";exit(2);}any=true;I b=(I)den*((I)tail[k][s.sup.back()]+err);for(int m=0;m<(1<<k);m++)b+=(I)mul[bitcount[m]]*D[bitcount[m]][s.sup[m]];if(b>=0){bad=true;break;}largest=max(largest,b);}
   assert(any);if(!bad)return{true,k,narrow(largest/den)};}
  return{false,kmax,0};
 }
 return{false,-1,0};
}
struct Stats{long long tests=0,passed=0,split=0,boxes=0;int maxk=0,minwidth=Q;};
bool interval(const Kernel&K,const Box&X,int a,int b,int maxk,Stats&s,int splitbox=0){if(!X.feasible)return true;int pivot=K.pivot(X.center,(a+b)/2);s.tests++;auto u=test(X,a,a,pivot,maxk);Test v{false,-1,0};if(u.ok){s.tests++;v=test(X,b,a,pivot,maxk);}if(u.ok&&v.ok){s.passed++;s.maxk=max({s.maxk,u.k,v.k});s.minwidth=min(s.minwidth,b-a);return true;}
 if(splitbox>0&&b-a<=splitbox){int j=-1;for(int i=0;i<K.p;i++)if(X.hi[i]>X.lo[i]&&(j<0||X.hi[i]-X.lo[i]>X.hi[j]-X.lo[j]))j=i;if(j>=0){vector<int>l=X.lo,h=X.hi;int m=(l[j]+h[j])/2;h[j]=m;Box A(K,l,h,X.M);l[j]=m+1;h[j]=X.hi[j];Box B(K,l,h,X.M);s.boxes++;return interval(K,A,a,b,maxk,s,splitbox)&&interval(K,B,a,b,maxk,s,splitbox);}}
 if(b-a<=1){cerr<<"FAIL interval "<<a<<" "<<b<<" pivot "<<pivot<<" tests "<<s.tests<<"\n";return false;}int m=(a+b)/2;s.split++;return interval(K,X,a,m,maxk,s,splitbox)&&interval(K,X,m,b,maxk,s,splitbox);}
int main(int argc,char**argv){for(int i=0;i<=60;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}if(argc<8){cerr<<"path2 catalog id minlen maxlen M maxk mode [z or splitwidth] [a] [edge:lo:hi ...]\n";return 1;}
 ifstream f(argv[1]);int size,n,p;f>>size>>n>>p;int id=stoi(argv[2]),base=stoi(argv[3]),upper=stoi(argv[4]),M=stoi(argv[5]),maxk=stoi(argv[6]);string mode=argv[7];assert(id>=0&&id<size&&M<=55&&base>=1&&upper>=base&&maxk<=8);vector<Edge>E;for(int i=0;i<size;i++){E.clear();for(int j=0;j<p;j++){int u,v;f>>u>>v;E.push_back({u,v});}if(i==id)break;}Kernel K(n,E);vector<int>l(p,base),h(p,upper);for(int i=10;i<argc;i++){string a=argv[i];replace(a.begin(),a.end(),':',' ');istringstream s(a);int j,L,H;s>>j>>L>>H;assert(0<=j&&j<p&&base<=L&&L<=H&&H<=upper);l[j]=L;h[j]=H;}
 Box X(K,l,h,M);if(!X.feasible){cout<<"EMPTY\n";return 0;}int d=M-r;
 if(mode=="point"){int z=stoi(argv[8]),a=argc>9?stoi(argv[9]):z;int t=K.pivot(X.center,z);auto R=test(X,z,a,t,maxk);cout<<"POINT "<<n<<" "<<id<<" "<<base<<" "<<upper<<" "<<M<<" N "<<X.N<<" z "<<z<<" pivot "<<t<<" ok "<<R.ok<<" degree "<<R.k<<" slack "<<R.slack<<"\n";return R.ok?0:3;}
 int a=0;for(int i=1;i<3796;i++){I j=Q-i;if((I)20*i*j+45*(I)i*i<4*(I)d*j*j)a=i;else break;}int b=3796,splitbox=argc>8?stoi(argv[8]):0;if(argc>9&&stoi(argv[9])>0)a=stoi(argv[9]);Stats s;bool ok=interval(K,X,a,b,maxk,s,splitbox);cout<<"RESULT "<<n<<" "<<id<<" "<<base<<" "<<upper<<" "<<M<<" "<<a<<" "<<b<<" "<<ok<<" tests "<<s.tests<<" accepted "<<s.passed<<" splits "<<s.split<<" boxes "<<s.boxes<<" maxk "<<s.maxk<<" minwidth "<<s.minwidth<<"\n";return ok?0:3;}
