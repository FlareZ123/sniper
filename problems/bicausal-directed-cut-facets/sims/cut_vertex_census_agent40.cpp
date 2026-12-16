// Exhaustive exact vertices of B_n for n<=5, independent of laminar support bounds through n=4; n=5 uses 3n-4.
// g++ -O3 -std=c++17 cut_vertex_census.cpp -o census && ./census 5
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std; using I=long long; using U=uint32_t;
int pc(U x){return __builtin_popcount(x);}
// Bareiss elimination, including the RHS, followed by exact back substitution.
bool solve(const vector<U>& rows, const vector<int>& es, vector<I>& result){
  int k=es.size(); I m[20][21]{};
  for(int i=0;i<k;++i){for(int j=0;j<k;++j)m[i][j]=(rows[i]>>es[j])&1;m[i][k]=1;}
  I prev=1;
  for(int j=0;j<k-1;++j){int p=j;while(p<k&&!m[p][j])++p;if(p==k)return false;if(p!=j)for(int z=j;z<=k;++z)swap(m[p][z],m[j][z]);I pivot=m[j][j];for(int i=j+1;i<k;++i){for(int z=j+1;z<=k;++z){I num=m[i][z]*pivot-m[i][j]*m[j][z];assert(num%prev==0);m[i][z]=num/prev;}m[i][j]=0;}prev=pivot;}
  if(!m[k-1][k-1])return false;
  I D=abs(m[k-1][k-1]);result.assign(k+1,0);result[k]=D;
  for(int i=k-1;i>=0;--i){I num=D*m[i][k];for(int j=i+1;j<k;++j)num-=m[i][j]*result[j];assert(num%m[i][i]==0);result[i]=num/m[i][i];if(result[i]<=0||result[i]>D)return false;}
  I g=D;for(int j=0;j<k;++j)g=gcd(g,result[j]);for(auto& x:result)x/=g;return true;
}
struct Stats{I feasible_supports=0,base_count=0,full_rank_pos=0,vertices=0,classes=0;map<I,I> denom,by_support;map<pair<int,I>,I> cross;};
void census(int n){
  int d=n*(n-1);vector<pair<int,int>> arcs;int idx[6][6]{};for(int u=0;u<n;++u)for(int v=0;v<n;++v)if(u!=v){idx[u][v]=arcs.size();arcs.push_back({u,v});}
  vector<U> cuts;for(int S=1;S<(1<<n)-1;++S){U m=0;for(int e=0;e<d;++e)if((S>>arcs[e].first&1)&&!(S>>arcs[e].second&1))m|=U(1)<<e;cuts.push_back(m);}
  vector<vector<int>> maps;vector<int> perm(n);iota(perm.begin(),perm.end(),0);do{vector<int> mp(d);for(int e=0;e<d;++e)mp[e]=idx[perm[arcs[e].first]][perm[arcs[e].second]];maps.push_back(mp);}while(next_permutation(perm.begin(),perm.end()));
  U end=U(1)<<d;vector<bool> visited(end);Stats st;I support_orbits=0,all_orbits=0;map<int,I> classes_by_d;
  for(U J=1;J<end;++J){if(visited[J])continue;vector<int> es;for(int e=0;e<d;++e)if(J>>e&1)es.push_back(e);int k=es.size();if(k<n)continue; // singleton cuts force at least n arcs
    if(n>=5 && k>3*n-4)continue; // proved sparse support bound (n<=4 independent of it)
    vector<int> autos;set<U> orbit;for(int h=0;h<(int)maps.size();++h){U K=0;for(int e:es)K|=U(1)<<maps[h][e];visited[K]=true;orbit.insert(K);if(K==J)autos.push_back(h);}++all_orbits;
    vector<U> R;bool feasible=true;for(U C:cuts){U x=C&J;if(!x){feasible=false;break;}R.push_back(x);}if(!feasible)continue;
    ++support_orbits;st.feasible_supports+=orbit.size();
    sort(R.begin(),R.end());R.erase(unique(R.begin(),R.end()),R.end());vector<U> minimal;for(U x:R){bool min=true;for(U y:R)if(x!=y&&(x&y)==y){min=false;break;}if(min)minimal.push_back(x);}if((int)minimal.size()<k)continue;
    vector<U> forced, free_rows;U forced_mask=0;for(U C:minimal){if(pc(C)==1){forced.push_back(C);forced_mask|=C;}else free_rows.push_back(C);}
    assert((int)forced.size()==pc(forced_mask));
    vector<U> selected=forced;set<vector<I>> solutions;vector<I> w;function<void(int)> search=[&](int from){if((int)selected.size()==k){++st.base_count;if(!solve(selected,es,w))return;++st.full_rank_pos;I D=w.back();for(U C:minimal){I sum=0;for(int i=0;i<k;++i)if(C>>es[i]&1)sum+=w[i];if(sum<D)return;}solutions.insert(w);return;}int remain=k-selected.size();for(int i=from;i<=(int)free_rows.size()-remain;++i){selected.push_back(free_rows[i]);search(i+1);selected.pop_back();}};search(0);
    if(solutions.empty())continue;
    int inv[20];for(int i=0;i<k;++i)inv[es[i]]=i;for(const auto& w:solutions){++st.classes; // adjusted below for noncanonical weight orbits
      st.vertices+=orbit.size();st.denom[w.back()]+=orbit.size();st.by_support[k]+=orbit.size();st.cross[{k,w.back()}]+=orbit.size();
      bool canonical=true;for(int h:autos){vector<I> p=w;for(int i=0;i<k;++i)p[inv[maps[h][es[i]]]]=w[i];assert(solutions.count(p));if(p<w){canonical=false;break;}}
      if(!canonical)--st.classes;else {++classes_by_d[w.back()]; if(n==5 && w.back()>=3){cout<<"primitive representative D="<<w.back()<<":";for(int i=0;i<k;++i)cout<<" "<<arcs[es[i]].first<<"->"<<arcs[es[i]].second<<":"<<w[i];cout<<"\n";}}
    }
  }
  cout<<"n="<<n<<" support_orbits="<<support_orbits<<" labelled_strong_supports="<<st.feasible_supports<<" bases="<<st.base_count<<" positive_nonsingular="<<st.full_rank_pos<<" labelled_vertices="<<st.vertices<<" isomorphism_classes="<<st.classes<<"\n";
  cout<<"denominators:";for(auto [d,c]:st.denom)cout<<" "<<d<<":"<<c;cout<<"\nclasses by denominator:";for(auto [d,c]:classes_by_d)cout<<" "<<d<<":"<<c;cout<<"\nsupport sizes:";for(auto [k,c]:st.by_support)cout<<" "<<k<<":"<<c;cout<<"\nsupport/denom:";for(auto [kd,c]:st.cross)cout<<" ("<<kd.first<<","<<kd.second<<"):"<<c;cout<<"\n";
}
int main(int argc,char** argv){int maxn=argc>1?atoi(argv[1]):4;assert(2<=maxn&&maxn<=5);for(int n=2;n<=maxn;++n)census(n);}
