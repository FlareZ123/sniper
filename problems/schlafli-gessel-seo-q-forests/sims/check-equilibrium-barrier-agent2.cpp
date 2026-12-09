// Rigorous bracket for the sharp equilibrium-reference barrier.
#define main equilibrium_87_main
#include "check-equilibrium-near-unit-agent2.cpp"
#undef main
static I turning_integrand(I B,I t,I v){
 if(v.l==0&&v.h==0)return PI/2;
 I E=expi(v),d=E-1;
 I D=logi(1+d/(1+B))+t*B*d/((1+B)*(B+E))+v*E/(B+E);
 I x=expi(-D/2);return asini(I(max(0.,x.l),min(1.,x.h)));
}
static void turning(int b,int den,bool negative){
 I B=rat(b,den),t=-2-2/B,z=B*expi(t);constexpr int N=320000,M=20000;
 I sumL=0,sumH=0;I old=PI/2;
 for(int j=1;j<=N;j++){
  I val=turning_integrand(B,t,rat(j,M));sumL=sumL+I(val.l);sumH=sumH+I(old.h);old=val;
 }
 // d(v)>=2v-5.5 for v>=16 on both parameter values.
 I low=t+(2/PI)*rat(1,M)*sumL;
 I high=t+(2/PI)*rat(1,M)*sumH+expi(rat(11,4)-16);
 assert((t+rat(11,5)).h<0); // t<-2.2
 assert((t+rat(9,4)).l>0); // t>-2.25
 assert(z.l>.93&&z.h<.94);
 if(negative){assert(high.h<0);assert(z.l>.93375);}else{assert(low.l>0);assert(z.h<.93402);}
 cout<<"B="<<double(b)/den<<", z in ["<<z.l<<","<<z.h<<"], H in ["<<low.l<<","<<high.h<<"]"<<endl;
}
int main(){assert(fegetround()==FE_TONEAREST);cout<<setprecision(15);turning(8686,1000,true);turning(8688,1000,false);cout<<"PASS strict equilibrium barrier bracket"<<endl;}
