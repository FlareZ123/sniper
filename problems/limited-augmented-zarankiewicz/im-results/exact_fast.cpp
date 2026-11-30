#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using U=uint64_t;
int pop(U a){return __builtin_popcountll(a);}
int cost(int d,int r){if(!r)return d?100000:0;if(d<0)return 0;int q=d/r,s=d%r;return r*q*(q-1)/2+s*q;}
struct BaseSearch{
 int m,n,z;vector<U> pairmask;vector<int> rows;set<vector<int>> bases;
 BaseSearch(int m,int n):m(m),n(n),pairmask(1<<n){for(int a=0;a<(1<<n);++a){int k=0;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j,++k)if((a>>i&1)&&(a>>j&1))pairmask[a]|=1ULL<<k;}}
 void dfs(int a,U used,int total){int r=m-rows.size();int d=z-total;if(d<0||d>r*n||cost(d,r)>n*(n-1)/2-pop(used))return;if(r==0){bases.insert(rows);return;}for(int b=a;b<(1<<n);++b){if(pairmask[b]&used)continue;rows.push_back(b);dfs(b,used|pairmask[b],total+pop(b));rows.pop_back();}}
 vector<vector<int>> solve(){for(z=m*n;z>=0;--z){if(cost(z,m)>n*(n-1)/2)continue;dfs(0,0,0);if(!bases.empty())break;}cerr<<"z="<<z<<" row-sorted bases="<<bases.size()<<"\n";vector<vector<int>> reps;vector<int> p(n);while(!bases.empty()){auto r=*bases.begin();reps.push_back(r);iota(p.begin(),p.end(),0);do{vector<int> a;for(int v:r){int w=0;for(int j=0;j<n;++j)if(v>>j&1)w|=1<<p[j];a.push_back(w);}sort(a.begin(),a.end());bases.erase(a);}while(next_permutation(p.begin(),p.end()));}return reps;}
};
struct Pair{int a,b;U mask;vector<U> forb;};
struct AugSearch{
 int m,n;U base;vector<Pair> cand;vector<vector<bool>> adj;vector<int> chosen,witness;uint64_t nodes=0;bool nd;
 bool valid(int i,U occ){for(U f:cand[i].forb)if((f&occ)==f)return false;return true;}
 AugSearch(int m,int n,vector<int> const& rows,bool nd):m(m),n(n),base(0),nd(nd){for(int i=0;i<m;++i)base|=(U)rows[i]<<(n*i);vector<int> h;for(int i=0;i<m*n;++i)if(!(base>>i&1))h.push_back(i);auto bit=[&](int r,int c){return 1ULL<<(r*n+c);};for(int a:h)for(int b:h)if(a<b){int i=a/n,j=a%n,p=b/n,q=b%n;if(nd&&(i==p||j==q))continue;Pair x{a,b,(1ULL<<a)|(1ULL<<b),{}};if(i!=p&&j!=q)x.forb.push_back(bit(i,q)|bit(p,j));for(int k=0;k<m;++k)if(k!=i&&k!=p)for(int l=0;l<n;++l)if(l!=j&&l!=q)x.forb.push_back(bit(k,l)|bit(k,j)|bit(k,q)|bit(i,l)|bit(p,l));for(U& f:x.forb)f&=~(base|x.mask);sort(x.forb.begin(),x.forb.end(),[](U a,U b){return pop(a)<pop(b)||(pop(a)==pop(b)&&a<b);});if(!x.forb.empty()&&x.forb[0]==0)continue;vector<U> fmin;for(U f:x.forb){bool redundant=false;for(U g:fmin)if((f&g)==g){redundant=true;break;}if(!redundant)fmin.push_back(f);}x.forb=fmin;cand.push_back(x);}int s=cand.size();adj.assign(s,vector<bool>(s));for(int i=0;i<s;++i)for(int j=i+1;j<s;++j){U a=cand[i].mask,b=cand[j].mask;adj[i][j]=adj[j][i]=!(a&b)&&valid(i,b)&&valid(j,a);}}
 // Greedy coloring: vertices in each color are mutually incompatible, so a clique uses at most one of each.
 void color(vector<int> const& candids,vector<int>& order,vector<int>& bound){vector<int> rem=candids;int col=0;while(!rem.empty()){++col;vector<int> group,next;for(int v:rem){bool can=true;for(int w:group)if(adj[v][w]){can=false;break;}if(can){group.push_back(v);order.push_back(v);bound.push_back(col);}else next.push_back(v);}rem.swap(next);}}
 bool dfs(vector<int> const& candids,U occ,int target){++nodes;if((int)chosen.size()>=target){witness=chosen;return true;}if((int)(chosen.size()+candids.size())<target)return false;vector<int> order,bound;color(candids,order,bound);for(int k=(int)order.size()-1;k>=0;--k){if((int)chosen.size()+bound[k]<target)return false;int v=order[k];U newocc=occ|cand[v].mask;if(!valid(v,newocc))continue;bool ok=true;for(int u:chosen)if(!valid(u,newocc)){ok=false;break;}if(!ok)continue;chosen.push_back(v);vector<int> next;for(int j=0;j<k;++j)if(adj[v][order[j]])next.push_back(order[j]);if(dfs(next,newocc,target))return true;chosen.pop_back();}return false;}
 int solve(){vector<int> ids(cand.size());iota(ids.begin(),ids.end(),0);int max=(m*n-pop(base))/2;for(int k=max;k>=0;--k){chosen.clear();witness.clear();nodes=0;bool yes=dfs(ids,0,k);cerr<<" target="<<k<<" nodes="<<nodes<<" success="<<yes<<"\n";if(yes)return k;}return -1;}
};
int main(int argc,char**argv){if(argc!=3)return 1;int m=atoi(argv[1]),n=atoi(argv[2]);assert(m>=n&&n>=2&&n<=8&&m*n<=64);BaseSearch b(m,n);auto reps=b.solve();cout<<"size="<<m<<","<<n<<" z="<<b.z<<" orbits="<<reps.size()<<endl;for(auto const& r:reps){for(bool nd:{false,true}){AugSearch s(m,n,r,nd);int k=s.solve();cout<<"base=";for(int a:r)cout<<a<<",";cout<<" nd="<<nd<<" max="<<b.z+k<<" pairs=";for(int i:s.witness)cout<<"("<<s.cand[i].a<<","<<s.cand[i].b<<")";cout<<endl;}}}
