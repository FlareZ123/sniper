#include <algorithm>
#include <bitset>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
int F(int m){return (m+1)*(m+1)/4+1;}
int Q(int c,int C){c=max(0,c);int q=c/C,s=c%C;return 1+(C-s)*(F(q)-1)+s*(F(q+1)-1);}
struct Bin{vector<int> xs;int capacity;};
template<size_t N> struct Solver{
 using BS=bitset<N>;
 vector<int> orders,strides,modK;int M=1,rank=0,target,cap,grade,m,v,t;BS full;vector<Bin> bins;vector<int> remaining;
 vector<vector<BS>> mask;vector<vector<int>> shifts,wraps;
 vector<int> parity,hyper,picked,invols,cost,chi,gs; vector<BS> zmask,degmask; int soc=0;int ti;vector<vector<int>> low;int budget;long long nodes=0;bool stop=false;long long maxnodes=100000000;
 Solver(vector<int> g,int tt,int mm,int vv,int cc,vector<int> chi,vector<int> costs,int bound):target((mm-vv)/2),cap(cc),grade(tt),m(mm),v(vv),budget(bound){this->chi=chi;gs=g;int qidx=-1;for(int i=0;i<(int)g.size();i++)if(g[i]==tt){qidx=i;break;}assert(qidx>=0);ti=qidx;
 for(int i=0;i<(int)g.size();i++){int q=1<<g[i];strides.push_back(M);orders.push_back(q);modK.push_back(q/2);if(i==qidx)t=M*q/2;M*=q;++rank;}assert(M==N);for(int i=0;i<M;i++)full.set(i);
 mask.resize(rank);shifts.resize(rank);wraps.resize(rank);for(int i=0;i<rank;i++){int q=orders[i],s=strides[i];for(int j=0;j<q;j++){BS b;for(int x=0;x<M;x++)if((x/s)%q<q-j)b.set(x);mask[i].push_back(b);shifts[i].push_back(j*s);wraps[i].push_back((q-j)*s);}}
 vector<vector<int>> values(M);for(int x=1;x<M;x++){int c=coset(x);if(c&&x<add(x,t))values[c].push_back(x);if(x==neg(x))invols.push_back(x);}
 for(int c=1;c<M;c++)if(!values[c].empty()){int d=coset(neg(c));if(c>d)continue;Bin b;b.capacity=c==d?1:2;for(int x:values[c])if(c!=d||x<=canonical(neg(x)))b.xs.push_back(x);bins.push_back(b);}
 cost.resize(M);
 for(int x=0;x<M;x++){int z=0;for(int j=0;j<rank;j++)z+=chi[j]*((x/strides[j])%orders[j])*(16/orders[j]);cost[x]=costs[z%16];}for(int x=0;x<M;x++)assert(cost[x]==cost[neg(x)]);
 for(auto&b:bins){sort(b.xs.begin(),b.xs.end(),[&](int x,int y){return cost[x]!=cost[y]?cost[x]<cost[y]:x<y;});}
 sort(bins.begin(),bins.end(),[&](const Bin&a,const Bin&b){return cost[a.xs[0]]!=cost[b.xs[0]]?cost[a.xs[0]]<cost[b.xs[0]]:a.xs[0]<b.xs[0];});
 prepare();
 parity.resize(M);for(int x=0;x<M;x++){int z=0;for(int j=0;j<rank;j++)if((x/strides[j])%2)z|=1<<j;parity[x]=z;}hyper.assign(1<<rank,0);
 for(int q:orders)soc+=q-1;
 degmask.resize(soc+1);for(int x=0;x<M;x++){int d=0;for(int j=0;j<rank;j++)d+=x/strides[j]%orders[j];for(int k=d;k<=soc;k++)degmask[k].set(x);}
 for(int b=1;b<M;b*=2){BS Z;for(int x=0;x<M;x++)if(x&b)Z.set(x);zmask.push_back(Z);}
 
 }
 void prepare(){
 low.assign(bins.size()+1,vector<int>(target+1,1000000000));low.back()[0]=0;
 for(int i=(int)bins.size()-1;i>=0;i--)for(int k=0;k<=target;k++)for(int n=0;n<=min(k,bins[i].capacity);n++)low[i][k]=min(low[i][k],low[i+1][k-n]+n*cost[bins[i].xs[0]]);
 remaining.resize(bins.size()+1);for(int i=(int)bins.size()-1;i>=0;i--)remaining[i]=remaining[i+1]+bins[i].capacity;
 }
 int coset(int x){int c=0;for(int i=0;i<rank;i++)c+=((x/strides[i])%modK[i])*strides[i];return c;}
 int add(int x,int y){int z=0;for(int i=0;i<rank;i++)z+=(((x/strides[i])%orders[i]+(y/strides[i])%orders[i])%orders[i])*strides[i];return z;}
 int neg(int x){int z=0;for(int i=0;i<rank;i++)z+=((orders[i]-(x/strides[i])%orders[i])%orders[i])*strides[i];return z;}
 int canonical(int x){return min(x,add(x,t));}
 int canonblock(int x){x=canonical(x);int y=canonical(neg(x));int a=coset(x),b=coset(y);return a<b?x:b<a?y:min(x,y);}
 vector<int> block_orbits(){
  vector<int> reps,seen(M);vector<vector<int>> gen;
  for(int i=0;i<rank;i++)for(int u=3;u<orders[i];u+=2)if(chi[i]*(u-1)%orders[i]==0)gen.push_back({i,i,u});
  for(int i=0;i<rank;i++)for(int j=0;j<rank;j++)if(i!=j){int k=1<<max(gs[i]-gs[j],0),d=1<<max(gs[j]-gs[i],0);for(int l=1;l<(1<<min(gs[i],gs[j]));l++)if((j!=ti||gs[i]<gs[j]||l%2==0)&&chi[i]*d*l%orders[j]==0)gen.push_back({i,j,k*l});}
  for(auto& bin:bins)for(int x:bin.xs)if(!seen[x]){reps.push_back(x);seen[x]=1;vector<int> q={x};for(size_t z=0;z<q.size();z++)for(auto&g:gen){int a=q[z],i=g[0],j=g[1],h=g[2],ai=a/strides[i]%orders[i],aj=a/strides[j]%orders[j];int y=a-ai*strides[i]+((i==j?ai*h:ai+h*aj)%orders[i])*strides[i];y=canonblock(y);assert(cost[y]==cost[x]);if(!seen[y]){seen[y]=1;q.push_back(y);}}}
  return reps;
 }
 bool solve(){auto original=bins;auto reps=block_orbits();
  for(int x:reps){if(cost[x]>budget)continue;bins.clear();int c=coset(x);for(auto b:original){if(coset(b.xs[0])==c)--b.capacity;if(!b.capacity)continue;b.xs.erase(remove_if(b.xs.begin(),b.xs.end(),[&](int y){return cost[y]<cost[x];}),b.xs.end());if(!b.xs.empty())bins.push_back(b);}prepare();if(cost[x]+low[0][target-1]>budget)continue;BS A,AA;A.set(0);if(!addcap(x))continue;BS P;P.set(0);P.set(t);P^=translate(P,x);if(algebra(P,1)&&update(A,x,1,AA)&&dfs(0,1,AA,cost[x],P))return true;remcap(x);
  }return false;
 }
 BS translate(BS v,int x){for(int i=0;i<rank;i++){int j=(x/strides[i])%orders[i];if(!j)continue;const BS&b=mask[i][j];v=((v&b)<<shifts[i][j])|((v&~b)>>wraps[i][j]);}return v;}
 bool addcap(int x){int p=parity[x],q=parity[add(x,t)];for(int h=1;h<(1<<rank);h++){int z=!__builtin_parity(h&p);z+=!__builtin_parity(h&q);if(hyper[h]+z>cap)return false;}for(int h=1;h<(1<<rank);h++)hyper[h]+=!__builtin_parity(h&p)+!__builtin_parity(h&q);picked.push_back(x);return true;}
 void remcap(int x){int p=parity[x],q=parity[add(x,t)];for(int h=1;h<(1<<rank);h++)hyper[h]-=!__builtin_parity(h&p)+!__builtin_parity(h&q);picked.pop_back();}
 bool update(BS A,int x,int n,BS&AA){BS B=A|translate(A,x);AA=B|translate(B,add(x,t));int size=AA.count();if(size+F(m-2*n)-1>=min(F(m),M))return false;if(2*n<m&&size<F(2*n))return false;
  for(int z:invols)if(translate(AA,z)==AA)return false;
  // Number of quotient fibres already full; singleton subset sums must fit in complement.
  int missing=(M-(AA&translate(AA,t)).count())/2;
  int rem=target-n;
  int layer=F(rem+v)+F(rem)-1;
  int alt=2*Q(2*rem+v-2,4);
  if(missing<min(layer,alt)||missing<=v)return false;
  return true;}
 bool algebra(BS P,int n){if(P.none())return false;int d=soc-(target-n);if(n<5)return true;int b=1;for(auto&Z:zmask){P^=(P&Z)>>b;b*=2;}return (P&degmask[d]).any();}
 bool dfs(int i,int n,BS A,int paid,BS P){if(paid+low[i][target-n]>budget)return false;if(++nodes>maxnodes){stop=true;return true;}if(n==target){cout<<" witness";for(int x:picked)cout<<" "<<x;cout<<" size "<<A.count()<<endl;return true;}if(i==(int)bins.size()||n+remaining[i]<target)return false;
 for(int j=i;j<(int)bins.size()&&n+remaining[j]>=target;j++){
  const Bin&bin=bins[j];for(size_t u=0;u<bin.xs.size();u++){int x=bin.xs[u];if(paid+cost[x]>budget)break;
    int single=paid+cost[x]+low[j+1][target-n-1];int doub=(bin.capacity==2&&n+2<=target)?paid+2*cost[x]+low[j+1][target-n-2]:1000000000;
    if(min(single,doub)>budget)break;
    BS PP=P^translate(P,x);if(!algebra(PP,n+1)||!addcap(x))continue;BS AA;if(update(A,x,n+1,AA)){
    if(dfs(j+1,n+1,AA,paid+cost[x],PP))return true;
    if(bin.capacity==2&&n+2<=target)for(size_t vv=u;vv<bin.xs.size();vv++){int y=bin.xs[vv];if(paid+cost[x]+cost[y]+low[j+1][target-n-2]>budget)break;BS PPP=PP^translate(PP,y);if(!algebra(PPP,n+2)||!addcap(y))continue;BS AAA;if(update(AA,y,n+2,AAA)&&dfs(j+1,n+2,AAA,paid+cost[x]+cost[y],PPP))return true;remcap(y);}
   }remcap(x);
  }
 }
 return false;
 }
};
template<size_t N> bool run(vector<int>g,int t,int m,int v,int cap,vector<int>chi,vector<int>cost,int budget){Solver<N>s(g,t,m,v,cap,chi,cost,budget);bool bad=s.solve();cout<<"M "<<s.M<<" m "<<m<<" v "<<v<<" tgrade "<<t<<" chi";for(int x:chi)cout<<" "<<x;cout<<" nodes "<<s.nodes<<" "<<(s.stop?"LIMIT":bad?"OPEN":"CLOSED")<<endl;return bad;}
int main(){int t,m,v,cap,r,budget;while(cin>>t>>m>>v>>cap>>r>>budget){vector<int>g(r),chi(r),cost(16);int D=0;for(int&x:g){cin>>x;D+=x;}for(int&x:chi)cin>>x;for(int&x:cost)cin>>x;assert(D==7||D==8||D==9);bool bad=D==7?run<128>(g,t,m,v,cap,chi,cost,budget):D==8?run<256>(g,t,m,v,cap,chi,cost,budget):run<512>(g,t,m,v,cap,chi,cost,budget);if(bad)return 1;}}
