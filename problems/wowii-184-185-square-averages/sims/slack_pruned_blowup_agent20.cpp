// Exact radius-two / far-triangle skeleton census.
// g++ -std=c++20 -O3 -march=native slack_pruned_blowup_agent20.cpp -o census
// Commands and exact checkpoints: ../im-results/slack-pruned-frontier-agent20.md
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <numeric>
#include <set>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint16_t;
constexpr int MAXN=15;
struct Graph{array<Mask,MAXN> a{}; bool operator==(const Graph&g)const{return a==g.a;} bool operator<(const Graph&g)const{return a<g.a;}};
struct Hash{size_t operator()(const Graph&g)const {size_t h=0xcbf29ce484222325ULL;for(auto a:g.a)h=(h^a)*0x100000001b3ULL;return h;}};
int pc(Mask m){return __builtin_popcount(unsigned(m));}
int first(Mask m){return __builtin_ctz(unsigned(m));}
Mask bit(int i){return Mask(1u<<i);}
Mask full(int n){return Mask((1u<<n)-1);}
void add(Graph &g,int i,int j){g.a[i]|=bit(j);g.a[j]|=bit(i);}
bool far_masks(const Graph &g,int n,array<Mask,MAXN>&f){bool center=false;Mask all=full(n);for(int i=0;i<n;i++){Mask r=g.a[i]|bit(i);for(Mask m=g.a[i];m;m&=m-1)r|=g.a[first(m)];f[i]=all^r;if(!f[i])center=true;}if(!center)return false;for(int i=0;i<n;i++)for(Mask m=f[i];m;m&=m-1)if(f[i]&f[first(m)])return true;return false;}
Graph canonical(const Graph &g,int n){array<int,MAXN> c{},nc{},ord{};vector<int> ds;for(int i=0;i<n;i++)ds.push_back(pc(g.a[i]));auto vals=ds;sort(vals.begin(),vals.end());vals.erase(unique(vals.begin(),vals.end()),vals.end());for(int i=0;i<n;i++)c[i]=lower_bound(vals.begin(),vals.end(),ds[i])-vals.begin();int k=vals.size();while(true){array<pair<int,uint64_t>,MAXN> sig{};for(int i=0;i<n;i++){uint64_t s=0;for(Mask m=g.a[i];m;m&=m-1)s+=uint64_t(1)<<(4*c[first(m)]);sig[i]={c[i],s};ord[i]=i;}sort(ord.begin(),ord.begin()+n,[&](int a,int b){return sig[a]<sig[b];});int j=0;nc[ord[0]]=0;for(int i=1;i<n;i++){if(sig[ord[i]]!=sig[ord[i-1]])j++;nc[ord[i]]=j;}if(j+1==k)break;c=nc;k=j+1;}
 vector<vector<int>> cells(k);for(int i=0;i<n;i++)cells[c[i]].push_back(i);array<int,MAXN> pos{},idx{};Graph best;best.a.fill(numeric_limits<Mask>::max());
 auto rec=[&](auto&&self,int cell,int offset)->void{if(cell==k){for(int i=0;i<n;i++)idx[pos[i]]=i;Graph out;for(int i=0;i<n;i++){Mask r=0;for(Mask m=g.a[pos[i]];m;m&=m-1)r|=bit(idx[first(m)]);out.a[i]=r;}if(out<best)best=out;return;}auto &v=cells[cell];bool twins=true;for(int x:v)if((g.a[x]^g.a[v[0]])&~(bit(x)|bit(v[0])))twins=false;do{copy(v.begin(),v.end(),pos.begin()+offset);self(self,cell+1,offset+v.size());if(twins)break;}while(next_permutation(v.begin(),v.end()));};rec(rec,0,0);return best;}
