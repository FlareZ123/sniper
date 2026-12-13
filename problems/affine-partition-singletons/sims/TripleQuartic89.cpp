// A89: adapt A12 DirectionGap8Moments.cpp parameterization to seven clean projections plus marked histogram.
// Run with 0 for moment-only counts, or 1 to test actual nongenuine slices.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
constexpr int p=17;
int m(int x){ x%=p;return x<0?x+p:x; }
int invs[p],pw[p][8],bin[8][8];
using A=array<int,4>; using Poly=array<int,5>; using Qs=array<Poly,5>;
int enc(const A &a){int r=0;for(int z:a)r=r*p+z;return r;}
Poly poly(const A&a){Poly f{};f[0]=1;int d=0;for(int x:a){for(int j=d+1;j>=0;--j)f[j]=m((j?f[j-1]:0)-x*f[j]);++d;}return f;}
int split[83521]; A roots[83521];
struct Table{
 A x,D,H,den;
 array<Poly,4> lag{};
 explicit Table(A u):x(u){
  for(int i=0;i<4;i++){
   Poly f{};f[0]=1;int d=0;D[i]=1;H[i]=0;
   for(int j=0;j<4;j++)if(j!=i){for(int k=d+1;k>=0;k--)f[k]=m((k?f[k-1]:0)-x[j]*f[k]);++d;D[i]=m(D[i]*(x[i]-x[j]));H[i]=m(H[i]+invs[m(x[i]-x[j])]);}
   for(int k=0;k<4;k++)lag[i][k]=m(f[k]*invs[D[i]]);
   den[i]=m(invs[D[i]]*invs[D[i]]);
  }
 }
 Poly interp(const A&v)const{Poly f{};for(int j=0;j<4;j++)for(int i=0;i<4;i++)f[j]=m(f[j]+v[i]*lag[i][j]);return f;}
};
int getq(const Qs&q,int slope,int c){
 if(slope==p)return q[c][4-c];
 int v=0;for(int a=c;a>=0;a--)v=m(v*slope+q[a][4-c]);return v;
}
A coeff(const Qs&q,int s){A a{};for(int c=1;c<=4;c++)a[c-1]=getq(q,s,c);return a;}
int masks(const Qs&q,int&simple){int b=0;simple=0;for(int s=0;s<=p;s++){
 int z=split[enc(coeff(q,s))];if(z)b|=1<<s;if(z==2)simple|=1<<s;
 }return b;}
bool identities(const Qs&q){
 int M[8][8]={};M[0][0]=4;int powmom[8][8]={};
 for(int e=1;e<=7;e++){
  for(int c=1;c<=min(e,4);c++){
   if(c==e){for(int j=0;j<=c;j++)powmom[e][j]=m(powmom[e][j]-e*q[j][4-c]);}
   else for(int j=0;j<=c;j++)for(int k=0;k<=e-c;k++)powmom[e][j+k]=m(powmom[e][j+k]-q[j][4-c]*powmom[e-c][k]);
  }
  for(int j=0;j<=e;j++)M[e-j][j]=m(powmom[e][j]*invs[bin[e][j]]);
 }
 for(int k=0;k<=4;k++){
  vector<array<int,3>> f;
  for(int a=0;a<=k;a++)for(int j=k-a;j<=4-a;j++){
   int z=m(q[a][j]*bin[j][k-a]);if(z)f.push_back({j-(k-a),k-a,z});
  }
  for(int r=0;r<=3;r++)for(int s=0;s<=3-r;s++){
   int v=0;for(auto u:f)v+=u[2]*M[u[0]+r][u[1]+s];if(m(v))return false;
  }
 }
 return true;
}
bool rowQ(const Table&t,Qs&q,const array<A,4>&nu,int k){A vals{};for(int i=0;i<4;i++){
 int v=0;for(int a=0;a<k;a++)for(int j=k-a;j<=4-a;j++)v+=q[a][j]*bin[j][k-a]*pw[t.x[i]][j-(k-a)]*nu[k-a][i];vals[i]=m(-v);
 }q[k]=t.interp(vals);for(int j=5-k;j<5;j++)if(q[k][j])return false;return true;}
Qs trueq(A x,A y){Qs q{};q[0][0]=1;int d=0;for(int i=0;i<4;i++){
 Qs r{};for(int a=0;a<=d;a++)for(int j=0;j<=d-a;j++){r[a][j+1]=m(r[a][j+1]+q[a][j]);r[a][j]=m(r[a][j]-x[i]*q[a][j]);r[a+1][j]=m(r[a+1][j]-y[i]*q[a][j]);}q=r;d++;}return q;}
