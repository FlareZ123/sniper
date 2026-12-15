// Exact fixed-point interval certificate for the all-singleton residual.
// Every failed enclosure causes a subdivision; only proved necessary-condition
// failures are terminal. Compile C++17 with Boost.Multiprecision headers.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <limits>
#include <map>
#include <optional>
#include <stdexcept>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using i64=std::int64_t; using i128=__int128_t; using u128=__uint128_t;
using Big=boost::multiprecision::int512_t;
constexpr i64 S=i64(1)<<44, LIM=i64(1)<<62;
struct Split{}; struct Reject{};
i64 nar(i128 a){ if(a < -i128(LIM) || a > i128(LIM))throw Split{};return i64(a); }
i128 fl(i128 n,i128 d){if(d<=0)throw Split{};i128 q=n/d;return q-(n%d<0);}
i128 ce(i128 n,i128 d){return -fl(-n,d);}
// Integer Newton square root. Initial power of two is at least sqrt(n).
u128 isqrt(u128 n){if(n==0)return 0;unsigned bits=0;for(u128 t=n;t;t>>=1)++bits;u128 a=u128(1)<<((bits+1)/2);for(;;){u128 b=(a+n/a)/2;if(b>=a)return a;a=b;}}
struct I{
 i64 l,h;
 I():l(0),h(0){}
 I(int n):l(nar(i128(n)*S)),h(l){}
 I(i64 a,i64 b):l(a),h(b){if(a>b)throw Reject{};if(a< -LIM||b>LIM)throw Split{};}
 I sq()const{ i128 a=i128(l)*l,b=i128(h)*h; return I(nar(l>0||h<0?fl(std::min(a,b),S):0),nar(ce(std::max(a,b),S))); }
 I sqrt()const{if(l<0)throw Split{};u128 a=u128(l)*S,b=u128(h)*S,x=isqrt(a),y=isqrt(b);return I(nar(x),nar(y+(y*y<b)));}
 I meet(I b)const{return I(std::max(l,b.l),std::min(h,b.h));}
};
I pt(i64 a){return I(a,a);} I rat(int a,int b){return I(nar(fl(i128(a)*S,b)),nar(ce(i128(a)*S,b)));}
I operator+(I a,I b){return I(nar(i128(a.l)+b.l),nar(i128(a.h)+b.h));}
I operator-(I a){return I(-a.h,-a.l);} I operator-(I a,I b){return a+-b;}
I operator*(I a,I b){std::array<i128,4> t{i128(a.l)*b.l,i128(a.l)*b.h,i128(a.h)*b.l,i128(a.h)*b.h};auto q=std::minmax_element(t.begin(),t.end());return I(nar(fl(*q.first,S)),nar(ce(*q.second,S)));}
I operator/(I a,I b){if(b.l<=0)throw Split{};i128 l=LIM,h=-i128(LIM);for(i64 x:{a.l,a.h})for(i64 y:{b.l,b.h}){i128 n=i128(x)*S;l=std::min(l,fl(n,y));h=std::max(h,ce(n,y));}return I(nar(l),nar(h));}
const I K0(S,10*S),U0(rat(8,5).l,5*S),V0(0,rat(5,8).h);
const Big BS=S,S2=BS*BS,S3=S2*BS,S5=S3*S2;
bool stable(i64 k,i64 t){Big K=k;return Big(t)*K*K*(K+3*BS)<(3*K+BS)*S3;}
int cmpE(i64 k,i64 t,i64 U2){Big K=k,T=t,D=S3+K*K*T;Big a=BS*K*K*(BS+T)*((2*K+BS)*S2-K*K*T)-Big(U2)*D*D;return a<0?-1:a>0?1:0;}
I rootbox(I U2,I t,I K){auto low=[&](i64 m){return stable(m,t.l)&&cmpE(m,t.l,U2.l)<0;};auto high=[&](i64 m){return !stable(m,t.l)||cmpE(m,t.h,U2.h)>0;};if(low(K.h)||high(K.l))throw Reject{};i64 l=K.l,h=K.h;for(int j=0;j<20&&h-l>S/(1<<28);++j){i64 m=l+(h-l)/2;if(low(m))l=m;else h=m;}i64 lo=l;l=K.l;h=K.h;for(int j=0;j<20&&h-l>S/(1<<28);++j){i64 m=l+(h-l)/2;if(high(m))h=m;else l=m;}return I(lo,h);}
I epsbox(I K,I t,I cap){if(cap.h<0)throw Reject{};auto f=[](i64 k){return std::pair<i128,i128>{i128(k-S)*(k-S),i128(k)*(k+S)};};auto a=f(K.l),b=f(K.h);Big an=Big(a.first)*BS,ad=a.second,bn=Big(b.first)*BS,bd=b.second; Big flo=an/ad,cei=(bn+bd-1)/bd;if(flo<0||cei>LIM)throw Split{};I F(flo.convert_to<i64>(),cei.convert_to<i64>());return (F*(1-t*K)/(1+t)).meet(I(0,cap.h));}
struct Frame{I J,H,L,delta,cone;};
Frame frame(I u,I v,I w,I ev,I ew,I a,I b,I Q,I si,I D){
 if(v.l<=0||w.l<=0)throw Split{};
 I T=(w/v)*((1-v*w)*ew/v+u-w)/(u+w);if(T.l<=0)throw Split{};
 I G=(a-b*T).meet(u*w/(u+w)*(2*w+(u+w)*ew-(u-w)*ev-(1+ev)*(1-v*w)*ew/v));
 if(G.h<=0)throw Reject{};
 G=G.meet(I(0,G.h));
 I rho=si/(T+Q),co=1/(1+rho.sq()).sqrt(),sn=1/(1+(1/rho).sq()).sqrt();
 I J=G*sn,H=a*sn,L=G*co;I Y=(1-D-J.sq()).meet(I(0,S)).sqrt();I delta=((D+J.sq())/(1+Y)).meet(1-Y);
 if(H.l<=0)throw Split{};
 return {J,H,L,delta,rho/((1+rho.sq()).sqrt()+1)};
}
struct Root{I z,cut;};
Root farroot(Frame F,I E,I previous){
 I pmin=F.H*(E/(1+E));F.J=F.J.meet(I(pmin.sq().l,LIM));if(F.J.l<=0)throw Split{};
 I zs=2*F.cone/F.J-1;if(zs.h<=S)throw Reject{};zs=zs.meet(I(0,zs.h));
 i64 lo=std::max(S,previous.l),hi=std::min(zs.sqrt().h,previous.h);if(lo>hi)throw Reject{};
 I R=F.delta/F.J,A=F.J.sq()/4,L=F.L;
 auto test=[&](i64 m,bool lower){Big M=m,m2=M*M,k=S2+m2,kk=k*k;Big aa=lower?A.h:A.l,ll=lower?L.h:L.l;
  if(S5-aa*kk-ll*k*S2<=0)return !lower;
  Big rr=lower?R.l:R.h,bb=2*M*rr+S2-m2;
  aa=(bb>=0)==lower?A.l:A.h;ll=lower?L.l:L.h;
  Big value=(2*M*rr-S2-3*m2)*S5+aa*kk*bb+ll*kk*S2;return lower?value>0:value<0;
 };
 if(test(lo,false))throw Reject{};
 i64 l=lo,h=hi;for(int j=0;j<24&&h-l>S/(1<<24);++j){i64 m=l+(h-l)/2;if(test(m,true))l=m;else h=m;}lo=l;
 l=lo;h=hi;for(int j=0;j<24&&h-l>S/(1<<24);++j){i64 m=l+(h-l)/2;if(test(m,false))h=m;else l=m;}
 I Z(lo,h),x=(F.J*(1+Z.sq())/2).meet(I(0,F.cone.h));I cut=(2*x.sq()/(Z*(1+x.sq())*F.H)).meet(I((E/(1+E)).l,S));return {Z,cut};
}
struct Trunc{I pq,ww,d,d1,d2;};
Trunc trunc_geom(I a,I b,I Q,I si,I D,I d1,I d2){I A0=a*(1-d1),B0=b*(1-d2),L2=A0.sq()+B0.sq()+2*Q*A0*B0;if(L2.l<=0)throw Split{};I L=L2.sqrt();I p=b*d2*A0*si/L,q=a*d1*B0*si/L;
 I Delta=(a*A0+b*B0+Q*(a*B0+b*A0))/L,ww=(q-p).meet(a*b*(d1-d2)*si/L);I DD=((1-D).meet(I(0,S))-ww.sq()).meet(I(0,S));Delta=Delta.meet(DD.sqrt());I deficit=((D+ww.sq())/(1+Delta)).meet(1-Delta);I product=(p*q).meet(a.sq()*b.sq()*d1*d2*(1-d1)*(1-d2)*si.sq()/L2);return{product,ww,deficit,d1,d2};}
