// Uniform nonsingular terminal-phase derivatives; exact dyadic interval cover.
// Compile from the same directory as the A53 fixed-angle checker.
#define main a53_fixed_angle_main
#include "pf_fixed_angle_curvature_agent53.cpp"
#undef main

using T=J<2>;
T root(T a){T b(sqrtI(a.v));for(int i=0;i<N;i++)b.d[i]=a.d[i]/(I(2)*b.v);for(int j=0;j<N;j++)for(int i=0;i<=j;i++){int k=idx(i,j);b.h[k]=(a.h[k]-I(2)*b.d[i]*b.d[j])/(I(2)*b.v);}return b;}
T addError(T a,I64 v,I64 d,I64 h){a.v=a.v+I(-v,v);for(auto& x:a.d)x=x+I(-d,d);for(auto& x:a.h)x=x+I(-h,h);return a;}
T lift(T u,I f,I df,I ddf){T z(f);for(int i=0;i<N;i++)z.d[i]=df*u.d[i];for(int j=0;j<N;j++)for(int i=0;i<=j;i++)z.h[idx(i,j)]=df*u.h[idx(i,j)]+ddf*u.d[i]*u.d[j];return z;}
// All pair coefficients are analytic in t; no division by sqrt(t).
// w^2=-t and C(a,b) represents a+w*b.
struct C{T a,b;static T t;C():a(0),b(0){} C(int v):a(v),b(0){} C(T u):a(u),b(0){} C(T u,T v):a(u),b(v){}};
T C::t(0);
C operator+(C a,C b){return {a.a+b.a,a.b+b.b};}
C operator-(C a){return {-a.a,-a.b};}
C operator-(C a,C b){return a+(-b);}
C operator*(C a,C b){return {a.a*b.a-C::t*a.b*b.b,a.a*b.b+a.b*b.a};}
T norm(C a){return sq(a.a)+C::t*sq(a.b);}
C operator/(C a,C b){T n=norm(b);return {(a.a*b.a+C::t*a.b*b.b)/n,(a.b*b.a-a.a*b.b)/n};}
C operator*(C a,T b){return {a.a*b,a.b*b};}
C operator*(T a,C b){return b*a;}
C operator/(C a,T b){return {a.a/b,a.b/b};}
C ce(C a,I64 v,I64 d,I64 h){return {addError(a.a,v,d,h),addError(a.b,v,d,h)};}
T seriesJ(T u){ // arctan(sqrt(u))/sqrt(u)
 if(u.v.l<0||u.v.h>S/4)throw std::runtime_error("atan range");
 I a=I(1)+u.v,a2=sq(a),a3=a2*a;
 I f(I::rat(1,1).l-(u.v/I(3)).h,S); // integral 1-u x^2 lower bound
 return lift(u,f,I(I::rat(-1,3).l,(-I::rat(1,3)/a2).h),I((I::rat(2,5)/a3).l,I::rat(2,5).h));
}
T seriesK(T u){ // arcsin(sqrt(u))/sqrt(u)
 if(u.v.l<0||u.v.h>S/20)throw std::runtime_error("asin range");
 I a=I(1)-u.v,c=sqrtI(a),c3=a*c,c5=a*c3;
 I f(S,(I(1)/c).h);
 return lift(u,f,I(I::rat(1,6).l,(I::rat(1,6)/c3).h),I(I::rat(3,20).l,(I::rat(3,20)/c5).h));
}
struct P{T g;I vreal;};
P phase(X const& X0){
 T r=T::var(X0[0],0),Q=T::var(X0[1],1),t=T::var(X0[2],2),x=T::var(X0[3],3),A=T::var(X0[4],4);
 C::t=t;T one(1),a=one-r,E=A+one,K=sq(Q/A),c=root(one-t),L0=r+a*x,M=L0/c;
 T sigma=(M+root(sq(M)-T(4)*K))/T(2),k=K/sq(sigma),Y=(sigma-K/sigma)/a;
 C z(x,-Y),V(0),dv(0),dd(0);T cross(0),scaleA=sq(A*a);std::array<T,L+3> p;p[0]=one;for(int j=1;j<=L+2;j++)p[j]=p[j-1]*r;
 for(int j=L;j>=0;j--){T w=(p[j+1]-Q)*(E*p[j+2]+Q)/scaleA;C D=z+C(r*(one-p[j+1])/a)+V;T n=norm(D);C newdd=((C(1)+dv)*(one+cross)/D-dd)*(w/n);C newdv=-(C(1)+dv)*w/(D*D);T newcross=-w*(one+cross)/n;V=C(w)/D;dv=newdv;dd=newdd;cross=newcross;}
 // Analytic z-disk tail bound gives errors in both scaled pair components.
 dd=ce(dd,1,4,6000);cross=addError(cross,1,4,6000);
 C W=C(1)-(C(1)-z)*dd+C(cross);
 C zz(c,one),v=zz/sigma,v2=v*v;
 // Evaluate B(r^2;v), B(rQ;v) via coefficient recurrence (n<=10).
 C cnm2(0),cnm1(1),B1(1),B2(1);T rx=one,x1=one,x2=one;
 for(int n=1;n<=10;n++){T rn=rx*r;C num=(-v*rx+v2*((one-E*r)*Q*sq(rx)/sq(A)))*cnm1;
   if(n>=2)num=num+v2*(E*sq(rx)/(r*sq(A)))*cnm2;
   C den=(C(1)-v2*(K*rn))*(one-rn),cn=num/den;
   x1=x1*sq(r);x2=x2*(r*Q);B1=B1+cn*x1;B2=B2+cn*x2;cnm2=cnm1;cnm1=cn;rx=rn;
 }
 B1=ce(B1,1,1,1);B2=ce(B2,1,1,1);
 C small=C(1)-zz*(T(2)*k*c)+(zz*zz)*sq(k);
 C value=B1/B2*small*W;
 if(value.a.v.l<=0)throw std::runtime_error("phase real part");
 T Z=value.b/value.a,g=-Z*seriesJ(t*sq(Z))/seriesK(t);
 return {g,value.a.v};
}
struct Imp{std::array<std::array<I,2>,3> y;std::array<std::array<I,2>,6> yy;};
Imp implicit(X const& b){auto f=equations<2>(b);M Jinv=inv({f[0].d[3],f[0].d[4],f[1].d[3],f[1].d[4]});Imp a;for(int i=0;i<3;i++)a.y[i]=mv(Jinv,{-f[0].d[i],-f[1].d[i]});for(int j=0;j<3;j++)for(int i=0;i<=j;i++){std::array<I,2> rhs;for(int k=0;k<2;k++){auto v=f[k].dd(i,j);for(int u=0;u<2;u++){v=v+f[k].dd(i,3+u)*a.y[j][u]+f[k].dd(j,3+u)*a.y[i][u];for(int w=0;w<2;w++)v=v+f[k].dd(3+u,3+w)*a.y[i][u]*a.y[j][w];}rhs[k]=-v;}a.yy[idx(i,j)]=mv(Jinv,rhs);}return a;}
std::array<I,10> compose(T const& g,Imp const& y){std::array<I,10> z;z[0]=g.v;for(int i=0;i<3;i++){z[1+i]=g.d[i];for(int u=0;u<2;u++)z[1+i]=z[1+i]+g.d[3+u]*y.y[i][u];}for(int j=0;j<3;j++)for(int i=0;i<=j;i++){I v=g.dd(i,j);for(int u=0;u<2;u++){v=v+g.dd(i,3+u)*y.y[j][u]+g.dd(j,3+u)*y.y[i][u]+g.d[3+u]*y.yy[idx(i,j)][u];for(int w=0;w<2;w++)v=v+g.dd(3+u,3+w)*y.y[i][u]*y.y[j][w];}z[4+idx(i,j)]=v;}return z;}
struct Bound{std::array<I,10> g;I At,Art,AQt,Att,vreal;};
Bound evaluate(X const& b){auto ip=implicit(b);auto p=phase(b);return {compose(p.g,ip),ip.y[2][1],ip.yy[idx(0,2)][1],ip.yy[idx(1,2)][1],ip.yy[idx(2,2)][1],p.vreal};}
void printBound(Bound const& b){std::cout<<"g";for(auto v:b.g)std::cout<<' '<<v;std::cout<<" At Art AQt Att Vreal "<<b.At<<b.Art<<b.AQt<<b.Att<<b.vreal<<'\n';}
#ifndef PF_PHASE_NO_MAIN
int main(int argc,char**argv){
 int mode=argc>1?std::atoi(argv[1]):0;int first=argc>2?std::atoi(argv[2]):100,second=argc>3?std::atoi(argv[3]):10000,asecond=argc>4?std::atoi(argv[4]):1000;
 X global={range(1,4,2,7),range(0,1,3,125),range(0,1,1,1000),range(9,20,1,2),range(21,10,16,5)};
 if(mode==1){for(int i=0;i<=4;i++)for(int j=0;j<=4;j++){X b=global;b[0]=pt(b[0].l+(b[0].h-b[0].l)*i/4);b[1]=pt(b[1].l+(b[1].h-b[1].l)*j/4);b[2]=pt(b[2].mid());if(!rootbox(b))throw std::runtime_error("point root");printBound(evaluate(b));}return 0;}
 struct Box{X x;int depth;};std::vector<Box>todo{{global,0}};long long visits=0,passed=0;int maxd=0;Bound all;
 while(!todo.empty()){auto B=todo.back();todo.pop_back();visits++;maxd=std::max(maxd,B.depth);X b=B.x;bool ok=false;
  try{if(rootbox(b)){auto d=evaluate(b);ok=d.g[0].mag()<3*S&&d.At.mag()<8*S&&d.Art.mag()<I128(asecond)*S&&d.AQt.mag()<I128(asecond)*S&&d.Att.mag()<I128(asecond)*S;
      for(int i=1;i<=3;i++)ok=ok&&d.g[i].mag()<I128(first)*S;
      for(int i=4;i<10;i++)ok=ok&&d.g[i].mag()<I128(second)*S;
      if(ok){if(passed==0)all=d;else{for(int i=0;i<10;i++)all.g[i]=hull(all.g[i],d.g[i]);all.At=hull(all.At,d.At);all.Art=hull(all.Art,d.Art);all.AQt=hull(all.AQt,d.AQt);all.Att=hull(all.Att,d.Att);all.vreal=hull(all.vreal,d.vreal);}passed++;}
   }}catch(std::runtime_error const&e){}
  if(ok)continue;
  if(B.depth>=45||visits>2000000){std::cerr<<"FAIL "<<visits<<" depth "<<B.depth<<" params "<<B.x[0]<<B.x[1]<<B.x[2]<<" contracted "<<b[3]<<b[4]<<'\n';try{printBound(evaluate(b));}catch(std::runtime_error const&e){std::cerr<<e.what()<<'\n';}return 1;}
  int k=-1;for(int j=0;j<3;j++){if(global[j].h-global[j].l<=1)continue;if(k<0){k=j;continue;}I128 lhs=I128(B.x[j].h-B.x[j].l)*(global[k].h-global[k].l),rhs=I128(B.x[k].h-B.x[k].l)*(global[j].h-global[j].l);if(lhs>rhs)k=j;}
  if(k<0)throw std::runtime_error("no split");auto mid=B.x[k].mid();if(mid<=B.x[k].l||mid>=B.x[k].h)throw std::runtime_error("split");auto C0=B;C0.depth++;B.depth++;B.x[k].h=mid;C0.x[k].l=mid;todo.push_back(C0);todo.push_back(B);
  if(visits%1000==0)std::cout<<"progress "<<visits<<" pass "<<passed<<" stack "<<todo.size()<<std::endl;
 }
 if(visits!=2*passed-1)throw std::runtime_error("bad cover");std::cout<<"PASS phase "<<visits<<" leaves "<<passed<<" depth "<<maxd<<" bounds "<<first<<' '<<second<<' '<<asecond<<'\n';printBound(all);
}

#endif
