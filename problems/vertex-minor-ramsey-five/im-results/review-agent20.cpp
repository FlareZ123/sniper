#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using U=uint32_t;
int wt(U x){return __builtin_popcount(x);} int par(U x){return __builtin_parity(x);}
struct Graph{int n=0; array<U,15>a{}; void join(int i,int j){a[i]|=1u<<j;a[j]|=1u<<i;}};
Graph read6(string s){Graph g;g.n=s[0]-63;int k=0;for(int j=1;j<g.n;j++)for(int i=0;i<j;i++,k++)if((s[1+k/6]-63)>>(5-k%6)&1)g.join(i,j);return g;}
Graph complement_at(Graph g,int v){for(int i=0;i<g.n;i++)if(g.a[v]>>i&1)g.a[i]^=g.a[v]^(1u<<i);return g;}
// Product-line decision by incremental row-rank search, independently of LC recursion.
struct Basis{array<U,15>b{};int rank=0;U reduce(U x)const{while(x){int j=31-__builtin_clz(x);if(!b[j])break;x^=b[j];}return x;}void add(U x){x=reduce(x);if(x){b[31-__builtin_clz(x)]=x;rank++;}}};
bool decide(const Graph&g,int lim,U pending,Basis b,array<U,15>&certificate){
 if(b.rank>lim)return false;
 if(!pending)return true;
 // A coordinate with an already-dependent line can safely be fixed now.
 int v=-1;U rows[3]{};
 for(U m=pending;m;m&=m-1){int i=__builtin_ctz(m);U s=1u<<i,z=g.a[i];if(!b.reduce(s)||!b.reduce(z)||!b.reduce(s^z)){
  certificate[i]=!b.reduce(s)?s:!b.reduce(z)?z:s^z;return decide(g,lim,pending^(1u<<i),b,certificate);
 }if(v<0){v=i;rows[0]=s;rows[1]=z;rows[2]=s^z;}}
 if(b.rank==lim)return false;
 for(U row:rows){Basis c=b;c.add(row);certificate[v]=row;if(decide(g,lim,pending^(1u<<v),c,certificate))return true;}
 return false;
}
bool has(const Graph&g,int k){if(g.n<k)return false;array<U,15> cert{};bool ok=decide(g,g.n-k,(1u<<g.n)-1,Basis{},cert);if(ok){ // independent low-pivot elimination validates a positive certificate
 array<U,15> b{};int r=0;for(int i=0;i<g.n;i++){U x=cert[i];assert(x==(1u<<i)||x==g.a[i]||x==((1u<<i)^g.a[i]));while(x){int j=__builtin_ctz(x);if(b[j])x^=b[j];else{b[j]=x;r++;break;}}}assert(r<=g.n-k);
 }return ok;}
