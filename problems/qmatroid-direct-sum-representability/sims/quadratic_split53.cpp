#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <set>
#include <omp.h>
using namespace std;
constexpr int Q=6561,M=6560;
using A8=array<int,8>;
int p3[9]={1,3,9,27,81,243,729,2187,6561};
int digs[Q][8], lg[Q], ex[2*M], na[Q], at[81][81];
int add(int a,int b){return at[a%81][b%81]+81*at[a/81][b/81];}
int neg(int a){return na[a];}
int sub(int a,int b){return add(a,neg(b));}
int mul(int a,int b){return a&&b?ex[lg[a]+lg[b]]:0;}
int inv(int a){assert(a);return ex[M-lg[a]];}
int pw(int a,int n){if(n==0)return 1;if(!a)return 0;return ex[(int)((1LL*lg[a]*n)%M)];}
int xtimes(int a){int top=digs[a][7];int z=0;for(int j=1;j<8;j++)z+=digs[a][j-1]*p3[j]; // X^8 = 1+2 X^3
return add(z,top+((2*top)%3)*27);}
struct Span {A8 piv{};int rank=0;bool insert(int a){for(int j=7;j>=0;j--){int c=digs[a][j];if(!c)continue;if(!piv[j]){piv[j]=(c==1?a:neg(a));rank++;return true;}a=sub(a,c==1?piv[j]:neg(piv[j]));}return false;}};
int scal[Q][3];
struct Dir{array<int,5> c;};
vector<Dir> dirs;
vector<int> E,reps,E2;
vector<vector<int>> spaces;
int sc(int a,int c){return scal[a][c];}
int lin(const array<int,5>&v,const array<int,5>&c){int s=0;for(int i=0;i<5;i++)if(c[i])s=add(s,sc(v[i],c[i]));return s;}
bool test(const array<int,5>&x,const array<int,5>&y,int r,const Dir& d){int u=lin(x,d.c),v=lin(y,d.c);assert(u);Span s;for(int i=0;i<5;i++){int t=sub(mul(u,y[i]),mul(v,x[i]));s.insert(t);s.insert(mul(r,t));}return s.rank==8;}
int main(int argc,char** argv){for(int a=0;a<Q;a++){int t=a;for(int j=0;j<8;j++){digs[a][j]=t%3;t/=3;na[a]+=((3-digs[a][j])%3)*p3[j];}}for(int a=0;a<81;a++)for(int b=0;b<81;b++)for(int j=0;j<4;j++)at[a][b]+=((digs[a][j]+digs[b][j])%3)*p3[j];fill(lg,lg+Q,-1);int v=1;for(int i=0;i<M;i++){assert(v&&lg[v]<0);lg[v]=i;ex[i]=ex[i+M]=v;v=xtimes(v);}assert(v==1);for(int a=1;a<Q;a++)assert(lg[a]>=0);for(int a=0;a<Q;a++){scal[a][1]=a;scal[a][2]=neg(a);if(pw(a,81)==a)E.push_back(a);if(pw(a,9)==a)E2.push_back(a);}assert(E.size()==81&&E2.size()==9);
// Enumerate all two-dimensional E2-subspaces containing 1.
vector<bool> used(Q);for(int e:E2)used[e]=true;for(int a=1;a<Q;a++)if(!used[a]){vector<int> U;for(int x:E2)for(int y:E2)U.push_back(add(x,mul(a,y)));sort(U.begin(),U.end());assert(U.size()==81&&adjacent_find(U.begin(),U.end())==U.end());for(int t:U)used[t]=true;spaces.push_back(U);}assert(spaces.size()==91);
// full-degree r iff not fixed by q^4. Generate the equivalence classes by r->r+1, 1/r, 2r, r^3.
vector<bool> vis(Q);int covered=0;for(int r=0;r<Q;r++)if(pw(r,81)!=r&&!vis[r]){reps.push_back(r);vector<int> todo{r};vis[r]=true;for(size_t i=0;i<todo.size();i++){int t=todo[i];for(int u:{add(t,1),inv(t),sc(t,2),pw(t,3)}){assert(pw(u,81)!=u);if(!vis[u]){vis[u]=true;todo.push_back(u);}}}covered+=todo.size();}assert(covered==6480);
// All projective F^5 directions, first standard basis, then simple combinations, then rest.
for(int k=0;k<5;k++){Dir d{};d.c[k]=1;dirs.push_back(d);}for(int n=1;n<243;n++){int t=n,first=0,weight=0;Dir d{};for(int i=0;i<5;i++){d.c[i]=t%3;t/=3;if(d.c[i]){if(!first)first=d.c[i];weight++;}}if(first==1&&weight>1)dirs.push_back(d);}stable_sort(dirs.begin(),dirs.end(),[](auto a,auto b){int x=0,y=0;for(int i=0;i<5;i++){x+=a.c[i]!=0;y+=b.c[i]!=0;}return x<y;});assert(dirs.size()==121);
cout<<"ratio_classes="<<reps.size()<<" covered="<<covered<<" spaces="<<spaces.size()<<"\n";
struct Job {int ix,ui;}; vector<Job> jobs;for(int ix=0;ix<(int)reps.size();ix++){int r=reps[ix];for(int ui=0;ui<(int)spaces.size();ui++){const auto &U=spaces[ui];bool split=true;for(int a:U)if(a&&binary_search(U.begin(),U.end(),mul(r,a))){split=false;break;}if(split)jobs.push_back({ix,ui});}}
cout<<"split_jobs="<<jobs.size()<<"\n";int start=argc>1?stoi(argv[1]):0,end=argc>2?stoi(argv[2]):jobs.size();assert(0<=start&&start<=end&&end<=(int)jobs.size());
vector<array<uint64_t,122>> counts(end-start);vector<vector<array<int,4>>> witnesses(end-start);
#pragma omp parallel for schedule(dynamic)
for(int kjob=start;kjob<end;kjob++){auto [ix,ui]=jobs[kjob];int r=reps[ix];const auto &U=spaces[ui];array<int,5>x{1,r,pw(r,2),pw(r,3),pw(r,4)},y{};auto &cnt=counts[kjob-start];uint64_t candidates=0;for(int b:U){Span s; s.insert(1);if(!s.insert(b))continue;for(int c:U){Span t=s;if(!t.insert(c))continue;for(int d:U){Span z=t;if(!z.insert(d))continue;candidates++;array<int,4> delta{1,b,c,d};for(int i=0;i<4;i++)y[i+1]=add(mul(r,y[i]),delta[i]);size_t k=0;while(k<dirs.size()&&test(x,y,r,dirs[k]))k++;cnt[k]++;if(k==dirs.size())witnesses[kjob-start].push_back({r,b,c,d});}}}assert(candidates==78ULL*72*54);}
uint64_t total=0;array<uint64_t,122> all{};for(int kjob=start;kjob<end;kjob++){auto [ix,ui]=jobs[kjob];const auto&cnt=counts[kjob-start];total+=78ULL*72*54;for(size_t i=0;i<cnt.size();i++)all[i]+=cnt[i];int maxk=121;while(maxk>0&&!cnt[maxk])maxk--;cout<<"job="<<kjob<<" ix="<<ix<<" r="<<reps[ix]<<" U="<<spaces[ui][1]<<","<<spaces[ui][3]<<","<<spaces[ui][9]<<" maxpass="<<maxk<<" maxcount="<<cnt[maxk]<<"\n";for(auto v:witnesses[kjob-start])cout<<"WITNESS "<<v[0]<<" "<<v[1]<<" "<<v[2]<<" "<<v[3]<<"\n";}
cout<<"TOTAL "<<total<<" passes=";for(size_t i=0;i<all.size();i++)if(all[i])cout<<i<<":"<<all[i]<<",";cout<<"\n";
}
