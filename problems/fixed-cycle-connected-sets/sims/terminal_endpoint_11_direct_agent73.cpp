// Exact limiting DP for D=12,13, after the path-grid/rank classification.
// C++17; no external census, floating-point arithmetic, or library dependency.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Mask=uint32_t;
struct G {
 int n; vector<Mask> a;
 G(int n):n(n),a(n){}
 void add(int i,int j){assert(i!=j);a[i]|=1u<<j;a[j]|=1u<<i;}
 bool conn(Mask m) const {if(!m)return false;Mask q=m&-m,seen=q;while(q){int x=__builtin_ctz(q);q&=q-1;Mask z=a[x]&m&~seen;seen|=z;q|=z;}return seen==m;}
 bool valid(Mask m,Mask roots)const{Mask q=roots,seen=q;while(q){int x=__builtin_ctz(q);q&=q-1;Mask z=a[x]&m&~seen;seen|=z;q|=z;}return seen==m;}
 bool admissible()const{vector<Mask> covered(n);vector<int> path{0};function<void(int,Mask)> dfs=[&](int x,Mask s){if(x==1){for(size_t i=1;i<path.size();i++){int j=path[i-1],k=path[i];covered[j]|=1u<<k;covered[k]|=1u<<j;}return;}for(Mask m=a[x]&~s;m;m&=m-1){int y=__builtin_ctz(m);path.push_back(y);dfs(y,s|(1u<<y));path.pop_back();}};dfs(0,1);return covered==a;}
 int paths(int u,int v)const{function<int(int,Mask)> dfs=[&](int x,Mask s){if(x==v)return 1;int t=0;for(Mask m=a[x]&~s;m;m&=m-1){int y=__builtin_ctz(m);t+=dfs(y,s|(1u<<y));}return t;};return dfs(u,1u<<u);}
 int cycles()const{int ans=0;for(int u=0;u<n;u++){function<void(int,Mask)> dfs=[&](int x,Mask s){if(__builtin_popcount(s)>=3&&(a[x]&(1u<<u)))ans++;for(Mask m=a[x]&~s&~((1u<<(u+1))-1);m;m&=m-1){int y=__builtin_ctz(m);dfs(y,s|(1u<<y));}};dfs(u,1u<<u);}assert(ans%2==0);return ans/2;}
 array<int,5> stats()const{array<int,5>b{};for(Mask m=0;m<(1u<<(n-2));m++){Mask t=m<<2;b[0]+=valid(t|1,1);b[1]+=valid(t|2,2);b[2]+=valid(t|3,3);b[3]+=conn(t|3);b[4]+=conn(t);}return b;}
};
// Complete tree generation by adding a leaf; exact rooted-tree codes.
string rooted(const G&g,int u,int parent){vector<string>b;for(Mask m=g.a[u];m;m&=m-1){int v=__builtin_ctz(m);if(v!=parent)b.push_back(rooted(g,v,u));}sort(b.begin(),b.end());string s="(";for(auto&x:b)s+=x;return s+")";}
string treecode(const G&g){string best;for(int i=0;i<g.n;i++){auto s=rooted(g,i,-1);if(best.empty()||s<best)best=s;}return best;}
vector<vector<G>> trees(int rmax){vector<vector<G>>t(rmax+1);t[1].emplace_back(1);for(int r=2;r<=rmax;r++){set<string>seen;for(auto&h:t[r-1])for(int j=0;j<r-1;j++){G g(r);copy(h.a.begin(),h.a.end(),g.a.begin());g.add(j,r-1);if(seen.insert(treecode(g)).second)t[r].push_back(g);}}return t;}
using I=int64_t;using W=__int128_t;
constexpr I ONE=I(1)<<56;
using S=array<I,5>; // U,V,Z,F,E
using Key=pair<int,int>;using Tab=map<Key,vector<S>>;
constexpr int MAXM=16;
map<Key,int> cap;
array<Tab,MAXM+1> atoms;
map<array<int,3>,long long> raw;
I mul(I a,I b){assert(0<=a&&a<=ONE&&0<=b&&b<=ONE);W x=W(a)*b;assert(x%ONE==0);return I(x/ONE);}
I half(I a){assert(a%2==0);return a/2;}
bool dom(const S&a,const S&b){for(int i=0;i<5;i++)if(a[i]<b[i])return false;return true;}
void put(Tab&t,Key k,const S&x){for(I v:x)assert(0<=v&&v<=ONE);assert(x[3]<=x[2]);auto&f=t[k];for(auto&y:f)if(dom(y,x))return;f.erase(remove_if(f.begin(),f.end(),[&](const S&y){return dom(x,y);}),f.end());f.push_back(x);}
void merge(Tab&dst,const Tab&src){for(auto&[k,f]:src)for(auto&x:f)put(dst,k,x);}
S par(const S&a,const S&b){return {mul(a[0],b[0]),mul(a[1],b[1]),mul(a[2],b[2]),mul(a[3],b[2]-b[3])+mul(a[2],b[3]),mul(a[4],b[4])};}
S tail(S a,bool side){if(side)swap(a[0],a[1]);S b{half(a[0]+a[3]),half(a[4]+a[1]),half(a[0]+a[2]),half(a[3]),half(a[4])};if(side)swap(b[0],b[1]);return b;}
Tab tails(const Tab&t){Tab b;for(auto&[k,f]:t)for(auto&a:f)for(bool side:{false,true})put(b,k,tail(a,side));return b;}
int limit(Key k){auto it=cap.find(k);return it==cap.end()?-1:it->second;}
void join(Tab&dst,const Tab&a,const Tab&b,int m){for(auto&[k,f]:a)for(auto&[l,g]:b){Key key{k.first+l.first,k.second+l.second};if(m>limit(key))continue;for(auto&x:f)for(auto&y:g)put(dst,key,par(x,y));}}
Tab root(const Tab&t,bool direct,int m,bool empty=false){Tab b;for(auto&[k,f]:t){if(m>limit(k))continue;for(auto a:f){I den=(empty&&!direct)?2:1;assert((a[2]-a[3])%den==0&&a[4]%den==0);put(b,k,{a[0],a[1],a[2],direct?a[2]:a[2]-(a[2]-a[3])/den,a[4]/den});put(b,k,{a[0],a[1],a[2],a[2],0});}}return b;}
void make_caps(int deficit,int smin){
 // Atom types (D,p,min interior order): 3,4,8,9. No D11 can sum to 12 or 13.
 const array<int,4>d={3,4,8,9},p={4,4,6,6},r={2,3,3,3};
 vector<array<int,4>> multisets=deficit==12?vector<array<int,4>>{{4,0,0,0},{0,3,0,0},{1,0,0,1},{0,1,1,0}}:vector<array<int,4>>{{3,1,0,0},{0,1,0,1}};
 cap.clear();for(auto c:multisets){int P=0,D=0;for(int i=0;i<4;i++){P+=c[i]*p[i];D+=c[i]*d[i];}assert(D==deficit);for(int a=0;a<=c[0];a++)for(int b=0;b<=c[1];b++)for(int e=0;e<=c[2];e++)for(int f=0;f<=c[3];f++){
  array<int,4>x={a,b,e,f};int dd=0,pp=0,M=P-smin;for(int i=0;i<4;i++){dd+=x[i]*d[i];pp+=x[i]*p[i];M-=(c[i]-x[i])*r[i];}Key k{dd,pp};cap[k]=max(limit(k),M);
 }}
}
void add_atom(const G&g,int d,int p){int r=g.n-2;assert(r<=limit({d,p}));++raw[{d,p,r}];auto t=g.stats();I scale=ONE>>r;put(atoms[r],{d,p},{t[0]*scale,t[1]*scale,t[2]*scale,t[3]*scale,scale});}
void process_interior(const G&h,int lambda){int r=h.n;vector<vector<int>>p(r,vector<int>(r));for(int i=0;i<r;i++)for(int j=0;j<r;j++)p[i][j]=h.paths(i,j);
 vector<Mask>pairs,triples;for(Mask u=0;u<(1u<<r);u++){int a=__builtin_popcount(u);if(a==2)pairs.push_back(u);if(a==3)triples.push_back(u);}
 auto work=[&](Mask U,Mask V){int P=0;for(Mask u=U;u;u&=u-1)for(Mask v=V;v;v&=v-1)P+=p[__builtin_ctz(u)][__builtin_ctz(v)];if(P!=4&&P!=6)return;
  G g(r+2);for(int i=0;i<r;i++){if(U>>i&1)g.add(0,i+2);if(V>>i&1)g.add(1,i+2);for(int j=i+1;j<r;j++)if(h.a[i]>>j&1)g.add(i+2,j+2);}if(!g.admissible())return;
  assert(g.paths(0,1)==P);int d=P*(P-1)/2-g.cycles();if(P==4)assert(d==3||d==4);else assert(d==8||d==9||d==11);if(r<=limit({d,P}))add_atom(g,d,P);
 };
 // Rank zero gives a,b=2,2 or 2,3 (both orders); rank one only 2,2.
 if(!lambda){if(r<=max(limit({3,4}),limit({4,4})))for(Mask u:pairs)for(Mask v:pairs)work(u,v);if(r<=max(limit({8,6}),limit({9,6})))for(Mask u:pairs)for(Mask v:triples){work(u,v);work(v,u);}}
 else for(Mask u:pairs)for(Mask v:pairs)work(u,v);
}
void generate_atoms(const vector<vector<G>>&t){raw.clear();for(auto&a:atoms)a.clear();int mx=max({limit({3,4}),limit({4,4}),limit({8,6}),limit({9,6})});assert(mx<int(t.size()));for(int r=2;r<=mx;r++){
  for(auto&h:t[r]){process_interior(h,0);if(r<=max(limit({8,6}),limit({9,6})))for(int i=0;i<r;i++)for(int j=i+1;j<r;j++)if(!(h.a[i]>>j&1)){G g=h;g.add(i,j);process_interior(g,1);}}
 }long long total=0;for(auto&[k,n]:raw){auto[d,p,r]=k;total+=n;cout<<"atom "<<d<<' '<<p<<' '<<r<<" raw "<<n<<" frontier "<<atoms[r][{d,p}].size()<<"\n";}cout<<"raw attachment records (duplicates allowed) "<<total<<'\n';}
