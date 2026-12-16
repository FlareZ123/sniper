#define main bridge_main
#include "bridge_atoms81.cpp"
#undef main
#define main nested_main
#include "nested_caps81.cpp"
#undef main
// Exact forest state feasibility with degree/leaf budget and rollback forest.
struct ForestSearch{
 const Graph&g;int r,m,e;array<int,MAX> order{},ord{},p{},sz{},label{},prev{},deg{};array<Mask,MAX> later{};array<int,MAX+1> future{};array<int,3> ports{};int k,omit,active=0;uint64_t nodes=0;vector<pair<int,int>> undo;
 ForestSearch(const Graph&h,int root):g(h),r(root),m(h.n-1),e(3*h.n/2-3){int j=0;for(Mask a=g.a[r];a;a&=a-1)ports[j++]=bit(a);assert(j==3);Mask left=(B(g.n)-1)^B(r);for(int i=0;i<m;i++){int v=-1,z=5;for(Mask a=left;a;a&=a-1){int u=bit(a),d=cnt(g.a[u]&left);if(d<z){v=u;z=d;}}assert(v>=0);order[i]=v;ord[v]=i;left^=B(v);later[v]=g.a[v]&left;deg[v]=cnt(g.a[v]&~B(r));future[i]=cnt(later[v]);}for(int i=m-1;i>=0;i--)future[i]+=future[i+1];assert(future[0]==e);}
 int root(int v){while(p[v]!=v)v=p[v];return v;}
 bool join(int x,int y){x=root(x);y=root(y);if(x==y|| (label[x]&&label[y]&&label[x]!=label[y]))return false;if(sz[x]<sz[y])swap(x,y);undo.emplace_back(y,label[x]);p[y]=x;sz[x]+=sz[y];label[x]|=label[y];return true;}
 void rollback(size_t z){while(undo.size()>z){auto[y,l]=undo.back();undo.pop_back();int x=p[y];sz[x]-=sz[y];label[x]=l;p[y]=y;}}
 bool rec(int i,int q,int cost){nodes++;if(q<0||q>future[i]||cost<0)return false;if(i==m){if(q)return false;for(int j=0;j<m;j++)if(p[order[j]]==order[j]&&!label[order[j]])return false;return true;}int v=order[i];Mask a=later[v];int old=prev[v];for(int leaf=0;leaf<=1;leaf++)if(leaf<=cost)for(Mask s=a;;s=(s-1)&a){int rd=cnt(s)+old,aug=deg[v]-rd+((active>>v)&1);if(aug>=1&&(aug==1)==bool(leaf)&&cnt(s)<=q&&q-cnt(s)<=future[i+1]){size_t z=undo.size();bool ok=true;for(Mask t=a^s;t;t&=t-1)if(!join(v,bit(t))){ok=false;break;}if(ok){for(Mask t=s;t;t&=t-1)prev[bit(t)]++;if(rec(i+1,q-cnt(s),cost-leaf))return true;for(Mask t=s;t;t&=t-1)prev[bit(t)]--;}rollback(z);}if(!s)break;}return false;}
 bool feasible(int s,int budget){undo.clear();prev.fill(0);label.fill(0);active=0;for(int i=0;i<g.n;i++){p[i]=i;sz[i]=1;}for(int i=0;i<(int)S[s].blocks.size();i++)for(int j=0;j<3;j++)if(S[s].blocks[i]>>j&1){label[ports[j]]=i+1;active|=B(ports[j]);}return rec(0,e-m+int(S[s].blocks.size()),budget);}
 Sig sig(){Sig a{};for(int i=0;i<14;i++){int z=max(0,2*int(S[i].blocks.size())-cnt(S[i].mask));while(z<m&&!feasible(i,z))z++;assert(z<m);a[i]=z;}return a;}
};
// For an atom, compute exact profiles of all roots. Hamiltonian full pair
// coverage allows skipping profiles dominated by O (only its finite entries matter).
bool hampair(const Graph&g,int r,int a,int b){Mask all=(B(g.n)-1)^B(r);function<bool(int,Mask)> rec=[&](int v,Mask todo){if(!todo)return v==b;if(v==b)return false;if(!(g.a[b]&(todo^B(b)))){if(cnt(todo)>1)return false;}Mask allowed=todo|B(v);for(Mask m=todo&~B(b);m;m&=m-1)if(cnt(g.a[bit(m)]&allowed)<2)return false;Mask x=g.a[v]&todo;for(;x;x&=x-1)if(rec(bit(x),todo^B(bit(x))))return true;return false;};return rec(a,all^B(a));}
int main(int argc,char**argv){bool ham=argc>1&&string(argv[1])=="all";uint64_t roots=0,skip=0,nodes=0;map<pair<int,Sig>,uint64_t> types;int n;while(cin>>n){Graph g;g.n=n;for(int i=0;i<3*n/2;i++){int a,b;cin>>a>>b;add(g,a,b);}for(int r=0;r<n;r++){roots++;if(ham){array<int,3> port{};int j=0;for(Mask a=g.a[r];a;a&=a-1)port[j++]=bit(a);assert(j==3);if(hampair(g,r,port[0],port[1])&&hampair(g,r,port[0],port[2])&&hampair(g,r,port[1],port[2])){skip++;continue;}}ForestSearch f(g,r);auto s=f.sig();assert(s[9]==(remmatch(g,r,1)?0:remmatch(g,r,3)?1:s[9]));nodes+=f.nodes;types[{n,canon(s)}]++;if(s[9]>=2){cout<<"DEFECT2 n="<<n<<" r="<<r<<" ";writeGraph(cout,g);cout.flush();}}}
 for(auto&[ns,c]:types){auto[n,s]=ns;cout<<"PROFILE "<<n-1<<" count "<<c<<" ";for(int x:s)cout<<x<<",";cout<<endl;}cerr<<"roots "<<roots<<" skip "<<skip<<" exact "<<roots-skip<<" nodes "<<nodes<<endl;}
