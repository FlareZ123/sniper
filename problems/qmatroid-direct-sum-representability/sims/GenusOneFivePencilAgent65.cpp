#include <bits/stdc++.h>
#include <omp.h>
#include <immintrin.h>
using namespace std;using U=uint32_t;using L=uint64_t;
constexpr int T=5,D=32;constexpr U top=1u<<31;
U lows[T],keep;vector<L> table(1ull<<(D-T-1-6));vector<U> terms[D]; int ei[T][T];
U swapvar(U p,int i){int h=1<<i;U m=lows[i];return ((p&m)<<h)|((p&~m)>>h);}
U trans(U p,int i){return p^((p&~lows[i])>>(1<<i));}
U normalize(U p){assert(p);int j=31-__builtin_clz(p);for(int i=0;i<T;i++)if(!(j>>i&1))p=swapvar(p,i);for(int i=0;i<T;i++)if(p>>(31-(1<<i))&1)p=trans(p,i);return p;}
bool bad(U p){if(!p)return false;U x=_pext_u32(normalize(p),keep);return table[x>>6]>>(x&63)&1;}
void prepare(){keep=~top;for(int i=0;i<T;i++){keep &= ~(1u<<(31-(1<<i)));for(int j=0;j<D;j++)if(!(j>>i&1))lows[i]|=1u<<j;}int e=0;for(int i=0;i<T;i++)for(int j=0;j<T;j++)if(i!=j)ei[i][j]=e++;for(int s=0;s<D;s++){vector<int>a;for(int i=0;i<T;i++)if(s>>i&1)a.push_back(i);vector<int>b=a;do{U x=0;bool ok=true;for(int j=0;j<(int)a.size();j++){if(a[j]==b[j]){ok=false;break;}x|=1u<<ei[a[j]][b[j]];}if(ok)terms[s].push_back(x);}while(next_permutation(b.begin(),b.end()));}int cnt=0;for(U a=0;a<(1u<<e);a++){U p=top;for(int s=1;s<D;s++){int bit=0;for(U t:terms[s])bit^=(a&t)==t;if(bit)p|=1u<<(31-s);}U k=_pext_u32(p,keep);if(!(table[k>>6]>>(k&63)&1)){table[k>>6]|=1ull<<(k&63);cnt++;}}cerr<<"det patterns "<<cnt<<'\n';assert(cnt==241269);}


uint8_t bad4[65536];
using V=uint64_t;
int a1,a2,a3,a4,a6;
V bp[32][32];
int weight(int i){return i?i+1:0;}
V mon(int k,int y){int w=2*k+3*y;int i=w?w-1:0;assert(i<64);return 1ull<<i;}
void prepcurve(int id){a1=id&1;a2=id>>1&1;a3=id>>2&1;a4=id>>3&1;a6=id>>4&1;for(int i=0;i<32;i++)for(int j=0;j<32;j++){int wi=weight(i),wj=weight(j),yi=wi&1,yj=wj&1,ki=(wi-3*yi)/2,kj=(wj-3*yj)/2,k=ki+kj;if(yi&&yj)bp[i][j]=(a1?mon(k+1,1):0)^(a3?mon(k,1):0)^mon(k+3,0)^(a2?mon(k+2,0):0)^(a4?mon(k+1,0):0)^(a6?mon(k,0):0);else bp[i][j]=mon(k,yi+yj);}}
bool smooth(int id){int a1=id&1,a2=id>>1&1,a3=id>>2&1,a4=id>>3&1,a6=id>>4&1;int b2=a1,b4=a1*a3,b6=a3,b8=(a1*a6)^(a1*a3*a4)^(a2*a3)^a4;return b2*b8^b6^b2*b4*b6;}
V mul(V a,V b){V x=0;while(a){int i=__builtin_ctzll(a);a&=a-1;assert(i<32);V y=b;while(y){int j=__builtin_ctzll(y);y&=y-1;assert(j<32);x^=bp[i][j];}}return x;}
bool good(const array<V,32>&v,int n,int* rankout=nullptr){V piv[64]={};U why[64]={},ker[32]={};int k=0;auto badn=[&](U p){return n<=16?bool(bad4[p]):bad(p);};for(int i=0;i<n;i++){V x=v[i];U w=1u<<i;while(x){int j=63-__builtin_clzll(x);if(!piv[j]){piv[j]=x;why[j]=w;break;}x^=piv[j];w^=why[j];}if(!x){if(badn(w))return false;ker[k++]=w;}}if(rankout)*rankout=n-k;U p=0;for(L i=1;i<(1ull<<k);i++){p^=ker[__builtin_ctzll(i)];if(badn(p))return false;}return true;}
struct Plane{V a,b;int deg,q,u,v;};vector<Plane> planes;L visited[6],passed[6];int bound,firstlo=0,firsthi=INT_MAX;array<int,5> choice;vector<bool> firstok;
void dfs(int start,int d,int used,const array<V,32>&v){if(d==5)return;for(int i=max(start,d==0?firstlo:0);i<(int)planes.size()&&(d||i<firsthi);i++){auto p=planes[i];if(used+p.deg*(5-d)>bound)break;if(!d&&!firstok[i])continue;array<V,32>w{};for(int j=0;j<(1<<d);j++){w[j]=mul(v[j],p.a);w[j+(1<<d)]=mul(v[j],p.b);}visited[d+1]++;int rank=0;if(!good(w,1<<(d+1),&rank))continue;passed[d+1]++;choice[d]=i;if(d==4){cout<<"WITNESS curve "<<a1<<a2<<a3<<a4<<a6<<" total "<<used+p.deg<<" rank "<<rank;for(int j=0;j<5;j++){auto z=planes[choice[j]];cout<<" ("<<z.a<<","<<z.b<<","<<z.deg<<","<<z.q<<","<<z.u<<","<<z.v<<")";}cout<<'\n'<<flush;}else dfs(i+1,d+1,used+p.deg,w);}}

