// Search seven sporadic Knuth orbits of binary semifields of order 512.
// Products: Combarro, Nicolas, Ranilla, Rua, On finite division rings with a
// designed automorphism group, doi:10.1002/mma.6167, Table 5.
// Search reduction: Agent32's binary-nine-trace-scion direct/inverse tests.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <vector>
using namespace std;
using U=uint16_t;
constexpr int N=9,Q=1<<N;
using Mat=array<U,N>;
struct Basis {
 array<U,N>b{};int d=0;
 bool add(int x){while(x){int i=31-__builtin_clz(x);if(!b[i]){b[i]=x;d++;return true;}x^=b[i];}return false;}
 bool has(int x) const {while(x){int i=31-__builtin_clz(x);if(!b[i])return false;x^=b[i];}return true;}
 vector<U> elements() const {vector<U> v{0};for(int x:b)if(x){int n=v.size();for(int i=0;i<n;i++)v.push_back(x^v[i]);}return v;}
};
U mv(const Mat &M,int x){int y=0;while(x){int i=__builtin_ctz(x);y^=M[i];x&=x-1;}return y;}
Mat comp(const Mat &A,const Mat &B){Mat R{};for(int i=0;i<N;i++)R[i]=mv(A,B[i]);return R;}
Mat ident(){Mat I{};for(int i=0;i<N;i++)I[i]=1<<i;return I;}
vector<U> ker(const Mat&M){Mat basis{},pre{};vector<U> k;for(int i=0;i<N;i++){int x=M[i],p=1<<i;while(x){int j=31-__builtin_clz(x);if(!basis[j]){basis[j]=x;pre[j]=p;break;}x^=basis[j];p^=pre[j];}if(!x)k.push_back(p);}return k;}
Mat invert(const Mat&M){Mat basis{},pre{},R{};for(int i=0;i<N;i++){int x=M[i],p=1<<i;while(x){int j=31-__builtin_clz(x);if(!basis[j]){basis[j]=x;pre[j]=p;break;}x^=basis[j];p^=pre[j];}assert(x);}for(int i=0;i<N;i++){int x=1<<i,p=0;while(x){int j=31-__builtin_clz(x);assert(basis[j]);x^=basis[j];p^=pre[j];}R[i]=p;assert(mv(M,p)==(1<<i));}return R;}
int mf(int a,int b){int r=0;while(b){if(b&1)r^=a;b>>=1;a<<=1;if(a&64)a^=91;}return r;}
int powers[64],mul[64][64],fq8[8],to8[64];
void setup(){powers[0]=1;for(int i=1;i<=63;i++)powers[i]=mf(powers[i-1],2);assert(powers[63]==1);bool seen[64]{};for(int i=0;i<63;i++){assert(!seen[powers[i]]);seen[powers[i]]=1;}for(int a=0;a<64;a++)for(int b=0;b<64;b++)mul[a][b]=mf(a,b);fill(to8,to8+64,-1);for(int a=0;a<8;a++){int v=0;for(int j=0;j<3;j++)if(a>>j&1)v^=powers[9*j];fq8[a]=v;assert(to8[v]<0);to8[v]=a;}}
int powq(int x,int i){for(int j=0;j<i;j++)x=mul[x][x];return x;}
int tr8(int x){int r=x^powq(x,3);assert(to8[r]>=0);return r;}
int coef(int exp){return exp<0?0:powers[exp];}
// Plane IDs 1,2,4,6,9,5,11 represent the seven listed Knuth classes.
const int coeffs[7][7]={{1,12,-1,6,-1,-1,42},{2,13,58,2,-1,-1,5},{4,46,6,6,-1,-1,19},{6,38,12,2,-1,-1,4},{9,29,5,6,-1,-1,14},{5,34,18,2,-1,-1,42},{11,-1,27,-1,3,45,-1}};
int prod(int v,int w,int which){int a=fq8[v&7],b=v>>3,c=fq8[w&7],d=w>>3;auto C=coeffs[which];int F=tr8(mul[coef(C[1])][mul[powq(b,3)][d]]^mul[coef(C[2])][mul[powq(b,4)][powq(d,1)]]^mul[coef(C[3])][mul[powq(b,5)][powq(d,2)]]);int G=mul[coef(C[4])][mul[powq(b,3)][powq(d,1)]]^mul[coef(C[5])][mul[powq(b,1)][powq(d,3)]]^mul[coef(C[6])][mul[powq(b,5)][powq(d,5)]];int ac=mul[a][c]^F;assert(to8[ac]>=0);return to8[ac]|((mul[a][d]^mul[c][b]^G)<<3);}
Mat E[Q],Ei[Q],M[Q];U invEv[Q][Q];
int plane,permidx;uint64_t pairs,tests,eligible,nodes,invariant,deg5,deg23;int best;
void reset(){pairs=tests=eligible=nodes=invariant=deg5=deg23=0;best=0;}
void prepare(int which,int pi){array<int,3> perm{0,1,2};for(int i=0;i<pi;i++)assert(next_permutation(perm.begin(),perm.end()));int T[N][N][N]{};for(int i=0;i<N;i++)for(int j=0;j<N;j++){int z=prod(1<<i,1<<j,which);for(int k=0;k<N;k++)T[i][j][k]=(z>>k)&1;}
 for(int a=0;a<Q;a++){M[a]={};for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(a>>i&1)for(int k=0;k<N;k++){int c[3];c[perm[0]]=i;c[perm[1]]=j;c[perm[2]]=k;if(T[c[0]][c[1]][c[2]])M[a][j]^=1<<k;}}
 for(int a=1;a<Q;a++){auto inv=invert(M[a]);for(int x=0;x<Q;x++)invEv[a][x]=mv(inv,x);}
 for(int x=1;x<Q;x++){for(int i=0;i<N;i++)E[x][i]=mv(M[1<<i],x);Ei[x]=invert(E[x]);}
 plane=coeffs[which][0];permidx=pi;reset();
}
void vecout(const char* label,const vector<U>&v){cout<<" "<<label;for(U a:v)cout<<" "<<a;}
void basisout(const char* label,const Basis&B){cout<<" "<<label;for(U a:B.b)if(a)cout<<" "<<a;}
bool verify_star(const Basis&W,const Basis&Ubase,const Mat&offset,bool inverse){assert(W.d>=4&&Ubase.d==5);int cnt4=0,cnt0=0;for(int a=0;a<Q;a++){int count=0;for(int w:W.elements())if(Ubase.has((inverse?invEv[a][w]:mv(M[a],w))^mv(offset,w)))count++;assert(count==1||count==16);cnt4+=count==16;cnt0+=count==1;}assert(cnt4==32&&cnt0==480);return true;}
int rank32(const vector<uint32_t>&v){uint32_t b[32]={};int r=0;for(uint32_t x:v)while(x){int i=31-__builtin_clz(x);if(!b[i]){b[i]=x;r++;break;}x^=b[i];}return r;}
bool direct_check(int x,int y,const vector<U>& A){assert(A.size()==5);Basis Ubase;for(int a:A)assert(Ubase.add(mv(E[x],a)));auto red=[&](int v){for(int j=N-1;j>=0;j--)if((v>>j&1)&&Ubase.b[j])v^=Ubase.b[j];int p=0,k=0;for(int j=0;j<N;j++)if(!Ubase.b[j]){p|=(v>>j&1)<<k;k++;}assert(k==4);return p;};vector<uint32_t> cols;for(int j=0;j<N;j++){uint32_t p=0;for(int i=0;i<5;i++)p|=red(mv(E[1<<j],A[i]))<<(4*i);cols.push_back(p);}int d=N-rank32(cols);assert(d>=2);best=max(best,d);if(d<4)return false;Basis W;for(int w=1;w<Q&&W.d<4;w++){uint32_t p=0;for(int i=0;i<N;i++)if(w>>i&1)p^=cols[i];if(!p)W.add(w);}assert(W.d==4);verify_star(W,Ubase,Mat{},false);cout<<"FOUND direct plane "<<plane<<" perm "<<permidx<<" x "<<x<<" y "<<y;vecout("A",A);basisout("U",Ubase);basisout("W",W);cout<<endl;return true;}
vector<int> irred5(){vector<int> p;auto rem=[](int a,int b){int d=31-__builtin_clz(b);while(a&&31-__builtin_clz(a)>=d)a^=b<<((31-__builtin_clz(a))-d);return a;};for(int f=33;f<64;f+=2)if(rem(f,3)&&rem(f,7))p.push_back(f);assert(p.size()==6);return p;}
bool direct(int lim){auto pol5=irred5();for(int x=1;x<lim;x++)for(int y=x+1;y<lim;y++)if((x^y)>y){pairs++;Mat T=comp(Ei[x],E[y]);array<Mat,6>P{};P[0]=ident();P[1]=T;for(int i=2;i<=5;i++)P[i]=comp(T,P[i-1]);auto pk=[&](int f){Mat R{};for(int j=0;j<=5;j++)if(f>>j&1)for(int i=0;i<N;i++)R[i]^=P[j][i];return ker(R);};for(int f:pol5){auto A=pk(f);if(!A.empty()){assert(A.size()==5);deg5++;if(direct_check(x,y,A))return true;}}auto B=pk(7);if(!B.empty())for(int f:{11,13}){auto C=pk(f);if(C.empty())continue;assert(C.size()==3);for(int mask=1;mask<(1<<B.size());mask++){int a=0;for(int i=0;i<(int)B.size();i++)if(mask>>i&1)a^=B[i];int b=mv(T,a);if(a>b||a>(a^b))continue;vector<U>A=C;A.push_back(a);A.push_back(b);deg23++;if(direct_check(x,y,A))return true;}}}cout<<"NO direct plane "<<plane<<" perm "<<permidx<<" pairs "<<pairs<<" d5 "<<deg5<<" d23 "<<deg23<<" best "<<best<<endl;return false;}
bool extend(int x,int y,int t,const Basis&B){invariant++;vector<U>S;for(int a=0;a<Q;a++)if(B.has(invEv[a][x]^t))S.push_back(a);assert(S.size()==32);assert(find(S.begin(),S.end(),0)==S.end());int a0=S[0];Basis W;for(int w=1;w<Q;w++){bool ok=1;for(int a:S)if(!B.has(invEv[a][w]^invEv[a0][w])){ok=0;break;}if(ok)W.add(w);}assert(W.d>=2);best=max(best,W.d);if(W.d<4)return false;Basis W4;for(int v:W.b)if(v&&W4.d<4)W4.add(v);Mat offset;for(int i=0;i<N;i++)offset[i]=invEv[a0][1<<i];verify_star(W4,B,offset,true);cout<<"FOUND inverse plane "<<plane<<" perm "<<permidx<<" x "<<x<<" y "<<y<<" t "<<t<<" offset slope "<<a0;basisout("U",B);basisout("W",W4);vecout("A",S);cout<<endl;return true;}
bool solve(int x,int y,int t,const array<U,Q>&g){tests++;array<uint8_t,Q>vis{};vis[0]=1;vector<Basis> bs;vector<U> reps;int total=0;const int gt=g[t];auto f=[&](int a){return g[a^t]^gt;};for(int a=1;a<Q;a++)if(!vis[a]){Basis B;int cur=a,n=0;do{vis[cur]=1;n++;if(B.d<=5)B.add(cur);cur=f(cur);}while(cur!=a);if(B.d<=5&&n<=31&&!B.has(t)){bs.push_back(B);reps.push_back(a);total+=n;}}if(total<31)return false;eligible++;auto close=[&](Basis&B){for(;;){if(B.d>5||B.has(t))return false;int d=B.d;auto v=B.elements();for(int a:v){B.add(f(a));if(B.d>5)return false;}if(B.d==d)return true;}};function<bool(Basis,int)>dfs=[&](Basis B,int start){nodes++;if(B.d==5)return extend(x,y,t,B);for(int i=start;i<(int)bs.size();i++){if(B.has(reps[i]))continue;Basis C=B;for(int a:bs[i].b)if(a)C.add(a);if(!close(C))continue;if(dfs(C,i+1))return true;}return false;};return dfs(Basis{},0);}
bool inverse_search(int lim){vector<int>offsets;for(int t=1;t<Q;t++)if(__builtin_popcount(t)<=4)offsets.push_back(t);assert(offsets.size()==255);for(int x=1;x<lim;x++)for(int y=x+1;y<lim;y++)if((x^y)>y){pairs++;array<U,Q>g{};array<uint8_t,Q>seen{},seen2{};for(int a=0;a<Q;a++){int u=invEv[a][x],v=invEv[a][y];assert(!seen[u]&&!seen2[u^v]);seen[u]=1;seen2[u^v]=1;g[u]=v;}for(int t:offsets)if(solve(x,y,t,g))return true;}cout<<"NO inverse plane "<<plane<<" perm "<<permidx<<" pairs "<<pairs<<" tests "<<tests<<" eligible "<<eligible<<" nodes "<<nodes<<" invariant "<<invariant<<" best "<<best<<endl;return false;}
int main(int argc,char**argv){setup();int mode=argc>1?atoi(argv[1]):0,lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):42;assert(0<=lo&&lo<=hi&&hi<=42);for(int k=lo;k<hi;k++){prepare(k/6,k%6);if(mode==0?direct(128):inverse_search(128))return 0;}cout<<"COMPLETED "<<mode<<" "<<lo<<" "<<hi<<endl;}
