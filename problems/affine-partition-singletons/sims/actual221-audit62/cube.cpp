// Exact independent binary centroid masks over F17.
#include <bits/stdc++.h>
using namespace std;
int main(){
 vector<int> counts(1<<16),seen(1<<16);int id=0;
 for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++)for(int d=0;d<17;d++){
  int v[]={a,b,c,d},nz=0,first=0;for(int x:v)if(x){nz++;if(!first)first=x;}
  if(nz<3||first!=1)continue;
  id++;int f[17]={};for(int m=0;m<16;m++){int t=0;for(int j=0;j<4;j++)if(m>>j&1)t+=v[j];f[t%17]|=1<<m;}
  for(int i=0;i<17;i++)for(int j=i+1;j<17;j++){
    int u=f[i]|f[j];if(__builtin_popcount((unsigned)u)<7)continue;
    for(int s=u;s;s=(s-1)&u)if(__builtin_popcount((unsigned)s)>=7&&seen[s]!=id){seen[s]=id;counts[s]++;}
  }
 }
 assert(id==5120);
 set<int>E8,E7;
 for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int v=0;v<2;v++){
   int m=0;for(int x=0;x<16;x++)if((((x>>i)^(x>>j))&1)==v)m|=1<<x;
   E8.insert(m);for(int x=0;x<16;x++)if(m>>x&1)E7.insert(m^(1<<x));
 }
 assert(E8.size()==12&&E7.size()==96);
 int max9=0,max8=0,max7=0,n8=0,n7=0;
 for(int m=0;m<65536;m++){
  int p=__builtin_popcount((unsigned)m),c=counts[m];
  if(p>=9){max9=max(max9,c);assert(c<=2);}
  if(p==8){assert((c>4)==bool(E8.count(m)));if(c>4)n8++;else max8=max(max8,c);}
  if(p==7){assert((c>5)==bool(E7.count(m)));if(c>5)n7++;else max7=max(max7,c);}
 }
 cout<<"FORMS "<<id<<" MAX9 "<<max9<<" MAX8 "<<max8<<" EXCEPTION8 "<<n8<<" MAX7 "<<max7<<" EXCEPTION7 "<<n7<<"\n";
}
