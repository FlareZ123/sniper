#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <chrono>
#include <cassert>
#include <cstring>
using U=uint64_t; using V=uint32_t;
constexpr V H=(1u<<19)-1; constexpr U Q=(1ull<<38)-1;
bool ordinary;
inline int pc(U x){return __builtin_popcountll(x);}
inline int low(U x){return __builtin_ctzll(x);}
inline V rot(V x,int d){return d?((x<<d)|(x>>(19-d)))&H:x;}
inline U shift(U x,int d){int j=d%19;V a=rot(x&H,j),b=rot(x>>19,j);return d<19?(U(b)<<19)|a:(U(a)<<19)|b;}
inline int neg(int d){return (d>=19?19:0)+(19-d%19)%19;}
inline int dbl(int d){return (2*(d%19))%19;}
inline U bit(int d){return 1ull<<d;}
struct Row{int b0,b1,s0,s1,g;};
std::vector<Row> rows[20][20];std::vector<V> masks[20],canon[20];
U C,Cshift[38],Cdouble[38];int cz[38],nc;uint64_t nC,nPool,nRow,nB,nWitness,nNode;
void print(U x){while(x){int d=low(x);x&=x-1;printf("(%d,%d),",d/19,d%19);}}
inline int bad(U S,int d){return pc(Cshift[d]&S&(ordinary?~Cdouble[d]:Q));}
inline bool good(U S,int g){for(int i=0;i<nc;i++)if(bad(S,cz[i])>g-int(ordinary))return false;return true;}
void bsearch(U P0,U P1,U B,U S,int k0,int k1,const Row& r){++nNode;if(!k0&&!k1){++nB;if(pc(S&H)!=r.s0||pc(S>>19)!=r.s1)return;++nWitness;printf("WITNESS B=");print(B);printf(" C=");print(C);puts("");fflush(stdout);return;}
 bool a=k0>0;U P=a?P0:P1;int k=a?k0:k1;
 while(pc(P)>=k){U x=P&-P;P^=x;int d=low(x);U SS=S|Cshift[d]|Cdouble[d]|shift(B,d);if(pc(SS&H)>r.s0||pc(SS>>19)>r.s1||!good(SS,r.g))continue;
  if(a)bsearch(P,P1,B|x,SS,k0-1,k1,r);else bsearch(P0,P,B|x,SS,k0,k1-1,r);
 }
}
void testC(V c0,V c1,const std::vector<Row>& rr){++nC;C=U(c0)|(U(c1)<<19);nc=0;for(U x=C;x;x&=x-1)cz[nc++]=low(x);
 U forbidden[39]={};for(int d=1;d<38;d++){int f=neg(d);if(d>f)continue;U a=shift(C,d);int r=pc(C&a);if(r)forbidden[r]|=a|shift(C,f);}
 U pool[39];U F=C;for(int g=nc;g>=0;g--){pool[g]=Q^F;F|=forbidden[g];}
 bool feasible=false;int mg=-1;for(auto&r:rr)if(pc(pool[r.g]&H)>=r.b0&&pc(pool[r.g]>>19)>=r.b1){feasible=true;mg=std::max(mg,r.g);}if(!feasible)return;++nPool;
 for(int d=0;d<38;d++){Cshift[d]=shift(C,d);Cdouble[d]=bit(dbl(d));}
 // Each B point x contributes C+x and 2x; test exact degree budget.
 U pp=pool[mg];int need[38];for(U x=pp;x;x&=x-1){int d=low(x);U S=Cshift[d]|Cdouble[d];int m=0;for(int j=0;j<nc;j++)m=std::max(m,bad(S,cz[j]));need[d]=m+int(ordinary);}
 for(const Row&r:rr){U P=pool[r.g];if(pc(P&H)<r.b0||pc(P>>19)<r.b1)continue;for(U x=P;x;x&=x-1){int d=low(x);U S=Cshift[d]|Cdouble[d];if(need[d]>r.g||pc(S&H)>r.s0||pc(S>>19)>r.s1)P^=bit(d);}if(pc(P&H)<r.b0||pc(P>>19)<r.b1)continue;++nRow;bsearch(P&H,P&~U(H),0,0,r.b0,r.b1,r);}
}
int main(int argc,char**argv){if(argc!=2||(strcmp(argv[1],"ordinary")&&strcmp(argv[1],"slope")))return 2;ordinary=!strcmp(argv[1],"ordinary");
 int b,c,s,t,g,b0,c0,s0;int nr=0;while(scanf("%d %d %d %d %d %d %d %d",&b,&c,&s,&t,&g,&b0,&c0,&s0)==8){assert(c<=38&&c0<=19&&c0>=c-c0&&g>=0&&g==c-t);rows[c0][c-c0].push_back({b0,b-b0,s0,s-s0,g});nr++;}assert(nr==(ordinary?1095:363));printf("rows=%d\n",nr);fflush(stdout);
 std::vector<bool>seen(1u<<19,false);for(V x=0;x<=H;x++){int k=pc(x);masks[k].push_back(x);if(seen[x])continue;canon[k].push_back(x);for(int a=1;a<19;a++){V y=0;for(V z=x;z;z&=z-1)y|=1u<<((low(z)*a)%19);for(int v=0;v<19;v++)seen[rot(y,v)]=true;}}
 auto begin=std::chrono::steady_clock::now();uint64_t allC=0,allPool=0,allRow=0,allB=0,allNode=0;for(int i=0;i<20;i++)for(int j=0;j<=i;j++){auto &rr=rows[i][j];if(rr.empty())continue;nC=nPool=nRow=nB=nNode=0;for(V x:canon[i])for(V y:masks[j])testC(x,y,rr);printf("c0=%d c1=%d rows=%zu canon0=%zu C=%llu pool=%llu row=%llu nodes=%llu B=%llu witness=%llu sec=%.3f\n",i,j,rr.size(),canon[i].size(),(unsigned long long)nC,(unsigned long long)nPool,(unsigned long long)nRow,(unsigned long long)nNode,(unsigned long long)nB,(unsigned long long)nWitness,std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count());fflush(stdout);allC+=nC;allPool+=nPool;allRow+=nRow;allB+=nB;allNode+=nNode;}
 printf("TOTAL C=%llu pool=%llu row=%llu nodes=%llu B=%llu witnesses=%llu\n",(unsigned long long)allC,(unsigned long long)allPool,(unsigned long long)allRow,(unsigned long long)allNode,(unsigned long long)allB,(unsigned long long)nWitness);return nWitness?1:0;}
