// Exhaustive AGL(6,2)-orbits of Boolean functions of degree <=3,
// with doubly-even affine codes, and their rank-four quotient deck invariants.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <map>
#include <set>
#include <vector>
using namespace std;using U=uint64_t;using u32=uint32_t;using u16=uint16_t;
using Mat=U;constexpr int k=6,N=64;static Mat ID;
static int transform(int p,int a){if(a==0)return ((p<<1)&63)|(p>>5);if(a==1)return (p&~3)|((p&1)<<1)|((p&2)>>1);return p^((p&1)<<1);}
static int app(Mat A,int x){int y=0;for(;x;x&=x-1)y^=(A>>(6*__builtin_ctz(x)))&63;return y;}
static Mat mul(Mat A,Mat B){Mat C=0;for(int i=0;i<6;i++)C|=U(app(A,(B>>(6*i))&63))<<(6*i);return C;}
static Mat inv(Mat A){Mat B=0;for(int p=1;p<64;p++){int q=app(A,p);if(!(q&(q-1)))B|=U(p)<<(6*__builtin_ctz(q));}assert(mul(A,B)==ID);return B;}
static bool fixes(Mat A,int i){return (A&((1ull<<(6*i))-1))==(ID&((1ull<<(6*i))-1));}
static U eval_mono(int mon){U t=0;for(int p=0;p<64;p++)if((p&mon)==mon)t|=1ull<<p;return t;}
static U anf(U t){for(int i=0;i<6;i++)for(int p=0;p<64;p++)if((p>>i)&1)if((t>>(p^(1<<i)))&1)t^=1ull<<p;return t;}
static U act(U t,Mat A,int shift=0){U z=0;for(int p=0;p<64;p++)if((t>>(app(A,p)^shift))&1)z|=1ull<<p;return z;}
static vector<int> m2,m3;static vector<U> t2,t3;static U linmask[64],monoval[64];static u32 tri[3][20];static Mat gen[3];
static u32 top(U a){u32 q=0;for(int i=0;i<20;i++)if((a>>m3[i])&1)q|=1u<<i;return q;}
static u32 lower(U a){u32 q=0;for(int i=0;i<22;i++)if((a>>m2[i])&1)q|=1u<<i;return q;}
static U truth(u32 x,const vector<U>&t){U z=0;for(;x;x&=x-1)z^=t[__builtin_ctz(x)];return z;}
static void init(){for(int i=0;i<6;i++)ID|=U(1<<i)<<(6*i);for(int a=0;a<3;a++)for(int i=0;i<6;i++)gen[a]|=U(transform(1<<i,a))<<(6*i);
 for(int x=0;x<64;x++)if(__builtin_popcount(x)<=2){m2.push_back(x);t2.push_back(eval_mono(x));}else if(__builtin_popcount(x)==3){m3.push_back(x);t3.push_back(eval_mono(x));}assert(m2.size()==22&&m3.size()==20);
 for(int a=0;a<3;a++)for(int i=0;i<20;i++)tri[a][i]=top(anf(act(t3[i],gen[a])));
 for(int v=0;v<64;v++)for(int p=0;p<64;p++)if(__builtin_popcount(v&p)&1)linmask[v]|=1ull<<p;
 for(int p=0;p<64;p++)for(int i=0;i<22;i++)if((p&m2[i])==m2[i])monoval[p]|=1ull<<i;
}
static u32 trans_cub(u32 x,int a){u32 y=0;for(;x;x&=x-1)y^=tri[a][__builtin_ctz(x)];return y;}
// Exact stabilizer chain. R_i[y] maps e_i to y while fixing earlier e_j.
struct Group{
 vector<Mat> gs;array<array<Mat,64>,6> R{},RI{};array<vector<int>,6> orb;
 void rebuild(){for(int i=0;i<6;i++){R[i].fill(0);RI[i].fill(0);orb[i].clear();int x0=1<<i;R[i][x0]=ID;RI[i][x0]=ID;orb[i].push_back(x0);for(size_t j=0;j<orb[i].size();j++){int x=orb[i][j];for(Mat g:gs)if(fixes(g,i)){int y=app(g,x);if(!R[i][y]){R[i][y]=mul(g,R[i][x]);RI[i][y]=inv(R[i][y]);orb[i].push_back(y);}}}}}
 Mat sift(Mat A,int i=0){for(;i<6;i++){int y=app(A,1<<i);if(!R[i][y])return A;A=mul(RI[i][y],A);}assert(A==ID);return ID;}
 void add(Mat A){Mat s=sift(A);if(s==ID)return;gs.push_back(s);for(;;){rebuild();Mat extra=ID;for(int i=0;i<6&&extra==ID;i++)for(int x:orb[i]){for(Mat g:gs)if(fixes(g,i)){int y=app(g,x);assert(R[i][y]);Mat a=mul(RI[i][y],mul(g,R[i][x]));Mat b=sift(a,i+1);if(b!=ID){extra=b;break;}}if(extra!=ID)break;}if(extra==ID)break;gs.push_back(extra);}}
 U order(){U z=1;for(int i=0;i<6;i++)z*=orb[i].size();return z;}
};
static vector<array<int,16>> subs;
static void init_subs(){for(int a=1;a<64;a++)for(int b=a+1;b<64;b++)if((a^b)>b){array<int,16> U{};int j=0;for(int p=0;p<64;p++)if(!(__builtin_popcount(p&a)&1)&&!(__builtin_popcount(p&b)&1))U[j++]=p;assert(j==16);subs.push_back(U);}assert(subs.size()==651);}
// Given W=Walsh transform of indicator, evaluate 4D pushforward by inverse transform.
static array<int,16> quot(const int *W,const array<int,16>&S){array<int,16> a{};for(int j=0;j<16;j++)a[j]=W[S[j]];for(int s=1;s<16;s*=2)for(int i=0;i<16;i+=2*s)for(int j=0;j<s;j++){int x=a[i+j],y=a[i+j+s];a[i+j]=x+y;a[i+j+s]=x-y;}for(int&x:a){assert(x%16==0&&x>=0&&x<=64);x/=16;}return a;}
static void walsh(U t,int *W){for(int i=0;i<64;i++)W[i]=(t>>i)&1;for(int s=1;s<64;s*=2)for(int i=0;i<64;i+=2*s)for(int j=0;j<s;j++){int x=W[i+j],y=W[i+j+s];W[i+j]=x+y;W[i+j+s]=x-y;}}
// Coarse AGL-invariants; different invariant decks imply different true decks.
static U qkey(const int *W,const array<int,16>&S,const array<int,16>&a){U w=0;int b[5]={},v[5]={};for(int x:a){assert(x>=0&&x<=4);b[x]++;}for(int j=1;j<16;j++){int x=abs(W[S[j]]);assert(x<=64&&x%4==0);if(x/4<=4)v[x/4]++;else return ~0ull;}for(int i=0;i<5;i++){w=w*17+b[i];w=w*17+v[i];}return w;}
static vector<U> deck(U t){int W[64];walsh(t,W);vector<U>d;d.reserve(651);for(auto&S:subs)d.push_back(qkey(W,S,quot(W,S)));sort(d.begin(),d.end());return d;}
static bool eligible(U t){int n=__builtin_popcountll(t);if(n<22||n%4)return false;for(int v=1;v<64;v++){int w=__builtin_popcountll(t&linmask[v]);if(w%4||w<=4||n-w<=4)return false;}U row[22]={};int rank=0;for(U u=t;u;u&=u-1){U a=monoval[__builtin_ctzll(u)];while(a){int j=63-__builtin_clzll(a);if(row[j])a^=row[j];else{row[j]=a;rank++;break;}}}return rank==22;}
// Exact affine equivalence of quotient functions on 16 points.
static bool eq_rec(const array<int,16>&f,const array<int,16>&g,int t,int d,array<int,16>&im,int used){if(d==4)return true;int n=1<<d;for(int b=1;b<16;b++)if(!(used>>b&1)){bool ok=true;int nu=used;for(int j=0;j<n;j++){int v=im[j]^b;im[n+j]=v;nu|=1<<v;if(f[n+j]!=g[t^v]){ok=false;break;}}if(ok&&eq_rec(f,g,t,d+1,im,nu))return true;}return false;}
static bool equiv(const array<int,16>&f,const array<int,16>&g){array<int,16> im{};for(int t=0;t<16;t++)if(f[0]==g[t]&&eq_rec(f,g,t,0,im,1))return true;return false;}
static bool same_deck(U f,U g){int W[64],V[64];walsh(f,W);walsh(g,V);map<U,vector<pair<array<int,16>,int>>> classes;for(auto&S:subs){auto a=quot(W,S);U key=qkey(W,S,a);auto&v=classes[key];bool found=false;for(auto&[b,n]:v)if(equiv(a,b)){n++;found=true;break;}if(!found)v.push_back({a,1});}for(auto&S:subs){auto a=quot(V,S);U key=qkey(V,S,a);auto it=classes.find(key);if(it==classes.end())return false;bool found=false;for(auto&[b,n]:it->second)if(n>0&&equiv(a,b)){n--;found=true;break;}if(!found)return false;}return true;}
struct AffAct{u32 off;array<u32,2048>lo,hi;u32 operator()(u32 x)const{return off^lo[x&2047]^hi[x>>11];}};
static AffAct make_act(Mat A,int shift,U t){U a=anf(act(t,A,shift));assert(top(a)==top(anf(t)));AffAct B{};B.off=lower(a);u32 c[22];for(int i=0;i<22;i++)c[i]=lower(anf(act(t2[i],A,shift)));for(int x=1;x<2048;x++){int y=x&(x-1),i=__builtin_ctz(x);B.lo[x]=B.lo[y]^c[i];B.hi[x]=B.hi[y]^c[i+11];}return B;}
static vector<bool> seen(1<<20);static vector<Mat> R(1<<20),RI(1<<20);static vector<u32> qc,ql;static vector<bool> sl(1<<22);
int main(){init();init_subs();U gl=1;for(int i=0;i<6;i++)gl*=64-(1<<i);printf("GL6 order=%llu\n",(unsigned long long)gl);map<vector<U>,vector<U>> decks;int nclasses=0,elig=0,coarse=0,coll=0;
 for(u32 x=0;x<(1u<<20);x++)if(!seen[x]){seen[x]=true;R[x]=RI[x]=ID;qc.clear();qc.push_back(x);for(size_t i=0;i<qc.size();i++)for(int a=0;a<3;a++){u32 z=qc[i],y=trans_cub(z,a);if(!seen[y]){seen[y]=true;R[y]=mul(R[z],gen[a]);RI[y]=inv(R[y]);qc.push_back(y);}}assert(gl%qc.size()==0);U target=gl/qc.size();Group G;G.rebuild();for(u32 z:qc){for(int a=0;a<3;a++){u32 y=trans_cub(z,a);Mat s=mul(mul(R[z],gen[a]),RI[y]);G.add(s);if(G.order()==target)break;}if(G.order()==target)break;}assert(G.order()==target);U t=truth(x,t3);vector<AffAct> acts;for(Mat g:G.gs)acts.push_back(make_act(g,0,t));for(int i=0;i<6;i++)acts.push_back(make_act(ID,1<<i,t));printf("cubic %05x orbit=%zu stab=%llu gens=%zu\n",x,qc.size(),(unsigned long long)G.order(),G.gs.size());fflush(stdout);
 fill(sl.begin(),sl.end(),false);int cl=0,ne=0;U total=0;for(u32 q=0;q<(1u<<22);q++)if(!sl[q]){sl[q]=true;ql.clear();ql.push_back(q);for(size_t j=0;j<ql.size();j++)for(auto&a:acts){u32 y=a(ql[j]);if(!sl[y]){sl[y]=true;ql.push_back(y);}}cl++;total+=ql.size();U f=t^truth(q,t2);if(!eligible(f))continue;ne++;elig++;auto d=deck(f);auto&v=decks[d];for(U g:v){coarse++;bool e=same_deck(f,g);if(e)coll++;printf("%s %016llx %016llx n=%d\n",e?"COLLISION":"coarse-separated",(unsigned long long)g,(unsigned long long)f,__builtin_popcountll(f));fflush(stdout);}v.push_back(f);}
 assert(total==(1u<<22));nclasses+=cl;printf("DONE cubic %05x lower_orbits=%d total=%llu eligible=%d\n",x,cl,(unsigned long long)total,ne);fflush(stdout);}
 printf("DONE all AGL6 cubic classes=%d eligible=%d coarse_pairs=%d deck_collisions=%d\n",nclasses,elig,coarse,coll);
}
