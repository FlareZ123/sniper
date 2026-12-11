// Exhaustive signed mass-17 search in AG(2,17), six unit negatives.
#include <array>
#include <algorithm>
#include <vector>
#include <set>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <cassert>
#include <chrono>
#include <omp.h>
using namespace std;
using U=uint32_t;using W=uint64_t;using S=array<int,6>;
int m(int x){int a=x%17;return a<0?a+17:a;}
int iv[17],pw[17][16],proj[18][289],dir[289][289];int x(int i){return i/17;}int y(int i){return i%17;}
int det(int a,int b,int c,int d){return m(a*d-b*c);}
W binom(int n,int k){if(k>n)return 0;W a=1;for(int j=0;j<k;j++)a=a*(n-j)/(j+1);return a;}
struct Bits{array<W,5>a={};void set(int p){a[p/64]|=1ull<<(p%64);}void clear(int p){a[p/64]&=~(1ull<<(p%64));}bool test(int p)const{return (a[p/64]>>(p%64))&1;}int size()const{int s=0;for(auto u:a)s+=__builtin_popcountll(u);return s;}Bits operator|(const Bits&b)const{Bits c;for(int i=0;i<5;i++)c.a[i]=a[i]|b.a[i];return c;}Bits operator&(const Bits&b)const{Bits c;for(int i=0;i<5;i++)c.a[i]=a[i]&b.a[i];return c;}};
Bits fibers[18][17],ALL;
vector<U> masks;
vector<S> shapes;
// Every noncollinear six-set has an ordered noncollinear triple. For each
// new normalized set, mark ALL its normalizations, rather than recanonizing
// the same orbit at every occurrence. The orbit-mass check is independent.
S norm(const S&s,int i,int j,int k){int a=m(x(j)-x(i)),b=m(x(k)-x(i)),c=m(y(j)-y(i)),d=m(y(k)-y(i));int e=det(a,b,c,d);if(!e)return S{289,289,289,289,289,289};int f=iv[e];S r;for(int z=0;z<6;z++){int X=x(s[z])-x(i),Y=y(s[z])-y(i);r[z]=17*m(f*(d*X-b*Y))+m(f*(-c*X+a*Y));}sort(r.begin(),r.end());return r;}
int key(const S&s){int r=0,n=0;for(int p:s)if(p!=0&&p!=1&&p!=17){r=r*289+p;n++;}assert(n==3);return r;}
S norm1(const S&s,int i,int j){S r;int f=iv[m(x(j)-x(i))];for(int z=0;z<6;z++)r[z]=17*m(f*(x(s[z])-x(i)));sort(r.begin(),r.end());return r;}
void generate(){vector<unsigned char> seen(289*289*289);W mass=0,seenN=0;int nc=0;for(int a=2;a<289;a++)if(a!=17)for(int b=a+1;b<289;b++)if(b!=17)for(int c=b+1;c<289;c++)if(c!=17){S s={0,1,17,a,b,c};sort(s.begin(),s.end());if(seen[key(s)])continue;nc++;shapes.push_back(s);W aut=0;for(int i:s)for(int j:s)if(i!=j)for(int k:s)if(k!=i&&k!=j){S r=norm(s,i,j,k);if(r[0]==289)continue;int z=key(r);if(!seen[z]){seen[z]=1;seenN++;}aut+=(r==s);}assert(aut&&22639104ull%aut==0);mass+=22639104ull/aut;}
 assert(seenN==binom(286,3));set<S> col;for(int a=2;a<17;a++)for(int b=a+1;b<17;b++)for(int c=b+1;c<17;c++)for(int d=c+1;d<17;d++){S s={0,17,a*17,b*17,c*17,d*17},r=s;for(int i:s)for(int j:s)if(i!=j)r=min(r,norm1(s,i,j));col.insert(r);}W colmass=0;for(auto s:col){W aut=0;for(int i:s)for(int j:s)if(i!=j)aut+=norm1(s,i,j)==s;assert(aut&&272%aut==0);colmass+=272/aut;shapes.push_back(s);}assert(colmass==binom(17,6));assert(mass+306*colmass==binom(289,6));sort(shapes.begin(),shapes.end());cout<<"ORBITS "<<nc<<" "<<col.size()<<" MASS "<<mass<<" "<<colmass<<" NORMAL "<<seenN<<" TOTAL "<<shapes.size()<<endl;}
