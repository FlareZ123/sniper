#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <algorithm>
#include <chrono>
#include <stdexcept>
using I64=int64_t;using I128=__int128_t;using U128=__uint128_t;
constexpr I64 Q=I64(1)<<40;
I64 ck(I128 n){if(n<-(I128(1)<<60)||n>(I128(1)<<60))throw std::domain_error("range");return I64(n);}
I64 fl(I128 a,I128 b){assert(b>0);I128 c=a/b;return ck(c-(a<0&&a%b));}
I64 ce(I128 a,I128 b){assert(b>0);I128 c=a/b;return ck(c+(a>0&&a%b));}
struct I{I64 l,h;I():l(0),h(0){} I(int n):l(n*Q),h(n*Q){} I(I64 lo,I64 hi):l(lo),h(hi){assert(l<=h);} };
I operator+(I a,I b){return {ck(I128(a.l)+b.l),ck(I128(a.h)+b.h)};} I operator-(I a){return {-a.h,-a.l};} I operator-(I a,I b){return a+-b;}
I operator*(I a,I b){I128 c[]={I128(a.l)*b.l,I128(a.l)*b.h,I128(a.h)*b.l,I128(a.h)*b.h};return {fl(*std::min_element(c,c+4),Q),ce(*std::max_element(c,c+4),Q)};}
I operator/(I a,I b){if(b.l<=0)throw std::domain_error("nonpositive divisor");I128 c[]={I128(a.l)*Q,I128(a.h)*Q};return {std::min(fl(c[0],b.l),fl(c[0],b.h)),std::max(ce(c[1],b.l),ce(c[1],b.h))};}
I sq(I a){I128 x=I128(a.l)*a.l,y=I128(a.h)*a.h;return {a.l<=0&&a.h>=0?0:fl(std::min(x,y),Q),ce(std::max(x,y),Q)};}
I64 isqrt(U128 x){I64 r=I64(sqrtl((long double)x));while(U128(r)*r>x)--r;while(U128(r+1)*(r+1)<=x)++r;return r;}
I rt(I a){if(a.l<0)throw std::domain_error("negative sqrt");U128 x=U128(a.l)*Q,y=U128(a.h)*Q;I64 lo=isqrt(x),hi=isqrt(y);return {lo,hi+(U128(hi)*hi!=y)};}
I pt(I64 x){return {x,x};}
I meet(I a,I b){return {std::max(a.l,b.l),std::min(a.h,b.h)};}
I rat(I64 a,I64 b){return {fl(I128(a)*Q,b),ce(I128(a)*Q,b)};}
I a,x0,R0,s0,C0,L0;
I ref(I t){I x=rt((1+sq(t))/2),s=rt(1+3*sq(t))-2*t,C=2*(x-t);return sq(C)/2+2*s*C-1;}
void reference(){I lo=rat(3658031334,10000000000LL),hi=rat(3658031337,10000000000LL);assert(ref(lo).l>0&&ref(hi).h<0);a={lo.l,hi.h};x0=rt((1+sq(a))/2);R0=rt(1+3*sq(a));s0=R0-2*a;C0=2*(x0-a);L0=1/(2*x0);}
using Box=std::array<I,6>;
// Exact secant matrix enclosing G - .1 E + .1 O.
bool test(const Box&z){try{
 I X[4],L[4],l[4],h[4],d[4],c[4],g[6];for(int i=0;i<4;i++)X[i]=1+sq(z[i]);
 I V=z[0]+z[1],W=z[2]+z[3];L[0]=L[1]=X[0]+X[1];L[2]=L[3]=X[2]+X[3];
 I RF=rt(1+sq(z[0])+sq(z[2])+sq(z[4])),RG=rt(1+sq(z[1])+sq(z[3])+sq(z[5]));
 auto sf=[&](int i,int j,int k){auto f=[](I p,I r,I v){return rt(1+sq(p)+sq(r)+sq(v))-p-r;};return I(f(pt(z[i].h),pt(z[j].h),pt(z[k].l)).l,f(pt(z[i].l),pt(z[j].l),pt(z[k].h)).h);};
 I S=sf(0,2,4)+sf(1,3,5);
 auto af=[&](int i,int j){auto f=[](I p,I q){return (sq(p)-sq(q))/(2+sq(p)+sq(q));};return I(f(pt(z[i].l),pt(z[j].h)).l,f(pt(z[i].h),pt(z[j].l)).h);};
 I ax=af(0,1),ay=af(2,3);
 I bx=(z[0]-z[1])*(2*z[0]*z[1]-2)/L[0],by=(z[2]-z[3])*(2*z[2]*z[3]-2)/L[2];
 I A=rat(1,2)-(sq(ax)+sq(ay))/4,B=S-(ax*bx+ay*by)/2,D=-1-(sq(bx)+sq(by))/4;
 auto cr=[](I A,I B,I D){return (rt(sq(B)-4*A*D)-B)/(2*A);};
 I C(cr(pt(A.h),pt(B.h),pt(D.h)).l,cr(pt(A.l),pt(B.l),pt(D.l)).h);
 if(C.l<=0)return false;
 l[0]=l[1]=(C+V)/L[0];l[2]=l[3]=(C+W)/L[2];
 I G;I dz[6];for(int i=0;i<6;i++)dz[i]=z[i]-a;
 for(int i=0;i<4;i++){I H=2*X[i]*sq(l[i]);G=G+dz[i]*(H-1)/(H+1)-sq(dz[i])*rat(1,10);}
 G=G+(sq(dz[4])+sq(dz[5]))*rat(1,10);if(G.l>=0)return true;
 I xx=(C*V+2*z[0]*z[1]-2)/L[0],yy=(C*W+2*z[2]*z[3]-2)/L[2];
 I den=meet((1+(sq((z[0]-z[1])*xx)+sq((z[2]-z[3])*yy))/4)/C+C0/2,(C+C0)/2+S);
 for(int i=0;i<6;i++)g[i]=-C0*((z[i]+a)/((i%2?RG:RF)+R0)-(i<4?1:0))/den;
 I gx=(z[0]-z[1])*sq(xx)/(4*den),gy=(z[2]-z[3])*sq(yy)/(4*den);
 g[0]=g[0]+gx;g[1]=g[1]-gx;g[2]=g[2]+gy;g[3]=g[3]-gy;
 for(int i=0;i<4;i++){I H=2*X[i]*sq(l[i]);h[i]=2*X[i]*(l[i]+L0)/(L[i]*(H+1));d[i]=2*(z[i]+a)*sq(L0)/(H+1);c[i]=1-L0*(z[i]+a);}
 I M[6][6];for(int i=0;i<4;i++)for(int j=0;j<6;j++)M[i][j]=h[i]*g[j];
 for(int i=0;i<4;i++){M[i][i]=M[i][i]+d[i]+h[i]*c[i]-rat(1,10);M[i][i^1]=M[i][i^1]+h[i]*c[i^1];}
 M[4][4]=M[5][5]=rat(1,10);
 for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)M[i][j]=M[j][i]=(M[i][j]+M[j][i])/2;
 I G2;for(int i=0;i<6;i++){G2=G2+sq(dz[i])*M[i][i];for(int j=i+1;j<6;j++)G2=G2+2*dz[i]*dz[j]*M[i][j];}if(G2.l>=0)return true;
 // Congruence: compute transformed matrix directly from rank-one components.
 constexpr int T[6][6]={{1,1,1,1,0,0},{1,1,-1,-1,0,0},{1,-1,0,0,0,0},{0,0,1,-1,0,0},{0,0,0,0,1,0},{0,0,0,0,0,1}};
 I th[6],tg[6],ph[2][6],pc[2][6];
 for(int i=0;i<6;i++)for(int j=0;j<6;j++){if(T[i][j]==0)continue;tg[i]=tg[i]+T[i][j]*g[j];if(j<4){th[i]=th[i]+T[i][j]*h[j];ph[j/2][i]=ph[j/2][i]+T[i][j]*h[j];pc[j/2][i]=pc[j/2][i]+T[i][j]*c[j];}}
 for(int i=0;i<6;i++)for(int j=i;j<6;j++){
 I b=(th[i]*tg[j]+th[j]*tg[i])/2;
 for(int k=0;k<2;k++)b=b+(ph[k][i]*pc[k][j]+ph[k][j]*pc[k][i])/2;
 for(int k=0;k<4;k++)if(T[i][k]&&T[j][k])b=b+T[i][k]*T[j][k]*(d[k]-rat(1,10));
 if(i==j&&i>=4)b=b+rat(1,10);
 M[i][j]=M[j][i]=b;
 }
 for(int k=0;k<6;k++){if(M[k][k].l<=0)return false;for(int i=k+1;i<6;i++)for(int j=i;j<6;j++){I b=i==j?sq(M[k][i]):M[k][i]*M[k][j];M[i][j]=M[j][i]=M[i][j]-b/M[k][k];}}
 return true;
 }catch(const std::domain_error&){return false;}}
