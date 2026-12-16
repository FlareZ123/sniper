// Reuse the exact affine late filter from SixAllResidues39.cpp.
#define main six_family_certificate_main
#include "SixAllResidues39.cpp"
#undef main

int main(){
 ll patterns=0,intervals=0,accepted=0,checks=0,lastFinite=0,maxSurvivor=0;
 int pairs=0;
 for(int L=3;L<=6;L++)for(int K=L;K<3*L;K++){
  int mod=lcm(K,L),threshold=max({4*K-5,4*L-5,2*K+1,2*L+1});
  ll pc=0,ac=0,lf=0;
  for(int r=0;r<mod;r++){
   Grid Z(K,L,mod,r);ll start=-fl(r-threshold,mod);vector<H>hs;
   for(int i=1;i<=K;i++)for(int j=1;j<=L;j++)for(int p=0;p<2;p++)hs.push_back({i,j,p});
   for(H hx:hs)for(H hy:hs){patterns++;pc++;for(ll j=start;j<INF;){
    Interval I(Z.d,j);F x=Z.rx(hx,I),y=Z.ry(hy,I);
    bool ok=Z.late(hx,hy,x,y,I);intervals++;checks+=I.checks;
    if(ok){accepted++;ac++;assert(I.h!=INF);maxSurvivor=max(maxSurvivor,Z.m.at(I.h));cout<<"LATE "<<K<<","<<L<<" "<<r<<" "<<j<<" "<<I.h<<"\n";}
    if(I.h==INF)break;
    lf=max(lf,Z.m.at(I.h));lastFinite=max(lastFinite,Z.m.at(I.h));j=I.h+1;
   }}
  }
  pairs++;cout<<"PAIR "<<K<<","<<L<<" patterns="<<pc<<" accepted="<<ac<<" last_finite="<<lf<<"\n";
 }
 assert(pairs==36&&maxSurvivor==1471);
 cout<<"PASS pairs="<<pairs<<" patterns="<<patterns<<" intervals="<<intervals<<" accepted="<<accepted<<" quotient_checks="<<checks<<" last_finite_m="<<lastFinite<<" max_survivor="<<maxSurvivor<<"\n";
}
