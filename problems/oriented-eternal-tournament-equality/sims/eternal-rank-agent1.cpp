// C++17, independent finite-game checker. Compile without -DNDEBUG.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using M=uint64_t; using I=uint32_t;
M bit(int i){return M(1)<<i;}
int low(M x){return __builtin_ctzll(x);}
int pop(M x){return __builtin_popcountll(x);}
vector<M> subsets(int n,int g){
  vector<M> s; if(!g)return {0}; if(g>n)return s;
  for(M x=bit(g)-1;x<bit(n);){s.push_back(x);M u=x&-x,v=x+u;x=v+(((v^x)/u)>>2);}return s;
}
void valid(const vector<M>& o){
  int n=o.size(); for(int i=0;i<n;i++){
    assert(!(o[i]&bit(i)));assert(!(o[i]>>n));
    for(int j=i+1;j<n;j++)assert(bool(o[i]&bit(j))!=bool(o[j]&bit(i)));
  }
}
bool trans(const vector<M>&o,M v,int k){
  if(!k)return true;if(pop(v)<k)return false;
  for(M w=v;w;w&=w-1)if(trans(o,v&o[low(w)],k-1))return true;
  return false;
}
vector<M> induce(const vector<M>&o,M del){
  vector<int>v;for(int i=0;i<(int)o.size();i++)if(!(del&bit(i)))v.push_back(i);
  vector<M>p(v.size());for(int i=0;i<(int)v.size();i++)for(int j=0;j<(int)v.size();j++)if(o[v[i]]&bit(v[j]))p[i]|=bit(j);
  valid(p);return p;
}
vector<M> cyclic(int n,M d){
  vector<M>o(n);for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(d&bit((j+n-i)%n))o[i]|=bit(j);
  valid(o);return o;
}
struct Result{int cnt;M witness;vector<int> rounds;};
// Colexicographic combinadic rank gives an exact array index for each g-subset.
// This enumerates every state, not just transitive or dominating candidates selected by a heuristic.
Result solve(const vector<M>&o,int g){
  int n=o.size();M all=bit(n)-1;I C[50][10]{};
  assert(n<50&&g>0&&g<10&&g<=n);
  for(int i=0;i<=n;i++){C[i][0]=1;for(int j=1;j<=g;j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}
  auto rank=[&](M x){I s=0;int j=1;for(M w=x;w;w&=w-1)s+=C[low(w)][j++];assert(j==g+1);return s;};
  auto ss=subsets(n,g);assert(ss.size()==C[n][g]);vector<uint8_t>live(ss.size());vector<M>cur;
  for(size_t z=0;z<ss.size();z++){
    M x=ss[z],dom=x;assert(rank(x)==z);
    for(M v=x;v;v&=v-1)dom|=o[low(v)];
    if(dom==all){live[z]=1;cur.push_back(x);}
  }
  vector<int> rounds={(int)cur.size()};
  for(;;){
    vector<M>next,bad;
    for(M x:cur){
      bool fail=false;
      for(M a=all^x;a;a&=a-1){
        int u=low(a);bool ok=false;
        for(M v=x;v;v&=v-1){int i=low(v);if((o[i]&bit(u))&&live[rank(x^bit(i)^bit(u))]){ok=true;break;}}
        if(!ok){fail=true;break;}
      }
      if(fail)bad.push_back(x);else next.push_back(x);
    }
    if(bad.empty())break;
    for(M x:bad)live[rank(x)]=0;cur.swap(next);rounds.push_back(cur.size());
  }
  return {(int)cur.size(),cur.empty()?0:cur.front(),rounds};
}
int add27(int a,int b){int q=0,p=1;for(int i=0;i<3;i++){q+=p*((a%3+b%3)%3);p*=3;a/=3;b/=3;}return q;}
int mul27(int a,int b){
  int A[3],B[3],C[5]={};for(int i=0;i<3;i++){A[i]=a%3;B[i]=b%3;a/=3;b/=3;}
  for(int i=0;i<3;i++)for(int j=0;j<3;j++)C[i+j]+=A[i]*B[j];
  for(int i=4;i>=3;i--){C[i-3]+=C[i];C[i-2]+=C[i];}return C[0]%3+3*(C[1]%3)+9*(C[2]%3);
}
vector<int> squares27(){set<int>s;for(int x=1;x<27;x++)s.insert(mul27(x,x));assert(s.size()==13&&!s.count(0));return vector<int>(s.begin(),s.end());}
vector<M> st27(){auto sq=squares27();vector<M>o(27);for(int x=0;x<27;x++)for(int a:sq)o[x]|=bit(add27(x,a));valid(o);return o;}
M affine(M s,int a,int b){M out=0;for(;s;s&=s-1)out|=bit(add27(mul27(a,low(s)),b));return out;}
vector<M> orbit_reps(int k){
  auto sq=squares27();set<M>unseen;for(M s:subsets(27,k))unseen.insert(s);vector<M>reps;
  while(!unseen.empty()){M s=*unseen.begin();reps.push_back(s);for(int a:sq)for(int b=0;b<27;b++)unseen.erase(affine(s,a,b));}
  return reps;
}
void report(string name,int n,int g,const Result&r){
  cout<<name<<" n="<<n<<" g="<<g<<" win="<<r.cnt<<" witness="<<r.witness<<" counts=";
  for(int z:r.rounds)cout<<z<<",";cout<<"\n";
}
// Row masks from neimandavid/Directed-Ramsey (exact original text blobs
// reconstructed locally and hash-checked). TT5-Free/13-Vertex/Mat1.txt:
// 8ad70eb292ff997f5fabd00d9d4c51a560584b86.
const vector<M> S13={126,5772,5936,6372,938,7746,3350,869,3115,6473,2713,4247,1489};
// TT6-Free/23-Vertex/Doubly-Regular/23{W,X,Y}.txt:
// 7066f0c623333cb5f4c90e0377a6de2b2534d357
// c026d6cfa46184d9725ac95df798ed13aeec32c7
// a6ea4086cf0b9c19d3b67e4cd4c35fa25296c487
const vector<M> W={4094,258172,2039344,7553940,6974688,5876552,6724876,7615078,2992278,3724626,5067178,1500810,3434809,2967117,1999333,5780637,4512465,2209697,6980155,3348683,4662611,5360679,686855};
const vector<M> X={4094,258172,7674200,3901232,5860064,5152324,6483336,7643694,2939058,3700038,5185942,1529482,1877209,1984813,6886573,2453013,2503649,5297045,6963803,3377351,4572515,5389363,637707};
const vector<M> Y={4094,258172,8062168,6728160,5847848,6872644,1560336,3953010,3089958,3512462,5038746,5404038,1877325,5587685,6689565,2714005,941225,3192497,5933111,3304011,6407467,4537427,758723};
int main(){
  auto st=st27();assert(trans(st,bit(27)-1,5)&&!trans(st,bit(27)-1,6));
  int orbit_counts[]={1,1,1,9,50};
  for(int k=0;k<=4;k++){
    auto reps=orbit_reps(k);assert(reps.size()==size_t(orbit_counts[k]));
    for(M s:reps){auto r=solve(induce(st,s),5);assert(!r.cnt);report("ST27 deleted="+to_string(s),27-k,5,r);}
  }
  auto r6=solve(st,6),r7=solve(st,7);
  assert((r6.rounds==vector<int>{250029,235287,234234,231075,223704,203697,134550,14040,0}));
  assert((r7.rounds==vector<int>{841698,839241}));report("ST27",27,6,r6);report("ST27",27,7,r7);
  int d=0;for(auto o:{W,X,Y}){
    valid(o);assert(trans(o,bit(23)-1,5)&&!trans(o,bit(23)-1,6));
    for(M row:o)assert(pop(row)==11);
    for(int i=0;i<23;i++)for(int j=i+1;j<23;j++)assert(pop(o[i]&o[j])==5);
    auto a=solve(o,5),b=solve(o,6);assert(!a.cnt&&b.cnt);
    report(string("DRT ")+char('W'+d),23,5,a);report(string("DRT ")+char('W'+d),23,6,b);d++;
  }
  valid(S13);assert(trans(S13,bit(13)-1,4)&&!trans(S13,bit(13)-1,5));
  auto C3=cyclic(3,2),C7=cyclic(7,22),C21=cyclic(21,72158),C31=cyclic(31,35186622);
  assert(!trans(C7,bit(7)-1,4)&&!trans(C21,bit(21)-1,6)&&!trans(C31,bit(31)-1,7));
  for(int n=1;n<=31;n++){
    int g=n==1?1:n<=3?2:n<=7?3:n<=13?4:n<=21?5:6;
    auto o=n<=3?C3:n<=7?C7:n<=13?S13:n<=21?C21:C31;
    auto p=induce(o,bit(o.size()-n)-1);auto r=solve(p,g);assert(r.cnt);report("upper",n,g,r);
  }
  cout<<"PASS: exact lower bounds n=23..27, exact upper witnesses n=1..31. n=22 is 5 or 6.\n";
}
