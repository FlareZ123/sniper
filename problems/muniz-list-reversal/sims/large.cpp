// Every union is a certified path in the original game. No converse needed.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
struct DSU {
 vector<int> p;
 DSU(int n):p(n,-1){}
 int find(int a){return p[a]<0?a:p[a]=find(p[a]);}
 void join(int a,int b){a=find(a);b=find(b);if(a==b)return;if(p[a]>p[b])swap(a,b);p[a]+=p[b];p[b]=a;}
};
int main(int argc,char**argv){
 int k=argc>1?atoi(argv[1]):4,lo=argc>2?atoi(argv[2]):9,hi=argc>3?atoi(argv[3]):5*k+3;
 assert((k==3||k==4)&&hi<=5*k+3&&lo>=k+5&&lo<=hi);
 for(int n=lo;n<=hi;n++){
  vector<int> pw(k+2,1);for(int i=1;i<=k+1;i++)pw[i]=pw[i-1]*n;
  int offset=pw[k];DSU d(offset+pw[k+1]); long long valid[2]={},pairs=0,merges=0;
  for(int l=k;l<=k+1;l++){
   int off=l==k?0:offset;vector<int> x(l);
   for(int code=0;code<pw[l];code++){
    int c=code;uint64_t mask=0;bool ok=true;
    for(int i=0;i<l;i++){x[i]=c%n+1;c/=n;if(mask>>(x[i]-1)&1){ok=false;break;}mask|=1ull<<(x[i]-1);}
    if(!ok)continue;valid[l-k]++;
    for(int i=0;i+1<l;i++){
     int a=x[i],b=x[i+1],s=a+b;uint64_t rest=mask^(1ull<<(a-1))^(1ull<<(b-1));
     bool merge=(s<=n&&!(rest>>(s-1)&1));
     if(l==k+1&&merge){int target=(code%pw[i])+(s-1)*pw[i]+(code/pw[i+2])*pw[i+1];d.join(off+code,target);merges++;}
     for(int z=a+1;z<=n&&z<s;z++){
      int w=s-z;
      if(w>n||z==w||(rest>>(z-1)&1)||(rest>>(w-1)&1))continue;
      int delta=z-a;
      if(merge||(delta!=a&&delta!=w&&w!=a&&!(rest>>(delta-1)&1))){
       d.join(off+code,off+code+(z-a)*(pw[i]-pw[i+1]));pairs++;
      }
     }
    }
   }
  }
  long long start=0,bad=0;
  for(int code=0;code<pw[k];code++){
   int c=code,rev=0;uint64_t mask=0;bool ok=true;
   for(int i=0;i<k;i++){int x=c%n;c/=n;rev=rev*n+x;if(mask>>x&1){ok=false;break;}mask|=1ull<<x;}
   if(!ok||!(mask>>(n-1)&1)||code>rev)continue;
   start++;if(d.find(code)!=d.find(rev))bad++;
  }
  long long expected=n;
  for(int j=1;j<k;j++)expected*=n-j;
  assert(valid[0]==expected && valid[1]==expected*(n-k));
  assert(start==expected*k/(2*n));
  cout<<k<<" "<<n<<" "<<valid[0]<<" "<<valid[1]<<" "<<pairs<<" "<<merges<<" "<<start<<" "<<bad<<endl;
  if(bad!=0)return 1;
 }
}
