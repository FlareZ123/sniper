#include <iostream>
#include <numeric>
#include <algorithm>
#include <set>
#include <tuple>
using namespace std;
using ll=long long;
bool two(int U,int V,int r,int t){
    if(U>V) swap(U,V); int d=V-U;
    return (d>=2*r-2*t+2 && d<=2*t && V<=2*r) || (d>0 && d+max(r,U)<2*t);
}
bool three1(int U,int V,int r,int t){
    return 3*r<=5*t-2 && U<=2*r+t-1 && V<=3*t-2 && U-V>=2*r-3*t+2 && U-V<=3*t-r-1;
}
bool three(int U,int V,int r,int t){return three1(U,V,r,t)||three1(V,U,r,t);}
bool star(int a,int b,int u,int v,int r,int t,int extra_d=0, bool q0=false){
    for(int m=0;m<=(extra_d?1:0);++m){
       for(int shift=-3;shift<=3;++shift){
           int U=u-m*extra_d+shift*b,V=v+m*extra_d-shift*a;
           if(two(U,V,r,t))return true;
           U+=u; V+=v;
           if(three(U,V,r,t))return true;
           if(q0 && extra_d>=t && 2*r>=U && r+V-U>=2*extra_d-2*t && r+extra_d-t+V-U<=2*t-2)return true;
           if(q0 && extra_d>=t && 2*r>=V && r+U-V>=2*extra_d-2*t && r+extra_d-t+U-V<=2*t-2)return true;
       }
    }
    return false;
}
int main(int argc,char**argv){
    int lo=argc>1?atoi(argv[1]):5,hi=argc>2?atoi(argv[2]):50;
    for(int k=lo;k<=hi;++k){
       int t=k-1, Dmax=5*k*k-(k%2?2*k+2:k+1);
       ll reps=0,gaps=0,repfail=0,gapfail=0;set<tuple<int,int,int>> remains;
       for(int a=k;(2*t-1)*a+t<=Dmax;++a){
           for(int b=a+1;(t-1)*a+t*b<=Dmax;++b){
              if(gcd(a,b)!=1) continue;
              // Canonical integer representation D=a*u+b*v with 0<=v<a.
              // For each v, iterate u such that minimum<=D<=maximum.
              int mn=(t-1)*a+t*b;
              for(int v=0;v<a;++v){
                 int start=mn-b*v; int umin=start>=0?(start+a-1)/a:start/a;
                 for(int u=umin;a*u+b*v<=Dmax;++u){
                    int D=a*u+b*v;
                    if(u>=0 && (a<2*t || u>=v))continue;
                    for(int r=t;r<a && (t-1)*a+r*b<=D;++r){
                       if(u>=0){
                           ++reps;int d=v-u;
                           int P=r/d,Q=(a-1-r)/d;
                           if(t>a-P*d || t>(Q+1)*d || u+d*(v/d)>=a || v+d*(u/d)>=a)continue;
                           if(star(a,b,u,v,r,t,d,Q==0))continue;
                           ++repfail;
                       } else {
                           ++gaps;
                           if(star(a,b,u,v,r,t))continue;
                           ++gapfail;
                       }
                       remains.emplace(D,a,b);
                    }
                 }
              }
           }
       }
       cout<<k<<" rep "<<reps<<" gap "<<gaps<<" remaining "<<repfail<<" "<<gapfail<<" triples "<<remains.size()<<"\n";
       for(auto [D,a,b]:remains)cout<<"  "<<D<<" "<<a<<" "<<b<<"\n";
    }
}
