// Exact conditional cover for the central C+L+D residual of #6243.
// A141's frozen interval primitives and peak parameterization are imported.
#define main wrong_contact_main
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wreturn-type"
#include "heptagon_wrong_contact141.cpp"
#pragma GCC diagnostic pop
#undef main

I unitpos(I x){ needpos(x); return clip(x,I::raw(0,S)); }
I cube(I x){return x*sq(x);}
I f135(I m){return m*(3-m)/(1+m);}
struct Far135 {V Y,A,G; I u,z;};
// F is decreasing separately in u and cot(beta), for 0<u<1.
I farF135(I z,I u,I cot){return z+(1+sq(z))/(2*z)*(1-sq(u)-2*cot*u)/(1+sq(u));}
Far135 far135(const Peak&T,V r,V s,V P,I J,I xp){
 I sb=pos(unitpos(cross(r,T.b))),cb=unitpos(dot(r,T.b));
 J=pos(clip(J,dot(r,P)));xp=clip(xp,-dot(perp(r),P));
 I Vmax=clip(sb/(1+cb),I::raw(0,I::rat(50,79).h)),cot=cb/sb,L1=T.hb/sb;
 I delta=pos(1-xp-L1),rat=delta/J;
 I zmax=rt(2*Vmax/J-1),lo=I::rat(6,5);
 needpos(J*(2*Vmax-J)-sq(delta));
 I z=clip(I::raw(lo.l,zmax.h),I::raw(0,rat.h));
 // lower endpoint: trial must be below every cone cap. Upper endpoint:
 // if trial is beyond a particular cone cap, that root is already below it.
 auto Fbounds=[&](I w){
   I u=clip(J*(1+sq(w))/2,I::raw(0,Vmax.h));
   I fmin=farF135(w,I::pt(u.h),I::pt(cot.h));
   I fmax=farF135(w,I::pt(u.l),I::pt(cot.l));
   return I::raw(fmin.l,fmax.h);
 };
 ll l=z.l,h=z.h;
 for(int i=0;i<18&&h-l>1;i++){
   ll m=l+(h-l)/2;if(m>zmax.l){h=m;continue;}
   I fb=Fbounds(I::pt(m));if(fb.h<rat.l)l=m;else h=m;
 }
 ll low=l;l=z.l;h=z.h;
 for(int i=0;i<18&&h-l>1;i++){
   ll m=l+(h-l)/2;I trial=I::pt(m);
   // If the u interval is wholly beyond the cone, no root can be >= trial.
   if((J*(1+sq(trial))/2).l>Vmax.h){h=m;continue;}
   I fb=Fbounds(trial);if(fb.l>rat.h)h=m;else l=m;
 }
 z=I::raw(low,h);needpos(z-lo);needpos(zmax-z);needpos(rat-z);
 I u=clip(J*(1+sq(z))/2,I::raw(0,Vmax.h));needpos(Vmax-u);
 I H=2*sq(u)/(z*(1+sq(u)));
 // Along the stable cone H(J,z) is increasing in J and z. When the
 // enclosing rectangle has u<=1, z>1, it is increasing on the whole rectangle.
 I ul=I::pt(J.l)*(1+sq(I::pt(z.l)))/2,uh=I::pt(J.h)*(1+sq(I::pt(z.h)))/2;
 if(uh.h<=S){I hl=2*sq(ul)/(I::pt(z.l)*(1+sq(ul))),hh=2*sq(uh)/(I::pt(z.h)*(1+sq(uh)));H=clip(H,I::raw(hl.l,hh.h));}
 V Y=T.hb*T.b+((T.hb*cb-H)/sb)*perp(T.b),A=rot(r,n(u)),G=rot(r,conj(n(1/z)));
 needge(dot(perp(T.b),T.F-Y));needpos(cross(-s,G));needpos(-G.y);needge(cross(G,T.pb));
 return {Y,A,G,u,z};
}
// Outward root enclosure for monotone f on [0,1]. f(0)=0,f(1)=1.
// The left and right searches only move certified sides of a bracket.
template<class F> I monotone135(I y,F fun){
 y=clip(y,I::raw(0,S));ll l=0,h=S;
 for(int i=0;i<16;i++){ll m=l+(h-l)/2;if(fun(I::pt(m)).h<y.l)l=m;else h=m;}ll low=l;l=0;h=S;
 for(int i=0;i<16;i++){ll m=l+(h-l)/2;if(fun(I::pt(m)).l>y.h)h=m;else l=m;}return I::raw(low,h);
}
// Sharp smaller-height envelope, attained at symmetric pair or D=4 limit.
// Both endpoint maps are increasing in a, so only the upper endpoint is used.
void minheight135(I H,I J,I a){
 if(a.h>=S||a.h<=0)return;
 I aa=I::pt(a.h),hh=I::pt(std::min(H.l,J.l));if(hh.l<=0)return;
 I ms=2*aa/(3-aa+rt(sq(3-aa)-4*aa));
 I sym2=4*cube(ms)/sq(1+ms);
 if(a.h<=I::rat(47,128).l){if(sq(hh).l>sym2.h)throw Reject{"sharp min-height"};return;}
 I mb=monotone135(aa,[](I m){return (3*m-cube(m))/2;});
 if(mb.h>=S)return;
 I m=I::pt(mb.h),x=2*sq(m)/(3-sq(m)+rt((1-sq(m))*(9-sq(m))));
 I bnd2=4*sq(m)*x/sq(1+x);
 if(sq(hh).l>std::max(sym2.h,bnd2.h))throw Reject{"sharp min-height"};
}
void singleton135(I H,I J,I a,I C,I B){
 H=pos(H);J=pos(J);a=pos(clip(a,I::raw(0,S)));I P=pos(H*J);
 needpos(1-P);needpos(1-C);needpos(1-a);
 minheight135(H,J,a);
 // Sharp stable product cap: (2a+P)^3>27P.
 if((cube(2*a+P)-27*P).h<=0)throw Reject{"sharp product"};
 // Chord cap: P^(1/3)+C^(1/3)<1, where C=|Z-P|^2.
 if((1-P-C).h<=0||(cube(1-P-C)-27*P*C).h<=0)throw Reject{"chord product"};
 // Root-free skew-secant prefilter. Put Pi(x,P)=4P^2+(x^2+18x-27)P+4x^3.
 // Pi(a0,P)=0 for a0=f(m0), P=4m0^3/(1+m0)^2, and Pi is increasing in x.
 // If P<4(29/100)^3/(1+29/100)^2 then m0<29/100 and
 // a0<f(29/100). On [a,a0], Pi' <= (2f(29/100)+18)P+12f(29/100)^2.
 // Thus a0-a >= -Pi(a,P)/M. If also P>(3/8)^3 and P<3/8,
 // then (lambda-P)(a0-a) >= (3/8-P)(-Pi)/M.
 I xrf=I::rat(29,100), qlo=I::rat(27,512), qhi=I::rat(3,8);
 I qcap=4*cube(xrf)/sq(1+xrf);
 I pi=4*sq(P)+(sq(a)+18*a-27)*P+4*cube(a);
 // Root-free derivative upper secant. Pi(a0,P)=0 and Pi is increasing.
 // By the mean-value theorem, a0-a <= -Pi(a,P)/Pi_a(a,P), since
 // Pi_a(x,P)=(2x+18)P+12x^2 increases for x>=a. The coefficient
 // Q/m0^2-Q is <=4*xrf/(1+xrf)^2-Q when Q<q(xrf).
 if(P.h<qcap.l && pi.h<0){
   I coeff=4*xrf/sq(1+xrf)-P;
   I derivLower=(2*a+18)*P+12*sq(a);
   needpos(coeff);needpos(derivLower);
   I upperPi=coeff*(-pi)/derivLower;
   if((B-upperPi).l>0)throw Reject{"root-free Pi upper skew secant"};
 }
 // Root-free upper skew-secant prefilter. For any rational x in (0,1),
 // Q<4*x^3/(1+x)^2 gives m0<x, hence
 // B <= (4*x/(1+x)^2-Q)*(f(x)-a) whenever a<f(x).
 // Try a small exact grid from below; the first admissible x gives the
 // strongest bound. This also reaches boxes with Q below the old 27/512 gate.
 const std::array<I,5> upper_grid = {I::rat(1,4),I::rat(13,50),I::rat(27,100),I::rat(7,25),xrf};
 for(I x:upper_grid){
   I qx=4*cube(x)/sq(1+x), ax=f135(x);
   if(P.h<qx.l && a.h<ax.l){
     I upperCoefficient=4*x/sq(1+x)-P;
     needpos(upperCoefficient);
     I upperSkew=upperCoefficient*(ax-a);
     if((B-upperSkew).l>0)throw Reject{"root-free upper skew secant"};
     break;
   }
 }
 // Root-free lower skew-secant grid. If q(x)<Q then m0>x; if r^3<Q
 // and Q<r then lambda>r>Q. Together with a<f(x), the exact lower
 // secant forces B >= (r-Q)*(f(x)-a). Use the largest certified grid
 // values of x and r to strengthen the bound without root evaluations.
 const std::array<I,9> lower_x_grid = {I::rat(1,5),I::rat(11,50),I::rat(23,100),I::rat(47,200),I::rat(6,25),I::rat(1,4),I::rat(13,50),I::rat(27,100),I::rat(7,25)};
 const std::array<I,7> lower_r_grid = {I::rat(1,4),I::rat(3,10),I::rat(8,25),I::rat(33,100),I::rat(1,3),I::rat(7,20),I::rat(3,8)};
 bool haveX=false,haveR=false; I bestFX=I::pt(0),bestR=I::pt(0);
 for(I x:lower_x_grid){
   I qx=4*cube(x)/sq(1+x),fx=f135(x);
   if(P.l>qx.h && a.h<fx.l){haveX=true;bestFX=fx;}
 }
 for(I r:lower_r_grid){
   if(P.l>cube(r).h && P.h<r.l){haveR=true;bestR=r;}
 }
 if(haveX&&haveR){
   I lowerGrid=(bestR-P)*(bestFX-a);
   if((lowerGrid-B).l>0)throw Reject{"root-free lower skew grid"};
 }
 if(P.l>qlo.h&&P.h<qhi.l&&P.h<qcap.l&&pi.h<0){
   I a0up=f135(xrf);
   I deriv=(2*a0up+18)*P+12*sq(a0up);
   I secantLower=(qhi-P)*(-pi)/deriv;
   if((secantLower-B).l>0)throw Reject{"root-free skew secant"};
 }
 I lam=monotone135(P,[](I m){return cube(m);});
 I m0=monotone135(P,[](I m){return 4*cube(m)/sq(1+m);});
 I a0=f135(m0);
 needpos(2*a-3*lam+P);needge(a0-a);
 // New secant: B >= (lambda-P)(a0-a).
 if(((lam-P)*(a0-a)-B).l>0)throw Reject{"skew secant"};
 // Further tighten the exact scalar stable root, independent of a quadratic
 // discriminant. On the stable branch m^3<P, F(m)=m+P/(2m^2)-P/2 decreases.
 I cap=clip(I::raw(m0.l,lam.h),I::raw(0,a.h));
 auto F=[&](I m){return m+P*(1-sq(m))/(2*sq(m));};
 ll l=cap.l,h=cap.h;
 for(int i=0;i<16&&h-l>1;i++){
   ll m=l+(h-l)/2;if(!m||m>lam.l){h=m;continue;}
   if(F(I::pt(m)).l>a.h)l=m;else h=m;
 }
 ll low=l;l=cap.l;h=cap.h;
 for(int i=0;i<16&&h-l>1;i++){
   ll m=l+(h-l)/2;if(!m){l=m;continue;}
   if(F(I::pt(m)).h<a.l)h=m;else l=m;
 }
 I m=I::raw(low,h);needpos(m);needpos(a-m);needge(m-H);needge(m-J);
 needpos(P-cube(m));needge(4*cube(m)-P*sq(1+m));
 needzero(2*cube(m)-(2*a+P)*sq(m)+P);
 needzero(B-(a-m)*(f135(m)-a));
}
void test135(const std::array<I,4>&box){
 Geo g=geom(box);supports(g);auto [T,B,c,d,r,s,P,Q,R,Z,lP,lZ]=g;
 I sn=clip(unitpos(cross(r,s)),I::raw(0,I::rat(13,50).h)),cs=unitpos(dot(r,s));
 cs=clip(cs,rt(1-sq(sn)));sn=clip(sn,rt(1-sq(cs)));
 Far135 f=far135(T,r,s,P,lP*sn,lP*cs);Peak reflected=peak(B.q,B.p);
 V sr=rot(d,conj(s)),rr=rot(d,conj(r)),Zr=rot(d,conj(Z));Far135 k=far135(reflected,sr,rr,Zr,lZ*sn,lZ*cs);
 V X=rot(d,conj(k.Y)),Y=f.Y,D=Y-X,A2=rot(d,conj(k.A)),G2=rot(d,conj(k.G));
 // Unnormalized L normal -perp(D), no division on these necessary tests.
 needpos(-dot(c,D));needpos(dot(T.b,D));needpos(-dot(A2,D));needpos(dot(f.A,D));
 std::array<V,11> verts={P,Q,R,Z,T.N,T.F,rot(c,B.N),rot(c,B.F),V{0,0},X,Y};
 for(V v:verts){needge(cross(D,v-X));needge(dot(f.A,Y-v));needge(dot(f.G,P-v));needge(dot(A2,X-v));needge(dot(G2,Z-v));}
 needpos(-D.x);I w=clip(-D.x,I::raw(0,LIM))/pos(D.y);
 // Intersect with known angular wedge, then normalize through a single ratio.
 if(c.x.l>0)w=clip(w,I::raw((c.y/c.x).l,LIM));
 if(T.b.x.l>0)w=clip(w,I::raw(0,(T.b.y/T.b.x).h));
 if(A2.x.l>0)w=clip(w,I::raw((A2.y/A2.x).l,LIM));
 if(f.A.x.l>0)w=clip(w,I::raw(0,(f.A.y/f.A.x).h));
 w=clip(w,I::raw(0,LIM));I nrm=rt(1+sq(w));V L={1/nrm,w/nrm};
 I HP=clip(dot(L,X-P),dot(L,Y-P)),HZ=clip(dot(L,X-Z),dot(L,Y-Z));
 I gap=pos(dot(perp(L),Z-P)),Bdiff=clip(sq(dot(L,Z-P)),sq(HP-HZ));
 I C=clip(sq(lP)+sq(lZ)+2*lP*lZ*cs,sq(Z.x-P.x)+sq(Z.y-P.y));
 gap=clip(gap,rt(C-Bdiff));I a=1-gap;
 singleton135(HP,HZ,a,C,Bdiff);
}
struct Box135{std::array<I,4>x;int depth;};
#ifndef HEPTAGON_CENTRAL135_NO_MAIN
int main(int argc,char**argv){
 int shards=argc>1?std::atoi(argv[1]):16,shard=argc>2?std::atoi(argv[2]):0;ll maxvisit=argc>3?std::atoll(argv[3]):0;assert(shards>0&&shard>=0&&shard<shards);
 ll max=I::rat(3,5).h;I all=I::raw(0,max),a=I::raw(ll(W(max)*shard/shards),ll(W(max)*(shard+1)/shards));std::vector<Box135>stack={{{a,all,all,all},0}};std::map<std::string,ll>count;ll visited=0;int maxdepth=0;
 while(!stack.empty()){
  Box135 b=stack.back();stack.pop_back();visited++;maxdepth=std::max(maxdepth,b.depth);
  try{test135(b.x);}catch(Reject e){count[e.reason]++;continue;}catch(Split){}
  if(b.depth>=100){std::cerr<<"UNRESOLVED depth "<<b.depth;for(auto x:b.x)std::cerr<<" ["<<x.l<<","<<x.h<<"]";std::cerr<<"\n";return 2;}
  int k=0;for(int i=1;i<4;i++)if(b.x[i].width()>b.x[k].width())k=i;I v=b.x[k];ll m=(v.l+v.h)/2;if(m<=v.l||m>=v.h)return 3;Box135 l=b,h=b;l.depth++;h.depth++;l.x[k]=I::raw(v.l,m);h.x[k]=I::raw(m,v.h);stack.push_back(l);stack.push_back(h);count["split"]++;
  if(maxvisit&&visited>=maxvisit){std::cerr<<"INCOMPLETE visited "<<visited<<" stack "<<stack.size()<<" maxdepth "<<maxdepth<<"\n";return 4;}
 }
 std::cout<<"CERTIFIED all-singletons shard "<<shard<<"/"<<shards<<" visited "<<visited<<" depth "<<maxdepth<<"\n";for(auto [k,v]:count)std::cout<<k<<" "<<v<<"\n";
}
#endif // HEPTAGON_CENTRAL135_NO_MAIN
