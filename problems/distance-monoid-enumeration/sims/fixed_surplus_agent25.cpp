// Independent exhaustive replay for the fixed-surplus conditional encoder.
// C++17. Enumerates all finite ordered distance monoids through requested n.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
constexpr int MAX=16;
using W=array<int,MAX>;
int n,a[MAX][MAX],op[MAX][MAX];
vector<pair<int,int>> cells;
uint64_t total,codecs,allfixed,decoded_pairs,relations,landmark_cells,cubic_rows,parent_codes,markers,fixed_exits,upper_nonfixed;
map<pair<int,int>,uint64_t> fully_fixed;
bool rowok(int r) {
 for(int i=1;i<=r;i++) for(int j=max(i,r);j<n;j++) for(int k=j;k<n;k++) {
  int x=a[a[i][j]][k];
  if(x!=a[a[i][k]][j])return false;
  if(j==r&&x!=a[a[j][k]][i])return false;
 }return true;
}
void codec(int r,const vector<int>& power) {
 int l=power.size(),d=n-l,e=power.back();
 vector<int>A(n+1,-1),T(n+1),phi(n+1),Z,S,G={r},G0,D;
 A[0]=0;for(int i=0;i<l;i++)A[power[i]]=i+1;
 for(int x=0;x<=n;x++)T[x]=op[r][x];
 auto iter=[&](int x,int t){while(t--)x=T[x];return x;};
 for(int x=0;x<=n;x++){
  phi[x]=iter(x,l);assert(phi[x]==op[e][x]);assert(T[phi[x]]==phi[x]);
  if(T[x]==x){Z.push_back(x);assert(x>=e);}
  if(x>0&&A[x]<0&&T[x]!=x){S.push_back(x);if(x>e)upper_nonfixed++;
   bool decomposable=false;
   for(int y=1;y<x;y++)for(int z=y;z<x;z++)if(op[y][z]==x)decomposable=true;
   if(!decomposable)G.push_back(x),G0.push_back(x);else D.push_back(x);
  }
 }
 int f=Z.size()-1,s=S.size(),g=G0.size(),p=D.size();assert(f+s==d&&g+p==s&&Z.front()==e);
 // Placement of S determines the complete ordered A and Z; T row code uses only s+2 candidates.
 vector<int> rest;for(int x=1;x<=n;x++)if(!binary_search(S.begin(),S.end(),x))rest.push_back(x);
 assert(equal(power.begin(),power.end(),rest.begin()));assert(equal(Z.begin()+1,Z.end(),rest.begin()+l));
 for(int x:S){vector<int> choices;
  if(x<e){int t=upper_bound(power.begin(),power.end(),x)-power.begin();
   int lo=power[t],hi=power[min(l-1,t+1)];for(int y=lo;y<=hi;y++)choices.push_back(y);
  }else{int hi=*upper_bound(Z.begin(),Z.end(),x);for(int y=x+1;y<=hi;y++)choices.push_back(y);}
  assert(choices.size()<=size_t(s+2)&&find(choices.begin(),choices.end(),T[x])!=choices.end());
 }
 for(int x=0;x<=n;x++)for(int y=0;y<=n;y++){
  assert(phi[op[x][y]]==op[phi[x]][phi[y]]);
  if(T[x]==x)assert(op[x][y]==op[x][phi[y]]&&T[op[x][y]]==op[x][y]);
 }
 if(!s){allfixed++;fully_fixed[{l,d}]++;assert(r==1);for(int x:power)for(int y:Z)if(y>e)assert(op[x][y]==y);}
 // Only nonfixed ranks and the anchors need canonical words; Z is decoded separately.
 vector<int> idx(n+1,-1);for(int i=0;i<(int)G.size();i++)idx[G[i]]=i;
 auto lessw=[&](const W&u,const W&v){int x=0,y=0;for(int i=1;i<(int)G.size();i++)x+=u[i],y+=v[i];if(x!=y)return x<y;if(u[0]!=v[0])return u[0]<v[0];return u<v;};
 auto known=[&](int x){return A[x]>=0||T[x]!=x;};
 vector<W> C(n+1),Crec(n+1);map<W,int> rank;rank[C[0]]=0;
 for(int x=1;x<=n;x++)if(known(x)){
  bool got=false;W best{};
  for(int y=0;y<x;y++)if(known(y))for(int j=0;j<(int)G.size();j++)if(op[y][G[j]]==x){W w=C[y];w[j]++;if(!got||lessw(w,best))best=w,got=true;}
  assert(got);C[x]=best;assert(rank.emplace(best,x).second);
  if(A[x]>=0){W w{};w[0]=A[x];assert(w==best);}
  if(idx[x]>=1){W w{};w[idx[x]]=1;assert(w==best);}
 }
 assert(rank.size()==size_t(l+s+1));
 for(int x=1;x<=n;x++)if(known(x)){
  if(A[x]>=0){Crec[x][0]=A[x];continue;}
  int j=0;while(!C[x][j])j++;W w=C[x];w[j]--;int y=rank.at(w);assert(y<x);
  if(A[y]>=0){int t=0,z=G[j];while(z!=x){assert(T[z]>z);z=T[z];t++;}assert(t==A[y]);Crec[x][0]=t;}else Crec[x]=Crec[y];
  Crec[x][j]++;assert(Crec[x]==C[x]);parent_codes++;
 }
 for(auto&entry:rank)for(int j=0;j<(int)G.size();j++)if(entry.first[j]){W v=entry.first;v[j]--;assert(rank.count(v));}
 // Fixed output is uniquely determined by the projection; nonfixed output uses s ranks or a short local anchor alphabet.
 auto fixed_output=[&](const vector<int>&args){int z=e;for(int x:args)z=op[z][phi[x]];return z;};
 auto anchor_alphabet=[&](const vector<int>&args){vector<int>v;int lo=0,hi=0;for(int x:args){if(x>e)return v;int i=upper_bound(power.begin(),power.end(),x)-power.begin();lo+=i;hi+=i+(A[x]<0);}
  lo=min(lo,l);hi=min(hi,l);for(int i=lo;i<=hi;i++)if(i<l)v.push_back(i?power[i-1]:0);return v;};
 auto code_output=[&](const vector<int>&args,int out){if(T[out]==out){assert(fixed_output(args)==out);return fixed_output(args);}
  if(A[out]>=0){auto v=anchor_alphabet(args);assert(v.size()<=args.size()+1);auto it=find(v.begin(),v.end(),out);assert(it!=v.end());return v[it-v.begin()];}
  auto it=find(S.begin(),S.end(),out);assert(it!=S.end());return S[it-S.begin()];};
 // Encode a monotone row by fixed flags, anchor indices and one monotone offchain subsequence.
 auto code_row=[&](int x,const vector<int>&ys){vector<int>type,local,seq,out;int last=-1;assert(is_sorted(ys.begin(),ys.end()));
  for(int y:ys){int z=op[x][y];if(T[z]==z){type.push_back(0);local.push_back(0);}else if(A[z]>=0){type.push_back(1);auto v=anchor_alphabet({x,y});auto it=find(v.begin(),v.end(),z);assert(it!=v.end()&&v.size()<=3);local.push_back(it-v.begin());}else{type.push_back(2);auto it=find(S.begin(),S.end(),z);assert(it!=S.end());int i=it-S.begin();assert(i>=last);last=i;seq.push_back(i);local.push_back(0);}}
  int at=0;for(int j=0;j<(int)ys.size();j++){int y=ys[j],z=type[j]==0?fixed_output({x,y}):type[j]==1?anchor_alphabet({x,y}).at(local[j]):S.at(seq.at(at++));assert(z==op[x][y]);out.push_back(z);}return out;};
 int h=max(1,(int)ceil(sqrt((double)s)));vector<int>depth(n+1),counts(h),mark(n+1);
 for(int x=n;x>=0;x--)if(A[x]<0&&T[x]!=x){assert(T[x]>x);depth[x]=1+depth[T[x]];counts[depth[x]%h]++;}
 int res=min_element(counts.begin(),counts.end())-counts.begin();vector<int>landmarks;for(int x:S)if(depth[x]>0&&depth[x]%h==res){mark[x]=1;landmarks.push_back(x);}
 assert(landmarks.size()*h<=size_t(s));auto terminal=[&](int x){return A[x]>=0||T[x]==x||mark[x];};
 int stored[MAX][MAX];for(auto&row:stored)fill(begin(row),end(row),-1);
 for(int u:landmarks){auto row=code_row(u,G0);for(int j=0;j<g;j++){stored[u][G0[j]]=row[j];landmark_cells++;}}
 // Candidate fibers include every fixed rank, but no fixed rank contributes a separate marker.
 vector<int>candidate(n+1),H(n+1),rho(n+1),last(n+1,-1);
 for(int x:power)candidate[x]=1;for(int x:Z)candidate[x]=1;for(int x:D)candidate[x]=1;
 for(int x=1;x<=n;x++)if(candidate[x]){int z=iter(x,h);if(last[z]>=0)H[last[z]]=1;last[z]=x;}
 for(int x=1;x<=n;x++)rho[x]=rho[x-1]+H[x-1];assert(rho[n]<=p+h);markers+=rho[n];
 vector<int>absorb(g);int pairval[MAX][MAX];for(auto&row:pairval)fill(begin(row),end(row),-1);
 for(int j=0;j<g;j++)for(int i=0;i<=j;i++)if(op[G0[i]][G0[j]]==G0[j])absorb[j]=i+1;
 for(int i=0;i<g;i++)for(int j=i;j<g;j++){
  int x=G0[i],y=G0[j],u=x,t=0;while(!terminal(u)){u=T[u];t++;}assert(t<=h);
  int z;if(A[u]>=0)z=iter(y,A[u]);else if(T[u]==u)z=op[u][phi[y]];else {z=stored[u][y];assert(z>=0);}z=iter(z,h-t);
  int out=-1,target=rho[op[x][y]];if(i<absorb[j])out=y;else for(int w=1;w<=n;w++)if(candidate[w]&&rho[w]==target&&iter(w,h)==z){assert(out<0);out=w;}
  assert(out==op[x][y]);pairval[x][y]=pairval[y][x]=out;decoded_pairs++;
  if(i)assert(rho[op[G0[i-1]][y]]<=target);if(j)assert(rho[op[x][G0[j-1]]]<=target);
 }
 set<W>border;for(auto&entry:rank)for(int j=0;j<(int)G.size();j++){
  W w=entry.first;w[j]++;if(rank.count(w))continue;bool ok=true;
  for(int i=0;i<(int)G.size();i++)if(w[i]){W v=w;v[i]--;if(!rank.count(v)){ok=false;break;}}
  if(ok)border.insert(w);
 }
 map<W,int>rules;vector<vector<pair<int,W>>> cube(G.size());vector<int>degree(G.size());int pure_c=0;
 for(auto&entry:rank)if(!entry.first[0]){pure_c++;vector<int>supp;int len=0;for(int j=1;j<(int)G.size();j++){len+=entry.first[j];if(entry.first[j])supp.push_back(j);}if(len==2&&supp.size()==2)for(int j:supp)degree[j]++;}assert(pure_c<=s+1);
 for(const W&w:border){int out=-1,truth=0,len=0;vector<int>args,supp;
  for(int j=0;j<(int)G.size();j++){if(w[j])supp.push_back(j);for(int i=0;i<w[j];i++){truth=op[truth][G[j]];args.push_back(G[j]);len++;}}
  if(w[0]){W v=w;v[0]--;out=T[rank.at(v)];}
  else if(len==2){out=pairval[args[0]][args[1]];assert(out>=0);}
  else if(len==3&&supp.size()==3){int j=supp.front();W v=w;v[j]--;cube[j].push_back({rank.at(v),w});continue;}
  else if(len>=3){assert(len<=s+1);out=code_output(args,truth);relations++;}
  assert(out==truth);rules.emplace(w,out);
 }
 for(int j=1;j<(int)G.size();j++)if(!cube[j].empty()){
  auto&c=cube[j];sort(c.begin(),c.end());vector<int>ys;for(auto&pair:c)ys.push_back(pair.first);assert(ys.size()<=size_t(degree[j]*(degree[j]-1)/2)&&ys.size()<=size_t(s));assert(adjacent_find(ys.begin(),ys.end())==ys.end());
  auto row=code_row(G[j],ys);for(int i=0;i<(int)c.size();i++){rules.emplace(c[i].second,row[i]);relations++;}cubic_rows++;
 }
 // Fixed-output rewrite exits use only Z and the known projection, not the original table.
 for(int x=0;x<=n;x++)for(int y=x;y<=n;y++){
  if(T[x]==x||T[y]==y){assert(op[phi[x]][phi[y]]==op[x][y]);continue;}
  W w=Crec[x];for(int j=0;j<(int)G.size();j++)w[j]+=Crec[y][j];int out=-1;
  while(!rank.count(w)){
   W v=w;bool changed=true;while(changed){changed=false;for(int j=0;j<(int)G.size();j++)if(v[j]){W u=v;u[j]--;if(!rank.count(u)){v=u;changed=true;break;}}}
   int val=rules.at(v);if(T[val]==val){out=op[phi[x]][phi[y]];fixed_exits++;break;}
   W next=w;const W&rep=Crec[val];for(int j=0;j<(int)G.size();j++)next[j]+=rep[j]-v[j];assert(lessw(next,w));w=next;
  }
  if(out<0)out=rank.at(w);assert(out==op[x][y]);
 }
 codecs++;
}
void check(){total++;for(int i=0;i<=n;i++)for(int j=0;j<=n;j++)op[i][j]=n-a[n-i][n-j];
 for(int x=0;x<=n;x++)for(int y=x;y<=n;y++)for(int z=y;z<=n;z++)assert(op[op[x][y]][z]==op[x][op[y][z]]&&op[op[x][z]][y]==op[x][op[y][z]]);
 for(int r=1;r<=n;r++){vector<int>power={r};while(op[power.back()][r]>power.back())power.push_back(op[power.back()][r]);if(power.size()>=2)codec(r,power);}}
