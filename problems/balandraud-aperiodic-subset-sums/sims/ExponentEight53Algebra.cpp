// Exact projected multiplicity and leading-subproduct span enumeration for d<=3.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <unordered_map>
#include <map>
using namespace std;
using U=uint64_t;
int F(int m){return (m+1)*(m+1)/4+1;}
int cap(int m,int M,int q){int a=-1;for(int k=0;k<m;++k)if(F(k)<M&&q*F(k)<F(m))a=k;return a;}
struct Poly {
 int a,r,d,M,top,N;array<int,3> ord{},str{};vector<vector<int>> mon;vector<int> idx,deg;
 vector<vector<array<vector<pair<U,int>>,3>>> move; // degree, k=1 or 2, variable -> (mask, shift)
 vector<U> basisone;array<int,8> maxpow{};vector<uint8_t> good;vector<int> stride;
 unordered_map<int,int> cache;
 Poly(int A,int R,int D):a(A),r(R),d(D),M(1<<(a+r+d)),top(4*a+2*r+d),N((1<<d)-1){
  for(int j=0,s=1;j<d;++j){ord[j]=j<a?8:j<r?4:2;str[j]=s;s*=ord[j];}
  mon.resize(top+1);idx.resize(M);deg.resize(M);
  for(int x=0;x<M;++x){int k=0;for(int j=0;j<d;++j)k+=x/str[j]%ord[j];deg[x]=k;idx[x]=mon[k].size();mon[k].push_back(x);}
  for(auto &v:mon)assert(v.size()<=64);
  move.resize(top+1,vector<array<vector<pair<U,int>>,3>>(2));
  for(int k=0;k<=top;++k)for(int e=1;e<=2;++e)if(k+e<=top)for(int j=0;j<d;++j){map<int,U> mm;for(int i=0;i<(int)mon[k].size();++i){int x=mon[k][i];if(x/str[j]%ord[j]+e<ord[j])mm[idx[x+e*str[j]]-i]|=U(1)<<i;}for(auto [sh,ms]:mm)move[k][e-1][j].push_back({ms,sh});}
  for(int l=1;l<=N;++l)maxpow[l]=(l&((1<<a)-1))?7:(l&((1<<r)-1))?3:1;
  stride.resize(N+1);int z=1;for(int l=1;l<=N;++l){stride[l]=z;z*=11;}good.assign(z,0); // at most 11^7
  topdfs(1,0,1,0);
  const int order[]={0,1,8,2,3,9,4,5,10,6,7};
  // 0..7: all powers 0..k; 8,9,10: even powers 0..2,4,6.
  for(int l=1;l<=N;++l){int s=stride[l];for(int b=0;b<z;b+=11*s)for(int i=0;i<s;++i){int p=b+i;for(int q:order){if(!q)continue;int par=q<=7?q-1:q==8?0:q-1;good[p+q*s]|=good[p+par*s];if(q==2||q==4||q==6)good[p+q*s]|=good[p+(7+q/2)*s];}}}
 }
 U mul(U x,int k,int l,int e=1)const{U y=0;if(!x||k+e>top)return y;for(int j=0;j<d;++j)if(l>>j&1)for(auto [mask,s]:move[k][e-1][j])y^=s>=0?(x&mask)<<s:(x&mask)>>-s;return y;}
 void topdfs(int l,int k,U x,int key){if(!x)return;if(l>N){if(k==top)good[key]=1;return;}for(int p=0;p<=maxpow[l]&&k+p<=top&&x;++p){int state=p&&p%2==0?7+p/2:p;topdfs(l+1,k+p,x,key+state*stride[l]);x=mul(x,k+p,l);}}
 int state(int n,int z,int l)const{int mp=maxpow[l];if(n)return min(mp,n+2*z);int e=min(mp/2,z);return e?7+e:0;}
 int key(const array<int,8>& n,const array<int,8>& z)const{int k=0;for(int l=1;l<=N;++l)k+=state(n[l],z[l],l)*stride[l];return k;}
 int dim(int key){if(good[key])return M;auto it=cache.find(key);if(it!=cache.end())return it->second;
  array<array<U,64>,22> bas{};bas[0][0]=1;int dim=1;
  auto ins=[&](int k,U v){while(v){int j=__builtin_ctzll(v);if(!bas[k][j]){bas[k][j]=v;++dim;return;}v^=bas[k][j];}};
  int t=key;for(int l=1;l<=N;++l){int s=t%11;t/=11;int e=s>=8?2:1,rep=s>=8?s-7:s;for(int i=0;i<rep;++i)for(int k=top-e;k>=0;--k)for(int j=0;j<(int)mon[k].size();++j)if(bas[k][j])ins(k+e,mul(bas[k][j],k,l,e));}
  cache[key]=dim;return dim;
 }
};
struct Row {int m,z,P2,P8;};
struct Test {
 Poly &p;Row row;int m,z,P2,P8,n,target;vector<int> caps;array<int,8> ns{},zs{};array<int,8> kernel{};long long np=0,zp=0,bad=0;int prim,high;bool hom;
 Test(Poly &p,Row row):p(p),row(row),m(row.m),z(row.z),P2(row.P2),P8(row.P8),n(m-z),target(min(p.M,F(m))),prim((1<<p.a)-1),high((1<<p.r)-1),hom(p.a==p.d){for(int h=0;h<p.d;++h)caps.push_back(cap(m,1<<(p.a+p.r+h),1<<(p.d-h)));}
 void report(){++bad;if(true){printf("BAD %d %d %d %d %d %d %d :",p.a,p.r,p.d,m,z,P2,P8);for(int l=1;l<=p.N;++l)printf(" %d",ns[l]);printf(" ;");for(int l=1;l<=prim;++l)printf(" %d",zs[l]);printf(" dim=%d target=%d\n",p.dim(p.key(ns,zs)),target);}}
 void zdfs(int l,int rem){++zp;if(p.dim(p.key(ns,zs))>=target)return;if(l>prim){if(!rem)report();return;}if(l==prim){if(rem<=1<<p.r){zs[l]=rem;if(p.dim(p.key(ns,zs))<target)report();zs[l]=0;}return;}for(int v=0;v<=min(rem,1<<p.r);++v){zs[l]=v;zdfs(l+1,rem-v);}zs[l]=0;}
 void ndfs(int l,int rem,int rem2,int rem8){if(l>p.N){if(rem||rem2||rem8)return;++np;zdfs(1,z);return;}
  int mx=min(rem,caps[1]-z);if(l&high)mx=min(mx,rem2);if(l&prim)mx=min(mx,rem8);if(hom){if(l>1)mx=min(mx,ns[1]);if(l>2)mx=min(mx,ns[2]);if(l>4)mx=min(mx,ns[4]);}
  // Every nonzero binary character defines a hyperplane. Remaining vectors
  // inside it must fit the cap, and those outside provide a further lower bound.
  for(int v=1;v<=p.N;++v)if(!__builtin_parity((unsigned)(v&l)))mx=min(mx,caps[p.d-1]-z-kernel[v]);
  for(int x=0;x<=mx;++x){int R=rem-x,R2=rem2-((l&high)?x:0),R8=rem8-((l&prim)?x:0);if(R8<0||R2<R8||R<R2)continue;
   int ct[3]={};for(int u=l+1;u<=p.N;++u)++ct[(u&prim)?2:(u&high)?1:0];int c=caps[1]-z;
   if(R-R2>ct[0]*c||R2-R8>ct[1]*c||R8>ct[2]*c)continue;
   ns[l]=x;for(int v=1;v<=p.N;++v)if(!__builtin_parity((unsigned)(v&l)))kernel[v]+=x;
   bool ok=true;for(int v=1;v<=p.N;++v){int outside=0;for(int u=l+1;u<=p.N;++u)outside+=__builtin_parity((unsigned)(v&u));if(R>caps[p.d-1]-z-kernel[v]+outside*c){ok=false;break;}}
   if(ok)ndfs(l+1,R,R2,R8);for(int v=1;v<=p.N;++v)if(!__builtin_parity((unsigned)(v&l)))kernel[v]-=x;
  }ns[l]=0;
 }
 void run(){ndfs(1,n,P2,P8);printf("row %d %d %d %d %d %d %d: n=%lld z=%lld bad=%lld\n",p.a,p.r,p.d,m,z,P2,P8,np,zp,bad);fflush(stdout);}
};
int main(){map<array<int,3>,vector<Row>> rows;int m,a,r,d,z,P2,P8;while(scanf("%d%d%d%d%d%d%d",&m,&a,&r,&d,&z,&P2,&P8)==7)if(d<=3)rows[{a,r,d}].push_back({m,z,P2,P8});long long np=0,zp=0,bad=0;for(auto &[ar,rs]:rows){Poly p(ar[0],ar[1],ar[2]);for(auto row:rs){Test t(p,row);t.run();np+=t.np;zp+=t.zp;bad+=t.bad;}fprintf(stderr,"family %d %d %d: cache %zu total bad=%lld\n",ar[0],ar[1],ar[2],p.cache.size(),bad);}printf("TOTAL n=%lld z=%lld bad=%lld\n",np,zp,bad);return 0;}
