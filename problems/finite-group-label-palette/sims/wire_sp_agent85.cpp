#include <array>
#include <vector>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <algorithm>
#include <cassert>
using namespace std;
using U=uint16_t;
struct T{array<U,16>x{};};
struct K{int p,c,d,k,a,b,f;};
int tk(K q){if(q.f)q.a=0;return q.p+2*q.c+4*q.d+8*q.k+16*q.a+32*q.b+64*q.f;}
K tdec(int z){return{z&1,z>>1&1,z>>2&1,z>>3&1,z>>4&1,z>>5&1,z>>6&1};}
struct S{T t;int k;bool live=true;};
array<vector<S>,2> ss;array<array<vector<int>,128>,2> idx;vector<pair<int,int>> todo;size_t head=0;uint64_t tests=0;long long live[2]={};
bool sub(const T&a,const T&b){for(int i=0;i<16;i++)if(a.x[i]&~b.x[i])return false;return true;}
void printT(int kind,int key,const T&t){printf("%c %d",kind?'P':'W',key);for(auto x:t.x)printf(" %u",(unsigned)x);puts("");}
void add(int kind,int k,const T&t){++tests;auto &v=idx[kind][k];auto&s=ss[kind];for(int i:v)if(sub(s[i].t,t))return;size_t w=0;for(int i:v){if(sub(t,s[i].t)){s[i].live=false;--live[kind];}else v[w++]=i;}v.resize(w);int i=s.size();s.push_back({t,k,true});v.push_back(i);todo.emplace_back(kind,i);++live[kind];}
U shift[16][65536];U transpose[65536];int loopmask[3]={1,4,10};
void init(){for(int a=0;a<16;a++)for(int i=1;i<65536;i++){int b=__builtin_ctz((unsigned)i);int z=4*((a/4+b/4)&3)+((a+b)&3);shift[a][i]=shift[a][i&(i-1)]|U(1u<<z);}for(int i=1;i<65536;i++){int b=__builtin_ctz((unsigned)i);transpose[i]=transpose[i&(i-1)]|U(1u<<(4*(b%4)+b/4));}}
U conv(U a,U b,int carry){if(!a||!b)return 0;if(a==65535||b==65535)return 65535;if(__builtin_popcount(a)>__builtin_popcount(b))swap(a,b);U y=0;while(a&&y!=65535){int z=__builtin_ctz(a);a&=a-1;int zz=4*((z/4+carry)&3)+((z+carry)&3);y|=shift[zz][b];}return y;}
void rev(int kind,const T&a,K A){T b;for(int s=0;s<4;s++)for(int t=0;t<4;t++)b.x[4*t+s]=transpose[a.x[4*s+t]];A.a^=A.c*A.k;A.b^=A.c*A.k;add(kind,tk(A),b);}
void parallel(const T&a,K A,const T&b,K B){if(A.c!=B.c||A.d+B.d>1)return;T z;for(int i=0;i<16;i++)z.x[i]=conv(a.x[i],b.x[i],A.p*B.p);add(1,tk({A.p^B.p,A.c,A.d|B.d,A.k^B.k,A.a^B.a,A.b^B.b,A.f|B.f}),z);}
void series(const T&a,K A,const T&b,K B){assert(A.p&&B.p);array<T,3> z{};for(int s=0;s<4;s++)for(int u=0;u<4;u++)for(int t=0;t<4;t++){
 U aa=a.x[4*s+u],bb=b.x[4*u+t];if(!aa||!bb)continue;
 for(int x=0;x<2;x++)for(int y=0;y<2;y++)if(aa>>(4*x+y)&1)for(int q=0;q<2;q++)for(int w=0;w<2;w++)if(bb>>(4*q+w)&1){int l=(u-y-q-1)&3;int j=l==0?0:l==2?1:2;z[j].x[4*s+t]|=U(1u<<(4*x+w));}}
 for(int l=0;l<3;l++)add(0,tk({1,A.c^B.c,0,A.k^B.k^1,A.a^B.a^(A.c*B.k)^A.c^(l==1),A.b^B.b^(A.c*B.k)^A.c^(l==2),A.f|B.f|(l==2)}),z[l]);}
void wrap(const T&a,K A){if(!A.p)return;array<T,9> z{};for(int u=0;u<4;u++)for(int v=0;v<4;v++){U aa=a.x[4*u+v];while(aa){int q=__builtin_ctz(aa);aa&=aa-1;int a1=q/4,a2=q%4;for(int x=0;x<2;x++)for(int y=0;y<2;y++){int ll=(u-a1-x-1)&3,rr=(v-a2-y-1)&3;int l=ll==0?0:ll==2?1:2,r=rr==0?0:rr==2?1:2;for(int s=0;s<4;s++)if(s!=u)for(int t=0;t<4;t++)if(t!=v)z[3*l+r].x[4*s+t]|=U(1u<<(4*x+y));}}}
 for(int l=0;l<3;l++)for(int r=0;r<3;r++)add(0,tk({1,A.c,0,A.k,A.a^A.k^A.c^(l==1)^(r==1),A.b^A.k^A.c^(l==2)^(r==2),A.f|(l==2)|(r==2)}),z[3*l+r]);}
bool finalP(const T&a,K A){if(A.p||A.k)return true;for(int l=0;l<3;l++)for(int r=0;r<3;r++){if((A.b^A.c^(l==2)^(r==2))!=1||(!(A.f||l==2||r==2)&&(A.a^A.c^(l==1)^(r==1))))continue;bool ok=false;for(int s=0;s<4;s++)for(int t=0;t<4;t++)for(int x=0;x<4;x++)for(int y=0;y<4;y++)if((a.x[4*s+t]>>(4*x+y)&1)&&(loopmask[l]>>((s-x)&3)&1)&&(loopmask[r]>>((t-y)&3)&1))ok=true;if(!ok)return false;}return true;}
int main(){init();T e;for(int s=0;s<4;s++)for(int t=0;t<4;t++)if(s!=t)e.x[4*s+t]=33;add(0,tk({1,1,1,0,0,1,0}),e);while(head<todo.size()){
 auto [kind,i]=todo[head++];if(!ss[kind][i].live)continue;T a=ss[kind][i].t;int key=ss[kind][i].k;K A=tdec(key);rev(kind,a,A);
 if(kind==0){add(1,key,a);size_t nw=ss[0].size();for(size_t j=0;j<nw;j++)if(ss[0][j].live){auto b=ss[0][j];series(a,A,b.t,tdec(b.k));if(i!=int(j))series(b.t,tdec(b.k),a,A);}size_t np=ss[1].size();for(size_t j=0;j<np;j++)if(ss[1][j].live){auto b=ss[1][j];parallel(a,A,b.t,tdec(b.k));}}
 else{if(!finalP(a,A)){fprintf(stderr,"FAIL final\n");printT(kind,key,a);return 1;}wrap(a,A);size_t nw=ss[0].size();for(size_t j=0;j<nw;j++)if(ss[0][j].live){auto b=ss[0][j];parallel(a,A,b.t,tdec(b.k));}}
 if(head%100==0)fprintf(stderr,"head=%zu todo=%zu W=%lld P=%lld tests=%llu\n",head,todo.size(),live[0],live[1],(unsigned long long)tests);
 }
 printf("DONE W=%lld P=%lld tests=%llu\n",live[0],live[1],(unsigned long long)tests);for(int kind=0;kind<2;kind++)for(auto s:ss[kind])if(s.live)printT(kind,s.k,s.t);
}
