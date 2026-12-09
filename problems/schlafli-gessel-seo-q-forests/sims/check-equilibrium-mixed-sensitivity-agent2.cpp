// Directed enclosure of the first rho derivative of the equilibrium method threshold.
#define main equilibrium_87_main
#include "check-equilibrium-near-unit-agent2.cpp"
#undef main
static I dturn(I B,I v){I E=expi(v),D=E-1,T=-2-2/B;return logi(1+D/(1+B))+T*B*D/((1+B)*(B+E))+v*E/(B+E);}
static I f(I v){return (v-1)*expi(v)+1;}
int main(){assert(fegetround()==FE_TONEAREST);cout<<setprecision(12);
 I BL=rat(8686,1000),BH=rat(8688,1000),B(BL.l,BH.h),A=2+2/B,z=B*expi(-A),l0=1/(1+B),r0=1-l0,h0=1-2*l0,k=h0/(A-1),c=(z+1)/z;
 // phi''' >= .1 for 0<=v<=.01, thus d>=.05*v^2.
 I tv=-A+I(0,.01),w=B*expi(-I(0,.01)),r=w/(1+w),l=1/(1+w);
 assert((l*r*(3+tv*(2*r-1))).l>.1);assert(A.h<2.25);
 // Contributions from [0,.01] and [16,infty) bounded analytically.
 I short1=rat(1,10000)*(rat(1,8)+A/16)/(2*PI*sqrti(rat(1,20)));
 I short2=rat(1,10000)/(32*PI*sqrti(rat(1,20)));
 I tail=2*expi(rat(11,4)-16)/PI;
 I J1(0,(short1+tail*(rat(17,4)+A)).h),J2(0,(short2+tail).h);
 for(int j=10;j<16000;j++){
  I vl=rat(j,1000),vh=rat(j+1,1000),v(vl.l,vh.h),E=expi(v),D=E-1,delta=B*D/((1+B)*(B+E));
  I d(dturn(BH,vl).l,dturn(BL,vh).h);assert(d.l>0);I den=PI*sqrti(expi(d)-1);
  I ff(f(vl).l,f(vh).h);I n=B/sq(B+E)*(ff+sq(D)/(B+1));
  J1=J1+rat(1,1000)*n/den;J2=J2+rat(1,1000)*sq(delta)/den;
 }
 I hB=A-2+J1,hr=c*(k*hB-h0+J2),hz=hB/(z*(A-1)),slope=-hr/hz;
 cout<<"J1 ["<<J1.l<<","<<J1.h<<"] J2 ["<<J2.l<<","<<J2.h<<"]\n";
 cout<<"h_Blog ["<<hB.l<<","<<hB.h<<"] h_rho ["<<hr.l<<","<<hr.h<<"] h_z ["<<hz.l<<","<<hz.h<<"] z_eq'(0) ["<<slope.l<<","<<slope.h<<"]\n";
 assert(hr.h<0&&hz.l>0);assert(slope.l>.70&&slope.h<.78);cout<<"PASS strict mixed sensitivity"<<endl;
}
