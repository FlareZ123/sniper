// Exact bounded-length rank-five search using Agent45's moment envelope.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <immintrin.h>
#include <vector>
using namespace std;
using I=__int128_t;using LL=int64_t;
constexpr int MMAX=55, GRID=4096, ZMAX=3796, PAD=56;
constexpr LL W=1LL<<28,T=1LL<<18;
alignas(64) LL plo[GRID+1][PAD],phi[GRID+1][PAD],jlo[GRID+1][PAD],jhi[GRID+1][PAD],jjhi[GRID+1][PAD];
struct Term{int u,k,c;};
struct Core{int id,p;vector<int>S,C;vector<vector<int>>A;vector<Term>terms;};
vector<Core> cores;vector<int> l;int maxlen=5,d=0;
alignas(64) LL h[PAD];LL baseh[4][PAD];
uint64_t raw,invalid,skip,tests,nodes,evals,failed;int maxdepth;
void init(){for(int a=0;a<=GRID;++a){plo[a][0]=phi[a][0]=W;for(int j=1;j<PAD;++j){plo[a][j]=plo[a][j-1]*a/GRID;phi[a][j]=(phi[a][j-1]*a+GRID-1)/GRID;jlo[a][j]=j*plo[a][j];jhi[a][j]=j*phi[a][j];jjhi[a][j]=j*j*phi[a][j];}}}
void readcores(string path){ifstream f(path);int b,n;f>>b>>n;assert(b==5&&n==67);for(int i=0;i<n;++i){Core K;int a,r,w;f>>K.id>>K.p>>a>>r>>w;assert(K.id==i&&w==31);K.S.resize(K.p);for(int &x:K.S)f>>x;K.A.resize(a,vector<int>(K.p));for(auto&A:K.A)for(int &x:A)f>>x;K.terms.resize(r);for(auto&t:K.terms)f>>t.u>>t.k>>t.c;K.C.resize(w);for(int &x:K.C)f>>x;assert(f);cores.push_back(move(K));}}
LL floor_ratio(I N,LL D){assert(N>=0&&D>0);LL q=(LL)((double)N/(double)D);if(I(q)*D<=N&&I(q+1)*D>N)return q;return LL(N/D);}
struct Mom{LL lo,hi,m2;};
Mom moment(int a){if(a==0)return {0,0,0};++evals;
 __m512i Slo=_mm512_setzero_si512(),Shi=Slo,Jlo=Slo,Jhi=Slo,Khi=Slo;
 for(int j=0;j<=d;j+=8){auto H=_mm512_load_si512(h+j);Slo=_mm512_add_epi64(Slo,_mm512_mullo_epi64(H,_mm512_load_si512(plo[a]+j)));Shi=_mm512_add_epi64(Shi,_mm512_mullo_epi64(H,_mm512_load_si512(phi[a]+j)));Jlo=_mm512_add_epi64(Jlo,_mm512_mullo_epi64(H,_mm512_load_si512(jlo[a]+j)));Jhi=_mm512_add_epi64(Jhi,_mm512_mullo_epi64(H,_mm512_load_si512(jhi[a]+j)));Khi=_mm512_add_epi64(Khi,_mm512_mullo_epi64(H,_mm512_load_si512(jjhi[a]+j)));}
 LL s=_mm512_reduce_add_epi64(Slo),S=_mm512_reduce_add_epi64(Shi),j=_mm512_reduce_add_epi64(Jlo),J=_mm512_reduce_add_epi64(Jhi),k=_mm512_reduce_add_epi64(Khi);assert(s>=W&&S>=s&&J>=j);
 return {floor_ratio(I(T)*j,S),min<LL>(T*d,floor_ratio(I(T)*J+s-1,s)),min<LL>(T*d*d,floor_ratio(I(T)*k+s-1,s))};
}
I var(Mom m){return I(T)*m.m2-I(m.lo)*m.lo;}I val(Mom m){return var(m)+I(T)*m.hi;}
bool bound(I A,I B,I D,I den,I rhs){I diff=A>B?A-B:B-A;if(diff>=D)return max(A,B)*den<rhs;return (2*D*(A+B)+D*D+diff*diff)*den<4*D*rhs;}
bool safe(int a,int b,Mom A,Mom B){LL diff=max<LL>(0,B.hi-A.lo);I D=I(diff)*diff,den=I(GRID-a)*(GRID-a),rhs=I(T)*T*(I(d)*den+I(GRID)*GRID);I E=val(A),F=val(B);if(bound(E,F,D,den,rhs))return true;if(a>0){LL dl=max<LL>(0,B.lo-A.hi);I vmax=4*max(var(A),var(B))+D;if(dl>0&&vmax>0){I correction=I(8)*a*GRID*GRID*dl*T*T*T/(I(GRID-a)*(GRID-a)*(GRID-a)*vmax);if(bound(E,F-correction,D,den,rhs))return true;}}return false;}
bool cert(int a,int b,Mom A,Mom B,int depth){++nodes;maxdepth=max(depth,maxdepth);I den=I(GRID-a)*(GRID-a);if(I(d)*d*den<4*I(GRID)*GRID)return true;if(safe(a,b,A,B))return true;if(b-a<=1)return false;int m=(a+b)/2;Mom C=moment(m);return cert(a,m,A,C,depth+1)&&cert(m,b,C,B,depth+1);}
bool simple(const Core&K){for(int x:K.C){int s=0;for(int v=x;v&&s<3;v&=v-1)s+=l[__builtin_ctz(unsigned(v))];if(s<3)return false;}return true;}
void makebase(const Core&K,int i){for(int g=0;g<4;++g)fill_n(baseh[g],PAD,0);for(auto t:K.terms){int e=-t.k;for(int v=t.u;v;v&=v-1){int j=__builtin_ctz(unsigned(v));e+=j<i?l[j]:1;}assert(e>=0&&e<PAD);baseh[t.u>>i][e]+=t.c;}
 for(int g=0;g<4;++g)for(int k=0;k<5;++k)for(int j=1;j<PAD;++j)baseh[g][j]+=baseh[g][j-1];}
