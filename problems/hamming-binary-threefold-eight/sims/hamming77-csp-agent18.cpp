#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <queue>
#include <string>
#include <vector>
using namespace std;
using Mask=uint16_t;using D=array<Mask,256>;
const int NS=16; int G[NS],F[NS]; int P=35,C=1,E=0; Mask valid=0;
int nb[256][9], t[256]; int cut[256],idx[1024];
const int NA=5; int lo[NA][1<<NS],hi[NA][1<<NS],attr[NA][NS];int H[NA];
long long nodes=0, propagations=0, branches=0,cliques=0,fail=0,sol=0,unknown=0; long long limit=5000000;
using DP=array<uint32_t,4>;
int pcount(Mask m){return __builtin_popcount((unsigned)m);}
int first(Mask m){return __builtin_ctz((unsigned)m);}
int canon(int x){return min(x,x^1023);}
void prep(int dummy){fill(begin(idx),end(idx),-1);int k=0;for(int x=0;x<512;x++)if(__builtin_popcount((unsigned)x)%2==0){idx[x]=k;cut[k++]=x;}for(int x=0;x<256;x++){k=0;for(int j=0;j<10;j++)if(j!=dummy)nb[x][k++]=idx[canon(cut[x]^(1<<dummy)^(1<<j))];}}
void initStates(){for(int i=0;i<NS;i++){G[i]=i/4;F[i]=i%4;attr[0][i]=(G[i]==1);attr[1][i]=(G[i]==2);attr[2][i]=G[i]*F[i];attr[3][i]=F[i];attr[4][i]=F[i]*(F[i]-1);if(attr[2][i]<=C&&attr[4][i]<=E)valid|=Mask(1)<<i;}for(int a=0;a<NA;a++)for(int m=1;m<(1<<NS);m++){int b=__builtin_ctz((unsigned)m),r=m&(m-1);lo[a][m]=r?min(lo[a][r],attr[a][b]):attr[a][b];hi[a][m]=r?max(hi[a][r],attr[a][b]):attr[a][b];}}
DP add(DP a,Mask m){DP b={};for(int i=0;i<NS;i++)if(m>>i&1){for(int f=F[i];f<4;f++)b[f]|=a[f-F[i]]<<G[i];}return b;}
// Check whether left+right have a target (f,g); no floating point.
bool can(const DP& a,const DP& b,int f,int g){if(f<0||f>3||g<0||g>27)return false;for(int i=0;i<=f;i++){uint32_t x=a[i]&((uint32_t(1)<<(g+1))-1);while(x){int k=__builtin_ctz(x);x&=x-1;if(b[f-i]>>(g-k)&1)return true;}}return false;}
struct Queue{int a[1024],s=0,e=0;bool in[257]={};void push(int x){if(!in[x]){assert(e-s<1024);a[e++%1024]=x;in[x]=true;}}int pop(){int x=a[s++%1024];in[x]=false;return x;}bool empty(){return s==e;}};
bool restrictD(D& d,int x,Mask m,Queue& q){m&=d[x];if(!m)return false;if(m!=d[x]){d[x]=m;q.push(x);for(int y:nb[x])q.push(y);q.push(256);}return true;}
bool propagate(D& d,int changed=-1){Queue q;if(changed<0){for(int x=0;x<=256;x++)q.push(x);}else{q.push(changed);for(int y:nb[changed])q.push(y);q.push(256);}while(!q.empty()){
 int x=q.pop();propagations++;
 if(x==256){for(int a=0;a<NA;a++){int L=0,U=0;for(auto m:d){L+=lo[a][m];U+=hi[a][m];}if(H[a]<L||H[a]>U)return false;for(int i=0;i<256;i++){Mask m=d[i],newm=0;int l=H[a]-U+hi[a][m],h=H[a]-L+lo[a][m];for(int j=0;j<NS;j++)if((m>>j&1)&&attr[a][j]>=l&&attr[a][j]<=h)newm|=1<<j;if(!restrictD(d,i,newm,q))return false;}}continue;}
 // prefix and suffix neighbor attainable sums; supports all local joint constraints.
 DP pref[10],suf[10];pref[0]={1,0,0,0};suf[9]={1,0,0,0};for(int j=0;j<9;j++)pref[j+1]=add(pref[j],d[nb[x][j]]);for(int j=8;j>=0;j--)suf[j]=add(suf[j+1],d[nb[x][j]]);
 Mask m=0;for(int a=0;a<NS;a++)if(d[x]>>a&1){int f=3-G[a],g=t[x]-2*G[a]-3*F[a];if(g>=0&&g<=27&&(pref[9][f]>>g&1))m|=1<<a;}if(!restrictD(d,x,m,q))return false;
 for(int j=0;j<9;j++){int y=nb[x][j];Mask m2=0;for(int b=0;b<NS;b++)if(d[y]>>b&1){for(int a=0;a<NS;a++)if(m>>a&1){if(can(pref[j],suf[j+1],3-G[a]-F[b],t[x]-2*G[a]-3*F[a]-G[b])){m2|=1<<b;break;}}}if(!restrictD(d,y,m2,q))return false;}
 }return true;}
