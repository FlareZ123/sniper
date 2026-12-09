// Exact signed reciprocal-annihilator row bound, binary degree 11, rank six via paired cells.
// g++ -O3 -march=native -fopenmp -std=c++17 rank6_pair_agent12.cpp -o rank6_pair
// ./rank6_pair generate orbits.txt; OMP_NUM_THREADS=4 ./rank6_pair check orbits.txt LO HI
#include <bits/stdc++.h>
#include <immintrin.h>
#include <omp.h>
using namespace std;
constexpr int Q=2048,N=Q-1,D=10,K=4,R=5,M=64,H=32,THRESH=1069;
int P[N],Log[Q],Tr[Q],Sq[Q],Inv[Q],TraceMask[Q];
int base[1<<D],countMask[1<<D],freeBits[1<<D][K];
uint64_t Walsh[H];
int mul(int a,int b){return a&&b?P[(Log[a]+Log[b])%N]:0;}
void init(){P[0]=1;for(int i=1;i<N;i++){int x=P[i-1]<<1;P[i]=x^(x&Q?0x805:0);}fill(Log,Log+Q,-1);for(int i=0;i<N;i++){assert(P[i]>0&&P[i]<Q&&Log[P[i]]==-1);Log[P[i]]=i;}int x=P[N-1]<<1;assert((x^(x&Q?0x805:0))==1);
 for(int x=1;x<Q;x++){Sq[x]=mul(x,x);Inv[x]=P[(N-Log[x])%N];int s=x,y=x;for(int j=1;j<11;j++){y=mul(y,y);s^=y;}assert(s==0||s==1);Tr[x]=s;}
 for(int x=0;x<Q;x++)for(int j=0;j<11;j++)TraceMask[x]|=Tr[mul(x,1<<j)]<<j;
 for(int h=0;h<H;h++)for(int t=0;t<H;t++)if(__builtin_parity(h&t))Walsh[h]|=1ull<<t;
 int total=0;for(int mask=0;mask<(1<<D);mask++)if(__builtin_popcount(mask)==K){base[mask]=total;int n=0,j=0;for(int p=0;p<D;p++)if(mask>>p&1){int f=((1<<p)-1)&~mask;freeBits[mask][j++]=f;n+=__builtin_popcount(f);}countMask[mask]=1<<n;total+=1<<n;}assert(total==53743987);
}
using Basis=array<int,R>;
Basis decode(int mask,int code){Basis b{};b[0]=1;int j=0;for(int p=0;p<D;p++)if(mask>>p&1){int f=freeBits[mask][j],k=__builtin_popcount(f);int row=(1<<p)|_pdep_u32(code&((1<<k)-1),f);b[++j]=row<<1;code>>=k;}assert(j==K&&code==0);return b;}
int encode(const Basis& b){int row[D]={},mask=0;for(int x:b){x>>=1;while(x){int p=31-__builtin_clz(x);if(row[p])x^=row[p];else{row[p]=x;mask|=1<<p;break;}}}assert(__builtin_popcount(mask)==K);for(int p=0;p<D;p++)if(row[p])for(int j=p+1;j<D;j++)if(row[j]>>p&1)row[j]^=row[p];int c=0,shift=0,j=0;for(int p=0;p<D;p++)if(row[p]){int f=freeBits[mask][j++];c|=_pext_u32(row[p],f)<<shift;shift+=__builtin_popcount(f);}assert(c>=0&&c<countMask[mask]);return base[mask]+c;}
array<int,H> span(const Basis& b){array<int,H>S{};for(int j=0;j<R;j++)for(int i=0;i<(1<<j);i++)S[i+(1<<j)]=S[i]^b[j];return S;}
void generate(const string& filename){vector<uint8_t> seen(53743987,0);ofstream out(filename);assert(out);int n=0,visited=0,minorbit=1000,maxorbit=0;for(int mask=0;mask<(1<<D);mask++)if(countMask[mask])for(int c=0;c<countMask[mask];c++){int id=base[mask]+c;if(seen[id])continue;Basis b=decode(mask,c);assert(encode(b)==id);out<<id;for(int x:b)out<<' '<<x;out<<'\n';n++;int fresh=0;for(int j=0;j<11;j++){auto S=span(b);for(int u:S)if(u){Basis v{};for(int i=0;i<R;i++)v[i]=mul(b[i],Inv[u]);int h=encode(v);if(!seen[h])seen[h]=1,fresh++;}for(int& x:b)x=Sq[x];}assert(seen[id]);visited+=fresh;minorbit=min(minorbit,fresh);maxorbit=max(maxorbit,fresh);if(n%10000==0)cerr<<"orbits="<<n<<" visited="<<visited<<"\n";}
 assert(visited==53743987&&accumulate(seen.begin(),seen.end(),uint64_t(0))==53743987);cerr<<"GEN COMPLETE orbits="<<n<<" visited="<<visited<<" minorbit="<<minorbit<<" maxorbit="<<maxorbit<<"\n";assert(n==157607&&minorbit==341&&maxorbit==341);}
