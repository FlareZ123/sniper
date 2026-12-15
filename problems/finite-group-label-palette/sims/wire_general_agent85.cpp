#include <array>
#include <vector>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <algorithm>
#include <cassert>
#include <immintrin.h>
using namespace std;
using U=uint16_t;
struct T{array<U,16>x{};};
// p,q boundary parities; m,n used passive incidences; c second color;
// d direct genuine edge; g genuine connectivity; k interior order modulo 2/4.
struct K{int p,q,m,n,c,d,g,k,a,b,f;};
int pi=0,modk=2;
int tk(K x){if(x.f)x.a=0;return x.p+2*x.q+4*x.m+8*x.n+16*x.c+32*x.d+64*x.g+128*x.k+512*x.a+1024*x.b+2048*x.f;}
K tdec(int z){return{z&1,z>>1&1,z>>2&1,z>>3&1,z>>4&1,z>>5&1,z>>6&1,z>>7&3,z>>9&1,z>>10&1,z>>11&1};}
struct S{T t;int k;size_t seq;bool live=true;};
array<vector<S>,2> ss;array<array<vector<int>,4096>,2> idx;vector<pair<int,int>> todo;size_t head=0;uint64_t tests=0;long long live[2]={};
bool sub(const T&a,const T&b){auto aa=_mm256_loadu_si256((const __m256i*)a.x.data());auto bb=_mm256_loadu_si256((const __m256i*)b.x.data());return _mm256_testc_si256(bb,aa);}
void printT(int kind,int key,const T&t){printf("%c %d",kind?'P':'W',key);for(auto x:t.x)printf(" %u",(unsigned)x);puts("");}
void add(int kind,int k,const T&t){++tests;auto &v=idx[kind][k];auto&s=ss[kind];for(int i:v)if(sub(s[i].t,t))return;size_t w=0;for(int i:v){if(sub(t,s[i].t)){s[i].live=false;--live[kind];}else v[w++]=i;}v.resize(w);int i=s.size();s.push_back({t,k,todo.size(),true});v.push_back(i);todo.emplace_back(kind,i);++live[kind];}
U shift[16][65536];U transpose[65536];int loopmask[3]={1,4,10};
void init(){for(int a=0;a<16;a++)for(int i=1;i<65536;i++){int b=__builtin_ctz((unsigned)i);int z=4*((a/4+b/4)&3)+((a+b)&3);shift[a][i]=shift[a][i&(i-1)]|U(1u<<z);}for(int i=1;i<65536;i++){int b=__builtin_ctz((unsigned)i);transpose[i]=transpose[i&(i-1)]|U(1u<<(4*(b%4)+b/4));}}
U conv(U a,U b,int cx,int cy){if(!a||!b)return 0;if(a==65535||b==65535)return 65535;if(__builtin_popcount(a)>__builtin_popcount(b))swap(a,b);U y=0;while(a&&y!=65535){int z=__builtin_ctz(a);a&=a-1;int zz=4*((z/4+cx)&3)+((z+cy)&3);y|=shift[zz][b];}return y;}
void rev(int kind,const T&a,K A){T b;for(int s=0;s<4;s++)for(int t=0;t<4;t++)b.x[4*t+s]=transpose[a.x[4*s+t]];A.a^=A.c*(A.k&1);A.b^=A.c*(A.k&1);swap(A.p,A.q);swap(A.m,A.n);add(kind,tk(A),b);}
void parallel(const T&a,K A,const T&b,K B){if(A.c!=B.c||A.d+B.d>1||A.m+B.m>1||A.n+B.n>1)return;T z;for(int i=0;i<16;i++)z.x[i]=conv(a.x[i],b.x[i],A.p*B.p,A.q*B.q);add(1,tk({A.p^B.p,A.q^B.q,A.m|B.m,A.n|B.n,A.c,A.d|B.d,A.g|B.g,(A.k+B.k)%modk,A.a^B.a,A.b^B.b,A.f|B.f}),z);}
void series(const T&a,K A,const T&b,K B){if((A.q^B.p)!=pi||A.n+B.m>1||!(A.g||B.g))return;array<T,3> z{};int carry=A.q*B.p;
 for(int s=0;s<4;s++)for(int u=0;u<4;u++)for(int t=0;t<4;t++){
 U aa=a.x[4*s+u],bb=b.x[4*u+t];if(!aa||!bb)continue;
 for(int x=0;x<4;x++){int ys=(aa>>(4*x))&15;if(!ys)continue;int w[3]={0,0,0};while(ys){int y=__builtin_ctz((unsigned)ys);ys&=ys-1;for(int q=0;q<4;q++){int l=(u-y-q-carry)&3;int j=l==0?0:l==2?1:2;w[j]|=(bb>>(4*q))&15;}}for(int l=0;l<3;l++)z[l].x[4*s+t]|=U(w[l]<<(4*x));}}
 int shiftc=A.c*((B.k+1)&1);
 for(int l=0;l<3;l++)add(0,tk({A.p,B.q,A.m,B.n,A.c^B.c,0,A.g&B.g,(A.k+B.k+1)%modk,A.a^B.a^shiftc^(l==1),A.b^B.b^shiftc^(l==2),A.f|B.f|(l==2)}),z[l]);}