void go(size_t p){if(p==cells.size()){check();return;}auto [i,j]=cells[p];int lo=max(a[i-1][j],a[i][j-1]);for(int x=lo;x<=i;x++){a[i][j]=a[j][i]=x;if(j!=n-1||rowok(i))go(p+1);}}
int main(int argc,char**argv){int cap=argc>1?stoi(argv[1]):8;assert(cap>=2&&cap<=10);vector<uint64_t> counts(cap+1);counts[0]=1;for(n=1;n<=cap;n++){
 total=codecs=allfixed=decoded_pairs=relations=landmark_cells=cubic_rows=parent_codes=markers=fixed_exits=upper_nonfixed=0;fully_fixed.clear();cells.clear();for(auto&row:a)fill(begin(row),end(row),0);for(int i=0;i<=n;i++)a[i][n]=a[n][i]=i;for(int i=1;i<n;i++)for(int j=i;j<n;j++)cells.emplace_back(i,j);go(0);counts[n]=total;
 for(int l=2;l<=n;l++)assert((fully_fixed[{l,n-l}]==counts[n-l]));
 cout<<"n="<<n<<" monoids="<<total<<" codecs="<<codecs<<" full_fixed="<<allfixed<<" pairs="<<decoded_pairs<<" higher="<<relations<<" landmarks="<<landmark_cells<<" cubic_rows="<<cubic_rows<<" parents="<<parent_codes<<" markers="<<markers<<" fixed_exits="<<fixed_exits<<" upper_nonfixed="<<upper_nonfixed<<" PASS"<<endl;}}