bool connected(const Graph&g,Mask m){if(!m)return false;Mask r=bit(first(m)),q=r;while(q){int v=first(q);q&=q-1;Mask z=g.a[v]&m&~r;r|=z;q|=z;}return r==m;}
bool bip(const Graph&g,Mask m){Mask left=m;while(left){Mask a=bit(first(left)),b=0,q=a;left^=a;while(q){int v=first(q);q&=q-1;Mask same=(a&bit(v))?a:b;if(g.a[v]&same)return false;Mask z=g.a[v]&left;left^=z;q|=z;if(a&bit(v))b|=z;else a|=z;}}return true;}
vector<vector<vector<Mask>>> masks_by_size(MAXN+1);
void init_masks(int n){if(!masks_by_size[n].empty())return;masks_by_size[n].resize(n+1);for(unsigned m=0;m<(1u<<n);m++)masks_by_size[n][pc(m)].push_back(m);}
int gamma_c(const Graph&g,int n){init_masks(n);Mask all=full(n);for(int k=1;k<=n;k++){for(Mask m:masks_by_size[n][k]){Mask cov=m;for(Mask a=m;a;a&=a-1)cov|=g.a[first(a)];if(cov==all&&connected(g,m))return k;}}abort();}
bool bip_at_least(const Graph&g,int n,int k){if(k<=0)return true;if(k>n)return false;init_masks(n);for(Mask m:masks_by_size[n][k])if(bip(g,m))return true;return false;}
int bipnum(const Graph&g,Mask allow){if(bip(g,allow))return pc(allow);int best=0;for(Mask m=allow;m;m=(m-1)&allow)if(pc(m)>best&&bip(g,m))best=pc(m);return best;}
int h(const Graph&g,int n,int cutoff){int ga=gamma_c(g,n);if(bip_at_least(g,n,ga+cutoff+1))return cutoff+1;for(int z=cutoff;z>=0;z--)if(bip_at_least(g,n,ga+z))return z;abort();}
bool true_twin_free(const Graph&g,int n){for(int i=0;i<n;i++)for(int j=0;j<i;j++)if((g.a[i]|bit(i))==(g.a[j]|bit(j)))return false;return true;}
using Set=unordered_set<Graph,Hash>;
struct Counts{uint64_t raw=0,far=0,unique=0,kept=0,boundary=0,pruned=0;};
Mask union_min_cds(const Graph&g,int n,int ga){Mask all=full(n),U=0;for(Mask m:masks_by_size[n][ga]){Mask cov=m;for(Mask z=m;z;z&=z-1)cov|=g.a[first(z)];if(cov==all&&connected(g,m))U|=m;}return U;}
vector<pair<Mask,Mask>> bip_parts(const Graph&g,Mask B){vector<pair<Mask,Mask>> out;Mask left=B;while(left){Mask a=bit(first(left)),b=0,q=a;left^=a;while(q){int v=first(q);q&=q-1;Mask z=g.a[v]&left;left^=z;q|=z;if(a&bit(v))b|=z;else a|=z;}if(a&&b)out.push_back({a,b});}return out;}
Set extend(const Set&prev,int n,int target,Counts&cnt){Set seen,out;array<Mask,MAXN> f{};int cutoff=target-n+2;for(const auto&a:prev){int ga=gamma_c(a,n-1),ba=bipnum(a,full(n-1));bool boundary=ba-ga==cutoff+1;Mask allowed=full(n-1);vector<vector<pair<Mask,Mask>>> obstacles;
 if(boundary){cnt.boundary++;allowed&=~union_min_cds(a,n-1,ga);if(!allowed)continue;for(Mask B:masks_by_size[n-1][ba])if(bip(a,B)){auto parts=bip_parts(a,B);bool possible=false;for(auto [l,r]:parts)if((l&allowed)&&(r&allowed)){possible=true;break;}if(!possible){allowed=0;break;}obstacles.push_back(move(parts));}if(!allowed)continue;}
 for(Mask m=allowed;m;m=(m-1)&allowed){cnt.raw++;if(boundary){bool possible=true;for(auto&parts:obstacles){bool has=false;for(auto [l,r]:parts)if((l&m)&&(r&m)){has=true;break;}if(!has){possible=false;break;}}if(!possible){cnt.pruned++;continue;}}
 Graph g=a;g.a[n-1]=m;for(Mask z=m;z;z&=z-1)g.a[first(z)]|=bit(n-1);if(!far_masks(g,n,f))continue;cnt.far++;auto can=canonical(g,n);if(!seen.insert(can).second)continue;cnt.unique++;if(h(can,n,cutoff)<=cutoff){out.insert(can);cnt.kept++;}}}return out;}