// Exact isomorphism by invariant stable colors and adjacency-preserving mapping.
vector<int> colors(const Graph&g){vector<int> c(g.n);for(int i=0;i<g.n;i++)c[i]=wt(g.a[i]);for(int it=0;it<g.n;it++){vector<vector<int>> keys(g.n);for(int i=0;i<g.n;i++){vector<int> nb;for(int j=0;j<g.n;j++)if(g.a[i]>>j&1)nb.push_back(c[j]);sort(nb.begin(),nb.end());keys[i].push_back(c[i]);keys[i].insert(keys[i].end(),nb.begin(),nb.end());}auto sorted=keys;sort(sorted.begin(),sorted.end());sorted.erase(unique(sorted.begin(),sorted.end()),sorted.end());vector<int>d(g.n);for(int i=0;i<g.n;i++)d[i]=lower_bound(sorted.begin(),sorted.end(),keys[i])-sorted.begin();if(d==c)return c;c=d;}return c;}
vector<int> key(const Graph&g,const vector<int>&c){vector<vector<int>> sig;for(int i=0;i<g.n;i++){vector<int> v{c[i],wt(g.a[i])};for(int j=0;j<g.n;j++)if(g.a[i]>>j&1)v.push_back(c[j]);sort(v.begin()+2,v.end());sig.push_back(v);}sort(sig.begin(),sig.end());vector<int> out;for(auto&v:sig){out.insert(out.end(),v.begin(),v.end());out.push_back(-1);}return out;}
bool iso_dfs(const Graph&a,const Graph&b,const vector<int>&ca,const vector<int>&cb,array<int,15>&mapto,U used,int left){if(!left)return true;int i=-1;U choices=0;int best=16;for(int x=0;x<a.n;x++)if(mapto[x]<0){U poss=0;for(int y=0;y<b.n;y++)if(!(used>>y&1)&&ca[x]==cb[y]&&wt(a.a[x])==wt(b.a[y])){bool ok=true;for(int z=0;z<a.n;z++)if(mapto[z]>=0&&((a.a[x]>>z&1)!=(b.a[y]>>mapto[z]&1))){ok=false;break;}if(ok)poss|=1u<<y;}int n=wt(poss);if(!n)return false;if(n<best){best=n;i=x;choices=poss;}}for(U m=choices;m;m&=m-1){int y=__builtin_ctz(m);mapto[i]=y;if(iso_dfs(a,b,ca,cb,mapto,used|(1u<<y),left-1))return true;mapto[i]=-1;}return false;}
bool iso(const Graph&a,const Graph&b,const vector<int>&ca,const vector<int>&cb){array<int,15> mapto;mapto.fill(-1);return iso_dfs(a,b,ca,cb,mapto,0,a.n);}
struct Census{struct Entry{Graph g;vector<int> c;};map<vector<int>,vector<Entry>> buckets;size_t count=0;bool insert(const Graph&g){auto c=colors(g);auto& v=buckets[key(g,c)];for(auto& e:v)if(iso(g,e.g,c,e.c))return false;v.push_back({g,c});count++;return true;}};
void cores(){vector<Graph> reps(1);for(int n=1;n<=11;n++){Census seen;vector<Graph> next;for(auto base:reps)for(U m=0;m<(1u<<(n-1));m++){Graph g=base;g.n=n;for(int i=0;i<n-1;i++)if(m>>i&1)g.join(i,n-1);if(has(g,4)||!seen.insert(g))continue;next.push_back(g);vector<Graph> queue{g};for(size_t i=0;i<queue.size();i++)for(int v=0;v<n;v++){Graph h=complement_at(queue[i],v);if(seen.insert(h))queue.push_back(h);}if(n==9||n==10){vector<string> targets=n==9?vector<string>{"H_Chb}}","HAgrCnM"}:vector<string>{"I_Chb}}~w"};bool matched=false;for(auto s:targets){Graph target=read6(s);for(auto&h:queue)if(iso(h,target,colors(h),colors(target))){cout<<"core "<<s<<" orbit size "<<queue.size()<<"\n";matched=true;break;}}assert(matched);}}cout<<"n "<<n<<" classes "<<next.size()<<" iso "<<seen.count<<endl;if(n==9)assert(next.size()==2&&seen.count==588);if(n==10)assert(next.size()==1&&seen.count==6);if(n==11)assert(next.empty());reps=move(next);}}
// Compatibility by direct image-space enumeration rather than kernel signatures.
using Bits=bitset<1024>;
vector<Bits> compatible(const Graph&g){int N=1<<g.n;vector<Bits> adj(N);Bits all;for(int i=0;i<N;i++)all.set(i);for(auto&b:adj)b=all;for(U S=0;S<U(N);S++)if(wt(S)>=3)for(U D=S;;D=(D-1)&S){Basis b;for(int i=0;i<g.n;i++)if(S>>i&1)b.add((g.a[i]&S)^(D&(1u<<i)));assert(wt(S)-b.rank<=3);if(wt(S)-b.rank==3){vector<U> image{0};for(U row:b.b)if(row){size_t n=image.size();for(size_t j=0;j<n;j++)image.push_back(image[j]^row);}U outside=(N-1)^S;Bits bad;vector<int> list;for(U x:image)for(U y=outside;;y=(y-1)&outside){bad.set(x|y);list.push_back(x|y);if(!y)break;}assert(list.size()==size_t(N/8));for(int i:list)adj[i]&=~bad;}if(!D)break;}
 long long edges=0;int md=0,repeatable=0;for(int i=0;i<N;i++){repeatable+=adj[i][i];adj[i].reset(i);edges+=adj[i].count();md=max(md,(int)adj[i].count());}if(g.n==10)assert(repeatable==0);cout<<"compat "<<edges/2<<" maxdeg "<<md<<" repeatable "<<repeatable<<endl;return adj;}
