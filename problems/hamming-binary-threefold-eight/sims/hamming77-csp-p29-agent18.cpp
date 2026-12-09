#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using Mask=uint16_t;using D=array<Mask,256>;using U=__uint128_t;
const int NS=16, NA=8;int G[NS],F[NS],attr[NA][NS],lo[NA][1<<NS],hi[NA][1<<NS];
int P=29,C=1,E=0;int nb[256][9],t[256],cut[256],idx[1024];Mask valid=0,fullMask=0,otherMask=0,gpositive=0;
long long nodes=0,branches=0,propagations=0,fullBranches=0,lowBranches=0,unknown=0,sol=0,rejected=0,roots=0,limit=1000000;long long rootBase=0;
using DP=array<uint32_t,4>;
struct Constraint{int a,L,H;vector<int> xs;};vector<Constraint> cons;
vector<int> full;int fullid[256];vector<U> adj;
int pcount(Mask m){return __builtin_popcount((unsigned)m);}
int cnt(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int first(U x){uint64_t l=x;return l?__builtin_ctzll(l):64+__builtin_ctzll((uint64_t)(x>>64));}
int canon(int x){return min(x,x^1023);}
void prep(int dummy){fill(begin(idx),end(idx),-1);int k=0;for(int x=0;x<512;x++)if(__builtin_popcount((unsigned)x)%2==0){idx[x]=k;cut[k++]=x;}for(int x=0;x<256;x++){k=0;for(int j=0;j<10;j++)if(j!=dummy)nb[x][k++]=idx[canon(cut[x]^(1<<dummy)^(1<<j))];}}
void initStates(){for(int i=0;i<NS;i++){G[i]=i/4;F[i]=i%4;attr[0][i]=(G[i]==1||G[i]==2);attr[1][i]=G[i];attr[2][i]=G[i]*F[i];attr[3][i]=F[i];attr[4][i]=F[i]*(F[i]-1);attr[5][i]=G[i]&1;attr[6][i]=(G[i]==3);attr[7][i]=(F[i]&1);if(attr[2][i]<=C&&attr[4][i]<=E)valid|=Mask(1)<<i;if(G[i]==3)fullMask|=Mask(1)<<i;else otherMask|=Mask(1)<<i;if(G[i]>0)gpositive|=Mask(1)<<i;}for(int a=0;a<NA;a++)for(int m=1;m<(1<<NS);m++){int b=__builtin_ctz((unsigned)m),r=m&(m-1);lo[a][m]=r?min(lo[a][r],attr[a][b]):attr[a][b];hi[a][m]=r?max(hi[a][r],attr[a][b]):attr[a][b];}}
DP add(DP a,Mask m){DP b={};while(m){int i=__builtin_ctz((unsigned)m);m&=m-1;for(int f=F[i];f<4;f++)b[f]|=a[f-F[i]]<<G[i];}return b;}
bool can(const DP& a,const DP& b,int f,int g){if(f<0||f>3||g<0||g>27)return false;for(int i=0;i<=f;i++){uint32_t x=a[i]&((uint32_t(1)<<(g+1))-1);while(x){int k=__builtin_ctz(x);x&=x-1;if(b[f-i]>>(g-k)&1)return true;}}return false;}
struct Queue{int a[512],s=0,e=0;bool in[256]={};void push(int x){if(!in[x]){assert(e-s<512);a[e++%512]=x;in[x]=true;}}int pop(){int x=a[s++%512];in[x]=false;return x;}bool empty(){return s==e;}};
bool restrictD(D& d,int x,Mask m,Queue& q){m&=d[x];if(!m)return false;if(m!=d[x]){d[x]=m;q.push(x);for(int y:nb[x])q.push(y);}return true;}
bool local(D&d,Queue&q){while(!q.empty()){
 int x=q.pop();propagations++;
 DP pref[10],suf[10];pref[0]={1,0,0,0};suf[9]={1,0,0,0};for(int j=0;j<9;j++)pref[j+1]=add(pref[j],d[nb[x][j]]);for(int j=8;j>=0;j--)suf[j]=add(suf[j+1],d[nb[x][j]]);
 Mask m=0;for(Mask v=d[x];v;v&=v-1){int a=__builtin_ctz((unsigned)v),f=3-G[a],g=t[x]-2*G[a]-3*F[a];if(g>=0&&g<=27&&(pref[9][f]>>g&1))m|=1<<a;}if(!restrictD(d,x,m,q))return false;
 for(int j=0;j<9;j++){int y=nb[x][j];Mask m2=0;for(Mask v=d[y];v;v&=v-1){int b=__builtin_ctz((unsigned)v);for(Mask w=m;w;w&=w-1){int a=__builtin_ctz((unsigned)w);if(can(pref[j],suf[j+1],3-G[a]-F[b],t[x]-2*G[a]-3*F[a]-G[b])){m2|=1<<b;break;}}}if(!restrictD(d,y,m2,q))return false;}
 }return true;}
bool global(D&d,Queue&q){for(const auto&c:cons){int L=0,H=0,a=c.a;for(int x:c.xs){L+=lo[a][d[x]];H+=hi[a][d[x]];}if(c.H<L||c.L>H)return false;for(int x:c.xs){Mask m=d[x],newm=0;int l=c.L-H+hi[a][m],h=c.H-L+lo[a][m];if(l<=lo[a][m]&&h>=hi[a][m])continue;for(Mask v=m;v;v&=v-1){int j=__builtin_ctz((unsigned)v);if(attr[a][j]>=l&&attr[a][j]<=h)newm|=1<<j;}if(!restrictD(d,x,newm,q))return false;}}return true;}
bool clique(U P,int k){if(k<=0)return true;if(cnt(P)<k)return false;int vs[128],cs[128],m=0,c=0;U todo=P;while(todo){c++;U color=todo;while(color){int v=first(color);U b=U(1)<<v;vs[m]=v;cs[m++]=c;todo&=~b;color&=~(b|adj[v]);}}for(int i=m-1;i>=0;i--){if(cs[i]<k)return false;int v=vs[i];U b=U(1)<<v;if(clique(P&adj[v],k-1))return true;P&=~b;}return false;}
bool fullCheck(D&d,Queue&q){U forced=0,poss=0;for(int i=0;i<(int)full.size();i++){Mask m=d[full[i]];if(m&fullMask){poss|=U(1)<<i;if(!(m&otherMask))forced|=U(1)<<i;}}U allowed=poss&~forced;for(U u=forced;u;u&=u-1){int v=first(u);if((forced&~(U(1)<<v))&~adj[v])return false;allowed&=adj[v];}
 for(U u=poss&~(forced|allowed);u;u&=u-1)if(!restrictD(d,full[first(u)],otherMask,q))return false;
 int minFull=(96-2*P+3)/4;return clique(allowed,minFull-cnt(forced));}
bool propagate(D&d,int changed=-1){Queue q;if(changed<0){for(int x=0;x<256;x++)q.push(x);}else{q.push(changed);for(int y:nb[changed])q.push(y);}do{if(!local(d,q)||!global(d,q)||!fullCheck(d,q))return false;}while(!q.empty());return true;}
int dfs(D d,int changed=-1){++nodes;if(nodes-rootBase>limit)return -1;if(!propagate(d,changed))return 0;int bx=-1;double best=-1;Mask bm=0;
 // A t=1 site has exactly one positive g-neighbor. Branch on a tight two-way choice first.
 int bestLow=3;for(int x=0;x<256;x++)if(t[x]==1){int n=0,forced=0,y0=-1;for(int y:nb[x]){if(d[y]&gpositive){n++;y0=y;if(!(d[y]&~gpositive))forced++;}}if(!forced&&n>=2&&n<bestLow){bestLow=n;bx=y0;bm=d[y0]&gpositive;}}
 if(bx>=0)lowBranches++;
 else {
 for(int x:full){Mask m=d[x];if(!(m&fullMask)||!(m&otherMask))continue;int i=fullid[x];double score=0;for(int y:nb[x])score+=1.0/pcount(d[y]);score+=0.1*t[x];for(int j=0;j<(int)full.size();j++)if(j!=i&&(d[full[j]]&fullMask)&&!(adj[i]>>j&1))score+=0.25;if(score>best){best=score;bx=x;bm=m&fullMask;}}
 if(bx>=0)fullBranches++;
 else for(int x=0;x<256;x++){Mask m=d[x];int n=pcount(m);if(n==1)continue;assert(n>0);double tight=0;for(int y:nb[x])tight+=1.0/pcount(d[y]);double score=20.0/n+tight+0.3*t[x];Mask part=0;int balance=0;for(int kind=0;kind<3;kind++){Mask p=0;for(Mask v=m;v;v&=v-1){int a=__builtin_ctz((unsigned)v);if(kind==0?G[a]>0:kind==1?F[a]>0:G[a]>=2)p|=1<<a;}int b=min(pcount(p),pcount(m^p));if(b>balance){balance=b;part=p;}}if(!part)part=1<<__builtin_ctz((unsigned)m);if(score>best){best=score;bx=x;bm=part;}}
 }
 if(bx<0){for(int x=0;x<256;x++){int a=__builtin_ctz((unsigned)d[x]),sf=G[a],sg=2*G[a]+3*F[a];for(int y:nb[x]){int b=__builtin_ctz((unsigned)d[y]);sf+=F[b];sg+=G[b];}assert(sf==3&&sg==t[x]);}for(const auto&c:cons){int s=0;for(int x:c.xs)s+=attr[c.a][__builtin_ctz((unsigned)d[x])];assert(c.L<=s&&s<=c.H);}cerr<<"SOLUTION f=";for(int i=0;i<256;i++)for(int j=0;j<F[__builtin_ctz((unsigned)d[i])];j++)cerr<<cut[i]<<",";cerr<<"\n";return 1;}
 assert(bm&&(d[bx]^bm));branches++;D e=d;e[bx]=bm;int a=dfs(e,bx);if(a!=0)return a;e=d;e[bx]^=bm;return dfs(e,bx);}
void setup(int dummy,int U0,int w[10][10]){prep(dummy);cons.clear();full.clear();fill(begin(fullid),end(fullid),-1);vector<int> all(256);for(int i=0;i<256;i++)all[i]=i;
 cons.push_back({0,P,P,all});cons.push_back({1,75,75,all});cons.push_back({2,C,C,all});cons.push_back({3,77,77,all});cons.push_back({4,E,E,all});cons.push_back({5,21,75,all});cons.push_back({6,(96-2*P+3)/4,25,all});
 for(int a=0;a<10;a++)for(int b=a+1;b<10;b++){vector<int> xs;for(int i=0;i<256;i++)if(((cut[i]>>a)^(cut[i]>>b))&1)xs.push_back(i);assert(xs.size()==128);int v=1-4*w[a][b],f=(77-v)/2,g=(75+(a==dummy||b==dummy?-7:5)*v)/2;cons.push_back({3,f,f,xs});cons.push_back({1,g,g,xs});}
 for(int i=0;i<256;i++){int x=cut[i],k=__builtin_popcount((unsigned)x),W=0;for(int a=0;a<10;a++)for(int b=a+1;b<10;b++)if(((x>>a)^(x>>b))&1)W+=w[a][b];t[i]=(U0-3)/2+k*(10-k)/4-W;assert(t[i]>=1&&(t[i]&1));}
 for(int x=0;x<256;x++){int cap=min(3,t[x]/2);for(int y:nb[x])cap=min(cap,t[y]);if(cap==3){fullid[x]=full.size();full.push_back(x);}}assert(full.size()<=128);adj.assign(full.size(),0);for(int i=0;i<(int)full.size();i++)for(int j=i+1;j<(int)full.size();j++){int x=full[i],y=full[j];bool ok=true;for(int z:nb[x]){if(z==y&&(t[x]<9||t[y]<9))ok=false;for(int q:nb[y])if(z==q&&t[z]<6)ok=false;}if(ok){adj[i]|=U(1)<<j;adj[j]|=U(1)<<i;}}
}
int main(int argc,char**argv){string file=argc>1?argv[1]:"gen21.txt";int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):1000000000;if(argc>4)limit=atoll(argv[4]);if(argc>5)P=atoi(argv[5]);if(argc>6)C=atoi(argv[6]);if(argc>7)E=atoi(argv[7]);initStates();ifstream f(file);assert(f);string key;int d,u;int row=0;while(f>>key>>d>>u){assert(key=="M");int w[10][10]={};for(int i=0;i<10;i++)for(int j=i+1;j<10;j++)f>>w[i][j];assert(f);int k=row++;if(k<start)continue;if(k>=end)break;setup(d,u,w);D D0;for(int x=0;x<256;x++){int cap=min(3,t[x]/2);for(int y:nb[x])cap=min(cap,t[y]);Mask m=0;for(Mask v=valid;v;v&=v-1){int a=__builtin_ctz((unsigned)v);if(G[a]<=cap&&2*G[a]+3*F[a]<=t[x])m|=1<<a;}D0[x]=m;assert(m);}rootBase=nodes;roots++;int res=dfs(D0);if(res==0)rejected++;else if(res==1)sol++;else unknown++;cout<<k<<" "<<res<<" "<<nodes-rootBase<<"\n";if(res!=0)cerr<<"root="<<k<<" result="<<res<<" nodes="<<nodes-rootBase<<"\n";}
 cerr<<"roots="<<roots<<" rejected="<<rejected<<" sol="<<sol<<" unknown="<<unknown<<" nodes="<<nodes<<" branches="<<branches<<" lowBranches="<<lowBranches<<" fullBranches="<<fullBranches<<" propagations="<<propagations<<"\n";}
