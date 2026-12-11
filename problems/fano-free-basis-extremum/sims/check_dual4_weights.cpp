// Reuse the previously checked multiaffine last-two-coordinate search.
#define main unused_rank4_main
#include "check_nongraphic_rank4.cpp"
#undef main
int main(){
 const I nmax[24]={1,5,12,24,44,72,112,160,224,308,416,552,720,936,1200,1488,1808,2184,2624,3144,3744,4416,5184,6048};
 const I cmax[24]={1,5,12,24,45,81,117,168,240,328,448,600,780,1008,1296,1584,1932,2352,2821,3381,4032,4752,5589,6561};
 const I Q[10][5]={{125,0,0,0,0},{125,50,0,0,0},{125,100,20,0,0},{125,150,55,6,0},{125,200,105,20,1},{125,250,175,50,5},{125,300,255,92,12},{125,350,355,154,24},{125,400,470,240,45},{125,450,600,350,75}};
 Search N({1,2,3,4,5,6,7,8,9}),C({2,3,4,5,7,8,9,10,12});assert(N.bases.size()==68&&C.bases.size()==81);
 for(int n=4;n<=27;n++){I z=N.solve(n),c=C.solve(n),q=0;assert(z==nmax[n-4]&&c==cmax[n-4]);
  for(I a:Q[n%10])q=q*(n/10)+a;assert(z<=q);if(n>=8)assert(z<q);
  assert((c>q)==(n==9||n==18||n==27));assert((c==q)==(n<=8||n==17));
  cout<<n<<" N="<<z<<" C="<<c<<" Q="<<q<<"\n"<<flush;}
}
