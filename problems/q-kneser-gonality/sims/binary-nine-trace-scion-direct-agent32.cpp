#include <bits/stdc++.h>
using namespace std; using U=uint16_t;
const int N=9,Q=1<<N;
using Mat=array<U,N>;
U mul[Q][Q],sq[Q],tr1[Q],tr3[Q];
int mf(int a,int b){int r=0;while(b){if(b&1)r^=a;b>>=1;a<<=1;if(a&Q)a^=Q|17;}return r;}
void setup(){for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)mul[a][b]=mf(a,b);for(int a=1;a<Q;a++){bool ok=0;for(int b=1;b<Q;b++)if(mul[a][b]==1){ok=1;break;}assert(ok);}for(int a=0;a<Q;a++)sq[a]=mul[a][a];for(int a=0;a<Q;a++){int x=a,t=0;for(int i=0;i<9;i++){t^=x;x=sq[x];}assert(x==a&&t<2);tr1[a]=t;x=a;t=0;for(int i=0;i<3;i++){t^=x;x=sq[sq[sq[x]]];}assert(x==a&&sq[sq[sq[t]]]==t);tr3[a]=t;}}
U mv(const Mat&M,int x){int y=0;while(x){int i=__builtin_ctz(x);y^=M[i];x&=x-1;}return y;}
Mat ident(){Mat I{};for(int i=0;i<N;i++)I[i]=1<<i;return I;}
Mat comp(const Mat&A,const Mat&B){Mat R{};for(int i=0;i<N;i++)R[i]=mv(A,B[i]);return R;}
vector<U> ker(const Mat&M){Mat basis{},pre{};vector<U> k;for(int i=0;i<N;i++){int x=M[i],p=1<<i;while(x){int j=31-__builtin_clz(x);if(!basis[j]){basis[j]=x;pre[j]=p;break;}x^=basis[j];p^=pre[j];}if(!x)k.push_back(p);}return k;}
Mat invert(const Mat&M){Mat basis{},pre{},R{};for(int i=0;i<N;i++){int x=M[i],p=1<<i;while(x){int j=31-__builtin_clz(x);if(!basis[j]){basis[j]=x;pre[j]=p;break;}x^=basis[j];p^=pre[j];}assert(x);}for(int i=0;i<N;i++){int x=1<<i,p=0;while(x){int j=31-__builtin_clz(x);x^=basis[j];p^=pre[j];}R[i]=p;assert(mv(M,p)==(1<<i));}return R;}
Mat E[Q],Ei[Q];
int trace8=1;
int star(int x,int a,int z){return mul[x][sq[a]]^(trace8?(mul[a][tr3[x]]^tr3[mul[x][a]]):0)^(tr1[mul[x][z]]?a:0)^(tr1[mul[x][a]]?z:0);}
int rank20(vector<uint32_t> v){uint32_t b[32]={};int r=0;for(uint32_t x:v)while(x){int i=31-__builtin_clz(x);if(!b[i]){b[i]=x;r++;break;}x^=b[i];}return r;}
uint64_t cand=0,spaces2=0,deg5=0,deg23=0;int best=0;
bool check(int z,int x,int y,const vector<U>& A){assert(A.size()==5);cand++;Mat Ubase{};vector<U> u;for(int a:A){int v=mv(E[x],a);u.push_back(v);while(v){int j=31-__builtin_clz(v);if(!Ubase[j]){Ubase[j]=v;break;}v^=Ubase[j];}assert(v);}auto red=[&](int v){for(int j=N-1;j>=0;j--)if((v>>j&1)&&Ubase[j])v^=Ubase[j];int p=0,k=0;for(int j=0;j<N;j++)if(!Ubase[j]){p|=(v>>j&1)<<k;k++;}assert(k==4);return p;};vector<uint32_t> cols;for(int j=0;j<N;j++){uint32_t p=0;for(int i=0;i<5;i++)p|=red(mv(E[1<<j],A[i]))<<(4*i);cols.push_back(p);}int d=N-rank20(cols);assert(d>=2);if(d>best){best=d;cout<<"best "<<d<<" z "<<z<<" x "<<x<<" y "<<y<<" A";for(int a:A)cout<<" "<<a;cout<<" U";for(int a:u)cout<<" "<<a;cout<<endl;}if(d<4)return false;vector<int>w;for(int a=1;a<Q;a++){uint32_t p=0;for(int i=0;i<N;i++)if(a>>i&1)p^=cols[i];if(!p)w.push_back(a);}cout<<"FOUND z "<<z<<" x "<<x<<" y "<<y<<" A";for(int a:A)cout<<" "<<a;cout<<" U";for(int a:u)cout<<" "<<a;cout<<" W";for(int a:w)cout<<" "<<a;cout<<endl;return true;}
vector<int> irred5(){vector<int> p;auto rem=[](int a,int b){int d=31-__builtin_clz(b);while(a&&31-__builtin_clz(a)>=d)a^=b<<((31-__builtin_clz(a))-d);return a;};for(int f=33;f<64;f+=2)if(rem(f,3)&&rem(f,7))p.push_back(f);assert(p.size()==6);return p;}
int main(int argc,char**argv){setup();auto pol5=irred5();int z0=argc>1?atoi(argv[1]):0,z1=argc>2?atoi(argv[2]):Q;trace8=argc>3?atoi(argv[3]):1;for(int z=z0;z<z1;z++){for(int x=1;x<Q;x++){for(int i=0;i<N;i++)E[x][i]=star(x,1<<i,z);Ei[x]=invert(E[x]);}
 for(int x=1;x<128;x++)for(int y=x+1;y<128;y++)if((x^y)>y){spaces2++;Mat T=comp(Ei[x],E[y]);array<Mat,6>P{};P[0]=ident();P[1]=T;for(int i=2;i<=5;i++)P[i]=comp(T,P[i-1]);auto pk=[&](int f){Mat M{};for(int j=0;j<=5;j++)if(f>>j&1)for(int i=0;i<N;i++)M[i]^=P[j][i];return ker(M);};
 for(int f:pol5){auto A=pk(f);if(!A.empty()){assert(A.size()==5);deg5++;if(check(z,x,y,A))return 0;}}
 auto B=pk(7);if(!B.empty()){for(int f:{11,13}){auto C=pk(f);if(C.empty())continue;assert(C.size()==3);for(int mask=1;mask<(1<<B.size());mask++){int a=0;for(int i=0;i<(int)B.size();i++)if(mask>>i&1)a^=B[i];int b=mv(T,a);if(a>b||a>(a^b))continue;vector<U>A=C;A.push_back(a);A.push_back(b);deg23++;if(check(z,x,y,A))return 0;}}}
 }
 if(z%32==31)cout<<"through "<<z<<" pairs "<<spaces2<<" d5 "<<deg5<<" d23 "<<deg23<<" candidates "<<cand<<" best "<<best<<endl;
 }cout<<"NO SOLUTION z "<<z0<<" "<<z1<<" pairs "<<spaces2<<" d5 "<<deg5<<" d23 "<<deg23<<" candidates "<<cand<<" best "<<best<<endl;return 0;}
