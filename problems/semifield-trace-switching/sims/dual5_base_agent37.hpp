#pragma once
#include <cassert>
#include <vector>
// Base field operations in prime-coefficient encoding. Supported q <= 17.
struct Dual5Base {
 int q,p,k; int a[17][17]{},s[17][17]{},m[17][17]{},iv[17]{};
 Dual5Base(int q):q(q),p(q),k(1){
  std::vector<int> mod;
  if(q==4){p=2;k=2;mod={1,1};}else if(q==8){p=2;k=3;mod={1,1,0};}else if(q==9){p=3;k=2;mod={1,0};}else if(q==16){p=2;k=4;mod={1,1,0,0};}
  else for(int i=2;i*i<=q;i++)assert(q%i!=0);
  for(int x=0;x<q;x++)for(int y=0;y<q;y++){
   int u[4]{},v[4]{},xx=x,yy=y,plus=0,minus=0,prod[7]{};for(int i=0;i<k;i++){u[i]=xx%p;v[i]=yy%p;xx/=p;yy/=p;}
   for(int i=k-1;i>=0;i--){plus=plus*p+(u[i]+v[i])%p;minus=minus*p+(u[i]-v[i]+p)%p;}
   for(int i=0;i<k;i++)for(int j=0;j<k;j++)prod[i+j]+=u[i]*v[j];
   for(int i=2*k-2;i>=k;i--){int c=(prod[i]%p+p)%p;for(int j=0;j<k;j++)prod[i-k+j]-=c*mod[j];}
   int z=0;for(int i=k-1;i>=0;i--)z=z*p+(prod[i]%p+p)%p;
   a[x][y]=plus;s[x][y]=minus;m[x][y]=z;if(z==1)iv[x]=y;
  }
  for(int i=1;i<q;i++)assert(iv[i]&&m[i][iv[i]]==1);
 }
 int neg(int x)const{return s[0][x];}
};
