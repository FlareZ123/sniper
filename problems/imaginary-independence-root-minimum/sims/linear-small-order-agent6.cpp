// Reuse the exact necessary clique cap tables from nonlinear-topdown-agent6.cpp.
#define main nonlinear_topdown_entry
#include "nonlinear-topdown-agent6.cpp"
#undef main
// Enumerate all coefficients of (1+h*y) times an integral quotient in a
// rectangular box, with c0 fixed and at most four nonconstant coefficients.
// This is an independent low/high interval extension to n=13..16.
template<class Emit>void linearbox(int h,int m,I c0,const A&lo,const A&hi,Emit emit){
 assert(1<=m&&m<=4);A c{};c[0]=c0;
 if(m==1){c[1]=h*c0;if(lo[1]<=c[1]&&c[1]<=hi[1])emit(c);return;}
 for(c[1]=lo[1];c[1]<=hi[1];c[1]++){
  I q1=c[1]-h*c0;
  if(m==2){c[2]=h*q1;if(lo[2]<=c[2]&&c[2]<=hi[2])emit(c);continue;}
  for(I qlast=ceilq(lo[m],h);qlast<=floorq(hi[m],h);qlast++){
   c[m]=h*qlast;
   if(m==3){c[2]=qlast+h*q1;if(lo[2]<=c[2]&&c[2]<=hi[2])emit(c);continue;}
   I l=max(lo[2]-h*q1,ceilq(lo[3]-qlast,h)),u=min(hi[2]-h*q1,floorq(hi[3]-qlast,h));
   for(I q2=l;q2<=u;q2++){c[2]=q2+h*q1;c[3]=qlast+h*q2;emit(c);}
  }
 }
}
int main(int argc,char**argv){
 int N=argc>1?atoi(argv[1]):16,R=argc>2?atoi(argv[2]):0,H=argc>3?atoi(argv[3]):0;bool vectors=argc>4;
 assert(N>=13&&N<=16);
 for(int r=4;r<=N-7;r++){
  if(r>9||R&&r!=R)continue;Caps B(N,r);int e=r/2,o=(r-1)/2;
  for(int h=2;h<=40;h++){
   int z=1;while(z*z<h)z++;if(z*z==h||H&&h!=H)continue;I hits=0;set<I> tops;set<array<I,3>> low3;
   A l{},u{};for(int j=1;j<=e;j++){l[j]=B.L[2*j];u[j]=B.U[2*j];}
   // The box iterator intentionally relaxes parity skip constraints; test
   // them immediately, before forming the odd interval.
   linearbox(h,e,1,l,u,[&](const A&E){
    int edge=E[1];for(int j=2;j<=e;j++)if(E[j]>B.S[2*j-2][E[j-1]]||E[j]<B.core(2*j,edge))return;
    A lo{},hi{};int a=2*edge/N,b=2*edge%N;
    for(int j=1;j<=o;j++){
     int k=2*j+1;lo[j]=max(B.L[k],B.core(k,edge));hi[j]=B.T[k-1][E[j]];
     if(k<r)lo[j]=max<I>(lo[j],B.inv[k][E[j+1]]);
     if(j==1)lo[j]=max(lo[j],ceilq((N-b)*a*a+b*(a+1)*(a+1)-N*edge+N-2,3));
     if(lo[j]>hi[j])return;
    }
    linearbox(h,o,N,lo,hi,[&](const A&O){
     ++hits;tops.insert(r%2?O[o]:E[e]);low3.insert({E[1],O[1],E[2]});
     if(vectors){for(int j=0;j<=r;j++)cout<<(j%2?O[j/2]:E[j/2])<<" ";cout<<"\n";}
    });
   });
   I expected=N==16&&h==2?(r==8?437:r==9?20979:0):0;assert(hits==expected);
   if(hits||H)cerr<<N<<" "<<r<<" "<<h<<" hits="<<hits<<" tops="<<tops.size()<<" projection="<<low3.size()<<endl;
  }
 }
}
