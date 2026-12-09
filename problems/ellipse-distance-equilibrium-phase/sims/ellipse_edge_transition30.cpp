#define main motion_main
#include "motion.cpp"
#undef main

// Upper and lower bound of edge density using normalized smooth plus branch.
struct Edge{I c,d,cp,dp;};
Edge edge(Solver& s,bool sensitivity){
 using A=J<1,2>;A ep=A::ell(s.e);bool first=true;Edge out;
 for(int i:s.cand){I x=s.cell(i);A xx=A::x(x);I R(1),Rx,Re,Rxx,Rex;
  for(int j=0;j<=i;j++){
   auto L=normratio(s.scaled,ep,xx,A(s.cell(j)));
   R=R-L.a[0][0]*s.mass[j];Rx=Rx-pos(L.a[0][1])*s.mass[j];
   if(sensitivity){Re=Re-L.a[1][0]*s.mass[j]-s.uintg(L.a[0][0],j);Rxx=Rxx-I(2)*L.a[0][2]*s.mass[j];Rex=Rex-L.a[1][1]*s.mass[j]-s.uintg(L.a[0][1],j);}
  }
  if(R.l>0||R.h<0)continue;
  auto g=force(s.scaled,ep,xx);
  I Px=g.a[0][0]*Rx,fac=I(1)+(s.scaled?s.e:I(1))*sq(x);
  Edge a{x,-fac*Px*(s.scaled?I(1):rt(s.e)),I(0),I(0)};
  if(sensitivity){
   if(!s.scaled||Rx.h>=0||a.d.l<=0){print("bad Rx",Rx);print("bad d",a.d);throw 1;}
   a.cp=-Re/Rx;
   I Pxx=I(2)*g.a[0][1]*Rx+g.a[0][0]*Rxx;
   I Wx=g.a[0][1]*Re+g.a[1][0]*Rx+g.a[0][0]*Rex;
   a.dp=-(sq(x)+I(2)*s.e*x*a.cp)*Px-fac*(Wx+a.cp*Pxx);
  }
  if(first){out=a;first=false;}else{out.c=hull(out.c,a.c);out.d=hull(out.d,a.d);out.cp=hull(out.cp,a.cp);out.dp=hull(out.dp,a.dp);}
 }
 assert(!first);return out;
}
// Near-tip density and logarithmic angular slope, using the active chart.
bool base(Solver& s,double maxx,bool lower){
 assert(s.value(s.F,I(0,maxx)).l>0);double ml=inf,mg=inf,mu=0;
 using A=J<0,2>;
 for(int j=0;j<16;j++){
  I x(dn(maxx*j/16),up(maxx*(j+1)/16));x.l=std::max(0.,x.l);
  A xx=A::x(x),ep(s.e),gg=force(s.scaled,ep,xx);I p1=gg.a[0][1],p2=I(2)*gg.a[0][2];
  for(int k=0;k<s.n;k++){auto K=kernel(s.scaled,ep,xx,A(s.cell(k)));p1=p1-K.a[0][1]*s.mass[k];p2=p2-I(2)*K.a[0][2]*s.mass[k];}
  p2=p2+I(2)*cusp(s.scaled,ep,xx,A(x)).a[0][0]*s.value(s.F,x);
  if(p1.h>=0){print("base bad P1",p1);return false;}
  I fac=I(1)+(s.scaled?s.e:I(1))*sq(x);
  I d=-fac*p1*(s.scaled?I(1):rt(s.e));
  I G=-x*fac*p2/p1-I(2)*(s.scaled?s.e:I(1))*sq(x);
  ml=std::min(ml,d.l);mu=std::max(mu,d.h);mg=std::min(mg,(I(.5)-G).l);
  if((lower&&((I(5)*d).l<=3||d.h>=1.5))||G.h>=.5){print("base d",d);print("base G",G);return false;}
 }
 printf("PASS base density/a lower %.17g slope margin %.17g upper %.17g\n",ml,mg,mu);return true;
}
int main(int argc,char**argv){
 assert(argc>=6);assert(std::fesetround(FE_TONEAREST)==0);
 int mode=atoi(argv[1]);bool scaled=atoi(argv[2]);int den=atoi(argv[3]),i=atoi(argv[4]),n=atoi(argv[5]);
 assert(den>0&&n>=64&&(den&(den-1))==0&&(n&(n-1))==0);I e(double(i)/den,double(i+1)/den);Solver s(scaled,e,n);if(!s.prepare())return 2;s.solveP();
 if(mode==2||mode==3){double maxx=scaled?17./256:3./128;if(!base(s,maxx,true))return 5;if(mode==2)return 0;}
 if(mode==1)s.solveW();
 Edge a=edge(s,mode==1);print("edge c",a.c);print("edge density/a",a.d);
 if(mode==1||e.l==0){if((I(160)*a.d).h>=1){puts("FAIL scaled edge upper");return 3;}}else if((I(5)*a.d/rt(I(e.l))).h>=3){puts("FAIL absolute edge upper");return 3;}
 if(mode==1){print("cp",a.cp);print("dp",a.dp);I G=I(1)-I(2)*e*a.dp/a.d,H=I(1)+I(2)*e*a.cp/a.c;print("edge growth",G);print("cutoff elasticity upper",H);if(G.l<=.75||H.h>=1.25||(I(512)*a.d).l<=1||(I(224)*a.d).h>=1)return 4;}
 puts("PASS edge");return 0;
}
