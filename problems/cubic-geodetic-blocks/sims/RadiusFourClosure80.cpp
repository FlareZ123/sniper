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
#include <vector>
using namespace std;
struct Pat {int hor;array<int,8>a;};
vector<Pat> patterns(int k){vector<Pat> out;array<int,4>p{0,1,2,3};vector<array<int,4>> sym;do{if(p[0]/2==p[1]/2&&p[2]/2==p[3]/2)sym.push_back(p);}while(next_permutation(p.begin(),p.end()));for(int h=0;h<=1;h++){int lim=1<<(2*k);for(int m=0;m<lim;m++){Pat q{h,{}};int cap[4]={2,2,2,2};if(h)cap[0]=cap[2]=1;int z=m;bool ok=true;for(int t=0;t<k;t++){q.a[t]=z%4;z/=4;if(--cap[q.a[t]]<0){ok=false;break;}}if(!ok)continue;for(auto p:sym){if(h&&!(p[0]%2==0&&p[2]%2==0))continue;for(int t=0;t<k;t++){int b=p[q.a[t]];if(b<q.a[t])ok=false;if(b!=q.a[t])break;}if(!ok)break;}if(ok)out.push_back(q);}}return out;}
struct Graph{int n=0;array<array<int,3>,100> adj{};array<int,100> deg{};void edge(int a,int b){assert(deg[a]<3&&deg[b]<3);adj[a][deg[a]++]=b;adj[b][deg[b]++]=a;}void cycle(int N){n=N;for(int i=0;i<N;i++)edge(i,(i+1)%N);}void add(int k,int r,const Pat& p){int b=n;n+=7;edge(b,b+1);edge(b,b+2);for(int i=0;i<4;i++)edge(b+1+i/2,b+3+i);if(p.hor)edge(b+3,b+5);for(int t=0;t<k;t++)edge(5*t+r,b+3+p.a[t]);}
void fullPentagon(int k){int b=n;n+=5;for(int r=0;r<5;r++){edge(b+r,b+(r+3)%5);edge(b+r,5*k+7*r);}}
void bfs(int a,int maxd,int *d,int *c)const{fill(d,d+n,100);fill(c,c+n,0);int q[100],l=0,h=1;q[0]=a;d[a]=0;c[a]=1;while(l<h){int u=q[l++];if(d[u]==maxd)continue;for(int j=0;j<deg[u];j++){int v=adj[u][j];if(d[v]==100){d[v]=d[u]+1;c[v]=c[u];q[h++]=v;}else if(d[v]==d[u]+1)c[v]=min(2,c[v]+c[u]);}}}
};
bool compatible(int k,int r,int s,const Pat&p,const Pat&q){Graph g;g.cycle(5*k);g.add(k,r,p);g.add(k,s,q);int d[100],c[100];bool adj=(s-r==1||s-r==4);for(int a=0;a<5*k;a++){if(a%5!=r&&a%5!=s)continue;g.bfs(a,5,d,c);for(int b=a+1;b<5*k;b++){if(b%5!=r&&b%5!=s)continue;if(c[b]>=2&&(d[b]<=4||(adj&&a%5!=b%5&&d[b]<=5)))return false;}}return true;}

