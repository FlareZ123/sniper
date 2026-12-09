// Exact integer finite angle-cover certificate. Input from make_bounds.py.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <utility>
#include <vector>
using namespace std;
using I=int64_t; using W=__int128_t;
int main(){
 int m; I D; if(!(cin>>m>>D)||m!=120||D!=1000000000) return 2;
 vector<I> sn(m/2),cs(m/2),tn(m);
 for(auto&v:sn)if(!(cin>>v))return 2;
 for(auto&v:cs)if(!(cin>>v))return 2;
 for(auto&v:tn)if(!(cin>>v))return 2;
 const int INF=1000000;
 auto ceilProd=[&](I x,I y)->I{return I((W(x)*y+D-1)/D);};
 auto bad=[&](int a,int b,int c,int d){
   // Ear states (x_i,y_i) and (x_{i+1},y_{i+1}); all inputs are lower-bin indices.
   int u=a+1,g=b+1,h=c+1,v=d+1,e=g+h;
   if(2*e>=m||u>=m||v>=m)return true;
   I F=cs[h]+cs[e]-ceilProd(sn[e],tn[u]);
   I G=cs[g]+cs[e]-ceilProd(sn[e],tn[v]);
   return F<=0||G<=0||W(F)*G<W(sn[h])*sn[g];
 };
 vector<pair<int,int>> S;for(int a=0;a<m;a++)for(int b=0;b<m-a;b++)S.emplace_back(a,b);
 const int N=S.size();
 vector<vector<uint16_t>> thr(N,vector<uint16_t>(m,m));
 I edges=0,checks=0;
 // Exact threshold of every bad incoming row. Check monotonicity explicitly.
 for(int j=0;j<N;j++){
   auto[c,d]=S[j];
   for(int a=0;a<m;a++){
     bool seen=false;int t=m-a;
     for(int b=0;b<m-a;b++){
       bool z=bad(a,b,c,d);checks++;
       if(z){edges++;if(!seen){t=b;seen=true;}}
       else if(seen){cerr<<"nonmonotone bad predicate\n";return 3;}
     }
     thr[j][a]=t;
   }
 }
 vector<int> dp(m*m),tmp(m*m),suf(m*m);int best=INF,starts=0;pair<int,int> st;
 for(auto[a,b]:S){
   // Choose the crossing associated to a longest boundary side: x_0>=y_0,
   // x_1<=y_1. With (a h,(a+1) h] bins, these imply a>=b and c<=d.
   if(a<b)continue;
   fill(dp.begin(),dp.end(),INF);
   for(auto[c,d]:S)if(c<=d&&bad(a,b,c,d))dp[c*m+d]=a+b+c+d;
   for(int k=0;k<3;k++){
     for(int x=0;x<m;x++){
       int acc=INF;
       for(int y=m-1;y>=0;y--){acc=min(acc,dp[x*m+y]);suf[x*m+y]=acc;}
     }
     fill(tmp.begin(),tmp.end(),INF);
     for(int j=0;j<N;j++){
       auto[c,d]=S[j];int v=INF;
       for(int x=0;x<m;x++){
         int y=thr[j][x];if(y<m)v=min(v,suf[x*m+y]);
       }
       if(v<INF)tmp[c*m+d]=v+c+d;
     }
     dp.swap(tmp);
   }
   for(auto[c,d]:S)if(bad(c,d,a,b)&&dp[c*m+d]<best){best=dp[c*m+d];st={a,b};}
   starts++;
 }
 cout<<"bins="<<m<<" states="<<N<<" starts="<<starts<<" ordered_pairs="<<checks<<" possible_bad="<<edges<<"\n";
 cout<<"minimum_lower_budget="<<best<<" required_strictly_less_than="<<2*m<<" minimizer_start="<<st.first<<","<<st.second<<"\n";
 if(best<2*m){cerr<<"inconclusive certificate\n";return 1;}
 cout<<"PASS: no all-bad five-cycle with a longest-side transition and total angle 2*pi.\n";
}