using U=uint32_t;constexpr U ALL=(1u<<17)-1;
U rot(U u,int a){return ((u<<a)|(u>>(17-a)))&ALL;}
struct Cap{array<U,5> a{};void add(int t){U b=1u<<t;int k=0;while(k<5&&(a[k]&b))k++;assert(k<5);a[k]|=b;}void take(int t){U b=1u<<t;assert(a[0]&b);int k=4;while(!(a[k]&b))k--;a[k]^=b;}};
int comb[18][6];
A fiberroots(const Qs&q,int d){int e=enc(coeff(q,d));assert(split[e]);return roots[e];}
using Hist=array<int,17>;
struct SliceSearch{
 array<array<int,17>,7> shift;array<int,17> need;array<int,21> pts;uint64_t nodes=0;int npts=0;
 bool leaf(const array<Cap,7>&cap){for(auto c:cap)for(U a:c.a)assert(!a);assert(npts==21);for(int d=0;d<18;d++){int cnt[17]={};for(int pt:pts)cnt[d==17?pt/17:m(pt%17-d*(pt/17))]++;if(*max_element(cnt,cnt+17)==17)return false;}return true;}
 bool choose(U rows,int x,int k,U mb,array<Cap,7> cap){if(!k)return rec(rows,cap);for(U u=mb;u;u&=u-1){if(__builtin_popcount(u)<k)break;int y=__builtin_ctz(u);auto c=cap;for(int j=0;j<7;j++){int v=y-shift[j][x];if(v<0)v+=17;c[j].take(v);}pts[npts++]=17*x+y;bool ok=choose(rows,x,k-1,u&(u-1),c);--npts;if(ok)return true;}return false;}
 bool rec(U rows,const array<Cap,7>&cap){nodes++;if(!rows)return leaf(cap);int best=10000,xb=-1;U mb=0;for(U u=rows;u;u&=u-1){int x=__builtin_ctz(u);U c=ALL;for(int j=0;j<7;j++)c&=rot(cap[j].a[0],shift[j][x]);int k=comb[__builtin_popcount(c)][need[x]];if(k<best){best=k;xb=x;mb=c;if(k<=1)break;}}if(!best)return false;return choose(rows^(1u<<xb),xb,need[xb],mb,cap);}
 bool run(const Qs&q,U mask,int marked,const Hist&h){assert(__builtin_popcount(mask)==7&&(mask&1)&&!(mask>>marked&1));need.fill(1);for(int x:fiberroots(q,0))need[x]++;array<Cap,7> cap;int j=0;for(int d=1;d<18;d++)if(d==marked||(mask&(1u<<d))){int a=d==17?0:1,b=d==17?1:d;assert(b);for(int x=0;x<17;x++)shift[j][x]=m(-a*invs[b]*x);if(d==marked){for(int s=0;s<17;s++)for(int k=0;k<h[s];k++)cap[j].add(m(s*invs[b]));}else{cap[j].a[0]=ALL;for(int v:fiberroots(q,d))cap[j].add(m(v*invs[b]));}j++;}assert(j==7);return rec(ALL,cap);}
};
// Input: each centered/scaled histogram with ID.
struct Input{int id;Hist h;};
map<A,vector<Input>> queries;
map<int,array<uint64_t,7>> stats; // matches, cases, nodes, genuine found, bad found, genuine matches, bad matches
uint64_t gen=0,passed=0,valid=0,bad=0;
bool testSlices=true;
void check(const Qs&q,U mask,bool wrong){
 for(int d=1;d<18;d++){
   U avail=mask&~(1u<<d);if(__builtin_popcount(avail)<7)continue;
   auto it=queries.find(coeff(q,d));if(it==queries.end())continue;
   for(const auto&query:it->second){auto &s=stats[query.id];s[0]++;s[wrong?6:5]++;
     if(!testSlices||!wrong||s[4])continue;
     for(U sub=avail;sub;sub=(sub-1)&avail)if((sub&1)&&__builtin_popcount(sub)==7){s[1]++;SliceSearch ss;bool ok=ss.run(q,sub,d,query.h);s[2]+=ss.nodes;if(ok){s[4]++;cout<<"FOUND id="<<query.id<<" mask="<<sub<<" d="<<d<<endl;break;}}
   }
 }
}
int main(int argc,char**argv){
 testSlices=argc==1||atoi(argv[1]);
 for(int n=0;n<18;n++)for(int k=0;k<6;k++){int a=1;for(int j=0;j<k;j++)a=a*(n-j)/(j+1);comb[n][k]=(k<=n?a:0);}
 for(int x=0;x<p;x++){pw[x][0]=1;for(int e=1;e<8;e++)pw[x][e]=m(x*pw[x][e-1]);if(x)for(int y=1;y<p;y++)if(m(x*y)==1)invs[x]=y;}
 for(int e=0;e<8;e++){bin[e][0]=bin[e][e]=1;for(int j=1;j<e;j++)bin[e][j]=m(bin[e-1][j-1]+bin[e-1][j]);}
 int id;while(cin>>id){Hist h{};for(int&i:h)cin>>i;assert(cin);int pm[8]{};for(int j=0;j<17;j++)for(int e=1;e<=7;e++)pm[e]=m(pm[e]+h[j]*pw[j][e]);assert(pm[1]==0);A a{};for(int e=1;e<=4;e++){int s=pm[e];for(int c=1;c<e;c++)s+=a[c-1]*pm[e-c];a[e-1]=m(-s*invs[e]);}for(int e=5;e<=7;e++){int s=pm[e];for(int c=1;c<=4;c++)s+=a[c-1]*pm[e-c];assert(!m(s));}queries[a].push_back({id,h});stats[id];}
 set<A> classes;int rootsets=0;
 for(int a=0;a<p;a++)for(int b=a;b<p;b++)for(int c=b;c<p;c++)for(int d=c;d<p;d++){
  A x{a,b,c,d};Poly f=poly(x);A u{f[3],f[2],f[1],f[0]};bool simple=(a<b&&b<c&&c<d);split[enc(u)]=1+simple;roots[enc(u)]=x;
  if(!simple)continue;++rootsets;
  int mu=m((a+b+c+d)*invs[4]);A best{p,p,p,p};for(int z=1;z<p;z++){A v{};for(int i=0;i<4;i++)v[i]=m(z*(x[i]-mu));sort(v.begin(),v.end());best=min(best,v);}classes.insert(best);
 }
 assert(rootsets==2380&&classes.size()==11);int spl=0;for(int i:split)spl+=i!=0;assert(spl==4845);
 for(A x:classes){Table t(x);int pivot=0;while(!x[pivot])pivot++;vector<int> free;for(int i=0;i<4;i++)if(i!=pivot)free.push_back(i);
  for(int u=0;u<p;u++)for(int v=0;v<p;v++){
   A Y{};Y[free[0]]=u;Y[free[1]]=v;Y[free[2]]=m(-u-v);
   A K{};for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j)K[i]=m(K[i]+(Y[i]-Y[j])*invs[m(x[i]-x[j])]);
   Qs qt=trueq(x,Y);array<A,4> nu{};nu[0]={1,1,1,1};nu[1]=Y;
   for(int C=0;C<p;C++){
    Qs q{};q[0]=poly(x);q[1]=qt[1];assert(q[1][3]==0);
    for(int i=0;i<4;i++)nu[2][i]=m(Y[i]*Y[i]+C*t.den[i]);
    if(!rowQ(t,q,nu,2))continue;
    for(int h0=0;h0<p;h0++)for(int h1=0;h1<p;h1++){
     A H{};for(int i=0;i<4;i++)H[i]=m(t.H[i]*(h0+h1*x[i]-2*Y[i]*C)+K[i]*C);
     if(H[0]!=H[1]||H[0]!=H[2]||H[0]!=H[3])continue;
     for(int i=0;i<4;i++)nu[3][i]=m(Y[i]*nu[2][i]+(h0+h1*x[i])*t.den[i]);
     if(!rowQ(t,q,nu,3))continue;
     for(int a=0;a<p;a++){
      q[4][0]=a;gen++;int sim=0;int mask=masks(q,sim);int n=__builtin_popcount((unsigned)mask);if(n<7)continue;passed++;
      if(!identities(q))continue;valid++;bool wrong=q!=qt;bad+=wrong;
      check(q,mask,wrong);
     }
    }
   }
  }
 }
 cout<<"TOTAL generated="<<gen<<" split>=7="<<passed<<" valid="<<valid<<" spurious="<<bad<<"\n";
 for(auto [i,s]:stats){cout<<"ID "<<i;for(auto v:s)cout<<" "<<v;cout<<"\n";}
}
