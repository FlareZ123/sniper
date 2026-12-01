#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using U=unsigned __int128;
using Graph=vector<unsigned>;
using Partition=vector<vector<int>>;
int pc(unsigned x){return __builtin_popcount(x);}
int first(unsigned x){return __builtin_ctz(x);}

Partition refine(const Graph& g, Partition p){
    while(true){
        Partition q;
        vector<unsigned> masks;
        for(auto& c:p){unsigned m=0;for(int u:c)m|=1u<<u;masks.push_back(m);}
        for(auto& c:p){
            map<vector<int>,vector<int>> groups;
            for(int u:c){vector<int> sig;for(unsigned m:masks)sig.push_back(pc(g[u]&m));groups[sig].push_back(u);}
            for(auto& kv:groups)q.push_back(kv.second);
        }
        if(q.size()==p.size())return q;
        p=move(q);
    }
}
Graph canonical_rec(const Graph& g,Partition p){
    p=refine(g,move(p));
    int idx=-1;
    for(int i=0;i<(int)p.size();++i)if(p[i].size()>1){idx=i;break;}
    if(idx==-1){
        Graph h(g.size());
        for(int i=0;i<(int)p.size();++i)for(int j=0;j<(int)p.size();++j)
            if(g[p[i][0]]>>p[j][0]&1)h[i]|=1u<<j;
        return h;
    }
    Graph best;
    vector<int> tried;
    for(int u:p[idx]){
        bool twin=false;
        for(int v:tried)if(((g[u]^g[v])&~((1u<<u)|(1u<<v)))==0){twin=true;break;}
        if(twin)continue;
        tried.push_back(u);
        Partition q=p;
        vector<int> rest;for(int v:p[idx])if(v!=u)rest.push_back(v);
        q[idx]={u};q.insert(q.begin()+idx+1,rest);
        Graph h=canonical_rec(g,move(q));
        if(best.empty()||h<best)best=move(h);
    }
    return best;
}
Graph canonical(const Graph& g){
    map<int,vector<int>> groups;for(int i=0;i<(int)g.size();++i)groups[pc(g[i])].push_back(i);
    Partition p;for(auto& kv:groups)p.push_back(kv.second);
    return canonical_rec(g,move(p));
}

