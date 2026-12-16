// Independent exhaustive extension census. Compile with g++ -std=c++17 -O3.
// F(p,q,k)=K_{p,q} minus a k-edge matching. Finite corroboration only.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using Mask=unsigned;
using Sig=tuple<int,int,int>;
using Graph=vector<Mask>;
Graph make(int p,int q,int k){Graph g(p+q);for(int i=0;i<p;i++)for(int j=0;j<q;j++)if(i!=j||i>=k){g[i]|=1u<<(p+j);g[p+j]|=1u<<i;}return g;}
Sig recog(const Graph &g,int del=-1){int n=g.size();Mask alive=(1u<<n)-1;if(del>=0)alive^=1u<<del; Mask a=0,b=0,front=alive&-alive,seen=0;bool color=0;while(front){if(front&seen)return {-1,-1,-1};seen|=front; (color?b:a)|=front;Mask neigh=0;for(Mask m=front;m;m&=m-1)neigh|=g[__builtin_ctz(m)]&alive;if(neigh&(color?b:a))return {-1,-1,-1};front=neigh&~seen;color=!color;}if(seen!=alive)return {-1,-1,-1};int p=__builtin_popcount(a),q=__builtin_popcount(b),k=0;for(Mask m=a;m;m&=m-1){int d=q-__builtin_popcount(g[__builtin_ctz(m)]&b);if(d>1)return {-1,-1,-1};k+=d;}for(Mask m=b;m;m&=m-1)if(p-__builtin_popcount(g[__builtin_ctz(m)]&a)>1)return {-1,-1,-1};return {max(p,q),min(p,q),k};}
int main(){for(int q=3;q<=5;q++)for(int p=q;p<=min(q+4,12-q);p++)for(int k=0;k<=q;k++){
 if(p==q&&q>3&&k>1&&k<q)continue;
 Graph g=make(p,q,k);map<Sig,int> cap;for(int u=0;u<p+q;u++)cap[recog(g,u)]++;if(cap.count({-1,-1,-1}))continue;
 vector<Sig> types;vector<int> caps;for(auto [s,c]:cap){types.push_back(s);caps.push_back(c);}set<vector<int>> profiles;long long extensions=0;
 for(auto [s,c]:cap){auto [a,b,t]=s;Graph base=make(a,b,t);int n=a+b;for(Mask nbr=0;nbr<(1u<<n);nbr++){Graph h=base;h.push_back(nbr);for(int i=0;i<n;i++)if(nbr>>i&1)h[i]|=1u<<n;if(recog(h)==Sig{p,q,k})continue;extensions++;vector<int> v(types.size());for(int i=0;i<=n;i++){auto sig=recog(h,i);auto it=find(types.begin(),types.end(),sig);if(it!=types.end()){int j=it-types.begin();v[j]=min(v[j]+1,caps[j]);}}profiles.insert(v);}}
 int M=0,rn=p+q+1;for(auto v:profiles){int sum=0;for(int x:v)sum+=x;M=max(M,sum);} vector<int> v(types.size());while(true){bool ambig=false;for(auto u:profiles){bool contained=true;for(int j=0;j<(int)v.size();j++)if(v[j]>u[j])contained=false;if(contained){ambig=true;break;}}if(!ambig){int sum=0;for(int x:v)sum+=x;rn=min(rn,sum);}int j=0;while(j<(int)v.size()&&v[j]==caps[j])v[j++]=0;if(j==(int)v.size())break;v[j]++;}
 cout<<p<<","<<q<<","<<k<<" rn="<<rn<<" arn="<<M+1<<" extensions="<<extensions<<"\n";
 if(p>q&&q>=4){int arn=p-q>=3?q+2:p-q==2?q+3:k==q?4:(k==q/2||k==q/2+1)?q+2:q+1;assert(rn==3&&M+1==arn);}
 if(p==3&&q==3&&k==2){for(auto x:profiles){cout<<" profile";for(int y:x)cout<<" "<<y;cout<<"\n";}}
 }}
