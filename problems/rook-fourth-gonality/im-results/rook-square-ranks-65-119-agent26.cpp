// Exact integer partition certificate for 25 uniform ranks in the next two
// square-rook bands. Compile g++ -O3 -std=c++17 (do NOT disable assertions).
#include <bits/stdc++.h>
using namespace std; using ll=long long; using P=pair<ll,ll>; constexpr ll D=720720;
ll tri(ll t){return t*(t+1)/2;}
ll comb3(ll a){return a*(a-1)*(a-2)/6;}
ll cd(ll a,ll b){assert(b>0);return a>=0?(a+b-1)/b:a/b;}
int tscore(int c){int t=0;while(tri(t+1)<=c)++t;return t;}
pair<P,int> threshold(int c){
 int t=tscore(c),h=c-tri(t),k=t+1;
 P a=h==0?P{D*(t-1),0}:P{D*t,D*(h-t-1)};
 assert(D%k==0);
 P b{D*c/k+D*k/2-D,-D*k/2};
 int N=cd(k*(k+1),k*(k+1)-2*c);
 if(a.first==b.first)return {min(a,b),N};
 P lo=min(a,b),hi=max(a,b);
 N=max<ll>(N,cd(lo.second-hi.second,hi.first-lo.first));
 return {lo,N};
}
array<int,3> target(int r){
 int k=0;while(comb3(k+3)-1<r)++k;
 int R=INT_MAX,s0=-1;
 for(int s=0;s<=k+1;s++){int x=comb3(k+3)-s*(k+2)+tri(s)-1;if(x>=r&&x<R){R=x;s0=s;}}
 return {k,s0,R-r+1};
}
ll exact_thresh(int n,int c){
 int t=tscore(c),h=c-tri(t);ll a=h==0?n*(t-1):n*t+h-t-1;
 for(int l=1;l<=n;l++)a=min(a,cd(2LL*n*c+(n-1LL)*l*l-2LL*n*l,2*l));
 return a;
}
struct Poly{ll a,b,c;};
int main(int argc,char**argv){
 const map<int,vector<int>> exceptions={{65,{24,18,12,7,4,1}},{68,{24,19,13,8,4,1}},{73,{24,20,14,9,5,2}},{79,{24,21,15,10,6,3,1}}};
 vector<int> ranks={65,68,69,70,73,74,75,76,79,80,81,82,83,102,103,104,108,109,110,111,115,116,117,118,119};
 if(argc==2){int r=atoi(argv[1]);assert(find(ranks.begin(),ranks.end(),r)!=ranks.end());ranks={r};}
 for(int r:ranks){
  auto [k,s,h]=target(r);int N=max(19,(int)tri(k+1)+1);
  vector<P> th(r+2);
  for(int c=1;c<=r+1;c++){auto [v,n]=threshold(c);th[c]=v;N=max(N,n);}
  vector<Poly> coeff;ll bad=0,sym=0;vector<int> part;
  auto dfs=[&](auto&&self,int left,int slots,int mx,P z,ll sa,ll sb)->void{
   if(!left){
    int p=part.size();
    Poly q{z.first-k*D,z.second-(p-1)*z.first+sa-z.first+s*D,-(p-1)*z.second+sb-z.second+h*D};
    sym++;
    if(exceptions.count(r)&&part==exceptions.at(r)){bad++;return;}
    assert(tie(q.a,q.b,q.c)>tuple(0LL,0LL,0LL));coeff.push_back(q);return;
   }
   if(!slots||left>slots*mx)return;
   int i=part.size();
   for(int c=min(left,mx);c>=cd(left,slots);c--){
    P v=th[c];v.first+=i*D;P nz=max(v,z);
    part.push_back(c);self(self,left-c,slots-1,c,nz,sa+nz.first,sb+nz.second);part.pop_back();
   }
  };
  dfs(dfs,r+1,k+1,r+1,{0,0},0,0);
  assert(bad==exceptions.count(r));
  while(!all_of(coeff.begin(),coeff.end(),[&](Poly q){return q.a>=0&&2*q.a*N+q.b>=0&&q.a*N*N+q.b*N+q.c>0;}))++N;
  ll finite=0,fail=0;int maxfailn=0;
  for(int n=19;n<N;n++){
   ll d=1LL*k*n*n-s*n-h;int maxp=1;
   while(maxp<n&&1LL*maxp*(2*n-maxp-1)*n/2<=d)maxp++;
   vector<ll> cs(r+2);
   for(int c=1;c<=r+1;c++)cs[c]=exact_thresh(n,c);
   auto go=[&](auto&&self,int left,int slots,int mx,ll z,ll ss)->void{
    if(!left){
     finite++;
     if(ss+(n-(int)part.size())*z<=d){
      assert(exceptions.count(r)&&part==exceptions.at(r));assert(n>=((r==65)?19:21));
      fail++;maxfailn=n;
     }
     return;
    }
    if(!slots||left>slots*mx)return;
    int i=part.size();
    for(int c=min(left,mx);c>=cd(left,slots);c--){
     ll nz=max(z,cs[c]+n*i);part.push_back(c);
     self(self,left-c,slots-1,c,nz,ss+nz);part.pop_back();
    }
   };
   go(go,r+1,maxp,r+1,0,0);
  }
  cout<<r<<" k="<<k<<" s="<<s<<" h="<<h<<" N="<<N<<" symbolic="<<sym<<" finite="<<finite<<" fail="<<fail<<" maxfailn="<<maxfailn<<endl;
 }
}