void makeh(const Core&K,int M){d=M-5;int a=l[K.p-2]-1,b=l[K.p-1]-1;LL total=0;for(int j=0;j<PAD;++j){LL x=baseh[0][j]+(j>=a?baseh[1][j-a]:0)+(j>=b?baseh[2][j-b]:0)+(j>=a+b?baseh[3][j-a-b]:0);assert(x>=0);if(j>d&&x!=0){cerr<<"BAD "<<K.id<<" M "<<M<<" j "<<j<<" x "<<x<<" lengths";for(int u:l)cerr<<" "<<u;cerr<<"\n";abort();}h[j]=x;total+=x;}assert(h[0]==1&&total<=LL(M)*(M-1)*(M-2)*(M-3)*(M-4)/120);}
void test(const Core&K,int M){++raw;if(!simple(K)){++invalid;return;}int mn=*min_element(l.begin(),l.end()),mx=*max_element(l.begin(),l.end());int shortc=count_if(l.begin(),l.end(),[](int a){return a<4;});if(mx-mn<=2||mn>=5||(K.p>=11&&mn>=4)||(K.p==12&&shortc==1)){++skip;return;}++tests;makeh(K,M);if(!cert(0,ZMAX,{0,0,0},moment(ZMAX),0)){++failed;cout<<"FAIL core "<<K.id<<" M "<<M<<" lengths";for(int x:l)cout<<" "<<x;cout<<endl;}}
bool canon(const Core&K,int n){for(auto&A:K.A){for(int j=0;j<n;++j){if(A[j]>=n)break;if(l[A[j]]<l[j])return false;if(l[A[j]]>l[j])break;}}return true;}
void compose(const Core&K,int i,int rem,int M){if(i==K.p){test(K,M);return;}if(i==K.p-2)makebase(K,i);for(int j=1;j<=min(maxlen,rem+1);++j){l[i]=j;if(canon(K,i+1))compose(K,i+1,rem-(j-1),M+j);}}
int main(int argc,char**argv){assert(argc>=3);init();readcores(argv[1]);maxlen=stoi(argv[2]);int start=argc>3?stoi(argv[3]):0,end=argc>4?stoi(argv[4]):67;for(int id=start;id<end;++id){auto&K=cores[id];if(K.p<=8||id==1||id==18||id==23||id==25||id==30||id==48)continue;raw=invalid=skip=tests=nodes=evals=failed=0;maxdepth=0;l.resize(K.p);compose(K,0,55-K.p,0);assert(raw==invalid+skip+tests);cout<<"core "<<id<<" p "<<K.p<<" maxlen "<<maxlen<<" raw "<<raw<<" invalid "<<invalid<<" skip "<<skip<<" tests "<<tests<<" failed "<<failed<<" nodes "<<nodes<<" evals "<<evals<<" depth "<<maxdepth<<endl;}return 0;}
