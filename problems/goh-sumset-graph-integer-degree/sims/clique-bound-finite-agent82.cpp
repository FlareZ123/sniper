#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using I=long long;
I dcap(I p,I c,I R){
 if(R<0)return 0;if(R==0)return 1;
 I k=c-1, J=(k-1)/R;
 if(J==0)return p;
 I H=J*k-R*J*(J+1)/2;
 return min(p,1+(k*k-k)/H);
}
I mcap(I p,I c,I w,I K){
 I t=c-K-2;
 if(t>w)return 0;if(t<=0)return p;
 I cap=w*c/t;
 for(I k=1;k<t;k++) cap=min(cap,(w-k)*(c-k)/(t-k));
 I dc=dcap(p,c,w-c+2*K+4);
 if(dc<p)cap=min(cap,(dc+1)/2);
 return min(p,cap);
}
bool prime(int x){if(x<2)return false;for(int d=2;d*d<=x;d++)if(x%d==0)return false;return true;}
int main(int argc,char**argv){
 I maxp=argc>1?atoi(argv[1]):999,num=argc>2?atoi(argv[2]):1,den=argc>3?atoi(argv[3]):20;
 assert(maxp<=100000 && num>0 && den>0 && num<=100000 && den<=100000);
 I total=0,surv=0;vector<I> range;
 for(I p=29;p<=maxp;p++)if(prime(p)){
  I local=0;
  for(I c=max(3LL,(2*num*p+den-1)/den+1);2*c<=(p+6)/2;c++){
   for(I b=max(2LL,(num*p+den-1)/den);b+2*c<=(p+6)/2;b++){
    I lo=max({0LL,b-c,(b-3+1)/2}),hi=min(p-b-4*c+4,den*b*(c-1)/(num*p)-b-2*c+1);
    for(I h=lo;h<=hi;h++){
     I s=b+2*c-1+h;
     if(den*b*(c-1)<num*p*s)continue;
     for(I w=max(0LL,b-h-3);w<=min(b-2,h);w++){
      ++total;I K=h-w,v=b-w-1;
      if(v<=dcap(p,c,K+1)+mcap(p,c,w,K)){
       ++surv;++local;
       cout<<"survivor "<<p<<" "<<b<<" "<<c<<" "<<s<<" "<<h<<" "<<w<<"\n";
       if(num==1 && den==20 && maxp<=999) assert(p-2*b-4*c+6==1 && b>=4 && c>=4);
      }
     }
    }
   }
  }
  if(local){cout<<"p="<<p<<" surviving "<<local<<"\n";range.push_back(p);}
 }
 cerr<<"total "<<total<<" survivors "<<surv<<" primes "<<range.size()<<"\n";
 if(maxp==999 && num==1 && den==20) assert(total==81568 && surv==30 && range.size()==12);
}
