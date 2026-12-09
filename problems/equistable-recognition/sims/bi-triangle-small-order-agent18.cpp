#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using Mask=uint32_t;
int bit(Mask x){return __builtin_ctz(x);} int pc(Mask x){return __builtin_popcount(x);}
struct Graph {int n; Mask all; array<Mask,32> a{}; Graph(int n):n(n),all((1u<<n)-1){}; Graph complement()const{Graph b(n);for(int i=0;i<n;++i)b.a[i]=all^a[i]^(1u<<i);return b;} void edge(int u,int v){a[u]|=1u<<v;a[v]|=1u<<u;} };
void bk(const Graph&g,Mask R,Mask P,Mask X,vector<Mask>&out){if(!(P|X)){out.push_back(R);return;}int u=-1,best=-1;for(Mask t=P|X;t;t&=t-1){int v=bit(t);int k=pc(P&g.a[v]);if(k>best)u=v,best=k;}for(Mask t=P&~g.a[u];t;t&=t-1){int v=bit(t);Mask b=1u<<v;bk(g,R|b,P&g.a[v],X&g.a[v],out);P^=b;X|=b;}}
vector<Mask> sets(const Graph&g){vector<Mask> out;bk(g,0,g.all,0,out);return out;}
bool good(const Graph&g,Mask s){Mask out=g.all^s;for(Mask t=out;t;t&=t-1){int u=bit(t);for(Mask q=(t&(t-1))&g.a[u];q;q&=q-1)if(!(g.a[u]&g.a[bit(q)]&s))return false;}return true;}
vector<Mask> goodsets(const Graph&g,const vector<Mask>&ss){vector<Mask> o;for(Mask s:ss)if(good(g,s))o.push_back(s);return o;}
bool cover(const Graph&g,const vector<Mask>&ss){array<Mask,32> c{};for(Mask s:ss)for(Mask t=s;t;t&=t-1)c[bit(t)]|=s;for(int u=0;u<g.n;++u)if((g.all^g.a[u]^(1u<<u))&~c[u])return false;return true;}
bool cross(const vector<Mask>&C,const vector<Mask>&S){for(Mask c:C)for(Mask s:S)if(!(c&s))return false;return true;}
bool weakrec(const Graph&g,const Graph&h,const vector<Mask>&C,const vector<Mask>&S,array<Mask,32> covered){if(!cover(g,S))return false;Mask edge=0;vector<int> choices;int best=100000;for(int u=0;u<g.n;++u){for(Mask t=g.a[u]&~covered[u]&~((1u<<(u+1))-1);t;t&=t-1){Mask e=(1u<<u)|(1u<<bit(t));vector<int> now;for(int j=0;j<(int)C.size();++j)if((C[j]&e)==e)now.push_back(j);if((int)now.size()<best){best=now.size();edge=e;choices=move(now);}}}if(!edge)return true;for(int j:choices){auto ncovered=covered;Mask c=C[j];for(Mask t=c;t;t&=t-1)ncovered[bit(t)]|=c;vector<Mask>T;for(Mask s:S)if(s&c)T.push_back(s);if(weakrec(g,h,C,T,ncovered))return true;}return false;}
struct Count{uint64_t total=0,basegood=0,weak=0,crossall=0,wcis=0,fail=0,full=0;void print()const{cout<<"total "<<total<<" basegood "<<basegood<<" biweak "<<weak<<" crossall "<<crossall<<" weakCIS "<<wcis<<" fail "<<fail<<" full "<<full<<endl;}};
bool check(const Graph&g,Mask C,Mask S,Count&ct){ct.total++;Graph h=g.complement();if(!good(g,S)||!good(h,C))return true;ct.basegood++;auto cl=sets(g),is=sets(h),gs=goodsets(g,is),gc=goodsets(h,cl);if(!cover(g,gs)||!cover(h,gc))return true;ct.weak++;if(gc.size()==cl.size()&&gs.size()==is.size())ct.full++;if(cross(gc,gs)){ct.crossall++;ct.wcis++;return true;}if(weakrec(g,h,gc,gs,{})){ct.wcis++;return true;}ct.fail++;cout<<"FAIL n="<<g.n<<" edges:";for(int i=0;i<g.n;++i)for(Mask t=g.a[i]&~((1u<<(i+1))-1);t;t&=t-1)cout<<" "<<i<<","<<bit(t);cout<<endl;return false;}
Graph base(const vector<Mask>&cols,int extra){Graph g(6+cols.size()+extra);for(int i=0;i<6;++i)for(int j=i+1;j<6;++j)g.edge(i,j);for(int j=0;j<(int)cols.size();++j)for(Mask t=cols[j];t;t&=t-1)g.edge(bit(t),6+j);return g;}
vector<Mask> masks(const Graph&g,int k){int n=6+k;Mask C=63,S=((1u<<n)-1)^C;vector<Mask>v;for(Mask b=0;b<(1u<<n);++b){if((b&C)==C||!(b&S))continue;bool ok=true;for(Mask t=b&C;t;t&=t-1)if(!(g.a[bit(t)]&b&S))ok=false;for(Mask t=S&~b;t;t&=t-1)if(!(C&~(g.a[bit(t)]|b)))ok=false;if(ok)v.push_back(b);}return v;}
void attach(Graph&g,int v,Mask b){for(Mask t=b;t;t&=t-1)g.edge(v,bit(t));}
vector<array<int,12>> autom(const vector<Mask>&cols){assert(cols.size()==6);array<int,6>p{};iota(p.begin(),p.end(),0);vector<array<int,12>> out;do{array<int,12>q{};bool ok=true;for(int i=0;i<6;++i)q[i]=p[i];for(int j=0;j<6;++j){Mask b=0;for(Mask t=cols[j];t;t&=t-1)b|=1u<<p[bit(t)];auto it=find(cols.begin(),cols.end(),b);if(it==cols.end()){ok=false;break;}q[6+j]=6+(it-cols.begin());}if(ok)out.push_back(q);}while(next_permutation(p.begin(),p.end()));return out;}
Mask permute(Mask b,const array<int,12>&p){Mask t=0;for(;b;b&=b-1)t|=1u<<p[bit(b)];return t;}
// Enumerate all row-labelled column multisets; quotient by row permutations.
vector<vector<Mask>> orbit_bases(int k){
 vector<Mask>B;for(Mask b=0;b<64;++b)if(pc(b)<=3&&(k!=6||pc(b)==3))B.push_back(b);
 array<Mask,64>pairmask{};for(Mask b:B){int j=0;for(int u=0;u<6;++u)for(int v=u+1;v<6;++v,++j)if((b>>u&1)&&(b>>v&1))pairmask[b]|=1u<<j;}
 vector<vector<Mask>> reps;set<vector<Mask>>seen;vector<Mask>cols;array<int,6>rc{};uint64_t labelled=0;
 auto dfs=[&](auto&&self,int lo,Mask pairs)->void{
  int left=k-(int)cols.size();
  if(pc(((1u<<15)-1)^pairs)>3*left)return;
  int deficit=0;for(int d:rc){if(d+left<3)return;deficit+=max(0,3-d);}if(deficit>3*left)return;
  if(!left){if(pairs!=((1u<<15)-1))return;++labelled;if(seen.count(cols))return;reps.push_back(cols);
   array<int,6>p{};iota(p.begin(),p.end(),0);do{vector<Mask>a;for(Mask b:cols){Mask c=0;for(Mask t=b;t;t&=t-1)c|=1u<<p[bit(t)];a.push_back(c);}sort(a.begin(),a.end());seen.insert(a);}while(next_permutation(p.begin(),p.end()));return;}
  for(int j=lo;j<(int)B.size();++j){Mask b=B[j];bool ok=true;for(Mask c:cols)if((b|c)==63)ok=false;if(!ok)continue;cols.push_back(b);for(Mask t=b;t;t&=t-1)++rc[bit(t)];self(self,j,pairs|pairmask[b]);for(Mask t=b;t;t&=t-1)--rc[bit(t)];cols.pop_back();}
 };dfs(dfs,0,0);
 cout<<"base 6+"<<k<<" labelled column multisets "<<labelled<<" orbit reps "<<reps.size()<<" orbit union "<<seen.size()<<endl;assert(seen.size()==labelled);return reps;
}
int main(){
 auto six=orbit_bases(6),seven=orbit_bases(7);assert(six.size()==1&&seven.size()==14);auto B=six[0];
 {
  Graph g=base(B,1);auto v=masks(g,6);Count ct;for(Mask b:v){Graph h=g;attach(h,12,b);if(!check(h,63,4032,ct))return 1;}cout<<"6+6+1: ";ct.print();assert(ct.fail==0);
 }
 {
  Count ct;for(auto&b:seven){Graph g=base(b,1);auto v=masks(g,7);for(Mask x:v){Graph h=g;attach(h,13,x);if(!check(h,63,8128,ct))return 1;}}cout<<"6+7+1: ";ct.print();assert(ct.fail==0);
 }
 {
  Graph g=base(B,2);auto v=masks(g,6);auto aut=autom(B);vector<Mask>reps;for(Mask b:v){bool ok=true;for(auto&p:aut)if(permute(b,p)<b){ok=false;break;}if(ok)reps.push_back(b);}cout<<"masks "<<v.size()<<" automorphisms "<<aut.size()<<" reps "<<reps.size()<<endl;Count ct;for(Mask x:reps)for(Mask y:v)for(int xy=0;xy<2;++xy){Graph h=g;attach(h,12,x);attach(h,13,y);if(xy)h.edge(12,13);if(!check(h,63,4032,ct))return 1;}cout<<"6+6+2: ";ct.print();assert(ct.fail==0);
 }
 cout<<"PASS"<<endl;
}
