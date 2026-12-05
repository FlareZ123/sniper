// Equality-preserving finite-corner variant of terminal_endpoint_10_agent73.cpp.
// All retained states have E>0. Prune only when a strict gain occurs in U,V,E,K;
// each such gain persists through every finite grammar transition. Deduplication
// of identical state signatures does not identify their underlying graphs.
#include <algorithm>
#include <array>
#include <cassert>
#include <map>
#include <cstdint>
#include <functional>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using Mask=uint32_t;
struct G {
 int n; vector<Mask> a;
 G(int n):n(n),a(n){}
 void add(int i,int j){a[i]|=1u<<j;a[j]|=1u<<i;}
 bool conn(Mask m) const { if(!m)return false; Mask q=m&-m,seen=q;while(q){int x=__builtin_ctz(q);q&=q-1;Mask z=a[x]&m&~seen;seen|=z;q|=z;}return seen==m; }
 bool valid(Mask m,Mask roots)const{Mask q=roots,seen=q;while(q){int x=__builtin_ctz(q);q&=q-1;Mask z=a[x]&m&~seen;seen|=z;q|=z;}return seen==m;}
 bool admissible()const{vector<Mask> covered(n);vector<int> path{0};function<void(int,Mask)> dfs=[&](int x,Mask s){if(x==1){for(size_t i=1;i<path.size();i++){int j=path[i-1],k=path[i];covered[j]|=1u<<k;covered[k]|=1u<<j;}return;}for(Mask m=a[x]&~s;m;m&=m-1){int y=__builtin_ctz(m);path.push_back(y);dfs(y,s|(1u<<y));path.pop_back();}};dfs(0,1);return covered==a;}
 int paths(int u,int v)const{function<int(int,Mask)> dfs=[&](int x,Mask s){if(x==v)return 1;int t=0;for(Mask m=a[x]&~s;m;m&=m-1){int y=__builtin_ctz(m);t+=dfs(y,s|(1u<<y));}return t;};return dfs(u,1u<<u);}
 int cycles()const{int ans=0;for(int u=0;u<n;u++){function<void(int,Mask)> dfs=[&](int x,Mask s){if(__builtin_popcount(s)>=3&&(a[x]&(1u<<u)))ans++;for(Mask m=a[x]&~s&~((1u<<(u+1))-1);m;m&=m-1){int y=__builtin_ctz(m);dfs(y,s|(1u<<y));}};dfs(u,1u<<u);}assert(ans%2==0);return ans/2;}
 array<int,5> stats()const{array<int,5>b{};for(Mask m=0;m<(1u<<(n-2));m++){Mask t=m<<2;b[0]+=valid(t|1,1);b[1]+=valid(t|2,2);b[2]+=valid(t|3,3);b[3]+=conn(t|3);b[4]+=conn(t);}return b;}
};
using I=int64_t;using W=__int128_t;
constexpr I ONE=I(1)<<56;
using S=array<I,8>; // U,V,Z,F,E,K=J-rE,L=U-E,H=V-E
using Key=pair<int,int>;using Tab=map<Key,vector<S>>;
map<Key,int> cap;
array<Tab,13> atoms;
I mul(I a,I b){W x=W(a)*b;assert(x%ONE==0);return I(x/ONE);}
I half(I a){assert(a%2==0);return a/2;}
bool dom(const S&a,const S&b){for(int i=0;i<8;i++)if(a[i]<b[i])return false;return true;}
bool strictdom(const S&a,const S&b){return dom(a,b)&&(a[0]>b[0]||a[1]>b[1]||a[4]>b[4]||a[5]>b[5]);}
void put(Tab&t,Key k,const S&x){assert(x[4]>0);auto &f=t[k];for(auto&y:f)if(y==x||strictdom(y,x))return;f.erase(remove_if(f.begin(),f.end(),[&](const S&y){return strictdom(x,y);}),f.end());f.push_back(x);}
void merge(Tab&dst,const Tab&src){for(auto&[k,f]:src)for(auto&x:f)put(dst,k,x);}
S par(const S&a,const S&b){return {mul(a[0],b[0]),mul(a[1],b[1]),mul(a[2],b[2]),mul(a[3],b[2]-b[3])+mul(a[2],b[3]),mul(a[4],b[4]),mul(a[5],b[4])+mul(a[4],b[5]),mul(a[6],b[0])+mul(a[4],b[6]),mul(a[7],b[1])+mul(a[4],b[7])};}
S tail(S a,bool side){if(side){swap(a[0],a[1]);swap(a[6],a[7]);}S b{half(a[0]+a[3]),half(a[4]+a[1]),half(a[0]+a[2]),half(a[3]),half(a[4]),half(a[5]+a[7]),half(a[6]+a[3]),half(a[1])};if(side){swap(b[0],b[1]);swap(b[6],b[7]);}return b;}
Tab tails(const Tab&t){Tab b;for(auto&[k,f]:t)for(auto&a:f)for(bool side:{false,true})put(b,k,tail(a,side));return b;}
void join(Tab&dst,const Tab&a,const Tab&b,int m){for(auto&[k,f]:a)for(auto&[l,g]:b){Key key{k.first+l.first,k.second+l.second};auto it=cap.find(key);if(it==cap.end()||m>it->second)continue;for(auto&x:f)for(auto&y:g)put(dst,key,par(x,y));}}
Tab root(const Tab&t,bool direct,int m,bool empty=false){Tab b;for(auto&[k,f]:t){auto it=cap.find(k);if(it==cap.end()||m>it->second)continue;for(auto a:f){I den=(empty&&!direct)?2:1;assert((a[2]-a[3])%den==0&&a[4]%den==0&&a[5]%den==0);put(b,k,{a[0],a[1],a[2],direct?a[2]:a[2]-(a[2]-a[3])/den,a[4]/den,a[5]/den,a[6]+a[4]-a[4]/den,a[7]+a[4]-a[4]/den});}}return b;}
S state(const G&g){int r=g.n-2;auto t=g.stats();I scale=ONE>>r;return {t[0]*scale,t[1]*scale,t[2]*scale,t[3]*scale,scale,(t[4]-r)*scale,(t[0]-1)*scale,(t[1]-1)*scale};}
void add_atom(const G&g,int d,int p){int r=g.n-2;assert(r<=cap.at({d,p}));put(atoms[r],{d,p},state(g));}
// All literal simple D11 atoms, using the proved p=6 and r<=6.
void d11_atoms(){for(int r=2;r<=6;r++){
  vector<pair<int,int>> edges;for(int i=0;i<r;i++)for(int j=i+1;j<r;j++)edges.emplace_back(i,j);
  set<array<int,5>> stats; set<vector<Mask>> eqtypes; long long passing=0;
  for(Mask mask=0;mask<(1u<<edges.size());mask++){
    int m=__builtin_popcount(mask);if(m<r-1||m>r)continue;
    G h(r);for(size_t i=0;i<edges.size();i++)if(mask>>i&1)h.add(edges[i].first,edges[i].second);
    if(!h.conn((1u<<r)-1))continue;
    vector<int> perm(r);for(int i=0;i<r;i++)perm[i]=i;bool canon=true;
    do{vector<Mask>a(r);for(int i=0;i<r;i++)for(int j=0;j<r;j++)if(h.a[perm[i]]>>perm[j]&1)a[i]|=1u<<j;if(a<h.a){canon=false;break;}}while(next_permutation(perm.begin(),perm.end()));if(!canon)continue;
    vector<vector<int>> p(r,vector<int>(r));for(int i=0;i<r;i++)for(int j=0;j<r;j++)p[i][j]=h.paths(i,j);
    for(Mask U=0;U<(1u<<r);U++)for(Mask V=0;V<(1u<<r);V++){
      int a=__builtin_popcount(U),b=__builtin_popcount(V);if(a<2||b<2||a*b+min(a,b)*(m-r+1)>6)continue;
      int P=0;for(int i=0;i<r;i++)if(U>>i&1)for(int j=0;j<r;j++)if(V>>j&1)P+=p[i][j];if(P!=6)continue;
      G g(r+2);for(int i=0;i<r;i++){if(U>>i&1)g.add(0,i+2);if(V>>i&1)g.add(1,i+2);for(int j=i+1;j<r;j++)if(h.a[i]>>j&1)g.add(i+2,j+2);}
      if(!g.admissible()||g.cycles()!=4)continue;assert(g.paths(0,1)==6);++passing;auto st=g.stats();stats.insert(st);add_atom(g,11,6);if(r==5&&(st==array<int,5>{18,22,32,14,20}||st==array<int,5>{22,18,32,14,20})){vector<int> perm(r);for(int i=0;i<r;i++)perm[i]=i+2;vector<Mask> best=g.a;do{for(int flip:{0,1}){vector<int> p{flip,1-flip};p.insert(p.end(),perm.begin(),perm.end());vector<Mask> z(r+2);for(int i=0;i<r+2;i++)for(int j=0;j<r+2;j++)if(g.a[p[i]]>>p[j]&1)z[i]|=1u<<j;best=min(best,z);}}while(next_permutation(perm.begin(),perm.end()));eqtypes.insert(best);}
    }
  }
  cout<<"D11 literal r="<<r<<" passing="<<passing<<" distinct="<<stats.size()<<"\n";if(r==5){cout<<"EQ ATOM TYPES "<<eqtypes.size()<<"\n";for(auto&a:eqtypes){for(auto x:a)cout<<x<<" ";cout<<"\n";}assert(eqtypes.size()==1);assert(*eqtypes.begin()==vector<Mask>({12,112,9,117,10,10,10}));}
}}
// Enumerate all simple subdivisions of a suppressed multigraph of fixed order.
void subdivs(int d,int p,vector<pair<int,int>> es,int base){int m=es.size();vector<int>ls(m);for(int r=base-2;r<=cap.at({d,p});r++){
 int n=r+2;long long count=0;
 function<void(int,int)> rec=[&](int i,int left){if(i==m){if(left)return;G g(n);int next=base;set<pair<int,int>> direct;for(int j=0;j<m;j++){auto [u,v]=es[j];if(ls[j]==1&&!direct.insert(minmax(u,v)).second)return;for(int k=1;k<ls[j];k++){g.add(u,next);u=next++;}g.add(u,v);}assert(next==n);if(!g.admissible())return;assert(g.paths(0,1)==p&&p*(p-1)/2-g.cycles()==d);++count;add_atom(g,d,p);return;}for(int l=1;l<=left-(m-i-1);l++){ls[i]=l;rec(i+1,left-l);}};
 rec(0,n-base+m);if(count)cout<<"subdivisions "<<d<<' '<<p<<' '<<r<<' '<<count<<'\n';
}}
long long size(const Tab&t){long long n=0;for(auto&[k,f]:t)n+=f.size();return n;}
void literal(){// Winner from D11 direct enumeration: masks 12 112 9 117 10 10 10.
 for(int C=4;C<=12;C++){
  int m=C-4;G g(C+3);vector<Mask>a={12,112,9,117,10,10,10};for(int i=0;i<7;i++)for(int j=i+1;j<7;j++)if(a[i]>>j&1)g.add(i,j);for(int i=7;i<C+3;i++){g.add(0,i);g.add(1,i);}int N=0;for(Mask s=1;s<(1u<<g.n);s++)N+=g.conn(s);int d=g.cycles();assert(N==72*(1<<m)+C-2);assert(d==C*(C+1)/2+C-10);cout<<"endpoint "<<C<<' '<<d<<' '<<N<<'\n';
 }
}
int main(){
 // Exact cap from all three possible atom multisets, at exterior s=0.
 cap={{{0,0},5},{{3,4},7},{{4,4},7},{{7,8},9},{{8,6},8},{{8,8},10},{{11,6},6},{{11,10},10},{{11,12},12}};
 subdivs(3,4,{{0,2},{0,3},{1,2},{1,3},{2,3}},4);
 subdivs(4,4,{{0,2},{0,2},{1,2},{1,2}},3);
 subdivs(4,4,{{0,2},{0,2},{1,3},{1,3},{2,3}},4);
 subdivs(8,6,{{0,2},{0,3},{0,4},{1,3},{1,4},{2,3},{2,4}},5);
 subdivs(8,6,{{1,2},{1,3},{1,4},{0,3},{0,4},{2,3},{2,4}},5);
 d11_atoms();
 array<Tab,13>A,B,D,M;A[0][{0,0}].push_back({ONE,ONE,ONE,0,ONE,0,0,0});D[0]=root(A[0],true,0,true);
 for(int m=1;m<=12;m++){
  M[m]=root(A[m-1],false,m,m==1);Tab mt=tails(M[m]),multi;for(int k=1;k<m;k++)join(multi,B[k],A[m-k],m);
  Tab allowed;for(auto*t:{&multi,&atoms[m],&mt})merge(allowed,*t);D[m]=root(allowed,true,m);Tab dt=tails(D[m]);for(auto*t:{&atoms[m],&mt,&dt})merge(B[m],*t);for(auto*t:{&multi,&B[m]})merge(A[m],*t);
  cout<<"marker "<<m<<" missing="<<size(M[m])<<" direct="<<size(D[m])<<" aggregate="<<size(A[m])<<'\n';
 }
 for(int m=0;m<=12;m++)for(int direct=0;direct<=1;direct++){auto&t=direct?D[m]:M[m];auto it=t.find({11,m});if(it==t.end())continue;int count=0;for(auto&a:it->second){I F=direct?a[2]:a[2]-(a[2]-a[3])/2;I value=a[0]+a[1]+F+(a[5]+3*a[4])/2;assert(value<=9*ONE/4);if(value==9*ONE/4){++count;assert(m==6);S want=direct?S{28,36,63,63,1,31,27,35}:S{18,22,32,14,1,15,17,21};I scale=ONE/(direct?64:32);for(auto&x:want)x*=scale;S reverse=want;swap(reverse[0],reverse[1]);swap(reverse[6],reverse[7]);assert(a==want||a==reverse);cout<<"WIN "<<m<<" "<<direct<<" ";for(auto x:a)cout<<x<<" ";cout<<" / "<<ONE<<"\n";}}assert(count==(m==6?2:0));cout<<"ROOT "<<m<<" "<<direct<<" states "<<it->second.size()<<" equality "<<count<<"\n";}cout<<"PASS\n";
}