// A fixed z outside U pairs the 64 cells into 32 pairs.  For any rank-six
// representation the direct coefficient changes by the SAME gamma on every
// pair.  For each reciprocal offset h, preserve gamma and the sign on z.
constexpr int BASE=30,PAIRS=32;
struct Half {alignas(64) uint32_t cw[Q];int len;};
void makehalf(const array<int,H>& S,int v,Half& o){uint32_t basis[11]={};for(int t=0;t<H;t++){int y=S[t]^v;if(!y)continue;int m=TraceMask[Inv[y]];while(m){int j=__builtin_ctz(m);m&=m-1;basis[j]|=1u<<t;}}o.cw[0]=0;for(int j=0;j<11;j++)for(int a=0;a<(1<<j);a++)o.cw[a+(1<<j)]=o.cw[a]^basis[j];o.len=H-(v==0);}
struct Buckets {uint16_t val[H+1][Q];int cnt[H+1];int8_t corr[Q];int mx;};
void makebucket(const Half& o,int h,Buckets& b){uint32_t p=uint32_t(Walsh[h])&(o.len==H?~0u:~1u);fill(b.cnt,b.cnt+H+1,0);b.mx=0;for(int a=0;a<Q;a++){int c=o.len-2*__builtin_popcount(o.cw[a]^p);b.corr[a]=c;if(a){int k=abs(c);b.val[k][b.cnt[k]++]=a;b.mx=max(b.mx,k);}}}
// Absolute-score high pairs are enumerated by magnitude buckets; all omitted
// pairs have both signed scores <= BASE.  total tracks excess over BASE.
void pairbound(const Half& a,const Half& b,int h,int total[2][Q],int extra[2][Q],Buckets& A,Buckets& B){makebucket(a,h,A);makebucket(b,h,B);int best[2][Q];fill(best[0],best[0]+Q,BASE);fill(best[1],best[1]+Q,BASE);
 for(int x=max(0,BASE-B.mx+1);x<=A.mx;x++)if(A.cnt[x])for(int y=max(0,BASE-x+1);y<=B.mx;y++)if(B.cnt[y])for(int i=0;i<A.cnt[x];i++){int p=A.val[x][i],s=A.corr[p];for(int j=0;j<B.cnt[y];j++){int q=B.val[y][j],g=p^q;if(!g)continue;int t=B.corr[q],v0=abs(s+t),v1=abs(s-t);if(v0>best[0][g]){total[0][g]+=v0-best[0][g];best[0][g]=v0;}if(v1>best[1][g]){total[1][g]+=v1-best[1][g];best[1][g]=v1;}}}
 // Only one direct coefficient can be zero among all 64 cells. For h=0
 // compute its exact extra correction for each gamma and sign. For h!=0
 // the zero coefficient contributes at most 1, so the pair score <=33.
 if(!h)for(int g=1;g<Q;g++){int v0=max(abs(A.corr[0]+B.corr[g]),abs(A.corr[g]+B.corr[0]));int v1=max(abs(A.corr[0]-B.corr[g]),abs(A.corr[g]-B.corr[0]));extra[0][g]=max(extra[0][g],v0-best[0][g]);extra[1][g]=max(extra[1][g],v1-best[1][g]);}
}
int extension_bound(const array<int,H>& S,int z){Half half[64];bool seen[Q]={};int n=0;for(int v=0;v<Q;v++)if(!seen[v]){for(int t:S){assert(!seen[v^t]&&!seen[v^z^t]);seen[v^t]=seen[v^z^t]=true;}makehalf(S,v,half[2*n]);makehalf(S,v^z,half[2*n+1]);n++;}assert(n==PAIRS);int mx=0;Buckets A,B;for(int h=0;h<H;h++){int total[2][Q]={},extra[2][Q]={};for(int j=0;j<PAIRS;j++)pairbound(half[2*j],half[2*j+1],h,total,extra,A,B);for(int e=0;e<2;e++)for(int g=1;g<Q;g++){int t=PAIRS*BASE+total[e][g]+(h?max(0,33-BASE):extra[e][g]);mx=max(mx,t);}}return mx;}
pair<int,int> bound(const Basis& b){auto S=span(b);bool seen[Q]={};for(int t:S)seen[t]=true;int best=Q,tried=0;for(int z=1;z<Q;z++)if(!seen[z]){for(int t:S)seen[z^t]=true;tried++;int v=extension_bound(S,z);best=min(best,v);if(v<THRESH)break;}return {best,tried};}
void check(const string& filename,int lo,int hi){ifstream in(filename);assert(in);vector<Basis> list;vector<int> ids;int id;while(in>>id){Basis b{};for(int&x:b)in>>x;assert(encode(b)==id);list.push_back(b);ids.push_back(id);}assert(list.size()==157607);hi=min(hi,(int)list.size());assert(0<=lo&&lo<hi);int mx=0,bad=0,mi=Q,triesmax=0;uint64_t sum=0,tries=0;
 #pragma omp parallel for reduction(max:mx,triesmax) reduction(min:mi) reduction(+:bad,sum,tries) schedule(dynamic,8)
 for(int i=lo;i<hi;i++){auto [z,t]=bound(list[i]);mx=max(mx,z);mi=min(mi,z);sum+=z;tries+=t;triesmax=max(triesmax,t);if(z>=THRESH){bad++;
 #pragma omp critical
 {cerr<<"BAD index="<<i<<" bound="<<z<<" basis=";for(int x:list[i])cerr<<x<<",";cerr<<"\n";}}}
 cout<<"CHECK "<<lo<<" "<<hi<<" count="<<hi-lo<<" min="<<mi<<" max="<<mx<<" sum="<<sum<<" bad="<<bad<<" tries="<<tries<<" triesmax="<<triesmax<<"\n";
}
int main(int argc,char**argv){init();assert(argc>=3);string cmd=argv[1];if(cmd=="generate")generate(argv[2]);else{assert(cmd=="check"&&argc==5);check(argv[2],atoi(argv[3]),atoi(argv[4]));}}
