#define main original_main
#include "search_complement73.cpp"
#undef main
// Exact local test for changing one rank entry in a submodular function.
bool mutate(Poly& P){
 int s=ri(1,P.N-1),d=ri(0,1)?1:-1;
 int val=P.r[s]+d;
 if(val<P.pc[s]||val>P.n+6)return false;
 int old=P.r[s];P.r[s]=val;
 bool ok=true;
 for(int i=0;i<P.n&&ok;i++){
  int x=1<<i;
  if(s&x){if(P.r[s^x]>val)ok=false;}else if(P.r[s|x]<val)ok=false;
  for(int j=i+1;j<P.n&&ok;j++){
   int y=1<<j,t=s&~(x|y);
   if(P.r[t|x]+P.r[t|y]<P.r[t]+P.r[t|x|y])ok=false;
  }
 }
 if(!ok)P.r[s]=old;
 return ok;
}
int main(int argc,char**argv){ll trials=argc>1?stoll(argv[1]):100000;if(argc>2)rng.seed(stoull(argv[2]));ll tested=0,steps=0,accepted=0;long double mn=1;auto start=chrono::steady_clock::now();
 for(ll t=0;t<trials;){int n=ri(4,8);Poly P(n);if(ri(0,1))gen_linear(P,ri(0,2));else gen_sum(P,ri(3,4));if(!P.validfull())continue;
  for(int j=0;j<100&&t<trials;j++){
   for(int k=0;k<200;k++){steps++;accepted+=mutate(P);}
   t++;if(P.r.back()==n)continue;P.weights();long double worst;vector<long double> v;
   if(!P.psd(worst,v)){cout<<"COUNTEREXAMPLE candidate at "<<t<<endl;dump(P,worst,v);return 1;}
   tested++;mn=min(mn,worst);
   if(t%5000==0){auto sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();cout<<"trials="<<t<<" tested="<<tested<<" mutations="<<accepted<<"/"<<steps<<" min="<<setprecision(10)<<mn<<" sec="<<sec<<endl;}
  }
 }
 cout<<"PASS tested="<<tested<<" mutations="<<accepted<<"/"<<steps<<" min="<<mn<<endl;
}
