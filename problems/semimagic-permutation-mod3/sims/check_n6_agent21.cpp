#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <cassert>
#include <unordered_set>
#include <chrono>
#include <iomanip>
using namespace std;
constexpr int N=6,R=729,S=1;using Row=array<int,N>;using Cnt=array<int,2*N>;using Word=uint64_t;
constexpr Word GUARD=0x888888888888ULL;
array<Row,R> digits;vector<int> valid;array<vector<int>,1<<(N-1)> compatible;
array<int,R> strictmask,desc_mask;
uint64_t nodes[N+1]={};uint64_t full=0,nonfull=0,mixed=0,passA=0,passB=0,fail=0,steps=0;int a[N];Row sums{};uint64_t limit=0;bool onlymixed=true;int rootindex=-1;
Word pack(Cnt const&x){Word w=0;for(int j=0;j<2*N;j++)w|=Word(x[j])<<(4*j);return w;}
bool ge(Word a,Word b){return (((a|GUARD)-b)&GUARD)==GUARD;}
void comps(int t,int i,Row&a,vector<Row>&v){if(i==N-1){a[i]=t;v.push_back(a);return;}for(int x=0;x<=t;x++){a[i]=x;comps(t-x,i+1,a,v);}}
struct Solver{
 int P,Q;Word initial;array<vector<Word>,R> opts;array<unordered_set<Word>,R> sets;array<Cnt,R> mn,mx;array<int,R> rank;
 Solver(int p,int q):P(p),Q(q){Cnt cap;for(int j=0;j<N;j++)cap[j]=P,cap[N+j]=Q;initial=pack(cap);vector<Row>A,B;Row tmp;comps(P,0,tmp,A);comps(Q,0,tmp,B);
  for(auto&x:A)for(auto&y:B){int code=0;Cnt z;for(int j=0;j<N;j++){code=code*3+(x[j]-y[j]+6)%3;z[j]=x[j];z[N+j]=y[j];}opts[code].push_back(pack(z));}
  for(int r:valid){auto&v=opts[r];sort(v.begin(),v.end(),[](Word a,Word b){auto cost=[](Word x){int c=0;for(int j=0;j<2*N;j++){int t=(x>>(4*j))&15;c+=t*t;}return c;};int ca=cost(a),cb=cost(b);return ca!=cb?ca<cb:a<b;});sets[r].insert(v.begin(),v.end());rank[r]=v.size();mn[r].fill(99);mx[r].fill(0);for(Word w:v)for(int j=0;j<2*N;j++){int x=(w>>(4*j))&15;mn[r][j]=min(mn[r][j],x);mx[r][j]=max(mx[r][j],x);}}
 }
 bool solve(int const*mat){int rr[N];copy(mat,mat+N,rr);sort(rr,rr+N,[&](int a,int b){return rank[a]<rank[b];});if(!rank[rr[0]])return false;
  Word lo[N+1]={},hi[N+1]={};Cnt ll{},hh{};
  for(int i=N-1;i>=0;i--){for(int j=0;j<2*N;j++){int cap=j<N?P:Q;ll[j]+=mn[rr[i]][j];if(ll[j]>cap)return false;hh[j]=min(cap,hh[j]+mx[rr[i]][j]);}lo[i]=pack(ll);hi[i]=pack(hh);}
  if(!ge(hi[0],initial)||!ge(initial,lo[0]))return false;
  array<unordered_set<Word>,N-1> failstates;
  auto dfs=[&](auto&&self,int i,Word cap)->bool{steps++;if(i==N-1)return sets[rr[i]].count(cap);if(failstates[i].count(cap))return false;
   for(Word x:opts[rr[i]]){if(!ge(cap,x))continue;Word left=cap-x;if(!ge(left,lo[i+1])||!ge(hi[i+1],left))continue;if(self(self,i+1,left))return true;}
   failstates[i].insert(cap);return false;};return dfs(dfs,0,initial);
 }
};
Solver *A,*B;
void rec(int depth,int last,int mask){if(limit&&nodes[N]>=limit)return;nodes[depth]++;if(depth==N-1){int code=0;for(int j=0;j<N;j++)code=code*3+(S+3-sums[j])%3;if(code<last||(desc_mask[code]&~mask))return;a[depth]=code;nodes[N]++;bool anyfull=false,anyzero=false;for(int i=0;i<N;i++){bool z0=false;for(int x:digits[a[i]])z0|=x==0;anyfull|=!z0;anyzero|=z0;}for(int j=0;j<N;j++){bool z0=false;for(int i=0;i<N;i++)z0|=digits[a[i]][j]==0;anyfull|=!z0;}if(!anyzero)full++;else if(!anyfull)nonfull++;else mixed++;
 if(onlymixed&&(!anyzero||!anyfull))return;if(A->solve(a)){passA++;return;}if(B->solve(a)){passB++;return;}fail++;cerr<<"FAIL ";for(int i=0;i<N;i++)cerr<<a[i]<<",";cerr<<"\n";return;}
 const auto& v=compatible[mask];for(auto it=lower_bound(v.begin(),v.end(),last);it!=v.end();++it){int r=*it;if(depth==0&&rootindex>=0&&int(it-v.begin())!=rootindex)continue;a[depth]=r;for(int j=0;j<N;j++)sums[j]=(sums[j]+digits[r][j])%3;rec(depth+1,r,mask|strictmask[r]);for(int j=0;j<N;j++)sums[j]=(sums[j]+3-digits[r][j])%3;if(limit&&nodes[N]>=limit)return;}}
int main(int argc,char**argv){if(argc>1)rootindex=atoi(argv[1]);if(argc>2)limit=atoll(argv[2]);if(argc>3)onlymixed=atoi(argv[3]);for(int r=0;r<R;r++){int v=r,s=0;for(int j=N-1;j>=0;j--){digits[r][j]=v%3;v/=3;s+=digits[r][j];}if(s%3!=S)continue;valid.push_back(r);for(int j=0;j<N-1;j++){if(digits[r][j]<digits[r][j+1])strictmask[r]|=1<<j;if(digits[r][j]>digits[r][j+1])desc_mask[r]|=1<<j;}}for(int m=0;m<(1<<(N-1));m++)for(int r:valid)if(!(desc_mask[r]&~m))compatible[m].push_back(r);assert(compatible[0].size()==9);Solver x(3,5),y(6,2);A=&x;B=&y;auto start=chrono::steady_clock::now();rec(0,0,0);double elapsed=chrono::duration<double>(chrono::steady_clock::now()-start).count();cout<<"root="<<rootindex<<" nodes=";for(auto x:nodes)cout<<x<<",";cout<<" full="<<full<<" nonfull="<<nonfull<<" mixed="<<mixed<<" passA="<<passA<<" passB="<<passB<<" fail="<<fail<<" steps="<<steps<<" seconds="<<elapsed<<endl;return fail!=0;}
