#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <unordered_set>
#include <unordered_map>
#include <omp.h>
#include <map>
using W=uint32_t;
int pi[8][8];
std::vector<uint8_t> ranks(1u<<28);
std::vector<W> cand;
std::vector<uint8_t> mark(1u<<28);
std::array<uint8_t,256> matvecrows(W w){std::array<uint8_t,256>a{}; for(int i=0;i<8;i++)for(int j=i+1;j<8;j++)if(w>>pi[i][j]&1){a[1<<i]^=1<<j;a[1<<j]^=1<<i;}for(int k=1;k<256;k++)if(k&(k-1))a[k]=a[k&-k]^a[k&(k-1)];return a;}
W wedge(int a,int b){W w=0;for(int i=0;i<8;i++)for(int j=i+1;j<8;j++)if(((a>>i&1)&(b>>j&1))^((b>>i&1)&(a>>j&1)))w|=1u<<pi[i][j];return w;}
int naiveRank(W w){auto a=matvecrows(w);int basis[8]={},r=0;for(int i=0;i<8;i++){int v=a[1<<i];while(v){int j=31-__builtin_clz(v);if(basis[j])v^=basis[j];else{basis[j]=v;r++;break;}}}return r;}
void ranktable(){
#pragma omp parallel for schedule(static)
 for(int m=0;m<32768;m++){
  // lower six alternating form, symplectic basis with radical last.
  int rows[6]={};for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)if(m>>pi[i+2][j+2]&1){rows[i]|=1<<j;rows[j]|=1<<i;}
  int v[6]={1,2,4,8,16,32};auto bil=[&](int a,int b){int x=0;for(int i=0;i<6;i++)if(a>>i&1)x^=rows[i];return __builtin_parity(x&b);};int r=0;
  for(;r<6;r+=2){int i=-1,j=-1;for(int a=r;a<6 && i<0;a++)for(int b=a+1;b<6;b++)if(bil(v[a],v[b])){i=a;j=b;break;}if(i<0)break;std::swap(v[r],v[i]);std::swap(v[r+1],v[j]);for(int a=r+2;a<6;a++)v[a]^=(bil(v[a],v[r+1])?v[r]:0)^(bil(v[a],v[r])?v[r+1]:0);}
  int tr[64];for(int x=0;x<64;x++){tr[x]=0;for(int i=0;i<6;i++)tr[x]|=__builtin_parity(x&v[i])<<i;}
  int low=(1<<r)-1;
  for(int x=0;x<64;x++)for(int y=0;y<64;y++){
   int a=tr[x],b=tr[y];int ar=a>>r,br=b>>r;int d=ar&&br&&ar!=br?2:ar||br?1:0;int q=__builtin_parity(((a&0x15)<<1|(a&0x2a)>>1)&b&low);W w=(W)m|((W)x<<15)|((W)y<<21);ranks[w]=r+(d?2*d:2*q);ranks[w|(1u<<27)]=r+(d?2*d:2*(q^1));
  }
 }
 for(W w=0;w<(1u<<28);w+=101003)assert(ranks[w]==naiveRank(w));
 std::array<uint64_t,9> hist{};for(auto r:ranks)++hist[r];assert(hist[0]==1&&hist[2]==10795&&hist[4]==5622036&&hist[6]==149920960&&hist[8]==112881664);
}
W fromrows(const std::array<int,4>&p,const std::array<int,4>&l){W w=0; // M=P on first, L^T P L second, PL cross; l gives columns
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)if(p[i]>>j&1)w|=1u<<pi[i][j];
 int pl[4];for(int j=0;j<4;j++){pl[j]=0;for(int i=0;i<4;i++)pl[j]|=__builtin_parity(p[i]&l[j])<<i;for(int i=0;i<4;i++)if(pl[j]>>i&1)w|=1u<<pi[i][j+4];}
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)if(__builtin_parity(l[i]&pl[j]))w|=1u<<pi[i+4][j+4];return w;
}
int smallrank(std::array<int,4>a){int r=0;for(int i=0;i<4;i++){int j=r;while(j<4&&!(a[j]>>i&1))j++;if(j==4)continue;std::swap(a[r],a[j]);for(j=r+1;j<4;j++)if(a[j]>>i&1)a[j]^=a[r];r++;}return r;}
W A,B,C;
int jform(int v){return ((v&0x55)<<1)|((v&0xaa)>>1);}
W trans(W w,int v){auto rows=matvecrows(w);return w^wedge(jform(v),rows[v]);}
std::array<int,8> cols(const std::array<int,4>&s,const std::array<int,4>&t){std::array<int,8>z{};for(int i=0;i<4;i++){z[i]=s[i];z[i+4]=t[i]<<4;}return z;}
W congr(W w,const std::array<int,8>&g){auto a=matvecrows(w);W z=0;for(int i=0;i<8;i++)for(int j=i+1;j<8;j++)if(__builtin_parity(a[g[i]]&g[j]))z|=1u<<pi[i][j];return z;}
int app4(const std::array<int,4>&g,int v){int x=0;for(int i=0;i<4;i++)if(v>>i&1)x^=g[i];return x;}
std::array<int,4> comp(const std::array<int,4>&a,const std::array<int,4>&b){std::array<int,4>c;for(int i=0;i<4;i++)c[i]=app4(a,b[i]);return c;}
std::array<int,4> inverse(const std::array<int,4>&a){std::array<int,4>b{};for(int v=1;v<16;v++){int w=app4(a,v);if(!(w&(w-1)))b[__builtin_ctz(w)]=v;}return b;}
bool sp(const std::array<int,4>&a){for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)if(__builtin_parity(jform(a[i])&a[j])!=(j==(i^1)))return false;return true;}
std::array<int,4> getL(W w){std::array<int,4>p{},l{};for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j&&(w>>pi[i][j]&1))p[j]|=1<<i;auto inv=inverse(p);for(int j=0;j<4;j++){int t=0;for(int i=0;i<4;i++)if(w>>pi[i][j+4]&1)t|=1<<i;l[j]=app4(inv,t);}return l;}
int main(){int k=0;for(int i=2;i<8;i++)for(int j=i+1;j<8;j++)pi[i][j]=pi[j][i]=k++;for(int i=0;i<2;i++)for(int j=2;j<8;j++)pi[i][j]=pi[j][i]=k++;pi[0][1]=pi[1][0]=k++;assert(k==28);
 ranktable();puts("rank table done");fflush(stdout);
 A=(1u<<pi[0][1])|(1u<<pi[2][3]);B=(1u<<pi[4][5])|(1u<<pi[6][7]);C=A^B;
 std::vector<std::array<int,4>> gl, sym;for(int a=1;a<16;a++)for(int b=1;b<16;b++)for(int c=1;c<16;c++)for(int d=1;d<16;d++){std::array<int,4>l={a,b,c,d};if(smallrank(l)==4){gl.push_back(l);if(sp(l))sym.push_back(l);}}
 assert(gl.size()==20160&&sym.size()==720);
 for(int m=0;m<64;m++){std::array<int,4>p{};int k=0;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++,k++)if(m>>k&1){p[i]|=1<<j;p[j]|=1<<i;}if(smallrank(p)!=4)continue;for(auto l:gl){W w=fromrows(p,l);assert(ranks[w]==4&&ranks[w^A]==8&&ranks[w^B]==8);cand.push_back(w);mark[w]=1;}}
 assert(cand.size()==564480);std::vector<W> dreps;std::sort(cand.begin(),cand.end());for(W w:cand)if(mark[w]){dreps.push_back(w);std::vector<W>q{w};mark[w]=0;for(size_t i=0;i<q.size();i++)for(int v=1;v<16;v++)for(int shift:{0,4}){W z=trans(q[i],v<<shift);if(mark[z]){mark[z]=0;q.push_back(z);}}printf("D orbit %zu: %07x size %zu rank fourth=%d\n",dreps.size(),w,q.size(),ranks[w^C]);fflush(stdout);}
 printf("D reps %zu\n",dreps.size());fflush(stdout);
 // For every D, form 2D affine plane {A,B,D,D+C}. Every E outside extends it iff differences with all four are bent.
 // Need at least six rank-four members in the first 3-flat (necessary for total >=10).
 long long totalE=0,totalF=0;int best=0;uint64_t profiles[17][17]={};
 for(W D:dreps){std::array<W,4>P={A,B,D,D^C};int rp=0;for(W p:P)rp+=ranks[p]==4;
  std::vector<W> pool;for(W w:cand)if(ranks[w^D]==8&&ranks[w^D^C]==8)pool.push_back(w);
  auto L=getL(D),Li=inverse(L);std::vector<std::array<int,8>>stab;for(auto S:sym){auto T=comp(comp(Li,S),L);if(!sp(T))continue;auto g=cols(S,T);if(congr(D,g)==D)stab.push_back(g);}assert(!stab.empty());
  std::vector<W> ereps;for(W E:pool){int r=rp;for(W p:P)r+=ranks[E^A^p]==4;if(r<5)continue;mark[E]=1;}
  for(W E:pool)if(mark[E]){ereps.push_back(E);for(auto g:stab){W w=congr(E,g);assert(ranks[w]==4);mark[w]=0;}}
  totalE+=ereps.size();printf("D %07x P4=%d pool=%zu stab=%zu Eorbits=%zu\n",D,rp,pool.size(),stab.size(),ereps.size());fflush(stdout);
  long long nf=0;int localBest=0; W bestE=0,bestF=0;
#pragma omp parallel for schedule(dynamic,1) reduction(+:nf) reduction(max:localBest)
  for(size_t ei=0;ei<ereps.size();ei++){
   W E=ereps[ei];std::array<W,8>H;int r=0,b=0;for(int i=0;i<4;i++){H[i]=P[i];H[i+4]=E^A^P[i];}for(W h:H){r+=ranks[h]==4;b+=ranks[h]==8;}assert(r>=5);
   for(W F:pool){bool ok=true;for(int i=4;i<8;i++)if(ranks[F^H[i]]!=8){ok=false;break;}if(!ok)continue;nf++;
    int R=r,Bent=b;for(W h:H){int z=ranks[F^A^h];R+=z==4;Bent+=z==8;}
    assert((Bent&1)!=0);
#pragma omp atomic
    profiles[R][Bent]++;
    if(Bent<=3&&R>localBest)localBest=R;
    if(Bent<=3&&R>=9){
#pragma omp critical
     {if(bestE==0){bestE=E;bestF=F;printf("WITNESS r=%d b=%d A=%07x B=%07x D=%07x E=%07x F=%07x\n",R,Bent,A,B,D,E,F);fflush(stdout);}}
    }
   }
  }
  totalF+=nf;best=std::max(best,localBest);printf("D done F=%lld best=%d cumulative F=%lld\n",nf,localBest,totalF);fflush(stdout);
 }
 printf("COMPLETE total E %lld F %lld best %d\n",totalE,totalF,best);for(int r=0;r<=16;r++)for(int b=0;b<=16;b++)if(profiles[r][b])printf("rank4=%d bent=%d count=%llu\n",r,b,(unsigned long long)profiles[r][b]);assert(totalE==4236&&totalF==3554304&&best==9);for(int r=10;r<=16;r++)for(int b=0;b<=16;b++)assert(!profiles[r][b]);
}
