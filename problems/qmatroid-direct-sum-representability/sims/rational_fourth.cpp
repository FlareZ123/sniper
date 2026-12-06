/* Exact rational fourth-pencil census for fixed (X,X^2,cubic C).
g++ -O3 -march=native -std=c++17 -DPRIME=7 rational_fourth.cpp -o rf7
./rf7 1469 1493 > good7.txt
PRIME=5 ./rf5 176 34. Output every good primitive fourth plane in P_5. */
#include <bits/stdc++.h>
using namespace std;using U=uint32_t;using L=uint64_t;
#ifndef PRIME
#define PRIME 7
#endif
constexpr int Q=PRIME;static_assert(Q==5||Q==7);
constexpr U qp(int i){U x=1;while(i--)x*=Q;return x;}
constexpr L ONES=0x1111111111111111ull,HIGH=0x8888888888888888ull;L scTab[Q][65536];U codeTab[65536];L packTab[qp(4)];int iv[Q];
inline L add(L a,L b){L x=a+b;L mask=(x+(8-Q)*ONES)&HIGH;return x-((mask>>3)*Q);}
inline L sc(L a,int s){return scTab[s][a&65535]|(scTab[s][(a>>16)&65535]<<16)|(scTab[s][(a>>32)&65535]<<32)|(scTab[s][a>>48]<<48);}
inline L sub(L a,L b){return add(a,sc(b,Q-1));}
inline int deg(L a){return a?(63-__builtin_clzll(a))/4:-1;}
inline int lc(L a){return a>>(4*deg(a));}
inline L monic(L a){assert(a);return sc(a,iv[lc(a)]);}
inline L pack(U a){U c=a%qp(4);a/=qp(4);U b=a%qp(4);a/=qp(4);return packTab[c]|(packTab[b]<<16)|(packTab[a]<<32);}
inline U code(L a){assert(deg(a)<=7);return codeTab[a&65535]+qp(4)*codeTab[a>>16];}
void setup(){for(int i=1;i<Q;i++)for(int j=1;j<Q;j++)if(i*j%Q==1)iv[i]=j;for(U i=0;i<qp(4);i++){U j=i;L z=0;for(int k=0;k<4;k++){z|=L(j%Q)<<(4*k);j/=Q;}packTab[i]=z;codeTab[z]=i;for(int s=0;s<Q;s++){L w=0;for(int k=0;k<4;k++){int r=((z>>(4*k)&15)*s)%Q;w|=L(r)<<(4*k);}scTab[s][z]=w;}}}
inline L rem(L a,L b){int k=deg(b),v=iv[lc(b)];for(int j=deg(a);j>=k;j=deg(a))a=sub(a,sc(b,lc(a)*v%Q)<<(4*(j-k)));return a;}
inline L gcdp(L a,L b){while(b){L c=rem(a,b);a=b;b=c;}return monic(a);}
inline L divexact(L a,L b){L r=0;int k=deg(b);assert(lc(b)==1);for(int j=deg(a);j>=k;j=deg(a)){int v=lc(a);r|=L(v)<<(4*(j-k));a=sub(a,sc(b,v)<<(4*(j-k)));}assert(!a);return r;}
L mul(L a,L b){L r=0;assert(deg(a)+deg(b)<16);for(int j=0;b;j++,b>>=4)if(b&15)r=add(r,sc(a,b&15)<<(4*j));return r;}
vector<L> basis(vector<L>a){L b[16]={};for(L x:a){for(int k=deg(x);k>=0;k--)if(b[k])x=sub(x,sc(b[k],(x>>(4*k))&15));if(!x)continue;int k=deg(x);x=monic(x);for(int j=k+1;j<16;j++)if(b[j])b[j]=sub(b[j],sc(x,(b[j]>>(4*k))&15));b[k]=x;}vector<L>r;for(int k=0;k<16;k++)if(b[k])r.push_back(b[k]);return r;}
using C=array<int,4>;vector<C> ptsc[5];int pidx[qp(4)];vector<pair<int,int>> planes;
int cc(const C&a){return a[0]+Q*a[1]+Q*Q*a[2]+Q*Q*Q*a[3];}
void geom(){for(int d=1;d<=4;d++)for(int j=0;j<d;j++)for(U s=0;s<qp(j);s++){C a{};a[j]=1;U n=s;for(int i=0;i<j;i++){a[i]=n%Q;n/=Q;}if(d==4)pidx[cc(a)]=ptsc[d].size();ptsc[d].push_back(a);}for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(U x=0;x<qp(i);x++)for(U y=0;y<qp(j-1);y++){C a{},b{};a[i]=b[j]=1;U n=x;for(int k=0;k<i;k++){a[k]=n%Q;n/=Q;}n=y;for(int k=0;k<j;k++)if(k!=i){b[k]=n%Q;n/=Q;}planes.emplace_back(pidx[cc(a)],pidx[cc(b)]);}assert(planes.size()==(Q*Q+1)*(Q*Q+Q+1));}
vector<L> pts(const vector<L>&b){int d=b.size();assert(d>=1&&d<=4);L s[4][Q]={};for(int i=0;i<d;i++)for(int j=1;j<Q;j++)s[i][j]=sc(b[i],j);vector<L>r;for(auto a:ptsc[d]){L z=0;for(int i=0;i<d;i++)z=add(z,s[i][a[i]]);assert(z&&lc(z)==1);r.push_back(z);}return r;}
using Ratio=pair<L,L>;Ratio ratiop(L a,L b){L g=gcdp(a,b);if(g!=1){a=divexact(a,g);b=divexact(b,g);}return {monic(a),monic(b)};}
set<Ratio> quot(const vector<L>&a,const vector<L>&b){set<Ratio> r;for(L u:pts(a))for(L v:pts(b))r.insert(ratiop(u,v));return r;}
U offset[6][6],total;vector<L> mark;L marked=0,visits=0,allW=0;vector<pair<L,L>> good;
void ids(){for(int i=0;i<=5;i++)for(int j=i+1;j<=5;j++){offset[i][j]=total;total+=qp(i+j-1);}mark.resize((total+63ull)/64);}
U id(L a,L b){int i=deg(a),j=deg(b);assert(i>=0&&i<j&&j<=5&&lc(a)==1&&lc(b)==1&&!(b>>(4*i)&15));U x=code(a)-qp(i),y=0,p=1;for(int k=0;k<j;k++)if(k!=i){y+=p*((b>>(4*k))&15);p*=Q;}U z=offset[i][j]+x+qp(i)*y;assert(z<total);return z;}
void markPlane(L a,L b){assert(deg(a)<deg(b));L g=gcdp(a,b);if(g!=1){a=divexact(a,g);b=divexact(b,g);b=sub(b,sc(a,(b>>(4*deg(a)))&15));}if(deg(b)>5)return;U z=id(a,b);L &w=mark[z>>6],v=1ull<<(z&63);if(!(w&v)){w|=v;marked++;}}
struct Hash{size_t operator()(const array<L,4>&b)const{L h=0x9e3779b97f4a7c15ull;for(L x:b)h^=x+0x9e3779b97f4a7c15ull+(h<<6)+(h>>2);return h;}};unordered_set<array<L,4>,Hash> seen;
void visit(vector<L> b){assert(b.size()==4);allW++;L g=b[0];for(int i=1;i<4&&g!=1;i++)g=gcdp(g,b[i]);if(g!=1){for(L &x:b)x=divexact(x,g);b=basis(b);}assert(deg(b.back())<=6);array<L,4>a{b[0],b[1],b[2],b[3]};if(!seen.insert(a).second)return;auto p=pts(b);for(auto [i,j]:planes){L u=p[i],v=p[j];assert(deg(u)<deg(v)&&!(v>>(4*deg(u))&15));markPlane(u,v);}visits++;if(visits%10000==0)cerr<<"spaces="<<visits<<" marked="<<marked<<"\n";}
int main(int argc,char**argv){assert(argc==3);setup();geom();ids();L p=pack(stoul(argv[1])),r=pack(stoul(argv[2]));assert(gcdp(p,r)==1&&max(deg(p),deg(r))==3);auto A=basis({1,16}),B=basis({1,256}),C3=basis({p,r});auto T=quot(A,B),Rc=quot(basis({p,p<<4,r,r<<4}),basis({p,p<<8,r,r<<8}));cerr<<"T="<<T.size()<<" Rc="<<Rc.size()<<" all plane IDs="<<total<<"\n";assert(T.size()==(Q+1)*(Q+1));for(auto [u,v]:Rc)if(!T.count({u,v})){auto W=basis({v,v<<4,u,u<<8});assert(W.size()==4);visit(W);}for(auto [u,v]:T){auto W=basis({v,v<<4,u,u<<8});assert(W.size()==3);auto wpts=pts(W);auto cpts=pts(C3);for(L w:wpts)for(L c:cpts){L cp=c==C3[0]?C3[1]:C3[0];vector<L> V;for(L z:W)V.push_back(mul(z,c));V.push_back(mul(w,cp));auto Vb=basis(V);assert(Vb.size()==4);visit(Vb);}}
 L primitive=0,bad=0;for(int i=0;i<=5;i++)for(int j=i+1;j<=5;j++)for(U x=0;x<qp(i);x++)for(U y=0;y<qp(j-1);y++){L a=(1ull<<(4*i))|pack(x),b=1ull<<(4*j);U n=y;for(int k=0;k<j;k++)if(k!=i){b|=L(n%Q)<<(4*k);n/=Q;}U z=id(a,b);if(gcdp(a,b)!=1){assert(!(mark[z>>6]>>(z&63)&1));continue;}primitive++;if(mark[z>>6]>>(z&63)&1)bad++;else{good.emplace_back(a,b);cout<<code(a)<<" "<<code(b)<<"\n";}}
 assert(primitive==L(qp(8))+qp(6)+qp(4)+qp(2)+1&&bad==marked);cerr<<"TOTAL q="<<Q<<" allW="<<allW<<" normalizedW="<<visits<<" primitive="<<primitive<<" bad="<<bad<<" good="<<good.size()<<"\n";for(auto [a,b]:good)assert(deg(b)==5);return 0;}
