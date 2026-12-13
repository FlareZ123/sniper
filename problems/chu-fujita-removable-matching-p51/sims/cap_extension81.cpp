#include <sstream>
#define main bridge_main
#include "bridge_atoms81.cpp"
#undef main
#define main nested_main
#include "nested_caps81.cpp"
#undef main
// Exact all-active connected signature after substituting one cap at v in B-r.
// A local state of the cap is contracted to one virtual node per block; all
// edges incident to these nodes are mandatory. Virtual nodes contribute no
// leaf cost (that is already counted by the child's signature).
struct Outside{
 Graph q;array<Mask,MAX> forced{};Mask virt=0,stubs=0;array<int,MAX> order{},p{},sz{},prev{};array<Mask,MAX> later{};array<int,MAX+1> future{};vector<int> undo;uint64_t nodes=0;
 int root(int v){while(p[v]!=v)v=p[v];return v;}
 bool join(int x,int y){x=root(x);y=root(y);if(x==y)return false;if(sz[x]<sz[y])swap(x,y);p[y]=x;sz[x]+=sz[y];undo.push_back(y);return true;}
 void rollback(size_t z){while(undo.size()>z){int y=undo.back();undo.pop_back();sz[p[y]]-=sz[y];p[y]=y;}}
 bool rec(int i,int qomit,int budget){nodes++;if(qomit<0||qomit>future[i]||budget<0)return false;if(i==q.n)return qomit==0;int v=order[i];Mask a=later[v],opt=a&~forced[v];int old=prev[v];for(int leaf=0;leaf<=1;leaf++)if(leaf<=budget)for(Mask s=opt;;s=(s-1)&opt){int aug=cnt(q.a[v])-cnt(s)-old+bool(stubs&B(v));if(aug>=1&&bool(aug==1&&!(virt&B(v)))==bool(leaf)&&cnt(s)<=qomit&&qomit-cnt(s)<=future[i+1]){size_t z=undo.size();bool ok=true;for(Mask t=a^s;t;t&=t-1)if(!join(v,bit(t))){ok=false;break;}if(ok){for(Mask t=s;t;t&=t-1)prev[bit(t)]++;if(rec(i+1,qomit-cnt(s),budget-leaf))return true;for(Mask t=s;t;t&=t-1)prev[bit(t)]--;}rollback(z);}if(!s)break;}return false;}
 bool init(const Graph&g,int r,int v,int state){array<int,MAX> mapv{};mapv.fill(-1);for(int i=0;i<g.n;i++)if(i!=r&&i!=v){mapv[i]=q.n++;if(g.a[i]&B(r))stubs|=B(mapv[i]);}array<int,3> port{},node{};node.fill(-1);int z=0;for(Mask a=g.a[v];a;a&=a-1)port[z++]=bit(a);assert(z==3);for(int b:S[state].blocks){int u=q.n++;virt|=B(u);for(int j=0;j<3;j++)if(b>>j&1)node[j]=u;}for(int j=0;j<3;j++){int x=port[j],u=node[j];if(x==r){if(u<0)return false;stubs|=B(u);}else if(u>=0){int w=mapv[x];add(q,u,w);forced[u]|=B(w);forced[w]|=B(u);}}
 for(auto[x,y]:edges(g))if(x!=r&&x!=v&&y!=r&&y!=v)add(q,mapv[x],mapv[y]);
 Mask left=B(q.n)-1;for(int i=0;i<q.n;i++){int v0=-1,mn=5;for(Mask a=left;a;a&=a-1){int u=bit(a),d=cnt(q.a[u]&left);if(d<mn){mn=d;v0=u;}}assert(v0>=0);order[i]=v0;left^=B(v0);later[v0]=q.a[v0]&left;future[i]=cnt(later[v0]);}for(int i=q.n-1;i>=0;i--)future[i]+=future[i+1];return true;}
 bool feasible(int k){undo.clear();prev.fill(0);for(int i=0;i<q.n;i++){p[i]=i;sz[i]=1;}return rec(0,future[0]-q.n+1,k);}
};
// Profiles are taken literally from the atom census, with minimum atom order
// at which a given canonical profile occurs. O is handled analytically.
struct Prof{int n;Sig s;vector<Sig> ors;};
int main(int argc,char**argv){assert(argc==2);ifstream in(argv[1]);vector<Prof> types;string tag,skip,sig;int m;uint64_t c;while(in>>tag>>m>>skip>>c>>sig){assert(tag=="PROFILE"&&skip=="count");replace(sig.begin(),sig.end(),',',' ');istringstream ss(sig);Sig s;for(int&i:s)assert(ss>>i);bool seen=false;for(auto&t:types)if(t.s==s){t.n=min(t.n,m+1);seen=true;}if(!seen)types.push_back({m+1,s,orient(s)});}
 uint64_t cases=0,roots=0,fail=0,nodes=0;map<int,uint64_t> checked,bad;
 int n;while(cin>>n){Graph g;g.n=n;for(int i=0;i<3*n/2;i++){int a,b;cin>>a>>b;add(g,a,b);}bool need=false;for(auto&t:types)if(t.n+n<=28)need=true;if(!need)continue;for(int r=0;r<n;r++)for(int v=0;v<n;v++)if(r!=v){roots++;Sig w{};w.fill(2);for(int s=0;s<14;s++){bool useful=false;for(auto&t:types)if(t.n+n<=28)for(auto&o:t.ors)if(o[s]<=1)useful=true;if(!useful)continue;Outside x;if(!x.init(g,r,v,s))continue;if(x.feasible(0))w[s]=0;else if(x.feasible(1))w[s]=1;nodes+=x.nodes;}for(auto&t:types)if(t.n+n<=28)for(auto&o:t.ors){cases++;checked[n]++;int best=INF;for(int s=0;s<14;s++)best=min(best,o[s]+w[s]);if(best>1){bad[n]++;fail++;if(fail<=30){cout<<"FAIL B "<<n<<" r "<<r<<" v "<<v<<" A "<<t.n<<" profile ";for(int x:o)cout<<x<<",";cout<<" graph ";writeGraph(cout,g);cout.flush();}}}}}
 for(auto&[n0,num]:checked)cout<<"EXTENSION B "<<n0<<" cases "<<num<<" fail "<<bad[n0]<<"\n";cout<<"TOTAL roots "<<roots<<" cases "<<cases<<" fail "<<fail<<" nodes "<<nodes<<endl;return fail?1:0;}
