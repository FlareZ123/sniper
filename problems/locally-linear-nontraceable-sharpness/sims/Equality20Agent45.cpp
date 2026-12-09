// Exact n=20 equality-class census by ribbon-core chains; Agent 45.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <stdexcept>
#include <string>
#include <tuple>
#include <utility>
#include <vector>
using namespace std;
using U=uint32_t;
int pc(U x){return __builtin_popcount(x);} int ct(U x){return __builtin_ctz(x);} U bit(int i){return U(1)<<i;}
struct G{
 int n; array<U,20>a{}; G(int n=0):n(n){}
 void add(int x,int y){if(x==y)throw runtime_error("loop");a[x]|=bit(y);a[y]|=bit(x);}
 void tri(int x,int y,int z){add(x,y);add(y,z);add(z,x);}
 bool adj(int x,int y)const{return a[x]&bit(y);} int m()const{int s=0;for(int i=0;i<n;++i)s+=pc(a[i]);return s/2;}
 U reach(int v,U allowed)const{U s=0,q=bit(v);while(q){int x=ct(q);q^=bit(x);if(s&bit(x))continue;s|=bit(x);q|=a[x]&allowed&~s;}return s;}
 bool local(int minDeg)const{for(int v=0;v<n;++v){U p=a[v];if(pc(p)<minDeg)return false;int ones=0;for(U q=p;q;q&=q-1){int d=pc(a[ct(q)]&p);if(d<1||d>2)return false;ones+=d==1;}if(ones!=2||reach(ct(p),p)!=p)return false;}return reach(0,bit(n)-1)==bit(n)-1;}
 void ear(int u,int v){int w=n++;add(u,w);add(v,w);}
};
struct Bdy{vector<pair<int,int>>edges;array<int,20>color{};int b=0;vector<int>lens;U favorable=0;};
Bdy boundary(const G&g){Bdy b;array<U,20>adj{};b.color.fill(-1);for(int u=0;u<g.n;++u)for(int v=u+1;v<g.n;++v)if(g.adj(u,v)&&pc(g.a[u]&g.a[v])==1){b.edges.emplace_back(u,v);adj[u]|=bit(v);adj[v]|=bit(u);}for(int i=0;i<g.n;++i){if(pc(adj[i])!=2)throw runtime_error("boundary not 2-factor");if(b.color[i]>=0)continue;int j=i,len=0;do{b.color[j]=b.b;++len;U q=adj[j];int nxt=-1;for(;q;q&=q-1)if(b.color[ct(q)]<0)nxt=ct(q);if(nxt<0)break;j=nxt;}while(true);b.b++;b.lens.push_back(len);}sort(b.lens.begin(),b.lens.end());if(b.b!=3||b.lens.front()<4)throw runtime_error("boundary wrong");array<U,20>colors{};for(int i=0;i<g.n;++i)for(U q=g.a[i];q;q&=q-1)if(b.color[i]!=b.color[ct(q)])colors[i]|=bit(b.color[ct(q)]);for(int j=0;j<(int)b.edges.size();++j){auto[u,v]=b.edges[j];U X=colors[u],Y=colors[v];if(X&&Y&&pc(X|Y)>=2)b.favorable|=bit(j);}return b;}
// All possible first/last orderings of a triangle give a canonical full adjacency code.
// A labeled triangle determines deterministic propagation along internal edges.
string canon(const G&g){string best;for(int i=0;i<g.n;++i)for(U q=g.a[i];q;q&=q-1){int j=ct(q);for(U t=g.a[i]&g.a[j];t;t&=t-1){int k=ct(t);array<int,20>ord{},lab;lab.fill(-1);ord[0]=i;ord[1]=j;ord[2]=k;lab[i]=0;lab[j]=1;lab[k]=2;int n=3;while(n<g.n){int old=n;for(int v=1;v<n;++v)for(int u=0;u<v;++u)if(g.adj(ord[u],ord[v])){U c=g.a[ord[u]]&g.a[ord[v]];int seen=0,un=-1,cnt=0;for(;c;c&=c-1){int w=ct(c);if(lab[w]<0){un=w;++cnt;}else ++seen;}if(seen&&cnt==1){lab[un]=n;ord[n++]=un;}}if(n==old)throw runtime_error("canonical propagation stalled");}string s;for(int v=1;v<g.n;++v)for(int u=0;u<v;++u)s+=g.adj(ord[u],ord[v])?'1':'0';if(best.empty()||s<best)best=s;}}return best;}
string edges(const G&g){string s;for(int u=0;u<g.n;++u)for(int v=u+1;v<g.n;++v)if(g.adj(u,v))s+=to_string(u)+","+to_string(v)+" ";return s;}
// Exact DFS. Sound residual degree and connectivity prunes. Positive witness checked.
uint64_t nodes=0;
bool findpath(const G&g,vector<int>&path){array<int,20>p{};auto rec=[&](auto&&self,int v,U rem,int d)->bool{++nodes;p[d]=v;if(!rem)return true;U ch=g.a[v]&rem;if(!ch)return false;int leaves=0;U allowed=rem|bit(v);for(U q=rem;q;q&=q-1){int s=pc(g.a[ct(q)]&allowed);if(!s||(s==1&&++leaves>1))return false;}if(g.reach(v,allowed)!=allowed)return false;while(ch){int w=-1,m=100;for(U q=ch;q;q&=q-1){int x=ct(q),s=pc(g.a[x]&rem);if(s<m){m=s;w=x;}}ch^=bit(w);if(self(self,w,rem^bit(w),d+1))return true;}return false;};U all=bit(g.n)-1,starts=all;while(starts){int v=-1,m=100;for(U q=starts;q;q&=q-1){int w=ct(q),s=pc(g.a[w]);if(s<m){v=w;m=s;}}starts^=bit(v);if(rec(rec,v,all^bit(v),0)){U s=0;for(int i=0;i<g.n;++i){int w=p[i];if(w<0||w>=g.n||(s&bit(w))||(i&&!g.adj(p[i-1],w)))throw runtime_error("bad path");s|=bit(w);}path.assign(p.begin(),p.begin()+g.n);return true;}}return false;}
// Independent complete endpoint DP for each distinct negative graph.
bool dpHamilton(const G&g){U all=bit(g.n)-1;vector<U>d(all+1);for(int i=0;i<g.n;++i)d[bit(i)]=bit(i);for(U s=1;s<=all;++s)for(U t=d[s];t;t&=t-1){int v=ct(t);for(U q=g.a[v]&~s;q;q&=q-1){U w=q&-q;d[s|w]|=w;}}return d[all]!=0;}
// Reconstruct from canonical adjacency.
G fromcanon(const string&s){G g(20);int k=0;for(int v=1;v<20;++v)for(int u=0;u<v;++u)if(s[k++]=='1')g.add(u,v);return g;}
// Separator test by component count in G-S. Only run for distinct negative graphs.
int obstruction(const G&g){U all=bit(g.n)-1;int maxd=-20;for(U s=0;s<=all;++s){U rem=all^s;int c=0;while(rem){rem^=g.reach(ct(rem),rem);++c;}maxd=max(maxd,c-pc(s));}return maxd;}
struct Counts{uint64_t cores=0,pruned=0,masks=0,searches=0,positive=0,negative=0,newneg=0,maxneg=0;};
map<tuple<char,int,int,int>,Counts>stats;
struct Neg{char kind;int r,a,b,c;U mask;int cut;string desc;};
map<string,Neg>negative;
int shard=0,shards=1;uint64_t serial=0;
void test(const G&g,char kind,int a,int b,int c,const string&desc){auto&z=stats[{kind,a,b,c}];int r=g.n,k=20-r;auto bd=boundary(g);if(g.m()!=2*r+3||!g.local(3)||(int)bd.edges.size()!=r)throw runtime_error("invalid core");++z.cores;if(pc(bd.favorable)>k){++z.pruned;return;}vector<U>pending;U req=bd.favorable,free=(bit(r)-1)^req;auto choose=[&](auto&&self,U left,int n,U mask)->void{if(n==0){pending.push_back(mask|req);return;}while(pc(left)>=n){U x=left&-left;left^=x;self(self,left,n-1,mask|x);}};choose(choose,free,k-pc(req),0);z.masks+=pending.size();array<array<U,20>,20>em{};array<U,20>ends{};for(int j=0;j<r;++j){auto[u,v]=bd.edges[j];em[u][v]=em[v][u]=bit(j);ends[u]|=bit(j);ends[v]|=bit(j);}uint64_t localneg=0;while(!pending.empty()){U M=pending.back();G f=g;for(U q=M;q;q&=q-1){auto[u,v]=bd.edges[ct(q)];f.ear(u,v);}++z.searches;vector<int>p;if(!findpath(f,p)){++z.negative;++localneg;pending.pop_back();string key=canon(f);if(!negative.count(key)){if(!f.local(2)||f.m()!=43||dpHamilton(f))throw runtime_error("negative verification failure");auto fullbd=boundary(f);int cut=obstruction(f);negative[key]=Neg{kind,r,a,b,c,M,cut,desc};++z.newneg;cerr<<"NEW_NEG "<<kind<<" r="<<r<<" a,b,c="<<a<<","<<b<<","<<c<<" cut="<<cut<<" lens=";for(int d:fullbd.lens)cerr<<d<<",";cerr<<" mask="<<M<<" desc="<<desc<<" key="<<key<<"\n";}}else{vector<int>core;for(int v:p)if(v<r)core.push_back(v);if((int)core.size()!=r)throw runtime_error("core path length");U used=0;for(int i=1;i<r;++i){if(!g.adj(core[i-1],core[i]))throw runtime_error("invalid core path");used|=em[core[i-1]][core[i]];}U L=ends[core.front()],R=ends[core.back()];size_t w=0,before=pending.size();for(U m:pending){U miss=m&~used;int t=pc(miss);bool ok=t==0||(t==1&&(miss&(L|R)))||(t==2&&(miss&L)&&(miss&R)&&pc(miss&(L|R))==2);if(!ok)pending[w++]=m;}pending.resize(w);if(w==before)throw runtime_error("path failed to certify own mask");z.positive+=before-w;}}z.maxneg=max(z.maxneg,localneg);if(k>0&&localneg>=uint64_t(r-k+1))throw runtime_error("smaller mask may lack positive extension");}
struct Ann{G g;string word;int outer;};
vector<Ann> annuli(int n){vector<Ann>out;for(U w=1;w<bit(n);w+=2){int p=pc(w),q=n-p;if(p<4||q<4)continue;G g(n);int i=0,j=0;string word;for(int t=0;t<n;++t){if(w&bit(t)){int ni=(i+1)%p;g.tri(i,ni,p+j);i=ni;word+='O';}else{int nj=(j+1)%q;g.tri(i,p+j,p+nj);j=nj;word+='I';}}if(i||j)throw runtime_error("not closed");if(g.m()==2*n&&g.local(3)&&pc(g.a[0]&g.a[1])==1)out.push_back({g,word,p});}return out;}
// Glue marked annuli via a path of c-1 strip triangles. Each triangle replaces one edge endpoint.
G dumbbell(const Ann&A,const Ann&B,int c,U w){G g=A.g;int x=0,y=1;for(int t=0;t<c-1;++t){int v=g.n++;g.tri(x,y,v);if(w&bit(t))x=v;else y=v;}array<int,20>lab{};lab[0]=x;lab[1]=y;for(int i=2;i<B.g.n;++i)lab[i]=g.n++;for(int i=0;i<B.g.n;++i)for(int j=i+1;j<B.g.n;++j)if(B.g.adj(i,j))g.add(lab[i],lab[j]);return g;}
// Theta: directed boundary arcs from one branch triangle to the other. The i->i+1 chain
// advances forward on cycle i and backward on cycle i+1. All binary interleavings.
void theta(vector<int>d,vector<int>s){int r=accumulate(d.begin(),d.end(),0),k=20-r;int f=0;for(int i=0;i<3;++i)f+=(s[i]==0||s[i]==d[i])?2:((s[i]==1||s[i]==d[i]-1)?3:4);if(f>k)return;array<int,3>off{0,d[0],d[0]+d[1]};G g(r);g.tri(off[0],off[1],off[2]);int b0=off[0]+s[0]%d[0],b1=off[1]+s[1]%d[1],b2=off[2]+s[2]%d[2];if(b0==off[0]&&b1==off[1]&&b2==off[2])return;g.tri(b0,b1,b2);string desc;auto chain=[&](auto&&self,int z,G g,string desc)->void{if(z==3){if(g.m()!=2*r+3||!g.local(3))return;if(serial++%shards==shard)test(g,'T',d[0],d[1],d[2],desc);return;}int i=z,j=(z+1)%3,l=s[i],m=d[j]-s[j];for(U w=0;w<bit(l+m);++w)if(pc(w)==l){G h=g;int x=0,y=0;string t;for(int v=0;v<l+m;++v){int X=off[i]+x%d[i],Y=off[j]+(d[j]-y%d[j])%d[j];if(w&bit(v)){++x;h.tri(X,off[i]+x%d[i],Y);t+='F';}else{++y;h.tri(X,Y,off[j]+(d[j]-y%d[j])%d[j]);t+='B';}}self(self,z+1,h,desc+"/"+t);}};chain(chain,0,g,to_string(s[0])+","+to_string(s[1])+","+to_string(s[2]));}
int main(int argc,char**argv){if(argc>1)shard=stoi(argv[1]);if(argc>2)shards=stoi(argv[2]);if(shard<0||shard>=shards)throw runtime_error("shard");int lo=argc>3?stoi(argv[3]):14,hi=argc>4?stoi(argv[4]):20;bool doTheta=argc>5?stoi(argv[5]):1;array<vector<Ann>,15>ann;for(int n=8;n<=14;++n){ann[n]=annuli(n);cerr<<"ANN "<<n<<" "<<ann[n].size()<<"\n";}if(doTheta)for(int d0=4;d0<=5;++d0)for(int d1=d0;d1<=5;++d1)for(int d2=d1;d0+d1+d2<=13;++d2)for(int s0=0;s0<=d0;++s0)for(int s1=0;s1<=d1;++s1)for(int s2=0;s2<=d2;++s2)theta({d0,d1,d2},{s0,s1,s2});for(int r=lo;r<=hi;++r){auto start=chrono::steady_clock::now();for(int a=8;a<=14;++a)for(int b=a;b<=14;++b){int c=r+3-a-b;if(c<1)continue;for(int x=0;x<(int)ann[a].size();++x)for(int y=0;y<(int)ann[b].size();++y){for(U w=0;w<bit(c-1);++w){if(serial++%shards!=shard)continue;auto&A=ann[a][x];auto&B=ann[b][y];G g=dumbbell(A,B,c,w);test(g,'D',a,b,c,A.word+"/"+B.word+"/"+to_string(w));}}}cerr<<"R_DONE "<<r<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" nodes="<<nodes<<" negatives="<<negative.size()<<"\n";}for(auto [key,s]:stats){auto[t,a,b,c]=key;cout<<"COUNT "<<t<<" "<<a<<" "<<b<<" "<<c<<" "<<s.cores<<" "<<s.pruned<<" "<<s.masks<<" "<<s.searches<<" "<<s.positive<<" "<<s.negative<<" "<<s.newneg<<" "<<s.maxneg<<"\n";if(s.positive+s.negative!=s.masks)throw runtime_error("coverage");}for(auto [key,n]:negative){auto g=fromcanon(key);auto b=boundary(g);cout<<"NEG "<<n.kind<<" "<<n.r<<" "<<n.a<<" "<<n.b<<" "<<n.c<<" "<<n.cut<<" ";for(int d:b.lens)cout<<d<<",";cout<<" "<<key<<" "<<n.desc<<" "<<n.mask<<"\n";}cout<<"DONE "<<negative.size()<<" nodes="<<nodes<<"\n";}
