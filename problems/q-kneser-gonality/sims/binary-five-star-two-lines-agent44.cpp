#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;using U=uint32_t;
struct Edge{int i,j;};Edge E[15];int ei[6][6],inner[64];
int parity(int x){return popcount((U)x)&1;}
void setup(){int n=0;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++){E[n]={i,j};ei[i][j]=ei[j][i]=n++;}for(int s=0;s<64;s++)for(int e=0;e<15;e++)if((s>>E[e].i&1)&&(s>>E[e].j&1))inner[s]|=1<<e;}
const int L[2]={11,52};int lc[6];
int ev[15],H[6],nV,Vset[20],basisE[20];
void setupW(){fill(ev,ev+15,-1);nV=0;for(int k=0;k<2;k++){for(int i=0;i<6;i++)if(L[k]>>i&1){H[i]=nV;Vset[nV++]=1<<i;lc[i]=k;}int q=nV;basisE[nV]=inner[L[k]];Vset[nV++]=L[k];for(int e=0;e<15;e++)if(inner[L[k]]>>e&1)ev[e]=q;}for(int e=0;e<15;e++)if(ev[e]<0){ev[e]=nV;basisE[nV]=1<<e;Vset[nV++]=(1<<E[e].i)|(1<<E[e].j);}assert(nV==17);}
int edgevec(int w){int z=0;for(U q=w;q;q&=q-1)z^=basisE[countr_zero(q)];return z;}
int localW(int s){int a=0;for(int i=0;i<nV;i++)if((s&Vset[i])==Vset[i])a|=1<<i;return a;}
int F[20],dom0[20];struct Con{int m;U bad;};vector<Con> cons;map<int,U> cm;uint64_t nodes[20],leaves=0,mt=0,ms=0;void checkM();
void addCon(int w){int f=0;for(U q=w&15;q;q&=q-1)f^=F[countr_zero(q)];int m=w&~15;if(!m){assert(f);return;}cm[m]|=1u<<f;}
int X[15]={1,2,4,8,16,6,5,12,20,7,18,24,13,21,10};
void prepCons(){cm.clear();for(int s=0;s<64;s++)if(popcount((U)s)==3){int a=localW(s);for(int w=a;w;w=(w-1)&a)addCon(w);}for(int s=0;s<64;s++)if(popcount((U)s)==4){int a=localW(s),em=inner[s];assert(popcount((U)a)==8);for(int m=em;m;m=(m-1)&em){int x=0;for(U q=m;q;q&=q-1)x^=X[countr_zero(q)];if(x)continue;bool zero=true;for(int i=0;i<6;i++)if(s>>i&1){int p=0;for(U q=m;q;q&=q-1){int e=countr_zero(q),j=E[e].i==i?E[e].j:E[e].j==i?E[e].i:-1;if(j<0)continue;int l=lc[i]==lc[j]?6:j;p^=1<<l;}if(p)zero=false;}if(zero)continue;int ct=0;for(int w=a;w;w=(w-1)&a){int z=edgevec(w)&m,inc=0;for(U q=z;q;q&=q-1){auto [i,j]=E[countr_zero(q)];inc^=(1<<i)|(1<<j);}if(!inc){addCon(w);ct++;}}assert(ct==31);}}cons.clear();for(auto[m,b]:cm)cons.push_back({m,b});}
void dfs(int un,int d,bool high){nodes[d]++;if(!un){leaves++;checkM();return;}U dom[20],deg[20]={};for(int i=0;i<nV;i++)dom[i]=high?~0u:131071u;
 for(auto c:cons){int r=c.m&un;if(!r){int f=0;for(U q=c.m;q;q&=q-1)f^=F[countr_zero(q)];if(c.bad>>f&1)return;}else if(has_single_bit((U)r)){int f=0;for(U q=c.m^r;q;q&=q-1)f^=F[countr_zero(q)];int i=countr_zero((U)r);U bad=0;for(U q=c.bad;q;q&=q-1)bad|=1u<<(countr_zero(q)^f);dom[i]&=~bad;if(!dom[i])return;deg[i]+=popcount(c.bad);}else for(U q=r;q;q&=q-1)deg[countr_zero(q)]++;}
 int i0=-1,sz=33,dd=-1;if(un&240){i0=countr_zero((U)(un&240));if(i0==7){for(int v=0;v<32;v++){int b=v;for(int m=1;m<8;m++){int f=v;for(int j=0;j<3;j++)if(m>>j&1)f^=F[4+j];b=min(b,f);}if(b!=v)dom[i0]&=~(1u<<v);}}}else{for(U q=un;q;q&=q-1){int i=countr_zero(q),e=countr_zero((U)basisE[i]);auto [a,b]=E[e];int u=F[H[a]],v=F[H[b]];for(int j=0;j<32;j++)if(min({j,j^u,j^v,j^u^v})!=j)dom[i]&=~(1u<<j);int s=popcount(dom[i]);if(s<sz||(s==sz&&int(deg[i])>dd)){i0=i;sz=s;dd=deg[i];}}}
 for(U q=dom[i0];q;q&=q-1){F[i0]=countr_zero(q);dfs(un^(1<<i0),d+1,high||F[i0]>=16);}F[i0]=0;}
void checkM(){if(leaves<=20){for(int i=0;i<nV;i++)cerr<<F[i]<<",";cerr<<endl;}}
int main(){setup();setupW();for(int i=0;i<4;i++)F[i]=1<<i;prepCons();cerr<<"constraints "<<cons.size()<<endl;dfs((1<<nV)-16,0,false);cout<<"leaves "<<leaves<<" nodes ";for(int i=0;i<=13;i++)cout<<nodes[i]<<",";cout<<endl;assert(leaves==0);}
