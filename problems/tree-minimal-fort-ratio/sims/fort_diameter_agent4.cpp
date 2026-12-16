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

// R_h[n] dominates exactly the profiles of rooted trees of height >=h.
int main(int argc,char**argv){int N=argc>1?stoi(argv[1]):81;assert(N>=5&&N<=100);
 vector<vector<Record>> R[6];for(auto&v:R)v.resize(N+1);vector<vector<Record>> F(N+1);F[0].push_back({{1,0,0,0},""});
 auto start=chrono::steady_clock::now();cout<<"n,M,diameter_ge_5,root_front,h5_front\n";
 for(int n=1;n<=N;n++){
  vector<Candidate> c;for(int j=0;j<(int)F[n-1].size();j++){auto [p,q,s,d]=F[n-1][j].x;c.push_back({{add(p,q),p,s,d},0,j,0});}
  for(auto&a:prune(c))R[0][n].push_back({a.x,""});if(n>=2)R[1][n]=R[0][n];
  for(int h=2;h<=5;h++){
   vector<Candidate> front;
   for(int i=h;i<n;i++){
    for(int j=0;j<(int)R[h-1][i].size();j++){
     auto[a,b,c0,d]=R[h-1][i][j].x;
     for(int k=0;k<(int)F[n-1-i].size();k++){
      auto[p,q,s,e]=F[n-1-i][k].x;U P=mul(p,c0),Q=add(mul(q,c0),mul(p,b));front.push_back({{add(P,Q),P,add(s,a),add(add(e,d),mul(s,a))},i,j,k});
     }
    }
    if(front.size()>200000)front=prune(front);
   }
   for(auto&a:prune(front))R[h][n].push_back({a.x,""});
  }
  U best=0,best5=0;for(auto&r:R[0][n])best=max(best,add(r.x[0],r.x[3]));for(auto&r:R[5][n])best5=max(best5,add(r.x[0],r.x[3]));
  vector<Candidate> front;for(int i=1;i<=n;i++){
    for(int j=0;j<(int)R[0][i].size();j++){
     auto[a,b,c0,d]=R[0][i][j].x;for(int k=0;k<(int)F[n-i].size();k++){
      auto[p,q,s,e]=F[n-i][k].x;front.push_back({{mul(p,c0),add(mul(q,c0),mul(p,b)),add(s,a),add(add(e,d),mul(s,a))},i,j,k});
     }
    }
    if(front.size()>200000)front=prune(front);
  }
  for(auto&a:prune(front))F[n].push_back({a.x,""});
  cout<<n<<","<<fmt(best)<<","<<fmt(best5)<<","<<R[0][n].size()<<","<<R[5][n].size()<<endl;
  if(n%10==0)cerr<<n<<" "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" s\n";
 }
}
