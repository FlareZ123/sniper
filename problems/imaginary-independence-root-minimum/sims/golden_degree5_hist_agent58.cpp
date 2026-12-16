// Exact neighborhood-shape histogram generation and support replay.
#define main degree5_base_unused_main
#include "golden_degree5_agent58.cpp"
#undef main
#include <set>
#include <map>
namespace census {
using namespace std;using U=uint64_t;using A=array<int,10>;
int pc(int a){return __builtin_popcount((unsigned)a);}
A adj(int n,U z){A a{};int j=0;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++,j++)if(z>>j&1){a[u]|=1<<v;a[v]|=1<<u;}return a;}
U code(int n,const A&a,const vector<int>&p){int j=0;U z=0;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++,j++)if(a[p[u]]>>p[v]&1)z|=U(1)<<j;return z;}
U canon(int n,const A&a){vector<int>p(n);iota(p.begin(),p.end(),0);sort(p.begin(),p.end(),[&](int u,int v){return pc(a[u])!=pc(a[v])?pc(a[u])<pc(a[v]):u<v;});vector<pair<int,int>>gs;for(int i=0;i<n;){int j=i+1;while(j<n&&pc(a[p[j]])==pc(a[p[i]]))j++;gs.emplace_back(i,j);i=j;}U z=~U(0);auto rec=[&](auto&&self,int g)->void{if(g==(int)gs.size()){z=min(z,code(n,a,p));return;}auto[i,j]=gs[g];do{self(self,g+1);}while(next_permutation(p.begin()+i,p.begin()+j));};rec(rec,0);return z;}
int cmap[6][1024];vector<pair<int,int>>types;
void init(){for(int n=0;n<=5;n++){map<U,int>seen;int m=n*(n-1)/2;for(U e=0;e<(U(1)<<m);e++){A a=adj(n,e);vector<int>p(n);iota(p.begin(),p.end(),0);U z=e;do{z=min(z,code(n,a,p));}while(next_permutation(p.begin(),p.end()));auto it=seen.find(z);if(it==seen.end()){int id=types.size();types.push_back({n,(int)z});it=seen.emplace(z,id).first;}cmap[n][e]=it->second;}}}
int clique(int n,const A&a){int best=0;auto rec=[&](auto&&self,int mask,int k)->void{best=max(best,k);while(mask){if(k+pc(mask)<=best)return;int v=__builtin_ctz((unsigned)mask);mask^=1<<v;self(self,mask&a[v],k+1);}};rec(rec,(1<<n)-1,0);return best;}
int rootshape(int v,const A&a){vector<int>p;for(int u=0;u<10;u++)if(a[v]>>u&1)p.push_back(u);int n=p.size();assert(n<=5);return cmap[n][code(n,a,p)];}
void run(int N){assert(N<=9);init();cerr<<"types "<<types.size()<<endl;for(int i=0;i<(int)types.size();i++)cout<<"T "<<i<<' '<<types[i].first<<' '<<types[i].second<<'\n';set<U>cur{0};vector<int>tc;for(auto [k,z]:types)tc.push_back(1+clique(k,adj(k,z)));for(int n=1;n<=N;n++){set<U>next;map<array<uint8_t,53>,U> hs;auto record=[&](const A&a){array<uint8_t,53> h{};for(int u=0;u<n;u++)h[rootshape(u,a)]++;if(hs.find(h)==hs.end()){vector<int>p(n);iota(p.begin(),p.end(),0);hs.emplace(h,code(n,a,p));}};uint64_t total=0;for(U e:cur){A a=adj(n-1,e);for(int mask=0;mask<(1<<(n-1));mask++){if(pc(mask)>5)continue;a[n-1]=mask;for(int u=0;u<n-1;u++){a[u]&=~(1<<(n-1));if(mask>>u&1)a[u]|=1<<(n-1);}int D=0;for(int u=0;u<n;u++)D=max(D,pc(a[u]));if(D>5)continue;total++;if(n<N)next.insert(canon(n,a));else record(a);}}cur=move(next);cerr<<n<<" graphs "<<cur.size()<<" raw "<<total<<endl; if(n<5)continue;if(n<N)for(U e:cur)record(adj(n,e));cerr<<n<<" hist "<<hs.size()<<endl;for(auto&[h,e]:hs){int cap=0;for(int i=0;i<(int)h.size();i++)if(h[i])cap=max(cap,tc[i]);cout<<"H "<<n<<' '<<cap<<' '<<e;for(int i=0;i<(int)h.size();i++)if(h[i])cout<<' '<<i<<':'<<int(h[i]);cout<<'\n';}}
}

}

int shapecode(const Shape&f){int z=0,j=0;for(int u=0;u<f.k;u++)for(int v=u+1;v<f.k;v++,j++)if(find(f.ss.begin(),f.ss.end(),(1<<u)|(1<<v))!=f.ss.end())z|=1<<j;return z;}
int main(int argc,char**argv){
 if(argc==3&&string(argv[1])=="hist"){census::run(atoi(argv[2]));return 0;}
 assert(argc==1);
 B[0][0]={1,0,0,0};for(int d=1;d<32;d++)B[0][d]=add(B[0][d-1],X(B[0][d-1]));for(int j=1;j<7;j++)for(int d=0;d<32;d++)B[j][d]=X(B[j-1][d]);for(int k=0;k<=5;k++)shapes(k);
 int r,k,code;V w;while(cin>>r>>k>>code>>w[0]>>w[1]>>w[2]>>w[3]){
  assert(6<=r&&r<=29&&0<=k&&k<=5);for(auto v:w)assert(v>=-1000000000&&v<=1000000000);
  for(int j=1;j<=6;j++)for(int d=0;d<32;d++){Bscaled[j][d]=B[j][d];for(int i=0;i<4;i++)Bscaled[j][d][i]*=60/j;W[j][d]=dot(w,Bscaled[j][d]);}
  for(int j=1;j<=6;j++)for(int a=0;a<32;a++){Z best=INF;int arg=-1;for(int b=a;b<32;b++){if(W[j][b]<best){best=W[j][b];arg=b;}mn[j][a][b]=best;argmn[j][a][b]=arg;}}
  auto save=all[k];all[k].clear();for(auto&f:save)if(shapecode(f)==code)all[k].push_back(f);assert(all[k].size()==1);
  auto z=local(r,k,6,k,true);all[k]=move(save);assert(z.best<INF&&dot(w,z.res)==z.best);print(z.best);for(auto x:z.res)cout<<' '<<x;cout<<' '<<z.nodes<<endl;
 }
}
