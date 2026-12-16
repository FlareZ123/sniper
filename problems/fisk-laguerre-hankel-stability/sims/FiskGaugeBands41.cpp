// Uniform degree-parameter Taylor-model certificate for fixed-rank Fisk rows.
// Depends on the exact MPFR interval library of FiskRootFree41.cpp.
#define main rootfree_point_main
#include "FiskRootFree41.cpp"
#undef main

static int HD=24, ORDER=8, RANK=4, PD=6, NMIN=1000, ACONST=24, EXP1=14, EXP2=14;
static I HMAX,TMIN,TSPAN;
static int NMAX=0;
I cab(const Z&z){return upperpoint(ab(z.r)+ab(z.i));}
bool zzero(const Z&z){return mpfr_cmp_si(z.r.l,0)==0&&mpfr_cmp_si(z.r.h,0)==0&&mpfr_cmp_si(z.i.l,0)==0&&mpfr_cmp_si(z.i.h,0)==0;}
Z zinv(const Z&z){I d=norm2(z);assert(d.pos());return {z.r/d,-z.i/d};}
struct Model{vector<Z> c;I e;Model():c(HD+1){} explicit Model(Z z):Model(){c[0]=std::move(z);}};
I pnorm(const Model&a,int first=0){I n;for(int j=first;j<=HD;j++)n=n+cab(a.c[j]);return upperpoint(n);}
Model operator+(const Model&a,const Model&b){Model r;for(int j=0;j<=HD;j++)r.c[j]=a.c[j]+b.c[j];r.e=upperpoint(a.e+b.e);return r;}
Model operator-(const Model&a,const Model&b){Model r;for(int j=0;j<=HD;j++)r.c[j]=a.c[j]-b.c[j];r.e=upperpoint(a.e+b.e);return r;}
Model operator*(long k,const Model&a){Model r;for(int j=0;j<=HD;j++)r.c[j]=k*a.c[j];r.e=upperpoint(labs(k)*a.e);return r;}
Model operator/(const Model&a,unsigned long k){Model r;for(int j=0;j<=HD;j++)r.c[j]=a.c[j]/k;r.e=upperpoint(a.e/k);return r;}
Model rotM(Model a,int k){for(auto&c:a.c)c=rot(std::move(c),k);return a;}
Model operator*(const Model&a,const Model&b){Model r;vector<I> aa,bb;aa.reserve(HD+1);bb.reserve(HD+1);I na,nb,tail;for(int j=0;j<=HD;j++){aa.push_back(cab(a.c[j]));bb.push_back(cab(b.c[j]));na=na+aa.back();nb=nb+bb.back();}
 for(int j=0;j<=HD;j++)for(int k=0;k<=HD;k++){
  if(j+k<=HD){if(!zzero(a.c[j])&&!zzero(b.c[k]))r.c[j+k]=r.c[j+k]+a.c[j]*b.c[k];}
  else tail=tail+aa[j]*bb[k];
 }
 r.e=upperpoint(tail+na*b.e+nb*a.e+a.e*b.e);return r;
}
Model inverse(const Model&a,bool&ok){Model q;I lower=mag(a.c[0])-pnorm(a,1)-a.e;if(!lower.pos()||!norm2(a.c[0]).pos()){ok=false;return q;}
 q.c[0]=zinv(a.c[0]);for(int j=1;j<=HD;j++){Z s=zr();for(int k=1;k<=j;k++)s=s+a.c[k]*q.c[j-k];q.c[j]=-(q.c[0]*s);}
 Model res=Model(zr(1))-a*q;q.e=upperpoint((pnorm(res)+res.e)/lower);return q;
}
Z value(const Model&a,const I&p){Z z=a.c[HD];for(int j=HD-1;j>=0;j--)z=a.c[j]+p*z;I pad=sym(a.e);z.r=z.r+pad;z.i=z.i+pad;return z;}
I maxupper(const I&a,const I&b){return upperpoint(mpfr_cmp(a.h,b.h)>=0?a:b);}
// g=e^(hX/2)f solves Xg''+m g'-(1+h^2 X/4)g=0.
// h^2=TMIN+TSPAN*p in [TMIN,HMAX^2]. Positive q_j(p)=a_j(h^2)Y^j.
// The e_j are sums of omitted nonnegative p coefficients.
vector<Model> gaugePowers(double Y,int count,bool&ok){
 I y=I::dy(Y),B0=TMIN*sq(y)/4,B1=TSPAN*sq(y)/4,B=B0+B1;vector<I> q0(HD+1),q1(HD+1);q0[0]=I(1);q1[0]=y/unsigned(ORDER);I e0,e1;Model g(zr(1)),dg;
 g.c[0].i=q1[0];dg.c[0].i=q1[0];
 int K=max(128,int(ceil(4*sqrt(Y+Y*Y*HMAX.upper()*HMAX.upper()/4)+prec/2.+20)));
 // The choice of K is only heuristic; explicit geometric condition below.
 for(int j=1;j<K;j++){
  unsigned long den=static_cast<unsigned long>(j+1)*static_cast<unsigned long>(ORDER+j);vector<I> q2(HD+1);
  for(int l=0;l<=HD;l++)q2[l]=(y*q1[l]+B0*q0[l]+(l?B1*q0[l-1]:I(0)))/den;
  I e2=(y*e1+B0*e0+B1*(e0+q0[HD]))/den;
  for(int l=0;l<=HD;l++){Z z=rot(Z{q2[l],I(0)},j+1);g.c[l]=g.c[l]+z;dg.c[l]=dg.c[l]+long(j+1)*z;}
  g.e=g.e+e2;dg.e=dg.e+long(j+1)*e2;
  q0=std::move(q1);q1=std::move(q2);e0=std::move(e1);e1=std::move(e2);
 }
 unsigned long den=static_cast<unsigned long>(K+1)*static_cast<unsigned long>(ORDER+K);
 if(!(I(1)-(2*y+4*B)/den).nonneg()){ok=false;return {};}
 I a=e0,b=e1;for(int l=0;l<=HD;l++){a=a+q0[l];b=b+q1[l];}I tail=maxupper(a/2,b);g.e=upperpoint(g.e+tail);dg.e=upperpoint(dg.e+(K+2)*tail);
 // Formal model division with a residual certificate on the whole p range.
 Model invg=inverse(g,ok);if(!ok)return {};
 vector<Model> G(count),C(count);G[0]=dg*invg;
 // (1+delta)G' = iY - (HMAX^2 Y^2/4) p (1+delta) - mG -(1+delta)G^2.
 Model t; t.c[0].r=-B0;t.c[1].r=-B1;
 for(int j=0;j<count-1;j++){
  Model c;for(int l=0;l<=j/2;l++)c=c+((2*l==j)?1:2)*(G[l]*G[j-l]);C[j]=std::move(c);
  Model a=(j==0?Model(Z{I(0),y})+t:(j==1?t:Model()))-(ORDER+j)*G[j]-C[j];
  if(j)a=a-C[j-1];G[j+1]=a/unsigned(j+1);
 }
 return G;
}
long pfcoef(int p,int a,int j){long x=0;for(int l=0;l<=a;l++){int s=p-j-l;if(s>=0)x+=((a-l)%2?-1:1)*choose(a,l)*choose(p+s-1,s)*(1L<<(p-1-s));}return x;}
using MPoly=vector<Model>;
MPoly mpadd(const MPoly&a,const MPoly&b,bool minus=false){MPoly c(a.size());for(size_t j=0;j<c.size();j++)c[j]=minus?a[j]-b[j]:a[j]+b[j];return c;}
MPoly mpmul(const MPoly&a,const MPoly&b){MPoly c(a.size());for(size_t j=0;j<c.size();j++){Model z;for(size_t l=0;l<=j;l++)z=z+a[l]*b[j-l];c[j]=std::move(z);}return c;}
MPoly detModels(const vector<MPoly>&H,int rank){int P=H[0].size(),lim=1<<rank;vector<MPoly>D(lim);D[0]=MPoly(P);D[0][0]=Model(zr(1));for(int mask=1;mask<lim;mask++){int r=__builtin_popcount(unsigned(mask))-1;D[mask]=MPoly(P);for(int j=0;j<rank;j++)if(mask&(1<<j))D[mask]=mpadd(D[mask],mpmul(D[mask^(1<<j)],H[r+j]),__builtin_popcount(unsigned(mask>>(j+1)))%2);}return std::move(D[lim-1]);}
Model detOne(const vector<Model>&H,int rank){int lim=1<<rank;vector<Model>D(lim);D[0]=Model(zr(1));for(int mask=1;mask<lim;mask++){int r=__builtin_popcount(unsigned(mask))-1;for(int j=0;j<rank;j++)if(mask&(1<<j)){Model z=D[mask^(1<<j)]*H[r+j];D[mask]=__builtin_popcount(unsigned(mask>>(j+1)))%2?D[mask]-z:D[mask]+z;}}return std::move(D[lim-1]);}
Model compress(Model a,int degree){I tail;for(int j=degree+1;j<=HD;j++)tail=tail+cab(a.c[j]);a.e=upperpoint(a.e+tail);a.c.resize(degree+1);return a;}
Model realM(Model a){for(auto&c:a.c)c.i=I(0);return a;}
struct JetModel{MPoly D,minor;Model B,Bminor;double center;bool ok=false;int degree=0;};
static int DD=8;
JetModel makeModel(double Y){JetModel t;t.center=Y;bool ok=true;auto G=gaugePowers(Y,ORDER+PD,ok);if(!ok)return t;
 int nm=2*RANK-1;vector<MPoly> H(nm);vector<Model>B4(nm),B5(nm);
 for(int a=1;a<=nm;a++){
  for(int d=0;d<=PD;d++){Model s;for(int l=0;l<=a;l++)s=s+choose(a,l)*G[ORDER+d-a+l-1];H[a-1].push_back(compress(rotM(((ORDER-1-a)%2?-1:1)*choose(ORDER-1+d,d)*s,a-ORDER),DD));}
  for(int p=RANK;p<=RANK+ORDER%2;p++){Model s;for(int j=1;j<=p;j++)s=s+((j%2?1:-1)*pfcoef(p,a,j))*G[j-1];s=compress(realM(rotM(std::move(s),a)/unsigned(1UL<<(2*p-2))),DD);if(p==RANK)B4[a-1]=std::move(s);else B5[a-1]=std::move(s);}
 }
 int old=HD;HD=DD;t.degree=DD;t.D=detModels(H,RANK);if(!(ORDER%2))t.minor=detModels(H,RANK-1);
 if(ORDER%2){int e=max(0,min(9,int(floor(log2(double(ORDER*ORDER)/4/Y)))));unsigned long scale=1UL<<e;for(int a=0;a<nm;a++)B4[a]=(B4[a]/scale+long(scale)*B5[a])/2;}
 t.B=detOne(B4,RANK);if(!(ORDER%2))t.Bminor=detOne(B4,RANK-1);t.ok=true;HD=old;return t;
}
I interval(double a,double b){I x;mpfr_set_d(x.l,a,DN);mpfr_set_d(x.h,b,UP);return x;}
Z gaugeMult(const I&h,double lo,double hi){I Y=interval(lo,hi),z=Y*sq(h)/4,a=I(ACONST)/(I(ACONST)+Y),b=I(1)/(I(1)+z);Z m1{a,I(1)-a},m2{b,I(1)-b};Z q=powZ(m1,EXP1)*powZ(m2,EXP2);if(ORDER>=10 && (RANK*(2*RANK+2*(ORDER%2)-1))%2){auto csqrt=[](const Z&w){I r=rt((mag(w)+w.r)/2);return Z{r,w.i/(2*r)};};q=q*csqrt(m1)*csqrt(m2);}
 if(!(ORDER%2)){I zz=rt(I(1)+sq(z))+z,dp=rt(z/(2*zz)),dq=rt(z*zz/2);q=q*powZ(Z{I(1)/2+dp,-(z+dq)},RANK);}return q;}
