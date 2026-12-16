// Reproducible exhaustive certificate for binary NP(q=2), Agent 23, 2026-12-06.
// c++ -O3 -std=c++17 NonPappusWitness23.cpp -o check && ./check
// Optional: ./check 30 slow or ./check 45 slow (independent bit-polynomial products).
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cassert>
#include <cstdint>
#include <string>
using namespace std;
using U=uint32_t;
struct F{
 U Q,mod;vector<U> e,l;bool useSlow;
 F(int s,U p,bool slow=false):Q(1u<<s),mod(p),e(2*(Q-1)),l(Q,Q),useSlow(slow){
  assert((mod&Q)&&mod<2*Q);U x=1;for(U i=0;i<Q-1;i++){assert(x&&x<Q&&l[x]==Q);e[i]=x;l[x]=i;x=raw(x,2);}assert(x==1);
  for(U i=0;i<Q-1;i++)e[i+Q-1]=e[i]; // full cycle certifies the field
 }
 U raw(U a,U b)const{U c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&Q)a^=mod;}return c;}
 U mul(U a,U b)const{return useSlow?raw(a,b):a&&b?e[l[a]+l[b]]:0;}
 U inv(U a)const{assert(a);return e[Q-1-l[a]];}
};
using M=array<U,9>;using H=array<M,3>;using Block=array<U,27>;using H9=array<H,9>;
M eye(int d){M a{};for(int i=0;i<d;i++)a[d*i+i]=1;return a;}
M add(M a,const M&b){for(int i=0;i<9;i++)a[i]^=b[i];return a;}
M mul(const F&f,int d,const M&a,const M&b){M c{};for(int i=0;i<d;i++)for(int j=0;j<d;j++)for(int k=0;k<d;k++)c[d*i+j]^=f.mul(a[d*i+k],b[d*k+j]);return c;}
M inv(const F&f,int d,M a){M b=eye(d);for(int j=0;j<d;j++){int k=j;while(k<d&&!a[d*k+j])++k;assert(k<d);for(int l=0;l<d;l++){swap(a[d*j+l],a[d*k+l]);swap(b[d*j+l],b[d*k+l]);}U x=f.inv(a[d*j+j]);for(int l=0;l<d;l++){a[d*j+l]=f.mul(a[d*j+l],x);b[d*j+l]=f.mul(b[d*j+l],x);}for(int i=0;i<d;i++)if(i!=j){x=a[d*i+j];for(int l=0;l<d;l++){a[d*i+l]^=f.mul(x,a[d*j+l]);b[d*i+l]^=f.mul(x,b[d*j+l]);}}}assert(a==eye(d));return b;}
H9 canonical(const F&f,int d,const M&A,const M&B,bool sym){M I=eye(d),Z={},C=mul(f,d,inv(f,d,A),B),D=mul(f,d,inv(f,d,add(A,I)),add(B,I));
 H9 h={{{I,Z,Z},{I,Z,I},{I,Z,A},{Z,I,Z},{Z,I,I},{Z,I,B},{I,I,I},{C,I,B},{D,I,add(D,B)}}};
 if(sym){M a=inv(f,d,A),b=inv(f,d,B),c=inv(f,d,add(A,I)),e=inv(f,d,add(B,I));h[7]={a,b,I};h[8]={c,e,add(I,add(c,e))};}return h;
}
H9 cyclic(const F&f,int d,initializer_list<U>a,initializer_list<U>b,U t,array<U,9>z){M A{},B{};assert(a.size()==(size_t)d&&b.size()==(size_t)d);int i=0;for(U x:a)A[d*i+i]=x,++i;i=0;for(U x:b){B[d*i+i]=x;B[d*i+(i+1)%d]=i==d-1?t:1;++i;}auto h=canonical(f,d,A,B,false);for(int i=0;i<9;i++)for(auto&m:h[i])for(U&x:m)x=f.mul(x,z[i]);return h;}
H9 sym2(const F&f){int d=2;M R={1,1,0,1},A={17310,20792,587,10895},B=mul(f,d,R,mul(f,d,A,R));auto h=canonical(f,d,A,B,true);
 array<M,9>s={M{27793,30117,32005,30851},M{23247,24682,17953,13598},M{23130,16218,29480,24536},M{},M{},M{},M{25602,15891,0,25602},M{13145,14254,0,13145},M{14645,9483,0,14645}};
 for(int i=0;i<3;i++)s[i+3]=mul(f,d,R,mul(f,d,s[i],R));for(int i=0;i<9;i++)for(auto&m:h[i])m=mul(f,d,m,s[i]);return h;
}
H9 sym3(const F&f){int d=3;M I=eye(d),Z={},Q={0,1,0,0,0,1,1,0,0},Qinv=mul(f,d,Q,Q);
 array<M,3>L={M{21297,8400,16170,13723,12353,10505,7979,8120,25456},M{5785,9307,25273,13908,31694,22735,8067,28224,27991},Q};
 M X={8055,29447,16533,6629,26708,9544,18634,8269,17038},Y={24677,2585,27036,22950,13087,8714,12772,14355,18259},S={1151,14064,2347,13247,32433,20859,2670,20763,13080};
 M X1=mul(f,d,L[2],mul(f,d,X,inv(f,d,L[0]))),Y1=mul(f,d,L[2],mul(f,d,Y,inv(f,d,L[1]))),DX=inv(f,d,add(X,X1)),DY=inv(f,d,add(Y,Y1));
 H a={I,Z,X},b={Z,I,Y},c={DX,DY,add(mul(f,d,X,DX),mul(f,d,Y1,DY))};for(auto&m:c)m=mul(f,d,m,S);
 auto next=[&](H h){for(int j=0;j<3;j++)h[j]=mul(f,d,L[j],mul(f,d,h[j],Qinv));return h;};
 H9 h{};for(int j=0;j<3;j++){h[j]=a;h[j+3]=b;h[j==0?6:j==1?8:7]=c;a=next(a);b=next(b);c=next(c);}return h;
}
// All 3-subspaces, exactly once: increasing pivot columns of the binary RREF basis.
template<class G> void planes(G run){for(int i=0;i<9;i++)for(int j=i+1;j<9;j++)for(int k=j+1;k<9;k++){int p=(1<<i)|(1<<j)|(1<<k),a=(511^((1<<(i+1))-1))&~p,b=(511^((1<<(j+1))-1))&~p,c=(511^((1<<(k+1))-1))&~p;for(int x=a;;x=(x-1)&a){for(int y=b;;y=(y-1)&b){for(int z=c;;z=(z-1)&c){run(x|(1<<i),y|(1<<j),z|(1<<k));if(!z)break;}if(!y)break;}if(!x)break;}}}
int matrixRank(const F&f,int d,const Block&u,const Block&v,const Block&w){int n=3*d;U a[9][9]{};for(int i=0;i<n;i++)for(int j=0;j<d;j++){a[i][j]=u[d*i+j];a[i][j+d]=v[d*i+j];a[i][j+2*d]=w[d*i+j];}int r=0;for(int j=0;j<n;j++){int k=r;while(k<n&&!a[k][j])++k;if(k==n)continue;for(int l=j;l<n;l++)swap(a[r][l],a[k][l]);U x=f.inv(a[r][j]);for(int i=r+1;i<n;i++)if(a[i][j]){U q=f.mul(a[i][j],x);for(int l=j;l<n;l++)a[i][l]^=f.mul(q,a[r][l]);}++r;}return r;}
void check(const F&f,int d,const H9&h,int width){array<Block,9> base{};for(int i=0;i<9;i++)for(int j=0;j<3;j++)for(int k=0;k<d*d;k++)base[i][j*d*d+k]=h[i][j][k];array<Block,512> all{};for(int i=1;i<512;i++){int j=__builtin_ctz((unsigned)i),k=i&(i-1);for(int l=0;l<3*d*d;l++)all[i][l]=all[k][l]^base[j][l];}
 array<int,8> bad={7,1+32+128,1+16+64,2+8+64,2+32+256,4+8+128,4+16+256,8+16+32};int g=0,b=0;planes([&](int u,int v,int w){bool ex=__builtin_popcount((unsigned)u)==1&&__builtin_popcount((unsigned)v)==1&&__builtin_popcount((unsigned)w)==1&&find(bad.begin(),bad.end(),u|v|w)!=bad.end();int r=matrixRank(f,d,all[u],all[v],all[w]);if(r!=(ex?2*d:3*d)){cerr<<"FAIL width "<<width<<" basis "<<u<<","<<v<<","<<w<<" rank "<<r<<"\n";abort();}if(ex)++b;else ++g;});assert(g==788027&&b==8);cout<<"PASS width "<<width<<" d="<<d<<" modulus="<<f.mod<<" good="<<g<<" exceptions="<<b<<"\n";}
