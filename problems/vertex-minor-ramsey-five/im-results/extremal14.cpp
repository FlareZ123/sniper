#define main upper15_main
#include "upper15.cpp"
#undef main
#include <fstream>
#include <unordered_set>
bool has(G g,int k){while(g.alive){int v=-1,d=100;for(U t=g.alive;t;t&=t-1){int i=__builtin_ctz(t),x=pc(g.a[i]&g.alive);if(x<d){v=i;d=x;}}if(d==0){del(g,v);if(--k<=0)return true;continue;}if(pc(g.alive)<=k)return false;int w=__builtin_ctz(g.a[v]&g.alive);G h=g;del(h,v);if(has(h,k))return true;h=g;lc(h,v);del(h,v);if(has(h,k))return true;lc(g,v);lc(g,w);lc(g,v);del(g,v);return has(g,k);}return k<=0;}
string graph6(G g){int n=pc(g.alive);string s(1,n+63);int k=0,b=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++){b=(b<<1)|((g.a[i]>>j)&1);if(++k==6){s+=char(b+63);k=b=0;}}if(k)s+=char((b<<(6-k))+63);return s;}
using Lin=array<U,10>;struct LinHash{size_t operator()(const Lin&a)const{size_t h=0;for(U v:a)h=h*1000003+v;return h;}};
U app(const Lin&t,U x){U r=0;for(U w=x;w;w&=w-1)r^=t[__builtin_ctz(w)];return r;}
Lin compose(const Lin&a,const Lin&b,int h){Lin c{};for(int i=0;i<h;i++)c[i]=app(a,b[i]);return c;}
vector<vector<U>> groupmaps(const string&core,int h){ifstream f("group-"+core+".txt");assert(f.good());vector<Lin>gens;while(true){Lin g{};if(!(f>>g[0]))break;for(int i=1;i<h;i++)f>>g[i];gens.push_back(g);}Lin id{};for(int i=0;i<h;i++)id[i]=1u<<i;vector<Lin> group{id};unordered_set<Lin,LinHash> seen{id};for(size_t i=0;i<group.size();i++)for(auto g:gens){auto t=compose(g,group[i],h);if(seen.insert(t).second)group.push_back(t);}vector<vector<U>>maps;for(auto g:group){vector<U>p(1<<h);for(U x=1;x<(1u<<h);x++)p[x]=p[x&(x-1)]^g[__builtin_ctz(x)];maps.push_back(move(p));}cout<<"group "<<maps.size()<<endl;return maps;}
using C2=bitset<1024>;
struct Ext {
 int n,h,k,d,Q,Wmask,boards_n;G H;string core;vector<B> adj,sig;vector<C2> cov;array<C2,6> req{},forbid{};vector<U> ax;vector<vector<pair<int,int>>>low;int m[5]{},Bmat[1024][5]{},edgeidx[5][5]{};vector<B> allowed;vector<vector<U>>maps;long long raw=0,tuples=0,full=0,distok=0,avoid=0;bool possible=true;ostream &out;
 Ext(int n0,string s,ostream &o):n(n0),h(s[0]-63),k(n-h-1),d(k+1),Q(1<<h),Wmask((1<<k)-1),boards_n(1<<(k*(k-1)/2)),H(read6(s)),core(s),cov(Q),ax(Q),low(Q),allowed((1<<k)*(1<<k)*7),out(o){
  cout<<"core "<<s<<" k "<<k<<" d "<<d<<endl;assert(k>=2&&k<=5);sig=signatures(H,h);adj=compatibility(sig);
  for(int x=1;x<Q;x++){ax[x]=ax[x&(x-1)]^H.a[__builtin_ctz(x)];int w=pc(x|ax[x]);if(d-w>min(k,w)){possible=false;cout<<"impossible core weight "<<w<<endl;return;}if(w<d)req[d-w].set(x);if(w<k)forbid[w+1].set(x);if(w<max(k,d))for(int a=0;a<Q;a++)if(par(x&a))cov[a].set(x);}
  for(int a=0;a<Q;a++){for(int x=0;x<Q;x++){int w=pc(x|(ax[x]^a));if(w<d)low[a].push_back({x,w});}sort(low[a].begin(),low[a].end(),[](auto x,auto y){return x.second<y.second;});}
  maps=groupmaps(core,h);int e=0;for(int i=0;i<k;i++)for(int j=0;j<i;j++)edgeidx[i][j]=edgeidx[j][i]=e++;
  for(int b=0;b<boards_n;b++)for(int i=0;i<k;i++)for(int j=0;j<k;j++)if(i!=j&&(b>>edgeidx[i][j]&1))Bmat[b][i]|=1<<j;
  for(int W=1;W<=Wmask;W++){int L=k-pc(W),odd=pc(W)%2;for(int b=0;b<boards_n;b+=2){int z=0;for(int j=0;j<k;j++)if(par(Bmat[b][j]&W))z|=1<<j;for(int p=0;p<=Wmask;p++){int c=pc((p^z)&(Wmask^W));for(int r=0;r<=d;r++)if(c>=r&&L-c>=r-(odd?0:1))allow(W,p,r).set(b);}}}
 }
 B&allow(int W,int p,int r){return allowed[(W*(Wmask+1)+p)*7+r];}
 void test(int board){G g=H;g.alive=(1u<<n)-1;for(int i=0;i<k;i++){edge(g,h,h+1+i);for(int j=0;j<h;j++)if(m[i]>>j&1)edge(g,j,h+1+i);for(int j=0;j<i;j++)if(Bmat[board][i]>>j&1)edge(g,h+1+i,h+1+j);}distok++;if(!has(g,5)){avoid++;out<<graph6(g)<<'\t'<<k<<'\t'<<core<<'\n';} }
 void checkboards(){raw++;for(size_t j=1;j<maps.size();j++){int a[5];for(int i=0;i<k;i++)a[i]=maps[j][m[i]];sort(a,a+k);if(lexicographical_compare(a,a+k,m,m+k))return;}tuples++;B cand;for(int b=0;b<boards_n;b+=2)cand.set(b);int xorw[32]{};for(int W=1;W<=Wmask;W++)xorw[W]=xorw[W&(W-1)]^m[__builtin_ctz(W)];for(int t=k;t>=1;t--)for(int W=1;W<=Wmask;W++)if(pc(W)==t){int limit=d-t-(t%2);for(auto [x,w]:low[xorw[W]]){int r=limit-w;if(r<=0)break;int p=0;for(int j=0;j<k;j++)p|=par(x&m[j])<<j;cand&=allow(W,p,r);if(cand.none())return;}}full++;for(int b=0;b<boards_n;b+=2)if(cand[b])test(b);}
 void dfs(B P,int depth,array<C2,6> hit){for(int r=1;r<=k;r++){if((forbid[r]&hit[r]).any())return;int t=r-(k-depth);if(t>0&&(req[r]&~hit[t]).any())return;}if(depth==k){checkboards();return;}for(int v=0;v<Q;v++)if(P[v]){if(P.count()<unsigned(k-depth))return;P.reset(v);bool good=true;for(int i=0;i<depth&&good;i++)for(int j=0;j<i;j++)if((sig[v^m[i]]&sig[v^m[j]]).any()){good=false;break;}if(!good)continue;m[depth]=v;auto hh=hit;for(int r=k;r>=2;r--)hh[r]|=hh[r-1]&cov[v];hh[1]|=cov[v];dfs(P&adj[v],depth+1,hh);}}
 void run(){if(possible){B P;for(int i=0;i<Q;i++)P.set(i);dfs(P,0,{});}cout<<"core "<<core<<" raw "<<raw<<" tuples "<<tuples<<" sets with boards "<<full<<" boards "<<distok<<" avoiders "<<avoid<<endl;}
};
int main(int argc,char**argv){int n=14;ofstream out("extremal14.tsv");vector<string> cores={"I_Chb}}~w","H_Chb}}","HAgrCnM","G_Ch`{","G_Chb{","GKCiSK","GGaPqw","G_Cjdw","G@UBJ{","G@Q^Fo","G@Q^Fs","GAdd@{","G@UeF{"};for(auto core:cores){if(argc>1&&core!=argv[1])continue;auto s=make_unique<Ext>(n,core,out);s->run();}}