struct Shape{S N;array<int,18> nc={};array<array<int,17>,18> need={};Bits pos;Bits half[6][2][512];unsigned char deg[6][2][512]={};unsigned char pc[2][512]={};
 Shape(S s):N(s){pos=ALL;for(int p:N)pos.clear(p);int c[6][18]={};for(int d=0;d<18;d++){need[d].fill(1);for(int p:N)need[d][proj[d][p]]++;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)if(dir[N[i]][N[j]]==d){nc[d]++;c[i][d]++;c[j][d]++;}}for(int h=0;h<2;h++)for(int mask=1;mask<512;mask++){int i=__builtin_ctz(mask),r=mask^(1<<i),d=h*9+i;pc[h][mask]=pc[h][r]+nc[d];for(int q=0;q<6;q++){half[q][h][mask]=half[q][h][r]|(fibers[d][proj[d][N[q]]]&pos);deg[q][h][mask]=deg[q][h][r]+c[q][d];}}}
 int target(U mask,int D)const{int low=mask&511,hi=mask>>9;int limit=23-2*D;for(int q=0;q<6;q++)if(deg[q][0][low]+deg[q][1][hi]>limit)return -1;int K=pc[0][low]+pc[1][hi];return 138-12*D-2*K;}
 bool weights(U mask,array<Bits,7>&B,int target)const{int low=mask&511,hi=mask>>9;int cnt[7]={};for(int k=0;k<5;k++){W a[6];for(int q=0;q<6;q++)a[q]=half[q][0][low].a[k]|half[q][1][hi].a[k];W b0=a[0]^a[1],b1=a[0]&a[1],c0=a[2]^a[3],c1=a[2]&a[3];W d0=b0^c0,d1=b1^c1^(b0&c0),d2=(b1&c1)|(b1&b0&c0)|(c1&b0&c0);W e0=d0^a[4],carry=d0&a[4],e1=d1^carry,e2=d2^(d1&carry);W f0=e0^a[5];carry=e0&a[5];W f1=e1^carry,f2=e2^(e1&carry);W w[7]={~f2&~f1&~f0,~f2&~f1&f0,~f2&f1&~f0,~f2&f1&f0,f2&~f1&~f0,f2&~f1&f0,f2&f1&~f0};for(int i=0;i<7;i++){B[i].a[k]=w[i]&pos.a[k];cnt[i]+=__builtin_popcountll(B[i].a[k]);}}
 int left=23,minv=0;for(int i=6;i>=0&&left;i--){int k=min(left,cnt[i]);minv+=(6-i)*k;left-=k;}assert(!left);return minv<=target;}
 bool fiberBound(U mask,const array<Bits,7>&B,int target)const{for(U u=mask;u;u&=u-1){int d=__builtin_ctz(u),sum=0;for(int a=0;a<17;a++){int left=need[d][a];for(int w=6;w>=0&&left;w--){int z=(B[w]&fibers[d][a]).size();int c=min(left,z);sum+=c*(6-w);left-=c;}if(left||sum>target)return false;}}return true;}
};
constexpr U ALL17=(1u<<17)-1;
U rot(U u,int a){return ((u<<a)|(u>>(17-a)))&ALL17;}
struct Cap{array<U,7>a={ALL17,0,0,0,0,0,0};void add(int t){U b=1u<<t;int k=1;while(k<7&&(a[k]&b))k++;assert(k<7);a[k]|=b;}void take(int t){U b=1u<<t;assert(a[0]&b);int k=6;while(!(a[k]&b))k--;a[k]^=b;}};
int binoms[18][8];
template<int D> struct Search{const Shape& sh;U mask;array<int,D> ds;int table[17][17],need[17],shift[D-1][17];U allow[17],wb[17][7];int wgt[17][17];array<Cap,D-1> initial;array<int,23>pts;int np=0;W nodes=0,sols=0;
 Search(const Shape&s,U mask,const array<Bits,7>&B):sh(s),mask(mask){int k=0;for(U u=mask;u;u&=u-1)ds[k++]=__builtin_ctz(u);assert(k==D);for(int j=1;j<D;j++)if(sh.nc[ds[j]]<sh.nc[ds[0]])swap(ds[0],ds[j]);int d0=ds[0],d1=ds[1];for(int p=0;p<289;p++)table[proj[d0][p]][proj[d1][p]]=p;for(int u=0;u<17;u++){need[u]=sh.need[d0][u];allow[u]=0;for(int k=0;k<7;k++)wb[u][k]=0;for(int v=0;v<17;v++){int p=table[u][v];if(!sh.pos.test(p))continue;allow[u]|=1u<<v;int j=0;while(j<7&&!B[j].test(p))j++;assert(j<7);wgt[u][v]=6-j;wb[u][6-j]|=1u<<v;}}for(int j=0;j<D-1;j++){int d=ds[j+1],A=proj[d][table[1][0]],B=proj[d][table[0][1]];assert(B);int s=m(A*iv[B]);for(int u=0;u<17;u++)shift[j][u]=m(s*u);for(int p:sh.N)initial[j].add(m(proj[d][p]*iv[B]));}}
 void leaf(const array<Cap,D-1>&cap,int rem){assert(!rem&&np==23);for(auto c:cap)for(U a:c.a)assert(!a);sols++;auto pp=pts;sort(pp.begin(),pp.end());U bm=0;int idx=16;for(int d=0;d<18;d++){int cnt[17]={};for(int p:pp)cnt[proj[d][p]]++;for(int p:sh.N)cnt[proj[d][p]]--;bool ok=true;for(int c:cnt)ok&=c==1;if(ok)bm|=1u<<d;}assert((bm&mask)==mask);for(int e=1;e<16&&idx==16;e++)for(int j=0;j<=e;j++){int s=0;for(int p:pp)s+=pw[x(p)][j]*pw[y(p)][e-j];for(int p:sh.N)s-=pw[x(p)][j]*pw[y(p)][e-j];if(m(s))idx=e;}
 #pragma omp critical
 {cout<<"SOL mask "<<mask<<" balanced "<<bm<<" index "<<idx<<" NEG";for(int p:sh.N)cout<<" "<<p;cout<<" POS";for(int p:pp)cout<<" "<<p;cout<<endl;}}
 void choose(U rows,int u,int k,U mb,array<Cap,D-1>cap,int rem){if(!k){rec(rows,cap,rem);return;}for(U a=mb;a;a&=a-1){if(__builtin_popcount(a)<k)break;int v=__builtin_ctz(a),w=wgt[u][v];if(w>rem)continue;auto c=cap;for(int j=0;j<D-1;j++){int q=v+shift[j][u];if(q>=17)q-=17;c[j].take(q);}pts[np++]=table[u][v];choose(rows,u,k-1,a&(a-1),c,rem-w);np--;}}
 void rec(U rows,const array<Cap,D-1>&cap,int rem){nodes++;if(!rows){if(!rem)leaf(cap,rem);return;}int best=100000,ubest=-1,totalMin=0,totalMax=0;U mb=0;for(U a=rows;a;a&=a-1){int u=__builtin_ctz(a);U c=allow[u];for(int j=0;j<D-1;j++)c&=rot(cap[j].a[0],17-shift[j][u]);int n=__builtin_popcount(c);if(n<need[u])return;int l=need[u],vmin=0;for(int w=0;w<7&&l;w++){int q=min(l,__builtin_popcount(c&wb[u][w]));l-=q;vmin+=w*q;}totalMin+=vmin;if(totalMin>rem)return;l=need[u];for(int w=6;w>=0&&l;w--){int q=min(l,__builtin_popcount(c&wb[u][w]));l-=q;totalMax+=w*q;}int opts=binoms[n][need[u]];if(opts<best){best=opts;ubest=u;mb=c;}}if(totalMax<rem)return;choose(rows^(1u<<ubest),ubest,need[ubest],mb,cap,rem);}
};
int main(int argc,char**argv){for(int i=1;i<17;i++)for(int j=1;j<17;j++)if(m(i*j)==1)iv[i]=j;for(int i=0;i<17;i++){pw[i][0]=1;for(int j=1;j<16;j++)pw[i][j]=m(i*pw[i][j-1]);}for(int p=0;p<289;p++){ALL.set(p);for(int d=0;d<18;d++){int u=d==17?x(p):m(y(p)-d*x(p));proj[d][p]=u;fibers[d][u].set(p);}}for(int p=0;p<289;p++)for(int q=0;q<289;q++)if(p!=q){dir[p][q]=x(p)==x(q)?17:m((y(p)-y(q))*iv[m(x(p)-x(q))]);assert(proj[dir[p][q]][p]==proj[dir[p][q]][q]);}
 // Independently check the Boolean six-bit counter on all 64 inputs.
 for(int z=0;z<64;z++){int a[6];for(int i=0;i<6;i++)a[i]=(z>>i)&1;int b0=a[0]^a[1],b1=a[0]&a[1],c0=a[2]^a[3],c1=a[2]&a[3],d0=b0^c0,d1=b1^c1^(b0&c0),d2=(b1&c1)|(b1&b0&c0)|(c1&b0&c0),e0=d0^a[4],carry=d0&a[4],e1=d1^carry,e2=d2^(d1&carry),f0=e0^a[5];carry=e0&a[5];int f1=e1^carry,f2=e2^(e1&carry);assert(f0+2*f1+4*f2==__builtin_popcount((unsigned)z));}
 generate();int D=argc>1?atoi(argv[1]):10;assert(D==10||D==11);for(U mask=0;mask<(1u<<18);mask++)if(__builtin_popcount(mask)==D)masks.push_back(mask);assert(masks.size()==binom(18,D));for(int n=0;n<18;n++)for(int k=0;k<8;k++)binoms[n][k]=binom(n,k);int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):(int)shapes.size();assert(lo>=0&&hi<=(int)shapes.size()&&hi>=lo);W tested=0,pairs=0,weight=0,fiber=0,nodes=0,sols=0;double start=omp_get_wtime();
 #pragma omp parallel for schedule(dynamic,1) reduction(+:tested,pairs,weight,fiber,nodes,sols)
 for(int i=lo;i<hi;i++){Shape sh(shapes[i]);W a=0,w=0,f=0,n=0,ss=0;for(U mask:masks){int target=sh.target(mask,D);if(target<0)continue;a++;array<Bits,7>B;if(!sh.weights(mask,B,target))continue;w++;if(!sh.fiberBound(mask,B,target))continue;f++;if(D==10){Search<10> s(sh,mask,B);s.rec(ALL17,s.initial,target);n+=s.nodes;ss+=s.sols;}else{Search<11>s(sh,mask,B);s.rec(ALL17,s.initial,target);n+=s.nodes;ss+=s.sols;}}tested+=masks.size();pairs+=a;weight+=w;fiber+=f;nodes+=n;sols+=ss;
 #pragma omp critical
 {cout<<"SHAPE "<<i<<" pairs "<<a<<" weight "<<w<<" fiber "<<f<<" nodes "<<n<<" sols "<<ss<<" NEG";for(int p:sh.N)cout<<" "<<p;cout<<'\n';if(i%100==0)cout<<"TIME "<<i<<" "<<omp_get_wtime()-start<<endl;}}
 cout<<"TOTAL "<<tested<<" pairs "<<pairs<<" weight "<<weight<<" fiber "<<fiber<<" nodes "<<nodes<<" sols "<<sols<<" SECONDS "<<omp_get_wtime()-start<<endl;
}
