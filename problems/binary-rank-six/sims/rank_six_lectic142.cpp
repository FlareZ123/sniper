// Independent rank-six closure census: integer cofactors, lectic traversal,
// exact literal catalogue and column-block bijections.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Mask=uint64_t;
constexpr Mask universe=~Mask(1);
Mask b(int x){return Mask(1)<<x;}
int pc(Mask x){return popcount(x);}
int first(Mask x){return countr_zero(x);}
vector<int> members(Mask S){vector<int> v;while(S){v.push_back(first(S));S&=S-1;}return v;}
using Rows=array<int,6>;
using Perm=array<int,64>;
vector<Perm> perms;
array<vector<int>,64> tolowest;
void init(){array<int,6> p{0,1,2,3,4,5};do{Perm q{};for(int x=0;x<64;x++)for(int j=0;j<6;j++)if(x&(1<<j))q[x]|=1<<p[j];int n=perms.size();perms.push_back(q);for(int x=1;x<64;x++)if(q[x]==(1<<pc(x))-1)tolowest[x].push_back(n);}while(next_permutation(p.begin(),p.end()));assert(perms.size()==720);}
// Signed subset DP: appending column j to a permutation prefix adds
// popcount(S>>(j+1)) inversions.
int determinant(const Rows& a,int n){array<int,64> dp{};dp[0]=1;for(int S=0;S<(1<<n)-1;S++){int k=pc(S);if(!dp[S])continue;for(int j=0;j<n;j++)if((a[k]&(1<<j))&&!(S&(1<<j)))dp[S|(1<<j)]+=((pc(S>>(j+1))&1)?-1:1)*dp[S];}return dp[(1<<n)-1];}
int cof(const Rows&A,int i,int j){Rows T{};int k=0;for(int h=0;h<6;h++)if(h!=i){int u=A[h];T[k++]=(u&((1<<j)-1))|((u>>(j+1))<<j);}int v=determinant(T,5);return ((i+j)&1)?-v:v;}
struct Exact{int det=0;array<array<int,6>,64> num{};array<Mask,64> allowed{};};
Exact arithmetic(const Rows&B){Exact e;e.det=determinant(B,6);if(!e.det)return e;assert(abs(e.det)<=14);array<array<int,6>,6> C{};for(int i=0;i<6;i++)for(int j=0;j<6;j++)C[i][j]=cof(B,i,j);
 for(int x=1;x<64;x++){for(int i=0;i<6;i++){int a=0;for(int j=0;j<6;j++)if(x&(1<<j))a+=C[i][j];e.num[x][i]=a;assert(abs(a)<=14);}for(int j=0;j<6;j++){int t=0;for(int i=0;i<6;i++)if(B[i]&(1<<j))t+=e.num[x][i];assert(t==e.det*((x>>j)&1));}
 int vals[64]{};for(int y=1;y<64;y++){int i=first(y);vals[y]=vals[y^(1<<i)]+e.num[x][i];if(vals[y]==0||vals[y]==e.det)e.allowed[x]|=b(y);}}
 for(int x:B)assert(e.allowed[x]==universe);return e;}
Mask lexkey(const Rows&A){Mask s=0;for(int x:A)s|=b(63-x);return s;}
bool orbit_has_smaller(const Rows&A,Mask key,int w){int k=6;for(int x:A)k=min(k,pc(x));if(k!=w)return k<w;for(int x:A)if(pc(x)==w)for(int pi:tolowest[x]){Mask z=0;for(int y:A)z|=b(63-perms[pi][y]);if(z>key)return true;}return false;}
Mask orbitmin(Mask S){Mask m=~Mask(0);for(auto&q:perms){Mask t=0;for(Mask s=S;s;s&=s-1)t|=b(q[first(s)]);m=min(m,t);}return m;}
// Minimum-piece subset DP, independently tests proper disjoint decompositions.
int atom_count(Mask X){array<int,64> cost;cost.fill(1000);cost[0]=0;int a=0;for(int x=1;x<64;x++){int split=1000;for(int s=(x-1)&x;s;s=(s-1)&x)if(X&b(s))split=min(split,1+cost[x^s]);if(X&b(x)){a+=(split==1000);cost[x]=1;}else cost[x]=split;}return a;}
long long choices=0,canon=0,indep=0,eligible=0,visited=0,large=0,exceptions=0,nonlectic=0;
int maxmin=0,maxatom=0;set<Mask> exception_orbits;
Rows B;Exact E;Mask U=0;
Mask closure(Mask Y){Mask X=0;for(int x=1;x<64;x++)if(!(Y&~E.allowed[x]))X|=b(x);return X;}
void lectic(Mask X,Mask Y,int next){int n=pc(X),m=pc(Y);assert(!(X&~U));assert(n<=m&&m>=13);visited++;
 if(n>=13){large++;maxmin=max(maxmin,n);int a=atom_count(X);if(a>12){int c=atom_count(Y);if(c>12){exceptions++;maxatom=max(maxatom,min(a,c));exception_orbits.insert(orbitmin(X));}}}
 Mask possible=0;for(Mask t=U&~X;t;t&=t-1){int x=first(t);if(x>=next&&pc(Y&E.allowed[x])>=max(13,n+1))possible|=b(x);}if(pc(X|possible)<13)return;
 for(Mask t=possible;t;t&=t-1){int x=first(t);Mask Z=Y&E.allowed[x],W=closure(Z);assert((W&X)==X&&(W&b(x)));if((W&~X)&(b(x)-1)){nonlectic++;continue;}if((W&~U)||pc(W)>pc(Z))continue;lectic(W,Z,x+1);}}
