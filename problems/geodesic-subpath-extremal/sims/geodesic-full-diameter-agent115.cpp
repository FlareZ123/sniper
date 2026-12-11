// Independent full-diameter profile exclusion for P15. C++17.
// Root path arms use total length at most actual diameter D.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std; using L=long long; using I=__int128_t;
L add(L a,L b){I c=I(a)+b;assert(c>=0&&c<=INT64_MAX);return c;} L mul(L a,L b){I c=I(a)*b;assert(c>=0&&c<=INT64_MAX);return c;}
L C2(int a){return L(a)*(a-1)/2;} L B(int a){return L(a)*a/4;}
L score(int n){if(n<=10){int k[]={0,1,3,6,12,20,33,49,74,105,151};assert(n>=1);return k[n];}vector<int>w;if(n%3==0){w={1,2};w.insert(w.end(),(n-6)/3,3);w.insert(w.end(),{2,1});}if(n%3==1){w={1,2,2};w.insert(w.end(),(n-10)/3,3);w.insert(w.end(),{2,2,1});}if(n%3==2){w={1,2};w.insert(w.end(),(n-8)/3,3);w.insert(w.end(),{2,2,1});}L ans=n;for(int a=0;a<(int)w.size();a++){ans+=C2(w[a])*((a?w[a-1]:0)+(a+1<(int)w.size()?w[a+1]:0));L p=w[a];for(int b=a+1;b<(int)w.size();b++){p*=w[b];ans+=p;}}return ans;}
// DP on residual mass, number of B, linear, unused, and C2-anchor factors.
L memo[40][21][21][21][2];
L prod(int m,int b,int l,int u,int a){if(m<0||m<2*(b+a)+l+u)return 0;if(b+l+a==0)return (u||m==0)?1:0;L &z=memo[m][b][l][u][a];if(z>=0)return z;z=0;int t=b?0:l?1:2;int low=t==1?1:2;for(int w=low;w<=m;w++){L p=t==0?B(w):t==1?w:C2(w);z=max(z,mul(p,prod(m-w,b-(t==0),l-(t==1),u,a-(t==2))));}return z;}
struct Term{int i,j;array<int,40> f{}; // 0 unused, 1 linear, 2 B, 3 C2
 array<array<array<int,4>,2>,40> rem{};};
L factor(int type,int w){return type==0?1:type==1?w:type==2?B(w):C2(w);}
vector<Term> terms(int Lmax,int d){vector<Term> ts;for(int j=1;j<=Lmax;j++)for(int i=0;i<=j;i++)if(i+j<=d){Term t;t.i=i;t.j=j;for(int k=1;k<=Lmax;k++)t.f[k]=k>j?0:k>i?1:(i==j&&k==1?3:2);for(int k=Lmax;k>=1;k--){t.rem[k-1]=t.rem[k];t.rem[k-1][k%2][t.f[k]]++;}ts.push_back(t);}return ts;}
L uncond(const vector<int>&w,int i,int j,int begin=1){L p=1;for(int k=max(begin,i+1);k<=j;k++)p=mul(p,w[k]);if(i==0||i<begin)return p;if(i<j||begin>1){for(int k=begin;k<=i;k++)p=mul(p,B(w[k]));return p;}L q=-1;for(int a=begin;a<=i;a++){L v=C2(w[a]);for(int k=begin;k<=i;k++)if(k!=a)v=mul(v,B(w[k]));if(q<0||v<q)q=v;}return mul(p,q);}
struct Triple{int e,x,m;};
map<pair<int,int>,vector<Triple>> triplecache;
L combosBound(int n,int k,L cap){if(k>n)return 0;k=min(k,n-k);I a=1;for(int j=1;j<=k;j++){a=a*(n-j+1)/j;if(a>cap)return cap+1;}return L(a);}
const vector<Triple>& triples(int a,int b){auto key=make_pair(a,b);auto it=triplecache.find(key);if(it!=triplecache.end())return it->second;vector<Triple>out;
 if(a<=8&&combosBound((1<<a)+b-2,b,200000)<=200000){vector<int>cols(b);vector<set<pair<int,int>>> seen(a*b+1);function<void(int,int)> rec=[&](int j,int lo){if(j==b){int E=0,X=0,M=0;for(int c:cols){int k=__builtin_popcount(unsigned(c));E+=k;X+=k*(a-k);}for(int i=0;i<a;i++)for(int k=i+1;k<a;k++){int u=0,v=0;for(int c:cols){bool x=c>>i&1,y=c>>k&1;u+=x&&!y;v+=y&&!x;}M+=u*v;}seen[E].insert({X,M});return;}for(int c=lo;c<(1<<a);c++){cols[j]=c;rec(j+1,c);}};rec(0,1);for(int E=b;E<=a*b;E++){int hi=-1;for(auto p=seen[E].rbegin();p!=seen[E].rend();p++)if(p->second>hi){hi=p->second;out.push_back({E,p->first,p->second});}}}
 else{for(int E=b;E<=a*b;E++){int k=E/b,t=E%b;int X=(b-t)*k*(a-k)+t*(k+1)*(a-k-1);out.push_back({E,X,int(min(C2(a)*B(b),C2(b)*B(a)))});}}
 assert(!out.empty());return triplecache.emplace(key,move(out)).first->second;}
