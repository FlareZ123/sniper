// Exact conditional order-23 exclusions; A32, extending A3/A71.
// g++ -O3 -std=c++17 forced_hall32.cpp -o forced_hall32
// ./forced_hall32 7 2 2 [first forced type] [end forced type]
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <functional>
#include <iostream>
#include <limits>
#include <map>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using ll=long long; using V=array<ll,4>; using Rows=vector<int>;
int pc(int x){return __builtin_popcount((unsigned)x);}
int bit(int x){assert(x);return __builtin_ctz((unsigned)x);}
V add(V a,const V&b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
V neg(V a){for(auto &x:a)x=-x;return a;}
V tx(V a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
ll dot(const V&a,const V&b){__int128 v=0;for(int i=0;i<4;i++)v+=(__int128)a[i]*b[i];assert(v>=numeric_limits<ll>::min()&&v<=numeric_limits<ll>::max());return (ll)v;}
V T[16][16];void init(){T[0][0]={1,0,0,0};for(int i=1;i<16;i++)T[i][0]=tx(T[i-1][0]);for(int i=0;i<16;i++)for(int j=1;j<16;j++)T[i][j]=add(T[i][j-1],tx(T[i][j-1]));}
V direction(V t,double a){double u=t[0]-t[2]*a*a,v=t[1]*a-t[3]*a*a*a,m=max(abs(u),abs(v));if(m==0)return {1,0,0,0};return {llround(u/m*1e6),llround(v*a/m*1e6),llround(-u*a*a/m*1e6),llround(-v*a*a*a/m*1e6)};}
struct Key{uint64_t a,b;bool operator==(const Key&o)const{return a==o.a&&b==o.b;}};struct Hash{size_t operator()(const Key&k)const{uint64_t x=k.a^((k.b+0x9e3779b97f4a7c15ULL)*0xbf58476d1ce4e5b9ULL);x=(x^(x>>30))*0xbf58476d1ce4e5b9ULL;return x^(x>>27);}};
Key key(Rows D,int r){ // Every equality is a literal row/column isomorphism; no need for complete canonical form.
 for(int it=0;it<2;it++){sort(D.begin(),D.end());Rows cols(r);for(int j=0;j<r;j++)for(int i=0;i<(int)D.size();i++)if(D[i]>>j&1)cols[j]|=1<<i;sort(cols.begin(),cols.end());fill(D.begin(),D.end(),0);for(int j=0;j<r;j++)for(int i=0;i<(int)D.size();i++)if(cols[j]>>i&1)D[i]|=1<<j;}
 sort(D.begin(),D.end());Key k{0,0};for(int i=0;i<(int)D.size();i++)if(i<5)k.a|=uint64_t(D[i])<<(12*i);else k.b|=uint64_t(D[i])<<(12*(i-5));return k;
}
struct Cut{int qmask,kmask,qcent,kcent;};
struct Base{
 int q,r,h,n;Rows d;vector<int> dn,sz;vector<Cut> cuts;V target{};
 Base(Rows D,int rr):q(D.size()),r(rr),h(23-r-q),n(1<<q),d(move(D)),dn(n),sz(n){for(int S=1;S<n;S++){int x=S&-S;dn[S]=dn[S^x]|d[bit(x)];sz[S]=sz[S^x]+1;}}
 bool admissible(){for(int S=0;S<n;S++){int k=pc(dn[S]);assert(k>=sz[S]);if(k!=sz[S])continue;int qr=(n-1)^S,kr=dn[S];int rows=0,cols=0;for(int A=qr;A;A&=A-1){int i=bit(A);int e=d[i]&kr;if(e){rows|=1<<i;cols|=e;}}
  if(pc(rows)>1&&pc(cols)>1)return false; if(rows)cuts.push_back({qr,kr,pc(rows)==1?rows:0,pc(cols)==1?cols:0});
 }return true;}
 vector<int> reps()const{map<int,vector<int>> groups;for(int j=0;j<r;j++){int m=0;for(int i=0;i<q;i++)if(d[i]>>j&1)m|=1<<i;groups[m].push_back(j);}vector<int> v{0};for(auto &[m,G]:groups){int old=v.size(),pref=0;for(int j:G){pref|=1<<j;for(int a=0;a<old;a++)v.push_back(v[a]|pref);}}return v;}
 void residue(){for(int S=0;S<n;S++)target=add(target,neg(T[sz[S]][r-pc(dn[S])]));}
 int served(int A,int U)const{int s=0;for(const auto &c:cuts){int x=c.qmask&~A,y=c.kmask&~U;if(!x&&!y)s++;else if(!y&&pc(x)==1&&(x&c.qcent))s++;else if(!x&&pc(y)==1&&(y&c.kcent))s++;}return s;}
 // L dot target + lambda * number of mandatory cuts > h * max_mark(L dot W + lambda * served)
 // implies impossibility. For service terms we must enumerate literal columns, not merely orbit representatives,
 // unless representatives are proved to preserve all cut signatures. For lambda=0 reps are exact.
 ll gap(V L,const vector<int>&R,ll lambda=0,int mind=0,int maxd=-1)const{
  if(maxd<0)maxd=q-1;ll scalar[16][16];for(int s=0;s<=q;s++)for(int k=0;k<=r;k++)scalar[s][k]=dot(L,T[s+1][k]);ll g[256];int ms[256];ll goal=dot(L,target)+lambda*(ll)cuts.size(),mx=numeric_limits<ll>::min()/4;
  for(int U:R){for(int S=0;S<n;S++){int k=pc(U&~dn[S]);g[S]=scalar[sz[S]][k];ms[S]=sz[S]+k+1;}
   for(int b=1;b<n;b<<=1)for(int a=0;a<n;a+=2*b)for(int j=a;j<a+b;j++){g[j+b]+=g[j];ms[j+b]=max(ms[j+b],ms[j]);}
   for(int A=0;A<n;A++)if(ms[A]<=r&&sz[A]>=mind&&sz[A]<=maxd){ll val=g[A];if(lambda)val+=lambda*served(A,U);mx=max(mx,val);if((__int128)h*mx>=goal)return 0;}
  }assert(mx!=numeric_limits<ll>::min()/4);return goal-h*mx;
 }
 pair<int,ll> separate(){residue();auto R=reps();V L=direction(target,(sqrt(5.)-1)/2);ll g=gap(L,R);if(g>0)return {1,g};V L2=direction(target,(sqrt(5.)+1)/2);g=gap(L2,R);if(g>0)return {2,g};
 // Additional mixed embedding and coordinate directions. All proposed normals are integral.
 for(int a=-4;a<=4;a++)if(a){V L3{};for(int i=0;i<4;i++)L3[i]=4*L[i]+a*L2[i];g=gap(L3,R);if(g>0)return {3,g};}
 // A valid service count strengthens the exact scalar inequalities. Each literal cut must be served at least once.
 // Within a class of twin K columns, each tight DN[S] contains either all or none of the class. If the class
 // is in DN[S], a unique star-center column is possible only for a singleton class (all twins have identical
 // incident rows). Therefore cut service depends only on intersection counts: R is exact even here.
 if(!cuts.empty()){for(V dir:{L,L2})for(ll w:{10000LL,100000LL,1000000LL,10000000LL,100000000LL,1000000000LL}){g=gap(dir,R,w);if(g>0)return {4,g};}}
 return {0,0};
 }
};
// Enumerate rectangular strict Hall types up to permutations of the two shores.
// For forced blocks all nonempty row subsets are strict; for free squares all proper nonempty ones are strict, full is equality.
vector<Rows> internal(int a,int b,bool forced){assert(a<=4);int full=(1<<a)-1;vector<Rows> out;Rows cols(b);vector<vector<int>> perms;Rows P(a);for(int i=0;i<a;i++)P[i]=i;do{Rows tr(1<<a);for(int m=0;m<=full;m++)for(int i=0;i<a;i++)if(m>>i&1)tr[m]|=1<<P[i];perms.push_back(tr);}while(next_permutation(P.begin(),P.end()));
 function<void(int,int)> rec=[&](int j,int lo){if(j<b){for(int v=lo;v<=full;v++){cols[j]=v;rec(j+1,v);}return;}for(int S=1;S<=full;S++){int cnt=0;for(int v:cols)cnt+=(v&S)!=0;if(cnt<pc(S)+(forced||S<full))return;}for(auto &tr:perms){Rows C;for(int v:cols)C.push_back(tr[v]);sort(C.begin(),C.end());if(C<cols)return;}Rows R(a);for(int k=0;k<b;k++)for(int i=0;i<a;i++)if(cols[k]>>i&1)R[i]|=1<<k;out.push_back(R);};rec(0,forced?0:1);return out;
}
struct Shape{int b,s,t,e;vector<pair<int,int>> H,J;};
vector<Shape> shapes(int k){vector<Shape> o{{0,0,0,k,{},{}}};for(int b=0;b<=k;b++)if(b!=1)for(int t=0;t+b<=k;t++)if(t!=1)for(int s=1;b+s+t<=k;s++)if(b+s+t>=2)for(int sh=0;sh<(1<<max(0,s-2));sh++)if(!(sh&(sh<<1))){Shape p{b,s,t,k-b-s-t,{},{}};for(int i=0;i<b;i++)p.H.push_back({i,b});for(int i=b;i<b+s-1;i++)p.H.push_back({i,i+1});for(int i=b+s;i<b+s+t;i++)p.H.push_back({b+s-1,i});for(int i=0;i<s-2;i++)if(sh>>i&1)p.J.push_back({b+i,b+i+2});o.push_back(p);}return o;}
vector<Rows> options(int a,int b,int off,bool single){set<Rows> O;for(int i=0;i<a;i++)for(int S=1;S<(1<<b);S++)if(!single||pc(S)==1){Rows v(a);v[i]=S<<off;O.insert(v);}if(!single)for(int j=0;j<b;j++)for(int S=1;S<(1<<a);S++){Rows v(a);for(int i=0;i<a;i++)if(S>>i&1)v[i]=1<<(off+j);O.insert(v);}return {O.begin(),O.end()};}
int main(int argc,char**argv){assert(argc>=4);init();int q=atoi(argv[1]),f=atoi(argv[2]),mw=atoi(argv[3]),r=12,p=r-q;assert((q==7||q==8)&&f>=1&&f<=4&&mw>=1&&mw<=4);auto F=internal(f,f+p,true);int start=argc>4?atoi(argv[4]):0,end=argc>5?atoi(argv[5]):F.size();assert(start>=0&&end<=int(F.size())&&start<end);vector<Rows> library;vector<int> sizes;for(int w=1;w<=mw;w++){auto M=internal(w,w,false);cerr<<"free "<<w<<" types "<<M.size()<<"\n";for(auto R:M){library.push_back(R);sizes.push_back(w);}}int fid=library.size();library.push_back({});sizes.push_back(f);vector<Rows> multis;Rows W;function<void(int,int)> parts=[&](int left,int lo){if(!left){W.push_back(fid);multis.push_back(W);W.pop_back();return;}for(int i=lo;i<fid;i++)if(sizes[i]<=left){W.push_back(i);parts(left-sizes[i],i);W.pop_back();}};parts(q-f,0);cout<<"q="<<q<<" f="<<f<<" mw="<<mw<<" forced-types="<<F.size()<<" multisets="<<multis.size()<<" range="<<start<<":"<<end<<endl;
 array<uint64_t,5> totals{};ll minGap=numeric_limits<ll>::max();for(int fi=start;fi<end;fi++){library[fid]=F[fi];unordered_set<Key,Hash> seen;array<uint64_t,5> cnt{};ll mg=numeric_limits<ll>::max();for(Rows types:multis){do{int k=types.size(),fs=find(types.begin(),types.end(),fid)-types.begin();Rows off(k+1);for(int i=0;i<k;i++)off[i+1]=off[i]+sizes[types[i]];assert(off[k]==q);for(const Shape &shape:shapes(k)){if(!shape.s){if(!is_sorted(types.begin(),types.end()))continue;}else if(!is_sorted(types.begin(),types.begin()+shape.b)||!is_sorted(types.begin()+shape.b+shape.s,types.begin()+shape.b+shape.s+shape.t)||!is_sorted(types.begin()+shape.b+shape.s+shape.t,types.end()))continue;bool incoming=false;for(auto [a,b]:shape.H)if(b==fs)incoming=true;if(incoming)continue;Rows D(q);for(int i=0;i<k;i++)for(int j=0;j<sizes[types[i]];j++){int m=library[types[i]][j],w=sizes[types[i]];D[off[i]+j]=((m&((1<<w)-1))<<off[i])|((m>>w)<<q);}
 vector<pair<int,int>> arcs=shape.H;arcs.insert(arcs.end(),shape.J.begin(),shape.J.end());vector<vector<Rows>> opts;for(int i=0;i<(int)arcs.size();i++){auto[a,b]=arcs[i];opts.push_back(options(sizes[types[a]],sizes[types[b]],off[b],i>=int(shape.H.size())));}
 function<void(int)> rec=[&](int i){if(i==(int)arcs.size()){Base B(D,r);if(!B.admissible())return;if(!seen.insert(key(D,r)).second)return;auto [m,g]=B.separate();cnt[m]++;if(m)mg=min(mg,g);else{cout<<"OPEN "<<fi<<" D";for(int v:D)cout<<" "<<v;cout<<endl;}return;}auto[a,b]=arcs[i];for(const Rows&v:opts[i]){for(int j=0;j<(int)v.size();j++)D[off[a]+j]|=v[j];rec(i+1);for(int j=0;j<(int)v.size();j++)D[off[a]+j]^=v[j];}};rec(0);
 }}while(next_permutation(types.begin(),types.end()));}for(int i=0;i<5;i++)totals[i]+=cnt[i];minGap=min(minGap,mg);cout<<"TYPE "<<fi<<" counts";for(auto c:cnt)cout<<" "<<c;cout<<" min="<<mg<<endl;}
 cout<<"DONE counts";for(auto c:totals)cout<<" "<<c;cout<<" min="<<minGap<<endl;
}
