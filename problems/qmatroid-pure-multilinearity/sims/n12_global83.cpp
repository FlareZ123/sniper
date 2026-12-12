#define main embed_main
#include "n12_embed83.cpp"
#undef main
#include <tuple>
#include <cstdint>
using T4=array<M,4>;
const M D0=22594;
vector<M> GL,central;M dinv[65536],conj[65536];vector<array<int,3>> XGL;
int pmap[16];
int dot(int a,int b){return __builtin_parity(a&b);}
M xact(M t, array<int,3> g){return act(t,g[0])|(act(t,g[1])<<4)|(act(t,g[2])<<8);}
T4 reduce4(array<M,16> const& s){T4 b{};int n=0;bool seen[4096]{};seen[0]=1;vector<M> span{0};auto z=s;sort(z.begin(),z.end());for(M v:z)if(!seen[v]){assert(n<4);b[n++]=v;int l=span.size();for(int j=0;j<l;j++){seen[span[j]^v]=1;span.push_back(span[j]^v);}}assert(n==4);return b;}
array<M,16> spanT(T4 t){array<M,16>s{};for(int i=0;i<4;i++)for(int j=0;j<(1<<i);j++)s[(1<<i)+j]=s[j]^t[i];return s;}
T4 canon(T4 t){T4 best{65535,65535,65535,65535};auto s=spanT(t);for(M C:central)for(auto g:XGL){array<M,16> v{};for(int i=1;i<16;i++)v[i]=mm(C,xact(s[i],g));best=min(best,reduce4(v));}return best;}
// enumerate all four-spaces with N12 pattern inside normalized top codes
set<T4> nt;long long np=0;int ttype;
void inspect(array<int,16>&t){int c[8]{},N=0;for(int i=1;i<16;i++)if(kernel[t[i]]){c[kernel[t[i]]]++;N++;}if(N!=12)return;int n3=0,xor3=0;for(int j=1;j<8;j++){if(c[j]!=0&&c[j]!=3)return;if(c[j]){n3++;xor3^=j;}}if(n3!=4||xor3)return;set<Mask> used;for(int i=1;i<16;i++)if(kernel[t[i]])used.insert(car[t[i]]);if(used.size()!=12)return;for(M D:Ds){array<Mask,16> allow{};bool ok=true;for(int i=1;i<16;i++){if(!kernel[t[i]]){allow[i]=65535;continue;}Mask E=car[t[i]];int a=__builtin_ctz(E&~1u),b=__builtin_ctz(E&~1u&~(1u<<a));Mask s=add(add(E,act(D,a)),act(D,b));if(__builtin_popcount(s)!=8){ok=false;break;}allow[i]=65535^s;}if(!ok)continue;array<int,16> f{};if(!sol(t,allow,f,0))continue;np++;T4 b{};assert(conj[D]);for(int i=0;i<4;i++)b[i]=mm(conj[D],top[t[1<<i]]);nt.insert(canon(b));}}
void gen2(int d,int prev,array<int,16>&t){if(d==4){inspect(t);return;}for(int p=prev+1;p<=4+d;p++){bool ok=true;for(int i=0;i<(1<<d);i++)if(t[i]>>p&1){ok=false;break;}if(!ok)continue;for(int tail=0;tail<(1<<(7-p));tail++){int v=(1<<p)|(tail<<(p+1));for(int i=0;i<(1<<d);i++)t[i+(1<<d)]=t[i]^v;gen2(d+1,p,t);}}}
using Big=__uint128_t;
struct Lin {array<Big,80>a{};bool put(Big x,int b){x|=Big(b)<<80;for(int i=0;i<80;i++)if(x>>i&1){if(a[i])x^=a[i];else{a[i]=x;return true;}}return !(x>>80&1);}};
Big eq(int coeff,int p,int lambda){Big z=0;for(int i=0;i<5;i++)if(coeff>>i&1)for(int j=0;j<4;j++)if(p>>j&1)for(int h=0;h<4;h++)if(lambda>>h&1)z^=Big(1)<<(16*i+4*j+h);return z;}
int ann(Mask E){int a=0;for(int l=1;l<16;l++){bool ok=true;for(int h=1;h<16;h++)if((E>>h&1)&&dot(l,h))ok=false;if(ok)a|=1<<l;}return a;}
Mask im(M t){Mask z=0;for(int p=0;p<8;p++)z|=1<<act(t,p);return z;}
M rowtr(M D){return tr(D);}
long long tested[7]{},pairOK[7]{},assignOK[7]{},liftOK[7]{},rank2hist[7][4]{},bmaskhist[7][4]{},combos[7][4][2]{};set<tuple<int,int,M,T4>> survivor;
void local(int ti, int a,int b,M D, T4 const&t,vector<M>const& K){
 // Actual U is span(a,b); choose c,d complement; all equation coordinates in basis (a,b,c,d).
 int U=(1<<0)|(1<<a)|(1<<b)|(1<<(a^b));int c=__builtin_ctz(65535^U),d=__builtin_ctz(65535^add(U,c));int pp[16]{};for(int i=0;i<16;i++)pp[i]=(i&1?a:0)^(i&2?b:0)^(i&4?c:0)^(i&8?d:0);
 int pl[16]{};for(int l=1;l<16;l++){for(int p=1;p<16;p++)if(all_of(K.begin(),K.end(),[&](M k){return !dot(l,act(k,pp[p]));})){assert(!pl[l]);pl[l]=p;}assert(pl[l]);}
 Mask W=0;set<Mask> KC;for(M k:K){int h=act(k,a),v=act(k,b);assert(act(D,h)==v);W|=1<<h;if(h)KC.insert(1u|(1u<<h)|(1u<<v)|(1u<<(h^v)));}assert(__builtin_popcount(W)==8);int e=__builtin_ctz(65535^W);
 auto ts=spanT(t);array<Mask,16>E{};array<int,16>an{};vector<int> choices[3];int alphas[3]={4,8,12};Lin l0;
 // fix l(b)|U=(e,D e), gauge equivalent to any actual lift by K.
 for(int j=0;j<2;j++)for(int i=0;i<4;i++)assert(l0.put(eq(1,1<<j,1<<i),((j?act(D,e):e)>>i)&1));
 for(int j=1;j<16;j++){E[j]=im(ts[j]);an[j]=ann(E[j]);int r=__builtin_popcount(E[j]);assert(r==4||r==8);if(r==4){int h=__builtin_ctz(E[j]&~1u),v=__builtin_ctz(E[j]&~1u&~(1u<<h));Mask ep=add(add(E[j],act(D,h)),act(D,v));assert(__builtin_popcount(ep)==8);int lam=__builtin_ctz(ann(ep));if(!l0.put(eq(j<<1,2,lam)^eq(j<<1,1,act(rowtr(D),lam)),1))return;}
  for(int z=0;z<3;z++){bool ok=true;for(int l=1;l<16;l++)if(an[j]>>l&1){if(dot(alphas[z],pl[l]))ok=false;if(r==4&&pl[l]<4)ok=false;}if(r==4&&KC.count(E[j]))ok=false;if(ok)choices[z].push_back(j);}}
 tested[ti]++;if(choices[0].empty()||choices[1].empty()||choices[2].empty())return;pairOK[ti]++;
 bool asign=false,pass=false;int maxr=-1,bmask=0;bool cc[4][2]{};for(int i:choices[0])for(int j:choices[1])for(int k:choices[2]){if(i==j||j==k||i==k)continue;array<int,3> v{i,j,k};bool ok=true;for(int x=0;x<3;x++)for(int y=x+1;y<3;y++)if((an[v[x]]&an[v[y]])&&__builtin_popcount(E[v[x]^v[y]])==4&&!KC.count(E[v[x]^v[y]]))ok=false;if(!ok)continue;asign=true;
 // rank-one d1,d2,d3 independent; if their top classes form a line then sum=b.
 // otherwise section choice allows their b-coordinates all zero.
 Lin l=l0;for(int z=0;z<3&&ok;z++){int cf=(v[z]<<1)|((i^j^k)==0&&z==2);for(int lam=1;lam<16;lam++)if(an[v[z]]>>lam&1)if(!l.put(eq(cf,pl[lam],lam),1)){ok=false;break;}}
 if(ok){pass=true;int nr=(__builtin_popcount(E[i])==4)+(__builtin_popcount(E[j])==4)+(__builtin_popcount(E[k])==4);maxr=max(maxr,nr);int rel=(i^j^k)==0;bmask|=1<<rel;cc[nr][rel]=true;}}
 if(asign)assignOK[ti]++;if(pass){liftOK[ti]++;rank2hist[ti][maxr]++;bmaskhist[ti][bmask]++;for(int q=0;q<4;q++)for(int e=0;e<2;e++)combos[ti][q][e]+=cc[q][e];survivor.emplace(ti,U,D,t);}
}

