// Exhaustive weak binary-linear trace-rectangle shadows; larger annihilators allowed.
// Derived from trace_dual32_agent3.cpp, with the cap on nonzero kernel vectors configurable.
#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <chrono>
#include <cassert>
using namespace std;
constexpr int QMAX=32, NMAX=256;
int q,h,n,k,poly,maxMask=7; int mul[QMAX][QMAX],inv[QMAX];
int p(int a,int b){return (a>>1)+k*(b>>1);}
int U[QMAX][QMAX], R[QMAX][QMAX][QMAX];
struct Pair {uint8_t r,m,a;};
struct Sig {int8_t count=0;Pair x[4];};
Sig sig[NMAX][NMAX];
struct S {uint16_t out[NMAX];uint8_t dom[NMAX];uint8_t mr[QMAX],rm[QMAX];uint32_t mask[QMAX];int sz=1; S(){fill(out,out+NMAX,65535);out[0]=0;dom[0]=0;memset(mr,0,sizeof(mr));memset(rm,0,sizeof(rm));memset(mask,0,sizeof(mask));}};
uint64_t nodes[9],attempts[9],ok[9],solutions; bool stopfirst=false,normalize=true;uint64_t rootBegin=0,rootEnd=~uint64_t(0),rootIndex=0,rootDone=0;
chrono::steady_clock::time_point start;
inline bool merge(S &s,const Sig &a){ if(a.count<0)return false;for(int j=0;j<a.count;++j){auto x=a.x[j];int r=x.r,m=x.m; if((s.mr[r]&&s.mr[r]!=m)||(s.rm[m]&&s.rm[m]!=r))return false;s.mr[r]=m;s.rm[m]=r;s.mask[r]|=1u<<x.a;if(__builtin_popcount(s.mask[r])>maxMask)return false;}return true; }
inline bool extend(S &s,int u,int w){ if(s.out[u]!=65535)return s.out[u]==w;int len=s.sz;for(int i=0;i<len;i++){int v=u^s.dom[i],z=w^s.out[s.dom[i]];if(!merge(s,sig[v][z]))return false;s.dom[len+i]=v;s.out[v]=z;}s.sz*=2;return true;}
vector<pair<int,int>> H;vector<int> reps;
void init(int hh,int pp){h=hh;q=1<<h;k=q/2;n=k*k;poly=pp;assert(q<=QMAX);for(int a=0;a<q;a++)for(int b=0;b<q;b++){int x=a,y=b,z=0;while(y){if(y&1)z^=x;y>>=1;x<<=1;if(x&q)x^=poly;}mul[a][b]=z;}for(int a=1;a<q;a++){for(int b=1;b<q;b++)if(mul[a][b]==1){assert(!inv[a]);inv[a]=b;}assert(inv[a]);}
for(int u=1;u<n;u++)sig[u][0].count=sig[u][u].count=-1;
for(int r=2;r<q;r++)for(int x=0;x<q;x++)for(int y=0;y<q;y++)if(x||y){int u=p(x,y),w=p(mul[r][x],mul[r][y]);if(!u)continue;Sig &s=sig[u][w];if(!x||!y||x==y){s.count=-1;continue;}if(s.count<0)continue;int m=mul[y][inv[x]];assert(m>=2);assert(s.count<4);s.x[s.count++]={(uint8_t)r,(uint8_t)m,(uint8_t)x};}
for(int r=2;r<q;r++)for(int m=2;m<q;m++)for(int a=1;a<q;a++){U[m][a]=p(a,mul[m][a]);R[r][m][a]=p(mul[r][a],mul[r][mul[m][a]]);}
for(int a=1;a<q;a++)for(int b=a+1;b<q;b++)if(b<(a^b))H.push_back({a,b});
for(int m=2;m<q;m++){int a=inv[m],b=m^1,c=inv[b];int least=min({m,a,b,c,a^1,c^1});if(m==least)reps.push_back(m);}
}
void printS(const S&s){fprintf(stderr,"solution %llu:", (unsigned long long)solutions);for(int j=0;j<2*h-2;j++)fprintf(stderr," %u",s.out[1<<j]);fprintf(stderr,"; kernels");for(int r=2;r<q;r++)fprintf(stderr," %d:%d/%08x",r,s.mr[r],s.mask[r]);fprintf(stderr,"\n");}
void report(){double sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();fprintf(stderr,"time %.2f sec; nodes",sec);for(int i=0;i<=2*h-2;i++)fprintf(stderr," %llu",(unsigned long long)nodes[i]);fprintf(stderr,"; attempts");for(int i=0;i<=2*h-2;i++)fprintf(stderr," %llu",(unsigned long long)attempts[i]);fprintf(stderr,"; accepted");for(int i=0;i<=2*h-2;i++)fprintf(stderr," %llu",(unsigned long long)ok[i]);fprintf(stderr,"; solutions %llu\n",(unsigned long long)solutions);}
void dfs(const S&s){int d=__builtin_ctz(s.sz);++nodes[d];if(s.sz==n){for(int r=2;r<q;r++)if(__builtin_popcount(s.mask[r])<3)return;++solutions;printS(s);if(stopfirst){report();exit(0);}return;}
int r0=0,m0=0,a0=0,best=QMAX;
for(int r=2;r<q;r++)if(__builtin_popcount(s.mask[r])==1){int m=s.mr[r],a=__builtin_ctz(s.mask[r]);int cnt=0;for(int b=1;b<q;b++)if(b!=(a)&&b<(a^b)){int u=U[m][b],w=R[r][m][b];if(s.out[u]==65535&&sig[u][w].count>=0)cnt++;}if(cnt<best){best=cnt;r0=r;m0=m;a0=a;}if(!cnt)return;}
if(r0){for(int b=1;b<q;b++)if(b!=a0&&b<(a0^b)){int u=U[m0][b],w=R[r0][m0][b];if(s.out[u]!=65535||sig[u][w].count<0)continue;++attempts[d];S t=s;if(!extend(t,u,w))continue;++ok[d];dfs(t);}return;}
for(int r=2;r<q;r++)if(!s.mask[r]){r0=r;break;}if(!r0){int u=1;while(s.out[u]!=65535)u++;for(int w=1;w<n;w++){++attempts[d];S t=s;if(!extend(t,u,w))continue;++ok[d];dfs(t);}return;}
for(int m=2;m<q;m++)if(!s.rm[m]&&(d||!normalize||find(reps.begin(),reps.end(),m)!=reps.end()))for(auto [a,b]:H){int u=U[m][a],w=R[r0][m][a],v=U[m][b],z=R[r0][m][b];if(s.out[u]!=65535||s.out[v]!=65535||s.out[u^v]!=65535)continue;
if(sig[u][w].count<0||sig[v][z].count<0||sig[u^v][w^z].count<0)continue;
if(!d){uint64_t i=rootIndex++;if(i<rootBegin||i>=rootEnd)continue;++rootDone;}++attempts[d];S t=s;if(!extend(t,u,w)||!extend(t,v,z))continue;++ok[d];dfs(t);}
}
int main(int argc,char**argv){int h=argc>1?atoi(argv[1]):5;int p=h==3?11:h==4?19:h==5?37:7;init(h,p);stopfirst=argc>2&&atoi(argv[2]);rootBegin=argc>3?strtoull(argv[3],nullptr,10):0;rootEnd=argc>4?strtoull(argv[4],nullptr,10):~uint64_t(0);normalize=!(argc>5&&atoi(argv[5]));maxMask=argc>6?atoi(argv[6]):7;assert(maxMask>=3&&maxMask<q);fprintf(stderr,"q=%d, H=%zu, direction reps:",q,H.size());for(int m:reps)fprintf(stderr," %d",m);fprintf(stderr,"; maxMask=%d\n",maxMask);start=chrono::steady_clock::now();dfs(S());report();fprintf(stderr,"root candidate range [%llu,%llu), total %llu, processed %llu\n",(unsigned long long)rootBegin,(unsigned long long)rootEnd,(unsigned long long)rootIndex,(unsigned long long)rootDone);return 0;}
