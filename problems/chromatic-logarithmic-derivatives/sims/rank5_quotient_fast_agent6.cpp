// Fast exact rank-five quotient exclusion, rounded-down tangent costs (Agent6).
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
#include <queue>
#include <sstream>
#include <cstring>
using namespace std;
using I=__int128_t; using ll=long long;
constexpr int N=4096,ZMAX=3796,MAXM=55,S=56;
constexpr ll T=1LL<<18,W=1LL<<28;
struct Pow {alignas(64) ll lo[S],hi[S],ml[S],mh[S],ah[S];};
Pow powers[N+1];
struct Term {int mask,k,c;};
struct Basis {int mask,Ia,Ea;};
struct Core {int id,p;vector<vector<int>> aut;vector<Term> terms;vector<int> words;vector<Basis> bases;};
struct Moment {ll lo,hi;I V,E;ll Zlo,Zhi;};
struct H {alignas(64) ll c[S]{};int d=0;};
struct Range {int lo,hi;ll count;};
vector<Core> cores;int L=14,cap=41,brank=4;
ll scaled_floor(ll a,ll b){assert(a>=0&&b>0);ll q=ll(double(a)*double(T)/double(b));I n=I(a)*T;while(I(q)*b>n)--q;while(I(q+1)*b<=n)++q;return q;}
ll scaled_ceil(ll a,ll b){ll q=scaled_floor(a,b);return q+(I(q)*b!=I(a)*T);}
Moment moment(const H&h,int z){
 ll s=0,S0=0,m=0,M=0,A=0;const Pow&p=powers[z];
 // All products and sums are nonnegative; for M_C<=49, even binom(49,4)*49^2*2^28<2^63.
 for(int j=0;j<=h.d;++j){ll u=h.c[j];s+=u*p.lo[j];S0+=u*p.hi[j];m+=u*p.ml[j];M+=u*p.mh[j];A+=u*p.ah[j];}
 assert(s>0);
 ll lo=scaled_floor(m,S0),hi=scaled_ceil(M,s),a=scaled_ceil(A,s);
 I v=I(a)*T-I(lo)*lo;return {lo,hi,v,v+I(hi)*T,s,S0};
}
ll nodes=0,deepest=0,failed=0,tests=0,tangent_pass=0,cap_pass=0,basis_pass=0,range_builds=0;
I maxquad4(I a,I b,I D){ // 4 times max of endpoint quadratic, rounded up.
 I diff=a>=b?a-b:b-a;
 if(D==0||diff>=D)return 4*max(a,b);
 return (2*D*(a+b)+D*D+diff*diff+D-1)/D;
}
struct Context {
 const Core*C=nullptr;const vector<int>*l=nullptr;vector<Range> ranges;bool built=false;
 void build(const H&h){
  if(built)return;built=true;++range_builds;assert(C&&l);
  ll all[S][S]={};
  for(auto B:C->bases){
   int offset=0,emin=0,emax=0;bool zero=false;
   for(int i=0;i<C->p;++i){int len=(*l)[i];
    if(B.mask>>i&1){if(len==(B.Ia>>i&1))zero=true;}
    else if(B.Ea>>i&1){emin+=max(0,len-L);emax+=min(len,L);}
    else offset+=len;
   }
   if(zero)continue;
   // Product source mass, with a possible transport interval for every uniform factor index.
   ll dp[S][S]={},next[S][S]={};dp[0][0]=1;int maxv=0;
   for(int i=0;i<C->p;++i)if(B.mask>>i&1){
    int len=(*l)[i],delta=B.Ia>>i&1,m=len-delta;int low[S],high[S];fill(low,low+S,1000);fill(high,high+S,-1);
    if(len<=L)for(int j=0;j<m;++j)low[j]=high[j]=j;
    for(int a=max(1,len-L);a<=min(L,len-1);++a){int b=len-a;vector<int> v;for(int j=0;j<a-delta;++j)v.push_back(b+j);for(int j=0;j<b;++j)v.push_back(a+j);sort(v.begin(),v.end());assert(int(v.size())==m);for(int j=0;j<m;++j){low[j]=min(low[j],v[j]);high[j]=max(high[j],v[j]);}}
    memset(next,0,sizeof(next));
    for(int a=0;a<=maxv;++a)for(int b=a;b<=maxv;++b)if(dp[a][b])for(int j=0;j<m;++j){assert(low[j]<=high[j]&&a+low[j]<S&&b+high[j]<S);next[a+low[j]][b+high[j]]+=dp[a][b];}
    memcpy(dp,next,sizeof(dp));maxv+=len-1;
   }
   for(int a=0;a<=maxv;++a)for(int b=a;b<=maxv;++b)if(dp[a][b]){int lo=offset+emin+a,hi=min(h.d,offset+emax+b);assert(lo<=hi&&hi<S);all[lo][hi]+=dp[a][b];}
  }
  ll sum=0,cs=0;for(int a=0;a<=h.d;++a)for(int b=a;b<=h.d;++b)if(all[a][b]){ranges.push_back({a,b,all[a][b]});sum+=all[a][b];}for(int j=0;j<=h.d;++j)cs+=h.c[j];assert(sum==cs);
 }
};
// Compute lower bound on tilted tail cost with unrestricted, capacity, or basis-resolved transport.
bool tangent(const H&h,int a,int b,Moment A,Moment B,int L,I e,int shift,int mode,Context&ctx){
 int d=h.d,s=L-1;I delta=I(shift)*(T/4);
 ll suffix=INT64_MAX;I sum=0;array<ll,S> f;
 for(int j=d;j>=0;--j){I t=I(j+s)*T-delta;I dist=max({I(0),A.lo-t,t-B.hi});I g=dist*dist+I(j-d-1)*T*T;I gp=g*(g>=0?powers[a].lo[j]:powers[b].hi[j]);f[j]=gp>=0?ll(gp>>28):-ll((-gp+W-1)>>28);suffix=min(suffix,f[j]);sum+=I(suffix)*h.c[j];}
 I ex=e+4*delta*delta-4*I(T)*T*(d+L);I left=ex*(ex>=0?B.Zhi:A.Zlo);
 auto pass=[&](I cost){I right=4*cost*(cost>=0?powers[a].lo[s]:powers[b].hi[s]);return left<right;};
 if(pass(sum))return true;
 if(mode>=1){
  static ll caps[S]={};if(!caps[0]){const int c[]={12,53,70,30,3};for(int k=0;k<S;++k)for(int j=0;j<=4&&j<=k;++j){ll n=k-j+3;caps[k]+=c[j]*n*(n-1)*(n-2)/6;}}
  using Pair=pair<ll,ll>;array<Pair,S> Q;int size=0;sum=0;
  auto push=[&](Pair p){Q[size++]=p;push_heap(Q.begin(),Q.begin()+size,greater<Pair>());};
  auto pop=[&](){pop_heap(Q.begin(),Q.begin()+size,greater<Pair>());return Q[--size];};
  for(int j=d;j>=0;--j){push({f[j],caps[d-j]});ll rem=h.c[j];while(rem){if(!size)return true;auto [cost,c]=pop();ll k=min(rem,c);sum+=I(cost)*k;rem-=k;c-=k;if(c)push({cost,c});}}
  if(pass(sum))return true;
 }
 if(mode>=2){ctx.build(h);ll mn[S][S];for(int i=0;i<=d;++i){mn[i][i]=f[i];for(int j=i+1;j<=d;++j)mn[i][j]=min(mn[i][j-1],f[j]);}sum=0;for(auto q:ctx.ranges)sum+=I(q.count)*mn[q.lo][q.hi];if(pass(sum))return true;}
 return false;
}
bool interval(const H&h,int a,int b,Moment A,Moment B,int L,int dep,Context&ctx){
 ++nodes;deepest=max(deepest,ll(dep));I delta=B.hi-A.lo;assert(delta>=0);I DD=delta*delta;
 I e=maxquad4(A.E,B.E,DD),v=maxquad4(A.V,B.V,DD);
 I alpha=I(L-1)*T-B.hi;I m=alpha>=-T/2?alpha*(alpha+T):-I(T)*T/4;I k=powers[b].hi[L-1];assert(k<W);
 I excess=e-4*I(T)*T*(h.d+L);
 if(excess*(W-k)+k*max(I(0),v-4*m)<0)return true;
 if(a>0&&b-a<=512){for(int sh:{0,-4,-8,-16,-24,-32,-40,-48,-2,-6,-12,-20,-28,-36,-44})if(tangent(h,a,b,A,B,L,e,sh,0,ctx)){++tangent_pass;return true;}}
 if(a>0&&b-a<=128){for(int sh:{0,-1,-2,-4,-6,-8,-12,-16,-24,-32,-40,-48})if(tangent(h,a,b,A,B,L,e,sh,1,ctx)){++cap_pass;return true;}}
 if(a>0&&b-a<=32){for(int sh:{0,-1,-2,-3,-4,-6,-8,-12,-16,-24,-32,-40,-48})if(tangent(h,a,b,A,B,L,e,sh,2,ctx)){++basis_pass;return true;}}
 if(b-a<=1)return false;
 int mid=(a+b)/2;Moment C=moment(h,mid);return interval(h,a,mid,A,C,L,dep+1,ctx)&&interval(h,mid,b,C,B,L,dep+1,ctx);
}
bool canonical(const Core&C,const vector<int>&l,int filled){for(auto&a:C.aut){for(int i=0;i<filled;++i){int j=a[i];if(j>=filled)break;if(l[i]<l[j])break;if(l[i]>l[j])return false;}}return true;}
H poly(const Core&C,const vector<int>&l,int M){
 H h;h.d=M-brank;int half=C.p/2,sz1=1<<half,sz2=1<<(C.p-half),a[32]={},b[32]={};
 for(int x=1;x<sz1;++x)a[x]=a[x&(x-1)]+l[__builtin_ctz(unsigned(x))];for(int x=1;x<sz2;++x)b[x]=b[x&(x-1)]+l[half+__builtin_ctz(unsigned(x))];
 for(auto t:C.terms){int j=a[t.mask&(sz1-1)]+b[t.mask>>half]-t.k;assert(j>=0&&j<=M);h.c[j]+=t.c;}
 for(int j=0;j<brank;++j)for(int k=1;k<=M;++k)h.c[k]+=h.c[k-1];
 for(int j=0;j<=M;++j){assert(h.c[j]>=0);if(j>h.d)assert(h.c[j]==0);}assert(h.c[0]==1);return h;
}
void run(const Core&C,vector<int>&l,int pos,int M,ll&orbits,ll&simple,int amin,int amax){
 if(pos==C.p){++orbits;for(int x:C.words){int s=0;for(int j=0;j<C.p;++j)if(x>>j&1)s+=l[j];if(s<3)return;}++simple;++tests;
  H h=poly(C,l,M);Context ctx{&C,&l};
  if(!interval(h,0,ZMAX,moment(h,0),moment(h,ZMAX),L,0,ctx)){++failed;cerr<<"FAIL "<<C.id<<" M="<<M<<":";for(int u:l)cerr<<" "<<u;cerr<<" h:";for(int j=0;j<=h.d;++j)cerr<<" "<<h.c[j];cerr<<"\n";}return;
 }
 for(int a=pos?1:amin;a<=(pos?2*L:min(2*L,amax))&&M+a+C.p-pos-1<=cap;++a){l[pos]=a;if(canonical(C,l,pos+1))run(C,l,pos+1,M+a,orbits,simple,amin,amax);}
}
int main(int argc,char**argv){
 assert(argc>=2);if(argc>2)L=stoi(argv[2]);if(argc>3)cap=stoi(argv[3]);assert(cap<=49&&L>=2&&L<=24);
 for(int z=0;z<=N;++z){auto&p=powers[z];p.lo[0]=p.hi[0]=W;for(int j=1;j<=MAXM;++j){p.lo[j]=p.lo[j-1]*z/N;p.hi[j]=(p.hi[j-1]*z+N-1)/N;p.ml[j]=j*p.lo[j];p.mh[j]=j*p.hi[j];p.ah[j]=j*j*p.hi[j];}}
 ifstream in(argv[1]);int count;in>>brank>>count;
 for(int c=0;c<count;++c){Core C;int A,R,B,K,u;in>>C.id>>C.p>>A>>R>>B>>K;for(int j=0;j<C.p;++j)in>>u;C.aut.resize(A,vector<int>(C.p));for(auto&a:C.aut)for(int&x:a)in>>x;C.terms.resize(R);for(auto&t:C.terms)in>>t.mask>>t.k>>t.c;C.words.resize(B);for(int&x:C.words)in>>x;C.bases.resize(K);for(auto&t:C.bases)in>>t.mask>>t.Ia>>t.Ea;cores.push_back(C);}
 if(argc>4&&string(argv[4])=="--replay"){
  string line;while(getline(cin,line)){if(line.rfind("FAIL ",0)!=0)continue;int id,M;char ch;istringstream ss(line.substr(5));ss>>id>>ch;size_t c=line.find(" M="),k=line.find(":",c);M=stoi(line.substr(c+3,k-c-3));istringstream ls(line.substr(k+1));auto&C=cores[id];vector<int> l(C.p);for(int&x:l)ls>>x;H h=poly(C,l,M);Context ctx{&C,&l};++tests;if(!interval(h,0,ZMAX,moment(h,0),moment(h,ZMAX),L,0,ctx)){++failed;cout<<line<<"\n";}}
 }else{
  int first=argc>4?stoi(argv[4]):0,last=argc>5?stoi(argv[5]):count,amin=argc>6?stoi(argv[6]):1,amax=argc>7?stoi(argv[7]):2*L;
  for(int i=first;i<last;++i){auto&C=cores[i];vector<int>l(C.p);ll orbits=0,simple=0,before=failed;run(C,l,0,0,orbits,simple,amin,amax);cout<<"core "<<C.id<<" p "<<C.p<<" orbits "<<orbits<<" simple "<<simple<<" failed "<<failed-before<<"\n"<<flush;}
 }
 cout<<"tests "<<tests<<" failed "<<failed<<" nodes "<<nodes<<" tangent_pass "<<tangent_pass<<" cap_pass "<<cap_pass<<" basis_pass "<<basis_pass<<" range_builds "<<range_builds<<" maxdepth "<<deepest<<"\n";return failed?1:0;
}
