#include <vector>
#include <cmath>
#include <cstdint>
struct J {long double a,b,c;};
extern "C" long double curvature_c(int nedge,const int* lengths,int ngate,const int* gates,long double y,long double* diagnostic){
 std::vector<J> a(nedge+2+ngate);a[0]={1,0,0};a[1]={-y,-1,0};long double add=0;
 for(int i=0;i<nedge;i++){
  int s=lengths[i];long double d=std::pow(1+y,s)-1,d1=s*std::pow(1+y,s-1),d2=s*(s-1)*std::pow(1+y,s-2);
  long double v=-y/d,v1=-1/d+y*d1/(d*d),v2=2*d1/(d*d)+y*d2/(d*d)-2*y*d1*d1/(d*d*d);
  a[i+2]={v,v1,v2};add+=d2/d-d1*d1/(d*d)+1/(y*y);
 }
 for(int i=0;i<ngate;i++){
  int op=gates[3*i],l=gates[3*i+1],r=gates[3*i+2];J x=a[l],z=a[r];
  if(op==0)a[nedge+2+i]={x.a+z.a,x.b+z.b,x.c+z.c};
  else a[nedge+2+i]={x.a*z.a,x.b*z.a+x.a*z.b,x.c*z.a+2*x.b*z.b+x.a*z.c};
 }
 J z=a.back();diagnostic[0]=z.a;diagnostic[1]=z.b;diagnostic[2]=z.c;
 return add+z.c/z.a-z.b*z.b/(z.a*z.a);
}
extern "C" long double curvature_zero(int nedge,const int* lengths,int ngate,const int* gates,long double y,long double* diagnostic){
 std::vector<J> a(nedge+3+ngate);a[0]={1,0,0};a[1]={-y,-1,0};a[2]={-1,0,0};
 for(int i=0;i<nedge;i++){
  int s=lengths[i];J v{0,0,0};
  for(int j=0;j<s;j++){v.a+=std::pow(1+y,j);if(j)v.b+=j*std::pow(1+y,j-1);if(j>1)v.c+=j*(j-1)*std::pow(1+y,j-2);}
  a[i+3]=v;
 }
 for(int i=0;i<ngate;i++){
  int op=gates[3*i],l=gates[3*i+1],r=gates[3*i+2];J x=a[l],z=a[r];
  if(op==0)a[nedge+3+i]={x.a+z.a,x.b+z.b,x.c+z.c};
  else a[nedge+3+i]={x.a*z.a,x.b*z.a+x.a*z.b,x.c*z.a+2*x.b*z.b+x.a*z.c};
 }
 J z=a.back();diagnostic[0]=z.a;diagnostic[1]=z.b;diagnostic[2]=z.c;
 return z.c/z.a-z.b*z.b/(z.a*z.a);
}