using Cov=bitset<128>;
struct Ext {
 Graph core;vector<Bits> adj;array<U,512> ax{};array<Cov,512> cov{};array<Cov,4> req{};array<int,5> mask{};
 array<vector<pair<int,int>>,512> low;array<array<Bits,32>,32> by_external{};array<array<U,5>,512> boards{};
 long long tuples=0,both=0,sets=0,graphs=0;bool do_boards;
 Ext(string s,bool b):core(read6(s)),adj(compatible(core)),do_boards(b){int z=0;for(int x=0;x<512;x++){for(int i=0;i<9;i++)if(x>>i&1)ax[x]^=core.a[i];int w=wt(x|ax[x]);if(x&&w<6){assert(w>=3&&z<128);req[6-w].set(z);for(int a=0;a<512;a++)if(par(x&a))cov[a].set(z);z++;}}cout<<"core low inputs "<<z<<endl;if(!b)return;
 for(int s=0;s<512;s++){for(int x=0;x<512;x++){int h=wt(x|(ax[x]^s));if(h<6)low[s].emplace_back(x,h);}sort(low[s].begin(),low[s].end(),[](auto a,auto b){return a.second<b.second;});}
 // Omit edge 0--1, since complementing at distinguished vertex toggles all 10 board edges.
 for(int j=0;j<512;j++){int bit=0;for(int y=1;y<5;y++)for(int x=0;x<y;x++){if(x==0&&y==1)continue;if(j>>bit&1){boards[j][x]|=1u<<y;boards[j][y]|=1u<<x;}bit++;}for(U T=1;T<32;T++){U v=0;for(int i=0;i<5;i++)if(!(T>>i&1)&&par(boards[j][i]&T))v|=1u<<i;by_external[T][v].set(j);}}
 }
 U cross(U x){U p=0;for(int i=0;i<5;i++)if(par(x&mask[i]))p|=1u<<i;return p;}
 void verify_board(int j){Graph g=core;g.n=15;for(int i=0;i<5;i++){g.join(14,9+i);for(int x=0;x<9;x++)if(mask[i]>>x&1)g.join(x,9+i);for(int k=0;k<i;k++)if(boards[j][i]>>k&1)g.join(9+i,9+k);} // full direct check of both independent invariants
 for(U x=1;x<(1u<<15);x++)if(wt(x)<6){U z=0;for(U s=x;s;s&=s-1)z^=g.a[__builtin_ctz(s)];assert(wt(x|z)>=6);}assert(has(g,5));graphs++;}
 void test_boards(){for(auto [x,h]:low[0])if(x&&h+1+5-wt(cross(x))<6)return;both++;Bits viable;for(int i=0;i<512;i++)viable.set(i);
 for(int t=5;t>=1;t--)for(U T=1;T<32;T++)if(wt(T)==t){U sum=0;for(int i=0;i<5;i++)if(T>>i&1)sum^=mask[i];U outside=31^T;U allowed=0;for(U u=outside;;u=(u-1)&outside){allowed|=1u<<u;if(!u)break;}
  for(auto [x,h]:low[sum]){if(h+t+(t&1)>=6)break;U p=cross(x);U old=allowed;for(U a=old;a;a&=a-1){U u=__builtin_ctz(a);int c=wt((u^p)&outside);int w0=h+t+(t&1)+c,w1=h+t+1+5-t-c;if(w0<6||w1<6)allowed&=~(1u<<u);}if(!allowed)return;}
  Bits support;for(U a=allowed;a;a&=a-1)support|=by_external[T][__builtin_ctz(a)];viable&=support;if(viable.none())return;
 }sets++;for(int j=0;j<512;j++)if(viable[j])verify_board(j);}
 void visit(Bits avail,int depth,array<Cov,4> hits){int rem=5-depth;for(int t=1;t<=3;t++)if(t>rem&&(req[t]&~hits[t-rem]).any())return;if(!rem){tuples++;if(do_boards)test_boards();return;}for(int a=0;a<512;a++)if(avail[a]){if(avail.count()<(size_t)rem)return;avail.reset(a);mask[depth]=a;auto next=hits;for(int j=3;j>=2;j--)next[j]|=hits[j-1]&cov[a];next[1]|=cov[a];visit(avail&adj[a],depth+1,next);}}
 void run(){Bits P;for(int i=0;i<512;i++)P.set(i);visit(P,0,{});cout<<"tuples "<<tuples<<" both "<<both<<" masksets "<<sets<<" boards "<<graphs<<endl;}
};
int main(int argc,char**argv){string mode=argc>1?argv[1]:"all";if(mode=="all"||mode=="cores")cores();if(mode=="all"||mode=="lower"){Graph g;g.n=14;for(int i=0;i<14;i++)for(int j=i+1;j<14;j++){int d=min(j-i,14-(j-i));if(d==1||d==3||d==4)g.join(i,j);}assert(has(g,4)&&!has(g,5));cout<<"lower witness checked"<<endl;}if(mode=="all"||mode=="upper"){auto adj=compatible(read6("I_Chb}}~w"));for(auto a:adj)assert(a.count()<=2);auto A=new Ext("H_Chb}}",false);A->run();assert(A->tuples==0);delete A;auto B=new Ext("HAgrCnM",true);B->run();assert(B->tuples==406134&&B->both==221076&&B->sets==2481&&B->graphs==2634);delete B;}}
