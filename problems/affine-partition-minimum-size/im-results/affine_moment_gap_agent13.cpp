#include <iostream>
#include <cstdint>
#include <cassert>
using namespace std;
void check(int p,int h,int g,int n,int e,int t,bool occupied){
 int inv[64]={},pw[64][64]={};
 for(int a=1;a<p;a++) for(int b=1;b<p;b++) if(a*b%p==1) inv[a]=b;
 int scale=(occupied?p-g:g)*inv[h]%p;
 for(int a=0;a<p;a++){pw[a][0]=1;for(int j=1;j<p;j++)pw[a][j]=pw[a][j-1]*a%p;}
 uint64_t total=0,center=0,pass=0,mask=(1ull<<t)-1;
 while(mask<(1ull<<p)){
  total++;
  int sum=0,labels[64],k=0;uint64_t m=mask;
  while(m){int a=__builtin_ctzll(m);m&=m-1;sum+=a;labels[k++]=a;}
  if(sum%p==0){
   center++;
   int S[64]={},E[64]={};E[0]=1;
   bool good=true;
   for(int j=1;j<n;j++){
    int power=0;for(int i=0;i<k;i++)power+=pw[labels[i]][j];
    S[j]=power*scale%p;
    int v=0;for(int l=1;l<=j;l++)v+=(l%2?1:-1)*E[j-l]*S[l];
    E[j]=((v%p+p)%p)*inv[j]%p;
    if(j>e && E[j]){good=false;break;}
   }
   if(good){pass++;if(pass<10)cout<<"survivor mask "<<mask<<"\n";}
  }
  uint64_t u=mask&-mask,v=mask+u;
  mask=v+(((v^mask)/u)>>2);
 }
 cout<<p<<" "<<h<<" "<<g<<" "<<n<<" "<<e<<" "<<t<<": "<<total<<" "<<center<<" "<<pass<<endl;
}
int main(){
 check(23,2,3,15,5,11,false);
 check(29,2,3,19,8,14,true);
 check(29,2,4,15,5,12,true);
 check(31,2,4,18,7,12,true);
}