uint64_t nodes=0,passed=0,skips=0;int deepest=0;
bool skip(const Box&z){return z[0].l>std::min({z[1].h,z[2].h,z[3].h});}
void dfs(Box z,int depth){++nodes;deepest=std::max(deepest,depth);if(nodes%1000000==0)std::cerr<<nodes<<" nodes "<<passed<<" pass "<<skips<<" skip depth "<<deepest<<"\n";if(skip(z)){++skips;return;}if(test(z)){++passed;return;}assert(depth<144);int k=0;for(int j=1;j<6;j++)if(z[j].h-z[j].l>z[k].h-z[k].l)k=j;I64 m=(z[k].l+z[k].h)/2;assert(z[k].l<m&&m<z[k].h);Box b=z;z[k].h=m;b[k].l=m;dfs(z,depth+1);dfs(b,depth+1);}
int main(int argc,char**argv){reference();Box b;for(auto& x:b)x={0,Q};if(argc>1){int n=atoi(argv[1]);assert(n>=0&&n<8);for(int i=0;i<3;i++)b[i]={((n>>i)&1)*Q/2,(((n>>i)&1)+1)*Q/2};}if(argc>2){int n=atoi(argv[2]);assert(n>=0&&n<8);for(int i=3;i<6;i++)b[i]={((n>>(i-3))&1)*Q/2,(((n>>(i-3))&1)+1)*Q/2};}dfs(b,0);std::cout<<"PASS nodes="<<nodes<<" proved="<<passed<<" symmetry="<<skips<<" maxdepth="<<deepest<<"\n";}