struct Optim {int n,N;Graph&g;vector<int> ports;int H[100][100],C[100][100],D[100][100],L[100][100];bool penta[100]{};uint64_t bumps=0,rounds=0;
Optim(Graph&g_,int k):n(g_.n),N(5*k),g(g_){for(int a=0;a<n;a++){g.bfs(a,99,H[a],C[a]);if(g.deg[a]<3)ports.push_back(a);int vis[100]{};vis[a]=1;auto cyc=[&](auto&&self,int u,int l)->bool{if(l==0){for(int i=0;i<g.deg[u];i++)if(g.adj[u][i]==a)return true;return false;}for(int i=0;i<g.deg[u];i++){int v=g.adj[u][i];if(vis[v])continue;vis[v]=1;if(self(self,v,l-1))return true;vis[v]=0;}return false;};penta[a]=cyc(cyc,a,4);}}
int gate(int a){return (a-N)/7;}
bool path(int a,int b,int len,bool touch=false){bool seen[100]{};seen[a]=true;auto dfs=[&](auto&&self,int u,int l,bool p)->bool{if(u==b)return l==0&&(!touch||p);if(!l)return false;for(int j=0;j<g.deg[u];j++){int v=g.adj[u][j];if(seen[v])continue;seen[v]=true;if(self(self,v,l-1,p||penta[v]))return true;seen[v]=false;}return false;};return dfs(dfs,a,len,penta[a]);}
bool admissible(int a,int b,int l){int diff=abs(gate(a)-gate(b));if(diff==2||diff==3){if(l==3)return false;}else if(diff==1||diff==4){if(l==4)return false;}if(l<=4&&path(a,b,4-l))return false;if(l<=5&&path(a,b,6-l))return false;if(l<=4&&path(a,b,5-l,true))return false;return true;}
void closure(){for(int a=0;a<n;a++)for(int b=0;b<n;b++)D[a][b]=min(H[a][b],L[a][b]);for(int k=0;k<n;k++)for(int a=0;a<n;a++){int x=D[a][k];for(int b=0;b<n;b++)D[a][b]=min(D[a][b],x+D[k][b]);}}
bool valid(){for(int a=0;a<n;a++)for(int b=0;b<n;b++)L[a][b]=100;for(int a:ports)for(int b:ports)if(a<b){int l=3;while(l<H[a][b]&&!admissible(a,b,l))l++;L[a][b]=L[b][a]=l;}for(;;){rounds++;closure();for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)if(D[a][b]==H[a][b]&&C[a][b]>=2)return false;bool changed=false;for(int u:ports)for(int v:ports)if(u<v&&L[u][v]<H[u][v]){int l=L[u][v];bool bad=false;for(int a=0;a<n&&!bad;a++)for(int b=0;b<n;b++)if(D[a][b]==H[a][b]&&H[a][u]+l+H[v][b]==H[a][b]){bad=true;break;}if(bad){do{l++;}while(l<H[u][v]&&!admissible(u,v,l));L[u][v]=L[v][u]=l;bumps++;changed=true;}}if(!changed)return true;}}
};
using Mask=array<uint64_t,5>;
void setbit(Mask& m,int i){m[i/64]|=1ull<<(i%64);}bool testbit(const Mask&m,int i){return (m[i/64]>>(i%64))&1;}bool empty(const Mask&m){for(auto x:m)if(x)return false;return true;}int pop(const Mask&m){int n=0;for(auto x:m)n+=__builtin_popcountll(x);return n;}Mask operator&(Mask a,const Mask&b){for(int i=0;i<5;i++)a[i]&=b[i];return a;}
int main(int argc,char**argv){int k=argc>1?atoi(argv[1]):2;auto ps=patterns(k);int m=ps.size();cerr<<"k="<<k<<" patterns="<<m<<"\n";vector<Mask> compat[5][5];for(int r=0;r<5;r++)for(int s=0;s<5;s++)compat[r][s].resize(m);for(int r=0;r<5;r++)for(int s=r+1;s<5;s++){long long total=0;for(int i=0;i<m;i++)for(int j=0;j<m;j++)if(compatible(k,r,s,ps[i],ps[j])){setbit(compat[r][s][i],j);setbit(compat[s][r][j],i);total++;}cerr<<r<<","<<s<<" compatible="<<total<<"/"<<m*m<<"\n";}
array<Mask,5> dom;for(auto& x:dom){x={};for(int i=0;i<m;i++)setbit(x,i);}array<int,5> choice{-1,-1,-1,-1,-1};uint64_t nodes[6]{},complete=0,survive=0,opt=0,bumps=0,rounds=0;int d[100],c[100];function<void(array<Mask,5>,int)>dfs=[&](auto dom,int depth){nodes[depth]++;if(depth==5){complete++;Graph g;g.cycle(5*k);for(int r=0;r<5;r++)g.add(k,r,ps[choice[r]]);for(int a=0;a<5*k;a++){g.bfs(a,5,d,c);for(int b=a+1;b<5*k;b++)if(c[b]>=2&&d[b]<=5)return;}survive++;g.fullPentagon(k);Optim o(g,k);bool good=o.valid();bumps+=o.bumps;rounds+=o.rounds;if(!good)return;opt++;if(opt<=10){cerr<<"SURV ";for(int r=0;r<5;r++){auto p=ps[choice[r]];cerr<<"["<<p.hor<<":";for(int t=0;t<k;t++)cerr<<p.a[t];cerr<<"] ";}cerr<<"\n";}return;}int r=-1;for(int j=0;j<5;j++)if(choice[j]<0&&(r<0||pop(dom[j])<pop(dom[r])))r=j;for(int i=0;i<m;i++)if(testbit(dom[r],i)){choice[r]=i;auto nd=dom;bool ok=true;for(int s=0;s<5;s++)if(choice[s]<0){nd[s]=nd[s]&compat[r][s][i];if(empty(nd[s])){ok=false;break;}}if(ok)dfs(nd,depth+1);choice[r]=-1;}};dfs(dom,0);cerr<<"nodes ";for(auto x:nodes)cerr<<x<<" ";cerr<<" complete="<<complete<<" survive="<<survive<<" opt="<<opt<<" rounds="<<rounds<<" bumps="<<bumps<<"\n";
}