#ifndef N12_GLOBAL_LIBRARY
int main(){for(int m=0;m<65536;m++){int im0=0;for(int p=0;p<16;p++)im0|=1<<act(m,p);rk[m]=__builtin_ctz(__builtin_popcount(im0));if(rk[m]==4){GL.push_back(m);for(int i=0;i<4;i++)for(int p=1;p<16;p++)if(act(m,p)==(1<<i))dinv[m]|=p<<(4*i);}}for(M m:GL)if(rk[m^I]==4){M x=mm(m,m)^m^I;if(x&&!mm(x,x))Ds.push_back(m);}assert(Ds.size()==1680);for(M L:GL){M D=mm(mm(dinv[L],D0),L);conj[D]=L;if(D==D0)central.push_back(L);}assert(central.size()==12);for(int a=1;a<8;a++)for(int b=1;b<8;b++)if(a!=b)for(int c=1;c<8;c++)if(c!=a&&c!=b&&c!=(a^b))XGL.push_back({a,b,c});assert(XGL.size()==168);
 vector<pair<int,int>> types{{4698,9135},{4698,9149},{4698,9644},{4698,10141},{4698,10158},{4699,9189},{4699,9686}};ttype=0;for(auto [A,B]:types){for(int z=1;z<256;z++){int v=z&15,w=z>>4,u=act(tr(A),v)^act(tr(B),w);top[z]=u|(v<<4)|(w<<8);car[z]=im(top[z]);kernel[z]=0;for(int p=1;p<8;p++)if(!act(top[z],p)){assert(!kernel[z]);kernel[z]=p;}}array<int,16> t{};gen2(0,-1,t);cout<<"TOP "<<ttype++<<" cumulative "<<np<<" canonical "<<nt.size()<<"\n";cout.flush();}assert(np==282);
 set<T4> orient;for(T4 b:nt){cout<<"CANON";for(M x:b)cout<<" "<<x;cout<<"\n";auto s=spanT(b);for(M L:central){array<M,16>t{};for(int i=1;i<16;i++)t[i]=mm(L,s[i]);orient.insert(reduce4(t));}}cout<<"orientations mod GL3 (X basis immaterial) "<<orient.size()<<"\n";
 int ti=0;for(auto[A,B]:types){vector<M>K{0,I,M(A),M(A^I),M(B),M(B^I),M(B^A),M(B^A^I)};for(int a=1;a<16;a++)for(int b=a+1;b<16;b++)if(b<(a^b)){vector<int> W,V;for(M k:K){W.push_back(act(k,a));V.push_back(act(k,b));}int e=1;while(find(W.begin(),W.end(),e)!=W.end())e++;for(int y=0;y<16;y++){int f[16]{};for(int i=0;i<8;i++){f[W[i]]=V[i];f[W[i]^e]=V[i]^y;}M D=f[1]|(f[2]<<4)|(f[4]<<8)|(f[8]<<12);if(!conj[D])continue;set<T4> seen;for(T4 t:nt)for(M L:central){auto s=spanT(t);array<M,16>v{};M Q=mm(dinv[conj[D]],L);for(int i=1;i<16;i++)v[i]=mm(Q,s[i]);T4 o=reduce4(v);if(seen.insert(o).second)local(ti,a,b,D,o,K);}}}
 cout<<"K "<<ti<<" tested "<<tested[ti]<<" nonempty "<<pairOK[ti]<<" assignments "<<assignOK[ti]<<" lift "<<liftOK[ti]<<" maxrank2 hist ";for(int n:rank2hist[ti])cout<<n<<" ";cout<<" bmask ";for(int n:bmaskhist[ti])cout<<n<<" ";cout<<" combos (nonrelation,relation) ";for(auto &n:combos[ti])cout<<n[0]<<","<<n[1]<<" ";cout<<"\n";cout.flush();ti++;}cout<<"survivors "<<survivor.size()<<"\n";}

#endif