// complete binary partition of one domain. Each branch has fewer states.
int dfs(D d,int changed=-1){if(++nodes>limit)return -1;if(!propagate(d,changed))return 0;int bx=-1;double best=-1;Mask bm=0;for(int x=0;x<256;x++){Mask m=d[x];int n=pcount(m);if(n==1)continue;assert(n>0);int nf=0,ng=0;for(int a=0;a<NS;a++)if(m>>a&1){if(F[a])nf++;if(G[a]>0)ng++;} // prioritize binary choice (g>0 or f>0) and constrained neighbors
 double tight=0;for(int y:nb[x])tight+=1.0/pcount(d[y]);double score=20.0/n+tight+0.3*t[x];Mask part=0;int balance=0;
 for(int kind=0;kind<3;kind++){Mask p=0;for(int a=0;a<NS;a++)if(m>>a&1&& (kind==0?G[a]>0:kind==1?F[a]>0:G[a]>=2))p|=1<<a;int b=min(pcount(p),pcount(m^p));if(b>balance){balance=b;part=p;}}
 if(!part)part=1<<first(m);if(score>best){best=score;bx=x;bm=part;}}
 if(bx<0){ // check exact integer constraints
 for(int x=0;x<256;x++){int a=first(d[x]),sf=G[a],sg=2*G[a]+3*F[a];for(int y:nb[x]){int b=first(d[y]);sf+=F[b];sg+=G[b];}assert(sf==3&&sg==t[x]);}for(int a=0;a<NA;a++){int s=0;for(auto m:d)s+=attr[a][first(m)];assert(s==H[a]);}cerr<<"SOLUTION f=";for(int i=0;i<256;i++)if(F[first(d[i])])cerr<<cut[i]<<",";cerr<<"\n";return 1;}
 branches++;D e=d;e[bx]=bm;int a=dfs(e,bx);if(a!=0)return a;e=d;e[bx]^=bm;return dfs(e,bx);}
vector<int> full;vector<vector<int>> adj;vector<int> S;int CAP[256];
void examine(){int h3=S.size(),h1=3*h3+2*P-75,h2=P-h1;if(h1<0||h2<0||h1+h3<21)return;H[0]=h1;H[1]=h2;H[2]=C;H[3]=77;H[4]=E;D d;for(int x=0;x<256;x++){d[x]=0;for(int a=0;a<NS;a++)if((valid>>a&1)&&G[a]<=min(CAP[x],2)&&2*G[a]+3*F[a]<=t[x])d[x]|=1<<a;}for(int x:S){int y=full[x];d[y]=0;for(int a=0;a<NS;a++)if((valid>>a&1)&&G[a]==3&&2*G[a]+3*F[a]<=t[y])d[y]|=1<<a;if(!d[y])return;}cliques++;for(auto m:d)if(!m){fail++;return;}long long old=nodes;int r=dfs(d);if(r==0)fail++;else if(r==1)sol++;else unknown++;if(r!=0)cerr<<"clique="<<cliques<<" h3="<<h3<<" result="<<r<<" nodes="<<nodes-old<<" total="<<nodes<<"\n";}
void enumcl(vector<int> p){if(sol||unknown)return;int lower=(96-2*P+3)/4;if((int)S.size()>=lower)examine();if((int)(S.size()+p.size())<lower)return;while(!p.empty()){int v=p.back();p.pop_back();vector<int> q;for(int y:p)if(adj[v][y])q.push_back(y);S.push_back(v);enumcl(q);S.pop_back();if(sol||unknown)return;}}
int main(int argc,char**argv){string file=argc>1?argv[1]:"reps35.txt";int which=argc>2?atoi(argv[2]):-1;if(argc>3)limit=atoll(argv[3]);if(argc>4)P=atoi(argv[4]);if(argc>5)C=atoi(argv[5]);if(argc>6)E=atoi(argv[6]);initStates();ifstream f(file);string key;int d,u;int row=0;while(f>>key>>d>>u){if(key!="M")break;int w[10][10]={};for(int i=0;i<10;i++)for(int j=i+1;j<10;j++)f>>w[i][j];if(which>=0&&row++!=which)continue;prep(d);full.clear();for(int i=0;i<256;i++){int x=cut[i],k=__builtin_popcount((unsigned)x),W=0;for(int a=0;a<10;a++)for(int b=a+1;b<10;b++)if(((x>>a)^(x>>b))&1)W+=w[a][b];t[i]=(u-3)/2+k*(10-k)/4-W;}for(int x=0;x<256;x++){CAP[x]=min(3,t[x]/2);for(int y:nb[x])CAP[x]=min(CAP[x],t[y]);if(CAP[x]==3)full.push_back(x);}int n=full.size();adj.assign(n,vector<int>(n));for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){int x=full[i],y=full[j];bool ok=true;for(int z:nb[x]){if(z==y&&(t[x]<9||t[y]<9))ok=false;for(int q:nb[y])if(z==q&&t[z]<6)ok=false;}adj[i][j]=adj[j][i]=ok;}vector<int> p(n);for(int i=0;i<n;i++)p[i]=i;cerr<<"MATRIX U="<<u<<" dummy="<<d<<" full="<<n<<"\n";enumcl(p);cerr<<"totals cliques="<<cliques<<" fail="<<fail<<" nodes="<<nodes<<"\n";if(sol||unknown)break;}
cout<<"cliques="<<cliques<<" fail="<<fail<<" sol="<<sol<<" unknown="<<unknown<<" nodes="<<nodes<<" propagations="<<propagations<<" branches="<<branches<<"\n";}