void examine(){choices++;int w=pc(B[0]);Mask key=lexkey(B);if(orbit_has_smaller(B,key,w))return;canon++;
 if(canon%10000==0)cerr<<"BASIS "<<canon<<" independent "<<indep<<" eligible "<<eligible<<" visited "<<visited<<" large "<<large<<" exceptions "<<exception_orbits.size()<<"\n";
 E=arithmetic(B);if(!E.det)return;indep++;U=0;for(int x:B)U|=b(x);
 for(int x=1;x<64;x++)if(!(U&b(x))){bool yes=true;for(int i=0;i<6;i++)if(E.num[x][i]&&B[i]>=x)yes=false;if(!yes)continue;
 for(int i=0;i<6&&yes;i++)if(E.num[x][i]){Rows A=B;A[i]=x;if(orbit_has_smaller(A,key,w))yes=false;}if(yes)U|=b(x);}
 if(pc(U)<13)return;eligible++;Mask X=closure(universe);assert(pc(X)==6);if(X&~U)return;lectic(X,universe,1);}
void choose(int i,int next,int w){if(i==6){examine();return;}for(int x=next;x<=63-(5-i);x++)if(pc(x)>=w){B[i]=x;choose(i+1,x+1,w);}}
using Mat=vector<Mask>;
Mat transpose(const Mat&A,int ncols){Mat T(ncols);for(int i=0;i<(int)A.size();i++)for(int j:members(A[i])){assert(j<ncols);T[j]|=b(i);}return T;}
Mat reconstruct(Mask X){vector<int> xs=members(X);Rows D{};bool found=false;function<void(int,int)> rec=[&](int i,int s){if(found)return;if(i==6){found=determinant(D,6)!=0;return;}for(int j=s;j<=(int)xs.size()-(6-i)&&!found;j++){D[i]=xs[j];rec(i+1,j+1);}};rec(0,0);assert(found);Exact ex=arithmetic(D);Mask Y=universe;for(int x:xs)Y&=ex.allowed[x];Mat cols;for(int y:members(Y)){Mask c=0;for(int i=0;i<(int)xs.size();i++){int v=0;for(int j:members(y))v+=ex.num[xs[i]][j];assert(v==0||v==ex.det);if(v==ex.det)c|=b(i);}assert(c);cols.push_back(c);}return transpose(cols,xs.size());}
bool tile(Mask target,const Mat&A,Mask excluded){if(!target)return true;Mask pivot=target&(-target);for(Mask p:A)if(p&&p!=excluded&&(p&pivot)&&!(p&~target)&&tile(target^p,A,excluded))return true;return false;}
Mat irreducible(const Mat&A){Mat R;for(Mask x:A)if(!tile(x,A,x))R.push_back(x);return R;}
struct Matrix{Mat a;int cols;};
Matrix strip(Matrix M){M.a=irreducible(M.a);int n=M.a.size();M.a=transpose(M.a,M.cols);M.a=irreducible(M.a);int m=M.a.size();M.a=transpose(M.a,n);M.cols=m;return M;}
struct Cat{Matrix M;vector<int> deg,coldeg;vector<vector<int>> pair;};
Cat signatures(Matrix M){Cat G{M,{},{},{}};for(auto u:M.a)G.deg.push_back(pc(u));for(auto v:transpose(M.a,M.cols))G.coldeg.push_back(pc(v));int n=M.a.size();G.pair.assign(n,vector<int>(n));for(int i=0;i<n;i++)for(int j=0;j<n;j++)G.pair[i][j]=pc(M.a[i]&M.a[j]);return G;}
vector<int> sorted(vector<int>x){sort(x.begin(),x.end());return x;}
// A direct row bijection refines the paired column blocks by the new
// row bits; at completion, each block is a full column-pattern class.
using Blocks=vector<pair<Mask,Mask>>;
bool match(const Cat&A,const Cat&B,vector<int>&a,vector<int>&d,Mask usedA,Mask usedB,const Blocks&blocks){int n=A.M.a.size();if((int)a.size()==n)return true;int best=-1;vector<pair<int,Blocks>> opts;
 for(int i=0;i<n;i++)if(!(usedA&b(i))){vector<pair<int,Blocks>> o;for(int j=0;j<n;j++)if(!(usedB&b(j))&&A.deg[i]==B.deg[j]){bool ok=true;for(int k=0;k<(int)a.size();k++)if(A.pair[i][a[k]]!=B.pair[j][d[k]]){ok=false;break;}if(!ok)continue;Blocks nb;for(auto[u,v]:blocks){Mask up=u&A.M.a[i],vp=v&B.M.a[j];if(pc(up)!=pc(vp)){ok=false;break;}if(up)nb.emplace_back(up,vp);if(u^up)nb.emplace_back(u^up,v^vp);}if(ok)o.emplace_back(j,move(nb));}if(o.empty())return false;if(best<0||o.size()<opts.size()){best=i;opts=move(o);}}
 a.push_back(best);for(auto&[j,nb]:opts){d.push_back(j);if(match(A,B,a,d,usedA|b(best),usedB|b(j),nb))return true;d.pop_back();}a.pop_back();return false;}
