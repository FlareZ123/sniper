// Local collision disks and full leading-root continuation for Sokal RR.
// Depends on exact rr_fast.cpp (published as rr_jet_geometry136.cpp).
#define main prior_geometry_main
#include "rr_jet_geometry136.cpp"
#undef main
#include <tuple>
namespace Local {
int J=20; I R=I::rat(47,100),Umax=I::rat(3),eps=I::rat(1,100000000000LL);
I masslo=I::rat(415,1000),masshi=I::rat(425,1000),massim=I::rat(1,5);
I lipmin=I::rat(1,100); // require strictly positive upper-lip imaginary part
int Qlo=550,Qhi=600; // q*1000
uint64_t patchtests=0,patchaccept=0,radcalls=0,angcalls=0,pairtests=0,pairaccept=0,slabs=0;
N lipRe=numeric_limits<N>::max(),lipIm=numeric_limits<N>::max(),massIm=numeric_limits<N>::max(),massRe=numeric_limits<N>::max(),massNorm=0,rootNorm=0;
N pairHmin=numeric_limits<N>::max(),pairHmax=0,criticalLo=numeric_limits<N>::max(),criticalHi=0;
I exact(N n){return I(n,n);} C real(N n){return C(exact(n));}
I isqrt(I a){if(a.l<0)throw Wide{};return I(rootlo(Z(a.l)*S),rootup(Z(a.h)*S));}
// Generic three-variable degree-4 Taylor model; exact coefficients and
// an l1-majorized Euclidean disk remainder. Variable order: z,q,u.
constexpr int K3=6,M3=(K3+1)*(K3+2)*(K3+3)/6;
constexpr auto indexes3(){array<array<int,3>,M3> a{};int n=0;for(int d=0;d<=K3;d++)for(int k=0;k<=d;k++)for(int j=0;j<=d-k;j++)a[n++]={d-j-k,j,k};return a;}
constexpr auto ij3=indexes3();
constexpr int ix3(int i,int j,int k){int d=i+j+k;return d*(d+1)*(d+2)/6+k*(d+1)-k*(k-1)/2+j;}
constexpr auto table3(){array<array<int,M3>,M3> a{};for(int i=0;i<M3;i++)for(int j=0;j<M3;j++){int x=ij3[i][0]+ij3[j][0],y=ij3[i][1]+ij3[j][1],z=ij3[i][2]+ij3[j][2];a[i][j]=(x+y+z<=K3)?ix3(x,y,z):-1;}return a;}
constexpr auto tab3=table3();
struct J3{array<C,M3>a{};N rem=0;J3(){}J3(C c){a[0]=c;}J3(I c):J3(C(c)){}N norm()const{N r=rem;for(auto c:a)r=addu(r,l1(c));return r;}};
J3 operator+(const J3&a,const J3&b){J3 r;r.rem=addu(a.rem,b.rem);for(int i=0;i<M3;i++)r.a[i]=a.a[i]+b.a[i];return r;}
J3 operator-(const J3&a){J3 r;r.rem=a.rem;for(int i=0;i<M3;i++)r.a[i]=-a.a[i];return r;}
J3 operator-(const J3&a,const J3&b){return a+-b;}
J3 operator*(const J3&a,const J3&b){J3 r;array<N,M3>na,nb;N pa=0,pb=0;for(int i=0;i<M3;i++){na[i]=l1(a.a[i]);nb[i]=l1(b.a[i]);pa=addu(pa,na[i]);pb=addu(pb,nb[i]);}r.rem=addu(mulup(a.rem,addu(pb,b.rem)),mulup(b.rem,pa));for(int i=0;i<M3;i++)if(na[i])for(int j=0;j<M3;j++)if(nb[j]){int k=tab3[i][j];if(k<0)r.rem=addu(r.rem,mulup(na[i],nb[j]));else r.a[k]=r.a[k]+a.a[i]*b.a[j];}return r;}
J3 operator*(I a,const J3&b){J3 r;r.rem=mulup(mag(a),b.rem);for(int i=0;i<M3;i++)r.a[i]=a*b.a[i];return r;}
J3 inv3(const J3&a){assert(a.a[0].y.l==0&&a.a[0].y.h==0&&a.a[0].x.l>0);I ia=I::rat(1)/a.a[0].x;J3 b=a;b.a[0]=C();b=-ia*b;N bn=b.norm();if(bn>=S)throw Wide{};J3 one(I::rat(1)),p=one,r=one;for(int i=1;i<=K3;i++){p=p*b;r=r+p;}N tail=S;for(int i=0;i<=K3;i++)tail=mulup(tail,bn);r.rem=addu(r.rem,ce(Z(tail)*S,S-bn));return ia*r;}
// q-only factors -t/D_(j+1), not -t^j/D. This keeps powers bounded even
// when the truncation order is large.
map<pair<N,N>,vector<J3>> qc3;
const vector<J3>& qf3(I q0,N qd){auto key=make_pair(q0.l,qd);auto it=qc3.find(key);if(it!=qc3.end())return it->second;J3 q(q0);q.a[ix3(0,1,0)]=C(exact(qd));J3 t=J3(I::rat(1))+q,den=t,qa=q;vector<J3>a(J+1);for(int j=2;j<J;j++){qa=qa*q;den=den+qa;a[j]=-t*inv3(den);}return qc3.emplace(key,move(a)).first->second;}
struct Full3{J3 f,fu;};
Full3 model3(J3 z,J3 u,I q0,N qd,bool deriv){J3 q(q0);q.a[ix3(0,1,0)]=C(exact(qd));J3 tz=z*(J3(I::rat(1))+q),T=u*u,V=I::rat(2)*u,zp(I::rat(1));auto&a=qf3(q0,qd);Full3 f{z-u+T,J3(I::rat(-1))+V};for(int j=2;j<J;j++){zp=zp*tz;J3 A=a[j]*zp;if(deriv){V=A*(T+u*V);f.fu=f.fu+V;}T=A*u*T;f.f=f.f+T;}return f;}
// Bivariate models from previous exact implementation, with bounded powers.
map<pair<N,N>,vector<Jet>> qc2;
const vector<Jet>& qf2(I q0,N qd){auto key=make_pair(q0.l,qd);auto it=qc2.find(key);if(it!=qc2.end())return it->second;Jet q(q0);q.a[ix(0,1)]=C(exact(qd));Jet t=Jet(I::rat(1))+q,den=t,qa=q;vector<Jet>a(J+1);for(int j=2;j<J;j++){qa=qa*q;den=den+qa;a[j]=-t*inverseReal(den);}return qc2.emplace(key,move(a)).first->second;}
JFull model2(C z0,C u0,C A,C B,I q0,N zd,N qd){Jet z(z0),u(u0),q(q0);I zz=exact(zd),qq=exact(qd);z.a[ix(1,0)]=C(zz);u.a[ix(1,0)]=A*zz;u.a[ix(0,1)]=B*qq;q.a[ix(0,1)]=C(qq);Jet tz=z*(Jet(I::rat(1))+q);auto &aq=qf2(q0,qd);Jet T=u*u,V=I::rat(2)*u,W(I::rat(2)),zp(I::rat(1));JFull f{z-u+T,Jet(I::rat(-1))+V,W};for(int j=2;j<J;j++){zp=zp*tz;Jet a=aq[j]*zp;W=a*(I::rat(2)*V+u*W);V=a*(T+u*V);T=a*u*T;f.f=f.f+T;f.fu=f.fu+V;f.fuu=f.fuu+W;}return f;}
N third(I q,C z,C u){I t=I::rat(1)+q,Rz(0,upnorm(z)),U(0,upnorm(u)),den=t+sq(q),qa=sq(q),tz=t*Rz,zp=tz;I T=I::rat(6)*t*tz/den,total=T;for(int j=3;j<J;j++){qa=qa*q;den=den+qa;zp=zp*tz;T=T*I::rat(j+1,j-2)*t*zp*U/den;total=total+T;}return total.h;}
// Fast floating proposals; never used as proof. Exact derivatives evaluated
// by the shared term recurrence at dyadic points.
pair<CD,CD> ap(double q,CD z,CD u){double t=1+q,den=t,qa=q;CD tz=t*z,zp=1,T=u*u,V=2.*u,f=z-u+T,fu=-1.+V;for(int j=2;j<J;j++){qa*=q;den+=qa;zp*=tz;CD a=-t*zp/den;V=a*(T+u*V);T=a*u*T;f+=T;fu+=V;}return {f,fu};}
CD rootguess(I q,C z,CD u){double a=val(q);CD zz=val(z);for(int k=0;k<80;k++){auto[f,d]=ap(a,zz,u);if(abs(d)<1e-15)break;CD step=f/d;if(abs(step)>.25)step*=.25/abs(step);u-=step;if(abs(step)<1e-13)break;if(!isfinite(abs(u))||abs(u)>2*val(Umax))return CD(99,99);}return u;}
// Real critical point proposal by two-dimensional Newton. Midpoint q is exact
// dyadic; the final Rouché inequalities, not Newton convergence, certify it.
pair<double,double> critguess(I q,double z,double u){for(int k=0;k<60;k++){auto f=evalfull(point(CD(z,0)),point(CD(u,0)),q,J);double a=val(f.fz.x),b=val(f.fu.x),c=val(f.fuz.x),d=val(f.fuu.x),e=val(f.f.x),g=val(f.fu.x);double det=a*d-b*c;if(abs(det)<1e-16)break;double dz=(d*e-b*g)/det,du=(-c*e+a*g)/det;double fac=max({1.,abs(dz)/.02,abs(du)/.2});z-=dz/fac;u-=du/fac;if(abs(dz)+abs(du)<1e-12)break;if(!isfinite(z)||!isfinite(u)||z<.2||z>.6||u<.5||u>2*val(Umax))break;}return {z,u};}
struct Pair {I q0,a,b,aq,bq,A,Cz,k;N h=0,r=0,delta=0;I ac(I q)const{return a+aq*(q-q0);}I bc(I q)const{return b+bq*(q-q0);}};
N pairerror(I q,const Pair&p,N r){I qd=exact(mag(q-p.q0)),hh=exact(p.h),rr=exact(r);J3 z(p.a),u(p.b);z.a[ix3(1,0,0)]=C(hh);z.a[ix3(0,1,0)]=C(p.aq*qd);u.a[ix3(0,1,0)]=C(p.bq*qd);u.a[ix3(0,0,1)]=C(rr);auto o=model3(z,u,p.q0,qd.l,false).f;o.a[ix3(1,0,0)]=o.a[ix3(1,0,0)]-C(p.Cz*hh);o.a[ix3(0,0,2)]=o.a[ix3(0,0,2)]-C(p.A*sq(rr));return addu(o.norm(),eps.h);}
// Prove quadratic comparison uniformly in the whole q slab. Both the big
// pair contour and the two small root circles on the z-boundary are checked.
bool paircert(I q,Pair&p,double zg,double ug){try{I q0=mid(q);auto [z,u]=critguess(q0,zg,ug);if(z<.2||z>.6||u<.5||u>val(Umax))return false;I a=point(CD(z,0)).x,b=point(CD(u,0)).x;auto m=evalfull(C(a),C(b),q0,J);double fz=val(m.fz.x),fuu=val(m.fuu.x);if(fz<=0||fuu<=0)return false;I A=point(CD(fuu/2,0)).x,Cz=point(CD(fz,0)).x;if(A.l<=0||Cz.l<=0)return false;double aq=-val(m.fq.x)/fz,bq=-(val(m.fuq.x)+val(m.fuz.x)*aq)/fuu;p={q0,a,b,point(CD(aq,0)).x,point(CD(bq,0)).x,A,Cz,I(),0,0,0};
 for(N h=S/128;h>=S/(1<<19);h/=2){pairtests++;p.h=h;p.k=isqrt(Cz*exact(h)/A);if(p.k.l<=0)continue;p.r=checked(2*Z(p.k.h));p.delta=p.k.l/3;
  I ac=p.ac(q),bc=p.bc(q);if(ac.l<=h||Z(ac.h)+h>=R.l||bc.l<=p.r||Z(bc.h)+p.r>=Umax.l)continue;
  N smallr=addu(p.k.h,p.delta);I smallgap=A*exact(p.delta)*(I(2*p.k.l-p.delta,2*p.k.h-p.delta)); // lower bound on |F0| for small root circles
  if(smallgap.l<=0||pairerror(q,p,smallr)>=smallgap.l)continue;
  I biggap=A*sq(exact(p.r))-Cz*exact(h);if(biggap.l<=0||pairerror(q,p,p.r)>=biggap.l)continue;
  // Also separate the two roots on the concentric half-radius circle.
  // Its discriminant then contains the same unique simple zero.
  Pair p2=p;p2.h=h/2;p2.k=isqrt(Cz*exact(p2.h)/A);p2.delta=p2.k.l/3;
  N sr=addu(p2.k.h,p2.delta);I gap=A*exact(p2.delta)*I(2*p2.k.l-p2.delta,2*p2.k.h-p2.delta);
  if(sr>=p.r||gap.l<=0||pairerror(q,p2,sr)>=gap.l)continue;
  p.k=p2.k;p.delta=p2.delta; // anchor radius is h/2; retain full h and r
  pairaccept++;pairHmin=min(pairHmin,h);pairHmax=max(pairHmax,h);criticalLo=min(criticalLo,ac.l-h/2);criticalHi=max(criticalHi,ac.h+h/2);return true;
 }
 return false;}catch(Wide&){return false;}}
// Correlated relative-coordinate Taylor models. w=z-a(q) is the independent
// complex variable, so q-slabs need not shrink as the critical point moves.
array<Jet,5> relmodel(C w0,C u0,C A,C B,I q0,N wd,N qd,const Pair&p){Jet z(C(p.ac(q0))+w0),u(u0),q(q0);I ww=exact(wd),qq=exact(qd);z.a[ix(1,0)]=C(ww);z.a[ix(0,1)]=C(p.aq*qq);u.a[ix(1,0)]=A*ww;u.a[ix(0,1)]=B*qq;q.a[ix(0,1)]=C(qq);Jet tz=z*(Jet(I::rat(1))+q),zp(I::rat(1));auto &aq=qf2(q0,qd);array<Jet,5>T{},F{};T[0]=u*u;T[1]=I::rat(2)*u;T[2]=Jet(I::rat(1));F=T;F[0]=F[0]+z-u;F[1]=F[1]-Jet(I::rat(1));for(int j=2;j<J;j++){zp=zp*tz;Jet a=aq[j]*zp;for(int k=min(j+1,4);k>=1;k--){T[k]=a*(u*T[k]+T[k-1]);F[k]=F[k]+T[k];}T[0]=a*u*T[0];F[0]=F[0]+T[0];}return F;}
// Absolute normalized fifth derivative majorant: sum binom(j,5) |T_j/u^5|.
N major5(I q,C z,C u){I t=I::rat(1)+q,Rz(0,upnorm(z)),U(0,upnorm(u)),den=t,qa=q,tz=t*Rz,zp(I::rat(1)),T(I::rat(1));for(int j=2;j<5;j++){qa=qa*q;den=den+qa;zp=zp*tz;T=T*t*zp/den;}I total=T;for(int j=5;j<J;j++){qa=qa*q;den=den+qa;zp=zp*tz;T=T*I::rat(j+1,j-4)*t*zp*U/den;total=total+T;}return total.h;}
// Same Patch structure as before, but z0 and pred arguments are relative w.
bool make(I q,C w,const Pair&pair,CD old,Patch &p,bool lip=false,bool mass=false){try{patchtests++;if(patchtests%100000==0)cerr<<"patch tests="<<patchtests<<" accepted="<<patchaccept<<" q="<<val(q)<<" w="<<val(w)<<endl;I q0=mid(q);C w0=mid(w),z0=C(pair.ac(q0))+w0,z=C(pair.ac(q))+w;CD g=rootguess(q,z0,old);if(abs(g)>=val(Umax))return false;C u=point(g);auto m=evalfull(z0,u,q0,J);C a=mid(m.fu);N am=lonorm(a);if(am<S/100000000)return false;C A=point(-val(m.fz)/val(a)),B=point(-val(m.fq+pair.aq*m.fz)/val(a));if(upnorm(A)>1000*S||upnorm(B)>1000*S)return false;
 C dw=w-w0;I dq=q-q0;N wd=upnorm(dw),qd=mag(dq);C pred=u+A*dw+B*dq;if(upnorm(pred)>Umax.l)return false;
 auto o=relmodel(w0,u,A,B,q0,wd,qd,pair);N res=addu(o[0].norm(),eps.h),diff0=(o[1]-Jet(a)).norm();array<N,5> nn{};for(int k=2;k<=4;k++)nn[k]=o[k].norm();N d=max<N>(S>>29,ce(Z(3)*res*S,2*am));if(d>S/4)return false;
 for(int k=0;k<4&&d<=S/4;k++,d=ce(Z(3)*d,2)){C outer=expand(pred,3*d);if(upnorm(outer)>Umax.l)continue;if(lip&&(pred.x.l<=S+d||pred.y.l<=lipmin.h+d))continue;if(mass&&pred.y.l<=massim.h+d)continue;
  N eta=3*d,etapow=eta,diff=addu(diff0,eps.h);for(int j=2;j<=4;j++){diff=addu(diff,checked(Z(j)*mulup(nn[j],etapow)));etapow=mulup(etapow,eta);}diff=addu(diff,checked(5*Z(mulup(major5(q,z,outer),etapow))));
  if(diff<am&&Z(res)*S<Z(d)*(am-diff)){p={u,w0,A,B,q0,d};patchaccept++;N norm=addu(upnorm(pred),d);rootNorm=max(rootNorm,norm);if(lip){lipRe=min(lipRe,pred.x.l-d);lipIm=min(lipIm,pred.y.l-d);}if(mass){massRe=min(massRe,pred.x.l-d);massIm=min(massIm,pred.y.l-d);massNorm=max(massNorm,norm);}return true;}
 }
 return false;}catch(Wide&){return false;}}
// Cover a straight path in relative coordinates, with arbitrary q-dependent
// endpoints given by a continuous affine map of lambda in [0,1].
template<class Path>bool chain(I q,const Pair&p,Path path,N lo,N hi,Patch in,Patch&out,int depth,bool lip=false){C w=path(I(lo,hi)),edge=path(exact(lo));bool mass=lip&&(C(p.ac(q))+w).x.h>=masslo.l&&(C(p.ac(q))+w).x.l<=masshi.h;Patch a;if(make(q,w,p,in.c(q,mid(w)),a,lip,mass)&&glue(in,a,q,edge)){out=a;return true;}if(depth>=22||hi-lo<2)return false;N m=lo+(hi-lo)/2;Patch tmp;if(!chain(q,p,path,lo,m,in,tmp,depth+1,lip))return false;return chain(q,p,path,m,hi,tmp,out,depth+1,lip);}
// Three vertical regions of the upper half-disk. The middle base is the top
// of the local square, inside the certified collision disk. xrel is measured
// from a(q), v is a closed horizontal parameter, lambda a closed vertical one.
I xrel(I q,const Pair&p,int region,I v){I h=exact(p.h/2),ac=p.ac(q);if(region==0)return -h-v*(R+ac-h);if(region==1)return -h+I::rat(2)*h*v;return h+v*(R-ac-h);}
C basebox(I q,const Pair&p,int region,I v){return C(xrel(q,p,region,v),region==1?exact(p.h/2):I());}
C vbox(I q,const Pair&p,int region,I v,I lambda){I x=xrel(q,p,region,v),ac=p.ac(q),absx;
 // Exact monotone formulas in v and ac; avoid dependency blowup at edges.
 I h=exact(p.h/2);if(region==0){auto f=[&](N a,N b){I aa=exact(a),vv=exact(b);return (exact(S)-vv)*(aa-h)-vv*R;};absx=I(f(ac.l,v.h).l,f(ac.h,v.l).h);}else if(region==2){auto f=[&](N a,N b){I aa=exact(a),vv=exact(b);return (exact(S)-vv)*(aa+h)+vv*R;};absx=I(f(ac.l,v.l).l,f(ac.h,v.h).h);}else absx=ac+x;
 absx=I(max(absx.l,-R.h),min(absx.h,R.h));I rad=sq(R)-sq(absx);rad.l=max(rad.l,N(0));I ymax=isqrt(rad),y0=region==1?h:I();ymax.l=max(ymax.l,y0.l);return C(x,y0+lambda*(ymax-y0));}
bool vertical(I q,const Pair&p,int region,I v,N lo,N hi,Patch in,Patch&out,int depth){radcalls++;bool lip=region==2&&lo==0;C w=vbox(q,p,region,v,I(lo,hi)),edge=lo==0?basebox(q,p,region,v):vbox(q,p,region,v,exact(lo));I x=(C(p.ac(q))+w).x;bool mass=lip&&x.h>=masslo.l&&x.l<=masshi.h;Patch a;if(make(q,w,p,in.c(q,mid(w)),a,lip,mass)&&glue(in,a,q,edge)){out=a;return true;}if(depth>=18||hi-lo<2)return false;N m=lo+(hi-lo)/2;Patch tmp;if(!vertical(q,p,region,v,lo,m,in,tmp,depth+1))return false;return vertical(q,p,region,v,m,hi,tmp,out,depth+1);}
bool strip(I q,const Pair&p,int region,N lo,N hi,Patch in,Patch&out,int depth){angcalls++;I v(lo,hi);C w=basebox(q,p,region,v),edge=basebox(q,p,region,exact(lo));I x=(C(p.ac(q))+w).x;bool lip=region==2,mass=lip&&x.h>=masslo.l&&x.l<=masshi.h;Patch a,last;if(make(q,w,p,in.c(q,mid(w)),a,lip,mass)&&glue(in,a,q,edge)&&vertical(q,p,region,v,0,S,a,last,0)){out=a;return true;}if(depth>=20||hi-lo<2)return false;N m=lo+(hi-lo)/2;Patch tmp;if(!strip(q,p,region,lo,m,in,tmp,depth+1))return false;return strip(q,p,region,m,hi,tmp,out,depth+1);}
// Local anchors on the square, then cover left, middle and right regions.
bool slab(I q,double zg,double ug,Pair &p){if(!paircert(q,p,zg,ug))return false;I h=exact(p.h/2);C w(-h);Patch a;CD g(val(p.bc(q)-p.k),0);if(!make(q,w,p,g,a))return false;C center(p.bc(q)-p.k);if(Z(upnorm(a.pred(q,w)-center))+a.d>=p.delta)return false;
 Patch zero;if(!chain(q,p,[&](I l){return C(-h-l*(p.ac(q)-h));},0,S,a,zero,0))return false;if(Z(upnorm(zero.pred(q,C(-p.ac(q)))))+zero.d>=S/2)return false;
 Patch topL,topR,right;
 if(!chain(q,p,[&](I l){return C(-h,l*h);},0,S,a,topL,0))return false;
 if(!chain(q,p,[&](I l){return C(-h+I::rat(2)*h*l,h);},0,S,topL,topR,0))return false;
 if(!chain(q,p,[&](I l){return C(h,(exact(S)-l)*h);},0,S,topR,right,0))return false;
 // At the right anchor, match the upper rather than lower lip.
 if(right.pred(q,C(h)).y.l-right.d<=lipmin.h)return false;
 array<Patch,3> anchors={a,topL,right};for(int region=0;region<3;region++){Patch in=anchors[region];for(int k=0;k<8;k++){Patch out;if(!strip(q,p,region,k*S/8,(k+1)*S/8,in,out,0))return false;in=out;}}
 return true;}
void cover(I q,int depth,double &zg,double &ug){Pair p;if(slab(q,zg,ug,p)){slabs++;zg=val(p.a);ug=val(p.b);cout<<"PASS q="<<double(q.l)/S<<","<<double(q.h)/S<<" crit="<<zg<<","<<ug<<" h="<<double(p.h)/S<<" pairs="<<pairtests<<" patches="<<patchtests<<" accepted="<<patchaccept<<endl;return;}if(depth>=18||q.w()<2){cerr<<"UNRESOLVED local q="<<double(q.l)/S<<","<<double(q.h)/S<<" depth="<<depth<<endl;abort();}N m=q.l+q.w()/2;cover(I(q.l,m),depth+1,zg,ug);cover(I(m,q.h),depth+1,zg,ug);}
void configure(int group){if(group==0){Qlo=550;Qhi=600;J=20;R=I::rat(47,100);Umax=I::rat(3);masslo=I::rat(415,1000);masshi=I::rat(425,1000);}else if(group==1){Qlo=600;Qhi=650;J=23;R=I::rat(48,100);Umax=I::rat(7,2);masslo=I::rat(425,1000);masshi=I::rat(435,1000);}else if(group==2){Qlo=650;Qhi=700;J=26;R=I::rat(49,100);Umax=I::rat(21,5);masslo=I::rat(436,1000);masshi=I::rat(446,1000);}else if(group==3){Qlo=700;Qhi=750;J=29;R=I::rat(49,100);Umax=I::rat(5);masslo=I::rat(447,1000);masshi=I::rat(457,1000);}else abort();}
int run(int argc,char**argv){int group=argc>1?stoi(argv[1]):0;configure(group);int lo=argc>2?stoi(argv[2]):Qlo,hi=argc>3?stoi(argv[3]):Qhi;assert(Qlo<=lo&&lo<hi&&hi<=Qhi);double z=.3996023962,u=1.4318348337; // follow critical proposals to the requested starting q
 for(int k=550;k<=lo;k++){auto p=critguess(mid(I::rat(k,1000)),z,u);z=p.first;u=p.second;}
 for(int k=lo;k<hi;k+=5){I x=I::rat(k,1000),y=I::rat(min(k+5,hi),1000);cover(I(x.l,y.h),0,z,u);}
 assert(criticalHi<masslo.l&&rootNorm<=Umax.l&&lipRe>S&&lipIm>lipmin.h&&massIm>massim.h&&massRe>S&&massNorm<=Umax.l);cout<<"EXACT extrema numerator / "<<S<<": critical "<<criticalLo<<","<<criticalHi<<" h "<<pairHmin<<","<<pairHmax<<" norm "<<rootNorm<<" lipRe "<<lipRe<<" lipIm "<<lipIm<<" massRe "<<massRe<<" massIm "<<massIm<<" massNorm "<<massNorm<<endl;cout<<"ALL PASS local group="<<group<<" slabs="<<slabs<<" pairtests="<<pairtests<<" pairaccept="<<pairaccept<<" patchtests="<<patchtests<<" patchaccept="<<patchaccept<<" angles="<<angcalls<<" radials="<<radcalls<<endl;return 0;}
}
int main(int argc,char**argv){return Local::run(argc,argv);}
