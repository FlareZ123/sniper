// Full-domain bridge for ellipse probability support near the positivity threshold.
// Reuses the exact interval and residual-enclosure primitives of the first proof.
#define main ellipse_large_main
#include "ellipse_obstacle_cert84.cpp"
#undef main

// a is the aspect, q=tan(t/2), p=tan(s/2). Domain [0,1]^2.
static KD nearKernel(I a,I q,I p,bool qa,bool pder,bool ppder){
 I c=1+q*p,d=q-p,e=1-q*p,f=q+p,aa=sq(a),q2=sq(q),pre=aa*(1+q2)/2;
 std::array<I,4> D{sq(c)+aa*sq(d),sq(e)+aa*sq(f),sq(d)+aa*sq(c),sq(f)+aa*sq(e)};
 std::array<I,4> n{f,absI(d),e,c};
 std::array<I,4> dq{},da{},dp{},dpp{},nq{},np{};
 if(qa){dq={2*(c*p+aa*d),2*(-e*p+aa*f),2*(d+aa*c*p),2*(f-aa*e*p)};da={2*a*sq(d),2*a*sq(f),2*a*sq(c),2*a*sq(e)};nq={I(1),signI(d),-p,p};}
 if(pder||ppder){dp={2*(c*q-aa*d),2*(-e*q+aa*f),2*(-d+aa*c*q),2*(f-aa*e*q)};np={I(1),-signI(d),-q,q};if(ppder){I dd=2*(q2+aa),de=2*(1+aa*q2);dpp={dd,dd,de,de};}}
 I v,vq,va,vp,vpp;const I b=I::frac(3,2),b2=I::frac(15,4);
 for(int j=0;j<4;j++){
  int s=(j%2==0?1:-1);I id=inv(D[j]),U=id/root(D[j]);v=v+s*n[j]*U;
  if(qa){vq=vq+s*(nq[j]-b*n[j]*dq[j]*id)*U;va=va-s*b*n[j]*da[j]*id*U;}
  if(pder||ppder){I r=dp[j]*id;if(pder)vp=vp+s*(np[j]-b*n[j]*r)*U;if(ppder)vpp=vpp+s*(-3*np[j]*r-b*n[j]*dpp[j]*id+b2*n[j]*sq(r))*U;}
 }
 return {pre*v,qa?aa*q*v+pre*vq:I(),qa?a*(1+q2)*v+pre*va:I(),pder?pre*vp:I(),ppder?pre*vpp:I()};
}
static VS nearForce(I a,I q){
 I aa=sq(a),q2=sq(q),P=1-q2,Qq=1+q2,A2=1+aa*q2,D2=aa+q2,A=root(A2),D=root(D2);
 I X=1+(2*aa-1)*q2,Y=q*(q2+2*aa-1),C=2*A*D,den=C*(X*D+Y*A),N=aa*P*sq(Qq),v=N/den;
 I Aq=aa*q/A,Dq=q/D,Aa=a*q2/A,Da=a/D;
 I denq=den*(aa*q/A2+q/D2)+C*(2*(2*aa-1)*q*D+X*Dq+(3*q2+2*aa-1)*A+Y*Aq);
 I dena=den*(a*q2/A2+a/D2)+C*(4*a*q2*D+X*Da+4*a*q*A+Y*Aa);
 I Nq=aa*(-2*q*sq(Qq)+4*q*P*Qq),Na=2*a*P*sq(Qq);
 I vq=(Nq-v*denq)/den,va=(Na-v*dena)/den;
 I SR=root(sq(P)+4*aa*q2),S=SR/Qq,Sq=((-2*q*P+4*aa*q)/SR-2*q*S)/Qq,Sa=4*a*q2/SR/Qq;
 return {v,vq,va,S,Sq,Sa};
}
static double nearKd(double a,double q,double p){
 double aa=a*a,c=1+q*p,d=q-p,e=1-q*p,f=q+p;auto u=[](double x){return 1/(x*std::sqrt(x));};
 return aa*(1+q*q)/2*(f*u(c*c+aa*d*d)-std::abs(d)*u(e*e+aa*f*f)+e*u(d*d+aa*c*c)-c*u(f*f+aa*e*e));
}
static std::pair<double,double> nearVd(double a,double q){double aa=a*a,A=std::sqrt(1+aa*q*q),D=std::sqrt(aa+q*q),P=1-q*q,Qq=1+q*q,X=1+(2*aa-1)*q*q,Y=q*(q*q+2*aa-1);return {aa*P*Qq*Qq/(2*A*D*(X*D+Y*A)),std::sqrt(P*P+4*aa*q*q)/Qq};}
static std::vector<I> nearProposal(double a,int N){
 double h=1.0/N;std::vector<double>K(size_t(N+1)*N),v(N+1),s(N+1),f(N+1),g(N+1),W(N+1);
 for(int i=0;i<=N;i++){auto r=nearVd(a,i*h);v[i]=r.first;s[i]=r.second;for(int j=0;j<N;j++)K[size_t(i)*N+j]=h*nearKd(a,i*h,(j+.5)*h);}
 for(int it=0;it<300;it++){double err=0;for(int i=0;i<=N;i++){double sum=0;for(int j=0;j<N;j++)sum+=K[size_t(i)*N+j]*(f[j]+f[j+1])*.5;W[i]=(v[i]-sum)/s[i];g[i]=std::max(0.0,W[i]);err=std::max(err,std::abs(g[i]-f[i]));}f.swap(g);if(err<1e-14)break;}
 std::vector<I> res(N+1);for(int i=0;i<=N;i++){if(!std::isfinite(W[i])||std::abs(W[i])>2)throw Bad("bad candidate");i64 n=(i64)std::llround(W[i]*double(i64(1)<<32));res[i]=I::raw(n*(Q/(i64(1)<<32)));}return res;
}
static I nearCentered(I a,I q,I p0,I p1,I f0,I f1){
 I h=p1-p0,pc=(p0+p1)/2;Mom m=moment(f0,f1,h);if(m.m0.hi==0)return I();
 auto v=nearKernel(a,q,pc,false,true,false);auto r=nearKernel(a,q,hull(p0,p1),false,false,true);
 return v.v*m.m0+v.w*m.m1+symmetric(absI(r.ww)*sq(h)*m.m0/8);
}
struct NearResult {bool pass;int N,neg,dec,fail;I rho,E,maxR,maxHz;std::vector<I> mass;};
static NearResult nearInner(I A0,I A1,int N){
 I A=hull(A0,A1),Ac=(A0+A1)/2,dA=A1-A0,h=I::frac(1,N),hh=h/2;
 auto f0=nearProposal(A0.mid(),N),f1=nearProposal(A1.mid(),N);
 std::vector<I> fc(N+1),qn(N+1),sl(N+1);std::vector<CellMom> moms(N);
 for(int i=0;i<=N;i++){fc[i]=(f0[i]+f1[i])/2;qn[i]=h*i;sl[i]=(f1[i]-f0[i])/dA;}
 for(int j=0;j<N;j++)moms[j]=ranged_mom(f0[j],f0[j+1],f1[j],f1[j+1],h,dA);
 std::vector<Row> rows(N);std::vector<I>mat(size_t(N)*N),dermat(size_t(N)*N);I maxR,rho;
 for(int i=0;i<N;i++){
  I X=hull(qn[i],qn[i+1]),Xc=(qn[i]+qn[i+1])/2,ellc=(fc[i]+fc[i+1])/2;
  auto vc=nearForce(Ac,Xc);I center;
  for(int j=0;j<N;j++){
   if(j==i){I m=(fc[j]+fc[j+1])/2;center=center+nearCentered(Ac,Xc,qn[j],Xc,fc[j],m)+nearCentered(Ac,Xc,Xc,qn[j+1],m,fc[j+1]);}
   else center=center+nearCentered(Ac,Xc,qn[j],qn[j+1],fc[j],fc[j+1]);
  }
  I Rc=(vc.v-center)/vc.S-ellc;
  auto vs=nearForce(A,X);I sum,sqsum,sa,rsum,absq;
  for(int j=0;j<N;j++){
   auto k=nearKernel(A,X,hull(qn[j],qn[j+1]),true,false,false);k.v=pos(k.v);
   rsum=rsum+k.v*h;absq=absq+absI(k.z)*h;mat[size_t(i)*N+j]=k.v*h/vs.S;dermat[size_t(i)*N+j]=k.z*h;
   if(moms[j].mass.hi||moms[j].dp.hi||moms[j].dn.hi){sum=sum+k.v*moms[j].mass;sqsum=sqsum+k.z*moms[j].mass;sa=sa+k.l*moms[j].mass+k.v*moms[j].dp-k.v*moms[j].dn;}
  }
  I W=(vs.v-sum)/vs.S,Hq=vs.vz-sqsum,Wq=(Hq-vs.Sz*W)/vs.S,Wa=(vs.vl-sa-vs.Sl*W)/vs.S;
  I ellq=hull((f0[i+1]-f0[i])/h,(f1[i+1]-f1[i])/h),ella=hull(sl[i],sl[i+1]);
  I R=Rc+symmetric(hh*absI(Wq-ellq)+dA/2*absI(Wa-ella));I r=rsum/vs.S;rho=maxI(rho,r);maxR=maxI(maxR,absI(R));
  rows[i]={X,hull(hull(f0[i],f0[i+1]),hull(f1[i],f1[i+1])),Hq,absq,R,r};
 }
 NearResult out{false,N,0,0,0,rho,I(),maxR,I(-1000),{}};
 if(rho.hi>=Q){std::cout<<"rho fail "<<rho.upper()<<"\n";return out;}
 I E=I::raw((exacthi(maxR)/(1-exacthi(rho))).hi);out.E=E;
 std::vector<I> err(N,symmetric(E)),ferr(N),next(N);
 for(int it=0;it<32;it++){
  for(int j=0;j<N;j++)ferr[j]=diffpos(rows[j].ell,err[j]);bool changed=false;
  for(int i=0;i<N;i++){I sum;for(int j=0;j<N;j++)if(ferr[j].lo||ferr[j].hi)sum=sum+mat[size_t(i)*N+j]*ferr[j];I e=rows[i].R-sum;next[i]=I(std::max(e.lo,err[i].lo),std::min(e.hi,err[i].hi));changed|=next[i].lo!=err[i].lo||next[i].hi!=err[i].hi;}
  err.swap(next);if(!changed)break;
 }
 for(int j=0;j<N;j++)ferr[j]=diffpos(rows[j].ell,err[j]);
 // q<=3/4: H<0 or H_q<0. No condition on the vanishing margin near q=1.
 for(int i=0;i<3*N/4;i++){
  auto r=rows[i];I Hq=r.Hz;for(int j=0;j<N;j++)if(ferr[j].lo||ferr[j].hi)Hq=Hq-dermat[size_t(i)*N+j]*ferr[j];
  if((r.ell+err[i]).hi<0)out.neg++;
  else if(Hq.hi<0){out.dec++;out.maxHz=maxI(out.maxHz,exacthi(Hq));}
  else {out.fail++;if(out.fail<=3)std::cout<<"shape fail q="<<r.zbox.mid()<<" ell="<<r.ell.upper()<<" Hq="<<Hq.upper()<<"\n";}
 }
 out.pass=out.fail==0;out.mass.resize(N);
 for(int j=0;j<N;j++){
  I m0=moment(minnod(f0[j],f1[j])+exactlo(err[j]),minnod(f0[j+1],f1[j+1])+exactlo(err[j]),h).m0;
  I m1=moment(maxnod(f0[j],f1[j])+exacthi(err[j]),maxnod(f0[j+1],f1[j+1])+exacthi(err[j]),h).m0;
  out.mass[j]=I(std::max(i64(0),m0.lo),m1.hi);
 }
 std::cout<<"inner ["<<A0.mid()<<","<<A1.mid()<<"] N="<<N<<" rho="<<rho.upper()<<" R="<<maxR.upper()<<" E="<<E.upper()<<" neg="<<out.neg<<" dec="<<out.dec<<" fail="<<out.fail<<" max active Hq="<<out.maxHz.upper()<<"\n";
 return out;
}