// A degree-31 point separates all ratios of pole budget <=12 (cross-product pole budget <=24).
constexpr U MASK31=0x7fffffffu;
U f31mul(U a,U b){auto v=_mm_clmulepi64_si128(_mm_set_epi64x(0,a),_mm_set_epi64x(0,b),0);L p=(L)_mm_cvtsi128_si64(v),h=p>>31;L t=(p&MASK31)^h^(h<<3);h=t>>31;return ((t&MASK31)^h^(h<<3));}
U fpow(U a,L n){U x=1;while(n){if(n&1)x=f31mul(x,a);a=f31mul(a,a);n>>=1;}return x;}
U finv(U a){assert(a);return fpow(a,MASK31-1);}
void check31(){// degree 31 prime; irreducibility by X^(2^31)=X and no roots.
 U x=2;for(int i=0;i<31;i++)x=f31mul(x,x);assert(x==2&&f31mul(1,1)==1);
}
U pointx,pointy;U bval[32];
void pickpoint(){for(U x=2;x<10000;x++){U c=(a1?x:0)^a3;U rhs=f31mul(f31mul(x,x),x)^(a2?f31mul(x,x):0)^(a4?x:0)^a6;U y=0;if(!c)y=fpow(rhs,1ull<<30);else{U z=f31mul(rhs,finv(f31mul(c,c)));U h=z,t=z;for(int j=1;j<=15;j++){t=f31mul(t,t);t=f31mul(t,t);h^=t;}if((f31mul(h,h)^h)!=z)continue;y=f31mul(c,h);}assert((f31mul(y,y)^f31mul(c,y))==rhs);pointx=x;pointy=y;break;}assert(pointx>1);for(int j=0;j<32;j++){int w=weight(j),z=w&1;int k=(w-3*z)/2;bval[j]=f31mul(fpow(pointx,k),z?pointy:1);}}
U evalat(V a,const U* val){U v=0;while(a){int j=__builtin_ctzll(a);a&=a-1;v^=val[j];}return v;}
U eval(V a){return evalat(a,bval);}
U ratio_key(V a,V b,const U* val){U x=evalat(a,val),y=evalat(b,val);assert(x&&y&&x!=y);U r=f31mul(x,finv(y)),s=f31mul(y,finv(x^y)),t=f31mul(x^y,finv(x));return min({r,r^1,s,s^1,t,t^1});}
bool oncurve(U x,U y){U c=(a1?x:0)^a3;U rhs=f31mul(f31mul(x,x),x)^(a2?f31mul(x,x):0)^(a4?x:0)^a6;return (f31mul(y,y)^f31mul(c,y))==rhs;}
void firstorbits(){int n=0;while(n<(int)planes.size()&&5*planes[n].deg<=bound)n++;firstok.assign(n,true);unordered_map<U,int> lookup;for(int i=0;i<n;i++)lookup[ratio_key(planes[i].a,planes[i].b,bval)]=i;int autom=0;for(int r=0;r<2;r++)for(int s=0;s<2;s++)for(int t=0;t<2;t++){
 // x -> x+r, y -> y+s*x+t. Keep exactly the transformations preserving coefficients.
 if((a2^r^s^(a1*s))!=a2||(a3^(a1*r))!=a3||(a4^r^(a1*t)^(a1*r*s)^(a3*s))!=a4||(a6^(a4*r)^(a2*r)^r^t^(a1*r*t)^(a3*t))!=a6)continue;
 U x0=pointx^r,y0=pointy^(s?pointx:0)^t;assert(oncurve(x0,y0));
 for(int u=-1;u<2;u++)for(int v=0;v<(u<0?1:2);v++){if(u>=0&&!oncurve(u,v))continue;U x=x0,y=y0;if(u>=0){assert(x>1);U id=finv(x^u);U lam=f31mul(y^v,id),nu=f31mul((u?y:0)^(v?x:0),id);U xx=f31mul(lam,lam)^(a1?lam:0)^a2^x^u;U yy=f31mul(lam^a1,xx)^nu^a3;x=xx;y=yy;}assert(oncurve(x,y));assert(x>1);U val[32];for(int j=0;j<32;j++){int w=weight(j),z=w&1;int k=(w-3*z)/2;val[j]=f31mul(fpow(x,k),z?y:1);}autom++;for(int i=0;i<n;i++){auto p=planes[i];auto it=lookup.find(ratio_key(p.a,p.b,val));assert(it!=lookup.end()&&planes[it->second].deg==p.deg);if(it->second<i)firstok[i]=false;}}
 }cerr<<"first orbit reps";for(int i=0;i<n;i++)if(firstok[i])cerr<<' '<<i;cerr<<" of "<<n<<" via "<<autom<<" automorphisms\n";
}
void planecurve(){planes.clear();pickpoint();unordered_set<U> seen;vector<pair<int,int>> points={{-1,-1}};for(int u=0;u<2;u++)for(int v=0;v<2;v++)if((v^ (a1*u*v) ^ (a3*v)) == (u^(a2*u)^(a4*u)^a6))points.push_back({u,v});int maxdeg=bound-8;for(int d=2;d<=maxdeg;d++){int n=1<<d;int before=planes.size();for(int q=0;q<(int)points.size();q++){auto[u,v]=points[q];vector<V> vals(n);vector<U> e(n),ei(n),prefix(n);V b[32];if(q==0){for(int j=0;j<d;j++)b[j]=V(1)<<j;}else{V den=mon(1,0)^(u?1:0);for(int j=0;j<d-1;j++)b[j]=mul(V(1)<<j,den);b[d-1]=mon(0,1)^((v^(a1*u)^a3)?1:0);}for(int i=1;i<n;i++){vals[i]=vals[i&(i-1)]^b[__builtin_ctz(i)];e[i]=eval(vals[i]);assert(e[i]);prefix[i]=f31mul(i==1?1:prefix[i-1],e[i]);}U in=finv(prefix[n-1]);for(int i=n-1;i>=1;i--){ei[i]=f31mul(in,i==1?1:prefix[i-1]);assert(f31mul(ei[i],e[i])==1);in=f31mul(in,e[i]);}for(int a=1;a<n;a++)for(int b=a+1;b<n;b++)if(b<(a^b)&&(a^b)>=n/2){assert(vals[a]&&vals[b]&&vals[a]!=vals[b]);U r=f31mul(e[a],ei[b]),s=f31mul(e[b],ei[a^b]),t=f31mul(e[a^b],ei[a]);U k=min({r,r^1,s,s^1,t,t^1});if(seen.insert(k).second)planes.push_back({vals[a],vals[b],d,q,u,v});}}cerr<<"d "<<d<<" new "<<planes.size()-before<<" total "<<planes.size()<<'\n';}cerr<<"points "<<points.size()<<" planes "<<planes.size()<<" point "<<pointx<<' '<<pointy<<'\n';}
int main(int argc,char**argv){prepare();for(U p=1;p<65536;p++)bad4[p]=bad(p);bound=argc>1?atoi(argv[1]):17;int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):32;assert(bound<=20);check31();firstlo=argc>4?atoi(argv[4]):0;firsthi=argc>5?atoi(argv[5]):INT_MAX;for(int id=lo;id<hi;id++){if(!smooth(id))continue;prepcurve(id);planecurve();firstorbits();fill(visited,visited+6,0);fill(passed,passed+6,0);array<V,32>v={1};dfs(0,0,0,v);cerr<<"curve "<<id<<" visits";for(int i=1;i<=5;i++)cerr<<' '<<visited[i];cerr<<" passed";for(int i=1;i<=5;i++)cerr<<' '<<passed[i];cerr<<'\n';}}
