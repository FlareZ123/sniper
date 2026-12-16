#define main angular_ratio_main
#include "ellipse_ratio23.cpp"
#include <numeric>
#undef main

// Scaled coordinate z=a tan(t/2), e=a^-2, 0<=z,w<=B.
static double B=17./8;
template<class U>U scaled_vinv(U e,U z){
 U z2=sq(z),A=rt(1+z2),D=rt(1+sq(e)*z2),X=1+(2-e)*z2,Y=z*(2-e+sq(e)*z2);
 return A*D*(X*D+Y*A)/((1-e*z2)*(1+e*z2));
}
template<class U>U scaled_bnorm(U e,U z,U w){
 U C=1+e*z*w,D=z-w,P=1-e*z*w,Q=z+w;
 U B1=sq(C)+sq(D),B2=sq(P)+sq(Q),B3=sq(C)+sq(e*D),B4=sq(P)+sq(e*Q);
 return cubeinv(B1)+cubeinv(B2)+4*sq(z)*(1-e)*d1root(rt(B1),rt(B2))
  -sq(e)*z*(cubeinv(B3)+cubeinv(B4)+4*(1-e)*d1root(rt(B3),rt(B4)));
}
template<class U>U scaled_raw(U e,U z,U w,int sign){
 U C=1+e*z*w,D=z-w,P=1-e*z*w,Q=z+w;
 U B1=sq(C)+sq(D),B2=sq(P)+sq(Q),B3=sq(C)+sq(e*D),B4=sq(P)+sq(e*Q);
 return scaled_vinv(e,z)*(Q*cubeinv(B1)-double(sign)*D*cubeinv(B2)+e*P*cubeinv(B3)-e*C*cubeinv(B4));
}
template<class U>U scaled_S(U e,U z){U z2=sq(z);return rt(sq(1-e*z2)+4*z2)/(1+e*z2);}
template<class U>U scaled_g(U e,U z){return (1+e*sq(z))/(2*scaled_vinv(e,z)*scaled_S(e,z));}
struct SB{I e,z,w;int mode;};
I shapeval(SB b){
 T<1>E(b.e),Z(b.z,I(1)),W(b.w);auto vi=scaled_vinv(E,Z);
 if(b.mode==2)return -scaled_g(E,Z).c[1];
 if(b.mode==0){I d=(vi*scaled_bnorm(E,Z,W)).c[1];if(b.w.l>0)d=meet(d,scaled_raw(E,Z,W,1).c[1]/b.w);return d;}
 I d=(Z*vi*scaled_bnorm(E,W,Z)).c[1];return meet(d,scaled_raw(E,Z,W,-1).c[1]);
}
long long stested=0,saccepted=0,sexcluded=0;double smargin[3]={INFINITY,INFINITY,INFINITY};int sdepth=0;
void scheck(SB b,int depth=0){
 if((b.mode==0&&b.z.h<b.w.l)||(b.mode==1&&b.z.l>b.w.h)){sexcluded++;return;}
 stested++;if(stested>50000000)throw runtime_error("shape box limit");
 I d(-INFINITY,INFINITY);try{d=shapeval(b);}catch(runtime_error&){}
 if(d.l>0){saccepted++;smargin[b.mode]=min(smargin[b.mode],d.l);sdepth=max(sdepth,depth);return;}
 if(depth>=45){fprintf(stderr,"shape failure mode %d e=[%g,%g] z=[%g,%g] w=[%g,%g] val=[%g,%g]\n",b.mode,b.e.l,b.e.h,b.z.l,b.z.h,b.w.l,b.w.h,d.l,d.h);throw runtime_error("shape depth");}
 double w[3]={wid(b.e)*4,wid(b.z),b.mode==2?0.:wid(b.w)};int k=max_element(w,w+3)-w;SB b2=b;I*x=k==0?&b.e:k==1?&b.z:&b.w;I*y=k==0?&b2.e:k==1?&b2.z:&b2.w;double m=mid(*x);if(m==x->l||m==x->h)throw runtime_error("shape point");x->h=m;y->l=m;scheck(b,depth+1);scheck(b2,depth+1);
}
// Raw scaled kernel J/S, including the actual absolute value, for
// antitone node enclosures. Shape has already been proved separately.
I absI(I x){return {x.l<=0&&x.h>=0?0:min(abs(x.l),abs(x.h)),max(abs(x.l),abs(x.h))};}
I kernel(I e,I z,I w){
 I C=1+e*z*w,D=z-w,P=1-e*z*w,Q=z+w;
 I B1=sq(C)+sq(D),B2=sq(P)+sq(Q),B3=sq(C)+sq(e*D),B4=sq(P)+sq(e*Q);
 I J=(1+e*sq(z))/2*(Q*cubeinv(B1)-absI(D)*cubeinv(B2)+e*P*cubeinv(B3)-e*C*cubeinv(B4));
 I k=J/scaled_S(e,z);return I(max(0.,k.l),max(0.,k.h));
}
// Mean of the signed smooth primitive (L*w+M)/sqrt(A*w^2+2*C*w+D).
// Exact endpoint divided difference, with no division by the small cell width.
I primitive_mean(I L,I M,I A,I C,I R0,I R1,I w0,I w1){
 return L*(1/R0+1/R1)/2-(L*(w0+w1)/2+M)*(A*(w0+w1)+2*C)/(R0*R1*(R0+R1));
}
I kernel_mean(I e,I z,double wl,double wh,int sign){
 I w0(wl),w1(wh),z2=sq(z),X=1+(2-e)*z2,Y=z*(2-e+sq(e)*z2);
 I A=1+sq(e)*z2,C=(e-1)*z,As=sq(e)*(1+z2),Cs=e*(1-e)*z;
 auto R1=[&](I w){return rt(sq(1+e*z*w)+sq(z-w));};
 auto R2=[&](I w){return rt(sq(1-e*z*w)+sq(z+w));};
 auto R3=[&](I w){return rt(sq(1+e*z*w)+sq(e*(z-w)));};
 auto R4=[&](I w){return rt(sq(1-e*z*w)+sq(e*(z+w)));};
 I a=primitive_mean(Y,-X,A,C,R1(w0),R1(w1),w0,w1);
 I b=primitive_mean(-Y,-X,A,-C,R2(w0),R2(w1),w0,w1);
 I c=primitive_mean(e*X,Y,As,Cs,R3(w0),R3(w1),w0,w1);
 I d=primitive_mean(-e*X,Y,As,-Cs,R4(w0),R4(w1),w0,w1);
 I mean=(a+I(sign)*b+c+d)/(2*(1+e*z2)*scaled_S(e,z));
 return meet(kernel(e,z,I(wl,wh)),I(max(0.,mean.l),max(0.,mean.h)));
}
struct NodeBounds{int N;vector<double> lo,hi;double row;};
NodeBounds nodebounds(I e,int N,int steps){
 double h=B/N;vector<I> g(N+1),A((N+1)*N);vector<double> lo(N+1,0),hi(N+1);double row=0;
 for(int i=0;i<=N;i++){
  I z(i*h);g[i]=scaled_g(e,z);hi[i]=g[i].h;I rs(0);
  for(int j=0;j<N;j++){I w(j*h,(j+1)*h);I a=kernel_mean(e,z,w.l,w.h,j<i?1:-1)*h;A[i*N+j]=a;rs=rs+a;}
  row=max(row,rs.h);
 }
 lo[0]=hi[0]=.5;
 // True F is decreasing by the pointwise shape theorem. On each cell
 // lo[j+1]<=F<=hi[j]. Antitonicity and intersection preserve all nodes.
 for(int s=0;s<steps;s++){
  vector<double>L=lo,U=hi;
  for(int i=1;i<=N;i++){
   I sum(0);for(int j=0;j<N;j++)sum=sum+A[i*N+j]*I(lo[j+1],hi[j]);
   I v=g[i]-sum;L[i]=max(lo[i],max(0.,v.l));U[i]=min(hi[i],max(0.,v.h));
   if(L[i]>U[i])throw runtime_error("inconsistent node bounds");
  }
  for(int i=N-1;i>=0;i--)L[i]=max(L[i],L[i+1]);
  for(int i=1;i<=N;i++)U[i]=min(U[i],U[i-1]);
  for(int i=0;i<=N;i++)if(L[i]>U[i])throw runtime_error("inconsistent monotone nodes");
  lo.swap(L);hi.swap(U);
 }
 return {N,lo,hi,row};
}
// Exact negative first and ordinary second divided differences of x^-3/2.
I d1(I x,I y){return d1root(rt(x),rt(y));}
I d2(I x,I y,I z){
 I X=rt(x),Y=rt(y),Z=rt(z);
 return (X+Y+Z)/(x*X*Y*Z*(X+Y)*(Y+Z)*(X+Z))
      +1/(x*y*Y*Z*(Y+Z))+1/(x*y*z*Z);
}
I Cfun(I x,I y,I c0){return cubeinv(x)+cubeinv(y)+4*c0*d1(x,y);}
// A84 exterior normalization, reconstructed independently. The final
// ratio is continuous even at r=0 or theta=1.
I outer_ratio(I r,I th,I w){
 I u=w*r,r2=sq(r),c0=1-th*r2;
 I Am=sq(1-u)+r2*sq(1+th*u),Ap=sq(1+u)+r2*sq(1-th*u);
 I E=sq(1-th*u)+sq(th)*r2*sq(1+u),F=sq(1+th*u)+sq(th)*r2*sq(1-u);
 I dm=u*(2-(1+th)*u)-r2*(1+th+2*th*u);
 I dp=-u*(2+(1+th)*u)-r2*(1+th-2*th*u);
 I EF=Cfun(E,F,c0);
 I cb=(1+th)*EF+dm*(d1(Am,E)+4*c0*d2(Am,E,Ap))+dp*(d1(Ap,F)+4*c0*d2(E,Ap,F));
 if(th.h<1)cb=meet(cb,(Cfun(Am,Ap,c0)-sq(th)*EF)/(1-th));
 I R=rt(1+r2),T=rt(1+sq(th)*r2);
 I Dv=2*R*T*((2+(1-th)*r2)*T+(2-th*(1-th)*r2)*R);
 I L=w*Dv*cb/(2*(1+th));return I(max(0.,L.l),max(0.,L.h));
}
struct Outer {I r,t;};
long long otested=0,oaccepted=0,oprune=0;int odepth=0;double omargin=INFINITY;
bool tighten(Outer&b,I e){
 for(int i=0;i<2;i++){
  I ep=b.t*sq(b.r);if(ep.h<e.l||ep.l>e.h)return false;
  double l=b.r.l,h=b.r.h;
  if(b.t.h>0){I v=I(e.l)/I(b.t.h);v.l=max(0.,v.l);l=max(l,rt(v).l);}
  if(b.t.l>0){I v=I(e.h)/I(b.t.l);v.l=max(0.,v.l);h=min(h,rt(v).h);}
  if(l>h)return false;b.r=I(l,h);
  l=b.t.l;h=b.t.h;
  if(b.r.h>0)l=max(l,(I(e.l)/sq(I(b.r.h))).l);
  if(b.r.l>0)h=min(h,(I(e.h)/sq(I(b.r.l))).h);
  if(l>h)return false;b.t=I(l,h);
 }
 return true;
}
// rt expects nonnegative lower endpoint: rounding 0/positive can give a
// small negative interval, so use a nonnegative quotient helper.
void outercheck(Outer b,I e,const NodeBounds& F,int depth=0){
 if(!tighten(b,e)){oprune++;return;}
 otested++;if(otested>1000000)throw runtime_error("outer box limit");
 double val=0;try{I sum(0);double h=B/F.N;
  for(int j=0;j<F.N;j++)if(F.lo[j+1]>0){I w(j*h,(j+1)*h);I L=outer_ratio(b.r,b.t,w);
   if(b.r.l>0.15&&b.t.h<0.98){try{I zz=1/b.r,ee=b.t*sq(b.r);I g=scaled_g(ee,zz);if(g.l>0)L=meet(L,kernel_mean(ee,zz,w.l,w.h,1)/g);}catch(runtime_error&){} }
   sum=sum+h*I(F.lo[j+1])*I(L.l);}
  val=sum.l;
 }catch(runtime_error&){}
 if(val>1){oaccepted++;omargin=min(omargin,val-1);odepth=max(odepth,depth);return;}
 if(depth>=26){fprintf(stderr,"outer fail e=[%.12g,%.12g] r=[%.12g,%.12g] t=[%.12g,%.12g] val=%.12g\n",e.l,e.h,b.r.l,b.r.h,b.t.l,b.t.h,val);throw runtime_error("outer depth");}
 Outer b2=b;I*x=wid(b.r)*2>=wid(b.t)?&b.r:&b.t;I*y=x==&b.r?&b2.r:&b2.t;double m=mid(*x);if(m==x->l||m==x->h)throw runtime_error("outer point");x->h=m;y->l=m;outercheck(b,e,F,depth+1);outercheck(b2,e,F,depth+1);
}
int main(int argc,char**argv){
 if(fegetround()!=FE_TONEAREST)return 2;
 auto start=chrono::steady_clock::now();try{
 if(argc<2)return 2;
 if(string(argv[1])=="shape"){
  double a=argc>2?atof(argv[2]):0,b=argc>3?atof(argv[3]):114./1024;int mode=argc>4?atoi(argv[4]):-1;
  if(!(0<=a&&a<=b&&b<=.125))return 2;
  for(int m=0;m<3;m++)if(mode<0||m==mode){scheck({I(a,b),I(0,B),I(0,B),m});fprintf(stderr,"SHAPE %d PASS tested=%lld accepted=%lld excluded=%lld margin=%.17g depth=%d elapsed=%.3f\n",m,stested,saccepted,sexcluded,smargin[m],sdepth,chrono::duration<double>(chrono::steady_clock::now()-start).count());}
 }else if(string(argv[1])=="outer"||string(argv[1])=="edge"){
  if(argc<5)return 2;if(argc>6)B=atof(argv[6]);int index=atoi(argv[2]),den=atoi(argv[3]),N=atoi(argv[4]),steps=argc>5?atoi(argv[5]):12;
  if(B<=0||B>2.5||index<0||den<=0||(den&(den-1))||N<8||(N&(N-1))||index+1>(string(argv[1])=="edge"?33*den/256:den/8)||steps<1)return 2;
  I e(double(index)/den,double(index+1)/den);auto F=nodebounds(e,N,steps);fprintf(stderr,"NODE index=%d den=%d N=%d row=%.12g last=[%.12g,%.12g] masslo=%.12g\n",index,den,N,F.row,F.lo.back(),F.hi.back(),B/N*accumulate(F.lo.begin()+1,F.lo.end(),0.));
  if(string(argv[1])=="edge"){
   I sum(0);double h=B/N;I rr(dn(1/B),up(1/B)),tt=e*sq(I(B)),g=scaled_g(e,I(B));
   for(int j=0;j<N;j++)if(F.lo[j+1]>0){I w(j*h,(j+1)*h);I l=outer_ratio(rr,tt,w);l=meet(l,kernel_mean(e,I(B),w.l,w.h,1)/g);sum=sum+h*I(F.lo[j+1])*I(l.l);}
   I gap=sum-1;if(gap.l<=0){fprintf(stderr,"EDGE gap=[%.17g,%.17g]\n",gap.l,gap.h);throw runtime_error("edge not excluded");}
   fprintf(stderr,"EDGE %d/%d PASS margin=%.17g\n",index,den,gap.l);return 0;
  }
  outercheck({I(0,up(1/B)),I(0,1)},e,F);fprintf(stderr,"OUTER %d/%d PASS tested=%lld accepted=%lld pruned=%lld margin=%.17g depth=%d elapsed=%.3f\n",index,den,otested,oaccepted,oprune,omargin,odepth,chrono::duration<double>(chrono::steady_clock::now()-start).count());
 }else return 2;
 }catch(exception&e){fprintf(stderr,"ERROR %s shape=%lld outer=%lld elapsed=%.3f\n",e.what(),stested,otested,chrono::duration<double>(chrono::steady_clock::now()-start).count());return 1;}
}
