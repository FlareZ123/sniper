#include <bits/stdc++.h>
using namespace std; using U=__uint128_t;
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int first(U x){uint64_t a=x;return a?__builtin_ctzll(a):64+__builtin_ctzll((uint64_t)(x>>64));}
U bit(int i){return U(1)<<i;}
struct Edge{int u,v,mask;};
struct Skel{int n; vector<int> B; array<int,5> labels;vector<Edge> es;};
vector<vector<vector<pair<int,int>>>> BLOCK(6);
void genblocks(){for(int d=3;d<=5;d++){vector<pair<int,int>> es;for(int u=0;u<d;u++)for(int v=u+1;v<d;v++)es.push_back({u,v});for(int z=0;z<(1<<es.size());z++){vector<U> adj(d);vector<pair<int,int>> E;for(int i=0;i<es.size();i++)if(z>>i&1){auto [u,v]=es[i];adj[u]|=bit(v);adj[v]|=bit(u);E.push_back(es[i]);}bool ok=true;for(int del=-1;del<d;del++){U mask=bit(d)-1;if(del>=0)mask^=bit(del);U seen=mask&-mask,todo=seen;while(todo){int u=first(todo);todo^=bit(u);U nw=adj[u]&mask&~seen;seen|=nw;todo|=nw;}if(seen!=mask){ok=false;break;}}if(ok)BLOCK[d].push_back(E);}}}
struct Graph{vector<U> adj;int newv(){adj.push_back(0);assert(adj.size()<128);return adj.size()-1;}void edge(int a,int b){assert(a!=b);adj[a]|=bit(b);adj[b]|=bit(a);} };
struct Result {uint64_t cnt=0,exact=0,fail=0;int worst=-100;};
int L;vector<pair<int,int>> PAIR;
// Compatibility clique existence. At each step select or omit one vertex.
bool clique_at_least(const vector<U>& C,U m,int k){if(k<=0)return true;if(pc(m)<k)return false;if(k==1)return m!=0;while(pc(m)>=k){int v=first(m);m^=bit(v);if(clique_at_least(C,m&C[v],k-1))return true;}return false;}
int greedy(const vector<U>& C,U m){int k=0;while(m){int best=-1,deg=-1;U p=m;while(p){int v=first(p);p^=bit(v);int d=pc(C[v]&m);if(d>deg){best=v;deg=d;}}++k;m&=C[best];}return k;}
vector<int> bfs(const Graph& g,int a){int n=g.adj.size();vector<int>d(n,-1);U m=bit(a),seen=m;for(int i=0;m;i++){U next=0;while(m){int v=first(m);m^=bit(v);d[v]=i;next|=g.adj[v];}m=next&~seen;seen|=m;}return d;}
void process(const Skel&s,const vector<int>&len,const vector<int>&ids,Result&r){int n=s.n;vector<bool>isB(n,false);for(int b:s.B)isB[b]=true;Graph g;vector<int>vs(n,-1);vector<vector<int>>ports(n);for(int v=0;v<n;v++)if(!isB[v])vs[v]=g.newv();vector<int>bal;for(int i=0;i<s.es.size();i++){auto [u,v,mask]=s.es[i];int l=len[i];if(l==0){assert(isB[u]||isB[v]);int a=vs[u]>=0?vs[u]:vs[v]>=0?vs[v]:g.newv();if(isB[u])ports[u].push_back(a);if(isB[v])ports[v].push_back(a);}else{int a=vs[u]>=0?vs[u]:g.newv(),b=vs[v]>=0?vs[v]:g.newv();if(isB[u])ports[u].push_back(a);if(isB[v])ports[v].push_back(b);for(int j=1;j<l;j++){int z=g.newv();g.edge(a,z);a=z;}g.edge(a,b);int p=__builtin_popcount(mask);if(p==2||p==3)bal.push_back(mask);}}
 for(int i=0;i<s.B.size();i++){int b=s.B[i];auto&p=ports[b];for(auto [u,v]:BLOCK[p.size()][ids[i]])g.edge(p[u],p[v]);}
 array<int,5>labels;for(int i=0;i<5;i++)labels[i]=vs[s.labels[i]];
 vector<vector<int>>D(g.adj.size());for(int a:labels)if(D[a].empty())D[a]=bfs(g,a);
 int sum=0;vector<int>cross;for(auto [i,j]:PAIR){int q=D[labels[i]][labels[j]]/L;sum+=q;bool ok=true;for(int m:bal)if(((m>>i)^(m>>j))%2==0){ok=false;break;}if(ok)cross.push_back(q);}assert(cross.size()>=4);sort(cross.rbegin(),cross.rend());int z=sum-cross[0]-cross[1];int need=1+(z+3)/4;
 ++r.cnt;if(need<=1){r.worst=max(r.worst,z);return;}
 int N=g.adj.size();vector<U>C(N);for(int a=0;a<N;a++){if(D[a].empty())D[a]=bfs(g,a);for(int b=0;b<N;b++)if(D[a][b]>=L)C[a]|=bit(b);}
 U all=bit(N)-1;int gr=greedy(C,all);if(gr>=need){r.worst=max(r.worst,z-4*(gr-1));return;}++r.exact;if(clique_at_least(C,all,need)){r.worst=max(r.worst,z-4*(need-1));return;}
 ++r.fail;cerr<<"FAIL L "<<L<<" n "<<n<<" gap at least "<<z-4*(need-2)<<" labels";for(int a:s.labels)cerr<<" "<<a;cerr<<" B";for(int a:s.B)cerr<<" "<<a;cerr<<" edges";for(auto e:s.es)cerr<<" "<<e.u<<","<<e.v;cerr<<" lengths";for(int a:len)cerr<<" "<<a;cerr<<" blocks";for(int a:ids)cerr<<" "<<a;cerr<<"\n";exit(1);}
int main(int argc,char**argv){L=atoi(argv[1]);int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):97;genblocks();assert(BLOCK[3].size()==1&&BLOCK[4].size()==10&&BLOCK[5].size()==238);for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)PAIR.push_back({i,j});int num;cin>>num;assert(num==97);Result all;for(int a=0;a<num;a++){Skel s;int k;cin>>s.n>>k;s.B.resize(k);for(int&b:s.B)cin>>b;for(int&v:s.labels)cin>>v;s.es.resize(s.n-1);vector<int>deg(s.n);for(auto&e:s.es){cin>>e.u>>e.v>>e.mask;++deg[e.u];++deg[e.v];}if(a<lo||a>=hi)continue;Result r;vector<int>len(s.es.size()),ids(k);function<void(int)>blockrec=[&](int i){if(i==k){process(s,len,ids,r);return;}for(int j=0;j<BLOCK[deg[s.B[i]]].size();j++){ids[i]=j;blockrec(i+1);}};function<void(int)>lenrec=[&](int i){if(i==len.size()){blockrec(0);return;}auto e=s.es[i];int low=(find(s.B.begin(),s.B.end(),e.u)!=s.B.end()||find(s.B.begin(),s.B.end(),e.v)!=s.B.end())?0:1;for(int j=low;j<=L;j++){len[i]=j;lenrec(i+1);}};lenrec(0);all.cnt+=r.cnt;all.exact+=r.exact;all.worst=max(all.worst,r.worst);if(a%10==0)cerr<<"skeleton "<<a<<" cnt "<<all.cnt<<" exact "<<all.exact<<"\n";}
cout<<"L "<<L<<" PASS "<<lo<<".."<<hi<<" cases "<<all.cnt<<" exact "<<all.exact<<" worst "<<all.worst<<"\n";}