int evalModel(const JetModel&t,double lo,double hi,double rlo,double rhi,double&margin){
 int old=HD;HD=t.degree;I rr=interval(rlo,rhi),p=sq(rr),h=rt(TMIN+TSPAN*p),atom=ORDER%2?I(0):I::dy(t.center)*h/2;
 I A=value(t.B,p).r;if(!(ORDER%2))A=A+atom*value(t.Bminor,p).r;
 Poly D;for(int j=0;j<=PD;j++){Z d=value(t.D[j],p);if(!(ORDER%2))d=d+atom*value(t.minor[j],p);D.push_back(std::move(d));}HD=old;
 if(!A.ok()||mpfr_cmp_si(A.h,0)<=0)return 0;A=upperpoint(A);
 I delta=interval(lo,hi)/I::dy(t.center)-I(1),r=upperpoint(ab(delta));int power=ORDER*RANK;I den=I(1)-r*(power+PD+1)/unsigned(PD+2);if(!den.pos())return 0;
 I err=A*choose(power+PD,PD+1)*powI(r,PD+1)/den;Z s=D[PD];for(int d=PD-1;d>=0;d--)s=D[d]+delta*s;I pad=sym(upperpoint(err));s.r=s.r+pad;s.i=s.i+pad;
 s=s*gaugeMult(h,lo,hi);if(!s.r.ok()||!s.i.ok())return 0;array<I,4> v{s.r,s.i,-s.r,-s.i};int mask=0;margin=numeric_limits<double>::infinity();for(int j=0;j<4;j++)if(v[j].pos()){mask|=1<<j;margin=min(margin,v[j].lower());}return mask;
}
int allparam(const JetModel&t,double lo,double hi,int cap,uint64_t&tests,double&margin){
 double m0;int mask=evalModel(t,lo,hi,0,1,m0);tests++;if(mask){margin=m0;return mask;}
 // If even a point parameter cannot certify the interval, split Y instead.
 int m1=evalModel(t,lo,hi,0,0,m0);tests++;int m2=evalModel(t,lo,hi,1,1,m0);tests++;if(!(m1&m2))return 0;
 struct PBox{double a,b;int d;};vector<PBox> todo{{0,.5,1},{.5,1,1}};mask=m1&m2;margin=numeric_limits<double>::infinity();while(!todo.empty()){
  auto b=todo.back();todo.pop_back();int m=evalModel(t,lo,hi,b.a,b.b,m0);tests++;
  if(m&mask){mask&=m;margin=min(margin,m0);continue;}
  if(b.d>=cap)return 0;double c=(b.a+b.b)*.5;todo.push_back({c,b.b,b.d+1});todo.push_back({b.a,c,b.d+1});
 }return mask;
}
int main(int argc,char**argv){
 if(argc<4){fprintf(stderr,"usage: gauge ORDER NMIN YMAX [bits=512] [hdegree=24] [Ydegree=6] [hdepth=8] [lo=1]\n");return 2;}
 ORDER=atoi(argv[1]);RANK=ORDER/2;NMIN=atoi(argv[2]);double hi=atof(argv[3]);prec=argc>4?atoi(argv[4]):512;HD=argc>5?atoi(argv[5]):24;PD=argc>6?atoi(argv[6]):6;int cap=argc>7?atoi(argv[7]):8;double lo=argc>8?atof(argv[8]):1.;DD=argc>9?atoi(argv[9]):8;NMAX=argc>10?atoi(argv[10]):0;assert(NMAX==0||NMAX>NMIN);assert(DD>=2&&DD<=HD);assert(ORDER>=4&&ORDER<=12&&NMIN>=RANK+3&&HD>=4&&PD>=2&&PD<=8&&hi>lo&&lo>=1);
 // Reinitialize global interval at the requested precision.
 HMAX.~I();new(&HMAX) I(I(2)/unsigned(2*NMIN+ORDER));TMIN.~I();new(&TMIN) I(NMAX?sq(I(2)/unsigned(2*NMAX+ORDER)):I(0));TSPAN.~I();new(&TSPAN) I(sq(HMAX)-TMIN);assert(TSPAN.pos());int d=RANK*(2*RANK+2*(ORDER%2)-1);EXP1=ORDER>=10?d/2:(d+1)/2;EXP2=d/2;ACONST=ORDER==8?24:ORDER==9?35:2*d;
 struct Box{double a,b;int d;};vector<Box>todo{{lo,hi,0}};double end=lo,worst=numeric_limits<double>::infinity();int axis=0,turn=0,depth=0;uint64_t leaves=0,splits=0,models=0,tests=0;auto start=chrono::steady_clock::now();
 while(!todo.empty()){
  Box b=todo.back();todo.pop_back();double mid=(b.a+b.b)*.5,margin=0;int mask=0;
  if((b.b-b.a)/(b.b+b.a)<double(PD+2)/(ORDER*RANK+PD+1)){
   auto t=makeModel(mid);models++;if(t.ok)mask=allparam(t,b.a,b.b,cap,tests,margin);
  }
  if(mask){assert(b.a==end);int a=(mask&(1<<axis))?axis:__builtin_ctz(unsigned(mask));int d=(a-axis+4)%4;if(d==2){fprintf(stderr,"opposite sectors\n");return 3;}turn+=d==3?-1:d;axis=a;end=b.b;leaves++;worst=min(worst,margin);depth=max(depth,b.d);if(leaves%20==0){printf("progress Y=%.9g leaves=%llu models=%llu tests=%llu time=%.2f\n",end,(unsigned long long)leaves,(unsigned long long)models,(unsigned long long)tests,chrono::duration<double>(chrono::steady_clock::now()-start).count());fflush(stdout);}}
  else{if(b.d>=45||mid<=b.a||mid>=b.b){fprintf(stderr,"FAIL Y=[%.17g,%.17g] Nmin=%d m=%d H=%d bits=%d\n",b.a,b.b,NMIN,ORDER,HD,prec);return 4;}splits++;todo.push_back({mid,b.b,b.d+1});todo.push_back({b.a,mid,b.d+1});}
 }
 assert(end==hi&&leaves==splits+1);int last=(4-axis)%4;if(last==2)return 5;turn+=last==3?-1:last;assert(turn%4==0);printf("PASS m=%d N=%d..%d(0=infinity) Y=[%.17g,%.17g] H=%d P=%d bits=%d leaves=%llu models=%llu tests=%llu depth=%d margin=%.6g winding=%d time=%.2f\n",ORDER,NMIN,NMAX,lo,hi,HD,PD,prec,(unsigned long long)leaves,(unsigned long long)models,(unsigned long long)tests,depth,worst,turn/4,chrono::duration<double>(chrono::steady_clock::now()-start).count());return turn?6:0;
}