struct Pair {int p,m,c,g,s,e;vector<pair<int,int>> vals;};
vector<Pair> pairs;
void initpairs(){for(int g=0;g<2;g++)for(int m=0;m<2;m++)if(g||m)for(int c=0;c<2;c++)if(!g||c)for(int sg=0;sg<2;sg++)if(m||!sg){Pair P{(g+m)&1,m,c,g,sg,(g+m)&1,{}};for(int x=0;x<(g?2:1);x++)for(int y=0;y<(m?2:1);y++){int u=g+m+2*(x+y),v=g+m+2*(x+(y^sg));P.vals.push_back({(u-P.p)/2,(v-P.p)/2});}pairs.push_back(P);}}
void wrap(const T&a,K A){for(const Pair&L:pairs)for(const Pair&R:pairs){if((A.p^L.p)!=pi||(A.q^R.p)!=pi||A.m+L.m>1||A.n+R.m>1)continue;if(A.g?!(L.g||R.g):!(L.g&&R.g))continue;
 array<T,9> z{};for(int u=0;u<4;u++)for(int v=0;v<4;v++){U aa=a.x[4*u+v];while(aa){int q=__builtin_ctz(aa);aa&=aa-1;int a1=q/4,a2=q%4;for(auto [x,j]:L.vals)for(auto [y,h]:R.vals){int ll=(u-a1-j-A.p*L.p)&3,rr=(v-a2-h-A.q*R.p)&3;int l=ll==0?0:ll==2?1:2,r=rr==0?0:rr==2?1:2;for(int s=0;s<4;s++)if(!L.g||s!=u)for(int t=0;t<4;t++)if(!R.g||t!=v)z[3*l+r].x[4*s+t]|=U(1u<<(4*x+y));}}}
 int C=L.c*(A.k&1)^A.c,sg=L.s^R.s,e=L.e^R.e;
 for(int l=0;l<3;l++)for(int r=0;r<3;r++)add(0,tk({L.p,R.p,L.m,R.m,L.c^A.c^R.c,0,L.g&A.g&R.g,(A.k+2)%modk,A.a^C^sg^(l==1)^(r==1),A.b^C^sg^e^(l==2)^(r==2),A.f|(l==2)|(r==2)}),z[3*l+r]);}}
bool finalP(const T&a,K A){if(!A.g||A.p!=pi||A.q!=pi||(A.k&1))return true;for(int l=0;l<3;l++)for(int r=0;r<3;r++){if((A.b^A.c^(l==2)^(r==2)^(pi*(((A.k+2)/2)&1)))!=1||(!(A.f||l==2||r==2)&&(A.a^A.c^(l==1)^(r==1))))continue;bool ok=false;for(int s=0;s<4;s++)for(int t=0;t<4;t++)for(int x=0;x<4;x++)for(int y=0;y<4;y++)if((a.x[4*s+t]>>(4*x+y)&1)&&(loopmask[l]>>((s-x)&3)&1)&&(loopmask[r]>>((t-y)&3)&1))ok=true;if(!ok)return false;}return true;}
int main(int argc,char**argv){if(argc>1)pi=atoi(argv[1]);assert(pi==0||pi==1);modk=pi?4:2;init();initpairs();for(const Pair&P:pairs){T e;for(int s=0;s<4;s++)for(int t=0;t<4;t++)if(!P.g||s!=t)for(auto [x,y]:P.vals)e.x[4*s+t]|=1u<<(4*x+y);add(0,tk({P.p,P.p,P.m,P.m,P.c,P.g,P.g,0,P.s,P.e^P.s,0}),e);}while(head<todo.size()){
 auto [kind,i]=todo[head++];if(!ss[kind][i].live)continue;S cur=ss[kind][i];T a=cur.t;int key=cur.k;K A=tdec(key);rev(kind,a,A);
 if(kind==0){add(1,key,a);for(int j=0;j<=i;j++)if(ss[0][j].live){auto b=ss[0][j];series(a,A,b.t,tdec(b.k));if(i!=j)series(b.t,tdec(b.k),a,A);}size_t np=ss[1].size();for(size_t j=0;j<np&&ss[1][j].seq<cur.seq;j++)if(ss[1][j].live){auto b=ss[1][j];parallel(a,A,b.t,tdec(b.k));}}
 else{if(!finalP(a,A)){fprintf(stderr,"FAIL final\n");printT(kind,key,a);return 1;}wrap(a,A);size_t nw=ss[0].size();for(size_t j=0;j<nw&&ss[0][j].seq<cur.seq;j++)if(ss[0][j].live){auto b=ss[0][j];parallel(a,A,b.t,tdec(b.k));}}
 if(head%1000==0)fprintf(stderr,"head=%zu todo=%zu W=%lld P=%lld tests=%llu\n",head,todo.size(),live[0],live[1],(unsigned long long)tests);
 }
 printf("DONE pi=%d W=%lld P=%lld tests=%llu\n",pi,live[0],live[1],(unsigned long long)tests);for(int kind=0;kind<2;kind++)for(auto s:ss[kind])if(s.live)printT(kind,s.k,s.t);
}
