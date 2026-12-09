#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint32_t;
struct Game {
 int n; Mask all; vector<Mask> adj;
 explicit Game(const vector<int>& parts) : n(2*accumulate(parts.begin(),parts.end(),0)), all((Mask(1)<<n)-1),adj(n){
  int N=n/2; vector<int> p;
  for(int i=0;i<(int)parts.size();++i) for(int j=0;j<parts[i];++j)p.push_back(i);
  for(int a=0;a<n;++a)for(int b=a+1;b<n;++b)
   if((a%N==b%N && a/N!=b/N)||(a/N==b/N && p[a%N]!=p[b%N])){adj[a]|=Mask(1)<<b;adj[b]|=Mask(1)<<a;}
 }
 Mask targets(Mask blue,Mask white) const {
  Mask add=0;
  for(Mask v=blue;v;v&=v-1){Mask w=adj[__builtin_ctz(v)]&white;if(w && !(w&(w-1)))add|=w;}
  return add;
 }
 vector<Mask> components(Mask w) const {
  vector<Mask> c;while(w){Mask a=w&-w, f=a;while(f){Mask next=0;for(Mask x=f;x;x&=x-1)next|=adj[__builtin_ctz(x)];f=next&w&~a;a|=f;}c.push_back(a);w&=~a;}return c;
 }
 // Enumerate all nonempty partial sequences of forces in a fixed selected union.
 int best_after(Mask b,Mask u,const vector<int>& d,vector<uint32_t>& seen,uint32_t stamp) const {
  int best=n+1;vector<Mask> stack;
  for(Mask t=targets(b,u);t;t&=t-1)stack.push_back(b|(t&-t));
  while(!stack.empty()){
   Mask s=stack.back();stack.pop_back();if(seen[s]==stamp)continue;seen[s]=stamp;
   best=min(best,d[s]);if(best==0)return 0;
   for(Mask t=targets(s,u&~s);t;t&=t-1)stack.push_back(s|(t&-t));
  }
  return best;
 }
 vector<int> solve() const {
  vector<int> d0(all+1),d1(all+1),dz(all+1);vector<uint32_t> seen(all+1);uint32_t stamp=0;
  for(Mask b=all;b-->0;){Mask w=all^b;int a0=n,a1=n,az=n;
   for(Mask t=w;t;t&=t-1){Mask s=b|(t&-t);a0=min(a0,1+d0[s]);a1=min(a1,1+d1[s]);az=min(az,1+dz[s]);}
   for(Mask t=targets(b,w);t;t&=t-1){Mask s=b|(t&-t);a0=min(a0,d0[s]);a1=min(a1,d1[s]);az=min(az,dz[s]);}
   auto c=components(w);vector<int> h;
   for(Mask u:c){
    // q=0 can reoffer the current target component after each force.
    for(Mask t=targets(b,u);t;t&=t-1)a0=min(a0,d0[b|(t&-t)]);
    h.push_back(best_after(b,u,d1,seen,++stamp));
   }
   for(int i=0;i<(int)c.size();++i)for(int j=i+1;j<(int)c.size();++j)if(h[i]<=n&&h[j]<=n){
    int a=best_after(b,c[i]|c[j],d1,seen,++stamp);a1=min(a1,max({h[i],h[j],a}));
   }
   d0[b]=a0;d1[b]=a1;dz[b]=az;
  }return {d0[0],d1[0],dz[0]};
 }
};
uint64_t cases=0, states=0;
void partitions(int rem,int lo,vector<int>& p){
 if(!rem){if(p.size()<2)return;int N=accumulate(p.begin(),p.end(),0), M=p.back();int e0=min(N,2*(N-M)),e1=N-(N>=3 && N-M==1);
  Game g(p);auto r=g.solve();if(r!=vector<int>{e0,e1,e1}){cerr<<"FAIL ";for(int a:p)cerr<<a<<",";cerr<<" got "<<r[0]<<","<<r[1]<<","<<r[2]<<" expected "<<e0<<","<<e1<<"\n";exit(1);}++cases;states+=uint64_t(1)<<(2*N);return;}
 for(int x=lo;x<=rem;++x){p.push_back(x);partitions(rem-x,x,p);p.pop_back();}
}
int main(){for(int N=2;N<=8;++N){vector<int> p;partitions(N,1,p);cout<<"N="<<N<<" cumulative graphs="<<cases<<" states="<<states<<"\n";}cout<<"PASS\n";}
