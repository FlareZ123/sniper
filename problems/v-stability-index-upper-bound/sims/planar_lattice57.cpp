// Enumerate high-affine-rank slack lattices, not all mixed pairs.
#include <array>
#include <algorithm>
#include <numeric>
#include <iostream>
#include <cstdint>
#include <vector>
#include <set>
#include <unordered_set>
#include <limits>
using namespace std;
constexpr int MAXN=20;
using R=array<int,MAXN>;using I=uint64_t;
int mod(int x,int p){int z=x%p;return z<0?z+p:z;}
vector<R> options(int n,int E,int i){vector<R> out;R a{};a[i]=1;auto dfs=[&](auto&&self,int j,int k)->void{if(j==n){if(!k)out.push_back(a);return;}if(j==i){self(self,j+1,k);return;}for(int t=0;t<=k;t++){a[j]=-t;self(self,j+1,k-t);}a[j]=0;};dfs(dfs,0,E);return out;}
struct Group{vector<I> elems{0};unordered_set<I> keys{0};};
struct Scan {
 int n,E,p,d,limit;vector<I> powd;vector<vector<R>> opts;R a{},b{},c{};vector<array<int,3>> triples;int lambda;
 uint64_t canonical=0,independent=0,possible=0,groups=0,completions=0,rootsTested=0,pairsTested=0;
 set<vector<I>> seen;set<pair<R,R>> survivors;
 Scan(int n,int E,int p,int d):n(n),E(E),p(p),d(d),limit(d*d/p){if(d%p||n>MAXN)abort();powd={1};for(int i=1;i<=n;i++){if(powd.back()>numeric_limits<I>::max()/d)abort();powd.push_back(powd.back()*d);}for(int i=0;i<n;i++)opts.push_back(options(n,E,i));}
 I code(const R&r){I ans=0;for(int j=0;j<n;j++)ans+=I(mod(r[j],d))*powd[j];return ans;}
 R decode(I x){R r{};for(int j=0;j<n;j++)r[j]=x/powd[j]%d;return r;}
 I add(I x,I y){I ans=0;for(int j=0;j<n;j++){int z=x%d+y%d;ans+=I(z>=d?z-d:z)*powd[j];x/=d;y/=d;}return ans;}
 bool extend(Group&G,I y,int lim){if(G.keys.count(y))return true;int ord=1;I z=y;while(!G.keys.count(z)){ord++;if((int)G.elems.size()*ord>lim)return false;z=add(z,y);}int old=G.elems.size();if(lim%(old*ord))return false;z=y;G.keys.reserve(old*ord*2);G.elems.reserve(old*ord);for(int k=1;k<ord;k++){for(int i=0;i<old;i++){I x=add(G.elems[i],z);G.keys.insert(x);G.elems.push_back(x);}z=add(z,y);}return true;}
 R diff(const R&r){R x{};for(int j=0;j<n;j++)x[j]=r[j]-a[j];return x;}
 bool line(const R&r){for(int l=0;l<p;l++){bool ok=true;for(int j=0;j<n;j++)if(mod(r[j]-a[j]-l*(b[j]-a[j]),p)){ok=false;break;}if(ok)return true;}return false;}
 bool dep(const R&u,const R&v){int gu=d,gv=d;for(int j=0;j<n;j++){gu=gcd(gu,u[j]);gv=gcd(gv,v[j]);}if((d/gu)%p||(d/gv)%p)return false;int i=0;while(i<n&&mod(u[i]/gu,p)==0)i++;if(i==n)abort();int x=mod(u[i]/gu,p),y=mod(v[i]/gv,p);if(!y)return false;for(int j=0;j<n;j++)if(mod(x*(v[j]/gv)-y*(u[j]/gu),p))return false;return true;}
 int sizeG(const R&u,const R&v){int a=0,b=0;for(int i=0;i<n;i++){a=gcd(a,u[i]);a=gcd(a,v[i]);for(int j=i+1;j<n;j++)b=gcd(b,u[i]*v[j]-u[j]*v[i]);}if(!a||!b)abort();return d*d/(gcd(d,a)*gcd(d,b/a));}
 void record(const R&u,const R&v){vector<pair<int,int>> A,B;for(int j=0;j<n;j++){A.push_back({u[j],v[j]});B.push_back({v[j],u[j]});}sort(A.begin(),A.end());sort(B.begin(),B.end());if(B<A)A=B;R x{},y{};for(int j=0;j<n;j++){x[j]=A[j].first;y[j]=A[j].second;}if(survivors.insert({x,y}).second){cout<<n<<" "<<d;for(int j=0;j<n;j++)cout<<" "<<x[j];for(int j=0;j<n;j++)cout<<" "<<y[j];cout<<"\n"<<flush;}}
 void inspect(Group&G,const vector<I>&gens){completions++;vector<I> sig=G.elems;sort(sig.begin(),sig.end());if(!seen.insert(sig).second)return;groups++;int J=limit/(int)G.elems.size();vector<R> V;vector<vector<int>> roots(d);for(int x=0;x<d;x++)roots[J*x%d].push_back(x);
  for(I h:G.elems){R r=decode(h),u{};auto rec=[&](auto&&self,int j,int rem)->void{if(j==n){if(!rem)V.push_back(u);return;}for(int x:roots[r[j]]){if(x>rem)break;u[j]=x;self(self,j+1,rem-x);}};rec(rec,0,d);}
  rootsTested+=V.size();
  for(int i=0;i<(int)V.size();i++)for(int j=i+1;j<(int)V.size();j++){
   auto&u=V[i];auto&v=V[j];bool active=true;for(int k=0;k<n;k++)if(!u[k]&&!v[k]){active=false;break;}if(!active||!dep(u,v))continue;pairsTested++;
   int sz=sizeG(u,v);if(sz>limit||sz%(int)G.elems.size())continue;
   if(J==1){if(sz!=(int)G.elems.size())abort();record(u,v);continue;}
   Group H;if(!extend(H,code(u),limit)||!extend(H,code(v),limit))abort();if((int)H.elems.size()!=sz)abort();bool ok=true;for(I x:gens)if(!H.keys.count(x)){ok=false;break;}if(ok)record(u,v);
  }
 }
 struct Candidate{I h;bool outside;};
 void complete(const vector<vector<Candidate>>&C,int i,Group&G,bool outside,vector<I>&gens){if(i==n){if(outside)inspect(G,gens);return;}for(auto [h,ext]:C[i]){Group H=G;if(!extend(H,h,limit))continue;gens.push_back(h);complete(C,i+1,H,outside||ext,gens);gens.pop_back();}}
 void check(){canonical++;R B=diff(b),C=diff(c);int x=-1,y=-1,M=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){int t=B[i]*C[j]-B[j]*C[i];if(t&&(!M||abs(t)<abs(M))){M=t;x=i;y=j;}}if(!M)return;independent++;
  R X{},Y{};for(int j=0;j<n;j++){X[j]=B[j]*C[y]-B[y]*C[j];Y[j]=B[x]*C[j]-B[j]*C[x];}
  vector<vector<Candidate>> cand(n);bool outside=false;
  for(int i=3;i<n;i++){for(auto&r:opts[i]){if(!line(r))continue;int g=0,rx=r[x]-a[x],ry=r[y]-a[y];bool ok=true;for(int j=0;j<n;j++)if(j!=x&&j!=y){int t=M*(r[j]-a[j])-X[j]*rx-Y[j]*ry;if(t%(p*d)){ok=false;break;}g=gcd(g,t);}if(!ok)continue;
   if(g){for(int j=0;j<n&&ok;j++)for(int k=j+1;k<n&&ok;k++)for(int l=k+1;l<n;l++){int t=(B[j]*C[k]-B[k]*C[j])*(r[l]-a[l])-(B[j]*C[l]-B[l]*C[j])*(r[k]-a[k])+(B[k]*C[l]-B[l]*C[k])*(r[j]-a[j]);if(t%(p*d)){ok=false;break;}}}if(ok){cand[i].push_back({code(diff(r)),g!=0});outside|=g!=0;}}
   if(cand[i].empty())return;
  }
  if(!outside)return;possible++;
  Group G;I bcode=code(B),ccode=code(C);if(!extend(G,bcode,limit)||!extend(G,ccode,limit))return;vector<I> gens={bcode,ccode};complete(cand,3,G,false,gens);
 }
 void anonymous(int j,int start,int l0,int l1,int l2){if(j==n){if(!l0&&!l1&&!l2)check();return;}if(l0+l1<n-j)return;for(int idx=start;idx<(int)triples.size();idx++){auto [x,y,z]=triples[idx];if(x>l0)break;if(y>l1||z>l2||l0+l1-x-y<n-j-1)continue;a[j]=-x;b[j]=-y;c[j]=-z;anonymous(j+1,idx,l0-x,l1-y,l2-z);}}
 void run(){a[0]=b[1]=c[2]=1;for(lambda=0;lambda<p;lambda++){triples.clear();for(int x=0;x<=E;x++)for(int y=0;y<=E;y++)for(int z=0;z<=E;z++)if((mod(x,p)||mod(y,p))&&!mod(z-x-lambda*(y-x),p))triples.push_back({x,y,z});for(int a1=0;a1<=E;a1++)for(int a2=0;a2<=E-a1;a2++)for(int b0=0;b0<=E;b0++)for(int b2=0;b2<=E-b0;b2++){if(!mod(a2,p)&&!mod(b2,p))continue;for(int c0=0;c0<=E;c0++)for(int c1=0;c1<=E-c0;c1++){a[1]=-a1;a[2]=-a2;b[0]=-b0;b[2]=-b2;c[0]=-c0;c[1]=-c1;bool ok=true;for(int j=0;j<3;j++)if(mod(c[j]-a[j]-lambda*(b[j]-a[j]),p)){ok=false;break;}if(ok)anonymous(3,0,E-a1-a2,E-b0-b2,E-c0-c1);}}}
 cerr<<"n="<<n<<" E="<<E<<" p="<<p<<" d="<<d<<" triples="<<canonical<<" possible="<<possible<<" completions="<<completions<<" groups="<<groups<<" roots="<<rootsTested<<" pairs="<<pairsTested<<" survivors="<<survivors.size()<<"\n"<<flush;}
};
int main(int argc,char**argv){if(argc!=4)return 2;int Emax=atoi(argv[1]),lo=atoi(argv[2]),hi=atoi(argv[3]);struct Mat{int E,h;vector<R> rows;};vector<Mat> mats;int n,E,h;while(cin>>n>>E>>h){if(n!=4)abort();Mat a{E,h,vector<R>(n)};for(auto&r:a.rows)for(int j=0;j<n;j++)cin>>r[j];if(E<=Emax)mats.push_back(move(a));}for(int d=lo;d<=hi;d++)for(int p=2;p<=d;p++){if(d%p)continue;bool prime=true;for(int k=2;k*k<=p;k++)if(p%k==0)prime=false;if(!prime)continue;Scan S(4,Emax,p,d);for(auto&M:mats){if(M.h%p)continue;S.a=M.rows[0];Group G;vector<I> gens;bool good=true;for(int i=1;i<4;i++){I x=S.code(S.diff(M.rows[i]));if(!S.extend(G,x,S.limit)){good=false;break;}gens.push_back(x);}if(good)S.inspect(G,gens);}cerr<<"d="<<d<<" p="<<p<<" groups="<<S.groups<<" survivors="<<S.survivors.size()<<"\n"<<flush;}}
