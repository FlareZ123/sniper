#include <array>
#include <vector>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <cassert>
using namespace std;
constexpr int q=17;
int pwr(int a,int n){int s=1;while(n-- >0)s=s*a%q;return s;}
int mod(int a){a%=q;return a<0?a+q:a;}
int main(){
 int pw[q][17];for(int t=0;t<q;t++)for(int a=0;a<17;a++)pw[t][a]=pwr(t,a);
 vector<array<int,3>> roots;
 for(int x=0;x<q;x++)for(int y=x+1;y<q;y++)for(int z=y+1;z<q;z++){
   array<int,3> r{x,y,z};bool rep=true;
   for(int a=1;a<q && rep;a++)for(int b=0;b<q && rep;b++){
      array<int,3> s{(a*x+b)%q,(a*y+b)%q,(a*z+b)%q};sort(s.begin(),s.end());if(s<r)rep=false;
   }
   if(rep)roots.push_back(r);
 }
 assert((roots==vector<array<int,3>>{{0,1,2},{0,1,3},{0,1,4}}));
 for(int k: {3,5,7,9,15}){ // 11,13 by coordinate interchange; 1 by scalar orbit
   vector<pair<int,int>> tests;
   for(int j=1;j<=15;j++){
       int i=(16-(k*j)%16)%16;
       if(i>0 && i+j<=15)tests.push_back({i+j,j});
   }
   sort(tests.begin(),tests.end());
   assert(!tests.empty());
   const auto [e,j0]=tests[0];
   uint64_t count=0,zeros=0,allowed=0,survivors=0;
   for(auto r:roots){
     int Z[q];for(int t=0;t<q;t++)Z[t]=mod((t-r[0])*(t-r[1])*(t-r[2]));
     for(int d=3;d<=e;d++){
       int exp=d-3,n=1;for(int a=0;a<exp;a++)n*=q;
       // Monic normalization for odd j0; j0=2 requires leading coefficient
       // modulo squares, hence additionally the nonsquare representative 3.
       for(int lc: vector<int>(j0%2?vector<int>{1}:vector<int>{1,3}))for(int code=0;code<n;code++){
          count++;
          int c[q]={},coef[8]={}; int tmp=code;
          for(int a=0;a<exp;a++){coef[a]=tmp%q;tmp/=q;}coef[exp]=1;
          bool good=true;
          for(int t=0;t<q;t++) if(Z[t]){
            int h=0;for(int a=exp;a>=0;a--)h=(h*t+coef[a])%q;
            if(!h){good=false;break;}
            c[t]=h*Z[t]*lc%q;
          }
          if(!good)continue;
          zeros++;
          if(j0%2==0){ // check range. If any survive, enumerate signs separately; do not infer impossibility from square constraint alone.
             bool sq=true;for(int t=0;t<q;t++)if(c[t]&&pw[c[t]][8]!=1)sq=false;
             if(sq){allowed++;cerr<<"square-valued survivor\n";return 2;}continue;
          }
          int inv=1;while(inv*j0%16!=1)inv++;
          for(int t=0;t<q;t++)if(c[t])c[t]=pw[c[t]][inv];
          allowed++;
          for(auto [deg,j]:tests){
             if(j==j0)continue;
             for(int a=0;a<=15-deg;a++){
                int s=0;for(int t=0;t<q;t++)s+=pw[t][a]*pw[c[t]][j];
                if(s%q){good=false;break;}
             }
             if(!good)break;
          }
          if(good){survivors++;cout<<"SURVIVOR "<<k<<" ";for(int t=0;t<q;t++)cout<<c[t]<<",";cout<<"\n";}
       }
     }
   }
   cout<<"k="<<k<<" min_deg="<<e<<" j0="<<j0<<" candidates="<<count<<" exact3zeros="<<zeros<<" range="<<allowed<<" survivors="<<survivors<<"\n";
 }
}