int main(int argc,char**argv){int only=argc>1?stoi(argv[1]):0;bool slow=argc>2&&string(argv[2])=="slow";auto want=[&](int m){return !only||m==only;};
 if(want(30)){F f(15,32771,slow);check(f,2,sym2(f),30);}
 if(want(32)){F f(16,65581,slow);check(f,2,cyclic(f,2,{10998,31579},{60531,57390},29785,{43157,8055,29447,16533,39397,26708,42312,51402,41037}),32);}
 if(want(34)){F f(17,131081,slow);check(f,2,cyclic(f,2,{34127,59422},{55637,110343},66,{85309,11386,112789,88022,842,21824,86126,79855,37161}),34);}
 if(want(36)){F f(18,262183,slow);check(f,2,cyclic(f,2,{34127,190494},{186709,110343},15,{216381,142458,243861,88022,131914,21824,86126,210927,168233}),36);}
 if(want(38)){F f(19,524327,slow);check(f,2,cyclic(f,2,{296271,452638},{186709,110343},7,{478525,142458,506005,350166,394058,283968,86126,473071,168233}),38);}
 if(want(40)){F f(20,1048585,slow);check(f,2,cyclic(f,2,{296271,976926},{710997,634631},2,{1002813,142458,506005,874454,918346,283968,610414,997359,692521}),40);}
 if(want(45)){F f(15,32771,slow);check(f,3,sym3(f),45);}
 if(want(51)){F f(17,131081,slow);check(f,3,cyclic(f,3,{34127,55637,85309},{59422,110343,11386},13,{112789,88022,842,21824,86126,79855,37161,76534,31579}),51);}
 if(want(57)){F f(19,524327,slow);check(f,3,cyclic(f,3,{296271,186709,478525},{452638,110343,142458},19,{506005,350166,394058,283968,86126,473071,168233,338678,293723}),57);}
 if(want(63)){F f(21,2097157,slow);check(f,3,cyclic(f,3,{1344847,710997,2051389},{2025502,634631,142458},1,{506005,874454,918346,1332544,610414,2045935,1741097,1387254,818011}),63);}
}