#include <numeric>
#include <fstream>
#include <string>
#include <numeric>
#include <cstdint>
using ll=long long;
struct Target {string id;int n,L,gamma,z,r;vector<ll>d;ll at1,atminus1;vector<vector<vector<int>>> parts;ll masks=0,partmatches=0,signmatches=0,gammamatches=0,checks=0,witnesses=0;};
ll binom(int n,int k){if(k<0||k>n)return 0;ll b=1;for(int i=1;i<=k;i++)b=b*(n-i+1)/i;return b;}
void partitions(int left,int k,int lo,vector<int>&a,vector<vector<int>>&out){
 if(k==0){if(left==0)out.push_back(a);return;}
 for(int d=lo;d*k<=left;d++){a.push_back(d);partitions(left-d,k-1,d,a,out);a.pop_back();}
}
vector<Target> readtargets(const string& file){
 ifstream in(file);vector<Target>v;Target t;
 while(in>>t.id>>t.n>>t.L>>t.gamma>>t.z){t.r=t.n-t.L;t.d.resize(t.n+1);for(auto&c:t.d)in>>c;t.at1=accumulate(t.d.begin(),t.d.end(),0LL);t.atminus1=0;for(int i=0;i<=t.n;i++)t.atminus1+=(i%2?-1:1)*t.d[i];
 t.parts.assign(t.r+1,{});for(int s=1;s<=min({t.L,t.gamma,t.r});s++){if(5*(t.gamma-s)>2*(t.r-s))continue;vector<int>a;partitions(t.L,s,1,a,t.parts[s]);}
 v.push_back(t);
 }
 return v;
}
void check_graph(const Graph&g,vector<Target>&ts){
 const int r=g.size(),M=1<<r,full=M-1;
 vector<unsigned>cov(M);vector<int>sz(M),leafsum(M);unsigned coreleaves=0,deg2=0;
 for(int u=0;u<r;u++){if(pc(g[u])==1)coreleaves|=1u<<u;if(pc(g[u])==2)deg2|=1u<<u;}
 for(int B=1;B<M;B++){unsigned b=B&-B;cov[B]=cov[B^b]|g[first(b)]|b;sz[B]=sz[B^b]+1;}
 if(cov[full]!=(unsigned)full)return;
 vector<ll>signedR(M,0);vector<bool>done(M,false);
 for(auto&t:ts){if(t.r!=r)continue;
  for(int S=1;S<M;S++){int s=sz[S];if((coreleaves&S)!=coreleaves||t.parts[s].empty())continue;t.masks++;
   int R0=full^S,h=r-s;
   set<unsigned>tri;for(int u=0;u<r;u++)if((deg2&R0)>>u&1)tri.insert(g[u]|1u<<u);
   int need=(int)tri.size()-t.z;
   vector<const vector<int>*>ps;
   for(auto&a:t.parts[s]){int k=0;for(int d:a)k+=d*(d-1)/2;if(k==need)ps.push_back(&a);}
   if(ps.empty())continue;t.partmatches++;
   if(!done[R0]){ll z=0;int B=R0;while(true){if((cov[B]&R0)==(unsigned)R0)z+=sz[B]%2?-1:1;if(!B)break;B=(B-1)&R0;}signedR[R0]=z;done[R0]=true;}
   if((t.L%2?-1:1)*signedR[R0]!=t.atminus1)continue;t.signmatches++;
   int kappa=h+1;int B=R0;while(true){if(((cov[B]|cov[S])&R0)==(unsigned)R0)kappa=min(kappa,sz[B]);if(!B)break;B=(B-1)&R0;}
   if(s+kappa!=t.gamma)continue;t.gammamatches++;
   vector<int>valid;for(int B=0;B<M;B++)if((cov[B]&R0)==(unsigned)R0)valid.push_back(B);
   vector<int>support;for(int u=0;u<r;u++)if(S>>u&1)support.push_back(u);
   for(auto pp:ps){vector<int>a=*pp;do{
    vector<int>d(r);for(int i=0;i<s;i++)d[support[i]]=a[i];
    for(int B=1;B<M;B++){int b=B&-B;leafsum[B]=leafsum[B^b]+d[first(b)];}
    ll mind=0,at1=0;bool ok=true;
    for(int B:valid){int j=sz[B]+t.L-leafsum[B];if(j<t.gamma){ok=false;break;}if(j==t.gamma)mind++;at1+=1LL<<leafsum[B];}
    if(!ok||mind!=t.d[t.gamma]||at1!=t.at1)continue;t.checks++;
    vector<ll>c(t.n+1);for(int B:valid){int j=sz[B]+t.L-leafsum[B],l=leafsum[B];for(int i=0;i<=l;i++)c[j+i]+=binom(l,i);}
    if(c==t.d){t.witnesses++;cout<<"WITNESS "<<t.id<<" core=";for(auto u:g)cout<<u<<",";cout<<" leaves=";for(int x:d)cout<<x<<",";cout<<endl;}
   }while(next_permutation(a.begin(),a.end()));}
  }
 }
}
bool connected(const Graph&g){unsigned seen=1;for(;;){unsigned old=seen;for(int i=0;i<(int)g.size();i++)if(seen>>i&1)seen|=g[i];if(seen==old)break;}return seen==(1u<<g.size())-1;}
int main(int argc,char**argv){
 auto ts=readtargets(argc>1?argv[1]:"four_root_targets.txt");int maxr=argc>2?stoi(argv[2]):9;int minr=argc>3?stoi(argv[3]):2;
 set<Graph>gs{{0}};const int counts[]={0,1,2,4,11,34,156,1044,12346,274668};
 for(int r=2;r<=maxr;r++){
  set<Graph>next;for(auto&g:gs)for(unsigned mask=0;mask<(1u<<(r-1));mask++){Graph h=g;for(int u=0;u<r-1;u++)if(mask>>u&1)h[u]|=1u<<(r-1);h.push_back(mask);next.insert(canonical(h));}
  gs=move(next);assert((int)gs.size()==counts[r]);cout<<"core order "<<r<<" classes="<<gs.size()<<endl;
  if(r<minr)continue;int cc=0;for(auto&g:gs)if(connected(g)){check_graph(g,ts);cc++;}cout<<"connected cores="<<cc<<endl;
  for(auto&t:ts)if(t.r==r)cout<<t.id<<" masks="<<t.masks<<" overlap="<<t.partmatches<<" sign="<<t.signmatches<<" gamma="<<t.gammamatches<<" exact="<<t.checks<<" witnesses="<<t.witnesses<<endl;
 }
}
