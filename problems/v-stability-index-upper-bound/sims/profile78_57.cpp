// Exact power intervals for specified low defects of two-mixed ideals.
#include <array>
#include <vector>
#include <algorithm>
#include <numeric>
#include <iostream>
#include <set>
#include <map>
#include <unordered_set>
#include <cstdint>
#include <limits>
using namespace std;
constexpr int N=20,INF=1000000000;
int priorDefect=6;
using R=array<int,N>;using I=uint64_t;
int mod(int x,int d){int z=x%d;return z<0?z+d:z;}
struct State{R w;int k;I residue;};
struct Scan{
 int n,d,Emax,Rnum=0;R u{},v{};vector<I> pw;vector<State> H;vector<I> G;map<I,vector<State>> all;
 Scan(int n,int d,const R&u,const R&v,int Emax):n(n),d(d),Emax(Emax),u(u),v(v){pw={1};for(int i=1;i<=n;i++){if(pw.back()>numeric_limits<I>::max()/d)abort();pw.push_back(pw.back()*d);}int gu=d,gv=d;for(int i=0;i<n;i++){gu=gcd(gu,u[i]);gv=gcd(gv,v[i]);}for(int a=0;a<d/gu;a++)for(int b=0;b<d/gv;b++){R w{};for(int j=0;j<n;j++)w[j]=a*u[j]+b*v[j];I r=code(w);all[r].push_back({w,a+b,r});}for(auto&[r,V]:all){G.push_back(r);for(auto&s:V){bool ok=true;for(auto&t:V)if(t.k<s.k&&le(t.w,s.w)){ok=false;break;}if(ok){H.push_back(s);Rnum=max(Rnum,s.k);}}}}
 int sum(const R&x){return accumulate(x.begin(),x.begin()+n,0);}
 bool le(const R&a,const R&b){for(int j=0;j<n;j++)if(a[j]>b[j])return false;return true;}
 I code(const R&r){I a=0;for(int j=0;j<n;j++)a+=I(mod(r[j],d))*pw[j];return a;}
 R decode(I a){R r{};for(int j=0;j<n;j++)r[j]=a/pw[j]%d;return r;}
 I add(I a,I b){I x=0;for(int j=0;j<n;j++){int z=a%d+b%d;x+=I(z>=d?z-d:z)*pw[j];a/=d;b/=d;}return x;}
 I representative(I a){I m=a;for(I g:G)m=min(m,add(a,g));return m;}
 void insert_min(vector<R>&V,const R&a){for(auto&b:V)if(le(b,a))return;V.erase(remove_if(V.begin(),V.end(),[&](const R&b){return le(a,b);}),V.end());V.push_back(a);}
 bool bad(const vector<R>&B,const R&a){for(auto&b:B)if(le(b,a))return true;return false;}
 set<I> classes(int E,int i){set<I>C;R z{};z[i]=-1;auto rec=[&](auto&&self,int j,int k)->void{if(j==n){if(!k)C.insert(representative(code(z)));return;}if(j==i){self(self,j+1,k);return;}for(int t=0;t<=k;t++){z[j]=t;self(self,j+1,k-t);}z[j]=0;};rec(rec,0,E);return C;}
 int maxsum(const vector<R>&B,const R&lo,R hi,int best){if(sum(hi)<=best)return best;for(auto&b:B)if(le(b,hi)){for(int j=0;j<n;j++)if(b[j]>lo[j]){R x=hi;x[j]=b[j]-1;best=maxsum(B,lo,x,best);}return best;}return sum(hi);}
 int endpoint(const vector<R>&B,const R&q){R hi{};for(int j=0;j<n;j++){int bmin=INF;for(auto&b:B){bool ok=true;for(int k=0;k<n;k++)if(k!=j&&b[k]>q[k]){ok=false;break;}if(ok)bmin=min(bmin,b[j]);}if(bmin==INF)return INF;hi[j]=bmin-1;if(hi[j]<q[j])abort();}return maxsum(B,q,hi,sum(q));}
 vector<pair<int,int>> profile(int E){set<I>C=classes(E,0);for(int i=1;i<n&&!C.empty();i++){auto D=classes(E,i);for(auto it=C.begin();it!=C.end();)if(!D.count(*it))it=C.erase(it);else++it;}vector<pair<int,int>> intervals;
 for(I c:C)for(I g:G){R r=decode(add(c,g));int z=sum(r)+1-E;if(z%d)abort();int gamma=z/d-1;if(gamma<0)continue;vector<R>B;vector<vector<R>> req(n);
  for(auto&h:H){R cap{};for(int j=0;j<n;j++){int x=h.w[j]-r[j];cap[j]=(x+d-1)/d;}int gain=h.k-sum(cap);if(gain>gamma)insert_min(B,cap);else if(gain==gamma)for(int j=0;j<n;j++)if(mod(h.w[j]-r[j],d)==1){R x=cap;x[j]=max(0,x[j]-1);insert_min(req[j],x);}}
  bool skip=false;for(auto&V:req){V.erase(remove_if(V.begin(),V.end(),[&](const R&q){return bad(B,q);}),V.end());if(V.empty()){skip=true;break;}}if(skip)continue;sort(req.begin(),req.end(),[](auto&a,auto&b){return a.size()<b.size();});vector<R>A(1);for(auto&V:req){vector<R>next;for(auto&a:A)for(auto&b:V){R x{};for(int j=0;j<n;j++)x[j]=max(a[j],b[j]);if(!bad(B,x))insert_min(next,x);}A=move(next);if(A.empty())break;}
  for(auto&q:A){int a=sum(q)+gamma+1;if(a<1)abort();int b=endpoint(B,q);if(b!=INF)b+=gamma+1;intervals.emplace_back(a,b);}
 }
 sort(intervals.begin(),intervals.end());vector<pair<int,int>> M;for(auto[a,b]:intervals){if(M.empty()||a>M.back().second+1)M.emplace_back(a,b);else M.back().second=max(M.back().second,b);}return M;
 }
 bool run(){cout<<n<<" "<<d;for(int j=0;j<n;j++)cout<<" "<<u[j];for(int j=0;j<n;j++)cout<<" "<<v[j];cout<<" R="<<Rnum;bool found=false;for(int E=0;E<=Emax;E++){auto V=profile(E);if(V.empty())continue;found=true;cout<<" E"<<E<<":";for(auto[a,b]:V)cout<<a<<"-"<<(b==INF?"inf":to_string(b))<<",";if(E<=priorDefect){cout<<" prior\n"<<flush;return true;}for(auto[a,b]:V){if(b<Rnum)continue;if(a<=Rnum&&b==INF){cout<<" PASS\n"<<flush;return true;}cout<<" FAIL\n"<<flush;return false;}}
 cout<<(found?" TRANSIENT":" VACUOUS")<<"\n"<<flush;return !found;}
};
int main(int argc,char**argv){int maxE=argc>=2?atoi(argv[1]):8;if(argc>=3)priorDefect=atoi(argv[2]);int n,d;int fail=0;while(cin>>n>>d){R u{},v{};for(int i=0;i<n;i++)cin>>u[i];for(int i=0;i<n;i++)cin>>v[i];if(d<=7)continue;Scan s(n,d,u,v,maxE);if(!s.run())fail++;}cerr<<"fail="<<fail<<"\n";return !!fail;}