// Derivatives through order three of n(x) D(x)^(-b), D quadratic.
using Four=std::array<I,4>;
struct Quad {I v,d1,d2;};
static Four fractional(Four n,Quad d,I b){
 I r=d.d1/d.v,t=d.d2/d.v,U=inv(root(d.v));if(b.lo==I::frac(3,2).lo&&b.hi==b.lo)U=U/d.v;
 I u1=-b*r*U,u2=(b*(b+1)*sq(r)-b*t)*U,u3=(-b*(b+1)*(b+2)*r*sq(r)+3*b*(b+1)*r*t)*U;
 return {n[0]*U,n[1]*U+n[0]*u1,n[2]*U+2*n[1]*u1+n[0]*u2,n[3]*U+3*n[2]*u1+3*n[1]*u2+n[0]*u3};
}
static Four sub(Four a,Four b){Four c;for(int k=0;k<4;k++)c[k]=a[k]-b[k];return c;}
static Four add(Four a,Four b){Four c;for(int k=0;k<4;k++)c[k]=a[k]+b[k];return c;}
static I product3(Four a,Four b){return a[0]*b[3]+3*a[1]*b[2]+3*a[2]*b[1]+a[3]*b[0];}
// x=tan((L-t)/2), and Jhat(x,p)=sqrt(1+x^2) times the analytic
// continuation of J_a(q,p) from q>=p (replace |q-p| by q-p everywhere).
static I jhat3(I a,I x,I p){
 I aa=sq(a),P=1+p,Qp=1-p,C=P+Qp*x,D=Qp-P*x,E=Qp+P*x,F=P-Qp*x;
 I c1=Qp,d1=-P,e1=P,f1=-Qp;
 auto dd=[&](I A,I B,I A1,I B1)->Quad{return {sq(A)+aa*sq(B),2*(A*A1+aa*B*B1),2*(sq(A1)+aa*sq(B1))};};
 const I b=I::frac(3,2);
 Four g=sub(add(fractional({F,f1,I(),I()},dd(C,D,c1,d1),b),fractional({E,e1,I(),I()},dd(D,C,d1,c1),b)),add(fractional({D,d1,I(),I()},dd(E,F,e1,f1),b),fractional({C,c1,I(),I()},dd(F,E,f1,e1),b)));
 I r=root(1+sq(x));Four pref{aa*r*(1+sq(x)),3*aa*x*r,3*aa*(1+2*sq(x))/r,3*aa*x*(3+2*sq(x))/(r*(1+sq(x)))};
 return product3(pref,g);
}
static I vhat3(I a,I x){
 I aa=sq(a),A=1+x,B=1-x,k=2*aa-1,b=I::frac(1,2);
 auto term=[&](I A,I B,int s){I X=sq(A)+k*sq(B),X1=2*s*(A-k*B),X2=2*(1+k);Four n{A*X,s*X+A*X1,2*s*X1+A*X2,3*s*X2};Quad d{sq(A)+aa*sq(B),2*s*(A-aa*B),2*(1+aa)};return fractional(n,d,b);};
 Four g=sub(term(A,B,1),term(B,A,-1)),pref=fractional({I(1),I(),I(),I()},{1+sq(x),2*x,I(2)},b);
 return product3(pref,g)/4;
}
static bool nearBoundary(I A0,I A1,const NearResult& res,int NX){
 I A=hull(A0,A1),h=I::frac(1,res.N),worst=I(1000);
 for(int i=0;i<NX;i++){
  I X=hull(I::frac(i,7*NX),I::frac(i+1,7*NX)),sum;
  for(int j=0;j<res.N;j++)if(res.mass[j].hi>0)sum=sum+jhat3(A,X,hull(h*j,h*(j+1)))*res.mass[j];
  I H3=vhat3(A,X)-sum;worst=minI(worst,exactlo(H3));
  if(H3.lo<=0){std::cout<<"boundary fail x="<<X.lower()<<","<<X.upper()<<" H3="<<H3.lower()<<","<<H3.upper()<<"\n";return false;}
 }
 std::cout<<"boundary pass NX="<<NX<<" min Hhat3="<<worst.lower()<<"\n";return true;
}
int main(int argc,char** argv){
 try{int N=argc>1?std::atoi(argv[1]):512,idx=argc>2?std::atoi(argv[2]):2560,D=argc>3?std::atoi(argv[3]):1024,NX=argc>4?std::atoi(argv[4]):64;
 I A0=I::frac(idx,D),A1=I::frac(idx+1,D);if(A0.lo!=A0.hi||A1.lo!=A1.hi||Q%N||N%4)throw Bad("need dyadic grid");
 auto t=std::chrono::steady_clock::now();auto r=nearInner(A0,A1,N);if(!r.pass)return 2;bool ok=nearBoundary(A0,A1,r,NX);std::cout<<"seconds "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count()<<"\n";return ok?0:4;
 }catch(const std::exception&e){std::cerr<<"error: "<<e.what()<<"\n";return 3;}
}
