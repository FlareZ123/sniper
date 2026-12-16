// Focused both-M-only scan, not a proof of exhaustion of hypotheses.
// g++ -O3 -std=c++17 both_m_only_scan_agent9.cpp -o check; ./check 2001 10000
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std; using V=vector<int>;using LL=long long;
bool rep2(int a,int b,int n){if(n<0)return false;int g=gcd(a,b);if(n%g)return false;a/=g;b/=g;n/=g;if(a>b)swap(a,b);if(a==1)return true;if(n>=(a-1)*(LL)(b-1))return true;for(int i=0;i<a&&i*b<=n;++i)if((n-i*b)%a==0)return true;return false;}
bool rep3(int a,int b,int c,int n){if(n<0||n%gcd(gcd(a,b),c))return false;if(c<a)swap(c,a);if(c<b)swap(c,b);for(int i=0;i*c<=n;++i)if(rep2(a,b,n-i*c))return true;return false;}
bool regular(int C,const V&w,const vector<V>&ds){for(int x:w)for(int e:ds[x]){int l=0,r=0;for(int z:w){l+=z%e==0;r+=(C-z)%e==0;}if(l>r)return false;}return true;}
bool no_pair(int C,const V&w){for(int i=0;i<int(w.size());++i)for(int j=i+1;j<int(w.size());++j){int k=0;for(int z:w)k+=rep2(w[i],w[j],C-z);if(k<2)return false;}return true;}
int main(int argc,char**argv){
 assert(argc==3);int lo=atoi(argv[1]),hi=atoi(argv[2]);assert(5<=lo&&lo<=hi&&hi<=100000);
 vector<V>ds(hi+1);for(int i=1;i<=hi;++i)for(int j=i;j<=hi;j+=i)ds[j].push_back(i);
 set<array<int,6>>cases;
 for(int C=lo;C<=hi;++C){int M=C-1;
  for(int u:ds[M])if(u>1&&2*u<C){int X=C-u;
   for(int typ=0;typ<2;++typ){int T=typ?M:X,U=typ?X:M;
    for(int a:ds[T])if(a>1&&2*a<C&&(C-a)%u)
    for(int b:ds[T])if(b>=a&&2*b<C&&(C-b)%u&&rep2(a,b,U))
    for(int c:ds[U])if(c>1&&2*c<C&&(C-c)%u&&rep2(a,c,T)&&rep2(b,c,T)&&rep2(a,c,U)&&rep2(b,c,U)&&!rep3(a,b,c,C-a)&&!rep3(a,b,c,C-b)&&!rep3(a,b,c,C-c)){
     for(int v:ds[M])if(v>1&&2*v<C&&X%v){
      int Y=C-v;if(Y%u==0||Y%v==0||(C-a)%v==0||(C-b)%v==0||(C-c)%v==0||rep3(a,b,c,Y))continue;
      V w={1,a,b,c,u,v};if(!regular(C,w,ds)||!no_pair(C,w))continue;
      array<int,3>t={a,b,c};sort(t.begin(),t.end());if(!cases.insert({C,t[0],t[1],t[2],u,v}).second)continue;
      cout<<C<<" "<<a<<" "<<b<<" "<<c<<" "<<u<<" "<<v<<" gcd_u:"<<gcd(u,a)<<","<<gcd(u,b)<<","<<gcd(u,c)<<","<<gcd(u,v)<<" divM:"<<(M%a==0)<<(M%b==0)<<(M%c==0)<<endl;
     }
    }
   }
  }
 }
 cerr<<"canonical systems="<<cases.size()<<"\n";
}