bool trunc_excluded(Trunc g){I p=g.pq,ww=g.ww,d=g.d,d1=g.d1,d2=g.d2;if(d.l<=0)return false;I ss=(ww/d).sq();
 for(I t:{rat(17,40),rat(1,2),I(1)}){if(t.h<S&&(1+ss-4*t+3*t.sq()+d*t*(1+ss-t.sq())).h>=0)continue;if((p*(1-d*t).sq()-rat(4,27)*d.sq()*d-t*d*ww.sq()).l>0)return true;I den=d1*d2*(1-d1)*(1-d2);if(den.l>0&&p.l>0&&((1-d*t).sq()-rat(4,27)*d.sq()*d/p-d*t*(d1-d2).sq()/den).l>0)return true;}
 // Exact endpoint signs of Q(r) and Q'(r).
 auto sign=[&](i64 m,i64 D,i64 T){Big M=m;Big z=(S2-4*M*BS+3*M*M)*S2+Big(T)*S3+Big(D)*M*((BS+T)*BS-M*M);return z<0?-1:z>0?1:0;};
 auto ds=[&](i64 m,bool lower){Big M=m,ss0=lower?ss.l:ss.h,c=(BS+ss0)*BS-3*M*M;Big z=(-4*BS+6*M)*S2+Big((c>=0)==lower?d.l:d.h)*c;return z<0?-1:z>0?1:0;};
 i64 l=0,h=S;for(int j=0;j<20&&h-l>S/(1<<24);++j){i64 m=l+(h-l)/2;if(sign(m,d.l,ss.l)>0&&ds(m,false)<0)l=m;else h=m;}i64 lo=l;l=0;h=S;for(int j=0;j<20&&h-l>S/(1<<24);++j){i64 m=l+(h-l)/2;if(sign(m,d.h,ss.h)<0||ds(m,true)>=0)h=m;else l=m;}I r(lo,h);I A=4-d*(1+ss),Q=1+ss-A*r+3*r.sq()-d*r.sq()*r;if(Q.l>0||Q.h<0)return true;I B=1-d*r;if(B.l<=0)return false;I diff=p-d.sq()*d*r*((1-r).sq()+ss)/B.sq();return diff.l>0||diff.h<0;
}
struct Box{I U,V,Kv,Kw,Zf,Zg;int depth;};
std::string check(Box& b){try{
 I U=b.U,V=b.V,U2=U.sq(),V2=V.sq();if(U2.h<rat(13,5).l)return "low-u";
 I wl=(1-pt(U.h)*pt(V.h))/(pt(U.h)+pt(V.h)),wh=(1-pt(U.l)*pt(V.l))/(pt(U.l)+pt(V.l));I W=I(wl.l,wh.h).meet(V0);if(V.h<W.l)return "reflection";W=W.meet(I(0,V.h));I W2=W.sq();
 if(((1+U2)*(1+V2)).h<4*S||((1+U2)*(1+W2)).h<4*S)return "high-high";
 b.Kv=rootbox(U2,V2,b.Kv);b.Kw=rootbox(U2,W2,b.Kw);I ev=epsbox(b.Kv,V2,W/U),ew=epsbox(b.Kw,W2,V/U);
 I a=U*W*(1+ew),c=U*V*(1+ev),aa=U*W+V*W,bb=U*V+V*W,Q=1-2/(1+U2);I si((2*pt(U.h)/(1+pt(U.h).sq())).l,(2*pt(U.l)/(1+pt(U.l).sq())).h);
 I da=(V*W-U*W*ew).meet(I(0,(V*W).h)),db=(V*W-U*V*ev).meet(I(0,(V*W).h));I D=2*V*W-(V*W).sq()+da*(aa+a+2*Q*bb)+db*(bb+c+2*Q*a);if(D.h<=0)return "degenerate";
 Frame F=frame(U,V,W,ev,ew,a,c,Q,si,D),G=frame(U,W,V,ew,ev,c,a,Q,si,D);
 Root rf=farroot(F,ew,b.Zf);b.Zf=rf.z;Root rg=farroot(G,ev,b.Zg);b.Zg=rg.z;
 if(trunc_excluded(trunc_geom(a,c,Q,si,D,rf.cut,rg.cut)))return "proved";
 return "split-product";
 }catch(Reject const&){return "infeasible";}catch(Split const&){return "split-enclosure";}}