// A literal prefix has unordered root-geodesic counts by endpoint layer.
struct Prefix {int depth;vector<L> f;};
map<vector<int>,vector<Prefix>> prefixcache;
const vector<Prefix>& prefixes(const vector<int>&w,int depth){vector<int>key(w.begin(),w.begin()+depth+1);auto it=prefixcache.find(key);if(it!=prefixcache.end())return it->second;int n=accumulate(key.begin(),key.end(),0);assert(n<40);vector<int>start(depth+2),dep(n);for(int j=0;j<=depth;j++){start[j+1]=start[j]+w[j];for(int k=start[j];k<start[j+1];k++)dep[k]=j;}vector<uint64_t>adj(n);vector<L>p(n);p[0]=1;vector<Prefix>out;set<vector<L>>distinct;
 function<void(int)>layer=[&](int j){if(j>depth){vector<L>f((depth+1)*(depth+2)/2);auto idx=[](int a,int b){return b*(b+1)/2+a;};f[0]=1;for(int u=1;u<n;u++){f[idx(0,dep[u])]+=p[u];vector<int>d(n,-1),que{u};d[u]=0;for(size_t k=0;k<que.size();k++){int x=que[k];for(uint64_t a=adj[x];a;a&=a-1){int y=__builtin_ctzll(a);if(d[y]<0){d[y]=d[x]+1;que.push_back(y);}}}for(int v=u+1;v<n;v++)if(d[v]==dep[u]+dep[v])f[idx(dep[u],dep[v])]+=p[u]*p[v];}distinct.insert(move(f));return;}
  int a=w[j-1],b=w[j];assert(a<32);function<void(int,int)>col=[&](int t,int lo){if(t==b){layer(j+1);return;}int v=start[j]+t;for(int c=lo;c<(1<<a);c++){p[v]=0;for(int k=0;k<a;k++)if(c>>k&1){int u=start[j-1]+k;adj[u]|=1ull<<v;adj[v]|=1ull<<u;p[v]+=p[u];}col(t+1,c);for(int k=0;k<a;k++)if(c>>k&1){int u=start[j-1]+k;adj[u]&=~(1ull<<v);adj[v]&=~(1ull<<u);}}};col(0,1);};layer(1);
 // Pareto dominance is safe for every subsequent nonnegative coefficient vector.
 for(auto&f:distinct){bool dom=false;for(auto&z:out){bool ok=true;for(size_t k=0;k<f.size();k++)if(z.f[k]<f[k]){ok=false;break;}if(ok){dom=true;break;}}if(dom)continue;out.erase(remove_if(out.begin(),out.end(),[&](const Prefix&z){for(size_t k=0;k<f.size();k++)if(f[k]<z.f[k])return false;return true;}),out.end());out.push_back({depth,f});}return prefixcache.emplace(move(key),move(out)).first->second;}
struct Profile{vector<int>w,m,lo;array<array<int,2>,40>ball{};};
int corrD;
bool propagate(Profile&a,Profile&b){int D=corrD;vector<int>c(D+1,1);for(int i=0;i<=D;i++){int col=i%2;int cap=a.ball[D+(a.w.size()==size_t(D+2))][col]; // all vertices of this color
 c[i]=max({a.lo[i],b.lo[D-i],a.ball[i][col]+b.ball[D-i][(D-i)%2]-cap});if(c[i]>min(a.w[i],b.w[D-i]))return false;}
 bool change=true;while(change){change=false;for(int i=D-1;i>=0;i--){int z=max(1,a.w[i]-a.m[i]/c[i+1]);if(z>c[i]){c[i]=z;change=true;}if(c[i]>min(a.w[i],b.w[D-i]))return false;}for(int i=1;i<=D;i++){int j=D-i;int z=max(1,b.w[j]-b.m[j]/c[i-1]);if(z>c[i]){c[i]=z;change=true;}if(c[i]>min(a.w[i],b.w[D-i]))return false;}}
 for(int i=0;i<=D;i++){a.lo[i]=c[i];b.lo[D-i]=c[i];}for(int i=0;i<D;i++)if(c[i]==a.w[i]&&c[i]==b.w[D-i]&&c[i+1]==a.w[i+1]&&c[i+1]==b.w[D-i-1])a.m[i]=b.m[D-i-1]=min(a.m[i],b.m[D-i-1]);return true;}
