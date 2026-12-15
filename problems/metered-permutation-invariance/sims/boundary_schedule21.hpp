// Exact classical prefix mass via monotone hidden leading-run schedules.
// Included after the board declarations in warm_repair21.cpp.
#include <unordered_map>
using Weights=vector<pair<int,C>>;
using Sched=unordered_map<C,Weights>;
using Traj=unordered_map<C,C>;
W classical(int g,int h){assert(0<=h&&h<=g);if(!h)return 1;W x=g-h+1;for(int j=1;j<h;j++)x*=g+1;return x;}
vector<Traj> hidden_traj(int upto){assert(G<=15&&G+4*upto<=63&&upto<=G);vector<Traj> hist(upto+1);hist[0][0]=1;Traj cur;cur[0]=1;unsigned all=(1u<<G)-1;for(int h=1;h<=upto;h++){Traj next;next.reserve(cur.size()*2);for(auto [key,w]:cur){unsigned occ=key&all;C c=key>>G;unsigned vac=all^occ;for(unsigned A=vac;A;A&=A-1){int y=low(A),g=(A&(A-1)?low(A&(A-1)):G)-y;unsigned o=occ|(1u<<y);int a=o==all?G:low(all^o);C cc=c|(C(a)<<(4*(h-1)));next[(cc<<G)|o]+=w*g;}}cur.swap(next);W sum=0;for(auto [key,w]:cur){hist[h][key>>G]+=w;sum+=w;}assert(sum==classical(G,h));}return hist;}
// mode 0: exact t-arrival prefix; mode 1: odd prefix conditional on oldest hidden;
// mode 2: odd prefix conditional on specified oldest visible (handled by forbidden x).
vector<Sched> make_schedules(int mode){int extra=mode==1;auto hist=hidden_traj(min(G,t+extra));vector<Sched> tab(t+1);for(int S=0;S<(1<<t);S++){int b=pc(S),h=t-b+extra;if(b>L||h>G)continue;Traj acc;int at[J],k=0,hs=extra;for(int j=0;j<t;j++){if(S>>j&1)at[k++]=hs;else hs++;}assert(k==b&&hs==h);for(auto [c,w]:hist[h]){C a=0;for(int j=0;j<b;j++)if(at[j])a|=((c>>(4*(at[j]-1)))&15)<<(4*j);acc[a]+=w;}W sum=0;for(auto [a,w]:acc){tab[b][a].push_back({S,w});sum+=w;}assert(sum==classical(G,h));}return tab;}
vector<C> advance_mass(const vector<C>&in,int b,int a,int forbidden=-1){assert(in.size()==nc[b]);vector<C>out(nc[b+1],0);unsigned all=(1u<<L)-1,ban=forbidden>=0?(1u<<forbidden):0;
 #pragma omp parallel for schedule(dynamic,1)
 for(size_t j=0;j<rows[b+1].size();j++){const Row&r=rows[b+1][j];unsigned m=r.m;if(m&ban)continue;unsigned free=all&~(m|ban);C*dst=out.data()+r.off;for(unsigned A=m;A;A&=A-1){int y=low(A);const Row&prev=rows[b][mrank[m^(1u<<y)]];const C*src=in.data()+prev.off;const Pair*mp=prev.mp[y];unsigned f=free&~((1u<<(y+1))-1);int gap=(f?low(f):L+a)-y;assert(gap>=1);for(int i=0;i<prev.P;i++)dst[mp[i].newest]+=C(gap)*src[i];}}
 return out;}
struct PrefixExact{W dot=0,mass=0;uint64_t nodes=0,pairs=0;};
// Iterate only schedules that occur, plus their prefixes. At most C(t,b)
// distinct b-schedules for the ordinary t prefix, because 0<=a1<=...<=ab<=t-b.
PrefixExact scheduled_dot(const Layers<V>&v,const vector<Sched>&tab,int forbidden=-1){vector<unordered_map<C,unsigned>> next(t+1);for(int b=0;b<=min(t,L);b++)for(const auto&[a,ww]:tab[b]){if(forbidden>=0&&b==L)continue;for(int j=0;j<b;j++){C prefix=a&((C(1)<<(4*j))-1);int x=(a>>(4*j))&15;next[j][prefix]|=1u<<x;}}
 vector<I> de(65534);for(int i=0;i<65534;i++)de[i]=decode(i);PrefixExact ans;function<void(int,C,const vector<C>&)> dfs=[&](int b,C a,const vector<C>&mass){ans.nodes++;auto it=tab[b].find(a);if(it!=tab[b].end()&&!(forbidden>=0&&b==L)){W sm=0;for(C x:mass)sm+=x;for(auto [S,w]:it->second){assert(v[S].size()==mass.size());W dot=0;const V*src=v[S].data();const C*mm=mass.data();const I*dd=de.data();
  #pragma omp parallel for reduction(+:dot) schedule(static)
  for(size_t i=0;i<mass.size();i++)dot+=W(mm[i])*dd[src[i]];
  ans.dot+=dot*w;ans.mass+=sm*w;ans.pairs++;}}
 auto jt=next[b].find(a);if(jt==next[b].end())return;for(unsigned M=jt->second;M;M&=M-1){int x=low(M);auto m=advance_mass(mass,b,x,forbidden);dfs(b+1,a|(C(x)<<(4*b)),m);}};dfs(0,0,vector<C>{1});return ans;}
PrefixExact exact_even(const Layers<V>&v){auto tab=make_schedules(0);auto z=scheduled_dot(v,tab);assert(z.mass==classical(n,t));return z;}
PrefixExact exact_odd(const Layers<V>&v){auto h=make_schedules(1);auto z=scheduled_dot(v,h);auto s=make_schedules(2);for(int x=0;x<L;x++){auto r=scheduled_dot(v,s,x);z.dot+=r.dot;z.mass+=r.mass;z.nodes+=r.nodes;z.pairs+=r.pairs;}assert(z.mass==classical(n,t+1));return z;}