bool isomorphic(const Cat&A,const Cat&B){if(A.M.a.size()!=B.M.a.size()||A.M.cols!=B.M.cols||sorted(A.deg)!=sorted(B.deg)||sorted(A.coldeg)!=sorted(B.coldeg))return false;vector<int>a,d;Blocks blocks;for(int k=0;k<=(int)A.M.a.size();k++){Mask u=0,v=0;for(int j=0;j<A.M.cols;j++){if(A.coldeg[j]==k)u|=b(j);if(B.coldeg[j]==k)v|=b(j);}assert(pc(u)==pc(v));if(u)blocks.emplace_back(u,v);}return match(A,B,a,d,0,0,blocks);}
Mask readhex(istream&f){string s;assert(bool(f>>s));size_t p=0;Mask x=stoull(s,&p,16);assert(p==s.size());return x;}
vector<Cat> catalogue(const char*path){ifstream f(path);int t;assert(bool(f>>t)&&t==21);vector<Cat> out;for(int z=0;z<t;z++){int n,m,k;assert(bool(f>>n>>m>>k)&&n>0&&n<64&&m>0&&m<64&&k>0&&k<=12);Mat A(n),rem;for(auto&v:A){v=readhex(f);assert(v&&!(v>>m));}rem=A;for(int i=0;i<k;i++){Mask r=readhex(f),c=readhex(f);assert(r&&c&&!(r>>n)&&!(c>>m));for(int j:members(r)){assert((rem[j]&c)==c);rem[j]&=~c;}}for(Mask v:rem)assert(!v);out.push_back(signatures({A,m}));out.push_back(signatures({transpose(A,m),n}));}string s;assert(!(f>>s));return out;}
int main(int argc,char**argv){assert(argc==2);init();auto cats=catalogue(argv[1]);for(int w=1;w<=6;w++){B[0]=(1<<w)-1;choose(1,B[0]+1,w);cerr<<"WEIGHT "<<w<<" canonical "<<canon<<" visited "<<visited<<" large "<<large<<" unique "<<exception_orbits.size()<<"\n";}cerr<<"DONE choices "<<choices<<" canonical "<<canon<<" independent "<<indep<<" eligible "<<eligible<<" visited "<<visited<<" large "<<large<<" exceptions "<<exceptions<<" unique "<<exception_orbits.size()<<" nonlectic "<<nonlectic<<" maxmin "<<maxmin<<" maxatom "<<maxatom<<"\n";
 int cert=0,trivial=0;for(Mask X:exception_orbits){Mat A=reconstruct(X);int n=A.size();assert(n>=13);int m=0;for(Mask x:A)m=max(m,64-countl_zero(x));assert(m>=13);Matrix M=strip({A,m});if(min((int)M.a.size(),M.cols)<=12)trivial++;else{Cat C=signatures(M);bool ok=false;for(auto&G:cats)if(isomorphic(C,G)){ok=true;break;}assert(ok);}cert++;cout<<hex<<X<<dec<<" "<<n<<" "<<m<<"\n";}
 cerr<<"CERTIFIED "<<cert<<" trivial "<<trivial<<" catalogue "<<cats.size()/2<<"\n";}
