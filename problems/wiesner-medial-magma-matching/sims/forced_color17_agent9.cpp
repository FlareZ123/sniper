#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;using H=array<uint8_t,6>;using G=array<H,6>;using Bits=vector<U>;
const int a=11,m=6,n=17,R=8;int N,W;vector<H> V;vector<Bits> adj;Bits good[m][243],le[m][n+1],hall[1<<m][m+1];
int ov(const H&x,const H&y){int s=0;for(int z=0;z<m;z++)s+=min(x[z],y[z]);return s;}
int C2(int x){return x*(x-1)/2;}
void comp(int j,int r,H&h){if(j==m-1){h[j]=r;V.push_back(h);return;}for(int k=0;k<=min(r,j==0?R:r);k++){h[j]=k;comp(j+1,r-k,h);}}
int first(Bits const&P){for(int w=0;w<W;w++)if(P[w])return w*64+__builtin_ctzll(P[w]);return -1;}
int pop(Bits const&P){int k=0;for(U u:P)k+=__builtin_popcountll(u);return k;}
void del(Bits&P,int v){P[v/64]&=~(1ULL<<(v%64));}void setbit(Bits&P,int v){P[v/64]|=1ULL<<(v%64);}
void andeq(Bits&P,Bits const&Q){for(int w=0;w<W;w++)P[w]&=Q[w];}
int key(const H&g,int b){int k=0,q=1;for(int z=0;z<m;z++)if(z!=b){k+=q*g[z];q*=3;}return k;}
void prep(){H h{};comp(0,n,h);N=V.size();W=(N+63)/64;cerr<<"N="<<N<<" W="<<W<<endl;
 vector<int> deg(N);for(int i=0;i<N;i++)for(int j=0;j<i;j++)if(ov(V[i],V[j])>=1&&ov(V[i],V[j])<=R){deg[i]++;deg[j]++;}
 vector<int> ord(N);iota(ord.begin(),ord.end(),0);stable_sort(ord.begin(),ord.end(),[&](int i,int j){return deg[i]>deg[j];});auto old=V;for(int i=0;i<N;i++)V[i]=old[ord[i]];
 adj.assign(N,Bits(W));for(int i=0;i<N;i++)for(int j=0;j<i;j++)if(ov(V[i],V[j])>=1&&ov(V[i],V[j])<=R){setbit(adj[i],j);setbit(adj[j],i);}cerr<<"graph built"<<endl;
 for(int b=0;b<m;b++)for(int k=0;k<243;k++){H g{};int x=k,e=0;for(int z=0;z<m;z++)if(z!=b){g[z]=x%3;x/=3;e+=g[z];}good[b][k].assign(W,0);if(a-e<=2)continue;g[b]=a-e;g[0]+=m;for(int i=0;i<N;i++)if(ov(g,V[i])>=1&&ov(g,V[i])<=R)setbit(good[b][k],i);}
 for(int z=0;z<m;z++)for(int u=0;u<=n;u++){le[z][u].assign(W,0);for(int i=0;i<N;i++)if(V[i][z]<=u)setbit(le[z][u],i);}
 for(int S=1;S<(1<<m);S++)for(int k=1;k<=m;k++){hall[S][k].assign(W,0);for(int i=0;i<N;i++){int u=0;for(int z=0;z<m;z++)if(S>>z&1)u+=V[i][z];if(u>=k)setbit(hall[S][k],i);}}
}
// Greedy partition into independent classes. In prefix order classes are nondecreasing.
int color(const Bits&P,vector<int>*verts=nullptr,vector<int>*colors=nullptr,int stop=1000,bool reverse=false){
 Bits PP=P,Q(W);int c=0;vector<int> active;active.reserve(W);
 while(first(PP)>=0){++c;if(!verts&&c>=stop)return c;Q=PP;active.clear();for(int w=0;w<W;w++)if(Q[w])active.push_back(w);
  while(!active.empty()){
   int w=reverse?active.back():active.front();int v=w*64+(reverse?63-__builtin_clzll(Q[w]):__builtin_ctzll(Q[w]));
   if(verts){verts->push_back(v);colors->push_back(c);}del(PP,v);del(Q,v);
   int len=0;for(int u:active){Q[u]&=~adj[v][u];if(Q[u])active[len++]=u;}active.resize(len);
  }
 }
 return c;
}
long long nodes=0,totalNodes=0,limit=20000;bool limited=false;
bool clique(Bits P,int k){if(++nodes>limit){limited=true;return false;}if(k==0)return true;if(pop(P)<k)return false;
 vector<int> vv,cc;int c=color(P,&vv,&cc);if(c<k)return false;
 for(int i=(int)vv.size()-1;i>=0;i--){if(cc[i]<k)return false;int v=vv[i];Bits Q=P;andeq(Q,adj[v]);if(clique(move(Q),k-1))return true;if(limited)return false;del(P,v);}return false;
}
struct Entry{G g;Bits P;};vector<Entry> group;
struct CacheItem{int k;Bits P;};deque<CacheItem> recent;
long long excluded=0,residual=0,calls=0,groups=0,cacheHits=0,colorCuts=0,searchCuts=0,limitedCalls=0,positiveCalls=0;int batchSize=128,prefixSize=3;
Bits domain(const G&g){int mask[m]={};for(int b=0;b<m;b++)for(int z=0;z<m;z++)if(g[b][z])mask[b]|=1<<z;
 Bits P=good[0][key(g[0],0)];for(int b=1;b<m;b++)andeq(P,good[b][key(g[b],b)]);
 for(int z=0;z<m;z++){int c=a;for(int b=0;b<m;b++)c+=g[b][z]>0;andeq(P,le[z][c]);}
 for(int u=1;u<(1<<m)-1;u++){int k=0,v=0;for(int b=0;b<m;b++)if((mask[b]&u)==mask[b]){k++;v|=mask[b];}if(k&&v==u)andeq(P,hall[u][k]);}return P;
}
bool noClique(Bits P,int k){for(auto&c:recent)if(c.k<=k){bool sub=true;for(int w=0;w<W;w++)if(P[w]&~c.P[w]){sub=false;break;}if(sub){cacheHits++;return true;}}
 bool bad=color(P,nullptr,nullptr,k)<k||color(P,nullptr,nullptr,k,true)<k;
 if(bad)colorCuts++;else{nodes=0;limited=false;bool f=clique(P,k);totalNodes+=nodes;bad=!f&&!limited;if(bad)searchCuts++;else if(limited)limitedCalls++;else positiveCalls++;}
 if(bad){recent.push_front({k,move(P)});if(recent.size()>8)recent.pop_back();}return bad;
}
long long cuts[m+1]={};
void solve(int l,int r){if(l>=r)return;Bits P(W);for(int i=l;i<r;i++){for(int b=0;b<m;b++)assert(group[i].g[b][b]==group[l].g[b][b]);for(int w=0;w<W;w++)P[w]|=group[i].P[w];}calls++;
 struct Trial{int c,k,count;Bits Q;};vector<Trial> tr;
 for(int c=0;c<m;c++){Bits Q=P;andeq(Q,hall[1<<c][1]);int k=group[l].g[c][c];tr.push_back({c,k,pop(Q),move(Q)});}tr.push_back({m,a,pop(P),P});
 sort(tr.begin(),tr.end(),[](auto&x,auto&y){return x.count*y.k<y.count*x.k;});
 for(auto&v:tr)if(noClique(move(v.Q),v.k)){excluded+=r-l;cuts[v.c]+=r-l;return;}
 if(r-l==1){residual++;for(int b=0;b<m;b++)for(int z=0;z<m;z++)cout<<int(group[l].g[b][z])<<(b==m-1&&z==m-1?'\n':' ');cout<<flush;return;}
 int mid=(l+r)/2;solve(l,mid);solve(mid,r);
}
bool sameGroup(const Entry&x,const Entry&y){for(int b=0;b<m;b++)if(x.g[b][b]!=y.g[b][b])return false;for(int b=0;b<prefixSize;b++)if(x.g[b]!=y.g[b])return false;return true;}
void validate(const G&g){int M=0,E=0;for(int b=0;b<m;b++){int s=0;for(int z=0;z<m;z++){s+=g[b][z];M+=C2(g[b][z]);if(b!=z){assert(g[b][z]<=2);E+=g[b][z];}}assert(s==a&&g[b][b]>=3);for(int c=0;c<b;c++)assert(ov(g[b],g[c])<=2);}assert(M<=237&&E<=21);}
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);if(argc>1)limit=atoll(argv[1]);if(argc>2)batchSize=atoi(argv[2]);if(argc>3)prefixSize=atoi(argv[3]);assert(limit>0&&batchSize>0&&0<=prefixSize&&prefixSize<=m);prep();long long t=0;int x;
 auto flush=[&](){if(!group.empty()){groups++;solve(0,group.size());group.clear();}};
 while(cin>>x){Entry en;assert(0<=x&&x<=a);en.g[0][0]=x;for(int j=1;j<m*m;j++){if(!(cin>>x)){cerr<<"truncated input\n";return 2;}assert(0<=x&&x<=a);en.g[j/m][j%m]=x;}++t;validate(en.g);en.P=domain(en.g);if(!group.empty()&&((int)group.size()>=batchSize||!sameGroup(group[0],en)))flush();group.push_back(move(en));
  if(t%100000==0){flush();cerr<<"progress t="<<t<<" ex="<<excluded<<" residual="<<residual<<" nodes="<<totalNodes<<" calls="<<calls<<endl;}
 }flush();assert(t==excluded+residual);cerr<<"FINAL t="<<t<<" ex="<<excluded<<" residual="<<residual<<" nodes="<<totalNodes<<" calls="<<calls<<" groups="<<groups<<" cache="<<cacheHits<<" color="<<colorCuts<<" search="<<searchCuts<<" limits="<<limitedCalls<<" positive="<<positiveCalls<<endl;for(int c=0;c<=m;c++)cerr<<"cut["<<c<<"]="<<cuts[c]<<" ";cerr<<endl;return residual?1:0;
}
