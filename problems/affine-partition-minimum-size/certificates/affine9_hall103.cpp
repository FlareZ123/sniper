#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using P=bitset<81>; using M=bitset<576>;
int A[9][9],B[9][9],N[9],I[9],posadd[81][81],scale[9][81];
int add(int a,int b){return (a%3+b%3)%3+3*((a/3+b/3)%3);}
int mul(int a,int b){return (a%3*(b%3)+9-a/3*(b/3))%3+3*((a%3*(b/3)+a/3*(b%3))%3);}
void init(){for(int a=0;a<9;++a)for(int b=0;b<9;++b){A[a][b]=add(a,b);B[a][b]=mul(a,b);if(A[a][b]==0)N[a]=b;if(B[a][b]==1)I[a]=b;}
for(int p=0;p<81;++p)for(int q=0;q<81;++q)posadd[p][q]=A[p%9][q%9]+9*A[p/9][q/9];for(int c=0;c<9;++c)for(int p=0;p<81;++p)scale[c][p]=B[c][p%9]+9*B[c][p/9];}
int sub(int a,int b){return A[a][N[b]];}
P complement(int r){int s=B[r][I[sub(B[2][r],1)]];P p;array<int,4> y={0,1,r,s},c={1,B[sub(1,r)][I[r]],sub(1,r),sub(1,s)};for(int j=0;j<4;++j)for(int x=0;x<9;++x)if(x!=0&&x!=c[j]&&x!=B[2][c[j]])p.set(x+9*y[j]);assert(p.count()==24);return p;}
using Mat=array<int,4>;
int tr(Mat m,int p){int x=p%9,y=p/9;return A[B[m[0]][x]][B[m[1]][y]]+9*A[B[m[2]][x]][B[m[3]][y]];}
P tr(Mat m,P p){P q;for(int i=0;i<81;++i)if(p[i])q.set(tr(m,i));return q;}
P translate(P p,int b){P q;for(int i=0;i<81;++i)if(p[i])q.set(posadd[i][b]);return q;}
string canon(P p){string best=p.to_string();for(int b=1;b<81;++b)best=min(best,translate(p,b).to_string());return best;}
vector<pair<P,P>> pairs(){vector<Mat> mats;for(int a=0;a<9;++a)for(int b=0;b<9;++b)for(int c=0;c<9;++c)for(int d=0;d<9;++d)if(B[a][d]!=B[b][c])mats.push_back({a,b,c,d});assert(mats.size()==5760);P f(canon(complement(3)));set<string> all;for(auto m:mats)all.insert(canon(tr(m,complement(3))));for(int r=3;r<9;++r)assert(all.count(canon(complement(r))));vector<Mat> stab;for(auto m:mats)if(canon(tr(m,f))==f.to_string())stab.push_back(m);cerr<<"normalized masks "<<all.size()<<", stabilizer "<<stab.size()<<"\n";vector<pair<P,P>> result;while(!all.empty()){P g(*all.begin());result.push_back({f,g});set<string> orb;for(auto m:stab)orb.insert(canon(tr(m,g)));for(auto s:orb)assert(all.erase(s)==1);cerr<<"orbit size "<<orb.size()<<"\n";}return result;}
struct Search{
array<array<M,81>,9> at;array<array<int,576>,9> point;array<vector<M>,9> raw;array<array<array<M,9>,10>,9> rows;array<array<int,81>,10> row_id;array<uint64_t,10> nodes{};uint64_t leaves=0;array<uint64_t,10> prune{};
Search(P f,P g){vector<int> u,v;for(int p=0;p<81;++p){if(f[p])u.push_back(p);if(g[p])v.push_back(p);}assert(u.size()==24&&v.size()==24);for(int d=0;d<10;++d)for(int p=0;p<81;++p)row_id[d][p]=d==9?p/9:sub(p%9,B[d][p/9]);for(int i=0;i<24;++i)for(int j=0;j<24;++j)for(int t=0;t<9;++t){int h=24*i+j;int p=posadd[scale[sub(1,t)][u[i]]][scale[t][v[j]]];point[t][h]=p;at[t][p].set(h);for(int d=0;d<10;++d)rows[t][d][row_id[d][p]].set(h);}
for(int t=2;t<9;++t)for(int d=0;d<10;++d)for(int a=0;a<9;++a)for(int b=a+1;b<9;++b)for(int c=b+1;c<9;++c){M mask=rows[t][d][a]|rows[t][d][b]|rows[t][d][c];if(endok(mask))raw[t].push_back(mask);}}
bool endok(const M& m){if(m.count()<23)return false;for(int t=0;t<2;++t){int c=0;for(int p=0;p<81;++p)if(at[t][p].any()&&(at[t][p]&m).any())++c;if(c<23)return false;}return true;}
P possible(const M& m,int t){P p;for(int i=0;i<81;++i)if((m&at[t][i]).any())p.set(i);return p;}
int top3(P p,int d){int c[9]={};for(int i=0;i<81;++i)if(p[i])++c[row_id[d][i]];partial_sort(c,c+3,c+9,greater<int>());return c[0]+c[1]+c[2];}
bool rowok(P p){if(p.count()<23)return false;for(int d=0;d<10;++d)if(top3(p,d)>=23)return true;return false;}
// A failed matching is used only after checking a literal Hall upper bound.
bool pairmatch(const M& m,int s,int t){array<vector<int>,81> adj;for(int h=0;h<576;++h)if(m[h])adj[point[s][h]].push_back(point[t][h]);array<int,81> used;used.fill(-1);auto aug=[&](auto&& self,int u,P& seen)->bool{for(int v:adj[u])if(!seen[v]){seen.set(v);if(used[v]<0||self(self,used[v],seen)){used[v]=u;return true;}}return false;};int c=0;P left,matched;for(int u=0;u<81;++u)if(!adj[u].empty()){left.set(u);P seen;if(aug(aug,u,seen)&&++c==23)return true;}for(int v=0;v<81;++v)if(used[v]>=0)matched.set(used[v]);P S=left&~matched,R;bool changed=true;while(changed){P old=S;for(int u=0;u<81;++u)if(S[u])for(int v:adj[u]){R.set(v);if(used[v]>=0)S.set(used[v]);}changed=(old!=S);} // S subset of left; R contains every neighbor of S.
assert((S&~left).none());for(int u=0;u<81;++u)if(S[u])for(int v:adj[u])assert(R[v]);return (left&~S).count()+R.count()>=23;}
bool solve(M m,int depth){++nodes[depth];if(!endok(m)){++prune[0];return false;}if(depth>=2){for(int t=2;t<9;++t){P p=possible(m,t);if(t<depth+2 ? p.count()<23 : !rowok(p)){++prune[1];return false;}}if(!pairmatch(m,0,1)){++prune[2];return false;}if(depth>=3){for(int t=2;t<9;++t){if(!pairmatch(m,0,t)||!pairmatch(m,1,t)){++prune[3];return false;}}}}
if(depth==4){++leaves;return true;}int t=depth+2;for(const M& mask:raw[t]){M n=m&mask;if(n.count()<23)continue;if(solve(n,depth+1))return true;}return false;}
};
int main(int argc,char**argv){init();auto ps=pairs();int l=argc>1?atoi(argv[1]):0,r=argc>2?atoi(argv[2]):ps.size();for(int i=l;i<r;++i){Search s(ps[i].first,ps[i].second);M m;m.set();bool yes=s.solve(m,0);cout<<"orbit "<<i<<" "<<(yes?"UNRESOLVED":"NO")<<" nodes";for(auto n:s.nodes)cout<<" "<<n;cout<<" prunes";for(auto n:s.prune)cout<<" "<<n;cout<<" unresolved "<<s.leaves<<endl;if(yes)return 1;}cout<<"PASS "<<r-l<<" orbits\n";}