struct Result{int best184=16,best185=30;uint64_t eligible=0,cliques=0;array<uint64_t,MAXN+1> allowed{};};
void optimize(const Graph &g,int n,Result &R){array<Mask,MAXN> f{};assert(far_masks(g,n,f));int ga=gamma_c(g,n),b=bipnum(g,full(n));if(b-ga!=2)return;R.eligible++;int M=0,E0=0;Mask can=0;for(int i=0;i<n;i++)if(f[i]){M++;E0+=pc(f[i]);can|=bit(i);}E0/=2;
 vector<int>B(1<<n,-1);B[0]=b;
 auto eval=[&](Mask P){if(B[P]!=-1)return B[P];int v=first(P);(void)v;int val=0;Mask closed=P;for(Mask z=P;z;z&=z-1)closed|=g.a[first(z)];val=2*pc(P)+bipnum(g,full(n)&~closed);for(Mask z=P;z;z&=z-1){int i=first(z);assert(B[P^bit(i)]!=-1);val=max(val,B[P^bit(i)]);}return B[P]=val;};
 vector<Mask>cliques;auto enumerate=[&](auto&&self,Mask P,Mask C)->void{cliques.push_back(P);while(C){int i=first(C);C&=C-1;self(self,P|bit(i),C&f[i]);}};enumerate(enumerate,0,can);sort(cliques.begin(),cliques.end());
 for(Mask P:cliques){if(eval(P)>ga+2)continue;R.cliques++;R.allowed[pc(P)]++;array<int,MAXN>x{};int E=E0;for(int X=0;n+X<=max(R.best184,R.best185);X++){if(X){if(!P)break;int j=-1,score=-1000000;for(Mask z=P;z;z&=z-1){int i=first(z),s=pc(f[i])-x[i];if(s>score){j=i;score=s;}}E+=X-1+score;x[j]++;}int N=n+X,den184=(M+X)*(N-1),den185=N*(N-1);if((N<R.best184&&4*E>den184)||(N<R.best185&&4*E>den185)){if(N<R.best184&&4*E>den184){R.best184=N;cout<<"NEW 184 "<<N<<'\n';}if(N<R.best185&&4*E>den185){R.best185=N;cout<<"NEW 185 "<<N<<'\n';}cout<<"g ";for(int i=0;i<n;i++)cout<<g.a[i]<<',';cout<<" weights ";for(int i=0;i<n;i++)cout<<1+x[i]<<',';cout<<" gamma "<<ga<<" b "<<b<<" E "<<E<<" M "<<M+X<<" diffs "<<4*E-den184<<' '<<4*E-den185<<endl;}}}
}
void save(const string&p,const Set&S){vector<Graph>v(S.begin(),S.end());sort(v.begin(),v.end());ofstream f(p,ios::binary);uint64_t k=v.size();f.write((char*)&k,sizeof(k));f.write((char*)v.data(),v.size()*sizeof(Graph));assert(f.good());}
vector<Graph>load(const string&p){ifstream f(p,ios::binary);uint64_t k;f.read((char*)&k,sizeof(k));vector<Graph>v(k);f.read((char*)v.data(),v.size()*sizeof(Graph));assert(f.good());return v;}
void optimize_set(const Set&cls,int n,Result&R){uint64_t tf=0;for(auto&g:cls)if(true_twin_free(g,n)){tf++;optimize(g,n,R);}cout<<"opt n "<<n<<" classes "<<cls.size()<<" twinfree "<<tf<<" eligible cumulative "<<R.eligible<<" cliques "<<R.cliques<<" best "<<R.best184<<' '<<R.best185<<endl;}
int main(int argc,char**argv){string mode=argv[1];if(mode=="init"){int target=stoi(argv[2]),stop=stoi(argv[3]);assert(target<=MAXN&&stop<=target);Set cls;for(int z=0;z<2;z++){Graph g;add(g,0,1);add(g,0,4);add(g,0,5);add(g,2,4);add(g,3,5);if(z)add(g,4,5);if(h(g,6,target-6+2)<=target-6+2)cls.insert(canonical(g,6));}for(int n=6;n<=stop;n++){auto t=chrono::steady_clock::now();Counts cnt;if(n>6){auto next=extend(cls,n,target,cnt);if(n==7)for(int mask=0;mask<8;mask++){Graph g;for(int i=4;i<7;i++){add(g,0,i);add(g,i-3,i);}int z=0;for(int i=4;i<7;i++)for(int j=i+1;j<7;j++,z++)if(mask&(1<<z))add(g,i,j);if(h(g,7,target-7+2)<=target-7+2)next.insert(canonical(g,7));}cls=move(next);}cout<<"n "<<n<<" raw "<<cnt.raw<<" far "<<cnt.far<<" unique "<<cnt.unique<<" boundary "<<cnt.boundary<<" pruned "<<cnt.pruned<<" kept "<<cls.size()<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<endl;}save(argv[4],cls);}
else if(mode=="extend"){int target=stoi(argv[2]),n=stoi(argv[3]);auto v=load(argv[4]);size_t start=stoull(argv[6]),end=min<size_t>(v.size(),start+stoull(argv[7]));assert(start<=end);Set parents(v.begin()+start,v.begin()+end);Counts c;auto S=extend(parents,n,target,c);save(argv[5],S);cout<<"chunk "<<start<<".."<<end<<" raw "<<c.raw<<" far "<<c.far<<" unique "<<c.unique<<" boundary "<<c.boundary<<" pruned "<<c.pruned<<" kept "<<S.size()<<endl;}
else if(mode=="merge"){Set S;for(int i=3;i<argc;i++){auto v=load(argv[i]);S.insert(v.begin(),v.end());}save(argv[2],S);cout<<"merged "<<S.size()<<endl;}
else if(mode=="opt"){int n=stoi(argv[2]);auto v=load(argv[3]);Set S(v.begin(),v.end());Result R;R.best184=15;R.best185=20;optimize_set(S,n,R);cout<<"allowed ";for(auto a:R.allowed)cout<<a<<' ';cout<<endl;}
else abort();}
