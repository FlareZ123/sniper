#define main census_main
#include "sep19five83.cpp"
#undef main
#include <random>
#include <map>
// Direct reconstruction of state, independent of incremental updates.
bool direct(const vector<int>& ids, State& s){
 int sig[N]={};map<int,U> cls;
 for(int j=0;j<(int)ids.size();j++)for(int x:pts[ids[j]])sig[x]|=1<<j;
 for(int x=1;x<N;x++)if(sig[x])cls[sig[x]]|=U(1)<<x;
 for(auto [f,S]:cls){int w=__builtin_popcount((unsigned)f),n=pc(S);if(w>4)return false;
  for(int q=1;q<=w;q++)s.ge[q]|=S;s.E+=n*pos(w-2);
  if(w==1)s.p[__builtin_ctz((unsigned)f)]=S;else if(!s.group(S,w))return false;
 }
 for(int j=0;j<(int)ids.size();j++)s.M+=!s.p[j];
 return s.ok();
}
int main(){init();mt19937 rng(193830);vector<int> star,other;B b=covers[0];while(b.any())star.push_back(b.pop());b=base;while(b.any())other.push_back(b.pop());long long singles=0,pairs=0,states=0;
 for(int trial=0;trial<15000;trial++){
  mode=trial%4;shuffle(star.begin(),star.end(),rng);vector<int> ids(star.begin(),star.begin()+5);State s;if(!direct(ids,s))continue;
  int depth=5+rng()%10;while((int)ids.size()<depth){shuffle(other.begin(),other.end(),rng);bool hit=false;for(int v:other){if(find(ids.begin(),ids.end(),v)!=ids.end())continue;State t;if(add(s,ids.size(),v,t)){ids.push_back(v);s=t;hit=true;break;}}if(!hit)break;}
  ++states;int k=ids.size();U U0=full&~s.ge[1];Cost costs[V];vector<int> valid;
  for(int v:other){if(find(ids.begin(),ids.end(),v)!=ids.end())continue;auto next=ids;next.push_back(v);State t,inc;bool ok=direct(next,t),ok2=add(s,k,v,inc);assert(ok==ok2);if(ok){assert(t.E==inc.E&&t.D==inc.D&&t.M==inc.M);for(int j=0;j<5;j++)assert(t.ge[j]==inc.ge[j]);for(int j=0;j<=k;j++)assert(t.p[j]==inc.p[j]);}costs[v]=cost(v,s,k,U0);if(ok){assert(costs[v].c<=s.budget());assert(costs[v].c==t.E+t.D+t.M-s.E-s.D-s.M);assert(costs[v].loss==t.M-s.M);}if(costs[v].c<=s.budget())valid.push_back(v);++singles;}
  for(int jj=0;jj<200&&valid.size()>=2;jj++){int v=valid[rng()%valid.size()],w=valid[rng()%valid.size()];if(v==w)continue;auto next=ids;next.push_back(v);next.push_back(w);State t;bool ok=direct(next,t);if(ok&&!pairOK(v,w,s,costs,U0)){cerr<<"false negative k="<<k<<" mode="<<mode<<" v="<<v<<" w="<<w<<endl;abort();}++pairs;}
 }
 cout<<states<<" states "<<singles<<" single checks "<<pairs<<" pair checks PASS\n";
}