L globalcap(const Profile&a,int n){auto&w=a.w;int Lmax=w.size()-1,D=corrD;vector<int>cuts;bool all=true;for(int i=0;i<Lmax;i++){if(i>D||a.lo[i]<w[i])all=false;if(all&&a.m[i]==0)cuts.push_back(i);}if(cuts.empty())return INT64_MAX;vector<int>block(Lmax+1);int b=0;for(int i=0;i<=Lmax;i++){block[i]=b;if(find(cuts.begin(),cuts.end(),i)!=cuts.end())b++;}L ans=0;for(int i=0;i<=Lmax;i++){L p=w[i];for(int j=i+1;j<=Lmax;j++){p*=w[j];if(block[i]!=block[j])ans+=p;}}for(int i=0;i<=Lmax;){int j=i;while(j<Lmax&&block[j+1]==block[i])j++;if(i==j){ans+=w[i]+C2(w[i])*((i?w[i-1]:0)+(i<Lmax?w[i+1]:0));}else{int in=accumulate(w.begin()+i,w.begin()+j+1,0),out=(i?w[i-1]:0)+(j<Lmax?w[j+1]:0);if(in+out==n)return INT64_MAX;ans+=score(in+out)-L(in)*out-C2(out)-out;}i=j+1;}return ans;}
// For fixed (possibly empty) prefix, count remaining arm choices anchored at a
// transition strictly beyond the prefix. The local E/X/M replaces precisely two
// layers. The prefix's unordered arms fix the remaining orientation by matchings.
L remaining(const vector<int>&w,int i,int j,int first,int t,const Triple&z){if(j<=t)return uncond(w,i,j,first);assert(t>=first);L p=1;for(int k=first;k<=j;k++)if(k!=t&&k!=t+1)p=mul(p,k<=i?B(w[k]):w[k]);if(i<t)p=mul(p,z.e);else if(i==t)p=mul(p,z.x);else p=mul(p,z.m);return min(p,uncond(w,i,j,first));}
struct Search{int n,r,s,d,D,Lmax;L K,gap;vector<int>w;vector<Term>ts;vector<Profile>good;long long nodes=0,leaves=0,transfail=0,prefixfail=0,cutfail=0;Search(int n0,int r0,int d0,int L0):n(n0),r(r0),s(n-r),d(d0),D(d),Lmax(L0),K(score(n)),gap(K-score(n-1)),w(Lmax+1,1),ts(terms(Lmax,d)){}
 L cap(int t,int x,int y,const vector<L>&p){L J=1;for(size_t h=0;h<ts.size();h++){auto&z=ts[h];if(!p[h])continue;auto a=z.rem[t][0],b=z.rem[t][1];L q=prod(x,a[2],a[1],a[0],a[3]);if(!q)continue;L v=prod(y,b[2],b[1],b[0],b[3]);J=add(J,mul(p[h],mul(q,v)));}return J;}
 void leaf(){leaves++;L J=1;for(auto&t:ts)J+=uncond(w,t.i,t.j);if(J<gap)return;Profile a;a.w=w;a.m.assign(Lmax,0);a.lo.assign(D+1,1);for(int i=0;i<=Lmax;i++){if(i)a.ball[i]=a.ball[i-1];a.ball[i][i%2]+=w[i];}for(int t=1;t<Lmax;t++){int A=w[t],B0=w[t+1];if(A==1)continue;int m=-1;for(auto z:triples(A,B0)){L c=1;for(auto&u:ts)c+=remaining(w,u.i,u.j,1,t,z);if(c>=gap)m=max(m,A*B0-z.e);}if(m<0){transfail++;return;}a.m[t]=m;}
 // Enumerate a manageable literal prefix; use it for the total root cap AND
 // all transition deficits after the prefix (including doubled transitions).
 int depth=1;L combos=1;for(int j=2;j<=min(6,Lmax);j++){if(w[j-1]>8)break;L c=combosBound((1<<w[j-1])+w[j]-2,w[j],50000);if(c>50000/combos)break;combos*=c;depth=j;}
 if(depth>=2){auto&pre=prefixes(w,depth);auto idx=[](int i,int j){return j*(j+1)/2+i;};vector<const Prefix*> live;for(auto&f:pre){L c=1;for(auto&u:ts)c+=f.f[idx(min(u.i,depth),min(u.j,depth))]*uncond(w,u.i,u.j,depth+1);if(c>=gap)live.push_back(&f);}if(live.empty()){prefixfail++;return;}
  for(int t=depth+1;t<Lmax;t++)if(a.m[t]>0){int A=w[t],B0=w[t+1],m=-1;for(auto z:triples(A,B0)){if(A*B0-z.e>a.m[t])continue;bool ok=false;vector<L>coef((depth+1)*(depth+2)/2);for(auto&u:ts)coef[idx(min(u.i,depth),min(u.j,depth))]+=remaining(w,u.i,u.j,depth+1,t,z);for(auto*f:live){L c=1;for(size_t j=0;j<coef.size();j++)c+=coef[j]*f->f[j];if(c>=gap){ok=true;break;}}if(ok)m=max(m,A*B0-z.e);}if(m<0){prefixfail++;return;}a.m[t]=m;}}
 for(int i=D-1;i>=0;i--)a.lo[i]=max(1,w[i]-a.m[i]/a.lo[i+1]);if(globalcap(a,n)<K){cutfail++;return;}good.push_back(move(a));}
 void rec(int t,int x,int y,vector<L>&p){nodes++;if(cap(t,x,y,p)<gap)return;if(t==Lmax){if(x==0&&y==0)leaf();return;}int i=t+1,par=i%2,left=par?y:x,slots=(Lmax-i)/2;for(int a=1;a<=left-slots;a++){w[i]=a;vector<L>q(p.size());for(size_t h=0;h<p.size();h++)q[h]=mul(p[h],factor(ts[h].f[i],a));rec(i,x-(par?0:a),y-(par?a:0),q);}}
 void run(){int x=r-1,y=s;if(x<Lmax/2||y<(Lmax+1)/2)return;vector<L>p(ts.size(),1);rec(0,x,y,p);}
};
int main(int argc,char**argv){if(argc<4){cerr<<"fulldiam115 n r D\n";return 2;}int n=atoi(argv[1]),r=atoi(argv[2]),D=atoi(argv[3]),s=n-r;assert(n<=39&&r>=1&&r<n&&D<n&&D>=1);for(auto&a:memo)for(auto&b:a)for(auto&c:b)for(auto&u:c)for(auto&v:u)v=-1;corrD=D;Search A(n,r,D,D),B0(n,s,D,D);A.run();if(D%2&&r!=s&&!A.good.empty())B0.run();auto&p=A.good;auto&q=(D%2&&r!=s)?B0.good:A.good;cerr<<"PROFILES "<<n<<" "<<r<<" "<<D<<" "<<p.size()<<","<<q.size()<<" nodes "<<A.nodes+B0.nodes<<" leaves "<<A.leaves+B0.leaves<<" tf "<<A.transfail+B0.transfail<<" pf "<<A.prefixfail+B0.prefixfail<<" cf "<<A.cutfail+B0.cutfail<<"\n";long long pairs=0;for(size_t i=0;i<p.size();i++)for(size_t j=(&p==&q?i:0);j<q.size();j++){auto&a=p[i],&b=q[j];bool ok=true;for(int k=0;k<D;k++){auto x=a.ball[k],y=b.ball[D-1-k];if(x[0]+y[D%2]>r||x[1]+y[1-D%2]>s){ok=false;break;}}if(!ok)continue;pairs++;Profile x=a,y=b;if(!propagate(x,y))continue;if(globalcap(x,n)<score(n)||globalcap(y,n)<score(n))continue;cout<<"OPEN "<<n<<" "<<r<<" "<<D<<" pairs "<<pairs<<"\n";for(int k:x.w)cout<<k<<",";cout<<"\n";for(int k:y.w)cout<<k<<",";cout<<"\n";return 1;}cout<<"PASS "<<n<<" "<<r<<" "<<D<<" profiles "<<p.size()<<","<<q.size()<<" pairs "<<pairs<<"\n";}
