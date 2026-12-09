// Exact profile dynamic program, including the nonpath maximum and norm checks.
// g++ -O3 -std=c++17 fort_exact_agent4.cpp -o fort_exact && ./fort_exact 159
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <map>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using U=__uint128_t;
using V=array<U,4>;
struct Candidate{V x;int i,j,k;};
U add(U x,U y){U z;if(__builtin_add_overflow(x,y,&z))throw overflow_error("addition");return z;}
U mul(U x,U y){U z;if(__builtin_mul_overflow(x,y,&z))throw overflow_error("multiplication");return z;}
string fmt(U x){if(!x)return "0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
// Increasing S, strictly decreasing D. Query suffix maximum D.
struct Skyline{
 map<U,U> m;
 bool covers(U s,U d)const{auto it=m.lower_bound(s);return it!=m.end()&&it->second>=d;}
 void add(U s,U d){auto it=m.lower_bound(s);if(it!=m.end()&&it->second>=d)return; if(it!=m.end()&&it->first==s)it=m.erase(it);while(it!=m.begin()){auto prev=std::prev(it);if(prev->second>d)break;m.erase(prev);}m.emplace_hint(it,s,d);}
};
vector<Candidate> prune(vector<Candidate>&a){
 // Sort P descending, then Q,S,D descending. Any dominator precedes its dominated point.
 sort(a.begin(),a.end(),[](auto const&x,auto const&y){return x.x>y.x;});
 vector<U> q;q.reserve(a.size());for(auto&c:a)q.push_back(c.x[1]);sort(q.begin(),q.end(),greater<U>());q.erase(unique(q.begin(),q.end()),q.end());
 vector<Skyline> bit(q.size()+1);vector<Candidate> r;
 for(auto&c:a){auto&x=c.x;size_t i=lower_bound(q.begin(),q.end(),x[1],greater<U>())-q.begin()+1;bool dominated=false;for(size_t z=i;z;z-=z&-z){if(bit[z].covers(x[2],x[3])){dominated=true;break;}}
 if(dominated)continue;r.push_back(c);for(size_t z=i;z<bit.size();z+=z&-z)bit[z].add(x[2],x[3]);}
 return r;
}
struct Record{V x;string witness;};
cpp_int big(U x){return (cpp_int((uint64_t)(x>>64))<<64)+(uint64_t)x;}
cpp_int powi(cpp_int a,int n){cpp_int r=1;while(n){if(n&1)r*=a;n>>=1;if(n)a*=a;}return r;}
const cpp_int lo("132471795724474"),hi("132471795724475"),S("100000000000000");
// Upper rational interval evaluation of weighted norm squared.
cpp_int normNumer(V x){auto a=big(x[0]),b=big(x[1]),c=big(x[2]);return a*a*S*S+b*b*lo*S+c*c*lo*lo;}
bool normCheck(cpp_int num,int n,int boundNum,int boundDen){return cpp_int(boundDen)*(2*hi*lo*lo+S*S*S)*num*powi(S,2*n)<cpp_int(boundNum)*powi(lo,2*n+5);}
bool gCheck(U g,int n){return big(g)*powi(S*10000,n)<=powi(lo*9961,n);}
int main(int argc,char**argv){int N=argc>1?stoi(argv[1]):159;assert(N>=3&&N<=200);assert(lo*lo*lo-lo*S*S-S*S*S<0);assert(hi*hi*hi-hi*S*S-S*S*S>0);
 vector<vector<Record>> R(N+1),F(N+1),F2(N+1),RB(N+1);F[0].push_back({{1,0,0,0},""});vector<U> path(N+1);path[1]=path[2]=path[3]=1;
 auto start=chrono::steady_clock::now();cout<<"n,M,path,nonpath,root_front,branch_front,forest_front,raw,witness,nonpath_witness\n";
 bool passNorm=true,passG=true,passUnique=true;
 for(int n=1;n<=N;n++){
  vector<Candidate> c;for(int j=0;j<(int)F[n-1].size();j++){auto [p,q,s,d]=F[n-1][j].x;c.push_back({{add(p,q),p,s,d},0,j,0});}
  for(auto&a:prune(c))R[n].push_back({a.x,"("+F[n-1][a.j].witness+")"});
  // Branched rooted trees: either >=2 children at root, or unary prefix.
  c.clear();for(int j=0;j<(int)F2[n-1].size();j++){auto[p,q,s,d]=F2[n-1][j].x;c.push_back({{add(p,q),p,s,d},2,j,0});}
  U nonpath=0;string npwit;
  for(int j=0;j<(int)RB[n-1].size();j++){auto[a,b,c0,d]=RB[n-1][j].x;U a0=add(b,c0);c.push_back({{a0,c0,a,d},1,j,0});U m=add(a0,d);if(m>nonpath){nonpath=m;npwit="("+RB[n-1][j].witness+")";}}
  for(auto&a:prune(c)){auto &w=(a.i==1?RB[n-1]:F2[n-1])[a.j].witness;RB[n].push_back({a.x,"("+w+")"});}
  U best=0;string wit;for(auto&r:R[n])if(add(r.x[0],r.x[3])>best){best=add(r.x[0],r.x[3]);wit=r.witness;}
  if(n>=4)path[n]=add(path[n-2],path[n-3]);assert(best==max(path[n],nonpath));
  if(n<=76){U G=0;for(auto&r:R[n])G=max(G,add(r.x[1],r.x[2]));if(!gCheck(G,n)){cerr<<"G FAIL n="<<n<<" G="<<fmt(G)<<"\n";passG=false;}}
  if(n>=77){cpp_int a=0,b=0;for(auto&r:R[n])a=max(a,normNumer(r.x));for(auto&r:RB[n])b=max(b,normNumer(r.x));bool ok1=normCheck(a,n,100001,100000),ok2=normCheck(b,n,999,1000);if(!ok1||!ok2){cerr<<"NORM FAIL n="<<n<<" all="<<ok1<<" branch="<<ok2<<"\n";passNorm=false;}}
  if(n>=82&&nonpath>=path[n]){cerr<<"UNIQUE FAIL "<<n<<"\n";passUnique=false;}
  // Aggregate forests: remove any one child; use monotone combination.
  vector<Candidate> front;size_t raw=0;for(int i=1;i<=n;i++){
    // Before allowing a single child, preserve the >=2-child frontier.
    if(i==n){front=prune(front);for(auto&v:front)F2[n].push_back({v.x,R[v.i][v.j].witness+F[n-v.i][v.k].witness});}
    for(int j=0;j<(int)R[i].size();j++){
     auto[a,b,c,d]=R[i][j].x;
     for(int k=0;k<(int)F[n-i].size();k++){
      auto[p,q,s,e]=F[n-i][k].x;front.push_back({{mul(p,c),add(mul(q,c),mul(p,b)),add(s,a),add(add(e,d),mul(s,a))},i,j,k});raw++;
     }
    }
    if(front.size()>200000)front=prune(front);
  }
  front=prune(front);for(auto&v:front)F[n].push_back({v.x,R[v.i][v.j].witness+F[n-v.i][v.k].witness});
  cout<<n<<","<<fmt(best)<<","<<fmt(path[n])<<","<<fmt(nonpath)<<","<<R[n].size()<<","<<RB[n].size()<<","<<F[n].size()<<","<<raw<<","<<wit<<","<<npwit<<endl;
  if(n%10==0)cerr<<n<<" "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" s\n";
 }
 cerr<<"G="<<passG<<" NORM="<<passNorm<<" UNIQUE="<<passUnique<<"\n";
 if(!passG||!passNorm||!passUnique)return 1;
}