long long size(const Tab&t){long long n=0;for(auto&[k,f]:t)n+=f.size();return n;}
string frac(I x){if(x<0)return "none";I g=gcd(x,ONE);return to_string(x/g)+"/"+to_string(ONE/g);}
void compute(int deficit,int smin,int smax,const vector<vector<G>>&t,I expected){make_caps(deficit,smin);cout<<"DEFICIT "<<deficit<<" minimum exterior "<<smin<<'\n';for(auto&[k,v]:cap)cout<<"cap "<<k.first<<' '<<k.second<<' '<<v<<'\n';generate_atoms(t);
 array<Tab,MAXM+1>A,B,D,M;A[0][{0,0}].push_back({ONE,ONE,ONE,0,ONE});D[0]=root(A[0],true,0,true);
 int mx=0;for(auto&[k,v]:cap)mx=max(mx,v);assert(mx<=MAXM);
 for(int m=1;m<=mx;m++){
  M[m]=root(A[m-1],false,m,m==1);Tab mt=tails(M[m]),multi;for(int k=1;k<m;k++)join(multi,B[k],A[m-k],m);
  Tab allowed;for(auto*t0:{&multi,&atoms[m],&mt})merge(allowed,*t0);D[m]=root(allowed,true,m);Tab dt=tails(D[m]);for(auto*t0:{&atoms[m],&mt,&dt})merge(B[m],*t0);for(auto*t0:{&multi,&B[m]})merge(A[m],*t0);
  cout<<"marker "<<m<<" missing="<<size(M[m])<<" direct="<<size(D[m])<<" aggregate="<<size(A[m])<<'\n';
 }
 for(int s=smin;s<=smax;s++){I best=-1;for(int m=0;m<=mx;m++)for(auto*t0:{&D[m],&M[m]}){auto it=t0->find({deficit,m+s});if(it==t0->end())continue;for(auto&a:it->second){assert(a[1]%(1<<s)==0);best=max(best,a[0]+a[2]+a[1]/(1<<s));}}assert(best==expected);cout<<"LIMIT "<<deficit<<' '<<s<<' '<<frac(best)<<'\n';}
}
void literal(){// P4 interior, v at both ends; cone over P3 at u.
 G atom(6);for(int i=2;i<6;i++)atom.add(0,i);atom.add(1,2);atom.add(1,5);for(int i=2;i<5;i++)atom.add(i,i+1);assert(atom.admissible()&&atom.paths(0,1)==8&&atom.cycles()==13);assert((atom.stats()==array<int,5>{16,11,16,12,10}));
 for(int C=6;C<=13;C++){G g(C+3);copy(atom.a.begin(),atom.a.end(),g.a.begin());for(int i=6;i<C;i++){g.add(0,i);g.add(1,i);}for(int i=C;i<C+3;i++)g.add(0,i);g.add(C,C+1);g.add(C+1,C+2);int N=0;for(Mask s=1;s<(1u<<g.n);s++)N+=g.conn(s);int d=g.cycles();assert(N==267*(1<<(C-6))+C-22);assert(d==C*(C+1)/2+C-11);cout<<"endpoint "<<C<<' '<<d<<' '<<N<<'\n';}
}
int main(){auto t=trees(10);for(int r=1;r<=10;r++)cout<<"trees "<<r<<' '<<t[r].size()<<'\n';compute(12,0,3,t,131*(ONE/64));compute(13,2,3,t,233*(ONE/128));literal();cout<<"PASS\n";}
