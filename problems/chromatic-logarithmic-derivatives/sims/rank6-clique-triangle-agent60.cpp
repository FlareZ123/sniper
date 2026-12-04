// Reuses Agent23's independently counted rank <=3 component catalogue and
// outward-rounded interval moments. The new DP charges d-1, not d, for
// each positive-rank block, accounting for edge clique sums.
#define main agent23_original_main
#include "rank6-block-dp-agent23.cpp"
#undef main

constexpr int BUDGET=48; // n<=50 gives d<=49 and sum(d_i-1)<=48.
ll newnodes=0,newleaves=0,newslack=numeric_limits<ll>::max();
int newdepth=0;
Result clique_bound(int a,int b){
 Powers x(a),y(b);Grid env,tri,dp;
 for(auto &row:env)row.fill(BAD);
 for(auto &row:dp)row.fill(BAD);
 for(auto &row:tri)row.fill(BAD);
 ll triS=4*T*T-I(4)*T*T*Q*Q/((Q+a)*(Q+a));
 // Round the lower bound down; S_triangle=1-(1+z)^(-2).
 triS-=1;
 for(const auto &h:profiles){
  assert(h.r>=1&&h.r<=3&&h.d>=2);
  const int w=h.d-1;
  if(w>BUDGET+1)continue;
  auto p=eval(h,x),q=eval(h,y);
  ll delta=q.hi-p.lo;assert(delta>=0);
  ll e=4*max(p.E,q.E)+delta*delta-4*T*T*w;
  if(w<=BUDGET)env[h.r][w]=max(env[h.r][w],e);
  if(h.r>=2 && h.h[2]<choose(h.r+1,2)){
   tri[h.r-1][w-1]=max(tri[h.r-1][w-1],e+4*T*T-triS);
  }
 }
 // Seed with an ordinary root; every subsequent piece is attached at a clique.
 for(int r=1;r<=3;r++)for(int w=1;w<=BUDGET;w++)dp[r][w]=env[r][w];
 for(int r=1;r<=R;r++)for(int w=0;w<=BUDGET;w++)
  for(int s=1;s<=min(r,3);s++)for(int k=1;k<=w;k++)
   if(dp[r-s][w-k]!=BAD){
    ll u=max(env[s][k],tri[s][k]);
    if(u!=BAD)dp[r][w]=max(dp[r][w],u+dp[r-s][w-k]);
   }
 Result ans{BAD,-1};
 for(int w=0;w<=BUDGET;w++)if(dp[R][w]!=BAD&&dp[R][w]-4*T*T>ans.bound)
  ans={dp[R][w]-4*T*T,w};
 assert(ans.d>=0);
 return ans;
}
void clique_certify(int a,int b,int dep){
 ++newnodes;newdepth=max(newdepth,dep);
 auto x=clique_bound(a,b);
 I lhs=I(x.bound)*(Q-a)*(Q-a),rhs=I(4)*T*T*Q*Q;
 if(lhs<rhs){
  ++newleaves;ll sl=(rhs-lhs)*1024/rhs;newslack=min(newslack,sl);
  cout<<"CLIQUE PASS "<<a<<" "<<b<<" "<<x.d<<" "<<x.bound<<" "<<sl<<endl;return;
 }
 if(b-a<=1){cerr<<"CLIQUE INCONCLUSIVE "<<a<<" "<<b<<" "<<x.d<<" "<<x.bound<<endl;exit(1);}
 int m=(a+b)/2;clique_certify(a,m,dep+1);clique_certify(m,b,dep+1);
}
int main(){
 for(int d=2;d<=D;d++){P h{};for(int j=0;j<d;j++)h[j]=1;add(1,d,h);}
 for(int c=3;c<=4;c++){
  size_t before=profiles.size();theta(c,0,1,0);
  assert(profiles.size()-before==size_t(partitions(c,D+c-1-2*c)+partitions(c-1,D+c-1-(2*c-1))));
  cout<<"THETA "<<c<<" "<<profiles.size()-before<<endl;
 }
 // A rank-three block costs at most 46: the remaining total rank three
 // requires cost >=2 (simple connected positive-rank factors).
 Kernel(3,{{0,1},{0,2},{0,2},{1,2},{1,2}},49).run();
 vector<pair<int,int>> e;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)e.emplace_back(i,j);
 Kernel(4,e,49).run();
 cout<<"TOTAL "<<profiles.size()<<endl;
 clique_certify(0,Q,0);
 cout<<"CLIQUE DONE "<<newnodes<<" "<<newleaves<<" "<<newdepth<<" "<<newslack<<endl;
}