int main(int argc,char**argv){int shards=argc>1?std::stoi(argv[1]):1,shard=argc>2?std::stoi(argv[2]):0;int maxdepth=argc>3?std::stoi(argv[3]):42;if(shards<1||shard<0||shard>=shards)return 2;
 i64 width=U0.h-U0.l;I u(nar(U0.l+i128(width)*shard/shards),nar(U0.l+i128(width)*(shard+1)/shards));std::vector<Box> stack{{u,V0,K0,K0,I(S,LIM),I(S,LIM),0}};std::map<std::string,std::uint64_t> counts;std::uint64_t n=0;int deep=0;auto start=std::chrono::steady_clock::now();
 while(!stack.empty()){Box b=stack.back();stack.pop_back();++n;deep=std::max(deep,b.depth);auto s=check(b);++counts[s];if(s.rfind("split",0)==0){if(b.depth>=maxdepth){std::cerr<<"UNRESOLVED depth="<<b.depth<<" u="<<b.U.l<<","<<b.U.h<<" v="<<b.V.l<<","<<b.V.h<<"\n";return 1;}Box c=b;++b.depth;++c.depth;if(b.U.h-b.U.l>=2*(b.V.h-b.V.l)){i64 m=b.U.l+(b.U.h-b.U.l)/2;if(m==b.U.l||m==b.U.h)return 1;b.U.h=m;c.U.l=m;}else{i64 m=b.V.l+(b.V.h-b.V.l)/2;if(m==b.V.l||m==b.V.h)return 1;b.V.h=m;c.V.l=m;}stack.push_back(b);stack.push_back(c);}
 if(n%100000==0)std::cout<<"boxes "<<n<<" pending "<<stack.size()<<" maxdepth "<<deep<<" seconds "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<std::endl;
 }
 std::cout<<"CERTIFIED shard="<<shard<<"/"<<shards<<" single "<<n<<" boxes depth "<<deep<<" seconds "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<" counts";for(auto const&[k,v]:counts)std::cout<<" "<<k<<"="<<v;std::cout<<std::endl;
}
